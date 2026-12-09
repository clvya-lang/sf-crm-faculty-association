/**
 * @description Handler class for MembershipRenewalTrigger
 * Enforces data quality and business rules for Faculty Association Membership & Chapter CRM.
 */
public with sharing class MembershipRenewalTriggerHandler {
    public static void validateRecords(List<Membership_Renewal__c> records) {
        for (Membership_Renewal__c rec : records) {
            if (String.isBlank(rec.Name)) {
                rec.Name.addError('Record Name is required for Membership_Renewal__c.');
            }
        }
    }
}
