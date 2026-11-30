-- FAMILY: Too Hot to Handle (2026-11-29): the GNOPS Member of the Lava Fishing mission (Dwelling of the Forgotten; TibiaWiki
-- BR/EN). Ours: upstream had no such NPC; the look is ours. Shown as "GNOPS Member" (one type per warzone). The
-- mission: FamilyTooHot (Too Hot to Handle part 3).
local internalNpcName = "GNOPS Member (Fishing)"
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
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "You will have to fish in lava pools for lost data crystals. You'll be provided with appropriate fishing rods. Kill the instable fire there to get something heat resistant and sticky as some kind of bait. The good spots to fish at can be recognized by flames on the lava! Be aware of the lava eruptions that occur regularly. You'll have to find some cover to be save. Bad news is, there IS no natural cover in the cave! Perhaps you can use the remains of some critters as a makeshift obstacle. The data collector crystal that we provided will acquire the stored information of data crystal on its own." }) -- BR

npcHandler:setMessage(MESSAGE_GREET, "Hello! Welcome to the {war} soldier!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.") -- ours
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.") -- ours
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
