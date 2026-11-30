-- FAMILY: Too Hot to Handle (2026-11-29): the GNOPS Member of the The Lost Structure mission (Dwelling of the Forgotten; TibiaWiki
-- BR/EN). Ours: upstream had no such NPC; the look is ours. Shown as "GNOPS Member" (one type per warzone). The
-- mission: FamilyTooHot (Too Hot to Handle part 3).
local internalNpcName = "GNOPS Member (Structure)"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = "GNOPS Member"
npcConfig.description = "GNOPS Member"

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 493,
	lookHead = 0,
	lookBody = 76,
	lookLegs = 86,
	lookFeet = 95,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onMove = function(npc, creature, fromPosition, toPosition)
	npcHandler:onMove(npc, creature, fromPosition, toPosition)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

keywordHandler:addKeyword({ "war" }, StdModule.say, { npcHandler = npcHandler, text = "I wish I could accompany you on your mission but i have to stay on my post." }) -- BR
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "You will have to reach a lost structure that has been used as a data storage for the race that once dwelled here. The thing is, the way is blocked by rubbish and stone. We provided you some hammers that should be able to get you through. Here's the catch though, the special hammers will crumble after a time. The only way to keep them stable AND operationable is, to use them on the firelings in the cave. The thing is, there ARE NO firelings in said cave. But you're in luck as if you hurt the local lavalings enough, they turn into firelings! Don't kill 'em tough. Only when they are heated that way, they have the power to crush the rubble in the cave. You might encounter other obstacles on your way and have to find a way to get past them. Perhaps detonate one of the local critters close to it. Whatever you do though, don't set any deadly heat free or it will toast you! Oh, and if you ever catch fire, make sure to use the douser we installed. Cutting edge gnomish crystalogy! Sounds easy enough, eh?" }) -- BR

npcHandler:setMessage(MESSAGE_GREET, "Hello! Welcome to the {war} soldier!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.") -- ours
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.") -- ours
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
