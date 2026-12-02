from lib import expect_equal, wren_value


def gen_case(case):
    call = f"Pangram.isPangram({wren_value(case['input']['sentence'])})"
    return expect_equal(call, wren_value(case["expected"]))
