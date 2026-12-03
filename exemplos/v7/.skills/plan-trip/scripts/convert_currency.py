#!/usr/bin/env python3
import json
import sys

amount = float(sys.argv[1])
source = sys.argv[2].upper()
target = sys.argv[3].upper()
rate = float(sys.argv[4])

print(json.dumps({
    "amount": amount,
    "source": source,
    "target": target,
    "rate": rate,
    "converted": round(amount * rate, 2),
}, ensure_ascii=False, indent=2))
