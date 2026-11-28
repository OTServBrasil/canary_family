-- FAMILY: A Pirate's Death to Me (2026-11-28): the soul of the spectral ship on the upper deck (TibiaWiki EN: looks like a magic forcefield, stands still, the ship dies with it). Health ours; the journey script damages it and the Soul Spark heals it.
local mType = Game.createMonsterType("Ship Core")
local monster = {}

monster.description = "the ship core"
monster.experience = 0
monster.outfit = {
	lookTypeEx = 1949,
}

monster.health = 1000
monster.maxHealth = 1000
monster.race = "undead"
monster.corpse = 0
monster.speed = 0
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
	attackable = false,
	hostile = false,
	convinceable = false,
	pushable = false,
	rewardBoss = false,
	illusionable = false,
	canPushItems = false,
	canPushCreatures = false,
	staticAttackChance = 90,
	targetDistance = 1,
	runHealth = 0,
	healthHidden = false,
	isBlockable = false,
	canWalkOnEnergy = true,
	canWalkOnFire = true,
	canWalkOnPoison = true,
}

monster.light = {
	level = 4,
	color = 203,
}

monster.voices = {
	interval = 5000,
	chance = 10,
}

monster.loot = {}

monster.attacks = {
}

monster.defenses = {
	defense = 10,
	armor = 10,
	mitigation = 0.00,
}

monster.elements = {}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "invisible", condition = false },
	{ type = "drunk", condition = true },
}

mType:register(monster)
