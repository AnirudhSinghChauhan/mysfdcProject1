global class RemindOppOWners implements Schedulable {
    
    global void execute(SchedulableContext ctx){
        List<Opportunity> oppList = [Select Id,Name,OwnerId,CloseDate From Opportunity Where isClosed = False AND CloseDate < Today];
        TaskUtil.reminder(oppList);
    }

}