"""Verbs and actions pictures: the child doing each action."""
from kid import kid, standing, line, SKIN, INK

GROUND = '<ellipse cx="100" cy="182" rx="62" ry="8" fill="#000" opacity="0.08"/>'


def notes(*xy):
    out = []
    for x, y in xy:
        out.append(f'<ellipse cx="{x}" cy="{y}" rx="6" ry="4.5" fill="#8E44AD" transform="rotate(-20 {x} {y})"/>'
                   + line([(x + 5, y - 1), (x + 5, y - 22), (x + 13, y - 18)], '#8E44AD', 3))
    return ''.join(out)


def run():
    p = standing(head=(108, 50), neck=(104, 80), hip=(96, 120),
                 l_elbow=(118, 104), l_hand=(132, 92), r_elbow=(84, 100), r_hand=(70, 112),
                 l_knee=(118, 140), l_foot=(112, 168), r_knee=(84, 146), r_foot=(64, 160))
    lines = ''.join(line([(20, y), (46, y)], '#9EC9E8', 5) for y in (80, 104, 128))
    return lines + GROUND + kid(p, facing=1)


def walk():
    p = standing(l_elbow=(82, 106), l_hand=(76, 124), r_elbow=(118, 104), r_hand=(128, 120),
                 l_knee=(88, 150), l_foot=(80, 176), r_knee=(112, 150), r_foot=(120, 176))
    return GROUND + kid(p, facing=1)


def eat():
    bowl = ('<path d="M54 118 Q54 142 78 142 Q102 142 102 118 Z" fill="#F6A623"/>'
            '<ellipse cx="78" cy="118" rx="24" ry="6" fill="#FFF3C4"/>')
    spoon = line([(124, 70), (140, 104)], '#9E9E9E', 5) + '<ellipse cx="121" cy="66" rx="6" ry="8" fill="#BDBDBD"/>'
    p = standing(l_elbow=(76, 112), l_hand=(72, 130), r_elbow=(132, 108), r_hand=(140, 104))
    return GROUND + kid(p, mood='eat') + bowl + spoon


def drink():
    glass = ('<path d="M120 58 L144 58 L140 96 L124 96 Z" fill="#B3E5FC" stroke="#81D4FA" stroke-width="3"/>'
             '<path d="M122 72 L142 72 L140 96 L124 96 Z" fill="#4FC3F7"/>')
    p = standing(head=(96, 52), neck=(98, 82), r_elbow=(136, 110), r_hand=(130, 84))
    return GROUND + kid(p, mood='drink') + glass


def sleep():
    return ('<rect x="20" y="96" width="160" height="56" rx="12" fill="#8D6E63"/>'
            '<rect x="20" y="78" width="20" height="94" rx="8" fill="#6D4C41"/>'
            '<rect x="160" y="110" width="20" height="62" rx="8" fill="#6D4C41"/>'
            '<ellipse cx="62" cy="96" rx="30" ry="14" fill="#FFFFFF"/>'
            + kid_head_sleep() +
            '<path d="M72 98 Q120 86 172 98 L172 128 L72 128 Z" fill="#81C784"/>'
            '<path d="M72 98 Q120 86 172 98" stroke="#66BB6A" stroke-width="6" fill="none"/>'
            '<g fill="#7E57C2" font-family="sans-serif">'
            '<path d="M120 30 h16 l-16 18 h16" stroke="#7E57C2" stroke-width="4" fill="none" stroke-linejoin="round"/>'
            '<path d="M146 14 h11 l-11 12 h11" stroke="#7E57C2" stroke-width="3" fill="none" stroke-linejoin="round"/></g>')


def kid_head_sleep():
    from kid import face
    return face((62, 78), mood='sleep')


def play():
    ball = ('<circle cx="152" cy="160" r="18" fill="#FFFFFF" stroke="#333" stroke-width="3"/>'
            '<path d="M152 150 L161 157 L157 168 L147 168 L143 157 Z" fill="#333"/>')
    p = standing(head=(92, 52), neck=(92, 82), hip=(92, 122),
                 l_elbow=(70, 98), l_hand=(58, 84), r_elbow=(112, 100), r_hand=(126, 90),
                 l_knee=(84, 150), l_foot=(82, 176), r_knee=(114, 144), r_foot=(132, 156))
    return GROUND + kid(p, mood='laugh', facing=1) + ball


def dance():
    p = standing(l_elbow=(74, 70), l_hand=(66, 46), r_elbow=(128, 70), r_hand=(140, 50),
                 l_knee=(90, 150), l_foot=(92, 176), r_knee=(124, 136), r_foot=(116, 160))
    return GROUND + kid(p, mood='laugh') + notes((30, 70), (166, 104))


def sing():
    mic = line([(126, 96), (138, 118)], '#424242', 6) + '<circle cx="122" cy="90" r="9" fill="#757575"/>'
    p = standing(r_elbow=(136, 116), r_hand=(132, 98), l_elbow=(74, 96), l_hand=(58, 82))
    return GROUND + kid(p, mood='sing') + mic + notes((156, 56), (34, 48))


def read():
    book = ('<path d="M60 98 L100 106 L100 146 L60 138 Z" fill="#E53935"/>'
            '<path d="M140 98 L100 106 L100 146 L140 138 Z" fill="#C62828"/>'
            '<path d="M64 100 L100 108 L100 142 L64 134 Z" fill="#FFFFFF"/>'
            '<path d="M136 100 L100 108 L100 142 L136 134 Z" fill="#FAFAFA"/>'
            + ''.join(line([(70, 110 + i * 8), (94, 115 + i * 8)], '#BDBDBD', 2) for i in range(3))
            + ''.join(line([(106, 115 + i * 8), (130, 110 + i * 8)], '#BDBDBD', 2) for i in range(3)))
    p = standing(l_elbow=(74, 116), l_hand=(66, 122), r_elbow=(126, 116), r_hand=(134, 122))
    return GROUND + kid(p) + book


def write():
    paper = '<rect x="40" y="118" width="120" height="50" rx="4" fill="#FFFFFF" stroke="#E0E0E0" stroke-width="2"/>'
    scribble = line([(56, 140), (66, 132), (74, 146), (84, 132), (94, 146), (104, 134)], '#1E88E5', 3)
    pencil = ('<path d="M108 136 L134 98 L142 104 L116 142 Z" fill="#FFCA28"/>'
              '<path d="M108 136 L116 142 L104 148 Z" fill="#F5D6A8"/>'
              '<path d="M134 98 L142 104 L146 98 L138 92 Z" fill="#F48FB1"/>')
    p = standing(head=(100, 46), neck=(100, 76), hip=(100, 114),
                 l_elbow=(76, 100), l_hand=(70, 120), r_elbow=(128, 108), r_hand=(124, 124),
                 l_knee=(92, 140), l_foot=(91, 164), r_knee=(108, 140), r_foot=(109, 164))
    return paper + kid(p) + scribble + pencil


def jump():
    p = standing(head=(100, 40), neck=(100, 70), hip=(100, 108),
                 l_elbow=(76, 52), l_hand=(66, 30), r_elbow=(124, 52), r_hand=(134, 30),
                 l_knee=(80, 124), l_foot=(88, 144), r_knee=(120, 124), r_foot=(112, 144))
    return ('<ellipse cx="100" cy="182" rx="36" ry="6" fill="#000" opacity="0.1"/>'
            + kid(p, mood='laugh')
            + line([(60, 168), (70, 158)], '#BDBDBD', 4) + line([(140, 168), (130, 158)], '#BDBDBD', 4))


def swim():
    from kid import face, SHIRT
    water = '<rect x="0" y="104" width="200" height="96" fill="#4FC3F7"/>'
    waves = ''.join(f'<path d="M{x} 104 q12 -10 24 0 t24 0" fill="#4FC3F7"/>' for x in range(-8, 200, 48))
    body = line([(70, 108), (140, 112)], SHIRT, 30) + line([(140, 112), (176, 118)], SKIN, 12)
    arm = line([(84, 104), (104, 70), (128, 76)], SKIN, 10) + '<circle cx="128" cy="76" r="6.5" fill="#F2C29B"/>'
    splash = ''.join(f'<circle cx="{x}" cy="{y}" r="4" fill="#B3E5FC"/>' for x, y in ((150, 96), (162, 90), (172, 100)))
    front = '<path d="M0 124 q25 -12 50 0 t50 0 t50 0 t50 0 V200 H0 Z" fill="#29B6F6"/>'
    return water + waves + body + face((56, 98), 'smile', facing=-1) + arm + splash + front


def laugh():
    p = standing(l_elbow=(76, 112), l_hand=(92, 116), r_elbow=(124, 112), r_hand=(108, 116))
    rays = ''.join(line([(x1, y1), (x2, y2)], '#FFCA28', 5) for x1, y1, x2, y2 in
                   ((48, 30, 58, 40), (152, 30, 142, 40), (38, 56, 52, 58), (162, 56, 148, 58)))
    return GROUND + rays + kid(p, mood='laugh')


def cry():
    p = standing(l_elbow=(74, 108), l_hand=(70, 128), r_elbow=(126, 108), r_hand=(130, 128))
    puddle = '<ellipse cx="100" cy="182" rx="30" ry="5" fill="#81D4FA"/>'
    return GROUND + puddle + kid(p, mood='cry')


def bathe():
    from kid import face
    shower = (line([(150, 10), (150, 30), (128, 30)], '#90A4AE', 6)
              + '<path d="M112 30 L144 30 L138 40 L118 40 Z" fill="#B0BEC5"/>'
              + ''.join(line([(x, 48), (x - 4, 64)], '#81D4FA', 3) for x in (118, 126, 134, 142)))
    tub = ('<path d="M24 112 H176 Q176 168 140 168 H60 Q24 168 24 112 Z" fill="#FFFFFF" stroke="#B0BEC5" stroke-width="4"/>'
           + line([(46, 168), (40, 182)], '#B0BEC5', 6) + line([(154, 168), (160, 182)], '#B0BEC5', 6))
    arms = (line([(86, 112), (66, 92)], SKIN, 10) + '<circle cx="66" cy="92" r="6.5" fill="#F2C29B"/>'
            + line([(114, 112), (134, 92)], SKIN, 10) + '<circle cx="134" cy="92" r="6.5" fill="#F2C29B"/>')
    bubbles = ''.join(f'<circle cx="{x}" cy="{y}" r="{r}" fill="#E1F5FE" stroke="#B3E5FC" stroke-width="2"/>'
                      for x, y, r in ((40, 108, 10), (58, 102, 12), (78, 108, 9), (124, 106, 11),
                                      (146, 100, 13), (164, 108, 9), (100, 108, 8), (62, 84, 5), (152, 78, 6)))
    return shower + arms + face((100, 88), 'laugh') + tub + bubbles


VERBS = dict(run=run, walk=walk, eat=eat, drink=drink, sleep=sleep, play=play,
             dance=dance, sing=sing, read=read, write=write, jump=jump, swim=swim,
             laugh=laugh, cry=cry, bathe=bathe)
