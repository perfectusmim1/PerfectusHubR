-- PerfectusHub - Supported Games Registry (Multi-PlaceId aware)
-- Synced with https://perfectushub.vercel.app/
-- Discord: https://discord.gg/TaMxHp6DJX

return {
	version = "1.1.0",
	website = "https://perfectushub.vercel.app/",
	discord = "https://discord.gg/TaMxHp6DJX",
	pluaBaseUrl = "https://plua.vercel.app",
	pluaHubScriptId = "ocz2p9cvwlgpglrvyfem",
	games = {
		{
			slug = "roll-your-heroes",
			name = "Roll Your Heroes",
			universeId = 10772222133,
			placeIds = { 116401445503772 },
			placeNames = { [116401445503772] = "Main" },
			status = "working", -- working | updating | patched
			keyRequired = true,
			description = "Auto Roll, Smart Sell, Dungeons, Towers, Rerolls, Loadouts, Config Share & FPS Boost.",
		},
	},
}
