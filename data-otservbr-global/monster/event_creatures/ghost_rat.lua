-- FAMILY: A Pirate's Death to Me (2026-11-28): the lower deck's rats (TibiaWiki EN: they run very fast from players, make them drunk and chew holes; only the ghost duster gets rid of them). Health, speed ours; it looks like a rat (EN).
local mType = Game.createMonsterType("Ghost Rat")
local monster = {}

monster.description = "a ghost rat"
monster.experience = 0
monster.outfit = {
	lookType = 21,
}

monster.health = 50
monster.maxHealth = 50
monster.race = "undead"
monster.corpse = 0
monster.speed = 600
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
	hostile = true,
	convinceable = false,
	pushable = false,
	rewardBoss = false,
	illusionable = false,
	canPushItems = false,
	canPushCreatures = false,
	staticAttackChance = 90,
	targetDistance = 4,
	runHealth = 50,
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

monster.loot = {}

monster.attacks = {
	{ name = "drunk", interval = 3000, chance = 30, range = 1, target = true, duration = 6000 },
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
