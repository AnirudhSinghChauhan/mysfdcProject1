public class AssignClubCaptain {

    @AuraEnabled
    public static List<Players__c> getPlayersList(Id selectedIdFromLwc){
        List<Players__c> playerList = [Select Id,Name,Goals__c,Football_Club__c from Players__c where Football_Club__c=: selectedIdFromLwc];
        
        if(!playerList.isEmpty()){
            return playerList;
            
        }
        
        return null;
        
         
    }
    
    @AuraEnabled
        public static boolean assignClubCaptain(Id LwcRowId){
            List<Football_Club__c> clubList = new List<Football_Club__c>();
            List<Players__C> playersForAssignment = [Select Id,Name,Football_Club__c From Players__C Where Id =: LwcRowId];
            
            if(!playersForAssignment.isEmpty()){
                for(Players__c playerobj : playersForAssignment){
                    Football_Club__c clubobj = new Football_Club__c();
                    clubobj.Id = playerobj.Football_Club__c;
                    clubobj.Captain__c = playerobj.Id;
                    clubList.add(clubobj);
                    
                }
            }
               
            if(!clubList.isEmpty()){
                upsert clubList;
                return true;
                
            }
            return false;
            
}
}