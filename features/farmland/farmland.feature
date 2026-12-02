Feature: Calculate robot's traveled distance

    Scenario: Adventer calculates starting at same color as first instruction
        Given the text file fixture "robot_program.txt"
        When Adventer calculates distance starting at 'red'
        Then distance traveled is 39

    Scenario: Adventer calculates starting at different color as first instruction
        Given the text file fixture "robot_program.txt"
        When Adventer calculates distance starting at 'violet'
        Then distance traveled is 34
