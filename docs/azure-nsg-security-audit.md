# Azure NSG Security Rule Audit

## 1. Objective

Review Azure Network Security Groups (NSGs) to ensure network traffic is controlled according to the principle of least privilege.

The audit helps identify unnecessarily open ports, unrestricted source addresses, excessive permissions, and conflicting security rules.

## 2. Azure Portal Configuration and Audit Procedure

### Step 1 – Open Network Security Groups

1. Sign in to the [Azure Portal](https://portal.azure.com).
2. Search for **Network security groups**.
3. Open the Network Security Groups service.
4. Select the NSG you want to review.

### Step 2 – Review Inbound Security Rules

1. Under **Settings**, select **Inbound security rules**.
2. Review every configured rule.
3. Check the following properties:
   - Priority
   - Source
   - Source port ranges
   - Destination
   - Destination port ranges
   - Protocol
   - Action
4. Identify rules allowing unrestricted internet access.
5. Confirm that administrative ports are restricted to trusted source IP addresses.

### Step 3 – Review Outbound Security Rules

1. Select **Outbound security rules**.
2. Review the destination, ports, protocols, priorities, and actions.
3. Identify unnecessary outbound access.
4. Confirm that outbound traffic follows the intended application and security requirements.

### Step 4 – Review Effective Security Rules

1. Open the associated virtual machine's network interface.
2. Under **Help**, select **Effective security rules**, where supported.
3. Review the combined security rules applied to the network interface.
4. Check whether subnet-level and NIC-level NSGs are affecting traffic.

### Step 5 – Apply Security Improvements

Where required, create or modify NSG rules using these principles:

- Follow least-privilege access.
- Avoid unrestricted access to administrative ports.
- Use specific source IP addresses or trusted network ranges.
- Allow only required destination ports and protocols.
- Use unique priorities and avoid conflicting rules.
- Document the business purpose of custom rules.

Do not modify existing production or project rules without assessing the impact.

## 3. Recommended Security Practices

| Service | Recommended approach |
|---|---|
| SSH (22) | Restrict to trusted administration IPs |
| RDP (3389) | Restrict to trusted administration IPs |
| HTTP (80) | Allow only when required |
| HTTPS (443) | Allow only when required |
| Application ports | Permit only required sources |
| Unnecessary ports | Keep denied |

Avoid using `Any` as the source or destination unless there is a documented requirement.

## 4. PowerShell Audit Commands

Connect to Azure:

```powershell
Connect-AzAccount
Set-AzContext -Subscription "Azure Projects"
```

List NSGs:

```powershell
Get-AzNetworkSecurityGroup
```

Review rules for a specific NSG:

```powershell
$nsg = Get-AzNetworkSecurityGroup -Name "nsg-securecloud-app" -ResourceGroupName "rg-securecloud-iac-lab"

$nsg.SecurityRules | Format-Table Name, Priority, Direction, Access, Protocol, SourceAddressPrefix, DestinationPortRange
```

Review default rules:

```powershell
$nsg.DefaultSecurityRules | Format-Table Name, Priority, Direction, Access, Protocol
```

These commands are for inspection and do not modify Azure resources.

## 5. SecureCloud Project Implementation Status

- The Bicep-deployed NSG is named `nsg-securecloud-app`.
- It is associated with the application subnet `snet-app`.
- The NSG contains the standard Azure default security rules.
- No custom security rules were added as part of this Bicep deployment.
- A broader audit of every NSG in the subscription has not been recorded as completed.

**Status: Documented – Further audit and custom rule implementation deferred.**

## 6. Expected Outcome

This procedure provides a repeatable method for auditing Azure network security rules and identifying opportunities to improve network security without introducing unnecessary access.