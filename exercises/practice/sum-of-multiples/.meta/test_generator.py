from lib import expect_equal, wren_value


def gen_case(case):
    inp = case["input"]
    call = f"SumOfMultiples.sum({wren_value(inp['factors'])}, {inp['limit']})"
    return expect_equal(call, wren_value(case["expected"]))
