-- Gaia Family server: The Rise of Podzilla check (2026-12-02), part 1. Gunther's chain and question, Captain
-- Seahorse's "gunther" and "shortcut", Atui's whole talk and "help", Two Lips with and without a demon root and
-- its report, all against the TibiaWiki BR transcripts. Part 4: Two Lips' "leader" reward and Petaloid. Run from the repository root:
--   luajit tools/family/npc_talk/podzilla.lua

local T = dofile("tools/family/npc_talk/npc_talk.lua")
local PosMeta = { __index = { sendMagicEffect = function() end } }
Position = function(x, y, z) return setmetatable({ x = x, y = y, z = z }, PosMeta) end
DATA_DIRECTORY = DATA_DIRECTORY or "data-otservbr-global"
dofile("data-otservbr-global/lib/others/family_podzilla.lua")
local F = FamilyPodzilla
string.titleCase = string.titleCase or function(s)
	return (s:gsub("(%a)([%w_']*)", function(a, b) return a:upper() .. b:lower() end))
end
local S = F.S

local function player(o)
	local p = T.player(o)
	rawset(p, "kv", function(self)
		local store = rawget(self, "kvstore") or {}
		rawset(self, "kvstore", store)
		return { scoped = function() return { get = function(_, k) return store[k] end, set = function(_, k, v) store[k] = v end } end }
	end)
	rawset(p, "teleportTo", function(self, pos) rawset(self, "tp", pos) return true end)
	return p
end
local function has(text, s)
	if type(text) == "table" then
		text = table.concat(text, " | ")
	end
	return text ~= nil and (text:gsub("[{}]", "")):find(s, 1, true) ~= nil
end

-- Gunther
local gunther = T.load("data-otservbr-global/npc/gunther.lua")
local p = player({})
T.check("Gunther greeting (BR)", gunther:say(p, "hi") == "Greetings adventurer!")
for _, e in ipairs(F.GUNTHER) do
	local a = gunther:say(p, e[1])
	local want = type(e[2]) == "table" and e[2][1] or e[2]
	T.check("Gunther " .. e[1] .. " (BR)", has(a, want), a)
end
local a = gunther:say(p, "souls")
T.check("Gunther souls (BR)", a == "Say, will you be one of the heroes to save the day? Yes or no?", a)
a = gunther:say(p, "yes")
T.check("Gunther yes (BR)", a == "I knew you had it in you! Please hurry, talk to the captain and tell him Gunther sent you!" and p.storage[S.Questline] == 1, a)
T.check("Gunther again (ours)", has(gunther:say(p, "souls"), "Captain Seahorse"))
gunther:say(p, "bye")

-- Captain Seahorse
local captain = T.load("data-otservbr-global/npc/captain_seahorse.lua")
local q = player({})
captain:say(q, "hi")
T.check("Captain before Gunther (ours)", has(captain:say(q, "gunther"), "Talk to him"))
captain:say(q, "bye")
captain:say(p, "hi")
a = captain:say(p, "gunther")
T.check("Captain gunther (BR)", a == "Ah, yes. I am aware you are to rendezvous with a ship at the high seas. Are you ready to embark? Yes or no?", a)
a = captain:say(p, "yes")
T.check("Captain sails (BR)", a == "Set the sails!" and rawget(p, "tp") ~= nil and rawget(p, "tp").x == F.SEA.shipArrival.x, a)
rawset(p, "tp", nil)
p.storage[S.JourneyRest] = os.time() + 300
captain:say(p, "hi")
captain:say(p, "gunther")
a = captain:say(p, "yes")
T.check("Captain rest (BR)", has(a, "Rest up a few minutes first.") and rawget(p, "tp") == nil, a)
T.check("Captain shortcut before the journey (ours)", has(captain:say(p, "shortcut"), "Ask me about Gunther"))
p.storage[S.Questline] = 2
a = captain:say(p, "shortcut")
T.check("Captain shortcut (ours line)", has(a, "Set the sails!") and rawget(p, "tp") ~= nil and rawget(p, "tp").x == F.PLANT_SHIP.x, a)
captain:say(p, "hi")
T.check("Captain still sails to Thais", has(captain:say(p, "thais"), "Thais"))
captain:say(p, "bye")

-- Atui
local atui = T.load("data-otservbr-global/npc/atui.lua")
T.check("Atui greeting (BR)", atui:say(p, "hi") == "Be greeted at this forsaken place!")
for _, e in ipairs(F.ATUI) do
	a = atui:say(p, e[1])
	local want = type(e[2]) == "table" and e[2][1] or e[2]
	T.check("Atui " .. e[1] .. " (BR)", has(a, want), a)
end
a = atui:say(p, "help")
T.check("Atui help (BR)", has(a, "You'll need a demon root and devour it.") and has(a, "Good luck.") and p.storage[S.Questline] == 3, a)
atui:say(p, "bye")

-- Two Lips
local lips = T.load("data-otservbr-global/npc/two_lips.lua")
a = lips:say(p, "hi")
T.check("Two Lips without a root (ours)", has(a, "you hear nothing"), a)
T.check("Two Lips silent without a root (ours)", lips:say(p, "worth") == "<...>")
lips:say(p, "bye")
p.storage[S.RootEaten] = 1
T.check("Two Lips greeting (BR)", lips:say(p, "hi") == "<greets stranger>")
for _, e in ipairs(F.TWO_LIPS) do
	T.check("Two Lips " .. e[1] .. " (BR)", lips:say(p, e[1]) == e[2])
end
a = lips:say(p, "worth")
T.check("Two Lips worth (BR)", a == "<You Go! You destroy Crimson Death Blossom!>" and p.storage[S.Questline] == 4, a)
p.storage[S.RootsCut] = 9
T.check("Two Lips waits for the roots", lips:say(p, "worth") == "<You Go! You destroy Crimson Death Blossom!>" and p.storage[S.Questline] == 4)
p.storage[S.RootsCut] = 10
a = lips:say(p, "worth")
T.check("Two Lips report (BR)", a == "<Crimson Death Blossom defeated! Now enter sacred garden. Use portal! Get seed! Use seed to protect heart bloom!>" and p.storage[S.Questline] == 5, a)
lips:say(p, "bye")

T.check("quest log text", has(F.describe(p), "sacred garden"))

-- Part 2: Two Lips after the Bloom and the heart, the Sprout Sentinel
lips:say(p, "hi")
a = lips:say(p, "worth")
T.check("Two Lips repeats the garden (BR)", has(a, "Now enter sacred garden.") and p.storage[S.Questline] == 5, a)
T.check("Two Lips leader before the garden (BR)", lips:say(p, "leader") == "<Still prove worth!>")
p.storage[S.Questline] = 6
T.check("Two Lips leader after the Bloom (BR)", lips:say(p, "leader") == "<Still prove worth!>")
a = lips:say(p, "worth")
T.check("Two Lips heart (BR)", a == "<You seek heart! Protect heart from evil sea people!>" and p.storage[S.Questline] == 7, a)
T.check("Two Lips heart again (BR)", lips:say(p, "worth") == "<You seek heart! Protect heart from evil sea people!>" and p.storage[S.Questline] == 7)
p.storage[S.Questline] = 8
a = lips:say(p, "worth")
T.check("Two Lips after the heart (ours)", has(a, "Sprout herder") and p.storage[S.Questline] == 9, a)
lips:say(p, "bye")
local sentinel = T.load("data-otservbr-global/npc/sprout_sentinel.lua")
local r = player({})
r.storage[S.Questline] = 9
T.check("Sentinel without a root (ours)", has(sentinel:say(r, "hi"), "you hear nothing"))
sentinel:say(r, "bye")
r.storage[S.RootEaten] = 1
T.check("Sentinel greeting (BR)", sentinel:say(r, "hi") == "<Herder greets>")
T.check("Sentinel herder (BR)", sentinel:say(r, "herder") == "<Raising sprouts. Countering corruption from below. Need help!>")
a = sentinel:say(r, "help")
T.check("Sentinel help (BR)", a == "<You help! Go fight pest bugs, protect sprouts long enough! Kill bugs with power of rotten plant matter.>" and r.storage[S.Questline] == 10, a)
sentinel:say(r, "bye")
local early = player({})
early.storage[S.RootEaten] = 1
early.storage[S.Questline] = 5
sentinel:say(early, "hi")
T.check("Sentinel before Two Lips (ours)", has(sentinel:say(early, "help"), "Help plant priests first") and early.storage[S.Questline] == 5)
sentinel:say(early, "bye")
T.check("quest log part 2", has(F.describe(r), "pest bugs") and has(F.describe(early), "sacred garden"))
-- Part 3: the Sentinel after the sprouts and the cocoons
sentinel:say(r, "hi")
T.check("Sentinel before the sprouts are saved (BR)", has(sentinel:say(r, "help"), "Go fight pest bugs") and r.storage[S.Questline] == 10)
r.storage[S.Questline] = 11
a = sentinel:say(r, "help")
T.check("Sentinel cocoons (BR)", a == "<You helped! Sprout safe! But Crimson Death Blossom not defeated! Spreads cocoons! You destroy cocoons!>" and r.storage[S.Questline] == 12, a)
r.storage[S.PupatedKilled] = 19
T.check("Sentinel waits for 20 (BR line again)", has(sentinel:say(r, "help"), "You destroy cocoons!") and r.storage[S.Questline] == 12)
r.storage[S.PupatedKilled] = 20
r.storage[S.Questline] = 13
a = sentinel:say(r, "help")
T.check("Sentinel shimmer-wall (BR)", a == "<Praised be killer of inanimate cocoons! Now find way to break shimmer-wall of enemy leader!>" and r.storage[S.Questline] == 14, a)
T.check("Sentinel again", has(sentinel:say(r, "help"), "shimmer-wall") and r.storage[S.Questline] == 14)
sentinel:say(r, "bye")
T.check("quest log part 3", has(F.describe(r), "gold coins"))
r.storage[S.Questline] = 12
r.storage[S.PupatedKilled] = 7
T.check("quest log counts pupated", has(F.describe(r), "(7/20)"))

-- Part 4: Two Lips "leader" after The Rootkraken (BR) and Petaloid (BR transcript)
local function rootwalker(o)
	local w = player(o)
	rawset(w, "outfits", {})
	rawset(w, "addOutfit", function(self, look) self.outfits[look] = true end)
	rawset(w, "hasOutfit", function(self, look, addon) return self.outfits[look] == true and not addon end)
	rawset(w, "getFreeCapacity", function() return 100000 end)
	rawset(w, "getSlotItem", function() return { getEmptySlots = function() return 10 end } end)
	return w
end
local w = rootwalker({})
w.storage[S.RootEaten] = 1
w.storage[S.Questline] = 15
lips:say(w, "hi")
T.check("Two Lips leader before the boss (BR)", lips:say(w, "leader") == "<You go down! Destroy leader of invaders!>" and w.storage[S.Questline] == 15)
w.storage[S.Questline] = 16
a = lips:say(w, "leader")
T.check("Two Lips leader defeated (BR)", a == "<Leader defeated! We save! Receive garment as reward!>" and w.storage[S.Questline] == 17 and w.outfits[1774] and w.outfits[1775], a)
T.check("Two Lips leader afterwards (ours)", has(lips:say(w, "leader"), "Leader gone") and w.storage[S.Questline] == 17)
lips:say(w, "bye")
T.check("quest log after the outfit", has(F.describe(w), "strange inedible fruit"))
w.storage[S.Questline] = 15
T.check("quest log part 4", has(F.describe(w), "orb south of the Coin Toss teleport"))
w.storage[S.Questline] = 16
T.check("quest log report", has(F.describe(w), "Tell Two Lips"))

local petaloid = T.load("data-otservbr-global/npc/petaloid.lua")
local n = rootwalker({})
a = petaloid:say(n, "hi")
T.check("Petaloid without a root (ours)", has(a, "you hear nothing"), a)
T.check("Petaloid silent without a root (ours)", petaloid:say(n, "leaves") == "<...>")
petaloid:say(n, "bye")
n.storage[S.RootEaten] = 1
a = petaloid:say(n, "hi")
T.check("Petaloid greeting (BR)", a == F.PETALOID.greet and a == "<Greeting, requiring help! Take advice? Have blue leaves? Ask!>", a)
a = petaloid:say(n, "leaves")
T.check("Petaloid leaves (BR)", a == "<Blue leaves, bottom of the sea. Exquisity! Interest?>", a)
a = petaloid:say(n, "yes")
T.check("Petaloid room (BR)", a == "<Leaves with you? Made room for reward?>", a)
a = petaloid:say(n, "yes")
T.check("Petaloid without leaves (ours)", a == F.PETALOID.missing, a)
n.items[F.ITEM.teaLeaves] = 25
local oldRandom = math.random
math.random = function(a1, b1) if b1 then return a1 end return 100 end -- no petrified leaf
petaloid:say(n, "leaves")
petaloid:say(n, "yes")
a = petaloid:say(n, "yes")
T.check("Petaloid reward (BR)", a == "<~Exquisite!~ Petaloid reward - gratefulness! Tea and good wish, gather more - return!>" and n.items[F.ITEM.teaLeaves] == 5 and n.items[F.ITEM.finest] == 1 and not n.items[F.ITEM.petrified], a)
n.items[F.ITEM.teaLeaves] = 20
math.random = function(a1, b1) if b1 then return a1 end return 1 end -- petrified leaf
petaloid:say(n, "leaves")
petaloid:say(n, "yes")
a = petaloid:say(n, "yes")
T.check("Petaloid petrified leaf (BR)", a == "<~Superordinary!~ Petrified leaf among leaves - impressed! Stranger better use! Tea, good wish and special reward - take care!>" and n.items[F.ITEM.teaLeaves] == 0 and n.items[F.ITEM.finest] == 2 and n.items[F.ITEM.petrified] == 1, a)
math.random = oldRandom
petaloid:say(n, "leaves")
T.check("Petaloid no (ours)", petaloid:say(n, "no") == F.PETALOID.no)
petaloid:say(n, "bye")

T.finish()
