import datetime

from lib import expect_equal, wren_string


def gen_case(case):
    inp = case["input"]
    month = datetime.date(inp["year"], inp["month"], 1).strftime("%B")
    description = f"the {inp['week']} {inp['dayofweek']} of {month} {inp['year']}"
    date = datetime.date.fromisoformat(case["expected"])
    expected = f"{date:%B} {date.day}, {date.year}"
    return [
        f"var expected = {wren_string(expected)}",
        f"var received = Meetup.date({wren_string(description)})",
        expect_equal("received", "expected"),
    ]
