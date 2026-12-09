@isTest
public class OppProcessorTest {
    @isTest
    public static void testBatchClass(){
        List<Opportunity> oppList = new List<Opportunity>();
        for(integer i=0;i < 200;i++){
            oppList.add(new Opportunity(Name = 'Test' + i, StageName = 'Prospecting', CloseDate = System.today()));
        }
        
        insert oppList;
        
        Test.startTest();
        OppProcessor oppProcess = new OppProcessor();
        Id batchId = Database.executeBatch(oppProcess,200);
        Test.stopTest();
        
        System.assertEquals(200 , oppList.size());
        
        List<Opportunity> updatedOpps = [Select Id,Name From Opportunity Where LeadSource = 'web'];
        System.assertEquals(200,updatedOpps.size());
        
    }
}