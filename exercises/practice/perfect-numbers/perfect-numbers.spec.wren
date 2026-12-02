import "./perfect-numbers" for PerfectNumbers
import "wren-testie/testie" for Testie, Expect

Testie.test("PerfectNumbers.classify()") { |do, skip|
  do.test("Perfect numbers -> Smallest perfect number is classified correctly") {
    Expect.value(PerfectNumbers.classify(6)).toEqual("perfect")
  }

  skip.test("Perfect numbers -> Medium perfect number is classified correctly") {
    Expect.value(PerfectNumbers.classify(28)).toEqual("perfect")
  }

  skip.test("Perfect numbers -> Large perfect number is classified correctly") {
    Expect.value(PerfectNumbers.classify(33550336)).toEqual("perfect")
  }

  skip.test("Abundant numbers -> Smallest abundant number is classified correctly") {
    Expect.value(PerfectNumbers.classify(12)).toEqual("abundant")
  }

  skip.test("Abundant numbers -> Medium abundant number is classified correctly") {
    Expect.value(PerfectNumbers.classify(30)).toEqual("abundant")
  }

  skip.test("Abundant numbers -> Large abundant number is classified correctly") {
    Expect.value(PerfectNumbers.classify(33550335)).toEqual("abundant")
  }

  skip.test("Abundant numbers -> Perfect square abundant number is classified correctly") {
    Expect.value(PerfectNumbers.classify(196)).toEqual("abundant")
  }

  skip.test("Deficient numbers -> Smallest prime deficient number is classified correctly") {
    Expect.value(PerfectNumbers.classify(2)).toEqual("deficient")
  }

  skip.test("Deficient numbers -> Smallest non-prime deficient number is classified correctly") {
    Expect.value(PerfectNumbers.classify(4)).toEqual("deficient")
  }

  skip.test("Deficient numbers -> Medium deficient number is classified correctly") {
    Expect.value(PerfectNumbers.classify(32)).toEqual("deficient")
  }

  skip.test("Deficient numbers -> Large deficient number is classified correctly") {
    Expect.value(PerfectNumbers.classify(33550337)).toEqual("deficient")
  }

  skip.test("Deficient numbers -> Edge case (no factors other than itself) is classified correctly") {
    Expect.value(PerfectNumbers.classify(1)).toEqual("deficient")
  }

  skip.test("Invalid inputs -> Zero is rejected (as it is not a positive integer)") {
    Expect.that {
      PerfectNumbers.classify(0)
    }.abortsWith("Classification is only possible for positive integers.")
  }

  skip.test("Invalid inputs -> Negative integer is rejected (as it is not a positive integer)") {
    Expect.that {
      PerfectNumbers.classify(-1)
    }.abortsWith("Classification is only possible for positive integers.")
  }
}
