public class wiredDemobysalesfrocenoob {
    
    @AuraEnabled(cacheable=true)
        public static List<Student__c> getStudentList(){
            List<Student__C> studentdetails =[Select id,name from Student__c];
            System.debug('Student details ==>'+ studentdetails);
            return studentdetails;
        
           
            
        }
        
    }