#!/usr/bin/env python3
"""Validate all 100 bilingual lessons and sync standalone Lean files."""
import argparse
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCES = ('knocks-001-050.json', 'knocks-051-100.json')


def load_lessons():
    lessons = []
    for name in SOURCES:
        data = json.loads((ROOT / 'content' / name).read_text(encoding='utf-8'))
        if not isinstance(data, list):
            raise ValueError(f'{name}: expected an array')
        lessons.extend(data)
    if len(lessons) != 100 or sorted(x['id'] for x in lessons) != list(range(1, 101)):
        raise ValueError('Expected exactly one lesson for each id 1–100')
    for lesson in lessons:
        n = lesson['id']
        if lesson['chapter'] != (n - 1) // 10 + 1:
            raise ValueError(f'{n}: wrong chapter')
        for field in ('title', 'description', 'hint', 'explanation'):
            for locale in ('ja', 'en'):
                if not isinstance(lesson[field][locale], str) or not lesson[field][locale].strip():
                    raise ValueError(f'{n}: missing {field}.{locale}')
        for field in ('exercise', 'solution'):
            if not isinstance(lesson[field], str) or not lesson[field].strip():
                raise ValueError(f'{n}: missing {field}')
        if lesson['exercise'].strip() == lesson['solution'].strip():
            raise ValueError(f'{n}: exercise must differ from solution')
        # Intentionally reject proof shortcuts in reference code, including explicit sorryAx.
        if re.search(r'(?<![\w.])(?:sorry|admit|sorryAx|axiom)(?![\w.])', lesson['solution']):
            raise ValueError(f'{n}: incomplete proof or unapproved axiom in solution')
    return sorted(lessons, key=lambda x: x['id'])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true', help='validate files without writing')
    args = parser.parse_args()
    lessons = load_lessons()
    errors = []
    for dirname, field in [('exercises', 'exercise'), ('solutions', 'solution')]:
        dest = ROOT / dirname
        if not args.check:
            dest.mkdir(exist_ok=True)
        for lesson in lessons:
            path = dest / f"Knock{lesson['id']:03d}.lean"
            value = lesson[field].rstrip() + '\n'
            if args.check:
                if not path.exists() or path.read_text(encoding='utf-8') != value:
                    errors.append(str(path.relative_to(ROOT)))
            else:
                path.write_text(value, encoding='utf-8')
    if errors:
        raise SystemExit('Out-of-sync generated files:\n' + '\n'.join(errors) + '\nRun python3 scripts/materialize.py')
    print(f'Validated {len(lessons)} bilingual lessons and {len(lessons) * 2} standalone Lean files.')

if __name__ == '__main__':
    main()
