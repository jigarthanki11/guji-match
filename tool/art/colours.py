"""Colours pictures: a paint splat with a crayon of the same colour."""
from common import C, E, P, R

SPLAT = ('M96 26 C112 26 112 44 124 46 C138 48 146 30 160 40 C172 50 156 64 160 76 '
         'C164 90 184 92 180 110 C176 126 156 116 148 128 C140 140 152 158 136 164 '
         'C120 170 116 150 102 150 C88 150 86 172 68 166 C50 160 62 140 52 130 '
         'C42 120 20 126 18 108 C16 90 40 92 44 78 C48 64 30 54 40 42 C52 30 66 46 78 42 '
         'C90 38 82 26 96 26 Z')


def paint(color, dark, light='#FFFFFF', outline=None):
    edge = f'stroke="{outline}" stroke-width="3"' if outline else ''
    drops = C(170, 150, 7, color, edge) + C(32, 154, 5, color, edge) + C(176, 30, 5, color, edge)
    crayon = ('<g transform="rotate(-35 120 160)">'
              + R(80, 150, 70, 20, color, 3, edge) + R(92, 150, 8, 20, dark) + R(130, 150, 8, 20, dark)
              + P('M150 150 L170 160 L150 170 Z', color, edge) + P('M162 156 L170 160 L162 164 Z', dark)
              + '</g>')
    return (P(SPLAT, color, edge) + E(78, 64, 16, 9, light, -30, 'opacity="0.45"') + drops + crayon)


def sparkle(x, y, r, color='#FFFFFF'):
    return P(f'M{x} {y - r} Q{x} {y} {x + r} {y} Q{x} {y} {x} {y + r} Q{x} {y} {x - r} {y} Q{x} {y} {x} {y - r} Z', color)


def _c(color, dark, shiny=False, **kw):
    if shiny:
        return lambda: paint(color, dark, **kw) + sparkle(120, 70, 14) + sparkle(64, 112, 9) + sparkle(150, 100, 7)
    return lambda: paint(color, dark, **kw)


COLOURS = dict(
    red=_c('#E53935', '#B71C1C'),
    blue=_c('#1E63D6', '#0D3C8C'),
    green=_c('#43A047', '#1B5E20'),
    yellow=_c('#FDD835', '#F9A825'),
    orange_colour=_c('#FB8C00', '#E65100'),
    purple=_c('#8E24AA', '#4A148C'),
    pink=_c('#F06292', '#C2185B'),
    brown=_c('#795548', '#3E2723'),
    black=_c('#263238', '#000000', light='#90A4AE'),
    white=_c('#FFFFFF', '#E0E0E0', light='#ECEFF1', outline='#B0BEC5'),
    grey=_c('#9E9E9E', '#616161'),
    gold=_c('#F2BE22', '#A67C00', shiny=True, light='#FFF59D'),
    silver=_c('#B8C0C8', '#7D8790', shiny=True, light='#FFFFFF'),
    sky_blue=_c('#4FC3F7', '#0288D1'),
    saffron=_c('#FF9933', '#E67300'),
)
