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
	rawset(p, "addAchievement", function(self, name) rawset(self, "achievement", name) return true end)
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

-- Part 3: Star-Crossed Lovers and the observatory.
local candra = T.load("data-otservbr-global/npc/candra.lua")
local tarisu = T.load("data-otservbr-global/npc/tarisu.lua")
local vrisaki = T.load("data-otservbr-global/npc/vrisaki.lua")
local udu = T.load("data-otservbr-global/npc/udu.lua")
local nihaka = T.load("data-otservbr-global/npc/nihaka.lua")
local w = player({})
w.storage[S.Questline] = 6
T.check("Candra greeting (EN/BR)", candra:say(w, "hi") == "Greetings, honourable stranger.")
a = candra:say(w, "mission")
T.check("Candra mission (EN/BR)", has(a, "I'm in love with Nihaka.") and has(a, "Would you help us?"), a)
a = candra:say(w, "yes")
T.check("Candra yes (EN/BR)", has(a, "talk to our shaman Tarisu") and w.storage[S.Lovers] == 1, a)
T.check("Candra nihaka (EN)", has(candra:say(w, "nihaka"), "A true prince, I tell you."))
candra:say(w, "bye")
T.check("Tarisu greeting (EN/BR)", tarisu:say(w, "hi") == "May the tides always guide you safely.")
a = tarisu:say(w, "mission")
T.check("Tarisu first (EN/BR)", has(a, "Alright, I will help Candra.") and has(a, "talk to Vrisaki") and w.storage[S.Tarisu] == 1, a)
a = tarisu:say(w, "mission")
T.check("Tarisu waits for the cure (ours)", has(a, "Dhira"), a)
w.storage[S.Coastal] = 3
a = tarisu:say(w, "mission")
T.check("Tarisu omens (EN/BR)", has(a, "Thank you for your help with the beavers.") and has(a, "a vial of holy water from the pond on our cemetary island and a moonshine pearl.") and w.storage[S.Tarisu] == 2, a)
T.check("Tarisu water (EN)", has(tarisu:say(w, "water"), "a silent and holy place"))
T.check("Tarisu pearl (EN)", has(tarisu:say(w, "pearl"), "moonshine shell"))
tarisu:say(w, "bye")
T.check("Vrisaki greeting (EN/BR)", vrisaki:say(w, "hi") == "May the mountain spirits protect and guide you.")
a = vrisaki:say(w, "mission")
T.check("Vrisaki first (EN/BR)", has(a, "Alright, I will help Nihaka.") and has(a, "my sister Udu") and w.storage[S.Vrisaki] == 1, a)
a = vrisaki:say(w, "mission")
T.check("Vrisaki waits for Udu (ours)", has(a, "Udu"), a)
vrisaki:say(w, "bye")
T.check("Udu greeting (EN/BR)", udu:say(w, "hi") == "Greetings, two-leg.")
a = udu:say(w, "mission")
T.check("Udu mission (EN/BR)", a == "Indeed, there is something. I need some help with my observatory. Would you perhaps take the time and assist me?", a)
a = udu:say(w, "yes")
T.check("Udu yes (EN/BR)", has(a, "You have to go down into the cave beneath this rock spire.") and has(a, "I grant you access, of course.") and w.storage[S.Udu] == 1, a)
w.storage[S.Udu] = 2
a = udu:say(w, "mission")
T.check("Udu wheel fixed (EN/BR)", has(a, "You fixed the water wheel") and w.storage[S.Udu] == 3, a)
a = udu:say(w, "mission")
T.check("Udu without lens (ours)", has(a, "nests"), a)
w.items[F.ITEM.glassLens] = 1
a = udu:say(w, "mission")
T.check("Udu lens (EN/BR)", has(a, "There it is! Well done, two-leg.") and has(a, "the watchtower in Moonfall.") and w.storage[S.Udu] == 4 and w.items[F.ITEM.chart] == 1, a)
T.check("Udu turtle (EN)", has(udu:say(w, "turtle"), "two-headed turtle"))
T.check("Udu crab (EN)", has(udu:say(w, "crab"), "highly independent"))
T.check("Udu rose (EN)", has(udu:say(w, "rose"), "unbridled passions"))
a = udu:say(w, "mission")
T.check("Udu chart not done (ours)", has(a, "still misses"), a)
w.storage[S.Charts] = 7
a = udu:say(w, "mission")
T.check("Udu chart complete (EN/BR)", a == "The chart is finally complete! Thank you so much for your help." and w.storage[S.Udu] == 5, a)
udu:say(w, "bye")
vrisaki:say(w, "hi")
a = vrisaki:say(w, "mission")
T.check("Vrisaki omens (EN/BR)", has(a, "a coral vow flower and a damselfly.") and w.storage[S.Vrisaki] == 2, a)
T.check("Vrisaki flower (EN)", has(vrisaki:say(w, "flower"), "high above sea level"))
T.check("Vrisaki damselfly (EN)", has(vrisaki:say(w, "damselfly"), "fountain on the cliff"))
vrisaki:say(w, "bye")
T.check("Nihaka greeting (EN/BR)", nihaka:say(w, "hi") == "Greetings, two-leg.")
a = nihaka:say(w, "mission")
T.check("Nihaka omens (EN)", has(a, "find a coral vow flower and catch a damselfly"), a)
a = nihaka:say(w, "damselfly")
T.check("Nihaka kit (EN)", a == "You have to catch one alive. Take this, it might help." and w.items[F.ITEM.kitEmpty] == 1, a)
w.storage[S.Flags] = 1
a = nihaka:say(w, "damselfly")
T.check("Nihaka dead damselflies (EN)", has(a, "They are all dead? Terrible!") and has(a, "holy wells water"), a)
-- Nihaka first, then Candra (BR order 2)
w.items[F.ITEM.vowFlower] = 1
w.items[F.ITEM.kitDamselfly] = 1
a = nihaka:say(w, "mission")
T.check("Nihaka first report (EN/BR)", a == "The coral vow flower and a living damselfly! You found them. Thank you so much! Please, find Candra's omens as well." and w.storage[S.NihakaOmens] == 3, a)
nihaka:say(w, "bye")
candra:say(w, "hi")
w.items[F.ITEM.blessedWater] = 1
a = candra:say(w, "mission")
T.check("Candra holy water only (EN)", a == "Yes, this ist the holy water! I hope you will find the pearl as well.", a)
w.items[F.ITEM.moonshinePearl] = 1
a = candra:say(w, "mission")
T.check("Candra second report: Kusuma (BR)", has(a, "The moonshine pearl and the holy water!") and has(a, "Her name is Kusuma.") and w.storage[S.Lovers] == 3, a)
a = candra:say(w, "mission")
T.check("Candra before Kusuma (ours)", has(a, "find Kusuma"), a)
w.storage[S.KusumaKilled] = 1
a = candra:say(w, "mission")
T.check("Candra reward (EN/BR)", has(a, "You succeeded! You defeated Kusuma") and has(a, "small sign of our gratitude") and w.storage[S.Lovers] == 4 and w.items[F.ITEM.lilypadBackpack] == 1, a)
T.check("Wedding Planner (BR)", rawget(w, "achievement") == "Wedding Planner")
candra:say(w, "bye")

-- The other order: Candra first, then Nihaka tells of Kusuma (BR)
local v = player({})
for k, val in pairs({ [S.Lovers] = 1, [S.Tarisu] = 2, [S.Vrisaki] = 2, [S.Udu] = 5 }) do v.storage[k] = val end
v.items[F.ITEM.blessedWater] = 1
v.items[F.ITEM.moonshinePearl] = 1
candra:say(v, "hi")
a = candra:say(v, "mission")
T.check("Candra first report (BR)", a == "The moonshine pearl and the holy water! You found them. Thank you so much! Please, find Nihaka's omens as well.", a)
candra:say(v, "bye")
v.items[F.ITEM.vowFlower] = 1
v.items[F.ITEM.kitDamselfly] = 1
nihaka:say(v, "hi")
a = nihaka:say(v, "mission")
T.check("Nihaka second report: Kusuma (BR)", has(a, "Candra and I, we wondered why") and has(a, "Kusuma isn't her friend") and v.storage[S.Lovers] == 3, a)
v.storage[S.KusumaKilled] = 1
a = nihaka:say(v, "mission")
T.check("Nihaka reward (BR)", has(a, "Now I can marry Candra") and v.items[F.ITEM.lilypadBackpack] == 1, a)
nihaka:say(v, "bye")

-- Part 4: Mountainous Matters II
local saraki = T.load("data-otservbr-global/npc/saraki.lua")
local kaumudi = T.load("data-otservbr-global/npc/kaumudi.lua")
FamilyPilgrimage = FamilyPilgrimage or { addGuide = function() end }
local jata = T.load("data-otservbr-global/npc/jata.lua")
local e = player({})
for k, val in pairs({ [S.Questline] = 6, [S.Coastal] = 6, [S.Lovers] = 4, [S.Udu] = 5, [S.Vrisaki] = 2, [S.TimiraRedeemed] = 1 }) do e.storage[k] = val end
T.check("Saraki greeting (BR/EN)", saraki:say(e, "hi") == "Greetings, traveller. May the Moon Goddess bless you.")
T.check("Saraki job (BR)", saraki:say(e, "job") == "I'm the mountain nagas' maharani. You would call it queen, I guess.")
T.check("Saraki timira (BR/EN)", has(saraki:say(e, "timira"), "very well known sage"))
T.check("Saraki son (BR)", has(saraki:say(e, "son"), "His name is Nihaka."))
T.check("Saraki foam stalker (BR)", has(saraki:say(e, "foam stalker"), "elemental water creatures"))
T.check("Saraki time", has(saraki:say(e, "time"), "It is exactly"))
a = saraki:say(e, "mission")
T.check("Saraki mission (BR/EN)", has(a, "The asuri stole some of our eggs!") and has(a, "Talk to Kaumudi") and e.storage[S.Eggs] == 1, a)
T.check("Saraki waits (ours)", has(saraki:say(e, "mission"), "Kaumudi"))
saraki:say(e, "bye")
T.check("Kaumudi greeting (BR/EN)", kaumudi:say(e, "hi") == "Greetings, two-leg.")
a = kaumudi:say(e, "mission")
T.check("Kaumudi mission (BR/EN)", has(a, "the maharani sent help!") and has(a, "talk to our shaman Vrisaki") and e.storage[S.Eggs] == 2, a)
kaumudi:say(e, "bye")
vrisaki:say(e, "hi")
a = vrisaki:say(e, "eggs")
T.check("Vrisaki naga eggs (BR/EN)", has(a, "Bring the fur of a parder") and has(a, "Here, take mine.") and e.storage[S.Eggs] == 3 and e.items[F.ITEM.chisel] == 1, a)
a = vrisaki:say(e, "naga eggs")
T.check("Vrisaki offerings reminder (ours)", has(a, "stony face"), a)
e.items[F.ITEM.chisel] = 0
a = vrisaki:say(e, "naga eggs")
T.check("Vrisaki lost chisel (ours)", has(a, "take another one") and e.items[F.ITEM.chisel] == 1, a)
e.storage[S.Eggs] = 4
a = vrisaki:say(e, "naga eggs")
T.check("Vrisaki vision (BR/EN)", has(a, "secret room deep down in the sunken temple") and e.storage[S.Eggs] == 5, a)
T.check("Vrisaki mission still the wedding (EN)", vrisaki:say(e, "mission") == "I think both of our people will benefit from this wedding.")
vrisaki:say(e, "bye")
kaumudi:say(e, "hi")
T.check("Kaumudi without the eggs (ours)", has(kaumudi:say(e, "mission"), "bring them back"))
e.items[F.ITEM.eggBag] = 1
a = kaumudi:say(e, "mission")
T.check("Kaumudi eggs back (BR/EN)", has(a, "You saved our precious babies!") and has(a, "You are their hatch-mother now") and e.storage[S.Eggs] == 6 and e.items[F.ITEM.nagaNest] == 1 and (e.items[F.ITEM.eggBag] or 0) == 0, a)
kaumudi:say(e, "bye")
saraki:say(e, "hi")
a = saraki:say(e, "mission")
T.check("Saraki Timira story (BR/EN)", has(a, "You saved our stolen eggs!") and has(a, "underneath the Emerald Gardens.") and e.storage[S.Eggs] == 7, a)
e.storage[S.TimiraRedeemed] = 0
T.check("Saraki before Timira (ours)", has(saraki:say(e, "mission"), "look after Timira") and e.storage[S.Eggs] == 7)
e.storage[S.TimiraRedeemed] = 1
a = saraki:say(e, "mission")
T.check("Saraki redeemed (BR/EN)", a == "You redeemed her! That's really good news for Moonfall and Silvertides alike. Now, Timira can once again further the relations of mountain folk and coast folk." and e.storage[S.Eggs] == 8, a)
T.check("quest complete for the boats", F.complete(e))
saraki:say(e, "bye")
a = jata:say(e, "hi")
T.check("Jata greeting (ours)", has(a, "welcome to Marapur"), a)
T.check("Jata map", jata:say(e, "map") ~= nil)
jata:say(e, "bye")

T.finish()
