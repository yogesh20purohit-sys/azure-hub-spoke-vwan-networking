<#
.SYNOPSIS
    Captures Azure Network Watcher IP Flow Verify and Effective NSG rules for a target VM NIC.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$ResourceGroup,
    [Parameter(Mandatory = $true)][string]$VmName,
    [Parameter(Mandatory = $true)][string]$NicName
)

$ErrorActionPreference = 'Stop'
Write-Host "Collecting Effective Route Table and NSG rules for NIC '$NicName'..."
az network nic show-effective-route-table --resource-group $ResourceGroup --name $NicName --output table
az network nic list-effective-nsg --resource-group $ResourceGroup --name $NicName --output json
