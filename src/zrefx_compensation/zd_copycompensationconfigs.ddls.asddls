@EndUserText.label: 'Copy Compensation Configs'
define abstract entity ZD_CopyCompensationConfigs
{
  @EndUserText.label: 'New Object Id'
  @UI.defaultValue: #( 'ELEMENT_OF_REFERENCED_ENTITY: ObjectId' )
  ObjectId : ZREFX_DE_OBJECT_ID;
}
