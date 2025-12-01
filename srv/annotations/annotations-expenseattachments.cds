using {HumanResources as rrhh} from '../service';

annotate rrhh.ExpenseAttachments with {
    ID           @UI.Hidden;
    fileContent  @title: 'Attachment';
    fileName     @title: 'File Name';
    category     @title: 'Category';
    description  @title: 'Description'  @UI.MultiLineText;
};

annotate rrhh.ExpenseAttachments with @(
    UI.HeaderInfo          : {
        TypeName      : 'Documento Adjunto',
        TypeNamePlural: 'Documentos Adjuntos',
        Title         : {
            Value: fileName
        },
        Description   : {
            Value: category.name
        },
        TypeImageUrl  : 'sap-icon://attachment'
    },
    UI.LineItem            : [
        {
            $Type: 'UI.DataField',
            Value: category
        },
        {
            $Type: 'UI.DataField',
            Value: fileContent
        },
        {
            $Type: 'UI.DataField',
            Value: createdAt
        },
        {
            $Type: 'UI.DataField',
            Value: createdBy
        },
    ],
    UI.FieldGroup #MainInfo: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: category_code
            },
            {
                $Type: 'UI.DataField',
                Value: fileContent
            },
            {
                $Type: 'UI.DataField',
                Value: description
            }
        ]
    },
    UI.Facets              : [
        {
            $Type : 'UI.CollectionFacet',
            ID    : 'GeneralInfo',
            Label : 'Detalles del Archivo',
            Facets: [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Metadatos',
                    Target: '@UI.FieldGroup#MainInfo'
                }
            ]
        }
    ]
);
