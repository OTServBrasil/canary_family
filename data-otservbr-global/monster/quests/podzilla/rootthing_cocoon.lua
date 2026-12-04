-- Gaia Family server (2026-12-03): Rootthing Cocoon, The Rise of Podzilla (part 3). Not in upstream Canary v3.6.1.
-- EN/BR: in the hunting area for two hours after the Crimson Death Blossom's 13 roots are cut; killed, it hatches into one of four creatures (the script). Ours: health, look (a spider egg), it stands still.
local mType = Game.createMonsterType("Rootthing Cocoon")
local monster = {}

monster.description = "a rootthing cocoon"
monster.experience = 0
monster.outfit = {
	lookTypeEx = 181,
}

monster.events = {
	"FamilyPodzillaCocoon",
}

monster.health = 3000
monster.maxHealth = 3000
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
