"""Rebuilds the generated pictures in assets/images/.

Usage: python3 tool/art/generate.py
"""
import os
import sys

sys.path.insert(0, os.path.dirname(__file__))
from verbs import VERBS  # noqa: E402

OUT = os.path.join(os.path.dirname(__file__), '..', '..', 'assets', 'images')


def write(name, body):
    svg = ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 200 200">\n'
           f'{body}\n</svg>\n')
    with open(os.path.join(OUT, f'{name}.svg'), 'w') as f:
        f.write(svg)


def main():
    from animals import ANIMALS
    from bathroom import BATHROOM
    from bedroom import BEDROOM
    from body import BODY
    from buildings import BUILDINGS
    from colours import COLOURS
    from food import FOOD
    from home import HOME
    from pets import PETS
    from shapes import SHAPES
    from transport import TRANSPORT
    from vegetables import VEGETABLES
    from weather import WEATHER
    groups = [ANIMALS, VERBS, BUILDINGS, BODY, PETS, VEGETABLES, FOOD, COLOURS, SHAPES, TRANSPORT, WEATHER, HOME,
              BEDROOM, BATHROOM]
    for group in groups:
        for name, draw in group.items():
            write(name, draw())
    print('wrote', sum(len(g) for g in groups), 'pictures')


if __name__ == '__main__':
    main()
