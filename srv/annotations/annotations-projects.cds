using {HumanResources as servie} from '../service';

annotate servie.VH_Projects with {
    code @title: 'Projects' @Common : { 
        Text : name,
        TextArrangement : #TextOnly
     };
};
