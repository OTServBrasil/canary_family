# Gaia Family server: the mission rooms of Too Hot to Handle that our map lacks (2026-11-29).
# Our own designs (Rodrigo agreed to own designs for missing places): in Tibia the Gnome Scouting cave ends at
# 32474,31142,15 (TibiaWiki BR), so ours lies there; the wax study's place is unknown, ours is just south-west of it.
# Both rooms are entered from the Grotto of the Lost's two teleports (32181,31408,14 and 32188,31421,14). Part 3: the
# cave of The Lost Structure (entered from 32067,31479,13; BR puts its end at 32463,31077,15, ours ends there).
# Positions must match FamilyTooHot.scout, FamilyTooHot.wax and FamilyTooHot.lost
# (data-otservbr-global/lib/others/family_too_hot.lua).
#
#   python3 -I tools/family/otbm/too_hot_rooms.py
# writes data-otservbr-global/world/custom/family-too-hot-rooms.otbm (+ side files).
import os, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import tiles

Z = 15
FLOOR = 4394  # Grotto of the Lost cave floor
FILL = 26995  # Grotto rock
LAVA = 21477  # lava (decoration in the rock)
LAVA_HOLE = 20237
COLUMN = 36542
LEVER = 36709
FORCEFIELD = 1949
AID = 48822  # immovable mission objects (the scripts act on their squares)

SCOUT_AREAS = [
    (32424, 31146, 32430, 31152),  # start room
    (32431, 31148, 32445, 31150),
    (32443, 31136, 32445, 31150),
    (32443, 31136, 32460, 31138),
    (32458, 31136, 32460, 31146),
    (32458, 31144, 32468, 31146),
    (32468, 31138, 32478, 31147),  # the ancient ruins
]
SCOUT_LEVER = (32426, 31147)
SCOUT_EXIT = (32424, 31149)
SCOUT_HOLES = [(32436, 31148), (32440, 31150), (32444, 31143), (32450, 31138), (32455, 31136), (32459, 31141), (32464, 31146), (32470, 31139)]
RUINS = [(32472, 31140), (32476, 31140), (32472, 31144), (32476, 31144)]

WAX_AREA = (32410, 31163, 32422, 31174)
WAX_LEVER = (32412, 31173)
WAX_EXIT = (32416, 31174)
FIREPLACE = [((32415, 31163), 28166), ((32416, 31163), 28167)]
WOOD = (32411, 31163)
# The Lost Structure (part 3)
LOST_AREAS = [
    (32455, 31100, 32463, 31105),  # start room
    (32458, 31088, 32460, 31099),
    (32446, 31086, 32460, 31088),
    (32446, 31074, 32448, 31088),
    (32446, 31074, 32466, 31076),
    (32460, 31068, 32468, 31077),  # the lost structure
    (32456, 31093, 32457, 31095), (32450, 31089, 32452, 31090), (32444, 31080, 32445, 31082), (32454, 31072, 32456, 31073),  # bays
]
LOST_LEVER = (32456, 31100)
LOST_EXIT = (32459, 31105)
LOST_DOUSER = (32462, 31103)
DOUSER = 36839
SULPHUR = 36595
LOST_STONES = [(x, 31096) for x in (32458, 32459, 32460)] + [(x, 31092) for x in (32458, 32459, 32460)] + \
    [(32455, y) for y in (31086, 31087, 31088)] + [(32449, y) for y in (31086, 31087, 31088)] + \
    [(x, 31084) for x in (32446, 32447, 32448)] + [(x, 31079) for x in (32446, 32447, 32448)] + \
    [(32452, y) for y in (31074, 31075, 31076)] + [(32457, y) for y in (31074, 31075, 31076)]
LOST_HOLES = [(32456, 31094), (32451, 31090), (32444, 31081), (32455, 31072)]
LAVA_HOLE_DWELLING = 36584
STRUCTURE = [(32462, 31069), (32466, 31069), (32462, 31073), (32466, 31073)]

LAVA_SPOTS = [(32423, 31166), (32409, 31170), (32479, 31141), (32446, 31152), (32461, 31135)]


def build():
    out = {}

    def put(x, y, ground, items=()):
        out[(x, y, Z)] = {'pos': (x, y, Z), 'ground': ground, 'items': list(items)}

    inside = set()
    for (x1, y1, x2, y2) in SCOUT_AREAS + [WAX_AREA] + LOST_AREAS:
        for x in range(x1, x2 + 1):
            for y in range(y1, y2 + 1):
                inside.add((x, y))
    for (x, y) in inside:
        for dx in (-1, 0, 1):
            for dy in (-1, 0, 1):
                q = (x + dx, y + dy)
                if q not in inside and (q[0], q[1], Z) not in out:
                    put(q[0], q[1], FILL)
    for (x, y) in inside:
        put(x, y, FLOOR)
    for (x, y) in LAVA_SPOTS:
        if (x, y, Z) in out and (x, y) not in inside:
            put(x, y, LAVA)
    for (x, y) in SCOUT_HOLES:
        put(x, y, FLOOR, [LAVA_HOLE])
    for (x, y) in RUINS:
        put(x, y, FLOOR, [COLUMN])
    put(SCOUT_LEVER[0], SCOUT_LEVER[1], FLOOR, [(LEVER, AID)])
    put(SCOUT_EXIT[0], SCOUT_EXIT[1], FLOOR, [(FORCEFIELD, AID)])
    put(WAX_LEVER[0], WAX_LEVER[1], FLOOR, [(LEVER, AID)])
    put(WAX_EXIT[0], WAX_EXIT[1], FLOOR, [(FORCEFIELD, AID)])
    for (x, y), iid in FIREPLACE:
        put(x, y, FLOOR, [(iid, AID)])
    put(WOOD[0], WOOD[1], FLOOR, [(36721, AID)])
    for (x, y) in LOST_STONES:
        put(x, y, FLOOR, [SULPHUR])
    for (x, y) in LOST_HOLES:
        put(x, y, FLOOR, [LAVA_HOLE_DWELLING])
    for (x, y) in STRUCTURE:
        put(x, y, FLOOR, [COLUMN])
    put(LOST_LEVER[0], LOST_LEVER[1], FLOOR, [(LEVER, AID)])
    put(LOST_EXIT[0], LOST_EXIT[1], FLOOR, [(FORCEFIELD, AID)])
    put(LOST_DOUSER[0], LOST_DOUSER[1], FLOOR, [(DOUSER, AID)])
    return list(out.values())


if __name__ == '__main__':
    root = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))
    out = os.path.join(root, 'data-otservbr-global', 'world', 'custom', 'family-too-hot-rooms.otbm')
    squares = build()
    tiles.write(out, squares, 'Gaia Family: the Too Hot to Handle mission rooms our map lacks')
    print('wrote %s: %d squares' % (out, len(squares)))
