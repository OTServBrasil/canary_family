-- Gaia Family server: Gunther (2026-12-02). Ours: not in upstream Canary v3.6.1. He starts The Rise of Podzilla in
-- Edron (TibiaWiki BR 33172,31778,7). His talk is the TibiaWiki BR transcript, his spontaneous phrases TibiaWiki EN's;
-- the line after a "no", the reminder and the look are ours.
local internalNpcName = "Gunther"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

-- Look ours (the wikis give no outfit).
npcConfig.outfit = {
	lookType = 128,
	lookHead = 58,
	lookBody = 43,
	lookLegs = 38,
	lookFeet = 76,
	lookAddons = 0,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "They have to believe me!" },
	{ text = "What a mess." },
	{ text = "Oh my!" },
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
local topics = {}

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

local function chain(list, message)
	for _, e in ipairs(list) do
		if MsgContains(message, e[1]) then
			return e[2]
		end
	end
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local P = FamilyPodzilla
	if not (P and P.enabled()) then
		return true
	end
	local id = player:getId()
	if topics[id] == 1 then
		topics[id] = nil
		if MsgContains(message, "yes") then
			if P.get(player, "Questline") < 1 then
				P.set(player, "Questline", 1)
			end
			npcHandler:say("I knew you had it in you! Please hurry, talk to the captain and tell him Gunther sent you!", npc, creature)
		else
			npcHandler:say("Then I have to find braver souls. They have to believe me!", npc, creature)
		end
		return true
	end
	if MsgContains(message, "souls") then
		if P.get(player, "Questline") >= 1 then
			npcHandler:say("Hurry, talk to Captain Seahorse at the harbour and tell him Gunther sent you!", npc, creature)
			return true
		end
		npcHandler:say("Say, will you be one of the heroes to save the day? Yes or no?", npc, creature)
		topics[id] = 1
		return true
	end
	local lines = chain(P.GUNTHER, message)
	if lines then
		npcHandler:say(lines, npc, creature)
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Greetings adventurer!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell, adventurer. They have to believe me!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell, adventurer. They have to believe me!")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
