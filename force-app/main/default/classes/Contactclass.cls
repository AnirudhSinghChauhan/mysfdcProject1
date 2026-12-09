public class Contactclass {
    @AuraEnabled
    public static BOOLEAN updateSecondaryContact(String accId,String contactRowId){
        List<Account> accToUpdate = new List<Account>();
        Account accObj = new Account();
        accObj.Id = accId;
        accObj.Secondory_Contact__c = contactRowId;
       
        accToUpdate.add(accObj);
        if(!accToUpdate.isEmpty()){
            update accToUpdate;
            return true;
        }
        return false;
    }
    @AuraEnabled
    public static List<Contact> getContactList(String accId){
        List<Contact> conList = [Select id,Name,Phone,AccountId From Contact Where AccountId =: accId];
           System.debug('conList:'+conList);
        if(!conList.isEmpty()){
            return conList;
        }
        return null;
    }
}