import "./state-of-tic-tac-toe" for StateOfTicTacToe
import "wren-testie/testie" for Testie, Expect

Testie.test("StateOfTicTacToe") { |do, skip|
  do.test("Won games -> Finished game where X won via left column victory") {
    var board = [
      "XOO",
      "X  ",
      "X  ",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where X won via middle column victory") {
    var board = [
      "OXO",
      " X ",
      " X ",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where X won via right column victory") {
    var board = [
      "OOX",
      "  X",
      "  X",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where O won via left column victory") {
    var board = [
      "OXX",
      "OX ",
      "O  ",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where O won via middle column victory") {
    var board = [
      "XOX",
      " OX",
      " O ",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where O won via right column victory") {
    var board = [
      "XXO",
      " XO",
      "  O",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where X won via top row victory") {
    var board = [
      "XXX",
      "XOO",
      "O  ",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where X won via middle row victory") {
    var board = [
      "O  ",
      "XXX",
      " O ",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where X won via bottom row victory") {
    var board = [
      " OO",
      "O X",
      "XXX",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where O won via top row victory") {
    var board = [
      "OOO",
      "XXO",
      "XX ",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where O won via middle row victory") {
    var board = [
      "XX ",
      "OOO",
      "X  ",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where O won via bottom row victory") {
    var board = [
      "XOX",
      " XX",
      "OOO",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where X won via falling diagonal victory") {
    var board = [
      "XOO",
      " X ",
      "  X",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where X won via rising diagonal victory") {
    var board = [
      "O X",
      "OX ",
      "X  ",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where O won via falling diagonal victory") {
    var board = [
      "OXX",
      "OOX",
      "X O",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where O won via rising diagonal victory") {
    var board = [
      "  O",
      " OX",
      "OXX",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where X won via a row and a column victory") {
    var board = [
      "XXX",
      "XOO",
      "XOO",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Won games -> Finished game where X won via two diagonal victories") {
    var board = [
      "XOX",
      "OXO",
      "XOX",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("win")
  }

  skip.test("Drawn games -> Draw") {
    var board = [
      "XOX",
      "XXO",
      "OXO",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("draw")
  }

  skip.test("Drawn games -> Another draw") {
    var board = [
      "XXO",
      "OXX",
      "XOO",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("draw")
  }

  skip.test("Ongoing games -> Ongoing game: one move in") {
    var board = [
      "   ",
      "X  ",
      "   ",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("ongoing")
  }

  skip.test("Ongoing games -> Ongoing game: two moves in") {
    var board = [
      "O  ",
      " X ",
      "   ",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("ongoing")
  }

  skip.test("Ongoing games -> Ongoing game: five moves in") {
    var board = [
      "X  ",
      " XO",
      "OX ",
    ]
    Expect.value(StateOfTicTacToe.gamestate(board)).toEqual("ongoing")
  }

  skip.test("Invalid boards -> Invalid board: X went twice") {
    var board = [
      "XX ",
      "   ",
      "   ",
    ]
    Expect.that {
      StateOfTicTacToe.gamestate(board)
    }.abortsWith("Wrong turn order: X went twice")
  }

  skip.test("Invalid boards -> Invalid board: O started") {
    var board = [
      "OOX",
      "   ",
      "   ",
    ]
    Expect.that {
      StateOfTicTacToe.gamestate(board)
    }.abortsWith("Wrong turn order: O started")
  }

  skip.test("Invalid boards -> Invalid board: X won and O kept playing") {
    var board = [
      "XXX",
      "OOO",
      "   ",
    ]
    Expect.that {
      StateOfTicTacToe.gamestate(board)
    }.abortsWith("Impossible board: game should have ended after the game was won")
  }

  skip.test("Invalid boards -> Invalid board: players kept playing after a win") {
    var board = [
      "XXX",
      "OOO",
      "XOX",
    ]
    Expect.that {
      StateOfTicTacToe.gamestate(board)
    }.abortsWith("Impossible board: game should have ended after the game was won")
  }

  skip.test("Invalid boards -> Invalid board: O kept playing after X wins") {
    var board = [
      "OO ",
      "XXX",
      " O ",
    ]
    Expect.that {
      StateOfTicTacToe.gamestate(board)
    }.abortsWith("Impossible board: game should have ended after the game was won")
  }

  skip.test("Invalid boards -> Invalid board: X kept playing after O wins") {
    var board = [
      "XX ",
      "OOO",
      " XX",
    ]
    Expect.that {
      StateOfTicTacToe.gamestate(board)
    }.abortsWith("Impossible board: game should have ended after the game was won")
  }
}
