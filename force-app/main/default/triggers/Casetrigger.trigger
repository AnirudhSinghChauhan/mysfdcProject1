trigger Casetrigger on Case (before insert,after insert,before update , after update , before delete ,after delete,after undelete) {
    
   system.debug('case trigger invoked');
            
        
    }