from lib import expect_result


def gen_case(case):
    call = f"PerfectNumbers.classify({case['input']['number']})"
    return expect_result(call, case["expected"])
