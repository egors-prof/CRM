using { CRM.models as my } from '../db/schema';

service CRMService {

    entity Customers as projection on my.Customer;

    entity Interactions as projection on my.Interaction;
    entity Orders as projection on my.Order;

    // --- MASTER DATA (Keep as is) ---
    @readonly
    entity Products as projection on my.Product;
    @readonly
    entity Categories as select from my.Category{
        *,
        children:redirected to my.Category
    };

    // --- SUPPORTING ENTITIES ---
    entity OrderItems as projection on my.OrderItems;
    entity Feedbacks as projection on my.Feedback;

}

// --- UI ANNOTATIONS (Value Helps) ---

// This allows the user to pick a Customer from a dropdown when creating an Order
annotate CRMService.Orders with {
    customer @Common.ValueList: {
        CollectionPath: 'Customers',
        Parameters: [
            { $Type: 'Common.ValueListParameterInOut', LocalDataProperty: customer_ID, ValueListProperty: 'ID' },
            { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'lastName' },
            { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'email' }
        ]
    };
};

// This allows the user to pick a Product from a list inside the Order Items
annotate CRMService.OrderItems with {
    product @Common.ValueList: {
        CollectionPath: 'Products',
        Parameters: [
            { $Type: 'Common.ValueListParameterInOut', LocalDataProperty: product_ID, ValueListProperty: 'ID' },
            { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'title' },
            { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'price' }
        ]
    };
};

annotate CRMService.Orders with {
    totalAmount @readonly;
};

annotate CRMService.Customers with {
    totalSpend @readonly;
};