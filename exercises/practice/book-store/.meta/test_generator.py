from lib import expect_equal, wren_value


def gen_case(case):
    return [
        f"var basket = {wren_value(case['input']['basket'])}",
        expect_equal("BookStore.total(basket)", wren_value(case["expected"])),
    ]
