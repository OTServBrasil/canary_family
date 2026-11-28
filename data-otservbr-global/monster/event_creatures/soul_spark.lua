-- FAMILY: A Pirate's Death to Me (2026-11-28): the upper deck's healer (TibiaWiki EN: 115 health, self-heals very fast, keep it near the Ship Core, it does not cross fire; looks like a wisp).
local mType = Game.createMonsterType("Soul Spark")
local monster = {}

monster.description = "a soul spark"
monster.experience = 0
monster.outfit = {
	lookType = 294,
}

monster.health = 115
monster.maxHealth = 115
monster.race = "undead"
monster.corpse = 0
monster.speed = 150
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
	canWalkOnFire = false,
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
	{ name = "combat", interval = 2000, chance = 50, type = COMBAT_HEALING, minDamage = 40, maxDamage = 80, effect = CONST_ME_MAGIC_BLUE, target = false },
}

monster.elements = {}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "invisible", condition = false },
	{ type = "drunk", condition = true },
}

mType:register(monster)
