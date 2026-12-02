-- Gaia Family server: The Rise of Podzilla Quest, the world part (2026-12-02). What each step does and which
-- source it follows is described in data-otservbr-global/lib/others/family_podzilla.lua (FamilyPodzilla).
local P = FamilyPodzilla

local function enabled()
	return P and P.enabled()
end

local function msg(player, text)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, text)
end

local function playersIn(from, to)
	local list = {}
	for _, player in ipairs(Game.getPlayers()) do
		if P.inBox(player:getPosition(), from, to) then
			list[#list + 1] = player
		end
	end
	return list
end

-- The demon root (EN message; drunk for a minute; Holzkopf after 100).
local root = Action()
function root.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	item:remove(1)
	local drunk = Condition(CONDITION_DRUNK)
	drunk:setParameter(CONDITION_PARAM_TICKS, 60 * 1000)
	player:addCondition(drunk)
	P.set(player, "RootEaten", 1)
	local eaten = P.get(player, "RootsEaten") + 1
	P.set(player, "RootsEaten", eaten)
	if eaten >= 100 then
		player:addAchievement("Holzkopf")
	end
	player:say("Yum.", TALKTYPE_MONSTER_SAY)
	msg(player, "You feel countless tiny roots burrowing into your brain!")
	return true
end
root:id(P.ITEM.demonRoot)
root:register()

-- The green vortexes north-west of Atui: into the pocket with the ramp up to Two Lips, and back.
local green = MoveEvent()
function green.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	local to = position == P.GREEN_VORTEX_IN and P.GREEN_VORTEX_IN_TO or P.GREEN_VORTEX_OUT_TO
	player:teleportTo(to)
	to:sendMagicEffect(CONST_ME_GREEN_RINGS)
	return true
end
green:type("stepin")
green:position(P.GREEN_VORTEX_IN)
green:position(P.GREEN_VORTEX_OUT)
green:register()

-- The small boats of the expedition ship (inside the plant and at sea) take you back to Edron (ours).
local boatsBack = Action()
function boatsBack.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if P.sea and P.sea.players[player:getId()] then
		return true
	end
	player:teleportTo(P.EDRON_DOCK)
	P.EDRON_DOCK:sendMagicEffect(CONST_ME_WATERSPLASH)
	msg(player, "You row back to Edron.")
	return true
end
for _, pos in ipairs(P.PLANT_BOATS) do
	boatsBack:position(pos)
end
for _, pos in ipairs(P.SEA.boatsBack) do
	boatsBack:position(pos)
end
boatsBack:register()

-- ===== The Crimson Death Blossom's lair =====
P.lair = P.lair or { bucklers = {}, shields = {}, defenseless = false, cut = {}, cutters = {} }
local L = P.lair

local function lairSay(text)
	for _, player in ipairs(playersIn(P.LAIR_FROM, P.LAIR_TO)) do
		msg(player, text)
	end
end

local function spawnBuckler(i)
	if L.bucklers[i] and Creature(L.bucklers[i]) then
		return
	end
	local m = Game.createMonster("Rootthing Buckler", P.ROOTS[i].buckler, false, true)
	if m then
		m:registerEvent("FamilyPodzillaBuckler")
		L.bucklers[i] = m:getId()
	end
end

local function spawnShield(i)
	if L.shields[i] and Creature(L.shields[i]) then
		return
	end
	local m = Game.createMonster("Magical Shield", P.ROOTS[i].shield, false, true)
	if m then
		m:registerEvent("FamilyPodzillaShield")
		L.shields[i] = m:getId()
	end
end

local function aliveBucklers()
	local n = 0
	for i = 1, #P.ROOTS do
		if L.bucklers[i] and Creature(L.bucklers[i]) then
			n = n + 1
		end
	end
	return n
end

-- A round ends when the first buckler comes back: the roots grow again, the shields return; all 13 roots cut in
-- that round start the cocoons for two hours (EN; used in part 3).
local function endRound()
	if not L.defenseless then
		return
	end
	L.defenseless = false
	local cut = 0
	for i = 1, #P.ROOTS do
		if L.cut[i] then
			cut = cut + 1
		end
	end
	if cut == #P.ROOTS then
		local now = os.time()
		kv.scoped("family-podzilla"):set("cocoons-until", now + P.COCOON_TIME)
		for pid, _ in pairs(L.cutters) do
			local player = Player(pid)
			if player then
				P.kv(player):set("rootthing-ward-until", now + P.COCOON_TIME)
			end
		end
	end
	L.cut, L.cutters = {}, {}
	for i = 1, #P.ROOTS do
		spawnShield(i)
	end
end

P.lairEndRound = endRound -- for the self-test

function P.lairReset()
	for i = 1, #P.ROOTS do
		spawnBuckler(i)
		spawnShield(i)
	end
	L.defenseless, L.cut, L.cutters = false, {}, {}
end

local buckler = CreatureEvent("FamilyPodzillaBuckler")
function buckler.onDeath(creature)
	local id = creature:getId()
	for i = 1, #P.ROOTS do
		if L.bucklers[i] == id then
			L.bucklers[i] = nil
			addEvent(function()
				spawnBuckler(i)
				endRound()
			end, P.BUCKLER_RETURN * 1000)
		end
	end
	addEvent(function()
		if aliveBucklers() == 0 and not L.defenseless then
			L.defenseless = true
			lairSay("The crimson death is defenseless, the time to strike is now!")
		end
	end, 100)
	return true
end
buckler:register()

local shield = CreatureEvent("FamilyPodzillaShield")
function shield.onDeath(creature)
	local id = creature:getId()
	for i = 1, #P.ROOTS do
		if L.shields[i] == id then
			L.shields[i] = nil
		end
	end
	return true
end
shield:register()

-- The amber sickle on a corrupted root (BR messages; the refusals are ours).
local sickle = Action()
function sickle.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not target or type(target) ~= "userdata" or not target.isItem or not target:isItem() or target:getId() ~= P.ITEM.root then
		return false
	end
	local index
	for i, r in ipairs(P.ROOTS) do
		if r.root == toPosition then
			index = i
		end
	end
	if not index then
		return false
	end
	if not L.defenseless then
		msg(player, "The rootthing bucklers protect the corrupted roots.")
		return true
	end
	if L.shields[index] and Creature(L.shields[index]) then
		msg(player, "A magical shield protects this root.")
		return true
	end
	if L.cut[index] then
		msg(player, "This root is already cut down.")
		return true
	end
	L.cut[index] = true
	L.cutters[player:getId()] = true
	toPosition:sendMagicEffect(CONST_ME_DRAWBLOOD)
	if P.get(player, "Questline") == 4 then
		P.set(player, "RootsCut", math.min(P.get(player, "RootsCut") + 1, P.ROOTS_NEEDED))
	end
	if math.random(100) <= P.SICKLE_BREAK then
		item:remove(1)
		msg(player, "You cut the corrupted roots down but your brittle amber sickle breaks.")
	else
		msg(player, "You cut the corrupted roots down, thick resin seeps from their stump.")
	end
	return true
end
sickle:id(P.ITEM.sickle)
sickle:register()

-- The vortex under the waterfall into the lair (after Two Lips' task, ours), and the one out.
local lairVortex = MoveEvent()
function lairVortex.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	if position == P.LAIR_VORTEX_OUT then
		player:teleportTo(P.LAIR_EXIT)
		P.LAIR_EXIT:sendMagicEffect(CONST_ME_WATERSPLASH)
		return true
	end
	if P.get(player, "Questline") < 4 then
		player:teleportTo(fromPosition, true)
		msg(player, "The water swirls, but it does not take you anywhere.")
		return true
	end
	player:teleportTo(P.LAIR_ARRIVAL)
	P.LAIR_ARRIVAL:sendMagicEffect(CONST_ME_WATERSPLASH)
	return true
end
lairVortex:type("stepin")
lairVortex:position(P.LAIR_VORTEX_IN)
lairVortex:position(P.LAIR_VORTEX_OUT)
lairVortex:register()

-- ===== The sea journey =====
P.sea = P.sea or { players = {}, hazards = {} }
local S = P.sea

local function seaFree(pos)
	local tile = Tile(pos)
	return tile and tile:getGround() and not tile:hasFlag(TILESTATE_BLOCKSOLID) and not tile:getTopCreature()
end

local function updateIcon(player, points)
	player:setIcon("family-podzilla-boat", CreatureIconCategory_Quests, CreatureIconQuests_Water, math.max(0, points))
end

local function clearHazards()
	for _, id in ipairs(S.hazards) do
		local c = Creature(id)
		if c then
			c:remove()
		end
	end
	S.hazards = {}
end

local function spawnHazards()
	clearHazards()
	local function place(name)
		for _ = 1, 30 do
			local pos = Position(math.random(P.SEA.from.x + 6, P.SEA.to.x - 10), math.random(P.SEA.from.y + 1, P.SEA.to.y - 1), P.SEA.from.z)
			if seaFree(pos) then
				local m = Game.createMonster(name, pos, false, true)
				if m then
					S.hazards[#S.hazards + 1] = m:getId()
				end
				return
			end
		end
	end
	for _ = 1, P.SEA.storms do
		place("Storm")
	end
	for _ = 1, P.SEA.ghostShips do
		place("Ghost Ship")
	end
end

local function endJourney(player, success)
	local pid = player:getId()
	S.players[pid] = nil
	player:removeCondition(CONDITION_OUTFIT)
	player:removeIcon("family-podzilla-boat")
	if success then
		if P.get(player, "Questline") < 2 then
			P.set(player, "Questline", 2)
		end
		player:teleportTo(P.PLANT_SHIP)
		P.PLANT_SHIP:sendMagicEffect(CONST_ME_WATERSPLASH)
		msg(player, "You sail into the giant plant's mouth. Inside, the expedition ship lies safely at anchor.")
	else
		P.set(player, "JourneyRest", os.time() + P.SEA.rest)
		player:teleportTo(P.MERIANA)
		P.MERIANA:sendMagicEffect(CONST_ME_WATERSPLASH)
		msg(player, "Your boat is wrecked! The waves wash you ashore on Meriana.")
	end
	if next(S.players) == nil then
		clearHazards()
	end
end

local function startJourney(player)
	if not enabled() then
		return false
	end
	if next(S.players) ~= nil then
		msg(player, "The other boats are still out at sea. Wait until they are back.")
		return true
	end
	local crew = playersIn(P.SEA.shipFrom, P.SEA.shipTo)
	local slot = 0
	for _, member in ipairs(crew) do
		if P.get(member, "Questline") >= 1 and slot < #P.SEA.start then
			slot = slot + 1
			local outfit = Condition(CONDITION_OUTFIT)
			outfit:setTicks(P.SEA.limit * 1000 + 5000)
			outfit:setOutfit({ lookTypeEx = P.SEA.boatLook })
			member:addCondition(outfit)
			member:teleportTo(P.SEA.start[slot])
			P.SEA.start[slot]:sendMagicEffect(CONST_ME_WATERSPLASH)
			S.players[member:getId()] = { points = P.SEA.points, started = os.time() }
			updateIcon(member, P.SEA.points)
			msg(member, "You are a boat now! Sail west into the giant plant's mouth and keep away from storms, vortexes and ghost ships.")
		end
	end
	if slot > 0 then
		spawnHazards()
	end
	return true
end

local starter = Action()
function starter.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if P.get(player, "Questline") < 1 then
		return true
	end
	return startJourney(player)
end
starter:position(P.SEA.lever)
starter:position(P.SEA.helm)
starter:register()

local function lose(player, state, amount, effect)
	state.points = state.points - amount
	updateIcon(player, state.points)
	player:getPosition():sendMagicEffect(effect)
end

local vortex = MoveEvent()
function vortex.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	local state = S.players[player:getId()]
	if not state then
		return true
	end
	lose(player, state, P.SEA.vortexLoss, CONST_ME_WATERSPLASH)
	local back = Position(position.x + 3, position.y, position.z)
	if seaFree(back) then
		player:teleportTo(back)
	end
	return true
end
vortex:type("stepin")
for _, pos in ipairs(P.SEA.vortexes) do
	vortex:position(pos)
end
vortex:register()

local tick = GlobalEvent("FamilyPodzillaSea")
function tick.onThink(interval)
	if not enabled() then
		return true
	end
	for pid, state in pairs(S.players) do
		local player = Player(pid)
		if not player then
			S.players[pid] = nil
		else
			local pos = player:getPosition()
			if not P.inBox(pos, P.SEA.from, P.SEA.to) then
				endJourney(player, false)
			elseif pos.x <= P.SEA.mouthX then
				endJourney(player, true)
			else
				for _, id in ipairs(S.hazards) do
					local h = Creature(id)
					if h then
						local hp = h:getPosition()
						local d = math.max(math.abs(hp.x - pos.x), math.abs(hp.y - pos.y))
						if h:getName() == "Storm" and d <= 1 then
							lose(player, state, P.SEA.stormLoss, CONST_ME_BIGCLOUDS)
						elseif h:getName() == "Ghost Ship" and d <= 2 then
							lose(player, state, P.SEA.shipLoss, CONST_ME_MORTAREA)
						end
					end
				end
				if state.points <= 0 or os.time() - state.started > P.SEA.limit then
					endJourney(player, false)
				end
			end
		end
	end
	if next(S.players) == nil and #S.hazards > 0 then
		clearHazards()
	end
	-- someone left at sea after a logout or a restart goes back to Edron
	for _, player in ipairs(Game.getPlayers()) do
		if not S.players[player:getId()] and P.inBox(player:getPosition(), P.SEA.from, P.SEA.to) then
			player:removeCondition(CONDITION_OUTFIT)
			player:removeIcon("family-podzilla-boat")
			player:teleportTo(P.EDRON_DOCK)
		end
	end
	return true
end
tick:interval(1000)
tick:register()

-- Startup: the lair's bucklers and shields.
local startup = GlobalEvent("FamilyPodzillaStartup")
function startup.onStartup()
	if enabled() then
		P.lairReset()
	end
	return true
end
startup:register()
