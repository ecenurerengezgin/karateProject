

Feature: Articles

Background: Define URL
        * url apiUrl
        * def articleRequestBody = read('classpath:examples/json/newArticleRequest.json')
        * def dataGenerator = Java.type('helpers.DataGenerator')
        * set articleRequestBody.article.title = dataGenerator.getRandomArticleValues().title
        * set articleRequestBody.article.description = dataGenerator.getRandomArticleValues().description
        * set articleRequestBody.article.body = dataGenerator.getRandomArticleValues().body


 
    Scenario: Create a new article
        Given path 'articles'
        And request articleRequestBody
        When method Post
        Then status 201
        And match response.article.title == articleRequestBody.article.title
    
    
    Scenario: Create and delete article
        Given path 'articles'
        And request articleRequestBody
        When method Post
        Then status 201
        * def articleID = response.article.slug

        Given path 'articles' ,articleID
        When method Delete
        Then status 204
       
   
        Given params { limit: 10, offset: 0}
        Given path 'articles'
        When method Get
        Then status 200
        And def response = response

       
        

    
     Scenario: Favori articles added
    
        Given params { limit: 10, offset: 0}
        Given path 'articles'
        When method Get
        Then status 200
        And def response = response

        * def slugTxt = response.articles[5].slug
       * def favoritesCount = response.articles[5].favoritesCount
       * print slugTxt
       * print favoritesCount

       Given path 'articles/' , slugTxt , '/favorite'
        And header Content-Type = 'application/json'
        And header Content-Length = 0
        When method Post 
        Then status 200
        * match response.article.favoritesCount == favoritesCount + 1

            
    
    Scenario: Favori articles 
        Given params { limit: 10, offset: 0}
        Given path 'articles'
        When method Get
        Then status 200
        And def response = response

        * def slugTxt = response.articles[2].slug
       * def favoritesCount = response.articles[2].favoritesCount
       * print slugTxt
    

       Given path 'articles/' , slugTxt , '/favorite'
        And header Content-Type = 'application/json'
        And header Content-Length = 0
        When method Post 
        Then status 200
   
       Given params { favorited: ecenur, limit: 10, offse:=0}
       Given path '/articles'
       When method Get
       Then status 200
        And match response.articles[*].slug contains '#(slugTxt)'
   




      




    

