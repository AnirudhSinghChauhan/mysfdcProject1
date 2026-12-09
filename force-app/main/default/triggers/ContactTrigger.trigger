trigger ContactTrigger on Contact (before insert, before update) {
    
    Set<Id> parentIds = new Set<Id>();

    if(Trigger.isInsert && Trigger.isBefore){
        for(Contact con : Trigger.new){
              parentIds.add(con.AccountId);
            
        }
    }
    else{
        for(Contact con : Trigger.new){
            if(con.AccountId != trigger.oldMap.get(con.id).AccountId){
                parentIds.add(con.AccountId);
                parentIds.add(trigger.oldMap.get(con.id).AccountId);
            }
            else{
                parentIds.add(con.AccountId);
            }
        }
    }
 
    List<Contact> contactList =[Select Id,Name,Primary_Contact__c,AccountId From Contact Where AccountId IN : parentIds AND Primary_Contact__c = true];
    
    Map<Id,Integer> contactMap = new Map<Id,Integer>();
    for(Contact con : contactList){
        contactMap.put(con.AccountId,contactList.size());
    }

    for(Contact con : Trigger.new){
        if(contactMap.containskey(con.AccountId) && con.Primary_Contact__c == true && contactMap.get(con.AccountId) >0){
              con.addError('this account has already have primary contact');
        }
    }

}