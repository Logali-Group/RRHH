using {HumanResources as rrhh} from '../service';

annotate rrhh.ExpenseItems with {
    expenseType           @title: 'Tipo de Gasto';
    expenseDate           @title: 'Fecha del Gasto';
    description           @title: 'Descripción / Detalle'  @UI.MultiLineText;
    receiptDate           @title: 'Fecha del Recibo';
    receiptNumber         @title: 'Nº Factura/Recibo';
    vendorName            @title: 'Proveedor';
    vendorTaxId           @title: 'ID Fiscal Proveedor (RUC/CIF)';
    amount                @title: 'Monto Transacción'      @Measures.ISOCurrency: currency_code;
    currency              @title: 'Moneda'                 @Common.IsCurrency;
    exchangeRate          @title: 'Tasa de Cambio';
    amountLocal           @title: 'Monto en Moneda Local'  @Measures.ISOCurrency: currencyLocal_code;
    currencyLocal         @title: 'Moneda Local'           @Common.IsCurrency;
    taxAmount             @title: 'Monto Impuesto';
    tax                   @title: 'Código Impuesto';
    taxRecoverable        @title: '¿Impuesto Recuperable?';
    city                  @title: 'Ciudad';
    country               @title: 'País';
    businessPurpose       @title: 'Propósito de Negocio';
    attendees             @title: 'Asistentes';
    billable              @title: '¿Facturable al Cliente?';
    client                @title: 'Código Cliente';
};


annotate rrhh.ExpenseItems with @(
    UI.HeaderInfo                 : {
        TypeName      : 'Gasto Individual',
        TypeNamePlural: 'Gastos Individuales',
        Title         : {Value: expenseType_code},
        Description   : {Value: amount},
        TypeImageUrl  : 'sap-icon://receipt'
    },
    UI.LineItem                   : [
        {
            $Type: 'UI.DataField',
            Value: expenseType_code,
            Label: 'Concepto'
        },
        {
            $Type: 'UI.DataField',
            Value: expenseDate
        },
        {
            $Type: 'UI.DataField',
            Value: description
        },
        {
            $Type: 'UI.DataField',
            Value: vendorName
        },
        {
            $Type: 'UI.DataField',
            Value: amountLocal
        }
    ],
    UI.FieldGroup #ReceiptDetails : {Data: [
        {Value: expenseType_code},
        {Value: expenseDate},
        {Value: description},
        {Value: vendorName},
        {Value: vendorTaxId},
        {Value: receiptNumber},
        {Value: receiptDate}
    ]},
    UI.FieldGroup #Amounts        : {Data: [
        {Value: amount},
        {Value: exchangeRate},
        {Value: amountLocal}
    ]},
    UI.FieldGroup #TaxInfo        : {Data: [
        {Value: taxAmount},
        {Value: tax_code},
        {Value: taxRecoverable}
    ]},
    UI.FieldGroup #BusinessContext: {Data: [
        {Value: businessPurpose},
        {Value: attendees},
        {Value: city},
        {Value: country_code},
        {Value: billable},
        {Value: clientCode}
    ]},
    UI.Facets                     : [
        {
            $Type : 'UI.CollectionFacet',
            ID    : 'GeneralItemInfoFacet',
            Label : 'Información General del Gasto',
            Facets: [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Detalles del Recibo',
                    Target: '@UI.FieldGroup#ReceiptDetails'
                },
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Contexto y Negocio',
                    Target: '@UI.FieldGroup#BusinessContext'
                }
            ]
        },
        {
            $Type : 'UI.CollectionFacet',
            ID    : 'FinancialsFacet',
            Label : 'Detalles Financieros e Impuestos',
            Facets: [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Importes y Moneda',
                    Target: '@UI.FieldGroup#Amounts'
                },
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Impuestos',
                    Target: '@UI.FieldGroup#TaxInfo'
                }
            ]
        }
    ]
);
