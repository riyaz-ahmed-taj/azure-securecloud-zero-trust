
@description('Name of the virtual network')
param vnetName string = 'vnet-securecloud-iac'

@description('Azure region')
param location string = 'centralindia'

@description('Virtual network address space')
param addressPrefix string = '10.30.0.0/16'

@description('Subnet for application workloads')
param appSubnetPrefix string = '10.30.1.0/24'

@description('Subnet for management access')
param managementSubnetPrefix string = '10.30.2.0/24'

@description('Subnet for private endpoints')
param privateEndpointSubnetPrefix string = '10.30.3.0/24'

@description('Network security group name')
param nsgName string = 'nsg-securecloud-app'

resource appNsg 'Microsoft.Network/networkSecurityGroups@2023-09-01' = {
  name: nsgName
  location: location
  tags: {
    Project: 'SecureCloud'
    Environment: 'Development'
    ManagedBy: 'Bicep'
  }
  properties: {}
}

resource secureCloudVnet 'Microsoft.Network/virtualNetworks@2023-09-01' = {
  name: vnetName
  location: location
  tags: {
    Project: 'SecureCloud'
    Environment: 'Development'
    ManagedBy: 'Bicep'
  }
  properties: {
    addressSpace: {
      addressPrefixes: [
        addressPrefix
      ]
    }
    subnets: [
      {
        name: 'snet-app'
        properties: {
          addressPrefix: appSubnetPrefix
          networkSecurityGroup: {
            id: appNsg.id
          }
        }
      }
      {
        name: 'snet-management'
        properties: {
          addressPrefix: managementSubnetPrefix
        }
      }
      {
        name: 'snet-private-endpoints'
        properties: {
          addressPrefix: privateEndpointSubnetPrefix
          privateEndpointNetworkPolicies: 'Disabled'
        }
      }
    ]
  }
}

output virtualNetworkId string = secureCloudVnet.id
output networkSecurityGroupId string = appNsg.id
output virtualNetworkAddressSpace string = addressPrefix
