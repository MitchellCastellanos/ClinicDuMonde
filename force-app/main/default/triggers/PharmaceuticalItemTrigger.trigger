trigger PharmaceuticalItemTrigger on Pharmaceutical_Item__c (
    after insert
) {
    List<Approval.ProcessRequest> requests =
        new List<Approval.ProcessRequest>();

    List<Pharmaceutical_Item__c> submittedItems =
        new List<Pharmaceutical_Item__c>();

    for (Pharmaceutical_Item__c item : Trigger.new) {

        if (String.isNotBlank(item.Drug_Name__c) &&
            item.Drug_Name__c.toLowerCase().contains('fentanyl')) {

            Approval.ProcessSubmitRequest request =
                new Approval.ProcessSubmitRequest();

            request.setObjectId(item.Id);

            request.setProcessDefinitionNameOrId(
                'Fentanyl_Approval'
            );

            request.setComments(
                'Soumission automatique : presence de fentanyl.'
            );

            request.setSkipEntryCriteria(false);

            requests.add(request);
            submittedItems.add(item);
        }
    }

    if (!requests.isEmpty()) {

        List<Approval.ProcessResult> results =
            Approval.process(requests, false);

        for (Integer i = 0; i < results.size(); i++) {

            if (!results[i].isSuccess()) {

                submittedItems[i].addError(
                    'Erreur de soumission : ' +
                    results[i].getErrors()[0].getMessage()
                );
            }
        }
    }
}