param(
    [Parameter(Mandatory = $true)]
    [string]$HubResourceGroup,

    [Parameter(Mandatory = $true)]
    [string]$SpokeResourceGroup
)

$ErrorActionPreference = "Stop"

Write-Host "Validating Hub-and-Spoke VNets and Peering state..."
$vnets = az network vnet list --resource-group $HubResourceGroup --query "[].{Name:name, AddressSpace:addressSpace.addressPrefixes}" -o json | ConvertFrom-Json
if (-not $vnets) {
    throw "No Hub VNet found in resource group $HubResourceGroup"
}

$peerings = az network vnet peering list --resource-group $SpokeResourceGroup --vnet-name (az network vnet list -g $SpokeResourceGroup --query "[0].name" -o tsv) -o json | ConvertFrom-Json
foreach ($p in $peerings) {
    if ($p.peeringState -ne "Connected") {
        throw "VNet Peering $($p.name) is in state $($p.peeringState), expected Connected."
    }
    Write-Host "[OK] Peering $($p.name) is Connected."
}

Write-Host "Checking NSG assignments in Spoke..."
$nsgs = az network nsg list --resource-group $SpokeResourceGroup --query "[].name" -o tsv
Write-Host "[OK] Discovered NSGs: $($nsgs -join ', ')"
