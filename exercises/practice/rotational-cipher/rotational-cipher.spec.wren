import "./rotational-cipher" for RotationalCipher
import "wren-testie/testie" for Testie, Expect

Testie.test("RotationalCipher") { |do, skip|
  do.test("rotate a by 0, same output as input") {
    var phrase = "a"
    Expect.value(RotationalCipher.rotate(phrase, 0)).toEqual("a")
  }

  skip.test("rotate a by 1") {
    var phrase = "a"
    Expect.value(RotationalCipher.rotate(phrase, 1)).toEqual("b")
  }

  skip.test("rotate a by 26, same output as input") {
    var phrase = "a"
    Expect.value(RotationalCipher.rotate(phrase, 26)).toEqual("a")
  }

  skip.test("rotate m by 13") {
    var phrase = "m"
    Expect.value(RotationalCipher.rotate(phrase, 13)).toEqual("z")
  }

  skip.test("rotate n by 13 with wrap around alphabet") {
    var phrase = "n"
    Expect.value(RotationalCipher.rotate(phrase, 13)).toEqual("a")
  }

  skip.test("rotate capital letters") {
    var phrase = "OMG"
    Expect.value(RotationalCipher.rotate(phrase, 5)).toEqual("TRL")
  }

  skip.test("rotate spaces") {
    var phrase = "O M G"
    Expect.value(RotationalCipher.rotate(phrase, 5)).toEqual("T R L")
  }

  skip.test("rotate numbers") {
    var phrase = "Testing 1 2 3 testing"
    Expect.value(RotationalCipher.rotate(phrase, 4)).toEqual("Xiwxmrk 1 2 3 xiwxmrk")
  }

  skip.test("rotate punctuation") {
    var phrase = "Let's eat, Grandma!"
    Expect.value(RotationalCipher.rotate(phrase, 21)).toEqual("Gzo'n zvo, Bmviyhv!")
  }

  skip.test("rotate all letters") {
    var phrase = "The quick brown fox jumps over the lazy dog."
    Expect.value(RotationalCipher.rotate(phrase, 13)).toEqual("Gur dhvpx oebja sbk whzcf bire gur ynml qbt.")
  }
}
