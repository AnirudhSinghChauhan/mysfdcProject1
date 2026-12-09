import { LightningElement,api } from 'lwc';

export default class Childlwc1 extends LightningElement {
    @api Counter=0;
    @api maximizeCounter(){
        this.counter+=100;
    }
}