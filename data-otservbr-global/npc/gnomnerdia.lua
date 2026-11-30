-- FAMILY: Too Hot to Handle (2026-11-29): Gnomnerdia (Grotto of the Lost, Waxworker; TibiaWiki BR/EN). Ours: upstream had no such NPC; the
-- look is ours. The mission: FamilyTooHot.wax.
local internalNpcName = "Gnomnerdia"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 493,
	lookHead = 113,
	lookBody = 94,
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

keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Right now I am trying to find the melting point of this wax but it's very exhausting to keep the fire going and supply enough of the substance. I really need some {help}." }) -- BR
keywordHandler:addKeyword({ "fire" }, StdModule.say, { npcHandler = npcHandler, text = "You need to keep the fire going. Best is to add firewood every other twenty seconds and the wax needs to be added every other 30 seconds." }) -- BR
keywordHandler:addKeyword({ "samples" }, StdModule.say, { npcHandler = npcHandler, text = "The wax can only be collected at certain times. Black blisters show where to pick up some pieces." }) -- BR
keywordHandler:addKeyword({ "failure" }, StdModule.say, { npcHandler = npcHandler, text = "If you fail to keep to the strict time schedule, my research will be for nothing!" }) -- BR
keywordHandler:addKeyword({ "worth" }, StdModule.say, { npcHandler = npcHandler, text = "In case you do succeed to help me I will make sure to help you, too. I do happen to have some of the artefacts you need!" }) -- BR
keywordHandler:addKeyword({ "help" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Maybe you could actually help me! It's a bit complicated though. Someone needs to tend to the {fire} while someone else needs to find {samples}. There is not much room for {failure} but I will make it {worth} your time! If you think you can do what needs to be done got to my study with this teleport here.",
}) -- BR ("this lever here": our study is behind the teleport)

npcHandler:setMessage(MESSAGE_GREET, "Hi |PLAYERNAME|")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.") -- ours
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.") -- ours
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
