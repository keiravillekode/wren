from lib import expect_equal, wren_list


def gen_case(case):
    call = f"PascalsTriangle.rows({case['input']['count']})"
    return expect_equal(call, wren_list(case["expected"]))
