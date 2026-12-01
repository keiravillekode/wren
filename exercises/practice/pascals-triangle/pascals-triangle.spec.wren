import "./pascals-triangle" for PascalsTriangle
import "wren-testie/testie" for Testie, Expect

Testie.test("PascalsTriangle") { |do, skip|
  do.test("zero rows") {
    var expected = []
    Expect.value(PascalsTriangle.rows(0)).toEqual(expected)
  }

  skip.test("single row") {
    var expected = [
      [1],
    ]
    Expect.value(PascalsTriangle.rows(1)).toEqual(expected)
  }

  skip.test("two rows") {
    var expected = [
      [1],
      [1, 1],
    ]
    Expect.value(PascalsTriangle.rows(2)).toEqual(expected)
  }

  skip.test("three rows") {
    var expected = [
      [1],
      [1, 1],
      [1, 2, 1],
    ]
    Expect.value(PascalsTriangle.rows(3)).toEqual(expected)
  }

  skip.test("four rows") {
    var expected = [
      [1],
      [1, 1],
      [1, 2, 1],
      [1, 3, 3, 1],
    ]
    Expect.value(PascalsTriangle.rows(4)).toEqual(expected)
  }

  skip.test("five rows") {
    var expected = [
      [1],
      [1, 1],
      [1, 2, 1],
      [1, 3, 3, 1],
      [1, 4, 6, 4, 1],
    ]
    Expect.value(PascalsTriangle.rows(5)).toEqual(expected)
  }

  skip.test("six rows") {
    var expected = [
      [1],
      [1, 1],
      [1, 2, 1],
      [1, 3, 3, 1],
      [1, 4, 6, 4, 1],
      [1, 5, 10, 10, 5, 1],
    ]
    Expect.value(PascalsTriangle.rows(6)).toEqual(expected)
  }

  skip.test("ten rows") {
    var expected = [
      [1],
      [1, 1],
      [1, 2, 1],
      [1, 3, 3, 1],
      [1, 4, 6, 4, 1],
      [1, 5, 10, 10, 5, 1],
      [1, 6, 15, 20, 15, 6, 1],
      [1, 7, 21, 35, 35, 21, 7, 1],
      [1, 8, 28, 56, 70, 56, 28, 8, 1],
      [1, 9, 36, 84, 126, 126, 84, 36, 9, 1],
    ]
    Expect.value(PascalsTriangle.rows(10)).toEqual(expected)
  }
}
