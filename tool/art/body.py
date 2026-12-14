"""Human body pictures: close-ups, or the child with one part circled."""
from kid import kid, standing, line, SKIN, SKIN_DARK, HAIR, INK

RING = '#FF7043'


def ring(x, y, r):
    return (f'<circle cx="{x}" cy="{y}" r="{r}" fill="#FFEB3B" opacity="0.35"/>'
            f'<circle cx="{x}" cy="{y}" r="{r}" fill="none" stroke="{RING}" stroke-width="5" stroke-dasharray="10 7"/>')


def big_face(extra='', mouth=True, nose=True, hair=HAIR):
    out = [f'<circle cx="38" cy="104" r="16" fill="{SKIN_DARK}"/><circle cx="162" cy="104" r="16" fill="{SKIN_DARK}"/>',
           f'<circle cx="100" cy="100" r="66" fill="{SKIN}"/>',
           f'<path d="M34 96 Q30 30 100 30 Q170 30 166 96 Q150 60 100 58 Q50 60 34 96 Z" fill="{hair}"/>',
           f'<circle cx="76" cy="98" r="7" fill="{INK}"/><circle cx="124" cy="98" r="7" fill="{INK}"/>',
           '<circle cx="62" cy="122" r="9" fill="#F28B82" opacity="0.5"/><circle cx="138" cy="122" r="9" fill="#F28B82" opacity="0.5"/>']
    if nose:
        out.append(f'<path d="M100 104 Q92 122 100 124 Q106 124 106 120" stroke="{SKIN_DARK}" stroke-width="4" fill="none" stroke-linecap="round"/>')
    if mouth:
        out.append(line([(86, 138), (100, 146), (114, 138)], INK, 4))
    out.append(extra)
    return ''.join(out)


def figure():
    return kid(standing(head=(100, 46), neck=(100, 76), hip=(100, 118),
                        l_elbow=(78, 100), l_hand=(72, 122), r_elbow=(122, 100), r_hand=(128, 122),
                        l_knee=(92, 148), l_foot=(90, 178), r_knee=(108, 148), r_foot=(110, 178)))


def eye():
    return ('<path d="M24 104 Q100 30 176 104 Q100 168 24 104 Z" fill="#FFFFFF" stroke="#3B2A20" stroke-width="5"/>'
            '<circle cx="100" cy="102" r="30" fill="#6D4C41"/><circle cx="100" cy="102" r="15" fill="#1B1B1B"/>'
            '<circle cx="110" cy="92" r="7" fill="#FFFFFF"/>'
            + ''.join(line([(x, y), (x + dx, y - 16)], '#3B2A20', 5) for x, y, dx in
                      ((44, 82, -8), (70, 64, -4), (100, 58, 0), (130, 64, 4), (156, 82, 8)))
            + '<path d="M40 50 Q100 18 160 50" stroke="#3B2A20" stroke-width="9" fill="none" stroke-linecap="round"/>')


def ear():
    return ('<path d="M92 26 C150 20 172 80 146 118 C134 136 128 146 122 166 C116 184 84 184 80 164 '
            'C76 148 92 140 96 128 C60 120 44 40 92 26 Z" fill="#F2C29B" stroke="#D9A27A" stroke-width="5"/>'
            '<path d="M96 52 C132 46 144 84 126 108 C116 120 108 118 108 104 C108 92 120 88 116 74 C112 64 100 66 98 74" '
            'stroke="#D9A27A" stroke-width="8" fill="none" stroke-linecap="round"/>')


def nose():
    return big_face(ring(100, 116, 22))


def mouth():
    return ('<path d="M24 92 Q62 62 100 80 Q138 62 176 92 Q140 150 100 150 Q60 150 24 92 Z" fill="#E57373"/>'
            '<path d="M24 92 Q100 112 176 92" stroke="#B23A48" stroke-width="5" fill="none" stroke-linecap="round"/>'
            '<ellipse cx="72" cy="122" rx="16" ry="6" fill="#FFCDD2" opacity="0.7"/>')


def teeth():
    return ('<path d="M20 80 Q100 70 180 80 Q170 168 100 170 Q30 168 20 80 Z" fill="#8E2433"/>'
            '<path d="M28 82 Q100 74 172 82 L168 104 Q100 112 32 104 Z" fill="#FFFFFF"/>'
            + ''.join(line([(x, 80), (x, 106)], '#E0E0E0', 2.5) for x in (52, 76, 100, 124, 148))
            + '<path d="M50 150 Q100 166 150 150 L146 134 Q100 140 54 134 Z" fill="#FFFFFF"/>'
            + ''.join(line([(x, 136), (x, 156)], '#E0E0E0', 2.5) for x in (76, 100, 124))
            + '<path d="M20 80 Q100 58 180 80" stroke="#E57373" stroke-width="12" fill="none" stroke-linecap="round"/>'
            '<path d="M24 92 Q30 176 100 176 Q170 176 176 92" stroke="#E57373" stroke-width="12" fill="none" stroke-linecap="round"/>')


def tongue():
    return big_face(mouth=False, extra=(
        '<path d="M78 134 Q100 152 122 134 Z" fill="#8E2433"/>'
        '<path d="M88 138 Q86 178 100 178 Q114 178 112 138 Z" fill="#F06292"/>'
        + line([(100, 146), (100, 168)], '#D81B60', 3)
        + line([(72, 132), (100, 142), (128, 132)], INK, 4)))


def hand():
    fingers = ''.join(f'<rect x="{x}" y="{y}" width="22" height="{h}" rx="11" fill="{SKIN}" transform="rotate({a} {x + 11} {y + h})"/>'
                      for x, y, h, a in ((50, 52, 70, -10), (76, 32, 84, -3), (102, 30, 86, 3), (128, 46, 72, 10)))
    return (fingers
            + f'<path d="M48 104 H152 Q158 160 112 176 H88 Q44 160 48 104 Z" fill="{SKIN}"/>'
            + line([(62, 142), (34, 106)], SKIN, 24)
            + line([(76, 134), (112, 144)], SKIN_DARK, 3) + line([(84, 152), (120, 154)], SKIN_DARK, 3))


def foot():
    toes = ''.join(f'<ellipse cx="{x}" cy="{y}" rx="{r}" ry="{r * 1.15}" fill="{SKIN}"/>'
                   for x, y, r in ((66, 40, 15), (94, 32, 12), (118, 34, 11), (138, 42, 10), (154, 54, 9)))
    return (toes + f'<path d="M50 62 C70 48 150 46 160 74 C168 110 140 128 132 150 C124 180 80 186 66 160 '
                   f'C54 138 60 120 52 100 C46 84 44 70 50 62 Z" fill="{SKIN}"/>'
            + f'<ellipse cx="100" cy="140" rx="20" ry="14" fill="{SKIN_DARK}" opacity="0.4"/>')


def finger():
    return (f'<rect x="86" y="18" width="28" height="100" rx="14" fill="{SKIN}"/>'
            '<path d="M92 26 Q100 20 108 26 L108 40 Q100 44 92 40 Z" fill="#FFE0E6"/>'
            f'<path d="M54 104 Q50 90 64 90 H136 Q156 92 150 112 L146 160 Q140 182 112 182 H84 Q58 180 56 156 Z" fill="{SKIN}"/>'
            f'<path d="M64 112 Q100 104 138 112" stroke="{SKIN_DARK}" stroke-width="3" fill="none"/>'
            f'<path d="M64 130 Q100 122 138 130" stroke="{SKIN_DARK}" stroke-width="3" fill="none"/>'
            f'<rect x="132" y="110" width="22" height="54" rx="11" fill="{SKIN}" transform="rotate(-30 143 137)"/>'
            '<circle cx="100" cy="12" r="5" fill="#FFCA28"/>'
            + line([(76, 14), (66, 6)], '#FFCA28', 4) + line([(124, 14), (134, 6)], '#FFCA28', 4))


def hair():
    return big_face(hair='#5D3A1A', extra=(
        '<path d="M28 100 Q14 20 100 18 Q186 20 172 100 Q170 70 150 58 Q156 80 140 76 Q130 50 100 52 '
        'Q70 50 60 76 Q44 80 50 58 Q30 70 28 100 Z" fill="#5D3A1A"/>'
        + ''.join(line([(x, 30), (x + 6, 58)], '#7B4F2A', 3) for x in (66, 86, 106, 126))
        + '<path d="M34 20 Q100 -10 166 20" stroke="#FF7043" stroke-width="5" stroke-dasharray="10 7" fill="none"/>'))


def bust(extra):
    """The child's upper body, zoomed in; extra is drawn in the same space."""
    neck = (f'<rect x="91" y="64" width="18" height="18" fill="{SKIN}"/>'
            f'<path d="M91 80 Q100 90 109 80" fill="{SKIN_DARK}" opacity="0.5"/>')
    return f'<g transform="translate(-50 12) scale(1.5)">{figure()}{neck}{extra}</g>'


def head():
    return bust(ring(100, 46, 32))


def neck():
    return bust(ring(100, 73, 12))


def shoulder():
    return bust(ring(84, 82, 12) + ring(116, 82, 12))


def tummy():
    return figure() + ring(100, 102, 22)


def knee():
    return figure() + ring(92, 148, 15) + ring(108, 148, 15)


BODY = dict(eye=eye, ear=ear, nose=nose, mouth=mouth, teeth=teeth, tongue=tongue,
            hand=hand, finger=finger, foot=foot, hair=hair, head=head, neck=neck,
            shoulder=shoulder, tummy=tummy, knee=knee)
