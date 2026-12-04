Feature: Count tree squares in forest

    Scenario: 4-tree map
        Given the text file fixture "squares-1.txt"
        When Adventer counts trees
        Then number of trees is 4

    Scenario: 8-tree map
        Given the text file fixture "squares-2.txt"
        When Adventer counts trees
        Then number of trees is 8

    Scenario: 25-tree map
        Given the text file fixture "squares-196.txt"
        When Adventer counts trees
        Then number of trees is 25
