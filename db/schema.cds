namespace com.logaligroup.rh;

using {
    cuid,
    managed,
    sap.common.CodeList,
    sap.common.Currencies,
    sap.common.Countries
} from '@sap/cds/common';

entity Employees : cuid, managed {
    firstName       : String(40);
    lastName        : String(40);
    fullName        : String = firstName || ' ' || lastName;
    email           : String;
    phone           : String;
    department      : String;
    empPosition     : String;
    manager         : Association to Employees;
    hireDate        : Date;
    birthDate       : Date;
    street          : String;
    city            : String;
    postalCode      : String;
    country         : Association to Countries;
    employeeNumber  : String(20);
    contractType    : String;
    workSchedule    : String;
    salaryLevel     : String;
    costCenter      : String;
    companyCode     : String;
    totalLeaveDays  : Decimal(5, 2);
    usedLeaveDays   : Decimal(5, 2);
    carriedOverDays : Decimal(5, 2);
    status          : Association to Statuses; 
    @Core.MediaType: 'image/png'
    photo           : LargeBinary;
    photoUrl        : String;
}


entity ExpenseRequests : cuid, managed {
    employee          : Association to Employees;
    expenseReportName : String(80);
    expenseDate       : Date;
    tripPurpose       : String;
    tripStartDate     : Date;
    tripEndDate       : Date;
    destination       : String;
    costCenter        : Association to CostCenters;
    project           : Association to Projects;
    wbsElement        : Association to WBS_Elements;
    internalOrder     : Association to InternalOrders;
    glAccount         : Association to GLAccounts;
    totalAmount       : Decimal(15, 2);
    currency          : Association to Currencies;
    status            : Association to RequestStatuses default 'D';
    submissionDate    : Date;
    approver          : Association to Employees;
    approvalDate      : Date;
    approvalComments  : String;
    paymentStatus     : Association to PaymentStatuses;
    paymentDate       : Date;
    paymentMethod     : Association to PaymentStatuses;
    paymentReference  : String;
    bankAccount       : String;
    receiptsAttached  : Boolean default false;
    policyCompliant   : Boolean default true;
    auditRequired     : Boolean default false;
    auditComments     : LargeString;
    items             : Composition of many ExpenseItems
                            on items.request = $self;
    attachments       : Composition of many ExpenseAttachments
                            on attachments.request = $self;
    logs              : Association to many ExpenseLogs
                            on logs.request = $self;
}

entity ExpenseItems : cuid, managed {
    request         : Association to ExpenseRequests;
    expenseType     : Association to ExpenseTypes;
    expenseDate     : Date;
    description     : String;
    amount          : Decimal(15, 2);
    currency        : Association to Currencies;
    amountLocal     : Decimal(15, 2);
    currencyLocal   : Association to Currencies;
    exchangeRate    : Decimal(9, 5);
    receiptNumber   : String;
    receiptDate     : Date;
    vendorName      : String;
    vendorTaxId     : String;
    taxAmount       : Decimal(15, 2);
    tax             : Association to TaxCodes;
    taxRecoverable  : Boolean;
    city            : String;
    country         : Association to Countries;
    businessPurpose : String;
    attendees       : String; 
    billable        : Boolean;
    client          : Association to Clients;
}

aspect AttachmentInfo : managed {
    fileContent : LargeBinary  @Core.MediaType: mimeType  @Core.ContentDisposition.Filename: fileName;
    mimeType    : String(100)  @Core.IsMediaType: true;
    fileName    : String;
    description : String;
    category    : Association to AttachmentCategories;
}

entity AttachmentCategories : CodeList {
    key code : String(20);
}

aspect ApprovalLogInfo : managed {
    employeeID       : UUID;
    employeeFullName : String;
    approver         : Association to Employees;
    approverName     : String;
    approvalLevel    : Integer;
    approvalSequence : Integer;
    action           : Association to ApprovalAction;
    actionDate       : Date;
    actionTime       : Time;
    comments         : String;
    rejectionReason  : String;
    conditions       : String;
    requestedAmount  : Decimal(15, 2);
    approvedAmount   : Decimal(15, 2);
    currency         : Association to Currencies default 'USD';
}

entity ApprovalAction : CodeList {
    key code        : String(20);
        criticality : Int16;
}


entity ExpenseLogs : ApprovalLogInfo, cuid {
    request : Association to ExpenseRequests;
}

entity ExpenseAttachments : AttachmentInfo, cuid {
    request : Association to ExpenseRequests;
    itemId  : String;
}

entity LeaveRequests : cuid, managed {
    employee          : Association to Employees;
    leaveType         : Association to LeaveTypes;
    startDate         : Date;
    endDate           : Date;
    totalDays         : Decimal(5, 2);
    startTime         : Time;
    endTime           : Time;
    halfDayIndicator  : Boolean;
    reason            : String;
    comments          : String;
    emergencyContact  : String;
    coveringPerson    : String;
    status            : Association to RequestStatuses;
    submissionDate    : Date;
    approverId        : String;
    approvalDate      : Date;
    approvalComments  : String;
    approvalLevel     : Integer;
    externalRefNumber : String;
    payrollProcessed  : Boolean default false;
    calendarUpdated   : Boolean default false;
    logs              : Association to many LeaveLogs
                            on logs.leaveRequest = $self;
    attachments       : Composition of many LeaveAttachments
                            on attachments.request = $self;
}

entity LeaveLogs : cuid, managed {
    leaveType        : Association to LeaveTypes;
    leaveTypeName    : String;
    ocupation: String;
    email: String;
    startDate        : Date;
    endDate          : Date;
    totalDays        : Decimal(5, 2);
    startTime        : Time;
    endTime          : Time;
    halfDayIndicator : Boolean;
    reason           : String;
    employeeID       : UUID;
    employeeFullName : String;
    approver         : UUID;
    approverName     : String;
    approvalLevel    : Integer;
    approvalSequence : Integer;
    action           : Association to ApprovalAction;
    actionDate       : Date;
    actionTime       : Time;
    comments         : String;
    rejectionReason  : String;
    conditions       : String;
    leaveRequest     : Association to LeaveRequests;
}

entity LeaveAttachments : AttachmentInfo, cuid {
    request : Association to LeaveRequests;
}

/**
 * Value Helps -
 */

entity CostCenters : CodeList {
    key code       : String(10);
        department : String(50);
}

entity Projects : CodeList {
    key code     : String(20);
        customer : String(50);
}

entity WBS_Elements : CodeList {
    key code        : String(24);
        description : String(100);
}

entity InternalOrders : CodeList {
    key code        : String(12);
        description : String(100);
}

entity GLAccounts : CodeList {
    key code        : String(10);
        description : String(100);
}

entity PaymentStatuses : CodeList {
    key code : String(20);
}

entity PaymentMethods : CodeList {
    key code : String(20);
}

entity RequestStatuses : CodeList {
    key code        : String enum {
            D = 'Draft';
            S = 'Submitted';
            A = 'Approved';
            R = 'Rejected';
            C = 'Cancelled';
        };
        criticality : Int16
}

entity ExpenseTypes : CodeList {
    key code     : String(20);
        category : String(20);
}

entity TaxCodes : CodeList {
    key code : String(5);
        rate : Decimal(5, 2);
}

entity Clients : CodeList {
    key code : String(10);
}

entity Statuses : CodeList {
    key code        : String enum {
            A = 'Active';
            I = 'Inactive';
            W = 'Withdrawn';
        };
        criticality : Int16
}

entity LeaveTypes : CodeList {
    key code : String enum {
            V = 'Vacation';
            S = 'Sick';
            M = 'Maternity';
            U = 'Unpaid';
        }
}
