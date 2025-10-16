Feature: Sign up new user

Background: preconditions
    * def dataGenerator = Java.type('helpers.DataGenerator')
    Given url apiUrl


Scenario: New user sign up
        * def randomEmail = dataGenerator.getRandomEmail()
        * def randomUserName  = dataGenerator.getRandomUsername()
        Given path 'users'
        * print randomEmail
        And request 
    """
    {
        "user": { 
            "email": #(randomEmail), 
            "password": "deneme123",
            "username": #(randomUserName)
        }
    }
    """
    When method Post
    Then status 201
    And match response ==
    """
    {
        "user": {
            "id": "#number",
            "email": "#(randomEmail)",
            "username": "#(randomUserName)",
            "bio": null,
            "image": "#string",
            "token": "#string"
        }
    }
    """


Scenario Outline: Validate Sign Up Error messages
    * def randomEmail = dataGenerator.getRandomEmail()
    * def randomUserName  = dataGenerator.getRandomUsername()

    Given path 'users'
    And request 
"""
{
    "user": { 
        "email": "<email>", 
        "password": "<password>",
        "username": "<user>"
    }
}
"""
When method Post
Then status 422
And match response == <errorResponse>

Examples:
            | email                | password   | username          | errorResponse                                      |
            | #(randomEmail)       | Karate123  | Karate123         | {"errors":{"username":["has already been taken"]}} |
            | KarateUserş@test.com | Karate123  | #(randomUserName) | {"errors":{"username":["has already been taken"]}} |
