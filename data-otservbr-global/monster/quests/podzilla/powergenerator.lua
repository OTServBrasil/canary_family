-- Gaia Family server (2026-12-03): Powergenerator, The Rise of Podzilla (part 3). Not in upstream Canary v3.6.1.
-- EN/BR: a gold coin thrown on it damages it, then it moves (EN; the script). Ours: look (a strange machine), the number of coins (family numbers).
local mType = Game.createMonsterType("Powergenerator")
local monster = {}

monster.description = "a powergenerator"
monster.experience = 0
monster.outfit = {
	lookTypeEx = 8981,
}

monster.health = 100
monster.maxHealth = 100
monster.race = "energy"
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
	level = 0,
	color = 0,
}

monster.loot = {}

monster.attacks = {}

monster.defenses = {
	defense = 0,
	armor = 0,
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
