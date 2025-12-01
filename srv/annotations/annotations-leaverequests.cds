using com.logaligroup.rh as rh from '../../db/schema';

using from './annotations-leavelogs';
using from './annotations-leaveattachments';

annotate rh.LeaveRequests with @odata.draft.enabled;

annotate rh.LeaveRequests with {
    employee           @title: 'Empleado';
    leaveType          @title: 'Tipo de Ausencia';
    startDate          @title: 'Desde';
    endDate            @title: 'Hasta';
    totalDays          @title: 'Total Días';
    startTime          @title: 'Hora Inicio';
    endTime            @title: 'Hora Fin';
    halfDayIndicator   @title: 'Medio Día';
    reason             @title: 'Motivo';
    comments           @title: 'Comentarios'             @UI.MultiLineText;
    emergencyContact   @title: 'Contacto Emergencia';
    coveringPerson     @title: 'Reemplazo / Backup';
    status             @title: 'Estado Solicitud'        @Common.FieldControl: #ReadOnly;
    submissionDate     @title: 'Fecha Envío'             @Common.FieldControl: #ReadOnly;
    approverId         @title: 'Aprobador'               @Common.FieldControl: #ReadOnly;
    approvalDate       @title: 'Fecha Aprobación'        @Common.FieldControl: #ReadOnly;
    approvalComments   @title: 'Nota Aprobador'          @Common.FieldControl: #ReadOnly;
    approvalLevel      @title: 'Nivel Aprobación'        @Common.FieldControl: #ReadOnly;
    externalRefNumber  @title: 'Ref. Nómina'             @Common.FieldControl: #ReadOnly;
    payrollProcessed   @title: 'Procesado en Nómina'     @Common.FieldControl: #ReadOnly;
    calendarUpdated    @title: 'Calendario Actualizado'  @Common.FieldControl: #ReadOnly;
};

annotate rh.LeaveRequests with {
    leaveType @Common: {
        Text : leaveType.name,
        TextArrangement : #TextOnly
    };
    employee @Common: {
        ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Employees',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : employee_ID,
                    ValueListProperty : 'ID'
                }
            ]
        }
    };
    status @Common: {
        Text : status.name,
        TextArrangement : #TextOnly
    }
}

annotate rh.LeaveRequests with @(
    Common.SideEffects: {
        $Type : 'Common.SideEffectsType',
        SourceProperties : [
            startDate,
            endDate,
            startTime,
            endTime,
            halfDayIndicator
        ],
        TargetProperties : [
            'totalDays',
        ],
    },
    UI.HeaderInfo                : {
        TypeName      : 'Solicitud de Ausencia',
        TypeNamePlural: 'Solicitudes de Ausencia',
        Title         : {
            Value: leaveType.name
        },
        Description   : {
            Value: employee.fullName
        },
        TypeImageUrl  : 'sap-icon://date-time'
    },
    UI.SelectionFields           : [
        status_code,
        employee_ID,
        leaveType_code,
        startDate,
        payrollProcessed
    ],
    UI.LineItem                  : [
        {
            $Type            : 'UI.DataField',
            Value            : employee.fullName,
            Label            : 'Empleado',
            ![@UI.Importance]: #High
        },
        {
            $Type: 'UI.DataField',
            Value: leaveType_code,
            Label: 'Tipo'
        },
        {
            $Type: 'UI.DataField',
            Value: startDate,
            Label: 'Desde'
        },
        {
            $Type: 'UI.DataField',
            Value: endDate,
            Label: 'Hasta'
        },
        {
            $Type: 'UI.DataField',
            Value: totalDays,
            Label: 'Días'
        },
        {
            $Type      : 'UI.DataField',
            Value      : status_code,
            Criticality: status.criticality,
            Label      : 'Estado'
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'HumanResources.send',
            Label : 'Submit',
            Inline : true
        },
    ],
    UI.FieldGroup #Information: {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : employee_ID
            },
            {
                $Type : 'UI.DataField',
                Value : leaveType_code,
            },
        ],
    },  
    UI.FieldGroup #Dates         : {
        Data: [
            {
                $Type : 'UI.DataField',
                Value: startDate
            },
            {
                $Type : 'UI.DataField',
                Value: endDate
            },
            {
                $Type : 'UI.DataField',
                Value: startTime
            },
            {
                $Type : 'UI.DataField',
                Value: endTime
            },
            {
                $Type : 'UI.DataField',
                Value: totalDays
            },
            {
                $Type : 'UI.DataField',
                Value: halfDayIndicator
            }
        ]
    },
    UI.FieldGroup #Justification : {
        Data: [
            {
                Value: reason
            },
            {
                Value: comments
            },
            {
                Value: emergencyContact
            },
            {
                Value: coveringPerson
            }
        ]
    },
    UI.FieldGroup #ApprovalStatus: {
        Data: [
            {
                Value      : status_code,
                Criticality: status.criticality
            },
            {
                Value: approverId
            },
            {
                Value: approvalDate
            },
            {
                Value: approvalComments
            }
        ]  
    },
    UI.FieldGroup #HRProcess     : {
    Data: [
        {
            Value: externalRefNumber
        },
        {
            Value: payrollProcessed
        },
        {
            Value: calendarUpdated
        }
    ]},
    UI.Facets                    : [
        {
            $Type : 'UI.CollectionFacet',
            ID    : 'GeneralInfoFacet',
            Label : 'Detalles de la Solicitud',
            Facets: [
                {
                    $Type : 'UI.ReferenceFacet',
                    Target : '@UI.FieldGroup#Information',
                    Label : 'Empleado'
                },
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Fechas y Tiempos',
                    Target: '@UI.FieldGroup#Dates'
                },
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Justificación',
                    Target: '@UI.FieldGroup#Justification'
                }
            ]
        },
        {
            $Type : 'UI.CollectionFacet',
            ID    : 'AdminInfoFacet',
            Label : 'Administración y Nómina',
            Facets: [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Estado Aprobación',
                    Target: '@UI.FieldGroup#ApprovalStatus'
                },
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Procesamiento HR',
                    Target: '@UI.FieldGroup#HRProcess'
                }
            ]
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Documentos Adjuntos',
            Target: 'attachments/@UI.LineItem'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Historial de Aprobaciones',
            Target: 'logs/@UI.LineItem'
        }
    ]
);
