
targetScope = 'subscription'

@description('Name of the SecureCloud infrastructure resource group')
param resourceGroupName string = 'rg-securecloud-iac-lab'

@description('Azure deployment region')
param location string = 'centralindia'

@description('Project environment')
param environment string = 'Development'

resource secureCloudResourceGroup 'Microsoft.Resources/resourceGroups@2022-09-01' = {
  name: resourceGroupName
  location: location
  tags: {
    Project: 'SecureCloud'
    Environment: environment
    Owner: 'Portfolio'
    ManagedBy: 'Bicep'
  }
}

module network './network.bicep' = {
  name: 'secureCloudNetworkDeployment'
  scope: secureCloudResourceGroup
  params: {
    location: location
  }
}

output resourceGroupId string = secureCloudResourceGroup.id
output virtualNetworkId string = network.outputs.virtualNetworkId
output networkSecurityGroupId string = network.outputs.networkSecurityGroupId
output virtualNetworkAddressSpace string = network.outputs.virtualNetworkAddressSpace
