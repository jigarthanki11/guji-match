"""Shapes pictures: each shape with a friendly face."""
import math

from common import C, E, P, R, face, poly, shine


def ngon(n, r, cx=100, cy=100, rot=-90):
    return [(cx + r * math.cos(math.radians(rot + i * 360 / n)),
             cy + r * math.sin(math.radians(rot + i * 360 / n))) for i in range(n)]


def circle():
    return C(100, 100, 72, '#EF5350') + shine(72, 70, 16, 10) + face(100, 100, 1.2)


def square():
    return R(32, 32, 136, 136, '#42A5F5', 10) + shine(58, 56, 14, 8) + face(100, 98, 1.2)


def triangle():
    return P('M100 22 L182 168 L18 168 Z', '#66BB6A', 'stroke="#66BB6A" stroke-width="10" stroke-linejoin="round"') + face(100, 122, 1.1)


def rectangle():
    return R(16, 56, 168, 92, '#FFA726', 10) + shine(42, 76, 12, 7) + face(100, 100, 1.1)


def oval():
    return E(100, 100, 56, 80, '#AB47BC') + shine(78, 56, 12, 8) + face(100, 104, 1.1)


def star():
    pts = []
    for i in range(10):
        r = 84 if i % 2 == 0 else 38
        a = math.radians(-90 + i * 36)
        pts.append((100 + r * math.cos(a), 108 + r * math.sin(a)))
    return poly(pts, '#FFCA28', 'stroke="#FFCA28" stroke-width="8" stroke-linejoin="round"') + face(100, 106, 0.9)


def heart():
    return (P('M100 172 C40 130 14 96 30 60 C46 26 88 30 100 62 C112 30 154 26 170 60 C186 96 160 130 100 172 Z', '#EC407A')
            + shine(52, 66, 12, 8) + face(100, 100, 1.0))


def diamond():
    return poly([(100, 16), (172, 100), (100, 184), (28, 100)], '#26C6DA',
                'stroke="#26C6DA" stroke-width="8" stroke-linejoin="round"') + face(100, 100, 1.0)


def crescent():
    return (P('M105.5 20.6 A80 80 0 1 0 166.7 137.4 A66 66 0 0 1 105.5 20.6 Z', '#FFD54F')
            + face(56, 118, 0.75))


def _polyshape(n, color):
    return poly(ngon(n, 82), color, f'stroke="{color}" stroke-width="10" stroke-linejoin="round"') + face(100, 102, 1.1)


def pentagon():
    return _polyshape(5, '#8D6E63')


def hexagon():
    return _polyshape(6, '#5C6BC0')


def octagon():
    return _polyshape(8, '#E53935')


def arrow():
    return (P('M20 80 H112 V42 L184 100 L112 158 V120 H20 Z', '#29B6F6',
              'stroke="#29B6F6" stroke-width="8" stroke-linejoin="round"') + face(92, 96, 0.9))


def cube():
    return (poly([(100, 30), (166, 64), (100, 98), (34, 64)], '#FFB74D')
            + poly([(34, 64), (100, 98), (100, 176), (34, 142)], '#FB8C00')
            + poly([(100, 98), (166, 64), (166, 142), (100, 176)], '#EF6C00')
            + face(67, 116, 0.8))


def cone():
    return (E(100, 158, 62, 18, '#7CB342')
            + P('M100 20 L162 158 Q100 182 38 158 Z', '#9CCC65')
            + P('M100 20 L162 158 Q140 166 118 168 Z', '#7CB342')
            + face(96, 120, 0.9))


SHAPES = dict(circle=circle, square=square, triangle=triangle, rectangle=rectangle, oval=oval,
              star=star, heart=heart, diamond=diamond, crescent=crescent, pentagon=pentagon,
              hexagon=hexagon, octagon=octagon, arrow=arrow, cube=cube, cone=cone)
