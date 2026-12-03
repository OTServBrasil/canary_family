# Gaia Family server: The Rise of Podzilla's mission rooms that our map lacks (2026-12-02), built like the sea room
# (podzilla_sea.py). Ours, on the empty ocean east of the plant (floor 7):
#   * Protect the Bloom (part 2): a lever room and the sacred garden. The wikis describe a garden where Invader Bugs
#     walk anticlockwise (north, west, south, east; BR) past fertile earth towards The Bloom; seeds from the Wildly
#     Growing Plants thrown on the fertile earth grow blooming towers. Here: a grass garden, a dirt track between two
#     hedges (players cannot step on it), fertile earth squares beside the outer hedge, The Bloom at the track's
#     north-east corner.
# Positions must match FamilyPodzilla.BLOOM (data-otservbr-global/lib/others/family_podzilla.lua).
#
#   python3 -I tools/family/otbm/podzilla_rooms.py
# writes data-otservbr-global/world/custom/family-podzilla-rooms.otbm (+ side files).
import os, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import tiles

Z = 7
WALL_GROUND = 45470  # Podzilla's floor under its walls
WALL = 45490  # Podzilla's wall
FLOOR = 45470
GRASS = 106
TRACK = 7756  # dirt floor
EARTH = 7594  # earth: the fertile squares
HEDGE = 18911
LEVER = 2772
FORCEFIELD = 34111  # magic forcefield (the way out)
AID = 48825

LEVER_ROOM = (33974, 32050, 33982, 32056)  # walls included
LEVER_POS = (33981, 32053)
EXIT_POS = (33975, 32051)
ARENA = (33972, 32060, 34000, 32088)  # walls included
TRACK_BOX = (33980, 32068, 33992, 32080)  # the track is this rectangle's edge
FERTILE_STEP = 3


def ring(x0, y0, x1, y1):
    out = []
    for x in range(x0, x1 + 1):
        out += [(x, y0), (x, y1)]
    for y in range(y0 + 1, y1):
        out += [(x0, y), (x1, y)]
    return out


def fertile_squares():
    x0, y0, x1, y1 = TRACK_BOX
    band = ring(x0 - 2, y0 - 2, x1 + 2, y1 + 2)
    band.sort(key=lambda p: (p[1], p[0]))
    return [p for i, p in enumerate(sorted(band)) if i % FERTILE_STEP == 1]


def build():
    out = {}

    def put(x, y, ground, items=()):
        out[(x, y, Z)] = {'pos': (x, y, Z), 'ground': ground, 'items': list(items)}

    # lever room
    x0, y0, x1, y1 = LEVER_ROOM
    for x in range(x0, x1 + 1):
        for y in range(y0, y1 + 1):
            if x in (x0, x1) or y in (y0, y1):
                put(x, y, WALL_GROUND, [WALL])
            else:
                put(x, y, FLOOR)
    put(LEVER_POS[0], LEVER_POS[1], FLOOR, [(LEVER, AID)])
    put(EXIT_POS[0], EXIT_POS[1], FLOOR, [(FORCEFIELD, AID)])
    # the garden
    x0, y0, x1, y1 = ARENA
    for x in range(x0, x1 + 1):
        for y in range(y0, y1 + 1):
            if x in (x0, x1) or y in (y0, y1):
                put(x, y, WALL_GROUND, [WALL])
            else:
                put(x, y, GRASS)
    tx0, ty0, tx1, ty1 = TRACK_BOX
    for (x, y) in ring(tx0 - 1, ty0 - 1, tx1 + 1, ty1 + 1) + ring(tx0 + 1, ty0 + 1, tx1 - 1, ty1 - 1):
        put(x, y, GRASS, [HEDGE])
    for (x, y) in ring(tx0, ty0, tx1, ty1):
        put(x, y, TRACK)
    for (x, y) in fertile_squares():
        put(x, y, EARTH)
    return list(out.values())


if __name__ == '__main__':
    if len(sys.argv) > 1 and sys.argv[1] == '--fertile':
        print(fertile_squares())
        sys.exit(0)
    root = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))
    out = os.path.join(root, 'data-otservbr-global', 'world', 'custom', 'family-podzilla-rooms.otbm')
    squares = build()
    tiles.write(out, squares, 'Gaia Family: The Rise of Podzilla mission rooms (ours)')
    print('wrote %s: %d squares' % (out, len(squares)))
