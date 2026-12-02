from lib import expect_equal, wren_string, wren_value


def gen_case(case):
    inp = case["input"]
    call = f"Matrix.{case['property']}(string, {inp['index']})"
    return [
        f"var string = {wren_string(inp['string'])}",
        expect_equal(call, wren_value(case["expected"])),
    ]
