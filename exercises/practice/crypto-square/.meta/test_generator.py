from lib import expect_equal, wren_string


def gen_case(case):
    return [
        f"var phrase = {wren_string(case['input']['plaintext'])}",
        f"var expect = {wren_string(case['expected'])}",
        expect_equal("CryptoSquare.ciphertext(phrase)", "expect"),
    ]
