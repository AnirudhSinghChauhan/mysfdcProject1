public class CaseTriggerhandler {
    public static void handleActivitiesBeforeDelete(List<Case> oldrecords){
       Id currentUserProfileId =  UserInfo.getProfileId();
        Id sysAdminProfileId = [Select id,Name from profile where Name = 'System Administrator' Limit 1].Id;
        for(Case caseRec : oldrecords){
            if(currentUserProfileId != sysAdminProfileId){
                caseRec.addError('You dont have rights.Go Away!');
                
            }
        }
           
        
    }

}