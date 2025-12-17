const cds = require('@sap/cds');
const moment = require("moment");

module.exports = class HumanResources extends cds.ApplicationService {

   async init () {

        const {Employees,ExpenseRequests, ExpenseLogs, LeaveRequests, LeaveLogs, VH_LeaveType} = this.entities;

        this.on('submit', async (req)=> {
            const id = req.params[0].ID;
            const result = await SELECT.one.from(ExpenseRequests).where({ID: id});
            const employee = await SELECT.one.from(Employees).where({ID: result.employee_ID});
            let fullName = employee.fullName;
            let data = [cds.utils.uuid(),result.employee_ID,fullName,result.totalAmount, result.currency_code, 'OnHold', id];
            await INSERT.into(ExpenseLogs).columns('ID','employeeID','employeeFullName','requestedAmount','currency_code','action_code','request_ID').rows(data);
            await UPDATE.entity(ExpenseRequests).set({status_code: 'S',submissionDate: moment().format("YYYY-MM-DD")}).where({ID: id});
        });

        this.on('send', async (req)=> {

            const id = req.params[0].ID;
            const result = await SELECT.one.from(LeaveRequests).where({ID: id});
            const employee = await SELECT.one.from(Employees).where({ID: result.employee_ID});
            const leaveType = await SELECT.one.from(VH_LeaveType).where({code: result.leaveType_code});
            let fullName = employee.fullName;
            let data = [cds.utils.uuid(),result.employee_ID,fullName, result.leaveType_code,leaveType.name,employee.empPosition,employee.email,result.startDate,result.endDate,result.totalDays,result.startTime,result.endTime,result.halfDayIndicator,result.reason,'OnHold', id];
            await INSERT.into(LeaveLogs).columns('ID','employeeID','employeeFullName','leaveType_code','leaveTypeName','ocupation','email','startDate','endDate','totalDays','startTime','endTime','halfDayIndicator','reason','action_code','leaveRequest_ID').rows(data);
            await UPDATE.entity(LeaveRequests).set({status_code: 'S',submissionDate: moment().format("YYYY-MM-DD")}).where({ID: id});

            const payload = {
                "definitionId": "us10.tu.org.id.01",
                "context": {
                    "employeeID": req.user.id,
                    "employeeFullName": fullName,
                    "leaveType": leaveType.name,
                    "ocupation": employee.empPosition,
                    "startDate": result.startDate,
                    "endDate": result.endDate,
                    "startTime": result.startTime,
                    "endTime": result.endTime,
                    "Reason": result.reason
                }
            };

            console.log(payload);

            try {
                console.log("Iniciando Workflow...");
                const workflow = await cds.connect.to("Workflow.API.for.Cloud.Foundry");
                console.log(workflow);
                const responseData = await workflow.tx(req).post('/workflow-instances', payload);
                console.log("Workflow iniciado:", responseData);
            } catch (error) {
                console.error("Error iniciando Workflow:", error.message);
            }

        });

        this.before(['UPDATE'], LeaveRequests.drafts, async (req) => {
                const data = req.data;
                let id = data.ID;

                if (req.event === 'NEW') {
                    data.employee_ID = req.user.id; 
                    data.status_code = 'D'; 
                }

                const result = await SELECT.one.from(LeaveRequests.drafts).where({ID: id});

                if ((data.startDate??result.startDate) && (data.endDate?? result.endDate)) {
                    if (new Date((data.endDate?? result.endDate)) < new Date((data.startDate??result.startDate))) {
                        return req.error(400, "La fecha 'Hasta' no puede ser anterior a la fecha 'Desde'.");
                    }
                }

                if (data.startDate && data.endDate) {
                    let calculatedDays = 0;

                    if (data.halfDayIndicator) {

                        const start = new Date(data.startDate);
                        const dayOfWeek = start.getDay();

                        if (dayOfWeek !== 0 && dayOfWeek !== 6) {
                            calculatedDays = 0.5;
                        } else {
                            calculatedDays = 0;
                        }

                    } else {
                        calculatedDays = calculateWorkingDays(data.startDate, data.endDate);
                    }

                    data.totalDays = calculatedDays.toFixed(2);
                }
            });

        return super.init();
    }

    calculateWorkingDays(startStr, endStr) {
        if (!startStr || !endStr) return 0;
        const startDate = new Date(startStr);
        const endDate = new Date(endStr);
        let count = 0;
        let curDate = startDate;

        while (curDate <= endDate) {
            const dayOfWeek = curDate.getDay();
            if (dayOfWeek !== 0 && dayOfWeek !== 6) {
                count++;
            }
            curDate.setDate(curDate.getDate() + 1);
        }
        return count;
    }
}