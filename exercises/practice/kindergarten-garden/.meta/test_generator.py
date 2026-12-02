from lib import expect_equal, wren_value


def gen_case(case):
    inp = case["input"]
    args = f"{wren_value(inp['diagram'])}, {wren_value(inp['student'])}"
    call = f"KindergartenGarden.plants({args})"
    return expect_equal(call, wren_value(case["expected"]))
