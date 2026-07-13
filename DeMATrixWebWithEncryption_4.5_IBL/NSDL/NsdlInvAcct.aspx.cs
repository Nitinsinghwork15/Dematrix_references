using System;
using System.Collections;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Web;
using System.Web.SessionState;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Xml;
using System.Collections.Specialized;
using eDPBOS.NSDL;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using CrystalDecisions.Shared;
using CrystalDecisions.ReportSource;
using CrystalDecisions.CrystalReports.Engine;
using eDPBOS.NSDL.Resources.RPT;
using eDPBOS.Core.Components;
using System.Configuration;
using System.Collections.Generic;



//using System.sq


namespace eDPBOS.NSDL
{
    /// <summary>
    /// Summary description for NsdlInvAcct.
    /// </summary>
    public class NsdlInvAcct : System.Web.UI.Page
    {
        #region Private/Protected variables

        protected System.Web.UI.WebControls.TextBox txtLAddress1;
        protected System.Web.UI.WebControls.TextBox txtLAddress2;
        protected System.Web.UI.WebControls.TextBox txtLAddress3;
        protected System.Web.UI.WebControls.TextBox txtLAddress4;
        protected System.Web.UI.WebControls.TextBox txtLPIN;
        protected System.Web.UI.WebControls.DropDownList ddlLState;
        protected System.Web.UI.WebControls.DropDownList ddlCState;
        protected System.Web.UI.WebControls.TextBox txtBnkAccntNo;
        protected System.Web.UI.WebControls.TextBox txtBnkName;
        protected System.Web.UI.WebControls.TextBox txtBnkMICR;
        protected System.Web.UI.WebControls.TextBox txtBnkAddress;
        protected System.Web.UI.WebControls.TextBox txtBnkAddress2;
        protected System.Web.UI.WebControls.TextBox txtDeductStatus;
        protected System.Web.UI.WebControls.TextBox txtBnkAddress3;
        protected System.Web.UI.WebControls.TextBox txtBnkPIN;
        protected System.Web.UI.WebControls.TextBox txtRBIRefNo;
        protected System.Web.UI.WebControls.TextBox txtFZIP;
        protected System.Web.UI.WebControls.TextBox txtFPhone;
        protected System.Web.UI.WebControls.TextBox txtBillScheme;
        protected System.Web.UI.WebControls.TextBox txtCBankName;
        protected System.Web.UI.WebControls.TextBox txtCMICR;
        protected System.Web.UI.WebControls.TextBox txtPDFees;
        protected System.Web.UI.WebControls.TextBox txtPDDepositAmt;
        protected System.Web.UI.WebControls.TextBox txtPDRecepient;
        protected System.Web.UI.WebControls.TextBox txtPDDepoRecNo;
        protected System.Web.UI.WebControls.DropDownList lstPDPM;
        protected System.Web.UI.WebControls.TextBox txtPDCash;
        protected System.Web.UI.WebControls.TextBox txtPDChequeAmount;
        protected System.Web.UI.WebControls.TextBox txtPDChequeNumber;
        protected System.Web.UI.WebControls.TextBox txtPDBankName;
        protected System.Web.UI.WebControls.CheckBoxList ChklstDocumentRecieved;

        private eDPBOS.ConnectionManager oConnMngr = null;
        private eDPBOS.ConnectionManager oNSDLMngr = null;
        private eDPBOS.UserSession oUserSession = null;
        private System.Data.SqlClient.SqlConnection oSYSCon = null;
        private System.Data.SqlClient.SqlConnection oNSDLCon = null;
        protected System.Web.UI.HtmlControls.HtmlSelect lstStatementFrequency;
        protected System.Web.UI.HtmlControls.HtmlSelect lstCBankAccntType;
        protected System.Web.UI.HtmlControls.HtmlSelect lstBnkAccntType;
        protected System.Data.DataView oDVRequiredDocuments = null;
        protected System.Web.UI.WebControls.TextBox txtContactPerson;
        protected System.Web.UI.WebControls.DropDownList lstOccupation;
        protected System.Web.UI.HtmlControls.HtmlSelect lstAcctSubType;
        protected System.Web.UI.WebControls.TextBox txtAcctOpeningDate;
        protected System.Web.UI.HtmlControls.HtmlSelect lstAccntType;
        protected System.Web.UI.WebControls.TextBox txtARN;
        protected System.Web.UI.WebControls.TextBox txtCAddress2;
        protected System.Web.UI.WebControls.TextBox txtCAddress3;
        protected System.Web.UI.WebControls.TextBox txtCAddress4;
        protected System.Web.UI.WebControls.TextBox txtCPhone;
        protected System.Web.UI.WebControls.TextBox txtCPIN;
        protected System.Web.UI.WebControls.TextBox txtCAddress1;
        protected System.Web.UI.WebControls.TextBox txtLPhone;
        protected System.Web.UI.WebControls.TextBox txtEmail;
        protected System.Web.UI.WebControls.TextBox txtAlternateFirstHolderEmail;
        protected System.Web.UI.WebControls.TextBox txtLFax;
        protected System.Web.UI.WebControls.TextBox txtCBankAcctNumber;
        protected System.Web.UI.WebControls.TextBox txtIntroducerRefID;
        protected eDPBOS.NSDL.ClientAccounts oClientAccounts;
        protected System.Web.UI.HtmlControls.HtmlInputHidden mDataGridFilter;
        protected System.Web.UI.WebControls.TextBox txtCBankCode;
        protected System.Web.UI.HtmlControls.HtmlTable tblSignatories;
        //REQUIRED FOR PAGE BINDING 
        protected System.Data.DataView oDVBeneficiaryAccnt;
        protected System.Web.UI.HtmlControls.HtmlTable Tblerror;
        protected System.Web.UI.WebControls.TextBox txtSecHolderName;
        protected System.Web.UI.WebControls.TextBox txtTrdHolderName;
        protected System.Web.UI.WebControls.TextBox txtTrdFHName;
        protected System.Web.UI.WebControls.TextBox txtTrdPAN;
        protected System.Web.UI.WebControls.RadioButton optNone;
        protected System.Web.UI.WebControls.RadioButton optNominee;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optNomineeTable1;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optNomineeTable2;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optNomineeTable3;

        protected System.Web.UI.WebControls.RadioButton optGuardian;
        protected System.Web.UI.WebControls.TextBox txtSecFHName;
        protected System.Web.UI.WebControls.TextBox txtFFax;
        protected System.Web.UI.WebControls.TextBox txtFAddress3;
        protected System.Web.UI.WebControls.TextBox txtFAddress2;
        protected System.Web.UI.WebControls.TextBox txtFAddress1;
        protected System.Web.UI.HtmlControls.HtmlGenericControl errorDialog;
        protected System.Web.UI.WebControls.TextBox txtShortName;
        protected System.Web.UI.WebControls.TextBox txtBranch;
        protected System.Web.UI.WebControls.TextBox txtName;
        protected System.Web.UI.WebControls.TextBox txtHolderFHName;
        protected System.Web.UI.HtmlControls.HtmlImage imgClientSign;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdBranchSearch;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdDivBankSearch;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdBillScheme;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdPaymentBankBtn;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdAddSignatory;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdClientSearch;
        protected System.Web.UI.WebControls.TextBox txtNGName;
        protected System.Web.UI.WebControls.TextBox txtNGAddress1;
        protected System.Web.UI.WebControls.TextBox txtNGAddress2;
        protected System.Web.UI.WebControls.TextBox txtNGAddress3;
        protected System.Web.UI.WebControls.TextBox txtNGZIP;
        protected System.Web.UI.WebControls.DropDownList lstRelation;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdNomineeChange;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdNomineeDone;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdNomineeCancel;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdGroupSearch;
        protected System.Web.UI.WebControls.TextBox txtGroup;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdCopyDetails;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnStatusCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnGroupId;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSessionUser;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSelectedItem;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCommand;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnVoluntaryNonBSDA;
        protected System.Web.UI.WebControls.TextBox txtBranchCode;

        protected System.Data.DataView oDVRelations;
        protected System.Data.DataView oDVState;
        protected System.Data.DataView dpmState;

        protected System.Data.DataView oDVCountry;
        protected System.Data.DataView oDVMobileEmailRelation;
        protected System.Data.DataView oDVGSTState;

        protected System.Data.DataView oDVGReasonNonUpdate;

        protected System.Web.UI.HtmlControls.HtmlInputText txtRBIApprovalDate;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHolderDOB;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNomineeDOB;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkGetChargeBankDetails;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkGetDivBankDetails;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkRegisterOnly;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkonetimedeclaration;
        protected System.Web.UI.WebControls.Label lblMsgForm;
        protected System.Web.UI.WebControls.Label lblStatus;
        protected System.Web.UI.WebControls.Button cmdAddNew;
        protected System.Web.UI.WebControls.Label lblClient;
        protected System.Web.UI.WebControls.Label lblRegisterOnly;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCBranchName;
        protected System.Web.UI.WebControls.Button cmdUserAccount;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdSave;
        protected System.Web.UI.WebControls.Label lblTitle;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFaxIndemnity;
        protected System.Web.UI.WebControls.TextBox txtRelId;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdCRNSearch;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcType;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcSubType;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCopyToNGAddress;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGroupID;
        protected System.Web.UI.WebControls.CheckBox ChkSI;
        protected System.Web.UI.HtmlControls.HtmlInputText txtBillSchemeDesc;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCopyDivBank;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCopyToCAddress;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBnkBranchCode;
        protected System.Web.UI.WebControls.TextBox txtAcctClosureDate;
        protected System.Web.UI.WebControls.TextBox txtBeneficiaryStatus;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveDefaultValues;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPreviousTimeStamp;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDefaultValuesXml;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdClr;
        protected System.Web.UI.HtmlControls.HtmlGenericControl DIVStatus;
        protected System.Web.UI.HtmlControls.HtmlGenericControl DivAcOpen;
        protected System.Web.UI.HtmlControls.HtmlGenericControl DivAcClose;
        protected System.Web.UI.WebControls.TextBox txtSecMobileNo;
        protected System.Web.UI.WebControls.TextBox txtTrdEmailId;
        protected System.Web.UI.WebControls.TextBox txtAlternateThirdHolderEmail;
        protected System.Web.UI.WebControls.TextBox txtTrdMapinId;
        protected System.Web.UI.WebControls.TextBox txtTrdMobileNo;
        protected System.Web.UI.WebControls.TextBox txtSecEmailId;
        protected System.Web.UI.WebControls.TextBox txtAlternateSecondHolderEmail;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecSMSFlag;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkTrdSMSFlag;
        protected System.Web.UI.WebControls.TextBox txtFstMobileNo;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFstSMSFlag;
        protected System.Web.UI.WebControls.TextBox txtFstMapinId;
        protected System.Web.UI.WebControls.TextBox txtMinorNomGrdName;
        protected System.Web.UI.WebControls.TextBox txtMinorNomGrdAdd1;
        protected System.Web.UI.WebControls.TextBox txtMinorNomGrdAdd2;
        protected System.Web.UI.WebControls.TextBox txtMinorNomGrdAdd3;
        protected System.Web.UI.WebControls.TextBox txtMinorNomGrdPIN;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBoStatus;
        protected System.Web.UI.HtmlControls.HtmlSelect lstAddressPref;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecondHolderPanNo;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThirdHolderPanNo;
        protected System.Web.UI.WebControls.Label lblWarnigs;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefNo;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkWarnings;
        protected System.Web.UI.HtmlControls.HtmlGenericControl divClientList;
        private bool bSessionExpired = false;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkPOAFlag;
        protected System.Web.UI.WebControls.TextBox txtSecPAN;
        protected System.Web.UI.WebControls.TextBox txtSecMapinId;
        protected System.Web.UI.WebControls.TextBox txtSecAddrBuild;
        protected System.Web.UI.WebControls.TextBox txtSecStreet;
        protected System.Web.UI.WebControls.TextBox txtSecLocality;
        protected System.Web.UI.WebControls.TextBox txtSecPin;
        protected System.Web.UI.WebControls.TextBox txtSecPhone;
        protected System.Web.UI.WebControls.TextBox txtThrdAddrBuild;
        protected System.Web.UI.WebControls.TextBox txtThrdStreet;
        protected System.Web.UI.WebControls.TextBox txtThrdlocality;
        protected System.Web.UI.WebControls.TextBox txtThrdPin;
        protected System.Web.UI.WebControls.TextBox txtThrdPhone;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBenfStatusCode;
        protected System.Web.UI.WebControls.Button cmdRelase;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSrchClientID;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdGo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnReleaseString;
        public string client_mode = "";
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdKYCCompliance;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecHldrGetCoAddress;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ckhSecGetParAddress;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThrdHldrGetCoAddress;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ckhThrdGetParAddress;
        protected System.Web.UI.HtmlControls.HtmlInputText txtBusinessNature;
        protected System.Web.UI.HtmlControls.HtmlSelect lstFinancialStatus;
        protected System.Web.UI.HtmlControls.HtmlSelect lstFinancialStatusSecondHolder;
        protected System.Web.UI.HtmlControls.HtmlSelect lstFinancialStatusThirdHolder;
        protected System.Web.UI.WebControls.TextBox txtNatureOfBusiness;
        protected System.Web.UI.HtmlControls.HtmlButton cmdBusinessNatureHelp;
        protected System.Web.UI.HtmlControls.HtmlInputButton Button1;
        protected System.Web.UI.HtmlControls.HtmlTableRow rowNegativeNDtls;
        protected System.Web.UI.HtmlControls.HtmlTable pnlNegativeNDtls;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkNegativeNomination;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNegativeNRemark;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientId;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdViewreport;
        protected System.Web.UI.HtmlControls.HtmlInputHidden RptXml;
        protected System.Web.UI.HtmlControls.HtmlInputHidden ExportType;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBankAcctNoChkMsg;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientMode;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optActualIPV;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optWebCamIPV;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkIPVPerformed;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdViewIPV;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSIExecDate;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkStaffAcct;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkHouseAcct;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSuspBackground;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCircTrading;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkAcctClosetoEstablishEntities;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkOthers;
        protected System.Web.UI.HtmlControls.HtmlTextArea txtPMLARemarks;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optMale;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optFemale;
        protected System.Web.UI.WebControls.CheckBoxList ChkSpecialAcct;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optNotApplicable;
        protected System.Web.UI.HtmlControls.HtmlSelect lstCompression;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSignPDFDigitally;
        protected System.Web.UI.HtmlControls.HtmlSelect lstReportFormat;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkEncPDFWithPWD;
        protected System.Web.UI.HtmlControls.HtmlSelect lstGroup;
        protected System.Web.UI.HtmlControls.HtmlTable tblPMLA;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDPMVersion;
        protected System.Web.UI.HtmlControls.HtmlTable tblPOADetails;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdAddPOADetails;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPOARefNo;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThirdHolderAuthFlag;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFirstHolderAuthFlag;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecondHolderAuthFlag;
        protected System.Web.UI.WebControls.TextBox txtIFSC;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCommodityFlag;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnInwardMandetory;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDocTypeCode;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdDivIFSCSearch;
        protected System.Web.UI.HtmlControls.HtmlTable tblEmailDetails;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSeniorCitizenAge;
        protected System.Web.UI.WebControls.Label lblSigFilePath;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefNoPOA;


        public string QryStringClientMode = "";
        int sRefNo = 0;
        string isAadharRefForCosmos = "";
        protected System.Web.UI.HtmlControls.HtmlInputText txtFranchiseCode;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchFranchise;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSigRefNo;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkBSDA;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkRGESS;
        protected System.Web.UI.WebControls.CheckBox chkCCF;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAadharIdFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAdhar;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAadharIdSecondHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAadharIdThirdHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCustIdFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCustIdSecondHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCustIdThirdHolder;
        protected System.Web.UI.HtmlControls.HtmlTableRow trCBSDetails;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFirstEmailRTA;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecondEmailRTA;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThirdEmailRTA;
        protected System.Web.UI.WebControls.CheckBox chkPledge;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHufName;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton chkDisBookLater;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton chkDisBookNow;
        //protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFATCACitizenShip;
        //protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFATCAGreenCard;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFATCAIncome;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optHighRisk;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optMediumRisk;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optLowRisk;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ChkEStatement;
        protected System.Web.UI.WebControls.DropDownList ddlFAddress4;
        protected System.Web.UI.WebControls.DropDownList ddlNGAddress4;
        protected System.Web.UI.WebControls.DropDownList ddlBnkAddress4;
        protected System.Web.UI.WebControls.DropDownList ddlMinorNomGrdAdd4;
        protected System.Web.UI.WebControls.DropDownList ddlSecCity;
        protected System.Web.UI.WebControls.DropDownList ddlThrdCity;
        protected System.Web.UI.WebControls.DropDownList ddlLAddress4;
        protected System.Web.UI.WebControls.DropDownList ddlCAddress4;
        protected System.Web.UI.WebControls.TextBox txtFAddress4;
        protected System.Web.UI.WebControls.TextBox txtSecCity;
        protected System.Web.UI.WebControls.TextBox txtThrdCity;
        protected System.Web.UI.WebControls.TextBox txtNGAddress4;
        protected System.Web.UI.WebControls.TextBox txtMinorNomGrdAdd4;
        protected System.Web.UI.WebControls.TextBox txtBnkAddress4;
        protected System.Web.UI.WebControls.TextBox txtITPANo;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFirstHolderPanNo1;
        protected System.Web.UI.WebControls.TextBox txtITPANo1;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFirstHolderPanNo;
        protected System.Web.UI.WebControls.TextBox txtMinorHldrNomName;
        protected System.Web.UI.WebControls.TextBox txtMinorHldrNomAdd1;
        protected System.Web.UI.WebControls.TextBox txtMinorHldrNomAdd2;
        protected System.Web.UI.WebControls.TextBox txtMinorHldrNomAdd3;
        protected System.Web.UI.WebControls.TextBox txtMinorHldrNomAdd4;
        protected System.Web.UI.WebControls.DropDownList ddlMinorHldrNomAdd4;
        protected System.Web.UI.WebControls.TextBox txtMinorHldrNomPIN;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkMinor;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkMinorHldrNominee;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCareOfAdd;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCopyToMHNAddress;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCopyToCorrAddress;
        protected System.Web.UI.WebControls.DropDownList ddlLCountry;
        protected System.Web.UI.WebControls.DropDownList ddlFCountry;
        protected System.Web.UI.WebControls.DropDownList ddlSecCountry;
        protected System.Web.UI.WebControls.DropDownList ddlThrdCountry;
        //protected System.Web.UI.WebControls.DropDownList ddlNGCountry;
        protected System.Web.UI.WebControls.DropDownList ddlMinorNomGrdCountry;
        //protected System.Web.UI.WebControls.DropDownList ddlMinorHldrNomCountry;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCSC;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecHldrDOB;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTrdHldrDOB;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFstFamilyFlagMobile;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFstFamilyFlagEmail;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkAddressProofNotReceived;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkPositiveConfirmation;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecFamilyFlagMobile;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecFamilyFlagEmail;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkTrdFamilyFlagMobile;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkTrdFamilyFlagEmail;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSARALFlag;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkEstatementFlag;
        protected System.Web.UI.WebControls.DropDownList ddlFirstHolderMobileRelation;
        protected System.Web.UI.WebControls.DropDownList ddlFirstHolderEmailRelation;
        protected System.Web.UI.WebControls.TextBox txtFirstHolderMobileName;
        protected System.Web.UI.WebControls.TextBox txtFirstHolderEmailName;
        protected System.Web.UI.WebControls.TextBox txtFirstHolderMobilePAN;
        protected System.Web.UI.WebControls.TextBox txtFirstHolderEmailPAN;
        protected System.Web.UI.WebControls.DropDownList ddlSecondHolderMobileRelation;
        protected System.Web.UI.WebControls.TextBox txtSecondHolderMobileName;
        protected System.Web.UI.WebControls.TextBox txtSecondHolderMobilePAN;
        protected System.Web.UI.WebControls.DropDownList ddlSecondHolderEmailRelation;
        protected System.Web.UI.WebControls.TextBox txtSecondHolderEmailName;
        protected System.Web.UI.WebControls.TextBox txtSecondHolderEmailPAN;
        protected System.Web.UI.WebControls.DropDownList ddlThirdHolderMobileRelation;
        protected System.Web.UI.WebControls.TextBox txtThirdHolderMobileName;
        protected System.Web.UI.WebControls.TextBox txtThirdHolderMobilePAN;
        protected System.Web.UI.WebControls.DropDownList ddlThirdHolderEmailRelation;
        protected System.Web.UI.WebControls.TextBox txtThirdHolderEmailName;
        protected System.Web.UI.WebControls.TextBox txtThirdHolderEmailPAN;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDuplicateEmailMobileMsg;

        // Added by Chandni On 29-09-2016
        protected System.Web.UI.WebControls.TextBox txtFirstNomineeSharePercentage;
        protected System.Web.UI.WebControls.TextBox txtFirstNomineeMobileNo;
        protected System.Web.UI.WebControls.TextBox txtFirstNomineePhoneNo;
        protected System.Web.UI.WebControls.TextBox txtFirstNomineeFax;
        protected System.Web.UI.WebControls.TextBox txtFirstNomineeEmailId;
        protected System.Web.UI.WebControls.TextBox txtFirstNomineeAadhar;
        protected System.Web.UI.WebControls.TextBox txtFirstNomineePan;
        protected System.Web.UI.WebControls.TextBox txtFirstNomineeBankAcctNo;
        protected System.Web.UI.WebControls.TextBox txtFirstNomineeBankAcctName;
        protected System.Web.UI.WebControls.TextBox txtFirstNomineeBankCode;
        protected System.Web.UI.WebControls.TextBox txtFirstNomineeClientId;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlFirstNomineeBankAcctType;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSharePercentageEqualityFlag;
        protected System.Web.UI.WebControls.TextBox txtFirstMinorNomineeGuardianMobile;
        protected System.Web.UI.WebControls.TextBox txtFirstMinorNomineeGuardianPhone;
        protected System.Web.UI.WebControls.TextBox txtFirstMinorNomineeGuardianFax;
        protected System.Web.UI.WebControls.TextBox txtFirstMinorNomineeGuardianEmail;
        protected System.Web.UI.WebControls.TextBox txtFirstMinorNomineeGuardianAadhar;
        protected System.Web.UI.WebControls.TextBox txtFirstMinorNomineeGuardianPan;
        protected System.Data.DataView secoDVRelations;
        protected System.Data.DataView thirdoDVRelations;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeName;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeAddress1;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeAddress2;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeAddress3;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeAddress4;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineePin;
        protected System.Web.UI.WebControls.DropDownList ddlSecondNomineeRelationshipCode;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecondNomineeIsMinor;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecondNomineeDob;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeSharePercentage;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeMobileNo;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineePhoneNo;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeFax;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeEmailId;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeAadhar;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineePan;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeBankAcctNo;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeBankAcctName;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlSecondNomineeBankAcctType;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeBankCode;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeClientId;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFirstSecondGuardianSameFlag;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSameGuardianFlagSecondNominee;
        protected System.Web.UI.WebControls.TextBox txtSecondMinorNomineeGuardianName;
        protected System.Web.UI.WebControls.TextBox txtSecondMinorNomineeGuardianAddr1;
        protected System.Web.UI.WebControls.TextBox txtSecondMinorNomineeGuardianAddr2;
        protected System.Web.UI.WebControls.TextBox txtSecondMinorNomineeGuardianAddr3;
        protected System.Web.UI.WebControls.TextBox txtSecondMinorNomineeGuardianAddr4;
        protected System.Web.UI.WebControls.TextBox txtSecondMinorNomineeGuardianPin;
        protected System.Web.UI.WebControls.TextBox txtSecondMinorNomineeGuardianMobile;
        protected System.Web.UI.WebControls.TextBox txtSecondMinorNomineeGuardianPhone;
        protected System.Web.UI.WebControls.TextBox txtSecondMinorNomineeGuardianFax;
        protected System.Web.UI.WebControls.TextBox txtSecondMinorNomineeGuardianEmail;
        protected System.Web.UI.WebControls.TextBox txtSecondMinorNomineeGuardianAadhar;
        protected System.Web.UI.WebControls.TextBox txtSecondMinorNomineeGuardianPan;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeName;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeAddress1;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeAddress2;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeAddress3;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeAddress4;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineePin;
        protected System.Web.UI.WebControls.DropDownList ddlThirdNomineeRelationshipCode;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThirdNomineeIsMinor;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeDob;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeSharePercentage;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeMobileNo;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineePhoneNo;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeFax;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeEmailId;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeAadhar;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineePan;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeBankAcctNo;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeBankAcctName;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlThirdNomineeBankAcctType;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeBankCode;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeClientId;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFirstThirdGuardianSameFlag;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSameGuardianFlagThirdNominee;
        protected System.Web.UI.WebControls.TextBox txtThirdMinorNomineeGuardianName;
        protected System.Web.UI.WebControls.TextBox txtThirdMinorNomineeGuardianAddr1;
        protected System.Web.UI.WebControls.TextBox txtThirdMinorNomineeGuardianAddr2;
        protected System.Web.UI.WebControls.TextBox txtThirdMinorNomineeGuardianAddr3;
        protected System.Web.UI.WebControls.TextBox txtThirdMinorNomineeGuardianAddr4;
        protected System.Web.UI.WebControls.TextBox txtThirdMinorNomineeGuardianPin;
        protected System.Web.UI.WebControls.TextBox txtThirdMinorNomineeGuardianMobile;
        protected System.Web.UI.WebControls.TextBox txtThirdMinorNomineeGuardianPhone;
        protected System.Web.UI.WebControls.TextBox txtThirdMinorNomineeGuardianFax;
        protected System.Web.UI.WebControls.TextBox txtThirdMinorNomineeGuardianEmail;
        protected System.Web.UI.WebControls.TextBox txtThirdMinorNomineeGuardianAadhar;
        protected System.Web.UI.WebControls.TextBox txtThirdMinorNomineeGuardianPan;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ChkFirstNomineePan;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ChkSecondNomineePan;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThirdNomineePanNo;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ChkFirstNomineeGrdPan;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ChkSecNomineeGrdPan;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ChkThrdNomineeGrdPan;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdCopyDetailsBO;
        //Added By Chandani on 9-1-2017

        protected System.Web.UI.WebControls.TextBox txtFatcaCountryofBirth;
        protected System.Web.UI.WebControls.TextBox txtFatcaPlaceofBirth;
        protected System.Web.UI.WebControls.TextBox txtTINCountry;
        protected System.Web.UI.WebControls.TextBox txtTINNo;
        protected System.Web.UI.WebControls.TextBox txtTINType;
        //Added by kiran on 30/3/2019


        protected System.Web.UI.HtmlControls.HtmlInputText txtVIDfirstholder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtVIDsecondholder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdMinorNomineeGuardianVID;
        protected System.Web.UI.HtmlControls.HtmlInputText txtVIDthiredholder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtVIDfirstnominee;
        protected System.Web.UI.HtmlControls.HtmlInputText txtFirstMinorNomineeGuardianVID;
        protected System.Web.UI.HtmlControls.HtmlInputText txtVIDSecondnominee;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecondMinorNomineeGuardianVID;
        protected System.Web.UI.HtmlControls.HtmlInputText txtVIDThirednominee;

        //
        //added by kiran on 28/06/2019
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optMaleKarta;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optFemaleKarta;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNameOfKarta;
        protected System.Web.UI.HtmlControls.HtmlInputText txtkartaFathersName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtkartaPAN;
        protected System.Web.UI.HtmlControls.HtmlInputText txtkartaAdhar;
        protected System.Web.UI.HtmlControls.HtmlInputText txtkartaDateofBirth;
        protected System.Web.UI.HtmlControls.HtmlInputText txtKartaAdharVaultno;
        protected System.Web.UI.HtmlControls.HtmlInputText txtKartaVID;

        //end
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecHldrFATCAIncome;
        protected System.Web.UI.WebControls.TextBox txtSecHldeFatcaCountryofBirth;
        protected System.Web.UI.WebControls.TextBox txtSecHlderFatcaPlaceofBirth;
        protected System.Web.UI.WebControls.TextBox txtSechlderTINCountry;
        protected System.Web.UI.WebControls.TextBox txtSecHldrTINNo;
        protected System.Web.UI.WebControls.TextBox txtSecHlderTINType;

        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkTrdHldrFATCAIncome;
        protected System.Web.UI.WebControls.TextBox txtTrdHldrFatcaCountryofBirth;
        protected System.Web.UI.WebControls.TextBox txtTrdHlderFatcaPlaceofBirth;
        protected System.Web.UI.WebControls.TextBox txtTrdHldrTINCountry;
        protected System.Web.UI.WebControls.TextBox txtTrdHldrTINNo;
        protected System.Web.UI.WebControls.TextBox txtTrdHldrTINType;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdChargeBankClear;
        //End
        protected System.Web.UI.HtmlControls.HtmlInputText txtKYCRefNo1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtKYCRefNo2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtKYCRefNo3;
        protected System.Web.UI.WebControls.DropDownList ddlFState;
        protected System.Web.UI.HtmlControls.HtmlInputText txt1stHldGSTIN;

        protected System.Web.UI.HtmlControls.HtmlInputText txtNameAsAadharFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAadharVaultRefFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkShareAadharDetailsFrstHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNameAsAadharSecHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAadharVaultRefSecHolder;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkShareAadharDetailsSecHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNameAsAadharThrdHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAadharVaultRefThrdHolder;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkShareAadharDetailsThrdHolder;

        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optSecHldrMale;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optSecHldrFemale;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optSecHldrNotApplicable;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optThrdHldrMale;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optThrdHldrFemale;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optThrdHldrNotApplicable;

        protected System.Web.UI.HtmlControls.HtmlInputText txtUPID;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNoOfMembers;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkAncestralflg;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFrstHldrAadharAuthUIDAI;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecHldrAadharAuthUIDAI;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThrdHldrAadharAuthUIDAI;
        protected System.Web.UI.WebControls.DropDownList ddlFrstHldrReasonofAdhrNonupdate;
        protected System.Web.UI.WebControls.DropDownList ddlSecHldrReasonofAdhrNonupdate;
        protected System.Web.UI.WebControls.DropDownList ddlthrdHldrReasonofAdhrNonupdate;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdAddCoparcener;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCorpRefNo;
        protected System.Web.UI.HtmlControls.HtmlTable tblCoparcener;

        protected System.Web.UI.WebControls.TextBox txtFirstNomineeVaultRefNumber;
        protected System.Web.UI.WebControls.TextBox txtSecondNomineeVaultRefNumber;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeVaultRefNumber;
        protected System.Web.UI.WebControls.TextBox txtFirstMinorNomineeGuardianVaultRefNo;
        protected System.Web.UI.WebControls.TextBox txtSecondMinorNomineeGuardianVaultRefNo;
        protected System.Web.UI.WebControls.TextBox txtThirdMinorNomineeGuardianVaultRefNo;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenSecondHolder;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenThirdHolder;

        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenKarta;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharKarta;

        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenFirstNominee;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenSecondNominee;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenThirdNominee;

        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenFirstMinorNomineeGur;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenSecondMinorNomineeGur;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenThirdMinorNomineeGuar;

        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharSecondHolder;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharThirdHolder;

        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharFirstNominee;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharSecondNominee;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharThirdNominee;

        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharFirstMinorNomineeGur;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharSecondMinorNomineeGur;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharThirdMinorNomineeGuar;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrenttab;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrentNominee;
        int sSigRefNo = 0;
        bool MaskedFields = false;
        public const string DP_IBL = "IN300159";
        protected System.Web.UI.WebControls.Label lblFormationDate;
        protected System.Web.UI.HtmlControls.HtmlTableRow NameAsAadharFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlTableRow ShareAadharDetailsFrstHolder;
        protected System.Web.UI.HtmlControls.HtmlTableRow AadharVaultRefFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlTableRow NameAsAadharSecHolder;
        protected System.Web.UI.HtmlControls.HtmlTableRow ShareAadharDetailsSecHolder;
        protected System.Web.UI.HtmlControls.HtmlTableRow AadharVaultRefSecHolder;
        protected System.Web.UI.HtmlControls.HtmlTableRow NameAsAadharThrdHolder;
        protected System.Web.UI.HtmlControls.HtmlTableRow ShareAadharDetailsThrdHolder;
        protected System.Web.UI.HtmlControls.HtmlTableRow AadharVaultRefThrdHolder;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdDivIFSCSearchFirstNominee;
        protected System.Web.UI.HtmlControls.HtmlSelect cmbAddressesSameAs1;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnSecondNomineeChange;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnSecondNomineeDone;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnSecondNomineeCancel;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCopyToNG2Address;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdDivIFSCSearchSecondNominee;
        protected System.Web.UI.HtmlControls.HtmlSelect cmbAddressesSameAs2;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnThirdNomineeChange;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnThirdNomineeDone;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnThirdNomineeCancel;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCopyToNG3Address;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdDivIFSCSearchThirdNominee;
        protected System.Web.UI.HtmlControls.HtmlSelect cmbAddressesSameAs3;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkNonVoluntaryBSDA;
        protected System.Web.UI.HtmlControls.HtmlTableRow trVIDfirstholder;
        protected System.Web.UI.HtmlControls.HtmlTableRow VIDsecondholder;
        protected System.Web.UI.HtmlControls.HtmlTableRow trVIDthiredholder;
		protected System.Web.UI.WebControls.Label LblHUFName;
		protected System.Web.UI.WebControls.Label lblNameofKarata;
		protected System.Web.UI.WebControls.Label lblNameofkartaRequired;
		protected System.Web.UI.WebControls.Label lblFathersnameofkarat;
		protected System.Web.UI.WebControls.Label lblgenderkarta;
		protected System.Web.UI.WebControls.Label lblkartaMale;
		protected System.Web.UI.WebControls.Label lblKartaFeMale;
		protected System.Web.UI.WebControls.Label lblGenderofKaratReq;
		protected System.Web.UI.WebControls.Label lbldateofbirthofkarta;
		protected System.Web.UI.WebControls.Label lbldateofBirthRequired;
		protected System.Web.UI.WebControls.Label lblPAN;
		protected System.Web.UI.WebControls.Label lblPANofKartaReq;
		protected System.Web.UI.WebControls.Label LblAdhar;
		protected System.Web.UI.WebControls.Label lbladharvault;
		protected System.Web.UI.WebControls.Label lblVID;
        public const string DP_Kotak = "IN300214";
        #endregion
        #region Web Form Designer generated code
        override protected void OnInit(EventArgs e)
        {
            InitializeComponent();
            base.OnInit(e);
        }

        private void InitializeComponent()
        {
			this.txtCAddress1.TextChanged += new System.EventHandler(this.txtCAddress1_TextChanged);
			this.cmdUserAccount.Click += new System.EventHandler(this.cmdUserAccount_Click);
			this.cmdRelase.Click += new System.EventHandler(this.cmdRelase_Click);
			this.cmdAddNew.Click += new System.EventHandler(this.cmdAddNew_Click);
			this.cmdViewreport.ServerClick += new System.EventHandler(this.cmdViewreport_ServerClick);
			this.btnGetTokenFirstHolder.ServerClick += new System.EventHandler(this.btnGetTokenFirstHolder_ServerClick);
			this.btnGetAadharFirstHolder.ServerClick += new System.EventHandler(this.btnGetAadharFirstHolder_ServerClick);
			this.btnGetTokenKarta.ServerClick += new System.EventHandler(this.btnGetTokenKarta_ServerClick);
			this.btnGetAadharKarta.ServerClick += new System.EventHandler(this.btnGetAadharKarta_ServerClick);
			this.btnGetTokenSecondHolder.ServerClick += new System.EventHandler(this.btnGetTokenSecondHolder_ServerClick);
			this.btnGetAadharSecondHolder.ServerClick += new System.EventHandler(this.btnGetAadharSecondHolder_ServerClick);
			this.btnGetTokenThirdHolder.ServerClick += new System.EventHandler(this.btnGetTokenThirdHolder_ServerClick);
			this.btnGetAadharThirdHolder.ServerClick += new System.EventHandler(this.btnGetAadharThirdHolder_ServerClick);
			this.btnGetTokenFirstNominee.ServerClick += new System.EventHandler(this.btnGetTokenFirstNominee_ServerClick);
			this.btnGetAadharFirstNominee.ServerClick += new System.EventHandler(this.btnGetAadharFirstNominee_ServerClick);
			this.btnGetTokenFirstMinorNomineeGur.ServerClick += new System.EventHandler(this.btnGetTokenFirstMinorNomineeGur_ServerClick);
			this.btnGetAadharFirstMinorNomineeGur.ServerClick += new System.EventHandler(this.btnGetAadharFirstMinorNomineeGur_ServerClick);
			this.btnGetTokenSecondNominee.ServerClick += new System.EventHandler(this.btnGetTokenSecondNominee_ServerClick);
			this.btnGetAadharSecondNominee.ServerClick += new System.EventHandler(this.btnGetAadharSecondNominee_ServerClick);
			this.btnGetTokenSecondMinorNomineeGur.ServerClick += new System.EventHandler(this.btnGetTokenSecondMinorNomineeGur_ServerClick);
			this.btnGetAadharSecondMinorNomineeGur.ServerClick += new System.EventHandler(this.btnGetAadharSecondMinorNomineeGur_ServerClick);
			this.btnGetTokenThirdNominee.ServerClick += new System.EventHandler(this.btnGetTokenThirdNominee_ServerClick);
			this.btnGetAadharThirdNominee.ServerClick += new System.EventHandler(this.btnGetAadharThirdNominee_ServerClick);
			this.btnGetTokenThirdMinorNomineeGuar.ServerClick += new System.EventHandler(this.btnGetTokenThirdMinorNomineeGuar_ServerClick);
			this.btnGetAadharThirdMinorNomineeGuar.ServerClick += new System.EventHandler(this.btnGetAadharThirdMinorNomineeGuar_ServerClick);
			this.cmdGo.ServerClick += new System.EventHandler(this.cmdGo_ServerClick);
			this.cmdSave.ServerClick += new System.EventHandler(this.cmdSave_ServerClick);
			this.cmdSaveDefaultValues.ServerClick += new System.EventHandler(this.cmdSaveDefaultValues_ServerClick);
			this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);
			this.PreRender += new System.EventHandler(this.Page_PreRender);

		}
        #endregion
        #region Events
        private void Page_Unload(object sender, System.EventArgs e)
        {
            oConnMngr.ReleaseDBConnection();

        }



        private void Page_PreRender(object sender, System.EventArgs e)
        {
            this.txtBillScheme.Attributes["onchange"] = "txtBillScheme_onChange();";
            this.txtName.Attributes["onchange"] = "txtName_OnChange();";
            txtShortName.Attributes["onchange"] = "txtShortName_OnChange();";
            this.txtHolderFHName.Attributes["onchange"] = "txtHolderFHName_OnChange();";
            this.txtContactPerson.Attributes["onchange"] = "txtContactPerson_OnChange();";
            this.txtSecHolderName.Attributes["onchange"] = "txtSecHolderName_OnChange();";
            this.txtSecFHName.Attributes["onchange"] = "txtSecFHName_OnChange();";
            this.txtTrdHolderName.Attributes["onchange"] = "txtTrdHolderName_OnChange();";
            this.txtTrdFHName.Attributes["onchange"] = "txtTrdFHName_OnChange();";
            this.txtBnkName.Attributes["onchange"] = "txtBnkName_OnChange();";
            this.txtNameAsAadharFirstHolder.Attributes["onchange"] = "txtNameAsAadharFirstHolder_OnChange();";
            this.txtNameAsAadharSecHolder.Attributes["onchange"] = "txtNameAsAadharSecHolder_OnChange();";
            this.txtNameAsAadharThrdHolder.Attributes["onchange"] = "txtNameAsAadharThrdHolder_OnChange();";
            //this.txtAadharIdFirstHolder.Attributes["onchange"] = "txtAadharIdFirstHolder_OnChange();";
            //this.txtAadharIdSecondHolder.Attributes["onchange"] = "txtAadharIdSecondHolder_OnChange();";
            //this.txtAadharIdThirdHolder.Attributes["onchange"] = "txtAadharIdThirdHolder_OnChange();";
            this.cmdAddNew.Attributes["onclick"] = "return cmdAddNew_onClick();";
            this.cmdRelase.Attributes.Add("onclick", "return cmdRelease_OnClick();");

            if (bSessionExpired)
            {
                string sClientScript;
                sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT", sClientScript);
            }
        }

        private void Page_Load(object sender, System.EventArgs e)
        {
            txtBnkName.Attributes.Add("readonly", "readonly");
            txtCBankCode.Attributes.Add("readonly", "readonly");
            txtCBankName.Attributes.Add("readonly", "readonly");
            txtCMICR.Attributes.Add("readonly", "readonly");
            txtCBankCode.Attributes.Add("readonly", "readonly");
            txtCBranchName.Attributes.Add("readonly", "readonly");

            #region Default value set 
            string script = "";
            string sXMLdefaults = "";
            try
            {
                //*LOAD DEFAULT VALUE XML FOR THE PAGE*/
                System.Xml.XmlDocument XmlDefault = new XmlDocument();
                string file = Request.PhysicalApplicationPath + "NSDL/Resources/XML/DefaultValues.xml";

                XmlDefault.Load(file);
                XmlNodeList DefaultList = XmlDefault.GetElementsByTagName("NsdlInvAcct");

                for (int i = 0; i < DefaultList.Count; i++)
                {

                    sXMLdefaults = sXMLdefaults + DefaultList[i].OuterXml;
                }
                script += "<xml id='XMLDefaultValues'>";
                script += sXMLdefaults;
                script += "</xml>";

            }
            catch (Exception ex)
            {
                Trace.Warn(ex.Message.ToString());
                script += "<xml id='XMLDefaultValues'>";
                script += "<NsdlInvAcct>";
                script += "<CONTROL>";
                script += "<NAME>NONE</NAME>";
                script += "<VALUE>NONE</VALUE>";
                script += "<TYPE>SELECT</TYPE>";
                script += "</CONTROL>";
                script += "</NsdlInvAcct>";
                script += "</xml>";
            }
            finally
            {
                this.RegisterClientScriptBlock("xmlDefaultValues", script);
            }
            #endregion
            oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString()
                , Application["SYS_DATABASE"].ToString());
            oNSDLMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString()
                , Application["NSDL_DATABASE"].ToString());
            oUserSession = (UserSession)Session["USER_SESSION"];

            cmdRelase.Visible = false;
            txtSrchClientID.Visible = false;
            cmdGo.Visible = false;
            cmdViewreport.Disabled = true;

            this.txtMinorNomGrdName.Attributes.Add("onchange", "txtMinorNomGrdName_onChange()");
            this.txtMinorNomGrdAdd4.Attributes.Add("onchange", "txtMinorNomGrdAdd4_onChange()");
            this.txtNGName.Attributes.Add("onchange", "txtNGName_onChange()");
            this.txtNGAddress4.Attributes.Add("onchange", "txtNGAddress4_onChange()");
            this.txtFAddress4.Attributes.Add("onchange", "txtFAddress4_onChange()");
            this.txtLAddress4.Attributes.Add("onchange", "txtLAddress4_onChange()");
            this.txtSecCity.Attributes.Add("onchange", "txtSecCity_onChange()");
            this.txtThrdCity.Attributes.Add("onchange", "txtThrdCity_onChange()");
            this.lstPDPM.Attributes.Add("onchange", "lstPDPM_onChange()");
            this.lstRelation.Attributes.Add("onchange", "lstRelation_onChange()");
            this.txtBranchCode.Attributes.Add("onchange", "txtBranch_code_onChange()");

            if (oUserSession == null)
            {
                oSYSCon = oConnMngr.GetDefaultDBConnection();
                oNSDLCon = oNSDLMngr.GetDefaultDBConnection();

                bSessionExpired = true;
                return;
            }
            else
            {
                oSYSCon = oConnMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());
                oNSDLCon = oNSDLMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());
                eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
                oUser.DataConnection = this.oSYSCon;
                oUser.Initilize();
                if (!oUser.UpdateUserSession(ref oUserSession))
                    Session["USER_SESSION"] = oUserSession;
            }
            oConnMngr.ClearError();


            if (oSYSCon == null)
            {
                oConnMngr.ReleaseDBConnection();
                return;
            }
            outXmlForBeneficiaryAcctTypes();

            Trace.Warn("in Load");

            /***
			AccountManager oAM = new AccountManager();
			// bind document check list 
			oDVRequiredDocuments = oAM.GetRequiredDocuments("00","1","3") ;
			this.ChklstDocumentRecieved.DataSource =  oDVRequiredDocuments ;
			this.ChklstDocumentRecieved.DataBind();  
	
			 ArrayList SelectedDocuments  = new ArrayList(); 
			 SelectedDocuments = oAM.GetRcvdDocuments("108217","00","1","3");
			
			//ArrayList DocumentRecieved    
			//if ( oAcct.DocumentRecievedLocked)
			//{				
			//	this.ChklstDocumentRecieved.Enabled = false ; 				
			//}
			//else
			//{
			//	if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
			//	{
			//		this.ChklstDocumentRecieved.Enabled = false ; 	
			//	}
			//}
			foreach (ListItem document in ChklstDocumentRecieved.Items)
			{
				foreach(string DocumentCode in SelectedDocuments)
				{
					if (document.Value.ToString().CompareTo(DocumentCode)==0 )
					{
						document.Selected = true ;
					}
				}				
			}
			
			**/
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            oBOmaster.dataConnection = this.oNSDLCon;
            string strDPMVersion = oBOmaster.getKeyValue("DPM_VERSION").Trim();
            hdnDPMVersion.Value = strDPMVersion;
            hdnSeniorCitizenAge.Value = oBOmaster.getKeyValue("SENIOR_CITIZEN_AGE_IN_DAYS").Trim();
            isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");

            // this is to handle new account entry mode
            if (Request.QueryString["CLIENT_MODE"] != null)
            {
                Trace.Warn("Request.QueryString [CLIENT_MODE : " + Request.QueryString["CLIENT_MODE"]);
                this.hdnClientMode.Value = Request.QueryString["CLIENT_MODE"].ToString().Trim();
                QryStringClientMode = Request.QueryString["CLIENT_MODE"];
                client_mode = Request.QueryString["CLIENT_MODE"];
                client_mode = client_mode.Substring(client_mode.LastIndexOf("_") + 1, ((client_mode.Length - 1) - client_mode.LastIndexOf("_")));

                AccountManager acMngr = new AccountManager();
                acMngr.dataConnectionNSDL = this.oNSDLCon;

                string AccountId = Request.QueryString["ACCT_ID"];

                /* chage to Delete Cancle Accounts from Tmp Tables */
                if (client_mode == "EXST")
                {
                    IndAccount oCancleAcct = new IndAccount();
                    oCancleAcct.DPMVersion = hdnDPMVersion.Value;
                    oCancleAcct.dataConnectionNSDL = this.oNSDLCon;
                    oCancleAcct.AcctID = AccountId;
                    oCancleAcct.UpdateCancelledAccts();
                }

                /* chage to Delete Cancle Accounts from Tmp Tables Ends Here */

                if (acMngr.IsClientInTempTable(AccountId))
                    client_mode = "NEW";
                else
                    client_mode = "EXST";
            }
            else
                client_mode = "NEW";

            Trace.Warn("client_mode : " + client_mode);


            if (!Page.IsPostBack)
            {
                // this binds masters' values with control. Page maintains in view state.
                string sOpId = Request.QueryString["OP_ID"];
                string sAcctId = Request.QueryString["ACCT_ID"];
                string sBoStatus = Request.QueryString["STATUS"];
                string client = Request.QueryString["CLIENT_MODE"];
                


                if (sBoStatus == null || sBoStatus.Trim() == "")
                    sBoStatus = "0";

                Trace.Warn("sBoStatus : " + sBoStatus);
                this.hdnBoStatus.Value = sBoStatus;

                this.chkWarnings.Style["display"] = "none";
                this.lblWarnigs.Style["display"] = "none";
                this.chkWarnings.Checked = false;

                if (sOpId != null)
                    this.hdnCommand.Value = sOpId;
                else
                    this.hdnCommand.Value = "ADD";
                if (sAcctId != null)
                    this.hdnSelectedItem.Value = sAcctId;
                else
                    this.hdnSelectedItem.Value = "0";
                this.hdnSessionUser.Value = oUserSession.UserId;
                ///Change nominee routine 
                if (this.hdnCommand.Value == "CHANGE_NOMINEE")
                    changeNominee();

                string strIsMandetory = "";
                //strIsMandetory= oBOmaster.GetIsInwardMandetory("1");
                //hdnInwardMandetory.Value=strIsMandetory;
                //string strIsMandetory="";
                bool IsOperationAllowed = false;
                eDPBOS.UserManager oUserManager = new UserManager();
                string DPId = GetDPID();
                AccountManager oAM = new AccountManager();
                oAM.dataConnection = this.oSYSCon;
                if (this.oUserSession.UserId != null)
                {
                    if (!oAM.MaskedFieldsView(this.oUserSession.UserId.Trim()))
                    {
                        MaskedFields = true;
                    }
                    else
                    {
                        if (DPId == DP_IBL)
                        {
                            MaskedFields = false;
                        }
                        else if (DPId == DP_Kotak && hdnCommand.Value.Trim() == "VIEW")
                        {
                            MaskedFields = true;
                        }
                        else
                        {
                            MaskedFields = false;
                        }
                    }
                }
                if (pageBind())
                {
                    this.cmdSaveDefaultValues.Visible = false;
                    this.cmdClr.Visible = false;
                    switch (this.hdnCommand.Value.Trim())
                    {
                        case "ADD":
                            Trace.Warn("client_mode  ADD: ");
                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults =true; </script>");
                            this.ChkSI.Checked = true;
                            this.lblMsgForm.Text = "[Add new account]";
                            this.cmdUserAccount.Style["display"] = "none";
                            this.chkGetDivBankDetails.Checked = true;
                            this.chkGetChargeBankDetails.Checked = true;
                            this.cmdAddNew.Style["display"] = "inline";
                            this.cmdUserAccount.Style["display"] = "none";
                            this.cmdNomineeChange.Style["display"] = "none";
                            this.cmdNomineeCancel.Style["display"] = "none";
                            this.cmdNomineeDone.Style["display"] = "none";
                            this.DivAcClose.Style["display"] = "none";
                            this.DivAcOpen.Style["display"] = "none";
                            this.DIVStatus.Style["display"] = "none";
                            this.txtBeneficiaryStatus.Style["display"] = "none";
                            this.txtAcctClosureDate.Style["display"] = "none";
                            this.txtAcctOpeningDate.Style["display"] = "none";
                            this.hdnDocTypeCode.Value = "1";
                            strIsMandetory = oBOmaster.GetIsInwardMandetory(this.hdnDocTypeCode.Value, "");
                            hdnInwardMandetory.Value = strIsMandetory;


                            break;
                        case "MODIFY":
                            Trace.Warn("client_mode  MODIFY: ");
                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults =false; </script>");
                            //this.imgClientSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=CLIENT";		
                            //this.imgPoaSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=POA";		
                            // Added By Jigar
                            //Reason: to make PAN No Compulsory.

                            //Modification request
                            //this.hdnDocTypeCode.Value="3";	
                            strIsMandetory = oBOmaster.GetIsInwardMandetory("", "MODIFY");
                            hdnInwardMandetory.Value = strIsMandetory;

                            oUserManager.dataConnection = this.oSYSCon;
                            oUserManager.Initialize();
                            IsOperationAllowed = oUserManager.CheckUserAccessForOperation(oUserSession.UserId, OperationManager.NSDL.AUTHORISE_CLIENT_ACCOUNT);
                            cmdRelase.Visible = IsOperationAllowed;

                            fillForm(this.hdnSelectedItem.Value);

                            if (lblClient.Text.Trim() != "")
                                lblTitle.Text = lblTitle.Text + " Modification";

                            this.lblMsgForm.Text = "Modify details for [" + this.hdnSelectedItem.Value + "]";
                            this.cmdAddNew.Style["display"] = "none";
                            this.cmdUserAccount.Style["display"] = "inline";
                            //this.chkRegisterOnly.Disabled = true;
                            break;
                        case "VIEW":
                            Trace.Warn("client_mode  VIEW: ");
                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults =false; </script>");
                            //this.imgClientSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=CLIENT";		
                            //this.imgPoaSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=POA";		
                            //Account opening request
                            //this.hdnDocTypeCode.Value="1";						
                            oUserManager.dataConnection = this.oSYSCon;
                            oUserManager.Initialize();

                            Trace.Warn("Before IsOperationAllowed  is false:");
                            IsOperationAllowed = oUserManager.CheckUserAccessForOperation(oUserSession.UserId, OperationManager.NSDL.AUTHORISE_CLIENT_ACCOUNT);

                            cmdRelase.Visible = IsOperationAllowed;
                            txtSrchClientID.Visible = true;
                            cmdGo.Visible = true;


                            fillForm(this.hdnSelectedItem.Value);
                            this.lblMsgForm.Text = "View details for [" + this.hdnSelectedItem.Value + "]";
                            this.cmdAddNew.Style["display"] = "none";
                            this.cmdUserAccount.Style["display"] = "inline";
                            this.chkCopyToNGAddress.Disabled = true;
                            this.chkRegisterOnly.Disabled = true;
                            LockComponents();
                            break;
                        case "DefVal":
                            Trace.Warn("client_mode  DefVal: ");
                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults =true; </script>");
                            this.ChkSI.Checked = true;
                            this.lblMsgForm.Text = "[Add new account]";
                            this.cmdUserAccount.Style["display"] = "none";
                            this.chkGetDivBankDetails.Checked = true;
                            this.chkGetChargeBankDetails.Checked = true;
                            this.cmdAddNew.Style["display"] = "inline";
                            this.cmdUserAccount.Style["display"] = "none";
                            this.cmdSave.Visible = false;
                            this.cmdAddNew.Visible = false;
                            this.cmdClr.Visible = true;
                            this.cmdSaveDefaultValues.Visible = true;
                            break;
                        default:
                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults =false; </script>");
                            break;
                    }
                }
                else
                {
                    this.cmdSave.Style["display"] = "none";
                }
                //for navigate to kyc account opening
                if (sBoStatus == null || sBoStatus == "" || sBoStatus == "0")
                    sBoStatus = hdnStatusCode.Value;
                if (sOpId == null || sOpId == "")
                    sOpId = "VIEW";
                if (client == null || client == "")
                    client = "NEW";
                Session.Add("OP_ID", sOpId);
                Session.Add("STATUS", sBoStatus);
                Session.Add("CLIENT_MODE", client);
                Session.Add("PAGE", "NsdlInvAcct.aspx");
            }

        }
        /*public bool IsPanNoCompulsory()
		{
			
		}*/

        private void LockComponents()
        {
            Trace.Warn("LockComponents() ");
            this.chkPOAFlag.Disabled = true;
            this.cmdChargeBankClear.Disabled = true;
            this.cmdChargeBankClear.Style["display"] = "none";
            this.cmdAddPOADetails.Style["display"] = "none";
            this.cmdSearchFranchise.Style["display"] = "none";
            this.cmdAddSignatory.Style["display"] = "none";
            this.cmdBillScheme.Style["display"] = "none";
            this.cmdBranchSearch.Style["display"] = "none";
            this.cmdClientSearch.Style["display"] = "none";
            this.cmdCopyDetails.Style["display"] = "none";
            this.cmdCRNSearch.Style["display"] = "none";
            this.cmdDivBankSearch.Style["display"] = "none";
            this.cmdGroupSearch.Style["display"] = "none";
            this.cmdPaymentBankBtn.Style["display"] = "none";
            this.cmdSave.Style["display"] = "none";
            this.cmdNomineeChange.Style["display"] = "none";
            this.cmdNomineeChange.Style["display"] = "none";
            this.cmdNomineeChange.Style["display"] = "none";

            this.ddlLState.Enabled = false;
            this.ddlCState.Enabled = false;
            this.txtGroup.Enabled = false;
            this.txtGroupID.Disabled = true;
            //this.chkRegisterOnly .Checked = true ;
            this.chkRegisterOnly.Disabled = true;
            this.txtRelId.Enabled = false;
            this.cmdCRNSearch.Disabled = true;
            this.txtARN.Enabled = false;
            this.txtShortName.Enabled = false;
            this.cmdCopyDetails.Disabled = true;
            this.txtAcctOpeningDate.Enabled = false;
            this.txtBranch.Enabled = false;
            this.cmdBranchSearch.Disabled = true;
            this.lstAccntType.Disabled = true;
            this.lstAcctSubType.Disabled = true;
            this.ChkSI.Enabled = false;
            this.txtSIExecDate.Disabled = true;
            this.chkPledge.Enabled = false;
            this.chkonetimedeclaration.Disabled = true;
            this.txtHufName.Disabled = true;
            this.txtName.Enabled = false;
            this.txtHolderFHName.Enabled = false;
            this.lstOccupation.Enabled = false;
            this.txtHolderDOB.Disabled = false;
            txtHolderDOB.Attributes["ReadOnly"] = "ReadOnly";
            this.txtContactPerson.Enabled = false;
            this.chkCopyToCAddress.Disabled = true;
            this.txtIntroducerRefID.Enabled = false;
            this.cmdClientSearch.Disabled = true;
            this.txtBillScheme.Enabled = false;
            this.cmdBillScheme.Disabled = true;
            this.chkFaxIndemnity.Disabled = true;
            this.lstStatementFrequency.Disabled = true;
            this.txtITPANo.Enabled = false;
            this.txtFstMapinId.Enabled = false;
            this.txtFstMobileNo.Enabled = false;
            this.chkFstSMSFlag.Disabled = true; ;
            this.txtDeductStatus.Enabled = false;

            this.txtNGName.Enabled = false;
            this.chkCopyToNGAddress.Disabled = true;
            this.txtNomineeDOB.Disabled = true;
            this.txtNGAddress1.Enabled = false;
            this.txtNGAddress2.Enabled = false;
            this.txtNGAddress3.Enabled = false;
            this.txtNGAddress4.Enabled = false;
            this.txtNGZIP.Enabled = false;
            this.chkMinor.Disabled = true;
            this.lstRelation.Enabled = false;
            this.ddlSecondNomineeRelationshipCode.Enabled = false;
            this.ddlThirdNomineeRelationshipCode.Enabled = false;
            //SBI CAP Minor Holder Nominee 
            this.txtMinorHldrNomName.Enabled = false;
            this.txtMinorHldrNomAdd1.Enabled = false;
            this.txtMinorHldrNomAdd2.Enabled = false;
            this.txtMinorHldrNomAdd3.Enabled = false;
            this.txtMinorHldrNomAdd4.Enabled = false;
            this.txtMinorHldrNomPIN.Enabled = false;
            this.chkMinorHldrNominee.Disabled = true;
            this.chkCareOfAdd.Disabled = true;
            this.chkCopyToCAddress.Disabled = true;
            this.chkCopyToMHNAddress.Disabled = true;
            this.chkCopyToNGAddress.Disabled = true;
            //this.optGuardian.Checked = true ;			
            this.txtRBIRefNo.Enabled = false;
            this.txtRBIApprovalDate.Disabled = true;
            this.txtLAddress1.Enabled = false;
            this.txtLAddress2.Enabled = false;
            this.txtLAddress3.Enabled = false;
            this.txtLAddress4.Enabled = false;
            this.txtLFax.Enabled = false;
            this.txtLPhone.Enabled = false;
            this.txtLPIN.Enabled = false;
            this.txtAlternateFirstHolderEmail.Enabled = false;
            this.txtFAddress1.Enabled = false;
            this.txtFAddress2.Enabled = false;
            this.txtFAddress3.Enabled = false;
            this.txtFAddress4.Enabled = false;
            this.ddlFState.Enabled = false;
            this.ddlLState.Enabled = false;
            this.ddlCState.Enabled = false;
            this.txtFFax.Enabled = false;
            this.txtFZIP.Enabled = false;
            this.txtFPhone.Enabled = false;
            this.txtCAddress1.Enabled = false;
            this.txtCAddress2.Enabled = false;
            this.txtCAddress3.Enabled = false;
            this.txtCAddress3.Enabled = false;
            this.txtCAddress4.Enabled = false;
            this.txtCPhone.Enabled = false;
            this.txtCPIN.Enabled = false;
            this.txtEmail.Enabled = false;
            this.txtSecHolderName.Enabled = false;
            this.txtSecFHName.Enabled = false;
            this.txtSecPAN.Enabled = false;
            this.txtSecMapinId.Enabled = false;
            this.txtSecMobileNo.Enabled = false;
            this.chkSecSMSFlag.Disabled = true;
            this.txtSecEmailId.Enabled = false;
            this.txtAlternateSecondHolderEmail.Enabled = false;
            this.txtShortName.Enabled = false;
            this.txtTrdHolderName.Enabled = false;
            this.txtTrdFHName.Enabled = false;
            this.txtTrdPAN.Enabled = false;
            this.txtTrdMapinId.Enabled = false;
            this.txtTrdMobileNo.Enabled = false;
            this.chkTrdSMSFlag.Disabled = true;
            this.txtTrdEmailId.Enabled = false;
            this.txtAlternateThirdHolderEmail.Enabled = false;
            this.txtShortName.Enabled = false;
            this.txtBnkAccntNo.Enabled = false;
            this.txtBnkAddress.Enabled = false;
            this.txtBnkAddress2.Enabled = false;
            this.txtBnkAddress3.Enabled = false;
            this.txtBnkAddress4.Enabled = false;
            this.txtBnkMICR.Enabled = false;
            //
            this.lstFinancialStatus.Disabled = true;
            this.lstFinancialStatusSecondHolder.Disabled = true;
            this.lstFinancialStatusThirdHolder.Disabled = true;
            this.txtNatureOfBusiness.Enabled = false;
            this.cmdBusinessNatureHelp.Disabled = true;
            this.txtBnkName.Enabled = false;
            this.txtBnkPIN.Enabled = false;
            this.txt1stHldGSTIN.Disabled = true;
            this.cmdDivBankSearch.Disabled = true;
            this.lstBnkAccntType.Disabled = true;

            this.hdnGroupId.Disabled = true;
            this.txtGroup.Enabled = false;

            this.txtCBankAcctNumber.Enabled = false;
            this.chkCopyDivBank.Disabled = true;
            this.txtCBankName.Enabled = false;
            this.txtCBranchName.Disabled = true;
            this.txtCMICR.Enabled = false;
            //
            //this.txtBusinessNature.Enabled = false;
            this.txtCBankCode.Enabled = false;
            this.lstCBankAccntType.Disabled = true;
            this.cmdPaymentBankBtn.Disabled = true;
            this.txtPDBankName.Enabled = false;
            this.txtPDCash.Enabled = false;
            this.txtPDChequeAmount.Enabled = false;
            this.txtPDChequeNumber.Enabled = false;
            this.txtPDDepoRecNo.Enabled = false;
            this.txtPDFees.Enabled = false;
            this.txtPDRecepient.Enabled = false;
            this.txtPDDepositAmt.Enabled = false;
            this.lstPDPM.Enabled = false;
            this.ChklstDocumentRecieved.Enabled = false;

            //PMLA details
            this.chkStaffAcct.Disabled = true;
            this.chkHouseAcct.Disabled = true;
            this.chkCSC.Disabled = true;
            this.chkSuspBackground.Disabled = true;
            this.chkCircTrading.Disabled = true;
            this.chkAcctClosetoEstablishEntities.Disabled = true;
            this.chkOthers.Disabled = true;
            this.txtPMLARemarks.Disabled = true;

            this.chkDisBookLater.Disabled = true;
            this.chkDisBookNow.Disabled = true;
            //this.chkFATCACitizenShip.Disabled = true;
            //this.chkFATCAGreenCard.Disabled = true;
            this.chkFATCAIncome.Disabled = true;

            lstGroup.Disabled = true;
            lstCompression.Disabled = true;
            lstReportFormat.Disabled = true;
            chkSignPDFDigitally.Disabled = true;
            chkEncPDFWithPWD.Disabled = true;
            ChkEStatement.Disabled = true;

            //Gender
            this.optMale.Disabled = true;
            this.optFemale.Disabled = true;
            this.optNotApplicable.Disabled = true;

            this.optSecHldrMale.Disabled = true;
            this.optSecHldrFemale.Disabled = true;
            this.optSecHldrNotApplicable.Disabled = true;

            this.optThrdHldrMale.Disabled = true;
            this.optThrdHldrFemale.Disabled = true;
            this.optThrdHldrNotApplicable.Disabled = true;

            this.optNone.Enabled = false;
            this.optNominee.Enabled = false;
            this.optGuardian.Enabled = false;


            //Risk Category
            this.optHighRisk.Disabled = true;
            this.optLowRisk.Disabled = true;
            this.optMediumRisk.Disabled = true;

            this.ChkSpecialAcct.Enabled = false;
            this.cmdDivIFSCSearch.Disabled = true;
            this.txtFranchiseCode.Disabled = true;
            this.chkCommodityFlag.Disabled = true;
            this.chkNonVoluntaryBSDA.Disabled = true;
            this.chkBSDA.Disabled = true;
            this.chkRGESS.Disabled = true;
            this.chkCCF.Enabled = false;
            this.chkFirstEmailRTA.Disabled = true;
            this.chkSecondEmailRTA.Disabled = true;
            this.chkThirdEmailRTA.Disabled = true;
            this.txtAadharIdFirstHolder.Disabled = true;
            this.txtAadharIdSecondHolder.Disabled = true;
            this.txtAadharIdThirdHolder.Disabled = true;
            this.txtCustIdFirstHolder.Disabled = true;
            this.txtCustIdSecondHolder.Disabled = true;
            this.txtCustIdThirdHolder.Disabled = true;

            this.chkAncestralflg.Disabled = true;
            this.txtAadharIdFirstHolder.Disabled = true;
            this.txtUPID.Disabled = true;
            this.txtNoOfMembers.Disabled = true;
            this.txtNameAsAadharFirstHolder.Disabled = true;
            this.chkShareAadharDetailsFrstHolder.Disabled = true;
            this.txtAadharVaultRefFirstHolder.Disabled = true;
            this.txtVIDfirstholder.Disabled = true;


            this.txtNameOfKarta.Disabled = true;
            this.txtkartaFathersName.Disabled = true;
            this.optMaleKarta.Disabled = true;
            this.optFemaleKarta.Disabled = true;
            this.txtkartaDateofBirth.Disabled = true;
            this.txtkartaPAN.Disabled = true;
            this.txtkartaAdhar.Disabled = true;
            this.txtKartaVID.Disabled = true;
            this.txtKartaAdharVaultno.Disabled = true;


            this.txtNameAsAadharSecHolder.Disabled = true;
            this.chkShareAadharDetailsSecHolder.Disabled = true;
            this.txtAadharVaultRefSecHolder.Disabled = true;
            this.txtVIDsecondholder.Disabled = true;
            this.txtNameAsAadharThrdHolder.Disabled = true;
            this.chkShareAadharDetailsThrdHolder.Disabled = true;
            this.txtAadharVaultRefThrdHolder.Disabled = true;
            this.txtVIDthiredholder.Disabled=true;

            chkFirstHolderAuthFlag.Disabled = true;
            chkSecondHolderAuthFlag.Disabled = true;
            chkThirdHolderAuthFlag.Disabled = true;

            this.ddlLCountry.Enabled = false;
            //this.ddlNGCountry.Enabled=false;
            this.ddlSecCountry.Enabled = false;
            this.ddlThrdCountry.Enabled = false;
            this.ddlMinorNomGrdCountry.Enabled = false;
            //this.ddlMinorHldrNomCountry.Enabled=false;
            this.ddlFCountry.Enabled = false;

            this.txtSecHldrDOB.Disabled = false;
            txtSecHldrDOB.Attributes["ReadOnly"] = "ReadOnly";

            this.txtTrdHldrDOB.Disabled = false;
            txtTrdHldrDOB.Attributes["ReadOnly"] = "ReadOnly";
            chkShareAadharDetailsFrstHolder.Disabled = true;
            chkSARALFlag.Disabled = true;
            ChkEStatement.Disabled = true;
            chkFATCAIncome.Disabled = true;
            this.txtFatcaCountryofBirth.Enabled = false;
            this.txtFatcaPlaceofBirth.Enabled = false;
            this.txtTINCountry.Enabled = false;
            this.txtTINNo.Enabled = false;
            this.txtTINType.Enabled = false;

            chkAddressProofNotReceived.Disabled = true;
            chkPositiveConfirmation.Disabled = true;

            chkFstFamilyFlagMobile.Disabled = true;
            chkSecFamilyFlagMobile.Disabled = true;
            chkTrdFamilyFlagMobile.Disabled = true;
            chkFstFamilyFlagEmail.Disabled = true;
            chkSecFamilyFlagEmail.Disabled = true;
            chkTrdFamilyFlagEmail.Disabled = true;

            //Added By Chandani
            this.chkSecHldrFATCAIncome.Disabled = true;
            this.txtSecHldeFatcaCountryofBirth.Enabled = false;
            this.txtSecHlderFatcaPlaceofBirth.Enabled = false;
            this.txtSechlderTINCountry.Enabled = false;
            this.txtSecHldrTINNo.Enabled = false;
            this.txtSecHlderTINType.Enabled = false;
            this.chkTrdHldrFATCAIncome.Disabled = true;
            this.txtTrdHldrFatcaCountryofBirth.Enabled = false;
            this.txtTrdHlderFatcaPlaceofBirth.Enabled = false;
            this.txtTrdHldrTINCountry.Enabled = false;
            this.txtTrdHldrTINNo.Enabled = false;
            this.txtTrdHldrTINType.Enabled = false;
            //End

            ddlFirstHolderMobileRelation.Enabled = false;
            ddlFirstHolderEmailRelation.Enabled = false;
            ddlSecondHolderMobileRelation.Enabled = false;
            ddlSecondHolderEmailRelation.Enabled = false;
            ddlThirdHolderMobileRelation.Enabled = false;
            ddlThirdHolderEmailRelation.Enabled = false;

            txtFirstHolderMobileName.Enabled = false;
            txtFirstHolderEmailName.Enabled = false;
            txtFirstHolderMobilePAN.Enabled = false;
            txtFirstHolderEmailPAN.Enabled = false;
            txtSecondHolderMobileName.Enabled = false;
            txtSecondHolderMobilePAN.Enabled = false;
            txtSecondHolderEmailName.Enabled = false;
            txtSecondHolderEmailPAN.Enabled = false;
            txtThirdHolderMobileName.Enabled = false;
            txtThirdHolderMobilePAN.Enabled = false;
            txtThirdHolderEmailName.Enabled = false;
            txtThirdHolderEmailPAN.Enabled = false;
            //Added 13/02/2017
            this.chkGetChargeBankDetails.Disabled = true;
            this.cmdCopyDetailsBO.Disabled = true;
            this.chkCopyToCorrAddress.Disabled = true;
            this.ckhSecGetParAddress.Disabled = true;
            this.chkSecHldrGetCoAddress.Disabled = true;
            this.ckhThrdGetParAddress.Disabled = true;
            this.chkThrdHldrGetCoAddress.Disabled = true;

            this.chkIPVPerformed.Disabled = true;
            this.cmdViewIPV.Disabled = true;
            //this.txtSecHldrDOB.Disabled = true;
            //this.txtTrdHldrDOB.Disabled = true;
            this.txtRBIApprovalDate.Disabled = true;

            this.ddlthrdHldrReasonofAdhrNonupdate.Attributes["ReadOnly"] = "ReadOnly";
            this.ddlSecHldrReasonofAdhrNonupdate.Attributes["ReadOnly"] = "ReadOnly";
            this.ddlFrstHldrReasonofAdhrNonupdate.Attributes["ReadOnly"] = "ReadOnly";
            this.txtUPID.Attributes["ReadOnly"] = "ReadOnly";
            this.txtAadharIdFirstHolder.Attributes["ReadOnly"] = "ReadOnly";
            this.txtNameAsAadharFirstHolder.Attributes["ReadOnly"] = "ReadOnly";
            chkShareAadharDetailsFrstHolder.Disabled = true;
            this.txtAadharVaultRefFirstHolder.Attributes["ReadOnly"] = "ReadOnly";

            chkFrstHldrAadharAuthUIDAI.Disabled = true;
            chkShareAadharDetailsSecHolder.Disabled = true;
            this.txtAadharVaultRefSecHolder.Attributes["ReadOnly"] = "ReadOnly";
            chkSecHldrAadharAuthUIDAI.Disabled = true;
            this.ddlSecHldrReasonofAdhrNonupdate.Attributes["ReadOnly"] = "ReadOnly";
            chkShareAadharDetailsThrdHolder.Disabled = true;
            this.txtAadharVaultRefThrdHolder.Attributes["ReadOnly"] = "ReadOnly";
            chkThrdHldrAadharAuthUIDAI.Disabled = true;
            this.ddlthrdHldrReasonofAdhrNonupdate.Attributes["ReadOnly"] = "ReadOnly";

            this.btnGetTokenFirstHolder.Disabled = true;
            this.btnGetAadharFirstHolder.Disabled = true;
            this.btnGetTokenSecondHolder.Disabled = true;
            this.btnGetTokenThirdHolder.Disabled = true;
            this.btnGetTokenFirstNominee.Disabled = true;
            this.btnGetTokenSecondNominee.Disabled = true;
            this.btnGetTokenThirdNominee.Disabled = true;
            this.btnGetTokenFirstMinorNomineeGur.Disabled = true;
            this.btnGetTokenSecondMinorNomineeGur.Disabled = true;
            this.btnGetTokenThirdMinorNomineeGuar.Disabled = true;

            this.txtFirstNomineeVaultRefNumber.Enabled = false;
            this.txtVIDfirstnominee.Disabled = true;
            this.txtSecondNomineeVaultRefNumber.Enabled = false;
            this.txtThirdNomineeVaultRefNumber.Enabled = false;
            this.txtVIDThirednominee.Disabled = true;
            this.txtFirstMinorNomineeGuardianVaultRefNo.Enabled = false;
            this.txtSecondMinorNomineeGuardianVaultRefNo.Enabled = false;
            this.txtSecondMinorNomineeGuardianVID.Disabled = true;
            this.txtThirdMinorNomineeGuardianVaultRefNo.Enabled = false;
            this.txtThirdMinorNomineeGuardianVID.Disabled = true;
            this.cmbAddressesSameAs1.Disabled = true;
            //added by KN on 13/05/2019
            ddlFrstHldrReasonofAdhrNonupdate.Enabled = false;
            this.lstAddressPref.Disabled = true;
            ddlSecHldrReasonofAdhrNonupdate.Enabled = false;
            ddlthrdHldrReasonofAdhrNonupdate.Enabled = false;

            this.cmdKYCCompliance.Disabled = true;
            ddlThirdNomineeBankAcctType.Disabled = true;
            ddlFirstNomineeBankAcctType.Disabled = true;
            ddlSecondNomineeBankAcctType.Disabled = true;
            this.btnGetAadharFirstNominee.Disabled = true;
            this.btnGetAadharSecondNominee.Disabled = true;
            this.btnGetAadharThirdNominee.Disabled = true;
            this.cmbAddressesSameAs2.Disabled = true;
            this.cmbAddressesSameAs3.Disabled = true;
            //end
            //end

            Trace.Warn("LockComponents() END");
        }
        private void cmdSave_ServerClick(object sender, System.EventArgs e)
        {
            string Acct_Id = "";
            string retMsg = "";
            Trace.Warn("cmdSave_ServerClick ");
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            oBOmaster.NSDLDataConnection = this.oNSDLCon;
            System.Data.SqlClient.SqlTransaction oTrans = null;
            eDPBOS.NSDL.IndAccount oAccount = new IndAccount();
            oAccount.DPMVersion = hdnDPMVersion.Value;
            oAccount.IsInwardMandetory = hdnInwardMandetory.Value;
            string response = "";
            //string AcctOpenInsertModeSP = "";
            try
            {
                Trace.Warn("Inside Server Save Click");
                oAccount.AcctOpenInsertModeSP=  oBOmaster.getKeyValue("ACCT_OPEN_INSERT_MODE_SP");
                int AccntType = System.Int32.Parse(Request.Form["lstAccntType"].ToString());
                if (bSessionExpired) return;
                bool valid;
                Trace.Warn("Calling Function validateEntryForm");
                valid = validateEntryForm();
                Trace.Warn("Validation Succ");

                oTrans = this.oNSDLCon.BeginTransaction();
                #region Update information for account Object
                if (valid)
                {
                    bool registerOnly;
                    registerOnly = this.chkRegisterOnly.Checked;

                    //Commented, putting it out side TRY so that it can be used in Catch block.
                    //eDPBOS.NSDL.IndAccount oAccount = new IndAccount(); 								

                    /// Create Account object if Page  request is 'ADD' new account 
                    /// fetch account object if Page  request is 'MODIFY' 
                    /// an existing account.
                    /// 
                    oAccount.OP_ID = hdnCommand.Value.ToString();
                    Trace.Warn("Valid and " + hdnCommand.Value.ToString());
                    #region Create/Get  Account object 
                    switch (this.hdnCommand.Value)
                    {
                        case "ADD":
                            Trace.Warn("In Mode ADD");
                            eDPBOS.NSDL.AccountManager oAccountmanager = new eDPBOS.NSDL.AccountManager();
                            oAccountmanager.dataConnectionNSDL = this.oNSDLCon;
                            oAccountmanager.Transaction = oTrans;
                            oAccount.ShortName = this.txtShortName.Text;
                            oAccount.Name = this.txtName.Text;
                            if (oAccount.AcctOpenInsertModeSP.ToString().Trim().ToUpper() == "Y")
                            {

                            }
                            else
                            {
                                oAccount = oAccountmanager.createIndividualAccount(this.txtName.Text, this.txtShortName.Text);
                            }
                                
                            oAccount.DPMVersion = hdnDPMVersion.Value;
                            oAccount.dataConnection = this.oSYSCon;
                            oAccount.dataConnectionNSDL = this.oNSDLCon;

                            if (oAccount == null)
                            {
                                this.lblMsgForm.Text = oAccountmanager.GetLastError();
                                Trace.Warn(oAccountmanager.GetLastError());
                            }
                            //oTrans.Commit(); 
                            break;
                        case "MODIFY":
                            Trace.Warn("In Mode MODIFY");
                            oAccount.dataConnection = this.oSYSCon;
                            oAccount.dataConnectionNSDL = this.oNSDLCon;
                            oAccount.AcctID = this.hdnSelectedItem.Value;
                            break;
                    }
                    #endregion

                    /// Update all fields 
                    /// set page request as 'MODIFY' 
                    /// if the method call results in sucessful run 
                    /// else handle error 
                    /// 


                    oAccount.Transaction = oTrans;
                    if (oAccount.AcctOpenInsertModeSP.ToString().Trim().ToUpper() == "Y")
                    {

                    }
                    else
                    {
                        if (client_mode == "EXST")
                            oAccount.Initialise();
                        else
                            oAccount.InitialiseNew();
                    }
                    //oAccount.Initialise(); 
                    if (oAccount == null)
                    {
                        this.lblMsgForm.Text = "[" + oAccount.GetLastError() + "]";
                        Trace.Warn(this.lblMsgForm.Text);
                    }
                    oAccount.ShortName = this.txtShortName.Text;
                    oAccount.Name = this.txtName.Text;
                    oAccount.RelId = this.txtRelId.Text;
                    oAccount.ARN = this.txtARN.Text;
                    if (this.hdnStatusCode.Value != "-1" || this.hdnStatusCode.Value.Trim() != "")
                        oAccount.StatusCode = System.Int32.Parse(this.hdnStatusCode.Value);
                    if (this.txtGroupID.Value.Trim() != "")
                    {
                        //hdnGroupId.Value = txtGroupID.Value; 
                        oAccount.AccountGroup = System.Int32.Parse(this.txtGroupID.Value);
                    }
                    else
                    {
                        oAccount.AccountGroup = -1;
                    }
                    Trace.Warn("Group ID f" + oAccount.AccountGroup);
                    Trace.Warn("Group ID a" + oAccount.AccountGroup);

                    oAccount.Branch = this.txtBranchCode.Text;
                    oAccount.FHName = this.txtHolderFHName.Text;
                    oAccount.ContactPerson = this.txtContactPerson.Text;

                    if (this.chkFaxIndemnity.Checked)
                        oAccount.FaxIndemnity = true;
                    else
                        oAccount.FaxIndemnity = false;


                    if (chkonetimedeclaration.Checked)
                        oAccount.Onetimedeclareation = "Y";
                    else
                        oAccount.Onetimedeclareation = "N";


                    if (chkIPVPerformed.Checked)
                        oAccount.IPVPerformed = "Y";
                    else
                        oAccount.IPVPerformed = "N";

                    if (chkIPVPerformed.Checked)
                    {
                        if (optActualIPV.Checked)
                            oAccount.IPVType = "A";
                        else if (optWebCamIPV.Checked)
                            oAccount.IPVType = "W";
                    }
                    else
                        oAccount.IPVType = "";

                    //Gender detaiils
                    if (optMale.Checked)
                        oAccount.Gender = "M";
                    else if (optFemale.Checked)
                        oAccount.Gender = "F";
                    else if (optNotApplicable.Checked)
                        oAccount.Gender = "";

                    if (optHighRisk.Checked)
                        oAccount.RiskCategory = "H";
                    else if (optMediumRisk.Checked)
                        oAccount.RiskCategory = "M";
                    else if (optLowRisk.Checked)
                        oAccount.RiskCategory = "L";

                    System.IFormatProvider format =
                        new System.Globalization.CultureInfo("en-GB", true);

                    if (this.ChkSI.Checked)
                    {
                        oAccount.StandingInstructionIndicator = true;

                        if (this.txtSIExecDate.Value != "dd/mm/yyyy")
                            oAccount.StandingInstructionExecDate = DateTime.Parse(this.txtSIExecDate.Value, format);
                        else
                            oAccount.StandingInstructionExecDate = DateTime.MinValue;
                    }
                    else
                    {
                        oAccount.StandingInstructionIndicator = false;
                        oAccount.StandingInstructionExecDate = DateTime.MinValue;
                    }

                    oAccount.StandingInstructionPledge = this.chkPledge.Checked;
                    oAccount.HUFName = this.txtNameOfKarta.Value;
                    if (this.txtIntroducerRefID.Text.Trim().CompareTo("") != 0)
                    {
                        oAccount.IntroducerRefID = System.Int32.Parse(this.txtIntroducerRefID.Text);
                    }
                    else
                    {
                        oAccount.IntroducerRefID = -1;
                    }



                    if (this.txtHolderDOB.Value == "dd/mm/yyyy" || this.txtHolderDOB.Value.Trim() == "")
                        oAccount.DOB = System.DateTime.MinValue;
                    else
                        oAccount.DOB = System.DateTime.Parse(this.txtHolderDOB.Value, format);

                    if (this.txtAcctOpeningDate.Text.Trim().Length == 0)
                        oAccount.AcctOpeningDate = System.DateTime.MinValue;
                    else
                        oAccount.AcctOpeningDate = System.DateTime.Parse(this.txtAcctOpeningDate.Text, format);

                    if (!this.lstAccntType.Disabled)
                    {
                        if (Request.Form["lstAccntType"] == null || Request.Form["lstAccntType"].Trim().Length == 0)
                            oAccount.AccntType = -1;
                        else
                            oAccount.AccntType = System.Int32.Parse(Request.Form["lstAccntType"].ToString());
                    }
                    Trace.Warn("Save Acct: " + oAccount.AccntType.ToString());

                    if (!this.lstAcctSubType.Disabled)
                    {

                        if (Request.Form["lstAcctSubType"] == null || Request.Form["lstAcctSubType"].Trim().Length == 0)
                            oAccount.AcctSubType = -1;
                        else
                            oAccount.AcctSubType = System.Int32.Parse(Request.Form["lstAcctSubType"].ToString());
                    }
                    Trace.Warn("Save Sub: " + oAccount.AcctSubType.ToString());
                    if (this.lstOccupation.Enabled)
                    {
                        oAccount.Occupation = Request.Form["lstOccupation"].ToString();
                    }
                    #region Foregin Address
                    Address oForeignAddress = new Address();
                    oForeignAddress.Address1 = this.txtFAddress1.Text;
                    oForeignAddress.Address2 = this.txtFAddress2.Text;
                    oForeignAddress.Address3 = this.txtFAddress3.Text;
                    oForeignAddress.Address4 = this.txtFAddress4.Text;
                    oForeignAddress.State = this.ddlFState.SelectedValue;
                    oForeignAddress.ZIP = this.txtFZIP.Text;
                    oForeignAddress.Phone = this.txtFPhone.Text;
                    oForeignAddress.FAX = this.txtFFax.Text;
                    oForeignAddress.Country = this.ddlFCountry.SelectedValue;
                    oForeignAddress.CState = this.ddlCState.SelectedValue;
                    oAccount.ForeignAddress = oForeignAddress;
                    #endregion
                    #region // Correspondance details
                    Address oCorrespondanceAddress = new Address();
                    oCorrespondanceAddress.Address1 = this.txtCAddress1.Text;
                    oCorrespondanceAddress.Address2 = this.txtCAddress2.Text;
                    oCorrespondanceAddress.Address3 = this.txtCAddress3.Text;
                    oCorrespondanceAddress.Address4 = this.txtCAddress4.Text;
                    oCorrespondanceAddress.ZIP = this.txtCPIN.Text;
                    oCorrespondanceAddress.Phone = this.txtCPhone.Text;
                    oCorrespondanceAddress.Email = this.txtEmail.Text;
                    //oCorrespondanceAddress.Country = this.ddlCCountry.SelectedValue;
                    oAccount.CorrespondanceAddress = oCorrespondanceAddress;
                    #endregion
                    #region //Local Address	
                    Address oLocalAddress = new Address();
                    oLocalAddress.LState = this.ddlLState.SelectedValue;
                   // oLocalAddress.LState = this.ddlLState.SelectedItem.Value;
                    oLocalAddress.Address1 = this.txtLAddress1.Text;
                    oLocalAddress.FAX = this.txtLFax.Text;
                    oLocalAddress.Address2 = this.txtLAddress2.Text;
                    oLocalAddress.Address3 = this.txtLAddress3.Text;
                    oLocalAddress.Phone = this.txtLPhone.Text;
                    oLocalAddress.Address4 = this.txtLAddress4.Text;
                    oLocalAddress.ZIP = this.txtLPIN.Text;
                    oLocalAddress.AlternateEmail = this.txtAlternateFirstHolderEmail.Text;
                    oLocalAddress.Country = this.ddlLCountry.SelectedValue;
                    string sAddPrefFlaf = "Y";
                    sAddPrefFlaf = this.lstAddressPref.Items[this.lstAddressPref.SelectedIndex].Value.ToString();
                    oAccount.LocalAddress = oLocalAddress;
                    oAccount.AddressPrefFlag = sAddPrefFlaf;

                    #endregion
                    #region //Holder details	
                    // ADDRESSES
                    Holder oSecondHolder = new Holder();
                    oSecondHolder.HolderName = this.txtSecHolderName.Text;
                    oSecondHolder.PAN = this.txtSecPAN.Text;
                    oSecondHolder.FatherHusbandName = this.txtSecFHName.Text;
                    oSecondHolder.MAPINid = this.txtSecMapinId.Text;
                    oSecondHolder.MobileNo = this.txtSecMobileNo.Text;
                    oSecondHolder.SMSFlag = this.chkSecSMSFlag.Checked ? "Y" : "N";
                    oSecondHolder.EMail = this.txtSecEmailId.Text;
                    oSecondHolder.AlternateEMail = this.txtAlternateSecondHolderEmail.Text;
                    if (this.txtSecHldrDOB.Value == "dd/mm/yyyy" || this.txtSecHldrDOB.Value.Trim() == "")
                        oSecondHolder.DOB = System.DateTime.MinValue;
                    else
                        oSecondHolder.DOB = System.DateTime.Parse(this.txtSecHldrDOB.Value, format);

                    oSecondHolder.Address_Building = this.txtSecAddrBuild.Text.Trim();
                    oSecondHolder.Address_Street = this.txtSecStreet.Text.Trim();
                    oSecondHolder.Address_Locality = this.txtSecLocality.Text.Trim();
                    oSecondHolder.Address_City = this.txtSecCity.Text.Trim();
                    oSecondHolder.Address_Pin = this.txtSecPin.Text.Trim();
                    oSecondHolder.Address_Phone = this.txtSecPhone.Text.Trim();
                    oSecondHolder.Address_Country = this.ddlSecCountry.SelectedValue;
                    oSecondHolder.FinancialStatusSecHolder = this.lstFinancialStatusSecondHolder.Value;

                    oSecondHolder.FatcaTax = this.chkSecHldrFATCAIncome.Checked ? "Y" : "N";
                    oSecondHolder.FatcaBirthofCountry = this.txtSecHldeFatcaCountryofBirth.Text.Trim();
                    oSecondHolder.FatcaBirthofPlace = this.txtSecHlderFatcaPlaceofBirth.Text.Trim();
                    oSecondHolder.FatcaTINContry = this.txtSechlderTINCountry.Text.Trim();
                    oSecondHolder.FatcaTINNo = this.txtSecHldrTINNo.Text.Trim();
                    oSecondHolder.FatcaTINType = this.txtSecHlderTINType.Text.Trim();
                    oSecondHolder.KYCRefNo = this.txtKYCRefNo2.Value.Trim();

                    if (optSecHldrMale.Checked)
                        oSecondHolder.Gender = "M";
                    else if (optSecHldrFemale.Checked)
                        oSecondHolder.Gender = "F";
                    else if (optSecHldrNotApplicable.Checked)
                        oSecondHolder.Gender = "";

                    oAccount.SecondHolder = oSecondHolder;

                    Holder oThirdHolder = new Holder();
                    oThirdHolder.HolderName = this.txtTrdHolderName.Text;
                    oThirdHolder.FatherHusbandName = this.txtTrdFHName.Text;
                    oThirdHolder.PAN = this.txtTrdPAN.Text;
                    oThirdHolder.MAPINid = this.txtTrdMapinId.Text;
                    oThirdHolder.MobileNo = this.txtTrdMobileNo.Text;
                    oThirdHolder.SMSFlag = this.chkTrdSMSFlag.Checked ? "Y" : "N";
                    oThirdHolder.EMail = this.txtTrdEmailId.Text;
                    oThirdHolder.AlternateEMail = this.txtAlternateThirdHolderEmail.Text;
                    oThirdHolder.FinancialStatusThrdHolder = this.lstFinancialStatusThirdHolder.Value;

                    if (this.txtTrdHldrDOB.Value == "dd/mm/yyyy" || this.txtTrdHldrDOB.Value.Trim() == "")
                        oThirdHolder.DOB = System.DateTime.MinValue;
                    else
                        oThirdHolder.DOB = System.DateTime.Parse(this.txtTrdHldrDOB.Value, format);

                    oThirdHolder.Address_Building = this.txtThrdAddrBuild.Text.Trim();
                    oThirdHolder.Address_Street = this.txtThrdStreet.Text.Trim();
                    oThirdHolder.Address_Locality = this.txtThrdlocality.Text.Trim();
                    oThirdHolder.Address_City = this.txtThrdCity.Text.Trim();
                    oThirdHolder.Address_Pin = this.txtThrdPin.Text.Trim();
                    oThirdHolder.Address_Phone = this.txtThrdPhone.Text.Trim();
                    oThirdHolder.Address_Country = this.ddlThrdCountry.SelectedValue;

                    oThirdHolder.FatcaTax = this.chkTrdHldrFATCAIncome.Checked ? "Y" : "N";
                    oThirdHolder.FatcaBirthofCountry = this.txtTrdHldrFatcaCountryofBirth.Text.Trim();
                    oThirdHolder.FatcaBirthofPlace = this.txtTrdHlderFatcaPlaceofBirth.Text.Trim();
                    oThirdHolder.FatcaTINContry = this.txtTrdHldrTINCountry.Text.Trim();
                    oThirdHolder.FatcaTINNo = this.txtTrdHldrTINNo.Text.Trim();
                    oThirdHolder.FatcaTINType = this.txtTrdHldrTINType.Text.Trim();
                    oThirdHolder.KYCRefNo = this.txtKYCRefNo3.Value.Trim();

                    if (optThrdHldrMale.Checked)
                        oThirdHolder.Gender = "M";
                    else if (optThrdHldrFemale.Checked)
                        oThirdHolder.Gender = "F";
                    else if (optThrdHldrNotApplicable.Checked)
                        oThirdHolder.Gender = "";

                    oAccount.ThirdHolder = oThirdHolder;

                    #endregion
                    #region //Nominee Guardian	

                    Trace.Warn("optnomineechecked", this.optNominee.Checked.ToString());
                    //Trace.Warn("optnominee Request form " ,Request.Form["optNominee"].ToString() );

                    if (this.optNone.Checked)
                    {
                        oAccount.NomineeGuardianIndicator = AccountManager.TYPE_NONE;
                        oAccount.FirstNominee.Address1 = null;
                        oAccount.FirstNominee.Address2 = null;
                        oAccount.FirstNominee.Address3 = null;
                        oAccount.FirstNominee.Address4 = null;
                        oAccount.FirstNominee.Country = null;
                        oAccount.FirstNominee.ZIP = null;
                        oAccount.FirstNominee.Name = null;
                        oAccount.FirstNominee.RelationShip = -1;
                        oAccount.FirstNominee.Date = DateTime.MinValue;
                        oAccount.FirstNominee.IsMinor = false;
                        oAccount.FirstNominee.MinorNomineeGuardianAddress1 = null;
                        oAccount.FirstNominee.MinorNomineeGuardianAddress2 = null;
                        oAccount.FirstNominee.MinorNomineeGuardianAddress3 = null;
                        oAccount.FirstNominee.MinorNomineeGuardianAddress4 = null;
                        oAccount.FirstNominee.MinorNomineeGuardianPin = null;
                        //oAccount.FirstNominee.MinorNomineeGuardianCountry=null;

                        // Added by Chandni on 29-09-2016

                        oAccount.FirstNominee.NomineeSharePercentage = 0;
                        oAccount.FirstNominee.NomineeMobileNo = null;
                        oAccount.FirstNominee.NomineePhoneNo = null;
                        oAccount.FirstNominee.NomineeFax = null;
                        oAccount.FirstNominee.NomineeEmailId = null;
                        oAccount.FirstNominee.NomineeAadhar = null;
                        oAccount.FirstNominee.NomineePan = null;
                        oAccount.FirstNominee.NomineeBankAcctNo = null;
                        oAccount.FirstNominee.NomineeBankAcctType = 0;
                        oAccount.FirstNominee.NomineeBankCode = null;
                        oAccount.FirstNominee.NomineeClientId = null;
                        oAccount.FirstNominee.SharePercentageEqualityFlag = null;
                        oAccount.FirstNominee.MinorNomineeGuardianMobile = null;
                        oAccount.FirstNominee.MinorNomineeGuardianPhone = null;
                        oAccount.FirstNominee.MinorNomineeGuardianFax = null;
                        oAccount.FirstNominee.MinorNomineeGuardianEmail = null;
                        oAccount.FirstNominee.MinorNomineeGuardianAadhar = null;
                        oAccount.FirstNominee.MinorNomineeGuardianPan = null;

                        //
                        #region // Second Nominee Is Absent
                        // Second Nominee Is Not Present
                        // Added By Balaji 29/09/2016

                        oAccount.NomineeGuardianIndicator = AccountManager.TYPE_NONE;
                        oAccount.SecondNominee.Address1 = null;
                        oAccount.SecondNominee.Address2 = null;
                        oAccount.SecondNominee.Address3 = null;
                        oAccount.SecondNominee.Address4 = null;
                        //oAccount.SecondNominee.Country=null;
                        oAccount.SecondNominee.ZIP = null;
                        oAccount.SecondNominee.Name = null;
                        oAccount.SecondNominee.RelationShip = -1;
                        oAccount.SecondNominee.Date = DateTime.MinValue;
                        oAccount.SecondNominee.IsMinor = false;
                        oAccount.SecondNominee.MinorNomineeGuardianAddress1 = null;
                        oAccount.SecondNominee.MinorNomineeGuardianAddress2 = null;
                        oAccount.SecondNominee.MinorNomineeGuardianAddress3 = null;
                        oAccount.SecondNominee.MinorNomineeGuardianAddress4 = null;
                        oAccount.SecondNominee.MinorNomineeGuardianPin = null;
                        //oAccount.SecondNominee.MinorNomineeGuardianCountry=null;
                        oAccount.SecondNominee.NomineeSharePercentage = -1;
                        oAccount.SecondNominee.NomineeMobileNo = null;
                        oAccount.SecondNominee.NomineePhoneNo = null;
                        oAccount.SecondNominee.NomineeFax = null;
                        oAccount.SecondNominee.NomineeEmailId = null;
                        oAccount.SecondNominee.NomineeAadhar = null;
                        oAccount.SecondNominee.NomineePan = null;
                        oAccount.SecondNominee.NomineeBankAcctNo = null;
                        oAccount.SecondNominee.NomineeBankAcctType = 0;
                        oAccount.SecondNominee.NomineeBankCode = null;
                        oAccount.SecondNominee.NomineeClientId = null;
                        // oAccount.SecondNominee.SharePercentageEqualityFlag = null;
                        oAccount.SecondNominee.MinorNomineeGuardianMobile = null;
                        oAccount.SecondNominee.MinorNomineeGuardianPhone = null;
                        oAccount.SecondNominee.MinorNomineeGuardianFax = null;
                        oAccount.SecondNominee.MinorNomineeGuardianEmail = null;
                        oAccount.SecondNominee.MinorNomineeGuardianAadhar = null;
                        oAccount.SecondNominee.MinorNomineeGuardianPan = null;

                        if (this.chkNegativeNomination.Checked)
                            oAccount.SecondNominee.NegativeNominationFlag = "Y";
                        else
                            oAccount.SecondNominee.NegativeNominationFlag = "N";

                        if (this.txtNegativeNRemark.Value.Trim() != "")
                            oAccount.SecondNominee.NegativeNominationRemark = this.txtNegativeNRemark.Value.Trim();
                        else
                            oAccount.SecondNominee.NegativeNominationRemark = "";

                        #endregion

                        #region // Third Nominee Is Absent
                        // Third Nominee Is Not Present
                        // Added By Balaji 29/09/2016

                        oAccount.NomineeGuardianIndicator = AccountManager.TYPE_NONE;
                        oAccount.ThirdNominee.Address1 = null;
                        oAccount.ThirdNominee.Address2 = null;
                        oAccount.ThirdNominee.Address3 = null;
                        oAccount.ThirdNominee.Address4 = null;
                        //oAccount.ThirdNominee.Country=null;
                        oAccount.ThirdNominee.ZIP = null;
                        oAccount.ThirdNominee.Name = null;
                        oAccount.ThirdNominee.RelationShip = -1;
                        oAccount.ThirdNominee.Date = DateTime.MinValue;
                        oAccount.ThirdNominee.IsMinor = false;
                        oAccount.ThirdNominee.MinorNomineeGuardianAddress1 = null;
                        oAccount.ThirdNominee.MinorNomineeGuardianAddress2 = null;
                        oAccount.ThirdNominee.MinorNomineeGuardianAddress3 = null;
                        oAccount.ThirdNominee.MinorNomineeGuardianAddress4 = null;
                        oAccount.ThirdNominee.MinorNomineeGuardianPin = null;
                        //oAccount.ThirdNominee.MinorNomineeGuardianCountry=null;
                        oAccount.ThirdNominee.NomineeSharePercentage = -1;
                        oAccount.ThirdNominee.NomineeMobileNo = null;
                        oAccount.ThirdNominee.NomineePhoneNo = null;
                        oAccount.ThirdNominee.NomineeFax = null;
                        oAccount.ThirdNominee.NomineeEmailId = null;
                        oAccount.ThirdNominee.NomineeAadhar = null;
                        oAccount.ThirdNominee.NomineePan = null;
                        oAccount.ThirdNominee.NomineeBankAcctNo = null;
                        oAccount.ThirdNominee.NomineeBankAcctType = 0;
                        oAccount.ThirdNominee.NomineeBankCode = null;
                        oAccount.ThirdNominee.NomineeClientId = null;
                        // oAccount.ThirdNominee.SharePercentageEqualityFlag = null;
                        oAccount.ThirdNominee.MinorNomineeGuardianMobile = null;
                        oAccount.ThirdNominee.MinorNomineeGuardianPhone = null;
                        oAccount.ThirdNominee.MinorNomineeGuardianFax = null;
                        oAccount.ThirdNominee.MinorNomineeGuardianEmail = null;
                        oAccount.ThirdNominee.MinorNomineeGuardianAadhar = null;
                        oAccount.ThirdNominee.MinorNomineeGuardianPan = null;

                        if (this.chkNegativeNomination.Checked)
                            oAccount.ThirdNominee.NegativeNominationFlag = "Y";
                        else
                            oAccount.ThirdNominee.NegativeNominationFlag = "N";
                        if (this.txtNegativeNRemark.Value.Trim() != "")
                            oAccount.ThirdNominee.NegativeNominationRemark = this.txtNegativeNRemark.Value.Trim();
                        else
                            oAccount.ThirdNominee.NegativeNominationRemark = "";

                        #endregion

                        if (this.chkNegativeNomination.Checked)
                            oAccount.FirstNominee.NegativeNominationFlag = "Y";
                        else
                            oAccount.FirstNominee.NegativeNominationFlag = "N";
                        if (this.txtNegativeNRemark.Value.Trim() != "")
                            oAccount.FirstNominee.NegativeNominationRemark = this.txtNegativeNRemark.Value.Trim();
                        else
                            oAccount.FirstNominee.NegativeNominationRemark = "";


                    }
                    else
                    {
                        oAccount.FirstNominee.NegativeNominationFlag = "N";
                        oAccount.FirstNominee.NegativeNominationRemark = "";
                    }
                    if (this.optNominee.Checked)
                    {
                        //if (this.optNomineeTable1.Checked)
                        //  {
                        Trace.Warn("inside nominee checked ");
                        oAccount.NomineeGuardianIndicator = AccountManager.TYPE_NOMINEE;
                        Trace.Warn("nominee guardian indi is " + oAccount.NomineeGuardianIndicator);
                        Nominee oFirstNominee = new Nominee();


                        oFirstNominee.Address1 = this.txtNGAddress1.Text;
                        oFirstNominee.Address2 = this.txtNGAddress2.Text;
                        oFirstNominee.Address3 = this.txtNGAddress3.Text;
                        oFirstNominee.Address4 = this.txtNGAddress4.Text;
                        oFirstNominee.ZIP = this.txtNGZIP.Text;
                        //oFirstNominee.Country = this.ddlNGCountry.SelectedValue;
                        oFirstNominee.Name = this.txtNGName.Text;
                        oFirstNominee.RelationShip = System.Int32.Parse(this.lstRelation.Items[this.lstRelation.SelectedIndex].Value);

                        // Added by Chandni on 29-09-2016
                        if (this.txtFirstNomineeSharePercentage.Text.Trim() != "")
                            oFirstNominee.NomineeSharePercentage = System.Int32.Parse(this.txtFirstNomineeSharePercentage.Text);
                        oFirstNominee.NomineeMobileNo = this.txtFirstNomineeMobileNo.Text;
                        oFirstNominee.NomineePhoneNo = this.txtFirstNomineePhoneNo.Text;
                        oFirstNominee.NomineeFax = this.txtFirstNomineeFax.Text;
                        oFirstNominee.NomineeEmailId = this.txtFirstNomineeEmailId.Text;
                        oFirstNominee.NomineeAadhar = this.txtFirstNomineeAadhar.Text;
                        oFirstNominee.NomineeAadharVaultRefNo = this.txtFirstNomineeVaultRefNumber.Text;
                        oFirstNominee.NomineeVID = this.txtVIDfirstnominee.Value;

                        //  if (this.ChkFirstNomineePan.Checked)
                        //  {
                        oFirstNominee.NomineePan = this.txtFirstNomineePan.Text;
                        //  }
                        oFirstNominee.NomineeBankAcctNo = this.txtFirstNomineeBankAcctNo.Text;
                        oFirstNominee.NomineeBankAcctName = this.txtFirstNomineeBankAcctName.Text;
                        oFirstNominee.NomineeBankAcctType = System.Int32.Parse(this.ddlFirstNomineeBankAcctType.Items[ddlFirstNomineeBankAcctType.SelectedIndex].Value);
                        oFirstNominee.NomineeBankCode = this.txtFirstNomineeBankCode.Text;
                        oFirstNominee.NomineeClientId = this.txtFirstNomineeClientId.Text;
                        oFirstNominee.SharePercentageEqualityFlag = this.chkSharePercentageEqualityFlag.Checked ? "Y" : "N";


                        if (this.chkMinor.Checked)
                        {

                            if (this.txtNomineeDOB.Value != "dd/mm/yyyy" && this.txtNomineeDOB.Value.Trim() != "")
                            {
                                oFirstNominee.Date = System.DateTime.Parse(this.txtNomineeDOB.Value, format);
                            }
                            else
                            {
                                oFirstNominee.Date = System.DateTime.MinValue;
                            }

                            oFirstNominee.IsMinor = true;
                            oFirstNominee.MinorNomineeGuardianName = this.txtMinorNomGrdName.Text;
                            oFirstNominee.MinorNomineeGuardianAddress1 = this.txtMinorNomGrdAdd1.Text;
                            oFirstNominee.MinorNomineeGuardianAddress2 = this.txtMinorNomGrdAdd2.Text;
                            oFirstNominee.MinorNomineeGuardianAddress3 = this.txtMinorNomGrdAdd3.Text;
                            oFirstNominee.MinorNomineeGuardianAddress4 = this.txtMinorNomGrdAdd4.Text;
                            oFirstNominee.MinorNomineeGuardianPin = this.txtMinorNomGrdPIN.Text;
                            oFirstNominee.MinorNomineeGuardianCountry = this.ddlMinorNomGrdCountry.SelectedValue;
                            oFirstNominee.MinorNomineeGuardianMobile = this.txtFirstMinorNomineeGuardianMobile.Text;
                            oFirstNominee.MinorNomineeGuardianPhone = this.txtFirstMinorNomineeGuardianPhone.Text;
                            oFirstNominee.MinorNomineeGuardianFax = this.txtFirstMinorNomineeGuardianFax.Text;
                            oFirstNominee.MinorNomineeGuardianEmail = this.txtFirstMinorNomineeGuardianEmail.Text;
                            oFirstNominee.MinorNomineeGuardianAadhar = this.txtFirstMinorNomineeGuardianAadhar.Text;
                            oFirstNominee.MinorNomineeGuardianPan = this.txtFirstMinorNomineeGuardianPan.Text;
                            oFirstNominee.MinorNomineeGuardianAadharVaultRefNo = this.txtFirstMinorNomineeGuardianVaultRefNo.Text;
                            oFirstNominee.NomineeMInorVID = this.txtFirstMinorNomineeGuardianVID.Value;
                        }
                        else
                        {
                            oFirstNominee.IsMinor = false;
                            oFirstNominee.MinorNomineeGuardianName = null;
                            oFirstNominee.MinorNomineeGuardianAddress1 = null;
                            oFirstNominee.MinorNomineeGuardianAddress2 = null;
                            oFirstNominee.MinorNomineeGuardianAddress3 = null;
                            oFirstNominee.MinorNomineeGuardianAddress4 = null;
                            oFirstNominee.MinorNomineeGuardianPin = null;
                            //oFirstNominee.MinorNomineeGuardianCountry=null;
                            oFirstNominee.MinorNomineeGuardianMobile = null;
                            oFirstNominee.MinorNomineeGuardianPhone = null;
                            oFirstNominee.MinorNomineeGuardianFax = null;
                            oFirstNominee.MinorNomineeGuardianEmail = null;
                            oFirstNominee.MinorNomineeGuardianAadhar = null;
                            oFirstNominee.MinorNomineeGuardianPan = null;
                            oFirstNominee.MinorNomineeGuardianAadharVaultRefNo = null;
                            oFirstNominee.NomineeMInorVID = null;
                        }
                        oAccount.FirstNominee = oFirstNominee;
                        //    }
                        // For Second Nominee


                        // if (this.optNomineeTable2.Checked)
                        //  {
                        Nominee oSecondNominee = new Nominee();
                        oSecondNominee.Name = this.txtSecondNomineeName.Text;
                        oSecondNominee.Address1 = this.txtSecondNomineeAddress1.Text;
                        oSecondNominee.Address2 = this.txtSecondNomineeAddress2.Text;
                        oSecondNominee.Address3 = this.txtSecondNomineeAddress3.Text;
                        oSecondNominee.Address4 = this.txtSecondNomineeAddress4.Text;
                        oSecondNominee.ZIP = this.txtSecondNomineePin.Text;



                        oSecondNominee.RelationShip = System.Int32.Parse(this.ddlSecondNomineeRelationshipCode.Items[this.ddlSecondNomineeRelationshipCode.SelectedIndex].Value);

                        if (this.txtSecondNomineeSharePercentage.Text.Trim() != "")
                            oSecondNominee.NomineeSharePercentage = System.Int32.Parse(this.txtSecondNomineeSharePercentage.Text);

                        oSecondNominee.NomineeMobileNo = this.txtSecondNomineeMobileNo.Text;
                        oSecondNominee.NomineePhoneNo = this.txtSecondNomineePhoneNo.Text;
                        oSecondNominee.NomineeFax = this.txtSecondNomineeFax.Text;
                        oSecondNominee.NomineeEmailId = this.txtSecondNomineeEmailId.Text;
                        oSecondNominee.NomineeAadhar = this.txtSecondNomineeAadhar.Text;
                        oSecondNominee.NomineeAadharVaultRefNo = this.txtSecondNomineeVaultRefNumber.Text;
                        oSecondNominee.NomineeVID = this.txtVIDSecondnominee.Value;
                        //if (this.ChkSecondNomineePan.Checked)
                        //{
                        oSecondNominee.NomineePan = this.txtSecondNomineePan.Text;
                        //}
                        oSecondNominee.NomineeBankAcctNo = this.txtSecondNomineeBankAcctNo.Text;
                        oSecondNominee.NomineeBankAcctName = this.txtSecondNomineeBankAcctName.Text;

                        oSecondNominee.NomineeBankAcctType = System.Int32.Parse(this.ddlSecondNomineeBankAcctType.Items[ddlSecondNomineeBankAcctType.SelectedIndex].Value);
                        oSecondNominee.NomineeBankCode = this.txtSecondNomineeBankCode.Text;
                        oSecondNominee.NomineeClientId = this.txtSecondNomineeClientId.Text;
                        if (this.chkFirstSecondGuardianSameFlag.Checked == true)
                            oSecondNominee.FirstSecondGuardianSameFlag = "Y";
                        else
                            oSecondNominee.FirstSecondGuardianSameFlag = "N";
                        //oSecondNominee.FirstSecondGuardianSameFlag = this.chkFirstSecondGuardianSameFlag.Checked ?"Y":"N";
                        //  oSecondNominee.SameGuardianFlag = this.chkSameGuardianFlagSecondNominee.Checked ? "Y" : "N";
                        // oSecondNominee.SharePercentageEqualityFlag = this.chkSharePercentageEqualityFlag.Checked ? "Y" : "N";
                        if (this.chkSecondNomineeIsMinor.Checked)
                        {

                            if (this.txtSecondNomineeDob.Value != "dd/mm/yyyy" && this.txtSecondNomineeDob.Value.Trim() != "")
                            {
                                oSecondNominee.Date = System.DateTime.Parse(this.txtSecondNomineeDob.Value, format);
                            }
                            else
                            {
                                oSecondNominee.Date = System.DateTime.MinValue;
                            }

                            oSecondNominee.IsMinor = true;
                            oSecondNominee.MinorNomineeGuardianName = this.txtSecondMinorNomineeGuardianName.Text;
                            oSecondNominee.MinorNomineeGuardianAddress1 = this.txtSecondMinorNomineeGuardianAddr1.Text;
                            oSecondNominee.MinorNomineeGuardianAddress2 = this.txtSecondMinorNomineeGuardianAddr2.Text;
                            oSecondNominee.MinorNomineeGuardianAddress3 = this.txtSecondMinorNomineeGuardianAddr3.Text;
                            oSecondNominee.MinorNomineeGuardianAddress4 = this.txtSecondMinorNomineeGuardianAddr4.Text;
                            oSecondNominee.MinorNomineeGuardianPin = this.txtSecondMinorNomineeGuardianPin.Text;

                            oSecondNominee.MinorNomineeGuardianMobile = this.txtSecondMinorNomineeGuardianMobile.Text;
                            oSecondNominee.MinorNomineeGuardianPhone = this.txtSecondMinorNomineeGuardianPhone.Text;
                            oSecondNominee.MinorNomineeGuardianFax = this.txtSecondMinorNomineeGuardianFax.Text;
                            oSecondNominee.MinorNomineeGuardianEmail = this.txtSecondMinorNomineeGuardianEmail.Text;
                            oSecondNominee.MinorNomineeGuardianAadhar = this.txtSecondMinorNomineeGuardianAadhar.Text;
                            oSecondNominee.MinorNomineeGuardianPan = this.txtSecondMinorNomineeGuardianPan.Text;
                            oSecondNominee.MinorNomineeGuardianAadharVaultRefNo = this.txtSecondMinorNomineeGuardianVaultRefNo.Text;

                            oSecondNominee.NomineeMInorVID = this.txtSecondMinorNomineeGuardianVID.Value;
                        }
                        else
                        {
                            oSecondNominee.IsMinor = false;
                        }

                        oAccount.SecondNominee = oSecondNominee;

                        // }
                        //For Third Nominee
                        //  if (this.optNomineeTable3.Checked)
                        //   {
                        Nominee oThirdNominee = new Nominee();
                        oThirdNominee.Name = this.txtThirdNomineeName.Text;
                        oThirdNominee.Address1 = this.txtThirdNomineeAddress1.Text;
                        oThirdNominee.Address2 = this.txtThirdNomineeAddress2.Text;
                        oThirdNominee.Address3 = this.txtThirdNomineeAddress3.Text;
                        oThirdNominee.Address4 = this.txtThirdNomineeAddress4.Text;
                        oThirdNominee.ZIP = this.txtThirdNomineePin.Text;

                        // oThirdNominee.Date = this.txtThirdNomineeDob.Text;

                        oThirdNominee.RelationShip = System.Int32.Parse(this.ddlThirdNomineeRelationshipCode.Items[this.ddlThirdNomineeRelationshipCode.SelectedIndex].Value);

                        if (this.txtThirdNomineeSharePercentage.Text.Trim() != "")
                            oThirdNominee.NomineeSharePercentage = System.Int32.Parse(this.txtThirdNomineeSharePercentage.Text);

                        oThirdNominee.NomineeMobileNo = this.txtThirdNomineeMobileNo.Text;
                        oThirdNominee.NomineePhoneNo = this.txtThirdNomineePhoneNo.Text;
                        oThirdNominee.NomineeFax = this.txtThirdNomineeFax.Text;
                        oThirdNominee.NomineeEmailId = this.txtThirdNomineeEmailId.Text;
                        oThirdNominee.NomineeAadhar = this.txtThirdNomineeAadhar.Text;
                        oThirdNominee.NomineeAadharVaultRefNo = this.txtThirdNomineeVaultRefNumber.Text;
                        oThirdNominee.NomineeVID = this.txtVIDThirednominee.Value;
                        //if (this.chkThirdNomineePanNo.Checked)
                        //{
                        oThirdNominee.NomineePan = this.txtThirdNomineePan.Text;
                        //}
                        oThirdNominee.NomineeBankAcctNo = this.txtThirdNomineeBankAcctNo.Text;
                        oThirdNominee.NomineeBankAcctName = this.txtThirdNomineeBankAcctName.Text;
                        oThirdNominee.NomineeBankAcctType = System.Int32.Parse(this.ddlThirdNomineeBankAcctType.Items[ddlThirdNomineeBankAcctType.SelectedIndex].Value);

                        oThirdNominee.NomineeBankCode = this.txtThirdNomineeBankCode.Text;
                        oThirdNominee.NomineeClientId = this.txtThirdNomineeClientId.Text;
                        if (this.chkFirstThirdGuardianSameFlag.Checked == true)
                            oThirdNominee.FirstThirdGuardianSameFlag = "Y";
                        else
                            oThirdNominee.FirstThirdGuardianSameFlag = "N";
                        // oThirdNominee.FirstThirdGuardianSameFlag = this.chkFirstThirdGuardianSameFlag.Checked ? "Y" : "N";
                        // oThirdNominee.SameGuardianFlag = this.chkSameGuardianFlagThirdNominee.Checked ? "Y" : "N";
                        //oThirdNominee.SharePercentageEqualityFlag = this.chkSharePercentageEqualityFlag.Checked ? "Y" : "N";

                        if (this.chkThirdNomineeIsMinor.Checked)
                        {

                            if (this.txtThirdNomineeDob.Value != "dd/mm/yyyy" && this.txtThirdNomineeDob.Value.Trim() != "")
                            {
                                oThirdNominee.Date = System.DateTime.Parse(this.txtThirdNomineeDob.Value, format);
                            }
                            else
                            {
                                oThirdNominee.Date = System.DateTime.MinValue;
                            }

                            oThirdNominee.IsMinor = true;
                            oThirdNominee.MinorNomineeGuardianName = this.txtThirdMinorNomineeGuardianName.Text;
                            oThirdNominee.MinorNomineeGuardianAddress1 = this.txtThirdMinorNomineeGuardianAddr1.Text;
                            oThirdNominee.MinorNomineeGuardianAddress2 = this.txtThirdMinorNomineeGuardianAddr2.Text;
                            oThirdNominee.MinorNomineeGuardianAddress3 = this.txtThirdMinorNomineeGuardianAddr3.Text;
                            oThirdNominee.MinorNomineeGuardianAddress4 = this.txtThirdMinorNomineeGuardianAddr4.Text;
                            oThirdNominee.MinorNomineeGuardianPin = this.txtThirdMinorNomineeGuardianPin.Text;

                            oThirdNominee.MinorNomineeGuardianMobile = this.txtThirdMinorNomineeGuardianMobile.Text;
                            oThirdNominee.MinorNomineeGuardianPhone = this.txtThirdMinorNomineeGuardianPhone.Text;
                            oThirdNominee.MinorNomineeGuardianFax = this.txtThirdMinorNomineeGuardianFax.Text;
                            oThirdNominee.MinorNomineeGuardianEmail = this.txtThirdMinorNomineeGuardianEmail.Text;
                            oThirdNominee.MinorNomineeGuardianAadhar = this.txtThirdMinorNomineeGuardianAadhar.Text;
                            oThirdNominee.MinorNomineeGuardianPan = this.txtThirdMinorNomineeGuardianPan.Text;
                            oThirdNominee.MinorNomineeGuardianAadharVaultRefNo = this.txtThirdMinorNomineeGuardianVaultRefNo.Text;
                            oThirdNominee.NomineeMInorVID = this.txtThirdMinorNomineeGuardianVID.Value;
                        }
                        else
                        {
                            oThirdNominee.IsMinor = false;
                        }
                        oAccount.ThirdNominee = oThirdNominee;
                        // }




                        /*Guardian oFirstGuardian = new Guardian();  	 
						oFirstGuardian.Name = 	  this.txtNGName.Text  ;
						oFirstGuardian.Address1 = this.txtNGAddress1.Text  ;
						oFirstGuardian.Address2 = this.txtNGAddress2.Text   ;
						oFirstGuardian.Address3 = this.txtNGAddress3.Text  ;
						oFirstGuardian.Address4 = this.txtNGAddress4.Text ;
						oFirstGuardian.ZIP =   	this.txtNGZIP.Text  ;
						oAccount.FirstGuardian = oFirstGuardian	;	*/
                    }

                    if (this.optGuardian.Checked)
                    {
                        oAccount.NomineeGuardianIndicator = AccountManager.TYPE_GUARDIAN;
                        Guardian oFirstGuardian = new Guardian();
                        oFirstGuardian.Name = this.txtNGName.Text;
                        oFirstGuardian.Address1 = this.txtNGAddress1.Text;
                        oFirstGuardian.Address2 = this.txtNGAddress2.Text;
                        oFirstGuardian.Address3 = this.txtNGAddress3.Text;
                        oFirstGuardian.Address4 = this.txtNGAddress4.Text;
                        //oFirstGuardian.Country = this.ddlNGCountry.SelectedValue;
                        oFirstGuardian.ZIP = this.txtNGZIP.Text;
                        //Added by Chandni on 2-11-2016
                        /*       if (this.txtFirstNomineeSharePercentage.Text.Trim() != "")
                                   oFirstGuardian.NomineeSharePercentage = System.Int32.Parse(this.txtFirstNomineeSharePercentage.Text);
                               oFirstGuardian.NomineeMobileNo = this.txtFirstNomineeMobileNo.Text;
                               oFirstGuardian.NomineePhoneNo = this.txtFirstNomineePhoneNo.Text;
                               oFirstGuardian.NomineeFax = this.txtFirstNomineeFax.Text;
                               oFirstGuardian.NomineeEmailId = this.txtFirstNomineeEmailId.Text;
                               oFirstGuardian.NomineeAadhar = this.txtFirstNomineeAadhar.Text;
                               oFirstGuardian.NomineePan = this.txtFirstNomineePan.Text;
                               oFirstGuardian.NomineeBankAcctNo = this.txtFirstNomineeBankAcctNo.Text;
                               oFirstGuardian.NomineeBankAcctName = this.txtFirstNomineeBankAcctName.Text;
                               oFirstGuardian.NomineeBankAcctType = System.Int32.Parse(this.ddlFirstNomineeBankAcctType.Items[ddlFirstNomineeBankAcctType.SelectedIndex].Value);
                               oFirstGuardian.NomineeBankCode = this.txtFirstNomineeBankCode.Text;
                               oFirstGuardian.NomineeClientId = this.txtFirstNomineeClientId.Text;
                               oFirstGuardian.SharePercentageEqualityFlag = this.chkSharePercentageEqualityFlag.Checked ? "Y" : "N";*/


                        oAccount.FirstGuardian = oFirstGuardian;
                        //SBI CAP Minor Holder's Nominee Details
                        oAccount.MinorHolderNomineeFlag = this.chkMinorHldrNominee.Checked ? "Y" : "N";
                        oAccount.MinorHolderNomineeName = this.txtMinorHldrNomName.Text;
                        oAccount.MinorHolderNomineeAdd1 = this.txtMinorHldrNomAdd1.Text;
                        oAccount.MinorHolderNomineeAdd2 = this.txtMinorHldrNomAdd2.Text;
                        oAccount.MinorHolderNomineeAdd3 = this.txtMinorHldrNomAdd3.Text;
                        oAccount.MinorHolderNomineeAdd4 = this.txtMinorHldrNomAdd4.Text;
                        //oAccount.MinorHolderNomineeCountry = this.ddlMinorHldrNomCountry.SelectedValue;
                        oAccount.MinorHolderNomineePin = this.txtMinorHldrNomPIN.Text;

                    }



                    #endregion
                    #region //FINANCIAL DETAILS 
                    //Divident Bank Details   
                    Bank oDividentBank = new Bank();
                    oDividentBank.AccountNumber = this.txtBnkAccntNo.Text;
                    oDividentBank.AccountType = this.lstBnkAccntType.Value;
                    oDividentBank.Name = this.txtBnkName.Text;
                    oDividentBank.MICR = this.txtBnkMICR.Text;
                    oDividentBank.Address1 = this.txtBnkAddress.Text;
                    oDividentBank.Address2 = this.txtBnkAddress2.Text;
                    oDividentBank.Address3 = this.txtBnkAddress3.Text;
                    oDividentBank.Address4 = this.txtBnkAddress4.Text;
                    //ADDED BY RAGHUNATH : TO SET FinancialStatus & NatureOfBusiness.	
                    oDividentBank.FinancialStatus = this.lstFinancialStatus.Value;

                    oDividentBank.NatureOfBusiness = this.txtNatureOfBusiness.Text;

                    oDividentBank.PIN = this.txtBnkPIN.Text;
                    oAccount.DividentBank = oDividentBank;
                    oAccount.ITPANumber = this.txtITPANo.Text;
                    //Added on 28-03 by jigar
                    // Reason: to make PAN no compulsory.
                    //Start
                    if (this.chkFirstHolderPanNo.Checked == true)
                    {
                        oAccount.FirstHolderPanFlag = "Y";
                    }
                    else
                    {
                        oAccount.FirstHolderPanFlag = "N";
                    }
                    if (this.txtSecHolderName.Text.Trim().Length > 0 && this.chkSecondHolderPanNo.Checked == true)
                    //if(this.txtSecHolderName.Text.Trim().Length > 0 && this.chkSecondHolderPanNo.Checked == true )
                    {
                        oAccount.SecondHolderPanFlag = "Y";
                    }
                    else
                    {
                        oAccount.SecondHolderPanFlag = "N";
                    }
                    if (this.txtTrdHolderName.Text.Trim().Length > 0 && this.chkThirdHolderPanNo.Checked == true)
                    {
                        oAccount.ThirdHolderPanFlag = "Y";
                    }
                    else
                    {
                        oAccount.ThirdHolderPanFlag = "N";
                    }
                    //End
                    //Chandani Added on 28/10/2016
                    if (this.ChkFirstNomineePan.Checked == true)
                    {
                        oAccount.FirstNomineePanFlag = "Y";
                    }
                    else
                    {
                        oAccount.FirstNomineePanFlag = "N";
                    }

                    if (this.ChkSecondNomineePan.Checked == true)
                    {
                        oAccount.SecondNomineePanFlag = "Y";
                    }
                    else
                    {
                        oAccount.SecondNomineePanFlag = "N";
                    }

                    if (this.chkThirdNomineePanNo.Checked == true)
                    {
                        oAccount.ThirdNomineePanFlag = "Y";
                    }
                    else
                    {
                        oAccount.ThirdNomineePanFlag = "N";
                    }
                    //End

                    oAccount.MAPINId = this.txtFstMapinId.Text;
                    oAccount.MobileNo = this.txtFstMobileNo.Text;
                    oAccount.SMSFlag = this.chkFstSMSFlag.Checked ? "Y" : "N";


                    oAccount.AddressProofNotReceived = this.chkAddressProofNotReceived.Checked ? "Y" : "N";
                    oAccount.SARALFlag = this.chkSARALFlag.Checked ? "Y" : "N";
                    oAccount.PositiveConfirmationFlag = this.chkPositiveConfirmation.Checked ? "Y" : "N";
                    oAccount.FirstHolderRelFlagForMobileno = this.chkFstFamilyFlagMobile.Checked ? "Y" : "N";
                    oAccount.SecondHolderRelFlagForMobileno = this.chkSecFamilyFlagMobile.Checked ? "Y" : "N";
                    oAccount.ThirdHolderRelFlagForMobileno = this.chkTrdFamilyFlagMobile.Checked ? "Y" : "N";
                    oAccount.FirstHolderRelFlagForEmail = this.chkFstFamilyFlagEmail.Checked ? "Y" : "N";
                    oAccount.SecondHolderRelFlagForEmail = this.chkSecFamilyFlagEmail.Checked ? "Y" : "N";
                    oAccount.ThirdHolderRelFlagForEmail = this.chkTrdFamilyFlagEmail.Checked ? "Y" : "N";

                    oAccount.FirstHolderRelCodeForMobileno = this.ddlFirstHolderMobileRelation.SelectedValue;
                    oAccount.FirstHolderRelCodeForEmail = this.ddlFirstHolderEmailRelation.SelectedValue;

                    oAccount.FirstHolderRelNameforMobileno = this.txtFirstHolderMobileName.Text;
                    oAccount.FirstHolderRelNameforEmail = this.txtFirstHolderEmailName.Text;
                    oAccount.FirstHolderRelPanforMobileno = this.txtFirstHolderMobilePAN.Text;
                    oAccount.FirstHolderRelPanforEmail = this.txtFirstHolderEmailPAN.Text;

                    oAccount.SecondHolderRelCodeForMobileno = this.ddlSecondHolderMobileRelation.SelectedValue;
                    oAccount.SecondHolderRelNameforMobileno = this.txtSecondHolderMobileName.Text;
                    oAccount.SecondHolderRelPanforMobileno = this.txtSecondHolderMobilePAN.Text;

                    oAccount.SecondHolderRelCodeForEmail = this.ddlSecondHolderEmailRelation.SelectedValue;
                    oAccount.SecondHolderRelNameforEmail = this.txtSecondHolderEmailName.Text;
                    oAccount.SecondHolderRelPanforEmail = this.txtSecondHolderEmailPAN.Text;

                    oAccount.ThirdHolderRelCodeForMobileno = this.ddlThirdHolderMobileRelation.SelectedValue;
                    oAccount.ThirdHolderRelNameforMobileno = this.txtThirdHolderMobileName.Text;
                    oAccount.ThirdHolderRelPanforMobileno = this.txtThirdHolderMobilePAN.Text;

                    oAccount.ThirdHolderRelCodeForEmail = this.ddlThirdHolderEmailRelation.SelectedValue;
                    oAccount.ThirdHolderRelNameforEmail = this.txtThirdHolderEmailName.Text;
                    oAccount.ThirdHolderRelPanforEmail = this.txtThirdHolderEmailPAN.Text;

                    oAccount.TaxDeductStatus = this.txtDeductStatus.Text;
                    oAccount.RBIReferenceNumber = this.txtRBIRefNo.Text;
                    if (this.txtRBIApprovalDate.Value == "dd/mm/yyyy" || this.txtRBIApprovalDate.Value.Trim() == "")
                        oAccount.RBIApprovalDate = System.DateTime.MinValue;
                    else
                        oAccount.RBIApprovalDate =
                            System.DateTime.Parse(this.txtRBIApprovalDate.Value, format);
                    #endregion
                    #region //SIGNATORIES 
                    oAccount.Signatories = new ArrayList();
                    char[] delemiter = new char[1] { ',' };

                    if (Request.Form["txtReference"] != null)
                    {
                        for (int i = 0; i < Request.Form["txtReference"].Split(delemiter).Length; i++)
                        {

                            Signatory oSignatory = new Signatory();
                            //change the line so that it will start with digit 2 and not from zero
                            //oSignatory.Number  = i ;
                            oSignatory.Number = i + 1;
                            oSignatory.AcctId = oAccount.AcctID;
                            if (hdnDPMVersion.Value == "12.0")
                            {
                                try
                                {
                                    if (Request.Form["txtReference"] != "")
                                    {
                                        oSignatory.SignatoryId = Int64.Parse(Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";", ","));
                                    }
                                    else
                                    {
                                        oSignatory.SignatoryId = -1;
                                    }
                                }
                                catch (Exception Ex)
                                {
                                    oSignatory.SignatoryId = -1;
                                }
                            }
                            else
                            {
                                oSignatory.Reference = Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";", ",");
                                oSignatory.SignatoryId = -1;
                            }

                            oSignatory.Name = Request.Form["txtSignatoryName"].Split(delemiter)[i].ToString().Replace(";", ",");
                            oSignatory.Indicator = System.Int32.Parse(Request.Form["txtCategoryValue"].Split(delemiter)[i].ToString());

                            oSignatory.Reference = Request.Form["txtSigReference"].Split(delemiter)[i].ToString().Replace(";", ",");


                            oAccount.Signatories.Add(oSignatory);
                        }

                        Session["SigDetails"] = oAccount.Signatories;
                    }
                    #endregion

                    #region Coparceners
                    if (AccntType == 16)
                    {
                        oAccount.CopercenerDetails = new ArrayList();
                        if (Request.Form["txtCoparcenerName"] != null)
                        {
                            System.IFormatProvider dtformat =
                                new System.Globalization.CultureInfo("en-GB", true);
                            for (int i = 0; i < Request.Form["txtCoparcenerName"].Split(delemiter).Length; i++)
                            {
                                eDPBOS.NSDL.Components.Coparcener oCoparcener = new eDPBOS.NSDL.Components.Coparcener();

                                if (oAccount.AcctID != "")
                                {
                                    oCoparcener.AcctId = int.Parse(oAccount.AcctID);
                                }
                                //else
                                //{
                                //    if (hdnSelectedItem.Value.Trim() != "")
                                //    {
                                //        oCoparcener.AcctId = int.Parse(hdnSelectedItem.Value.Trim());
                                //    }
                                //}

                                if (Request.Form["txtCoparcenerName"].Split(delemiter)[i].ToString() != "")
                                    oCoparcener.CoparcenerName = Request.Form["txtCoparcenerName"].Split(delemiter)[i].ToString();
                                oCoparcener.Gender = int.Parse(Request.Form["lstGender"].Split(delemiter)[i].ToString());
                                if (Request.Form["txtDOB"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
                                    oCoparcener.DOB = DateTime.Parse(Request.Form["txtDOB"].Split(delemiter)[i].ToString(), dtformat);
                                else
                                    oCoparcener.DOB = DateTime.MinValue;
                                if (Request.Form["txtRelationWithKarta"].Split(delemiter)[i].ToString() != "")
                                    oCoparcener.RelationWithKarta = Request.Form["txtRelationWithKarta"].Split(delemiter)[i].ToString();
                                oCoparcener.CoparorMember = int.Parse(Request.Form["lsCoparorMember"].Split(delemiter)[i].ToString());
                                oAccount.CopercenerDetails.Add(oCoparcener);
                            }
                            Session["CopercDetails"] = oAccount.CopercenerDetails;
                        }
                    }
                    #endregion coparceners

                    if (hdnDPMVersion.Value == "12.0")
                    {
                        oAccount.POADetails = new ArrayList();
                        if (Request.Form["lstHolderNo"] != null)
                        {

                            System.IFormatProvider dtformat =
                                new System.Globalization.CultureInfo("en-GB", true);
                            for (int i = 0; i < Request.Form["lstHolderNo"].Split(delemiter).Length; i++)
                            {
                                POA oPOA = new POA();

								if (oAccount.AcctID != "")
								{
									oPOA.AcctId = int.Parse(oAccount.AcctID);
								}
								else
								{
									if (hdnSelectedItem.Value.Trim() != "")
									{
										oPOA.AcctId = int.Parse(hdnSelectedItem.Value.Trim());
									}
								}

                                //oPOA.AcctId = int.Parse(oAccount.AcctID);

                                if (Request.Form["txtEffectiveFrom"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
                                    oPOA.CreationDate = DateTime.Parse(Request.Form["txtEffectiveFrom"].Split(delemiter)[i].ToString(), dtformat);
                                else
                                    oPOA.CreationDate = DateTime.MinValue;


                                if (Request.Form["txtEffectiveTo"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
                                    oPOA.DeactivationDate = DateTime.Parse(Request.Form["txtEffectiveTo"].Split(delemiter)[i].ToString(), dtformat);
                                else
                                    oPOA.DeactivationDate = DateTime.MinValue;


                                oPOA.HolderIndicator = int.Parse(Request.Form["lstHolderNo"].Split(delemiter)[i].ToString());
                                oPOA.POAID = int.Parse(Request.Form["txtPoaId"].Split(delemiter)[i].ToString());
                                oPOA.POAType = Request.Form["lstPoaType"].Split(delemiter)[i].ToString();
                                oPOA.Remarks = Request.Form["txtRemarks"].Split(delemiter)[i].ToString();
                                oAccount.POADetails.Add(oPOA);

                            }
                            Session["POADetails"] = oAccount.POADetails;
                        }
                    }

                    //Other	details 
                    oAccount.StatementFrequiency = lstStatementFrequency.Value;
                    oAccount.BillScheme = this.txtBillScheme.Text;
                    #region // Payment Details 
                    PaymentDetails oPaymentDetails = new PaymentDetails();
                    if (this.txtPDFees.Text.ToString().Trim().Length == 0)
                        oPaymentDetails.MembershipFees = 0;
                    else
                        oPaymentDetails.MembershipFees = System.Double.Parse(this.txtPDFees.Text);

                    if (this.txtPDDepositAmt.Text.ToString().Trim().Length == 0)
                        oPaymentDetails.DepositAmount = 0;
                    else
                        oPaymentDetails.DepositAmount = System.Double.Parse(this.txtPDDepositAmt.Text);

                    if (this.txtPDCash.Text.ToString().Trim().Length == 0)
                        oPaymentDetails.CashAmount = -1;
                    else
                        oPaymentDetails.CashAmount = System.Double.Parse(this.txtPDCash.Text);

                    if (this.txtPDChequeAmount.Text.ToString().Trim().Length == 0)
                        oPaymentDetails.ChequeAmount = 0;
                    else
                        oPaymentDetails.ChequeAmount = System.Double.Parse(this.txtPDChequeAmount.Text);
                    oPaymentDetails.ReceiptNumber = this.txtPDRecepient.Text;
                    oPaymentDetails.DepositReceiptNumber = this.txtPDDepoRecNo.Text;
                    oPaymentDetails.PaymentMode = System.Char.Parse(this.lstPDPM.Items[this.lstPDPM.SelectedIndex].Value); //'C';//this.lstPDPM.DataValueField.ToCharArray()[0];

                    oPaymentDetails.ChequeNumber = this.txtPDChequeNumber.Text;
                    oPaymentDetails.BankName = this.txtPDBankName.Text;
                    oAccount.oPaymentDetails = oPaymentDetails;
                    #endregion
                    #region //charges Account properties ...  					
                    Bank oChargesBank = new Bank();
                    oChargesBank.AccountNumber = this.txtCBankAcctNumber.Text.Trim();
                    oChargesBank.AccountType = this.lstCBankAccntType.Value.Trim();
                    oChargesBank.Name = this.txtCBankName.Text.Trim();
                    oChargesBank.MICR = this.txtCMICR.Text.Trim();
                    oChargesBank.BankCode = this.txtCBankCode.Text.Trim();
                    oAccount.ChargesBank = oChargesBank;
                    #endregion
                    #region // document submitted list 
                    ArrayList oDocuments = new ArrayList();
                    foreach (ListItem document in ChklstDocumentRecieved.Items)
                    {
                        if (document.Selected)
                        {
                            oDocuments.Add(document);
                        }

                    }
                    oAccount.oDocumentRecieved = oDocuments;
                    #endregion


                    #region //Special Accountt list 
                    ArrayList oSpecialAccount = new ArrayList();
                    foreach (ListItem splAcct in ChkSpecialAcct.Items)
                    {
                        if (splAcct.Selected)
                        {
                            oSpecialAccount.Add(splAcct);
                        }

                    }
                    oAccount.oSpecialAccts = oSpecialAccount;
                    #endregion

                    //PMLA Account Category Details
                    if (this.chkStaffAcct.Checked)
                        oAccount.PMLAStaffAccount = "Y";
                    else
                        oAccount.PMLAStaffAccount = "N";

                    if (this.chkCSC.Checked)
                        oAccount.PMLAClientWithSpecialCategory = "Y";
                    else
                        oAccount.PMLAClientWithSpecialCategory = "N";

                    if (this.chkHouseAcct.Checked)
                        oAccount.PMLAHouseAccount = "Y";
                    else
                        oAccount.PMLAHouseAccount = "N";

                    if (this.chkSuspBackground.Checked)
                        oAccount.PMLAAcctWithSuspBackground = "Y";
                    else
                        oAccount.PMLAAcctWithSuspBackground = "N";

                    if (this.chkCircTrading.Checked)
                        oAccount.PMLACircularTradingAccts = "Y";
                    else
                        oAccount.PMLACircularTradingAccts = "N";

                    if (this.chkAcctClosetoEstablishEntities.Checked)
                        oAccount.PMLAEstabishedBussEntitiesAccts = "Y";
                    else
                        oAccount.PMLAEstabishedBussEntitiesAccts = "N";

                    if (this.chkOthers.Checked)
                        oAccount.PMLAOtherAccts = "Y";
                    else
                        oAccount.PMLAOtherAccts = "N";

                    //if (this.txtPMLARemarks.Value != "" )
                    //{
                    oAccount.PMLARemarks = this.txtPMLARemarks.Value;
                    //}

                    if (this.txtFranchiseCode.Value != "")
                    {
                        oAccount.FranchiseCode = this.txtFranchiseCode.Value;
                    }
                    else
                    {
                        oAccount.FranchiseCode = "";
                    }

                    /// check if time stamp is a match 	
                    #region EMAIL Details		
                    if (lstGroup.SelectedIndex != 0)
                        oAccount.GroupName = lstGroup.Value;
                    else
                        oAccount.GroupName = "";
                    if (lstReportFormat.Value != "0")
                        oAccount.CompressedMail = lstCompression.Value;
                    else
                        oAccount.CompressedMail = "N";
                    if (lstReportFormat.SelectedIndex != 0)
                        oAccount.ReportFormat = lstReportFormat.Value;
                    else
                        oAccount.ReportFormat = "";

                    if (chkSignPDFDigitally.Checked)
                        oAccount.SignedPDF = "Y";
                    else
                        oAccount.SignedPDF = "N";

                    if (ChkEStatement.Checked)
                        oAccount.Estatment = "Y";
                    else
                        oAccount.Estatment = "N";

                    if (chkEncPDFWithPWD.Checked)
                        oAccount.EncryptedPDF = "Y";
                    else
                        oAccount.EncryptedPDF = "N";

                    if (hdnDPMVersion.Value == "12.0")
                    {
                        if (chkFirstHolderAuthFlag.Checked)
                            oAccount.FirstHolderAuthFlag = "Y";
                        else
                            oAccount.FirstHolderAuthFlag = "N";

                        if (chkSecondHolderAuthFlag.Checked)
                            oAccount.SecondHolderAuthFlag = "Y";
                        else
                            oAccount.SecondHolderAuthFlag = "N";

                        if (chkThirdHolderAuthFlag.Checked)
                            oAccount.ThirdHolderAuthFlag = "Y";
                        else
                            oAccount.ThirdHolderAuthFlag = "N";

                        if (chkCommodityFlag.Checked)
                            oAccount.CommodityFlag = "Y";
                        else
                            oAccount.CommodityFlag = "N";

                        oAccount.IFSC = txtIFSC.Text.Trim();
                    }



                    #endregion

                    DateTime currentTimeStamp = DateTime.Now;

                    currentTimeStamp = oAccount.GetLastModTimeStamp();

                    if (client_mode == "NEW")
                        currentTimeStamp = oAccount.GetLastModTimeStampNew();


                    if (client_mode == "EXST")
                        currentTimeStamp = oAccount.GetLastModTimeStamp();


                    if (this.hdnPreviousTimeStamp.Value != currentTimeStamp.ToString() && this.hdnCommand.Value != "ADD")
                    {
                        this.lblMsgForm.Text = "[Modification denied ,account have changed]";

                        try
                        {
                            oTrans.Rollback();
                        }
                        catch { }
                        fillForm(this.hdnSelectedItem.Value);
                        return;
                    }

                    // OBJECT UPDATE COMMAND 
                    if (chkPOAFlag.Checked == true)
                        oAccount.Poa_flag = "Y";
                    else
                        oAccount.Poa_flag = "N";

                    Trace.Warn("Client_Mode : " + client_mode);

                    Trace.Warn("Calling Update");
                    oAccount.Client_Mode = client_mode;
                    oAccount.BSDA = chkBSDA.Checked ? "Y" : "N";
                    if (hdnVoluntaryNonBSDA.Value.ToUpper() == "TRUE")
                        oAccount.NonVoluntaryBSDA = chkNonVoluntaryBSDA.Checked ? "Y" : "N";
                    oAccount.RGESS = chkRGESS.Checked ? "Y" : "N";
                    oAccount.CCF = chkCCF.Checked ? "Y" : "N";
                    oAccount.FirstEmailRTA = chkFirstEmailRTA.Checked ? "Y" : "N";
                    oAccount.SecondEmailRTA = chkSecondEmailRTA.Checked ? "Y" : "N";
                    oAccount.ThirdEmailRTA = chkThirdEmailRTA.Checked ? "Y" : "N";
                    oAccount.AadharIdFirstHolder = txtAadharIdFirstHolder.Value;
                    oAccount.AadharIdSecondHolder = txtAadharIdSecondHolder.Value;
                    oAccount.AadharIdThirdHolder = txtAadharIdThirdHolder.Value;
                    oAccount.CustIdFirstHolder = txtCustIdFirstHolder.Value;
                    oAccount.CustIdSecondHolder = txtCustIdSecondHolder.Value;
                    oAccount.CustIdThirdHolder = txtCustIdThirdHolder.Value;
                    oAccount.NameAsAadhar = txtNameAsAadharFirstHolder.Value;
                    oAccount.SecondHolder.NameAsAadhar = txtNameAsAadharSecHolder.Value;
                    oAccount.ThirdHolder.NameAsAadhar = txtNameAsAadharThrdHolder.Value;
                    oAccount.ShareAadharDetails = chkShareAadharDetailsFrstHolder.Checked ? "Y" : "N";
                    oAccount.SecondHolder.ShareAadharDetails = chkShareAadharDetailsSecHolder.Checked ? "Y" : "N";
                    oAccount.ThirdHolder.ShareAadharDetails = chkShareAadharDetailsThrdHolder.Checked ? "Y" : "N";
                    oAccount.AadharVaultno = txtAadharVaultRefFirstHolder.Value;
                    oAccount.VID = txtVIDfirstholder.Value;

                    //Added by kiran for Karta fields
                    // oAccount.KartaName = txtNameOfKarta.Value;
                    oAccount.KartafatherName = txtkartaFathersName.Value;
                    if (optMaleKarta.Checked)
                        oAccount.KaratGender = "M";
                    if (optFemaleKarta.Checked)
                        oAccount.KaratGender = "F";
                    if (this.txtkartaDateofBirth.Value == "dd/mm/yyyy" || this.txtkartaDateofBirth.Value.Trim() == "")
                        oAccount.KartaDateofbirth = System.DateTime.MinValue;
                    else
                        oAccount.KartaDateofbirth = System.DateTime.Parse(this.txtkartaDateofBirth.Value, format);
                    oAccount.kartaPAN = txtkartaPAN.Value;
                    oAccount.karataVID = txtKartaVID.Value;
                    oAccount.karataAdharvaultno = txtKartaAdharVaultno.Value;
                    oAccount.karatAdharId = txtkartaAdhar.Value;
                    //end

                    oAccount.SecondHolder.AadharVaultno = txtAadharVaultRefSecHolder.Value;
                    oAccount.ThirdHolder.AadharVaultno = txtAadharVaultRefThrdHolder.Value;
                    oAccount.SecondHolder.VID = txtVIDsecondholder.Value;
                    oAccount.ThirdHolder.VID = txtVIDthiredholder.Value;

                    //	if(chkFATCACitizenShip.Checked)
                    //	oAccount.FATCADetails += chkFATCACitizenShip.Value + ",";

                    //	if(chkFATCAGreenCard.Checked)
                    //		oAccount.FATCADetails += chkFATCAGreenCard.Value + ",";


                    oAccount.FATCADetails = chkFATCAIncome.Checked ? "Y" : "N";

                    oAccount.FATCACountry = txtFatcaCountryofBirth.Text;
                    oAccount.FATCAPlace = txtFatcaPlaceofBirth.Text;
                    oAccount.FATCATINCountry = txtTINCountry.Text;
                    oAccount.FATCATINNO = txtTINNo.Text;
                    oAccount.FATCATINTYPE = txtTINType.Text;
                    oAccount.GSTIN = txt1stHldGSTIN.Value;
                    oAccount.KYCRefNo = txtKYCRefNo1.Value;

                    if (chkDisBookNow.Checked)
                        oAccount.DISIssuanceFlag = chkDisBookNow.Value;
                    else
                        oAccount.DISIssuanceFlag = chkDisBookLater.Value;

                    //Update Care of Flag SBI CAP
                    oAccount.CareOfAddressFlag = chkCareOfAdd.Checked ? "Y" : "N";

                    //Added by kajal for HUF
                    if (AccntType == 16)
                    {
                        if (txtNoOfMembers.Value != null && txtNoOfMembers.Value != "")
                        {
                            oAccount.NoOfMembers = Convert.ToInt16(txtNoOfMembers.Value);
                        }
                        else
                        {
                            oAccount.NoOfMembers = 0;
                        }

                        if (chkAncestralflg.Checked)
                            oAccount.Ancestralflg = 1;
                        else
                            oAccount.Ancestralflg = 0;
                    }
                    if (AccntType == 16 || AccntType == 1 || AccntType == 4 || AccntType == 7 || AccntType == 13)
                    {
                        if (txtUPID.Value != null && txtUPID.Value != "")
                        {
                            oAccount.UPIID = txtUPID.Value;
                        }
                        else
                        {
                            oAccount.UPIID = null;
                        }
                    }
                    if (AccntType == 1 || AccntType == 4 || AccntType == 7 || AccntType == 13)
                    {
                        if (chkFrstHldrAadharAuthUIDAI.Checked)
                            oAccount.FrstHldrAadharAuthUIDAI = 'Y';
                        else
                            oAccount.FrstHldrAadharAuthUIDAI = 'N';

                        if (chkSecHldrAadharAuthUIDAI.Checked)
                            oAccount.SecHldrAadharAuthUIDAI = 'Y';
                        else
                            oAccount.SecHldrAadharAuthUIDAI = 'N';

                        if (chkThrdHldrAadharAuthUIDAI.Checked)
                            oAccount.thrdHldrAadharAuthUIDAI = 'Y';
                        else
                            oAccount.thrdHldrAadharAuthUIDAI = 'N';
                    }

                    if (AccntType == 1)
                    {
                        if (oAccount.AadharIdFirstHolder == "")
                        {
                            oAccount.FrstHldrReasonofAdhrNonupdate = ddlFrstHldrReasonofAdhrNonupdate.SelectedIndex;
                        }
                        else
                        {
                            oAccount.FrstHldrReasonofAdhrNonupdate = 0;
                        }
                        if (oAccount.AadharIdSecondHolder == "")
                        {
                            oAccount.SecHldrReasonofAdhrNonupdate = ddlSecHldrReasonofAdhrNonupdate.SelectedIndex;
                        }
                        else
                        {
                            oAccount.SecHldrReasonofAdhrNonupdate = 0;
                        }
                        if (oAccount.AadharIdThirdHolder == "")
                        {
                            oAccount.ThrdHldrReasonofAdhrNonupdate = ddlthrdHldrReasonofAdhrNonupdate.SelectedIndex;
                        }
                        else
                        {
                            oAccount.ThrdHldrReasonofAdhrNonupdate = 0;
                        }
                    }
                    //end


                    if (oAccount.AcctOpenInsertModeSP.ToString().Trim().ToUpper() == "Y")
                    {
                        if(oAccount.Update(this.oUserSession.UserId, ref Acct_Id, ref retMsg))
                        {
                            oAccount.AcctID = Acct_Id;
                            //need to handle accordingly on basis of sp's output parameters value
                            Trace.Warn("After Update Successful");
                            int status;
                            Trace.Warn("Calling GetTransactionStatus");
                            if (client_mode == "NEW")
                                status = oAccount.GetTransactionStatusNew();
                            else
                                status = oAccount.GetTransactionStatus();


                            this.hdnCommand.Value = "MODIFY";
                            oAccount.OP_ID = hdnCommand.Value.ToString();
                            this.hdnSelectedItem.Value = Acct_Id;
                            //this.lblMsgForm.Text = "Information saved [" + oAccount.AcctID + "]";
                            this.lblMsgForm.Text = "Information saved [" + Acct_Id + "]";
                            if (this.chkRegisterOnly.Checked)
                            {
                                oAccount.SetStatus(AccountManager.STATE_REGISTERED_AT_BO);
                                this.lblMsgForm.Text = "Registered [" + oAccount.AcctID + "]";
                            }
                            else if (status == AccountManager.STATE_REGISTERED_AT_BO)
                            {
                                oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
                                this.lblMsgForm.Text = "Captured [" + oAccount.AcctID + "]";
                            }
                            else if (status == AccountManager.CAPTURED_AT_DPM)
                            {
                                oAccount.SetStatus(AccountManager.MODIFIED);
                                this.lblMsgForm.Text = "Modified [" + oAccount.AcctID + "]";
                            }
                            else if (status == AccountManager.CANCELLED_AT_BO)
                            {
                                oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
                                this.lblMsgForm.Text = "[Modified  " + oAccount.AcctID + "]";
                            }

                            string sScriptHtml = "<script> alert('" + this.lblMsgForm.Text + "')</script>";
                            this.RegisterClientScriptBlock("script", sScriptHtml);
                            Trace.Warn("Calling Commit");
                            oTrans.Commit();

                            this.chkWarnings.Style["display"] = "none";
                            this.lblWarnigs.Style["display"] = "none";
                            this.chkWarnings.Checked = false;

                            bool IsOperationAllowed = false;
                            eDPBOS.UserManager oUserManager = new UserManager();
                            oUserManager.dataConnection = this.oSYSCon;
                            oUserManager.Initialize();
                            IsOperationAllowed = oUserManager.CheckUserAccessForOperation(oUserSession.UserId, OperationManager.NSDL.AUTHORISE_CLIENT_ACCOUNT);
                            cmdRelase.Visible = IsOperationAllowed;

                            Trace.Warn("Calling Fill Form");
                            fillForm(this.hdnSelectedItem.Value);
                            Trace.Warn("Calling Fill Form Ends");                          
                        }
                        else
                        {
                          Trace.Warn("After Update Fail" + oAccount.GetLastError().Message);
                          this.lblMsgForm.Text = "[" + oAccount.GetLastError().Message + "]";
                          this.lblMsgForm.ToolTip = oAccount.GetLastError().Details.Message;
                          Trace.Warn("Calling Update Error : " + oAccount.GetLastError().Message);
                          oTrans.Rollback();
                        }

                    }
                    else { 
                        if (!oAccount.Update(this.oUserSession.UserId, ref Acct_Id, ref retMsg))
                        {
                            Trace.Warn("After Update Fail" + oAccount.GetLastError().Message);
                            this.lblMsgForm.Text = "[" + oAccount.GetLastError().Message + "]";
                            this.lblMsgForm.ToolTip = oAccount.GetLastError().Details.Message;
                            Trace.Warn("Calling Update Error : " + oAccount.GetLastError().Message);
                            oTrans.Rollback();
                        }
                        else
                        {
                            Trace.Warn("After Update Successful");
                            int status;
                            Trace.Warn("Calling GetTransactionStatus");

                            if (client_mode == "NEW")
                                status = oAccount.GetTransactionStatusNew();
                            else
                                status = oAccount.GetTransactionStatus();

                            Trace.Warn("status = oAccount.GetTransaction..." + status.ToString());
                            //Trace.Warn("Calling GetTransactionStatus Error : "+oAccount.GetLastError().Message);
                            Trace.Warn("Calling GetTransactionStatus Ends");

                            this.hdnCommand.Value = "MODIFY";
                            this.hdnSelectedItem.Value = oAccount.AcctID;
                            this.lblMsgForm.Text = "Information saved [" + oAccount.AcctID + "]";
                            if (this.chkRegisterOnly.Checked)
                            {
                                oAccount.SetStatus(AccountManager.STATE_REGISTERED_AT_BO);
                                this.lblMsgForm.Text = "Registered [" + oAccount.AcctID + "]";
                            }
                            else if (status == AccountManager.STATE_REGISTERED_AT_BO)
                            {
                                oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
                                this.lblMsgForm.Text = "Captured [" + oAccount.AcctID + "]";
                            }
                            else if (status == AccountManager.CAPTURED_AT_DPM)
                            {
                                oAccount.SetStatus(AccountManager.MODIFIED);
                                this.lblMsgForm.Text = "Modified [" + oAccount.AcctID + "]";
                            }
                            else if (status == AccountManager.CANCELLED_AT_BO)
                            {
                                oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
                                this.lblMsgForm.Text = "[Modified  " + oAccount.AcctID + "]";
                            }

                            string sScriptHtml = "<script> alert('" + this.lblMsgForm.Text + "')</script>";
                            this.RegisterClientScriptBlock("script", sScriptHtml);
                            Trace.Warn("Calling Commit");
                            oTrans.Commit();

                            this.chkWarnings.Style["display"] = "none";
                            this.lblWarnigs.Style["display"] = "none";
                            this.chkWarnings.Checked = false;

                            bool IsOperationAllowed = false;
                            eDPBOS.UserManager oUserManager = new UserManager();
                            oUserManager.dataConnection = this.oSYSCon;
                            oUserManager.Initialize();
                            IsOperationAllowed = oUserManager.CheckUserAccessForOperation(oUserSession.UserId, OperationManager.NSDL.AUTHORISE_CLIENT_ACCOUNT);
                            cmdRelase.Visible = IsOperationAllowed;

                            Trace.Warn("Calling Fill Form");
                            fillForm(this.hdnSelectedItem.Value);
                            Trace.Warn("Calling Fill Form Ends");
                        }
                    }
                    oAccount.Dispose();

                }
                else
                {
                    this.lblMsgForm.Text = "[Form not valid, check Validation summary]";

                    Trace.Warn("Form not valid, check Validation summary");

                    IndAccount OSigAccount = new IndAccount();
                    OSigAccount.DPMVersion = hdnDPMVersion.Value;
                    OSigAccount.Signatories = new ArrayList();
                    OSigAccount.POADetails = new ArrayList();
                    OSigAccount.CopercenerDetails = new ArrayList();


                    Trace.Warn("Signatory Details Retrival");

                    char[] delemiter = new char[1] { ',' };

                    if (Request.Form["txtReference"] != null)
                    {
                        for (int i = 0; i < Request.Form["txtReference"].Split(delemiter).Length; i++)
                        {

                            Signatory oSignatory1 = new Signatory();
                            oSignatory1.Number = i + 2;
                            oSignatory1.Indicator = System.Int32.Parse(Request.Form["txtCategoryValue"].Split(delemiter)[i].ToString());
                            if (hdnDPMVersion.Value == "12.0")
                            {
                                try
                                {
                                    if (Request.Form["txtReference"] != "")
                                    {
                                        oSignatory1.SignatoryId = Int64.Parse(Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";", ","));
                                    }
                                    else
                                    {
                                        oSignatory1.SignatoryId = -1;
                                    }
                                }
                                catch (Exception ex)
                                {
                                    oSignatory1.SignatoryId = -1;
                                }
                            }
                            else
                            {
                                oSignatory1.Reference = Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";", ",");
                                //oSignatory1.SignatoryId = -1;
                            }

                            oSignatory1.Name = Request.Form["txtSignatoryName"].Split(delemiter)[i].ToString().Replace(";", ",");
                            oSignatory1.Reference = Request.Form["txtSigReference"].Split(delemiter)[i].ToString().Replace(";", ",");
                            OSigAccount.Signatories.Add(oSignatory1);


                        }
                    }

                    if (hdnDPMVersion.Value == "12.0")
                    {
                        POA oPOA = new POA();
                        if (Request.Form["lstHolderNo"] != null)
                        {
                            System.IFormatProvider dtformat =
                                new System.Globalization.CultureInfo("en-GB", true);
                            for (int i = 0; i < Request.Form["lstHolderNo"].Split(delemiter).Length; i++)
                            {
                                if (oAccount.AcctID != "")
                                {
                                    oPOA.AcctId = int.Parse(oAccount.AcctID);
                                }
                                else
                                {
                                    if (hdnSelectedItem.Value.Trim() != "")
                                    {
                                        oPOA.AcctId = int.Parse(hdnSelectedItem.Value.Trim());
                                    }
                                }

                                if (Request.Form["txtEffectiveFrom"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
                                    oPOA.CreationDate = DateTime.Parse(Request.Form["txtEffectiveFrom"].Split(delemiter)[i].ToString(), dtformat);
                                else
                                    oPOA.CreationDate = DateTime.MinValue;

                                if (Request.Form["txtEffectiveTo"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
                                    oPOA.DeactivationDate = DateTime.Parse(Request.Form["txtEffectiveTo"].Split(delemiter)[i].ToString(), dtformat);
                                else
                                    oPOA.DeactivationDate = DateTime.MinValue;


                                oPOA.HolderIndicator = int.Parse(Request.Form["lstHolderNo"].Split(delemiter)[i].ToString());
                                oPOA.POAID = int.Parse(Request.Form["txtPoaId"].Split(delemiter)[i].ToString());
                                oPOA.POAType = Request.Form["lstPoaType"].Split(delemiter)[i].ToString();
                                oPOA.Remarks = Request.Form["txtRemarks"].Split(delemiter)[i].ToString();
                                OSigAccount.POADetails.Add(oPOA);
                            }
                        }
                        foreach (POA oPOAEle in OSigAccount.POADetails)
                        {
                            System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                            System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                            System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                            System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                            System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                            System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                            System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();

                            System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();
                            string rowId = newRow.UniqueID;
                            newRow.ID = rowId;
                            System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();

                            bool SecHldrFlag = false;
                            bool TrdHldrFlag = false;

                            if (txtSecHolderName.Text.Trim() != "")
                                SecHldrFlag = true;

                            if (txtTrdHolderName.Text.Trim() != "")
                                TrdHldrFlag = true;

                            if (SecHldrFlag == true && TrdHldrFlag == true)
                            {
                                if (oPOAEle.HolderIndicator == 1)
                                    newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";
                                else if (oPOAEle.HolderIndicator == 2)
                                    newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";
                                else
                                    newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' >2nd Holder</option><option value='3' selected>3rd Holder</option></select>";


                            }
                            else if (SecHldrFlag == true && TrdHldrFlag == false)
                            {
                                if (oPOAEle.HolderIndicator == 1)
                                    newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected >1st Holder</option><option value='2' >2nd Holder</option></select>";
                                else
                                    newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option></select>";

                            }
                            else
                            {
                                if (oPOAEle.HolderIndicator == 1)
                                    newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' >--Select--</option><option value='1'>1st Holder</option></select>";

                            }
                            newRow.Cells.Add(newCell0);

                            if (oPOAEle.POAType == "H")
                                newCell1.InnerHtml = "<select name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='H' selected>Individual POA</option><option value='C' >Corporate POA</option></select>";
                            else if (oPOAEle.POAType == "C")
                                newCell1.InnerHtml = "<select name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='H'>Individual POA</option><option value='C' selected>Corporate POA</option></select>";
                            else
                                newCell1.InnerHtml = "<select name='lstPoaType' id='lstPoaType' > <option value='0' selected>--Select--</option><option value='H'>Individual POA</option><option value='C' >Corporate POA</option></select>";

                            newRow.Cells.Add(newCell1);

                            newCell2.InnerHtml = "<INPUT MaxLength='8' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText' id='txtPoaId" + sRefNo + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAEle.POAID + "'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick(" + sRefNo + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
                            newRow.Cells.Add(newCell2);

                            if (oPOAEle.CreationDate != DateTime.MinValue)
                                newCell3.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.CreationDate.ToString("dd/MM/yyyy") + "'>";
                            else
                                newCell3.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>";

                            newRow.Cells.Add(newCell3);

                            if (oPOAEle.DeactivationDate != DateTime.MinValue)
                                newCell4.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.DeactivationDate.ToString("dd/MM/yyyy") + "' >";
                            else
                                newCell4.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >";
                            newRow.Cells.Add(newCell4);

                            newCell5.InnerHtml = "<INPUT  MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtRemarks' name = 'txtRemarks' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value='" + oPOAEle.Remarks + "' >";
                            newRow.Cells.Add(newCell5);

                            newCell6.InnerHtml = "<INPUT class='inputButton' id='cmdRemovePOADetails' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemovePOADetails_onClick(" + rowId + ")' type='button' value='-' name='cmdRemovePOADetails'>";
                            newRow.Cells.Add(newCell6);

                            this.tblPOADetails.Rows.Add(newRow);

                        }
                    }


                    foreach (Signatory oSignatory in OSigAccount.Signatories)
                    {
                        /*if(this.hdnRefNo.Value != "")
						{
							sSigRefNo =int.Parse(this.hdnRefNo.Value);
						}
						sSigRefNo = (sSigRefNo*1) + 1 ;
						this.hdnRefNo.Value = sSigRefNo.ToString() ;*/


                        System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();
                        System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();
                        if (hdnDPMVersion.Value == "12.0")
                        {
                            newCell0.InnerHtml = "<INPUT MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' id='txtReference" + sSigRefNo + "'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + (oSignatory.SignatoryId != -1 ? oSignatory.SignatoryId.ToString() : "") + "' >";
                            newCell0.InnerHtml += "&nbsp; <INPUT class='inputButton' id='cmdSignatoryHelpList" + sSigRefNo + "' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick(" + sSigRefNo + ")' type='button' value='S' name='cmdSignatoryHelpList'>";
                        }
                        else
                            newCell0.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference + "' >";
                        newRow.Cells.Add(newCell0);

                        newCell1.InnerHtml = "<INPUT MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryName' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.Name + "'>";
                        newRow.Cells.Add(newCell1);
                        string strIndicator = "";

                        switch (oSignatory.Indicator)
                        {
                            case 1:
                                strIndicator = "1st Holder";
                                break;
                            case 2:
                                strIndicator = "2nd Holder";
                                break;
                            case 3:
                                strIndicator = "3rd Holder";
                                break;
                            case 11:
                                strIndicator = "1st Holder Authorised signaroty";
                                break;
                            case 12:
                                strIndicator = "2nd Holder Authorised signaroty ";
                                break;
                            case 13:
                                strIndicator = "3rd Holder Authorised signaroty";
                                break;
                        }
                        this.tblSignatories.Rows.Add(newRow);
                        string rowId = newRow.UniqueID;
                        newRow.ID = rowId;
                        newCell2.InnerHtml = "<INPUT class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '" + strIndicator + "'>"
                            + "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '" + oSignatory.Indicator + "' >";
                        newRow.Cells.Add(newCell2);

                        newCell4.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSigReference'  class='inputText'  name= 'txtSigReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference.Replace(",", ";") + "' >";
                        newRow.Cells.Add(newCell4);

                        newCell3.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick("
                            + rowId
                            + ")' type='button' value='-' name='cmdRemoveSignatory'>";
                        newRow.Cells.Add(newCell3);



                    }

                    //added by kajal for coperceners
                    if (AccntType == 16)
                    {
                        eDPBOS.NSDL.Components.Coparcener oCoparcener = new eDPBOS.NSDL.Components.Coparcener();
                        if (Request.Form["txtCoparcenerName"] != null)
                        {
                            System.IFormatProvider dtformat =
                                new System.Globalization.CultureInfo("en-GB", true);
                            for (int i = 0; i < Request.Form["txtCoparcenerName"].Split(delemiter).Length; i++)
                            {
                                if (oAccount.AcctID != "")
                                {
                                    oCoparcener.AcctId = int.Parse(oAccount.AcctID);
                                }
                                //else
                                //{
                                //    if (hdnSelectedItem.Value.Trim() != "")
                                //    {
                                //        oCoparcener.AcctId = int.Parse(hdnSelectedItem.Value.Trim());
                                //    }
                                //}

                                if (Request.Form["txtCoparcenerName"].Split(delemiter)[i].ToString() != "")
                                    oCoparcener.CoparcenerName = Request.Form["txtCoparcenerName"].Split(delemiter)[i].ToString();
                                oCoparcener.Gender = int.Parse(Request.Form["lstGender"].Split(delemiter)[i].ToString());
                                if (Request.Form["txtDOB"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
                                    oCoparcener.DOB = DateTime.Parse(Request.Form["txtDOB"].Split(delemiter)[i].ToString(), dtformat);
                                else
                                    oCoparcener.DOB = DateTime.MinValue;
                                if (Request.Form["txtRelationWithKarta"].Split(delemiter)[i].ToString() != "")
                                    oCoparcener.RelationWithKarta = Request.Form["txtRelationWithKarta"].Split(delemiter)[i].ToString();
                                oCoparcener.CoparorMember = int.Parse(Request.Form["lsCoparorMember"].Split(delemiter)[i].ToString());
                                OSigAccount.CopercenerDetails.Add(oCoparcener);
                            }
                        }
                        foreach (eDPBOS.NSDL.Components.Coparcener oCoparcenerEle in OSigAccount.CopercenerDetails)
                        {
                            System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                            System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                            System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                            System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                            System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                            System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                            System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();

                            System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();
                            string rowId = newRow.UniqueID;
                            newRow.ID = rowId;
                            System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();


                            newCell0.InnerHtml = "<input  MaxLength='45'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  onblur='ValidateCoparecenerName(this)' class = 'inputText' id='txtCoparcenerName' name = 'txtCoparcenerName' style='WIDTH: 250px; HEIGHT: 20px' type='text' size='19' value = '" + oCoparcenerEle.CoparcenerName + "'>";
                            newRow.Cells.Add(newCell0);

                            if (oCoparcenerEle.Gender == 1)
                                newCell1.InnerHtml = "<select name='lstGender' id='lstGender'><option value='1' selected >Male</option><option value='2' >Female</option></select>";
                            else if (oCoparcenerEle.Gender == 2)
                                newCell1.InnerHtml = "<select name='lstGender' id='lstGender'><option value='1' >Male</option><option value='2' selected>Female</option></select>";
                            newRow.Cells.Add(newCell1);

                            if (oCoparcenerEle.DOB != DateTime.MinValue)
                                newCell2.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' onblur='CheckInputDate(this)'  class = 'inputText' id='txtDOB' name = 'txtDOB' style='WIDTH: 100px; HEIGHT: 20px' type='text' size='15' value = '" + oCoparcenerEle.DOB.ToString("dd/MM/yyyy") + "'>";
                            else
                                newCell2.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' onblur='CheckInputDate(this)'  class = 'inputText' id='txtDOB' name = 'txtDOB' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='15' value = 'dd/mm/yyyy'>";
                            newRow.Cells.Add(newCell2);

                            newCell3.InnerHtml = "<input  MaxLength='45'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  onblur='ValidateCoparecenerName(this)' class = 'inputText' id='txtRelationWithKarta' name = 'txtRelationWithKarta' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='25' value = '" + oCoparcenerEle.RelationWithKarta + "'>";
                            newRow.Cells.Add(newCell3);

                            if (oCoparcenerEle.CoparorMember == 1)
                                newCell4.InnerHtml = "<select name='lsCoparorMember' id='lsCoparorMember' style='WIDTH: 100px; HEIGHT: 20px'><option value='1' selected >Coparcener</option><option value='2' >Member</option></select>";
                            else if (oCoparcenerEle.CoparorMember == 2)
                                newCell4.InnerHtml = "<select name='lsCoparorMember' id='lsCoparorMember' style='WIDTH: 100px; HEIGHT: 20px'><option value='1' >Coparcener</option><option value='2' selected>Member</option></select>";
                            newRow.Cells.Add(newCell4);

                            newCell5.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveCoparcener' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveCoparcener_onClick(" + rowId + ")' type='button' value='-' name='cmdRemovePOADetails'>";
                            newRow.Cells.Add(newCell5);

                            this.tblCoparcener.Rows.Add(newRow);

                        }
                    }
                    //end

                    string sScriptHtml = "";
                    sScriptHtml = "<script> \n bServerError = true;\n alert('" + this.lblMsgForm.Text + "')</script>";
                    this.RegisterClientScriptBlock("script", sScriptHtml);
                    // send script variables for account type and subtype to browser
                    int AcctType = -1;
                    int AcctSubType = -1;

                    if (!this.lstAccntType.Disabled)
                    {
                        if (Request.Form["lstAccntType"] == null || Request.Form["lstAccntType"].Trim().Length == 0)
                            AcctType = -1;
                        else
                            AcctType = System.Int32.Parse(Request.Form["lstAccntType"].ToString());
                    }
                    else
                    {
                        AcctType = Int32.Parse(hdnAcType.Value);
                    }
                    if (!this.lstAcctSubType.Disabled)
                    {

                        if (Request.Form["lstAcctSubType"] == null || Request.Form["lstAcctSubType"].Trim().Length == 0)
                            AcctSubType = -1;
                        else
                            AcctSubType = System.Int32.Parse(Request.Form["lstAcctSubType"].ToString());
                    }
                    else
                    {
                        AcctSubType = Int32.Parse(hdnAcSubType.Value);
                    }
                    string AccountType = "var accntSubType = " + AcctSubType;
                    AccountType = "<script> accntType = "
                        + AcctType + ";" + "\n"
                        + " accntSubType = "
                        + AcctSubType + ";" + "\n"
                        + "</script>";
                    Trace.Warn(AccountType);
                    this.RegisterClientScriptBlock("AccountType", AccountType);
                    Trace.Warn("Save Failed 1 " + hdnAcType.Value);
                    Trace.Warn("Save Failed 2 " + hdnAcSubType.Value);
                }
                #endregion
                Trace.Warn("Signatory Details Retrival Ends");
                Trace.Warn("Updation Over");
            }
            // Try catch added 
            catch (Exception ex)
            {

                Trace.Warn("ERROR : " + ex.Message + ex.StackTrace);
                try
                {
                    oTrans.Rollback();
                }
                catch { }

                response = "Failed " + "\n";
                response += "Description AccountObject:" + oAccount.GetLastError();
                response += "Description Individual account form :" + ex.Message;
                Response.Write(response);
                Response.End();

            }
        }

        private void cmdUserAccount_Click(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;
            Server.Transfer("ClientAccounts.aspx", false);
        }


        private void changeNominee()
        {
            string response = "";

            string user = "";
            user = this.oUserSession.UserId;
            string name = "";
            name = HttpUtility.UrlDecode(Request.QueryString["NAME"]);

            string acct_id = "";
            acct_id = HttpUtility.UrlDecode(Request.QueryString["ACCT_ID"]);

            string address1 = "";
            address1 = HttpUtility.UrlDecode(Request.QueryString["ADDRESS1"]);
            string address2 = "";
            address2 = HttpUtility.UrlDecode(Request.QueryString["ADDRESS2"]);
            string address3 = "";
            address3 = HttpUtility.UrlDecode(Request.QueryString["ADDRESS3"]);
            string address4 = "";
            address4 = HttpUtility.UrlDecode(Request.QueryString["ADDRESS4"]);
            string zip = "";
            zip = HttpUtility.UrlDecode(Request.QueryString["ZIP"]);
            string relation = "";
            relation = HttpUtility.UrlDecode(Request.QueryString["RELATION"]);
            string dob = "";
            dob = HttpUtility.UrlDecode(Request.QueryString["DATE"]);
            string isMinor = "";
            isMinor = HttpUtility.UrlDecode(Request.QueryString["ISMINOR"]);


            IndAccount oAcct = new IndAccount(acct_id);
            oAcct.DPMVersion = hdnDPMVersion.Value;
            oAcct.dataConnectionNSDL = this.oNSDLCon;
            oAcct.dataConnection = this.oSYSCon;
            System.Data.SqlClient.SqlTransaction oTrans
                = this.oNSDLCon.BeginTransaction();

            try
            {

                oAcct.Transaction = oTrans;
                oAcct.Initialise();

                Nominee newNominee = new Nominee();
                newNominee.Name = name;
                newNominee.Address1 = address1;
                newNominee.Address2 = address2;
                newNominee.Address3 = address3;
                newNominee.Address4 = address4;
                newNominee.ZIP = zip;

                try
                {
                    newNominee.RelationShip = System.Int32.Parse(relation);
                }
                catch
                {
                    newNominee.RelationShip = -1;
                }

                if (isMinor == "true")
                    newNominee.IsMinor = true;
                else
                    newNominee.IsMinor = false;

                try
                {
                    System.IFormatProvider format =
                        new System.Globalization.CultureInfo("en-GB", true);
                    newNominee.Date = System.DateTime.Parse(dob, format);
                }
                catch
                {
                    newNominee.Date = DateTime.MinValue;
                }
                oAcct.FirstNominee = newNominee;
                oAcct.CancelNominee(this.hdnSessionUser.Value);
                oAcct.setNewNominee(this.hdnSessionUser.Value);
                response = "Sucess";
                oTrans.Commit();
            }
            catch (Exception ex)
            {
                oTrans.Rollback();
                response = "Failed " + "\n";
                response += "Description AccountObject:" + oAcct.GetLastError();
                response += "Description Individual account form :" + ex.Message;
            }
            Response.Write(response);
            Response.End();
            return;
        }

        #endregion
        #region Private Methods
        private void fillForm(string AccountId)
        {
            Trace.Warn("in fillform ");
            IndAccount oAcct = new IndAccount(AccountId);
            oAcct.DPMVersion = hdnDPMVersion.Value;
            oAcct.dataConnectionNSDL = this.oNSDLCon;
            oAcct.dataConnection = this.oSYSCon;
            int transactionStatus;

            AccountManager oAM = new AccountManager();
            oAM.dataConnection = this.oSYSCon;

            if (Request.QueryString["CLIENT_MODE"] != null)
            {
                client_mode = Request.QueryString["CLIENT_MODE"];
                client_mode = client_mode.Substring(client_mode.LastIndexOf("_") + 1, ((client_mode.Length - 1) - client_mode.LastIndexOf("_")));

            }
            else
                client_mode = "NEW";

            client_mode = client_mode.Substring(client_mode.LastIndexOf("_") + 1, ((client_mode.Length - 1) - client_mode.LastIndexOf("_")));

            AccountManager acMngr = new AccountManager();
            acMngr.dataConnectionNSDL = this.oNSDLCon;

            Trace.Warn("client_mode : " + client_mode);

            Trace.Warn("QryStringClientMode : " + QryStringClientMode);

            if (QryStringClientMode.ToUpper() == "VIEW_EXST")
            {
                client_mode = "EXST";
            }
            else
            {
                Trace.Warn("Calling IsClientInTempTable");

                if (acMngr.IsClientInTempTable(AccountId))
                    client_mode = "NEW";
                else
                    client_mode = "EXST";

                Trace.Warn("Calling IsClientInTempTable Error : " + acMngr.GetLastError());
                Trace.Warn("Calling IsClientInTempTable Ends");
            }

            Trace.Warn("client_mode : " + client_mode);
            Trace.Warn("Calling GetTransactionStatus");

            if (client_mode == "EXST")
                transactionStatus = oAcct.GetTransactionStatus();
            else
                transactionStatus = oAcct.GetTransactionStatusNew();

            Trace.Warn("Status" + transactionStatus.ToString());
            Trace.Warn("Calling GetTransactionStatus Error : " + oAcct.GetLastError().Message);
            Trace.Warn("Calling GetTransactionStatus Ends");

            if (AccountManager.STATE_REGISTERED_AT_BO == transactionStatus)
            {
                this.chkRegisterOnly.Checked = true;
                this.chkRegisterOnly.Disabled = false;
            }
            else
            {
                this.chkRegisterOnly.Disabled = true;
                this.lblRegisterOnly.Visible = true;
            }

            bool Sucess = false;

            Trace.Warn("client_mode : " + client_mode);
            Trace.Warn("Calling Function Initialise");

            if (client_mode == "EXST")
                Sucess = oAcct.Initialise();
            else
                Sucess = oAcct.InitialiseNew();

            Trace.Warn("Calling Function Initialise Error : " + oAcct.GetLastError().Message);
            Trace.Warn("Calling Function Initialise Ends");

            if (!Sucess)
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "LastError.Message" + oAcct.LastError.Message);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "LastError.Details" + oAcct.LastError.Details);
                this.lblMsgForm.Text = "[" + oAcct.GetLastError().Message + "]";
                this.lblMsgForm.ToolTip = oAcct.GetLastError().Details.Message;
            }

            Trace.Warn("Calling Function LoadDetails");

            if (client_mode == "NEW")
                Sucess = oAcct.LoadDetailsNew();

            if (client_mode == "EXST")
                Sucess = oAcct.LoadDetails();

            Trace.Warn("Calling Function LoadDetails Error : " + oAcct.GetLastError().Message);
            Trace.Warn("Calling Function LoadDetails Ends");

            if (!Sucess)
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "LastError.Message"+oAcct.LastError.Message);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "LastError.Details" + oAcct.LastError.Details);
                this.lblMsgForm.Text = "Coudn't Load " + oAcct.GetLastError().Message;
                this.lblMsgForm.ToolTip = oAcct.GetLastError().Details.Message;
            }



            // group 
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            oBOmaster.dataConnection = this.oNSDLCon;

            if (oAcct.AccountGroup == -1)
            {
                this.txtGroupID.Value = "";
                this.txtGroup.Text = "";
            }
            else
            {

                this.txtGroup.Text = oBOmaster.GetGroup(oAcct.AccountGroup);
                this.txtGroupID.Value = oAcct.AccountGroup.ToString();
                this.txtGroup.Enabled = !oAcct.IsGroupHead;
                this.txtGroupID.Disabled = oAcct.IsGroupHead;
                this.cmdGroupSearch.Disabled = oAcct.IsGroupHead;

            }
            //this.hdnGroupId.Value = oAcct.AccountGroup.ToString() ;						

            // BeneficiaryStatus
            hdnBenfStatusCode.Value = oAcct.BeneficiaryStatusCode.ToString().Trim();

            if (this.hdnCommand.Value == "MODIFY" || this.hdnCommand.Value == "VIEW")
            {
                this.txtBeneficiaryStatus.Text = oBOmaster.GetBeneficiaryStatusDescription(oAcct.BeneficiaryStatusCode);
            }

            // time stamp 
            DateTime oTimeStamp = new DateTime();

            Trace.Warn("Calling Function GetLastModTimeStamp");

            if (client_mode == "NEW")
                oTimeStamp = oAcct.GetLastModTimeStampNew();

            if (client_mode == "EXST")
                oTimeStamp = oAcct.GetLastModTimeStamp();


            Trace.Warn("Calling Function GetLastModTimeStamp Error : " + oAcct.GetLastError().Message);
            Trace.Warn("Calling Function GetLastModTimeStamp Ends");

            this.hdnPreviousTimeStamp.Value = oTimeStamp.ToString();

            //	RelId	
            if (oAcct.RelIdLocked)
            {
                this.txtRelId.Enabled = false;
                this.txtRelId.TabIndex = -1;
                this.cmdCRNSearch.Disabled = true;

            }
            this.txtRelId.Text = oAcct.RelId;
            //ARN
            /*if ( oAcct.ARNLocked  )
			{
				this.txtARN.Enabled = false ;
				this.txtARN.TabIndex = -1 ;

			}	*/
            this.txtARN.Text = oAcct.ARN;

            // status code
            int status_code = -1;
            status_code = System.Int32.Parse(oAcct.StatusCode.ToString());
            this.lblStatus.Text = AccountManager.getAcctStatusDescription(status_code);
            this.hdnStatusCode.Value = status_code.ToString();

            if (cmdRelase.Visible == true)
            {
                if (status_code == 1008 || status_code == 1001 || status_code == 1011)
                {
                    if (oAcct.EntryBy.ToUpper() != oUserSession.UserId.ToUpper())
                        cmdRelase.Enabled = true;
                    else
                        cmdRelase.Enabled = false;

                }
                else
                    cmdRelase.Enabled = false;

                if (status_code == 1011)
                {
                    if ((oAcct.AUTHORISED_BY.ToUpper() != oUserSession.UserId.ToUpper()) && (oAcct.EntryBy.ToUpper() != oUserSession.UserId.ToUpper()))
                        cmdRelase.Enabled = true;
                    else
                        cmdRelase.Enabled = false;
                }
            }


            //ShortName
            if (oAcct.ShortNameLocked)
            {
                this.txtShortName.Enabled = false;
                this.cmdCopyDetails.Disabled = true;
                this.txtShortName.TabIndex = -1;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtShortName.Enabled = true;
                    this.cmdCopyDetails.Disabled = true;
                    //this.txtShortName.TabIndex = -1;
                }

            }
            this.txtShortName.Text = oAcct.ShortName.Trim(); ;


            //client id 
            if (oAcct.ClientId.Trim() != "")
            {
                this.lblClient.Text = "Client [" + oAcct.ClientId + "]";
                this.hdnClientId.Value = oAcct.ClientId.ToString();
            }
            else
                this.lblClient.Text = "";

            //AcctOpeningDate
            if (oAcct.AcctOpeningDateLocked)
            {
                this.txtAcctOpeningDate.Enabled = false;
                this.txtAcctOpeningDate.TabIndex = -1;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtAcctOpeningDate.Enabled = false;
                    this.txtAcctOpeningDate.TabIndex = -1;
                }
            }
            if (oAcct.AcctOpeningDate != DateTime.MinValue)
                this.txtAcctOpeningDate.Text = oAcct.AcctOpeningDate.ToString("dd/MM/yyyy");
            else this.txtAcctOpeningDate.Text = "";

            if (oAcct.AcctCloseDate != DateTime.MinValue)
                this.txtAcctClosureDate.Text = oAcct.AcctCloseDate.ToString("dd/MM/yyyy");
            else
                this.txtAcctClosureDate.Text = "";

            //Branch 
            if (oAcct.BranchLocked)
            {
                this.txtBranch.Enabled = false;
                this.txtBranchCode.Enabled = false;
                this.cmdBranchSearch.Disabled = true;
                this.txtBranch.TabIndex = -1;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtBranch.Enabled = true;
                    this.txtBranchCode.Enabled = true;
                    this.cmdBranchSearch.Disabled = false;
                    // this.txtBranch.TabIndex = -1 ;			
                }
            }

            eDPBOS.NSDL.NSDLBOMaster oBOMaster = new eDPBOS.NSDL.NSDLBOMaster();
            oBOMaster.DataConnection = this.oNSDLCon;
            this.txtBranch.Text = oBOMaster.getBranchName(oAcct.Branch);
            this.txtBranch.Attributes.Add("title", this.txtBranch.Text);
            this.txtBranchCode.Text = oAcct.Branch;
            //AccntType & sub-type 			
            Trace.Warn("lstAccntType.Value" + lstAccntType.Value);
            Trace.Warn("lstAccntSubType.Value" + lstAcctSubType.Value);

            if (oAcct.AccntTypeLocked)
            {
                this.lstAccntType.Disabled = true;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.lstAccntType.Disabled = true;
                }
            }

            if (oAcct.AcctSubTypeLocked)
            {
                this.lstAcctSubType.Disabled = true;

            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.lstAcctSubType.Disabled = true;
                }
            }
            // send script variables for account type and subtype to browser
            string AccountType = "var accntSubType = " + oAcct.AcctSubType;
            AccountType = "<script> accntType = "
                + oAcct.AccntType + ";" + "\n"
                + " accntSubType = "
                + oAcct.AcctSubType + ";" + "\n"
                + "</script>";
            this.RegisterClientScriptBlock("AccountType", AccountType);
            hdnAcType.Value = oAcct.AccntType.ToString();
            hdnAcSubType.Value = oAcct.AcctSubType.ToString();

            ///account type and subtype finished

            //StandingInstructionIndicator
            if (oAcct.StandingInstructionIndicatorLocked)
            {
                this.ChkSI.Enabled = false;
                this.txtSIExecDate.Disabled = true;
                this.ChkSI.TabIndex = -1;

            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.ChkSI.Enabled = true;
                    this.txtSIExecDate.Disabled = false;
                    //this.txtSIExecDate.Value= oAcct.StandingInstructionExecDate.ToString();

                    // this.ChkSI.TabIndex = -1;
                }
            }
            if (oAcct.StandingInstructionPledgeLocked)
            {
                this.chkPledge.Enabled = false;
                this.chkPledge.TabIndex = -1;
            }
            else
            {
                this.chkPledge.Enabled = true;
            }

            this.ChkSI.Checked = oAcct.StandingInstructionIndicator;
            if (oAcct.StandingInstructionExecDate != DateTime.MinValue)
                this.txtSIExecDate.Value = oAcct.StandingInstructionExecDate.ToString("dd/MM/yyyy");    //oAcct.DOB.Day +"/"+ oAcct.DOB.Month +"/"+ oAcct.DOB.Year ; 
            else
                this.txtSIExecDate.Value = "dd/mm/yyyy";

            this.chkPledge.Checked = oAcct.StandingInstructionPledge;

            this.txtNameOfKarta.Value = oAcct.HUFName;

            //Name
            if (oAcct.NameLocked)
            {
                this.txtName.Enabled = false;
                this.txtName.TabIndex = -1;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtName.Enabled = true;
                    //	this.txtName.TabIndex = -1 ;
                }
            }
            this.txtName.Text = oAcct.Name.Trim();

            //FHName
            if (oAcct.FHNameLocked)
            {
                this.txtHolderFHName.Enabled = false;
                this.txtHolderFHName.TabIndex = -1;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtHolderFHName.Enabled = true;
                    //this.txtHolderFHName.TabIndex = -1 ; 

                }
            }
            this.txtHolderFHName.Text = oAcct.FHName.Trim();
            //Occupation
            if (oAcct.OccupationLocked)
            {
                this.lstOccupation.Enabled = false;
                this.lstOccupation.TabIndex = -1;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.lstOccupation.Enabled = true;
                    // this.lstOccupation.TabIndex = -1 ; 
                }
            }
            this.lstOccupation.SelectedIndex =
                this.lstOccupation.Items.IndexOf(lstOccupation.Items.FindByValue(oAcct.Occupation));

            //DOB
            if (oAcct.DOBLocked)
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtHolderDOB.Disabled = false;
                    txtHolderDOB.Attributes["ReadOnly"] = "ReadOnly";
                    //this.txtHolderDOB.TabIndex = -1 ; 
                }
                else
                {
                    //this.txtHolderDOB.Disabled = true ;				
                    txtHolderDOB.Attributes["ReadOnly"] = "ReadOnly";
                }
                //this.txtHolderDOB.TabIndex = -1 ; 
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtHolderDOB.Disabled = false;
                    txtHolderDOB.Attributes["ReadOnly"] = "ReadOnly";
                    //this.txtHolderDOB.TabIndex = -1 ; 
                }
            }
            if (oAcct.DOB != DateTime.MinValue)
                this.txtHolderDOB.Value = oAcct.DOB.ToString("dd/MM/yyyy");     //oAcct.DOB.Day +"/"+ oAcct.DOB.Month +"/"+ oAcct.DOB.Year ; 
            else
                this.txtHolderDOB.Value = "dd/mm/yyyy";

            //ContactPerson
            if (oAcct.ContactPersonLocked)
            {
                this.txtContactPerson.Enabled = false;
                this.chkCopyToCAddress.Disabled = true;
                this.txtContactPerson.TabIndex = -1;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtContactPerson.Enabled = true;
                    this.chkCopyToCAddress.Disabled = false;
                    // this.txtContactPerson.TabIndex = -1 ; 
                }
            }
            this.txtContactPerson.Text = oAcct.ContactPerson.Trim();

            //IntroducerRefID 
            if (oAcct.IntroducerRefIDLocked)
            {
                this.txtIntroducerRefID.Enabled = false;
                this.cmdClientSearch.Disabled = true;
                this.txtIntroducerRefID.TabIndex = -1;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtIntroducerRefID.Enabled = false;
                    this.cmdClientSearch.Disabled = true;
                    this.txtIntroducerRefID.TabIndex = -1;
                }
            }
            if (oAcct.IntroducerRefID == -1)
                this.txtIntroducerRefID.Text = "";
            else
                this.txtIntroducerRefID.Text = oAcct.IntroducerRefID.ToString();

            //BillScheme 
            if (oAcct.BillSchemeLocked)
            {
                this.txtBillScheme.Enabled = false;
                this.cmdBillScheme.Disabled = true;
                this.txtBillScheme.TabIndex = -1;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1009")
                {
                    this.txtBillScheme.Enabled = false;
                    this.cmdBillScheme.Disabled = true;
                    this.txtBillScheme.TabIndex = -1;
                }
            }
            this.txtBillScheme.Text = oAcct.BillScheme;
            eDPBOS.NSDL.cBillScheme oBill = new eDPBOS.NSDL.cBillScheme(oAcct.BillScheme);
            oBill.DataConnection = this.oNSDLCon;
            if (oBill.Initilize())
            {
                this.txtBillSchemeDesc.Value = oBill.SchemeDescription;
            }
            else
            {
                Trace.Warn(oBill.LastError.Message);
            }
            Trace.Warn(oBill.SchemeDescription);

            //FaxIndemnity 
            if (oAcct.FaxIndemnityLocked)
            {
                this.chkFaxIndemnity.Disabled = true;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    if (this.hdnCommand.Value.Trim() != "MODIFY")
                        this.chkFaxIndemnity.Disabled = true;
                    else
                        this.chkFaxIndemnity.Disabled = false;
                }
            }
            this.chkFaxIndemnity.Checked = oAcct.FaxIndemnity;
            // IPV Details
            if (oAcct.IPVPerformed == "Y")
            {
                chkIPVPerformed.Checked = true;
                if (oAcct.IPVType == "A")
                    optActualIPV.Checked = true;
                else if (oAcct.IPVType == "W")
                    optWebCamIPV.Checked = true;
            }
            else
            {
                chkIPVPerformed.Checked = false;
            }
            //
         
            if (oAcct.Onetimedeclareation.Trim().ToUpper() == "Y")
                chkonetimedeclaration.Checked = true;
            else
                chkonetimedeclaration.Checked = false;
         


            //Gender
            if (oAcct.Gender == "M")
            {
                optMale.Checked = true;
                optFemale.Checked = false;
                optNotApplicable.Checked = false;

            }
            else if (oAcct.Gender == "F")
            {
                optMale.Checked = false;
                optFemale.Checked = true;
                optNotApplicable.Checked = false;
            }

            else
            {
                optNotApplicable.Checked = true;
                optMale.Checked = false;
                optFemale.Checked = false;
            }

            if (oAcct.RiskCategory == "H")
            {
                optHighRisk.Checked = true;
                optMediumRisk.Checked = false;
                optLowRisk.Checked = false;
            }
            else if (oAcct.RiskCategory == "M")
            {
                optMediumRisk.Checked = true;
                optHighRisk.Checked = false;
                optLowRisk.Checked = false;
            }
            else if (oAcct.RiskCategory == "L")
            {
                optLowRisk.Checked = true;
                optMediumRisk.Checked = false;
                optHighRisk.Checked = false;
            }

            // PMLA Details
            if (oAcct.PMLAStaffAccount == "Y")
                chkStaffAcct.Checked = true;
            else
                chkStaffAcct.Checked = false;

            if (oAcct.PMLAHouseAccount == "Y")
                chkHouseAcct.Checked = true;
            else
                chkHouseAcct.Checked = false;

            if (oAcct.PMLAClientWithSpecialCategory == "Y")
                chkCSC.Checked = true;
            else
                chkCSC.Checked = false;

            if (oAcct.PMLAAcctWithSuspBackground == "Y")
                chkSuspBackground.Checked = true;
            else
                chkSuspBackground.Checked = false;

            if (oAcct.PMLACircularTradingAccts == "Y")
                chkCircTrading.Checked = true;
            else
                chkCircTrading.Checked = false;

            if (oAcct.PMLAEstabishedBussEntitiesAccts == "Y")
                chkAcctClosetoEstablishEntities.Checked = true;
            else
                chkAcctClosetoEstablishEntities.Checked = false;

            if (oAcct.PMLAOtherAccts == "Y")
                chkOthers.Checked = true;
            else
                chkOthers.Checked = false;

            this.txtPMLARemarks.Value = oAcct.PMLARemarks;

            this.txtFranchiseCode.Value = oAcct.FranchiseCode;

            //FATCA AND DIS Details
            if (oAcct.DISIssuanceFlag == "Y")
            {
                this.chkDisBookNow.Checked = true;
            }
            else
            {
                this.chkDisBookLater.Checked = true;
            }

            if (oAcct.DISIssuanceFlag == "Y")
                this.chkDisBookNow.Checked = true;
            else
                this.chkDisBookLater.Checked = true;

            //	if(oAcct.FATCADetails.IndexOf("1")!=-1)
            //	this.chkFATCACitizenShip.Checked = true;

            //	if(oAcct.FATCADetails.IndexOf("2")!=-1)
            //		this.chkFATCAGreenCard.Checked = true;

            //	if(oAcct.FATCADetails.IndexOf("3")!=-1)
            //	    this.chkFATCAIncome.Checked = true;

            if (oAcct.FATCADetails == "Y")
                this.chkFATCAIncome.Checked = true;
            else
                this.chkFATCAIncome.Checked = false;

            this.txtFatcaCountryofBirth.Text = oAcct.FATCACountry.ToString();
            this.txtFatcaPlaceofBirth.Text = oAcct.FATCAPlace.ToString();

            this.txtTINCountry.Text = oAcct.FATCATINCountry.ToString();
            this.txtTINNo.Text = oAcct.FATCATINNO.ToString();
            this.txtTINType.Text = oAcct.FATCATINTYPE.ToString();
            this.txt1stHldGSTIN.Value = oAcct.GSTIN.ToString();
            this.txtKYCRefNo1.Value = oAcct.KYCRefNo;

            if (oAcct.CareOfAddressFlag == "Y")
                this.chkCareOfAdd.Checked = true;

            if (oAcct.GroupName != null)
                this.lstGroup.Value = oAcct.GroupName.Trim();
            else
                this.lstGroup.Value = "---Select Group---";

            if (oAcct.CompressedMail == "Y")
                lstCompression.Value = "Y";
            else
                lstCompression.Value = "N";
            if (oAcct.ReportFormat == "P")
                lstReportFormat.Value = "P";
            else if (oAcct.ReportFormat == "H")
                lstReportFormat.Value = "H";
            else if (oAcct.ReportFormat == "T")
                lstReportFormat.Value = "T";
            else
                lstReportFormat.Value = "0";

            if (oAcct.SignedPDF == "Y")
                chkSignPDFDigitally.Checked = true;
            else
                chkSignPDFDigitally.Checked = false;

            if (oAcct.Estatment == "Y")
                ChkEStatement.Checked = true;
            else
                ChkEStatement.Checked = false;

            if (oAcct.EncryptedPDF == "Y")
                chkEncPDFWithPWD.Checked = true;
            else
                chkEncPDFWithPWD.Checked = false;

            //kajal
            if (oAcct.NoOfMembers == 0)
                this.txtNoOfMembers.Value = "";
            else
                this.txtNoOfMembers.Value = (oAcct.NoOfMembers).ToString();
            if (oAcct.Ancestralflg == 1)
                chkAncestralflg.Checked = true;
            else
                chkAncestralflg.Checked = false;
            //if(oAcct.UPIID != null || oAcct.UPIID != "")
            txtUPID.Value = oAcct.UPIID;
            // else
            if (oAcct.FrstHldrAadharAuthUIDAI == 'Y')
                chkFrstHldrAadharAuthUIDAI.Checked = true;
            else
                chkFrstHldrAadharAuthUIDAI.Checked = false;

            if (oAcct.SecHldrAadharAuthUIDAI == 'Y')
                chkSecHldrAadharAuthUIDAI.Checked = true;
            else
                chkSecHldrAadharAuthUIDAI.Checked = false;

            if (oAcct.thrdHldrAadharAuthUIDAI == 'Y')
                chkThrdHldrAadharAuthUIDAI.Checked = true;
            else
                chkThrdHldrAadharAuthUIDAI.Checked = false;
            if ((oAcct.FrstHldrReasonofAdhrNonupdate).ToString() != "")
            {
                ddlFrstHldrReasonofAdhrNonupdate.SelectedIndex = (oAcct.FrstHldrReasonofAdhrNonupdate);
            }
            if ((oAcct.SecHldrReasonofAdhrNonupdate).ToString() != "")
            {
                ddlSecHldrReasonofAdhrNonupdate.SelectedIndex = (oAcct.SecHldrReasonofAdhrNonupdate);
            }
            if ((oAcct.ThrdHldrReasonofAdhrNonupdate).ToString() != "")
            {
                ddlthrdHldrReasonofAdhrNonupdate.SelectedIndex = (oAcct.ThrdHldrReasonofAdhrNonupdate);
            }
            //end

            if (hdnDPMVersion.Value == "12.0")
            {
                if (oAcct.FirstHolderAuthFlag == "Y")
                    chkFirstHolderAuthFlag.Checked = true;
                else
                    chkFirstHolderAuthFlag.Checked = false;

                if (oAcct.SecondHolderAuthFlag == "Y")
                    chkSecondHolderAuthFlag.Checked = true;
                else
                    chkSecondHolderAuthFlag.Checked = false;

                if (oAcct.ThirdHolderAuthFlag == "Y")
                    chkThirdHolderAuthFlag.Checked = true;
                else
                    chkThirdHolderAuthFlag.Checked = false;

                if (oAcct.CommodityFlag == "Y")
                    chkCommodityFlag.Checked = true;
                else
                    chkCommodityFlag.Checked = false;

                txtIFSC.Text = oAcct.IFSC.Trim();
            }

            //StatementFrequiency 
            if (oAcct.StatementFrequiencyLocked)
            {
                this.lstStatementFrequency.Disabled = true;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.lstStatementFrequency.Disabled = true;
                }
            }
            this.lstStatementFrequency.SelectedIndex =
                this.lstStatementFrequency.Items.IndexOf
                (lstStatementFrequency.Items.FindByValue(oAcct.StatementFrequiency));

            //ITPANumber 
            if (oAcct.ITPANumberLocked)
            {
                this.txtITPANo.Enabled = false;
                this.txtITPANo.TabIndex = -1;
            }
            else
            {

                //if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
                if (oAcct.StatusCode.ToString() == "1007" || oAcct.StatusCode.ToString() == "1008" || oAcct.StatusCode.ToString() == "1009")
                {
                    this.txtITPANo.Enabled = true;
                    //this.txtITPANo.TabIndex = -1 ; 
                }
            }
            this.txtITPANo.Text = oAcct.ITPANumber.Trim();



            this.txtFstMapinId.Text = oAcct.MAPINId;
            this.txtFstMobileNo.Text = oAcct.MobileNo.Trim();
            this.chkFstSMSFlag.Checked = oAcct.SMSFlag == "Y" ? true : false;

            this.chkAddressProofNotReceived.Checked = oAcct.AddressProofNotReceived == "Y" ? true : false;
            this.chkSARALFlag.Checked = oAcct.SARALFlag == "Y" ? true : false;
            this.chkPositiveConfirmation.Checked = oAcct.PositiveConfirmationFlag == "Y" ? true : false;
            this.chkFstFamilyFlagMobile.Checked = oAcct.FirstHolderRelFlagForMobileno == "Y" ? true : false;
            this.chkSecFamilyFlagMobile.Checked = oAcct.SecondHolderRelFlagForMobileno == "Y" ? true : false;
            this.chkTrdFamilyFlagMobile.Checked = oAcct.ThirdHolderRelFlagForMobileno == "Y" ? true : false;
            this.chkFstFamilyFlagEmail.Checked = oAcct.FirstHolderRelFlagForEmail == "Y" ? true : false;
            this.chkSecFamilyFlagEmail.Checked = oAcct.SecondHolderRelFlagForEmail == "Y" ? true : false;
            this.chkTrdFamilyFlagEmail.Checked = oAcct.ThirdHolderRelFlagForEmail == "Y" ? true : false;

            this.ddlFirstHolderMobileRelation.SelectedValue = oAcct.FirstHolderRelCodeForMobileno;
            this.ddlFirstHolderEmailRelation.SelectedValue = oAcct.FirstHolderRelCodeForEmail;

            this.txtFirstHolderMobileName.Text = oAcct.FirstHolderRelNameforMobileno;
            this.txtFirstHolderEmailName.Text = oAcct.FirstHolderRelNameforEmail;
            this.txtFirstHolderMobilePAN.Text = oAcct.FirstHolderRelPanforMobileno;
            this.txtFirstHolderEmailPAN.Text = oAcct.FirstHolderRelPanforEmail;

            this.ddlSecondHolderMobileRelation.SelectedValue = oAcct.SecondHolderRelCodeForMobileno;
            this.txtSecondHolderMobileName.Text = oAcct.SecondHolderRelNameforMobileno;
            this.txtSecondHolderMobilePAN.Text = oAcct.SecondHolderRelPanforMobileno;

            this.ddlSecondHolderEmailRelation.SelectedValue = oAcct.SecondHolderRelCodeForEmail;
            this.txtSecondHolderEmailName.Text = oAcct.SecondHolderRelNameforEmail;
            this.txtSecondHolderEmailPAN.Text = oAcct.SecondHolderRelPanforEmail;

            this.ddlThirdHolderMobileRelation.SelectedValue = oAcct.ThirdHolderRelCodeForMobileno;
            this.txtThirdHolderMobileName.Text = oAcct.ThirdHolderRelNameforMobileno;
            this.txtThirdHolderMobilePAN.Text = oAcct.ThirdHolderRelPanforMobileno;

            this.ddlThirdHolderEmailRelation.SelectedValue = oAcct.ThirdHolderRelCodeForEmail;
            this.txtThirdHolderEmailName.Text = oAcct.ThirdHolderRelNameforEmail;
            this.txtThirdHolderEmailPAN.Text = oAcct.ThirdHolderRelPanforEmail;

            // Tax deduct status
            if (oAcct.TaxDeductStatusLocked)
            {
                this.txtDeductStatus.Enabled = false;
                this.txtDeductStatus.TabIndex = -1;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtDeductStatus.Enabled = true;
                    //this.txtDeductStatus.TabIndex = -1 ; 
                }
            }
            this.txtDeductStatus.Text = oAcct.TaxDeductStatus;

            // NomineeGuardianIndicator
            if (oAcct.NomineeGuardianIndicatorLocked)
            {
                this.optGuardian.Enabled = false;
                this.optNominee.Enabled = false;
                this.optNone.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.optGuardian.Enabled = true;
                    this.optNominee.Enabled = true;
                    this.optNone.Enabled = true;
                }
            }

            //provide 'change' nominee option for 
            //1.	REJECTED_BY_DPM
            //2.	CAPTURED_AT_DPM			 			
            int status = oAcct.GetTransactionStatus();
            if ((status == AccountManager.REJECTED_BY_DPM_IMPORT ||
                status == AccountManager.CAPTURED_AT_DPM)
                && oAcct.NomineeGuardianIndicator == "N")
            {
                this.cmdNomineeChange.Visible = true;
                this.cmdNomineeChange.Disabled = false;
                this.cmdNomineeChange.Style.Add("DISPLAY", "inline");
            }
            else
            {
                this.cmdNomineeChange.Visible = false;

            }

            //Nominee FirstNominee/First guardian 
            // lock if nominee locked 
            if (oAcct.FirstNomineeLocked)
            {
                this.txtNGName.Enabled = false;
                this.chkCopyToNGAddress.Disabled = true;
                this.txtNomineeDOB.Disabled = true;
                this.txtNGAddress1.Enabled = false;
                this.txtNGAddress2.Enabled = false;
                this.txtNGAddress3.Enabled = false;
                this.txtNGAddress4.Enabled = false;
                //this.ddlNGCountry.Enabled = false;
                this.txtNGZIP.Enabled = false;
                this.chkMinor.Disabled = true;
                this.chkCopyToNGAddress.Disabled = true;
                this.lstRelation.Enabled = false;
                this.ddlSecondNomineeRelationshipCode.Enabled = false;
                this.ddlThirdNomineeRelationshipCode.Enabled = false;
                this.txtNGName.TabIndex = -1;
                //this.txtNomineeDOB.TabIndex = -1 ;  
                this.txtNGAddress1.TabIndex = -1;
                this.txtNGAddress2.TabIndex = -1;
                this.txtNGAddress3.TabIndex = -1;
                this.txtNGAddress4.TabIndex = -1;
                this.txtNGZIP.TabIndex = -1;
            }
            else if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
            {
                this.txtNGName.Enabled = true;
                this.chkCopyToNGAddress.Disabled = false;
                this.txtNomineeDOB.Disabled = false;
                this.txtNGAddress1.Enabled = true;
                this.txtNGAddress2.Enabled = true;
                this.txtNGAddress3.Enabled = true;
                this.txtNGAddress4.Enabled = true;
                //this.ddlNGCountry.Enabled = true;
                this.txtNGZIP.Enabled = true;
                this.chkMinor.Disabled = false;
                this.chkCopyToNGAddress.Disabled = false;
                this.lstRelation.Enabled = true;
                this.ddlSecondNomineeRelationshipCode.Enabled = true;
                this.ddlThirdNomineeRelationshipCode.Enabled = true;
            }
            else
            {

                this.txtNGName.Enabled = true;
                this.chkCopyToNGAddress.Disabled = false;
                this.txtNomineeDOB.Disabled = false;
                this.txtNGAddress1.Enabled = true;
                this.txtNGAddress2.Enabled = true;
                this.txtNGAddress3.Enabled = true;
                this.txtNGAddress4.Enabled = true;
                //this.ddlNGCountry.Enabled = true;
                this.txtNGZIP.Enabled = true;
                this.chkMinor.Disabled = false;
                this.chkCopyToNGAddress.Disabled = false;
                this.lstRelation.Enabled = true;
                this.ddlSecondNomineeRelationshipCode.Enabled = true;
                this.ddlThirdNomineeRelationshipCode.Enabled = true;
            }


            switch (oAcct.NomineeGuardianIndicator)
            {
                case AccountManager.TYPE_GUARDIAN:

                    this.optGuardian.Checked = true;
                    this.txtNGName.Text = oAcct.FirstGuardian.Name.Trim();
                    this.txtNGAddress1.Text = oAcct.FirstGuardian.Address1.Trim();
                    this.txtNGAddress2.Text = oAcct.FirstGuardian.Address2.Trim();
                    this.txtNGAddress3.Text = oAcct.FirstGuardian.Address3.Trim();
                    this.txtNGAddress4.Text = oAcct.FirstGuardian.Address4.Trim();
                    //this.ddlNGCountry.SelectedValue = oAcct.FirstGuardian.Country.Trim();
                    this.txtNGZIP.Text = oAcct.FirstGuardian.ZIP.Trim();
                    //Added by Chandani on 02-11-2016
                    /*  if (oAcct.FirstGuardian.NomineeSharePercentage != 0)
                          this.txtFirstNomineeSharePercentage.Text = oAcct.FirstGuardian.NomineeSharePercentage.ToString().Trim();
                      this.txtFirstNomineeMobileNo.Text = oAcct.FirstGuardian.NomineeMobileNo.Trim();
                      this.txtFirstNomineePhoneNo.Text = oAcct.FirstGuardian.NomineePhoneNo.Trim();
                      this.txtFirstNomineeFax.Text = oAcct.FirstGuardian.NomineeFax.Trim();
                      this.txtFirstNomineeEmailId.Text = oAcct.FirstGuardian.NomineeEmailId.Trim();
                      this.txtFirstNomineeAadhar.Text = oAcct.FirstGuardian.NomineeAadhar.ToString().Trim();
                      this.txtFirstNomineePan.Text = oAcct.FirstGuardian.NomineePan.Trim();
                      if (oAcct.FirstGuardian.NomineePan != "")
                              this.ChkFirstNomineePan.Checked = true;
                      this.txtFirstNomineeBankAcctNo.Text = oAcct.FirstGuardian.NomineeBankAcctNo.Trim();
                      this.txtFirstNomineeBankAcctName.Text = oAcct.FirstGuardian.NomineeBankAcctName.Trim();
                      string SGBankType = oAcct.FirstNominee.NomineeBankAcctType.ToString();    
                      this.ddlFirstNomineeBankAcctType.SelectedIndex =
                           this.ddlFirstNomineeBankAcctType.Items.IndexOf(this.ddlFirstNomineeBankAcctType.Items.FindByValue(SGBankType));
                          this.txtFirstNomineeBankCode.Text = oAcct.FirstGuardian.NomineeBankCode.Trim();
                          this.txtFirstNomineeClientId.Text = oAcct.FirstGuardian.NomineeClientId.Trim();
                          this.chkSharePercentageEqualityFlag.Checked = oAcct.FirstGuardian.SharePercentageEqualityFlag == "Y" ? true : false;
                      */
                    //End

                    //SBI CAP Minor Holder Nominee
                    this.chkMinorHldrNominee.Checked = oAcct.MinorHolderNomineeFlag == "Y" ? true : false;
                    this.txtMinorHldrNomName.Text = oAcct.MinorHolderNomineeName.Trim();
                    this.txtMinorHldrNomAdd1.Text = oAcct.MinorHolderNomineeAdd1.Trim();
                    this.txtMinorHldrNomAdd2.Text = oAcct.MinorHolderNomineeAdd2.Trim();
                    this.txtMinorHldrNomAdd3.Text = oAcct.MinorHolderNomineeAdd3.Trim();
                    this.txtMinorHldrNomAdd4.Text = oAcct.MinorHolderNomineeAdd4.Trim();
                    //this.ddlMinorHldrNomCountry.SelectedValue = oAcct.MinorHolderNomineeCountry.Trim();
                    this.txtMinorHldrNomPIN.Text = oAcct.MinorHolderNomineePin.Trim();

                    break;

                case AccountManager.TYPE_NOMINEE:
                    this.optNominee.Checked = true;
                    // First Nominee assign value from  Object to Control
                    //  if (this.optNomineeTable1.Checked)
                    // {
                    if (oAcct.FirstNominee.IsMinor)
                    {
                        this.chkMinor.Checked = true;
                        this.txtMinorNomGrdName.Text = oAcct.FirstNominee.MinorNomineeGuardianName.Trim();
                        this.txtMinorNomGrdAdd1.Text = oAcct.FirstNominee.MinorNomineeGuardianAddress1.Trim();
                        this.txtMinorNomGrdAdd2.Text = oAcct.FirstNominee.MinorNomineeGuardianAddress2.Trim();
                        this.txtMinorNomGrdAdd3.Text = oAcct.FirstNominee.MinorNomineeGuardianAddress3.Trim();
                        this.txtMinorNomGrdAdd4.Text = oAcct.FirstNominee.MinorNomineeGuardianAddress4.Trim();
                        this.ddlMinorNomGrdCountry.SelectedValue = oAcct.FirstNominee.MinorNomineeGuardianCountry.Trim();
                        this.txtMinorNomGrdPIN.Text = oAcct.FirstNominee.MinorNomineeGuardianPin.Trim();

                        // Added By Chandni on 29-09-2016
                        this.txtFirstMinorNomineeGuardianMobile.Text = oAcct.FirstNominee.MinorNomineeGuardianMobile.Trim();
                        this.txtFirstMinorNomineeGuardianPhone.Text = oAcct.FirstNominee.MinorNomineeGuardianPhone.Trim();
                        this.txtFirstMinorNomineeGuardianFax.Text = oAcct.FirstNominee.MinorNomineeGuardianFax.Trim();
                        this.txtFirstMinorNomineeGuardianEmail.Text = oAcct.FirstNominee.MinorNomineeGuardianEmail.Trim();
                        this.txtFirstMinorNomineeGuardianVaultRefNo.Text = oAcct.FirstNominee.MinorNomineeGuardianAadharVaultRefNo.Trim();
                        this.txtFirstMinorNomineeGuardianVID.Value = oAcct.FirstNominee.NomineeMInorVID.Trim();
                        //kajal
                        if (MaskedFields == true)
                        {
                            if (oAcct.FirstNominee.MinorNomineeGuardianAadhar.Trim() != "" && oAcct.FirstNominee.MinorNomineeGuardianAadhar.Trim() != null)
                            {
                                txtFirstMinorNomineeGuardianAadhar.Text = EncryptAdhar(oAcct.FirstNominee.MinorNomineeGuardianAadhar.Trim());
                            }
                        }
                        else
                        {
                            txtFirstMinorNomineeGuardianAadhar.Text = oAcct.FirstNominee.MinorNomineeGuardianAadhar.Trim();
                        }
                        //end
                        //this.txtFirstMinorNomineeGuardianAadhar.Text = oAcct.FirstNominee.MinorNomineeGuardianAadhar.Trim();
                        this.txtFirstMinorNomineeGuardianPan.Text = oAcct.FirstNominee.MinorNomineeGuardianPan.Trim();
                        if (oAcct.FirstNominee.MinorNomineeGuardianPan != "")
                            this.ChkFirstNomineeGrdPan.Checked = true;

                    }
                    else
                    {
                        this.chkMinor.Checked = false;

                    }
                    this.txtNGName.Text = oAcct.FirstNominee.Name.Trim();
                    this.txtNGAddress1.Text = oAcct.FirstNominee.Address1.Trim();
                    this.txtNGAddress2.Text = oAcct.FirstNominee.Address2.Trim();
                    this.txtNGAddress3.Text = oAcct.FirstNominee.Address3.Trim();
                    this.txtNGAddress4.Text = oAcct.FirstNominee.Address4.Trim();
                    //this.ddlNGCountry.SelectedValue = oAcct.FirstNominee.Country.Trim();
                    this.txtNGZIP.Text = oAcct.FirstNominee.ZIP.Trim();
                    string sRelCode = oAcct.FirstNominee.RelationShip.ToString();
                    string SBankType = oAcct.FirstNominee.NomineeBankAcctType.ToString();
                    this.lstRelation.SelectedIndex =
                    this.lstRelation.Items.IndexOf(this.lstRelation.Items.FindByValue(sRelCode));
                    // Added By Chandni on 29-09-2016
                    if (oAcct.FirstNominee.NomineeSharePercentage != 0)
                        this.txtFirstNomineeSharePercentage.Text = oAcct.FirstNominee.NomineeSharePercentage.ToString().Trim();
                    this.txtFirstNomineeMobileNo.Text = oAcct.FirstNominee.NomineeMobileNo.Trim();
                    this.txtFirstNomineePhoneNo.Text = oAcct.FirstNominee.NomineePhoneNo.Trim();
                    this.txtFirstNomineeFax.Text = oAcct.FirstNominee.NomineeFax.Trim();
                    this.txtFirstNomineeEmailId.Text = oAcct.FirstNominee.NomineeEmailId.Trim();
                    //Kajal
                    if (MaskedFields == true)
                    {
                        if (oAcct.FirstNominee.NomineeAadhar.ToString().Trim() != "" && oAcct.FirstNominee.NomineeAadhar.ToString().Trim() != null)
                        {
                            txtFirstNomineeAadhar.Text = EncryptAdhar(oAcct.FirstNominee.NomineeAadhar.ToString().Trim());
                        }
                    }
                    else
                    {
                        txtFirstNomineeAadhar.Text = oAcct.FirstNominee.NomineeAadhar.ToString().Trim();
                    }
                    //end
                    // this.txtFirstNomineeAadhar.Text = oAcct.FirstNominee.NomineeAadhar.ToString().Trim();
                    this.txtFirstNomineeVaultRefNumber.Text = oAcct.FirstNominee.NomineeAadharVaultRefNo.ToString().Trim();
                    this.txtVIDfirstnominee.Value = oAcct.FirstNominee.NomineeVID.Trim();
                    this.txtFirstNomineePan.Text = oAcct.FirstNominee.NomineePan.Trim();
                    if (oAcct.FirstNominee.NomineePan != "")
                        this.ChkFirstNomineePan.Checked = true;
                    this.txtFirstNomineeBankAcctNo.Text = oAcct.FirstNominee.NomineeBankAcctNo.Trim();
                    this.txtFirstNomineeBankAcctName.Text = oAcct.FirstNominee.NomineeBankAcctName.Trim();
                    this.ddlFirstNomineeBankAcctType.SelectedIndex =
                     this.ddlFirstNomineeBankAcctType.Items.IndexOf(this.ddlFirstNomineeBankAcctType.Items.FindByValue(SBankType));
                    this.txtFirstNomineeBankCode.Text = oAcct.FirstNominee.NomineeBankCode.Trim();
                    this.txtFirstNomineeClientId.Text = oAcct.FirstNominee.NomineeClientId.Trim();
                    this.chkSharePercentageEqualityFlag.Checked = oAcct.FirstNominee.SharePercentageEqualityFlag == "Y" ? true : false;
                    //   }
                    //  Second Nominee assign value from  Object to Control
                    //  if (this.optNomineeTable2.Checked)
                    //     {
                    if (oAcct.SecondNominee.IsMinor)
                    {
                        this.chkSecondNomineeIsMinor.Checked = true;

                        this.txtSecondMinorNomineeGuardianName.Text = oAcct.SecondNominee.MinorNomineeGuardianName.Trim();
                        this.txtSecondMinorNomineeGuardianAddr1.Text = oAcct.SecondNominee.MinorNomineeGuardianAddress1.Trim();
                        this.txtSecondMinorNomineeGuardianAddr2.Text = oAcct.SecondNominee.MinorNomineeGuardianAddress2.Trim();
                        this.txtSecondMinorNomineeGuardianAddr3.Text = oAcct.SecondNominee.MinorNomineeGuardianAddress3.Trim();
                        this.txtSecondMinorNomineeGuardianAddr4.Text = oAcct.SecondNominee.MinorNomineeGuardianAddress4.Trim();

                        this.txtSecondMinorNomineeGuardianPin.Text = oAcct.SecondNominee.MinorNomineeGuardianPin.Trim();
                        this.txtSecondMinorNomineeGuardianMobile.Text = oAcct.SecondNominee.MinorNomineeGuardianMobile.Trim();
                        this.txtSecondMinorNomineeGuardianPhone.Text = oAcct.SecondNominee.MinorNomineeGuardianPhone.Trim();
                        this.txtSecondMinorNomineeGuardianFax.Text = oAcct.SecondNominee.MinorNomineeGuardianFax.Trim();
                        this.txtSecondMinorNomineeGuardianEmail.Text = oAcct.SecondNominee.MinorNomineeGuardianEmail.Trim();
                        this.txtSecondMinorNomineeGuardianVaultRefNo.Text = oAcct.SecondNominee.MinorNomineeGuardianAadharVaultRefNo.Trim();
                        this.txtSecondMinorNomineeGuardianVID.Value = oAcct.SecondNominee.NomineeMInorVID.Trim();
                        //Kajal
                        if (MaskedFields == true)
                        {
                            if (oAcct.SecondNominee.MinorNomineeGuardianAadhar.Trim() != "" && oAcct.SecondNominee.MinorNomineeGuardianAadhar.Trim() != null)
                            {
                                txtSecondMinorNomineeGuardianAadhar.Text = EncryptAdhar(oAcct.SecondNominee.MinorNomineeGuardianAadhar.Trim());
                            }
                        }
                        else
                        {
                            txtSecondMinorNomineeGuardianAadhar.Text = oAcct.SecondNominee.MinorNomineeGuardianAadhar.Trim();
                        }
                        //end
                        //this.txtSecondMinorNomineeGuardianAadhar.Text = oAcct.SecondNominee.MinorNomineeGuardianAadhar.Trim();
                        this.txtSecondNomineeVaultRefNumber.Text = oAcct.SecondNominee.NomineeAadharVaultRefNo.ToString().Trim();
                        this.txtVIDSecondnominee.Value = oAcct.SecondNominee.NomineeVID.Trim();
                        this.txtSecondMinorNomineeGuardianPan.Text = oAcct.SecondNominee.MinorNomineeGuardianPan.Trim();
                        if (oAcct.SecondNominee.MinorNomineeGuardianPan != "")
                            this.ChkSecNomineeGrdPan.Checked = true;

                    }
                    else
                    {
                        this.chkSecondNomineeIsMinor.Checked = false;
                    }
                    string SecondBankType = oAcct.SecondNominee.NomineeBankAcctType.ToString();
                    if (oAcct.SecondNominee.Name != "")
                    {
                        //this.optNomineeTable2.Checked = true;                        
                        this.txtSecondNomineeName.Text = oAcct.SecondNominee.Name.Trim();
                        this.txtSecondNomineeAddress1.Text = oAcct.SecondNominee.Address1.Trim();
                        this.txtSecondNomineeAddress2.Text = oAcct.SecondNominee.Address2.Trim();
                        this.txtSecondNomineeAddress3.Text = oAcct.SecondNominee.Address3.Trim();
                        this.txtSecondNomineeAddress4.Text = oAcct.SecondNominee.Address4.Trim();
                        this.txtSecondNomineePin.Text = oAcct.SecondNominee.ZIP.Trim();

                        string secodeRelCode = oAcct.SecondNominee.RelationShip.ToString();

                        this.ddlSecondNomineeRelationshipCode.SelectedIndex =
                        this.ddlSecondNomineeRelationshipCode.Items.IndexOf(this.ddlSecondNomineeRelationshipCode.Items.FindByValue(secodeRelCode));

                        if (oAcct.SecondNominee.NomineeSharePercentage != 0)
                            this.txtSecondNomineeSharePercentage.Text = oAcct.SecondNominee.NomineeSharePercentage.ToString().Trim();
                        this.txtSecondNomineeMobileNo.Text = oAcct.SecondNominee.NomineeMobileNo.Trim();
                        this.txtSecondNomineePhoneNo.Text = oAcct.SecondNominee.NomineePhoneNo.Trim();
                        this.txtSecondNomineeFax.Text = oAcct.SecondNominee.NomineeFax.Trim();
                        this.txtSecondNomineeEmailId.Text = oAcct.SecondNominee.NomineeEmailId.Trim();
                        //kajal
                        if (MaskedFields == true)
                        {
                            if (oAcct.SecondNominee.NomineeAadhar.ToString().Trim() != "" && oAcct.SecondNominee.NomineeAadhar.ToString().Trim() != null)
                            {
                                txtSecondNomineeAadhar.Text = EncryptAdhar(oAcct.SecondNominee.NomineeAadhar.ToString().Trim());
                            }
                        }
                        else
                        {
                            txtSecondNomineeAadhar.Text = oAcct.SecondNominee.NomineeAadhar.ToString().Trim();
                        }
                        //end
                        //this.txtSecondNomineeAadhar.Text = oAcct.SecondNominee.NomineeAadhar.ToString().Trim();
                        this.txtSecondNomineePan.Text = oAcct.SecondNominee.NomineePan.Trim();
                        if (oAcct.SecondNominee.NomineePan != "")
                            this.ChkSecondNomineePan.Checked = true;
                        this.txtSecondNomineeBankAcctNo.Text = oAcct.SecondNominee.NomineeBankAcctNo.Trim();
                        this.txtSecondNomineeBankAcctName.Text = oAcct.SecondNominee.NomineeBankAcctName.Trim();



                        this.ddlSecondNomineeBankAcctType.SelectedIndex =
                        this.ddlSecondNomineeBankAcctType.Items.IndexOf(this.ddlSecondNomineeBankAcctType.Items.FindByValue(SecondBankType));

                        this.txtSecondNomineeBankCode.Text = oAcct.SecondNominee.NomineeBankCode.Trim();
                        this.txtSecondNomineeClientId.Text = oAcct.SecondNominee.NomineeClientId.Trim();

                        if (oAcct.SecondNominee.FirstSecondGuardianSameFlag == "Y")
                            this.chkFirstSecondGuardianSameFlag.Checked = true;
                        else
                            this.chkFirstSecondGuardianSameFlag.Checked = false;

                        this.txtSecondNomineeVaultRefNumber.Text = oAcct.SecondNominee.NomineeAadharVaultRefNo.ToString().Trim();
                        this.txtVIDSecondnominee.Value = oAcct.SecondNominee.NomineeVID.Trim();
                    }
                    //	}
                    // For Third Nominee
                    //   if (this.optNomineeTable3.Checked)
                    //   {
                    if (oAcct.ThirdNominee.IsMinor)
                    {
                        this.chkThirdNomineeIsMinor.Checked = true;
                        this.txtThirdMinorNomineeGuardianName.Text = oAcct.ThirdNominee.MinorNomineeGuardianName.Trim();
                        this.txtThirdMinorNomineeGuardianAddr1.Text = oAcct.ThirdNominee.MinorNomineeGuardianAddress1.Trim();
                        this.txtThirdMinorNomineeGuardianAddr2.Text = oAcct.ThirdNominee.MinorNomineeGuardianAddress2.Trim();
                        this.txtThirdMinorNomineeGuardianAddr3.Text = oAcct.ThirdNominee.MinorNomineeGuardianAddress3.Trim();
                        this.txtThirdMinorNomineeGuardianAddr4.Text = oAcct.ThirdNominee.MinorNomineeGuardianAddress4.Trim();

                        this.txtThirdMinorNomineeGuardianPin.Text = oAcct.ThirdNominee.MinorNomineeGuardianPin.Trim();
                        this.txtThirdMinorNomineeGuardianMobile.Text = oAcct.ThirdNominee.MinorNomineeGuardianMobile.Trim();
                        this.txtThirdMinorNomineeGuardianPhone.Text = oAcct.ThirdNominee.MinorNomineeGuardianPhone.Trim();
                        this.txtThirdMinorNomineeGuardianFax.Text = oAcct.ThirdNominee.MinorNomineeGuardianFax.Trim();
                        this.txtThirdMinorNomineeGuardianEmail.Text = oAcct.ThirdNominee.MinorNomineeGuardianEmail.Trim();
                        this.txtThirdMinorNomineeGuardianVaultRefNo.Text = oAcct.ThirdNominee.MinorNomineeGuardianAadharVaultRefNo.Trim();
                        this.txtThirdMinorNomineeGuardianVID.Value = oAcct.ThirdNominee.NomineeMInorVID.Trim();
                        //kajal
                        if (MaskedFields == true)
                        {
                            if (oAcct.ThirdNominee.MinorNomineeGuardianAadhar.Trim() != "" && oAcct.ThirdNominee.MinorNomineeGuardianAadhar.Trim() != null)
                            {
                                txtThirdMinorNomineeGuardianAadhar.Text = EncryptAdhar(oAcct.ThirdNominee.MinorNomineeGuardianAadhar.Trim());
                            }
                        }
                        else
                        {
                            txtThirdMinorNomineeGuardianAadhar.Text = oAcct.ThirdNominee.MinorNomineeGuardianAadhar.Trim();
                        }
                        //end
                        //this.txtThirdMinorNomineeGuardianAadhar.Text = oAcct.ThirdNominee.MinorNomineeGuardianAadhar.Trim();                       
                        this.txtThirdMinorNomineeGuardianPan.Text = oAcct.ThirdNominee.MinorNomineeGuardianPan.Trim();
                        if (oAcct.ThirdNominee.MinorNomineeGuardianPan != "")
                            this.ChkThrdNomineeGrdPan.Checked = true;

                    }
                    else
                    {
                        this.chkThirdNomineeIsMinor.Checked = false;
                    }
                    if (oAcct.ThirdNominee.Name != "")
                    {
                        //this.optNomineeTable3.Checked = true;
                        string ThirdBankType = oAcct.ThirdNominee.NomineeBankAcctType.ToString();
                        this.txtThirdNomineeName.Text = oAcct.ThirdNominee.Name.Trim();
                        this.txtThirdNomineeAddress1.Text = oAcct.ThirdNominee.Address1.Trim();
                        this.txtThirdNomineeAddress2.Text = oAcct.ThirdNominee.Address2.Trim();
                        this.txtThirdNomineeAddress3.Text = oAcct.ThirdNominee.Address3.Trim();
                        this.txtThirdNomineeAddress4.Text = oAcct.ThirdNominee.Address4.Trim();
                        this.txtThirdNomineePin.Text = oAcct.ThirdNominee.ZIP.Trim();
                        string sThirdRelCode = oAcct.ThirdNominee.RelationShip.ToString();
                        this.ddlThirdNomineeRelationshipCode.SelectedIndex =
                        this.ddlThirdNomineeRelationshipCode.Items.IndexOf(this.ddlThirdNomineeRelationshipCode.Items.FindByValue(sThirdRelCode));
                        if (oAcct.ThirdNominee.NomineeSharePercentage != 0)
                            this.txtThirdNomineeSharePercentage.Text = oAcct.ThirdNominee.NomineeSharePercentage.ToString().Trim();
                        this.txtThirdNomineeMobileNo.Text = oAcct.ThirdNominee.NomineeMobileNo.Trim();
                        this.txtThirdNomineePhoneNo.Text = oAcct.ThirdNominee.NomineePhoneNo.Trim();
                        this.txtThirdNomineeFax.Text = oAcct.ThirdNominee.NomineeFax.Trim();
                        this.txtThirdNomineeEmailId.Text = oAcct.ThirdNominee.NomineeEmailId.Trim();
                        //kajal
                        if (MaskedFields == true)
                        {
                            if (oAcct.ThirdNominee.NomineeAadhar.ToString().Trim() != "" && oAcct.ThirdNominee.NomineeAadhar.ToString().Trim() != null)
                            {
                                txtThirdNomineeAadhar.Text = EncryptAdhar(oAcct.ThirdNominee.NomineeAadhar.ToString().Trim());
                            }
                        }
                        else
                        {
                            txtThirdNomineeAadhar.Text = oAcct.ThirdNominee.NomineeAadhar.ToString().Trim();
                        }
                        //end
                        //this.txtThirdNomineeAadhar.Text = oAcct.ThirdNominee.NomineeAadhar.ToString().Trim();
                        this.txtThirdNomineePan.Text = oAcct.ThirdNominee.NomineePan.Trim();
                        if (oAcct.ThirdNominee.NomineePan != "")
                            this.chkThirdNomineePanNo.Checked = true;
                        this.txtThirdNomineeBankAcctName.Text = oAcct.ThirdNominee.NomineeBankAcctName.Trim();
                        this.txtThirdNomineeBankAcctNo.Text = oAcct.ThirdNominee.NomineeBankAcctNo.Trim();
                        this.ddlThirdNomineeBankAcctType.SelectedIndex =
                        this.ddlThirdNomineeBankAcctType.Items.IndexOf(this.ddlThirdNomineeBankAcctType.Items.FindByValue(ThirdBankType));
                        this.txtThirdNomineeBankCode.Text = oAcct.ThirdNominee.NomineeBankCode.Trim();
                        this.txtThirdNomineeClientId.Text = oAcct.ThirdNominee.NomineeClientId.Trim();
                        if (oAcct.ThirdNominee.FirstThirdGuardianSameFlag == "Y")
                            this.chkFirstThirdGuardianSameFlag.Checked = true;
                        else
                            this.chkFirstThirdGuardianSameFlag.Checked = false;

                        this.txtThirdNomineeVaultRefNumber.Text = oAcct.ThirdNominee.NomineeAadharVaultRefNo.ToString().Trim();
                        this.txtVIDThirednominee.Value = oAcct.ThirdNominee.NomineeVID.Trim();
                    }
                    //    }
                    break;
                default:

                    this.optNone.Checked = true;
                    this.txtNGName.Text = "";
                    this.txtNGAddress1.Text = "";
                    this.txtNGAddress2.Text = "";
                    this.txtNGAddress3.Text = "";
                    this.txtNGAddress4.Text = "";
                    //this.ddlNGCountry.SelectedValue="";
                    this.txtNGZIP.Text = "";
                    //Added by Chandni on 29-09-2016

                    this.txtFirstNomineeSharePercentage.Text = "";
                    this.txtFirstNomineeMobileNo.Text = "";
                    this.txtFirstNomineePhoneNo.Text = "";
                    this.txtFirstNomineeFax.Text = "";
                    this.txtFirstNomineeEmailId.Text = "";
                    this.txtFirstNomineeAadhar.Text = "";
                    this.txtFirstNomineePan.Text = "";
                    this.txtFirstNomineeBankAcctNo.Text = "";
                    this.txtFirstNomineeBankAcctName.Text = "";
                    this.txtFirstNomineeBankCode.Text = "";
                    this.txtFirstNomineeClientId.Text = "";
                    this.chkSharePercentageEqualityFlag.Checked = false;
                    break;
            }
            if (this.optNone.Checked)
            {
                if (oAcct.FirstNominee.NegativeNominationFlag == "Y")
                    this.chkNegativeNomination.Checked = true;
                else
                    this.chkNegativeNomination.Checked = false;
                this.txtNegativeNRemark.Value = oAcct.FirstNominee.NegativeNominationRemark;

            }
            //RBIReferenceNumber
            if (oAcct.RBIReferenceNumberLocked)
            {
                this.txtRBIRefNo.Enabled = false;
                this.txtRBIRefNo.TabIndex = -1;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtRBIRefNo.Enabled = true;
                    //this.txtRBIRefNo.TabIndex = -1; 
                }
            }
            this.txtRBIRefNo.Text = oAcct.RBIReferenceNumber.Trim();
            //RBIApprovalDate
            if (oAcct.RBIApprovalDateLocked)
            {
                this.txtRBIApprovalDate.Disabled = true;
                //this.txtRBIApprovalDate.TabIndex = -1 ; 
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtRBIApprovalDate.Disabled = false;
                    //this.txtRBIApprovalDate.TabIndex = -1 ; 
                }
            }
            if (oAcct.RBIApprovalDate != DateTime.MinValue)
                this.txtRBIApprovalDate.Value = oAcct.RBIApprovalDate.ToString("dd/MM/yyyy");
            else
                this.txtRBIApprovalDate.Value = "dd/mm/yyyy";

            //Address LocalAddress ; 
            if (oAcct.LocalAddressLocked)
            {
                this.txtLAddress1.Enabled = false;
                this.txtLAddress2.Enabled = false;
                this.txtLAddress3.Enabled = false;
                this.txtLAddress4.Enabled = false;
                this.ddlLCountry.Enabled = false;
                this.ddlLState.Enabled = false;
                this.txtLFax.Enabled = false;
                this.txtLPhone.Enabled = false;
                this.txtLPIN.Enabled = false;
                this.txtAlternateFirstHolderEmail.Enabled = false;
                this.txtLAddress1.TabIndex = -1;
                this.txtLAddress2.TabIndex = -1;
                this.txtLAddress3.TabIndex = -1;
                this.txtLAddress4.TabIndex = -1;
                this.txtLFax.TabIndex = -1;
                this.txtLPhone.TabIndex = -1;
                this.txtLPIN.TabIndex = -1;
                this.txtAlternateFirstHolderEmail.TabIndex = -1;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtLAddress1.Enabled = true;
                    this.txtLAddress2.Enabled = true;
                    this.txtLAddress3.Enabled = true;
                    this.txtLAddress4.Enabled = true;
                    this.ddlLCountry.Enabled = true;
                    this.txtLFax.Enabled = true;
                    this.txtLPhone.Enabled = true;
                    this.txtLPIN.Enabled = true;
                    this.txtAlternateFirstHolderEmail.Enabled = true;
                    //					this.txtLAddress1.TabIndex  = -1 ;  
                    //					this.txtLAddress2.TabIndex  = -1  ;  
                    //					this.txtLAddress3.TabIndex  = -1 ;  
                    //					this.txtLAddress4.TabIndex  = -1 ;  
                    //					this.txtLFax.TabIndex  	    = -1 ;
                    //					this.txtLPhone.TabIndex  	= -1 ;
                    //					this.txtLPIN.TabIndex 	   =  -1 ;		
                }
            }
            this.txtLAddress1.Text = oAcct.LocalAddress.Address1.Trim();
            this.txtLAddress2.Text = oAcct.LocalAddress.Address2.Trim();
            this.txtLAddress3.Text = oAcct.LocalAddress.Address3.Trim();
            this.txtLAddress4.Text = oAcct.LocalAddress.Address4.Trim();
            if ((this.ddlLCountry.Items.FindByValue(oAcct.LocalAddress.Country.ToString())) != null)
            {
                if (oAcct.LocalAddress.Country != null && oAcct.LocalAddress.Country != "")
                    this.ddlLCountry.SelectedValue = Convert.ToString(oAcct.LocalAddress.Country);
                else
                    this.ddlLCountry.SelectedValue = "";
            }
            else
            {
                ListItem li = new ListItem(oAcct.LocalAddress.Country, oAcct.LocalAddress.Country);
                this.ddlLCountry.Items.Add(li);
                this.ddlLCountry.SelectedValue = li.Value;
            }
            if((this.ddlLState.Items.FindByValue(oAcct.LocalAddress.LState.ToString())) != null)
            { 
                if (oAcct.LocalAddress.LState!=null && oAcct.LocalAddress.Country=="356" && oAcct.LocalAddress.LState != "")
                this.ddlLState.SelectedValue = Convert.ToString(oAcct.LocalAddress.LState);
            }
            else
            {
                ListItem li = new ListItem(oAcct.LocalAddress.LState, oAcct.LocalAddress.LState);
                this.ddlLState.Items.Add(li);
                this.ddlLState.SelectedValue = li.Value;
            }
            this.txtLFax.Text = oAcct.LocalAddress.FAX.Trim();
            this.txtLPhone.Text = oAcct.LocalAddress.Phone.Trim();
            this.txtLPIN.Text = oAcct.LocalAddress.ZIP.Trim();
            this.txtAlternateFirstHolderEmail.Text = oAcct.LocalAddress.AlternateEmail.Trim();

            //Address ForeignAddress
            if (oAcct.ForeignAddressLocked)
            {
                this.txtFAddress1.Enabled = false;
                this.txtFAddress2.Enabled = false;
                this.txtFAddress3.Enabled = false;
                this.txtFAddress4.Enabled = false;
                this.ddlFState.Enabled = false;
                this.ddlCState.Enabled = false;
                this.ddlFCountry.Enabled = false;
                this.txtFFax.Enabled = false;
                this.txtFZIP.Enabled = false;
                this.txtFPhone.Enabled = false;

                this.txtFAddress1.TabIndex = -1;
                this.txtFAddress2.TabIndex = -1;
                this.txtFAddress3.TabIndex = -1;
                this.txtFAddress4.TabIndex = -1;
                this.txtFFax.TabIndex = -1;
                this.txtFZIP.TabIndex = -1;
                this.txtFPhone.TabIndex = -1;

            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtFAddress1.Enabled = true;
                    this.txtFAddress2.Enabled = true;
                    this.txtFAddress3.Enabled = true;
                    this.txtFAddress4.Enabled = true;
                    this.ddlFState.Enabled = true;
                    this.ddlFCountry.Enabled = true;
                    this.txtFFax.Enabled = true;
                    this.txtFZIP.Enabled = true;
                    this.txtFPhone.Enabled = true;

                    //					this.txtFAddress1.TabIndex   = -1 ;  
                    //					this.txtFAddress2.TabIndex   = -1 ;  
                    //					this.txtFAddress3.TabIndex   = -1 ;  
                    //					this.txtFAddress4.TabIndex   = -1 ;  
                    //					this.txtFFax.TabIndex		 = -1 ;
                    //					this.txtFZIP.TabIndex		 = -1 ; 
                    //					this.txtFPhone.TabIndex		 = -1  ;
                }
            }
            this.txtFAddress1.Text = oAcct.ForeignAddress.Address1.Trim();
            this.txtFAddress2.Text = oAcct.ForeignAddress.Address2.Trim();
            this.txtFAddress3.Text = oAcct.ForeignAddress.Address3.Trim();
            this.txtFAddress4.Text = oAcct.ForeignAddress.Address4.Trim();
            if((this.ddlFState.Items.FindByValue(oAcct.ForeignAddress.State.ToString())) != null)
            {
                if (oAcct.ForeignAddress.State != null && oAcct.ForeignAddress.State != "")
                    this.ddlFState.SelectedValue = oAcct.ForeignAddress.State.Trim();
                else
                    this.ddlFState.SelectedValue = "";
            }
            else
            {
                ListItem li = new ListItem(oAcct.ForeignAddress.State, oAcct.ForeignAddress.State);
                this.ddlFState.Items.Add(li);
                this.ddlFState.SelectedValue = li.Value;
            }

            if ((this.ddlFCountry.Items.FindByValue(oAcct.ForeignAddress.Country.ToString())) != null)
            {
                if (oAcct.ForeignAddress.Country != null && oAcct.ForeignAddress.Country != "")
                    this.ddlFCountry.SelectedValue = Convert.ToString(oAcct.ForeignAddress.Country);
                else
                    this.ddlFCountry.SelectedValue = "";
            }
            else
            {
                ListItem li = new ListItem(oAcct.ForeignAddress.Country, oAcct.ForeignAddress.Country);
                this.ddlFCountry.Items.Add(li);
                this.ddlFCountry.SelectedValue = li.Value;
            }

            if ((this.ddlCState.Items.FindByValue(oAcct.ForeignAddress.CState.ToString())) != null)
            {
                if (oAcct.ForeignAddress.CState != null && oAcct.ForeignAddress.Country == "356" && oAcct.ForeignAddress.CState != "")
                    this.ddlCState.SelectedValue = Convert.ToString(oAcct.ForeignAddress.CState);
            }
            else
            {
                ListItem li = new ListItem(oAcct.ForeignAddress.CState, oAcct.ForeignAddress.CState);
                this.ddlCState.Items.Add(li);
                this.ddlCState.SelectedValue = li.Value;
            }

                
            this.txtFFax.Text = oAcct.ForeignAddress.FAX.Trim();
            this.txtFZIP.Text = oAcct.ForeignAddress.ZIP.Trim();
            this.txtFPhone.Text = oAcct.ForeignAddress.Phone.Trim();

            //Address CorrespondanceAddress 
            if (oAcct.CorrespondanceAddressLocked)
            {
                this.txtCAddress1.Enabled = false;
                this.txtCAddress2.Enabled = false;
                this.txtCAddress3.Enabled = false;
                this.txtCAddress3.Enabled = false;
                this.txtCAddress4.Enabled = false;
                this.txtCPhone.Enabled = false;
                this.txtCPIN.Enabled = false;
                this.txtEmail.Enabled = false;
                this.txtCAddress1.TabIndex = -1;
                this.txtCAddress2.TabIndex = -1;
                this.txtCAddress3.TabIndex = -1;
                this.txtCAddress3.TabIndex = -1;
                this.txtCAddress4.TabIndex = -1;
                this.txtCPhone.TabIndex = -1;
                this.txtCPIN.TabIndex = -1;
                this.txtEmail.TabIndex = -1;



            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtCAddress1.Enabled = true;
                    this.txtCAddress2.Enabled = true;
                    this.txtCAddress3.Enabled = true;
                    this.txtCAddress3.Enabled = true;
                    this.txtCAddress4.Enabled = true;
                    this.txtCPhone.Enabled = true;
                    this.txtCPIN.Enabled = true;
                    this.txtEmail.Enabled = true;


                    //					this.txtCAddress1.TabIndex = -1 ;  
                    //					this.txtCAddress2.TabIndex   = -1 ;  
                    //					this.txtCAddress3.TabIndex   = -1 ;  
                    //					this.txtCAddress3.TabIndex   = -1 ;  
                    //					this.txtCAddress4.TabIndex   = -1 ;
                    //					this.txtCPhone.TabIndex		= -1 ; 
                    //					this.txtCPIN .TabIndex = -1 ;				
                    //					this.txtEmail.TabIndex = -1  ;
                }
            }
            this.txtCAddress1.Text = oAcct.CorrespondanceAddress.Address1.Trim();
            this.txtCAddress2.Text = oAcct.CorrespondanceAddress.Address2.Trim();
            this.txtCAddress3.Text = oAcct.CorrespondanceAddress.Address3.Trim();
            this.txtCAddress4.Text = oAcct.CorrespondanceAddress.Address4.Trim();
            this.txtCPhone.Text = oAcct.CorrespondanceAddress.Phone.Trim();
            this.txtCPIN.Text = oAcct.CorrespondanceAddress.ZIP.Trim();
            this.txtEmail.Text = oAcct.CorrespondanceAddress.Email.Trim();

            //added on 17-11
            if (oAcct.AddressPrefFlag.Trim().ToUpper() == "N")
            {
                lstAddressPref.Value = "N";
            }
            else
            {
                lstAddressPref.Value = "Y";
            }
            //sAddPrefFlaf=this.lstAddressPref.Items[this.lstAddressPref.SelectedIndex].Value.ToString();

            //Holder SeconHolder 
            if (oAcct.SecondHolderLocked)
            {
                this.txtSecHolderName.Enabled = false;
                this.txtSecFHName.Enabled = false;
                this.txtSecPAN.Enabled = false;
                this.ddlSecCountry.Enabled = false;
                this.txtSecHldrDOB.Disabled = false;
                txtSecHldrDOB.Attributes["ReadOnly"] = "ReadOnly";

                //this.txtShortName.Enabled  = false ;
                this.txtSecAddrBuild.Enabled = false;
                this.txtSecStreet.Enabled = false;
                this.txtSecLocality.Enabled = false;
                this.txtSecCity.Enabled = false;
                this.txtSecPin.Enabled = false;
                this.txtSecPhone.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")

                {
                    this.txtSecHolderName.Enabled = true;
                    this.txtSecFHName.Enabled = true;
                    this.txtSecPAN.Enabled = true;
                    this.ddlSecCountry.Enabled = true;
                    this.txtSecHldrDOB.Disabled = false;
                    txtSecHldrDOB.Attributes.Remove("ReadOnly");

                    //this.txtShortName.Enabled  = true ;
                    this.txtSecAddrBuild.Enabled = true;
                    this.txtSecStreet.Enabled = true;
                    this.txtSecLocality.Enabled = true;
                    this.txtSecCity.Enabled = true;
                    this.txtSecPin.Enabled = true;
                    this.txtSecPhone.Enabled = true;
                }
            }
            this.txtSecHolderName.Text = oAcct.SecondHolder.HolderName.Trim();
            this.txtSecFHName.Text = oAcct.SecondHolder.FatherHusbandName.Trim();
            this.txtSecPAN.Text = oAcct.SecondHolder.PAN.Trim();
            this.ddlSecCountry.SelectedValue = oAcct.SecondHolder.Address_Country.Trim();
            this.txtSecMapinId.Text = oAcct.SecondHolder.MAPINid.Trim();
            this.txtSecMobileNo.Text = oAcct.SecondHolder.MobileNo.Trim();
            this.chkSecSMSFlag.Checked = oAcct.SecondHolder.SMSFlag == "Y" ? true : false;
            this.txtSecEmailId.Text = oAcct.SecondHolder.EMail.Trim();
            this.txtAlternateSecondHolderEmail.Text = oAcct.SecondHolder.AlternateEMail.Trim();
            if (oAcct.SecondHolder.FinancialStatusSecHolder != null)
                this.lstFinancialStatusSecondHolder.Value = oAcct.SecondHolder.FinancialStatusSecHolder.Trim();
            if (oAcct.SecondHolder.DOB != DateTime.MinValue)
                this.txtSecHldrDOB.Value = oAcct.SecondHolder.DOB.ToString("dd/MM/yyyy");
            else
                this.txtSecHldrDOB.Value = "dd/mm/yyyy";

            this.txtSecAddrBuild.Text = oAcct.SecondHolder.Address_Building.Trim();
            this.txtSecStreet.Text = oAcct.SecondHolder.Address_Street.Trim();
            this.txtSecLocality.Text = oAcct.SecondHolder.Address_Locality.Trim();
            this.txtSecCity.Text = oAcct.SecondHolder.Address_City.Trim();
            this.txtSecPin.Text = oAcct.SecondHolder.Address_Pin.Trim();
            this.txtSecPhone.Text = oAcct.SecondHolder.Address_Phone.Trim();

            this.chkSecHldrFATCAIncome.Checked = oAcct.SecondHolder.FatcaTax == "Y" ? true : false;
            this.txtSecHldeFatcaCountryofBirth.Text = oAcct.SecondHolder.FatcaBirthofCountry.Trim();
            this.txtSecHlderFatcaPlaceofBirth.Text = oAcct.SecondHolder.FatcaBirthofPlace.Trim();
            this.txtSechlderTINCountry.Text = oAcct.SecondHolder.FatcaTINContry.Trim();
            this.txtSecHldrTINNo.Text = oAcct.SecondHolder.FatcaTINNo.Trim();
            this.txtSecHlderTINType.Text = oAcct.SecondHolder.FatcaTINType.Trim();
            this.txtKYCRefNo2.Value = oAcct.SecondHolder.KYCRefNo.Trim();
            // short name	
            this.txtShortName.Text = oAcct.ShortName.Trim();

            //Gender
            if (oAcct.SecondHolder.Gender == "M")
            {
                optSecHldrMale.Checked = true;
                optSecHldrFemale.Checked = false;
                optSecHldrNotApplicable.Checked = false;

            }
            else if (oAcct.SecondHolder.Gender == "F")
            {
                optSecHldrMale.Checked = false;
                optSecHldrFemale.Checked = true;
                optSecHldrNotApplicable.Checked = false;
            }

            else
            {
                optSecHldrNotApplicable.Checked = true;
                optSecHldrFemale.Checked = false;
                optSecHldrMale.Checked = false;
            }

            //Holder ThirdHolder 
            if (oAcct.ThirdHolderLocked)
            {
                this.txtTrdHolderName.Enabled = false;
                this.txtTrdFHName.Enabled = false;
                this.txtTrdPAN.Enabled = false;
                this.txtThrdAddrBuild.Enabled = false;
                this.txtThrdStreet.Enabled = false;
                this.txtThrdlocality.Enabled = false;
                this.txtThrdCity.Enabled = false;
                this.ddlThrdCountry.Enabled = false;
                txtTrdHldrDOB.Disabled = false;
                txtTrdHldrDOB.Attributes["ReadOnly"] = "ReadOnly";

                this.txtThrdPin.Enabled = false;
                this.txtThrdPhone.Enabled = false;

            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtTrdHolderName.Enabled = true;
                    this.txtTrdFHName.Enabled = true;
                    this.txtTrdPAN.Enabled = true;
                    this.txtThrdAddrBuild.Enabled = true;
                    this.txtThrdStreet.Enabled = true;
                    this.txtThrdlocality.Enabled = true;
                    this.txtThrdCity.Enabled = true;
                    this.ddlThrdCountry.Enabled = true;
                    txtTrdHldrDOB.Disabled = false;
                    txtTrdHldrDOB.Attributes.Remove("ReadOnly");
                    this.txtThrdPin.Enabled = true;
                    this.txtThrdPhone.Enabled = true;

                }
            }
            this.txtTrdHolderName.Text = oAcct.ThirdHolder.HolderName.Trim();
            this.txtTrdFHName.Text = oAcct.ThirdHolder.FatherHusbandName.Trim();
            this.txtTrdPAN.Text = oAcct.ThirdHolder.PAN.Trim();

            this.txtTrdMapinId.Text = oAcct.ThirdHolder.MAPINid.Trim();
            this.txtTrdMobileNo.Text = oAcct.ThirdHolder.MobileNo.Trim();
            this.chkTrdSMSFlag.Checked = oAcct.ThirdHolder.SMSFlag == "Y" ? true : false;
            this.txtTrdEmailId.Text = oAcct.ThirdHolder.EMail.Trim();
            this.txtAlternateThirdHolderEmail.Text = oAcct.ThirdHolder.AlternateEMail.Trim();

            this.txtThrdAddrBuild.Text = oAcct.ThirdHolder.Address_Building.Trim();
            this.txtThrdStreet.Text = oAcct.ThirdHolder.Address_Street.Trim();
            this.txtThrdlocality.Text = oAcct.ThirdHolder.Address_Locality.Trim();
            this.txtThrdCity.Text = oAcct.ThirdHolder.Address_City.Trim();
            this.ddlThrdCountry.SelectedValue = oAcct.ThirdHolder.Address_Country.Trim();
            this.txtThrdPin.Text = oAcct.ThirdHolder.Address_Pin.Trim();
            this.txtThrdPhone.Text = oAcct.ThirdHolder.Address_Phone.Trim();

            this.chkTrdHldrFATCAIncome.Checked = oAcct.ThirdHolder.FatcaTax == "Y" ? true : false;
            this.txtTrdHldrFatcaCountryofBirth.Text = oAcct.ThirdHolder.FatcaBirthofCountry.Trim();
            this.txtTrdHlderFatcaPlaceofBirth.Text = oAcct.ThirdHolder.FatcaBirthofPlace.Trim();
            this.txtTrdHldrTINCountry.Text = oAcct.ThirdHolder.FatcaTINContry.Trim();
            this.txtTrdHldrTINNo.Text = oAcct.ThirdHolder.FatcaTINNo.Trim();
            this.txtTrdHldrTINType.Text = oAcct.ThirdHolder.FatcaTINType.Trim();
            this.txtKYCRefNo3.Value = oAcct.ThirdHolder.KYCRefNo.Trim();

            if (oAcct.ThirdHolder.Gender == "M")
            {
                optThrdHldrMale.Checked = true;
                optThrdHldrFemale.Checked = false;
                optThrdHldrNotApplicable.Checked = false;

            }
            else if (oAcct.ThirdHolder.Gender == "F")
            {
                optThrdHldrMale.Checked = false;
                optThrdHldrFemale.Checked = true;
                optThrdHldrNotApplicable.Checked = false;
            }

            else
            {
                optThrdHldrNotApplicable.Checked = true;
                optThrdHldrFemale.Checked = false;
                optThrdHldrMale.Checked = false;
            }
            if (oAcct.ThirdHolder.FinancialStatusThrdHolder != null)
                this.lstFinancialStatusThirdHolder.Value = oAcct.ThirdHolder.FinancialStatusThrdHolder.Trim();

            if (oAcct.ThirdHolder.DOB != DateTime.MinValue)
                this.txtTrdHldrDOB.Value = oAcct.ThirdHolder.DOB.ToString("dd/MM/yyyy");
            else
                this.txtTrdHldrDOB.Value = "dd/mm/yyyy";


            if (oAcct.FirstNominee.Date != DateTime.MinValue)
                this.txtNomineeDOB.Value = oAcct.FirstNominee.Date.ToString("dd/MM/yyyy");
            else
                this.txtNomineeDOB.Value = "dd/mm/yyyy";

            //Second and Third Nominee DOB
            if (oAcct.SecondNominee.Date != DateTime.MinValue)
                this.txtSecondNomineeDob.Value = oAcct.SecondNominee.Date.ToString("dd/MM/yyyy");
            else
                this.txtSecondNomineeDob.Value = "dd/mm/yyyy";

            if (oAcct.ThirdNominee.Date != DateTime.MinValue)
                this.txtThirdNomineeDob.Value = oAcct.ThirdNominee.Date.ToString("dd/MM/yyyy");
            else
                this.txtThirdNomineeDob.Value = "dd/mm/yyyy";
            // Added on 28-03 by jigar
            // Start
            try
            {
                DateTime ClientActivationDate = oAcct.AcctOpeningDate;
                int StatusCode = oAcct.BeneficiaryStatusCode;
                string dt = "2006/10/01";
                string dt1 = "2006/04/01";

                DateTime DeadLineDate = System.DateTime.Parse(dt);
                DateTime StartDate = System.DateTime.Parse(dt1);
                DateTime CurrentDate = System.DateTime.Today;

                // For other record status, PAN Card Check bos is not checked, so puttin that code outside IF Condition.
                //added on 05-04-2006
                if (oAcct.FirstHolderPanFlag == "Y")
                {
                    this.chkFirstHolderPanNo.Checked = true;
                }
                else
                {
                    this.chkFirstHolderPanNo.Checked = false;
                }
                if (oAcct.SecondHolderPanFlag == "Y")
                {
                    this.chkSecondHolderPanNo.Checked = true;
                }
                else
                {
                    this.chkSecondHolderPanNo.Checked = false;
                }
                if (oAcct.ThirdHolderPanFlag == "Y")
                {
                    this.chkThirdHolderPanNo.Checked = true;
                }
                else
                {
                    this.chkThirdHolderPanNo.Checked = false;

                }
                //end
                //Added by Chandani on 28/10/2016
                /*     if (oAcct.FirstNomineePanFlag == "Y")
                     {
                         this.ChkFirstNomineePan.Checked = true;
                     }
                     else
                     {
                         this.ChkFirstNomineePan.Checked = false;
                     }
                     if (oAcct.SecondNomineePanFlag == "Y")
                     {
                         this.ChkSecondNomineePan.Checked = true;
                     }
                     else
                     {
                         this.ChkSecondNomineePan.Checked = false;
                     }
                     if (oAcct.ThirdNomineePanFlag == "Y")
                     {
                         this.chkThirdNomineePanNo.Checked = true;
                     }
                     else
                     {
                         this.chkThirdNomineePanNo.Checked = false;
                     }*/
                //end
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    if (oAcct.FirstHolderPanFlag == "Y")
                    {
                        this.chkFirstHolderPanNo.Checked = true;
                    }
                    else
                    {
                        this.chkFirstHolderPanNo.Checked = false;
                    }
                    this.chkFirstHolderPanNo.Disabled = false;

                    if (oAcct.SecondHolderPanFlag == "Y")
                    {
                        this.chkSecondHolderPanNo.Checked = true;
                    }
                    else
                    {
                        this.chkSecondHolderPanNo.Checked = false;
                    }
                    this.chkSecondHolderPanNo.Disabled = false;

                    if (oAcct.ThirdHolderPanFlag == "Y")
                    {
                        this.chkThirdHolderPanNo.Checked = true;
                    }
                    else
                    {
                        this.chkThirdHolderPanNo.Checked = false;

                    }
                    this.chkThirdHolderPanNo.Disabled = false;
                    //Added By Chandani 
                    /*   if (oAcct.FirstNomineePanFlag == "Y")
                       {
                           this.ChkFirstNomineePan.Checked = true;
                       }
                       else
                       {
                           this.ChkFirstNomineePan.Checked = false;
                       }
                       this.ChkFirstNomineePan.Disabled = false;
                       if (oAcct.SecondNomineePanFlag == "Y")
                       {
                           this.ChkSecondNomineePan.Checked = true;
                       }
                       else
                       {
                           this.ChkSecondNomineePan.Checked = false;
                       }
                       this.ChkSecondNomineePan.Disabled = false;
                       if (oAcct.ThirdNomineePanFlag == "Y")
                       {
                           this.chkThirdNomineePanNo.Checked = true;
                       }
                       else
                       {
                           this.chkThirdNomineePanNo.Checked = false;
                       }
                       this.chkThirdNomineePanNo.Disabled = false;*/
                }
                else
                {
                    if (StatusCode == 6 || CurrentDate >= DeadLineDate || ClientActivationDate >= StartDate || oAcct.StatusCode.ToString() == "1001" || oAcct.StatusCode.ToString() == "1011" || oAcct.StatusCode.ToString() == "1003")//this.hdnBoStatus.Value.ToString() == "1001")
                    {
                        // Compulsory
                        //this.chkFirstHolderPanNo.Checked = true;
                        //this.chkThirdHolderPanNo.Checked= false;
                        //

                        if (oAcct.FirstHolderPanFlag == "Y")
                        {
                            this.chkFirstHolderPanNo.Checked = true;
                        }
                        else
                        {
                            this.chkFirstHolderPanNo.Checked = false;
                        }
                        this.chkFirstHolderPanNo.Disabled = true;

                        if (oAcct.SecondHolderPanFlag == "Y")
                        {
                            this.chkSecondHolderPanNo.Checked = true;
                        }
                        else
                        {
                            this.chkSecondHolderPanNo.Checked = false;
                        }
                        this.chkSecondHolderPanNo.Disabled = false;

                        if (oAcct.ThirdHolderPanFlag == "Y")
                        {
                            this.chkThirdHolderPanNo.Checked = true;
                        }
                        else
                        {
                            this.chkThirdHolderPanNo.Checked = false;
                        }
                        this.chkThirdHolderPanNo.Disabled = false;
                        //Added By Chandani
                        /*  if (oAcct.FirstNomineePanFlag == "Y")
                          {
                              this.ChkFirstNomineePan.Checked = true;
                          }
                          else
                          {
                              this.ChkFirstNomineePan.Checked = false;
                          }
                          this.ChkFirstNomineePan.Disabled = false;
                          if (oAcct.SecondNomineePanFlag == "Y")
                          {
                              this.ChkSecondNomineePan.Checked = true;
                          }
                          else
                          {
                              this.ChkSecondNomineePan.Checked = false;
                          }
                          this.ChkSecondNomineePan.Disabled = false;
                          if (oAcct.ThirdNomineePanFlag == "Y")
                          {
                              this.chkThirdNomineePanNo.Checked = true;
                          }
                          else
                          {
                              this.chkThirdNomineePanNo.Checked = false;
                          }
                          this.chkThirdNomineePanNo.Disabled = false;*/
                    }
                    else if (ClientActivationDate < StartDate && CurrentDate < DeadLineDate)
                    {
                        // Not Compulsory
                        if (this.txtITPANo.Enabled == true)
                        {
                            if (oAcct.FirstHolderPanFlag == "Y")
                            {
                                this.chkFirstHolderPanNo.Checked = true;
                            }
                            else
                            {
                                this.chkFirstHolderPanNo.Checked = false;
                            }
                            this.chkFirstHolderPanNo.Disabled = false;

                        }

                        if (this.txtSecPAN.Enabled == true)
                        {
                            if (oAcct.SecondHolderPanFlag == "Y")
                            {
                                this.chkSecondHolderPanNo.Checked = true;
                            }
                            else
                            {
                                this.chkSecondHolderPanNo.Checked = false;
                            }
                            this.chkSecondHolderPanNo.Disabled = false;
                        }
                        if (this.txtTrdPAN.Enabled == true)
                        {
                            if (oAcct.ThirdHolderPanFlag == "Y")
                            {
                                this.chkThirdHolderPanNo.Checked = true;
                            }
                            else
                            {
                                this.chkThirdHolderPanNo.Checked = false;
                            }
                            this.chkThirdHolderPanNo.Disabled = false;
                        }
                    }
                }


            }
            catch (Exception ex)
            {
                string err = "";
                err = ex.Message + ex.StackTrace;
                Trace.Warn("ERROR : " + err);
            }
            // End

            if (oAcct.Poa_flag != null && oAcct.Poa_flag == "Y")
                this.chkPOAFlag.Checked = true;
            else
                this.chkPOAFlag.Checked = false;

            if (oAcct.PoaFlagLocked)
            {
                chkPOAFlag.Disabled = true;
            }
            else
            {
                chkPOAFlag.Disabled = false;
            }

            //Bank DividentBank
            if (oAcct.DividentBankLocked)
            {
                this.txtBnkAccntNo.Enabled = false;
                this.txtBnkAddress.Enabled = false;
                this.txtBnkAddress2.Enabled = false;
                this.txtBnkAddress3.Enabled = false;
                this.txtBnkAddress4.Enabled = false;
                this.txtBnkMICR.Enabled = false;
                ////
                this.txtNatureOfBusiness.Enabled = false;
                this.cmdBusinessNatureHelp.Disabled = true;
                this.lstFinancialStatus.Disabled = true;
                this.lstFinancialStatusSecondHolder.Disabled = true;
                this.lstFinancialStatusThirdHolder.Disabled = true;
                this.txtBnkName.Enabled = false;
                this.txtBnkPIN.Enabled = false;
                this.cmdDivBankSearch.Disabled = true;
                this.lstBnkAccntType.Disabled = true;

                this.txtBnkAccntNo.TabIndex = -1;
                this.txtBnkAddress.TabIndex = -1;
                this.txtBnkAddress2.TabIndex = -1;
                this.txtBnkAddress3.TabIndex = -1;
                this.txtBnkAddress4.TabIndex = -1;
                this.txtBnkMICR.TabIndex = -1;
                ////
                this.txtNatureOfBusiness.TabIndex = -1;

                this.txtBnkName.TabIndex = -1;
                this.txtBnkPIN.TabIndex = -1;
            }
            else if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
            {
                this.txtBnkAccntNo.Enabled = true;
                this.txtBnkAddress.Enabled = true;
                this.txtBnkAddress2.Enabled = true;
                this.txtBnkAddress3.Enabled = true;
                this.txtBnkAddress4.Enabled = true;
                this.txtBnkMICR.Enabled = true;

                this.txtNatureOfBusiness.Enabled = true;
                this.cmdBusinessNatureHelp.Disabled = false;
                this.lstFinancialStatus.Disabled = false;
                this.lstFinancialStatusSecondHolder.Disabled = false;
                this.lstFinancialStatusThirdHolder.Disabled = false;
                this.txtBnkName.Enabled = true;
                this.txtBnkPIN.Enabled = true;
                this.cmdDivBankSearch.Disabled = false;
                this.lstBnkAccntType.Disabled = false;

            }
            else
            {
                this.txtBnkAccntNo.Enabled = true;
                this.txtBnkAddress.Enabled = true;
                this.txtBnkAddress2.Enabled = true;
                this.txtBnkAddress3.Enabled = true;
                this.txtBnkAddress4.Enabled = true;
                this.txtBnkMICR.Enabled = true;
                this.txtBnkName.Enabled = true;
                this.txtBnkPIN.Enabled = true;
                this.cmdDivBankSearch.Disabled = false;
                this.lstBnkAccntType.Disabled = false;

                this.txtNatureOfBusiness.Enabled = true;
                this.cmdBusinessNatureHelp.Disabled = false; ;
                this.lstFinancialStatus.Disabled = false;
                this.lstFinancialStatusSecondHolder.Disabled = false;
                this.lstFinancialStatusThirdHolder.Disabled = false;

            }

            //if (this.hdnStatusCode.Value  == AccountManager.CAPTURED_AT_DPM.ToString()  )
            //	this.lstBnkAccntType.Disabled = true ; 

            this.txtBnkAccntNo.Text = oAcct.DividentBank.AccountNumber.Trim();
            this.txtBnkAddress.Text = oAcct.DividentBank.Address1.Trim();
            this.txtBnkAddress2.Text = oAcct.DividentBank.Address2.Trim();
            this.txtBnkAddress3.Text = oAcct.DividentBank.Address3.Trim();
            this.txtBnkAddress4.Text = oAcct.DividentBank.Address4.Trim();
            this.txtBnkMICR.Text = oAcct.DividentBank.MICR.Trim();

            // ADDED BY RAGHUANTH : 
            this.txtNatureOfBusiness.Text = oAcct.DividentBank.NatureOfBusiness.Trim();
            this.lstFinancialStatus.Value = oAcct.DividentBank.FinancialStatus.Trim();

            this.txtBnkName.Text = oAcct.DividentBank.Name.Trim();
            this.txtBnkPIN.Text = oAcct.DividentBank.PIN.Trim();
            this.hdnBnkBranchCode.Value = oAcct.ChargesBank.BankCode;
            //Trace.Warn("Div Bank " + oAcct.DividentBank.AccountType.ToString());
            Trace.Warn("Des" + this.lstBnkAccntType.Items.IndexOf(this.lstBnkAccntType.Items.FindByValue(oAcct.DividentBank.AccountType)));
            this.lstBnkAccntType.SelectedIndex =
                this.lstBnkAccntType.Items.IndexOf(this.lstBnkAccntType.Items.FindByValue(oAcct.DividentBank.AccountType));
            //Bank ChargesBank 
            if (oAcct.ChargesBankLocked)
            {
                this.chkCopyDivBank.Disabled = true;
                this.txtCBankAcctNumber.Enabled = false;
                this.txtCBankName.Enabled = false;
                this.txtCBranchName.Disabled = true;
                this.txtCMICR.Enabled = false;
                this.txtCBankCode.Enabled = false;
                this.lstCBankAccntType.Disabled = true;
                this.cmdPaymentBankBtn.Disabled = true;

                this.txtCBankAcctNumber.TabIndex = -1;
                this.txtCBankName.TabIndex = -1;
                //this.lstCBankAccntType.TabIndex = - 1;
                this.txtCMICR.TabIndex = -1;
                this.txtCBankCode.TabIndex = -1;

            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.chkCopyDivBank.Disabled = false;
                    this.txtCBankAcctNumber.Enabled = true;
                    this.txtCBankName.Enabled = true;
                    this.txtCBranchName.Disabled = false;
                    this.txtCMICR.Enabled = true;
                    this.txtCBankCode.Enabled = true;
                    this.lstCBankAccntType.Disabled = false;
                    this.cmdPaymentBankBtn.Disabled = false;

                    //this.txtCBankAcctNumber.TabIndex = - 1;
                    //this.txtCBankName.TabIndex = - 1;
                    //this.lstCBankAccntType.TabIndex = - 1;
                    //this.txtCMICR.TabIndex = - 1;
                    //this.txtCBankCode.TabIndex = - 1;				

                }
            }


            this.txtCBankAcctNumber.Text = oAcct.ChargesBank.AccountNumber;
            this.txtCBankName.Text = oAcct.ChargesBank.Name;
            this.txtCBranchName.Value = oAcct.ChargesBank.Branch;
            this.txtCBankName.Attributes["TITLE"] = oAcct.ChargesBank.Name
                + "(" + oAcct.ChargesBank.Branch + ")";
            this.txtCMICR.Text = oAcct.ChargesBank.MICR;
            this.txtCBankCode.Text = oAcct.ChargesBank.BankCode;

            /// check is database returns null 
            /// value for charges bank type 
            if (oAcct.ChargesBank.AccountType != null)
            {
                this.lstCBankAccntType.SelectedIndex =
                    this.lstCBankAccntType.Items.IndexOf(this.lstCBankAccntType.Items.FindByValue(oAcct.ChargesBank.AccountType.ToString()));
            }
            //PaymentDetails PaymentDetails 
            if (oAcct.PaymentDetailsLocked)
            {
                this.txtPDBankName.Enabled = false;
                this.txtPDCash.Enabled = false;
                this.txtPDChequeAmount.Enabled = false;
                this.txtPDChequeNumber.Enabled = false;
                this.txtPDDepoRecNo.Enabled = false;
                this.txtPDFees.Enabled = false;
                this.txtPDRecepient.Enabled = false;
                this.txtPDDepositAmt.Enabled = false;
                this.lstPDPM.Enabled = false;
                this.txtPDBankName.TabIndex = -1;
                this.txtPDCash.TabIndex = -1;
                this.txtPDChequeAmount.TabIndex = -1;
                this.txtPDChequeNumber.TabIndex = -1;
                this.txtPDDepoRecNo.TabIndex = -1;
                this.txtPDFees.TabIndex = -1;
                this.txtPDRecepient.TabIndex = -1;
                this.txtPDDepositAmt.TabIndex = -1;
                this.lstPDPM.TabIndex = -1;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtPDBankName.Enabled = true;
                    this.txtPDCash.Enabled = true;
                    this.txtPDChequeAmount.Enabled = true;
                    this.txtPDChequeNumber.Enabled = true;
                    this.txtPDDepoRecNo.Enabled = true;
                    this.txtPDFees.Enabled = true;
                    this.txtPDRecepient.Enabled = true;
                    this.txtPDDepositAmt.Enabled = true;
                    this.lstPDPM.Enabled = true;
                    //					this.txtPDBankName.TabIndex = -1  ;  
                    //					this.txtPDCash.TabIndex = -1  ;  
                    //					this.txtPDChequeAmount.TabIndex = -1  ;  
                    //					this.txtPDChequeNumber.TabIndex = -1  ;  
                    //					this.txtPDDepoRecNo.TabIndex = -1  ;  
                    //					this.txtPDFees.TabIndex = -1  ;  
                    //					this.txtPDRecepient.TabIndex = -1  ;  
                    //					this.txtPDDepositAmt.TabIndex = -1  ;  
                    //					this.lstPDPM.TabIndex  = -1  ;  
                }
            }
            this.txtPDBankName.Text = oAcct.oPaymentDetails.BankName.Trim();
            Trace.Warn("Fill Form Amt");
            this.txtPDCash.Text = oAcct.oPaymentDetails.CashAmount.ToString().Trim() == "-1" ? "" : oAcct.oPaymentDetails.CashAmount.ToString().Trim();
            this.txtPDChequeAmount.Text = oAcct.oPaymentDetails.ChequeAmount.ToString().Trim() == "-1" ? "" : oAcct.oPaymentDetails.ChequeAmount.ToString().Trim();
            this.txtPDChequeNumber.Text = oAcct.oPaymentDetails.ChequeNumber.Trim();
            this.txtPDDepositAmt.Text = oAcct.oPaymentDetails.DepositAmount.ToString().Trim() == "-1" ? "" : oAcct.oPaymentDetails.DepositAmount.ToString().Trim();
            this.txtPDDepoRecNo.Text = oAcct.oPaymentDetails.DepositReceiptNumber.Trim();
            this.txtPDRecepient.Text = oAcct.oPaymentDetails.ReceiptNumber.Trim();
            if (oAcct.oPaymentDetails.MembershipFees.ToString() == "-1" || oAcct.oPaymentDetails.MembershipFees.ToString() == "0")
                this.txtPDFees.Text = "";
            else
                this.txtPDFees.Text = oAcct.oPaymentDetails.MembershipFees.ToString().Trim();
            this.lstPDPM.SelectedIndex =
                this.lstPDPM.Items.IndexOf(lstPDPM.Items.FindByValue(oAcct.oPaymentDetails.PaymentMode.ToString()));
            Trace.Warn("SLSLSLSL" + lstPDPM.SelectedItem.Value.ToUpper().Trim());
            switch (lstPDPM.SelectedItem.Value.ToUpper().Trim())
            {
                case "C":
                    txtPDCash.Enabled = true;
                    txtPDChequeAmount.Enabled = false;
                    txtPDChequeNumber.Enabled = false;
                    txtPDBankName.Enabled = false;
                    break;
                case "Q":
                    txtPDCash.Enabled = false;
                    txtPDChequeAmount.Enabled = true;
                    txtPDChequeNumber.Enabled = true;
                    txtPDBankName.Enabled = true;
                    break;
            }



            //ArrayList DocumentRecieved    
            if (oAcct.DocumentRecievedLocked)
            {
                this.ChklstDocumentRecieved.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1009")
                {
                    this.ChklstDocumentRecieved.Enabled = false;
                }
            }
            foreach (ListItem document in ChklstDocumentRecieved.Items)
            {
                foreach (string DocumentCode in oAcct.oDocumentRecieved)
                {
                    if (document.Value.ToString().CompareTo(DocumentCode) == 0)
                    {
                        document.Selected = true;
                    }
                }
            }

            //Special Accts

            foreach (ListItem SpecialAcct in ChkSpecialAcct.Items)
            {
                foreach (string SpAcctCode in oAcct.oSpecialAccts)
                {
                    if (SpecialAcct.Value.ToString().CompareTo(SpAcctCode) == 0)
                    {
                        SpecialAcct.Selected = true;
                    }
                }
            }



            //ArrayList Signatories 	
            if (oAcct.SignatoriesLocked)
            {
                this.cmdAddSignatory.Disabled = true;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.cmdAddSignatory.Disabled = false;
                }
            }
            if (Request.Form["txtReference"] != null)
            {
                if (oAcct.Signatories.Count == 0)
                {
                    oAcct.Signatories = ((ArrayList)Session["SigDetails"]);
                }
            }
            if (oAcct.AccntType == 16)
            {
                if (Request.Form["txtCoparcenerName"] != null)
                {
                    if (oAcct.CopercenerDetails.Count == 0)
                    {
                        oAcct.CopercenerDetails = ((ArrayList)Session["CopercDetails"]);
                    }
                }
            }
            if (hdnDPMVersion.Value == "12.0")
            {
                if (Request.Form["lstHolderNo"] != null)
                {
                    if (oAcct.POADetails.Count == 0)
                    {
                        oAcct.POADetails = ((ArrayList)Session["POADetails"]);
                    }
                }
            }

            //Added on 19-08
            //if (System.Int32.Parse(this.hdnBoStatus.Value.Trim())>= 1004 )
            if (System.Int32.Parse(this.hdnBoStatus.Value.Trim()) == 1007)
            {

                this.cmdCopyDetails.Disabled = true;
                txtName.Enabled = false;
                //txtShortName.Enabled = true;
                //txtHolderFHName.Enabled = false;
                txtHolderDOB.EnableViewState = false;
                txtBeneficiaryStatus.Enabled = false;
                txtAcctOpeningDate.Enabled = false;
                txtHolderDOB.Disabled = false;
                txtHolderDOB.Attributes["ReadOnly"] = "ReadOnly";
                txtAcctClosureDate.Enabled = false;
                //txtARN.Enabled = false;
                lstAccntType.Disabled = true;
                lstAcctSubType.Disabled = true;
                //lstOccupation.Enabled = false;
                ////
                //				txtNatureOfBusiness.Enabled = false;
                //				this.cmdBusinessNatureHelp.Disabled = true;
                //				lstFinancialStatus.Disabled = true;

                txtIntroducerRefID.Enabled = false;
                txtGroupID.Disabled = true;
                txtFstMapinId.Enabled = false;
                txtSecHolderName.Enabled = false;
                //txtSecFHName.Enabled = false;
                txtTrdHolderName.Enabled = false;
                //txtTrdFHName.Enabled = false;
            }

            chkBSDA.Checked = (oAcct.BSDA == "Y");
            chkRGESS.Checked = (oAcct.RGESS == "Y");
            chkCCF.Checked = (oAcct.CCF == "Y");
            chkNonVoluntaryBSDA.Checked = (oAcct.NonVoluntaryBSDA == "Y");

            chkFirstEmailRTA.Checked = (oAcct.FirstEmailRTA == "Y");
            chkSecondEmailRTA.Checked = (oAcct.SecondEmailRTA == "Y");
            chkThirdEmailRTA.Checked = (oAcct.ThirdEmailRTA == "Y");
            //changed kajal
            if (MaskedFields == true)
            {
                if (oAcct.AadharIdFirstHolder != "" && oAcct.AadharIdFirstHolder != null)
                {
                    txtAadharIdFirstHolder.Value = EncryptAdhar(oAcct.AadharIdFirstHolder);
                }
            }
            else
            {
                txtAadharIdFirstHolder.Value = oAcct.AadharIdFirstHolder;
            }
            if (MaskedFields == true)
            {
                if (oAcct.AadharIdSecondHolder != "" && oAcct.AadharIdSecondHolder != null)
                {
                    txtAadharIdSecondHolder.Value = EncryptAdhar(oAcct.AadharIdSecondHolder);
                }
            }
            else
            {
                txtAadharIdSecondHolder.Value = oAcct.AadharIdSecondHolder;
            }
            //txtAadharIdSecondHolder.Value = oAcct.AadharIdSecondHolder;
            if (MaskedFields == true)
            {
                if (oAcct.AadharIdThirdHolder != "" && oAcct.AadharIdThirdHolder != null)
                {
                    txtAadharIdThirdHolder.Value = EncryptAdhar(oAcct.AadharIdThirdHolder);
                }
            }
            else
            {
                txtAadharIdThirdHolder.Value = oAcct.AadharIdThirdHolder;
            }
            //end
            //txtAadharIdThirdHolder.Value = oAcct.AadharIdThirdHolder;
            txtCustIdFirstHolder.Value = oAcct.CustIdFirstHolder;
            txtCustIdSecondHolder.Value = oAcct.CustIdSecondHolder;
            txtCustIdThirdHolder.Value = oAcct.CustIdThirdHolder;
            txtNameAsAadharFirstHolder.Value = oAcct.NameAsAadhar;
            txtNameAsAadharSecHolder.Value = oAcct.SecondHolder.NameAsAadhar;
            txtNameAsAadharThrdHolder.Value = oAcct.ThirdHolder.NameAsAadhar;
            chkShareAadharDetailsFrstHolder.Checked = oAcct.ShareAadharDetails == "Y";
            chkShareAadharDetailsSecHolder.Checked = oAcct.SecondHolder.ShareAadharDetails == "Y";
            chkShareAadharDetailsThrdHolder.Checked = oAcct.ThirdHolder.ShareAadharDetails == "Y";
            txtAadharVaultRefFirstHolder.Value = oAcct.AadharVaultno;

            txtVIDfirstholder.Value = oAcct.VID;

            txtkartaFathersName.Value = oAcct.KartafatherName;
            if (oAcct.KaratGender == "M")
                optMaleKarta.Checked = true;
            if (oAcct.KaratGender == "F")
                optFemaleKarta.Checked = true;

            if (oAcct.KartaDateofbirth != DateTime.MinValue)
                this.txtkartaDateofBirth.Value = oAcct.KartaDateofbirth.ToString("dd/MM/yyyy");     //oAcct.DOB.Day +"/"+ oAcct.DOB.Month +"/"+ oAcct.DOB.Year ; 
            else
                this.txtkartaDateofBirth.Value = "dd/mm/yyyy";
            txtkartaAdhar.Value = oAcct.karatAdharId;
            txtkartaPAN.Value = oAcct.kartaPAN;
            txtKartaAdharVaultno.Value = oAcct.karataAdharvaultno;
            txtKartaVID.Value = oAcct.karataVID;



            //txtAadharVaultRefFirstHolder.Disabled = true;
            txtAadharVaultRefSecHolder.Value = oAcct.SecondHolder.AadharVaultno;
            txtVIDsecondholder.Value = oAcct.SecondHolder.VID;
            txtAadharVaultRefThrdHolder.Value = oAcct.ThirdHolder.AadharVaultno;
            txtVIDthiredholder.Value = oAcct.ThirdHolder.VID;
            if (hdnDPMVersion.Value == "12.0")
            {
                foreach (POA oPOAEle in oAcct.POADetails)
                {

                    if (this.hdnRefNoPOA.Value != "")
                    {
                        sRefNo = int.Parse(this.hdnRefNoPOA.Value);
                    }
                    sRefNo = (sRefNo * 1) + 1;
                    this.hdnRefNoPOA.Value = sRefNo.ToString();

                    System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();

                    System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();

                    System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();

                    if (oAcct.SignatoriesLocked)
                    {
                        bool SecHldrFlag = false;
                        bool TrdHldrFlag = false;
                        cmdAddPOADetails.Disabled = true;
                        cmdAddSignatory.Disabled = true;

                        if (txtSecHolderName.Text.Trim() != "")
                            SecHldrFlag = true;

                        if (txtTrdHolderName.Text.Trim() != "")
                            TrdHldrFlag = true;

                        if (SecHldrFlag == true && TrdHldrFlag == true)
                        {
                            if (oPOAEle.HolderIndicator == 1)
                                newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";
                            else if (oPOAEle.HolderIndicator == 2)
                                newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";
                            else
                                newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' >2nd Holder</option><option value='3' selected>3rd Holder</option></select>";


                        }
                        else if (SecHldrFlag == true && TrdHldrFlag == false)
                        {
                            if (oPOAEle.HolderIndicator == 1)
                                newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected >1st Holder</option><option value='2' >2nd Holder</option></select>";
                            else
                                newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option></select>";

                        }
                        else
                        {
                            if (oPOAEle.HolderIndicator == 1)
                                newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected>1st Holder</option></select>";

                        }
                        newRow.Cells.Add(newCell0);

                        if (oPOAEle.POAType == "H")
                            newCell1.InnerHtml = "<select name='lstPoaType' disabled='true' id='lstPoaType' > <option value='0' >--Select--</option><option value='H'  selected>Individual POA</option><option value='C' >Corporate POA</option></select>";
                        else if (oPOAEle.POAType == "C")
                            newCell1.InnerHtml = "<select name='lstPoaType' disabled='true' id='lstPoaType' > <option value='0' >--Select--</option><option value='H'>Individual POA</option><option value='C' selected>Corporate POA</option></select>";
                        else
                            newCell1.InnerHtml = "<select name='lstPoaType' disabled='true' id='lstPoaType' > <option value='0' selected>--Select--</option><option value='H'>Individual POA</option><option value='C' >Corporate POA</option></select>";

                        newRow.Cells.Add(newCell1);

                        newCell2.InnerHtml = "<INPUT MaxLength='8' readOnly onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText' id='txtPoaId" + sRefNo + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAEle.POAID + "'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick(" + sRefNo + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
                        newRow.Cells.Add(newCell2);

                        if (oPOAEle.CreationDate != DateTime.MinValue)
                            newCell3.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.CreationDate.ToString("dd/MM/yyyy") + "'>";
                        else
                            newCell3.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>";

                        newRow.Cells.Add(newCell3);

                        if (oPOAEle.DeactivationDate != DateTime.MinValue)
                            newCell4.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.DeactivationDate.ToString("dd/MM/yyyy") + "' >";
                        else
                            newCell4.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >";
                        newRow.Cells.Add(newCell4);

                        newCell5.InnerHtml = "<INPUT  MaxLength='255' readOnly onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtRemarks' name = 'txtRemarks' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value='" + oPOAEle.Remarks + "' >";
                        newRow.Cells.Add(newCell5);



                        this.tblPOADetails.Rows.Add(newRow);
                        string rowId = newRow.UniqueID;
                        newRow.ID = rowId;
                        newCell6.InnerHtml = "<INPUT class='inputButton' disabled='true' id='cmdRemovePOADetails' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemovePOADetails_onClick(" + rowId + ")' type='button' value='-' name='cmdRemovePOADetails'>";
                        newRow.Cells.Add(newCell6);
                    }
                    else
                    {
                        bool SecHldrFlag = false;
                        bool TrdHldrFlag = false;

                        if (txtSecHolderName.Text.Trim() != "")
                            SecHldrFlag = true;

                        if (txtTrdHolderName.Text.Trim() != "")
                            TrdHldrFlag = true;

                        if (SecHldrFlag == true && TrdHldrFlag == true)
                        {
                            if (oPOAEle.HolderIndicator == 1)
                                newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";
                            else if (oPOAEle.HolderIndicator == 2)
                                newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";
                            else
                                newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' >2nd Holder</option><option value='3' selected>3rd Holder</option></select>";


                        }
                        else if (SecHldrFlag == true && TrdHldrFlag == false)
                        {
                            if (oPOAEle.HolderIndicator == 1)
                                newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected >1st Holder</option><option value='2' >2nd Holder</option></select>";
                            else
                                newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option></select>";

                        }
                        else
                        {
                            if (oPOAEle.HolderIndicator == 1)
                                newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected>1st Holder</option></select>";

                        }
                        newRow.Cells.Add(newCell0);

                        if (oPOAEle.POAType == "H")
                            newCell1.InnerHtml = "<select name='lstPoaType'  id='lstPoaType' > <option value='0' >--Select--</option><option value='H'  selected>Individual POA</option><option value='C' >Corporate POA</option></select>";
                        else if (oPOAEle.POAType == "C")
                            newCell1.InnerHtml = "<select name='lstPoaType'  id='lstPoaType' > <option value='0' >--Select--</option><option value='H'>Individual POA</option><option value='C' selected>Corporate POA</option></select>";
                        else
                            newCell1.InnerHtml = "<select name='lstPoaType'  id='lstPoaType' > <option value='0' selected>--Select--</option><option value='H'>Individual POA</option><option value='C' >Corporate POA</option></select>";

                        newRow.Cells.Add(newCell1);

                        newCell2.InnerHtml = "<INPUT MaxLength='8'  onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText' id='txtPoaId" + sRefNo + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAEle.POAID + "'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick(" + sRefNo + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
                        newRow.Cells.Add(newCell2);

                        if (oPOAEle.CreationDate != DateTime.MinValue)
                            newCell3.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.CreationDate.ToString("dd/MM/yyyy") + "'>";
                        else
                            newCell3.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>";

                        newRow.Cells.Add(newCell3);

                        if (oPOAEle.DeactivationDate != DateTime.MinValue)
                            newCell4.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.DeactivationDate.ToString("dd/MM/yyyy") + "' >";
                        else
                            newCell4.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >";
                        newRow.Cells.Add(newCell4);

                        newCell5.InnerHtml = "<INPUT  MaxLength='255'  onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtRemarks' name = 'txtRemarks' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value='" + oPOAEle.Remarks + "' >";
                        newRow.Cells.Add(newCell5);



                        this.tblPOADetails.Rows.Add(newRow);
                        string rowId = newRow.UniqueID;
                        newRow.ID = rowId;
                        newCell6.InnerHtml = "<INPUT class='inputButton'  id='cmdRemovePOADetails' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemovePOADetails_onClick(" + rowId + ")' type='button' value='-' name='cmdRemovePOADetails'>";
                        newRow.Cells.Add(newCell6);

                    }

                }
            }

            foreach (Signatory oSignatory in oAcct.Signatories)
            {

                if (this.hdnRefNo.Value != "")
                {
                    sSigRefNo = int.Parse(this.hdnRefNo.Value);
                }
                sSigRefNo = (sSigRefNo * 1) + 1;
                this.hdnRefNo.Value = sSigRefNo.ToString();

                System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();
                System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();


                if (oAcct.SignatoriesLocked)
                {

                    ///newCell2.Disabled = true ;
                    ///newCell1.Disabled = true ;					
                    ///newCell3.Disabled = true ;
                    if (hdnDPMVersion.Value == "12.0")
                    {
                        newCell0.InnerHtml = "<INPUT enabled='false' readOnly id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + (oSignatory.SignatoryId != -1 ? oSignatory.SignatoryId.ToString() : "") + "' >";
                        //newCell0.InnerHtml += "&nbsp; <INPUT class='inputButton' id='cmdSignatoryHelpList' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick()' type='button' value='S' name='cmdSignatoryHelpList'>";
                    }
                    else
                        newCell0.InnerHtml = "<INPUT enabled='false' readOnly id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference.Replace(",", ";") + "' >";
                    newRow.Cells.Add(newCell0);
                    newCell1.InnerHtml = "<INPUT  id='txtSignatoryName' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.Name.Replace(",", ";") + "'>";
                    newRow.Cells.Add(newCell1);
                    string strIndicator = "";

                    switch (oSignatory.Indicator)
                    {
                        case 1:
                            strIndicator = "1st Holder";
                            break;
                        case 2:
                            strIndicator = "2nd Holder";
                            break;
                        case 3:
                            strIndicator = "3rd Holder";
                            break;
                        case 11:
                            strIndicator = "1st Holder Authorised signaroty";
                            break;
                        case 12:
                            strIndicator = "2nd Holder Authorised signaroty ";
                            break;
                        case 13:
                            strIndicator = "3rd Holder Authorised signaroty";
                            break;
                    }
                    this.tblSignatories.Rows.Add(newRow);
                    string rowId = newRow.UniqueID;
                    newRow.ID = rowId;
                    newCell2.InnerHtml = "<INPUT enabled='false' readOnly class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' name='txtCategoryText' value = '" + strIndicator + "'>"
                        + "<INPUT  enabled='false'  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '" + oSignatory.Indicator + "' >";

                    newRow.Cells.Add(newCell2);

                    newCell4.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSigReference'  class='inputText'  name= 'txtSigReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference.Replace(",", ";") + "' >";
                    newRow.Cells.Add(newCell4);

                    newCell3.InnerHtml = "<INPUT  disabled ='true'  readOnly class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' type='button' value='-' name='cmdRemoveSignatory'>";
                    newRow.Cells.Add(newCell3);

                }
                else
                {
                    if (hdnDPMVersion.Value == "12.0")
                    {
                        newCell0.InnerHtml = "<INPUT MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' id='txtReference" + sSigRefNo + "'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + (oSignatory.SignatoryId != -1 ? oSignatory.SignatoryId.ToString() : "") + "' >";
                        newCell0.InnerHtml += "&nbsp; <INPUT class='inputButton' id='cmdSignatoryHelpList" + sSigRefNo + "' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick(" + sSigRefNo + ")' type='button' value='S' name='cmdSignatoryHelpList'>";
                    }
                    else
                        newCell0.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference.Replace(",", ";") + "' >";
                    newRow.Cells.Add(newCell0);

                    newCell1.InnerHtml = "<INPUT MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryName" + sSigRefNo + "' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.Name.Replace(",", ";") + "'>";
                    newRow.Cells.Add(newCell1);
                    string strIndicator = "";

                    switch (oSignatory.Indicator)
                    {
                        case 1:
                            strIndicator = "1st Holder";
                            break;
                        case 2:
                            strIndicator = "2nd Holder";
                            break;
                        case 3:
                            strIndicator = "3rd Holder";
                            break;
                        case 11:
                            strIndicator = "1st Holder Authorised signaroty";
                            break;
                        case 12:
                            strIndicator = "2nd Holder Authorised signaroty ";
                            break;
                        case 13:
                            strIndicator = "3rd Holder Authorised signaroty";
                            break;
                    }
                    this.tblSignatories.Rows.Add(newRow);
                    string rowId = newRow.UniqueID;
                    newRow.ID = rowId;
                    newCell2.InnerHtml = "<INPUT class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '" + strIndicator + "'>"
                        + "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '" + oSignatory.Indicator + "' >";
                    newRow.Cells.Add(newCell2);

                    newCell4.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSigReference'  class='inputText'  name= 'txtSigReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference.Replace(",", ";") + "' >";
                    newRow.Cells.Add(newCell4);

                    newCell3.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick("
                        + rowId
                        + ")' type='button' value='-' name='cmdRemoveSignatory'>";
                    newRow.Cells.Add(newCell3);




                }

            }


            //kajal
            if (oAcct.AccntType == 16)
            {
                foreach (eDPBOS.NSDL.Components.Coparcener oCoparcenerEle in oAcct.CopercenerDetails)
                {

                    if (this.hdnCorpRefNo.Value != "")
                    {
                        sRefNo = int.Parse(this.hdnCorpRefNo.Value);
                    }
                    sRefNo = (sRefNo * 1) + 1;
                    this.hdnCorpRefNo.Value = sRefNo.ToString();

                    System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();

                    System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();

                    System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();

                    if (oAcct.SignatoriesLocked)
                    {
                        cmdAddCoparcener.Disabled = true;

                        newCell0.InnerHtml = "<input  MaxLength='45' readOnly onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  onblur='ValidateCoparecenerName(this)' class = 'inputText' id='txtCoparcenerName' name = 'txtCoparcenerName' style='WIDTH: 250px; HEIGHT: 20px' type='text' size='19' value = '" + oCoparcenerEle.CoparcenerName + "'>";
                        newRow.Cells.Add(newCell0);

                        if (oCoparcenerEle.Gender == 1)
                            newCell1.InnerHtml = "<select name='lstGender' disabled='true' id='lstGender'><option value='1' selected >Male</option><option value='2' >Female</option></select>";
                        else if (oCoparcenerEle.Gender == 2)
                            newCell1.InnerHtml = "<select name='lstGender' disabled='true' id='lstGender'><option value='1' >Male</option><option value='2' selected>Female</option></select>";
                        newRow.Cells.Add(newCell1);

                        if (oCoparcenerEle.DOB != DateTime.MinValue)
                            newCell2.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' onblur='CheckInputDate(this)'  class = 'inputText' id='txtDOB' name = 'txtDOB' style='WIDTH: 100px; HEIGHT: 20px' type='text' size='15' value = '" + oCoparcenerEle.DOB.ToString("dd/MM/yyyy") + "'>";
                        else
                            newCell2.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' onblur='CheckInputDate(this)'  class = 'inputText' id='txtDOB' name = 'txtDOB' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='15' value = 'dd/mm/yyyy'>";
                        newRow.Cells.Add(newCell2);

                        newCell3.InnerHtml = "<input  MaxLength='45' readOnly onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  onblur='ValidateCoparecenerName(this)' class = 'inputText' id='txtRelationWithKarta' name = 'txtRelationWithKarta' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='25' value = '" + oCoparcenerEle.RelationWithKarta + "'>";
                        newRow.Cells.Add(newCell3);

                        if (oCoparcenerEle.CoparorMember == 1)
                            newCell4.InnerHtml = "<select name='lsCoparorMember' disabled='true' id='lsCoparorMember' style='WIDTH: 100px; HEIGHT: 20px'><option value='1' selected >Coparcener</option><option value='2' >Member</option></select>";
                        else if (oCoparcenerEle.CoparorMember == 2)
                            newCell4.InnerHtml = "<select name='lsCoparorMember' disabled='true' id='lsCoparorMember' style='WIDTH: 100px; HEIGHT: 20px'><option value='1' >Coparcener</option><option value='2' selected>Member</option></select>";
                        newRow.Cells.Add(newCell4);

                        this.tblCoparcener.Rows.Add(newRow);
                        string rowId = newRow.UniqueID;
                        newRow.ID = rowId;
                        newCell5.InnerHtml = "<INPUT class='inputButton' disabled='true' id='cmdRemoveCoparcener' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveCoparcener_onClick(" + rowId + ")' type='button' value='-' name='cmdRemoveCoparcener'>";
                        newRow.Cells.Add(newCell5);
                    }
                    else
                    {
                        newCell0.InnerHtml = "<input  MaxLength='45'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  onblur='ValidateCoparecenerName(this)' class = 'inputText' id='txtCoparcenerName' name = 'txtCoparcenerName' style='WIDTH: 250px; HEIGHT: 20px' type='text' size='19' value = '" + oCoparcenerEle.CoparcenerName + "'>";
                        newRow.Cells.Add(newCell0);

                        if (oCoparcenerEle.Gender == 1)
                            newCell1.InnerHtml = "<select name='lstGender' id='lstGender'><option value='1' selected >Male</option><option value='2' >Female</option></select>";
                        else if (oCoparcenerEle.Gender == 2)
                            newCell1.InnerHtml = "<select name='lstGender' id='lstGender'><option value='1' >Male</option><option value='2' selected>Female</option></select>";
                        newRow.Cells.Add(newCell1);

                        if (oCoparcenerEle.DOB != DateTime.MinValue)
                            newCell2.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' onblur='CheckInputDate(this)'  class = 'inputText' id='txtDOB' name = 'txtDOB' style='WIDTH: 100px; HEIGHT: 20px' type='text' size='15' value = '" + oCoparcenerEle.DOB.ToString("dd/MM/yyyy") + "'>";
                        else
                            newCell2.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' onblur='CheckInputDate(this)'  class = 'inputText' id='txtDOB' name = 'txtDOB' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='15' value = 'dd/mm/yyyy'>";
                        newRow.Cells.Add(newCell2);

                        newCell3.InnerHtml = "<input  MaxLength='45'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  onblur='ValidateCoparecenerName(this)' class = 'inputText' id='txtRelationWithKarta' name = 'txtRelationWithKarta' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='25' value = '" + oCoparcenerEle.RelationWithKarta + "'>";
                        newRow.Cells.Add(newCell3);

                        if (oCoparcenerEle.CoparorMember == 1)
                            newCell4.InnerHtml = "<select name='lsCoparorMember' id='lsCoparorMember' style='WIDTH: 100px; HEIGHT: 20px'><option value='1' selected >Coparcener</option><option value='2' >Member</option></select>";
                        else if (oCoparcenerEle.CoparorMember == 2)
                            newCell4.InnerHtml = "<select name='lsCoparorMember' id='lsCoparorMember' style='WIDTH: 100px; HEIGHT: 20px'><option value='1' >Coparcener</option><option value='2' selected>Member</option></select>";
                        newRow.Cells.Add(newCell4);

                        this.tblCoparcener.Rows.Add(newRow);
                        string rowId = newRow.UniqueID;
                        newRow.ID = rowId;
                        newCell5.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveCoparcener' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveCoparcener_onClick(" + rowId + ")' type='button' value='-' name='cmdRemoveCoparcener'>";
                        newRow.Cells.Add(newCell5);
                    }

                }
            }
            //end

            // we are hinding these text boxes this code is for avoiding any javascript validations
            txtContactPerson.Text = "";
            txtCAddress1.Text = "";
            txtCAddress2.Text = "";
            txtCAddress3.Text = "";
            txtCAddress4.Text = "";
            txtCPIN.Text = "";
            txtCPhone.Text = "";
            Trace.Warn("Fill from Function End");
        }


        /// <summary>
        /// This function throws xml string for Acct type and subtype in browser
        /// </summary>
        private void outXmlForBeneficiaryAcctTypes()
        {
            //General Details : Render xml for Account Type 			
            AccountManager oAM = new AccountManager();
            oAM.dataConnection = this.oNSDLCon;
            string script = "";
            script += "<xml id='XMLAccntTypesDetails'>";
            script += oAM.GetBeneficiaryAccountTypesDetailsXML("00");
            script += "</xml>";
            this.RegisterClientScriptBlock("xml", script);
        }
        /// <summary>
        /// This function binds list controls on the form with values from database masters
        /// </summary>
        private bool pageBind()
        {
            //General Details : Render xml for Account Type 			
            System.Web.UI.WebControls.ListItem lstItem = new ListItem();
            System.Web.UI.WebControls.ListItem lstBnkItem = new ListItem();
            System.Web.UI.WebControls.ListItem lstsecBnkItem = new ListItem();
            System.Web.UI.WebControls.ListItem lstthirdBnkItem = new ListItem();

            AccountManager oAM = new AccountManager();
            oAM.dataConnectionNSDL = this.oNSDLCon;
            oAM.dataConnection = this.oSYSCon;
            //General Details : Occupation						   
            this.lstOccupation.Items.Clear();
            NameValueCollection oOccupations = new NameValueCollection();
            oOccupations = oAM.GetOccupations();
            for (int i = oOccupations.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oOccupation = new ListItem();
                oOccupation.Text = oOccupations.GetKey(i);
                oOccupation.Value = oOccupations.GetValues(i)[0];
                if (oOccupation.Value != "0")
                    this.lstOccupation.Items.Add(oOccupation);
            }

            // Financial Details ->   Account Type,Other Details     ->   Account Type
            this.lstBnkAccntType.Items.Clear();


            //ADDED BY RAGHUNATH: TO GET Financial Status Details :
            this.lstFinancialStatus.Items.Clear();


            eDPBOS.NSDL.IndAccount indAct = new IndAccount();
            indAct.DPMVersion = hdnDPMVersion.Value;
            indAct.dataConnectionNSDL = this.oNSDLCon;
            DataSet ds = new DataSet();
            ds = indAct.GetFinancialStatusValues();
            if (ds.Tables[0].Rows.Count != 0)
            {
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                {
                    lstFinancialStatus.Items.Add(ds.Tables[0].Rows[i][1].ToString());

                }
            }
            //Added by Chandni on 4-11-2016 for Second Holder Financial Status
            this.lstFinancialStatusSecondHolder.Items.Clear();
            eDPBOS.NSDL.IndAccount indSecHolderAct = new IndAccount();
            indSecHolderAct.DPMVersion = hdnDPMVersion.Value;
            indSecHolderAct.dataConnectionNSDL = this.oNSDLCon;
            DataSet dsSecHol = new DataSet();
            dsSecHol = indSecHolderAct.GetFinancialStatusValues();
            if (dsSecHol.Tables[0].Rows.Count != 0)
            {
                for (int i = 0; i < dsSecHol.Tables[0].Rows.Count; i++)
                {
                    lstFinancialStatusSecondHolder.Items.Add(ds.Tables[0].Rows[i][1].ToString());
                }
            }
            //End
            //Added by Chandani on 4-11-2016 for Third Holder Financial Status
            this.lstFinancialStatusThirdHolder.Items.Clear();
            eDPBOS.NSDL.IndAccount indThrHolAct = new IndAccount();
            indThrHolAct.DPMVersion = hdnDPMVersion.Value;
            indThrHolAct.dataConnectionNSDL = this.oNSDLCon;
            DataSet dsThrHol = new DataSet();
            dsThrHol = indThrHolAct.GetFinancialStatusValues();
            if (dsThrHol.Tables[0].Rows.Count != 0)
            {
                for (int i = 0; i < dsThrHol.Tables[0].Rows.Count; i++)
                {

                    lstFinancialStatusThirdHolder.Items.Add(ds.Tables[0].Rows[i][1].ToString());
                }
            }
            //End
            //this.lstCBankAccntType.Items.Clear();  
            NameValueCollection oBankAccntTypes = new NameValueCollection();
            oBankAccntTypes = oAM.GetBankAccntTypes();
            for (int i = oBankAccntTypes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oAccountType = new ListItem();
                oAccountType.Text = oBankAccntTypes.GetKey(i);
                oAccountType.Value = oBankAccntTypes.GetValues(i)[0];
                this.lstBnkAccntType.Items.Add(oAccountType);
                //this.lstCBankAccntType.Items.Add(oAccountType);  
            }
            //Added by Chandani For First Nominee Account Type

            NameValueCollection oBankAccnt = new NameValueCollection();
            oBankAccnt = oAM.GetBankAccntTypes();
            for (int i = oBankAccnt.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oAccountType = new ListItem();
                oAccountType.Text = oBankAccnt.GetKey(i);
                oAccountType.Value = oBankAccnt.GetValues(i)[0];
                this.ddlFirstNomineeBankAcctType.Items.Add(oAccountType);
            }
            // For Second Nominee Account Type
            NameValueCollection oSecondBankAccnt = new NameValueCollection();
            oSecondBankAccnt = oAM.GetBankAccntTypes();
            for (int i = oSecondBankAccnt.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oAccountType = new ListItem();
                oAccountType.Text = oSecondBankAccnt.GetKey(i);
                oAccountType.Value = oSecondBankAccnt.GetValues(i)[0];

                this.ddlSecondNomineeBankAcctType.Items.Add(oAccountType);


            }
            // For Third Nominee Account Type
            NameValueCollection oThirdBankAccnt = new NameValueCollection();
            oThirdBankAccnt = oAM.GetBankAccntTypes();
            for (int i = oThirdBankAccnt.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oAccountType = new ListItem();
                oAccountType.Text = oThirdBankAccnt.GetKey(i);
                oAccountType.Value = oThirdBankAccnt.GetValues(i)[0];

                this.ddlThirdNomineeBankAcctType.Items.Add(oAccountType);

            }

            // Signatories       ->   Category 
            // Other Details     ->   Statement Frequency
            this.lstStatementFrequency.Items.Clear();
            NameValueCollection oFrequencies = new NameValueCollection();
            oFrequencies = oAM.GetFrequencies();
            for (int i = oFrequencies.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oFrequency = new ListItem();
                oFrequency.Text = oFrequencies.GetKey(i);
                oFrequency.Value = oFrequencies.GetValues(i)[0];
                this.lstStatementFrequency.Items.Add(oFrequency);
            }
            //Bind Holder/Nominee Details 		
            lstRelation.Items.Clear();
            oDVRelations = oAM.GetNomineeGuardianRelations();
            this.lstRelation.DataSource = oDVRelations;
            this.lstRelation.DataBind();

            oDVMobileEmailRelation = oAM.GetMobileEmailRelationShipMaster();

            ddlFirstHolderEmailRelation.Items.Clear();
            ddlFirstHolderEmailRelation.DataSource = oDVMobileEmailRelation;
            ddlFirstHolderEmailRelation.DataTextField = "RELATIVE_DESCRIPTION";
            ddlFirstHolderEmailRelation.DataValueField = "RELATIVE_CODE";
            this.ddlFirstHolderEmailRelation.DataBind();

            ddlFirstHolderMobileRelation.Items.Clear();
            ddlFirstHolderMobileRelation.DataSource = oDVMobileEmailRelation;
            ddlFirstHolderMobileRelation.DataTextField = "RELATIVE_DESCRIPTION";
            ddlFirstHolderMobileRelation.DataValueField = "RELATIVE_CODE";
            this.ddlFirstHolderMobileRelation.DataBind();

            ddlSecondHolderEmailRelation.Items.Clear();
            ddlSecondHolderEmailRelation.DataSource = oDVMobileEmailRelation;
            ddlSecondHolderEmailRelation.DataTextField = "RELATIVE_DESCRIPTION";
            ddlSecondHolderEmailRelation.DataValueField = "RELATIVE_CODE";
            this.ddlSecondHolderEmailRelation.DataBind();

            ddlSecondHolderMobileRelation.Items.Clear();
            ddlSecondHolderMobileRelation.DataSource = oDVMobileEmailRelation;
            ddlSecondHolderMobileRelation.DataTextField = "RELATIVE_DESCRIPTION";
            ddlSecondHolderMobileRelation.DataValueField = "RELATIVE_CODE";
            this.ddlSecondHolderMobileRelation.DataBind();

            ddlThirdHolderEmailRelation.Items.Clear();
            ddlThirdHolderEmailRelation.DataSource = oDVMobileEmailRelation;
            ddlThirdHolderEmailRelation.DataTextField = "RELATIVE_DESCRIPTION";
            ddlThirdHolderEmailRelation.DataValueField = "RELATIVE_CODE";
            this.ddlThirdHolderEmailRelation.DataBind();

            ddlThirdHolderMobileRelation.Items.Clear();
            ddlThirdHolderMobileRelation.DataSource = oDVMobileEmailRelation;
            ddlThirdHolderMobileRelation.DataTextField = "RELATIVE_DESCRIPTION";
            ddlThirdHolderMobileRelation.DataValueField = "RELATIVE_CODE";
            this.ddlThirdHolderMobileRelation.DataBind();

            // Second Nominee RelationShip
            ddlSecondNomineeRelationshipCode.Items.Clear();
            secoDVRelations = oAM.GetNomineeGuardianRelations();
            this.ddlSecondNomineeRelationshipCode.DataSource = secoDVRelations;
            this.ddlSecondNomineeRelationshipCode.DataBind();

            // Third Nominee RelationShip
            ddlThirdNomineeRelationshipCode.Items.Clear();
            thirdoDVRelations = oAM.GetNomineeGuardianRelations();
            this.ddlThirdNomineeRelationshipCode.DataSource = thirdoDVRelations;
            this.ddlThirdNomineeRelationshipCode.DataBind();



            //Bind State Master For SBI CAP

            #region AAdhar Non update reason

            oDVGReasonNonUpdate = oAM.GetAadharNonUpdateReasonCode();
            ddlFrstHldrReasonofAdhrNonupdate.Items.Clear();
            ddlFrstHldrReasonofAdhrNonupdate.DataSource = oDVGReasonNonUpdate;
            ddlFrstHldrReasonofAdhrNonupdate.DataTextField = "DESCRIPTION";
            ddlFrstHldrReasonofAdhrNonupdate.DataValueField = "REASON_CODE";
            this.ddlFrstHldrReasonofAdhrNonupdate.DataBind();

            oDVGReasonNonUpdate = oAM.GetAadharNonUpdateReasonCode();
            ddlSecHldrReasonofAdhrNonupdate.Items.Clear();
            ddlSecHldrReasonofAdhrNonupdate.DataSource = oDVGReasonNonUpdate;
            ddlSecHldrReasonofAdhrNonupdate.DataTextField = "DESCRIPTION";
            ddlSecHldrReasonofAdhrNonupdate.DataValueField = "REASON_CODE";
            this.ddlSecHldrReasonofAdhrNonupdate.DataBind();

            oDVGReasonNonUpdate = oAM.GetAadharNonUpdateReasonCode();
            ddlthrdHldrReasonofAdhrNonupdate.Items.Clear();
            ddlthrdHldrReasonofAdhrNonupdate.DataSource = oDVGReasonNonUpdate;
            ddlthrdHldrReasonofAdhrNonupdate.DataTextField = "DESCRIPTION";
            ddlthrdHldrReasonofAdhrNonupdate.DataValueField = "REASON_CODE";
            this.ddlthrdHldrReasonofAdhrNonupdate.DataBind();

            #endregion


            #region SBI CAP Dropdowl list Bind
            dpmState = oAM.GetDPMStateMaster();
            ddlLState.Items.Clear();
            ddlLState.DataSource = dpmState;
            ddlLState.DataTextField = "STATE_NAME";
            ddlLState.DataValueField = "STATE_CODE";
            this.ddlLState.DataBind();

            ddlCState.Items.Clear();
            ddlCState.DataSource = dpmState;
            ddlCState.DataTextField = "STATE_NAME";
            ddlCState.DataValueField = "STATE_CODE";
            this.ddlCState.DataBind();

            oDVState = oAM.GetStateMaster();

            ddlBnkAddress4.Items.Clear();
            ddlBnkAddress4.DataSource = oDVState;
            ddlBnkAddress4.DataTextField = "STATE_NAME";
            ddlBnkAddress4.DataValueField = "STATE_VALUE";
            this.ddlBnkAddress4.DataBind();

            ddlFAddress4.Items.Clear();
            ddlFAddress4.DataSource = oDVState;
            ddlFAddress4.DataTextField = "STATE_NAME";
            ddlFAddress4.DataValueField = "STATE_VALUE";
            this.ddlFAddress4.DataBind();

            ddlCAddress4.Items.Clear();
            ddlCAddress4.DataSource = oDVState;
            ddlCAddress4.DataTextField = "STATE_NAME";
            ddlCAddress4.DataValueField = "STATE_VALUE";
            this.ddlCAddress4.DataBind();

            ddlLAddress4.Items.Clear();
            ddlLAddress4.DataSource = oDVState;
            ddlLAddress4.DataTextField = "STATE_NAME";
            ddlLAddress4.DataValueField = "STATE_VALUE";
            this.ddlLAddress4.DataBind();

            ddlMinorNomGrdAdd4.Items.Clear();
            ddlMinorNomGrdAdd4.DataSource = oDVState;
            ddlMinorNomGrdAdd4.DataTextField = "STATE_NAME";
            ddlMinorNomGrdAdd4.DataValueField = "STATE_VALUE";
            this.ddlMinorNomGrdAdd4.DataBind();

            ddlMinorHldrNomAdd4.Items.Clear();
            ddlMinorHldrNomAdd4.DataSource = oDVState;
            ddlMinorHldrNomAdd4.DataTextField = "STATE_NAME";
            ddlMinorHldrNomAdd4.DataValueField = "STATE_VALUE";
            this.ddlMinorHldrNomAdd4.DataBind();

            ddlNGAddress4.Items.Clear();
            ddlNGAddress4.DataSource = oDVState;
            ddlNGAddress4.DataTextField = "STATE_NAME";
            ddlNGAddress4.DataValueField = "STATE_VALUE";
            this.ddlNGAddress4.DataBind();

            ddlSecCity.Items.Clear();
            ddlSecCity.DataSource = oDVState;
            ddlSecCity.DataTextField = "STATE_NAME";
            ddlSecCity.DataValueField = "STATE_VALUE";
            this.ddlSecCity.DataBind();

            ddlThrdCity.Items.Clear();
            ddlThrdCity.DataSource = oDVState;
            ddlThrdCity.DataTextField = "STATE_NAME";
            ddlThrdCity.DataValueField = "STATE_VALUE";
            this.ddlThrdCity.DataBind();

            oDVGSTState = oAM.GetGSTStateMaster();

            ddlFState.Items.Clear();
            ddlFState.DataSource = oDVGSTState;
            ddlFState.DataTextField = "STATE_NAME";
            ddlFState.DataValueField = "STATE_CODE";
            this.ddlFState.DataBind();
            #endregion

            #region PMLA Country Dropdown list Bind
            oDVCountry = oAM.GetCountryMaster();


            ddlLCountry.DataSource = oDVCountry;
            ddlLCountry.DataTextField = "COUNTRY_NAME";
            ddlLCountry.DataValueField = "COUNTRY_CODE";
            ddlLCountry.DataBind();

            ddlFCountry.DataSource = oDVCountry;
            ddlFCountry.DataTextField = "COUNTRY_NAME";
            ddlFCountry.DataValueField = "COUNTRY_CODE";
            ddlFCountry.DataBind();

            //ddlMinorHldrNomCountry.DataSource=oDVCountry;
            //ddlMinorHldrNomCountry.DataTextField= "COUNTRY_NAME";
            //ddlMinorHldrNomCountry.DataValueField="COUNTRY_CODE";
            //ddlMinorHldrNomCountry.DataBind();

            ddlMinorNomGrdCountry.DataSource = oDVCountry;
            ddlMinorNomGrdCountry.DataTextField = "COUNTRY_NAME";
            ddlMinorNomGrdCountry.DataValueField = "COUNTRY_CODE";
            ddlMinorNomGrdCountry.DataBind();

            //ddlNGCountry.DataSource=oDVCountry;
            //ddlNGCountry.DataTextField= "COUNTRY_NAME";
            //ddlNGCountry.DataValueField="COUNTRY_CODE";
            //ddlNGCountry.DataBind();

            ddlSecCountry.DataSource = oDVCountry;
            ddlSecCountry.DataTextField = "COUNTRY_NAME";
            ddlSecCountry.DataValueField = "COUNTRY_CODE";
            ddlSecCountry.DataBind();

            ddlThrdCountry.DataSource = oDVCountry;
            ddlThrdCountry.DataTextField = "COUNTRY_NAME";
            ddlThrdCountry.DataValueField = "COUNTRY_CODE";
            ddlThrdCountry.DataBind();
            #endregion

            //other details : charges bank 		
            this.lstCBankAccntType.Items.Clear();
            NameValueCollection oCBankAccntTypes = new NameValueCollection();
            BOMaster Bomaster = new BOMaster();
            Bomaster.DataConnection = this.oSYSCon;


            lstItem.Text = "";
            lstItem.Value = "-1";
            lstCBankAccntType.Items.Add(lstItem);

            oCBankAccntTypes = Bomaster.GetChargeBankAccntTypes();
            for (int i = oCBankAccntTypes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oAccountType = new ListItem();
                oAccountType.Text = oCBankAccntTypes.GetKey(i);
                oAccountType.Value = oCBankAccntTypes.GetValues(i)[0];
                this.lstCBankAccntType.Items.Add(oAccountType);
            }
            // bind document check list 
            oDVRequiredDocuments = oAM.GetRequiredDocuments("00");
            this.ChklstDocumentRecieved.DataSource = oDVRequiredDocuments;
            this.ChklstDocumentRecieved.DataBind();

            string sEmailSupport = "";
            eDPBOS.NSDL.NSDLBOMaster oBOmst = new NSDLBOMaster();
            oBOmst.dataConnection = this.oNSDLCon;

            /*bel;ow line commented to display email details to all client
			 * sEmailSupport=oBOmst.GetValueForKey("EMAIL_SUPPORT");
			 */
            sEmailSupport = "Y";
            if (sEmailSupport == "Y")
            {
                this.lstGroup.Items.Clear();
                DataSet dsGroups = new DataSet();
                oAM.dataConnectionNSDL = this.oNSDLCon;
                dsGroups = oAM.GetGroupDtls();
                if (dsGroups != null)
                {
                    if (dsGroups.Tables[0].Rows.Count != 0)
                    {
                        for (int i = 0; i < dsGroups.Tables[0].Rows.Count; i++)
                        {
                            lstGroup.Items.Add(dsGroups.Tables[0].Rows[i][1].ToString());
                        }
                    }
                }
                else
                {
                    if (oAM.GetLastError().ToString() != "")
                    {
                        this.lblMsgForm.Text = "[Error getting Group Details :] " + oAM.GetLastError();
                        string sScriptHtml = "<script> alert('" + this.lblMsgForm.Text + "')</script>";
                        return false;
                    }
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Error getting Group Details : " + oAM.GetLastError());
                }
            }
            return true;
        }
        /// <summary>
        /// server side validation 
        /// </summary>
        /// <returns>boolean value ,which indicates the
        /// validity of the input form 
        /// </returns>

        private bool validateEntryForm()
        {
            string sAcctId = this.hdnSelectedItem.Value.Trim();

            // Server side validations for the inputs
            string sErrMsg = "";
            AccountManager oAmngr = new AccountManager();
            oAmngr.dataConnectionNSDL = this.oNSDLCon;
            oAmngr.dataConnection = this.oSYSCon;



            // Introducer ,client id exists in bo_client_master 
            if (this.txtIntroducerRefID.Text.Trim() != "")
            {
                bool isclient = false;
                isclient = oAmngr.IsClient(this.txtIntroducerRefID.Text);
                if (!isclient)
                {
                    sErrMsg = "General : Client reference " + this.txtIntroducerRefID.Text.Trim() + " not found ";
                    populateErrorTable(sErrMsg);
                }
            }
            //Group
            if (this.txtGroupID.Value.Trim() != "")
            {

                bool isGroup = oAmngr.IsValidGroup(Int32.Parse(this.txtGroupID.Value));
                if (!isGroup)
                {
                    sErrMsg = "General : Group  " + this.txtGroupID.Value + " not found ";
                    populateErrorTable(sErrMsg);
                }
            }

            if (this.txtARN.Text.Trim() != "")
            {
                eDPBOS.NSDL.NSDLBOMaster oBoMst = new NSDLBOMaster();
                oBoMst.dataConnection = this.oNSDLCon;
                bool isValid = true;
                if (hdnCommand.Value == "MODIFY")
                {
                    isValid = oBoMst.ValidateAppFormNoForModify(this.txtARN.Text, this.hdnSelectedItem.Value);
                }
                else
                {
                    isValid = oBoMst.ValidateAppFormNo(this.txtARN.Text);
                }
                if (!isValid)
                {
                    sErrMsg = "General : App Form No.  " + this.txtARN.Text + " already exists ";
                    populateErrorTable(sErrMsg);
                }
            }

            // Validate if requested BSDA client has already one more BSDA account in same DP
            if (this.chkBSDA.Checked && this.txtITPANo.Text != "")
            {
                bool IsBSDAAccountExists = oAmngr.IsBSDAAccountExists(this.txtITPANo.Text, sAcctId);
                if (IsBSDAAccountExists)
                {
                    sErrMsg = "General : BSDA account for PAN [" + this.txtITPANo.Text + "] already exists, so BSDA facility is not applicable for it.";
                    populateErrorTable(sErrMsg);
                }
            }

            // Validate if requested BSDA client has already one more BSDA account in same DP
            if (this.chkBSDA.Checked && this.txtITPANo.Text != "")
            {
                bool IsFirstHolderPANExists = oAmngr.IsFirstHolderPANExists(this.txtITPANo.Text, sAcctId);
                if (IsFirstHolderPANExists)
                {
                    sErrMsg = "General : Account for PAN [" + this.txtITPANo.Text + "] already exists, so BSDA facility is not applicable for it.";
                    populateErrorTable(sErrMsg);
                }
            }

            // Branch Code 			
            if (!oAmngr.IsValidBranch(txtBranchCode.Text.Trim()))
            {
                sErrMsg = "General : Branch " + txtBranchCode.Text + " not found ";
                populateErrorTable(sErrMsg);
            }
            //Scheme Validate
            if (this.txtBillScheme.Text.Trim() != "")
            {

                bool isScheme = oAmngr.IsValidScheme(this.txtBillScheme.Text);
                if (!isScheme)
                {
                    sErrMsg = "Other Details : Invalid Scheme " + this.txtBillScheme.Text;
                    populateErrorTable(sErrMsg);
                }
            }


            // validate Charge Bank Account No. 
            //28-08
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            oBOmaster.dataConnection = this.oNSDLCon;
            string sValidateOTHBankCode = "";
            string strMode = "";
            string strRecFrom = "";
            sValidateOTHBankCode = oBOmaster.getKeyValue("ValidateOTHBankAcct");

            if (this.hdnInwardMandetory.Value == "Y")
            {
                if (hdnCommand.Value == "MODIFY")
                {
                    strMode = "MODIFY";
                    strRecFrom = hdnClientId.Value;
                }
                else
                {
                    strMode = "";
                    strRecFrom = this.txtName.Text.Trim();
                }
                if (oBOmaster.IsDocumentInwarded(txtARN.Text.Trim(), this.hdnDocTypeCode.Value, strMode))
                {
                    //bool isInward = oBOmaster.ValidateDocumentInward(txtARN.Text.Trim(),this.hdnDocTypeCode.Value,txtBranchCode.Text.Trim(),strMode);
                    if (oBOmaster.ValidateDocumentInward(txtARN.Text.Trim(), this.hdnDocTypeCode.Value, txtBranchCode.Text.Trim(), strMode))
                    {
                        bool isInward = oBOmaster.ValidateInwardRecFrom(txtARN.Text.Trim(), this.hdnDocTypeCode.Value, strRecFrom, strMode);
                        if (!isInward)
                        {
                            if (strMode == "")
                            {
                                sErrMsg = "General : Entered Inward Id is not allocated for specified Name.";
                                populateErrorTable(sErrMsg);
                            }
                            else
                            {
                                sErrMsg = "General : Entered Inward Id is not allocated for specified Client Id.";
                                populateErrorTable(sErrMsg);
                            }
                        }
                    }
                    else
                    {
                        sErrMsg = "General : Invalid Inward Id.Entered Inward Id is not allocated for specified branch.";
                        populateErrorTable(sErrMsg);
                    }
                }
                else
                {
                    sErrMsg = "General : Invalid Inward Id.";
                    populateErrorTable(sErrMsg);
                }
            }

            //end
            /*
			if(sValidateOTHBankCode.Trim().ToUpper() == "Y")
			{
				if(this.chkWarnings.Checked == false)
				{	 
					if(this.txtCBankAcctNumber.Text.Trim() != "" )
					{
						bool isAccNoValid = oAmngr.IsvalidBankAccNo(this.txtCBankAcctNumber.Text.Trim(),this.lstCBankAccntType.Items[this.lstCBankAccntType.SelectedIndex].Value.ToString(),this.txtCBankCode.Text.ToString(),this.hdnSelectedItem.Value);
						if(!isAccNoValid)
						{
							sErrMsg = "Other Details : Invalid Bank Account No., is already used for other Client. " ;
							populateErrorTable(sErrMsg);
							this.chkWarnings.Style["display"] = "inline";
							this.lblWarnigs.Style["display"] = "inline";
						}
					}
				}
			}
			*/

            // Added by jigar on 28-03
            // Reason : to make PAN Number compulsory.
            //start
            string sAddPrefFlaf = "";

            sAddPrefFlaf = this.lstAddressPref.Items[this.lstAddressPref.SelectedIndex].Value.ToString();

            /*if((txtContactPerson.Text.Trim().Length == 0 ||  txtCAddress1.Text.Trim().Length == 0 || txtCAddress4.Text.Trim().Length == 0 || txtCPIN.Text.Trim().Length == 0 ) && sAddPrefFlaf == "N" )
			{
				if(txtContactPerson.Text.Trim().Length == 0 )
				{
					sErrMsg = "Correspondence Address : Contact Person Name Missing.";
					populateErrorTable(sErrMsg);
				}
				if(txtCAddress1.Text.Trim().Length == 0 )
				{
					sErrMsg = "Correspondence Address : Address/Bldg Missing.";
					populateErrorTable(sErrMsg);
				}
				if(txtCAddress4.Text.Trim().Length == 0 )
				{
					sErrMsg = "Correspondence Address : City Missing.";
					populateErrorTable(sErrMsg);
				}
				if(txtCPIN.Text.Trim().Length == 0 )
				{
					sErrMsg = "Correspondence Address : PIN Missing.";
					populateErrorTable(sErrMsg);
				}
				
				
			}*/

            if (this.chkSecondHolderPanNo.Checked == false && this.txtSecPAN.Text.Trim().Length > 0 && this.txtSecHolderName.Text.Trim().Length == 0)
            {
                this.txtSecPAN.Text = "";
            }
            if (this.chkThirdHolderPanNo.Checked == false && this.txtTrdPAN.Text.Trim().Length > 0 && this.txtTrdHolderName.Text.Trim().Length == 0)
            {
                this.txtTrdPAN.Text = "";
            }


            if ((this.chkSecondHolderPanNo.Checked == true && this.txtSecHolderName.Text.Trim().Length == 0)
                || (this.txtSecPAN.Text.Trim().Length > 0 && this.txtSecHolderName.Text.Trim().Length == 0))
            {
                sErrMsg = "Second Holder: Can not enter PAN No without entering Second Holder Name.";
                populateErrorTable(sErrMsg);
            }

            if ((this.chkThirdHolderPanNo.Checked == true && this.txtTrdHolderName.Text.Trim().Length == 0)
                || (this.txtTrdPAN.Text.Trim().Length > 0 && this.txtTrdHolderName.Text.Trim().Length == 0))
            {
                sErrMsg = "Third Holder: Can not enter PAN No without entering Third Holder Name.";
                populateErrorTable(sErrMsg);
            }
            if (this.txtITPANo.Text.Trim().Length > 0 && this.txtITPANo.Text.Trim().Length != 10 && hdnBenfStatusCode.Value != "3")
            {
                sErrMsg = "First Holder: PAN Number Should be of 10 digit.";
                populateErrorTable(sErrMsg);

            }
            if (this.txtSecPAN.Text.Trim().Length > 0 && this.txtSecPAN.Text.Trim().Length != 10 && hdnBenfStatusCode.Value != "3")
            {
                sErrMsg = "Second Holder: PAN Number Should be of 10 digit.";
                populateErrorTable(sErrMsg);

            }
            if (this.txtTrdPAN.Text.Trim().Length > 0 && this.txtTrdPAN.Text.Trim().Length != 10 && hdnBenfStatusCode.Value != "3")
            {
                sErrMsg = "Third Holder: PAN Number Should be of 10 digit.";
                populateErrorTable(sErrMsg);

            }

            if (this.txtFstMapinId.Text.Trim().Length > 0 && this.txtFstMapinId.Text.Trim().Length != 9)
            {
                sErrMsg = "First Holder: MAPIN Id Should be of 9 digit.";
                populateErrorTable(sErrMsg);

            }
            if (this.txtSecMapinId.Text.Trim().Length > 0 && this.txtSecMapinId.Text.Trim().Length != 9)
            {
                sErrMsg = "Second Holder: MAPIN Id Should be of 9 digit.";
                populateErrorTable(sErrMsg);

            }
            if (this.txtTrdMapinId.Text.Trim().Length > 0 && this.txtTrdMapinId.Text.Trim().Length != 9)
            {
                sErrMsg = "Third Holder: MAPIN Id Should be of 9 digit.";
                populateErrorTable(sErrMsg);

            }

            //Added on 28-03 by jigar
            //Reason: to make PAN Number compulsory.

            if ((txtITPANo.Text.Length == 0) || txtITPANo.Text == "NA")
            {
                sErrMsg = "First Holder PAN Number Missing.";
                populateErrorTable(sErrMsg);

            }
            if (txtITPANo.Text.Length < 10 && txtITPANo.Text != "NA" && txtITPANo.Text.Length != 0)
            {
                sErrMsg = "First Holder PAN Number should be of 10 digit.";
                populateErrorTable(sErrMsg);
            }
            if (this.txtSecHolderName.Text.Trim().Length > 0)
            {
                if (txtSecPAN.Text.Length == 0 || txtSecPAN.Text == "NA")
                {
                    sErrMsg = "Second Holder PAN Number Missing.";
                    populateErrorTable(sErrMsg);

                }
                if (txtSecPAN.Text.Length < 10 && txtSecPAN.Text != "NA" && txtSecPAN.Text.Length != 0)
                {
                    sErrMsg = "Second Holder PAN Number should be of 10 digit.";
                    populateErrorTable(sErrMsg);
                }
            }
            if (this.txtTrdHolderName.Text.Trim().Length > 0)
            {
                if (txtTrdPAN.Text.Length == 0 || txtTrdPAN.Text == "NA")
                {
                    sErrMsg = "Third Holder PAN Number Missing.";
                    populateErrorTable(sErrMsg);
                }
                if (txtTrdPAN.Text.Length < 10 && txtTrdPAN.Text != "NA" && txtTrdPAN.Text.Length != 0)
                {
                    sErrMsg = "Third Holder PAN Number should be of 10 digit.";
                    populateErrorTable(sErrMsg);
                }
            }
            //End



            System.IFormatProvider format =
                new System.Globalization.CultureInfo("en-GB", true);
            try
            {

                //if(this.txtRBIApprovalDate.Value.ToString() != "dd/mm/yyyy" && this.txtRBIApprovalDate.Value.ToString().Trim() == "")
                //{
                DateTime dt = System.DateTime.Parse(this.txtRBIApprovalDate.Value.ToString().Trim(), format);

                //sErrMsg = "Server : RBI Approval date not correct." ;
                //populateErrorTable(sErrMsg);
                //}
                /*if(this.txtRBIApprovalDate.Value != "dd/mm/yyyy")
				{
					DateTime dt = System.DateTime.Parse(this.txtRBIApprovalDate.Value.Trim() ,format)  ;
				}*/
            }
            catch (Exception ex)
            {
                if (this.txtRBIApprovalDate.Value != "dd/mm/yyyy")
                {
                    sErrMsg = "Financial Details : RBI Approval date not correct." + ex.Message;
                    populateErrorTable(sErrMsg);
                }
            }


            if (sErrMsg.CompareTo("") == 0)
            {
                return (true);
            }
            else
            {
                return (false);
            }
        }


        /// <summary>
        /// populates error display  with rows 
        /// of error messages  
        /// Populates server run HTML TABLE control 'Tblerror'
        /// </summary>
        /// <param name="sErrMsg"></param>
        private void populateErrorTable(string sErrMsg)
        {

            System.Web.UI.HtmlControls.HtmlTableRow row =
                new System.Web.UI.HtmlControls.HtmlTableRow();
            System.Web.UI.HtmlControls.HtmlTableCell cell =
                new System.Web.UI.HtmlControls.HtmlTableCell();
            cell.InnerHtml = "<FONT SIZE =1 COLOR=BLUE>" + sErrMsg + "</FONT>";
            row.Cells.Add(cell);
            Tblerror.Rows.Add(row);

        }

        #endregion


        private void cmdAddNew_Click(object sender, System.EventArgs e)
        {
            Server.Transfer("NsdlInvAcct.aspx");

        }

        private void cmdSaveDefaultValues_ServerClick(object sender, System.EventArgs e)
        {
            string strDefValXml = System.Web.HttpUtility.UrlDecode(hdnDefaultValuesXml.Value.ToString());
            string file = Request.PhysicalApplicationPath + "NSDL/Resources/XML/DefaultValues.xml";
            XmlDocument doc = new XmlDocument();
            doc.Load(file);
            XmlNodeList node = doc.GetElementsByTagName("NsdlInvAcct");
            node[0].InnerXml = strDefValXml;
            WriteXml(doc, file);
        }

        public static void WriteXml(XmlDocument doc, string file)
        {
            XmlTextWriter writer = new XmlTextWriter(file, System.Text.Encoding.UTF8);
            writer.Formatting = Formatting.Indented;
            doc.WriteTo(writer);
            writer.Flush();
            writer.Close();
        }

        private void cmdNomineeDone_ServerClick(object sender, System.EventArgs e)
        {

        }

        private void txtCAddress1_TextChanged(object sender, System.EventArgs e)
        {

        }

        private void cmdRelase_Click(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;
            eDPBOS.NSDL.IndAccount oAccount = new IndAccount();
            oAccount.DPMVersion = hdnDPMVersion.Value;
            oAccount.dataConnection = this.oSYSCon;
            oAccount.dataConnectionNSDL = this.oNSDLCon;
            oAccount.AcctID = this.hdnSelectedItem.Value;
            SqlTransaction oTran = this.oNSDLCon.BeginTransaction();
            System.IFormatProvider format =
                new System.Globalization.CultureInfo("en-GB", true);
            oAccount.Transaction = oTran;

            try
            {
                string ReleaseString = String.Empty;
                string LastModified = oAccount.GetLastModTimeStampNew().ToString();

                ReleaseString = oAccount.AcctID + "$" + LastModified;

                bool forceRelase = false;
                int BoStatus = 0;
                eDPBOS.NSDL.AccountManager oAcctMngr = new eDPBOS.NSDL.AccountManager();
                oAcctMngr.Transaction = oTran;
                oAcctMngr.dataConnectionNSDL = this.oNSDLCon;

                string id;
                DateTime lastTimeStamp = DateTime.Now;
                char[] delim = { ',' };
                char[] delimDollar = { '$' };

                string[] sIdAndTimeStamp = ReleaseString.Split(delimDollar);

                id = sIdAndTimeStamp[0];
                lastTimeStamp = System.DateTime.Parse(sIdAndTimeStamp[1]);
                int iActiveClientCnt;
                iActiveClientCnt = int.Parse(Application["DPACTIVECLIENTCOUNT"].ToString());

                if (!oAcctMngr.AuthoriseClientAcct(id, lastTimeStamp, forceRelase, oUserSession.UserId, iActiveClientCnt, ref BoStatus))
                {
                    AccountResponse oRes = new AccountResponse();
                    oRes.clientId = id;
                    oRes.retMessage = oAcctMngr.GetLastError();
                    this.lblMsgForm.Text = "Release operation Fail" + oRes.retMessage;
                }
                else
                {
                    string sResultMsg = "";
                    if (BoStatus == 1011)
                    {
                        sResultMsg = "Account " + id + " is pending for Double Authorisation";
                    }
                    else
                    {
                        sResultMsg = "Account " + id + " Released Successfully";
                    }
                    //sResultMsg = "Account "+ id +" Released Successfully";
                    this.RegisterClientScriptBlock("", "<script>alert('" + sResultMsg + "');</script>");
                }

                oTran.Commit();
                Server.Transfer("NsdlInvAcct.aspx?ACCT_ID=" + id + "&OP_ID=VIEW&CLIENT_MODE=RELEASE_ACCTS");
            }
            catch (Exception ex)
            {
                this.lblMsgForm.Text = "Release operation exception ," + ex.Message + ex.StackTrace;
                oTran.Rollback();
            }
        }

        private void cmdGo_ServerClick(object sender, System.EventArgs e)
        {
            try
            {
                AccountManager oAcct = new AccountManager();
                oAcct.dataConnectionNSDL = this.oNSDLCon;
                string Client_ID = txtSrchClientID.Value.ToString().Trim();
                string Acct_ID = oAcct.getAcctIdFromClientId(System.Int32.Parse(Client_ID));

                if (!oAcct.CheckUserClientAccess(Client_ID, oUserSession.UserId))
                {
                    Trace.Warn("Current User Don't Have Access to Selected Client");
                    RegisterClientScriptBlock("CLIENT", "<script> alert(" + '"' + "Current User Don't Have Access to Selected Client" + '"' + ");" + "</script>");
                    Server.Transfer("NsdlInvAcct.aspx?ACCT_ID=" + hdnSelectedItem.Value.Trim() + "&OP_ID=VIEW&CLIENT_MODE=RELEASE_ACCTS");
                    return;
                }

                if (!oAcct.IsClientIndividual(Client_ID))
                {
                    Trace.Warn("Seleced Account Is Not A Individual Account");
                    RegisterClientScriptBlock("CLIENT", "<script> alert(" + '"' + "Seleced Account Is Not A Individual Account" + '"' + ");" + "</script>");
                    Server.Transfer("NsdlInvAcct.aspx?ACCT_ID=" + hdnSelectedItem.Value.Trim() + "&OP_ID=VIEW&CLIENT_MODE=RELEASE_ACCTS");
                    return;
                }

                Server.Transfer("NsdlInvAcct.aspx?ACCT_ID=" + Acct_ID + "&OP_ID=VIEW&CLIENT_MODE=RELEASE_ACCTS");
            }
            catch (Exception ex)
            {
                this.lblMsgForm.Text = ex.Message + ex.StackTrace;
            }
        }

        private void cmdViewreport_ServerClick(object sender, System.EventArgs e)
        {
            try
            {
                if (bSessionExpired) return;
                ShowReport();//pdf

            }
            catch (Exception ex)
            {
                string sMsg = "Report not Generated";
                sMsg = "<script> alert(\"" + ex.Message + "\") </script>";
                Page.RegisterClientScriptBlock("Script", sMsg);
            }
        }

        private void ShowReport()//pdf
        {
            try
            {
                System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB", true);
                string sUserId;
                string sPwd;
                CrystalDecisions.Shared.TableLogOnInfo mLogOnInfo = new CrystalDecisions.Shared.TableLogOnInfo();
                string Cur_Time = System.DateTime.Now.ToString("yyyyMMddHHmmssms");

                string RPT_DIR = Application["RPT_FILES_PATH"].ToString();
                //string TxtFilePath= RPT_DIR + "Transaction_"+ Cur_Time + this.oUserSession.SessionId.ToString().Trim() + ".txt";
                string sExportType;
                CrystalReportManager oCRMngr = new CrystalReportManager();
                Report RptStatTrans;

                string xml1 = "";
                xml1 = System.Web.HttpUtility.UrlDecode(RptXml.Value.ToString());

                XmlDocument xmlDoc = new XmlDocument();
                xml1 = xml1.Replace("&", "and");
                xml1 = xml1.Replace("'", "''");
                xmlDoc.LoadXml(xml1);
                XmlNodeList xmlNodeList;

                string sRptName = "";

                xmlNodeList = xmlDoc.GetElementsByTagName("REPORT");
                sRptName = xmlNodeList[0].Attributes["RPTNAME"].Value.ToString();
                RptStatTrans = new Report(Server.MapPath("../NSDL/Resources/RPT/" + sRptName));

                //Set Values
                sUserId = "eDPBOS_" + oUserSession.UserId.Trim().ToUpper();
                sPwd = Util.Encrypt(sUserId);

                sExportType = xmlNodeList[0].Attributes["EXPORTTYPE"].Value.ToString();

                ParameterFieldDefinitions crParameterFieldDefinitions;
                ParameterFieldDefinition crParameterFieldDefinition;
                ParameterValues crParameterValues;
                ParameterDiscreteValue crParameterDiscreteValue;
                crParameterFieldDefinitions = RptStatTrans.DataDefinition.ParameterFields;

                xmlNodeList = xmlDoc.GetElementsByTagName("PARAM");
                foreach (XmlNode xmlNode in xmlNodeList)
                {
                    crParameterFieldDefinition = crParameterFieldDefinitions[xmlNode.Attributes["NAME"].Value.ToString()];
                    crParameterValues = crParameterFieldDefinition.CurrentValues;
                    crParameterDiscreteValue = new ParameterDiscreteValue();

                    if (xmlNode.Attributes["TYPE"].Value.ToString() == "INT")
                    {
                        if (xmlNode.Attributes["VALUE"].Value.ToString().ToUpper() == "NULL")
                        {
                            crParameterDiscreteValue.Value = null;
                        }
                        else
                        {
                            crParameterDiscreteValue.Value = System.Int64.Parse(xmlNode.Attributes["VALUE"].Value.ToString());
                        }
                    }
                    else if (xmlNode.Attributes["TYPE"].Value.ToString() == "DECIMAL")
                    {
                        if (xmlNode.Attributes["VALUE"].Value.ToString().ToUpper() == "NULL")
                        {
                            crParameterDiscreteValue.Value = null;
                        }
                        else
                        {
                            crParameterDiscreteValue.Value = System.Decimal.Parse(xmlNode.Attributes["VALUE"].Value.ToString());
                        }
                    }

                    else if (xmlNode.Attributes["TYPE"].Value.ToString() == "FLOAT")
                    {
                        if (xmlNode.Attributes["VALUE"].Value.ToString().ToUpper() == "NULL")
                        {
                            crParameterDiscreteValue.Value = null;
                        }
                        else
                        {
                            crParameterDiscreteValue.Value = System.Decimal.Parse(xmlNode.Attributes["VALUE"].Value.ToString());
                        }
                    }

                    else if (xmlNode.Attributes["TYPE"].Value.ToString() == "BOOLEAN")
                    {
                        if (xmlNode.Attributes["VALUE"].Value.ToString().ToUpper() == "T")
                        {
                            crParameterDiscreteValue.Value = true;
                        }
                        else
                        {
                            crParameterDiscreteValue.Value = false;
                        }
                    }
                    else if (xmlNode.Attributes["TYPE"].Value.ToString() == "DATETIME")
                    {
                        if (xmlNode.Attributes["VALUE"].Value.ToString().ToUpper() == "NULL")
                        {
                            crParameterDiscreteValue.Value = null;
                        }
                        else
                        {
                            crParameterDiscreteValue.Value = DateTime.Parse(xmlNode.Attributes["VALUE"].Value.ToString(), format);
                        }
                    }
                    else if (xmlNode.Attributes["TYPE"].Value.ToString() == "DATETIMEVAR")
                    {
                        if (xmlNode.Attributes["VALUE"].Value.ToString().ToUpper() == "NULL")
                        {
                            crParameterDiscreteValue.Value = null;
                        }
                        else
                        {
                            crParameterDiscreteValue.Value = DateTime.Parse(xmlNode.Attributes["VALUE"].Value.ToString(), format).ToString("yyyy-MM-dd");
                        }
                    }
                    else
                    {
                        if (xmlNode.Attributes["VALUE"].Value.ToString().ToUpper() == "NULL")
                        {
                            crParameterDiscreteValue.Value = null;
                        }
                        else
                        {
                            crParameterDiscreteValue.Value = xmlNode.Attributes["VALUE"].Value.ToString();
                        }
                    }

                    crParameterValues.Add(crParameterDiscreteValue);
                    crParameterFieldDefinition.ApplyCurrentValues(crParameterValues);
                }

                xmlNodeList = xmlDoc.GetElementsByTagName("FRMFLD");
                foreach (XmlNode xmlNode in xmlNodeList)
                {
                    RptStatTrans.DataDefinition.FormulaFields[xmlNode.Attributes["NAME"].Value.ToString()].Text = "'" + xmlNode.Attributes["VALUE"].Value.ToString() + "'";
                }


                string RPT_DIRn = Application["RPT_FILES_PATH"].ToString();
                string PdfFilePath = "";

                PdfFilePath = RPT_DIRn;
                oCRMngr = new CrystalReportManager();

                eDPBOS.ConnectionManager oNsdlConnMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString()
                    , Application["NSDL_DATABASE"].ToString());

                oCRMngr.NSDLDataConnection = oNsdlConnMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());
                if (!oCRMngr.GenerateCrystalReports(RptStatTrans, sExportType.ToString(), sUserId, sPwd, ref PdfFilePath))
                {
                    lblMsgForm.Text = oCRMngr.LastError;
                }
                //string sMsg = "<script> alert(\""+this.lblMessage.Text+"\") </script>" ;					
                //Page.RegisterClientScriptBlock("Script" ,sMsg) ;
                xmlNodeList = xmlDoc.GetElementsByTagName("DISPLAYSETTING");
                string DisplayType = "";
                DisplayType = xmlNodeList[0].Attributes["TYPE"].Value.ToString(); ;

                if (DisplayType.ToUpper() == "DOWNLOAD")
                {
                    string VIEW_DIR = Application["VIEW_RPT_FILES_PATH"].ToString();
                    string ViewFilePath = PdfFilePath;//VIEW_DIR+"Transaction_"+ Cur_Time + this.oUserSession.SessionId.ToString().Trim() + ".txt";
                    ViewFilePath = ViewFilePath.Replace(RPT_DIRn, VIEW_DIR);
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "New window call for download", "<script>var vNewWindow = window.open(''); vNewWindow.document.write('<a href=\"" + ViewFilePath + "\">Click to download report</a>');</script>");
                    this.RegisterClientScriptBlock("", "<script>var vNewWindow = window.open(''); vNewWindow.document.write('<a href=\"" + ViewFilePath + "\">Click to download report</a>');</script>");
                }
                else
                {
                    string VIEW_DIR = Application["VIEW_RPT_FILES_PATH"].ToString();
                    string ViewFilePath = PdfFilePath;//VIEW_DIR+"Transaction_"+ Cur_Time + this.oUserSession.SessionId.ToString().Trim() + ".txt";
                    ViewFilePath = ViewFilePath.Replace(RPT_DIRn, VIEW_DIR);
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Virtual path for PDF view option", ViewFilePath);
                    this.RegisterClientScriptBlock("", "<script>window.open('" + ViewFilePath + "');</script>");
                }

            }
            catch (Exception ex)
            {
                string sMsg = "Report not Generated";
                sMsg = "<script> alert(\"" + ex.Message + "\") </script>";
                Page.RegisterClientScriptBlock("Script", sMsg);
            }

        }

        private string EncryptAdhar(string AdharNo)
        {
            try
            {
                //string FirstHldAadhar = oAcct.AadharIdFirstHolder;
                string FirstHldAadhar = AdharNo;
                string retString = FirstHldAadhar.Substring(0, 8);
                string lastFour = FirstHldAadhar.Substring(8, 4);
                string NewStr = retString.Replace(retString, "XXXXXXXX");
                //txtAadharIdFirstHolder.Value = NewStr + lastFour;

                string EncAdhar = NewStr + lastFour;
                return EncAdhar;
            }
            catch (Exception ex)
            {
                return ex.Message;
            }
        }
        public string GetDPID()
        {
            String DPId = string.Empty;
            string strCom = "SELECT DP_ID FROM DP_INFO";
            SqlCommand oComm1 = new SqlCommand(strCom, this.oNSDLCon);
            DPId = (oComm1.ExecuteScalar().ToString());
            return DPId;
        }
        private string GetToken(string AadharID, string AadharIdentifier, string DOB = "", string Name = "", string Pincode = "", string Mobile = "", string Gender = "")
        {
            string AadharVaultNo = "";
            string OtherDetails = "";
            if (DOB != "" && DOB != "dd/mm/yyyy")
            {
                IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                DateTime dateVal = DateTime.Parse(DOB, culture);
                OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
            }
            else if (Name != "") { OtherDetails = "NAME:" + Name; }
            else if (Pincode != "") { OtherDetails = "PINCODE:" + Pincode; }
            else if (Mobile != "") { OtherDetails = "MOBILE:" + Mobile; }
            else if (Gender != "") { OtherDetails = "GENDER:" + Gender; }
            TokenizerSOAPServiceCall cs = new TokenizerSOAPServiceCall();
            //GenericAadharAPIService cs = new GenericAadharAPIService(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString());

            cs.LogPath = Application["RPT_FILES_PATH"].ToString();
            cs.UserID = ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId;
            cs.PageName = this.Page.ToString();

            string message = cs.GetTokenFromAadhar(AadharID, OtherDetails, ref AadharVaultNo, AadharIdentifier);
            if (message.ToUpper() != "SUCCESS")
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), AadharVaultNo);
                string sMsg = "<script> alert(\"" + message + "\") </script>";
                Page.RegisterClientScriptBlock("Script", sMsg);
                AadharVaultNo = "";
            }
            return AadharVaultNo;
        }
        private string GetAadhar(string AadharVaultNo, string AadharIdentifier)
        {
            string AadharID = "";
            TokenizerSOAPServiceCall cs = new TokenizerSOAPServiceCall();

            cs.LogPath = Application["RPT_FILES_PATH"].ToString();
            cs.UserID = ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId;
            cs.PageName = this.Page.ToString();

            string message = cs.GetAadharFromToken(AadharVaultNo, ref AadharID, AadharIdentifier);
            if (message.ToUpper() != "SUCCESS")
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), AadharID);
                string sMsg = "<script> alert(\"" + message + "\") </script>";
                Page.RegisterClientScriptBlock("Script", sMsg);
                AadharID = "";
            }
            return AadharID;
        }
        private void btnGetTokenFirstHolder_ServerClick(object sender, System.EventArgs e)
        {
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Button clicked");
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            //isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");
            if (isAadharRefForCosmos.Trim().ToString() == "Y")
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "In if block for cosmos");
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtAadharIdFirstHolder.Value.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtAadharIdFirstHolder.Value.Trim(), 1, VendorId, encryptPass);
                    }
                    catch(Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtAadharVaultRefFirstHolder.Value = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhaar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }
            }
            else
            {
                txtAadharVaultRefFirstHolder.Value = GetToken(txtAadharIdFirstHolder.Value.Trim(), "First Holder", txtHolderDOB.Value, txtNameAsAadharFirstHolder.Value, txtLPIN.Text, txtFstMobileNo.Text, "");
                txtAadharVaultRefFirstHolder.Disabled = false;
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Function btnGetTokenFirstHolder_ServerClick()  UIDToken :- " + txtAadharVaultRefFirstHolder.Value);
            }
            GetAcctTypeSubType();
            hdnCurrenttab.Value = "0";
        }

        private void btnGetTokenKarta_ServerClick(object sender, System.EventArgs e)
        {
            if (isAadharRefForCosmos.Trim().ToString() == "Y")
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "In if block for cosmos");
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtkartaAdhar.Value.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtkartaAdhar.Value.Trim(), 1, VendorId, encryptPass);
                    }
                    catch (Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtKartaAdharVaultno.Value = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhaar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }
            }
            else
            {
                txtKartaAdharVaultno.Value = GetToken(txtkartaAdhar.Value.Trim(), "Karta", txtHolderDOB.Value, "", "", "", "");
                //txtAadharVaultRefFirstHolder.Disabled = false;
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Function btnGetTokenKarta_ServerClick()  UIDToken :- " + txtKartaAdharVaultno.Value);
            }
            
            GetAcctTypeSubType();
            
        }

        private void btnGetAadharKarta_ServerClick(object sender, System.EventArgs e)
        {
            if (isAadharRefForCosmos.ToString().Trim() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtKartaAdharVaultno.Value.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", txtKartaAdharVaultno.Value.Trim(), 1, VendorId, encryptPass);
                    }
                    catch (Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtkartaAdhar.Value = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or vault reference cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }
            }
            else
            {
                txtkartaAdhar.Value = GetAadhar(txtKartaAdharVaultno.Value.Trim(), "Karta Aadhar Ref. No.");
            }
            
            GetAcctTypeSubType();
           
        }
        private void btnGetTokenSecondHolder_ServerClick(object sender, System.EventArgs e)
        {
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            //isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");
            if (isAadharRefForCosmos.Trim().ToString() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtAadharIdSecondHolder.Value.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtAadharIdSecondHolder.Value.Trim(), 1, VendorId, encryptPass);
                    }
                    catch(Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtAadharVaultRefSecHolder.Value = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or vault reference cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }

            }
            else
            { 
                txtAadharVaultRefSecHolder.Value = GetToken(txtAadharIdSecondHolder.Value.Trim(), "Second Holder", txtSecHldrDOB.Value, txtNameAsAadharSecHolder.Value, txtSecPin.Text, txtSecMobileNo.Text, "");
            }

            GetAcctTypeSubType();
            hdnCurrenttab.Value = "2";
        }
        private void btnGetTokenThirdHolder_ServerClick(object sender, System.EventArgs e)
        {
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            //isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");
            if (isAadharRefForCosmos.Trim().ToString() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtAadharIdThirdHolder.Value.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtAadharIdThirdHolder.Value.Trim(), 1, VendorId, encryptPass);
                    }
                    catch(Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtAadharVaultRefThrdHolder.Value = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhaar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }

            }
            else
            {
                txtAadharVaultRefThrdHolder.Value = GetToken(txtAadharIdThirdHolder.Value.Trim(), "Third Holder", txtTrdHldrDOB.Value, txtNameAsAadharThrdHolder.Value, txtThrdPin.Text, txtTrdMobileNo.Text, "");
            }
            
            GetAcctTypeSubType();
            hdnCurrenttab.Value = "2";
        }
        private void btnGetTokenFirstNominee_ServerClick(object sender, System.EventArgs e)
        {
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            //isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");
            if (isAadharRefForCosmos.Trim().ToString() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtFirstNomineeAadhar.Text.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtFirstNomineeAadhar.Text.Trim(), 1, VendorId, encryptPass);
                    }
                    catch(Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtFirstNomineeVaultRefNumber.Text = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhaar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }

            }
            else
            {
                txtFirstNomineeVaultRefNumber.Text = GetToken(txtFirstNomineeAadhar.Text.Trim(), "First Nominee", "", "", txtNGZIP.Text, txtFirstNomineeMobileNo.Text, "");
            }
            
            GetAcctTypeSubType();
            hdnCurrenttab.Value = "3";
            hdnCurrentNominee.Value = "1";
        }
        private void btnGetTokenSecondNominee_ServerClick(object sender, System.EventArgs e)
        {
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            //isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");
            if (isAadharRefForCosmos.Trim().ToString() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtSecondNomineeAadhar.Text.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtSecondNomineeAadhar.Text.Trim(), 1, VendorId, encryptPass);
                    }
                    catch(Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtSecondNomineeVaultRefNumber.Text = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhaar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }

            }
            else
            {
                txtSecondNomineeVaultRefNumber.Text = GetToken(txtSecondNomineeAadhar.Text.Trim(), "Second Nominee", "", "", txtSecondNomineePin.Text, txtSecondNomineeMobileNo.Text, "");
            }
            

            GetAcctTypeSubType();
            hdnCurrenttab.Value = "3";
            hdnCurrentNominee.Value = "2";
        }
        private void btnGetTokenThirdNominee_ServerClick(object sender, System.EventArgs e)
        {
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            //isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");
            if (isAadharRefForCosmos.Trim().ToString() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtThirdNomineeAadhar.Text.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtThirdNomineeAadhar.Text.Trim(), 1, VendorId, encryptPass);
                    }
                    catch(Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtThirdNomineeVaultRefNumber.Text = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }

            }
            else
            {
                txtThirdNomineeVaultRefNumber.Text = GetToken(txtThirdNomineeAadhar.Text.Trim(), "Third Nominee", "", "", txtThirdNomineePin.Text, txtThirdNomineeMobileNo.Text, "");
            }
            

            GetAcctTypeSubType();
            hdnCurrenttab.Value = "3";
            hdnCurrentNominee.Value = "3";
        }
        private void btnGetTokenFirstMinorNomineeGur_ServerClick(object sender, System.EventArgs e)
        {
            if (isAadharRefForCosmos.Trim().ToString() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtFirstMinorNomineeGuardianAadhar.Text.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtFirstMinorNomineeGuardianAadhar.Text.Trim(), 1, VendorId, encryptPass);
                    }
                    catch (Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtFirstMinorNomineeGuardianVaultRefNo.Text = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }

            }
            else
            {
                txtFirstMinorNomineeGuardianVaultRefNo.Text = GetToken(txtFirstMinorNomineeGuardianAadhar.Text.Trim(), "First Minor Nominee Guardian", "", "", txtMinorNomGrdPIN.Text, txtFirstMinorNomineeGuardianMobile.Text, "");
            }
            

            GetAcctTypeSubType();
            hdnCurrenttab.Value = "3";
            hdnCurrentNominee.Value = "1";
        }
        private void btnGetTokenSecondMinorNomineeGur_ServerClick(object sender, System.EventArgs e)
        {
            if (isAadharRefForCosmos.Trim().ToString() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtSecondMinorNomineeGuardianAadhar.Text.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtSecondMinorNomineeGuardianAadhar.Text.Trim(), 1, VendorId, encryptPass);
                    }
                    catch (Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtSecondMinorNomineeGuardianVaultRefNo.Text = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }

            }
            else
            {
                txtSecondMinorNomineeGuardianVaultRefNo.Text = GetToken(txtSecondMinorNomineeGuardianAadhar.Text.Trim(), "Second Minor Nominee Guardian", "", "", txtSecondMinorNomineeGuardianPin.Text, txtSecondMinorNomineeGuardianMobile.Text, "");
            }
            

            GetAcctTypeSubType();
            hdnCurrenttab.Value = "3";
            hdnCurrentNominee.Value = "2";
        }
        private void btnGetTokenThirdMinorNomineeGuar_ServerClick(object sender, System.EventArgs e)
        {
            if (isAadharRefForCosmos.Trim().ToString() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtThirdMinorNomineeGuardianAadhar.Text.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtThirdMinorNomineeGuardianAadhar.Text.Trim(), 1, VendorId, encryptPass);
                    }
                    catch (Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtThirdMinorNomineeGuardianVaultRefNo.Text = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }

            }
            else
            {
                txtThirdMinorNomineeGuardianVaultRefNo.Text = GetToken(txtThirdMinorNomineeGuardianAadhar.Text.Trim(), "Third Minor Nominee Guardian", "", "", txtThirdMinorNomineeGuardianPin.Text, txtThirdMinorNomineeGuardianMobile.Text, "");
            }
            

            GetAcctTypeSubType();
            hdnCurrenttab.Value = "3";
            hdnCurrentNominee.Value = "3";
        }
        private void btnGetAadharThirdMinorNomineeGuar_ServerClick(object sender, EventArgs e)
        {
            if (isAadharRefForCosmos.ToString().Trim() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtThirdMinorNomineeGuardianVaultRefNo.Text.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", txtThirdMinorNomineeGuardianVaultRefNo.Text.Trim(), 1, VendorId, encryptPass);
                    }
                    catch (Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtThirdMinorNomineeGuardianAadhar.Text = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or vault reference cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }
            }
            else
            {
                txtThirdMinorNomineeGuardianAadhar.Text = GetAadhar(txtThirdMinorNomineeGuardianVaultRefNo.Text.Trim(), "Third Minor Nominee Guardian Aadhar Ref. No.");
            }
            
            GetAcctTypeSubType();
            hdnCurrenttab.Value = "3";
            hdnCurrentNominee.Value = "3";
        }

        private void btnGetAadharSecondMinorNomineeGur_ServerClick(object sender, EventArgs e)
        {
            if (isAadharRefForCosmos.ToString().Trim() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtSecondMinorNomineeGuardianVaultRefNo.Text.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", txtSecondMinorNomineeGuardianVaultRefNo.Text.Trim(), 1, VendorId, encryptPass);
                    }
                    catch (Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtSecondMinorNomineeGuardianAadhar.Text = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or vault reference cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }
            }
            else
            {
                txtSecondMinorNomineeGuardianAadhar.Text = GetAadhar(txtSecondMinorNomineeGuardianVaultRefNo.Text.Trim(), "Second Minor Nominee Guardian Aadhar Ref. No.");
            }
            
            GetAcctTypeSubType();
            hdnCurrenttab.Value = "3";
            hdnCurrentNominee.Value = "2";
        }

        private void btnGetAadharFirstMinorNomineeGur_ServerClick(object sender, EventArgs e)
        {
            if (isAadharRefForCosmos.ToString().Trim() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtFirstMinorNomineeGuardianVaultRefNo.Text.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", txtFirstMinorNomineeGuardianVaultRefNo.Text.Trim(), 1, VendorId, encryptPass);
                    }
                    catch (Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtFirstMinorNomineeGuardianAadhar.Text = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or vault reference cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }
            }
            else
            {
                txtFirstMinorNomineeGuardianAadhar.Text = GetAadhar(txtFirstMinorNomineeGuardianVaultRefNo.Text.Trim(), "First Minor Nominee Guardian Aadhar Ref. No.");
            }
            
            GetAcctTypeSubType();
            hdnCurrenttab.Value = "3";
            hdnCurrentNominee.Value = "1";
        }

        private void btnGetAadharThirdNominee_ServerClick(object sender, EventArgs e)
        {
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            //isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");
            if (isAadharRefForCosmos.ToString().Trim() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtThirdNomineeVaultRefNumber.Text.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", txtThirdNomineeVaultRefNumber.Text.Trim(), 1, VendorId, encryptPass);
                    }
                    catch (Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtThirdNomineeAadhar.Text = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or vault reference cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }
            }
            else
            {
                txtThirdNomineeAadhar.Text = GetAadhar(txtThirdNomineeVaultRefNumber.Text.Trim(), "Third Nominee Aadhar Ref. No.");
            }
            GetAcctTypeSubType();
            hdnCurrenttab.Value = "3";
            hdnCurrentNominee.Value = "3";
        }

        private void btnGetAadharSecondNominee_ServerClick(object sender, EventArgs e)
        {
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            //isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");
            if (isAadharRefForCosmos.ToString().Trim() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtSecondNomineeVaultRefNumber.Text.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", txtSecondNomineeVaultRefNumber.Text.Trim(), 1, VendorId, encryptPass);
                    }
                    catch (Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtSecondNomineeAadhar.Text = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or vault reference cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }
            }
            else
            {
                txtSecondNomineeAadhar.Text = GetAadhar(txtSecondNomineeVaultRefNumber.Text.Trim(), "Second Nominee Aadhar Ref. No.");
            }
            
            GetAcctTypeSubType();
            hdnCurrenttab.Value = "3";
            hdnCurrentNominee.Value = "2";
        }

        private void btnGetAadharFirstNominee_ServerClick(object sender, EventArgs e)
        {
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
           // isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");
            if (isAadharRefForCosmos.ToString().Trim() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtFirstNomineeVaultRefNumber.Text.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", txtFirstNomineeVaultRefNumber.Text.Trim(), 1, VendorId, encryptPass);
                    }
                    catch (Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtFirstNomineeAadhar.Text = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or vault reference cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }
            }
            else
            {
                txtFirstNomineeAadhar.Text = GetAadhar(txtFirstNomineeVaultRefNumber.Text.Trim(), "First Nominee Aadhar Ref. No.");
            }
            
            GetAcctTypeSubType();
            hdnCurrenttab.Value = "3";
            hdnCurrentNominee.Value = "1";
        }

        private void btnGetAadharThirdHolder_ServerClick(object sender, EventArgs e)
        {
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            //isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");
            if (isAadharRefForCosmos.ToString().Trim() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtAadharVaultRefThrdHolder.Value.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", txtAadharVaultRefThrdHolder.Value.Trim(), 1, VendorId, encryptPass);
                    }
                    catch (Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtAadharIdThirdHolder.Value = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or vault reference cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }
            }
            else
            {
                txtAadharIdThirdHolder.Value = GetAadhar(txtAadharVaultRefThrdHolder.Value.Trim(), "Third Holder Aadhar Ref. No.");
            }
            
            GetAcctTypeSubType();
            hdnCurrenttab.Value = "2";
        }

        private void btnGetAadharSecondHolder_ServerClick(object sender, EventArgs e)
        {
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            //isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");
            if (isAadharRefForCosmos.ToString().Trim() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtAadharVaultRefSecHolder.Value.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", txtAadharVaultRefSecHolder.Value.Trim(), 1, VendorId, encryptPass);
                    }
                    catch (Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtAadharIdSecondHolder.Value = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or vault reference cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }
            }
            else
            {
                txtAadharIdSecondHolder.Value = GetAadhar(txtAadharVaultRefSecHolder.Value.Trim(), "Second Holder Aadhar Ref. No.");
            }
            GetAcctTypeSubType();
            hdnCurrenttab.Value = "2";
        }

        private void btnGetAadharFirstHolder_ServerClick(object sender, EventArgs e)
        {
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Button clicked for cosmos");
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            //isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");
            if (isAadharRefForCosmos.ToString().Trim() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtAadharVaultRefFirstHolder.Value.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", txtAadharVaultRefFirstHolder.Value.Trim(), 1, VendorId, encryptPass);
                    }
                    catch (Exception ex)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception = " + ex.Message);
                        string sMsg = "<script> alert('Do not have access to ananymous user by the Service.') </script>";
                        Page.RegisterClientScriptBlock("Script", sMsg);
                    }
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            txtAadharIdFirstHolder.Value = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or vault reference cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }
            }
            else
            {
                txtAadharIdFirstHolder.Value = GetAadhar(txtAadharVaultRefFirstHolder.Value, "First Holder Aadhar Ref. No.");
            }
            GetAcctTypeSubType();
            hdnCurrenttab.Value = "0";
        }

        public void GetAcctTypeSubType()
        {
            int AcctType = -1;
            int AcctSubType = -1;
            if (Request.Form["lstAccntType"] == null || Request.Form["lstAccntType"].Trim().Length == 0)
                AcctType = -1;
            else
                AcctType = System.Int32.Parse(Request.Form["lstAccntType"].ToString());

            if (Request.Form["lstAcctSubType"] == null || Request.Form["lstAcctSubType"].Trim().Length == 0)
                AcctSubType = -1;
            else
                AcctSubType = System.Int32.Parse(Request.Form["lstAcctSubType"].ToString());
            //int AcctType = System.Int32.Parse(Request.Form["lstAccntType"].ToString());
            //int AcctSubType = System.Int32.Parse(Request.Form["lstAcctSubType"].ToString());
            string AccountType = "var accntSubType = " + AcctSubType;
            AccountType = "<script> accntType = "
                + AcctType + ";" + "\n"
                + " accntSubType = "
                + AcctSubType + ";" + "\n"
                + "</script>";
            this.RegisterClientScriptBlock("AccountType", AccountType);
        }

    }
}
