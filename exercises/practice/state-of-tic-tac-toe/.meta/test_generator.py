from lib import expect_result, wren_list


def gen_case(case):
    call = f"StateOfTicTacToe.gamestate({wren_list(case['input']['board'])})"
    return expect_result(call, case["expected"])
