import { LightningElement, wire } from 'lwc';
import { getRelatedListRecords } from 'lightning/uiRelatedListApi';

const COLUMNS = [
    { label: 'Numero', fieldName: 'number' },
    { label: 'Medicament', fieldName: 'name' },
    { label: 'Cout', fieldName: 'cost', type: 'currency' },
    { label: 'Stock', fieldName: 'stock', type: 'number' },
    { label: 'Dosage', fieldName: 'dosage' },
    { label: 'Administration', fieldName: 'administration' }
];

export default class ClinicMasterDetail extends LightningElement {

    clinicId;
    items = [];
    columns = COLUMNS;
    errorMessage;
    loading = false;

    handleClinicChange(event) {
        this.clinicId = event.detail.recordId || undefined;
        this.items = [];
        this.errorMessage = undefined;
        this.loading = Boolean(this.clinicId);
    }

    @wire(getRelatedListRecords, {
        parentRecordId: '$clinicId',
        relatedListId: 'Pharmaceutical_Items__r',
        fields: [
            'Pharmaceutical_Item__c.Name',
            'Pharmaceutical_Item__c.Drug_Name__c',
            'Pharmaceutical_Item__c.Drug_Cost__c',
            'Pharmaceutical_Item__c.Quantity_in_Stock__c',
            'Pharmaceutical_Item__c.Dosage__c',
            'Pharmaceutical_Item__c.Method_of_Administration__c'
        ],
        pageSize: 100
    })
    wiredItems({ data, error }) {

        if (data) {
            this.items = data.records.map(record => ({
                id: record.id,
                number: record.fields.Name?.value,
                name: record.fields.Drug_Name__c?.value,
                cost: record.fields.Drug_Cost__c?.value,
                stock: record.fields.Quantity_in_Stock__c?.value,
                dosage: record.fields.Dosage__c?.value,
                administration:
                    record.fields.Method_of_Administration__c?.value
            }));

            this.errorMessage = undefined;
            this.loading = false;

        } else if (error) {
            this.items = [];
            this.errorMessage =
                error.body?.message ||
                'Impossible de charger les items pharmaceutiques.';
            this.loading = false;
        }
    }

    get hasItems() {
        return this.items.length > 0;
    }

    get showEmpty() {
        return !this.loading &&
               !this.errorMessage &&
               !this.hasItems;
    }
}