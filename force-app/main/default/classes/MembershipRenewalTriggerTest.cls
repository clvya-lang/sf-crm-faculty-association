@IsTest
private class MembershipRenewalTriggerTest {
    @IsTest
    static void testValidInsert() {
        Membership_Renewal__c rec = new Membership_Renewal__c(Name = 'Test MembershipRenewal Record');
        Test.startTest();
        insert rec;
        Test.stopTest();

        Membership_Renewal__c inserted = [SELECT Id, Name FROM Membership_Renewal__c WHERE Id = :rec.Id];
        System.assertEquals('Test MembershipRenewal Record', inserted.Name, 'Record should insert cleanly.');
    }
}
