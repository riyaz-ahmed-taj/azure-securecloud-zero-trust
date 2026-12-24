# Azure Budget and Cost Alerts

## 1. Objective

Document how to configure Azure Cost Management budgets and spending alerts to monitor subscription expenditure and help prevent unexpected Azure charges.

**Project status:** Documented – Not Implemented

No budget or spending alert configuration was created as part of this documentation exercise.

## 2. Recommended Configuration

| Setting | Recommended value |
|---|---|
| Budget name | `SecureCloud-Monthly-Budget` |
| Scope | Azure subscription – Azure Projects |
| Reset period | Monthly |
| Budget amount | Set according to the remaining credit and planned monthly usage |
| Actual cost alert 1 | 50% |
| Actual cost alert 2 | 75% |
| Actual cost alert 3 | 90% |
| Actual cost alert 4 | 100% |
| Forecasted cost alert | 90% |
| Notification recipient | Project owner's verified email address |

**Important:** These are recommended monitoring thresholds, not confirmed account limits. Choose a budget amount based on the current subscription credit, billing currency, expected usage, and any other applicable charges.

A budget alert is a notification mechanism. It does not automatically stop virtual machines, delete resources, or prevent additional consumption.

## 3. Prerequisites

Before configuring a budget:

- Sign in to the Azure Portal.
- Select the correct Azure subscription.
- Confirm that Cost Management features are available for the subscription.
- Ensure your account has the required permissions to create budgets.
- Identify the email address that should receive spending notifications.

Cost and usage information may take approximately 8–24 hours to become available. Budget evaluations generally occur every 24 hours, so alerts should not be treated as real-time spending protection.

## 4. Step-by-Step Azure Portal Configuration

### Step 1 – Open Cost Management

1. Sign in to https://portal.azure.com.
2. Search for **Subscriptions** in the top search bar.
3. Open **Subscriptions**.
4. Select the subscription named **Azure Projects**.
5. In the subscription navigation menu, locate **Cost Management**.
6. Select **Budgets**.

Alternative navigation:

1. Search for **Cost Management + Billing**.
2. Open the service.
3. Select the appropriate subscription scope.
4. Open **Budgets**.

### Step 2 – Create a Budget

1. On the Budgets page, select **Add**.
2. Confirm that the scope is the intended Azure subscription.
3. Enter the budget name:

   `SecureCloud-Monthly-Budget`

4. Select the reset period:

   **Monthly**

5. Set the budget expiration date.
6. Enter the planned monthly budget amount.
7. Review the displayed cost history and forecast, if available.
8. Select **Next** to configure alerts.

The budget amount should be selected according to the available credit and expected resource consumption, rather than using an arbitrary amount.

### Step 3 – Configure Actual Cost Alerts

Configure notification thresholds based on actual spending.

Recommended thresholds:

| Alert | Threshold | Purpose |
|---|---:|---|
| Early warning | 50% | Review current consumption |
| Attention | 75% | Investigate spending trends |
| Critical | 90% | Review and reduce unnecessary resources |
| Budget reached | 100% | Immediate cost review |

For each alert:

1. Select the alert type **Actual**.
2. Enter the percentage threshold.
3. Enter the notification email address.
4. Add additional thresholds as required.
5. Confirm that the email address is correct.

Azure budgets support multiple thresholds and notification recipients, subject to the service limits.

### Step 4 – Configure Forecasted Cost Alert

A forecasted alert provides an early warning when Azure estimates that spending may exceed the configured threshold.

1. Add another alert condition.
2. Select the alert type **Forecasted**.
3. Set the threshold to **90%**.
4. Enter the notification email address.
5. Review the alert configuration.

Forecasted alerts depend on available historical cost data and may not be available immediately for a new subscription.

### Step 5 – Review and Create

1. Review the budget scope.
2. Confirm the budget name and reset period.
3. Check the budget amount.
4. Review actual cost thresholds.
5. Review the forecasted cost threshold.
6. Confirm the notification email address.
7. Select **Create**.

The budget should then appear in the Budgets list.

## 5. Validation Procedure

After configuration, use the following checks:

1. Open **Subscriptions → Azure Projects → Budgets**.
2. Confirm that `SecureCloud-Monthly-Budget` appears.
3. Open the budget.
4. Confirm its scope, amount, and reset period.
5. Review the configured actual and forecasted thresholds.
6. Confirm the notification recipient.
7. Open **Cost alerts** to review generated alerts when applicable.
8. Check the recipient's inbox and junk folder for notifications.

Microsoft's notification sender may be `azure-noreply@microsoft.com`. Add it to approved senders if necessary.

**Note:** Do not artificially create Azure consumption just to test a budget alert. Budget evaluations are periodic and depend on cost data.

## 6. PowerShell – Budget Inspection

The following commands are examples for future administration. They are not being executed as part of this documentation exercise.

Connect to Azure:

```powershell
Connect-AzAccount
```

Select the project subscription:

```powershell
Set-AzContext -Subscription "Azure Projects"
```

List available budgets:

```powershell
Get-AzConsumptionBudget
```

Inspect a particular budget:

```powershell
Get-AzConsumptionBudget -Name "SecureCloud-Monthly-Budget"
```

**Note:** The availability and syntax of Az.Consumption commands depend on the installed module version and subscription scope. These commands are for future validation, not evidence that a budget currently exists.

## 7. Operational Recommendations

- Review Azure Cost Analysis regularly.
- Check virtual machines and other chargeable resources after completing practical exercises.
- Deallocate virtual machines when they are not required.
- Review managed disks, public IP addresses, storage, and networking resources.
- Investigate unexpected increases in consumption.
- Review budget thresholds whenever project requirements change.
- Do not rely on budget alerts as a mechanism to stop resource consumption.

## 8. SecureCloud Project Implementation Status

| Item | Status |
|---|---|
| Azure Cost Management reviewed | Completed |
| Budget configuration procedure documented | Completed |
| Recommended spending thresholds documented | Completed |
| Actual cost alert procedure documented | Completed |
| Forecasted cost alert procedure documented | Completed |
| Budget created in Azure | Not implemented |
| Spending alert notifications configured | Not implemented |
| Budget alert email tested | Not implemented |

**Final status:** Documented – Not Implemented. The procedures are available for future implementation when required.

## 9. Microsoft References

- [Microsoft Learn – Create and manage budgets](https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-acm-create-budgets)
- [Microsoft Learn – Monitor usage and spending with cost alerts](https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/cost-mgt-alerts-monitor-usage-spending)
- [Microsoft Learn – Cost Management reporting](https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/reporting-get-started)

---
**Project:** Azure SecureCloud – Zero-Trust Infrastructure  
**Phase:** 1 – Azure Foundation  
**Document:** Azure Budget and Cost Alerts  
**Implementation:** Documentation only  
