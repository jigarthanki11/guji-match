"""Things around the house pictures."""
import math

from common import C, E, INK, L, P, R, S, poly, shine

FLOOR = R(10, 176, 180, 8, '#D7CCC8', 4)
WOOD, WOOD_DARK = '#A1887F', '#795548'


def chair():
    return (FLOOR + R(52, 20, 14, 156, WOOD_DARK, 5) + R(134, 20, 14, 156, WOOD_DARK, 5)
            + R(52, 26, 96, 14, WOOD, 6) + R(52, 54, 96, 12, WOOD, 6)
            + R(44, 100, 112, 18, '#8D6E63', 6) + R(56, 118, 12, 58, WOOD, 4) + R(132, 118, 12, 58, WOOD, 4)
            + E(100, 98, 50, 8, '#EF5350'))


def table():
    return (FLOOR + R(14, 70, 172, 18, WOOD, 6) + R(22, 88, 156, 10, WOOD_DARK)
            + R(30, 96, 14, 80, WOOD, 4) + R(156, 96, 14, 80, WOOD, 4)
            + R(84, 44, 32, 26, '#FFFFFF', 4, 'stroke="#90CAF9" stroke-width="4"') + E(100, 46, 14, 3, '#FFCC80')
            + C(140, 56, 14, '#E53935') + S('M140 42 Q142 34 148 32', '#6D4C41', 3))


def door():
    return (FLOOR + R(46, 14, 108, 166, '#6D4C41', 6) + R(54, 22, 92, 154, '#A0522D', 4)
            + R(66, 34, 68, 50, '#8B4513', 4) + R(66, 98, 68, 64, '#8B4513', 4)
            + C(134, 104, 7, '#FFD54F') + C(132, 102, 2.5, '#FFF8E1'))


def window():
    return (R(24, 20, 152, 160, '#8D6E63', 8) + R(34, 30, 132, 140, '#B3E5FC')
            + C(70, 66, 14, '#FFF59D') + C(140, 130, 16, '#FFFFFF') + C(124, 136, 12, '#FFFFFF')
            + R(94, 30, 12, 140, '#8D6E63') + R(34, 94, 132, 12, '#8D6E63')
            + R(16, 168, 168, 14, '#A1887F', 4) + shine(130, 60, 6, 18, 30, 0.6))


def clock():
    ticks = ''.join(L([(100 + 52 * math.cos(math.radians(a)), 100 + 52 * math.sin(math.radians(a))),
                       (100 + 60 * math.cos(math.radians(a)), 100 + 60 * math.sin(math.radians(a)))], INK, 5 if a % 90 == 0 else 3)
                    for a in range(0, 360, 30))
    return (C(100, 100, 82, '#29B6F6') + C(100, 100, 68, '#FFFFFF') + ticks
            + L([(100, 100), (100, 58)], INK, 7) + L([(100, 100), (130, 114)], INK, 6) + C(100, 100, 7, '#E53935')
            + C(44, 26, 18, '#29B6F6') + C(156, 26, 18, '#29B6F6'))


def fan():
    blade = 'M100 100 Q90 40 108 24 Q128 40 106 100 Z'
    return (C(100, 100, 88, 'none', 'stroke="#B0BEC5" stroke-width="5"')
            + ''.join(P(blade, '#4FC3F7', f'transform="rotate({a} 100 100)"') for a in (0, 120, 240))
            + C(100, 100, 18, '#0288D1') + C(100, 100, 7, '#B3E5FC'))


def television():
    return (FLOOR + R(56, 156, 88, 12, '#455A64', 4) + R(92, 140, 16, 20, '#455A64')
            + R(16, 30, 168, 112, '#37474F', 12) + R(28, 40, 144, 92, '#4FC3F7', 4)
            + P('M28 132 L80 80 L112 112 L136 92 L172 132 Z', '#66BB6A') + C(140, 64, 12, '#FFF59D')
            + L([(70, 30), (50, 6)], '#455A64', 4) + L([(130, 30), (150, 6)], '#455A64', 4))


def telephone():
    return (R(36, 96, 128, 76, '#E53935', 20) + P('M60 96 L72 70 H128 L140 96 Z', '#C62828')
            + C(100, 134, 28, '#FFFFFF') + C(100, 134, 10, '#E53935')
            + ''.join(C(100 + 20 * math.cos(math.radians(a)), 134 + 20 * math.sin(math.radians(a)), 3.5, INK) for a in range(-150, 150, 36))
            + P('M24 66 Q20 40 50 40 H150 Q180 40 176 66 L156 70 Q150 56 140 56 H60 Q50 56 44 70 Z', '#D32F2F'))


def key():
    return ('<g transform="rotate(-35 100 100)">' + C(52, 100, 34, '#FFC107') + C(52, 100, 14, '#FFFFFF')
            + R(80, 92, 104, 16, '#FFC107', 6) + R(150, 106, 12, 22, '#FFC107', 3) + R(168, 106, 12, 16, '#FFC107', 3)
            + E(40, 84, 8, 5, '#FFF8E1', -30, 'opacity="0.7"') + '</g>')


def sofa():
    return (FLOOR + R(26, 60, 148, 70, '#7E57C2', 16) + R(12, 92, 40, 70, '#673AB7', 14) + R(148, 92, 40, 70, '#673AB7', 14)
            + R(46, 108, 108, 40, '#9575CD', 10) + L([(100, 110), (100, 146)], '#7E57C2', 3)
            + R(30, 160, 10, 16, WOOD_DARK, 3) + R(160, 160, 10, 16, WOOD_DARK, 3)
            + R(58, 76, 30, 28, '#FFCA28', 8, 'transform="rotate(-10 73 90)"'))


def cup():
    return (E(100, 166, 76, 14, '#E0E0E0') + S('M146 84 Q182 84 180 112 Q178 138 144 136', '#E53935', 12)
            + P('M44 60 H156 L146 150 Q100 164 54 150 Z', '#E53935') + E(100, 60, 56, 12, '#C62828')
            + E(100, 62, 48, 8, '#8D6E63') + C(80, 104, 9, '#FFFFFF') + C(112, 118, 9, '#FFFFFF')
            + S('M84 46 Q78 30 86 18 M104 44 Q98 28 106 16', '#CFD8DC', 4))


def plate():
    return (E(100, 108, 88, 64, '#90A4AE') + E(100, 102, 88, 64, '#ECEFF1') + E(100, 102, 64, 44, '#FFFFFF')
            + E(100, 102, 64, 44, 'none', 0, 'stroke="#CFD8DC" stroke-width="3"')
            + C(80, 96, 14, '#FFA726') + C(116, 92, 12, '#66BB6A') + E(104, 116, 20, 8, '#FDD835'))


def spoon():
    return ('<g transform="rotate(40 100 100)">' + E(100, 46, 26, 36, '#B0BEC5') + E(100, 44, 18, 28, '#CFD8DC')
            + R(92, 78, 16, 108, '#B0BEC5', 8) + shine(92, 36, 5, 12, 0, 0.7) + '</g>')


def broom():
    return ('<g transform="rotate(25 100 100)">' + R(92, 4, 16, 100, '#A1887F', 6)
            + R(84, 96, 32, 16, '#E53935', 4)
            + P('M84 110 L52 192 H148 L116 110 Z', '#E6C35C')
            + ''.join(L([(90 + i * 4, 114), (60 + i * 16, 190)], '#C9A43B', 2.5) for i in range(6)) + '</g>')


def lamp():
    flame = P('M100 22 Q122 56 110 80 Q100 92 90 80 Q78 56 100 22 Z', '#FFB300') + P('M100 46 Q110 64 104 78 Q100 84 96 78 Q90 64 100 46 Z', '#FFEB3B')
    return (C(100, 70, 46, '#FFF59D', 'opacity="0.35"') + flame
            + P('M30 100 Q40 160 100 164 Q160 160 170 100 Q100 116 30 100 Z', '#D84315')
            + E(100, 100, 70, 14, '#FF7043') + E(100, 100, 56, 8, '#BF360C')
            + L([(100, 96), (100, 84)], '#5D4037', 4)
            + ''.join(C(x, 132, 5, '#FFD54F') for x in (64, 82, 100, 118, 136)))


HOME = dict(chair=chair, table=table, door=door, window=window, clock=clock, fan=fan, television=television,
            telephone=telephone, key=key, sofa=sofa, cup=cup, plate=plate, spoon=spoon, broom=broom, lamp=lamp)
