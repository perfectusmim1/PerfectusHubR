-- PerfectusHub - Universal Hub Loader (PLua Integrated + Multi-PlaceId Gate)
-- Public entry: loadstring(game:HttpGet("https://raw.githubusercontent.com/perfectusmim1/PerfectusHubR/main/loader.lua"))()
-- Zero raw game source code lives in this repository. Protected payloads are
-- delivered server-side by PLua only after license and PlaceId verification.
-- PLua populates getgenv()._PERFECTUS_HUB_SESSION on verified execution:
--   { verified = true, issuedAt = os.time(), token = <nonce>, scriptId = <scriptId>, tier = <tier>, placeId = game.PlaceId }

repeat task.wait() until game:IsLoaded()

local AUTOEXEC_CODE = [[repeat task.wait() until game:IsLoaded(); loadstring(game:HttpGet("https://raw.githubusercontent.com/perfectusmim1/PerfectusHubR/main/loader.lua"))()]]
local _ = AUTOEXEC_CODE

local env = (typeof(getgenv) == "function" and getgenv()) or _G
if typeof(env.PerfectusHub_Cleanup) == "function" then
	pcall(env.PerfectusHub_Cleanup)
end

-- Clear any stale session before starting a fresh verification handshake
env._PERFECTUS_HUB_SESSION = nil

local CONFIG = {
	WebsiteUrl = "https://perfectushub.vercel.app/",
	DiscordUrl = "https://discord.gg/TaMxHp6DJX",
	SupportedGamesUrl = "https://raw.githubusercontent.com/perfectusmim1/PerfectusHubR/main/supportedgames.lua",
	PluaBaseUrl = env.PLUA_BASE_URL or "https://plua.vercel.app",
	PluaHubScriptId = env.PLUA_HUB_SCRIPT_ID or "ocz2p9cvwlgpglrvyfem",
}

local StarterGui = game:GetService("StarterGui")
local function notify(title, text, duration)
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = title,
			Text = text,
			Duration = duration or 6,
		})
	end)
end

-- 1. Load multi-PlaceId registry (cache-busted so status updates apply immediately)
local okReg, registry = pcall(function()
	local src = game:HttpGet(CONFIG.SupportedGamesUrl .. "?t=" .. tostring(os.time()))
	local fn = loadstring(src)
	return fn and fn() or nil
end)

local currentPlaceId = tonumber(game.PlaceId) or 0
local currentUniverseId = tonumber(game.GameId) or 0
local matchedGame = nil

if okReg and type(registry) == "table" and type(registry.games) == "table" then
	for _, entry in ipairs(registry.games) do
		local found = false
		if type(entry.placeIds) == "table" then
			for _, pid in ipairs(entry.placeIds) do
				if tonumber(pid) == currentPlaceId then
					found = true
					break
				end
			end
		end
		if not found and entry.universeId and tonumber(entry.universeId) > 0 and tonumber(entry.universeId) == currentUniverseId then
			found = true
		end
		if found then
			matchedGame = entry
			break
		end
	end
end

if matchedGame and matchedGame.status and matchedGame.status ~= "working" then
	notify("PerfectusHub", ("%s is currently %s. Check %s"):format(matchedGame.name or "This game", matchedGame.status, CONFIG.WebsiteUrl), 8)
	return
end

-- 2. Resolve PLua scriptId (game-specific override if provided, otherwise Hub scriptId)
local targetScriptId = (matchedGame and type(matchedGame.pluaScriptId) == "string" and matchedGame.pluaScriptId ~= "" and matchedGame.pluaScriptId)
	or (okReg and type(registry) == "table" and type(registry.pluaHubScriptId) == "string" and registry.pluaHubScriptId ~= "" and registry.pluaHubScriptId)
	or CONFIG.PluaHubScriptId

if type(targetScriptId) == "string" and targetScriptId ~= "" then
	local baseUrl = tostring(CONFIG.PluaBaseUrl or ""):gsub("/+$", "")
	-- Cache-bust so executors never reuse a cached loader or expired handshake token
	local loaderUrl = baseUrl .. "/api/l/" .. targetScriptId .. "?t=" .. tostring(os.time())
	local okFetch, source = pcall(function()
		return game:HttpGet(loaderUrl)
	end)
	if not okFetch or type(source) ~= "string" or source == "" then
		notify("PerfectusHub", "Could not reach license server. Try again shortly.", 7)
		return
	end
	local fn, compileErr = loadstring(source)
	if not fn then
		notify("PerfectusHub", "Loader error: " .. tostring(compileErr), 7)
		return
	end
	-- Expose game metadata + supportedGames catalog so Hub UI shows supported games even on unsupported places
	-- Never set _PERFECTUS_HUB_SESSION.verified here; PLua sets it after server verification.
	env._PERFECTUS_GAME_CONTEXT = {
		slug = matchedGame and matchedGame.slug or "universal",
		name = matchedGame and matchedGame.name or "Universal",
		placeId = currentPlaceId,
		universeId = currentUniverseId,
		pluaBaseUrl = baseUrl,
		scriptId = targetScriptId,
		keyRequired = (not matchedGame) or (matchedGame.keyRequired ~= false),
		supportedGames = (okReg and type(registry) == "table" and type(registry.games) == "table") and registry.games or {},
		website = CONFIG.WebsiteUrl,
		discord = CONFIG.DiscordUrl,
	}
	fn()
else
	local msg = matchedGame
		and ("Detected %s, but PLua Hub ID is not configured yet. Visit %s"):format(matchedGame.name or "supported game", CONFIG.WebsiteUrl)
		or ("Supported games list: %s"):format(CONFIG.WebsiteUrl)
	notify("PerfectusHub", msg, 7)
end
