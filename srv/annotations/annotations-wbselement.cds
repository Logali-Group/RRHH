using {HumanResources as servie} from '../service';

annotate servie.VH_WBSElement with {
    code @title: 'WBS Elments' @Common : { 
        Text : name,
        TextArrangement : #TextOnly
     };
};
