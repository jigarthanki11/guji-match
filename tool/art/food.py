"""Food pictures."""
import random

from common import C, E, INK, L, P, R, S, poly, shine

STEEL = '#B0BEC5'


def plate(cy=150, rx=82, ry=22):
    return E(100, cy + 4, rx, ry, '#90A4AE') + E(100, cy, rx, ry, '#ECEFF1') + E(100, cy, rx - 16, ry - 6, '#FFFFFF')


def bowl(fill, top='#ECEFF1', color=STEEL):
    return (P('M30 100 Q34 170 100 172 Q166 170 170 100 Z', color)
            + E(100, 100, 70, 18, top) + E(100, 102, 62, 14, fill))


def spots(n, cx, cy, rx, ry, color, r=4, seed=1):
    rnd = random.Random(seed)
    out = ''
    for _ in range(n):
        while True:
            x, y = rnd.uniform(-1, 1), rnd.uniform(-1, 1)
            if x * x + y * y < 0.8:
                break
        out += E(cx + x * rx, cy + y * ry, r, r * 0.7, color, rnd.randint(0, 90))
    return out


def roti():
    return (plate(146) + E(100, 112, 70, 40, '#E8C27E') + E(100, 108, 66, 36, '#F2D39A')
            + spots(14, 100, 108, 56, 28, '#B9803E', 5, 3))


def rice():
    pts = [(70, 120), (84, 104), (100, 96), (116, 104), (130, 120), (92, 116), (108, 114), (78, 130),
           (122, 130), (100, 130), (88, 90), (110, 86), (100, 76), (60, 134), (140, 134)]
    grains = ''.join(E(x, y, 5, 2.2, '#FFFFFF', (x * 7 + y * 3) % 180, 'stroke="#E0E0E0" stroke-width="1"') for x, y in pts)
    return (plate(146) + P('M44 140 Q50 70 100 66 Q150 70 156 140 Z', '#FAFAFA')
            + P('M120 70 Q150 76 156 140 H124 Q134 100 120 70 Z', '#ECEFF1') + grains
            + S('M80 52 Q74 40 82 30 M100 50 Q94 38 102 28 M120 52 Q114 40 122 30', '#CFD8DC', 3))


def dal():
    return (bowl('#FBC02D') + C(84, 100, 3, '#F57F17') + C(110, 104, 3, '#F57F17') + C(124, 98, 2.5, '#2E7D32')
            + C(74, 104, 2.5, '#2E7D32') + E(100, 98, 20, 4, '#FFE082', 0, 'opacity="0.8"')
            + shine(50, 130, 6, 16, 10, 0.5))


def khichdi():
    return (bowl('#E6C35C', color='#8D6E63', top='#A1887F')
            + spots(26, 100, 100, 54, 10, '#F5E1A4', 4, 5) + spots(10, 100, 100, 50, 9, '#7CB342', 2.5, 7)
            + P('M88 86 Q100 70 112 86 Q100 92 88 86 Z', '#FFE082')
            + L([(140, 92), (176, 40)], STEEL, 8) + E(178, 36, 10, 14, STEEL, 35))


def dhokla():
    def piece(x, y):
        return (P(f'M{x} {y} l40 -10 l20 14 l-40 10 Z', '#FFE082') + P(f'M{x} {y} l40 -10 v26 l-40 10 Z', '#FBC02D')
                + P(f'M{x + 40} {y - 10} l20 14 v26 l-20 -14 Z', '#F9A825')
                + spots(5, x + 30, y - 2, 12, 4, INK, 1.6, x + y))
    return (plate(150) + piece(40, 132) + piece(90, 142) + piece(66, 110)
            + P('M120 100 Q150 90 160 110 Q146 104 124 108 Z', '#43A047')
            + E(134, 160, 6, 3, '#66BB6A') + E(60, 162, 6, 3, '#66BB6A'))


def puri():
    return (plate(152) + E(70, 126, 44, 26, '#E0A040') + E(70, 120, 40, 22, '#F4BE5C')
            + E(130, 122, 46, 30, '#D9952F') + E(130, 114, 42, 26, '#F2B54C')
            + E(100, 96, 44, 28, '#E0A040') + E(100, 90, 40, 24, '#F7C76B')
            + spots(6, 100, 90, 30, 14, '#C77F22', 3, 9) + shine(86, 82, 10, 5, 0, 0.5))


def glass(fill, level=70):
    return (P('M54 40 L146 40 L136 180 Q100 188 64 180 Z', '#E3F2FD', 'opacity="0.8"')
            + P(f'M{54 + level * 0.07:.1f} {level} L{146 - level * 0.07:.1f} {level} L136 180 Q100 188 64 180 Z', fill)
            + S('M54 40 L64 180 Q100 188 136 180 L146 40', '#B3E5FC', 3)
            + E(100, 40, 46, 6, '#E3F2FD', 0, 'stroke="#B3E5FC" stroke-width="3"'))


def milk():
    return glass('#FFFFFF', 64) + P('M120 64 L141.5 64 L136 180 Q126 183 116 184 Z', '#E8EEF2') + \
        E(100, 64, 41, 6, '#F5F5F5') + S('M80 30 Q74 18 82 8 M100 30 Q94 18 102 8 M120 30 Q114 18 122 8', '#CFD8DC', 3) + \
        S('M54 40 L64 180 Q100 188 136 180 L146 40', '#B3E5FC', 3)


def water():
    return (glass('#4FC3F7', 74) + E(100, 74, 41, 6, '#81D4FA') + C(90, 120, 4, '#E1F5FE') + C(110, 140, 3, '#E1F5FE')
            + C(98, 160, 2.5, '#E1F5FE') + shine(70, 110, 5, 28, 0, 0.6))


def yoghurt():
    return (P('M38 80 Q30 150 70 176 H130 Q170 150 162 80 Z', '#BF6B3B')
            + S('M44 120 Q100 136 156 120', '#A0522D', 5)
            + E(100, 80, 64, 18, '#A0522D') + E(100, 80, 56, 13, '#FFFFFF')
            + E(90, 76, 22, 5, '#F5F5F5') + L([(126, 78), (160, 30)], STEEL, 7) + E(126, 82, 12, 6, STEEL))


def butter():
    return (plate(150, 84, 24) + P('M46 126 L70 98 H150 L134 126 Z', '#FFF176')
            + R(46, 126, 88, 30, '#FDD835') + P('M134 126 L150 98 V128 L134 156 Z', '#FBC02D')
            + P('M80 98 Q96 84 104 98 Z', '#FFF59D') + L([(150, 120), (186, 92)], '#90A4AE', 6))


def honey():
    return (R(46, 64, 108, 112, '#FFB300', 24)
            + R(54, 108, 92, 46, '#FFF8E1', 8) + P('M84 120 l16 -9 l16 9 v18 l-16 9 l-16 -9 Z', '#FFB300')
            + R(56, 44, 88, 24, '#8D6E63', 6) + P('M56 68 Q70 84 84 68 Q100 90 116 68 Q130 82 144 68 Z', '#FFB300')
            + L([(150, 40), (176, 14)], '#A1887F', 6) + E(146, 46, 10, 8, '#A1887F', -40)
            + shine(64, 140, 5, 16, 0))


def ladoo():
    balls = ''.join(C(x, y, 24, '#FFA726') + spots(6, x, y, 16, 16, '#F57C00', 2.2, x)
                    + C(x - 8, y - 8, 6, '#FFE0B2', 'opacity="0.6"')
                    for x, y in [(66, 140), (112, 140), (158, 140), (89, 102), (135, 102), (112, 64)])
    return plate(160, 90, 18) + balls


def jalebi():
    def spiral(cx, cy, s):
        return S(f'M{cx} {cy} m-{4 * s} 0 a{4 * s} {4 * s} 0 1 1 {8 * s} 0 a{8 * s} {8 * s} 0 1 1 -{16 * s} 0 '
                 f'a{12 * s} {12 * s} 0 1 1 {24 * s} 0 a{16 * s} {16 * s} 0 1 1 -{30 * s} 4', '#FB8C00', 7 * s) + \
            S(f'M{cx} {cy} m-{4 * s} 0 a{4 * s} {4 * s} 0 1 1 {8 * s} 0 a{8 * s} {8 * s} 0 1 1 -{16 * s} 0 '
              f'a{12 * s} {12 * s} 0 1 1 {24 * s} 0 a{16 * s} {16 * s} 0 1 1 -{30 * s} 4', '#FFB74D', 2.5 * s)
    return plate(156, 86, 20) + spiral(66, 126, 1.2) + spiral(136, 126, 1.2) + spiral(100, 96, 1.3)


def ice_cream():
    return (P('M64 102 L100 190 L136 102 Z', '#D7A35B')
            + S('M74 112 L118 160 M96 104 L128 132 M126 112 L86 160 M104 104 L74 132', '#B07D3A', 3)
            + C(100, 66, 32, '#F48FB1') + C(76, 92, 26, '#FFF3E0') + C(124, 92, 26, '#8D6E63')
            + P('M52 100 Q100 116 148 100 L146 108 Q100 124 54 108 Z', '#F8BBD0')
            + C(100, 30, 9, '#E53935') + S('M100 22 Q104 10 112 8', '#43A047', 3)
            + spots(7, 100, 64, 22, 20, '#FFFFFF', 2, 4) + shine(88, 52, 8, 5))


def biscuit():
    def b(cx, cy):
        return (C(cx, cy + 4, 40, '#B9803E') + C(cx, cy, 40, '#E2A85A') + C(cx, cy, 32, '#EBB86E', 'stroke="#D4964A" stroke-width="2" stroke-dasharray="4 4"')
                + ''.join(C(cx + dx, cy + dy, 3, '#B9803E') for dx, dy in [(-12, -10), (12, -10), (0, 4), (-12, 16), (12, 16)]))
    return b(70, 120) + b(130, 100) + b(110, 146)


FOOD = dict(roti=roti, rice=rice, dal=dal, khichdi=khichdi, dhokla=dhokla, puri=puri, milk=milk, water=water,
            yoghurt=yoghurt, butter=butter, honey=honey, ladoo=ladoo, jalebi=jalebi, ice_cream=ice_cream, biscuit=biscuit)
