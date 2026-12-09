trigger ClinicTrigger on Clinic__c (
    before insert,
    before update,
    after insert
) {
    if (Trigger.isBefore) {
        for (Clinic__c clinic : Trigger.new) {
            if (String.isNotBlank(clinic.Name)) {
                clinic.Name = clinic.Name.toUpperCase();
            }
        }
    }

    if (Trigger.isAfter && Trigger.isInsert) {
        ClinicEmailService.sendConfirmation(Trigger.new);
    }
}