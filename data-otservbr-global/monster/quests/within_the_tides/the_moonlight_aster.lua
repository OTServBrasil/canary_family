-- Gaia Family server: The Moonlight Aster (2026-12-01), Within the Tides Quest. Ours, not upstream: one of
-- the three asuri princesses of the Asura Palace since Tibia 12.90 (archfoe, 20 h). Health, experience,
-- attacks, damage modifiers and loot items from TibiaWiki EN; loot also from BR (chances ours from BR's
-- common / semi-rare / rare groups). Look: the Midnight Asura (BR: "treat her as a stronger Midnight
-- Asura"; EN picture). Spawned by scripts/family/within_the_tides.lua when someone enters her room;
-- her peacock feather comes from that script too.
local mType = Game.createMonsterType("The Moonlight Aster")
local monster = {}

monster.description = "The Moonlight Aster"
monster.experience = 9250
monster.outfit = {
	lookType = 150,
	lookHead = 0,
	lookBody = 114,
	lookLegs = 90,
	lookFeet = 90,
	lookAddons = 3,
	lookMount = 0,
}

monster.health = 4500
monster.maxHealth = 4500
monster.race = "blood"
monster.corpse = 21988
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
	{ name = "gold coin", chance = 100000, maxCount = 300 },
	{ name = "platinum coin", chance = 50000, maxCount = 7 },
	{ name = "great mana potion", chance = 25000, maxCount = 3 },
	{ name = "great spirit potion", chance = 25000, maxCount = 4 },
	{ name = "ultimate health potion", chance = 25000, maxCount = 3 },
	{ name = "demonic essence", chance = 25000 },
	{ name = "blue crystal shard", chance = 25000 },
	{ name = "golden lotus brooch", chance = 25000 },
	{ name = "peacock feather fan", chance = 25000 },
	{ name = "silver brooch", chance = 25000 },
	{ name = "silver amulet", chance = 25000 },
	{ name = "small sapphire", chance = 15000 },
	{ name = "gold ingot", chance = 5000, maxCount = 2 },
	{ name = "blue gem", chance = 5000 },
	{ name = "flask of demonic blood", chance = 5000 },
	{ name = "moonlight rod", chance = 5000 },
	{ name = "necrotic rod", chance = 5000 },
	{ name = "oriental shoes", chance = 5000 },
	{ name = "tribal mask", chance = 5000 },
	{ name = "wand of cosmic energy", chance = 5000 },
	{ name = "yellow gem", chance = 5000 },
	{ name = "black pearl", chance = 1000 },
	{ name = "blue robe", chance = 1000 },
	{ name = "skullcracker armor", chance = 1000 },
	{ name = "spellbook of mind control", chance = 1000 },
	{ name = "white gem", chance = 1000 },
}

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -225 },
	{ name = "combat", interval = 2000, chance = 15, type = COMBAT_MANADRAIN, minDamage = -313, maxDamage = -345, length = 6, spread = 0, effect = CONST_ME_ELECTRICALSPARK, target = false },
	{ name = "combat", interval = 2000, chance = 15, type = COMBAT_DEATHDAMAGE, minDamage = -150, maxDamage = -225, range = 7, radius = 3, shootEffect = CONST_ANI_DEATH, effect = CONST_ME_MORTAREA, target = true },
	{ name = "condition", type = CONDITION_CURSED, interval = 2000, chance = 10, minDamage = -100, maxDamage = -100, range = 7, shootEffect = CONST_ANI_DEATH, effect = CONST_ME_SMALLCLOUDS, target = true },
	{ name = "combat", interval = 2000, chance = 10, type = COMBAT_DEATHDAMAGE, minDamage = -100, maxDamage = -200, radius = 4, effect = CONST_ME_MORTAREA, target = false },
	{ name = "speed", interval = 2000, chance = 10, speedChange = -335, radius = 2, effect = CONST_ME_BLACKSMOKE, target = false, duration = 6000 },
}

monster.defenses = {
	defense = 50,
	armor = 50,
	{ name = "combat", interval = 2000, chance = 15, type = COMBAT_HEALING, minDamage = 381, maxDamage = 426, effect = CONST_ME_MAGIC_BLUE, target = false },
	{ name = "invisible", interval = 2000, chance = 10, duration = 2000, effect = CONST_ME_TELEPORT },
}

monster.elements = {
	{ type = COMBAT_PHYSICALDAMAGE, percent = 0 },
	{ type = COMBAT_ENERGYDAMAGE, percent = -10 },
	{ type = COMBAT_EARTHDAMAGE, percent = -10 },
	{ type = COMBAT_FIREDAMAGE, percent = 10 },
	{ type = COMBAT_LIFEDRAIN, percent = 0 },
	{ type = COMBAT_MANADRAIN, percent = 0 },
	{ type = COMBAT_DROWNDAMAGE, percent = 0 },
	{ type = COMBAT_ICEDAMAGE, percent = 15 },
	{ type = COMBAT_HOLYDAMAGE, percent = 0 },
	{ type = COMBAT_DEATHDAMAGE, percent = 100 },
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = false },
	{ type = "invisible", condition = true },
	{ type = "bleed", condition = false },
}

mType:register(monster)
