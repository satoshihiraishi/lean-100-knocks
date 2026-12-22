#!/usr/bin/env python3
"""Compile every reference solution independently and reject sorry warnings."""
import argparse
import concurrent.futures
import re
import subprocess
from pathlib import Path
from materialize import ROOT, load_lessons


def check(path):
    proc = subprocess.run(['lake', 'env', 'lean', str(path)], cwd=ROOT,
                          stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    failed = proc.returncode != 0 or re.search(r"declaration uses ['\u2018]sorry['\u2019]", proc.stdout, re.I)
    return path.name, failed, proc.stdout


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('-j', '--jobs', type=int, default=2)
    parser.add_argument('--start', type=int, default=1)
    parser.add_argument('--end', type=int, default=100)
    args = parser.parse_args()
    if args.jobs < 1 or not 1 <= args.start <= args.end <= 100:
        parser.error('invalid job count or exercise range')
    load_lessons()
    files = [ROOT / 'solutions' / f'Knock{i:03d}.lean' for i in range(args.start, args.end + 1)]
    failed = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for name, error, out in pool.map(check, files):
            print(f'{"FAIL" if error else "OK  "} {name}', flush=True)
            if error:
                failed.append(name)
                print(out, flush=True)
    print(f'{len(files) - len(failed)}/{len(files)} reference solutions passed.')
    if failed:
        raise SystemExit('Failed solutions: ' + ', '.join(failed))

if __name__ == '__main__':
    main()
