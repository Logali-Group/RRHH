using com.logaligroup.rh as rh from '../../db/schema';

annotate rh.LeaveLogs with {
    ID               @UI.Hidden;
    action           @title: 'Acción Tomada';
    approver         @title: 'ID Aprobador';
    approverName     @title: 'Nombre Aprobador';
    approvalLevel    @title: 'Nivel de Aprobación';
    approvalSequence @title: 'Secuencia';
    actionDate       @title: 'Fecha de Acción';
    actionTime       @title: 'Hora';
    comments         @title: 'Comentarios'              @UI.MultiLineText;
    rejectionReason  @title: 'Motivo de Rechazo'        @UI.MultiLineText;
    conditions       @title: 'Condiciones Aprobación'   @UI.MultiLineText;
};

annotate rh.LeaveLogs with {
    approver @Common: {
        ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Employees',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : approver,
                    ValueListProperty : 'ID'
                }
            ]
        }
    }
}

annotate rh.LeaveLogs with @(
    UI.HeaderInfo            : {
        TypeName      : 'Log de Aprobación',
        TypeNamePlural: 'Historial de Aprobaciones',
        Title         : {
            Value: action
        },
        Description   : {
            Value: approverName
        },
        TypeImageUrl  : 'sap-icon://action'
    },
    UI.LineItem              : [
        {
            $Type            : 'UI.DataField',
            Value            : action,
            Label            : 'Acción',
            ![@UI.Importance]: #High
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
            Value: actionTime,
            Label: 'Hora'
        },
        {
            $Type: 'UI.DataField',
            Value: comments,
            Label: 'Comentario'
        }
    ],
    UI.FieldGroup #General   : {Data: [
        {
            Value: action
            
        }
        ,
        {
            Value: approverName
        },
        {
            Value: approverId
        },
        {
            Value: approvalLevel
        },
        {
            Value: approvalSequence
        },
        {
            Value: actionDate
        },
        {
            Value: actionTime
        }
    ]},
    UI.FieldGroup #Conditions: {Data: [
        {
            Value: comments
        },
        {
            Value: rejectionReason
        },
        {
            Value: conditions
        }
    ]},
    UI.Facets                : [
        {
            $Type : 'UI.CollectionFacet',
            ID    : 'DecisionInfo',
            Label : 'Detalles de la Decisión',
            Facets: [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Información General',
                    Target: '@UI.FieldGroup#General'
                },
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Condiciones y Rechazo',
                    Target: '@UI.FieldGroup#Conditions'
                }
            ]
        }
    ]
);
