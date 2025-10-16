

Feature: Articles

Background: Define URL
        * url apiUrl
        * def articleRequestBody = read('classpath:examples/json/newArticleRequest.json')
        * def dataGenerator = Java.type('helpers.DataGenerator')
        * set articleRequestBody.article.title = dataGenerator.getRandomArticleValues().title
        * set articleRequestBody.article.description = dataGenerator.getRandomArticleValues().description
        * set articleRequestBody.article.body = dataGenerator.getRandomArticleValues().body



    
    
    Scenario: Create and delete article
        Given path 'articles'
        And request articleRequestBody
        When method Post
        Then status 201
        * def articleID = response.article.slug

        Given path 'articles' ,articleID
        When method Delete
        Then status 204
       
   
       