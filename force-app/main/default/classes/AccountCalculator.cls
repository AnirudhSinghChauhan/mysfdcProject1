public class AccountCalculator {
@future
    public static void countContacts(List<Id> accIds){
        List<Account> accList = [Select Id,(Select Id From Contacts) From Account Where Id IN: accIds];
        
        for(Account acc : accList){
            acc.Number_Of_Contacts__c = acc.Contacts.size();
        }
        if(!accList.isEmpty()){
          update accList;  
        }
        
        
    }
}