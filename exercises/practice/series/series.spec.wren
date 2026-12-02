import "./series" for Series
import "wren-testie/testie" for Testie, Expect

Testie.test("Series") { |do, skip|
  do.test("slices of one from one") {
    Expect.value(Series.new("1").slices(1)).toEqual(["1"])
  }

  skip.test("slices of one from two") {
    Expect.value(Series.new("12").slices(1)).toEqual(["1", "2"])
  }

  skip.test("slices of two") {
    Expect.value(Series.new("35").slices(2)).toEqual(["35"])
  }

  skip.test("slices of two overlap") {
    Expect.value(Series.new("9142").slices(2)).toEqual(["91", "14", "42"])
  }

  skip.test("slices can include duplicates") {
    Expect.value(Series.new("777777").slices(3)).toEqual(["777", "777", "777", "777"])
  }

  skip.test("slices of a long series") {
    Expect.value(Series.new("918493904243").slices(5)).toEqual(["91849", "18493", "84939", "49390", "93904", "39042", "90424", "04243"])
  }

  skip.test("slice length is too large") {
    Expect.that {
      Series.new("12345").slices(6)
    }.abortsWith("slice length cannot be greater than series length")
  }

  skip.test("slice length is way too large") {
    Expect.that {
      Series.new("12345").slices(42)
    }.abortsWith("slice length cannot be greater than series length")
  }

  skip.test("slice length cannot be zero") {
    Expect.that {
      Series.new("12345").slices(0)
    }.abortsWith("slice length cannot be zero")
  }

  skip.test("slice length cannot be negative") {
    Expect.that {
      Series.new("123").slices(-1)
    }.abortsWith("slice length cannot be negative")
  }

  skip.test("empty series is invalid") {
    Expect.that {
      Series.new("").slices(1)
    }.abortsWith("series cannot be empty")
  }
}
