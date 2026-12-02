-- Gaia Family server (2026-12-02): Rootthing Buckler, The Rise of Podzilla (Crimson Death Blossom). Not in upstream
-- Canary v3.6.1. TibiaWiki BR: 12,000 health, no experience, neutral to every element, no abilities, no loot, not in
-- the bestiary. Ours: half health (family numbers, Rodrigo 2026-12-01), it does not walk, the look (a rootthing).
local mType = Game.createMonsterType("Rootthing Buckler")
local monster = {}

monster.description = "a rootthing buckler"
monster.experience = 0
monster.outfit = {
	lookType = 1760,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
	lookMount = 0,
}

monster.health = 6000
monster.maxHealth = 6000
monster.race = "venom"
monster.corpse = 48397
monster.speed = 0
monster.manaCost = 0

monster.changeTarget = {
	interval = 4000,
	chance = 0,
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
	staticAttackChance = 100,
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
	{ text = "<KNARRR>", yell = true },
}

monster.loot = {}

monster.attacks = {}

monster.defenses = {
	defense = 0,
	armor = 0,
}

mType:register(monster)
