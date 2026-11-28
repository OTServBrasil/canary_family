-- FAMILY: A Pirate's Death to Me (2026-11-28): Smaralda, the fortune teller south of the Thais lighthouse (TibiaWiki EN
-- position and transcripts, BR lines). Ours: upstream had no such NPC; her look (an old woman in a dark dress) is ours.
-- Her talk is in lib/others/family_pirate_death.lua (FamilyPirateDeath.smaralda).
local internalNpcName = "Smaralda"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

npcConfig.outfit = {
	lookType = 140,
	lookHead = 95,
	lookBody = 94,
	lookLegs = 94,
	lookFeet = 114,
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
	if FamilyPirateDeath and npcHandler:checkInteraction(npc, creature) and FamilyPirateDeath.smaralda(npc, creature, message, npcHandler) then
		return
	end
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Smaralda." }) -- ours

npcHandler:setMessage(MESSAGE_GREET, "Welcome, child. Have you come for a {soul seeing}, or to {join} the captain's crew?") -- ours
npcHandler:setMessage(MESSAGE_FAREWELL, "May the spirits guide you.") -- ours
npcHandler:setMessage(MESSAGE_WALKAWAY, "May the spirits guide you.") -- ours
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
