param virtualMachines_test_machine_name string = 'test-machine'
param sshPublicKeys_test_machine_key_name string = 'test-machine_key'
param virtualNetworks_test_machine_vnet_name string = 'test-machine-vnet'
param networkSecurityGroups_test_machine_nsg_name string = 'test-machine-nsg'
param networkInterfaces_test_machine274_5586f74e_name string = 'test-machine274-5586f74e'
param publicIPAddresses_test_machine_ip_5586f74e_name string = 'test-machine-ip-5586f74e'
param sshPublicKey string

resource sshPublicKey01 'Microsoft.Compute/sshPublicKeys@2025-11-01' = {
  name: sshPublicKeys_test_machine_key_name
  location: 'polandcentral'
  properties: {
    publicKey: sshPublicKey
  }
}

resource networkSecurityGroup01 'Microsoft.Network/networkSecurityGroups@2025-05-01' = {
  name: networkSecurityGroups_test_machine_nsg_name
  location: 'polandcentral'
  properties: {
    securityRules: [
      {
        name: 'SSH'
        // id: securityRule01.id
        properties: {
          protocol: 'TCP'
          sourcePortRange: '*'
          destinationPortRange: '22'
          sourceAddressPrefix: '*'
          destinationAddressPrefix: '*'
          access: 'Allow'
          priority: 300
          direction: 'Inbound'
          sourcePortRanges: []
          destinationPortRanges: []
          sourceAddressPrefixes: []
          destinationAddressPrefixes: []
        }
      }
    ]
  }
}

resource publicIpAddress01 'Microsoft.Network/publicIPAddresses@2025-05-01' = {
  name: publicIPAddresses_test_machine_ip_5586f74e_name
  location: 'polandcentral'
  sku: {
    name: 'Standard'
    tier: 'Regional'
  }
  zones: [
    '2'
  ]
  properties: {
    ipAddress: '134.112.17.249'
    publicIPAddressVersion: 'IPv4'
    publicIPAllocationMethod: 'Static'
    idleTimeoutInMinutes: 15
    ipTags: []
    ddosSettings: {
      protectionMode: 'VirtualNetworkInherited'
    }
  }
}

resource virtualNetwork01 'Microsoft.Network/virtualNetworks@2025-05-01' = {
  name: virtualNetworks_test_machine_vnet_name
  location: 'polandcentral'
  properties: {
    addressSpace: {
      addressPrefixes: [
        '10.0.0.0/16'
      ]
    }
    privateEndpointVNetPolicies: 'Disabled'
    subnets: [
      {
        name: 'default'
        properties: {
          addressPrefix: '10.0.0.0/24'
          delegations: []
          privateEndpointNetworkPolicies: 'Disabled'
          privateLinkServiceNetworkPolicies: 'Enabled'
        }
      }
    ]
    virtualNetworkPeerings: []
    enableDdosProtection: false
  }
}

resource virtualMachine01 'Microsoft.Compute/virtualMachines@2025-11-01' = {
  name: virtualMachines_test_machine_name
  location: 'polandcentral'
  zones: [
    '2'
  ]
  properties: {
    hardwareProfile: {
      vmSize: 'Standard_D2ls_v5'
    }
    additionalCapabilities: {
      hibernationEnabled: false
    }
    storageProfile: {
      imageReference: {
        publisher: 'canonical'
        offer: 'ubuntu-24_04-lts'
        sku: 'server'
        version: 'latest'
      }
      osDisk: {
        osType: 'Linux'
        name: '${virtualMachines_test_machine_name}_OsDisk_1_261eb59785e7440cbe50ce602cea27d1'
        createOption: 'FromImage'
        caching: 'ReadWrite'
        managedDisk: {
          storageAccountType: 'Premium_LRS'
        }
        deleteOption: 'Delete'
        diskSizeGB: 30
      }
      dataDisks: []
      diskControllerType: 'SCSI'
    }
    osProfile: {
      computerName: virtualMachines_test_machine_name
      linuxConfiguration: {
        disablePasswordAuthentication: true
        ssh: {
          publicKeys: [
            {
              path: '/home/azureuser/.ssh/authorized_keys'
              keyData: sshPublicKey01.properties.publicKey
            }
          ]
        }
        provisionVMAgent: true
        patchSettings: {
          patchMode: 'ImageDefault'
          assessmentMode: 'ImageDefault'
        }
      }
      secrets: []
      allowExtensionOperations: true
      adminUsername: 'azureuser'
    }
    securityProfile: {
      uefiSettings: {
        secureBootEnabled: true
        vTpmEnabled: true
      }
      securityType: 'TrustedLaunch'
    }
    networkProfile: {
      networkInterfaces: [
        {
          id: networkInterface01.id
          properties: {
            primary: true
            deleteOption: 'Delete'
          }
        }
      ]
    }
    diagnosticsProfile: {
      bootDiagnostics: {
        enabled: true
      }
    }
    priority: 'Spot'
    evictionPolicy: 'Delete'
    billingProfile: {
      maxPrice: json('-1')
    }
  }
}

// resource securityRule01 'Microsoft.Network/networkSecurityGroups/securityRules@2025-05-01' = {
//   name: '${networkSecurityGroups_test_machine_nsg_name}/SSH'
//   properties: {
//     protocol: 'TCP'
//     sourcePortRange: '*'
//     destinationPortRange: '22'
//     sourceAddressPrefix: '*'
//     destinationAddressPrefix: '*'
//     access: 'Allow'
//     priority: 300
//     direction: 'Inbound'
//     sourcePortRanges: []
//     destinationPortRanges: []
//     sourceAddressPrefixes: []
//     destinationAddressPrefixes: []
//   }
// }

// resource subnet01 'Microsoft.Network/virtualNetworks/subnets@2025-05-01' = {
//   name: '${virtualNetworks_test_machine_vnet_name}/default'
//   properties: {
//     addressPrefix: '10.0.0.0/24'
//     delegations: []
//     privateEndpointNetworkPolicies: 'Disabled'
//     privateLinkServiceNetworkPolicies: 'Enabled'
//   }
// }

resource networkInterface01 'Microsoft.Network/networkInterfaces@2025-05-01' = {
  name: networkInterfaces_test_machine274_5586f74e_name
  location: 'polandcentral'
  tags: {
    fastpathenabled: 'True'
  }
  kind: 'Regular'
  properties: {
    ipConfigurations: [
      {
        name: 'test-machine274-defaultIpConfiguration'
        id: 'networkInterfaces_test_machine274_5586f74e_name/ipConfigurations/test-machine274-defaultIpConfiguration'
        properties: {
          privateIPAddress: '10.0.0.4'
          privateIPAllocationMethod: 'Dynamic'
          publicIPAddress: {
            id: publicIpAddress01.id
            properties: {
              deleteOption: 'Delete'
            }
          }
          subnet: {
            id: resourceId(
              'Microsoft.Network/virtualNetworks/subnets',
              virtualNetworks_test_machine_vnet_name,
              'default'
            )
          }
          primary: true
          privateIPAddressVersion: 'IPv4'
        }
      }
    ]
    dnsSettings: {
      dnsServers: []
    }
    enableAcceleratedNetworking: true
    enableIPForwarding: false
    disableTcpStateTracking: false
    networkSecurityGroup: {
      id: networkSecurityGroup01.id
    }
    nicType: 'Standard'
    auxiliaryMode: 'None'
    auxiliarySku: 'None'
  }
}
