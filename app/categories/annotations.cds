using  CRMService as service from '../../srv/service';
annotate service.Categories with @(
    Hierarchy.RecursiveHierarchy: {
        $Type : 'Hierarchy.RecursiveHierarchyType',
        ChildProperty : ID,
        ParentProperty : parent_ID
    }
);
// 1. This handles the "Sub-Categories" table


// 2. This handles the "Products in this Category" table
// annotate service.Products with @(
//     UI.LineItem : [
//         { Value : imageUrl,    Label : ' ' }, // Shows the thumbnail
//         { Value : title,       Label : 'Product Name' },
//         { Value : price,       Label : 'Price' },
//         { Value : stock,       Label : 'Stock' }
//     ]
// );
annotate service.Categories with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'ID',
                Value : ID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'name',
                Value : name,
            },
            {
                $Type : 'UI.DataField',
                Label : 'description',
                Value : description,
            },
            {
                $Type : 'UI.DataField',
                Label : 'parent_ID',
                Value : parent_ID,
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
            $Type  : 'UI.ReferenceFacet',
            Label  : 'Sub-Categories',
            Target : 'children/@UI.LineItem', // Shows the nested children
        },
        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'Products in this Category',
            Target : 'products/@UI.LineItem', // Shows products linked here
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'ID',
            Value : ID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'name',
            Value : name,
        },
        {
            $Type : 'UI.DataField',
            Label : 'description',
            Value : description,
        },
        {
            $Type : 'UI.DataField',
            Label : 'parent_ID',
            Value : parent_ID,
        },
    ],
);

annotate service.Categories with {
    parent @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Categories',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : parent_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'description',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'parent_ID',
            },
        ],
    }
};

