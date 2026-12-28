#!/usr/bin/env python3
"""QA: nenhum branch pode mirar um move-result*/move-exception.

ART rejeita a classe inteira (VerifyError: "invalid use of
move-result-object as branch target") quando um label alvo de
goto/if-*/switch cai imediatamente antes de um move-result,
move-result-object, move-result-wide ou move-exception.
Foi a causa do crash da 1.9.12 em EarlyPaymentUi (label :submit_done).
Labels referenciados só por .catch (handlers, onde move-exception é
obrigatório) não são branches e não são sinalizados.

Uso: python3 qa_smali_branch_targets.py <dir-ou-arquivo> [...]
Sai com código 1 listando cada ocorrência.
"""
import re
import sys
from pathlib import Path

BRANCH = re.compile(r'^\s*(goto(?:/\w+)?|if-\w+|packed-switch|sparse-switch)\b.*(:[\w$]+)\s*$')
LABEL = re.compile(r'^\s*(:[\w$]+)\s*$')
MOVE_RESULT = re.compile(r'^\s*move-(result|result-object|result-wide|exception)\b')
SKIP = ('.line', '.local', '.end local', '.restart local', '.prologue')


def check_file(path):
    lines = path.read_text(encoding='utf-8', errors='replace').splitlines()
    refs = set()
    for ln in lines:
        m = BRANCH.match(ln)
        if m:
            refs.add(m.group(2))
    bad = []
    for i, ln in enumerate(lines):
        m = LABEL.match(ln)
        if not m or m.group(1) not in refs:
            continue
        j = i + 1
        while j < len(lines) and (not lines[j].strip()
                                  or lines[j].strip().startswith(SKIP)):
            j += 1
        if j < len(lines) and MOVE_RESULT.match(lines[j]):
            bad.append(f'{path}:{i + 1} {m.group(1)} -> {lines[j].strip()}')
    return bad


def main(argv):
    roots = argv[1:] or ['/tmp/app']
    bad = []
    for root in roots:
        p = Path(root)
        files = [p] if p.is_file() else sorted(p.rglob('*.smali'))
        for f in files:
            bad.extend(check_file(f))
    if bad:
        print('FAIL: branch target on move-result/move-exception:')
        print('\n'.join(bad))
        return 1
    print('OK: no branch target lands on move-result/move-exception')
    return 0


if __name__ == '__main__':
    raise SystemExit(main(sys.argv))
