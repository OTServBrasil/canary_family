-- FAMILY: A Pirate's Death to Me (2026-11-28): the middle deck's hindrance (TibiaWiki EN/BR: follows you and slows you down, cannot be killed, vanishes on a spectral vortex; looks like a betrayed wraith). Numbers ours.
local mType = Game.createMonsterType("Sloth Wraith")
local monster = {}

monster.description = "a sloth wraith"
monster.experience = 0
monster.outfit = {
	lookType = 233,
}

monster.health = 100
monster.maxHealth = 100
monster.race = "undead"
monster.corpse = 0
monster.speed = 180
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
	targetDistance = 1,
	runHealth = 0,
	healthHidden = false,
	isBlockable = false,
	canWalkOnEnergy = true,
	canWalkOnFire = true,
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
	{ name = "speed", interval = 2000, chance = 40, speedChange = -300, range = 1, effect = CONST_ME_MAGIC_RED, target = true, duration = 6000 },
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
	{ type = "invisible", condition = true },
	{ type = "drunk", condition = true },
}

mType:register(monster)
