from lib import expect_equal, wren_string


def gen_case(case):
    inp = case["input"]
    call = f"RailFenceCipher.{case['property']}(message, {inp['rails']})"
    return [
        f"var message = {wren_string(inp['msg'])}",
        f"var expected = {wren_string(case['expected'])}",
        expect_equal(call, "expected"),
    ]
