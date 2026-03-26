using CRMService as service from '../../srv/service';
annotate service.Orders with @(
    UI.HeaderInfo : {
        TypeName       : 'Order',
        TypeNamePlural : 'Orders',
        Title          : { Value : orderNumber },
        Description    : { Value : status }
    },
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'orderNumber',
                Value : orderNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'totalAmount',
                Value : totalAmount,
            },
            {
                $Type : 'UI.DataField',
                Label : 'status',
                Value : status,
            },
            {
                $Type : 'UI.DataField',
                Label : 'customer_ID',
                Value : customer_ID,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'itemsFacet',
            Label : 'Line Items',
            Target : 'items/@UI.LineItem#items',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'orderNumber',
            Value : orderNumber,
        },
        {
            $Type : 'UI.DataField',
            Label : 'totalAmount',
            Value : totalAmount,
        },
        
        {
            $Type : 'UI.DataField',
            Label : 'status',
            Value : status,
        },
        {
            $Type : 'UI.DataField',
            Label : 'customer_ID',
            Value : customer_ID,
        },
    ],
);





annotate service.OrderItems with @(
    UI.LineItem #items : [
        {
            $Type : 'UI.DataField',
            Label : 'Product',
            Value : product_ID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Quantity',
            Value : quantity,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Preview',
            Value : product.imageUrl ,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Unit price',
            Value : priceAtOrder,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Unit price',
            Value : priceAtOrder,
        },
        {
            $Type : 'UI.DataField',
            Label : 'currency_code',
            Value : product.currency_code,
        },
        
    ],
    UI.LineItem #Products : [
        
    ],
);
annotate service.OrderItems with {
    priceAtOrder @(
        Measures.ISOCurrency: product.currency_code,
        Common.Label: 'Price'
    );
}
