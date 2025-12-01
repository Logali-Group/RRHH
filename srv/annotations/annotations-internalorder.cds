using {HumanResources as servie} from '../service';

annotate servie.VH_InternalOrder with {
    code @title: 'Internal Order' @Common : { 
        Text : name,
        TextArrangement : #TextOnly
     };
};
