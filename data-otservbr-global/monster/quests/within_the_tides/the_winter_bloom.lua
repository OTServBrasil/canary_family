-- Gaia Family server: The Winter Bloom (2026-12-01), Within the Tides Quest. Ours, not upstream: one of the
-- three asuri princesses of the Asura Palace since Tibia 12.90 (archfoe, 20 h). Health (BR and EN: 4,750),
-- experience, attacks, damage modifiers and loot items from TibiaWiki EN; loot also from BR (chances ours
-- from BR's common / semi-rare / rare / very rare groups). Look: the Frost Flower Asura (BR: "treat her as a
-- stronger Frost Flower Asura"). Spawned by scripts/family/within_the_tides.lua when someone enters her
-- room; her swan feather comes from that script too.
local mType = Game.createMonsterType("The Winter Bloom")
local monster = {}

monster.description = "The Winter Bloom"
monster.experience = 9250
monster.outfit = {
	lookType = 150,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 86,
	lookAddons = 3,
	lookMount = 0,
}

monster.health = 4750
monster.maxHealth = 4750
monster.race = "blood"
monster.corpse = 28807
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
	canWalkOnPoison = true,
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
	{ name = "gold coin", chance = 100000, maxCount = 269 },
	{ name = "platinum coin", chance = 50000, maxCount = 8 },
	{ name = "great mana potion", chance = 25000, maxCount = 5 },
	{ name = "great spirit potion", chance = 25000, maxCount = 4 },
	{ name = "golden lotus brooch", chance = 25000 },
	{ name = "peacock feather fan", chance = 25000 },
	{ name = "demonic essence", chance = 5000, maxCount = 2 },
	{ name = "flask of demonic blood", chance = 5000, maxCount = 3 },
	{ name = "northwind rod", chance = 5000 },
	{ id = 3039, chance = 5000 }, -- red gem
	{ name = "small diamond", chance = 5000 },
	{ name = "soul orb", chance = 5000 },
	{ name = "gold ingot", chance = 1000, maxCount = 2 },
	{ id = 3007, chance = 1000 }, -- crystal ring
	{ name = "hailstorm rod", chance = 1000 },
	{ name = "oriental shoes", chance = 1000 },
	{ name = "blue gem", chance = 300 },
	{ name = "crystalline armor", chance = 300 },
	{ name = "white gem", chance = 300 },
}

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -500 },
	{ name = "combat", interval = 2000, chance = 15, type = COMBAT_ICEDAMAGE, minDamage = -200, maxDamage = -275, range = 2, shootEffect = CONST_ANI_ICE, effect = CONST_ME_ICEATTACK, target = true },
	{ name = "combat", interval = 2000, chance = 12, type = COMBAT_DEATHDAMAGE, minDamage = -375, maxDamage = -450, range = 7, radius = 4, shootEffect = CONST_ANI_SUDDENDEATH, effect = CONST_ME_MORTAREA, target = true },
	{ name = "combat", interval = 2000, chance = 12, type = COMBAT_ICEDAMAGE, minDamage = -315, maxDamage = -350, radius = 2, effect = CONST_ME_ICEATTACK, target = false },
	{ name = "combat", interval = 2000, chance = 10, type = COMBAT_MANADRAIN, minDamage = -300, maxDamage = -385, length = 8, spread = 0, effect = CONST_ME_ELECTRICALSPARK, target = false },
	{ name = "speed", interval = 2000, chance = 10, speedChange = -335, radius = 2, effect = CONST_ME_ICEATTACK, target = false, duration = 6000 },
}

monster.defenses = {
	defense = 50,
	armor = 50,
	{ name = "combat", interval = 2000, chance = 15, type = COMBAT_HEALING, minDamage = 300, maxDamage = 375, effect = CONST_ME_MAGIC_BLUE, target = false },
	{ name = "invisible", interval = 2000, chance = 10, duration = 2000, effect = CONST_ME_TELEPORT },
}

monster.elements = {
	{ type = COMBAT_PHYSICALDAMAGE, percent = 0 },
	{ type = COMBAT_ENERGYDAMAGE, percent = 0 },
	{ type = COMBAT_EARTHDAMAGE, percent = 50 },
	{ type = COMBAT_FIREDAMAGE, percent = -10 },
	{ type = COMBAT_LIFEDRAIN, percent = 0 },
	{ type = COMBAT_MANADRAIN, percent = 0 },
	{ type = COMBAT_DROWNDAMAGE, percent = 0 },
	{ type = COMBAT_ICEDAMAGE, percent = 100 },
	{ type = COMBAT_HOLYDAMAGE, percent = 0 },
	{ type = COMBAT_DEATHDAMAGE, percent = 20 },
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = false },
	{ type = "invisible", condition = true },
	{ type = "bleed", condition = false },
}

mType:register(monster)
