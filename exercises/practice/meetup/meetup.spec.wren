import "./meetup" for Meetup
import "wren-testie/testie" for Testie, Expect

Testie.test("Meetup") { |do, skip|
  do.test("when teenth Monday is the 13th, the first day of the teenth week") {
    Expect.value(Meetup.date("the teenth Monday of May 2013")).toEqual("May 13, 2013")
  }

  skip.test("when teenth Monday is the 19th, the last day of the teenth week") {
    Expect.value(Meetup.date("the teenth Monday of August 2013")).toEqual("August 19, 2013")
  }

  skip.test("when teenth Monday is some day in the middle of the teenth week") {
    Expect.value(Meetup.date("the teenth Monday of September 2013")).toEqual("September 16, 2013")
  }

  skip.test("when teenth Tuesday is the 19th, the last day of the teenth week") {
    Expect.value(Meetup.date("the teenth Tuesday of March 2013")).toEqual("March 19, 2013")
  }

  skip.test("when teenth Tuesday is some day in the middle of the teenth week") {
    Expect.value(Meetup.date("the teenth Tuesday of April 2013")).toEqual("April 16, 2013")
  }

  skip.test("when teenth Tuesday is the 13th, the first day of the teenth week") {
    Expect.value(Meetup.date("the teenth Tuesday of August 2013")).toEqual("August 13, 2013")
  }

  skip.test("when teenth Wednesday is some day in the middle of the teenth week") {
    Expect.value(Meetup.date("the teenth Wednesday of January 2013")).toEqual("January 16, 2013")
  }

  skip.test("when teenth Wednesday is the 13th, the first day of the teenth week") {
    Expect.value(Meetup.date("the teenth Wednesday of February 2013")).toEqual("February 13, 2013")
  }

  skip.test("when teenth Wednesday is the 19th, the last day of the teenth week") {
    Expect.value(Meetup.date("the teenth Wednesday of June 2013")).toEqual("June 19, 2013")
  }

  skip.test("when teenth Thursday is some day in the middle of the teenth week") {
    Expect.value(Meetup.date("the teenth Thursday of May 2013")).toEqual("May 16, 2013")
  }

  skip.test("when teenth Thursday is the 13th, the first day of the teenth week") {
    Expect.value(Meetup.date("the teenth Thursday of June 2013")).toEqual("June 13, 2013")
  }

  skip.test("when teenth Thursday is the 19th, the last day of the teenth week") {
    Expect.value(Meetup.date("the teenth Thursday of September 2013")).toEqual("September 19, 2013")
  }

  skip.test("when teenth Friday is the 19th, the last day of the teenth week") {
    Expect.value(Meetup.date("the teenth Friday of April 2013")).toEqual("April 19, 2013")
  }

  skip.test("when teenth Friday is some day in the middle of the teenth week") {
    Expect.value(Meetup.date("the teenth Friday of August 2013")).toEqual("August 16, 2013")
  }

  skip.test("when teenth Friday is the 13th, the first day of the teenth week") {
    Expect.value(Meetup.date("the teenth Friday of September 2013")).toEqual("September 13, 2013")
  }

  skip.test("when teenth Saturday is some day in the middle of the teenth week") {
    Expect.value(Meetup.date("the teenth Saturday of February 2013")).toEqual("February 16, 2013")
  }

  skip.test("when teenth Saturday is the 13th, the first day of the teenth week") {
    Expect.value(Meetup.date("the teenth Saturday of April 2013")).toEqual("April 13, 2013")
  }

  skip.test("when teenth Saturday is the 19th, the last day of the teenth week") {
    Expect.value(Meetup.date("the teenth Saturday of October 2013")).toEqual("October 19, 2013")
  }

  skip.test("when teenth Sunday is the 19th, the last day of the teenth week") {
    Expect.value(Meetup.date("the teenth Sunday of May 2013")).toEqual("May 19, 2013")
  }

  skip.test("when teenth Sunday is some day in the middle of the teenth week") {
    Expect.value(Meetup.date("the teenth Sunday of June 2013")).toEqual("June 16, 2013")
  }

  skip.test("when teenth Sunday is the 13th, the first day of the teenth week") {
    Expect.value(Meetup.date("the teenth Sunday of October 2013")).toEqual("October 13, 2013")
  }

  skip.test("when first Monday is some day in the middle of the first week") {
    Expect.value(Meetup.date("the first Monday of March 2013")).toEqual("March 4, 2013")
  }

  skip.test("when first Monday is the 1st, the first day of the first week") {
    Expect.value(Meetup.date("the first Monday of April 2013")).toEqual("April 1, 2013")
  }

  skip.test("when first Tuesday is the 7th, the last day of the first week") {
    Expect.value(Meetup.date("the first Tuesday of May 2013")).toEqual("May 7, 2013")
  }

  skip.test("when first Tuesday is some day in the middle of the first week") {
    Expect.value(Meetup.date("the first Tuesday of June 2013")).toEqual("June 4, 2013")
  }

  skip.test("when first Wednesday is some day in the middle of the first week") {
    Expect.value(Meetup.date("the first Wednesday of July 2013")).toEqual("July 3, 2013")
  }

  skip.test("when first Wednesday is the 7th, the last day of the first week") {
    Expect.value(Meetup.date("the first Wednesday of August 2013")).toEqual("August 7, 2013")
  }

  skip.test("when first Thursday is some day in the middle of the first week") {
    Expect.value(Meetup.date("the first Thursday of September 2013")).toEqual("September 5, 2013")
  }

  skip.test("when first Thursday is another day in the middle of the first week") {
    Expect.value(Meetup.date("the first Thursday of October 2013")).toEqual("October 3, 2013")
  }

  skip.test("when first Friday is the 1st, the first day of the first week") {
    Expect.value(Meetup.date("the first Friday of November 2013")).toEqual("November 1, 2013")
  }

  skip.test("when first Friday is some day in the middle of the first week") {
    Expect.value(Meetup.date("the first Friday of December 2013")).toEqual("December 6, 2013")
  }

  skip.test("when first Saturday is some day in the middle of the first week") {
    Expect.value(Meetup.date("the first Saturday of January 2013")).toEqual("January 5, 2013")
  }

  skip.test("when first Saturday is another day in the middle of the first week") {
    Expect.value(Meetup.date("the first Saturday of February 2013")).toEqual("February 2, 2013")
  }

  skip.test("when first Sunday is some day in the middle of the first week") {
    Expect.value(Meetup.date("the first Sunday of March 2013")).toEqual("March 3, 2013")
  }

  skip.test("when first Sunday is the 7th, the last day of the first week") {
    Expect.value(Meetup.date("the first Sunday of April 2013")).toEqual("April 7, 2013")
  }

  skip.test("when second Monday is some day in the middle of the second week") {
    Expect.value(Meetup.date("the second Monday of March 2013")).toEqual("March 11, 2013")
  }

  skip.test("when second Monday is the 8th, the first day of the second week") {
    Expect.value(Meetup.date("the second Monday of April 2013")).toEqual("April 8, 2013")
  }

  skip.test("when second Tuesday is the 14th, the last day of the second week") {
    Expect.value(Meetup.date("the second Tuesday of May 2013")).toEqual("May 14, 2013")
  }

  skip.test("when second Tuesday is some day in the middle of the second week") {
    Expect.value(Meetup.date("the second Tuesday of June 2013")).toEqual("June 11, 2013")
  }

  skip.test("when second Wednesday is some day in the middle of the second week") {
    Expect.value(Meetup.date("the second Wednesday of July 2013")).toEqual("July 10, 2013")
  }

  skip.test("when second Wednesday is the 14th, the last day of the second week") {
    Expect.value(Meetup.date("the second Wednesday of August 2013")).toEqual("August 14, 2013")
  }

  skip.test("when second Thursday is some day in the middle of the second week") {
    Expect.value(Meetup.date("the second Thursday of September 2013")).toEqual("September 12, 2013")
  }

  skip.test("when second Thursday is another day in the middle of the second week") {
    Expect.value(Meetup.date("the second Thursday of October 2013")).toEqual("October 10, 2013")
  }

  skip.test("when second Friday is the 8th, the first day of the second week") {
    Expect.value(Meetup.date("the second Friday of November 2013")).toEqual("November 8, 2013")
  }

  skip.test("when second Friday is some day in the middle of the second week") {
    Expect.value(Meetup.date("the second Friday of December 2013")).toEqual("December 13, 2013")
  }

  skip.test("when second Saturday is some day in the middle of the second week") {
    Expect.value(Meetup.date("the second Saturday of January 2013")).toEqual("January 12, 2013")
  }

  skip.test("when second Saturday is another day in the middle of the second week") {
    Expect.value(Meetup.date("the second Saturday of February 2013")).toEqual("February 9, 2013")
  }

  skip.test("when second Sunday is some day in the middle of the second week") {
    Expect.value(Meetup.date("the second Sunday of March 2013")).toEqual("March 10, 2013")
  }

  skip.test("when second Sunday is the 14th, the last day of the second week") {
    Expect.value(Meetup.date("the second Sunday of April 2013")).toEqual("April 14, 2013")
  }

  skip.test("when third Monday is some day in the middle of the third week") {
    Expect.value(Meetup.date("the third Monday of March 2013")).toEqual("March 18, 2013")
  }

  skip.test("when third Monday is the 15th, the first day of the third week") {
    Expect.value(Meetup.date("the third Monday of April 2013")).toEqual("April 15, 2013")
  }

  skip.test("when third Tuesday is the 21st, the last day of the third week") {
    Expect.value(Meetup.date("the third Tuesday of May 2013")).toEqual("May 21, 2013")
  }

  skip.test("when third Tuesday is some day in the middle of the third week") {
    Expect.value(Meetup.date("the third Tuesday of June 2013")).toEqual("June 18, 2013")
  }

  skip.test("when third Wednesday is some day in the middle of the third week") {
    Expect.value(Meetup.date("the third Wednesday of July 2013")).toEqual("July 17, 2013")
  }

  skip.test("when third Wednesday is the 21st, the last day of the third week") {
    Expect.value(Meetup.date("the third Wednesday of August 2013")).toEqual("August 21, 2013")
  }

  skip.test("when third Thursday is some day in the middle of the third week") {
    Expect.value(Meetup.date("the third Thursday of September 2013")).toEqual("September 19, 2013")
  }

  skip.test("when third Thursday is another day in the middle of the third week") {
    Expect.value(Meetup.date("the third Thursday of October 2013")).toEqual("October 17, 2013")
  }

  skip.test("when third Friday is the 15th, the first day of the third week") {
    Expect.value(Meetup.date("the third Friday of November 2013")).toEqual("November 15, 2013")
  }

  skip.test("when third Friday is some day in the middle of the third week") {
    Expect.value(Meetup.date("the third Friday of December 2013")).toEqual("December 20, 2013")
  }

  skip.test("when third Saturday is some day in the middle of the third week") {
    Expect.value(Meetup.date("the third Saturday of January 2013")).toEqual("January 19, 2013")
  }

  skip.test("when third Saturday is another day in the middle of the third week") {
    Expect.value(Meetup.date("the third Saturday of February 2013")).toEqual("February 16, 2013")
  }

  skip.test("when third Sunday is some day in the middle of the third week") {
    Expect.value(Meetup.date("the third Sunday of March 2013")).toEqual("March 17, 2013")
  }

  skip.test("when third Sunday is the 21st, the last day of the third week") {
    Expect.value(Meetup.date("the third Sunday of April 2013")).toEqual("April 21, 2013")
  }

  skip.test("when fourth Monday is some day in the middle of the fourth week") {
    Expect.value(Meetup.date("the fourth Monday of March 2013")).toEqual("March 25, 2013")
  }

  skip.test("when fourth Monday is the 22nd, the first day of the fourth week") {
    Expect.value(Meetup.date("the fourth Monday of April 2013")).toEqual("April 22, 2013")
  }

  skip.test("when fourth Tuesday is the 28th, the last day of the fourth week") {
    Expect.value(Meetup.date("the fourth Tuesday of May 2013")).toEqual("May 28, 2013")
  }

  skip.test("when fourth Tuesday is some day in the middle of the fourth week") {
    Expect.value(Meetup.date("the fourth Tuesday of June 2013")).toEqual("June 25, 2013")
  }

  skip.test("when fourth Wednesday is some day in the middle of the fourth week") {
    Expect.value(Meetup.date("the fourth Wednesday of July 2013")).toEqual("July 24, 2013")
  }

  skip.test("when fourth Wednesday is the 28th, the last day of the fourth week") {
    Expect.value(Meetup.date("the fourth Wednesday of August 2013")).toEqual("August 28, 2013")
  }

  skip.test("when fourth Thursday is some day in the middle of the fourth week") {
    Expect.value(Meetup.date("the fourth Thursday of September 2013")).toEqual("September 26, 2013")
  }

  skip.test("when fourth Thursday is another day in the middle of the fourth week") {
    Expect.value(Meetup.date("the fourth Thursday of October 2013")).toEqual("October 24, 2013")
  }

  skip.test("when fourth Friday is the 22nd, the first day of the fourth week") {
    Expect.value(Meetup.date("the fourth Friday of November 2013")).toEqual("November 22, 2013")
  }

  skip.test("when fourth Friday is some day in the middle of the fourth week") {
    Expect.value(Meetup.date("the fourth Friday of December 2013")).toEqual("December 27, 2013")
  }

  skip.test("when fourth Saturday is some day in the middle of the fourth week") {
    Expect.value(Meetup.date("the fourth Saturday of January 2013")).toEqual("January 26, 2013")
  }

  skip.test("when fourth Saturday is another day in the middle of the fourth week") {
    Expect.value(Meetup.date("the fourth Saturday of February 2013")).toEqual("February 23, 2013")
  }

  skip.test("when fourth Sunday is some day in the middle of the fourth week") {
    Expect.value(Meetup.date("the fourth Sunday of March 2013")).toEqual("March 24, 2013")
  }

  skip.test("when fourth Sunday is the 28th, the last day of the fourth week") {
    Expect.value(Meetup.date("the fourth Sunday of April 2013")).toEqual("April 28, 2013")
  }

  skip.test("last Monday in a month with four Mondays") {
    Expect.value(Meetup.date("the last Monday of March 2013")).toEqual("March 25, 2013")
  }

  skip.test("last Monday in a month with five Mondays") {
    Expect.value(Meetup.date("the last Monday of April 2013")).toEqual("April 29, 2013")
  }

  skip.test("last Tuesday in a month with four Tuesdays") {
    Expect.value(Meetup.date("the last Tuesday of May 2013")).toEqual("May 28, 2013")
  }

  skip.test("last Tuesday in another month with four Tuesdays") {
    Expect.value(Meetup.date("the last Tuesday of June 2013")).toEqual("June 25, 2013")
  }

  skip.test("last Wednesday in a month with five Wednesdays") {
    Expect.value(Meetup.date("the last Wednesday of July 2013")).toEqual("July 31, 2013")
  }

  skip.test("last Wednesday in a month with four Wednesdays") {
    Expect.value(Meetup.date("the last Wednesday of August 2013")).toEqual("August 28, 2013")
  }

  skip.test("last Thursday in a month with four Thursdays") {
    Expect.value(Meetup.date("the last Thursday of September 2013")).toEqual("September 26, 2013")
  }

  skip.test("last Thursday in a month with five Thursdays") {
    Expect.value(Meetup.date("the last Thursday of October 2013")).toEqual("October 31, 2013")
  }

  skip.test("last Friday in a month with five Fridays") {
    Expect.value(Meetup.date("the last Friday of November 2013")).toEqual("November 29, 2013")
  }

  skip.test("last Friday in a month with four Fridays") {
    Expect.value(Meetup.date("the last Friday of December 2013")).toEqual("December 27, 2013")
  }

  skip.test("last Saturday in a month with four Saturdays") {
    Expect.value(Meetup.date("the last Saturday of January 2013")).toEqual("January 26, 2013")
  }

  skip.test("last Saturday in another month with four Saturdays") {
    Expect.value(Meetup.date("the last Saturday of February 2013")).toEqual("February 23, 2013")
  }

  skip.test("last Sunday in a month with five Sundays") {
    Expect.value(Meetup.date("the last Sunday of March 2013")).toEqual("March 31, 2013")
  }

  skip.test("last Sunday in a month with four Sundays") {
    Expect.value(Meetup.date("the last Sunday of April 2013")).toEqual("April 28, 2013")
  }

  skip.test("when last Wednesday in February in a leap year is the 29th") {
    Expect.value(Meetup.date("the last Wednesday of February 2012")).toEqual("February 29, 2012")
  }

  skip.test("last Wednesday in December that is also the last day of the year") {
    Expect.value(Meetup.date("the last Wednesday of December 2014")).toEqual("December 31, 2014")
  }

  skip.test("when last Sunday in February in a non-leap year is not the 29th") {
    Expect.value(Meetup.date("the last Sunday of February 2015")).toEqual("February 22, 2015")
  }

  skip.test("when first Friday is the 7th, the last day of the first week") {
    Expect.value(Meetup.date("the first Friday of December 2012")).toEqual("December 7, 2012")
  }

  skip.test("when last Thursday in February in a non-leap year is not the 29th") {
    Expect.value(Meetup.date("the last Thursday of February 2300")).toEqual("February 22, 2300")
  }

  skip.test("when fourth Monday is the 23nd, the second day of the fourth week") {
    Expect.value(Meetup.date("the fourth Monday of January 2468")).toEqual("January 23, 2468")
  }
}
