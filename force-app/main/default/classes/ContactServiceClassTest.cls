@isTest

private class ContactServiceClassTest {
   @isTest
   static void myUnitTest(){
    Contact thisContact = new Contact(
        LastName = 'Dannis Test'
    );

    String thisContactName = ContactServiceClass.getContactName(thisContact.id);
    System.Assert.isTrue(thisContactName == 'Dannis Test');
   }
   //
}