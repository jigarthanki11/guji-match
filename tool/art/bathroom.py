"""Bathroom pictures."""
from common import C, E, L, P, R, S, face, shine

TILE = '#E0F2F1'


def bubble(x, y, r):
    return C(x, y, r, '#E1F5FE', 'opacity="0.7" stroke="#81D4FA" stroke-width="2.5"') + C(x - r * 0.35, y - r * 0.35, r * 0.25, '#FFFFFF')


def toothbrush():
    return ('<g transform="rotate(-35 100 100)">' + R(30, 92, 120, 18, '#26A69A', 9) + R(40, 96, 60, 10, '#80CBC4', 5)
            + R(146, 90, 40, 20, '#B2DFDB', 4)
            + ''.join(R(148 + i * 7, 64, 5, 28, '#FFFFFF', 2, 'stroke="#B0BEC5" stroke-width="1"') for i in range(5))
            + P('M146 66 Q166 50 186 62 Q176 76 150 72 Z', '#4FC3F7') + '</g>')


def toothpaste():
    return ('<g transform="rotate(-20 100 100)">' + P('M30 70 H150 L150 130 H30 L20 100 Z', '#FFFFFF', 'stroke="#90CAF9" stroke-width="4"')
            + R(20, 66, 12, 68, '#E53935', 3) + R(150, 86, 18, 28, '#1E88E5', 3) + R(168, 90, 14, 20, '#1E88E5', 4)
            + R(60, 84, 60, 32, '#E53935', 6) + S('M70 100 H110', '#FFFFFF', 5)
            + '</g>' + S('M150 56 Q170 40 186 52 Q196 60 186 70', '#4FC3F7', 9))


def soap():
    return (bubble(140, 40, 16) + bubble(110, 30, 10) + bubble(168, 64, 9)
            + E(100, 160, 76, 14, '#B2DFDB') + R(34, 84, 132, 72, '#F48FB1', 30) + R(42, 84, 116, 58, '#F8BBD0', 28)
            + S('M70 112 Q100 98 130 112', '#F06292', 5) + shine(64, 100, 12, 6, -10, 0.7))


def towel():
    return (L([(20, 40), (180, 40)], '#90A4AE', 8) + C(20, 40, 8, '#78909C') + C(180, 40, 8, '#78909C')
            + P('M40 36 H160 V176 H40 Z', '#4DB6AC') + R(40, 36, 30, 140, '#26A69A')
            + R(40, 140, 120, 10, '#FFFFFF') + R(40, 156, 120, 6, '#FFFFFF')
            + ''.join(L([(x, 176), (x, 186)], '#4DB6AC', 3) for x in range(46, 160, 10)))


def bucket():
    return (S('M44 72 Q100 6 156 72', '#546E7A', 6) + P('M36 70 H164 L150 178 H50 Z', '#1E88E5')
            + E(100, 70, 64, 14, '#1565C0') + E(100, 72, 56, 9, '#4FC3F7')
            + R(42, 98, 116, 10, '#1565C0') + shine(66, 130, 6, 24, 10, 0.4))


def mug():
    return (E(100, 70, 54, 12, '#E0E0E0') + P('M46 70 H154 L146 170 Q100 182 54 170 Z', '#EF5350')
            + E(100, 70, 54, 12, '#C62828') + E(100, 72, 46, 8, '#4FC3F7')
            + S('M152 86 Q186 90 184 120 Q182 146 148 146', '#EF5350', 14) + shine(70, 116, 6, 24, 0, 0.4))


def tap():
    return (R(20, 30, 160, 140, TILE, 8) + R(24, 54, 38, 40, '#B0BEC5', 6)
            + P('M62 64 H130 Q160 64 160 96 V110 H138 V98 Q138 88 128 88 H62 Z', '#B0BEC5')
            + R(84, 40, 20, 26, '#90A4AE', 4) + R(70, 34, 48, 10, '#E53935', 5)
            + R(134, 108, 30, 8, '#90A4AE', 3)
            + P('M149 120 q-9 14 0 20 q9 -6 0 -20 Z', '#29B6F6') + P('M149 150 q-7 11 0 15 q7 -4 0 -15 Z', '#29B6F6')
            + shine(100, 72, 20, 3, 0, 0.6))


def shower():
    return (L([(160, 190), (160, 30), (120, 30)], '#90A4AE', 10) + P('M80 44 H150 L140 64 H90 Z', '#B0BEC5')
            + ''.join(L([(x, 72), (x - (115 - x) * 0.4, 180)], '#4FC3F7', 4, ) for x in range(96, 140, 8))
            + C(60, 150, 4, '#81D4FA') + C(170, 120, 4, '#81D4FA'))


def bathtub():
    return (R(14, 176, 172, 8, TILE, 4) + bubble(64, 80, 14) + bubble(92, 70, 18) + bubble(124, 78, 15) + bubble(150, 88, 11)
            + P('M18 100 H182 V120 Q182 160 140 164 H60 Q18 160 18 120 Z', '#FFFFFF', 'stroke="#80CBC4" stroke-width="5"')
            + R(14, 94, 172, 12, '#80CBC4', 6) + R(40, 160, 14, 18, '#90A4AE', 4) + R(146, 160, 14, 18, '#90A4AE', 4)
            + L([(30, 94), (30, 56), (50, 56)], '#90A4AE', 6))


def toilet():
    return (R(14, 176, 172, 8, TILE, 4) + R(56, 20, 88, 60, '#FFFFFF', 10, 'stroke="#B0BEC5" stroke-width="4"')
            + R(120, 30, 16, 8, '#90A4AE', 4)
            + P('M40 92 H160 Q160 140 120 148 L126 176 H74 L80 148 Q40 140 40 92 Z', '#FFFFFF', 'stroke="#B0BEC5" stroke-width="4"')
            + E(100, 92, 64, 16, '#ECEFF1', 0, 'stroke="#B0BEC5" stroke-width="4"') + E(100, 92, 46, 9, '#B3E5FC'))


def comb():
    return ('<g transform="rotate(-20 100 100)">' + R(20, 70, 160, 28, '#AB47BC', 10)
            + ''.join(R(28 + i * 11, 92, 6, 46, '#AB47BC', 3) for i in range(14)) + shine(60, 80, 24, 4, 0, 0.5) + '</g>')


def mirror():
    return (E(100, 90, 64, 78, '#FFB74D') + E(100, 90, 54, 68, '#B3E5FC')
            + P('M66 50 L86 40 L58 110 L50 100 Z', '#E1F5FE') + P('M110 140 L140 96 L144 108 L120 144 Z', '#E1F5FE')
            + face(100, 92, 0.9) + R(88, 166, 24, 16, '#FFB74D', 4) + R(64, 178, 72, 10, '#FB8C00', 5))


def shampoo():
    return (R(80, 18, 16, 20, '#455A64', 3) + R(86, 10, 34, 10, '#455A64', 3) + R(116, 12, 10, 16, '#455A64', 3)
            + R(70, 36, 36, 14, '#455A64', 4) + R(50, 50, 100, 130, '#7E57C2', 22) + R(64, 86, 72, 60, '#FFFFFF', 10)
            + P('M100 96 q-14 20 0 30 q14 -10 0 -30 Z', '#4FC3F7') + bubble(152, 60, 12) + bubble(166, 92, 8)
            + shine(64, 70, 5, 12, 0, 0.6))


def sponge():
    pts = [(60, 112), (88, 126), (120, 110), (146, 134), (72, 150), (108, 156), (140, 156), (96, 104)]
    holes = ''.join(E(x, y, 6 + (x + y) % 5, (6 + (x + y) % 5) * 0.8, '#FBC02D') for x, y in pts)
    return (bubble(54, 44, 12) + bubble(150, 40, 16) + bubble(120, 20, 8)
            + R(34, 64, 132, 108, '#FFEB3B', 24) + R(34, 64, 132, 30, '#66BB6A', 14) + R(34, 80, 132, 14, '#66BB6A')
            + holes)


def bubbles():
    tints = ['#E1F5FE', '#F3E5F5', '#E8F5E9', '#FFF8E1']
    return ''.join(C(x, y, r, tints[i % 4], 'opacity="0.85" stroke="#4FC3F7" stroke-width="4"')
                   + C(x - r * 0.35, y - r * 0.35, r * 0.25, '#FFFFFF')
                   for i, (x, y, r) in enumerate([(70, 120, 44), (138, 82, 34), (140, 150, 22), (54, 48, 20),
                                                  (100, 40, 12), (170, 34, 10), (30, 170, 10), (176, 120, 8)]))


BATHROOM = dict(toothbrush=toothbrush, toothpaste=toothpaste, soap=soap, towel=towel, bucket=bucket, mug=mug, tap=tap,
                shower=shower, bathtub=bathtub, toilet=toilet, comb=comb, mirror=mirror, shampoo=shampoo, sponge=sponge,
                bubbles=bubbles)
