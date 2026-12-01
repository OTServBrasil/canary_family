-- Gaia Family server: Within the Tides check (2026-12-01), part 1 (Of Feathers and Flowers). Tarun's
-- "asuri" in every state and Gilmak Copperbeard with the lines of the TibiaWiki EN spoiler transcripts and
-- the TibiaWiki BR NPC page; the carpets refuse Marapur before the mission. Run from the repository root:
--   luajit tools/family/npc_talk/within_the_tides.lua

local T = dofile("tools/family/npc_talk/npc_talk.lua")
Position = Position or function(x, y, z) return { x = x, y = y, z = z } end
DATA_DIRECTORY = DATA_DIRECTORY or "data-otservbr-global"
dofile("data-otservbr-global/lib/others/family_within_the_tides.lua")
local F = FamilyTides
local S = F.S
local LB = Storage.Quest.U10_80.TheLostBrotherQuest

local function player(o)
	local p = T.player(o)
	rawset(p, "kv", function(self)
		local store = rawget(self, "kvstore") or {}
		rawset(self, "kvstore", store)
		return { scoped = function() return { get = function(_, k) return store[k] end, set = function(_, k, v) store[k] = v end } end }
	end)
	return p
end
local function has(text, s) return (text:gsub("[{}]", "")):find(s, 1, true) ~= nil end

local tarun = T.load("data-otservbr-global/npc/tarun.lua")
local p = player({})
p.storage[LB] = 2
tarun:say(p, "hi")
local a = tarun:say(p, "asuri")
T.check("Tarun: brother first (ours)", has(a, "find out what happened to him first"), a)
p.storage[LB] = 3
a = tarun:say(p, "asuri")
T.check("Tarun asuri (EN/BR)", has(a, "I'm still mourning my lost brother, it's true.") and has(a, "Do you want to lift another of this foul palace's secrets?"), a)
a = tarun:say(p, "yes")
T.check("Tarun yes (EN/BR)", a == "Great! I really wonder what those demons are up to." and p.storage[S.Questline] == 1, a)
a = tarun:say(p, "asuri")
T.check("Tarun while searching (ours)", has(a, "Search the palace"), a)
p.storage[S.Questline] = 2
a = tarun:say(p, "asuri")
T.check("Tarun after the parchment (BR)", has(a, "Nagas? I've heard some stories about those mysterious creatures.") and p.storage[S.Questline] == 3, a)
a = tarun:say(p, "mission")
T.check("Lost Brother mission still answers", a ~= nil)
tarun:say(p, "bye")

local gilmak = T.load("data-otservbr-global/npc/gilmak_copperbeard.lua")
local g = gilmak:say(p, "hi")
T.check("Gilmak greeting (BR/EN)", g == "Ha! You're still free, lucky you.", g)
T.check("Gilmak name (BR)", gilmak:say(p, "name") == "My name is Gilmak Copperbeard.")
T.check("Gilmak job (BR)", has(gilmak:say(p, "job"), "We have a camp nearby"))
T.check("Gilmak free (BR)", has(gilmak:say(p, "free"), "I'm a prisoner in this palace."))
T.check("Gilmak palace (BR)", has(gilmak:say(p, "palace"), "threshold to hell, full of demons"))
T.check("Gilmak demons (BR)", has(gilmak:say(p, "demons"), "the so called asuri"))
local f = gilmak:say(p, "faces")
T.check("Gilmak faces (BR)", has(f, "ugly and ill-favoured") and has(f, "Take care of yourself!"), f)
local n = gilmak:say(p, "nagas")
T.check("Gilmak nagas (EN)", has(n, "dragon skeleton at the tar seas") and has(n, "island Folda") and has(n, "cemetery of Stonehome") and has(n, "Moon Aster and Winter Bloom."), n)
T.check("Gilmak sets the step", p.storage[S.Questline] == 4)
local n2 = gilmak:say(p, "naga")
T.check("Gilmak naga (EN keyword)", has(n2, "The nagas?"), n2)
local b = gilmak:say(p, "bye")
T.check("Gilmak farewell (BR)", b == "Farewell. Take care of yourself!", b)

for _, name in ipairs({ "gewen", "iyad", "melian" }) do
	local npc = T.load("data-otservbr-global/npc/" .. name .. ".lua")
	local q = player({})
	npc:say(q, "hi")
	local r = npc:say(q, "marapur")
	T.check(name .. " refuses Marapur before the mission", has(r, "Never heard about a place like this."), r)
	npc:say(q, "bye")
	q.storage[S.Questline] = 6
	npc:say(q, "hi")
	r = npc:say(q, "marapur")
	T.check(name .. " flies to Marapur after the mission", has(r, "Do you seek a ride to Marapur"), r)
	npc:say(q, "bye")
end

-- Part 2: Coastal Concerns (Nilavarna, Dhira, Timira).
local nil_ = T.load("data-otservbr-global/npc/nilavarna.lua")
local dhira = T.load("data-otservbr-global/npc/dhira.lua")
local q = player({})
q.storage[S.Questline] = 6
g = nil_:say(q, "hi")
T.check("Nilavarna greeting (BR/EN)", g == "Greetings, two-leg. What a rare sight around here.", g)
a = nil_:say(q, "mission")
T.check("Nilavarna mission (BR)", has(a, "We don't have many visitors here in Marapur.") and has(a, "Would you help?"), a)
a = nil_:say(q, "yes")
T.check("Nilavarna yes (BR)", has(a, "Your assistance is highly appreciated.") and has(a, "Please talk to their keeper Dhira. He will know more.") and q.storage[S.Coastal] == 1, a)
a = nil_:say(q, "mission")
T.check("Nilavarna before the cure (ours)", has(a, "Please talk to Dhira"), a)
nil_:say(q, "bye")
g = dhira:say(q, "hi")
T.check("Dhira greeting (BR/EN)", g == "Greetings, two-leg.", g)
a = dhira:say(q, "mission")
T.check("Dhira sent by the raja (BR)", has(a, "Ha, our gracious raja did not forget me and sent some help!") and has(a, "Feel free to use the alchemy laboratory here in Silvertides to brew the cure.") and q.storage[S.Coastal] == 2, a)
a = dhira:say(q, "mission")
T.check("Dhira waits for the cure (ours)", has(a, "moon mint"), a)
q.items[F.ITEM.cure] = 1
a = dhira:say(q, "mission")
T.check("Dhira takes the cure (EN/BR)", has(a, "With this eli") and q.storage[S.Coastal] == 3 and (q.items[F.ITEM.cure] or 0) == 0, a)
dhira:say(q, "bye")
nil_:say(q, "hi")
a = nil_:say(q, "mission")
T.check("Nilavarna kill task (BR/EN)", has(a, "Foam stalkers, a kind of elemental beasts") and has(a, "Please dive down into the reef and get rid of some of them.") and q.storage[S.Coastal] == 4, a)
a = nil_:say(q, "mission")
T.check("Nilavarna asks (BR/EN)", a == "Did you already kill some foam stalkers and two-headed turtles?", a)
a = nil_:say(q, "yes")
T.check("Nilavarna: not enough (ours)", has(a, "0 of them") and q.storage[S.Coastal] == 4, a)
q.storage[S.CoastalKills] = 300
nil_:say(q, "mission")
a = nil_:say(q, "yes")
T.check("Nilavarna Timira (BR/EN)", has(a, "Great! You rendered a great favour to our island.") and has(a, "She secluded herself in a cave underneath the Emerald Gardens.") and q.storage[S.Coastal] == 5, a)
a = nil_:say(q, "mission")
T.check("Nilavarna before Timira is redeemed (ours)", has(a, "try to save Timira"), a)
q.storage[S.TimiraRedeemed] = 1
a = nil_:say(q, "mission")
T.check("Nilavarna redeemed (BR/EN)", has(a, "Timira could be redeemed?") and has(a, "One of them might follow you if you offer it.") and q.storage[S.Coastal] == 6 and q.items[F.ITEM.waterLily] == 1, a)
nil_:say(q, "bye")

-- Dhira first (EN)
local r = player({})
dhira:say(r, "hi")
a = dhira:say(r, "mission")
T.check("Dhira first (EN)", has(a, "Yes, to be honest, there is something") and has(a, "Would you help?"), a)
a = dhira:say(r, "yes")
T.check("Dhira yes (EN)", has(a, "Thank you! I already know what kind of ingredients") and r.storage[S.Coastal] == 2, a)
dhira:say(r, "bye")

local tim = T.load("data-otservbr-global/npc/timira.lua")
g = tim:say(r, "hi")
T.check("Timira greeting (BR/EN)", has(g, "Oh, no! I attacked you, didn't I?"), g)
T.check("Timira attacked (BR/EN)", has(tim:say(r, "attacked"), "Trapped in my own mind and body."))
T.check("Timira trapped (BR/EN)", has(tim:say(r, "trapped"), "I am forever in your debt!"))
b = tim:say(r, "bye")
T.check("Timira farewell (EN)", b == "Thank you again for saving me!", b)

T.finish()
