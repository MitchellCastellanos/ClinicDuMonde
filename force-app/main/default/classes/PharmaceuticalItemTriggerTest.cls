@IsTest
private class PharmaceuticalItemTriggerTest {

    @TestSetup
    static void setupData() {

        Clinic__c clinic = new Clinic__c(
            Name = 'clinique test'
        );
        insert clinic;

        Supplier__c supplier = new Supplier__c(
            Supplier_Short_Name__c = 'Test Pharma'
        );
        insert supplier;
    }

    @IsTest
    static void testFentanylApproval() {

        Clinic__c clinic = [
            SELECT Id FROM Clinic__c LIMIT 1
        ];

        Supplier__c supplier = [
            SELECT Id FROM Supplier__c LIMIT 1
        ];

        Pharmaceutical_Item__c item =
            new Pharmaceutical_Item__c(
                Clinic__c = clinic.Id,
                Drug_Name__c = 'FENTANYL - Test',
                Quantity_in_Stock__c = 20,
                Supplier__c = supplier.Id
            );

        Test.startTest();
        insert item;
        Test.stopTest();

        List<ProcessInstance> approvals = [
            SELECT Id, Status
            FROM ProcessInstance
            WHERE TargetObjectId = :item.Id
        ];

        System.assertEquals(
            1, approvals.size(),
            'Une demande doit etre creee.'
        );

        System.assertEquals(
            'Pending', approvals[0].Status
        );
    }

    @IsTest
    static void testNormalItem() {

        Clinic__c clinic = [
            SELECT Id FROM Clinic__c LIMIT 1
        ];

        Supplier__c supplier = [
            SELECT Id FROM Supplier__c LIMIT 1
        ];

        Pharmaceutical_Item__c item =
            new Pharmaceutical_Item__c(
                Clinic__c = clinic.Id,
                Drug_Name__c = 'Paracetamol',
                Quantity_in_Stock__c = 30,
                Supplier__c = supplier.Id
            );

        Test.startTest();
        insert item;
        Test.stopTest();

        Integer total = [
            SELECT COUNT()
            FROM ProcessInstance
            WHERE TargetObjectId = :item.Id
        ];

        System.assertEquals(
            0, total,
            'Aucune approbation ne doit etre creee.'
        );
    }
}