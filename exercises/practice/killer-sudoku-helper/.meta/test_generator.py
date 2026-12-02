from lib import expect_equal, wren_value


def gen_case(case):
    cage = case["input"]["cage"]
    args = ", ".join(wren_value(cage[key]) for key in ("sum", "size", "exclude"))
    call = f"KillerSudokuHelper.combinations({args})"
    return expect_equal(call, wren_value(case["expected"]))
