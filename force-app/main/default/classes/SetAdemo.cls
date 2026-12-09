public class SetAdemo {
    public void setMethod(){
        List<String> strList = new List<String>{'A','A'};
                Set<String> strSet = new Set<String>();
                Set<String> strSet2 = new Set<String>();
                strSet.add('India');
                strSet.add('Uk');
                
                strSet.addAll(strList);
                strSet2=strSet.clone();
                System.debug('strSet =>'+ StrSet);
                
                System.debug('strSet2 =>'+ StrSet2);
                
        
        
        
        
       
        
        
    }

}