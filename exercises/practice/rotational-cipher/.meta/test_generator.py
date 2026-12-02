from lib import expect_equal, wren_string


def gen_case(case):
    inp = case["input"]
    return [
        f"var phrase = {wren_string(inp['text'])}",
        f"var expect = {wren_string(case['expected'])}",
        expect_equal(f"RotationalCipher.rotate(phrase, {inp['shiftKey']})", "expect"),
    ]
