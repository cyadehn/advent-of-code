Feature: Multiply the three most common ids in a list

    Scenario: Adventer scans the dusty shed
        Given the text file fixture "ids.txt"
        When Adventer analyzes shed inventory
        Then the three most common ids are
            | 3 |
            | 5 |
            | 6 |
        And the multiplied result is 90
