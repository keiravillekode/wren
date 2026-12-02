from lib import expect_result, wren_value


def gen_case(case):
    inp = case["input"]
    call = f"Series.new({wren_value(inp['series'])}).slices({inp['sliceLength']})"
    return expect_result(call, case["expected"])
