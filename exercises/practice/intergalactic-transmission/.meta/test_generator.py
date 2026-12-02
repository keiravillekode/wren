from lib import expect_aborts, expect_equal, is_error, wren_list


def gen_case(case):
    # Canonical data gives bytes as strings such as "0x00": write them as hex literals.
    call = f"IntergalacticTransmission.{case['property']}(message)"
    lines = [f"var message = {wren_list(case['input']['message'], str)}"]
    if is_error(case["expected"]):
        return lines + [expect_aborts(call, case["expected"]["error"])]
    return lines + [
        f"var expected = {wren_list(case['expected'], str)}",
        expect_equal(call, "expected"),
    ]
