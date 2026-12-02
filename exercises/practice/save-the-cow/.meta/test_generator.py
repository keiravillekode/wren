from lib import expect_result, wren_value


def gen_case(case):
    inp = case["input"]
    call = f"SaveTheCow.guess({wren_value(inp['word'])}, guesses)"
    return [
        f"var guesses = {wren_value(inp['guesses'])}",
        expect_result(call, case["expected"]),
    ]
