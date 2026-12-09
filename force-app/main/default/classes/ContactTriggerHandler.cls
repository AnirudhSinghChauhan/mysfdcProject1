public class ContactTriggerHandler {
 
    public static void handelActivitiesAfterInsert(List<Contact> newrecords){
        Id conInnopubgrp = [Select id,name from Group Where Name = 'Contact Innovator' Limit 1].Id;
        List<ContactShare> addListcons = new List<ContactShare>();
        for(Contact con : newrecords){
            ContactShare conS = new ContactShare();
            conS.ContactId = con.Id;
            conS.ContactAccessLevel = 'Edit';
            conS.RowCause = 'Manual';
            conS.userorgroupid = conInnopubgrp;
            addListcons.add(conS);
            
        }
        if(!addListcons.isEmpty()){
            insert addListcons;
        }
    }

    
    
    public static void handelActivitiesBeforeInsert(List<Contact> newList){
        List<Contact> existingRecords = [Select id,LastName,Phone,Email From Contact Limit 50000];
        for(Contact con : newList){
            for(Contact existingcon : existingRecords){
                if(con.LastName == existingcon.LastName && con.phone == existingcon.Phone && con.Email ==  existingcon.Email){
                    con.addError('Duplicate found');
        
        
       
                    
                }
            }
       }
     
        
        
     
        
    }  
    
    public static void handelActivitiesAfterUpdate(List<Contact> newRecords,Map<Id,Contact> oldMapRecords){ 
        List<Id> addRecordstolist = new List<Id>();
        for(Contact con : newRecords){
            if(con.AccountId != null){
             if(con.Email != oldMapRecords.get(con.Id).Email || con.Phone != oldMapRecords.get(con.Id).Phone){
            addRecordstolist.add(con.AccountId);
            }	   
            }
            
        }
        List<String> ownerEmailList = new List<String>();
        List<Account> Accountowner = [Select owner.Id,owner.Email from Account Where ID IN : addRecordstolist];
            for(Account acc : AccountOwner){
                
             ownerEmailList.add(acc.owner.Email);

                
            }
        
            if(!addRecordstolist.isEmpty()){
            Messaging.SingleEmailMessage[] messages = new List<Messaging.SingleEmailMessage> {};
            for(Id accId : addRecordstolist){
                Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
// Set recipients to two contact IDs.
// Replace IDs with valid record IDs in your org.
                message.toAddresses = ownerEmailList;
                    message.optOutPolicy = 'FILTER';
                message.subject = 'Contact or Email has been changed';
                message.plainTextBody = 'The Email or Phone Information of your child contact has been modified,Please Confirm';
                 messages.add(message);
                        
                
            }
                Messaging.SendEmailResult[] results = Messaging.sendEmail(messages);
            
        }
         
}

    
    
        
    }