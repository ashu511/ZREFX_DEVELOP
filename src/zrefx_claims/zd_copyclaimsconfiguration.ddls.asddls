@EndUserText.label: 'Copy Claims App Configuration'
define abstract entity ZD_CopyClaimsConfiguration
{
  @EndUserText.label: 'New Object Id'
  @UI.defaultValue: #( 'ELEMENT_OF_REFERENCED_ENTITY: ObjectId' )
  ObjectId : zrefx_de_objectid;
  @EndUserText.label: 'New Environment'
  @UI.defaultValue: #( 'ELEMENT_OF_REFERENCED_ENTITY: Environment' )
  Environment : zrefx_de_environment;
}
