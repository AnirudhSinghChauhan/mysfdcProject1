@RestResource(urlMapping = '/ContactAPI/*')
global with sharing class ContactResource {
    @HTTPGet
    global static  List<Contact> getContactIdAndNames() {

        RestRequest contactRequest = RestContext.request;
        String contactRequestURI = contactRequest.requestURI;

        Integer contactLimit = Integer.valueOf(contactRequestURI.substring(contactRequestURI.lastIndexOf('/') + 1));

        List<Contact> conList = [Select Id,Name From Contact Limit :contactLimit];
        

        return conList;
    }


     @HTTPPost
     global static Contact createContactRecord(String firstName,String lastName,String birthDate,String leadSource){
         Contact contact = new Contact();
         contact.FirstName = firstName;
         contact.LastName =  lastName;
         contact.Birthdate = Date.parse(birthDate);
         contact.LeadSource = leadSource;

            insert Contact;
               
            return Contact;

     }

    @HTTPDelete
     global static Map<String,String> deleteContact(){
         
         Map<String,String> responseMap = new Map<String,String>();
         RestRequest contactRequest = RestContext.request;
         String contactRequestURI = contactRequest.requestURI;
         
         Id ContactId = Id.valueOf(contactRequestURI.subString(contactRequestURI.lastIndexOf('/') + 1));
         
         Contact contact = new contact(Id = ContactId);
         
         try{
             delete contact;
             responseMap.put('success', '1');
             responseMap.put('message', 'Record Deleted Successfully');
         }catch(DmlException ex){
             responseMap.put('success','0');
             responseMap.put('message',ex.getMessage());
         }
         
        return responseMap;
         
     }

     @HTTPPut
     global static Contact upsertContactRecord(String firstName,String lastName,String birthDate,String leadSource){
       RestRequest contactRequest = RestContext.request;
         String contactRequestURI = contactRequest.requestURI;
         
         String contactId = contactRequestURI.subString(contactRequestURI.lastIndexOf('/')+1);
         Contact contact = new Contact();
         if(String.isNotEmpty(contactId)){
             contact.id = contactId;
         }
         
        contact.FirstName = firstName;
         contact.LastName =  lastName;
         contact.Birthdate = Date.parse(birthDate);
         contact.LeadSource = leadSource;
         upsert contact;
     
         return contact;
         
     }

     @HTTPPatch
     global static Contact updateContact(){
        RestRequest contactRequest = RestContext.request;
         String contactRequestURI = contactRequest.requestURI;

       String contactId = contactRequestURI.subString(contactRequestURI.lastIndexOf('/')+1);

       String requestBody = contactRequest.requestBody.toString();
       Contact contact;
       
       contact = (Contact) JSON.deserialize(requestBody,Contact.class);
                                           
       contact.Id = contactId;
        update contact;
        return contact;
       
        
     }
}