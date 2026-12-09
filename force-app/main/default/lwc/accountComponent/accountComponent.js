import { LightningElement,api } from 'lwc';
import getContactList from '@salesforce/apex/Contactclass.getContactList';
import { NavigationMixin } from 'lightning/navigation';
import updateSecondaryContact from '@salesforce/apex/Contactclass.updateSecondaryContact';
const actions = [
    {label  : 'assign', name : 'assign'},
    {label : 'view' , name : 'view'}]


const columns = [{
    label : 'Name' ,fieldName : 'Name'},
   { label : 'Phone' , fieldName : 'Phone'},
   {
    type : 'action',
    typeAttributes : { rowActions: actions }}
   
]

export default class LightningDataTable extends NavigationMixin(LightningElement) {


    @api recordId;
    contactData;
    columns = columns;

    connectedCallback(){

        getContactList({ accId : this.recordId})
            .then( result => {
                  this.contactData = result;
                  console.log('this.contactData'+ JSON.stringify(result));
            })  
            .catch( error =>{
                console.log('error' + JSON.stringify(error));
            })
        }

        handleRowAction(event){
               const actionName = event.detail.action.name;
               console.log('actionName: '+ JSON.stringify(actionName));

               const rowData = event.detail.row;
               console.log('rowData: '+ JSON.stringify(rowData));

               if(actionName === 'assign'){
                this.assignContact(rowData);
               }
               else if(actionName === 'view'){
                this.navigateToContact(rowData);
               }
        }



              handleclick(){
                this[NavigationMixin.Navigate]({
                    type: 'standard__objectPage',
                    attributes:{
                        objectApiName : 'Contact',
                        actionName : 'new'
                    }
                })
              }




             assignContact(row){
                 console.log('row for assign contact: '+ JSON.stringify(row))

                 updateSecondaryContact({ accId : this.recordId , contactRowId : row.Id})
                 .then(result =>{
                    console.log('result : ' +JSON.stringify(result));
                 })
                 .catch(error =>{
                    console.log('error : ' +JSON.stringify(error));
                 })
                    
                 


             }

             navigateToContact(row){
                console.log('row for navigate to contact:' + JSON.stringify(row))
                console.log('row Id for navigate to contact:' + JSON.stringify(row.Id))
               
                this[NavigationMixin.Navigate]({
                    type : 'standard__recordPage',
                    attributes : {
                        recordId : row.Id,
                        objectApiname : 'Contact',
                        actionName : 'view'
                    }
                })
            

             }
             

    }