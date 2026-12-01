-- Gaia Family server: Timira (2026-12-01). Ours: not in upstream Canary v3.6.1. Within the Tides, Coastal Concerns: the philosopher
-- after her aggressive form Timira the Many-Headed is defeated (TibiaWiki EN: she only appears then). Not in the
-- NPC spawn list: scripts/family/within_the_tides.lua shows her in the boss room for a minute after the kill.
-- Lines from the TibiaWiki EN/BR transcripts.
local internalNpcName = "Timira"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

-- Look ours (a naga; the wikis give no outfit).
npcConfig.outfit = {
	lookType = 1537,
	lookHead = 79,
	lookBody = 85,
	lookLegs = 86,
	lookFeet = 0,
	lookAddons = 1,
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

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "You saved me!" },
}

keywordHandler:addKeyword({ "attacked" }, StdModule.say, { npcHandler = npcHandler, text = "I'm so terribly sorry! I don't know what happened to me. I wasn't myself. Trapped in my own mind and body." })
keywordHandler:addKeyword({ "trapped" }, StdModule.say, { npcHandler = npcHandler, text = "The asuri were behind it. They used dark magic to curse me. Oh, unfortunate me, how many innocent lives may I have taken? But you saved me! I feel the dark influence fading already. Thank you, noble stranger, I am forever in your debt!" })

npcHandler:setMessage(MESSAGE_GREET, "Oh, what ... has happened? A two-leg? What are you doing here? No, wait ... Oh, no! I attacked you, didn't I?")
npcHandler:setMessage(MESSAGE_FAREWELL, "Thank you again for saving me!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Thank you again for saving me!")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
