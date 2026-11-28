# Gaia Family server: the ghost captain's ship of A Pirate's Death to Me (2026-11-28), missing on our map.
# Our own design (Rodrigo agreed): a compact ship of three decks in the empty netherworld around
# TibiaWiki EN's ship position (floor 13 near 32209,32313), with the event's objects from the client data:
# telescopes on the upper deck, the purple flame with its charging tile, the fire/energy/earth shrines,
# spectral vortexes and grates on the middle deck, the kit chest and duster wardrobe on the lower deck, and the
# boarding room with the glowing switches and the lever. Positions must match FamilyPirateDeath
# (data-otservbr-global/lib/others/family_pirate_death.lua).
#
#   python3 -I tools/family/otbm/ghost_ship.py
# writes data-otservbr-global/world/custom/family-ghost-ship.otbm (+ side files).
import os, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import tiles

X1, Y1, X2, Y2 = 32201, 32301, 32209, 32319  # deck interior (bow north)
FLOOR = 408  # wooden floor
RAIL_SIDE = 4920  # ship railing along the sides
WALL_SIDE = 4904  # ship cabin wall (west/east)
WALL_END = 4905  # ship cabin wall (north/south)
MAST = 4940
TRAPDOOR = 432
LADDER = 1948
TELESCOPES = {'bow': ((32205, 32301), 3484), 'stern': ((32205, 32319), 3485), 'starboard': ((32209, 32310), 3486), 'port': ((32201, 32310), 3487)}
FLAME = (32201, 32310)  # purple flame (12134), middle deck
CHARGE = (32202, 32310)  # the charging tile "right of it"
SHRINES = {'fire': ((32205, 32301), 12136), 'energy': ((32205, 32319), 12238), 'earth': ((32209, 32310), 12242)}
VORTEX = 12135
GRATE = 22795  # metal grate (a ground)
VORTEXES = [(32204, 32305), (32207, 32307), (32203, 32313), (32206, 32315), (32208, 32314)]
GRATES = [(32203, 32306), (32206, 32309), (32204, 32316), (32207, 32312)]
HATCH_UP = (32202, 32302)  # upper <-> middle
HATCH_DOWN = (32208, 32318)  # middle <-> lower
CHEST = ((32209, 32301), 12141)  # emergency kits
WARDROBE = ((32208, 32301), 12142)  # ghost dusters
MASTS = [(32205, 32304), (32205, 32316)]
# boarding room (floor 13, west of the ship)
ROOM = (32190, 32306, 32196, 32314)
SWITCHES = [(32192, 32310), (32193, 32310), (32194, 32310), (32195, 32310)]
LEVER = (32193, 32308)
ROOM_EXIT = (32191, 32313)
AID = 48821  # immovable event objects (the scripts act on their squares)


def build():
    out = {}

    def put(x, y, z, ground, items=()):
        out[(x, y, z)] = {'pos': (x, y, z), 'ground': ground, 'items': list(items)}

    for z in (12, 13, 14):
        for x in range(X1 - 1, X2 + 2):
            for y in range(Y1 - 1, Y2 + 2):
                inside = X1 <= x <= X2 and Y1 <= y <= Y2
                if inside:
                    put(x, y, z, FLOOR)
                elif z == 12:
                    put(x, y, z, FLOOR, [RAIL_SIDE if x in (X1 - 1, X2 + 1) else WALL_END])
                else:
                    put(x, y, z, FLOOR, [WALL_SIDE if x in (X1 - 1, X2 + 1) else WALL_END])
    # upper deck
    for name, ((x, y), tid) in TELESCOPES.items():
        put(x, y, 12, FLOOR, [(tid, AID)])
    for x, y in MASTS:
        put(x, y, 12, FLOOR, [MAST])
        put(x, y, 14, FLOOR, [MAST])
    put(HATCH_UP[0], HATCH_UP[1], 12, TRAPDOOR)
    # middle deck
    put(HATCH_UP[0], HATCH_UP[1], 13, FLOOR, [LADDER])
    put(FLAME[0], FLAME[1], 13, FLOOR, [(12134, AID)])
    put(CHARGE[0], CHARGE[1], 13, 10145)
    for name, ((x, y), sid) in SHRINES.items():
        put(x, y, 13, FLOOR, [(sid, AID)])
    for x, y in VORTEXES:
        put(x, y, 13, FLOOR, [(VORTEX, AID)])
    for x, y in GRATES:
        put(x, y, 13, GRATE)
    put(HATCH_DOWN[0], HATCH_DOWN[1], 13, TRAPDOOR)
    # lower deck
    put(HATCH_DOWN[0], HATCH_DOWN[1], 14, FLOOR, [LADDER])
    put(CHEST[0][0], CHEST[0][1], 14, FLOOR, [(CHEST[1], AID)])
    put(WARDROBE[0][0], WARDROBE[0][1], 14, FLOOR, [(WARDROBE[1], AID)])
    # boarding room
    x1, y1, x2, y2 = ROOM
    for x in range(x1, x2 + 1):
        for y in range(y1, y2 + 1):
            edge = x in (x1, x2) or y in (y1, y2)
            put(x, y, 13, FLOOR, [WALL_SIDE if x in (x1, x2) else WALL_END] if edge else [])
    for x, y in SWITCHES:
        put(x, y, 13, 10145)
    put(LEVER[0], LEVER[1], 13, FLOOR, [(2772, AID)])
    put(ROOM_EXIT[0], ROOM_EXIT[1], 13, FLOOR, [(1949, AID)])
    return list(out.values())


if __name__ == '__main__':
    root = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))
    out = os.path.join(root, 'data-otservbr-global', 'world', 'custom', 'family-ghost-ship.otbm')
    squares = build()
    tiles.write(out, squares, 'Gaia Family: the ghost ship of A Pirate\'s Death to Me')
    print('wrote %s: %d squares' % (out, len(squares)))
