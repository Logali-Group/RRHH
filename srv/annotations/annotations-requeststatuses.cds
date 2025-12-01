using {HumanResources as servie} from '../service';

annotate servie.RequestStatuses with {
    code @title: 'Status' @Common : { 
        Text : name,
        TextArrangement : #TextFirst,
     };
};
