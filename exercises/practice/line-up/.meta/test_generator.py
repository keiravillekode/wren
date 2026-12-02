from lib import expect_equal, wren_value


def gen_case(case):
    inp = case["input"]
    call = f"LineUp.format({wren_value(inp['name'])}, {inp['number']})"
    return expect_equal(call, wren_value(case["expected"]))
