using {HumanResources as servie} from '../service';

annotate servie.VH_GLAccounts with {
    code @title: 'GL Accounts' @Common : { 
        Text : name,
        TextArrangement : #TextOnly
     };
};
