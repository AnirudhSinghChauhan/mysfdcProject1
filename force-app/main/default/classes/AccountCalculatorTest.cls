@ isTest
public class AccountCalculatorTest {
@ isTest
    public static void countContactsTest(){
        List<Account> accList =new List<Account>();
        for(integer i = 0;i <= 250; i++){
            accList.add(new Account(Name = 'Test'+ i));
        }

   insert accList;
          
         List<Contact> conList = new List <Contact>();
         List<Id> accId = new List<Id>();
        
        for(Account acc : accList){
            conList.add(new Contact(FirstName = 'Test',LastName = acc.Name,AccountId = acc.Id));
            accId.add(acc.Id);
        }
        Test.StartTest();
        AccountCalculator.countContacts(accId);
        Test.StopTest();
        
        List<Account> accs =[Select Id,Number_Of_Contacts__c From Account];
         System.AssertEquals(1,accs[0].Number_Of_Contacts__c,'Contact Not Counted Successfully');
    }
}