public class LeadTriggerHandler {
    public Static Void handleActivitiesBeforeDelete(List<Lead> leadRecords){
        
        for(Lead l : leadRecords){
             System.debug('Lead Found');
              System.debug(l.Status);
            if(l.Status == 'Working - Contacted'){
                 System.debug('yes it is in progress');
                l.addError('You cannot delete a lead which is in progress');
            }
        }
        
    }
}