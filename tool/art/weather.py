"""Weather pictures."""
import math

from common import C, E, INK, L, P, R, S, cheeks, eyes, face, poly, shine, smile


def cloud_shape(cx, cy, s=1.0, color='#FFFFFF', shade='#E3F2FD'):
    def k(dx, dy, r, c):
        return C(cx + dx * s, cy + dy * s, r * s, c)
    return (k(-40, 14, 26, shade) + k(0, 0, 38, shade) + k(40, 12, 28, shade) + R(cx - 40 * s, cy + 10 * s, 80 * s, 32 * s, shade, 0)
            + k(-40, 8, 26, color) + k(0, -6, 38, color) + k(40, 6, 28, color) + R(cx - 40 * s, cy + 4 * s, 80 * s, 30 * s, color, 0))


def sun_shape(cx, cy, r, rays=True):
    out = ''
    if rays:
        for i in range(12):
            a = math.radians(i * 30)
            out += L([(cx + (r + 8) * math.cos(a), cy + (r + 8) * math.sin(a)),
                      (cx + (r + 24) * math.cos(a), cy + (r + 24) * math.sin(a))], '#FFB300', 8)
    return out + C(cx, cy, r, '#FFCA28')


def drops(xs, y0, color='#29B6F6', n=2, gap=26):
    return ''.join(P(f'M{x} {y0 + j * gap + (i % 2) * 12} q-7 12 0 16 q7 -4 0 -16 Z', color, 'transform="scale(1)"')
                   .replace('q-7 12 0 16 q7 -4 0 -16', 'q-8 12 -4 18 q6 4 8 -4 q0 -6 -4 -14')
                   for i, x in enumerate(xs) for j in range(n))


def sun():
    return sun_shape(100, 100, 52) + face(100, 98, 1.3)


def cloud():
    return C(100, 100, 92, '#B3E5FC') + cloud_shape(100, 90, 1.4, '#FFFFFF', '#90CAF9') + face(100, 100, 1.0)


def rain():
    return (cloud_shape(100, 58, 1.2, '#B0BEC5', '#90A4AE')
            + ''.join(P(f'M{x} {y} q-9 14 0 20 q9 -6 0 -20 Z', '#29B6F6') for x, y in
                      [(56, 120), (86, 132), (116, 120), (146, 132), (70, 158), (100, 168), (130, 158)]))


def wind():
    return (S('M20 70 H120 Q146 70 146 48 Q146 30 128 30 Q114 30 112 44', '#4FC3F7', 9)
            + S('M20 104 H156 Q182 104 182 126 Q182 146 162 146 Q148 146 146 132', '#81D4FA', 9)
            + S('M36 138 H104 Q122 138 122 158 Q122 174 106 174', '#4FC3F7', 9)
            + E(56, 40, 10, 6, '#66BB6A', -30) + E(80, 166, 10, 6, '#8BC34A', 30))


def flake(cx, cy, r, color='#FFFFFF', width=4):
    out = ''
    for i in range(6):
        a = math.radians(i * 60)
        x2, y2 = cx + r * math.cos(a), cy + r * math.sin(a)
        out += L([(cx, cy), (x2, y2)], color, width)
        bx, by = cx + r * 0.6 * math.cos(a), cy + r * 0.6 * math.sin(a)
        for d in (-35, 35):
            b = math.radians(i * 60 + d)
            out += L([(bx, by), (bx + r * 0.3 * math.cos(b), by + r * 0.3 * math.sin(b))], color, width * 0.8)
    return out


def snow():
    return (C(100, 100, 92, '#E3F2FD') + flake(100, 96, 46, '#64B5F6', 7) + flake(44, 44, 16, '#90CAF9', 4)
            + flake(160, 150, 18, '#90CAF9', 4) + flake(156, 44, 12, '#90CAF9', 3) + flake(46, 156, 12, '#90CAF9', 3))


def lightning():
    return (cloud_shape(100, 54, 1.25, '#78909C', '#546E7A')
            + poly([(104, 86), (72, 140), (98, 140), (82, 192), (136, 124), (108, 124), (126, 86)], '#FFEB3B',
                    'stroke="#FBC02D" stroke-width="4" stroke-linejoin="round"'))


def rainbow():
    cols = ['#E53935', '#FB8C00', '#FDD835', '#43A047', '#1E88E5', '#8E24AA']
    arcs = ''.join(S(f'M{24 + i * 10} 150 A{76 - i * 10} {76 - i * 10} 0 0 1 {176 - i * 10} 150', c, 10) for i, c in enumerate(cols))
    return (C(100, 110, 92, '#E1F5FE') + arcs + cloud_shape(34, 146, 0.55, '#FFFFFF', '#90CAF9')
            + cloud_shape(166, 146, 0.55, '#FFFFFF', '#90CAF9'))


def fog():
    return (R(24, 64, 72, 96, '#90A4AE', 0, 'opacity="0.0"') + P('M20 150 L60 90 L100 150 Z', '#66BB6A', 'opacity="0.6"')
            + P('M80 150 L130 70 L180 150 Z', '#43A047', 'opacity="0.5"')
            + ''.join(R(x, y, w, 14, '#CFD8DC', 7) for x, y, w in
                      [(20, 60, 120), (60, 86, 120), (14, 112, 150), (40, 138, 140), (24, 164, 120)]))


def hail():
    return (cloud_shape(100, 56, 1.2, '#90A4AE', '#78909C')
            + ''.join(C(x, y, 9, '#E1F5FE', 'stroke="#81D4FA" stroke-width="3"') for x, y in
                      [(56, 124), (90, 136), (124, 122), (150, 140), (70, 166), (110, 172), (140, 176)]))


def storm():
    bands = ''.join(E(100 - i * 3, 40 + i * 24, 70 - i * 12, 12, c) for i, c in
                    enumerate(['#78909C', '#90A4AE', '#78909C', '#90A4AE', '#78909C', '#90A4AE']))
    return (P('M30 40 Q100 20 170 40 L112 180 Q100 192 92 180 Z', '#90A4AE') + bands
            + S('M150 70 Q176 74 186 60 M40 100 Q20 104 12 92', '#B0BEC5', 5)
            + E(166, 120, 10, 6, '#8BC34A', 40) + E(30, 140, 10, 6, '#66BB6A', -20)
            + R(150, 150, 14, 10, '#A1887F', 2, 'transform="rotate(30 157 155)"')
            + R(10, 182, 180, 8, '#A5D6A7', 4))


def hot():
    return (sun_shape(150, 50, 30) + R(70, 36, 28, 120, '#ECEFF1', 14, 'stroke="#B0BEC5" stroke-width="4"')
            + R(78, 70, 12, 82, '#E53935', 6) + C(84, 158, 22, '#E53935') + C(84, 158, 26, 'none', 'stroke="#B0BEC5" stroke-width="4"')
            + ''.join(L([(98, y), (106, y)], '#90A4AE', 3) for y in range(52, 140, 14))
            + S('M130 120 q8 -10 0 -20 q-8 -10 0 -20 M150 140 q8 -10 0 -20 q-8 -10 0 -20', '#FF8A65', 5))


def cold():
    return (flake(150, 48, 26, '#64B5F6', 5) + R(70, 36, 28, 120, '#ECEFF1', 14, 'stroke="#B0BEC5" stroke-width="4"')
            + R(78, 124, 12, 28, '#1E88E5', 6) + C(84, 158, 22, '#1E88E5') + C(84, 158, 26, 'none', 'stroke="#B0BEC5" stroke-width="4"')
            + ''.join(L([(98, y), (106, y)], '#90A4AE', 3) for y in range(52, 140, 14))
            + flake(150, 130, 14, '#90CAF9', 3) + flake(40, 70, 12, '#90CAF9', 3))


def umbrella():
    return (P('M20 100 Q24 30 100 26 Q176 30 180 100 Q167 88 153 100 Q140 88 127 100 Q113 88 100 100 Q87 88 73 100 Q60 88 47 100 Q33 88 20 100 Z', '#E53935')
            + P('M100 26 Q70 40 73 100 Q87 88 100 100 Q113 88 127 100 Q130 40 100 26 Z', '#FDD835')
            + L([(100, 26), (100, 18)], '#455A64', 5)
            + S('M100 100 V164 Q100 180 86 180 Q74 180 74 168', '#455A64', 7)
            + ''.join(P(f'M{x} {y} q-6 10 0 14 q6 -4 0 -14 Z', '#4FC3F7') for x, y in [(30, 130), (160, 124), (140, 160), (40, 170)]))


def puddle():
    return (E(100, 150, 84, 30, '#4FC3F7') + E(100, 146, 70, 22, '#81D4FA')
            + E(100, 146, 30, 8, 'none', 0, 'stroke="#E1F5FE" stroke-width="3"') + E(100, 146, 52, 15, 'none', 0, 'stroke="#B3E5FC" stroke-width="3"')
            + P('M76 52 q-8 12 0 18 q8 -6 0 -18 Z', '#29B6F6') + P('M124 74 q-8 12 0 18 q8 -6 0 -18 Z', '#29B6F6')
            + L([(56, 124), (48, 112)], '#81D4FA', 4) + L([(144, 124), (152, 112)], '#81D4FA', 4) + L([(100, 120), (100, 106)], '#81D4FA', 4))


def snowman():
    return (R(14, 174, 172, 10, '#E3F2FD', 5) + C(100, 138, 44, '#FFFFFF', 'stroke="#CFD8DC" stroke-width="3"')
            + C(100, 72, 30, '#FFFFFF', 'stroke="#CFD8DC" stroke-width="3"')
            + R(72, 30, 56, 10, '#37474F', 3) + R(80, 6, 40, 28, '#37474F', 4) + R(80, 26, 40, 6, '#E53935')
            + eyes(100, 66, 10, 4) + poly([(100, 76), (128, 82), (100, 84)], '#FB8C00')
            + P('M70 96 Q100 110 130 96 L132 106 Q100 120 68 106 Z', '#E53935') + R(112, 104, 12, 26, '#E53935', 4)
            + C(100, 128, 4, '#37474F') + C(100, 146, 4, '#37474F')
            + L([(60, 124), (28, 96)], '#6D4C41', 5) + L([(140, 124), (172, 96)], '#6D4C41', 5)
            + cheeks(100, 76, 18, 4))


WEATHER = dict(sun=sun, cloud=cloud, rain=rain, wind=wind, snow=snow, lightning=lightning, rainbow=rainbow, fog=fog,
               hail=hail, storm=storm, hot=hot, cold=cold, umbrella=umbrella, puddle=puddle, snowman=snowman)
