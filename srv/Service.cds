using { ustAkshay.Bollam.db.master as m, ustAkshay.Bollam.db.transaction as t } from '../db/datamodels';

service Service {
    @Capabilities : { 
        Insertable: true,
        Deletable: true,
        Updatable: true
    }

    @UI.HeaderInfo: {
        TypeName: 'Purchase Order',
        TypeNamePlural: 'Purchase Orders'
    }
    @UI.LineItem: [
        { Value: NODE_KEY, Label: 'CUID' },
        { Value: PO_ID, Label: 'PO ID' },
        { Value: PARTNER_GUID_NODE_KEY, Label: 'Partner GUID' },
        { Value: CURRENCY_CODE, Label: 'Currency' },
        { Value: GROSS_AMOUNT, Label: 'Gross Amount' },
        { Value: LIFECYCLE_STATUS, Label: 'Life Cycle Status' },
        { Value: OVERALL_STATUS, Label: 'Overall Status' },
        { Value: NET_AMOUNT, Label: 'Total Amount' }
    ]
    @UI.FieldGroup#PO: {
        Label: 'PO Details',
        Data: [
            { Value: NODE_KEY, Label: 'CUID' },
            { Value: PO_ID, Label: 'PO ID' },
            { Value: CURRENCY_code, Label: 'Currency' },
            { Value: GROSS_AMOUNT, Label: 'Gross Amount' },
            { Value: LIFECYCLE_STATUS, Label: 'Status' }
        ]
    }
    @UI.Facets: [
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'General Information',
            Target: '@UI.FieldGroup#PO'
        },
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'Purchase Order Items',
            Target: 'Items/@UI.LineItem'
        }
    ]
    @odata.draft.enabled
    entity purchaseorder as projection on t.purchaseorder ;
    @UI.LineItem: [
        { Value: NODE_KEY, Label: 'CUID' },
        { Value: CURRENCY_code, Label: 'Currency' },
        { Value: NET_AMOUNT, Label: 'Net Amount' },
        { Value: TAX_AMOUNT, Label: 'Tax Amount' },
        { Value: GROSS_AMOUNT, Label: 'Gross Amount' }
    ]
    entity poitems as projection on t.poitems;

}
