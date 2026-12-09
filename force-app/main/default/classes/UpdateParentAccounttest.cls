@isTest
public class UpdateParentAccounttest {
  @TestSetup
     static void setup(){
        List<Account> accList = new List<Account>();
        accList.add(new Account(Name = 'Parent'));
        for(integer i =0 ;i<100;i++){
            accList.add(new Account(Name = 'Test Account'+ i));
            
        }
        
        insert accList;
    }
    
    
    public void queueabletest(){
        List<Account> accList = [Select Id,Name From Account Where Name Like 'Test Account%'];
        Id parentId = [Select Id From Account Where Name = 'Parent'][0].Id;
        
        UpdateParentAccount updateJob = new UpdateParentAccount(accList,parentId);
        
        Test.startTest();
        System.enqueueJob(updateJob);
        Test.stopTest();
        
        System.assertEquals(100,[Select count() From Account Where parentId =: parentId]);
        
        
        
        
    }

}