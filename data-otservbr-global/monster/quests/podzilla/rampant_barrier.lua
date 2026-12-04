-- Gaia Family server (2026-12-03): Rampant Barrier, The Rise of Podzilla (part 4). Not in upstream Canary v3.6.1.
-- EN/BR: trees on the south way of The Rootkraken's arena that only the corrupted energy of the writhing masses
-- breaks (the script counts the hits). Ours: look (a dead tree), the three hits.
local mType = Game.createMonsterType("Rampant Barrier")
local monster = {}

monster.description = "a rampant barrier"
monster.experience = 0
monster.outfit = {
	lookTypeEx = 3623,
}

monster.health = 1000
monster.maxHealth = 1000
monster.race = "venom"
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

monster.attacks = {
}

monster.defenses = {
	defense = 30,
	armor = 30,
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
