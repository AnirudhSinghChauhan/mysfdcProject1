@isTest
public class TempratureTest {
   @isTest
    public static void warmTempTest(){
        Decimal res = Temprature.FtoC(70);
        System.assertEquals(21.11,res);
    }
    @isTest
    public static void coldTempTest(){
                Decimal res = Temprature.FtoC(32);
                System.assertEquals(0,res);

    }
}