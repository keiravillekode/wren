from lib import expect_equal, wren_list, wren_value


def gen_case(case):
    inp = case["input"]
    call = f"Knapsack.maximumValue({inp['maximumWeight']}, items)"
    return [
        f"var items = {wren_list(inp['items'])}",
        expect_equal(call, wren_value(case["expected"])),
    ]
