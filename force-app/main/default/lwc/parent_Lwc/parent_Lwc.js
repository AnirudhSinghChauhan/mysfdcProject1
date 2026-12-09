import { LightningElement } from 'lwc';

export default class Parent_Lwc extends LightningElement {
    countValue=0;
    handleDecrement(){
        this.countvalue--;
    }
    handleIncrement(){
        this.countvalue++;
    }
}