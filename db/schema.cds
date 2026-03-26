namespace CRM.models;
using {managed,cuid,Currency} from '@sap/cds/common';
//Master Data
entity Customer:managed{
    key ID : String(10);
    firstName :String(20);
    lastName :String(20);
    email : String(255) @assert.format: 'email';
    totalSpend:Decimal(15,2);
    customerStatus : String enum{
        Standard;
        Silver;
        Gold;
    }
    interactions: Composition of many Interaction on interactions.customer=$self; // to avoid orphaned data 
    orders :Composition of many Order on orders.customer=$self;



}

entity Product : managed {
    key ID : String(20);
    imageUrl :String(200);
    title: String(20);
    category :Association to Category;
    price: Decimal(10,2);
    stock: Integer;
    currency : Currency;
    
    
}


entity Category : managed {
    key ID : String(20);
    name : String(20);
    description : String(100);
    parent : Association to Category;
    children : Composition of many Category on children.parent=$self;
    product : Association to many Product on product.category=$self;

}

//Transactional Data
entity Order : managed {
    key ID : String(10);
    orderNumber : String(10);
    totalAmount: Decimal(10,2);
    status:String enum {
        Pending;
        Shipped;
        Delivered; 
        Canceled;
    }
    customer:Association to one Customer;
    items :Composition of many OrderItems on items.parent =$self;

}


entity OrderItems : managed {
    key ID : String(20);
    parent : Association to one Order;
    product :Association to  one Product not null;
    quantity :Integer;
    priceAtOrder:Decimal(10,2);

}

entity Interaction :cuid,managed{
    customer : Association to one Customer;
    date:DateTime default $now;
    type : String enum {
        Call;
        Email;
        Website;
        Store;
        Meeting;
    }
    summary : String(500);
    criticality : Integer ;
    order : Association to one Order;
    reaction : Composition of one Feedback on reaction.interaction=$self;

    
}



entity Feedback : managed {
    key ID : String(10);
    interaction :Association to one Interaction;
    customer: Association to one Customer;
    @assert.range: [1,5]
    rating : Integer;
    comment : String (1000);
}