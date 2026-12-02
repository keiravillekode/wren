from lib import expect_equal, wren_list


def gen_case(case):
    return [
        f"var rows = {wren_list(case['input']['rows'])}",
        f"var expected = {wren_list(case['expected'])}",
        expect_equal("Tournament.tally(rows)", "expected"),
    ]
