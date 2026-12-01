import "./pythagorean-triplet" for PythagoreanTriplet
import "wren-testie/testie" for Testie, Expect

Testie.test("PythagoreanTriplet") { |do, skip|
  do.test("triplets whose sum is 12") {
    var expected = [
      [3, 4, 5],
    ]
    Expect.value(PythagoreanTriplet.tripletsWithSum(12)).toEqual(expected)
  }

  skip.test("triplets whose sum is 108") {
    var expected = [
      [27, 36, 45],
    ]
    Expect.value(PythagoreanTriplet.tripletsWithSum(108)).toEqual(expected)
  }

  skip.test("triplets whose sum is 1000") {
    var expected = [
      [200, 375, 425],
    ]
    Expect.value(PythagoreanTriplet.tripletsWithSum(1000)).toEqual(expected)
  }

  skip.test("no matching triplets for 1001") {
    var expected = []
    Expect.value(PythagoreanTriplet.tripletsWithSum(1001)).toEqual(expected)
  }

  skip.test("returns all matching triplets") {
    var expected = [
      [9, 40, 41],
      [15, 36, 39],
    ]
    Expect.value(PythagoreanTriplet.tripletsWithSum(90)).toEqual(expected)
  }

  skip.test("several matching triplets") {
    var expected = [
      [40, 399, 401],
      [56, 390, 394],
      [105, 360, 375],
      [120, 350, 370],
      [140, 336, 364],
      [168, 315, 357],
      [210, 280, 350],
      [240, 252, 348],
    ]
    Expect.value(PythagoreanTriplet.tripletsWithSum(840)).toEqual(expected)
  }

  skip.test("triplets for large number") {
    var expected = [
      [1200, 14375, 14425],
      [1875, 14000, 14125],
      [5000, 12000, 13000],
      [6000, 11250, 12750],
      [7500, 10000, 12500],
    ]
    Expect.value(PythagoreanTriplet.tripletsWithSum(30000)).toEqual(expected)
  }
}
