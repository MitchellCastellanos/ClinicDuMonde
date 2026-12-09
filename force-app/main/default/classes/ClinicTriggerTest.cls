@IsTest
private class ClinicTriggerTest {

    @IsTest
    static void testUppercaseOnInsert() {

        Test.startTest();

        Clinic__c clinic = new Clinic__c(
            Name = 'clinique montreal'
        );

        insert clinic;

        System.assertEquals(
            1,
            Limits.getEmailInvocations(),
            'A confirmation email must be requested.'
        );

        Test.stopTest();

        Clinic__c saved = [
            SELECT Name
            FROM Clinic__c
            WHERE Id = :clinic.Id
        ];

        System.assertEquals(
            'CLINIQUE MONTREAL',
            saved.Name
        );
    }

    @IsTest
    static void testUppercaseOnUpdate() {

        Clinic__c clinic = new Clinic__c(
            Name = 'clinique laval'
        );

        insert clinic;

        Test.startTest();

        clinic.Name = 'clinique quebec';
        update clinic;

        System.assertEquals(
            0,
            Limits.getEmailInvocations()
        );

        Test.stopTest();

        Clinic__c saved = [
            SELECT Name
            FROM Clinic__c
            WHERE Id = :clinic.Id
        ];

        System.assertEquals(
            'CLINIQUE QUEBEC',
            saved.Name
        );
    }

    @IsTest
    static void testInvalidClinicName() {

        Clinic__c clinic = new Clinic__c(
            Name = 'ABC'
        );

        Database.SaveResult result =
            Database.insert(clinic, false);

        System.assertEquals(false, result.isSuccess());

        System.assertEquals(
            StatusCode.FIELD_CUSTOM_VALIDATION_EXCEPTION,
            result.getErrors()[0].getStatusCode()
        );
    }

    @IsTest
    static void testInvalidStockAndRollup() {

        Clinic__c clinic = new Clinic__c(
            Name = 'clinique test'
        );

        insert clinic;

        Supplier__c supplier = new Supplier__c(
            Supplier_Short_Name__c = 'Test Pharma'
        );

        insert supplier;

        Pharmaceutical_Item__c item =
            new Pharmaceutical_Item__c(
                Drug_Name__c = 'Paracetamol',
                Clinic__c = clinic.Id,
                Supplier__c = supplier.Id,
                Quantity_in_Stock__c = 5
            );

        Database.SaveResult result =
            Database.insert(item, false);

        System.assertEquals(false, result.isSuccess());

        System.assertEquals(
            StatusCode.FIELD_CUSTOM_VALIDATION_EXCEPTION,
            result.getErrors()[0].getStatusCode()
        );

        item.Quantity_in_Stock__c = 50;

        insert item;

        Clinic__c saved = [
            SELECT Total_Pharmaceutical_Items__c
            FROM Clinic__c
            WHERE Id = :clinic.Id
        ];

        System.assertEquals(
            1,
            saved.Total_Pharmaceutical_Items__c
        );
    }
}