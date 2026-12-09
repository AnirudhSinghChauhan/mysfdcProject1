public class TaskTriggerHandler {
    public static void handleActivitiesAfterInsert(List<Task> taskList){
       Map<Id,Integer> concountMap = new Map<Id,Integer>();
        for(Task task : taskList){
            if(String.valueOf(task.WhoId).startsWith('003')){
                if(concountMap.ContainsKey(task.WhoId)){
                    Integer countvar = concountMap.get(task.WhoId);
                     concountMap.put(task.WhoId,countvar);
                        
                }
                else{
                    concountMap.put(task.WhoId,1);
                }
                
            }
        }
        List<Contact> conListUpdate = new List<Contact>();
        List<Contact> conRecords = [Select id,No_Of_Task_Associated__c from Contact Where Id In : concountMap.keyset()];
        for(Contact con : conRecords){
            if(con.No_Of_Task_Associated__c != null){
                con.No_Of_Task_Associated__c = con.No_Of_Task_Associated__c + conCountMap.get(con.Id);
            }
            else{
                con.No_Of_Task_Associated__c = concountMap.get(con.Id);
            }
            
        }
    }
    
    
}