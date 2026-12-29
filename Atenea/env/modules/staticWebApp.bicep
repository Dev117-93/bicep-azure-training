// ================================================
// MODULO: AZURE STATIC WEB APP
// ================================================

// Nombre del recurso.
@description('Nombre de Azure Static Web App')
param staticWebAppName string

// Region donde se desplegara el recurso.
@description('Region de Azure')
param location string

// Plan de servicio.
@description('SKU de Azure Static Web Apps')
@allowed([
  'Free'
  
])
param skuName string = 'Free'

// Etiquetas para identificar el recurso.
@description('Etiquetas del recurso')
param tags object = {}

// ================================================
// RECURSO: STATIC WEB APP
// ================================================

resource staticWebApp 'Microsoft.Web/staticSites@2024-11-01' = {
  name: staticWebAppName
  location: location

  tags: tags

  sku: {
    name: skuName
  }
}

// ================================================
// OUTPUTS
// ================================================

// Devuelve el nombre del recurso.
output staticWebAppName string = staticWebApp.name

// Devuelve el identificador del recurso.
output staticWebAppId string = staticWebApp.id

// Devuelve el hostname predeterminado.
output defaultHostname string = staticWebApp.properties.defaultHostname
