import { LightningElement,wire,track } from 'lwc';
const columns=[{
    label: 'name', fieldName: 'Student_Name__c'},
    {label: 'Players Record ID', fieldName: 'Id'},
];
export default class Wiredemobysalesforcenoob extends LightningElement {
    @track columns = columns;
    @track data=[];
   
   
    
}