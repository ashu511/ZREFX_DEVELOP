@AbapCatalog.viewEnhancementCategory: [#NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Report for GOV'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
serviceQuality: #X,
sizeCategory: #S,
dataClass: #MIXED
}
@UI.headerInfo: {
    typeName: 'GOV Request',
    typeNamePlural: 'GOV Requests',
    title: { value: 'RequestId' }
//    description: { value: 'Requestor' }
}
define view entity ZREFX_GOV_REPORT
  as select from    ZREFX_I_GL_REQUEST as _Req
    left outer join ZREFX_WF_GL_JOIN   as _ROWWorkflowInfo on _Req.RequestId = _ROWWorkflowInfo.RequestId
  //  association [1] to ZREFX_DOV_CITY as _City on $projection.CityCode = _City.Value
{
      @EndUserText.label: 'Request Id'
      @UI: { lineItem: [ { position: 10 } ],
      identification: [{ position: 10 }],
      selectionField: [ { position: 10 } ]
           }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_GOV_ID_VH', element: 'RequestId' } }]
  key _Req.RequestId,

      @EndUserText.label: 'Request Date'
      @UI: { lineItem: [ { position: 20 } ],
      identification: [{ position: 20 }],
      selectionField: [ { position: 20 } ]
           }
      _Req.Requestdate,

      @EndUserText.label: 'Initiator Organization'
      @UI: { lineItem: [ { position: 30 } ],
             identification: [{ position: 30 }] }
      _Req.Initiatororganization,


      @EndUserText.label: 'WBS Project No'
      @UI: { lineItem: [ { position: 40 } ],
             identification: [{ position: 40 }],
              selectionField: [ { position: 50 } ]  }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_GL_WBS_VH', element: 'WBSNumber' } }]
      _Req.Wbsprojectno,

      @EndUserText.label: 'Stagegate Project No'
      @UI: { lineItem: [ { position: 50 } ],
             identification: [{ position: 50 }],
              selectionField: [ { position: 60 } ]  }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_GL_STAGE_VH', element: 'StageGate' } }]
      _Req.Stagegateprojectno,


      @EndUserText.label: 'Project Name'
      @UI: { lineItem: [ { position: 60 } ],
             identification: [{ position: 60 }]
               }
      _Req.Projectname,

      @EndUserText.label: 'Project Start Date'
      @UI: { lineItem: [ { position: 70 } ],
             identification: [{ position: 70 }],
             selectionField: [ { position: 70 }]

             }
      _Req.Projectstartdate,


      @EndUserText.label: 'Project End Date'
      @UI: { lineItem: [ { position: 80 } ],
             identification: [{ position: 80 }],
             selectionField: [ { position: 80 }]
              }
      _Req.Projectenddate,

      @EndUserText.label: 'Status Description'
      @UI: { lineItem: [ { position: 90 } ],
      selectionField: [ { position: 15 } ],
             identification: [{ position: 90 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_DOV_STATUS', element: 'Description' } }]
      _Req._StatusText.Description as StatusDescription,




      @EndUserText.label: 'Approver Step Status'
      @UI: { lineItem: [ { position: 100 } ],
      identification: [{ position: 100 }],
             fieldGroup: [ { qualifier: 'WorkflowData', position: 10 } ] }
      _ROWWorkflowInfo.CurrentStatus,

      @EndUserText.label: 'City'
      @UI: { lineItem: [ { position: 120 } ],
        selectionField: [ { position: 40 } ] ,
             identification: [{ position: 120 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_DOV_CITY', element: 'City'  } }]
      _Req._City.City,

      @EndUserText.label: 'Current Owner'
      @UI: { lineItem: [ { position: 130 } ],
      identification: [{ position: 130 }],
             fieldGroup: [ { qualifier: 'WorkflowData', position: 60 } ] }
      _ROWWorkflowInfo.CurrentOwnerDesig,
      @EndUserText.label: 'Current Approver/Last Approver'
      @UI: { lineItem: [ { position: 140 } ],
      identification: [{ position: 140 }],
             fieldGroup: [ { qualifier: 'WorkflowData', position: 50 } ] }
      _ROWWorkflowInfo.CurrentOwner,


      @EndUserText.label: 'Approval Step Description'
      @UI: { lineItem: [ { position: 150 } ],
      identification: [{ position: 150 }],
             fieldGroup: [ { qualifier: 'WorkflowData', position: 20 } ] }
      _ROWWorkflowInfo.ApprovalStepDesc,

      @EndUserText.label: 'WF Comments'
      @UI: { lineItem: [ { position: 170 } ],
      identification: [{ position: 170 }],
             fieldGroup: [ { qualifier: 'WorkflowData', position: 40 } ] }
      _ROWWorkflowInfo.Comments




      //
      //      @EndUserText.label: 'City Code'
      //      @UI: { lineItem: [ { position: 40 } ],
      //      identification: [{ position: 40 }],
      //      selectionField: [ { position: 40 } ]
      //           }
      //      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_DOV_CITY', element: 'Value' } }]
      //      City                    as CityCode,
      //
      //      @EndUserText.label: 'City'
      //      @UI: { lineItem: [ { position: 43 } ],
      //      identification: [{ position: 43 }]
      //           }
      //      _City.City,
      //
      //
      //      @EndUserText.label: 'Station Type'
      //      @UI: { lineItem: [ { position: 45 } ],
      //      identification: [{ position: 45 }],
      //      selectionField: [ { position: 45 } ]
      //           }
      //      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_GOV_RE_STATION_VH', element: 'StationType' } }]
      //      Stationtype,
      //
      //      @EndUserText.label: 'Other City'
      //      @UI: { lineItem: [ { position: 50 } ],
      //      identification: [{ position: 50 }]
      //           }
      //      Othercity,
      //
      //      @EndUserText.label: 'Initiator Id'
      //      @UI: { lineItem: [ { position: 60 } ],
      //      identification: [{ position: 60 }],
      //      selectionField: [ { position: 60 } ]
      //           }
      //      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_GOV_INI_ID_VH', element: 'InitiaterId' } }]
      //      Initiatorid,
      //
      //      @EndUserText.label: 'Employee Number'
      //      @UI: { lineItem: [ { position: 70 } ],
      //      identification: [{ position: 70 }]
      //           }
      //      Employeenumber,
      //
      //      @EndUserText.label: 'Initiator Full Name'
      //      @UI: { lineItem: [ { position: 80 } ],
      //      identification: [{ position: 80 }]
      //           }
      //      Initiatorfullname,
      //
      //      @EndUserText.label: 'Status'
      //      @UI: { lineItem: [ { position: 30 } ],
      //      identification: [{ position: 30 }],
      //       selectionField: [ { position: 30 } ]
      //           }
      //      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_DOV_STATUS', element: 'Value' } }]
      //      Statuscode,
      //
      //      @EndUserText.label: 'Email Address'
      //      @UI: { lineItem: [ { position: 100 } ],
      //      identification: [{ position: 100 }]
      //           }
      //      Emailaddress,
      //
      //      @EndUserText.label: 'Contact Number'
      //      @UI: { lineItem: [ { position: 110 } ],
      //      identification: [{ position: 110 }]
      //           }
      //      Contactnumber,
      //
      //      @EndUserText.label: 'Requestor Organization'
      //      @UI: { lineItem: [ { position: 115 } ],
      //      identification: [{ position: 115 }]
      //           }
      //      RequestorOrg,
      //
      //      @EndUserText.label: 'Requestor Org Text'
      //      @UI: { lineItem: [ { position: 116 } ],
      //      identification: [{ position: 116 }]
      //           }
      //      RequestorOrgText,
      //
      //      @EndUserText.label: 'Requestor Org Arabic Text'
      //      @UI: { lineItem: [ { position: 117 } ],
      //      identification: [{ position: 117 }]
      //           }
      //      RequestorOrgAText,
      //
      //      @EndUserText.label: 'RE Division Organization'
      //      @UI: { lineItem: [ { position: 118 } ],
      //      identification: [{ position: 118 }]
      //           }
      //      REDivOrg,
      //
      //      @EndUserText.label: 'RE Division Org Text'
      //      @UI: { lineItem: [ { position: 119 } ],
      //      identification: [{ position: 119 }]
      //           }
      //      REDivOrgText,
      //
      //      @EndUserText.label: 'RE Division Org Arabic Text'
      //      @UI: { lineItem: [ { position: 120 } ],
      //      identification: [{ position: 120 }]
      //           }
      //      REDivOrgAText,
      //
      //      @EndUserText.label: 'RE Reviewer'
      //      @UI: { lineItem: [ { position: 121 } ],
      //      identification: [{ position: 121 }],
      //      selectionField: [ { position: 121 } ]
      //           }
      //      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_GOV_RE_ID_VH', element: 'RERviewer' } }]
      //      REReviewer,
      //
      //      @EndUserText.label: 'RE Reviewer Email'
      //      @UI: { lineItem: [ { position: 122 } ],
      //      identification: [{ position: 122 }]
      //           }
      //      RERevEmail,
      //
      //      @EndUserText.label: 'RE Question Focal Point'
      //      @UI: { lineItem: [ { position: 123 } ],
      //      identification: [{ position: 123 }]
      //           }
      //      REQFocalPoint,
      //
      //      @EndUserText.label: 'RE Question Focal Point Email'
      //      @UI: { lineItem: [ { position: 124 } ],
      //      identification: [{ position: 124 }]
      //           }
      //      REQFocalPointEmail,
      //
      //      @EndUserText.label: 'RE Reviewer Name'
      //      @UI: { lineItem: [ { position: 125 } ],
      //      identification: [{ position: 125 }]
      //           }
      //      REReviewerName,
      //
      //      @EndUserText.label: 'RE Question Focal Point Name'
      //      @UI: { lineItem: [ { position: 126 } ],
      //      identification: [{ position: 126 }]
      //           }
      //      REQFocalPointName,
      //
      //      @EndUserText.label: 'RE Question Focal Point Contact'
      //      @UI: { lineItem: [ { position: 127 } ],
      //      identification: [{ position: 127 }]
      //           }
      //      REQFocalPointContact,
      //
      //      @EndUserText.label: 'RE Question Focal Accepted'
      //      @UI: { lineItem: [ { position: 128 } ],
      //      identification: [{ position: 128 }]
      //           }
      //      REQFocalAccepted,
      //
      //      //      @EndUserText.label: 'Requestor Name'
      //      //      @UI: { lineItem: [ { position: 130 } ],
      //      //      identification: [{ position: 130 }]
      //      //           }
      //      //      Requestor,
      //
      //      @EndUserText.label: 'Request Type'
      //      @UI: { lineItem: [ { position: 140 } ],
      //      identification: [{ position: 140 }]
      //           }
      //      Requesttype,
      //
      //      @EndUserText.label: 'Request Description'
      //      @UI: { lineItem: [ { position: 150 } ],
      //      identification: [{ position: 150 }]
      //           }
      //      Requestdescription,
      //
      //      @EndUserText.label: 'Request Purpose'
      //      @UI: { lineItem: [ { position: 160 } ],
      //      identification: [{ position: 160 }]
      //           }
      //      Requestpurpose,
      //
      //      @EndUserText.label: 'Business Justification'
      //      @UI: { lineItem: [ { position: 170 } ],
      //      identification: [{ position: 170 }]
      //           }
      //      Businessjustification,
      //
      //      @EndUserText.label: 'Previous Request No'
      //      @UI: { lineItem: [ { position: 180 } ],
      //      identification: [{ position: 180 }]
      //           }
      //      Previousrequestno,
      //
      //      //      @EndUserText.label: 'Requestor Comments'
      //      //      @UI: { lineItem: [ { position: 190 } ],
      //      //      identification: [{ position: 190 }]
      //      //           }
      //      //      Requestorcomments,
      //
      //      @EndUserText.label: 'Additional Comments'
      //      @UI: { lineItem: [ { position: 200 } ],
      //      identification: [{ position: 200 }]
      //           }
      //      Additionalcomments,
      //
      //
      //
      //
      //      @EndUserText.label: 'Hijri Start Date'
      //      @UI: { lineItem: [ { position: 240 } ],
      //      identification: [{ position: 240 }]
      //           }
      //      Hijristartdate,
      //
      //      @EndUserText.label: 'Plan Completion Date'
      //      @UI: { lineItem: [ { position: 250 } ],
      //      identification: [{ position: 250 }]
      //           }
      //      Plancompletiondate,
      //
      //      @EndUserText.label: 'Project Budget Year'
      //      @UI: { lineItem: [ { position: 260 } ],
      //      identification: [{ position: 260 }]
      //           }
      //      Projectbudgetyear,
      //
      //      @EndUserText.label: 'Voltage KV'
      //      @UI: { lineItem: [ { position: 270 } ],
      //      identification: [{ position: 270 }]
      //           }
      //      Voltagekv,
      //
      //
      //
      //      @EndUserText.label: 'Project Arabic Name'
      //      @UI: { lineItem: [ { position: 290 } ],
      //      identification: [{ position: 290 }]
      //           }
      //      ProjectnameA,
      //
      //      @EndUserText.label: 'Project Approval Year'
      //      @UI: { lineItem: [ { position: 300 } ],
      //      identification: [{ position: 300 }]
      //           }
      //      Projectapprovalyear,
      //
      //
      //      @EndUserText.label: 'Hijri End Date'
      //      @UI: { lineItem: [ { position: 320 } ],
      //      identification: [{ position: 320 }]
      //           }
      //      Hijrienddate,
      //
      //      @EndUserText.label: 'Actual Completion Date'
      //      @UI: { lineItem: [ { position: 330 } ],
      //      identification: [{ position: 330 }]
      //           }
      //      Actualcompletiondate,
      //
      //      @EndUserText.label: 'Project Cost SAR'
      //      @UI: { lineItem: [ { position: 340 } ],
      //      identification: [{ position: 340 }]
      //           }
      //      Projectcostsar,
      //
      //      //      @EndUserText.label: 'Estimated Project Cost SAR'
      //      //      @UI: { lineItem: [ { position: 350 } ],
      //      //      identification: [{ position: 350 }]
      //      //           }
      //      //      EstimatedProjectCost,
      //
      //      //Right of Way Requirement Details
      //      @EndUserText.label: 'Length (m)'
      //      @UI: { lineItem: [ { position: 360 } ],
      //      identification: [{ position: 360 }]
      //           }
      //      Lengthmrequested,
      //
      //      @EndUserText.label: 'Width (m)'
      //      @UI: { lineItem: [ { position: 370 } ],
      //      identification: [{ position: 370 }]
      //           }
      //      Widthmrequested,
      //
      //      @EndUserText.label: 'Area (SQ M)'
      //      @UI: { lineItem: [ { position: 380 } ],
      //      identification: [{ position: 380 }]
      //           }
      //      Areasqmrequested,
      //
      //      @EndUserText.label: 'Region'
      //      @UI: { lineItem: [ { position: 390 } ],
      //      identification: [{ position: 390 }]
      //           }
      //      Region,
      //
      //      @EndUserText.label: 'GIS Project ID'
      //      @UI: { lineItem: [ { position: 400 } ],
      //      identification: [{ position: 400 }]
      //           }
      //      Gisprojectid,
      //
      //      @EndUserText.label: 'GIS Location Link'
      //      @UI: { lineItem: [ { position: 410 } ],
      //      identification: [{ position: 410 }]
      //           }
      //      Gislocationlink
      //
      //      //      @EndUserText.label: 'GIS Drawing'
      //      //      @UI: { lineItem: [ { position: 420 } ],
      //      //      identification: [{ position: 420 }]
      //      //           }
      //      //      Gisprojectid,
      //      //
      //      //      @EndUserText.label: 'Site Area'
      //      //      @UI: { lineItem: [ { position: 430 } ],
      //      //      identification: [{ position: 430 }]
      //      //           }
      //      //       Sitearea

}
