using {HumanResources as servie} from '../service';

annotate servie.VH_LeaveType with {
    code @title: 'Leave Types' @Common : { 
        Text : name,
        TextArrangement : #TextOnly
     };
};
