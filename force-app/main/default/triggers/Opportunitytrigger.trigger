trigger Opportunitytrigger on Opportunity (before insert,before update){
    
    if(trigger.isBefore && (trigger.isInsert || trigger.isUpdate)){    
  
    for(Opportunity opp : trigger.new){
        if(opp.CloseDate == system.today()){
            opp.StageName = 'Closed Won';
        } else if(opp.StageName == 'Closed Won'){
              opp.CloseDate = system.today();
        }
            
            
            
    }
    
}
}