from lib import expect_equal, wren_value


def gen_case(case):
    call = f"PrimeFactors.factors({wren_value(case['input']['value'])})"
    return expect_equal(call, wren_value(case["expected"]))
