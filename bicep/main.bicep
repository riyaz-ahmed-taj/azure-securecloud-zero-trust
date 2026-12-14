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

output resourceGroupId string = secureCloudResourceGroup.id
output resourceGroupLocation string = secureCloudResourceGroup.location