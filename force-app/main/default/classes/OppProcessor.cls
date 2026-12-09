public class OppProcessor implements Database.Batchable<sObject>,Database.stateful{
    public integer recordcount = 0;
    public Database.queryLocator start(Database.BatchableContext bc){
        return Database.getqueryLocator([Select Id,Name from Opportunity]);
    }
    public void execute(Database.BatchableContext bc, List<Opportunity> opps){
        for(Opportunity op : opps){
            op.LeadSource = 'web';
        }
        update opps;
        recordcount = recordcount + opps.size();
    }
    public void finish(Database.BatchableContext bc){
        System.debug('Total records processed'+ recordcount);
    }
}