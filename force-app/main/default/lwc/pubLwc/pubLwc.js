import { LightningElement } from 'lwc';

export default class PubLwc extends LightningElement {

    handleIncrement() {
        console.log('Increment clicked');
    }

    handleDecrement() {
        console.log('Decrement clicked');
    }

    handleMultiply() {
        console.log('Multiply clicked');
    }
}