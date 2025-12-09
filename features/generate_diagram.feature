Feature: Generate diagram from Mermaid definition
  As a developer
  I want to generate diagrams from Mermaid definition files
  So that I can create visual documentation

  Scenario: Generate SVG diagram from valid Mermaid file
    Given I have a valid Mermaid definition file "test.mmd"
    And mermaid-cli is installed
    When I run "mermaid-cli generate -i test.mmd -o test.svg"
    Then the command should succeed
    And a file "test.svg" should be created

  Scenario: Generate PNG diagram with dark theme
    Given I have a valid Mermaid definition file "test.mmd"
    And mermaid-cli is installed
    When I run "mermaid-cli generate -i test.mmd -o test.png -t dark"
    Then the command should succeed
    And a file "test.png" should be created

  Scenario: Fail when input file doesn't exist
    Given mermaid-cli is installed
    When I run "mermaid-cli generate -i nonexistent.mmd -o test.svg"
    Then the command should fail
    And I should see an error about missing input file

  Scenario: Fail when mmdc is not installed
    Given mermaid-cli is not installed
    When I run "mermaid-cli generate -i test.mmd -o test.svg"
    Then the command should fail
    And I should see installation instructions
