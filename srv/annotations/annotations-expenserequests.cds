using {HumanResources as rrhh} from '../service';

using from './annotations-expenseitems';
using from './annotations-expenseattachments';
using from './annotations-expenselogs';

annotate rrhh.ExpenseRequests with @odata.draft.enabled;

annotate rrhh.ExpenseRequests with {
    ID                @title: 'ID Reporte';
    expenseReportName @title: 'Nombre del Reporte';
    employee          @title: 'Empleado';
    expenseDate       @title: 'Fecha del Gasto';
    tripPurpose       @title: 'Propósito del Viaje';
    tripStartDate     @title: 'Inicio Viaje';
    tripEndDate       @title: 'Fin Viaje';
    destination       @title: 'Destino';
    project           @title: 'Código Proyecto';
    costCenter        @title: 'Centro de Coste';
    wbsElement        @title: 'Elemento PEP';
    internalOrder     @title: 'Orden Interna';
    glAccount         @title: 'Cuenta de Mayor';
    totalAmount       @title: 'Monto Total'             @Measures.ISOCurrency: currency_code @Common.FieldControl: #Optional;
    currency          @title: 'Moneda'                  @Common.IsCurrency;
    status            @title: 'Estado'                  @Common.FieldControl : #ReadOnly;
    submissionDate    @title: 'Fecha Envío'             @Common.FieldControl : #ReadOnly;
    approver          @title: 'Aprobador Actual'        @Common.FieldControl : #ReadOnly;
    approvalDate      @title: 'Fecha Aprobación'        @Common.FieldControl : #ReadOnly;
    approvalComments  @title: 'Comentarios Aprobación'  @UI.MultiLineText    : true  @Common.FieldControl: #ReadOnly;
    paymentStatus     @title: 'Estado de Pago'          @Common.FieldControl : #ReadOnly;
    paymentDate       @title: 'Fecha de Pago'           @Common.FieldControl : #ReadOnly;
    paymentMethod     @title: 'Método de Pago'          @Common.FieldControl : #ReadOnly;
    paymentReference  @title: 'Referencia de Pago'      @Common.FieldControl : #ReadOnly;
    bankAccount       @title: 'Cuenta Bancaria'         @Common.FieldControl : #ReadOnly;
    receiptsAttached  @title: 'Recibos Adjuntos'        @Common.FieldControl : #ReadOnly;
    policyCompliant   @title: 'Cumple Política'         @Common.FieldControl : #ReadOnly;
    auditRequired     @title: 'Requiere Auditoría'      @Common.FieldControl : #ReadOnly;
    auditComments     @title: 'Comentarios Auditoría'   @UI.MultiLineText    : true @Common.FieldControl : #ReadOnly;
};

annotate rrhh.ExpenseRequests with {
    employee @Common: {
        Text           : employee.firstName,
        TextArrangement: #TextOnly,
        ValueList      : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'Employees',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: employee_ID,
                ValueListProperty: 'ID'
            }]
        }
    };
    
    status @Common : { 
        Text : status.name,
        TextArrangement : #TextOnly,
     };
     costCenter @Common : { 
        Text : costCenter.name,
        TextArrangement : #TextOnly
    };
     project @Common : { 
        Text : project.name,
        TextArrangement : #TextOnly
    };
     wbsElement @Common : { 
        Text : wbsElement.name,
        TextArrangement : #TextOnly
    };
    internalOrder @Common: {
        Text : internalOrder.name,
        TextArrangement : #TextOnly
    };
     glAccount @Common : { 
        Text : glAccount.name,
        TextArrangement : #TextOnly
    };

};


annotate rrhh.ExpenseRequests with @(
    UI.HeaderInfo                    : {
        TypeName      : 'Reporte de Gastos',
        TypeNamePlural: 'Reportes de Gastos',
        Title         : {
            $Type: 'UI.DataField',
            Value: expenseReportName
        },
        Description   : {
            $Type: 'UI.DataField',
            Value: totalAmount
        },
        TypeImageUrl  : 'sap-icon://money-bills'
    },
    UI.SelectionFields               : [
        status_code,
        employee_ID,
        expenseDate,
        costCenter
    ],
    UI.LineItem                      : [
        {
            $Type: 'UI.DataField',
            Value: employee_ID,
            Label: 'Empleado'
        },
        {
            $Type            : 'UI.DataField',
            Value            : expenseReportName,
            ![@UI.Importance]: #High
        },
        {
            $Type: 'UI.DataField',
            Value: tripPurpose
        },
        {
            $Type: 'UI.DataField',
            Value: submissionDate
        },
        {
            $Type: 'UI.DataField',
            Value: totalAmount
        },
        {
            $Type      : 'UI.DataField',
            Value      : status_code,
            Criticality: status.criticality
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'HumanResources.submit',
            Label : 'Submit',
            Inline : true
        }
    ],
    UI.FieldGroup #GeneralInformation: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: expenseReportName
            },
            {
                $Type: 'UI.DataField',
                Value: employee_ID
            },
            {
                $Type: 'UI.DataField',
                Value: totalAmount
            },
            {
                $Type      : 'UI.DataField',
                Value      : status_code,
                Criticality: status.criticality
            },
            {
                $Type: 'UI.DataField',
                Value: submissionDate
            }
        ]
    },
    UI.FieldGroup #TripInfo          : {Data: [
        {
            $Type: 'UI.DataField',
            Value: tripPurpose
        },
        {
            $Type: 'UI.DataField',
            Value: destination
        },
        {
            $Type: 'UI.DataField',
            Value: tripStartDate
        },
        {
            $Type: 'UI.DataField',
            Value: tripEndDate
        }
    ]},
    UI.FieldGroup #AccountingInfo    : {Data: [
        {
            $Type: 'UI.DataField',
            Value: costCenter_code
        },
        {
            $Type: 'UI.DataField',
            Value: project_code
        },
        {
            $Type: 'UI.DataField',
            Value: wbsElement_code
        },
        {
            $Type: 'UI.DataField',
            Value: internalOrder_code
        },
        {
            $Type: 'UI.DataField',
            Value: glAccount_code
        }
    ]},
    UI.FieldGroup #ApprovalDetails   : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: approver_ID
            },
            {
                $Type: 'UI.DataField',
                Value: approvalDate
            },
            {
                $Type: 'UI.DataField',
                Value: approvalComments
            }
        ]
    },
    UI.FieldGroup #PaymentDetails    : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: paymentStatus_code
            },
            {
                $Type: 'UI.DataField',
                Value: paymentDate
            },
            {
                $Type: 'UI.DataField',
                Value: paymentMethod_code
            },
            {
                $Type: 'UI.DataField',
                Value: paymentReference
            },
            {
                $Type: 'UI.DataField',
                Value: bankAccount
            },
        ],
    },
    UI.FieldGroup #ComplianceInfo    : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: receiptsAttached
            },
            {
                $Type: 'UI.DataField',
                Value: policyCompliant
            },
            {
                $Type: 'UI.DataField',
                Value: auditRequired
            },
            {
                $Type: 'UI.DataField',
                Value: auditComments
            }
        ]
    },
    UI.Facets                        : [
        {
            $Type : 'UI.CollectionFacet',
            ID    : 'HeaderInfoFacet',
            Label : 'Información General',
            Facets: [
                {
                    $Type : 'UI.ReferenceFacet',
                    Target: '@UI.FieldGroup#GeneralInformation',
                    Label : 'Datos del Reporte'
                },
                {
                    $Type : 'UI.ReferenceFacet',
                    Target: '@UI.FieldGroup#TripInfo',
                    Label : 'Datos del viaje',
                }
            ]
        },
        {
            $Type : 'UI.ReferenceFacet',
            Target: '@UI.FieldGroup#AccountingInfo',
            Label : 'Imputación contable',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Target: '@UI.FieldGroup#ApprovalDetails',
            Label : 'Estado de Aprobación'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Target: '@UI.FieldGroup#PaymentDetails',
            Label : 'Detalles de Pago'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Cumplimiento y Auditoría',
            Target: '@UI.FieldGroup#ComplianceInfo'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Ítems de Gasto',
            Target: 'items/@UI.LineItem'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Documentos adjuntos',
            Target: 'attachments/@UI.LineItem',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Historial de aprobaciones',
            Target: 'logs/@UI.LineItem'
        }
    ]
);
