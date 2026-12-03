#!/usr/bin/env python3
from datetime import datetime
from zoneinfo import ZoneInfo
import json
import sys

start = datetime.fromisoformat(sys.argv[1]).replace(tzinfo=ZoneInfo("America/Sao_Paulo"))
meeting = datetime.fromisoformat(sys.argv[2]).replace(tzinfo=ZoneInfo("Europe/Paris"))
end = datetime.fromisoformat(sys.argv[3]).replace(tzinfo=ZoneInfo("America/Sao_Paulo"))

print(json.dumps({
    "departure_campinas": start.isoformat(),
    "meeting_paris": meeting.isoformat(),
    "return_campinas": end.isoformat(),
    "meeting_before_return": meeting.astimezone(ZoneInfo("America/Sao_Paulo")) < end,
}, ensure_ascii=False, default=str, indent=2))
