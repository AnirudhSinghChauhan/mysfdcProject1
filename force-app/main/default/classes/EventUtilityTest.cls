@isTest
public class EventUtilityTest{
    @isTest
    private static void testEventStatusLength(){
        String res = EventUtility.eventPriority('Ind');
        System.assertEquals(null,res);
        
    }
    @isTest
    private static void testHighPri(){
        String res = EventUtility.eventPriority('CA');
        System.assertEquals('High',res);
        
        
    }
    @isTest
    private static void testLowPri(){
        String res = EventUtility.eventPriority('Na');
        System.assertEquals('Low',res);

    }

}