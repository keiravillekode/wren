from lib import expect_equal, wren_list, wren_value


def gen_case(case):
    board = wren_list(case["input"]["board"])
    winner = case["expected"] or None
    return [
        f"var board = {board}",
        expect_equal("Connect.new(board).winner", wren_value(winner)),
    ]
