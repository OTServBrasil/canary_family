-- Gaia Family server: Atui (2026-12-02). Ours: not in upstream Canary v3.6.1. Doctor Marrow's escaped victim inside
-- Podzilla (TibiaWiki BR 33833,32012,7). His whole talk is the TibiaWiki BR transcript of The Rise of Podzilla; the
-- farewell and the look are ours.
local internalNpcName = "Atui"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

-- Look ours (a fused beast-man; the wikis give no outfit).
npcConfig.outfit = {
	lookType = 1301,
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
	if MsgContains(message, "help") then
		local lines = P.atuiHelp(player)
		if lines then
			npcHandler:say(lines, npc, creature)
		end
		return true
	end
	local lines = chain(P.ATUI, message)
	if lines then
		npcHandler:say(lines, npc, creature)
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Be greeted at this forsaken place!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Take care. Marrow must pay!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Take care. Marrow must pay!")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
