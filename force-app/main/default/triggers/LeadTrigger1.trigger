trigger LeadTrigger1 on Lead (before delete) {
    if(trigger.isBefore && trigger.isDelete){
       LeadTriggerHandler.handleActivitiesBeforeDelete(trigger.old);
    }
   
}