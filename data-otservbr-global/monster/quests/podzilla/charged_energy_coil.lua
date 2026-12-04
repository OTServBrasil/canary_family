-- Gaia Family server (2026-12-03): Charged Energy Coil, The Rise of Podzilla (part 3). Not in upstream Canary v3.6.1.
-- EN/BR: hitting it creates an Overload and turns it into an Energy Coil for 60 s (BR; the script). Ours: health, look (an energy field), no attacks.
local mType = Game.createMonsterType("Charged Energy Coil")
local monster = {}

monster.description = "a charged energy coil"
monster.experience = 0
monster.outfit = {
	lookTypeEx = 2122,
}

monster.events = {
	"FamilyPodzillaCoil",
}

monster.health = 100000
monster.maxHealth = 100000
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
