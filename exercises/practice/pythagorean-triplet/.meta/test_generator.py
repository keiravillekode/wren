from lib import expect_equal, wren_list


def gen_case(case):
    call = f"PythagoreanTriplet.tripletsWithSum({case['input']['n']})"
    return expect_equal(call, wren_list(case["expected"]))
