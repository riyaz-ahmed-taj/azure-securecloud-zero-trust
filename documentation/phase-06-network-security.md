# Phase 6 – Load Balancing and Firewall Architecture

## 1. Objective

Design and implement a secure network architecture for the Azure SecureCloud Zero-Trust project.

This phase focuses on:

- Network security and traffic filtering.
- Azure Network Security Groups (NSGs).
- Azure Load Balancer architecture.
- Azure Firewall architecture.
- Secure application access.
- Network traffic validation and security testing.

## 2. Existing Azure Infrastructure

| Component | Resource |
|---|---|
| Subscription | Azure Projects |
| Foundation Resource Group | rg-securecloud-dev |
| VM Resource Group | rg-securecloud-vm |
| Foundation VNet | vnet-securecloud-dev |
| VM VNet | vm-securecloud-linux01-vnet |
| Linux VM | vm-securecloud-linux01 |
| VM Size | Standard_B2ats_v2 |
| VM Operating System | Ubuntu 22.04 LTS |
| VM Private IP | 10.1.1.4 |
| VM Network Security Group | vm-securecloud-linux01-nsg |
| Application Port | 5000 |
| Application Service | Flask with Gunicorn |

## 3. Network Security Configuration

### Network Security Groups

The existing VM NSG is associated with the VM network interface.

Inbound security configuration:

- AllowVnetInBound – Priority 65000.
- AllowAzureLoadBalancerInBound – Priority 65001.
- DenyAllInBound – Priority 65500.

Outbound security configuration:

- AllowVnetOutBound – Priority 65000.
- AllowInternetOutBound – Priority 65001.
- DenyAllOutBound – Priority 65500.

No custom public SSH inbound rule has been configured.

### Secure VM Administration

- VM has no public IP address.
- SSH access is performed through Tailscale.
- Application traffic is accessed through an SSH local tunnel.
- Port 5000 is not exposed publicly.

### Application Binding

The Flask/Gunicorn application listens on:

127.0.0.1:5000

This restricts direct application access to the VM's local network interface.

## 4. Azure Firewall Architecture

Azure Firewall is a planned enhancement and has not yet been deployed.

Proposed responsibilities:

- Centralized network traffic filtering.
- Network and application-level traffic policies.
- Controlled outbound connectivity.
- Logging and monitoring of network traffic.
- Protection of workloads through centralized security policies.

Deployment will be evaluated against the project's budget before provisioning.

## 5. Azure Load Balancer Architecture

Azure Load Balancer is a planned enhancement and has not yet been deployed.

Proposed architecture:

- Azure Load Balancer frontend IP.
- Backend pool containing two or more application VM instances.
- Health probe to monitor application availability.
- Load-balancing rule to distribute incoming application traffic.
- Network Security Group rules to restrict backend access.

The existing project currently has one running VM. A second backend instance will be required for a practical multi-server load-balancing demonstration.

## 6. Proposed Network Architecture

```text
                  Administrator
                       |
                       |
                 Tailscale VPN
                       |
                       |
              Private Azure VM
              vm-securecloud-linux01
                       |
                 NSG Protection
                       |
                 Flask Application
                  127.0.0.1:5000
                       |
                 Managed Identity
                       |
                Azure Blob Storage
```

Future architecture:

```text
                 Application Users
                        |
                        |
                Azure Load Balancer
                        |
                 Backend Pool
                  /         \
                 /           \
          Application VM1  Application VM2
                 \           /
                  \         /
                Network Security
                       |
                Azure Firewall
              (Planned Deployment)
```

The future architecture is a design proposal, not a currently deployed configuration.

## 7. Security Validation

The following checks have been completed:

| Validation | Result |
|---|---|
| Azure VM has no public IP | Successful |
| No custom public SSH inbound rule | Confirmed |
| SSH through Tailscale | Successful |
| Application bound to localhost | Confirmed |
| Application health endpoint | Successful |
| Entra ID authentication | Successful |
| Managed Identity storage connection | Successful |
| Blob upload | Successful |
| Blob listing | Successful |
| Blob download | Successful |

## 8. Current Deployment Status

| Component | Status |
|---|---|
| Network Security Groups | Implemented |
| Private VM administration | Implemented |
| Tailscale access | Implemented |
| Application network restriction | Implemented |
| Azure Load Balancer | Planned |
| Azure Firewall | Planned |
| Multi-VM backend pool | Planned |
| Load-balancing health probe | Planned |

## 9. Future Improvements

- Deploy a second application VM when budget permits.
- Configure Azure Load Balancer and backend health probes.
- Evaluate Azure Firewall deployment and associated costs.
- Consider Azure Private Endpoint for Storage.
- Review storage public network access restrictions.
- Integrate Azure Monitor and Network Watcher for network visibility.
- Perform load-balancing and firewall traffic validation.

## 10. Conclusion

Phase 6 establishes the existing network security controls and documents the target architecture for load balancing and centralized firewall protection.

The current application is secured through private VM access, NSG controls, localhost application binding, Entra ID authentication, and Managed Identity.

Azure Load Balancer and Azure Firewall remain planned enhancements pending infrastructure and budget decisions.
## 11. Proposed Azure Load Balancer and Firewall Architecture

### Architecture Overview

The proposed architecture introduces an Azure Standard Load Balancer, multiple application VM instances, backend health probes, Network Security Groups, and centralized Azure Firewall protection.

The design separates application traffic distribution, network security, administration, and data access.

### Traffic Flow

1. Application users connect to the Azure Load Balancer frontend.
2. The Load Balancer distributes TCP traffic across healthy backend VM instances.
3. Health probes monitor application availability.
4. NSGs restrict backend access to approved traffic.
5. Application VMs use Managed Identity to access Azure Blob Storage.
6. Administrators access the VMs through Tailscale rather than exposing SSH publicly.
7. Azure Firewall is proposed for centralized outbound traffic filtering.

### Important Implementation Considerations

- The existing application currently listens on 127.0.0.1:5000.
- A future load-balancer deployment requires the application to listen on an appropriate private network interface.
- Backend NSG rules must allow the required load-balancer and health-probe traffic.
- The current project has one running VM; a second backend VM is required for multi-instance testing.
- Azure Firewall and Load Balancer deployment will be subject to budget approval.
- The existing VNets are separate. Hub-and-spoke connectivity and routing must be designed before introducing centralized firewall routing.

### Deployment Status

This section describes the target architecture. The Azure Load Balancer, Azure Firewall, and additional backend VM have not yet been deployed.