/**
 * @description Domain trigger for Membership_Renewal__c (Faculty Association Membership & Chapter CRM)
 * Rule: Ensures Dues Amount is greater than 0 on Paid renewals.
 */
trigger MembershipRenewalTrigger on Membership_Renewal__c (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        MembershipRenewalTriggerHandler.validateRecords(Trigger.new);
    }
}
