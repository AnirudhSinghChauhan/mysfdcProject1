public class Wiredemoclasbysalesforcenoob {
    @AuraEnabled(cacheable = true)
    public static List<Student__c> getStudentList(){
        List<Student__c> studentDetails =[Select id,Name from Student__c];
        return studentDetails;
    }
    

}