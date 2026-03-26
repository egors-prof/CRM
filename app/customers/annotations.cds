using CRMService as service from '../../srv/service';


annotate service.Customers with @(
    UI.HeaderInfo : {
        TypeName       : 'Customer',
        TypeNamePlural : 'Customers',
        Title          : { Value : firstName },
        Description    : { Value : lastName }
    },
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'firstName',
                Value : firstName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'lastName',
                Value : lastName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'email',
                Value : email,
            },
            {
                $Type : 'UI.DataField',
                Label : 'totalSpend',
                Value : totalSpend,
            },
            {
                $Type : 'UI.DataField',
                Label : 'customerStatus',
                Value : customerStatus,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General ',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Orders',
            ID : 'orders',
            Target : 'orders/@UI.LineItem#orders',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Interactions',
            ID : 'interactions',
            Target : 'interactions/@UI.LineItem#interactions',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'First Name',
            Value : firstName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Last Name',
            Value : lastName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'E-mail',
            Value : email,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Total Check',
            Value : totalSpend,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Status',
            Value : customerStatus,
            
},
    ],
);

annotate service.Orders with @(
    UI.LineItem #orders : [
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
    ]
);

annotate service.Interactions with @(
    UI.LineItem #interactions : [
        {
            $Type : 'UI.DataField',
            Label : 'customer_ID',
            Value : customer_ID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'date',
            Value : date,
        },
        {
            $Type : 'UI.DataField',
            Label : 'type',
            Value : type,
        },
        {
            $Type : 'UI.DataField',
            Label : 'summary',
            Value : summary,
        },
        {
            $Type : 'UI.DataField',
            Label : 'criticality',
            Value : criticality,
        },
    ]
);

