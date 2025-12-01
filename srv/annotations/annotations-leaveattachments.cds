using com.logaligroup.rh as rh from '../../db/schema';

annotate rh.LeaveAttachments with {
    ID                @UI.Hidden;
    fileName          @title: 'Nombre del Archivo';
    mimeType          @title: 'Tipo MIME';
    category          @title: 'Categoría';
    description       @title: 'Descripción';
};

annotate rh.LeaveAttachments with @(
    UI.HeaderInfo : {
        TypeName       : 'Adjunto',
        TypeNamePlural : 'Documentos Adjuntos',
        Title          : {
            Value : fileName 
        },
        Description    : { 
            Value : category 
        },
        TypeImageUrl   : 'sap-icon://attachment'
    },
    UI.LineItem : [
        { 
            $Type : 'UI.DataField', 
            Value : fileName, 
            Label: 'Archivo', 
            ![@UI.Importance] : #High 
        },
        { 
            $Type : 'UI.DataField', 
            Value : category, 
            Label: 'Categoría' 
        },
        { 
            $Type : 'UI.DataField', 
            Value : description, 
            Label: 'Descripción' 
        },
        { 
            $Type : 'UI.DataField', 
            Value : createdBy, 
            Label: 'Subido Por' 
        },
        { 
            $Type : 'UI.DataField', 
            Value : createdAt, 
            Label: 'Fecha' 
        },
        { 
            $Type : 'UI.DataField', 
            Value : verified, 
            Label: 'Verificado' 
        }
    ],
    UI.Facets : [
        {
            $Type : 'UI.CollectionFacet',
            ID    : 'FileInfoFacet',
            Label : 'Información del Archivo',
            Facets : [
                { 
                    $Type : 'UI.ReferenceFacet', 
                    Label : 'Metadatos Básicos', 
                    Target : '@UI.FieldGroup#FileMeta' 
                },
                { 
                    $Type : 'UI.ReferenceFacet', 
                    Label : 'Almacenamiento', 
                    Target : '@UI.FieldGroup#Storage' 
                }
            ]
        },
        {
            $Type : 'UI.CollectionFacet',
            ID    : 'SecurityFacet',
            Label : 'Procesamiento y Seguridad',
            Facets : [
                { 
                    $Type : 'UI.ReferenceFacet', 
                    Label : 'Seguridad y Verificación', 
                    Target : '@UI.FieldGroup#Security' 
                    },
                { 
                    $Type : 'UI.ReferenceFacet', 
                    Label : 'Ciclo de Vida', 
                    Target : '@UI.FieldGroup#Lifecycle' 
                }
            ]
        },
        {
             $Type : 'UI.ReferenceFacet',
             Label : 'Datos Extraídos (OCR)',
             Target : '@UI.FieldGroup#OCRData'
        }
    ],
    UI.FieldGroup #FileMeta : {
        Data : [
            { 
                Value : fileName 
            },
            { 
                Value : mimeType 
            },
            { 
                Value : fileSize 
            },
            { 
                Value : category 
            },
            { 
                Value : description 
            }
        ]
    },
);