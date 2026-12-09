import { LightningElement } from 'lwc';

export default class Child_Lwc extends LightningElement {
    handlesubstract(){
        this.dispatchEvent(new CustomEvent('substract'));
    }
    handleadd(){
        this.dispatchEvent(new CustomEvent('add'));
    }
    
    handleMultiply(event){
        const valueForMultiply = event.target.value;
        alert('valueForMultiply'+ valueForMultiply);

        this.dispatchEvent(new CustomEvent('multiply',
            {detail:valueForMultiply} ));


    }
}