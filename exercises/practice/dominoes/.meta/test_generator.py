from lib import expect_equal, wren_value


def gen_case(case):
    return [
        f"var dominoes = {wren_value(case['input']['dominoes'])}",
        expect_equal("Dominoes.canChain(dominoes)", wren_value(case["expected"])),
    ]
