from lib import expect_equal, wren_list


def gen_case(case):
    inp = case["input"]
    call = f"House.recite({inp['startVerse']}, {inp['endVerse']})"
    return [
        f"var expected = {wren_list(case['expected'])}",
        expect_equal(call, "expected"),
    ]
