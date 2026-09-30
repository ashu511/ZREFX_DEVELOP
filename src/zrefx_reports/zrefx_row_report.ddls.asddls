@AbapCatalog.viewEnhancementCategory: [#NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Right of way report'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
  serviceQuality: #X,
  sizeCategory: #S,
  dataClass: #MIXED
}
@UI.headerInfo: {
    typeName: 'ROW Request',
    typeNamePlural: 'ROW Requests',
    title: { value: 'RequestId' },
    description: { value: 'Requestor' }
}
define root view entity ZREFX_ROW_REPORT
  as select from    ZREFX_I_ROW_REQUEST as _Req
    left outer join ZREFX_WF_ROW_JOIN   as _ROWWorkflowInfo on _Req.RequestId = _ROWWorkflowInfo.RequestId
  association [1] to ZREFX_DOV_CITY   as _City       on $projection.CityCode = _City.Value
  association [1] to ZREFX_DOV_STATUS as _StatusText on $projection.Statuscode = _StatusText.Value

{

      @UI.facet: [
           // 1. Root Tab / Section
           {
             id: 'MainSection',
             type: #COLLECTION,
             label: 'Request Details',
             position: 10
           },
           // 2. Sub-section 1: Identification Reference (Uses @UI.identification)
           {
             id: 'GeneralInfo',
             purpose: #STANDARD,
             type: #IDENTIFICATION_REFERENCE,
             label: 'General Information',
             parentId: 'MainSection',
             position: 10
           },
           // 3. Sub-section 2: Workflow Details (Uses @UI.fieldGroup)
           {
             id: 'WorkflowDetails',
             purpose: #STANDARD,
             type: #FIELDGROUP_REFERENCE,
             label: 'Workflow Details',
             targetQualifier: 'WorkflowData',
             parentId: 'MainSection',
             position: 20
           }
         ]

      @EndUserText.label: 'Request Id'
      @UI: { lineItem: [ { position: 10 } ],
             identification: [{ position: 10 }],
             selectionField: [ { position: 10 } ] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_ROW_ID_VH', element: 'RequestId' } }]
  key _Req.RequestId,

      @EndUserText.label: 'Request Date'
      @UI: { lineItem: [ { position: 20 } ],
             identification: [{ position: 20 }],
             selectionField: [ { position: 20 } ] }
      _Req.Requestdate,
      @EndUserText.label: 'Initiator Organization'
      @UI: { lineItem: [ { position: 30 } ],
             identification: [{ position: 30 }] }
      _Req.Initiatororganization,

      @EndUserText.label: 'WBS Project No'
      @UI: { lineItem: [ { position: 40 } ],
             identification: [{ position: 40 }],
              selectionField: [ { position: 50 } ]  }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_WBS_VH', element: 'WBSNumber' } }]
      _Req.Wbsprojectno,

      @EndUserText.label: 'Stagegate Project No'
      @UI: { lineItem: [ { position: 50 } ],
             identification: [{ position: 50 }],
              selectionField: [ { position: 60 } ]  }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_STAGE_VH', element: 'StageGate' } }]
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


      @EndUserText.label: 'Current Status'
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
      _ROWWorkflowInfo.Currentownerdesig,

      @EndUserText.label: 'Current Owner Name'
      @UI: { lineItem: [ { position: 140 } ],
      identification: [{ position: 140 }],
             fieldGroup: [ { qualifier: 'WorkflowData', position: 50 } ] }
      _ROWWorkflowInfo.CurrentOwner,




      @EndUserText.label: 'Approval Step Description'
      @UI: { lineItem: [ { position: 150 } ],
      identification: [{ position: 150 }],
             fieldGroup: [ { qualifier: 'WorkflowData', position: 20 } ] }
      _ROWWorkflowInfo.Approvalstepdesc,



      @EndUserText.label: 'WF Comments'
      @UI: { lineItem: [ { position: 170 } ],
      identification: [{ position: 170 }],
             fieldGroup: [ { qualifier: 'WorkflowData', position: 40 } ] }
      _ROWWorkflowInfo.Comments,







      // Hidden Fileds List

      @UI.hidden: true
      @EndUserText.label: 'Status'
      @UI: { lineItem: [ { position: 30 } ],
             identification: [{ position: 30 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_DOV_STATUS', element: 'Value' } }]
      _Req.Statuscode,



      @UI.hidden: true
      @EndUserText.label: 'City Code'
      @UI: { lineItem: [ { position: 40 } ],
             identification: [{ position: 40 }]

             }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_DOV_CITY', element: 'Value'  } }]
      _Req.City                    as CityCode,


      @UI.hidden: true
      @EndUserText.label: 'Other City'
      @UI: { lineItem: [ { position: 50 } ],
             identification: [{ position: 50 }] }
      _Req.Othercity,


      @UI.hidden: true
      @EndUserText.label: 'Initiator Id'
      @UI: { lineItem: [ { position: 60 } ],
             identification: [{ position: 60 }],
             selectionField: [ { position: 60 } ] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_ROW_INI_ID_VH', element: 'InitiatorId' } }]
      _Req.Initiatorid,


      @UI.hidden: true
      @EndUserText.label: 'Employee Number'
      @UI: { lineItem: [ { position: 70 } ],
             identification: [{ position: 70 }] }
      _Req.Employeenumber,

      @UI.hidden: true
      @EndUserText.label: 'Initiator Full Name'
      @UI: { lineItem: [ { position: 80 } ],
             identification: [{ position: 80 }] }
      _Req.Initiatorfullname,

      @UI.hidden: true
      @EndUserText.label: 'Request Description'
      @UI: { lineItem: [ { position: 150 } ],
             identification: [{ position: 150 }] }
      _Req.Requestdescription,


      @UI.hidden: true
      @EndUserText.label: 'Email Address'
      @UI: { lineItem: [ { position: 100 } ],
             identification: [{ position: 100 }] }
      _Req.Emailaddress,


      @UI.hidden: true
      @EndUserText.label: 'Contact Number'
      @UI: { lineItem: [ { position: 110 } ],
             identification: [{ position: 110 }] }
      _Req.Contactnumber,

      @UI.hidden: true
      @EndUserText.label: 'Requestor Organization'
      @UI: { lineItem: [ { position: 115 } ],
             identification: [{ position: 115 }] }
      _Req.RequestorOrg,

      @UI.hidden: true
      @EndUserText.label: 'Requestor Org Text'
      @UI: { lineItem: [ { position: 116 } ],
             identification: [{ position: 116 }] }
      _Req.RequestorOrgText,

      @UI.hidden: true
      @EndUserText.label: 'Requestor Org Arabic Text'
      @UI: { lineItem: [ { position: 117 } ],
             identification: [{ position: 117 }] }
      _Req.RequestorOrgAText,

      @UI.hidden: true
      @EndUserText.label: 'RE Division Organization'
      @UI: { lineItem: [ { position: 118 } ],
             identification: [{ position: 118 }] }
      _Req.REDivOrg,


      @UI.hidden: true
      @EndUserText.label: 'RE Division Org Text'
      @UI: { lineItem: [ { position: 119 } ],
             identification: [{ position: 119 }] }
      _Req.REDivOrgText,

      @UI.hidden: true
      @EndUserText.label: 'RE Division Org Arabic Text'
      @UI: { lineItem: [ { position: 120 } ],
             identification: [{ position: 120 }] }
      _Req.REDivOrgAText,
      @UI.hidden: true

      @EndUserText.label: 'RE Reviewer'
      @UI: { lineItem: [ { position: 121 } ],
             identification: [{ position: 121 }],
             selectionField: [ { position: 121 } ] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_ROW_RE_ID_VH', element: 'REReviewer' } }]
      _Req.REReviewer,


      @UI.hidden: true
      @EndUserText.label: 'RE Reviewer Email'
      @UI: { lineItem: [ { position: 122 } ],
             identification: [{ position: 122 }] }
      _Req.RERevEmail,

      @UI.hidden: true
      @EndUserText.label: 'RE Question Focal Point'
      @UI: { lineItem: [ { position: 123 } ],
             identification: [{ position: 123 }] }
      _Req.REQFocalPoint,

      @UI.hidden: true
      @EndUserText.label: 'RE Question Focal Point Email'
      @UI: { lineItem: [ { position: 124 } ],
             identification: [{ position: 124 }] }
      _Req.REQFocalPointEmail,

      @UI.hidden: true
      @EndUserText.label: 'RE Reviewer Name'
      @UI: { lineItem: [ { position: 125 } ],
             identification: [{ position: 125 }] }
      _Req.REReviewerName,

      @UI.hidden: true
      @EndUserText.label: 'RE Question Focal Point Name'
      @UI: { lineItem: [ { position: 126 } ],
             identification: [{ position: 126 }] }
      _Req.REQFocalPointName,

      @UI.hidden: true
      @EndUserText.label: 'RE Question Focal Point Contact'
      @UI: { lineItem: [ { position: 127 } ],
             identification: [{ position: 127 }] }
      _Req.REQFocalPointContact,

      @UI.hidden: true
      @EndUserText.label: 'RE Question Focal Accepted'
      @UI: { lineItem: [ { position: 128 } ],
             identification: [{ position: 128 }] }
      _Req.REQFocalAccepted,

      @UI.hidden: true
      @EndUserText.label: 'Requestor Name'
      @UI: { lineItem: [ { position: 130 } ],
             identification: [{ position: 130 }] }
      _Req.Requestor,

      @UI.hidden: true
      @EndUserText.label: 'Request Type'
      @UI: { lineItem: [ { position: 140 } ],
             identification: [{ position: 140 }] }
      _Req.Requesttype,


      @UI.hidden: true
      @EndUserText.label: 'Request Purpose'
      @UI: { lineItem: [ { position: 160 } ],
             identification: [{ position: 160 }] }
      _Req.Requestpurpose,



      @UI.hidden: true
      @EndUserText.label: 'Business Justification'
      @UI: { lineItem: [ { position: 170 } ],
             identification: [{ position: 170 }] }
      _Req.Businessjustification,

      @UI.hidden: true
      @EndUserText.label: 'Previous Request No'
      @UI: { lineItem: [ { position: 180 } ],
             identification: [{ position: 180 }] }
      _Req.Previousrequestno,

      @UI.hidden: true
      @EndUserText.label: 'Requestor Comments'
      @UI: { lineItem: [ { position: 190 } ],
             identification: [{ position: 190 }] }
      _Req.Requestorcomments,

      @UI.hidden: true
      @EndUserText.label: 'Additional Comments'
      @UI: { lineItem: [ { position: 200 } ],
             identification: [{ position: 200 }] }
      _Req.Additionalcomments,




      @UI.hidden: true
      @EndUserText.label: 'Hijri Start Date'
      @UI: { lineItem: [ { position: 240 } ],
             identification: [{ position: 240 }] }
      _Req.Hijristartdate,

      @UI.hidden: true
      @EndUserText.label: 'Plan Completion Date'
      @UI: { lineItem: [ { position: 250 } ],
             identification: [{ position: 250 }] }
      _Req.Plancompletiondate,


      @UI.hidden: true
      @EndUserText.label: 'Project Budget Year'
      @UI: { lineItem: [ { position: 260 } ],
             identification: [{ position: 260 }] }
      _Req.Projectbudgetyear,


      @UI.hidden: true
      @EndUserText.label: 'Voltage KV'
      @UI: { lineItem: [ { position: 270 } ],
             identification: [{ position: 270 }] }
      _Req.Voltagekv,


      @UI.hidden: true
      @EndUserText.label: 'Project Arabic Name'
      @UI: { lineItem: [ { position: 290 } ],
             identification: [{ position: 290 }] }
      _Req.ProjectnameA,

      @UI.hidden: true
      @EndUserText.label: 'Project Approval Year'
      @UI: { lineItem: [ { position: 300 } ],
             identification: [{ position: 300 }] }
      _Req.Projectapprovalyear,


      @UI.hidden: true
      @EndUserText.label: 'Hijri End Date'
      @UI: { lineItem: [ { position: 320 } ],
             identification: [{ position: 320 }] }
      _Req.Hijrienddate,

      @UI.hidden: true
      @EndUserText.label: 'Actual Completion Date'
      @UI: { lineItem: [ { position: 330 } ],
             identification: [{ position: 330 }] }
      _Req.Actualcompletiondate,

      @UI.hidden: true
      @EndUserText.label: 'Project Cost SAR'
      @UI: { lineItem: [ { position: 340 } ],
             identification: [{ position: 340 }] }
      _Req.Projectcostsar,


      @UI.hidden: true
      @EndUserText.label: 'Estimated Project Cost SAR'
      @UI: { lineItem: [ { position: 350 } ],
             identification: [{ position: 350 }] }
      _Req.EstimatedProjectCost,


      @UI.hidden: true
      @EndUserText.label: 'Length (m)'
      @UI: { lineItem: [ { position: 360 } ],
             identification: [{ position: 360 }] }
      _Req.Lengthmrequested,



      @UI.hidden: true
      @EndUserText.label: 'Width (m)'
      @UI: { lineItem: [ { position: 370 } ],
             identification: [{ position: 370 }] }
      _Req.Widthmrequested,

      @UI.hidden: true
      @EndUserText.label: 'Area (SQ M)'
      @UI: { lineItem: [ { position: 380 } ],
             identification: [{ position: 380 }] }
      _Req.Areasqmrequested,

      @UI.hidden: true
      @EndUserText.label: 'Region'
      @UI: { lineItem: [ { position: 390 } ],
             identification: [{ position: 390 }] }
      _Req.Region,

      @UI.hidden: true
      @EndUserText.label: 'GIS Project ID'
      @UI: { lineItem: [ { position: 400 } ],
             identification: [{ position: 400 }] }
      _Req.Gisprojectid,

      @UI.hidden: true

      @EndUserText.label: 'GIS Location Link'
      @UI: { lineItem: [ { position: 410 } ],
             identification: [{ position: 410 }] }
      _Req.Gislocationlink,

      @UI.hidden: true
      @EndUserText.label: 'GIS Drawing'
      @UI: { lineItem: [ { position: 420 } ],
             identification: [{ position: 420 }] }
      _Req.Gisdrawing,

      @UI.hidden: true
      @EndUserText.label: 'Site Area'
      @UI: { lineItem: [ { position: 430 } ],
             identification: [{ position: 430 }] }
      _Req.Sitearea,

      // --- WORKFLOW DATA (Explicitly linked to fieldGroup 'WorkflowData') ---




      @UI.hidden: true
      @EndUserText.label: 'Approver Email'
      @UI: { lineItem: [ { position: 460 } ],
             fieldGroup: [ { qualifier: 'WorkflowData', position: 30 } ] }
      _ROWWorkflowInfo.ApproverEmail





}
