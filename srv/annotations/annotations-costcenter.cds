using {HumanResources as servie} from '../service';

annotate servie.VH_CostCenters with {
    code @title: 'Cost Centers' @Common : { 
        Text : name,
        TextArrangement : #TextOnly
     };
};
