-- Gaia Family server: wild horses always there to be tamed (2026-11-28).
-- Ours, not upstream. Asked by Rodrigo: "make the wild horses always
-- available to be tamed". In Tibia (TibiaWiki BR/EN Horse Station World
-- Change) wild horses come only in groups of 0-3 during the world change;
-- our raid (scripts/raids/thais/wild_horses.lua) still brings those groups.
--
-- Besides the raid, FamilyHorseStation.always wild horses stay in the raid's
-- area by the Thais Troll Cave entrance (32464-32477, 32253-32265, 7) at all
-- times: at startup they appear at once; a tamed or killed horse comes back
-- FamilyHorseStation.alwaysRespawn seconds later at a random free square of
-- the area. Wild horses run from players and are not tied to a spawn, so a
-- horse found farther than alwaysStray squares outside the area with no player
-- within 8 squares is taken away and comes back in the area (same wait).
--
-- Settings in lib/others/family_horse_station.lua.
-- Switch: Family.horseStationAlways (false = only the raid's horses).

Family = Family or {}

local horses = {} -- [slot] = { id = creature id, goneAt = os.time() }

local function settings()
	return FamilyHorseStation
end

local function alive(slot)
	local creature = slot.id and Creature(slot.id)
	if creature and creature:getHealth() > 0 then
		return creature
	end
	return nil
end

local function inBox(pos, area, margin)
	return pos.z == area.from.z and pos.x >= area.from.x - margin and pos.x <= area.to.x + margin and pos.y >= area.from.y - margin and pos.y <= area.to.y + margin
end

local function playerNear(pos)
	local spectators = Game.getSpectators(pos, false, true, 8, 8, 8, 8)
	return spectators and #spectators > 0
end

local function spawnHorse(area)
	for _ = 1, 30 do
		local pos = Position(math.random(area.from.x, area.to.x), math.random(area.from.y, area.to.y), area.from.z)
		local tile = Tile(pos)
		if tile and tile:getGround() and not tile:hasFlag(TILESTATE_PROTECTIONZONE) and not tile:getTopCreature() then
			local monster = Game.createMonster("Wild Horse", pos, false, false)
			if monster then
				return monster
			end
		end
	end
	return nil
end

-- Keeps the horses there; `force` skips the respawn wait (startup, tests).
function Family.updateWildHorses(force)
	local H = settings()
	if not (Family.horseStation and Family.horseStationAlways and H) then
		return
	end
	local now = os.time()
	for index = 1, H.always do
		local slot = horses[index] or {}
		horses[index] = slot
		local horse = alive(slot)
		if horse then
			local pos = horse:getPosition()
			if not inBox(pos, H.area, H.alwaysStray) and not playerNear(pos) then
				horse:remove() -- ran far away: bring it back later
				horse = nil
			end
		end
		if not horse then
			if slot.id then
				slot.id, slot.goneAt = nil, now -- tamed, killed or lost
			end
			if force or not slot.goneAt or now - slot.goneAt >= H.alwaysRespawn then
				local monster = spawnHorse(H.area)
				if monster then
					slot.id, slot.goneAt = monster:getId(), nil
				end
			end
		end
	end
end

-- For tests and GOD checks: creature ids of the horses kept here.
function Family.wildHorseIds()
	local ids = {}
	for _, slot in ipairs(horses) do
		if alive(slot) then
			ids[#ids + 1] = slot.id
		end
	end
	return ids
end

local think = GlobalEvent("FamilyWildHorses")

function think.onThink(interval)
	Family.updateWildHorses(false)
	return true
end

think:interval(30000)
think:register()

local startup = GlobalEvent("FamilyWildHorsesStartup")

function startup.onStartup()
	addEvent(Family.updateWildHorses, 1000, true)
	local H = settings()
	logger.info("[Family] wild horses always there: {} ({} by the Thais Troll Cave)", tostring(Family.horseStation and Family.horseStationAlways), H and H.always or 0)
	return true
end

startup:register()
