function fn() {
  var env = karate.env; // get system property 'karate.env'
  karate.log('karate.env system property was:', env);
  if (!env) {
    env = 'dev';
  }
  var config = {
    apiUrl: 'https://conduit-api.bondaracademy.com/api/'
  
  }
  if (env == 'dev') {
    config.userEmail = 'testkarateproject@gmail.com'
    config.userPassword = '123456'
   
  } else if (env == 'qa') {
    config.userEmail = 'testkarateproject@gmail.com'
    config.userPassword = '123456'
  }

  var accessToken = karate.callSingle('classpath:helpers/CreateToken.feature', config).authToken
  karate.configure('headers',{Authorization: 'Token ' + accessToken})

  karate.configure('report', { showLog: true, showAllSteps: true });

  return config;
}