public class SFDCStopCalloutGit {

    public static void getUserInfo(String username){
        
        HTTP http =new HTTP();
        HTTPRequest request = new HTTPRequest();
        
       request.setEndpoint('https://api.github.com/users/' + username);
       request.setMethod('GET');
       HTTPResponse response = http.send(request);
       
        if(response.getStatusCode() == 200){
            System.debug(response.getBody());
           
          GitHubUserWrapper responseWrapper = GitHubUserWrapper.parse(response.getBody());
        
          System.debug('Name :-' + responseWrapper.name);
          System.debug('Introduction :-' + responseWrapper.bio);
          System.debug('Twitter Username :-' + responseWrapper.twitter_username);
          System.debug('Blog :-' + responseWrapper.blog);
             
        }
        
    }

}