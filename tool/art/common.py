"""Small drawing helpers shared by the picture modules (200x200 canvas)."""
from kid import line as L  # noqa: F401

INK = '#3B2A20'


def C(cx, cy, r, fill, extra=''):
    return f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="{fill}" {extra}/>'


def E(cx, cy, rx, ry, fill, rot=None, extra=''):
    t = f' transform="rotate({rot} {cx} {cy})"' if rot else ''
    return f'<ellipse cx="{cx}" cy="{cy}" rx="{rx}" ry="{ry}" fill="{fill}"{t} {extra}/>'


def R(x, y, w, h, fill, rx=0, extra=''):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}" {extra}/>'


def P(d, fill, extra=''):
    return f'<path d="{d}" fill="{fill}" {extra}/>'


def S(d, color, width, extra=''):
    """A stroked, unfilled path."""
    return (f'<path d="{d}" stroke="{color}" stroke-width="{width}" stroke-linecap="round" '
            f'stroke-linejoin="round" fill="none" {extra}/>')


def poly(points, fill, extra=''):
    pts = ' '.join(f'{x:.1f},{y:.1f}' for x, y in points)
    return f'<polygon points="{pts}" fill="{fill}" {extra}/>'


def shine(cx, cy, rx, ry, rot=-30, opacity=0.5):
    return E(cx, cy, rx, ry, '#FFFFFF', rot, f'opacity="{opacity}"')


def eyes(cx, cy, gap=10, r=4, color=INK):
    return (C(cx - gap, cy, r, color) + C(cx + gap, cy, r, color)
            + C(cx - gap + r * 0.35, cy - r * 0.35, r * 0.35, '#FFFFFF')
            + C(cx + gap + r * 0.35, cy - r * 0.35, r * 0.35, '#FFFFFF'))


def smile(cx, cy, w=7, color=INK, width=3):
    return S(f'M{cx - w} {cy} Q{cx} {cy + w * 0.9} {cx + w} {cy}', color, width)


def cheeks(cx, cy, gap=18, r=5):
    return (C(cx - gap, cy, r, '#F28B82', 'opacity="0.55"')
            + C(cx + gap, cy, r, '#F28B82', 'opacity="0.55"'))


def face(cx, cy, s=1.0, color=INK):
    """A friendly face: eyes, smile and cheeks, scaled by s."""
    return (eyes(cx, cy, 10 * s, 4 * s, color) + smile(cx, cy + 10 * s, 7 * s, color, 3 * s)
            + cheeks(cx, cy + 7 * s, 18 * s, 5 * s))


GROUND = R(10, 176, 180, 8, '#A5D6A7', 4)
