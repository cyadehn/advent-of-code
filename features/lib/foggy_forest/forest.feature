Feature: Count tree squares in forest

    Scenario: Adventer counts tree squares in 1-square map
        Given the text file fixture "trees-1.txt"
        When Adventer counts tree squares
        Then number of squares is 1

    Scenario: Adventer counts tree squares in 2-square map
        Given the text file fixture "trees-2.txt"
        When Adventer counts tree squares
        Then number of squares is 2

    Scenario: Adventer counts tree squares in 5-square map
        Given the text file fixture "trees-5.txt"
        When Adventer counts tree squares
        Then number of squares is 5

    Scenario: Adventer counts tree squares in 30-square map
        Given the text file fixture "trees-30.txt"
        When Adventer counts tree squares
        Then number of squares is 30

    Scenario: Adventer counts possible squares in 5x5 map
        Given the text file fixture "trees-1.txt"
        When Adventer counts possible squares
        Then number of possible squares is 30

    Scenario: Adventer counts tree squares in 6x6 map
        Given the text file fixture "trees-2.txt"
        When Adventer counts possible squares
        Then number of possible squares is 91
