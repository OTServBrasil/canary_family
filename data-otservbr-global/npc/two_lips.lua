-- Gaia Family server: Two Lips (2026-12-02). Ours: not in upstream Canary v3.6.1. A priest of the plant people in
-- Podzilla (TibiaWiki BR 33810,31983,6). It speaks from mind to mind, so only to someone who ate a demon root (EN/BR);
-- its talk is the TibiaWiki BR transcript; the farewell, the lines to someone without a root and the look are ours.
local internalNpcName = "Two Lips"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

-- Look ours (a plant creature; the wikis give no outfit).
npcConfig.outfit = {
	lookType = 120,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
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
	if P.get(player, "RootEaten") < 1 then
		npcHandler:say("<...>", npc, creature)
		return true
	end
	if MsgContains(message, "leader") then
		local line = P.twoLipsLeader(player) -- once: from part 4 on it can give the outfit
		if line then
			npcHandler:say(line, npc, creature)
			return true
		end
	end
	if MsgContains(message, "worth") then
		npcHandler:say(P.twoLipsWorth(player), npc, creature)
		return true
	end
	local lines = chain(P.TWO_LIPS, message)
	if lines then
		npcHandler:say(lines, npc, creature)
	end
	return true
end

-- The greeting depends on the demon root: without it, the plant creature only rustles (ours).
local function greetCallback(npc, creature)
	local player = Player(creature)
	if player and FamilyPodzilla and FamilyPodzilla.get(player, "RootEaten") < 1 then
		npcHandler:setMessage(MESSAGE_GREET, "<The plant creature rustles, but you hear nothing.>")
	else
		npcHandler:setMessage(MESSAGE_GREET, "<greets stranger>")
	end
	return true
end
npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setMessage(MESSAGE_GREET, "<greets stranger>")
npcHandler:setMessage(MESSAGE_FAREWELL, "<...>")
npcHandler:setMessage(MESSAGE_WALKAWAY, "<...>")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
