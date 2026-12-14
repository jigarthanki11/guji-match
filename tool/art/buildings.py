"""Buildings pictures."""
from kid import line

SKY_GROUND = '<rect x="10" y="176" width="180" height="8" rx="4" fill="#A5D6A7"/>'


def windows(xs, ys, w=16, h=16, color='#FFF59D', frame='#5D4037'):
    return ''.join(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="2" fill="{color}" stroke="{frame}" stroke-width="2"/>'
                   for x in xs for y in ys)


def house():
    return (SKY_GROUND + '<rect x="46" y="92" width="108" height="86" fill="#FFCC80"/>'
            '<path d="M34 96 L100 40 L166 96 Z" fill="#E53935"/>'
            '<rect x="128" y="50" width="14" height="30" fill="#8D6E63"/>'
            '<rect x="88" y="128" width="26" height="50" rx="3" fill="#8D6E63"/><circle cx="108" cy="154" r="2.5" fill="#FFD54F"/>'
            + windows([58, 130], [110]))


def hut():
    return (SKY_GROUND + '<path d="M50 112 H150 V178 H50 Z" fill="#D7A86E"/>'
            + ''.join(line([(x, 112), (x, 178)], '#B5834A', 3) for x in range(58, 150, 12))
            + '<path d="M30 118 L100 44 L170 118 Z" fill="#C8A04A"/>'
            + ''.join(line([(100, 46), (x, 118)], '#A67C2E', 2.5) for x in range(40, 170, 16))
            + '<path d="M86 178 V140 Q100 126 114 140 V178 Z" fill="#5D4037"/>')


def school():
    return (SKY_GROUND + '<rect x="26" y="86" width="148" height="92" fill="#EF9A9A"/>'
            '<path d="M18 90 L100 52 L182 90 Z" fill="#C62828"/>'
            '<circle cx="100" cy="78" r="11" fill="#FFFFFF" stroke="#5D4037" stroke-width="2"/>'
            + line([(100, 78), (100, 71)], '#5D4037', 2) + line([(100, 78), (105, 80)], '#5D4037', 2)
            + line([(100, 52), (100, 24)], '#5D4037', 3) + '<path d="M100 24 L124 30 L100 36 Z" fill="#FFCA28"/>'
            + windows([38, 62, 122, 146], [100, 132], 14, 18)
            + '<rect x="88" y="134" width="24" height="44" fill="#6D4C41"/>')


def hospital():
    return (SKY_GROUND + '<rect x="40" y="48" width="120" height="130" rx="4" fill="#ECEFF1" stroke="#B0BEC5" stroke-width="3"/>'
            '<rect x="82" y="58" width="36" height="36" rx="6" fill="#FFFFFF"/>'
            '<rect x="94" y="62" width="12" height="28" fill="#E53935"/><rect x="86" y="70" width="28" height="12" fill="#E53935"/>'
            + windows([52, 132], [62, 100], 16, 16, '#B3E5FC', '#90A4AE') + windows([74, 110], [104], 16, 16, '#B3E5FC', '#90A4AE')
            + '<rect x="80" y="136" width="40" height="42" fill="#81D4FA" stroke="#4FC3F7" stroke-width="3"/>'
            + line([(100, 136), (100, 178)], '#4FC3F7', 3))


def temple():
    return (SKY_GROUND + '<rect x="40" y="120" width="120" height="58" fill="#FFE0B2"/>'
            '<path d="M70 120 Q70 60 100 34 Q130 60 130 120 Z" fill="#FFB74D"/>'
            + '<path d="M44 122 Q44 98 60 88 Q76 98 76 122 Z" fill="#FFB74D"/>'
            '<path d="M124 122 Q124 98 140 88 Q156 98 156 122 Z" fill="#FFB74D"/>'
            + line([(100, 34), (100, 14)], '#8D6E63', 3) + '<path d="M100 14 L118 20 L100 26 Z" fill="#E65100"/>'
            '<circle cx="100" cy="34" r="5" fill="#FFD54F"/>'
            '<path d="M86 178 V146 Q100 130 114 146 V178 Z" fill="#8D6E63"/>'
            + ''.join(f'<rect x="{x}" y="128" width="8" height="50" fill="#FFCC80"/>' for x in (50, 66, 126, 142)))


def shop():
    stripes = ''.join(f'<path d="M{30 + i * 20} 78 h20 v18 q-10 10 -20 0 Z" fill="{"#E53935" if i % 2 == 0 else "#FFFFFF"}"/>'
                      for i in range(7))
    return (SKY_GROUND + '<rect x="34" y="78" width="132" height="100" fill="#FFF3E0"/>'
            '<rect x="30" y="48" width="140" height="30" rx="6" fill="#43A047"/>'
            + ''.join(f'<circle cx="{x}" cy="63" r="6" fill="#FFFFFF"/>' for x in (64, 82, 100, 118, 136))
            + stripes
            + '<rect x="44" y="110" width="54" height="40" fill="#B3E5FC" stroke="#8D6E63" stroke-width="3"/>'
            '<circle cx="60" cy="140" r="7" fill="#E53935"/><circle cx="78" cy="140" r="7" fill="#FFB300"/>'
            '<rect x="112" y="110" width="40" height="68" fill="#8D6E63"/>')


def palace():
    return (SKY_GROUND + '<rect x="30" y="102" width="140" height="76" fill="#FFF8E1"/>'
            '<path d="M70 104 Q70 52 100 40 Q130 52 130 104 Z" fill="#FFFFFF" stroke="#E0E0E0" stroke-width="2"/>'
            '<path d="M28 104 Q28 80 42 74 Q56 80 56 104 Z" fill="#FFFFFF" stroke="#E0E0E0" stroke-width="2"/>'
            '<path d="M144 104 Q144 80 158 74 Q172 80 172 104 Z" fill="#FFFFFF" stroke="#E0E0E0" stroke-width="2"/>'
            + line([(100, 40), (100, 22)], '#FFB300', 3) + '<circle cx="100" cy="20" r="4" fill="#FFB300"/>'
            + ''.join(f'<path d="M{x} 178 V142 Q{x + 10} 128 {x + 20} 142 V178 Z" fill="#90CAF9"/>' for x in (40, 70, 110, 140))
            + '<path d="M86 178 V136 Q100 118 114 136 V178 Z" fill="#7E57C2"/>'
            + line([(30, 102), (170, 102)], '#FFB300', 4))


def castle():
    def tower(x):
        return (f'<rect x="{x}" y="66" width="36" height="112" fill="#B0BEC5"/>'
                + ''.join(f'<rect x="{x + i * 12}" y="56" width="8" height="12" fill="#B0BEC5"/>' for i in range(3))
                + f'<rect x="{x + 12}" y="88" width="12" height="18" rx="6" fill="#455A64"/>')
    return (SKY_GROUND + '<rect x="50" y="96" width="100" height="82" fill="#CFD8DC"/>'
            + ''.join(f'<rect x="{50 + i * 16}" y="86" width="10" height="12" fill="#CFD8DC"/>' for i in range(7))
            + tower(22) + tower(142)
            + '<path d="M80 178 V138 Q100 116 120 138 V178 Z" fill="#6D4C41"/>'
            + ''.join(line([(x, 132), (x, 178)], '#4E342E', 2) for x in (90, 100, 110))
            + line([(40, 56), (40, 30)], '#5D4037', 3) + '<path d="M40 30 L60 36 L40 42 Z" fill="#E53935"/>'
            + line([(160, 56), (160, 30)], '#5D4037', 3) + '<path d="M160 30 L180 36 L160 42 Z" fill="#E53935"/>')


def tent():
    return (SKY_GROUND + '<path d="M20 178 L100 40 L180 178 Z" fill="#FF7043"/>'
            '<path d="M100 40 L180 178 L140 178 Z" fill="#F4511E"/>'
            '<path d="M76 178 L100 112 L124 178 Z" fill="#5D4037"/>'
            + line([(100, 40), (100, 20)], '#5D4037', 4) + '<path d="M100 20 L122 27 L100 34 Z" fill="#FFCA28"/>'
            + ''.join(line([(x, 166), (x - 8, 178)], '#FFE0B2', 4) for x in (40, 170)))


def lighthouse():
    stripes = ''.join(f'<path d="M{74 + i * 2.4} {170 - i * 24} L{126 - i * 2.4} {170 - i * 24} '
                      f'L{126 - (i + 0.5) * 2.4} {158 - i * 24} L{74 + (i + 0.5) * 2.4} {158 - i * 24} Z" fill="#E53935"/>'
                      for i in range(4))
    return ('<rect x="0" y="170" width="200" height="30" fill="#4FC3F7"/>'
            '<path d="M70 176 L84 62 L116 62 L130 176 Z" fill="#FFFFFF" stroke="#E0E0E0" stroke-width="2"/>'
            + stripes +
            '<rect x="78" y="52" width="44" height="12" fill="#37474F"/>'
            '<rect x="84" y="30" width="32" height="22" fill="#FFF59D" stroke="#37474F" stroke-width="3"/>'
            '<path d="M80 30 L100 14 L120 30 Z" fill="#E53935"/>'
            '<path d="M116 34 L186 18 L186 62 L116 48 Z" fill="#FFF59D" opacity="0.6"/>'
            '<path d="M84 34 L14 18 L14 62 L84 48 Z" fill="#FFF59D" opacity="0.6"/>'
            '<rect x="92" y="148" width="16" height="22" rx="8" fill="#5D4037"/>')


def bridge():
    return ('<rect x="0" y="140" width="200" height="60" fill="#4FC3F7"/>'
            '<path d="M0 150 q25 -8 50 0 t50 0 t50 0 t50 0" stroke="#B3E5FC" stroke-width="4" fill="none"/>'
            '<path d="M10 100 H190 V116 H10 Z" fill="#8D6E63"/>'
            '<path d="M24 116 Q100 52 176 116" stroke="#6D4C41" stroke-width="10" fill="none"/>'
            + ''.join(f'<rect x="{x}" y="116" width="16" height="44" fill="#795548"/>' for x in (40, 144))
            + ''.join(line([(x, 84), (x, 100)], '#A1887F', 4) for x in range(16, 190, 14))
            + line([(12, 84), (188, 84)], '#A1887F', 5))


def barn():
    return (SKY_GROUND + '<path d="M36 178 V96 L60 64 H140 L164 96 V178 Z" fill="#C62828"/>'
            '<path d="M36 96 L60 64 H140 L164 96" stroke="#FFFFFF" stroke-width="6" fill="none" stroke-linejoin="round"/>'
            '<rect x="74" y="110" width="52" height="68" fill="#FFFFFF"/>'
            '<rect x="79" y="115" width="42" height="63" fill="#B71C1C"/>'
            + line([(79, 115), (121, 178)], '#FFFFFF', 5) + line([(121, 115), (79, 178)], '#FFFFFF', 5)
            + '<rect x="88" y="76" width="24" height="20" fill="#FFF59D" stroke="#FFFFFF" stroke-width="4"/>')


def library():
    return (SKY_GROUND + '<rect x="30" y="80" width="140" height="98" fill="#FFF8E1"/>'
            '<path d="M22 82 L100 40 L178 82 Z" fill="#8D6E63"/>'
            + ''.join(f'<rect x="{x}" y="88" width="10" height="90" fill="#EFEBE9" stroke="#D7CCC8" stroke-width="2"/>'
                      for x in (40, 62, 128, 150))
            + '<rect x="80" y="122" width="40" height="56" fill="#6D4C41"/>'
            '<path d="M74 62 L100 70 L126 62 L126 76 L100 84 L74 76 Z" fill="#1E88E5"/>'
            + line([(100, 70), (100, 84)], '#FFFFFF', 2)
            + '<path d="M84 96 H116 V114 H84 Z" fill="#FFCA28"/>'
            + ''.join(f'<rect x="{x}" y="99" width="5" height="12" fill="{c}"/>'
                      for x, c in ((88, '#E53935'), (95, '#43A047'), (102, '#1E88E5'), (109, '#8E24AA'))))


def station():
    return (SKY_GROUND + '<rect x="22" y="94" width="156" height="84" fill="#FFE082"/>'
            '<path d="M14 96 H186 L170 70 H30 Z" fill="#6D4C41"/>'
            '<circle cx="100" cy="58" r="14" fill="#FFFFFF" stroke="#5D4037" stroke-width="3"/>'
            + line([(100, 58), (100, 49)], '#5D4037', 2.5) + line([(100, 58), (106, 61)], '#5D4037', 2.5)
            + windows([34, 146], [108], 20, 22, '#B3E5FC') + '<rect x="74" y="110" width="52" height="68" fill="#8D6E63"/>'
            + '<rect x="8" y="164" width="184" height="6" fill="#757575"/>'
            + ''.join(f'<rect x="{x}" y="170" width="6" height="8" fill="#5D4037"/>' for x in range(14, 190, 16)))


def windmill():
    blade = '<path d="M100 76 L94 18 L106 18 Z" fill="#FFFFFF" stroke="#BDBDBD" stroke-width="2"/>'
    return (SKY_GROUND + '<path d="M78 178 L88 78 H112 L122 178 Z" fill="#BCAAA4"/>'
            '<path d="M84 80 L100 60 L116 80 Z" fill="#8D6E63"/>'
            + ''.join(f'<g transform="rotate({a} 100 76)">{blade}</g>' for a in (20, 110, 200, 290))
            + '<circle cx="100" cy="76" r="7" fill="#5D4037"/>'
            '<path d="M92 178 V156 Q100 146 108 156 V178 Z" fill="#6D4C41"/>'
            + windows([94], [118], 12, 14))


BUILDINGS = dict(house=house, hut=hut, school=school, hospital=hospital, temple=temple,
                 shop=shop, palace=palace, castle=castle, tent=tent, lighthouse=lighthouse,
                 bridge=bridge, barn=barn, library=library, station=station, windmill=windmill)
