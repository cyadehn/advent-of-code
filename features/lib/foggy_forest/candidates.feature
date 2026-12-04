Feature: Count possible grid-aligned squares

    Scenario: Adventer counts possible squares in 5x5 map
        Given the text file fixture "squares-1.txt"
        When Adventer counts possible squares
        Then number of possible squares is 30

    Scenario: Adventer counts tree squares in 6x6 map
        Given the text file fixture "squares-2.txt"
        When Adventer counts possible squares
        Then number of possible squares is 91
