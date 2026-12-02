from lib import expect_equal, wren_list


def gen_case(case):
    # Canonical data does not prescribe an order; the tests expect row-major order.
    points = sorted(case["expected"], key=lambda point: (point["row"], point["column"]))
    return [
        f"var matrix = Matrix.new({wren_list(case['input']['matrix'])})",
        f"var expected = {wren_list(points)}",
        expect_equal("matrix.saddlePoints()", "expected"),
    ]
