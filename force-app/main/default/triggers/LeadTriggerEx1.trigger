trigger LeadTriggerEx1 on Lead (before update,after update) {
    System.debug('Lead trigger invoked before update');
}