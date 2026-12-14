"""Draws the child character used by the Verbs and actions pictures.

A pose is a dict of points (x, y) in a 200x200 canvas. Run
`python3 tool/art/generate.py` to rebuild every generated picture.
"""

SKIN = '#F2C29B'
SKIN_DARK = '#D9A27A'
HAIR = '#3B2A20'
SHIRT = '#4FA3E0'
SHORTS = '#3D5A80'
SHOE = '#E05A47'
INK = '#3B2A20'


def line(points, color, width):
    d = 'M' + ' L'.join(f'{x:.1f} {y:.1f}' for x, y in points)
    return (f'<path d="{d}" stroke="{color}" stroke-width="{width}" '
            f'stroke-linecap="round" stroke-linejoin="round" fill="none"/>')


def mid(a, b, t=0.5):
    return (a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t)


def limb(a, b, c, top_color, top_width, skin_width):
    """Upper segment a→b (sleeve or shorts for its first part), lower b→c."""
    return (line([a, b, c], SKIN, skin_width)
            + line([a, mid(a, b, 0.6)], top_color, top_width))


def face(head, mood='smile', r=22, facing=0):
    x, y = head
    fx = x + facing * 4
    parts = [f'<circle cx="{x}" cy="{y}" r="{r}" fill="{SKIN}"/>',
             # hair cap
             f'<path d="M{x - r} {y - 2} Q{x - r} {y - r - 6} {x} {y - r - 4} '
             f'Q{x + r} {y - r - 6} {x + r} {y - 2} Q{x + r * 0.6} {y - r * 0.55} '
             f'{x} {y - r * 0.6} Q{x - r * 0.6} {y - r * 0.55} {x - r} {y - 2} Z" fill="{HAIR}"/>',
             f'<circle cx="{x - r - 1}" cy="{y + 3}" r="5" fill="{SKIN_DARK}"/>',
             f'<circle cx="{x + r + 1}" cy="{y + 3}" r="5" fill="{SKIN_DARK}"/>']
    ex1, ex2, ey = fx - 8, fx + 8, y + 1
    if mood in ('sleep', 'laugh'):
        parts.append(line([(ex1 - 4, ey), (ex1, ey + 3), (ex1 + 4, ey)], INK, 2.5))
        parts.append(line([(ex2 - 4, ey), (ex2, ey + 3), (ex2 + 4, ey)], INK, 2.5))
    else:
        parts.append(f'<circle cx="{ex1}" cy="{ey}" r="3.2" fill="{INK}"/>')
        parts.append(f'<circle cx="{ex2}" cy="{ey}" r="3.2" fill="{INK}"/>')
    my = y + 11
    if mood == 'smile':
        parts.append(line([(fx - 6, my), (fx, my + 4), (fx + 6, my)], INK, 2.5))
    elif mood in ('laugh', 'sing', 'eat'):
        h = 9 if mood == 'laugh' else 6
        parts.append(f'<path d="M{fx - 7} {my - 1} Q{fx} {my + h * 1.6} {fx + 7} {my - 1} Z" fill="#B23A48"/>')
    elif mood == 'cry':
        parts.append(line([(fx - 6, my + 4), (fx, my), (fx + 6, my + 4)], INK, 2.5))
        for tx in (ex1, ex2):
            parts.append(f'<path d="M{tx} {ey + 4} Q{tx - 7} {ey + 18} {tx} {ey + 21} '
                         f'Q{tx + 7} {ey + 18} {tx} {ey + 4} Z" fill="#4FC3F7"/>')
    elif mood == 'sleep':
        parts.append(line([(fx - 3, my + 1), (fx + 3, my + 1)], INK, 2.5))
    elif mood == 'drink':
        parts.append(f'<circle cx="{fx}" cy="{my + 1}" r="3" fill="#B23A48"/>')
    if mood in ('smile', 'laugh', 'sing', 'eat', 'drink'):
        parts.append(f'<circle cx="{fx - 13}" cy="{y + 8}" r="4" fill="#F28B82" opacity="0.6"/>')
        parts.append(f'<circle cx="{fx + 13}" cy="{y + 8}" r="4" fill="#F28B82" opacity="0.6"/>')
    return ''.join(parts)


def kid(p, mood='smile', facing=0):
    """p holds: head, neck, hip, and for each side l/r: shoulder,
    elbow, hand, knee, foot (keys like 'l_elbow'). Back limbs are drawn first."""
    out = []
    hipL, hipR = (p['hip'][0] - 7, p['hip'][1]), (p['hip'][0] + 7, p['hip'][1])
    out.append(limb(hipL, p['l_knee'], p['l_foot'], SHORTS, 15, 12))
    out.append(limb(hipR, p['r_knee'], p['r_foot'], SHORTS, 15, 12))
    for f in ('l_foot', 'r_foot'):
        x, y = p[f]
        out.append(f'<ellipse cx="{x + 3}" cy="{y + 2}" rx="9" ry="5.5" fill="{SHOE}"/>')
    out.append(line([p['neck'], p['hip']], SHIRT, 34))
    out.append(line([(p['hip'][0] - 8, p['hip'][1]), (p['hip'][0] + 8, p['hip'][1])], SHORTS, 18))
    sh = p['neck']
    shL, shR = (sh[0] - 12, sh[1] + 4), (sh[0] + 12, sh[1] + 4)
    out.append(limb(p.get('l_shoulder', shL), p['l_elbow'], p['l_hand'], SHIRT, 14, 10))
    out.append(limb(p.get('r_shoulder', shR), p['r_elbow'], p['r_hand'], SHIRT, 14, 10))
    for h in ('l_hand', 'r_hand'):
        x, y = p[h]
        out.append(f'<circle cx="{x}" cy="{y}" r="6.5" fill="{SKIN}"/>')
    out.append(face(p['head'], mood, facing=facing))
    return ''.join(out)


def standing(**over):
    p = dict(head=(100, 52), neck=(100, 82), hip=(100, 122),
             l_elbow=(80, 106), l_hand=(76, 128), r_elbow=(120, 106), r_hand=(124, 128),
             l_knee=(92, 150), l_foot=(91, 176), r_knee=(108, 150), r_foot=(109, 176))
    p.update(over)
    return p
