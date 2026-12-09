public class MapDemo {
    public void mapDemoMethod(){
        Map<Id,Account> accIdMap = new Map<Id,Account>([Select Id,Name From Account Limit 2]);
        System.debug('accIdMap =>' +accIdMap);
    }
}