-- PerfectusHub - Supported Games Registry (Multi-PlaceId aware)
-- Synced with https://perfectushub.vercel.app/
-- Discord: https://discord.gg/TaMxHp6DJX

return {
	version = "1.2.0",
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
			category = "RNG / RPG",
			version = "v1.2.0",
			keyRequired = true,
			description = "Full automation hub for Roll Your Heroes with Event Max-Luck Roll, Auto Roll, Smart Sell, Loadouts, Towers, Soulstone Trials, Gear Reroll Slot Limits, Config Share, and FPS Boost.",
			features = {
				-- Rolling
				{ category = "Rolling", name = "Auto Roll", description = "Fast Roll (cooldown-aware remote rolling) and native Game Auto toggle." },
				{ category = "Rolling", name = "Smart Auto Sell", description = "Filters by manual odds cutoff, strongest hero, or weakest team slot with max rarity and element limits." },
				{ category = "Rolling", name = "Grade & Trait Protection", description = "Protects selected Grades and Traits from being auto-sold." },
				{ category = "Rolling", name = "Keep Favorites & Modifiers", description = "Protects equipped team, favorite heroes, and Huge / Titanic modifiers." },
				{ category = "Rolling", name = "Auto Fuse & Auto Buy Dice", description = "Automatically fuses duplicate heroes and purchases dice." },
				{ category = "Rolling", name = "Rare Drop Banners", description = "Displays on-screen catch banners for rare hero rolls." },
				{ category = "Rolling", name = "Event Max-Luck Roll", description = "Monitors selected storms, pauses normal Auto Roll / Game Auto / Auto Equip, rolls at max luck, and restores previous state when the event ends." },
				{ category = "Rolling", name = "Target Events Multi-Select", description = "Pick Voidstorm, Acidstorm, Icestorm, Firestorm, Soulstorm, Traitstorm, Gemstorm, or 10x Soul Storm (prioritizes Voidstorm)." },
				{ category = "Rolling", name = "Best Luck Trinkets", description = "Equips top passive luck trinkets during events and restores previous slots afterward." },
				{ category = "Rolling", name = "Sync Charged / Destiny Rolls", description = "Aligns 10th, 15th, 20th, and 25th roll trinket bonuses (Fate Dice, Chuubrry's Lucky Charm, Charged Dice, The Last Die)." },
				{ category = "Rolling", name = "Auto Luck & Speed Potions (Event)", description = "Uses highest-duration Luck and Speed potions (Big -> Medium -> Small) during active events." },
				{ category = "Rolling", name = "Remove Luck Cap (Event)", description = "Unlocks game luckCap to Max during events and restores your previous setting afterward." },
				{ category = "Rolling", name = "Pause Auto Prestige (Event)", description = "Prevents Auto Prestige from interrupting active max-luck event rolls." },
				{ category = "Rolling", name = "Clovers Auto-Buy (1B / 1T Luck)", description = "Optional Ticket Shop auto-buy for Lucky Clover (1B Luck) and Blessed Clover (1T Luck) synced to charged or every roll." },
				{ category = "Rolling", name = "Event Auto Sell Protection", description = "Protect all elementals while keeping the bag free, pause Auto Sell completely, or keep your server rule during events." },
				{ category = "Rolling", name = "Auto-Favorite Rolled Heroes", description = "Auto-favorites event element rolls, any elemental, Rare+, or all rolled heroes during active events." },
				-- Equip Modes
				{ category = "Equip Modes", name = "Auto Equip Master", description = "Manages Equipment, Trinkets, and Heroes with cooldown slider and one-click Equip Now." },
				{ category = "Equip Modes", name = "Equip Modes & Custom Combo", description = "Preset focus modes or custom stat mixes with fallback hero sorting." },
				{ category = "Equip Modes", name = "Keep Favorites in Team", description = "Locks favorited heroes into your active team during auto-equip." },
				{ category = "Equip Modes", name = "Smart Stage Switch & Event Profiles", description = "Auto-switches to Push mode at target stage, fast-clear drop, or stuck; custom profiles for Storms, Towers & Soul Runs." },
				{ category = "Equip Modes", name = "Loadout Manager", description = "Create, wear, update, and delete saved Equipment, Trinket, and Team loadouts." },
				-- Combat
				{ category = "Combat", name = "Auto Prestige", description = "At Target Stage, When Stuck, Stage or Stuck, or 10x Event Only trigger with manual confirm button." },
				{ category = "Combat", name = "Endless Towers", description = "Auto-climb Goblin, Dungeon, Volcano, Pirate, or Snowy towers with manual enter/leave buttons." },
				{ category = "Combat", name = "Soulstone Trials", description = "Auto Soul Run with stone slotting (Best Rarity, Highest Tier, Highest Share %), safety cash-out margin, and auto-close results." },
				{ category = "Combat", name = "Soul Storm Monitor", description = "Tracks and alerts during active Soul Storms." },
				-- Heroes
				{ category = "Heroes", name = "Auto Level Team", description = "Levels team heroes automatically with cooldown slider and Hold Gold for Goblin Trader option." },
				{ category = "Heroes", name = "Auto Upgrade Abilities", description = "Upgrades hero abilities up to your chosen target level." },
				{ category = "Heroes", name = "Gold Upgrades (12 Branches)", description = "Auto-buys selected Gold upgrade branches including Damage and Battle Speed." },
				{ category = "Heroes", name = "Souls Tree Bulk Buy & Free Reset", description = "Auto-buys selected Souls Tree nodes in bulk and triggers the free 24h Souls reset." },
				{ category = "Heroes", name = "Auto Use Potions", description = "Automatically uses selected standard and rare Tower drop potions." },
				{ category = "Heroes", name = "Auto Roll Grades & Traits", description = "Target a specific hero or equipped team with dynamic refresh until hitting wanted Grades or Traits." },
				-- Gear & Forge
				{ category = "Gear & Forge", name = "Auto Fuse Equipment", description = "Fast batch fusing up to max tier/rarity while skipping rerolled and loadout gear." },
				{ category = "Gear & Forge", name = "Auto Forge Trinkets", description = "Forges selected or equipped trinkets at your target shard chance %." },
				{ category = "Gear & Forge", name = "Auto Scrap Trinkets", description = "Disenchants duplicate trinkets automatically." },
				{ category = "Gear & Forge", name = "Auto Scrap Gear & Stones", description = "Supports OR / AND tier & rarity rules, keeps better-than-worn and rerolled gear, plus manual Scrap Now buttons." },
				{ category = "Gear & Forge", name = "Equipment Auto Reroll", description = "Target by rarity/tier, equipped, or specific pieces, wanted stats, min quality %, auto-lock hits, and skip locked gear." },
				{ category = "Gear & Forge", name = "Gear Reroll Target Slots Filter", description = "Filter rerolling strictly to chosen slots (Helmet, Armor, Belt, Leggings, Boots, Ring, Amulet)." },
				{ category = "Gear & Forge", name = "Skip Covered Slots (Max Per Slot)", description = "Stops spending Souls on slots that already meet target pieces (1-5 per slot) and prioritizes missing slots first." },
				{ category = "Gear & Forge", name = "2x Limit for Rings", description = "Doubles the slot coverage cap for Rings (ring + ring2)." },
				{ category = "Gear & Forge", name = "Count Locked & Skip-Rule Gear as Covered", description = "Counts locked target pieces and active Skip Rule hits toward each slot limit." },
				{ category = "Gear & Forge", name = "Reroll Skip Rules", description = "Create, enable, and delete persistent multi-stat rules that protect rolled gear." },
				{ category = "Gear & Forge", name = "Expeditions", description = "Auto-collect and auto-send across chosen tiers with team hero and below-100% DPS options." },
				{ category = "Gear & Forge", name = "Goblin Trader & Tickets Shop", description = "Auto-buys selected wares by currency and rotating ticket shop offers." },
				{ category = "Gear & Forge", name = "Auto Open Crates", description = "Opens selected crates automatically in x100 batches." },
				-- Rewards
				{ category = "Rewards", name = "Auto Claim All Rewards", description = "Playtime, Quests, Daily (all tiers), Mail, and Offline rewards plus one-click Claim All." },
				{ category = "Rewards", name = "Christmas Event", description = "Auto-claims Xmas quests, auto-opens daily presents, and combined action button." },
				{ category = "Rewards", name = "Code Redeemer", description = "Redeem All known codes or enter and redeem a custom code." },
				-- Webhook
				{ category = "Webhook", name = "Discord Webhook & Test Embed", description = "Connect your Discord Webhook URL and verify with a live test embed." },
				{ category = "Webhook", name = "Hero Roll Alerts", description = "Alerts by minimum rarity or odds (1 in X), Huge/Titanic modifiers, and elemental rolls." },
				{ category = "Webhook", name = "Soulstone Trial Alerts", description = "Reports Soul Run loot filtered by selected rarities." },
				{ category = "Webhook", name = "Storm & Gear Reroll Alerts", description = "Alerts on active storms and equipment reroll stat hits." },
				{ category = "Webhook", name = "Timed Summary Reports", description = "Sends periodic progress summaries at a configurable minute interval." },
				-- Safety
				{ category = "Safety", name = "Multi-Layer Anti-AFK", description = "Prevents idle disconnects cleanly without breaking input." },
				{ category = "Safety", name = "Persistent Auto Hide UI", description = "Boots minimized cleanly with a floating toggle button and saved preference." },
				{ category = "Safety", name = "Auto Execute & Rejoin on Kick", description = "Queues hub reload on server hop/teleport and auto-rejoins after kicks." },
				{ category = "Safety", name = "Timed Rejoin & Server Hop", description = "Scheduled rejoin timer, instant Rejoin, Server Hop, and Low Server hop buttons." },
				{ category = "Safety", name = "Modular FPS Boost & Screen Overlays", description = "Disable scene, battle VFX, damage numbers, roll FX, postFX, terrain, plus White / Black Screen overlays." },
				-- Settings
				{ category = "Settings", name = "Unload Script", description = "Stops all loops, restores FPS/screen overrides, disconnects events, and removes UI cleanly." },
				{ category = "Settings", name = "Interface & Config Profiles", description = "Theme controls and Pluent SaveManager profiles with autoload and autosave." },
				{ category = "Settings", name = "Config Share (PHCFG1)", description = "Copy and import shareable Base64 configs for Discord (auto-excludes webhook, theme, and manager keys)." },
				{ category = "Settings", name = "In-Game PLua Feedback", description = "Send Suggestions or Bug Reports straight to PLua with 60s client cooldown protection." },
			},
		},
	},
}
