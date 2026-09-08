//@AbapCatalog.viewEnhancementCategory: [#NONE ]
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Right of way report'
//@Metadata.ignorePropagatedAnnotations: true
//@ObjectModel.usageType:{
//serviceQuality: #X,
//sizeCategory: #S,
//dataClass: #MIXED
//}
//
//define root view entity ZREFX_ROW_REPORT
//  as select from ZREFX_I_ROW_REQUEST
//  association of many to many ZREFX_I_WF_ROW as _ROWWorkflowInfo on $projection.RequestId = _ROWWorkflowInfo.RequestId // = _ROWWorkflowInfo
//
//  //
//
//{
//  key ZREFX_I_ROW_REQUEST.RequestId,
//      ZREFX_I_ROW_REQUEST.Requestdate,
//      ZREFX_I_ROW_REQUEST.Requesttype,
//      ZREFX_I_ROW_REQUEST.Requestdescription,
//      ZREFX_I_ROW_REQUEST.Requestpurpose,
//      ZREFX_I_ROW_REQUEST.Initiatorid,
//      ZREFX_I_ROW_REQUEST.Initiatorfullname,
//      ZREFX_I_ROW_REQUEST.Initiatororganization,
//      ZREFX_I_ROW_REQUEST.Employeenumber,
//      ZREFX_I_ROW_REQUEST.Emailaddress,
//      ZREFX_I_ROW_REQUEST.Contactnumber,
//      ZREFX_I_ROW_REQUEST.Businessjustification,
//      ZREFX_I_ROW_REQUEST.Statuscode,
//      ZREFX_I_ROW_REQUEST.Currentstep,
//      ZREFX_I_ROW_REQUEST.Currentstepchangedat,
//      ZREFX_I_ROW_REQUEST.DigitalSignstatusCode,
//      ZREFX_I_ROW_REQUEST.DigitalSignstatusText,
//      ZREFX_I_ROW_REQUEST.SE_Land,
//      ZREFX_I_ROW_REQUEST.GOV_Land,
//      ZREFX_I_ROW_REQUEST.Private_Land,
//      ZREFX_I_ROW_REQUEST.Currentprocessorrole,
//      ZREFX_I_ROW_REQUEST.Currentprocessoruser,
//      ZREFX_I_ROW_REQUEST.Priority,
//      ZREFX_I_ROW_REQUEST.Sourcesubsidiary,
//      ZREFX_I_ROW_REQUEST.Sourcedepartment,
//      ZREFX_I_ROW_REQUEST.Requestor,
//      ZREFX_I_ROW_REQUEST.Initiatedbyrole,
//      ZREFX_I_ROW_REQUEST.Companycode,
//      ZREFX_I_ROW_REQUEST.Businessarea,
//      ZREFX_I_ROW_REQUEST.Profitcenter,
//      ZREFX_I_ROW_REQUEST.EstimatedProjectCost,
//      ZREFX_I_ROW_REQUEST.Costcenter,
//      ZREFX_I_ROW_REQUEST.Projectname,
//      ZREFX_I_ROW_REQUEST.ProjectnameA,
//      ZREFX_I_ROW_REQUEST.Wbsprojectno,
//      ZREFX_I_ROW_REQUEST.Stagegateprojectno,
//      ZREFX_I_ROW_REQUEST.Externalprojectaccountno,
//      ZREFX_I_ROW_REQUEST.Projectbudgetyear,
//      ZREFX_I_ROW_REQUEST.Projectapprovalyear,
//      ZREFX_I_ROW_REQUEST.Projectcostsar,
//      ZREFX_I_ROW_REQUEST.Projectstartdate,
//      ZREFX_I_ROW_REQUEST.Projectenddate,
//      ZREFX_I_ROW_REQUEST.Hijristartdate,
//      ZREFX_I_ROW_REQUEST.Hijrienddate,
//      ZREFX_I_ROW_REQUEST.Plancompletiondate,
//      ZREFX_I_ROW_REQUEST.Actualcompletiondate,
//      ZREFX_I_ROW_REQUEST.Stationtype,
//      ZREFX_I_ROW_REQUEST.Voltagekv,
//      ZREFX_I_ROW_REQUEST.Capacitymva,
//      ZREFX_I_ROW_REQUEST.Cablelengthkm,
//      ZREFX_I_ROW_REQUEST.Facilitytype,
//      ZREFX_I_ROW_REQUEST.Landcategory,
//      ZREFX_I_ROW_REQUEST.Widthmrequested,
//      ZREFX_I_ROW_REQUEST.Lengthmrequested,
//      ZREFX_I_ROW_REQUEST.Areasqmrequested,
//      ZREFX_I_ROW_REQUEST.Gislocationlink,
//      ZREFX_I_ROW_REQUEST.Gisprojectid,
//      ZREFX_I_ROW_REQUEST.Gisdrawing,
//      ZREFX_I_ROW_REQUEST.Previousrequestno,
//      ZREFX_I_ROW_REQUEST.Requestorcomments,
//      ZREFX_I_ROW_REQUEST.Additionalcomments,
//      ZREFX_I_ROW_REQUEST.Department,
//      ZREFX_I_ROW_REQUEST.Userid,
//      ZREFX_I_ROW_REQUEST.Username,
//      ZREFX_I_ROW_REQUEST.Sitearea,
//      ZREFX_I_ROW_REQUEST.InitiatorOrg,
//      ZREFX_I_ROW_REQUEST.InitiatorOrgTxtEA,
//      ZREFX_I_ROW_REQUEST.InitiatoOrgTxtAR,
//      ZREFX_I_ROW_REQUEST.InitiatorFullNameAR,
//      ZREFX_I_ROW_REQUEST.City,
//      ZREFX_I_ROW_REQUEST.Othercity,
//      ZREFX_I_ROW_REQUEST.Region,
//      ZREFX_I_ROW_REQUEST.Title,
//      ZREFX_I_ROW_REQUEST.Currentstepdescription,
//      ZREFX_I_ROW_REQUEST.Currentprocessorname,
//      ZREFX_I_ROW_REQUEST.Currentprocessordepartment,
//      ZREFX_I_ROW_REQUEST.Milestone,
//      ZREFX_I_ROW_REQUEST.Workflowinstanceid,
//      ZREFX_I_ROW_REQUEST.ConfirmInformation,
//      ZREFX_I_ROW_REQUEST.ConsentDate,
//      ZREFX_I_ROW_REQUEST.RequestorOrg,
//      ZREFX_I_ROW_REQUEST.RequestorOrgText,
//      ZREFX_I_ROW_REQUEST.RequestorOrgAText,
//      ZREFX_I_ROW_REQUEST.REDivOrg,
//      ZREFX_I_ROW_REQUEST.REDivOrgText,
//      ZREFX_I_ROW_REQUEST.REDivOrgAText,
//      ZREFX_I_ROW_REQUEST.REReviewer,
//      ZREFX_I_ROW_REQUEST.RERevEmail,
//      ZREFX_I_ROW_REQUEST.REQFocalPoint,
//      ZREFX_I_ROW_REQUEST.REQFocalPointEmail,
//      ZREFX_I_ROW_REQUEST.REReviewerName,
//      ZREFX_I_ROW_REQUEST.REQFocalPointName,
//      ZREFX_I_ROW_REQUEST.REQFocalPointContact,
//      ZREFX_I_ROW_REQUEST.REQFocalAccepted,
////      _ROWWorkflowInfo.StepCount         as StepCount,
////      _ROWWorkflowInfo.Approvalstep      as ApprovalStep,
////      _ROWWorkflowInfo.Approvalstepdesc  as ApprovalDescription,
////      _ROWWorkflowInfo.ApproverEmail     as ApprovalEmail,
////      _ROWWorkflowInfo.CurrentStatus     as CurrentStepNo,
////      _ROWWorkflowInfo.CurrentOwner      as CurrentOwner,
////      _ROWWorkflowInfo.Currentownerdesig as CurrentOwnerDesig,
////      _ROWWorkflowInfo.OrganizationField as OrganizationId,
////      _ROWWorkflowInfo.Comments          as Comments,
////      _ROWWorkflowInfo.SubmissionDate    as SubmissionDate,
////      //      zrefx_wf_row.submission_to_date   as SubmissionToDate,
////      _ROWWorkflowInfo.DecisionOutcome   as DecisionOutCome,
//      /* Associations */
//      ZREFX_I_ROW_REQUEST._City,
//      ZREFX_I_ROW_REQUEST._DigitalAttachments,
//      ZREFX_I_ROW_REQUEST._RequestAttachments,
//      ZREFX_I_ROW_REQUEST._ROWWorkflowInfo,
//      ZREFX_I_ROW_REQUEST._SiteVisit,
//      ZREFX_I_ROW_REQUEST._StatusText
//
//}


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
  as select from ZREFX_I_ROW_REQUEST
  association of many to many ZREFX_I_WF_ROW as _ROWWorkflowInfo on $projection.RequestId = _ROWWorkflowInfo.RequestId // = _ROWWorkflowInfo
  association [1]     to ZREFX_DOV_CITY      as _City            on $projection.CityCode = _City.Value

  //

{
      @EndUserText.label: 'Request Id'
      @UI: { lineItem: [ { position: 10 } ],
      identification: [{ position: 10 }],
      selectionField: [ { position: 10 } ]
           }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_ROW_ID_VH', element: 'RequestId' } }]
  key RequestId,

      @EndUserText.label: 'Request Date'
      @UI: { lineItem: [ { position: 20 } ],
      identification: [{ position: 20 }],
      selectionField: [ { position: 20 } ]
           }
      Requestdate,

      @EndUserText.label: 'Status'
      @UI: { lineItem: [ { position: 30 } ],
      identification: [{ position: 30 }]
           }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_DOV_STATUS', element: 'Value' } }]
      Statuscode,

      @EndUserText.label: 'City Code'
      @UI: { lineItem: [ { position: 40 } ],
      identification: [{ position: 40 }],
      selectionField: [ { position: 40 } ]
           }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_DOV_CITY', element: 'Value'  } }]
      City as CityCode,
      @EndUserText.label: 'City'
      @UI: { lineItem: [ { position: 45 } ],
      identification: [{ position: 45 }]
           }
      _City.City,

      @EndUserText.label: 'Other City'
      @UI: { lineItem: [ { position: 50 } ],
      identification: [{ position: 50 }]
           }
      Othercity,

      @EndUserText.label: 'Initiator Id'
      @UI: { lineItem: [ { position: 60 } ],
      identification: [{ position: 60 }],
      selectionField: [ { position: 60 } ]
           }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_ROW_INI_ID_VH', element: 'InitiatorId' } }]
      Initiatorid,

      @EndUserText.label: 'Employee Number'
      @UI: { lineItem: [ { position: 70 } ],
      identification: [{ position: 70 }]
           }
      Employeenumber,

      @EndUserText.label: 'Initiator Full Name'
      @UI: { lineItem: [ { position: 80 } ],
      identification: [{ position: 80 }]
           }
      Initiatorfullname,

      @EndUserText.label: 'Initiator Organization'
      @UI: { lineItem: [ { position: 90 } ],
      identification: [{ position: 90 }]
           }
      Initiatororganization,

      @EndUserText.label: 'Email Address'
      @UI: { lineItem: [ { position: 100 } ],
      identification: [{ position: 100 }]
           }
      Emailaddress,

      @EndUserText.label: 'Contact Number'
      @UI: { lineItem: [ { position: 110 } ],
      identification: [{ position: 110 }]
           }
      Contactnumber,

      @EndUserText.label: 'Requestor Organization'
      @UI: { lineItem: [ { position: 115 } ],
      identification: [{ position: 115 }]
           }
      RequestorOrg,

      @EndUserText.label: 'Requestor Org Text'
      @UI: { lineItem: [ { position: 116 } ],
      identification: [{ position: 116 }]
           }
      RequestorOrgText,

      @EndUserText.label: 'Requestor Org Arabic Text'
      @UI: { lineItem: [ { position: 117 } ],
      identification: [{ position: 117 }]
           }
      RequestorOrgAText,

      @EndUserText.label: 'RE Division Organization'
      @UI: { lineItem: [ { position: 118 } ],
      identification: [{ position: 118 }]
           }
      REDivOrg,

      @EndUserText.label: 'RE Division Org Text'
      @UI: { lineItem: [ { position: 119 } ],
      identification: [{ position: 119 }]
           }
      REDivOrgText,

      @EndUserText.label: 'RE Division Org Arabic Text'
      @UI: { lineItem: [ { position: 120 } ],
      identification: [{ position: 120 }]
           }
      REDivOrgAText,

      @EndUserText.label: 'RE Reviewer'
      @UI: { lineItem: [ { position: 121 } ],
      identification: [{ position: 121 }],
      selectionField: [ { position: 121 } ]
           }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZREFX_ROW_RE_ID_VH', element: 'REReviewer' } }]
      REReviewer,

      @EndUserText.label: 'RE Reviewer Email'
      @UI: { lineItem: [ { position: 122 } ],
      identification: [{ position: 122 }]
           }
      RERevEmail,

      @EndUserText.label: 'RE Question Focal Point'
      @UI: { lineItem: [ { position: 123 } ],
      identification: [{ position: 123 }]
           }
      REQFocalPoint,

      @EndUserText.label: 'RE Question Focal Point Email'
      @UI: { lineItem: [ { position: 124 } ],
      identification: [{ position: 124 }]
           }
      REQFocalPointEmail,

      @EndUserText.label: 'RE Reviewer Name'
      @UI: { lineItem: [ { position: 125 } ],
      identification: [{ position: 125 }]
           }
      REReviewerName,

      @EndUserText.label: 'RE Question Focal Point Name'
      @UI: { lineItem: [ { position: 126 } ],
      identification: [{ position: 126 }]
           }
      REQFocalPointName,

      @EndUserText.label: 'RE Question Focal Point Contact'
      @UI: { lineItem: [ { position: 127 } ],
      identification: [{ position: 127 }]
           }
      REQFocalPointContact,

      @EndUserText.label: 'RE Question Focal Accepted'
      @UI: { lineItem: [ { position: 128 } ],
      identification: [{ position: 128 }]
           }
      REQFocalAccepted,

      @EndUserText.label: 'Requestor Name'
      @UI: { lineItem: [ { position: 130 } ],
      identification: [{ position: 130 }]
           }
      Requestor,

      @EndUserText.label: 'Request Type'
      @UI: { lineItem: [ { position: 140 } ],
      identification: [{ position: 140 }]
           }
      Requesttype,

      @EndUserText.label: 'Request Description'
      @UI: { lineItem: [ { position: 150 } ],
      identification: [{ position: 150 }]
           }
      Requestdescription,

      @EndUserText.label: 'Request Purpose'
      @UI: { lineItem: [ { position: 160 } ],
      identification: [{ position: 160 }]
           }
      Requestpurpose,

      @EndUserText.label: 'Business Justification'
      @UI: { lineItem: [ { position: 170 } ],
      identification: [{ position: 170 }]
           }
      Businessjustification,

      @EndUserText.label: 'Previous Request No'
      @UI: { lineItem: [ { position: 180 } ],
      identification: [{ position: 180 }]
           }
      Previousrequestno,

      @EndUserText.label: 'Requestor Comments'
      @UI: { lineItem: [ { position: 190 } ],
      identification: [{ position: 190 }]
           }
      Requestorcomments,

      @EndUserText.label: 'Additional Comments'
      @UI: { lineItem: [ { position: 200 } ],
      identification: [{ position: 200 }]
           }
      Additionalcomments,

      @EndUserText.label: 'WBS Project No'
      @UI: { lineItem: [ { position: 210 } ],
      identification: [{ position: 210 }]
           }
      Wbsprojectno,

      @EndUserText.label: 'Stagegate Project No'
      @UI: { lineItem: [ { position: 220 } ],
      identification: [{ position: 220 }]
           }
      Stagegateprojectno,

      @EndUserText.label: 'Project Start Date'
      @UI: { lineItem: [ { position: 230 } ],
      identification: [{ position: 230 }]
           }
      Projectstartdate,

      @EndUserText.label: 'Hijri Start Date'
      @UI: { lineItem: [ { position: 240 } ],
      identification: [{ position: 240 }]
           }
      Hijristartdate,

      @EndUserText.label: 'Plan Completion Date'
      @UI: { lineItem: [ { position: 250 } ],
      identification: [{ position: 250 }]
           }
      Plancompletiondate,

      @EndUserText.label: 'Project Budget Year'
      @UI: { lineItem: [ { position: 260 } ],
      identification: [{ position: 260 }]
           }
      Projectbudgetyear,

      @EndUserText.label: 'Voltage KV'
      @UI: { lineItem: [ { position: 270 } ],
      identification: [{ position: 270 }]
           }
      Voltagekv,

      @EndUserText.label: 'Project Name'
      @UI: { lineItem: [ { position: 280 } ],
      identification: [{ position: 280 }]
           }
      Projectname,

      @EndUserText.label: 'Project Arabic Name'
      @UI: { lineItem: [ { position: 290 } ],
      identification: [{ position: 290 }]
           }
      ProjectnameA,

      @EndUserText.label: 'Project Approval Year'
      @UI: { lineItem: [ { position: 300 } ],
      identification: [{ position: 300 }]
           }
      Projectapprovalyear,

      @EndUserText.label: 'Project End Date'
      @UI: { lineItem: [ { position: 310 } ],
      identification: [{ position: 310 }]
           }
      Projectenddate,

      @EndUserText.label: 'Hijri End Date'
      @UI: { lineItem: [ { position: 320 } ],
      identification: [{ position: 320 }]
           }
      Hijrienddate,

      @EndUserText.label: 'Actual Completion Date'
      @UI: { lineItem: [ { position: 330 } ],
      identification: [{ position: 330 }]
           }
      Actualcompletiondate,

      @EndUserText.label: 'Project Cost SAR'
      @UI: { lineItem: [ { position: 340 } ],
      identification: [{ position: 340 }]
           }
      Projectcostsar,

      @EndUserText.label: 'Estimated Project Cost SAR'
      @UI: { lineItem: [ { position: 350 } ],
      identification: [{ position: 350 }]
           }
      EstimatedProjectCost,

      //Right of Way Requirement Details
      @EndUserText.label: 'Length (m)'
      @UI: { lineItem: [ { position: 360 } ],
      identification: [{ position: 360 }]
           }
      Lengthmrequested,

      @EndUserText.label: 'Width (m)'
      @UI: { lineItem: [ { position: 370 } ],
      identification: [{ position: 370 }]
           }
      Widthmrequested,

      @EndUserText.label: 'Area (SQ M)'
      @UI: { lineItem: [ { position: 380 } ],
      identification: [{ position: 380 }]
           }
      Areasqmrequested,

      @EndUserText.label: 'Region'
      @UI: { lineItem: [ { position: 390 } ],
      identification: [{ position: 390 }]
           }
      Region,

      @EndUserText.label: 'GIS Project ID'
      @UI: { lineItem: [ { position: 400 } ],
      identification: [{ position: 400 }]
           }
      Gisprojectid,

      @EndUserText.label: 'GIS Location Link'
      @UI: { lineItem: [ { position: 410 } ],
      identification: [{ position: 410 }]
           }
      Gislocationlink,

      @EndUserText.label: 'GIS Drawing'
      @UI: { lineItem: [ { position: 420 } ],
      identification: [{ position: 420 }]
           }
      Gisdrawing,

      @EndUserText.label: 'Site Area'
      @UI: { lineItem: [ { position: 430 } ],
      identification: [{ position: 430 }]
           }
      Sitearea,
      _ROWWorkflowInfo

}
