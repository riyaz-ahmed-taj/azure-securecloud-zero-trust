# Azure Resource Locks

## 1. Objective

Azure Resource Locks help protect important resources from accidental deletion or modification.

They provide an additional protection layer beyond Azure Role-Based Access Control (RBAC).

## 2. Types of Resource Locks

### CanNotDelete

- Prevents users from deleting the protected resource.
- Allows users with sufficient permissions to read and modify the resource.
- Useful for protecting important infrastructure from accidental deletion.

### ReadOnly

- Prevents users from modifying or deleting the protected resource.
- Allows read operations.
- Can affect operations that require changes to the resource configuration.

## 3. Azure Portal Configuration

### Step 1 – Open the Resource

1. Sign in to the [Azure Portal](https://portal.azure.com).
2. Open **Resource groups**.
3. Select the required resource group.
4. Select the resource you want to protect.

### Step 2 – Open Locks

1. Under **Settings**, select **Locks**.
2. Select **Add**.
3. Enter a lock name, for example:

   `SecureCloud-Prevent-Accidental-Deletion`

4. Select the lock type:
   - CanNotDelete
   - ReadOnly
5. Add a description explaining why the lock is required.
6. Select **OK**.

### Step 3 – Verify the Lock

1. Return to the resource's **Locks** page.
2. Confirm that the lock is listed.
3. Review its type and scope.

### Step 4 – Remove a Lock When Required

1. Open the resource or resource group.
2. Select **Locks**.
3. Select the required lock.
4. Delete the lock after obtaining the appropriate authorization.

Removing a lock requires appropriate permissions.

## 4. Resource Group-Level Locks

A lock can also be applied at the resource group level.

1. Open **Resource groups**.
2. Select the target resource group.
3. Select **Locks** under Settings.
4. Add a lock and select its type.
5. Save and review the lock.

A resource-group-level lock applies to resources within that scope. Consider operational impact before applying it.

## 5. PowerShell Examples

List locks in a resource group:

```powershell
Get-AzResourceLock -ResourceGroupName "rg-securecloud-iac-lab"
```

Create a CanNotDelete lock:

```powershell
New-AzResourceLock -LockName "SecureCloud-Prevent-Deletion" -LockLevel CanNotDelete -ResourceGroupName "rg-securecloud-iac-lab" -LockNotes "Protect important SecureCloud resources from accidental deletion" -Force
```

Remove a lock:

```powershell
Remove-AzResourceLock -LockName "SecureCloud-Prevent-Deletion" -ResourceGroupName "rg-securecloud-iac-lab" -Force
```

**Note:** These are reference commands only. They have not been executed as part of this documentation exercise.

## 6. Important Considerations

- Resource locks do not replace RBAC.
- Locks can affect deployment, automation, and resource-management operations.
- ReadOnly locks can prevent legitimate configuration changes.
- Deletion locks should be applied only where operationally appropriate.
- Review inherited locks and their scope before troubleshooting deletion or modification failures.

## 7. SecureCloud Project Implementation Status

Resource locks were considered as an additional resource-protection measure.

The decision was made not to apply a CanNotDelete lock to the project resources during this implementation.

This was an intentional decision to avoid introducing operational restrictions while the portfolio environment is still being developed and managed.

**Status: Documented – Intentionally Deferred; no resource lock was applied.**

## 8. Expected Outcome

This document establishes a repeatable procedure for protecting Azure resources against accidental deletion and modification while explaining the operational considerations involved in selecting an appropriate lock type.