public class ClinicEmailService {

    public static void sendConfirmation(List<Clinic__c> clinics) {

        List<String> details = new List<String>();

        for (Clinic__c clinic : clinics) {
            details.add(
                'Clinique : ' + clinic.Name +
                '\nIdentifiant : ' + clinic.Clinic_ID__c
            );
        }

        Messaging.SingleEmailMessage message =
            new Messaging.SingleEmailMessage();

        message.setToAddresses(
            new String[] {'responsable@example.com'}
        );

        message.setSubject(
            'ClinicDuMonde - Confirmation de creation'
        );

        message.setPlainTextBody(
            'Bonjour,\n\n' +
            'Nouvelle clinique enregistree avec succes.\n\n' +
            String.join(details, '\n\n') +
            '\n\nCordialement,\nClinicDuMonde'
        );

        Messaging.sendEmail(
            new Messaging.SingleEmailMessage[] {message}
        );
    }
}
