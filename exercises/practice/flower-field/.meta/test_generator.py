from lib import expect_equal, wren_list


def gen_case(case):
    return [
        f"var input = {wren_list(case['input']['garden'])}",
        f"var expected = {wren_list(case['expected'])}",
        expect_equal("FlowerField.annotate(input)", "expected"),
    ]
