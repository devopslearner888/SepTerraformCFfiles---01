$RG = "rg-import-demo"
$Location = "canadacentral"
$SA = "amexsa231120236"
$vnet = "vnet-import-demo"

az group create --name $RG --location $Location --tags env=demo

az group show --name $RG --query id -o tsv

az storage account create `
  --name $SA `
  --resource-group $RG `
  --location $Location `
  --sku Standard_LRS `
  --kind StorageV2 `
  --min-tls-version TLS1_2

az storage account show --name $SA --resource-group $RG --query id -o tsv

subscriptions/eb2e4db4-1889-4351-9b48-102efd8a3a57/resourceGroups/rg-import-demo/providers/Microsoft.Storage/storageAccounts/amexsa231120236
subscriptions/eb2e4db4-1889-4351-9b48-102efd8a3a57/resourceGroups/rg-import-demo/providers/Microsoft.Storage/storageAccounts/amexsa231120236


az network vnet create `
  --resource-group $RG `
  --name $vnet `
  --location $Location `
  --address-prefixes 10.0.0.0/16 `
  --subnet-name snet-demo `
  --subnet-prefixes 10.0.1.0/24

az network vnet show --name $vnet --resource-group $RG --query id -o tsv

az resource list --resource-group $RG -o table


subscriptions/eb2e4db4-1889-4351-9b48-102efd8a3a57/resourceGroups/rg-import-demo/providers/Microsoft.Network/virtualNetworks/vnet-import-demo/subnets/snet-demo
