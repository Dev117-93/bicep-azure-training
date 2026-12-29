// ================================================
// ATENEA - INFRAESTRUCTURA PRINCIPAL
// ================================================

// El despliegue se realizara en un Resource Group.
targetScope = 'resourceGroup'

// ================================================
// PARAMETROS GENERALES
// ================================================

// Nombre del proyecto.
@description('Prefijo del proyecto')
param prefix string

// Ambiente de despliegue.
@description('Ambiente de despliegue')
@allowed([
  'test'
  'prod'
])
param environment string

// Identificador de la instancia.
@description('Sufijo del recurso')
param suffix string

// Region donde se desplegara la Static Web App.
@description('Region del recurso')
param location string

// Plan de servicio.
@description('SKU de Static Web Apps')
@allowed([
  'Free'
])
param skuName string = 'Free'

@description('Propietario o responsable del recurso')
param owner string = 'Diego Ospina'

// ================================================
// VARIABLES DE NOMENCLATURA
// ================================================

// Normalizar el nombre del proyecto.
var projectName = toLower(prefix)

// Normalizar el ambiente.
var environmentName = toLower(environment)

// Construir el nombre de Static Web App.
var staticWebAppName = 'swa-${projectName}-${environmentName}-${suffix}'

// ================================================
// ETIQUETAS
// ================================================

var resourceTags = {
  Project: projectName
  Environment: environmentName
  Owner: owner
}

// ================================================
// MODULO STATIC WEB APP
// ================================================

module staticWebApp './modules/staticWebApp.bicep' = {
  name: 'staticWebApp-${environmentName}-${suffix}'

  params: {
    staticWebAppName: staticWebAppName
    location: location
    skuName: skuName
    tags: resourceTags
  }
}

// ================================================
// OUTPUTS
// ================================================

output staticWebAppName string = staticWebApp.outputs.staticWebAppName

output staticWebAppId string = staticWebApp.outputs.staticWebAppId

output defaultHostname string = staticWebApp.outputs.defaultHostname
