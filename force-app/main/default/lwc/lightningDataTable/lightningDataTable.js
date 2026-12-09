import { LightningElement,api } from 'lwc';

import getContactList from '@salesforce/apex/Contactclass.getContactList';

const columnsData = [{
    label : 'Name' ,fieldName : 'Name'},
   { label : 'Phone' , fieldName : 'Phone'},
]

export default class LightningDataTable extends LightningElement {


    @api recordid;
    contactData;
    columns = columnsData;

    connectedCallback(){

        getContactList({ accId : this.recordid})
            .then( result => {
                  this.ContactData = result;
                  console.log('this.contactData'+ JSON.stringify(result));
            })  
            .catch( error =>{
                console.log('error' + JSON.stringify(error));
            })
        }


    }