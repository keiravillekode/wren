from lib import expect_equal, wren_list


def gen_case(case):
    return [
        f"var matrix = {wren_list(case['input']['matrix'])}",
        f"var expected = {wren_list(case['expected'])}",
        expect_equal("GameOfLife.tick(matrix)", "expected"),
    ]
