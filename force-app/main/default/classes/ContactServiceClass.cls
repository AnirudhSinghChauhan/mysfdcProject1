public with sharing class ContactServiceClass {
    public static string getContactName(String id){
        String name = [Select Id,Name from Contact Where id = :id Limit 1].Name;
        System.debug('Name:' +name);
        System.debug('hii');               


        return name;
    }
}