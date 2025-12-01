using {com.logaligroup.rh as entitites} from '../db/schema';

service HumanResources {

    entity Employees          as projection on entitites.Employees
                                 order by
                                     employeeNumber;

    entity ExpenseRequests    as projection on entitites.ExpenseRequests actions {
        @Common: {
            SideEffects  : {
                $Type : 'Common.SideEffectsType',
                TargetProperties : [
                    'in/status_code',
                    'in/submissionDate'
                ]
            }
        }
        action submit( in : $self) returns {};
    };
    entity ExpenseItems       as projection on entitites.ExpenseItems;
    entity ExpenseLogs        as projection on entitites.ExpenseLogs;
    entity ExpenseAttachments as projection on entitites.ExpenseAttachments;
    entity LeaveRequests      as projection on entitites.LeaveRequests actions {
        @Common: {
            SideEffects  : {
                $Type : 'Common.SideEffectsType',
                TargetProperties : [
                    'in2/status_code',
                    'in2/submissionDate'
                ]
            }
        }
        action send(in2 : $self) returns {};
    };
    entity LeaveAttachments   as projection on entitites.LeaveAttachments;
    entity LeaveLogs          as projection on entitites.LeaveLogs;

    /** Value Helps */
    @readonly
    entity VH_CostCenters     as projection on entitites.CostCenters;

    @readonly
    entity VH_Projects        as projection on entitites.Projects;

    @readonly
    entity VH_WBSElement      as projection on entitites.WBS_Elements;

    @readonly
    entity VH_InternalOrder   as projection on entitites.InternalOrders;

    @readonly
    entity VH_GLAccounts      as projection on entitites.GLAccounts;

    @readonly
    entity VH_LeaveType as projection on entitites.LeaveTypes;

}
