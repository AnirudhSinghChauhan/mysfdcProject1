import { LightningElement,api,track} from 'lwc';

import getPlayersList from '@salesforce/apex/AssignClubCaptain.getPlayersList';
import assignClubCaptain from '@salesforce/apex/AssignClubCaptain.assignClubCaptain';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';
import {NavigationMixin} from 'lightning/navigation';



const actions = [
    {label : 'assign', name: 'assign'},
    {label : 'view' ,name: 'view'},
    
];

const columns =[
    {label : 'players' , fieldName : 'Name'},
    {label : 'goals' , fieldname : 'Goals__c'},
    {
        type : 'action',
        typeAttributes : {rowActions : actions},
    },
];

export default class AssignClubCaptain extends NavigationMixin(LightningElement) {
    @track showPlayers='Show Players';
    @track isVisible = false;
    @api recordId;

    @track data=[];
    @track playerdata =[];

    columns = columns;
    error;

    connectedCallback(){
        console.log(this.recordId);

        // getplayerlist from apex class
        getPlayersList({selectedIdFromLwc : this.recordId})
        .then(result=> {
            this.data= result;

        })
        .catch(error => {
            this.error = this.error;
        })
    }
    handleClick(event ){
        const label = event.target.label;
        if(label === 'Show Players'){
            this.isVisible = true;
            this.showPlayers = 'Hide Players';
        }else if(label === 'Hide Players'){
            this.isVisible = false;
            this.showPlayers = 'Show Players';
        }
    }

    handleRowAction(event){
              const actionName = event.detail.action.Name;
              const row = event.target.row;

              switch(actionName){
                case 'assign':
                this.asssignClubCaptain(row);
                break;

                case 'view':
                    this.navigateToPlayerRecordPage(row);
                    break;
                    default:

              }
    }

    assignCaptain(currentRow){
        const selectedRow = currentRow;

        // sending selected row id to apex mPethod assign clubcaptain in lwcRowId

        assignClubCaptain({ LwcRowId : selectedRow.Id})
        .then(result => {
            this.playerData = result;
        })
        .catch(err=>{

            this.error = err;
        })

        this.showSuccessToast();
        window.location.reload; // for refresh page

    }

    showSuccessToast(){
        const event = new ShowToastEvent({
            label: 'Record Updated',
            message: 'captain assigned successfully',
            variant: 'success',
            mode: 'dismissable',
        })
        this.dispatchEvent(event);
    }

    // Player Record Page nvigation
    navigateToPlayerRecordPage(rowData){
        const player = rowData;

        this[NavigationMixin.Navigate]({
            type: 'standard_recordPage',
            attributes : {
                recordId : player.Id,
                actionName : 'view',
            },
        })
    }


}