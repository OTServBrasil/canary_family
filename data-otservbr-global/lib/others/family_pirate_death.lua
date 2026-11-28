-- Gaia Family server: A Pirate's Death to Me (2026-11-28), the ghost captain's world task. Ours: upstream had only the
-- Spectral Scum creature and the four achievements; Smaralda, the other creatures, the ship, the raids and the
-- whole journey were missing.
--
-- Sources: TibiaWiki BR "A Pirate's Death to Me" (the steps, the decks, the rewards, the messages); TibiaWiki EN
-- "A Pirate's Death to Me/Spoiler" (40 ship points, the damages and their messages, 2 + 5 minutes, the decks),
-- "Smaralda/Transcripts", the creature and item pages.
--
-- Rodrigo agreed (2026-11-28), family version:
-- * any time (Tibia: Fridays between the 18th and 23rd): Smaralda always stands south of the Thais lighthouse and
--   the Spectral Scum raid the four towns every two hours (BR/EN), the first soon after startup (ours);
-- * one or two players with any soul mark (Tibia: four with the same mark); the three decks' dangers come
--   slower and take turns so one or two can run between the decks (every interval below is ours);
-- * 5 Spectral Scum per player and per journey (both wikis);
-- * 10 won journeys (Tibia: 50 a month) give the 5 days of +10% experience from the undead (BR/EN list); the
--   achievements keep the wiki counts (1, 5, 10, 50);
-- * the ship is ours (tools/family/otbm/ghost_ship.py), Smaralda's house is not built: her crystal ball stands
--   on a table next to her (ours).
--
-- Loaded from lib/others/load.lua.

FamilyPirateDeath = {
	TOPIC = 5401,
	bag = 12237, duster = 12123, kit = 12128, hole = 12236, flameId = 12134, poisonField = 2121,
	pirateBag = 5927, surprise = 14751, platinum = 3035,
	smaraldaSpot = Position(32235, 32295, 7),
	table = Position(32236, 32292, 7), -- ours
	back = Position(32235, 32297, 7), -- where the crew returns (ours)
	room = Position(32193, 32312, 13), room_exit = Position(32191, 32313, 13),
	switches = { Position(32192, 32310, 13), Position(32193, 32310, 13), Position(32194, 32310, 13), Position(32195, 32310, 13) },
	lever = Position(32193, 32308, 13),
	arrival = Position(32204, 32306, 12),
	deck = { x1 = 32201, y1 = 32301, x2 = 32209, y2 = 32319 },
	telescopes = {
		bow = Position(32205, 32301, 12), stern = Position(32205, 32319, 12),
		starboard = Position(32209, 32310, 12), port = Position(32201, 32310, 12),
	},
	core = Position(32205, 32310, 12),
	flame = Position(32201, 32310, 13),
	charge = Position(32202, 32310, 13),
	shrines = { fire = Position(32205, 32301, 13), energy = Position(32205, 32319, 13), earth = Position(32209, 32310, 13) },
	vortexes = { Position(32204, 32305, 13), Position(32207, 32307, 13), Position(32203, 32313, 13), Position(32206, 32315, 13), Position(32208, 32314, 13) },
	grates = { Position(32203, 32306, 13), Position(32206, 32309, 13), Position(32204, 32316, 13), Position(32207, 32312, 13) },
	chest = Position(32209, 32301, 14), wardrobe = Position(32208, 32301, 14),
	shipHealth = 40, -- EN
	prepare = 120, journey = 300, -- seconds (EN: 2 minutes, then 5)
	-- ours, slower for one or two players
	batEvery = 45, batTime = 20, batDamage = 15, -- EN damage
	coreEvery = 10, coreHit = 60, sparkHeal = 120, coreDamage = 12,
	flameTime = 75, flameDamage = 10, flameOut = 15, chargeTime = 45, -- EN damage
	wraithEvery = 70, wraithMax = 2,
	ratEvery = 35, ratMax = 3, holeEvery = 25, holeTime = 30, holeDamage = 4, -- EN damage
	scumRaidEvery = 2 * 60 * 60, scumFirst = 10 * 60, scumWaves = 3, scumWaveGap = 5 * 60, scumPerTown = 4, scumLife = 30 * 60,
	worldGoal = 10, bonusDays = 5, bonusPercent = 10,
	undead = {
		"Ghoul", "Skeleton", "Demon Skeleton", "Ghost", "Mummy", "Vampire", "Banshee", "Lich", "Crypt Shambler", "Bonebeast",
		"Pirate Skeleton", "Pirate Ghost", "Undead Dragon", "Lost Soul", "Betrayed Wraith", "Spectre", "Skeleton Warrior",
		"Grim Reaper", "Vampire Bride", "Zombie", "Undead Mine Worker", "Souleater", "Undead Cavebear",
	},
	marks = { "ARROW", "ROCK", "ROPE", "RUNE", "TORCH" }, -- EN
	elements = {
		{ name = "fire", outfit = 49, effect = CONST_ME_FIREAREA },
		{ name = "energy", outfit = 293, effect = CONST_ME_ENERGYAREA },
		{ name = "earth", outfit = 301, effect = CONST_ME_GREEN_RINGS },
	},
}

local P = FamilyPirateDeath
local store = kv.scoped("family-pirate-death")

-- the crew by creature id (the self-test puts fake players here)
function P.player(cid)
	return Player(cid)
end

local function S()
	return Storage.Quest.U8_7.APiratesDeathToMe
end
P.S = S

function P.get(player, key)
	return math.max(0, player:getStorageValue(S()[key]))
end

function P.set(player, key, value)
	player:setStorageValue(S()[key], value)
end

local function say(npcHandler, npc, creature, text)
	npcHandler:say(text, npc, creature)
	return true
end

P.undeadSet = {}
for _, n in ipairs(P.undead) do
	P.undeadSet[n:lower()] = true
end

-- the world's journeys and the undead bonus (global KV)
function P.worldJourneys()
	return store:get("journeys") or 0
end

function P.bonusUntil()
	return store:get("bonus-until") or 0
end

-- ---------------------------------------------------------------- Smaralda

local MARK_TEXT = {
	ROCK = { -- EN
		"You are marked by the ROCK. Stoical you will endure the hazards around you. Take your time, wait and endure. ...",
		"Problems will come and go as the seasons do without your interference. In the end, against all odds, you will still be there. Be patient, be strong, be resilient. ...",
		"Be aware though that in the long run it is not a single event of great pressure that might crush you, but the steady wearing of your strength by forces that might go mostly unnoticed but are as persistent as yourself.",
	},
	ARROW = { -- BR
		"You are marked by the ARROW. In this cycle you will have one driving goal that overshadows all. You will try to move towards this goal as swiftly and directly as possible. ...",
		"Keep your focus and your success will be inevitable. Be warned though, your focus might leave you ignorant for other things around you that might require your attention.",
	},
	ROPE = "You are marked by the ROPE. In this cycle you will be the one who binds others together. Hold on tight and others will hold on to you.", -- ours
	RUNE = "You are marked by the RUNE. In this cycle hidden knowledge will guide your hand. Trust the signs, even when others do not see them.", -- ours
	TORCH = "You are marked by the TORCH. In this cycle you will light the way for others. Burn bright, but beware that a flame can burn out.", -- ours
}

local LORE = { -- EN transcripts
	job = { "My endeavours of the past are unimportant. I'm nothing but an old woman that sometimes dabbles with the mystic arts. ...", "Now I'm just a fortuneteller and sometimes a helper of fate. And I know a few old stories." },
	["old stories"] = "Of all stories that I could tell, there is only one that is of importance in these days. This is the story about the old pirate.",
	["mourning isles"] = { "These isles seemed to be cursed by the gods even before the first living beings arrived there. Since then they've had a history of pain, treachery and desolation. But the lure of its treasures is still strong. ...", "Many would try to brave the undead inhabitants of the isles to rob them of their treasure but there is no ship of the living that can still reach the isles." },
	pirate = { "The good old captain was never one of the evil bandits of the seas but a gentleman robber who actually fought for freedom and against slavery. ...", "Of all the things, good or bad he did in his life, the most fateful was a promise he made to his people to bring back a holy icon that other pirates had robbed while he was away. ...", "He tracked the icon to the Mourning Isles but there he met his cruel fate and died without fulfilling his promise." },
	ship = { "No ordinary ship can hope to reach the legendary Mourning Isles. But there is one ship that could do it! It is the ship of the old pirate. ...", "In these days he is looking for a crew of mortals to help him end his self-imposed curse." },
	spirit = {
		"There are spirits all around us. Some are close to the world of the living, some are far away. Some of them sympathize with our trials and sense some kind of familiarity to us. ...",
		"These spirits attach themselves to us for a period of time when they feel that our fate corresponds with certain aspects of their own. I learned how to visualise those spirits and therefore can say a bit about the future that might await you. ...",
		"Even more, I connected those spirits to a certain symbolism to make the concept more accessible. I learned that people that share the same symbols are somehow connected by fate. ...",
		"We can use this fact to help the captain to find his crew. He needs people who are connected to each other to help him in his quest.",
	},
	curse = {
		"The old pirate made a promise to return an icon from the Mourning Isles. A promise he could not fulfil. ...",
		"Again and again he is looking for helpers that will allow him to summon his ship to this world and reach these cursed isles to finally find that icon. ...",
		"You might be able to help him, but only after my soul seeing reveals which spirit mark will govern your life for the next cycle.",
	},
}

function P.smaralda(npc, creature, message, npcHandler)
	if not Family.pirateDeath then
		return false
	end
	local player = creature and creature:getPlayer()
	if not player then
		return false
	end
	local id = player:getId()
	local topic = npcHandler:getTopic(id)
	if topic >= P.TOPIC and topic <= P.TOPIC + 2 then
		npcHandler:setTopic(id, 0)
		if not MsgContains(message, "yes") then
			return say(npcHandler, npc, creature, "As you wish. Fate will wait.") -- ours
		end
		if topic == P.TOPIC then
			npcHandler:setTopic(id, P.TOPIC + 1)
			return say(npcHandler, npc, creature, "So let me have a look into your soul my young friend. Are you sure you are prepared for your fate?")
		elseif topic == P.TOPIC + 1 then
			local mark = P.get(player, "Mark")
			if mark == 0 then
				mark = math.random(#P.marks)
				P.set(player, "Mark", mark)
			end
			player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
			return say(npcHandler, npc, creature, MARK_TEXT[P.marks[mark]])
		end
		player:addItem(P.bag, 1)
		P.set(player, "Scum", 0)
		P.set(player, "Joined", 1)
		return say(npcHandler, npc, creature, {
			"A wise decision. Take this scum bag and catch some of the spectral scum that haunts certain towns. ...",
			"If you have caught five of them AND know your spirit mark, you may use my crystal ball to reach the old pirate captain in the netherworld.",
		})
	end
	if MsgContains(message, "soul seeing") or MsgContains(message, "soul") then
		npcHandler:setTopic(id, P.TOPIC)
		return say(npcHandler, npc, creature, {
			"Even if I reveal to you the spirit mark that I see on you, there will be another task before you can join the captain's crew. ...",
			"Do you wish to know what kind of spirit is attached to your soul for this cycle?",
		})
	end
	if MsgContains(message, "join") then
		if P.get(player, "Mark") == 0 then
			npcHandler:setTopic(id, P.TOPIC)
			return say(npcHandler, npc, creature, {
				"To join the crew of the captain you first have to know your spirit mark. ...",
				"Do you wish to know what kind of spirit is attached to your soul for this cycle?",
			})
		end
		if P.get(player, "Scum") >= 5 then
			P.set(player, "Ready", 1)
			return say(npcHandler, npc, creature, {
				"Now that you have captured enough of the spectral scum you may use my crystal ball to meet the captain. ...",
				"But keep in mind that you need someone at your side, or a steady heart, to keep the ship afloat. ...", -- ours (family: one or two of you)
				"Whenever you want to use the crystal ball again you need to capture five spectral scum again.",
			})
		end
		if P.get(player, "Joined") > 0 and player:getItemCount(P.bag) > 0 then
			return say(npcHandler, npc, creature, string.format("You have caught %d of the five spectral scum. Use my scum bag on them.", P.get(player, "Scum"))) -- ours
		end
		npcHandler:setTopic(id, P.TOPIC + 2)
		return say(npcHandler, npc, creature, {
			"To join the crew of the captain on a journey you will have to prove you are worthy. ...",
			"You will have to catch some of the spectral scum for me. Are you willing to do that?",
		})
	end
	if MsgContains(message, "journeys") or MsgContains(message, "journey") or MsgContains(message, "successful") then
		return say(npcHandler, npc, creature, string.format("This world was successful in %d journeys. %d journeys are necessary to give the captain some peace for a while.", P.worldJourneys(), P.worldGoal)) -- EN (family goal: 10)
	end
	if MsgContains(message, "trade") or MsgContains(message, "scum bag") then
		if player:getItemCount(P.bag) > 0 then
			return say(npcHandler, npc, creature, "You still have your scum bag.") -- ours
		end
		if not player:removeMoneyBank(500) then
			return say(npcHandler, npc, creature, "A new scum bag costs 500 gold. Come back when you can pay for it.") -- ours (EN: 500 gold)
		end
		player:addItem(P.bag, 1)
		P.set(player, "Scum", 0)
		return say(npcHandler, npc, creature, "Here is a new scum bag. Do not lose it again.") -- ours
	end
	for word, text in pairs(LORE) do
		if MsgContains(message, word) then
			return say(npcHandler, npc, creature, text)
		end
	end
	return false
end

-- ---------------------------------------------------------------- the scum

function P.useBag(player, item, target)
	if type(target) ~= "userdata" or not target.isCreature or not target:isCreature() or not target:isMonster() or target:getName() ~= "Spectral Scum" then
		return false
	end
	local pos = target:getPosition()
	target:remove()
	pos:sendMagicEffect(CONST_ME_POFF)
	local n = P.get(player, "Scum")
	if n >= 5 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your scum bag is already full.") -- ours (EN: a full bag still removes them)
		return true
	end
	n = n + 1
	P.set(player, "Scum", n)
	if n >= 5 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have caught enough spectral scum! Return to Smaralda.") -- ours
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format("You have caught a spectral scum (%d/5).", n)) -- ours
	end
	return true
end

-- raids: every two hours, three waves five minutes apart in Thais, Carlin, Ab'Dendriel and Liberty Bay (BR/EN)
P.towns = { "Thais", "Carlin", "Ab'Dendriel", "Liberty Bay" }
P.scum = {}

local function freeNear(center, radius)
	for _ = 1, 30 do
		local p = Position(center.x + math.random(-radius, radius), center.y + math.random(-radius, radius), center.z)
		local t = Tile(p)
		if t and t:getGround() and not t:hasFlag(TILESTATE_BLOCKSOLID) and not t:hasFlag(TILESTATE_PROTECTIONZONE) and not t:hasFlag(TILESTATE_FLOORCHANGE) and not t:getTopCreature() then
			return p
		end
	end
end

function P.scumWave()
	for _, name in ipairs(P.towns) do
		local town = Town(name)
		local temple = town and town:getTemplePosition()
		if temple then
			for _ = 1, P.scumPerTown do
				local p = freeNear(temple, 12)
				local m = p and Game.createMonster("Spectral Scum", p, false, true)
				if m then
					P.scum[#P.scum + 1] = m:getId()
					local mid = m:getId()
					addEvent(function()
						local c = Creature(mid)
						if c then
							c:remove()
						end
					end, P.scumLife * 1000)
				end
			end
		end
	end
end

function P.scumRaid()
	if not Family.pirateDeath then
		return
	end
	Game.broadcastMessage("Spectral scum is invading the towns! Ask a fortune teller for help!", MESSAGE_EVENT_ADVANCE) -- EN
	for wave = 0, P.scumWaves - 1 do
		addEvent(P.scumWave, wave * P.scumWaveGap * 1000 + 1)
	end
end

-- the crystal ball and the boarding room
function P.useBall(player)
	if P.get(player, "Ready") == 0 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The crystal ball stays dark. Ask Smaralda to join the captain's crew.") -- ours
		return true
	end
	player:teleportTo(P.room)
	P.room:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

function P.leaveRoom(player)
	player:teleportTo(P.back)
	P.back:sendMagicEffect(CONST_ME_TELEPORT)
end

-- ---------------------------------------------------------------- the journey

P.state = nil

local function crewMessage(text, kind)
	if not P.state then
		return
	end
	for _, cid in ipairs(P.state.crew) do
		local p = P.player(cid)
		if p then
			p:sendTextMessage(kind or MESSAGE_EVENT_ADVANCE, text)
		end
	end
end
P.crewMessage = crewMessage

local function onDeck(pos)
	local d = P.deck
	return pos.x >= d.x1 - 1 and pos.x <= d.x2 + 1 and pos.y >= d.y1 - 1 and pos.y <= d.y2 + 1 and pos.z >= 12 and pos.z <= 14
end

function P.damage(amount, text)
	local s = P.state
	if not s or not s.sailing then
		return
	end
	s.health = s.health - amount
	crewMessage(text .. string.format(" (%d of %d left)", math.max(0, s.health), P.shipHealth))
	if s.health <= 0 then
		P.finish(false)
	end
end

local function randomFree(z)
	local d = P.deck
	for _ = 1, 40 do
		local p = Position(math.random(d.x1, d.x2), math.random(d.y1, d.y2), z)
		local t = Tile(p)
		if t and t:getGround() and not t:hasFlag(TILESTATE_BLOCKSOLID) and not t:hasFlag(TILESTATE_FLOORCHANGE) and not t:getTopCreature() and #(t:getItems() or {}) == 0 then
			return p
		end
	end
end
P.randomFree = randomFree

local function spawn(name, pos)
	local m = pos and Game.createMonster(name, pos, false, true)
	if m and P.state then
		P.state.monsters[#P.state.monsters + 1] = m:getId()
	end
	return m
end

local function alive(name)
	local n = 0
	for _, mid in ipairs(P.state and P.state.monsters or {}) do
		local c = Creature(mid)
		if c and c:getName() == name then
			n = n + 1
		end
	end
	return n
end

function P.setFlame(lit)
	local t = Tile(P.flame)
	if not t then
		return
	end
	local flame = t:getItemById(P.flameId)
	local out = t:getItemById(P.poisonField)
	if lit then
		if out then
			out:remove()
		end
		if not flame then
			local it = Game.createItem(P.flameId, 1, P.flame)
			if it then
				it:setActionId(48821)
			end
		end
	else
		if flame then
			flame:remove()
		end
		if not out then
			Game.createItem(P.poisonField, 1, P.flame)
		end
	end
end

-- removes every trace of a journey
function P.cleanup()
	local s = P.state
	if s then
		for _, mid in ipairs(s.monsters) do
			local c = Creature(mid)
			if c then
				c:remove()
			end
		end
		for _, h in pairs(s.holes) do
			local t = Tile(h.pos)
			local it = t and t:getItemById(P.hole)
			if it then
				it:remove()
			end
		end
		for _, cid in ipairs(s.crew) do
			local p = P.player(cid)
			if p then
				p:removeCondition(CONDITION_OUTFIT)
			end
		end
	end
	P.setFlame(true)
end

function P.start(players)
	P.cleanup()
	local s = {
		crew = {}, monsters = {}, holes = {}, charges = {}, health = P.shipHealth, sailing = false,
		started = os.time(), bat = nil, flameUntil = 0, flameOutUntil = 0, ticks = 0, token = math.random(1, 1000000000),
	}
	P.state = s
	for _, p in ipairs(players) do
		s.crew[#s.crew + 1] = p:getId()
		P.set(p, "Ready", 0)
		P.set(p, "Scum", 0)
		p:teleportTo(P.arrival)
	end
	P.arrival:sendMagicEffect(CONST_ME_TELEPORT)
	s.core = spawn("Ship Core", P.core)
	spawn("Soul Spark", Position(P.core.x, P.core.y + 2, 12))
	crewMessage("You have 2 minutes to go to your deck before the journey starts.") -- ours (EN: 2 minutes)
	local token = s.token
	addEvent(function()
		if P.state and P.state.token == token then
			P.state.sailing = true
			P.state.started = os.time()
			P.state.flameUntil = os.time() + P.flameTime
			crewMessage("The ghost ship sets sail into the nether sea! Keep it afloat for five minutes.") -- ours
			P.tick(token)
		end
	end, P.prepare * 1000)
end

function P.finish(won)
	local s = P.state
	if not s then
		return
	end
	s.sailing = false
	local crew = s.crew
	P.cleanup()
	P.state = nil
	if won then
		local total = P.worldJourneys() + 1
		local bonus = false
		if total >= P.worldGoal then
			store:set("bonus-until", os.time() + P.bonusDays * 24 * 60 * 60)
			total = 0
			bonus = true
		end
		store:set("journeys", total)
		for _, cid in ipairs(crew) do
			local p = P.player(cid)
			if p then
				local bag = p:addItem(P.pirateBag, 1)
				local container = bag and Container(bag:getUniqueId())
				if container then
					container:addItem(P.platinum, 20)
					container:addItem(P.surprise, 1)
				else
					p:addItem(P.platinum, 20)
					p:addItem(P.surprise, 1)
				end
				local n = P.get(p, "Journeys") + 1
				P.set(p, "Journeys", n)
				if n >= 1 then p:addAchievement("Ghost Sailor") end
				if n >= 5 then p:addAchievement("Spectral Traveller") end
				if n >= 10 then p:addAchievement("Nether Pirate") end
				if n >= 50 then p:addAchievement("Scourge of Death") end
				p:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The journey was a success! The ghost captain thanks you with a pirate bag.") -- ours
				p:teleportTo(P.back)
			end
		end
		if bonus then
			Game.broadcastMessage("Though not redeemed, the grateful ghost captain has blessed this world! Killing ordinary undead will reward more experience!", MESSAGE_EVENT_ADVANCE) -- BR/EN
		end
	else
		Game.broadcastMessage("The ghost captain's quest for redemption has failed. He will retreat to gather new strength.", MESSAGE_EVENT_ADVANCE) -- BR
		for _, cid in ipairs(crew) do
			local p = P.player(cid)
			if p then
				p:teleportTo(P.back)
			end
		end
	end
	P.back:sendMagicEffect(CONST_ME_TELEPORT)
end

-- one second of the journey; also called by the self-test
function P.step(now)
	local s = P.state
	if not s or not s.sailing then
		return
	end
	s.ticks = s.ticks + 1
	-- the crew must still be aboard
	local aboard = 0
	for _, cid in ipairs(s.crew) do
		local p = P.player(cid)
		if p and onDeck(p:getPosition()) then
			aboard = aboard + 1
		end
	end
	if aboard == 0 and not s.test then
		P.finish(false)
		return
	end
	if now - s.started >= P.journey then
		P.finish(true)
		return
	end
	-- upper deck: bats
	if s.bat and now >= s.bat.due then
		local side = s.bat.side
		s.bat = nil
		P.damage(P.batDamage, "The ship took 15 damage due to marauding pirate bats!")
		if not P.state then
			return
		end
		P.telescopeEffect(side)
	elseif not s.bat and s.ticks % P.batEvery == 0 then
		local sides = { "bow", "stern", "starboard", "port" }
		local side = sides[math.random(#sides)]
		s.bat = { side = side, due = now + P.batTime }
		P.telescopes[side]:sendMagicEffect(CONST_ME_BATS)
		crewMessage("A marauding pirate bat approaches the " .. side .. "! Use the telescope there.") -- ours
	end
	-- upper deck: the core and the soul spark
	if s.ticks % P.coreEvery == 0 then
		local core = s.core and Creature(s.core:getId())
		if core then
			local healed = false
			for _, mid in ipairs(s.monsters) do
				local c = Creature(mid)
				if c and c:getName() == "Soul Spark" and c:getPosition():getDistance(core:getPosition()) <= 2 and c:getPosition().z == 12 then
					healed = true
				end
			end
			if healed then
				core:addHealth(P.sparkHeal)
				core:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
			end
			local hp = core:getHealth() - P.coreHit
			if hp <= 0 then
				core:setHealth(core:getMaxHealth())
				P.damage(P.coreDamage, string.format("The ship took %d damage because the ship core broke down!", P.coreDamage)) -- ours (EN: a high random amount)
				if not P.state then
					return
				end
			else
				core:setHealth(hp)
				core:getPosition():sendMagicEffect(CONST_ME_MORTAREA)
			end
		end
		if alive("Soul Spark") == 0 then
			spawn("Soul Spark", Position(P.core.x, P.core.y + 2, 12))
		end
	end
	-- middle deck: the purple flame
	if s.flameOutUntil > 0 then
		if now >= s.flameOutUntil then
			s.flameOutUntil = 0
			s.flameUntil = now + P.flameTime
			P.setFlame(true)
		end
	elseif now >= s.flameUntil then
		P.setFlame(false)
		s.flameOutUntil = now + P.flameOut
		P.damage(P.flameDamage, "The ship took 10 damage due to a burnt down spirit flame!") -- EN
		if not P.state then
			return
		end
	end
	if s.ticks % P.wraithEvery == 0 and alive("Sloth Wraith") < P.wraithMax then
		spawn("Sloth Wraith", randomFree(13))
	end
	-- lower deck: rats and their holes
	if s.ticks % P.ratEvery == 0 and alive("Ghost Rat") < P.ratMax then
		spawn("Ghost Rat", randomFree(14))
	end
	if s.ticks % P.holeEvery == 0 then
		for _, mid in ipairs(s.monsters) do
			local c = Creature(mid)
			if c and c:getName() == "Ghost Rat" then
				local pos = c:getPosition()
				local t = Tile(pos)
				if t and not t:getItemById(P.hole) and not t:hasFlag(TILESTATE_FLOORCHANGE) then
					local it = Game.createItem(P.hole, 1, pos)
					if it then
						it:setActionId(48821)
						s.holes[#s.holes + 1] = { pos = Position(pos.x, pos.y, pos.z), due = now + P.holeTime }
						pos:sendMagicEffect(CONST_ME_BLOCKHIT)
					end
				end
			end
		end
	end
	for _, h in ipairs(s.holes) do
		if h.due and now >= h.due then
			local t = Tile(h.pos)
			if t and t:getItemById(P.hole) then
				h.due = now + P.holeTime
				P.damage(P.holeDamage, "The ship took 4 damage due to spirit rat investation!") -- EN
				if not P.state then
					return
				end
			else
				h.due = nil
			end
		end
	end
	-- charges run out
	for cid, c in pairs(s.charges) do
		if now >= c.due then
			s.charges[cid] = nil
			local p = P.player(cid)
			if p then
				p:removeCondition(CONDITION_OUTFIT)
				p:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your charge has faded.") -- ours
			end
		end
	end
end

function P.tick(token)
	if not P.state or P.state.token ~= token then
		return
	end
	P.step(os.time())
	if P.state and P.state.token == token then
		addEvent(P.tick, 1000, token)
	end
end

function P.telescopeEffect(side)
	local pos = P.telescopes[side]
	if pos then
		pos:sendMagicEffect(CONST_ME_MORTAREA)
	end
end

-- the lever in the boarding room: everyone ready on a glowing switch sails
function P.pullLever(player)
	if P.state then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The ghost ship is already sailing. Wait until it returns.") -- ours
		return true
	end
	local crew = {}
	for _, sw in ipairs(P.switches) do
		local t = Tile(sw)
		local c = t and t:getTopCreature()
		local p = c and c:getPlayer()
		if p then
			if P.get(p, "Ready") == 0 then
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE, p:getName() .. " has not caught five spectral scum for Smaralda.") -- ours
				return true
			end
			crew[#crew + 1] = p
		end
	end
	if #crew == 0 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Stand on the glowing switches first.") -- ours
		return true
	end
	P.start(crew)
	return true
end

-- a telescope on the upper deck
function P.useTelescope(player, position)
	local s = P.state
	if not s or not s.sailing then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You see nothing but the mists of the nether sea.") -- ours
		return true
	end
	for side, pos in pairs(P.telescopes) do
		if pos == position then
			if s.bat and s.bat.side == side then
				s.bat = nil
				position:sendMagicEffect(CONST_ME_EXPLOSIONHIT)
				crewMessage("The pirate bat has been shot down!") -- ours
			else
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "There is nothing to shoot at on this side.") -- ours
			end
			return true
		end
	end
	return false
end

-- the charging tile, the vortexes and the grates on the middle deck
function P.stepMiddle(creature, position)
	local s = P.state
	local player = creature:getPlayer()
	if position == P.charge then
		if not player or not s or not s.sailing or s.flameOutUntil > 0 then
			return
		end
		local e = math.random(#P.elements)
		s.charges[player:getId()] = { element = e, due = os.time() + P.chargeTime }
		local c = Condition(CONDITION_OUTFIT)
		c:setTicks(P.chargeTime * 1000)
		c:setOutfit({ lookType = P.elements[e].outfit })
		player:addCondition(c)
		position:sendMagicEffect(P.elements[e].effect)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You are charged with " .. P.elements[e].name .. "! Bring it to its shrine.") -- ours
		return
	end
	if not player then
		if creature:isMonster() and creature:getName() == "Sloth Wraith" then
			for _, v in ipairs(P.vortexes) do
				if v == position then
					position:sendMagicEffect(CONST_ME_POFF)
					creature:remove() -- EN: they vanish on a spectral vortex
					return
				end
			end
		end
		return
	end
	if s and s.charges[player:getId()] then
		s.charges[player:getId()] = nil
		player:removeCondition(CONDITION_OUTFIT)
		position:sendMagicEffect(CONST_ME_ENERGYHIT)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have lost your charge!") -- ours
		for _, v in ipairs(P.vortexes) do
			if v == position then
				local c = Condition(CONDITION_DRUNK)
				c:setTicks(5000)
				player:addCondition(c) -- BR: the vortex confuses you for a while
			end
		end
	end
end

function P.useShrine(player, position)
	local s = P.state
	local charge = s and s.charges[player:getId()]
	for name, pos in pairs(P.shrines) do
		if pos == position then
			if not charge then
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You carry no charge.") -- ours
				return true
			end
			if P.elements[charge.element].name ~= name then
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "This is not the shrine of your element.") -- ours
				return true
			end
			s.charges[player:getId()] = nil
			player:removeCondition(CONDITION_OUTFIT)
			position:sendMagicEffect(P.elements[charge.element].effect)
			if s.flameOutUntil == 0 then
				s.flameUntil = os.time() + P.flameTime
			end
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The energy flows into the ship and the purple flame burns brightly again.") -- ours
			return true
		end
	end
	return false
end

-- the lower deck: kits, dusters, holes, rats
function P.useLocker(player, position)
	if position == P.chest then
		player:addItem(P.kit, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You take an emergency kit.") -- ours
		return true
	end
	player:addItem(P.duster, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You take a ghost duster.") -- ours
	return true
end

function P.useKit(player, item, target, toPosition)
	if type(target) ~= "userdata" or not target.isItem or not target:isItem() or target.itemid ~= P.hole then
		return false
	end
	target:remove()
	toPosition:sendMagicEffect(CONST_ME_BLOCKHIT)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have repaired the hole.") -- ours
	return true
end

function P.useDuster(player, item, target)
	if type(target) ~= "userdata" or not target.isCreature or not target:isCreature() or target:getName() ~= "Ghost Rat" then
		return false
	end
	local pos = target:getPosition()
	target:remove()
	pos:sendMagicEffect(CONST_ME_POFF)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have swept the ghost rat away.") -- ours
	return true
end

-- the undead bonus
function P.bonusExperience(target, exp)
	if os.time() >= P.bonusUntil() or not target or not target.isMonster or not target:isMonster() then
		return exp
	end
	if P.undeadSet[target:getName():lower()] then
		return math.floor(exp * (100 + P.bonusPercent) / 100)
	end
	return exp
end

-- ---------------------------------------------------------------- quest log

function P.describe(player)
	local mark = P.get(player, "Mark")
	local parts = {}
	parts[#parts + 1] = mark > 0 and ("Your spirit mark is the " .. P.marks[mark] .. ".") or "Ask Smaralda south of the Thais lighthouse for a soul seeing."
	if P.get(player, "Ready") > 0 then
		parts[#parts + 1] = "Use Smaralda's crystal ball to reach the captain, stand on a glowing switch and pull the lever."
	elseif P.get(player, "Joined") > 0 then
		parts[#parts + 1] = string.format("Catch spectral scum with the scum bag when they invade Thais, Carlin, Ab'Dendriel and Liberty Bay (%d/5), then tell Smaralda you want to join.", P.get(player, "Scum"))
	end
	parts[#parts + 1] = string.format("Successful journeys: %d. This world: %d of %d.", P.get(player, "Journeys"), P.worldJourneys(), P.worldGoal)
	if os.time() < P.bonusUntil() then
		parts[#parts + 1] = "The captain's blessing is on this world: the undead give 10% more experience."
	end
	return table.concat(parts, " ")
end

-- ---------------------------------------------------------------- startup

function P.setup()
	local t = Tile(P.table)
	if t and not t:getItemById(2322) then
		local tb = Game.createItem(2322, 1, P.table)
		if tb then
			tb:setActionId(48821)
		end
	end
	t = Tile(P.table)
	if t and not t:getItemById(3076) then
		local ball = Game.createItem(3076, 1, P.table)
		if ball then
			ball:setActionId(48821)
		end
	end
end
