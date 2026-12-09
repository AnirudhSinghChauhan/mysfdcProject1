public class SetDemo {
    public void setMethod(){
        Set <String> strset=new Set <String>();
        List <String> strlist=new List<string>{'ansh','vansh'};
        Boolean b;
        strset.add('India');
        strset.add('ansh');
        strset.addAll(strlist);
        strset.retainAll(strlist);
        System.debug('strset =>'+strset);
            
       
        
    }

}