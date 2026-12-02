from lib import expect_equal, wren_string


def gen_case(case):
    call = f"MicroBlog.truncate({wren_string(case['input']['phrase'])})"
    return expect_equal(call, wren_string(case["expected"]))
