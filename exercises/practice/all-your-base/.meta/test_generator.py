from lib import expect_result, wren_value


def gen_case(case):
    inp = case["input"]
    args = [inp["inputBase"], inp["digits"], inp["outputBase"]]
    call = f"AllYourBase.rebase({', '.join(map(wren_value, args))})"
    return expect_result(call, case["expected"])
