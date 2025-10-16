Feature: Work with db

Background: connect to db
    * def dbHandler = Java.type('helpers.DBHandler')

Scenario: send database with a new job
    * eval dbHandler.addNewJobWithName("QA2")

Scenario: Get level for job
    * def  level = dbHandler.getMinAndMaxLevelsForJob("Publisher")
    * print level.minLvl
    * print level.maxLvl
    And match level.minLvl == '80'
    And match level.maxLvl == '120'