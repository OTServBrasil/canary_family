-- Gaia Family server: Kusuma (2026-12-01), Within the Tides Quest (Star-Crossed Lovers). Ours, not upstream: the asura
-- disguised as Candra's friend (archfoe, 20 h). Health, experience, melee, healing, damage modifiers and loot items from
-- TibiaWiki EN; her earth, death and mana drain attacks are ours inside EN's maximum damage; loot chances ours. Look
-- ours: an asura (she is one). Spawned by scripts/family/within_the_tides.lua when someone steps on the energy vein.
local mType = Game.createMonsterType("Kusuma")
local monster = {}

monster.description = "Kusuma"
monster.experience = 9380
monster.outfit = {
	lookType = 150,
	lookHead = 114,
	lookBody = 94,
	lookLegs = 78,
	lookFeet = 79,
	lookAddons = 1,
	lookMount = 0,
}

monster.health = 7650
monster.maxHealth = 7650
monster.race = "blood"
monster.corpse = 21987
monster.speed = 210
monster.manaCost = 0

monster.changeTarget = {
	interval = 4000,
	chance = 10,
}

monster.strategiesTarget = {
	nearest = 100,
}

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	convinceable = false,
	pushable = false,
	rewardBoss = false,
	illusionable = false,
	canPushItems = true,
	canPushCreatures = true,
	staticAttackChance = 80,
	targetDistance = 1,
	runHealth = 0,
	healthHidden = false,
	isBlockable = false,
	canWalkOnEnergy = true,
	canWalkOnFire = false,
	canWalkOnPoison = false,
}

monster.light = {
	level = 0,
	color = 0,
}

monster.voices = {
	interval = 5000,
	chance = 10,
}

monster.loot = {
	{ name = "gold coin", chance = 100000, minCount = 47, maxCount = 259 },
	{ name = "platinum coin", chance = 50000, maxCount = 9 },
	{ name = "ultimate health potion", chance = 25000, minCount = 2, maxCount = 6 },
	{ name = "great spirit potion", chance = 25000, maxCount = 2 },
	{ name = "leaf star", chance = 25000, minCount = 3, maxCount = 10 },
	{ name = "demonic essence", chance = 25000, minCount = 2, maxCount = 3 },
	{ name = "white pearl", chance = 20000, maxCount = 3 },
	{ name = "small emerald", chance = 20000, maxCount = 2 },
	{ name = "golden lotus brooch", chance = 20000 },
	{ name = "peacock feather fan", chance = 20000 },
	{ name = "flask of demonic blood", chance = 15000, maxCount = 4 },
	{ name = "green piece of cloth", chance = 10000 },
	{ name = "soul orb", chance = 10000 },
	{ name = "gold ingot", chance = 5000, maxCount = 3 },
	{ name = "green gem", chance = 5000 },
	{ name = "snakebite rod", chance = 5000 },
	{ name = "muck rod", chance = 5000 },
	{ name = "necrotic rod", chance = 5000 },
	{ id = 3007, chance = 3000 }, -- crystal ring
	{ name = "oriental shoes", chance = 2000 },
	{ name = "terra hood", chance = 2000 },
	{ id = 281, chance = 1000 }, -- giant shimmering pearl (green)
	{ name = "white gem", chance = 1000 },
	{ name = "blue gem", chance = 1000 },
	{ name = "swamplair armor", chance = 500 },
	{ name = "terra legs", chance = 500 },
	{ name = "giant emerald", chance = 300 },
}

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = -100, maxDamage = -365 },
	{ name = "combat", interval = 2000, chance = 15, type = COMBAT_EARTHDAMAGE, minDamage = -300, maxDamage = -710, range = 7, radius = 3, shootEffect = CONST_ANI_EARTH, effect = CONST_ME_GREEN_RINGS, target = true },
	{ name = "combat", interval = 2000, chance = 12, type = COMBAT_DEATHDAMAGE, minDamage = -100, maxDamage = -205, range = 7, shootEffect = CONST_ANI_DEATH, effect = CONST_ME_MORTAREA, target = true },
	{ name = "combat", interval = 2000, chance = 10, type = COMBAT_MANADRAIN, minDamage = -150, maxDamage = -325, length = 5, spread = 0, effect = CONST_ME_ELECTRICALSPARK, target = false },
}

monster.defenses = {
	defense = 50,
	armor = 50,
	{ name = "combat", interval = 2000, chance = 15, type = COMBAT_HEALING, minDamage = 200, maxDamage = 430, effect = CONST_ME_MAGIC_BLUE, target = false },
}

monster.elements = {
	{ type = COMBAT_PHYSICALDAMAGE, percent = 0 },
	{ type = COMBAT_ENERGYDAMAGE, percent = -10 },
	{ type = COMBAT_EARTHDAMAGE, percent = 100 },
	{ type = COMBAT_FIREDAMAGE, percent = -5 },
	{ type = COMBAT_LIFEDRAIN, percent = 0 },
	{ type = COMBAT_MANADRAIN, percent = 0 },
	{ type = COMBAT_DROWNDAMAGE, percent = 0 },
	{ type = COMBAT_ICEDAMAGE, percent = 0 },
	{ type = COMBAT_HOLYDAMAGE, percent = 20 },
	{ type = COMBAT_DEATHDAMAGE, percent = 0 },
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = false },
	{ type = "invisible", condition = true },
	{ type = "bleed", condition = false },
}

mType:register(monster)
