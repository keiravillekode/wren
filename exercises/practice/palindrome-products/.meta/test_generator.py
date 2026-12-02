from lib import expect_aborts, expect_equal, is_error, wren_value


def gen_case(case):
    inp = case["input"]
    call = f"PalindromeProducts.{case['property']}({inp['min']}, {inp['max']})"
    expected = case["expected"]
    if is_error(expected):
        return expect_aborts(call, expected["error"])
    return [
        f"var result = {call}",
        expect_equal("result.value", wren_value(expected["value"])),
        expect_equal("result.factors", wren_value(expected["factors"])),
    ]
