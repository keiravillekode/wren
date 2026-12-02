from lib import expect_equal, wren_list


def gen_case(case):
    return [
        f"var strings = {wren_list(case['input']['strings'])}",
        f"var expected = {wren_list(case['expected'])}",
        expect_equal("Proverb.recite(strings)", "expected"),
    ]
