-- Gaia Family server: Gilmak Copperbeard (2026-12-01). Ours: not in upstream Canary v3.6.1. The dwarf held
-- prisoner in the Asura Palace (32933,32671,5, TibiaWiki BR). Lines from the TibiaWiki BR transcript
-- (name, job, free, palace, demons, faces) and the EN Within the Tides spoiler (naga/nagas). Within the
-- Tides, Of Feathers and Flowers: "nagas" names the three treasure chambers and the feathers.
local internalNpcName = "Gilmak Copperbeard"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

-- Look ours: a dwarf (the BR picture shows a red-bearded dwarf).
npcConfig.outfit = {
	lookType = 160,
	lookHead = 77,
	lookBody = 58,
	lookLegs = 59,
	lookFeet = 114,
	lookAddons = 0,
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player then
		return false
	end
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	if MsgContains(message, "naga") or MsgContains(message, "nagas") then
		npcHandler:say({
			"The nagas? Yes I've heard those perfidious hags talk about them. It seems that they bear a very old grudge against those nagas. Say that they expelled and exiled them from their home. Ha! Who can blame them? ...",
			"As for the treasure chambers, I've overheard something that might be useful to know: To start the search for the first one, you must stand near a dragon skeleton at the tar seas in the Southern Darama Desert, holding a flamingo feather. ...",
			"To find the second one you have to go to the island Folda. Start your search east of the mountains there, holding a swan feather. You may find the third chamber if you start searching north of the cemetery of Stonehome, holding a peacock feather. ...",
			"Please don't ask me what's the thing with the feathers, I have no idea. But those feathers are special, not any feather will work. They are in the possession of the asuri princesses - the Flaming Orchid and the newly arrived Moon Aster and Winter Bloom.",
		}, npc, creature)
		if FamilyTides and Family.withinTheTides and FamilyTides.stage(player) >= 1 then
			FamilyTides.advance(player, 4)
		end
		return true
	elseif MsgContains(message, "faces") then
		npcHandler:say({
			"In truth they are ugly and ill-favoured. And this palace is as foul as the asuri are. ...",
			"Behind its marvellous veneer, it is full of prison cells, torture chambers and even rooms where sacrificial altars await the asuri's emaciated victims. Take care of yourself!",
		}, npc, creature)
		return true
	end
	return true
end

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My name is Gilmak Copperbeard." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'm a dwarf as you may easily see. We have a camp nearby, where my luckier brethren still dwell." })
keywordHandler:addKeyword({ "free" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, unlike me. I'm a prisoner in this palace. I was careless enough to leave our camp in the north alone. So I was easy prey for the damned asuri." })
keywordHandler:addKeyword({ "palace" }, StdModule.say, { npcHandler = npcHandler, text = "At the first glance it is a place of great beauty, filled with riches and luxury, as you certainly have noticed yet. But in truth it is a threshold to hell, full of demons." })
keywordHandler:addKeyword({ "demons" }, StdModule.say, { npcHandler = npcHandler, text = "Yes, the so called asuri. They are demonic creatures who usually hide their faces and appear in the form of a beautiful woman." })

npcHandler:setMessage(MESSAGE_GREET, "Ha! You're still free, lucky you.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell. Take care of yourself!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell. Take care of yourself!")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
