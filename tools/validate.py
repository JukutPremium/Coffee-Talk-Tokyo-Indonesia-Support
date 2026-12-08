#!/usr/bin/env python3
"""Validasi file terjemahan: python tools/validate.py [folder_files]"""
import csv, io, re, sys, glob, os

csv.field_size_limit(10**9)
folder = sys.argv[1] if len(sys.argv) > 1 else "files"
TAG = re.compile(r"<[^>]+>|\{[^}]+\}")  # tag & placeholder harus identik
errors, warnings = [], []

for path in sorted(glob.glob(os.path.join(folder, "*.csv"))):
    name = os.path.basename(path)
    raw = open(path, encoding="utf-8-sig", newline="").read()
    rows = list(csv.reader(io.StringIO(raw)))
    head = rows[0]
    if "Indonesian" not in head:
        errors.append(f"{name}: kolom 'Indonesian' tidak ada"); continue
    src = head.index("Standard") if "Standard" in head else head.index("English")
    idn = head.index("Indonesian")
    seen = set()
    for n, r in enumerate(rows[1:], start=2):
        if len(r) != len(head):
            errors.append(f"{name}:{n}: jumlah kolom {len(r)} (seharusnya {len(head)})"); continue
        if r[0] in seen:
            errors.append(f"{name}:{n}: key ganda {r[0]}")
        seen.add(r[0])
        en, idt = r[src], r[idn]
        if en.strip() and not idt.strip():
            errors.append(f"{name}:{n}: terjemahan kosong ({r[0]})")
        elif sorted(TAG.findall(en)) != sorted(TAG.findall(idt)):
            errors.append(f"{name}:{n}: tag/placeholder berbeda ({r[0]})")
        elif en.strip() == idt.strip() and len(en) > 12:
            warnings.append(f"{name}:{n}: sama dengan teks asli ({r[0]})")

for w in warnings: print("PERINGATAN", w)
for e in errors: print("ERROR", e)
print(f"\nSelesai: {len(errors)} error, {len(warnings)} peringatan")
sys.exit(1 if errors else 0)
