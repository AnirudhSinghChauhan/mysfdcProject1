global class SoapAPIClass{

    webservice static id messageReturn(String origin,String subject,string description){
    
    Case thiscase = new Case();
    
    thiscase.origin = origin;
    thiscase.subject = subject;
    thiscase.description = description;
    
    insert thiscase;
    return thiscase.id;
    
    
    }
}