public class ListDemo {
    public void listmethod(){
         List<String> strlist = new List<string>();
         List<String> strlist2 = new List<string>();
         sObject sobj = [Select Name,Id From Account Limit 1];

          List<Account> accList = new List<Account>();
           accList =[Select Id,Name From Account Limit 3];
           System.debug('accList'+ accList);
   
        
           
    }
}