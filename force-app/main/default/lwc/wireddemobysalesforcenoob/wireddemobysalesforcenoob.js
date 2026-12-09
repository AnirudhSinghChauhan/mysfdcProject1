import { LightningElement ,wire,track} from 'lwc';
import getStudentList from '@salesforce/apex/wiredDemobysalesfrocenoob.getStudentList';


columns=[
    { label:'Name',fieldName :'Name'},
    { label: 'player record id' ,fieldName:'Id'},
];

export default class Wireddemobysalesforcenoob extends LightningElement {
    @track columns = columns;
    @track data = [];
    @wire(getStudentList)
        wiredstudents({data,error}){
            if(data){
                this.data = data;
            }else if(error){
                console.log('error');
            }
        }
    }