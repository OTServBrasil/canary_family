-- Gaia Family server (2026-12-02): The Bloom, The Rise of Podzilla (Protect the Bloom). Not in upstream Canary v3.6.1.
-- TibiaWiki BR: 50 health, no experience; it loses one point for each Invader Bug that reaches it (the script does that). Ours: look (a white flower), it cannot be attacked.
local mType = Game.createMonsterType("The Bloom")
local monster = {}

monster.description = "the bloom"
monster.experience = 0
monster.outfit = {
	lookTypeEx = 102,
}

monster.health = 50
monster.maxHealth = 50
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
