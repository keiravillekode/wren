from lib import expect_equal, wren_list


def gen_case(case):
    return [
        f"var lines = {wren_list(case['input']['lines'])}",
        f"var expected = {wren_list(case['expected'])}",
        expect_equal("Transpose.new(lines).transpose", "expected"),
    ]
