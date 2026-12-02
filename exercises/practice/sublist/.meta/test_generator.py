from lib import expect_equal, wren_value


def gen_case(case):
    inp = case["input"]
    return [
        f"var listOne = {wren_value(inp['listOne'])}",
        f"var listTwo = {wren_value(inp['listTwo'])}",
        expect_equal("Sublist.sublist(listOne, listTwo)", wren_value(case["expected"])),
    ]
