from lib import expect_result, wren_value


def gen_case(case):
    return [
        f"var partial = {wren_value(case['input'])}",
        expect_result("PiecingItTogether.jigsawData(partial)", case["expected"]),
    ]
