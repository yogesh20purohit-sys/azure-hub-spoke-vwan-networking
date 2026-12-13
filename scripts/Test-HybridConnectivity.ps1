<#
.SYNOPSIS
    Tests end-to-end TCP connectivity and effective next-hop routing via Azure Network Watcher.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$ResourceGroup,
    [Parameter(Mandatory = $true)][string]$VmName,
    [Parameter(Mandatory = $true)][string]$DestinationIp,
    [int]$DestinationPort = 443
)

$ErrorActionPreference = 'Stop'

$vmId = az vm show --resource-group $ResourceGroup --name $VmName --query id -o tsv

Write-Host "Checking Network Watcher Connectivity..."
az network watcher test-connectivity `
    --source-resource $vmId `
    --dest-address $DestinationIp `
    --dest-port $DestinationPort `
    --output table

Write-Host "Checking Effective Next-Hop Route..."
az network watcher show-next-hop `
    --resource-group $ResourceGroup `
    --vm $VmName `
    --source-ip (az vm list-ip-addresses -g $ResourceGroup -n $VmName --query "[0].virtualMachine.network.privateIpAddresses[0]" -o tsv) `
    --dest-ip $DestinationIp `
    --output table
