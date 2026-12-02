import "./save-the-cow" for SaveTheCow
import "wren-testie/testie" for Testie, Expect

Testie.test("SaveTheCow") { |do, skip|
  do.test("Initially 9 failures are allowed and no letters are guessed") {
    var guesses = []
    Expect.value(SaveTheCow.guess("loot", guesses)).toEqual({"state": "Ongoing", "maskedWord": "____", "remainingFailures": 9})
  }

  skip.test("After 10 failures the game is over") {
    var guesses = ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j"]
    Expect.value(SaveTheCow.guess("loot", guesses)).toEqual({"state": "Lose", "maskedWord": "____", "remainingFailures": 0})
  }

  skip.test("Losing with several correct guesses") {
    var guesses = ["t", "o", "a", "b", "c", "d", "e", "f", "g", "h", "i", "j"]
    Expect.value(SaveTheCow.guess("loot", guesses)).toEqual({"state": "Lose", "maskedWord": "_oot", "remainingFailures": 0})
  }

  skip.test("Feeding a correct letter removes underscores") {
    var guesses = ["t"]
    Expect.value(SaveTheCow.guess("loot", guesses)).toEqual({"state": "Ongoing", "maskedWord": "___t", "remainingFailures": 9})
  }

  skip.test("Feeding a correct letter twice counts as a failure") {
    var guesses = ["t", "t"]
    Expect.value(SaveTheCow.guess("loot", guesses)).toEqual({"state": "Ongoing", "maskedWord": "___t", "remainingFailures": 8})
  }

  skip.test("Guessing a repeated letter reveals all instances") {
    var guesses = ["t", "t", "o"]
    Expect.value(SaveTheCow.guess("loot", guesses)).toEqual({"state": "Ongoing", "maskedWord": "_oot", "remainingFailures": 8})
  }

  skip.test("Getting all the letters right makes for a win") {
    var guesses = ["t", "t", "o", "l"]
    Expect.value(SaveTheCow.guess("loot", guesses)).toEqual({"state": "Win", "maskedWord": "loot", "remainingFailures": 8})
  }

  skip.test("Winning on the last guess is still a win") {
    var guesses = ["a", "b", "c", "d", "e", "f", "g", "h", "i", "t", "o", "l"]
    Expect.value(SaveTheCow.guess("loot", guesses)).toEqual({"state": "Win", "maskedWord": "loot", "remainingFailures": 0})
  }

  skip.test("Guessing after a lose is error") {
    var guesses = ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k"]
    Expect.that {
      SaveTheCow.guess("loot", guesses)
    }.abortsWith("cannot guess after the game is lost")
  }

  skip.test("Guessing after a win is error") {
    var guesses = ["t", "o", "l", "l"]
    Expect.that {
      SaveTheCow.guess("loot", guesses)
    }.abortsWith("cannot guess after the game is won")
  }
}
