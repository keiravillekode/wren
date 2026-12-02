from lib import expect_result


def gen_case(case):
    return expect_result(f"NthPrime.prime({case['input']['number']})", case["expected"])
