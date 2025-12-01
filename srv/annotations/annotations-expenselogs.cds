using {HumanResources as rrhh} from '../service';

annotate rrhh.ExpenseLogs with {
    ID               @UI.Hidden;
    approver         @title: 'ID Aprobador';
    approverName     @title: 'Nombre Aprobador';
    approvalLevel    @title: 'Nivel de Aprobación';
    approvalSequence @title: 'Secuencia';
    action           @title: 'Acción Tomada';
    actionDate       @title: 'Fecha de Acción';
    actionTime       @title: 'Hora';
    comments         @title: 'Comentarios'        @UI.MultiLineText;
    rejectionReason  @title: 'Motivo de Rechazo'  @UI.MultiLineText;
    conditions       @title: 'Condiciones Aprobación';
    requestedAmount  @title: 'Monto Solicitado (Snapshot)' @Measures.ISOCurrency : currency_code ;
    approvedAmount   @title: 'Monto Aprobado (Snapshot)' @Measures.ISOCurrency : currency_code;
    currency         @title: 'Moneda' @Common.IsCurrency @Common.FieldControl : #ReadOnly;
};

annotate rrhh.ExpenseLogs with @(
    Capabilities.DeleteRestrictions: {
        $Type : 'Capabilities.DeleteRestrictionsType',
        Deletable: false
    },
    Capabilities.UpdateRestrictions: {
        $Type : 'Capabilities.UpdateRestrictionsType',
        Upsertable : false
    },
    UI.HeaderInfo            : {
        TypeName      : 'Log de Aprobación',
        TypeNamePlural: 'Historial de Aprobaciones',
        Title         : {Value: action},
        Description   : {Value: approverName},
        TypeImageUrl  : 'sap-icon://action'
    },
    UI.LineItem              : [
        {
            $Type            : 'UI.DataField',
            Value            : action_code,
            Label            : 'Acción',
            ![@UI.Importance]: #High,
            Criticality : action.criticality
        },
        {
            $Type: 'UI.DataField',
            Value: approverName,
            Label: 'Aprobador'
        },
        {
            $Type: 'UI.DataField',
            Value: actionDate,
            Label: 'Fecha'
        },
        {
            $Type: 'UI.DataField',
            Value: comments,
            Label: 'Comentario'
        },
        {
            $Type : 'UI.DataField',
            Value : requestedAmount,
            Label : 'Monto Solicitado',
        },
        {
            $Type: 'UI.DataField',
            Value: approvedAmount,
            Label: 'Monto Aprobado'
        }
    ],
    UI.FieldGroup #General   : {Data: [
        {Value: action},
        {Value: approverId},
        {Value: approverName},
        {Value: approvalLevel},
        {Value: comments},
        {Value: rejectionReason},
        {Value: conditions}
    ]},
    UI.FieldGroup #Financials: {Data: [
        {Value: requestedAmount},
        {Value: approvedAmount},
        {Value: currency_code}
    ]},
    UI.Facets                : [
        {
            $Type : 'UI.CollectionFacet',
            ID    : 'GeneralLogInfo',
            Label : 'Detalles de la Decisión',
            Facets: [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Información General',
                    Target: '@UI.FieldGroup#General'
                },
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Snapshot Financiero',
                    Target: '@UI.FieldGroup#Financials'
                }
            ]
        },
        {
            $Type : 'UI.CollectionFacet',
            ID    : 'AuditInfo',
            Label : 'Auditoría y Delegación',
            Facets: [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Datos Técnicos',
                    Target: '@UI.FieldGroup#Technical'
                }
            ]
        }
    ]
);
