import "./crypto-square" for CryptoSquare
import "wren-testie/testie" for Testie, Expect

Testie.test("CryptoSquare.ciphertext()") { |do, skip|
  do.test("empty plaintext results in an empty ciphertext") {
    var phrase = ""
    Expect.value(CryptoSquare.ciphertext(phrase)).toEqual("")
  }

  skip.test("normalization results in empty plaintext") {
    var phrase = "... --- ..."
    Expect.value(CryptoSquare.ciphertext(phrase)).toEqual("")
  }

  skip.test("Lowercase") {
    var phrase = "A"
    Expect.value(CryptoSquare.ciphertext(phrase)).toEqual("a")
  }

  skip.test("Remove spaces") {
    var phrase = "  b "
    Expect.value(CryptoSquare.ciphertext(phrase)).toEqual("b")
  }

  skip.test("Remove punctuation") {
    var phrase = "@1,\%!"
    Expect.value(CryptoSquare.ciphertext(phrase)).toEqual("1")
  }

  skip.test("9 character plaintext results in 3 chunks of 3 characters") {
    var phrase = "This is fun!"
    Expect.value(CryptoSquare.ciphertext(phrase)).toEqual("tsf hiu isn")
  }

  skip.test("8 character plaintext results in 3 chunks, the last one with a trailing space") {
    var phrase = "Chill out."
    Expect.value(CryptoSquare.ciphertext(phrase)).toEqual("clu hlt io ")
  }

  skip.test("54 character plaintext results in 8 chunks, the last two with trailing spaces") {
    var phrase = "If man was meant to stay on the ground, god would have given us roots."
    Expect.value(CryptoSquare.ciphertext(phrase)).toEqual("imtgdvs fearwer mayoogo anouuio ntnnlvt wttddes aohghn  sseoau ")
  }
}
