using {HumanResources as rrhh} from '../service';

annotate rrhh.Employees with {
    ID              @title: 'Employees'  @Common: {
        Text           : firstName,
        TextArrangement: #TextOnly
    };
    employeeNumber  @title: 'ID de Empleado';
    firstName       @title: 'Nombre';
    lastName        @title: 'Apellido';
    fullName        @title: 'Nombre Completo';
    birthDate       @title: 'Fecha de Nacimiento';
    email           @title: 'Correo Electrónico';
    phone           @title: 'Teléfono de Contacto';
    photo           @title: 'Fotografía';
    photoUrl        @title: 'URL de la Foto';
    street          @title: 'Calle y Número';
    city            @title: 'Ciudad';
    postalCode      @title: 'Código Postal';
    country         @title: 'País';
    department      @title: 'Departamento';
    empPosition     @title: 'Cargo / Posición';
    manager         @title: 'Jefe Directo';
    hireDate        @title: 'Fecha de Contratación';
    contractType    @title: 'Tipo de Contrato';
    workSchedule    @title: 'Jornada Laboral';
    salaryLevel     @title: 'Nivel Salarial';
    costCenter      @title: 'Centro de Coste';
    companyCode     @title: 'Sociedad (Company Code)';
    status          @title: 'Estado del Empleado';
    totalLeaveDays  @title: 'Total Días Asignados';
    usedLeaveDays   @title: 'Días Disfrutados';
    carriedOverDays @title: 'Días Acumulados (Año Anterior)';
    createdAt       @title: 'Fecha de Creación';
    createdBy       @title: 'Creado Por';
    modifiedAt      @title: 'Última Modificación';
    modifiedBy      @title: 'Modificado Por';
};

annotate rrhh.Employees with @odata.draft.enabled;


annotate rrhh.Employees @(
    UI.SelectionFields         : [
        employeeNumbe,
        companyCode,
        department,
        manager_ID,
        status_code
    ],
    UI.HeaderInfo              : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : 'Employee',
        TypeNamePlural: 'Employees',
        Title         : {
            $Type: 'UI.DataField',
            Value: fullName
        },
        Description   : {
            $Type: 'UI.DataField',
            Value: employeeNumber
        }
    },
    UI.LineItem                : [
        {
            $Type: 'UI.DataField',
            Value: employeeNumber,
        },
        {
            $Type: 'UI.DataField',
            Value: fullName
        },
        {
            $Type: 'UI.DataField',
            Value: empPosition,
        },
        {
            $Type: 'UI.DataField',
            Value: hireDate
        }
    ],
    UI.FieldGroup #PersonalData: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: firstName,
                Label: 'Nombre'
            },
            {
                $Type: 'UI.DataField',
                Value: lastName,
                Label: 'Apellido'
            },
            {
                $Type: 'UI.DataField',
                Value: birthDate,
                Label: 'Fecha de Nacimiento'
            },
            {
                $Type: 'UI.DataField',
                Value: employeeNumber,
                Label: 'ID Empleado'
            }
        ]
    },
    UI.FieldGroup #ContactData : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: email,
                Label: 'Correo Electrónico'
            },
            {
                $Type: 'UI.DataField',
                Value: phone,
                Label: 'Teléfono'
            }
        ]
    },
    UI.FieldGroup #JobData     : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: department,
                Label: 'Departamento'
            },
            {
                $Type: 'UI.DataField',
                Value: empPosition,
                Label: 'Cargo'
            },
            {
                $Type: 'UI.DataField',
                Value: manager_ID,
                Label: 'Jefe Directo'
            },
            {
                $Type: 'UI.DataField',
                Value: companyCode,
                Label: 'Sociedad'
            },
            {
                $Type: 'UI.DataField',
                Value: costCenter,
                Label: 'Centro de Coste'
            },
            {
                $Type: 'UI.DataField',
                Value: hireDate,
                Label: 'Fecha de Contratación'
            },
            {
                $Type: 'UI.DataField',
                Value: contractType,
                Label: 'Tipo de Contrato'
            },
            {
                $Type: 'UI.DataField',
                Value: status_code,
                Label: 'Estado'
            }
        ]
    },
    UI.FieldGroup #AddressData : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: street,
                Label: 'Calle'
            },
            {
                $Type: 'UI.DataField',
                Value: city,
                Label: 'Ciudad'
            },
            {
                $Type: 'UI.DataField',
                Value: postalCode,
                Label: 'Código Postal'
            },
            {
                $Type: 'UI.DataField',
                Value: country_code,
                Label: 'País'
            }
        ]
    },
    UI.FieldGroup #LeaveStats  : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type      : 'UI.DataField',
                Value      : totalLeaveDays,
                Label      : 'Total Días (Año)',
                Criticality: #Positive 
            },
            {
                $Type      : 'UI.DataField',
                Value      : usedLeaveDays,
                Label      : 'Días Disfrutados',
                Criticality: #Information 
            },
            {
                $Type      : 'UI.DataField',
                Value      : carriedOverDays,
                Label      : 'Días Pendientes',
                Criticality: #Critical
            }
        ]
    },
    UI.Facets                  : [
        {
            $Type : 'UI.CollectionFacet',
            ID    : 'GeneralInfoFacet',
            Label : 'Información General',
            Facets: [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Datos Personales',
                    Target: '@UI.FieldGroup#PersonalData'
                },
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Contacto',
                    Target: '@UI.FieldGroup#ContactData'
                }
            ]
        },
        {
            $Type : 'UI.CollectionFacet',
            ID    : 'EmploymentFacet',
            Label : 'Detalles del Empleo',
            Facets: [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Posición y Organización',
                    Target: '@UI.FieldGroup#JobData'
                },
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Dirección',
                    Target: '@UI.FieldGroup#AddressData'
                }
            ]
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Balances de Vacaciones',
            Target: '@UI.FieldGroup#LeaveStats'
        }
    ]
);
