-- Gaia Family server (2026-12-03): Pupated Rootthing, The Rise of Podzilla (part 3). Not in upstream Canary v3.6.1.
-- EN: 15,000 health, no experience; 20 kills for Symbiosis. Ours: half health (family numbers), attacks, look (a rootthing in green).
local mType = Game.createMonsterType("Pupated Rootthing")
local monster = {}

monster.description = "a pupated rootthing"
monster.experience = 0
monster.outfit = {
	lookType = 1760,
	lookHead = 82,
	lookBody = 82,
	lookLegs = 82,
	lookFeet = 82,
	lookAddons = 0,
}

monster.events = {
	"FamilyPodzillaPupated",
}

monster.health = 7500
monster.maxHealth = 7500
monster.race = "venom"
monster.corpse = 0
monster.speed = 200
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
	{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -400 },
	{ name = "combat", interval = 2000, chance = 20, type = COMBAT_EARTHDAMAGE, minDamage = -200, maxDamage = -400, range = 7, shootEffect = CONST_ANI_EARTH, effect = CONST_ME_GREEN_RINGS, target = true },
}

monster.defenses = {
	defense = 40,
	armor = 40,
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
