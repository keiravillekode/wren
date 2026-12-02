from lib import expect_result, wren_list


def gen_case(case):
    return [
        f"var rows = {wren_list(case['input']['rows'])}",
        expect_result("OcrNumbers.convert(rows)", case["expected"]),
    ]
