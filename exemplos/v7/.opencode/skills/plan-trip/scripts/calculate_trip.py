#!/usr/bin/env python3
import json
import sys

flight = float(sys.argv[1])
hotel_per_night = float(sys.argv[2])
nights = int(sys.argv[3])
meals = float(sys.argv[4])
local_transport = float(sys.argv[5])
extras = float(sys.argv[6])

hotel = hotel_per_night * nights
total = flight + hotel + meals + local_transport + extras

print(json.dumps({
    "flight_brl": flight,
    "hotel_brl": hotel,
    "meals_brl": meals,
    "local_transport_brl": local_transport,
    "extras_brl": extras,
    "total_brl": total,
}, ensure_ascii=False, indent=2))
