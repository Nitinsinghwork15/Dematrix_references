using System;
using System.Collections;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Web;
using System.Web.SessionState;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.Collections.Specialized;
using eDPBOS.Core;
using System.Xml;
using CrystalDecisions.Shared;
using CrystalDecisions.ReportSource;
using CrystalDecisions.CrystalReports.Engine;
using eDPBOS.NSDL.Resources.RPT;
using System.Text;
using System.Data.SqlClient;
//using System.Collections.Generic;
using System.Configuration;
using eDPBOS.Core.Components;
using System.Globalization;
using System.Collections.Generic;

namespace eDPBOS.CDSL
{
    /// <summary>
    /// Summary description for CLI_SimpleAcct_MPOA.
    /// </summary>
    public class CLI_SimpleAcct_MPOA : System.Web.UI.Page
    {
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox schkRegisterOnly;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optCash;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optBoth;
        protected System.Web.UI.HtmlControls.HtmlTable tabContent;
        protected System.Web.UI.HtmlControls.HtmlInputText Text54;
        protected System.Web.UI.HtmlControls.HtmlInputText Text55;
        protected System.Web.UI.HtmlControls.HtmlInputText Text57;
        protected System.Web.UI.HtmlControls.HtmlInputText Text58;
        protected System.Web.UI.HtmlControls.HtmlInputText Text59;
        protected System.Web.UI.HtmlControls.HtmlSelect lstAccntType;
        protected System.Web.UI.HtmlControls.HtmlSelect lstAcctSubType;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGroup;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnGroupCode;
        protected System.Web.UI.HtmlControls.HtmlSelect lstGeograph;
        protected System.Web.UI.HtmlControls.HtmlInputText txtApplicationNumber;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecHldrName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecHldrTitle;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecHldrSuffx;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecHldrLstName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecHldrFHName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecHldrPAN;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecHldrCW;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecHldrMidName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTrdHldrTitle;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTrdHldrName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTrdHldrMidName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTrdHldrLstName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTrdHldrFHName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTrdHldrCW;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNomineeDOB;
        protected System.Web.UI.HtmlControls.HtmlInputText txtDivBankName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtDivBankAccntNo;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkDivBankECS;
        protected System.Web.UI.HtmlControls.HtmlSelect lstHldrTaxDedStat;
        protected System.Web.UI.HtmlControls.HtmlSelect lstDivBankCurrency;
        protected System.Web.UI.HtmlControls.HtmlSelect lstDivBankAcctType;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrRBIRefNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrRBIAppDate;
        protected System.Web.UI.HtmlControls.HtmlInputText txtBillScheme;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFaxIndemnity;
        protected System.Web.UI.HtmlControls.HtmlSelect lstStmtFreq;
        protected System.Web.UI.HtmlControls.HtmlInputText txtRelationId;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdRelSearch;
        protected System.Web.UI.HtmlControls.HtmlSelect lstChrBankAccntType;
        protected System.Web.UI.HtmlControls.HtmlInputText txtChrBankAccntNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtChrBankName;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdChrgsBnkSearch;
        protected System.Web.UI.HtmlControls.HtmlInputText txtChrBankCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtChrBankMICR;
        protected System.Web.UI.HtmlControls.HtmlInputText txtFees;
        protected System.Web.UI.HtmlControls.HtmlInputText txtRcptNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtChequeNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCash;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPaymentBankName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtDepositAmt;
        protected System.Web.UI.HtmlControls.HtmlInputText txtDepositRcpt;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdBranchSearch;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrTitle;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrMiddleName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrLastName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrSuffx;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrFthrHsbName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrAddress1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrAddress2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrAddress3;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrPIN;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrCountry;
        protected System.Web.UI.HtmlControls.HtmlSelect lstHldrPriPhoneInd;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrPriPhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrFAX;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrDOB;
        protected System.Web.UI.HtmlControls.HtmlSelect lstHldrSecPhoneInd;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrSecPhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrEmail;
        protected System.Web.UI.HtmlControls.HtmlSelect lstProduct;
        protected System.Web.UI.HtmlControls.HtmlSelect lstHldrOccupation;
        protected System.Web.UI.HtmlControls.HtmlSelect lstHldrAnnualIncome;
        protected System.Web.UI.HtmlControls.HtmlSelect lstHldrNationality;
        protected System.Web.UI.HtmlControls.HtmlSelect lstHldrEducation;
        protected System.Web.UI.HtmlControls.HtmlSelect lstHldrSex;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkNomineeIsMinor;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrPAN;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrITCrclPAN;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optCheque;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCommand;
        protected System.Web.UI.HtmlControls.HtmlInputText hdnGroup;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDivBank;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRelation;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnChrBank;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPaymentBank;
        protected bool bSessionExpired = false;
        eDPBOS.ConnectionManager oConnMngr = null;
        eDPBOS.ConnectionManager oCdslConnMngr = null;
        System.IFormatProvider format;
        protected System.Data.DataView oDVMarketTypes = null;
        private eDPBOS.UserSession oUserSession = null;
        public System.Data.SqlClient.SqlConnection oConn = null;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSearchName;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkWaiver;
        protected System.Web.UI.HtmlControls.HtmlInputText txtChequeAmt;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTrdHldrPAN;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTrdHldrSuffx;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSelectedItem;
        public System.Data.SqlClient.SqlConnection oCdslCon = null;

        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPreviousTimeStamp;
        protected string lastError = "";
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchGroup;
        protected System.Web.UI.HtmlControls.HtmlInputText txtDivBankCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAMiddleName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOATitle;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAFirstName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOALastName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOASuffix;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAFromDate;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAToDate;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAFHName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOARemark;
        protected System.Web.UI.HtmlControls.HtmlInputText txtBankName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtBankCode;
        protected System.Web.UI.HtmlControls.HtmlSelect lstBankAcctType;
        protected System.Web.UI.HtmlControls.HtmlSelect lstBankCurrency;
        protected System.Web.UI.HtmlControls.HtmlInputText txtBankAcctNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILTitle;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILFirstName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILMidName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILLastName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILSuffix;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILFHName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILAddress1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILAddress2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILAddress3;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILCity;
        protected System.Web.UI.WebControls.DropDownList ddlNRILState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILCountry;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILPhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILAltPhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILFax;
        protected System.Web.UI.HtmlControls.HtmlSelect lstNRILPhnInd;
        protected System.Web.UI.HtmlControls.HtmlSelect lstNRILAltPhnInd;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILUsrTxt1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILPin;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILUsrTxt2;
        //protected System.Web.UI.HtmlControls.HtmlInputText txtNRILEmail;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFTitle;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFFirstName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFMidName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFLastName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFSuffix;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFAddress1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFAddress2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFAddress3;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILUsrTxt3;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFPhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFAltPhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFFax;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFUserTxt1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFCity;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFPIN;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFUserTxt2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFCountry;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAAddesss1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAAddesss2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAAddesss3;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOACity;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAPIN;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOACountry;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFUserTxt3;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAUsrTxt1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAUsrTxt2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAUsrTxt3;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAITCrWard;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAPANGIR;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAEmail;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAFAX;
        protected System.Web.UI.HtmlControls.HtmlInputText hdnBranch;
        protected System.Web.UI.HtmlControls.HtmlInputText txtBranch;
        protected System.Web.UI.HtmlControls.HtmlSelect lstNRIFPhoneInd;
        protected System.Web.UI.HtmlControls.HtmlSelect lstNRIFAltPhoneInd;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGrdUsrTxt1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGrdUsrTxt2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGrdUsrTxt3;
        //protected System.Web.UI.HtmlControls.HtmlSelect lstGrdAltPhnInd;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNGMidName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNGLstName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNGAdd1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNGAdd2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNGAdd3;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNGCity;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNGState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNGPIN;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNGCountry;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNGFax;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGrdPAN;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGrdITWard;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGrdAltPhn;
        protected System.Web.UI.HtmlControls.HtmlTableRow pnlNomineeDetails;
        protected System.Web.UI.HtmlControls.HtmlTableRow pnlCDASInfo;
        protected System.Web.UI.HtmlControls.HtmlTableRow pnlGardianDetails;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOASetUpdate;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkPOAOperateAcct;
        protected System.Web.UI.WebControls.CheckBoxList ChklstDocumentRecieved;
        protected System.Data.DataView oDVRelations;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdBankSearch;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdDivBankSearch;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox optNominee;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox optGuardian;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdNomineeChange;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdNomineeDone;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdNomineeCancel;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSessionUser;
        protected System.Web.UI.HtmlControls.HtmlSelect lstPOAPriPhInd;
        protected System.Web.UI.HtmlControls.HtmlSelect lstPOAAltPhInd;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAPriPh;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPOAAltPh;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdCopyDetails;
        protected System.Web.UI.HtmlControls.HtmlSelect lstNomineeRelation;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkForeigner;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkNRI;
        protected System.Web.UI.HtmlControls.HtmlTable pnlNRILocalAddess;
        protected System.Web.UI.HtmlControls.HtmlTable pnlNRIFrgnAddress;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrSEBIRegNo;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox optNGNone;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdBillScheme;
        protected System.Web.UI.HtmlControls.HtmlImage imgClientSign;
        protected System.Web.UI.HtmlControls.HtmlImage imgPoaSign;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optPOAGPA;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optPOABPA;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrCity;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveCopy;
        protected System.Web.UI.WebControls.Label lblStatus;
        protected System.Web.UI.WebControls.Button cmdUserAccount;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkRegisterOnly;
        protected System.Web.UI.WebControls.Label lblMsg;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCCntPerson;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCAddress1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCPhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCAddress2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCFAX;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCAddress3;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCeMail;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCAddress4;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCPIN;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCopyFinBnkDetails;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNGFrtName;
        protected System.Web.UI.HtmlControls.HtmlGenericControl errorDialog;
        protected System.Web.UI.HtmlControls.HtmlTable Tblerror;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkNGAddress;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCorrAddress;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCBnkBranchName;
        protected System.Web.UI.WebControls.Label lblClient;
        protected System.Web.UI.WebControls.Button cmdAddNew;
        protected System.Web.UI.HtmlControls.HtmlInputText txtBillSchemeName;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkGetChargeBankDetails;
        //protected System.Web.UI.HtmlControls.HtmlSelect lstNGPhnInd;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNGPhone;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDefaultValuesXml;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveDefaultValues;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdClr;
        protected System.Web.UI.HtmlControls.HtmlInputText txtStatus;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAcOpenDate;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAcCloseDate;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkPermanentAddr;
        protected System.Web.UI.WebControls.Label lblWarnigs;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkWarnings;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdPOASearch;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcctType;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcctSubType;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnOccupation;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAcctType;
        protected System.Web.UI.WebControls.TextBox txtMinorNomGrdName;
        protected System.Web.UI.WebControls.TextBox txtMinorNomGrdAdd1;
        protected System.Web.UI.WebControls.TextBox txtMinorNomGrdAdd4;
        protected System.Web.UI.WebControls.TextBox txtMinorNomGrdAdd2;
        //protected System.Web.UI.WebControls.TextBox txtMinorNomGrdAdd4;
        protected System.Web.UI.WebControls.TextBox txtMinorNomGrdAdd3;
        //protected System.Web.UI.WebControls.TextBox txtMinorNomGrdAdd4;
        protected System.Web.UI.WebControls.TextBox txtMinorNomGrdPIN;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecAddrBldg;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecAddrStreet;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecAddrLocality;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecAddrCity;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecAddrPin;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecAddrPhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThrdAddrBldg;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThrdAddrStreet;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThrdAddrLocality;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThrdAddrCity;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThrdAddrPin;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThrdAddrPhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecAddrEmail;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThrdAddrEmail;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSMSFlag;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNatureOfBusiness;
        protected System.Web.UI.HtmlControls.HtmlInputText txtMinorNomGrdState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtMinorNomGrdCountry;
        protected System.Web.UI.WebControls.TextBox txtMinorNomGrdMiddleName;
        protected System.Web.UI.WebControls.TextBox txtMinorNomGrdLastName;
        protected System.Web.UI.HtmlControls.HtmlButton cmdBusinessNatureHelp;
        protected System.Web.UI.HtmlControls.HtmlTable tblSignatories;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdAddSignatory;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefNo;
        protected System.Web.UI.HtmlControls.HtmlTable tblSignatoriesDtls;
        protected System.Web.UI.HtmlControls.HtmlTable tblUCC;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdAddClientSignatory;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefNoSign;
        protected System.Web.UI.HtmlControls.HtmlSelect lstImageSrc;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnImageSrcNo;
        protected System.Web.UI.HtmlControls.HtmlInputButton Button1;
        protected System.Data.DataView oDVRequiredDocuments = null;
        public string sClient_Mode = "";
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdbBoStatus;
        protected System.Web.UI.HtmlControls.HtmlSelect lstImageNoClient;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTotalNoOfImages;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefPOAId;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnStatusCode;
        protected System.Web.UI.HtmlControls.HtmlSelect lstPOANumber;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnMappedPOAId;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientId;
        protected System.Web.UI.HtmlControls.HtmlTableRow rowNegativeNDtls;
        protected System.Web.UI.HtmlControls.HtmlTable pnlNegativeNDtls;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkNegativeNomination;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNegativeNRemark;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdViewreport;
        protected System.Web.UI.HtmlControls.HtmlInputHidden ExportType;
        protected System.Web.UI.HtmlControls.HtmlInputHidden RptXml;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdKYCCompliance;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBankAcctNoChkMsg;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientMode;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkIPVPerformed;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optActualIPV;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optWebCamIPV;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdViewIPV;
        protected System.Web.UI.WebControls.CheckBoxList ChkSpecialAcct;
        protected System.Web.UI.HtmlControls.HtmlSelect lstGroup;
        protected System.Web.UI.HtmlControls.HtmlSelect lstCompression;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSignPDFDigitally;
        protected System.Web.UI.HtmlControls.HtmlSelect lstReportFormat;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkEncPDFWithPWD;
        protected System.Web.UI.HtmlControls.HtmlTable tblPMLA;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkStaffAcct;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkHouseAcct;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSuspBackground;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCircTrading;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkAcctClosetoEstablishEntities;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkOthers;
        protected System.Web.UI.HtmlControls.HtmlTextArea txtPMLARemarks;
        protected System.Web.UI.HtmlControls.HtmlInputText txtIFSC;
        protected System.Web.UI.HtmlControls.HtmlTable tbEmailDetails;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnEmailSupport;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSeniorCitizenAge;
        protected System.Web.UI.WebControls.Label lblSigFilePath;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkBoSettFlag;
        protected System.Web.UI.HtmlControls.HtmlSelect lstLanguageCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtFranchiseCode;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdFranchise;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ChkFirstHldrPanExemption;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ChkSecHldrPanExemption;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ChkThirdHldrPanExemption;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkBSDA;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkRGESS;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkStandingPledge;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkEmailRTA;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAadharIdFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAadharIdSecondHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAadharIdThirdHolder;
        protected System.Web.UI.HtmlControls.HtmlTableRow trCBSDetails;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCustIdFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCustIdSecondHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCustIdThirdHolder;
        protected System.Web.UI.HtmlControls.HtmlSelect lstAnnualReportFlag;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTradingId;
        //protected System.Web.UI.HtmlControls.HtmlInputText txtHldrAddPhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNG_title;
        protected System.Web.UI.HtmlControls.HtmlInputText txtMinorNomGrdTitle;
        protected System.Web.UI.HtmlControls.HtmlInputText Text2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCustomerRemark;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkNomineeAddress;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianAccType;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianFrtName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianMidName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianLstName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianAdd1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianAdd2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianAdd3;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianCity;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianPIN;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianCountry;
        //protected System.Web.UI.HtmlControls.HtmlSelect lstGardianPhnInd;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianPhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianFax;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkGardianAddress;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianTitle;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianSuffx;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNomineeSuffx;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnProduct;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkTrustSupport;
        protected System.Web.UI.HtmlControls.HtmlTable tblCMIDs;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdCMIDs;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefCMIDs;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNPAN;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNUID;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNGEmail;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton chkDisBookLater;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton chkDisBookNow;
        //protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFATCACitizenShip;
        //protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFATCAGreenCard;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFATCAIncome;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optHighRisk;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optMediumRisk;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optLowRisk;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ChkEStatement;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkMentalDisFlag;
        //protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCASFlag;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlCASMode;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlCASFlag;
        protected System.Web.UI.WebControls.DropDownList ddlFirstHolderMobileRelation;
        protected System.Web.UI.WebControls.DropDownList ddlFirstHolderEmailRelation;
        protected System.Web.UI.WebControls.TextBox txtFirstHolderMobileName;
        protected System.Web.UI.WebControls.TextBox txtFirstHolderEmailName;
        protected System.Web.UI.WebControls.TextBox txtFirstHolderMobilePAN;
        protected System.Web.UI.WebControls.TextBox txtFirstHolderEmailPAN;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFstFamilyFlagMobile;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFstFamilyFlagEmail;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDuplicateEmailMobileMsg;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCustodianEmailId;
        protected System.Web.UI.HtmlControls.HtmlInputText txtReceiptDate;
        protected System.Web.UI.HtmlControls.HtmlSelect lstBonafideFlag;
        //Added By Chandani
        protected System.Web.UI.HtmlControls.HtmlSelect ddlOtherBankAcctType;
        protected System.Web.UI.WebControls.TextBox txtSharePercentage;
        protected System.Web.UI.WebControls.TextBox txtOtherBankAcctNo;
        protected System.Web.UI.WebControls.TextBox txtOtherBankCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtOtherBankName;
        protected System.Web.UI.WebControls.TextBox txtOtherClientId;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkResidualSecuritiesFlag;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlNomineeGuardianRelationship;
        protected System.Data.DataView oNGRelations;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlSecNomineeOtherBankAcctType;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlThirdNomineeOtherBankAcctType;
        protected System.Web.UI.HtmlControls.HtmlSelect lstSecNomineeRelationshipCode;
        protected System.Data.DataView oSecNomineeRelations;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlThirdNomineeRelationshipCode;
        protected System.Data.DataView oThirdNomineeRelations;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlSecNomineeGuardianRelationship;
        protected System.Data.DataView oSecgrdnRelations;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlThirdNomineeGuardianRelationship;
        protected System.Data.DataView oThirdgrdnRelations;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeTitle;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeFirstName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeMiddleName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeLastName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeSuffix;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeAddress1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeAddress2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeAddress3;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeCity;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineePin;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeCountry;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeEmailId;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeFax;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineePan;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeUid;
        protected System.Web.UI.WebControls.TextBox txtSecNomineeOtherBankAcctNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeOtherBankName;
        protected System.Web.UI.WebControls.TextBox txtSecNomineeOtherBankCode;
        protected System.Web.UI.WebControls.TextBox txtSecNomineeOtherClientId;
        protected System.Web.UI.WebControls.TextBox txtSecNomineeSharePercentage;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeGuardianTitle;
        protected System.Web.UI.WebControls.TextBox txtSecNomineeGuardianFirstName;
        protected System.Web.UI.WebControls.TextBox txtSecNomineeGuardianMiddleName;
        protected System.Web.UI.WebControls.TextBox txtSecNomineeGuardianLastName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeGuardianSuffix;
        protected System.Web.UI.WebControls.TextBox txtSecNomineeGuardianAddress1;
        protected System.Web.UI.WebControls.TextBox txtSecNomineeGuardianAddress2;
        protected System.Web.UI.WebControls.TextBox txtSecNomineeGuardianAddress3;
        protected System.Web.UI.WebControls.TextBox txtSecNomineeGuardianCity;
        protected System.Web.UI.WebControls.TextBox txtSecNomineeGuardianPin;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeGuardianState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeGuardianCountry;
        //protected System.Web.UI.HtmlControls.HtmlSelect ddlSecNomineePhoneIndicator;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdSecNomineeOtherBankSearch;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecNomineeResidualSecuritiesFlag;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecNomineeIsMinor;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineePhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeDob;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeTitle;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeFirstName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeMiddleName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeLastName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeSuffix;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeAddress1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeAddress2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeAddress3;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeCity;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineePin;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeCountry;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeEmailId;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeFax;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineePan;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeUid;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeOtherBankAcctNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeOtherBankName;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeOtherBankCode;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeOtherClientId;
        protected System.Web.UI.WebControls.TextBox txtThirdNomineeSharePercentage;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThrdNomineeGuardianTitle;
        protected System.Web.UI.WebControls.TextBox txtThrdNomineeGuardianFirstName;
        protected System.Web.UI.WebControls.TextBox txtThrdNomineeGuardianMiddleName;
        protected System.Web.UI.WebControls.TextBox txtThrdNomineeGuardianLastName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThrdNomineeGuardianSuffix;
        protected System.Web.UI.WebControls.TextBox txtThrdNomineeGuardianAddress1;
        protected System.Web.UI.WebControls.TextBox txtThrdNomineeGuardianAddress2;
        protected System.Web.UI.WebControls.TextBox txtThrdNomineeGuardianAddress3;
        protected System.Web.UI.WebControls.TextBox txtThrdNomineeGuardianCity;
        protected System.Web.UI.WebControls.TextBox txtThrdNomineeGuardianPin;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThrdNomineeGuardianState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThrdNomineeGuardianCountry;
        //protected System.Web.UI.HtmlControls.HtmlSelect ddlThirdNomineePhoneIndicator;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdThirdNomineeOtherBankSearch;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThirdNomineeResidualSecuritiesFlag;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThirdNomineeIsMinor;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineePhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtMinorNomGrdSuffx;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeDob;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optNomineeTable1;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optNomineeTable2;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optNomineeTable3;
        protected System.Web.UI.HtmlControls.HtmlSelect lstSecHldrAnnualIncome;
        protected System.Web.UI.HtmlControls.HtmlSelect lstThrdHldrAnnualIncome;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecMobileNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdMobileNo;
        protected System.Web.UI.HtmlControls.HtmlSelect cmbAddressesSameAs1;
        protected System.Web.UI.HtmlControls.HtmlSelect cmbAddressesSameAs2;
        protected System.Web.UI.HtmlControls.HtmlSelect cmbAddressesSameAs3;
        protected System.Web.UI.HtmlControls.HtmlSelect lstGrdRelationshipCode;
        protected System.Data.DataView oGRDRelations;

        //Added By Chandni on 11-1-2017
        protected System.Web.UI.WebControls.TextBox txtFatcaCountryofBirth;
        protected System.Web.UI.WebControls.TextBox txtFatcaPlaceofBirth;
        protected System.Web.UI.WebControls.TextBox txtTINCountry;
        protected System.Web.UI.WebControls.TextBox txtTINNo;
        protected System.Web.UI.WebControls.TextBox txtTINType;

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
        protected System.Web.UI.HtmlControls.HtmlInputText txt1stHldGSTIN;
        protected System.Data.DataView oDVGSTState;
        protected System.Web.UI.WebControls.DropDownList ddlState;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdOtherBankSearch;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecNGAddress;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThrdNGAddress;
        protected System.Web.UI.HtmlControls.HtmlInputText txtState;
        public string QryStringClientMode = "";
        bool MaskedFields = false;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFirstHoldAadharVerify;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecHoldAadharVerify;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThrdHoldAadharVerify;

        protected System.Web.UI.HtmlControls.HtmlInputText txtKYCRefNo1;
        protected System.Web.UI.HtmlControls.HtmlInputText txtKYCRefNo2;
        protected System.Web.UI.HtmlControls.HtmlInputText txtKYCRefNo3;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAadharVaultRefFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAadharVaultRefSecHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAadharVaultRefThirdHolder;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNAadharRefNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeAadharRefNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeAadharRefNo;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenSecondHolder;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenThirdHolder;

        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenFirstNominee;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenSecondNominee;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenThirdNominee;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharSecondHolder;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharThirdHolder;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharFirstNominee;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharSecondNominee;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadharThirdNominee;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrenttab;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrentNom;
        //Added By chandni
        protected System.Web.UI.HtmlControls.HtmlInputText txtISDCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecPhISDCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFirstHolderCountryISOCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFirstNomineeCountryISOCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSecNomineeCountryISOCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnThirdNomineeCountryISOCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFirstMinorNomGuarCountryISOCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSecMinorNomGuarCountryISOCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnThirdMinorNomGuarCountryISOCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFirstHolGuarCountryISOCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecHoldISDCodePhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdHoldISDCodePhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecHoldISDCodeMobile;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdHoldISDCodeMobile;
        protected System.Web.UI.HtmlControls.HtmlInputText txtFirstNomineeISDCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeISDCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeISDCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGardianISDCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtFirstNomineeGuarISDCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeGuarISDCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeGuarISDCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtFirstNomineeGuarPhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecNomineeGuarPhone;
        protected System.Web.UI.HtmlControls.HtmlInputText txtThirdNomineeGuarPhone;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNRILocalCountryISOCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNRIForeignCountryISOCode;
        //Added by kajal
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFirstHoldCitySeqNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSecHoldCitySeqNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnThrdHoldCitySeqNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFrstNomCitySeqNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSecNomCitySeqNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnThrdNomCitySeqNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFrstNomGuarCitySeqNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSecNomGuarCitySeqNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnThrdNomGuarCitySeqNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnGuardianCitySeqNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNRILCitySeqNo;

        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFirstHoldStateIsoCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFrstNomStateIsoCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSecNomStateIsoCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnThrdNomStateIsoCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFrstNomGuarStateIsoCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSecNomGuarStateIsoCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnThrdNomGuarStateIsoCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnGuardianStateIsoCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNRILStateIsoCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtHldrSecondaryEmail;
        //protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSmartCityFlag;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlHldrCity;
        //protected System.Web.UI.WebControls.DropDownList ddlHldrCity;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlNRILCity;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlGardianCity;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlNGCity;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlSecNomineeCity;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlThirdNomineeCity;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlMinorNomGrdAdd4;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlSecNomineeGuardianCity;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlThrdNomineeGuardianCity;

        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHldrCity;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSecAddrCity;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnThrdAddrCity;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnGardianCity;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNRILCity;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNGCity;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSecNomineeCity;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnThirdNomineeCity;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnMinorNomGrdAdd4;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSecNomineeGuardianCity;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnThrdNomineeGuardianCity;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnCityHlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnSecAddrCity;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnThrdAddrCity;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGardianCity;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnNRILCity;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnNGCity;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnSecNomineeCity;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnThirdNomineeCity;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnMinorNomGrdAdd4;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnSecNomineeGuardianCity;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnThrdNomineeGuardianCity;
        //End


        public const string DP_IBL = "13029500";
        protected System.Web.UI.HtmlControls.HtmlInputButton btnCountryHlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnISDHlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnSecPhISDHlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnISDSecHPhonelist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnISDThirdHPhonelist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnISDSecHMobilelist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnISDThirdHMobilelist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnCountryFirstNomineelist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnISDFirstNomineePhoneHlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnCountryFirstMinorNomlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton Button2;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnISDFirstNomineeGuarPhoneHlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGardianCountryHlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton Button3;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnISDGardianPhoneHlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnCountrySecNomineelist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnISDSecNomineePhoneHlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnCountrySecNomineeGuarlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnISDSecNomineeGuarPhoneHlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnCountryThirdNomineelist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnISDThirdNomineePhoneHlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnCountryThrdNomineeGuarlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnISDThirdNomineeGuarPhoneHlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnNRILCountryHlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnNRIFCountryHlist;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkNonVoluntaryBSDA;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnVoluntaryNonBSDA;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnUccRefUccId;
        public const string DP_Kotak = "12025100";

        string isAadharRefForCosmos = "";

        private void Page_Load(object sender, System.EventArgs e)
        {
            try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Start Page_Load of" + this.Page.ToString()); }
            catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), "", this.Page.ToString(), "Start Page_Load of" + this.Page.ToString()); }
            this.hdnBranch.Attributes.Add("onchange", "hdnBranch_onChange()");

            #region Default value set 
            string script = "";
            string sXMLdefaults = "";
            try
            {

                //*LOAD DEFAULT VALUE XML FOR THE PAGE*/
                System.Xml.XmlDocument XmlDefault = new XmlDocument();
                string file = Request.PhysicalApplicationPath + "CDSL/Resources/XML/DefaultValues.xml";

                XmlDefault.Load(file);
                XmlNodeList DefaultList = XmlDefault.GetElementsByTagName("CLI_SimpleAcct_MPOA");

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
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), ex.Message);
                script += "<xml id='XMLDefaultValues'>";
                script += "<CLI_SimpleAcct_MPOA>";
                script += "<CONTROL>";
                script += "<NAME>NONE</NAME>";
                script += "<VALUE>NONE</VALUE>";
                script += "<TYPE>SELECT</TYPE>";
                script += "</CONTROL>";
                script += "</CLI_SimpleAcct_MPOA>";
                script += "</xml>";
            }
            finally
            {
                this.RegisterClientScriptBlock("xmlDefaultValues", script);
            }
            #endregion
            format = new System.Globalization.CultureInfo("en-GB", true);
            #region connection and user session 
            oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString()
                , Application["SYS_DATABASE"].ToString());
            oCdslConnMngr = new eDPBOS.ConnectionManager(Application["CDSL_DB_SERVER"].ToString()
                , Application["CDSL_DATABASE"].ToString());
            //oConnMngr = new ConnectionManager();			
            oUserSession = (eDPBOS.UserSession)Session["USER_SESSION"];
            oConnMngr.ClearError();
            if (oUserSession == null)
            {
                ///this.lblMessage.Text  = " Session expired.<br>";
                ///this.lblMessage.Text += "<a href=\"./core/login.aspx?ERR=SESSION TIMEOUT&UID=\">Login again</a>";								
                bSessionExpired = true;
                return;
            }
            oConn = oConnMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());
            oCdslCon = oCdslConnMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());

            eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
            oUser.DataConnection = this.oConn;
            oUser.Initilize();
            if (!oUser.UpdateUserSession(ref oUserSession))
                Session["USER_SESSION"] = oUserSession;
            ///lblMessage.Text = "";

            //oConn = oConnMngr.GetDefaultDBConnection();
            //oNsdlCon = oNsdlConnMngr.GetDefaultDBConnection(); 

            if (oConn == null)
            {
                ///lblMessage.Text = oConnMngr.GetLastError();				
                oConnMngr.ReleaseDBConnection();
                return;
            }
            if (oCdslCon == null)
            {
                ///lblMessage.Text = oNsdlConnMngr.GetLastError();				
                oCdslConnMngr.ReleaseDBConnection();
                return;
            }

            #endregion
            renderXMLAcctType();
            renderXMLProducts();

            eDPBOS.CDSL.CDSLBOMaster boMstr = new CDSLBOMaster();
            boMstr.ConnCdsl = this.oCdslCon;
            boMstr.Initialize();
            hdnSeniorCitizenAge.Value = boMstr.getKeyValue("SENIOR_CITIZEN_AGE_IN_DAYS").Trim();
            isAadharRefForCosmos = boMstr.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");

            if (Request.QueryString["CLIENT_MODE"] != null)
            {
                // Get Client Mode.
                QryStringClientMode = Request.QueryString["CLIENT_MODE"];
                this.hdnClientMode.Value = Request.QueryString["CLIENT_MODE"].ToString().Trim();

                sClient_Mode = Request.QueryString["CLIENT_MODE"];
                sClient_Mode = sClient_Mode.Substring(sClient_Mode.LastIndexOf("_") + 1, ((sClient_Mode.Length - 1) - sClient_Mode.LastIndexOf("_")));

                AccountManager acMngr = new AccountManager();
                acMngr.ConnCdsl = this.oCdslCon;

                string AccountId = Request.QueryString["ACCT_ID"];

                /* chage to Delete Cancle Accounts from Tmp Tables */
                if (sClient_Mode == "EXST")
                {
                    CDSLSimpleAcct oCDSLSimple = new CDSLSimpleAcct();
                    oCDSLSimple.ConnCdsl = this.oCdslCon;
                    oCDSLSimple.AcctID = AccountId;
                    oCDSLSimple.UpdateCancelledAccts();
                }
                if (acMngr.IsClientInTempTable(AccountId))
                    sClient_Mode = "NEW";
                else
                    sClient_Mode = "EXST";
            }
            else
                sClient_Mode = "NEW";

            cmdViewreport.Disabled = true;


            if (!Page.IsPostBack)
            {
                if (Request.QueryString["OP_ID"] != null)
                {
                    if (Request.QueryString["OP_ID"] == "DefVal")
                        this.hdnCommand.Value = "DefVal";
                    else if (Request.QueryString["CLIENT_MODE"] == "MODIFY_EXST" || Request.QueryString["CLIENT_MODE"] == "MODIFY_NEW" || Request.QueryString["OP_ID"] == "MODIFY")
                        this.hdnCommand.Value = "MODIFY";
                    else if (Request.QueryString["CLIENT_MODE"] == "VIEW_EXST" || Request.QueryString["CLIENT_MODE"] == "VIEW_NEW" || Request.QueryString["OP_ID"] == "VIEW")
                        this.hdnCommand.Value = "VIEW";
                }
                else
                {
                    this.hdnCommand.Value = "ADD";
                }
                string DPId = GetDPID();
                AccountManager oAM = new AccountManager();
                oAM.dataConnection = this.oConn;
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
                if (listBind(this.hdnCommand.Value))
                {
                    eDPBOS.CDSL.DPInfo oDPInfo = new CDSL.DPInfo();
                    oDPInfo = boMstr.GetDPDetails();
                    this.txtPOASetUpdate.Value = oDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
                    this.txtPOAFromDate.Value = oDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
                    string sAcctId = Request.QueryString["ACCT_ID"];

                    this.chkWarnings.Style["display"] = "none";
                    this.lblWarnigs.Style["display"] = "none";
                    this.chkWarnings.Checked = false;


                    if (sAcctId != null)
                        this.hdnSelectedItem.Value = sAcctId;
                    else
                        this.hdnSelectedItem.Value = "0";
                    this.hdnSessionUser.Value = oUserSession.UserId;
                    this.cmdSaveDefaultValues.Visible = false;
                    this.cmdClr.Visible = false;
                    this.lstNomineeRelation.SelectedIndex = this.lstNomineeRelation.Items.IndexOf(this.lstNomineeRelation.Items[0]);
                    //   this.ddlNomineeGuardianRelationship.SelectedIndex = this.ddlNomineeGuardianRelationship.Items.IndexOf(this.ddlNomineeGuardianRelationship.Items[0]);
                    // this.lstSecNomineeRelationshipCode.SelectedIndex = this.lstSecNomineeRelationshipCode.Items.IndexOf(this.lstSecNomineeRelationshipCode.Items[0]);
                    //  this.ddlThirdNomineeRelationshipCode.SelectedIndex = this.ddlThirdNomineeRelationshipCode.Items.IndexOf(this.ddlThirdNomineeRelationshipCode.Items[0]);
                    //  this.ddlSecNomineeGuardianRelationship.SelectedIndex = this.ddlSecNomineeGuardianRelationship.Items.IndexOf(this.ddlSecNomineeGuardianRelationship.Items[0]);
                    //   this.ddlThirdNomineeGuardianRelationship.SelectedIndex = this.ddlThirdNomineeGuardianRelationship.Items.IndexOf(this.ddlThirdNomineeGuardianRelationship.Items[0]);
                    // Get BOStatus.
                    string sBoStatus = "";
                    if (Request.QueryString["STATUS"] != null)
                    {
                        sBoStatus = Request.QueryString["STATUS"];
                    }
                    if (sBoStatus == null || sBoStatus.Trim() == "")
                        sBoStatus = "0";
                    this.hdbBoStatus.Value = sBoStatus;
                    // End.

                    switch (this.hdnCommand.Value.Trim().Trim())
                    {
                        case "ADD":
                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults =true </script>");
                            this.lblMsg.Text = "[Add new account]";
                            this.cmdAddNew.Style["display"] = "inline";
                            this.cmdUserAccount.Style["display"] = "none";
                            this.cmdNomineeChange.Style["display"] = "none";
                            this.pnlCDASInfo.Style["display"] = "none";
                            break;
                        case "MODIFY":
                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults = false </script>");
                            if (fillForm(this.hdnSelectedItem.Value.Trim().Trim()))
                                this.lblMsg.Text = "[Modify details for   :" + this.hdnSelectedItem.Value.Trim() + "]";
                            else
                                this.lblMsg.Text = "[Error loading details :" + this.lastError + "]";
                            this.cmdSaveCopy.Value = "Update";
                            this.cmdSaveCopy.Attributes["accessKey"] = "U";
                            //this.imgClientSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=CLIENT&amp;IMAGE_NO=1";		
                            //this.imgPoaSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=POA&amp;IMAGE_NO=1";		
                            this.cmdAddNew.Style["display"] = "none";
                            this.cmdUserAccount.Style["display"] = "inline";
                            if (this.txtStatus.Value.Trim().Trim() != "")
                                this.pnlCDASInfo.Style["display"] = "inline";
                            else
                                this.pnlCDASInfo.Style["display"] = "none";

                            break;
                        case "VIEW":
                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults = false </script>");
                            if (fillForm(this.hdnSelectedItem.Value.Trim().Trim()))
                                this.lblMsg.Text = "[View details for  " + this.hdnSelectedItem.Value.Trim() + "]";
                            else
                                this.lblMsg.Text = "[Error loading details :" + this.lastError + "]";
                            LockComponents();
                            //this.imgClientSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=CLIENT&amp;IMAGE_NO=1";		
                            //this.imgPoaSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=POA&amp;IMAGE_NO=1";		
                            this.cmdSaveCopy.Style["display"] = "none";
                            this.cmdAddNew.Style["display"] = "none";
                            this.cmdUserAccount.Style["display"] = "inline";
                            this.cmdNomineeChange.Style["display"] = "none";
                            if (this.txtStatus.Value.Trim().Trim() != "")
                                this.pnlCDASInfo.Style["display"] = "inline";
                            else
                                this.pnlCDASInfo.Style["display"] = "none";
                            break;
                        case "DefVal":
                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults =true </script>");
                            this.lblMsg.Text = "[Add new account]";
                            this.cmdAddNew.Style["display"] = "inline";
                            this.cmdUserAccount.Style["display"] = "none";
                            this.cmdNomineeChange.Style["display"] = "none";
                            this.cmdSaveCopy.Visible = false;
                            this.cmdAddNew.Visible = false;
                            this.cmdClr.Visible = true;
                            this.cmdSaveDefaultValues.Visible = true;

                            break;
                        default:

                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults = false </script>");
                            break;
                    }
                }
                else
                {
                    this.cmdSaveCopy.Style["display"] = "none";
                }
                //for navigate to kyc account opening
                string sOpId = Request.QueryString["OP_ID"];
                string client = Request.QueryString["CLIENT_MODE"];
                if (sOpId == null || sOpId == "")
                    sOpId = "VIEW";
                if (client == null || client == "")
                    client = "NEW";
                Session.Add("OP_ID", sOpId);
                Session.Add("STATUS", this.hdbBoStatus.Value);
                Session.Add("CLIENT_MODE", client);
                Session.Add("PAGE", "../CDSL/CLI_SimpleAcct_MPOA.aspx");
            }
            try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "End Page_Load of" + this.Page.ToString()); }
            catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), "", this.Page.ToString(), "End Page_Load of" + this.Page.ToString()); }
        }

        #region Web Form Designer generated code
        override protected void OnInit(EventArgs e)
        {
            //
            // CODEGEN: This call is required by the ASP.NET Web Form Designer.
            //
            InitializeComponent();
            base.OnInit(e);
        }

        private void Page_PreRender(object sender, System.EventArgs e)
        {
            if (bSessionExpired)
            {
                string sClientScript;
                sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT", sClientScript);
            }
        }
        private void Page_Unload(object sender, System.EventArgs e)
        {/*
            try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Start Page_Unload of" + this.Page.ToString()); }
            catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), "", this.Page.ToString(), "Start Page_Unload of" + this.Page.ToString()); }*/
            oCdslConnMngr.ReleaseDBConnection();
           /* try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "End Page_Unload of" + this.Page.ToString()); }
            catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), "", this.Page.ToString(), "End  Page_Unload of" + this.Page.ToString()); }*/
        }
        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            this.cmdUserAccount.Click += new System.EventHandler(this.cmdUserAccount_Click);
            this.cmdAddNew.Click += new System.EventHandler(this.cmdAddNew_Click);
            this.btnGetTokenFirstHolder.ServerClick += new System.EventHandler(this.btnGetTokenFirstHolder_ServerClick);
            this.btnGetAadharFirstHolder.ServerClick += new System.EventHandler(this.btnGetAadharFirstHolder_ServerClick);
            this.btnGetTokenSecondHolder.ServerClick += new System.EventHandler(this.btnGetTokenSecondHolder_ServerClick);
            this.btnGetTokenThirdHolder.ServerClick += new System.EventHandler(this.btnGetTokenThirdHolder_ServerClick);
            this.btnGetAadharSecondHolder.ServerClick += new System.EventHandler(this.btnGetAadharSecondHolder_ServerClick);
            this.btnGetAadharThirdHolder.ServerClick += new System.EventHandler(this.btnGetAadharThirdHolder_ServerClick);
            this.btnGetTokenFirstNominee.ServerClick += new System.EventHandler(this.btnGetTokenFirstNominee_ServerClick);
            this.btnGetAadharFirstNominee.ServerClick += new System.EventHandler(this.btnGetAadharFirstNominee_ServerClick);
            this.btnGetTokenSecondNominee.ServerClick += new System.EventHandler(this.btnGetTokenSecondNominee_ServerClick);
            this.btnGetAadharSecondNominee.ServerClick += new System.EventHandler(this.btnGetAadharSecondNominee_ServerClick);
            this.btnGetTokenThirdNominee.ServerClick += new System.EventHandler(this.btnGetTokenThirdNominee_ServerClick);
            this.btnGetAadharThirdNominee.ServerClick += new System.EventHandler(this.btnGetAadharThirdNominee_ServerClick);
            this.cmdSaveCopy.ServerClick += new System.EventHandler(this.cmdSaveCopy_ServerClick);
            this.Unload += new System.EventHandler(this.Page_Unload);
            this.Load += new System.EventHandler(this.Page_Load);
            this.PreRender += new System.EventHandler(this.Page_PreRender);

        }

        #endregion
        public string GetDPID()
        {
            try
            {
                String DPId = string.Empty;
                string strCom = "SELECT DP_ID FROM DP_INFO";
                SqlCommand oComm = new SqlCommand(strCom, this.oCdslCon);
                DPId = (oComm.ExecuteScalar().ToString());
                return DPId;
            }
            catch (Exception ex)
            {
                return ex.Message;
            }
        }
        #region private functions 	

        private bool LockComponents()
        {
            this.chkDivBankECS.Disabled = true;
            this.chkFaxIndemnity.Disabled = true;
            this.chkForeigner.Disabled = true;
            this.ChklstDocumentRecieved.Enabled = false;
            this.chkNomineeIsMinor.Disabled = true;
            this.chkNRI.Disabled = true;
            this.chkPOAOperateAcct.Disabled = true;
            this.chkRegisterOnly.Disabled = true;
            this.chkWaiver.Disabled = true;
            //this.cmdBankSearch.Style["display"]="none"  ;
            this.cmdBranchSearch.Style["display"] = "none";
            this.cmdChrgsBnkSearch.Style["display"] = "none";
            this.cmdCopyDetails.Style["display"] = "none";
            this.cmdDivBankSearch.Style["display"] = "none";
            this.cmdNomineeCancel.Style["display"] = "none";
            this.cmdNomineeChange.Style["display"] = "none";
            this.cmdNomineeDone.Style["display"] = "none";
            this.cmdRelSearch.Style["display"] = "none";
            this.cmdSaveCopy.Style["display"] = "none";
            this.cmdSearchGroup.Style["display"] = "none";
            this.lstAccntType.Disabled = true;
            this.lstAcctSubType.Disabled = true;
            this.txtGardianFrtName.Disabled = true;
            this.txtGardianMidName.Disabled = true;
            this.txtGardianLstName.Disabled = true;
            this.txtGardianAdd1.Disabled = true;
            this.txtGardianAdd2.Disabled = true;
            this.txtGardianAdd3.Disabled = true;
            this.txtGardianCity.Disabled = true;
            this.txtGardianPIN.Disabled = true;
            this.txtGardianState.Disabled = true;
            this.txtGardianCountry.Disabled = true;
            this.txtGardianISDCode.Disabled = true;

            //this.lstGardianPhnInd.Disabled = true ; 
            this.txtGardianPhone.Disabled = true;
            this.txtGardianFax.Disabled = true;
            //this.lstBankAcctType.Disabled = true ; 
            //this.lstBankCurrency.Disabled = true ; 
            this.lstChrBankAccntType.Disabled = true;
            this.lstDivBankAcctType.Disabled = true;
            this.lstDivBankCurrency.Disabled = true;
            this.lstGeograph.Disabled = true;
            //this.lstGrdAltPhnInd.Disabled = true ; 
            this.lstHldrAnnualIncome.Disabled = true;
            this.lstSecHldrAnnualIncome.Disabled = true;
            this.lstThrdHldrAnnualIncome.Disabled = true;
            this.lstHldrEducation.Disabled = true;
            this.lstHldrNationality.Disabled = true;
            this.lstHldrOccupation.Disabled = true;
            this.txtNatureOfBusiness.Disabled = true;
            this.lstHldrPriPhoneInd.Disabled = true;
            this.lstHldrSecPhoneInd.Disabled = true;
            this.lstHldrSex.Disabled = true;
            this.lstHldrTaxDedStat.Disabled = true;
            //this.lstNGPhnInd.Disabled = true ; 
            this.lstNomineeRelation.Disabled = true;
            this.lstNRIFAltPhoneInd.Disabled = true;
            this.lstNRIFPhoneInd.Disabled = true;
            this.lstNRILAltPhnInd.Disabled = true;
            this.lstNRILPhnInd.Disabled = true;
            this.lstPOAAltPhInd.Disabled = true;
            this.lstPOAPriPhInd.Disabled = true;
            this.lstProduct.Disabled = true;
            this.lstStmtFreq.Disabled = true;
            this.optBoth.Disabled = true;
            this.optCash.Disabled = true;
            this.optCheque.Disabled = true;
            this.optGuardian.Disabled = true;
            this.optNominee.Disabled = true;
            this.optPOABPA.Disabled = true;
            this.optPOAGPA.Disabled = true;
            this.chkRegisterOnly.Disabled = true;
            this.txtApplicationNumber.Disabled = true;
            //this.txtBankAcctNo.Disabled = true ;
            //this.txtBankCode.Disabled = true ;
            //this.txtBankName.Disabled = true ;
            this.txtBillScheme.Disabled = true;
            this.txtTradingId.Disabled = true;
            this.txtBranch.Disabled = true;
            this.txtCAddress1.Disabled = true;
            this.txtCAddress2.Disabled = true;
            this.txtCAddress3.Disabled = true;
            this.txtCAddress4.Disabled = true;
            this.txtCash.Disabled = true;
            this.txtCCntPerson.Disabled = true;
            this.txtCeMail.Disabled = true;
            this.txtCFAX.Disabled = true;
            this.txtChequeAmt.Disabled = true;
            this.txtChequeNo.Disabled = true;
            this.txtChrBankAccntNo.Disabled = true;
            this.txtChrBankCode.Disabled = true;
            this.txtChrBankMICR.Disabled = true;
            this.txtChrBankName.Disabled = true;
            this.txtCBnkBranchName.Disabled = true;
            this.txtCPhone.Disabled = true;
            this.txtCPIN.Disabled = true;
            this.txtDepositAmt.Disabled = true;
            this.txtDepositRcpt.Disabled = true;
            this.txtDivBankAccntNo.Disabled = true;
            this.txtDivBankCode.Disabled = true;
            this.txtDivBankName.Disabled = true;
            this.txtFees.Disabled = true;
            this.txtGrdAltPhn.Disabled = true;
            this.txtGrdITWard.Disabled = true;
            this.txtGrdPAN.Disabled = true;
            this.txtGrdUsrTxt1.Disabled = true;
            this.txtGrdUsrTxt2.Disabled = true;
            this.txtGrdUsrTxt3.Disabled = true;
            this.lstGrdRelationshipCode.Disabled = true;
            this.txtGroup.Disabled = true;
            this.hdnGroup.Disabled = true;
            this.txtHldrAddress1.Disabled = true;
            this.txtHldrAddress2.Disabled = true;
            this.txtHldrAddress3.Disabled = true;
            this.txtHldrCity.Disabled = true;
            this.txtHldrCountry.Disabled = true;
            this.txtHldrDOB.Disabled = true;
            this.txtHldrEmail.Disabled = true;
            this.txtHldrSecondaryEmail.Disabled = true;
            this.txtHldrFAX.Disabled = true;
            this.txtHldrFthrHsbName.Disabled = true;
            this.txtHldrITCrclPAN.Disabled = true;
            this.txtHldrLastName.Disabled = true;
            this.txtHldrMiddleName.Disabled = true;
            this.txtHldrName.Disabled = true;
            this.txtHldrPAN.Disabled = true;
            this.txtHldrPIN.Disabled = true;
            this.txtHldrPriPhone.Disabled = true;
            this.txtISDCode.Disabled = true;
            this.txtSecPhISDCode.Disabled = true;
            //this.txtHldrAddPhone.Disabled = true;
            this.txtHldrRBIAppDate.Disabled = true;
            this.txtHldrRBIRefNo.Disabled = true;
            this.txtHldrSecPhone.Disabled = true;
            this.ddlState.Enabled = false;
            this.txtState.Disabled = true;
            this.txtHldrSuffx.Disabled = true;
            this.txtHldrTitle.Disabled = true;
            this.txtNGAdd1.Disabled = true;
            this.txtNGAdd2.Disabled = true;
            this.txtNGAdd3.Disabled = true;
            this.txtNGCity.Disabled = true;
            this.txtNGCountry.Disabled = true;
            this.txtNGFax.Disabled = true;
            this.txtNUID.Disabled = true;
            this.txtNPAN.Disabled = true;
            this.txtNGEmail.Disabled = true;
            this.txtNG_title.Disabled = true;
            this.txtNGFrtName.Disabled = true;
            this.txtNGLstName.Disabled = true;
            this.txtNomineeSuffx.Disabled = true;
            this.txtNGMidName.Disabled = true;
            this.txtNGPhone.Disabled = true;
            this.txtFirstNomineeISDCode.Disabled = true;
            this.txtSecNomineeISDCode.Disabled = true;
            this.txtThirdNomineeISDCode.Disabled = true;
            this.txtFirstNomineeGuarISDCode.Disabled = true;
            this.txtSecNomineeGuarISDCode.Disabled = true;
            this.txtThirdNomineeGuarISDCode.Disabled = true;
            this.txtFirstNomineeGuarPhone.Disabled = true;
            this.txtSecNomineeGuarPhone.Disabled = true;
            this.txtThirdNomineeGuarPhone.Disabled = true;
            this.txtNGPIN.Disabled = true;
            this.txtNGState.Disabled = true;
            this.txtNomineeDOB.Disabled = true;
            this.txtNRIFAddress1.Disabled = true;
            this.txtNRIFAddress2.Disabled = true;
            this.txtNRIFAddress3.Disabled = true;
            this.txtNRIFAltPhone.Disabled = true;
            this.txtNRIFCity.Disabled = true;
            this.txtNRIFCountry.Disabled = true;
            this.txtNRIFFax.Disabled = true;
            this.txtNRIFPhone.Disabled = true;
            this.txtNRIFPIN.Disabled = true;
            this.txtNRIFState.Disabled = true;
            this.txtNRIFUserTxt1.Disabled = true;
            this.txtNRIFUserTxt2.Disabled = true;
            this.txtNRIFUserTxt3.Disabled = true;
            this.txtNRILAddress1.Disabled = true;
            this.txtNRILAddress2.Disabled = true;
            this.txtNRILAddress3.Disabled = true;
            this.txtNRILAltPhone.Disabled = true;
            this.txtNRILCity.Disabled = true;
            this.txtNRILCountry.Disabled = true;
            this.txtNRILFax.Disabled = true;
            this.txtNRILPhone.Disabled = true;
            this.txtNRILPin.Disabled = true;
            this.ddlNRILState.Enabled = false;
            this.txtNRILState.Disabled = true;
            this.txtNRILUsrTxt1.Disabled = true;
            this.txtNRILUsrTxt2.Disabled = true;
            this.txtNRILUsrTxt3.Disabled = true;
            //this.txtNRILEmail.Disabled = true;
            this.txtPaymentBankName.Disabled = true;
            this.txtPOAAddesss1.Disabled = true;
            this.txtPOAAddesss2.Disabled = true;
            this.txtPOAAddesss3.Disabled = true;
            this.txtPOAAltPh.Disabled = true;
            this.txtPOACity.Disabled = true;
            this.txtPOACountry.Disabled = true;
            this.txtPOAEmail.Disabled = true;
            this.txtPOAFAX.Disabled = true;
            this.txtPOAFHName.Disabled = true;
            this.txtPOAFirstName.Disabled = true;
            this.txtPOAFromDate.Disabled = true;
            this.txtPOAITCrWard.Disabled = true;
            this.txtPOALastName.Disabled = true;
            this.txtPOAMiddleName.Disabled = true;
            this.txtPOAPANGIR.Disabled = true;
            this.txtPOAPIN.Disabled = true;
            this.txtPOAPriPh.Disabled = true;
            this.txtPOARemark.Disabled = true;
            this.txtPOASetUpdate.Disabled = true;
            this.txtPOAState.Disabled = true;
            this.txtPOASuffix.Disabled = true;
            this.txtPOATitle.Disabled = true;
            this.txtPOAToDate.Disabled = true;
            this.txtPOAUsrTxt1.Disabled = true;
            this.txtPOAUsrTxt2.Disabled = true;
            this.txtPOAUsrTxt3.Disabled = true;
            this.txtRcptNo.Disabled = true;
            this.txtRelationId.Disabled = true;
            this.txtSecHldrCW.Disabled = true;
            this.txtSecHldrFHName.Disabled = true;
            this.txtSecHldrLstName.Disabled = true;
            this.txtSecHldrMidName.Disabled = true;
            this.txtSecHldrName.Disabled = true;
            this.txtSecHldrPAN.Disabled = true;
            this.txtSecHldrSuffx.Disabled = true;
            this.txtSecHldrTitle.Disabled = true;
            this.txtTrdHldrCW.Disabled = true;
            this.txtTrdHldrFHName.Disabled = true;
            this.txtTrdHldrLstName.Disabled = true;
            this.txtTrdHldrMidName.Disabled = true;
            this.txtTrdHldrName.Disabled = true;
            this.txtTrdHldrPAN.Disabled = true;
            this.txtTrdHldrSuffx.Disabled = true;
            this.txtTrdHldrTitle.Disabled = true;

            this.txtSecAddrBldg.Disabled = true;
            this.txtSecAddrStreet.Disabled = true;
            this.txtSecAddrLocality.Disabled = true;
            this.txtSecAddrCity.Disabled = true;
            this.txtSecAddrPin.Disabled = true;
            this.txtSecAddrPhone.Disabled = true;
            this.txtSecMobileNo.Disabled = true;

            this.txtSecHoldISDCodePhone.Disabled = true;
            this.txtThirdHoldISDCodePhone.Disabled = true;
            this.txtSecHoldISDCodeMobile.Disabled = true;
            this.txtThirdHoldISDCodeMobile.Disabled = true;

            this.txtSecAddrEmail.Disabled = true;

            this.txtThrdAddrBldg.Disabled = true;
            this.txtThrdAddrStreet.Disabled = true;
            this.txtThrdAddrLocality.Disabled = true;
            this.txtThrdAddrCity.Disabled = true;
            this.txtThrdAddrPin.Disabled = true;
            this.txtThrdAddrPhone.Disabled = true;
            this.txtThirdMobileNo.Disabled = true;

            this.txtThrdAddrEmail.Disabled = true;

            this.lstGroup.Disabled = true;
            this.lstCompression.Disabled = true;
            this.lstReportFormat.Disabled = true;
            this.chkSignPDFDigitally.Disabled = true;
            this.chkEncPDFWithPWD.Disabled = true;
            this.ChkSpecialAcct.Enabled = false;

            // PMLA Details
            this.chkStaffAcct.Disabled = true;
            this.chkHouseAcct.Disabled = true;
            this.chkSuspBackground.Disabled = true;
            this.chkCircTrading.Disabled = true;
            this.chkAcctClosetoEstablishEntities.Disabled = true;
            this.chkOthers.Disabled = true;
            this.txtPMLARemarks.Disabled = true;
            this.txtIFSC.Disabled = true;
            this.lstHldrEducation.Disabled = true;
            this.lstLanguageCode.Disabled = true;
            this.chkBoSettFlag.Disabled = true;
            this.txtFranchiseCode.Disabled = true;
            this.chkBSDA.Disabled = true;
            this.chkRGESS.Disabled = true;
            this.chkNonVoluntaryBSDA.Disabled = true;
            this.chkSMSFlag.Disabled = true;
            this.chkFstFamilyFlagMobile.Disabled = true;
            this.lstBonafideFlag.Disabled = true;
            this.chkFstFamilyFlagEmail.Disabled = true;
            this.ddlFirstHolderEmailRelation.Enabled = false;
            this.ddlFirstHolderMobileRelation.Enabled = false;
            this.txtFirstHolderEmailName.Enabled = false;
            this.txtFirstHolderMobileName.Enabled = false;
            this.txtFirstHolderEmailPAN.Enabled = false;
            this.txtFirstHolderMobilePAN.Enabled = false;
            this.chkStandingPledge.Disabled = true;
            this.chkEmailRTA.Disabled = true;
            this.lstAnnualReportFlag.Disabled = true;
            this.txtAadharIdFirstHolder.Disabled = true;
            this.txtAadharIdSecondHolder.Disabled = true;
            this.txtAadharIdThirdHolder.Disabled = true;
            this.txtCustIdFirstHolder.Disabled = true;
            this.txtCustIdSecondHolder.Disabled = true;
            this.chkFirstHoldAadharVerify.Disabled = true;
            this.chkSecHoldAadharVerify.Disabled = true;
            this.chkThrdHoldAadharVerify.Disabled = true;

            this.txtKYCRefNo1.Disabled = true;
            this.txtKYCRefNo2.Disabled = true;
            this.txtKYCRefNo3.Disabled = true;
            //this.txtAadharVaultRefFirstHolder.Disabled = true;
            this.txtAadharVaultRefSecHolder.Disabled = true;
            this.txtAadharVaultRefThirdHolder.Disabled = true;
            this.txtNAadharRefNo.Disabled = true;
            this.txtSecNomineeAadharRefNo.Disabled = true;
            this.txtThirdNomineeAadharRefNo.Disabled = true;
            this.txtCustIdThirdHolder.Disabled = true;
            this.txtCustomerRemark.Disabled = true;

            this.chkGetChargeBankDetails.Disabled = true;
            this.chkPermanentAddr.Disabled = true;
            this.optNGNone.Disabled = true;
            this.ChkFirstHldrPanExemption.Disabled = true;
            this.ChkSecHldrPanExemption.Disabled = true;
            this.ChkThirdHldrPanExemption.Disabled = true;
            this.txtNegativeNRemark.Disabled = true;
            this.cmdBillScheme.Disabled = true;
            this.chkIPVPerformed.Disabled = true;
            this.cmdKYCCompliance.Disabled = true;

            this.chkDisBookLater.Disabled = true;
            this.chkDisBookNow.Disabled = true;
            //this.chkFATCACitizenShip.Disabled = true;
            //this.chkFATCAGreenCard.Disabled = true;
            this.chkFATCAIncome.Disabled = true;
            this.txtFatcaCountryofBirth.Enabled = false;
            this.txtFatcaPlaceofBirth.Enabled = false;
            this.txtTINCountry.Enabled = false;
            this.txtTINNo.Enabled = false;
            this.txtTINType.Enabled = false;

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
            this.txt1stHldGSTIN.Disabled = true;
            this.optHighRisk.Disabled = true;
            this.optMediumRisk.Disabled = true;
            this.optLowRisk.Disabled = true;

            this.ChkEStatement.Disabled = true;
            this.ddlCASFlag.Disabled = true;
            this.ddlCASMode.Disabled = true;
            this.chkMentalDisFlag.Disabled = true;


            //added for View mode, Change for TRUST Support
            this.chkTrustSupport.Disabled = true;
            this.tblCMIDs.Disabled = true;
            this.cmdCMIDs.Disabled = true;
            this.txtReceiptDate.Disabled = true;
            this.txtCustodianEmailId.Disabled = true;


            //kajal to disable controls in view mode
            //btnCityHlist.Disabled = true;
            //btnSecAddrCity.Disabled = true;
            //btnThrdAddrCity.Disabled = true;
            //btnGardianCity.Disabled = true;
            //btnNRILCity.Disabled = true;
            //btnNRILCity.Disabled = true;
            //btnNGCity.Disabled = true;
            //btnSecNomineeCity.Disabled = true;
            //btnThirdNomineeCity.Disabled = true;
            //btnMinorNomGrdAdd4.Disabled = true;
            //btnSecNomineeGuardianCity.Disabled = true;
            //btnThrdNomineeGuardianCity.Disabled = true;
            this.txtSharePercentage.Enabled = false;
            this.txtOtherBankAcctNo.Enabled = false;
            this.txtOtherBankCode.Enabled = false;
            this.txtOtherBankName.Disabled = true;
            this.txtOtherClientId.Enabled = false;
            this.chkResidualSecuritiesFlag.Disabled = true;
            this.ddlOtherBankAcctType.Disabled = true;

            //2nd nominee
            this.txtSharePercentage.Enabled = false;
            this.chkResidualSecuritiesFlag.Disabled = true;
            this.txtOtherBankAcctNo.Enabled = false;
            this.ddlOtherBankAcctType.Disabled = true;
            this.txtOtherBankCode.Enabled = false;
            this.txtOtherBankName.Disabled = true;
            this.txtOtherClientId.Enabled = false;
            this.txtSecNomineeTitle.Disabled = true;
            this.txtSecNomineeFirstName.Disabled = true;
            this.txtSecNomineeMiddleName.Disabled = true;
            this.txtSecNomineeLastName.Disabled = true;
            this.txtSecNomineeSuffix.Disabled = true;
            this.txtSecNomineeDob.Disabled = true;
            this.chkSecNomineeIsMinor.Disabled = true;
            this.txtSecNomineeAddress1.Disabled = true;
            this.txtSecNomineeAddress2.Disabled = true;
            this.txtSecNomineeAddress3.Disabled = true;
            this.txtSecNomineeCity.Disabled = true;
            this.txtSecNomineeState.Disabled = true;
            this.txtSecNomineeCountry.Disabled = true;
            this.txtSecNomineePin.Disabled = true;
            //this.ddlSecNomineePhoneIndicator.Disabled = true;
            this.txtSecNomineePhone.Disabled = true;
            this.txtSecNomineeISDCode.Disabled = true;
            this.txtSecNomineeFax.Disabled = true;
            this.txtSecNomineeEmailId.Disabled = true;
            this.txtSecNomineePan.Disabled = true;
            this.lstSecNomineeRelationshipCode.Disabled = true;
            this.txtSecNomineeUid.Disabled = true;
            this.txtSecNomineeSharePercentage.Enabled = false;
            this.chkSecNomineeResidualSecuritiesFlag.Disabled = true;
            this.txtSecNomineeOtherBankAcctNo.Enabled = false;
            this.ddlSecNomineeOtherBankAcctType.Disabled = true;
            this.txtSecNomineeOtherBankCode.Enabled = false;
            this.txtSecNomineeOtherBankName.Disabled = true;
            this.txtSecNomineeOtherClientId.Enabled = false;
            //3rd nominee
            this.txtThirdNomineeTitle.Disabled = true;
            this.txtThirdNomineeFirstName.Disabled = true;
            this.txtThirdNomineeMiddleName.Disabled = true;
            this.txtThirdNomineeLastName.Disabled = true;
            this.txtThirdNomineeSuffix.Disabled = true;
            this.txtThirdNomineeDob.Disabled = true;
            this.chkThirdNomineeIsMinor.Disabled = true;
            this.txtThirdNomineeAddress1.Disabled = true;
            this.txtThirdNomineeAddress2.Disabled = true;
            this.txtThirdNomineeAddress3.Disabled = true;
            this.txtThirdNomineeCity.Disabled = true;
            this.txtThirdNomineeState.Disabled = true;
            this.txtThirdNomineeCountry.Disabled = true;
            this.txtThirdNomineePin.Disabled = true;
            //this.ddlThirdNomineePhoneIndicator.Disabled = true;
            this.txtThirdNomineePhone.Disabled = true;
            this.txtThirdNomineeISDCode.Disabled = true;
            this.txtThirdNomineeFax.Disabled = true;
            this.txtThirdNomineeEmailId.Disabled = true;
            this.txtThirdNomineePan.Disabled = true;
            this.ddlThirdNomineeRelationshipCode.Disabled = true;
            this.txtThirdNomineeUid.Disabled = true;
            this.txtThirdNomineeSharePercentage.Enabled = false;
            this.chkThirdNomineeResidualSecuritiesFlag.Disabled = true;
            this.txtThirdNomineeOtherBankAcctNo.Enabled = false;
            this.ddlThirdNomineeOtherBankAcctType.Disabled = true;
            this.txtThirdNomineeOtherBankCode.Enabled = false;
            this.txtThirdNomineeOtherBankName.Disabled = true;
            this.txtThirdNomineeOtherClientId.Enabled = false;
            this.ddlNomineeGuardianRelationship.Disabled = true;
            //2nd nominee gaurdian
            this.txtSecNomineeGuardianTitle.Disabled = true;
            this.txtSecNomineeGuardianFirstName.Enabled = false;
            this.txtSecNomineeGuardianMiddleName.Enabled = false;
            this.txtSecNomineeGuardianLastName.Enabled = false;
            this.txtSecNomineeGuardianSuffix.Disabled = true;
            this.txtSecNomineeGuardianAddress1.Enabled = false;
            this.txtSecNomineeGuardianAddress2.Enabled = false;
            this.txtSecNomineeGuardianAddress3.Enabled = false;
            this.txtSecNomineeGuardianCity.Enabled = false;
            this.txtSecNomineeGuardianState.Disabled = true;
            this.txtSecNomineeGuardianCountry.Disabled = true;
            this.txtSecNomineeGuardianPin.Enabled = false;
            this.ddlSecNomineeGuardianRelationship.Disabled = true;
            //3rd nominee gaurdian
            this.txtThrdNomineeGuardianTitle.Disabled = true;
            this.txtThrdNomineeGuardianFirstName.Enabled = false;
            this.txtThrdNomineeGuardianMiddleName.Enabled = false;
            this.txtThrdNomineeGuardianLastName.Enabled = false;
            this.txtThrdNomineeGuardianSuffix.Disabled = true;
            this.txtThrdNomineeGuardianAddress1.Enabled = false;
            this.txtThrdNomineeGuardianAddress2.Enabled = false;
            this.txtThrdNomineeGuardianAddress3.Enabled = false;
            this.txtThrdNomineeGuardianCity.Enabled = false;
            this.txtThrdNomineeGuardianState.Disabled = true;
            this.txtThrdNomineeGuardianCountry.Disabled = true;
            this.txtThrdNomineeGuardianPin.Enabled = false;
            this.ddlThirdNomineeGuardianRelationship.Disabled = true;
            this.txtMinorNomGrdTitle.Disabled = true;
            this.txtMinorNomGrdSuffx.Disabled = true;
            this.cmbAddressesSameAs1.Disabled = true;
            this.cmbAddressesSameAs2.Disabled = true;
            this.cmbAddressesSameAs3.Disabled = true;

            this.btnGetTokenFirstHolder.Disabled = true;
            this.btnGetTokenSecondHolder.Disabled = true;
            this.btnGetTokenThirdHolder.Disabled = true;
            this.btnGetTokenFirstNominee.Disabled = true;
            this.btnGetTokenSecondNominee.Disabled = true;
            this.btnGetTokenThirdNominee.Disabled = true;


            //end kajal
            return false;
        }
        private bool fillForm(string sAcctId)
        {
            try
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "fillForm() start");
                if (sAcctId == "" || sAcctId == "0") return true;

                CDSLSimpleAcct oAcct = new CDSLSimpleAcct(sAcctId);
                oAcct.ConnCdsl = this.oCdslCon;
                oAcct.ConnSys = this.oConn;
                int iTransactionStatus;

                AccountManager oAM = new AccountManager();
                oAM.dataConnection = this.oConn;

                if (Request.QueryString["CLIENT_MODE"] != null)
                {
                    sClient_Mode = Request.QueryString["CLIENT_MODE"];
                    sClient_Mode = sClient_Mode.Substring(sClient_Mode.LastIndexOf("_") + 1, ((sClient_Mode.Length - 1) - sClient_Mode.LastIndexOf("_")));

                }
                else
                    sClient_Mode = "NEW";

                sClient_Mode = sClient_Mode.Substring(sClient_Mode.LastIndexOf("_") + 1, ((sClient_Mode.Length - 1) - sClient_Mode.LastIndexOf("_")));

                AccountManager acMngr = new AccountManager();
                acMngr.ConnCdsl = this.oCdslCon;

                if (QryStringClientMode.ToUpper() == "VIEW_EXST")
                {
                    sClient_Mode = "EXST";
                }
                else
                {
                    if (acMngr.IsClientInTempTable(sAcctId))
                        sClient_Mode = "NEW";
                    else
                        sClient_Mode = "EXST";
                }
                if (sClient_Mode == "EXST")
                    iTransactionStatus = oAcct.GetTransactionStatus();
                else
                    iTransactionStatus = oAcct.GetTransactionStatusNew();

                if (AccountManager.STATE_REGISTERED_AT_BO != iTransactionStatus)
                    this.chkRegisterOnly.Disabled = true;

                if (!oAcct.Initialise())
                {
                    this.lastError = "[Coudn't Initialise component " + oAcct.GetLastError() + "]";
                    return false;
                }
                else
                {
                    oAcct.InitialiseNew();
                }
                oAcct.POAModule = "NEW";

                if (!oAcct.LoadDetails(sClient_Mode))
                {
                    this.lastError = "[Coudn't load component " + oAcct.GetLastError() + "]";
                    return false;
                }

                DateTime oTimeStamp = new DateTime();
                oTimeStamp = oAcct.LastModifiedOn;
                this.hdnPreviousTimeStamp.Value = oTimeStamp.ToString();
                this.txtApplicationNumber.Value = oAcct.ApplicationNumber;
                this.chkWaiver.Checked = oAcct.CreditWithoutCnfm;
                if (oAcct.BeneficiaryStatusCode != -1)
                {
                    this.txtStatus.Value = oAcct.GetBeneficiaryStatusDescription();
                    this.txtAcOpenDate.Value = oAcct.AcOpenDate == DateTime.MinValue ? "dd/mm/yyyy" : oAcct.AcOpenDate.ToString("dd/MM/yyyy");
                    this.txtAcCloseDate.Value = oAcct.AcCloseDate == DateTime.MinValue ? "dd/mm/yyyy" : oAcct.AcCloseDate.ToString("dd/MM/yyyy");
                }
                //this.lstNGPhnInd.SelectedIndex =  

                this.hdnBranch.Value = oAcct.BranchCode.Trim();
                this.lblStatus.Text = AccountManager.getAcctStatusDescription(oAcct.StatusCode);

                // load text values 
                AccountManager oAcctMngr = new AccountManager();
                oAcctMngr.ConnCdsl = this.oCdslCon;
                oAcctMngr.ConnSys = this.oConn;
                this.txtBranch.Value = oAcctMngr.getBranchName(oAcct.BranchCode);

                this.hdnGroup.Value = oAcct.Group;
                this.txtGroup.Value = oAcctMngr.getGroupName(oAcct.Group);

                this.txtGroup.Disabled = oAcct.IsGroupHead;
                this.hdnGroup.Disabled = oAcct.IsGroupHead;
                this.cmdSearchGroup.Disabled = oAcct.IsGroupHead;

                this.txtDivBankName.Value = oAcctMngr.getBankName(oAcct.Holder.DividentBankAccnt.BankCode, oAcct.IFSC);
                this.txtBankName.Value = oAcctMngr.getBankName(oAcct.Holder.Bank.BankCode, oAcct.IFSC);
                if (oAcct.NonVoluntaryBSDA != null && oAcct.NonVoluntaryBSDA.Trim() != "")
                    chkNonVoluntaryBSDA.Checked = (oAcct.NonVoluntaryBSDA == "Y");
                this.chkBSDA.Checked = (oAcct.BSDA == "Y");
                this.chkRGESS.Checked = (oAcct.RGESS == "Y");
                this.lstAnnualReportFlag.Value = oAcct.AnnualReportFlag;
                this.chkStandingPledge.Checked = (oAcct.PledgeSIFlag == "Y");
                this.chkEmailRTA.Checked = (oAcct.EmailRTA == "Y");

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
                //this.txtAadharIdFirstHolder.Value = oAcct.AadharIdFirstHolder;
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
                //this.txtAadharIdSecondHolder.Value = oAcct.AadharIdSecondHolder;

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
                //this.txtAadharIdThirdHolder.Value = oAcct.AadharIdThirdHolder;
                //end
                this.chkFirstHoldAadharVerify.Checked = oAcct.IsAadharVerifiedFirstHolder == "Y";
                this.chkSecHoldAadharVerify.Checked = oAcct.IsAadharVerifiedSecondHolder == "Y";
                this.chkThrdHoldAadharVerify.Checked = oAcct.IsAadharVerifiedThirdHolder == "Y";

                this.txtCustIdFirstHolder.Value = oAcct.CustIdFirstHolder;
                this.txtCustIdSecondHolder.Value = oAcct.CustIdSecondHolder;
                this.txtCustIdThirdHolder.Value = oAcct.CustIdThirdHolder;
                //KAJAL
                this.txtKYCRefNo1.Value = oAcct.KYCRefNoFirstHolder;
                this.txtKYCRefNo2.Value = oAcct.SecondHolder.KYCRefNo;
                this.txtKYCRefNo3.Value = oAcct.ThirdHolder.KYCRefNo;
                this.txtAadharVaultRefFirstHolder.Value = oAcct.AadharVaultRefFirstHolder;
                this.txtAadharVaultRefSecHolder.Value = oAcct.AadharVaultRefSecondHolder;
                this.txtAadharVaultRefThirdHolder.Value = oAcct.AadharVaultRefThirdHolder;
                //END
                this.txtCustomerRemark.Value = oAcct.CustomerRemark;
                if (oAcct.DATE_OF_RECEIPT != DateTime.MinValue)
                {
                    this.txtReceiptDate.Value = oAcct.DATE_OF_RECEIPT.ToString("dd/MM/yyyy");
                }
                else
                {
                    this.txtReceiptDate.Value = "dd/mm/yyyy";
                }
                this.txtCustodianEmailId.Value = oAcct.CUSTODIAN_EMAIL;

                if (oAcct.BranchCodeLocked)
                {
                    this.txtBranch.Disabled = true;
                    this.hdnBranch.Disabled = true;
                    this.cmdBranchSearch.Disabled = true;
                }
                if (oAcct.AccntTypeCodeLocked)
                {
                    this.lstAccntType.Disabled = true;
                    this.lstAccntType.Attributes["tabIndex"] = "-1";
                }

                if (oAcct.AccntSubTypeCodeLocked)
                {
                    this.lstAcctSubType.Disabled = true;
                    this.lstAcctSubType.Attributes["tabIndex"] = "-1";
                }
                if (oAcct.ProductCodeLocked)
                {
                    this.lstProduct.Disabled = true;
                    this.lstProduct.Attributes["tabIndex"] = "-1";
                }
                if (oAcct.CategoryCodeLocked) { }

                if (oAcct.GroupLocked)
                {
                    this.txtGroup.Disabled = true;
                    this.hdnGroup.Disabled = true;
                    this.txtGroup.Attributes["tabIndex"] = "-1";
                }
                if (oAcct.ApplicationNumberLocked) { }
                if (oAcct.ApplicationDateLocked) { }
                if (oAcct.BillRateCodeLocked)
                {
                    this.txtBillScheme.Disabled = true;
                    this.cmdBillScheme.Disabled = true;
                }
                if (oAcct.FaxIndemnityLocked)
                {
                    this.chkFaxIndemnity.Disabled = true;
                }
                if (oAcct.HolderLocked)
                {
                    this.cmdCopyDetails.Disabled = true;
                    this.txtHldrAddress1.Disabled = true;
                    this.txtHldrAddress2.Disabled = true;
                    this.txtHldrAddress3.Disabled = true;
                    this.txtHldrCity.Disabled = true;
                    this.txtHldrCountry.Disabled = true;
                    this.txtHldrDOB.Disabled = true;
                    this.txtHldrEmail.Disabled = true;
                    this.txtHldrSecondaryEmail.Disabled = true;
                    this.txtHldrFAX.Disabled = true;
                    this.txtHldrFthrHsbName.Disabled = true;
                    this.txtHldrITCrclPAN.Disabled = true;
                    this.txtHldrLastName.Disabled = true;
                    this.txtHldrMiddleName.Disabled = true;
                    this.txtHldrName.Disabled = true;
                    this.txtHldrPAN.Disabled = true;
                    this.txtHldrPIN.Disabled = true;
                    this.txtHldrPriPhone.Disabled = true;
                    this.txtISDCode.Disabled = true;
                    this.txtSecPhISDCode.Disabled = true;
                    //this.txtHldrAddPhone.Disabled = true;
                    this.txtHldrRBIAppDate.Disabled = true;
                    this.txtHldrRBIRefNo.Disabled = true;
                    this.txtHldrSecPhone.Disabled = true;
                    this.ddlState.Enabled = false;
                    this.txtState.Disabled = true;
                    this.txtHldrSuffx.Disabled = true;
                    this.txtHldrTitle.Disabled = true;
                    this.lstHldrOccupation.Disabled = true;
                    this.txtNatureOfBusiness.Disabled = true;
                    this.lstGeograph.Disabled = true;
                    this.lstHldrAnnualIncome.Disabled = true;

                    this.lstHldrEducation.Disabled = true;
                    this.lstHldrNationality.Disabled = true;
                    this.lstHldrOccupation.Disabled = true;
                    this.lstHldrPriPhoneInd.Disabled = true;
                    this.lstHldrSecPhoneInd.Disabled = true;
                    this.lstHldrSex.Disabled = true;
                    this.lstHldrTaxDedStat.Disabled = true;
                    // ADRESSES 				
                    // CORRESPONDANCE
                    this.txtCAddress1.Disabled = true;
                    this.txtCAddress2.Disabled = true;
                    this.txtCAddress3.Disabled = true;
                    this.txtCAddress4.Disabled = true;
                    this.txtCCntPerson.Disabled = true;
                    this.txtCFAX.Disabled = true;
                    this.txtCeMail.Disabled = true;
                    this.txtCPhone.Disabled = true;
                    this.txtCPIN.Disabled = true;
                    //LOCAL 
                    this.txtNRILAddress1.Disabled = true;
                    this.txtNRILAddress2.Disabled = true;
                    this.txtNRILAddress3.Disabled = true;
                    this.txtNRILPhone.Disabled = true;
                    this.txtNRILCity.Disabled = true;
                    this.ddlNRILState.Enabled = false;
                    this.txtNRILState.Disabled = true;
                    this.txtNRILCountry.Disabled = true;
                    this.txtNRILPin.Disabled = true;
                    this.txtNRILFax.Disabled = true;
                    this.txtNRIFUserTxt1.Disabled = true;
                    this.txtNRIFUserTxt2.Disabled = true;
                    this.txtNRIFUserTxt3.Disabled = true;
                    this.lstNRILAltPhnInd.Disabled = true;
                    this.lstNRILPhnInd.Disabled = true;
                    this.txtNRILAltPhone.Disabled = true;
                    this.txtNRILUsrTxt1.Disabled = true;
                    this.txtNRILUsrTxt2.Disabled = true;
                    this.txtNRILUsrTxt3.Disabled = true;
                    // this.txtNRILEmail.Disabled = true;


                    // FOREIGN

                    this.txtNRIFAddress1.Disabled = true;
                    this.txtNRIFAddress2.Disabled = true;
                    this.txtNRIFAddress3.Disabled = true;
                    this.txtNRIFPhone.Disabled = true;
                    this.txtNRIFCity.Disabled = true;
                    this.txtNRIFState.Disabled = true;
                    this.txtNRIFCountry.Disabled = true;
                    this.txtNRIFFax.Disabled = true;
                    this.txtNRIFState.Disabled = true;
                    this.txtNRIFUserTxt1.Disabled = true;
                    this.txtNRIFUserTxt2.Disabled = true;
                    this.txtNRIFUserTxt3.Disabled = true;
                    this.txtNRIFAltPhone.Disabled = true;
                    this.lstNRIFAltPhoneInd.Disabled = true;
                    this.lstNRIFPhoneInd.Disabled = true;


                }
                if (oAcct.POAHolderLocked)
                {

                    this.optPOABPA.Disabled = true;
                    this.optPOAGPA.Disabled = true;
                    this.chkPOAOperateAcct.Disabled = true;
                    this.lstPOAAltPhInd.Disabled = true;
                    this.lstPOAPriPhInd.Disabled = true;
                    this.txtPOAAddesss1.Disabled = true;
                    this.txtPOAAddesss2.Disabled = true;
                    this.txtPOAAddesss3.Disabled = true;
                    this.txtPOAAltPh.Disabled = true;
                    this.txtPOACity.Disabled = true;
                    this.txtPOACountry.Disabled = true;
                    this.txtPOAEmail.Disabled = true;
                    this.txtPOAFAX.Disabled = true;
                    this.txtPOAFHName.Disabled = true;
                    this.txtPOAFirstName.Disabled = true;
                    this.txtPOAFromDate.Disabled = true;
                    this.txtPOAITCrWard.Disabled = true;
                    this.txtPOALastName.Disabled = true;
                    this.txtPOAMiddleName.Disabled = true;
                    this.txtPOAPANGIR.Disabled = true;
                    this.txtPOAPIN.Disabled = true;
                    this.txtPOAPriPh.Disabled = true;
                    this.txtPOARemark.Disabled = true;
                    this.txtPOASetUpdate.Disabled = true;
                    this.txtPOAState.Disabled = true;
                    this.txtPOASuffix.Disabled = true;
                    this.txtPOATitle.Disabled = true;
                    this.txtPOAToDate.Disabled = true;
                    this.txtPOAUsrTxt1.Disabled = true;
                    this.txtPOAUsrTxt2.Disabled = true;
                    this.txtPOAUsrTxt3.Disabled = true;
                }
                if (oAcct.GuardianLocked || oAcct.NomineeLocked)
                {
                    this.optNGNone.Disabled = true;
                    this.chkNGAddress.Disabled = true;
                    this.txtGardianTitle.Disabled = true;
                    this.txtGardianFrtName.Disabled = true;
                    this.txtGardianMidName.Disabled = true;
                    this.txtGardianSuffx.Disabled = true;
                    this.txtGardianTitle.Disabled = true;
                    this.txtGardianAdd1.Disabled = true;
                    this.txtGardianAdd2.Disabled = true;
                    this.txtGardianAdd3.Disabled = true;
                    this.txtGardianCity.Disabled = true;
                    this.txtGardianPIN.Disabled = true;
                    this.txtGardianState.Disabled = true;
                    this.txtGardianCountry.Disabled = true;
                    this.txtGardianISDCode.Disabled = true;
                    //this.lstGardianPhnInd.Disabled = true;
                    this.txtGardianPhone.Disabled = true;
                    this.txtGardianFax.Disabled = true;
                }


                if (oAcct.NomineeLocked)
                {
                    this.optNGNone.Disabled = true;
                    this.txtNGAdd1.Disabled = true;
                    this.txtNGAdd2.Disabled = true;
                    this.txtNGAdd3.Disabled = true;
                    this.txtNGCity.Disabled = true;
                    this.txtNGCountry.Disabled = true;
                    this.txtNGFax.Disabled = true;
                    this.txtNUID.Disabled = true;
                    this.txtNPAN.Disabled = true;
                    this.txtNGEmail.Disabled = true;
                    this.txtNG_title.Disabled = true;
                    this.txtNGFrtName.Disabled = true;
                    this.txtNGLstName.Disabled = true;
                    this.txtNomineeSuffx.Disabled = true;
                    this.txtNGMidName.Disabled = true;
                    this.txtNGPhone.Disabled = true;
                    this.txtFirstNomineeISDCode.Disabled = true;
                    this.txtFirstNomineeGuarISDCode.Disabled = true;
                    this.txtSecNomineeGuarISDCode.Disabled = true;
                    this.txtThirdNomineeGuarISDCode.Disabled = true;
                    this.txtFirstNomineeGuarPhone.Disabled = true;
                    this.txtSecNomineeGuarPhone.Disabled = true;
                    this.txtThirdNomineeGuarPhone.Disabled = true;
                    this.txtNGPIN.Disabled = true;
                    this.txtNGState.Disabled = true;
                    //this.lstNGPhnInd.Disabled = true;
                    this.chkNomineeIsMinor.Disabled = true;
                    this.txtNomineeDOB.Disabled = true;
                    this.lstNomineeRelation.Disabled = true;
                    this.optNominee.Disabled = true;
                    this.optGuardian.Disabled = true;
                    this.cmdNomineeCancel.Disabled = true;
                    this.cmdNomineeChange.Disabled = true;
                    this.cmdNomineeDone.Disabled = true;

                    this.txtMinorNomGrdName.Enabled = false;
                    this.txtMinorNomGrdMiddleName.Enabled = false;
                    this.txtMinorNomGrdLastName.Enabled = false;
                    this.txtMinorNomGrdAdd1.Enabled = false;
                    this.txtMinorNomGrdAdd2.Enabled = false;
                    this.txtMinorNomGrdAdd3.Enabled = false;
                    this.txtMinorNomGrdAdd4.Enabled = false;
                    this.txtMinorNomGrdPIN.Enabled = false;
                    this.txtMinorNomGrdState.Disabled = true;
                    this.txtMinorNomGrdCountry.Disabled = true;
                    this.ddlNomineeGuardianRelationship.Disabled = true;
                    this.chkNomineeIsMinor.Disabled = true;

                }
                if (oAcct.GuardianLocked)
                {
                    this.optNGNone.Disabled = true;
                    this.txtGardianTitle.Disabled = true;
                    this.txtGardianFrtName.Disabled = true;
                    this.txtGardianMidName.Disabled = true;
                    this.txtGardianLstName.Disabled = true;
                    this.txtGardianSuffx.Disabled = true;
                    this.txtGardianAdd1.Disabled = true;
                    this.txtGardianAdd2.Disabled = true;
                    this.txtGardianAdd3.Disabled = true;
                    this.txtGardianCity.Disabled = true;
                    this.txtGardianPIN.Disabled = true;
                    this.txtGardianState.Disabled = true;
                    this.txtGardianCountry.Disabled = true;
                    this.txtGardianISDCode.Disabled = true;
                    //this.lstGardianPhnInd.Disabled = true;
                    this.txtGardianPhone.Disabled = true;
                    this.txtGardianFax.Disabled = true;
                    this.lstNRIFAltPhoneInd.Disabled = true;
                    this.txtGrdAltPhn.Disabled = true;
                    this.txtGrdPAN.Disabled = true;
                    this.txtGrdITWard.Disabled = true;
                    this.txtGrdUsrTxt1.Disabled = true;
                    this.txtGrdUsrTxt2.Disabled = true;
                    this.txtGrdUsrTxt3.Disabled = true;
                    this.optNominee.Disabled = true;
                    this.optGuardian.Disabled = true;
                    //this.lstGrdAltPhnInd.Disabled = true;
                }

                if (!oAcct.GuardianLocked || !oAcct.NomineeLocked)
                {
                    this.txtNGAdd1.Disabled = false;
                    this.txtNGAdd2.Disabled = false;
                    this.txtNGAdd3.Disabled = false;
                    this.txtNGCity.Disabled = false;
                    this.txtNGCountry.Disabled = false;
                    this.txtNGFax.Disabled = false;
                    this.txtNUID.Disabled = false;
                    this.txtNPAN.Disabled = false;
                    this.txtNGEmail.Disabled = false;
                    this.txtNG_title.Disabled = false;
                    this.txtNGFrtName.Disabled = false;
                    this.txtNGLstName.Disabled = false;
                    this.txtNomineeSuffx.Disabled = false;
                    this.txtNGMidName.Disabled = false;
                    this.txtNGPhone.Disabled = false;
                    this.txtFirstNomineeISDCode.Disabled = false;
                    this.txtFirstNomineeGuarISDCode.Disabled = false;
                    this.txtSecNomineeGuarISDCode.Disabled = false;
                    this.txtThirdNomineeGuarISDCode.Disabled = false;
                    this.txtFirstNomineeGuarPhone.Disabled = false;
                    this.txtSecNomineeGuarPhone.Disabled = false;
                    this.txtThirdNomineeGuarPhone.Disabled = false;
                    this.txtNGPIN.Disabled = false;
                    this.txtNGState.Disabled = false;
                    //this.lstNGPhnInd.Disabled = false;

                    this.txtGardianTitle.Disabled = false;
                    this.txtGardianFrtName.Disabled = false;
                    this.txtGardianMidName.Disabled = false;
                    this.txtGardianLstName.Disabled = false;
                    this.txtGardianSuffx.Disabled = false;
                    this.txtGardianAdd1.Disabled = false;
                    this.txtGardianAdd2.Disabled = false;
                    this.txtGardianAdd3.Disabled = false;
                    this.txtGardianCity.Disabled = false;
                    this.txtGardianPIN.Disabled = false;
                    this.txtGardianState.Disabled = false;
                    this.txtGardianCountry.Disabled = false;
                    this.txtGardianISDCode.Disabled = false;
                    //this.lstGardianPhnInd.Disabled = false;
                    this.txtGardianPhone.Disabled = false;
                    this.txtGardianFax.Disabled = false;
                }

                if (oAcct.SecondHolderLocked)
                {
                    this.txtSecHldrCW.Disabled = true;
                    this.txtSecHldrFHName.Disabled = true;
                    this.txtSecHldrLstName.Disabled = true;
                    this.txtSecHldrMidName.Disabled = true;
                    this.txtSecHldrName.Disabled = true;
                    this.txtSecHldrSuffx.Disabled = true;
                    this.txtSecHldrTitle.Disabled = true;
                    this.txtSecHldrPAN.Disabled = true;

                    this.txtSecAddrBldg.Disabled = true;
                    this.txtSecAddrStreet.Disabled = true;
                    this.txtSecAddrLocality.Disabled = true;
                    this.txtSecAddrCity.Disabled = true;
                    this.txtSecAddrPin.Disabled = true;
                    this.txtSecAddrPhone.Disabled = true;
                    this.txtSecMobileNo.Disabled = true;
                    this.txtSecHoldISDCodePhone.Disabled = true;
                    this.txtSecHoldISDCodeMobile.Disabled = true;
                    this.txtSecAddrEmail.Disabled = true;
                    this.lstSecHldrAnnualIncome.Disabled = true;

                }
                if (oAcct.ThirdHolderLocked)
                {
                    this.txtTrdHldrCW.Disabled = true;
                    this.txtTrdHldrFHName.Disabled = true;
                    this.txtTrdHldrLstName.Disabled = true;
                    this.txtTrdHldrMidName.Disabled = true;
                    this.txtTrdHldrName.Disabled = true;
                    this.txtTrdHldrSuffx.Disabled = true;
                    this.txtTrdHldrTitle.Disabled = true;
                    this.txtTrdHldrPAN.Disabled = true;

                    this.txtThrdAddrBldg.Disabled = true;
                    this.txtThrdAddrStreet.Disabled = true;
                    this.txtThrdAddrLocality.Disabled = true;
                    this.txtThrdAddrCity.Disabled = true;
                    this.txtThrdAddrPin.Disabled = true;
                    this.txtThrdAddrPhone.Disabled = true;
                    this.txtThirdMobileNo.Disabled = true;
                    this.txtThrdAddrEmail.Disabled = true;
                    this.lstThrdHldrAnnualIncome.Disabled = true;
                    this.txtThirdHoldISDCodePhone.Disabled = true;
                    this.txtThirdHoldISDCodeMobile.Disabled = true;

                }
                if (oAcct.CreditWithoutCnfmLocked)
                {
                    this.chkWaiver.Disabled = true;
                }
                if (oAcct.StatementFrequncyLocked)
                {
                    this.lstStmtFreq.Disabled = true;
                }
                if (oAcct.AccntStmtRequirementLocked)
                {
                    this.lstStmtFreq.Disabled = true;
                }
                if (oAcct.DividentBankLocked)
                {
                    this.txtDivBankAccntNo.Disabled = true;
                    this.txtDivBankCode.Disabled = true;
                    this.txtDivBankName.Disabled = true;
                    this.chkDivBankECS.Disabled = true;
                    this.lstDivBankAcctType.Disabled = true;
                    this.lstDivBankCurrency.Disabled = true;
                    this.cmdDivBankSearch.Disabled = true;

                    //this.txtBankAcctNo.Disabled =true ;  
                    //this.txtBankCode.Disabled =true ;  
                    //this.txtBankName.Disabled =true ;  
                    //this.lstBankAcctType.Disabled =true ;  
                    //this.lstBankCurrency.Disabled =true ; 
                    //this.cmdBankSearch.Disabled=true ;  

                }
                if (oAcct.ChargesBankLocked)
                {
                    this.txtChrBankAccntNo.Disabled = true;
                    this.txtChrBankCode.Disabled = true;
                    this.txtChrBankMICR.Disabled = true;
                    this.txtChrBankName.Disabled = true;
                    this.txtCBnkBranchName.Disabled = true;
                    this.lstChrBankAccntType.Disabled = true;
                    this.cmdChrgsBnkSearch.Disabled = true;

                }
                if (oAcct.OccupationLocked)
                {

                }
                if (oAcct.DocumentRecievedLocked)
                {
                    this.ChklstDocumentRecieved.Enabled = false;
                }

                if (oAcct.PaymentDetailsLocked)
                {
                    this.txtRcptNo.Disabled = true;
                    this.txtDepositAmt.Disabled = true;
                    this.txtDepositRcpt.Disabled = true;
                    this.txtFees.Disabled = true;
                    this.txtCash.Disabled = true;
                    this.txtPaymentBankName.Disabled = true;
                    this.txtChequeAmt.Disabled = true;
                    this.txtChequeNo.Disabled = true;
                    this.optBoth.Disabled = true;
                    this.optCash.Disabled = true;
                    this.optCheque.Disabled = true;
                }

                if (Request.QueryString["CLIENT_MODE"] == "MODIFY_EXST")
                {
                    this.lstAcctSubType.Disabled = true;
                    this.lstAcctSubType.Attributes["tabIndex"] = "-1";
                    this.lstAccntType.Disabled = true;
                    this.lstAccntType.Attributes["tabIndex"] = "-1";
                    this.lstProduct.Disabled = true;
                    this.lstProduct.Attributes["tabIndex"] = "-1";
                    this.txtHldrLastName.Disabled = true;
                    this.txtHldrMiddleName.Disabled = true;
                    this.txtHldrName.Disabled = true;
                    this.txtHldrSuffx.Disabled = true;
                    this.txtHldrTitle.Disabled = true;
                    this.txtSecHldrLstName.Disabled = true;
                    this.txtSecHldrMidName.Disabled = true;
                    this.txtSecHldrName.Disabled = true;
                    this.txtSecHldrSuffx.Disabled = true;
                    this.txtSecHldrTitle.Disabled = true;
                    this.txtTrdHldrLstName.Disabled = true;
                    this.txtTrdHldrMidName.Disabled = true;
                    this.txtTrdHldrName.Disabled = true;
                    this.txtTrdHldrSuffx.Disabled = true;
                    this.txtTrdHldrTitle.Disabled = true;
                    //				this.txtDivBankAccntNo.Disabled =false ;
                    //				this.txtDivBankCode.Disabled =false ;
                    //				this.txtDivBankName.Disabled =true ;					
                    //				this.lstDivBankAcctType.Disabled =false ; 
                    //				this.lstDivBankCurrency.Disabled =false ;
                    //				this.cmdDivBankSearch.Disabled =false; 				

                }


                string selectedItems = "";
                selectedItems = "<script> " + "\n" + "var accntType ;" + "\n"
                    + "accntType = '" + Convert.ToString(oAcct.AccntTypeCode).Trim() + "' ;" + "\n"
                    + " var accntSubType ; " + "\n"
                    + "accntSubType ='" + Convert.ToString(oAcct.AccntSubTypeCode).Trim() + "' ;" + "\n"
                    + " var product ; " + "\n"
                    + "product ='" + Convert.ToString(oAcct.ProductCode).Trim() + "' ;" + "\n"
                    + "var occupationCode ='" + Convert.ToString(oAcct.Holder.Occupation).Trim() + "' ;" + "\n"
                    + "var TdsCode ='" + Convert.ToString(oAcct.Holder.TDS).Trim() + "' ;" + "\n"
                    + "</script>";
                this.RegisterClientScriptBlock("selectedItems", selectedItems);

                this.txtHldrTitle.Value = oAcct.Holder.Title;
                this.txtHldrName.Value = oAcct.Holder.FirstName;
                this.txtHldrMiddleName.Value = oAcct.Holder.MiddleName;
                this.txtHldrLastName.Value = oAcct.Holder.LastName;
                this.txtHldrSuffx.Value = oAcct.Holder.Suffix;
                this.txtHldrFthrHsbName.Value = oAcct.Holder.FthrHsbndName;
                this.txtHldrPAN.Value = oAcct.Holder.PAN;
                this.txtHldrITCrclPAN.Value = oAcct.Holder.ITCircleWardDistrict;
                this.txtHldrDOB.Value = (oAcct.Holder.DOB == DateTime.MinValue) ? "dd/mm/yyyy" : oAcct.Holder.DOB.ToString("dd/MM/yyyy");
                this.lstHldrSex.SelectedIndex = this.lstHldrSex.Items.IndexOf(this.lstHldrSex.Items.FindByValue(oAcct.Holder.Gender));
                this.lstHldrTaxDedStat.SelectedIndex = this.lstHldrTaxDedStat.Items.IndexOf(this.lstHldrTaxDedStat.Items.FindByValue(oAcct.Holder.TDS));
                this.lstHldrPriPhoneInd.SelectedIndex = this.lstHldrPriPhoneInd.Items.IndexOf(this.lstHldrPriPhoneInd.Items.FindByValue(oAcct.Holder.Address.PhoneInd));
                this.lstHldrSecPhoneInd.SelectedIndex = this.lstHldrSecPhoneInd.Items.IndexOf(this.lstHldrSecPhoneInd.Items.FindByValue(oAcct.Holder.Address.AltPhoneInd));
                this.lstChrBankAccntType.SelectedIndex = this.lstChrBankAccntType.Items.IndexOf(this.lstChrBankAccntType.Items.FindByValue(oAcct.Holder.ChargeBankAccnt.AccountType.Trim()));
                this.txtHldrSEBIRegNo.Value = oAcct.Holder.SEBIRegistration;

                if (oAcct.Holder.SMS_FLAG == "Y")
                {
                    chkSMSFlag.Checked = true;
                }
                else
                {
                    chkSMSFlag.Checked = false;
                }

                /* if (oAcct.Holder.Smart_City_flag == "Y")
                 {
                     chkSmartCityFlag.Checked = true;
                 }
                 else
                 {
                     chkSmartCityFlag.Checked = false;
                 }*/

                if (oAcct.BonafideFlag != "" || oAcct.BonafideFlag != null)
                {
                    this.lstBonafideFlag.Value = oAcct.BonafideFlag.Trim();
                }
                else
                {
                    this.lstBonafideFlag.Value = "N";
                }

                this.chkFstFamilyFlagMobile.Checked = oAcct.FirstHolderRelFlagForMobileno == "Y" ? true : false;
                this.chkFstFamilyFlagEmail.Checked = oAcct.FirstHolderRelFlagForEmail == "Y" ? true : false;
                this.ddlFirstHolderMobileRelation.SelectedValue = oAcct.FirstHolderRelCodeForMobileno;
                this.ddlFirstHolderEmailRelation.SelectedValue = oAcct.FirstHolderRelCodeForEmail;
                this.txtFirstHolderMobileName.Text = oAcct.FirstHolderRelNameforMobileno;
                this.txtFirstHolderEmailName.Text = oAcct.FirstHolderRelNameforEmail;
                this.txtFirstHolderMobilePAN.Text = oAcct.FirstHolderRelPanforMobileno;
                this.txtFirstHolderEmailPAN.Text = oAcct.FirstHolderRelPanforEmail;

                this.txtNatureOfBusiness.Value = oAcct.Holder.NatureOfBusiness;
                Trace.Warn("Fill form : Occupation " + oAcct.Holder.Occupation);
                //			this.lstHldrOccupation.SelectedIndex=
                //				this.lstHldrOccupation.Items.IndexOf(this.lstHldrOccupation.Items.FindByValue(oAcct.Holder.Occupation.Trim())) ;			
                //			
                string sOVal = oAcct.Holder.Occupation.ToString().Trim();
                this.lstHldrOccupation.SelectedIndex = this.lstHldrOccupation.Items.IndexOf(this.lstHldrOccupation.Items.FindByValue(sOVal));

                this.lstHldrAnnualIncome.SelectedIndex = this.lstHldrAnnualIncome.Items.IndexOf(this.lstHldrAnnualIncome.Items.FindByValue(oAcct.Holder.AnnualIncomeCode.ToString()));
                this.lstHldrNationality.SelectedIndex = this.lstHldrNationality.Items.IndexOf(this.lstHldrNationality.Items.FindByValue(oAcct.Holder.Nationality));
                this.lstGeograph.SelectedIndex = this.lstGeograph.Items.IndexOf(this.lstGeograph.Items.FindByValue(oAcct.Holder.GeoCode.Trim()));
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "oAcct.Holder.EduCode : " + oAcct.Holder.EduCode);
                //this.lstHldrEducation.SelectedIndex=this.lstHldrEducation.Items.IndexOf(this.lstHldrEducation.Items.FindByValue(oAcct.Holder.EduCode.Trim())) ;  	
                int Val = 0;
                Val = System.Int32.Parse(oAcct.Holder.EduCode.ToString().Trim());
                //Val = Val -1;
                string sVal = "";
                sVal = Val.ToString();
                this.lstHldrEducation.SelectedIndex = this.lstHldrEducation.Items.IndexOf(this.lstHldrEducation.Items.FindByValue(sVal));
                this.txtHldrRBIAppDate.Value = (oAcct.Holder.RBIApprovalDate == DateTime.MinValue) ? "dd/mm/yyyy" : oAcct.Holder.RBIApprovalDate.ToString("dd/MM/yyyy");
                this.txtHldrRBIRefNo.Value = oAcct.Holder.RBIRefNumber;
                this.txtHldrAddress1.Value = oAcct.Holder.Address.Address1;
                this.txtHldrAddress2.Value = oAcct.Holder.Address.Address2;
                this.txtHldrAddress3.Value = oAcct.Holder.Address.Address3;
                this.txtHldrCity.Value = oAcct.Holder.Address.City;
                this.hdnFirstHoldCitySeqNo.Value = oAcct.Holder.Address.CitySeqNo;
                this.hdnFirstHoldStateIsoCode.Value = oAcct.Holder.Address.StateISOCode;
                //this.ddlState.SelectedValue = oAcct.Holder.Address.State;
                if (oAcct.Holder.Address.Country.ToUpper() == "INDIA")
                {
                    if (StateBind(sClient_Mode, oAcct.Holder.LocalAddress.State) != "" || StateBind(sClient_Mode, oAcct.Holder.LocalAddress.State) != null)
                    {
                        this.ddlState.SelectedValue = StateBind(sClient_Mode, oAcct.Holder.Address.State);
                    }
                }
                else
                {
                    this.txtState.Value = oAcct.Holder.Address.State;
                }
                //if (StateBind(sClient_Mode, oAcct.Holder.LocalAddress.State) != "" || StateBind(sClient_Mode, oAcct.Holder.LocalAddress.State) != null)
                //{
                //    this.ddlState.SelectedValue = StateBind(sClient_Mode, oAcct.Holder.Address.State);
                //}
                this.txtHldrCountry.Value = oAcct.Holder.Address.Country;
                this.txtHldrPriPhone.Value = oAcct.Holder.Address.Phone;
                this.txtISDCode.Value = oAcct.Holder.Address.PriMobileISD;
                this.txtSecPhISDCode.Value = oAcct.Holder.Address.SecPhoneISD;
                this.hdnFirstHolderCountryISOCode.Value = oAcct.Holder.Address.CountryCodeISO;
                //this.txtHldrAddPhone.Value = oAcct.Holder.Address.AddPhone;
                this.txtHldrSecPhone.Value = oAcct.Holder.Address.AltPhone;
                this.txtHldrEmail.Value = oAcct.Holder.Address.email;
                this.txtHldrSecondaryEmail.Value = oAcct.Holder.Address.SecondaryEmail;
                this.txtHldrFAX.Value = oAcct.Holder.Address.Fax;
                this.txtHldrPIN.Value = oAcct.Holder.Address.PIN;
                this.txtSecHldrTitle.Value = oAcct.SecondHolder.Title;
                this.txtSecHldrName.Value = oAcct.SecondHolder.FirstName;
                this.txtSecHldrMidName.Value = oAcct.SecondHolder.MiddleName;
                this.txtSecHldrLstName.Value = oAcct.SecondHolder.LastName;
                this.txtSecHldrSuffx.Value = oAcct.SecondHolder.Suffix;
                this.txtSecHldrFHName.Value = oAcct.SecondHolder.FthrHsbndName;
                this.txtSecHldrPAN.Value = oAcct.SecondHolder.PAN;
                this.txtSecHldrCW.Value = oAcct.SecondHolder.ITCircleWardDistrict;
                //Added for Second Holder Annual Income
                this.lstSecHldrAnnualIncome.SelectedIndex = this.lstSecHldrAnnualIncome.Items.IndexOf(this.lstSecHldrAnnualIncome.Items.FindByValue(oAcct.SecondHolder.AnnualIncomeCode.ToString()));
                this.txtSecAddrBldg.Value = oAcct.SecondHolder.Address.Address1.Trim();
                this.txtSecAddrStreet.Value = oAcct.SecondHolder.Address.Address2.Trim();
                this.txtSecAddrLocality.Value = oAcct.SecondHolder.Address.Address3.Trim();
                this.txtSecAddrCity.Value = oAcct.SecondHolder.Address.City.Trim();
                this.hdnSecHoldCitySeqNo.Value = oAcct.SecondHolder.Address.CitySeqNo.Trim();
                this.txtSecAddrPin.Value = oAcct.SecondHolder.Address.PIN.Trim();
                this.txtSecAddrPhone.Value = oAcct.SecondHolder.Address.Phone.Trim();
                this.txtSecAddrEmail.Value = oAcct.SecondHolder.Address.email.Trim();
                this.txtSecMobileNo.Value = oAcct.SecondHolder.Address.MobileNo.Trim();
                this.txtSecHoldISDCodeMobile.Value = oAcct.SecondHolder.Address.PriMobileISD.Trim();
                this.txtSecHoldISDCodePhone.Value = oAcct.SecondHolder.Address.SecPhoneISD.Trim();

                this.chkSecHldrFATCAIncome.Checked = oAcct.SecondHolder.FatcaTax == "Y" ? true : false;
                this.txtSecHldeFatcaCountryofBirth.Text = oAcct.SecondHolder.FatcaBirthofCountry.Trim();
                this.txtSecHlderFatcaPlaceofBirth.Text = oAcct.SecondHolder.FatcaBirthofPlace.Trim();
                this.txtSechlderTINCountry.Text = oAcct.SecondHolder.FatcaTINContry.Trim();
                this.txtSecHldrTINNo.Text = oAcct.SecondHolder.FatcaTINNo.Trim();
                this.txtSecHlderTINType.Text = oAcct.SecondHolder.FatcaTINType.Trim();

                this.txtTrdHldrTitle.Value = oAcct.ThirdHolder.Title;
                this.txtTrdHldrName.Value = oAcct.ThirdHolder.FirstName;
                this.txtTrdHldrMidName.Value = oAcct.ThirdHolder.MiddleName;
                this.txtTrdHldrLstName.Value = oAcct.ThirdHolder.LastName;
                this.txtTrdHldrSuffx.Value = oAcct.ThirdHolder.Suffix;
                this.txtTrdHldrFHName.Value = oAcct.ThirdHolder.FthrHsbndName;
                this.txtTrdHldrPAN.Value = oAcct.ThirdHolder.PAN;
                this.txtTrdHldrCW.Value = oAcct.ThirdHolder.ITCircleWardDistrict;
                this.lstThrdHldrAnnualIncome.SelectedIndex = this.lstThrdHldrAnnualIncome.Items.IndexOf(this.lstThrdHldrAnnualIncome.Items.FindByValue(oAcct.ThirdHolder.AnnualIncomeCode.ToString()));
                this.txtThrdAddrBldg.Value = oAcct.ThirdHolder.Address.Address1.Trim();
                this.txtThrdAddrStreet.Value = oAcct.ThirdHolder.Address.Address2.Trim();
                this.txtThrdAddrLocality.Value = oAcct.ThirdHolder.Address.Address3.Trim();
                this.txtThrdAddrCity.Value = oAcct.ThirdHolder.Address.City.Trim();
                this.hdnThrdHoldCitySeqNo.Value = oAcct.ThirdHolder.Address.CitySeqNo.Trim();
                this.txtThrdAddrPin.Value = oAcct.ThirdHolder.Address.PIN.Trim();
                this.txtThrdAddrPhone.Value = oAcct.ThirdHolder.Address.Phone.Trim();
                this.txtThrdAddrEmail.Value = oAcct.ThirdHolder.Address.email.Trim();
                this.txtThirdMobileNo.Value = oAcct.ThirdHolder.Address.MobileNo.Trim();
                this.txtThirdHoldISDCodeMobile.Value = oAcct.ThirdHolder.Address.PriMobileISD.Trim();
                this.txtThirdHoldISDCodePhone.Value = oAcct.ThirdHolder.Address.SecPhoneISD.Trim();


                this.chkTrdHldrFATCAIncome.Checked = oAcct.ThirdHolder.FatcaTax == "Y" ? true : false;
                this.txtTrdHldrFatcaCountryofBirth.Text = oAcct.ThirdHolder.FatcaBirthofCountry.Trim();
                this.txtTrdHlderFatcaPlaceofBirth.Text = oAcct.ThirdHolder.FatcaBirthofPlace.Trim();
                this.txtTrdHldrTINCountry.Text = oAcct.ThirdHolder.FatcaTINContry.Trim();
                this.txtTrdHldrTINNo.Text = oAcct.ThirdHolder.FatcaTINNo.Trim();
                this.txtTrdHldrTINType.Text = oAcct.ThirdHolder.FatcaTINType.Trim();

                // correspondance details 
                this.txtCCntPerson.Value = oAcct.Holder.CrrpAddress.ContactPerson;
                this.txtCAddress1.Value = oAcct.Holder.CrrpAddress.Address1;
                this.txtCAddress2.Value = oAcct.Holder.CrrpAddress.Address2;
                this.txtCAddress3.Value = oAcct.Holder.CrrpAddress.Address3;
                this.txtCAddress4.Value = oAcct.Holder.CrrpAddress.Address4;
                this.txtCPIN.Value = oAcct.Holder.CrrpAddress.PIN;
                this.txtCPhone.Value = oAcct.Holder.CrrpAddress.Phone;
                this.txtCFAX.Value = oAcct.Holder.CrrpAddress.Fax;
                this.txtCeMail.Value = oAcct.Holder.CrrpAddress.email;

                //check if foreigner client
                if (oAcct.Foreignr)
                {
                    ///Foreign address 						
                    this.txtNRIFAddress1.Value = oAcct.Holder.ForeignAddress.Address1;
                    this.txtNRIFAddress2.Value = oAcct.Holder.ForeignAddress.Address2;
                    this.txtNRIFAddress3.Value = oAcct.Holder.ForeignAddress.Address3;
                    this.txtNRIFCity.Value = oAcct.Holder.ForeignAddress.City;
                    this.txtNRIFState.Value = oAcct.Holder.ForeignAddress.State;
                    this.txtNRIFCountry.Value = oAcct.Holder.ForeignAddress.Country;
                    this.hdnNRIForeignCountryISOCode.Value = oAcct.Holder.ForeignAddress.CountryCodeISO;

                    this.lstNRIFPhoneInd.SelectedIndex
                        = this.lstNRIFPhoneInd.Items.IndexOf(this.lstNRIFPhoneInd.Items.FindByValue(oAcct.Holder.ForeignAddress.PhoneInd));
                    this.txtNRIFPhone.Value = oAcct.Holder.ForeignAddress.Phone;
                    this.lstNRIFAltPhoneInd.SelectedIndex
                        = this.lstNRIFAltPhoneInd.Items.IndexOf(this.lstNRIFAltPhoneInd.Items.FindByValue(oAcct.Holder.ForeignAddress.AltPhoneInd));
                    this.txtNRIFAltPhone.Value = oAcct.Holder.ForeignAddress.AltPhone;
                    this.txtNRIFPIN.Value = oAcct.Holder.ForeignAddress.PIN;
                    this.txtNRIFFax.Value = oAcct.Holder.ForeignAddress.Fax;
                    this.txtNRIFUserTxt1.Value = oAcct.Holder.ForeignAddress.usertext1;
                    this.txtNRIFUserTxt2.Value = oAcct.Holder.ForeignAddress.usertext2;
                    if (oAcct.Holder.ForeignAddress.usertext3 != 0 && oAcct.Holder.ForeignAddress.usertext3 != -1)
                        this.txtNRIFUserTxt3.Value = oAcct.Holder.ForeignAddress.usertext3.ToString();
                    else
                        this.txtNRIFUserTxt3.Value = "";

                    /// Load local address		
                }
                else
                {
                    this.pnlNRIFrgnAddress.Style["display"] = "none";
                    this.pnlNRILocalAddess.Style["display"] = "none";
                }
                this.txtNRILAddress1.Value = oAcct.Holder.LocalAddress.Address1;
                this.txtNRILAddress2.Value = oAcct.Holder.LocalAddress.Address2;
                this.txtNRILAddress3.Value = oAcct.Holder.LocalAddress.Address3;
                this.txtNRILCity.Value = oAcct.Holder.LocalAddress.City;
                this.hdnNRILCitySeqNo.Value = oAcct.Holder.LocalAddress.CitySeqNo;
                this.hdnNRILStateIsoCode.Value = oAcct.Holder.LocalAddress.StateISOCode;
                if (oAcct.Holder.LocalAddress.Country.ToUpper() == "INDIA")
                {
                    if (PermStateBind(sClient_Mode, oAcct.Holder.LocalAddress.State) != "" || PermStateBind(sClient_Mode, oAcct.Holder.LocalAddress.State) != null)
                    {
                        this.ddlNRILState.SelectedValue = PermStateBind(sClient_Mode, oAcct.Holder.LocalAddress.State);
                    }
                }
                else
                {
                    this.txtNRILState.Value = oAcct.Holder.LocalAddress.State;
                }
                //if (PermStateBind(sClient_Mode, oAcct.Holder.LocalAddress.State) != "" || PermStateBind(sClient_Mode, oAcct.Holder.LocalAddress.State) != null)
                //{
                //    this.ddlNRILState.SelectedValue = PermStateBind(sClient_Mode, oAcct.Holder.LocalAddress.State);
                //}
                this.txtNRILCountry.Value = oAcct.Holder.LocalAddress.Country;
                this.txtNRILPin.Value = oAcct.Holder.LocalAddress.PIN;
                this.lstNRILPhnInd.SelectedIndex
                    = this.lstNRILPhnInd.Items.IndexOf(this.lstNRILPhnInd.Items.FindByValue(oAcct.Holder.LocalAddress.PhoneInd));
                this.txtNRILPhone.Value = oAcct.Holder.LocalAddress.Phone;
                this.lstNRILAltPhnInd.SelectedIndex
                    = this.lstNRILAltPhnInd.Items.IndexOf(this.lstNRILAltPhnInd.Items.FindByValue(oAcct.Holder.LocalAddress.AltPhoneInd));
                this.txtNRILAltPhone.Value = oAcct.Holder.LocalAddress.AltPhone;
                this.txtNRILUsrTxt1.Value = oAcct.Holder.LocalAddress.usertext1;
                this.txtNRILUsrTxt2.Value = oAcct.Holder.LocalAddress.usertext2;
                if (oAcct.Holder.LocalAddress.usertext3 != -1)
                    this.txtNRILUsrTxt3.Value = oAcct.Holder.LocalAddress.usertext3.ToString();
                else
                    this.txtNRILUsrTxt3.Value = "";
                //this.txtNRILEmail.Value = oAcct.Holder.LocalAddress.email.ToString();
                this.txtNRILFax.Value = oAcct.Holder.LocalAddress.Fax;
                this.hdnNRILocalCountryISOCode.Value = oAcct.Holder.LocalAddress.CountryCodeISO;
                this.chkForeigner.Checked = oAcct.Foreignr;


                if (oAcct.NomineeGaurdAddress)
                {
                    //this.chkNomineeIsMinor.Checked = true;
                    txtMinorNomGrdTitle.Value = oAcct.NomineeGaurdian.Title.Trim();
                    txtMinorNomGrdName.Text = oAcct.NomineeGaurdian.FirstName.Trim();
                    txtMinorNomGrdMiddleName.Text = oAcct.NomineeGaurdian.MiddleName.Trim();
                    txtMinorNomGrdLastName.Text = oAcct.NomineeGaurdian.LastName.Trim();
                    txtMinorNomGrdSuffx.Value = oAcct.NomineeGaurdian.Suffix.Trim();
                    txtMinorNomGrdAdd1.Text = oAcct.NomineeGaurdian.Address.Address1.Trim();
                    txtMinorNomGrdAdd2.Text = oAcct.NomineeGaurdian.Address.Address2.Trim();
                    txtMinorNomGrdAdd3.Text = oAcct.NomineeGaurdian.Address.Address3.Trim();
                    txtMinorNomGrdAdd4.Text = oAcct.NomineeGaurdian.Address.Address4.Trim();
                    txtMinorNomGrdPIN.Text = oAcct.NomineeGaurdian.Address.PIN.Trim();
                    txtMinorNomGrdState.Value = oAcct.NomineeGaurdian.Address.State.Trim();
                    txtMinorNomGrdCountry.Value = oAcct.NomineeGaurdian.Address.Country.Trim();
                    hdnFirstMinorNomGuarCountryISOCode.Value = oAcct.NomineeGaurdian.Address.CountryCodeISO.Trim();
                    this.ddlNomineeGuardianRelationship.SelectedIndex =
                        this.ddlNomineeGuardianRelationship.Items.IndexOf(this.ddlNomineeGuardianRelationship.Items.FindByValue(oAcct.NomineeGaurdian.Relationship));
                    hdnFrstNomGuarCitySeqNo.Value = oAcct.NomineeGaurdian.Address.CitySeqNo.Trim();
                    hdnFrstNomGuarStateIsoCode.Value = oAcct.NomineeGaurdian.Address.StateISOCode.Trim();
                    this.txtFirstNomineeGuarISDCode.Value = oAcct.NomineeGaurdian.Address.PriMobileISD;
                    this.txtFirstNomineeGuarPhone.Value = oAcct.NomineeGaurdian.Address.Phone;
                }
                else
                {
                    //this.chkNomineeIsMinor.Checked = false;
                    txtMinorNomGrdTitle.Value = "";
                    txtMinorNomGrdName.Text = "";
                    txtMinorNomGrdMiddleName.Text = "";
                    txtMinorNomGrdLastName.Text = "";
                    txtMinorNomGrdSuffx.Value = "";
                    txtMinorNomGrdAdd1.Text = "";
                    txtMinorNomGrdAdd2.Text = "";
                    txtMinorNomGrdAdd3.Text = "";
                    txtMinorNomGrdAdd4.Text = "";
                    txtMinorNomGrdPIN.Text = "";
                    txtMinorNomGrdState.Value = "";
                    txtMinorNomGrdCountry.Value = "";
                    hdnFrstNomGuarCitySeqNo.Value = "";
                    hdnFrstNomGuarStateIsoCode.Value = "";
                    this.txtFirstNomineeGuarISDCode.Value = "";
                    this.txtFirstNomineeGuarPhone.Value = "";
                }

                // check for nominee 	
                if (oAcct.NFlag)
                {
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Nominee select");
                    this.txtNomineeDOB.Value = (oAcct.Nominee.DOB == System.DateTime.MinValue) ? "dd/mm/yyyy" : oAcct.Nominee.DOB.ToString("dd/MM/yyyy");
                    this.lstNomineeRelation.SelectedIndex =
                        this.lstNomineeRelation.Items.IndexOf(this.lstNomineeRelation.Items.FindByValue(oAcct.Nominee.Relationship));
                    if (oAcct.Nominee.IsMinor)
                        this.chkNomineeIsMinor.Checked = true;
                    else
                        this.chkNomineeIsMinor.Checked = false;

                    this.txtNG_title.Value = oAcct.Nominee.Title;
                    this.txtNGFrtName.Value = oAcct.Nominee.FirstName;
                    this.txtNGMidName.Value = oAcct.Nominee.MiddleName;
                    this.txtNGLstName.Value = oAcct.Nominee.LastName;
                    this.txtNomineeSuffx.Value = oAcct.Nominee.Suffix.Trim();
                    this.txtNGAdd1.Value = oAcct.Nominee.Address.Address1;
                    this.txtNGAdd2.Value = oAcct.Nominee.Address.Address2;
                    this.txtNGAdd3.Value = oAcct.Nominee.Address.Address3;
                    this.txtNGCity.Value = oAcct.Nominee.Address.City;
                    this.txtNGState.Value = oAcct.Nominee.Address.State;
                    this.txtNGCountry.Value = oAcct.Nominee.Address.Country;
                    this.txtNGPhone.Value = oAcct.Nominee.Address.Phone;
                    this.txtNPAN.Value = oAcct.Nominee.PAN;
                    this.txtNGEmail.Value = oAcct.Nominee.Address.email;
                    this.txtFirstNomineeISDCode.Value = oAcct.Nominee.Address.PriMobileISD;
                    this.hdnFirstNomineeCountryISOCode.Value = oAcct.Nominee.Address.CountryCodeISO;
                    this.hdnFrstNomCitySeqNo.Value = oAcct.Nominee.Address.CitySeqNo;
                    this.hdnFrstNomStateIsoCode.Value = oAcct.Nominee.Address.StateISOCode;

                    //changed kajal
                    if (MaskedFields == true)
                    {
                        if (oAcct.Nominee.AadharId != "" && oAcct.Nominee.AadharId != null)
                        {
                            txtNUID.Value = EncryptAdhar(oAcct.Nominee.AadharId);
                        }
                    }
                    else
                    {
                        txtNUID.Value = oAcct.Nominee.AadharId;
                    }
                    //end
                    txtNAadharRefNo.Value = oAcct.Nominee.AadharVaultRefNo;
                    //this.txtNUID.Value = oAcct.Nominee.AadharId;
                    //Added New Control For Nominee 1 on 1-12-2016
                    this.txtSharePercentage.Text = oAcct.Nominee.SharePercentage.ToString();
                    this.txtOtherBankAcctNo.Text = oAcct.Nominee.OtherBankAcctNo;
                    this.txtOtherBankCode.Text = oAcct.Nominee.OtherBankCode;
                    this.txtOtherBankName.Value = oAcct.Nominee.OtherBankName;
                    this.txtOtherClientId.Text = oAcct.Nominee.OtherClientId;
                    this.chkResidualSecuritiesFlag.Checked = oAcct.Nominee.ResidualSecuritiesFlag == "Y" ? true : false; ;
                    this.ddlOtherBankAcctType.SelectedIndex = this.ddlOtherBankAcctType.Items.IndexOf(this.ddlOtherBankAcctType.Items.FindByValue(oAcct.Nominee.OtherBankAcctType.ToString()));
                    //End
                    //jigar

                    //this.lstNGPhnInd.SelectedIndex = this.lstNGPhnInd.Items.IndexOf(this.lstNGPhnInd.Items.FindByValue(oAcct.Nominee.Address.PhoneInd));
                    this.txtNGPIN.Value = oAcct.Nominee.Address.PIN;
                    this.txtNGFax.Value = oAcct.Nominee.Address.Fax;

                    //For Second Nominee
                    if (oAcct.SecNomineeGaurdAddress)
                    {
                        //this.chkSecNomineeIsMinor.Checked = true;
                        this.txtSecNomineeGuardianTitle.Value = oAcct.SecNomineeGaurdian.Title.Trim();
                        this.txtSecNomineeGuardianFirstName.Text = oAcct.SecNomineeGaurdian.FirstName.Trim();
                        this.txtSecNomineeGuardianMiddleName.Text = oAcct.SecNomineeGaurdian.MiddleName.Trim();
                        this.txtSecNomineeGuardianLastName.Text = oAcct.SecNomineeGaurdian.LastName.Trim();
                        this.txtSecNomineeGuardianSuffix.Value = oAcct.SecNomineeGaurdian.Suffix.Trim();
                        this.txtSecNomineeGuardianAddress1.Text = oAcct.SecNomineeGaurdian.Address.Address1.Trim();
                        this.txtSecNomineeGuardianAddress2.Text = oAcct.SecNomineeGaurdian.Address.Address2.Trim();
                        this.txtSecNomineeGuardianAddress3.Text = oAcct.SecNomineeGaurdian.Address.Address3.Trim();
                        this.txtSecNomineeGuardianCity.Text = oAcct.SecNomineeGaurdian.Address.Address4.Trim();
                        this.txtSecNomineeGuardianPin.Text = oAcct.SecNomineeGaurdian.Address.PIN.Trim();
                        this.txtSecNomineeGuardianState.Value = oAcct.SecNomineeGaurdian.Address.State.Trim();
                        this.txtSecNomineeGuardianCountry.Value = oAcct.SecNomineeGaurdian.Address.Country.Trim();
                        this.hdnSecMinorNomGuarCountryISOCode.Value = oAcct.SecNomineeGaurdian.Address.CountryCodeISO.Trim();
                        this.ddlSecNomineeGuardianRelationship.SelectedIndex =
                        this.ddlSecNomineeGuardianRelationship.Items.IndexOf(this.ddlSecNomineeGuardianRelationship.Items.FindByValue(oAcct.SecNomineeGaurdian.Relationship));
                        this.hdnSecNomGuarCitySeqNo.Value = oAcct.SecNomineeGaurdian.Address.CitySeqNo.Trim();
                        this.hdnSecNomGuarStateIsoCode.Value = oAcct.SecNomineeGaurdian.Address.StateISOCode.Trim();
                        this.txtSecNomineeGuarISDCode.Value = oAcct.SecNomineeGaurdian.Address.PriMobileISD;
                        this.txtSecNomineeGuarPhone.Value = oAcct.SecNomineeGaurdian.Address.Phone;
                    }
                    else
                    {
                        this.txtSecNomineeGuardianTitle.Value = "";
                        this.txtSecNomineeGuardianFirstName.Text = "";
                        this.txtSecNomineeGuardianMiddleName.Text = "";
                        this.txtSecNomineeGuardianLastName.Text = "";
                        this.txtSecNomineeGuardianSuffix.Value = "";
                        this.txtSecNomineeGuardianAddress1.Text = "";
                        this.txtSecNomineeGuardianAddress2.Text = "";
                        this.txtSecNomineeGuardianAddress3.Text = "";
                        this.txtSecNomineeGuardianCity.Text = "";
                        this.txtSecNomineeGuardianPin.Text = "";
                        this.txtSecNomineeGuardianState.Value = "";
                        this.txtSecNomineeGuardianCountry.Value = "";
                        //this.chkSecNomineeIsMinor.Checked = false;
                        this.hdnSecNomGuarCitySeqNo.Value = "";
                        this.hdnSecNomGuarStateIsoCode.Value = "";
                        this.txtSecNomineeGuarISDCode.Value = "";
                        this.txtSecNomineeGuarPhone.Value = "";
                    }

                    if (oAcct.NSECFlag)
                    {
                        //Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"SecNominee select" );
                        this.txtSecNomineeDob.Value = (oAcct.SecNominee.DOB == System.DateTime.MinValue) ? "dd/mm/yyyy" : oAcct.SecNominee.DOB.ToString("dd/MM/yyyy");
                        this.lstSecNomineeRelationshipCode.SelectedIndex =
                            this.lstSecNomineeRelationshipCode.Items.IndexOf(this.lstSecNomineeRelationshipCode.Items.FindByValue(oAcct.SecNominee.Relationship));

                        if (oAcct.SecNominee.IsMinor)
                            this.chkSecNomineeIsMinor.Checked = true;
                        else
                            this.chkSecNomineeIsMinor.Checked = false;

                        this.txtSecNomineeTitle.Value = oAcct.SecNominee.Title;
                        this.txtSecNomineeFirstName.Value = oAcct.SecNominee.FirstName;
                        this.txtSecNomineeMiddleName.Value = oAcct.SecNominee.MiddleName;
                        this.txtSecNomineeLastName.Value = oAcct.SecNominee.LastName;
                        this.txtSecNomineeSuffix.Value = oAcct.SecNominee.Suffix;
                        this.txtSecNomineeAddress1.Value = oAcct.SecNominee.Address.Address1;
                        this.txtSecNomineeAddress2.Value = oAcct.SecNominee.Address.Address2;
                        this.txtSecNomineeAddress3.Value = oAcct.SecNominee.Address.Address3;
                        this.txtSecNomineeCity.Value = oAcct.SecNominee.Address.City;
                        this.txtSecNomineeState.Value = oAcct.SecNominee.Address.State;
                        this.txtSecNomineeCountry.Value = oAcct.SecNominee.Address.Country;
                        this.txtSecNomineePhone.Value = oAcct.SecNominee.Address.Phone;
                        this.txtSecNomineePan.Value = oAcct.SecNominee.PAN;
                        this.txtSecNomineeEmailId.Value = oAcct.SecNominee.Address.email;
                        this.txtSecNomineeISDCode.Value = oAcct.SecNominee.Address.PriMobileISD;
                        this.hdnSecNomineeCountryISOCode.Value = oAcct.SecNominee.Address.CountryCodeISO;
                        this.hdnSecNomCitySeqNo.Value = oAcct.SecNominee.Address.CitySeqNo;
                        this.hdnSecNomStateIsoCode.Value = oAcct.SecNominee.Address.StateISOCode;

                        //changed kajal
                        if (MaskedFields == true)
                        {
                            if (oAcct.SecNominee.AadharId != "" && oAcct.SecNominee.AadharId != null)
                            {
                                txtSecNomineeUid.Value = EncryptAdhar(oAcct.SecNominee.AadharId);
                            }
                        }
                        else
                        {
                            txtSecNomineeUid.Value = oAcct.SecNominee.AadharId;
                        }
                        //end
                        this.txtSecNomineeAadharRefNo.Value = oAcct.SecNominee.AadharVaultRefNo;
                        // this.txtSecNomineeUid.Value = oAcct.SecNominee.AadharId;
                        this.txtSecNomineeSharePercentage.Text = oAcct.SecNominee.SharePercentage.ToString();
                        this.txtSecNomineeOtherBankAcctNo.Text = oAcct.SecNominee.OtherBankAcctNo;
                        this.txtSecNomineeOtherBankCode.Text = oAcct.SecNominee.OtherBankCode;
                        this.txtSecNomineeOtherBankName.Value = oAcct.SecNominee.OtherBankName;
                        this.txtSecNomineeOtherClientId.Text = oAcct.SecNominee.OtherClientId;
                        this.chkSecNomineeResidualSecuritiesFlag.Checked = oAcct.SecNominee.ResidualSecuritiesFlag == "Y" ? true : false; ;
                        this.ddlSecNomineeOtherBankAcctType.SelectedIndex = this.ddlSecNomineeOtherBankAcctType.Items.IndexOf(this.ddlSecNomineeOtherBankAcctType.Items.FindByValue(oAcct.SecNominee.OtherBankAcctType.ToString()));
                        //jigar

                        //this.ddlSecNomineePhoneIndicator.SelectedIndex = this.ddlSecNomineePhoneIndicator.Items.IndexOf(this.ddlSecNomineePhoneIndicator.Items.FindByValue(oAcct.SecNominee.Address.PhoneInd));


                        this.txtSecNomineePin.Value = oAcct.SecNominee.Address.PIN;
                        this.txtSecNomineeFax.Value = oAcct.SecNominee.Address.Fax;
                    }
                    //For Third Nominee
                    if (oAcct.ThrdNomineeGaurdAddress)
                    {
                        //this.chkThirdNomineeIsMinor.Checked = true;
                        this.txtThrdNomineeGuardianTitle.Value = oAcct.ThirdNomineeGaurdian.Title.Trim();
                        this.txtThrdNomineeGuardianFirstName.Text = oAcct.ThirdNomineeGaurdian.FirstName.Trim();
                        this.txtThrdNomineeGuardianMiddleName.Text = oAcct.ThirdNomineeGaurdian.MiddleName.Trim();
                        this.txtThrdNomineeGuardianLastName.Text = oAcct.ThirdNomineeGaurdian.LastName.Trim();
                        this.txtThrdNomineeGuardianSuffix.Value = oAcct.ThirdNomineeGaurdian.Suffix.Trim();
                        this.txtThrdNomineeGuardianAddress1.Text = oAcct.ThirdNomineeGaurdian.Address.Address1.Trim();
                        this.txtThrdNomineeGuardianAddress2.Text = oAcct.ThirdNomineeGaurdian.Address.Address2.Trim();
                        this.txtThrdNomineeGuardianAddress3.Text = oAcct.ThirdNomineeGaurdian.Address.Address3.Trim();
                        this.txtThrdNomineeGuardianCity.Text = oAcct.ThirdNomineeGaurdian.Address.Address4.Trim();
                        this.txtThrdNomineeGuardianPin.Text = oAcct.ThirdNomineeGaurdian.Address.PIN.Trim();
                        this.txtThrdNomineeGuardianState.Value = oAcct.ThirdNomineeGaurdian.Address.State.Trim();
                        this.txtThrdNomineeGuardianCountry.Value = oAcct.ThirdNomineeGaurdian.Address.Country.Trim();
                        this.hdnThirdMinorNomGuarCountryISOCode.Value = oAcct.ThirdNomineeGaurdian.Address.CountryCodeISO.Trim();
                        this.ddlThirdNomineeGuardianRelationship.SelectedIndex =
                        this.ddlThirdNomineeGuardianRelationship.Items.IndexOf(this.ddlThirdNomineeGuardianRelationship.Items.FindByValue(oAcct.ThirdNomineeGaurdian.Relationship));
                        this.hdnThrdNomGuarCitySeqNo.Value = oAcct.ThirdNomineeGaurdian.Address.CitySeqNo.Trim();
                        this.hdnThrdNomGuarStateIsoCode.Value = oAcct.ThirdNomineeGaurdian.Address.StateISOCode.Trim();
                        this.txtThirdNomineeGuarISDCode.Value = oAcct.ThirdNomineeGaurdian.Address.PriMobileISD;
                        this.txtThirdNomineeGuarPhone.Value = oAcct.ThirdNomineeGaurdian.Address.Phone;
                    }
                    else
                    {
                        // this.chkThirdNomineeIsMinor.Checked = false;
                        this.txtThrdNomineeGuardianTitle.Value = "";
                        this.txtThrdNomineeGuardianFirstName.Text = "";
                        this.txtThrdNomineeGuardianMiddleName.Text = "";
                        this.txtThrdNomineeGuardianLastName.Text = "";
                        this.txtThrdNomineeGuardianSuffix.Value = "";
                        this.txtThrdNomineeGuardianAddress1.Text = "";
                        this.txtThrdNomineeGuardianAddress2.Text = "";
                        this.txtThrdNomineeGuardianAddress3.Text = "";
                        this.txtThrdNomineeGuardianCity.Text = "";
                        this.txtThrdNomineeGuardianPin.Text = "";
                        this.txtThrdNomineeGuardianState.Value = "";
                        this.txtThrdNomineeGuardianCountry.Value = "";
                        this.hdnThrdNomGuarCitySeqNo.Value = "";
                        this.hdnThrdNomGuarStateIsoCode.Value = "";
                        this.txtThirdNomineeGuarISDCode.Value = "";
                        this.txtThirdNomineeGuarPhone.Value = "";
                    }

                    // check for Third nominee 	
                    if (oAcct.NThirdFlag)
                    {
                        //Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"SecNominee select" );
                        this.txtThirdNomineeDob.Value = (oAcct.ThirdNominee.DOB == System.DateTime.MinValue) ? "dd/mm/yyyy" : oAcct.ThirdNominee.DOB.ToString("dd/MM/yyyy");
                        this.ddlThirdNomineeRelationshipCode.SelectedIndex =
                            this.ddlThirdNomineeRelationshipCode.Items.IndexOf(this.ddlThirdNomineeRelationshipCode.Items.FindByValue(oAcct.ThirdNominee.Relationship));
                        //this.chkThirdNomineeIsMinor.Checked = oAcct.ThirdNominee.IsMinor;
                        if (oAcct.ThirdNominee.IsMinor)
                            this.chkThirdNomineeIsMinor.Checked = true;
                        else
                            this.chkThirdNomineeIsMinor.Checked = false;
                        this.txtThirdNomineeTitle.Value = oAcct.ThirdNominee.Title;
                        this.txtThirdNomineeFirstName.Value = oAcct.ThirdNominee.FirstName;
                        this.txtThirdNomineeMiddleName.Value = oAcct.ThirdNominee.MiddleName;
                        this.txtThirdNomineeLastName.Value = oAcct.ThirdNominee.LastName;
                        this.txtThirdNomineeSuffix.Value = oAcct.ThirdNominee.Suffix;
                        this.txtThirdNomineeAddress1.Value = oAcct.ThirdNominee.Address.Address1;
                        this.txtThirdNomineeAddress2.Value = oAcct.ThirdNominee.Address.Address2;
                        this.txtThirdNomineeAddress3.Value = oAcct.ThirdNominee.Address.Address3;
                        this.txtThirdNomineeCity.Value = oAcct.ThirdNominee.Address.City;
                        this.txtThirdNomineeState.Value = oAcct.ThirdNominee.Address.State;
                        this.txtThirdNomineeCountry.Value = oAcct.ThirdNominee.Address.Country;
                        this.txtThirdNomineePhone.Value = oAcct.ThirdNominee.Address.Phone;
                        this.txtThirdNomineePan.Value = oAcct.ThirdNominee.PAN;
                        this.txtThirdNomineeEmailId.Value = oAcct.ThirdNominee.Address.email;
                        this.txtThirdNomineeISDCode.Value = oAcct.ThirdNominee.Address.PriMobileISD;
                        this.hdnThirdNomineeCountryISOCode.Value = oAcct.ThirdNominee.Address.CountryCodeISO;
                        this.hdnThrdNomCitySeqNo.Value = oAcct.ThirdNominee.Address.CitySeqNo.Trim();
                        this.hdnThrdNomStateIsoCode.Value = oAcct.ThirdNominee.Address.StateISOCode.Trim();

                        //changed kajal
                        if (MaskedFields == true)
                        {
                            if (oAcct.ThirdNominee.AadharId != "" && oAcct.ThirdNominee.AadharId != null)
                            {
                                txtThirdNomineeUid.Value = EncryptAdhar(oAcct.ThirdNominee.AadharId);
                            }
                        }
                        else
                        {
                            txtThirdNomineeUid.Value = oAcct.ThirdNominee.AadharId;
                        }
                        this.txtThirdNomineeAadharRefNo.Value = oAcct.ThirdNominee.AadharVaultRefNo;
                        //this.txtThirdNomineeUid.Value = oAcct.ThirdNominee.AadharId;
                        this.txtThirdNomineeSharePercentage.Text = oAcct.ThirdNominee.SharePercentage.ToString();
                        this.txtThirdNomineeOtherBankAcctNo.Text = oAcct.ThirdNominee.OtherBankAcctNo;
                        this.txtThirdNomineeOtherBankCode.Text = oAcct.ThirdNominee.OtherBankCode;
                        this.txtThirdNomineeOtherBankName.Value = oAcct.ThirdNominee.OtherBankName;
                        this.txtThirdNomineeOtherClientId.Text = oAcct.ThirdNominee.OtherClientId;
                        this.chkThirdNomineeResidualSecuritiesFlag.Checked = oAcct.ThirdNominee.ResidualSecuritiesFlag == "Y" ? true : false; ;
                        this.ddlThirdNomineeOtherBankAcctType.SelectedIndex = this.ddlThirdNomineeOtherBankAcctType.Items.IndexOf(this.ddlThirdNomineeOtherBankAcctType.Items.FindByValue(oAcct.ThirdNominee.OtherBankAcctType.ToString()));
                        //this.ddlThirdNomineePhoneIndicator.SelectedIndex = this.ddlThirdNomineePhoneIndicator.Items.IndexOf(this.ddlThirdNomineePhoneIndicator.Items.FindByValue(oAcct.ThirdNominee.Address.PhoneInd));


                        this.txtThirdNomineePin.Value = oAcct.ThirdNominee.Address.PIN;
                        this.txtThirdNomineeFax.Value = oAcct.ThirdNominee.Address.Fax;
                    }

                    this.optNominee.Checked = true;
                    //this.optGuardian.Checked=false; 
                    this.optNGNone.Checked = false;
                    this.pnlNomineeDetails.Style["display"] = "inline";
                    this.pnlGardianDetails.Style["display"] = "none";
                    ///cmdNomineeChange
                    if (oAcct.StatusCode == AccountManager.CAPTURED_AT_DPM)
                    {
                        this.cmdNomineeChange.Style["display"] = "inline";
                        this.cmdNomineeChange.Disabled = false;
                        this.cmdNomineeCancel.Disabled = false;
                        this.cmdNomineeDone.Disabled = false;
                    }

                    else
                    {
                        this.cmdNomineeChange.Style["display"] = "none";
                    }
                }
                if (oAcct.GFlag)
                {
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Guardian select");
                    //this.lstGrdAltPhnInd.SelectedIndex =
                    //this.lstGrdAltPhnInd.Items.IndexOf(this.lstGrdAltPhnInd.Items.FindByValue(oAcct.Guardian.Address.AltPhoneInd));
                    this.txtGrdAltPhn.Value = oAcct.Guardian.Address.AltPhone;
                    this.txtGrdITWard.Value = oAcct.Guardian.ITCircleWardDistrict;
                    this.txtGrdPAN.Value = oAcct.Guardian.PAN;
                    this.txtGrdUsrTxt1.Value = oAcct.Guardian.Address.usertext1;
                    this.txtGrdUsrTxt2.Value = oAcct.Guardian.Address.usertext2;
                    if (oAcct.Guardian.Address.usertext3 != -1 && oAcct.Guardian.Address.usertext3 != 0)
                        this.txtGrdUsrTxt3.Value = oAcct.Guardian.Address.usertext3.ToString();
                    else
                        this.txtGrdUsrTxt3.Value = "";
                    this.txtGardianTitle.Value = oAcct.Guardian.Title;
                    this.txtGardianFrtName.Value = oAcct.Guardian.FirstName;
                    this.txtGardianMidName.Value = oAcct.Guardian.MiddleName;
                    this.txtGardianLstName.Value = oAcct.Guardian.LastName;
                    this.txtGardianSuffx.Value = oAcct.Guardian.Suffix;
                    this.txtGardianAdd1.Value = oAcct.Guardian.Address.Address1;
                    this.txtGardianAdd2.Value = oAcct.Guardian.Address.Address2;
                    this.txtGardianAdd3.Value = oAcct.Guardian.Address.Address3;
                    this.txtGardianCity.Value = oAcct.Guardian.Address.City;
                    this.txtGardianState.Value = oAcct.Guardian.Address.State;
                    this.txtGardianCountry.Value = oAcct.Guardian.Address.Country;
                    this.txtGardianISDCode.Value = oAcct.Guardian.Address.PriMobileISD;
                    this.hdnFirstHolGuarCountryISOCode.Value = oAcct.Guardian.Address.CountryCodeISO;
                    this.hdnGuardianCitySeqNo.Value = oAcct.Guardian.Address.CitySeqNo.Trim(); ;
                    this.hdnGuardianStateIsoCode.Value = oAcct.Guardian.Address.StateISOCode.Trim();
                    this.txtGardianPhone.Value = oAcct.Guardian.Address.Phone;
                    //this.lstGardianPhnInd.SelectedIndex =
                    //this.lstGardianPhnInd.Items.IndexOf(this.lstGardianPhnInd.Items.FindByValue(oAcct.Guardian.Address.PhoneInd));

                    this.txtGardianPIN.Value = oAcct.Guardian.Address.PIN;
                    this.txtGardianFax.Value = oAcct.Guardian.Address.Fax;

                    this.lstGrdRelationshipCode.SelectedIndex =
                               this.lstGrdRelationshipCode.Items.IndexOf(this.lstGrdRelationshipCode.Items.FindByValue(oAcct.Guardian.Relationship));

                    //this.optNominee.Checked=false;  
                    this.optGuardian.Checked = true;
                    this.optNGNone.Checked = false;
                    this.pnlNomineeDetails.Style["display"] = "none";
                    this.pnlGardianDetails.Style["display"] = "inline";
                }
                else if (oAcct.NGFlagNone)
                {
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "None select");
                    //this.lstGrdAltPhnInd.SelectedIndex =
                    //this.lstGrdAltPhnInd.Items.IndexOf(this.lstGrdAltPhnInd.Items.FindByValue(oAcct.Guardian.Address.AltPhoneInd));
                    this.txtGrdAltPhn.Value = oAcct.Guardian.Address.AltPhone;
                    this.txtGrdITWard.Value = oAcct.Guardian.ITCircleWardDistrict;
                    this.txtGrdPAN.Value = oAcct.Guardian.PAN;
                    this.txtGrdUsrTxt1.Value = oAcct.Guardian.Address.usertext1;
                    this.txtGrdUsrTxt2.Value = oAcct.Guardian.Address.usertext2;
                    if (oAcct.Guardian.Address.usertext3 == -1 || oAcct.Guardian.Address.usertext3 == 0)
                        this.txtGrdUsrTxt3.Value = "";
                    else
                        this.txtGrdUsrTxt3.Value = oAcct.Guardian.Address.usertext3.ToString();
                    this.txtNomineeDOB.Value = (oAcct.Nominee.DOB == System.DateTime.MinValue) ? "dd/mm/yyyy" : oAcct.Nominee.DOB.ToString("dd/MM/yyyy");
                    this.lstNomineeRelation.SelectedIndex =
                        this.lstNomineeRelation.Items.IndexOf(this.lstNomineeRelation.Items.FindByValue(oAcct.Nominee.Relationship));
                    this.chkNomineeIsMinor.Checked = oAcct.Nominee.IsMinor;
                    this.txtNGFrtName.Value = oAcct.Nominee.FirstName;
                    this.txtNGMidName.Value = oAcct.Nominee.MiddleName;
                    this.txtNGLstName.Value = oAcct.Nominee.LastName;
                    this.txtNGAdd1.Value = oAcct.Nominee.Address.Address1;
                    this.txtNGAdd2.Value = oAcct.Nominee.Address.Address2;
                    this.txtNGAdd3.Value = oAcct.Nominee.Address.Address3;
                    this.txtNGCity.Value = oAcct.Nominee.Address.City;
                    this.txtNGState.Value = oAcct.Nominee.Address.State;
                    this.txtNGCountry.Value = oAcct.Nominee.Address.Country;
                    this.txtNGPhone.Value = oAcct.Nominee.Address.Phone;
                    this.txtNGPIN.Value = oAcct.Nominee.Address.PIN;
                    this.txtNGFax.Value = oAcct.Nominee.Address.Fax;
                    this.txtFirstNomineeISDCode.Value = oAcct.Nominee.Address.PriMobileISD;
                    this.hdnFirstNomineeCountryISOCode.Value = oAcct.Nominee.Address.CountryCodeISO;

                    //this.optNominee.Checked=false;  //Change by Nikunj Nominee Details Getting Hide In case of There is No Gaurdian details 
                    this.optGuardian.Checked = false;
                    //this.optNGNone.Checked = true; 				
                    this.pnlNomineeDetails.Style["display"] = "none";
                    this.pnlGardianDetails.Style["display"] = "none";
                    this.hdnFrstNomCitySeqNo.Value = oAcct.Nominee.Address.CitySeqNo.Trim();
                    this.hdnFrstNomStateIsoCode.Value = oAcct.Nominee.Address.StateISOCode.Trim();
                }


                // Negatine Nomination Details.
                if (optNGNone.Checked)
                {
                    if (oAcct.NegativeNominationFlag == "Y")
                        this.chkNegativeNomination.Checked = true;
                    else
                        this.chkNegativeNomination.Checked = false;
                    this.txtNegativeNRemark.Value = oAcct.NegativeNominationRemark;
                }
                else
                {
                    this.chkNegativeNomination.Checked = false;
                    this.txtNegativeNRemark.Value = "";
                }
                // bank	
                /*	
                this.txtBankCode.Value = oAcct.Holder.Bank.BankCode.Trim();
                this.txtBankAcctNo.Value=oAcct.Holder.Bank.AccountNumber;
                if(oAcct.Holder.Bank.AccountType != null)
                this.lstBankAcctType.SelectedIndex=
                    this.lstBankAcctType.Items.IndexOf(this.lstBankAcctType.Items.FindByValue(oAcct.Holder.Bank.AccountType.Trim()));
                if(oAcct.Holder.Bank.Currency != null)
                this.lstBankCurrency.SelectedIndex= 
                    this.lstBankCurrency.Items.IndexOf(this.lstBankCurrency.Items.FindByValue(oAcct.Holder.Bank.Currency.Trim()));					
                */
                /// div Bank				
                if (oAcct.Holder.DividentBankAccnt.BankCode != null)
                    this.txtDivBankCode.Value = oAcct.Holder.DividentBankAccnt.BankCode;
                this.txtDivBankAccntNo.Value = oAcct.Holder.DividentBankAccnt.AccountNumber;
                if (oAcct.Holder.DividentBankAccnt.AccountType != null)
                    this.lstDivBankAcctType.SelectedIndex =
                        this.lstDivBankAcctType.Items.IndexOf(this.lstDivBankAcctType.Items.FindByValue(oAcct.Holder.DividentBankAccnt.AccountType));
                if (oAcct.Holder.DividentBankAccnt.Currency != null)
                    this.lstDivBankCurrency.SelectedIndex =
                        this.lstDivBankCurrency.Items.IndexOf(this.lstDivBankCurrency.Items.FindByValue(oAcct.Holder.DividentBankAccnt.Currency));
                this.chkDivBankECS.Checked = oAcct.Holder.DividentBankAccnt.ECS;
                if (oAcct.StatusCode == AccountManager.STATE_CAPTURED_AT_BO || oAcct.StatusCode == AccountManager.STATE_REGISTERED_AT_BO || oAcct.StatusCode == AccountManager.CAPTURED_AT_DPM)
                {
                    this.chkDivBankECS.Disabled = false;
                    this.chkCopyFinBnkDetails.Disabled = false;
                }
                else
                {
                    this.chkDivBankECS.Disabled = true;
                    this.chkCopyFinBnkDetails.Disabled = true;
                }

                //other details 
                this.txtBillScheme.Value = oAcct.BillRateCode.Trim();
                this.txtTradingId.Value = oAcct.Holder.TradingID;
                if (oAcct.BillRateCode.Trim() != "")
                {
                    this.txtBillSchemeName.Value = oAcctMngr.getBillSchemeName(oAcct.BillRateCode);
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
                // Email Group details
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

                if (oAcct.EncryptedPDF == "Y")
                    chkEncPDFWithPWD.Checked = true;
                else
                    chkEncPDFWithPWD.Checked = false;
                // PMLA Details
                if (oAcct.PMLAStaffAccount == "Y")
                    chkStaffAcct.Checked = true;
                else
                    chkStaffAcct.Checked = false;

                if (oAcct.PMLAHouseAccount == "Y")
                    chkHouseAcct.Checked = true;
                else
                    chkHouseAcct.Checked = false;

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

                this.txtIFSC.Value = oAcct.IFSC;

                if (oAcct.DISIssuanceFlag == "Y")
                {
                    this.chkDisBookNow.Checked = true;
                }
                else
                {
                    this.chkDisBookLater.Checked = true;
                }

                //if(oAcct.FATCADetails.IndexOf("1")!=-1)
                //{
                //    chkFATCACitizenShip.Checked = true;
                //}
                //if(oAcct.FATCADetails.IndexOf("2")!=-1)
                //{
                //    chkFATCAGreenCard.Checked = true;
                //}
                //if(oAcct.FATCADetails.IndexOf("3")!=-1)
                //{
                //    chkFATCAIncome.Checked = true;
                //}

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


                if (oAcct.EStatement == "Y")
                    ChkEStatement.Checked = true;
                else
                    ChkEStatement.Checked = false;

                if (oAcct.MentalDisabilityFlag == "Y")
                    chkMentalDisFlag.Checked = true;
                else
                    chkMentalDisFlag.Checked = false;

                ddlCASFlag.Value = oAcct.CASFlag;
                ddlCASMode.Value = oAcct.CASMode;

                if (oAcct.RiskCategory == "H")
                {
                    optHighRisk.Checked = true;
                    optMediumRisk.Checked = false;
                    optLowRisk.Checked = false;
                }
                else if (oAcct.RiskCategory == "L")
                {
                    optHighRisk.Checked = false;
                    optMediumRisk.Checked = false;
                    optLowRisk.Checked = true;
                }
                else if (oAcct.RiskCategory == "M")
                {
                    optHighRisk.Checked = false;
                    optMediumRisk.Checked = true;
                    optLowRisk.Checked = false;
                }

                if (oAcct.BoSettlementFlag == "Y")
                    chkBoSettFlag.Checked = true;
                else
                    chkBoSettFlag.Checked = false;

                if (oAcct.LanguageCode.ToString() != null)
                    this.lstLanguageCode.Value = oAcct.LanguageCode.ToString();
                else
                    this.lstLanguageCode.Value = "-- Select --";


                if (oAcct.EducationCode.ToString() != null)
                    this.lstHldrEducation.Value = oAcct.EducationCode.ToString();

                this.txtFranchiseCode.Value = oAcct.FranchiseCode.Trim();

                // chrg Bank
                this.txtChrBankAccntNo.Value = oAcct.Holder.ChargeBankAccnt.AccountNumber;
                this.txtChrBankCode.Value = oAcct.Holder.ChargeBankAccnt.BranchCode.Trim();
                this.txtChrBankMICR.Value = oAcct.Holder.ChargeBankAccnt.MICR.Trim();
                this.lstStmtFreq.SelectedIndex =
                    this.lstStmtFreq.Items.IndexOf(this.lstStmtFreq.Items.FindByValue(oAcct.StatementFrequncy));
                this.txtChrBankName.Value = oAcct.Holder.ChargeBankAccnt.BankName;
                this.txtCBnkBranchName.Value = oAcct.Holder.ChargeBankAccnt.BranchName;

                // POA 			
                this.chkPOAOperateAcct.Checked = oAcct.POAholder.AccntOperator;
                this.optPOABPA.Checked = (oAcct.POAholder.GpaBpa == "B") ? true : false;
                this.optPOAGPA.Checked = (oAcct.POAholder.GpaBpa == "G") ? true : false;

                this.txtPOAFromDate.Value = (oAcct.POAholder.EffectiveFrom == DateTime.MinValue) ? "dd/mm/yyyy" : oAcct.POAholder.EffectiveFrom.ToString("dd/MM/yyyy");
                this.txtPOAToDate.Value = (oAcct.POAholder.EffectiveTo == DateTime.MinValue) ? "dd/mm/yyyy" : oAcct.POAholder.EffectiveTo.ToString("dd/MM/yyyy");
                this.txtPOATitle.Value = oAcct.POAholder.Title;
                this.txtPOAFirstName.Value = oAcct.POAholder.FirstName;
                this.txtPOAMiddleName.Value = oAcct.POAholder.MiddleName;
                this.txtPOALastName.Value = oAcct.POAholder.LastName;
                this.txtPOAFHName.Value = oAcct.POAholder.FthrHsbndName;
                this.txtPOASuffix.Value = oAcct.POAholder.Suffix;
                this.txtPOAPANGIR.Value = oAcct.POAholder.PAN;
                this.txtPOAITCrWard.Value = oAcct.POAholder.ITCircleWardDistrict;
                this.txtPOARemark.Value = oAcct.POAholder.Remark;
                this.txtPOAAddesss1.Value = oAcct.POAholder.Address.Address1;
                this.txtPOAAddesss2.Value = oAcct.POAholder.Address.Address2;
                this.txtPOAAddesss3.Value = oAcct.POAholder.Address.Address3;
                this.txtPOACity.Value = oAcct.POAholder.Address.City;
                this.txtPOAState.Value = oAcct.POAholder.Address.State;
                this.txtPOAPIN.Value = oAcct.POAholder.Address.PIN;
                this.txtPOACountry.Value = oAcct.POAholder.Address.Country;
                this.txtPOAFAX.Value = oAcct.POAholder.Address.Fax;
                this.txtPOAEmail.Value = oAcct.POAholder.Address.email;
                this.txtPOAEmail.Value = oAcct.POAholder.Address.email;

                if (this.txtPOAUsrTxt1.Value.Trim() != "0")
                    this.txtPOAUsrTxt1.Value = oAcct.POAholder.Address.usertext1;
                if (this.txtPOAUsrTxt2.Value.Trim() != "0")
                    this.txtPOAUsrTxt2.Value = oAcct.POAholder.Address.usertext2;

                if (oAcct.POAholder.Address.usertext3 != -1)
                    this.txtPOAUsrTxt3.Value = oAcct.POAholder.Address.usertext3.ToString();
                else
                    this.txtPOAUsrTxt3.Value = "";
                this.txtPOASetUpdate.Value = (oAcct.POAholder.SetupDate == DateTime.MinValue) ? "dd/mm/yyyy" : oAcct.POAholder.SetupDate.ToString("dd/MM/yyyy");
                this.txtPOAPriPh.Value = oAcct.POAholder.Address.Phone;
                this.txtPOAAltPh.Value = oAcct.POAholder.Address.AltPhone;
                if (oAcct.POAholder.Address.PhoneInd.Trim() != "")
                {
                    this.lstPOAAltPhInd.SelectedIndex = lstPOAAltPhInd.Items.IndexOf(lstPOAAltPhInd.Items.FindByValue(oAcct.POAholder.Address.AltPhoneInd));
                    this.lstPOAPriPhInd.SelectedIndex = lstPOAPriPhInd.Items.IndexOf(lstPOAPriPhInd.Items.FindByValue(oAcct.POAholder.Address.PhoneInd));
                }

                if (Request.Form["txtPoaId"] != null)
                {
                    if (oAcct.Signatories.Count == 0)
                    {
                        oAcct.Signatories = ((ArrayList)Session["SigDetails"]);
                    }
                }
                if (Request.Form["txtReference"] != null)
                {
                    if (oAcct.ClientSignatories.Count == 0)
                    {
                        oAcct.ClientSignatories = ((ArrayList)Session["ClientSigDetails"]);
                    }
                }


                // Code to Show POA Holder signatory details.
                // Start.
                if (oAcct.Signatories != null)
                {
                    int iPOACount = 0;
                    foreach (POAHolderDetails oPOAHolders in oAcct.Signatories)
                    {
                        iPOACount = iPOACount + 1;
                        // Create Table Cells.
                        System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();

                        System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();

                        string sEffectiveFrom = "dd/mm/yyyy";
                        string sEffectiveTo = "dd/mm/yyyy";

                        if (oPOAHolders.EffectiveFrom != DateTime.MinValue)
                            sEffectiveFrom = oPOAHolders.EffectiveFrom.ToString("dd/MM/yyyy");

                        if (oPOAHolders.EffectiveTo != DateTime.MinValue)
                            sEffectiveTo = oPOAHolders.EffectiveTo.ToString("dd/MM/yyyy");

                        if (hdnCommand.Value != "MODIFY" || oAcct.StatusCode == 1008
                            || oAcct.StatusCode == 1002 || oAcct.StatusCode == 1004 || oAcct.StatusCode == 1009)
                        {
                            if (oPOAHolders.HolderIndicator == "1")
                                newCell0.InnerHtml = "<select disabled ='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option><option value='4'>All Holders</option></select>";
                            else if (oPOAHolders.HolderIndicator == "2")
                                newCell0.InnerHtml = "<select disabled ='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option><option value='4'>All Holders</option></select>";
                            else if (oPOAHolders.HolderIndicator == "3")
                                newCell0.InnerHtml = "<select disabled ='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'selected>3rd Holder</option><option value='4'>All Holders</option></select>";
                            else if (oPOAHolders.HolderIndicator == "4")
                                newCell0.InnerHtml = "<select disabled ='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option><option value='4' selected>All Holders</option></select>";
                            newRow.Cells.Add(newCell0);

                            if (oPOAHolders.GpaBpa == "G")
                                newCell1.InnerHtml = "<select disabled ='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' selected>General POA</option><option value='B' >Bank POA</option></select>";
                            else if (oPOAHolders.GpaBpa == "B")
                                newCell1.InnerHtml = "<select disabled ='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' >General POA</option><option value='B'selected>Bank POA</option></select>";

                            newRow.Cells.Add(newCell1);

                            this.tblSignatories.Rows.Add(newRow);
                            string rowId = newRow.UniqueID;
                            newRow.ID = rowId;

                            newCell2.InnerHtml = "<INPUT disabled ='true' MaxLength='16' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtPoaId" + iPOACount.ToString() + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAHolders.POAId + "'>&nbsp;<INPUT disabled ='true' onclick='cmdPOAHelpList_OnClick(" + iPOACount.ToString() + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
                            newRow.Cells.Add(newCell2);
                            newCell3.InnerHtml = "<INPUT disabled ='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveFrom + "'>";
                            newRow.Cells.Add(newCell3);
                            newCell4.InnerHtml = "<INPUT disabled ='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveTo + "' >";
                            newRow.Cells.Add(newCell4);
                            newCell5.InnerHtml = "<INPUT disabled ='true' MaxLength='50' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtUserTxt1' name = 'txtUserTxt1' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAHolders.Remarks + " ' >";
                            newRow.Cells.Add(newCell5);

                            newCell6.InnerHtml = "<INPUT disabled ='true' class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick(" + rowId + ")' type='button' value='-' name='cmdRemoveSignatory'>";
                            newRow.Cells.Add(newCell6);

                            this.cmdAddSignatory.Disabled = true;
                        }
                        else
                        {
                            if (oPOAHolders.HolderIndicator == "1")
                                newCell0.InnerHtml = "<select enabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option><option value='4'>All Holders</option></select>";
                            else if (oPOAHolders.HolderIndicator == "2")
                                newCell0.InnerHtml = "<select enabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option><option value='4'>All Holders</option></select>";
                            else if (oPOAHolders.HolderIndicator == "3")
                                newCell0.InnerHtml = "<select enabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'selected>3rd Holder</option><option value='4'>All Holders</option></select>";
                            else if (oPOAHolders.HolderIndicator == "4")
                                newCell0.InnerHtml = "<select enabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option><option value='4' selected>All Holders</option></select>";
                            newRow.Cells.Add(newCell0);

                            if (oPOAHolders.GpaBpa == "G")
                                newCell1.InnerHtml = "<select enabled='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' selected>General POA</option><option value='B' >Bank POA</option></select>";
                            else if (oPOAHolders.GpaBpa == "B")
                                newCell1.InnerHtml = "<select enabled='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' >General POA</option><option value='B'selected>Bank POA</option></select>";

                            newRow.Cells.Add(newCell1);

                            this.tblSignatories.Rows.Add(newRow);
                            string rowId = newRow.UniqueID;
                            newRow.ID = rowId;

                            newCell2.InnerHtml = "<INPUT  enabled='true' MaxLength='16' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtPoaId" + iPOACount.ToString() + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAHolders.POAId + "'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick(" + iPOACount.ToString() + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
                            newRow.Cells.Add(newCell2);
                            newCell3.InnerHtml = "<INPUT   enabled='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveFrom + "'>";
                            newRow.Cells.Add(newCell3);
                            newCell4.InnerHtml = "<INPUT   enabled='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveTo + "' >";
                            newRow.Cells.Add(newCell4);
                            newCell5.InnerHtml = "<INPUT   enabled='true' MaxLength='50' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtUserTxt1' name = 'txtUserTxt1' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAHolders.Remarks + " ' >";
                            newRow.Cells.Add(newCell5);

                            newCell6.InnerHtml = "<INPUT  enabled='true' class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick(" + rowId + ")' type='button' value='-' name='cmdRemoveSignatory'>";
                            newRow.Cells.Add(newCell6);
                        }

                    }
                    this.hdnRefPOAId.Value = iPOACount.ToString();
                }
                // End.

                //start
                //changes for UCC details start

                if (Request.Form["txtExchangeId"] != null)
                {
                    if (oAcct.UCCdetails.Count == 0)
                    {
                        oAcct.UCCdetails = ((ArrayList)Session["UCCdetails"]);
                    }
                }
                if (oAcct.UCCdetails != null)
                {
                    int iUCCCount = 0;
                    foreach (POAHolderDetails oUCC in oAcct.UCCdetails)
                    {
                        iUCCCount = iUCCCount + 1;
                        // Create Table Cells.
                        System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();

                        System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();
                        
                        if (hdnCommand.Value != "MODIFY" || oAcct.StatusCode == 1008
                            || oAcct.StatusCode == 1002 || oAcct.StatusCode == 1004 || oAcct.StatusCode == 1009)
                        {
                            if (oUCC.CONSENT_FLAG== "1")
                                newCell0.InnerHtml = "<select disabled ='true' name='lstConsentflag' id='lstConsentflag' style='WIDTH: 200px; HEIGHT: 20px' ><option value='1' selected>linking only for BOID</option><option value='2' >linking for all bo accounts with same 1st holder PAN</option></select>";
                            if(oUCC.CONSENT_FLAG == "2")
                                newCell0.InnerHtml = "<select disabled ='true' name='lstConsentflag' style='WIDTH: 200px; HEIGHT: 20px' id='lstConsentflag' ><option value='1'>linking only for BOID</option><option value='2' selected>linking for all bo accounts with same 1st holder PAN</option></select>";
                            newRow.Cells.Add(newCell0);
                            
                            

                            newCell1.InnerHtml = "<INPUT disabled ='true' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtExchangeId" + iUCCCount.ToString() + "' name = 'txtExchangeId' style='WIDTH: 150px; HEIGHT: 20px' type='text'   value = '" + oUCC.EXCHANGE_ID+ "'>";
                            newRow.Cells.Add(newCell1);
                            newCell2.InnerHtml = "<INPUT  disabled ='true' class='INPUTTEXT' id='txtUniqueClientCode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px' type='text' value = '" + oUCC.UCC + "'   name='txtUniqueClientCode'>";
                            newRow.Cells.Add(newCell2);
                            
                            newCell3.InnerHtml = "<INPUT  disabled ='true' class='INPUTTEXT' id='txtSegmentcode'  onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px' type='text' value = '" + oUCC.SEGMENT_CODE + "'   name='txtSegmentcode'>"; 
                            newRow.Cells.Add(newCell3);

                            newCell4.InnerHtml = "<INPUT  disabled ='true' class='INPUTTEXT' id='txtCM_ID' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px' type='text' value = '" + oUCC.CM_ID + "'   name='txtCM_ID'>";
                            newRow.Cells.Add(newCell4);

                            newCell5.InnerHtml = "<INPUT  disabled ='true' class='INPUTTEXT' id='txtTMCode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px' type='text' value = '" + oUCC.TM_CODE + "'   name='txtTMCode'>";
                            newRow.Cells.Add(newCell5);

                            this.tblUCC.Rows.Add(newRow);
                            string rowId = newRow.UniqueID;
                            newRow.ID = rowId;

                            newCell6.InnerHtml = "<INPUT disabled ='true' class='inputButton' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' id='cmdRemoveUCC' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveUCC_onClick(" + rowId + ")' type='button' value='-' name='cmdRemoveUCC'>";
                            newRow.Cells.Add(newCell6);
                            
                            //this.cmdRemoveUCC.Disabled = true;
                        }
                        else
                        {
                            if (oUCC.CONSENT_FLAG == "1")
                                newCell0.InnerHtml = "<select enabled='true' name='lstConsentflag' id='lstConsentflag' style='WIDTH: 200px; HEIGHT: 20px' ><option value='1' selected>linking only for BOID</option><option value='2' >linking for all bo accounts with same 1st holder PAN</option></select>";
                            if (oUCC.CONSENT_FLAG == "2")
                                newCell0.InnerHtml = "<select enabled='true' name='lstConsentflag' id='lstConsentflag' style='WIDTH: 200px; HEIGHT: 20px' ><option value='1'>linking only for BOID</option><option value='2' selected>linking for all bo accounts with same 1st holder PAN</option></select>";
                            newRow.Cells.Add(newCell0);

                            

                            newCell1.InnerHtml = "<INPUT enabled ='true' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtExchangeId" + iUCCCount.ToString() + "' name = 'txtExchangeId' style='WIDTH: 150px; HEIGHT: 20px' type='text' maxLength='2'  value = '" + oUCC.EXCHANGE_ID + "'>";
                            newRow.Cells.Add(newCell1);
                            newCell2.InnerHtml = "<INPUT  enabled ='true' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class='INPUTTEXT' id='txtUniqueClientCode'   style='WIDTH: 115px; HEIGHT: 20px' type='text' value = '" + oUCC.UCC + "'  maxLength='11'  name='txtUniqueClientCode'>";
                            newRow.Cells.Add(newCell2); 

                            newCell3.InnerHtml = "<INPUT  enabled ='true' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class='INPUTTEXT' id='txtSegmentcode' style='WIDTH: 115px; HEIGHT: 20px' type='text' value = '" + oUCC.SEGMENT_CODE + "' maxLength='2'  name='txtSegmentcode'>";
                            newRow.Cells.Add(newCell3);

                            newCell4.InnerHtml = "<INPUT  enabled ='true'  onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class='INPUTTEXT' id='txtCM_ID'   style='WIDTH: 115px; HEIGHT: 20px' type='text' value = '" + oUCC.CM_ID + "' maxLength='8'   name='txtCM_ID'>";
                            newRow.Cells.Add(newCell4);

                            newCell5.InnerHtml = "<INPUT  enabled ='true' class='INPUTTEXT' id='txtTMCode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px' type='text' value = '" + oUCC.TM_CODE + "' maxLength='8'   name='txtTMCode'>";
                            newRow.Cells.Add(newCell5);

                            this.tblUCC.Rows.Add(newRow);
                            string rowId = newRow.UniqueID;
                            newRow.ID = rowId;

                            newCell6.InnerHtml = "<INPUT enabled ='true'  class='inputButton' id='cmdRemoveUCC' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveUCC_onClick(" + rowId + ")' type='button' value='-' name='cmdRemoveUCC'>";
                            newRow.Cells.Add(newCell6);
                            //this.tblUCC.Rows.Add(newRow);
                            

                            //this.cmdRemoveUCC.Disabled = true;
                        }

                    }
                    this.hdnUccRefUccId.Value = iUCCCount.ToString();
                }

                
                //End




                if (oAcct.ClientSignatories != null)
                {
                    foreach (ClientSignatory oSignatory in oAcct.ClientSignatories)
                    {

                        System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell7 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell8 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();
                        System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();


                        if (hdnCommand.Value != "MODIFY" || oAcct.StatusCode == 1008
                            || oAcct.StatusCode == 1002 || oAcct.StatusCode == 1004 || oAcct.StatusCode == 1009)
                        {
                            newCell0.InnerHtml = "<INPUT enabled='false' readOnly id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference.Replace(",", ";") + "' >";
                            newRow.Cells.Add(newCell0);
                            newCell1.InnerHtml = "<INPUT enabled='false'  readOnly id='txtSignatoryName' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.Name.Replace(",", ";") + "'>";
                            newRow.Cells.Add(newCell1);

                            newCell2.InnerHtml = "<INPUT enabled='false'  readOnly id='txtSignatoryMidname' class = 'inputText' name = 'txtSignatoryMidname' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.MidName.Replace(",", ";") + "'>";
                            newRow.Cells.Add(newCell2);

                            newCell3.InnerHtml = "<INPUT enabled='false'  readOnly id='txtSignatoryLastname' class = 'inputText' name = 'txtSignatoryLastname' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.LastName.Replace(",", ";") + "'>";
                            newRow.Cells.Add(newCell3);
                            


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
                                    strIndicator = "1st Holder Authorised signatory";
                                    break;
                                case 12:
                                    strIndicator = "2nd  Holder Authorised signatory ";
                                    break;
                                case 13:
                                    strIndicator = "3rd Holder Authorised signatory";
                                    break;
                            }
                            this.tblSignatoriesDtls.Rows.Add(newRow);
                            string rowId = newRow.UniqueID;
                            newRow.ID = rowId;
                            newCell4.InnerHtml = "<INPUT enabled='false' readOnly class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' name='txtCategoryText' value = '" + strIndicator + "'>"
                                + "<INPUT  enabled='false'  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '" + oSignatory.Indicator + "' >";
                            newRow.Cells.Add(newCell4);

                            //Added by chandni for Display Encrypted AadharNo
                            string AadharMasked = string.Empty;
                            if (oSignatory.Aadhar.Length != 0 && oSignatory.Aadhar != "")
                            {
                                if (MaskedFields == true)
                                {
                                    AadharMasked = EncryptAdhar(oSignatory.Aadhar);
                                }
                                else
                                {
                                    AadharMasked = oSignatory.Aadhar;
                                }
                            }
                            //End

                            newCell5.InnerHtml = "<input disabled ='true' readOnly  MaxLength='12' onkeypress='eventHandler(\"NUMBER\",\"!*@#$%^\")' class = 'inputText'  id='txtAadhar' name= 'txtAadhar' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + AadharMasked + "'>";
                            newRow.Cells.Add(newCell5);

                            string strIsAdharVerified = "";

                            switch (oSignatory.IsAadharVerified)
                            {
                                case "":
                                    strIsAdharVerified = "--Select--";
                                    break;
                                case "N":
                                    strIsAdharVerified = "No";
                                    break;
                                case "Y":
                                    strIsAdharVerified = "Yes";
                                    break;
                            }

                            newCell6.InnerHtml = "<input disabled ='true'  readOnly class = 'inputText'  id='txtIsAadharverifyText'  style='WIDTH: 150px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly onclick='txtIsAadharverifyText_onclick()' type='text' size='19' name='txtIsAadharverifyText' value = '" + strIsAdharVerified + "' />"
                            + "<input enabled='false' type = hidden id='txtIsAadharverifyValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtIsAadharverifyValue' value ='" + oSignatory.IsAadharVerified + "' >";
                            this.tblSignatoriesDtls.Rows.Add(newRow);
                            string rowId1 = newRow.UniqueID;
                            newRow.ID = rowId;
                            newRow.Cells.Add(newCell6);

                            newCell7.InnerHtml = "<INPUT  disabled ='true'  readOnly class='inputButton' id='cmdRemoveClientSignatory' style='WIDTH: 15px; HEIGHT: 18px' type='button' value='-' name='cmdRemoveClientSignatory'>";
                            newRow.Cells.Add(newCell7);

                        }
                        else
                        {
                            newCell0.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"NUMBER\",\"!*@#$%^\")' id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference.Replace(",", ";") + "' >";
                            newRow.Cells.Add(newCell0);

                            newCell1.InnerHtml = "<INPUT MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryName' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.Name.Replace(",", ";") + "'>";
                            newRow.Cells.Add(newCell1);

                            newCell2.InnerHtml = "<INPUT enabled='true' Maxlenght='20'   id='txtSignatoryMidname' class = 'inputText' name = 'txtSignatoryMidname' style='WIDTH: 148px; HEIGHT: 20px' type='text'  value = '" + oSignatory.MidName.Replace(",", ";") + "'>";
                            newRow.Cells.Add(newCell2);

                            newCell3.InnerHtml = "<INPUT enabled='true' Maxlenght='20'  id='txtSignatoryLastname' class = 'inputText' name = 'txtSignatoryLastname' style='WIDTH: 148px; HEIGHT: 20px' type='text'  value = '" + oSignatory.LastName.Replace(",", ";") + "'>";
                            newRow.Cells.Add(newCell3);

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
                                    strIndicator = "1st Holder Authorised signatory";
                                    break;
                                case 12:
                                    strIndicator = "2nd  Holder Authorised signatory ";
                                    break;
                                case 13:
                                    strIndicator = "3rd Holder Authorised signatory";
                                    break;
                            }
                            this.tblSignatoriesDtls.Rows.Add(newRow);
                            string rowId = newRow.UniqueID;
                            newRow.ID = rowId;
                            newCell4.InnerHtml = "<INPUT class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '" + strIndicator + "'>"
                                + "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '" + oSignatory.Indicator + "' >";
                            newRow.Cells.Add(newCell4);

                            newCell5.InnerHtml = "<input  MaxLength='12' onkeypress='eventHandler(\"NUMBER\",\"!*@#$%^\")' class = 'inputText'  id='txtAadhar' name= 'txtAadhar' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Aadhar + "'>";
                            newRow.Cells.Add(newCell5);

                            string strIsAdharVerified = "";

                            switch (oSignatory.IsAadharVerified)
                            {
                                case "":
                                    strIsAdharVerified = "--Select--";
                                    break;
                                case "N":
                                    strIsAdharVerified = "No";
                                    break;
                                case "Y":
                                    strIsAdharVerified = "Yes";
                                    break;
                            }

                            newCell6.InnerHtml = "<input class = 'inputText'  id='txtIsAadharverifyText' style='WIDTH: 150px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly onclick='txtIsAadharverifyText_onclick()' type='text' size='19' name='txtIsAadharverifyText' value = '" + strIsAdharVerified + "' />"
                            + "<input type = hidden id='txtIsAadharverifyValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtIsAadharverifyValue' value ='" + oSignatory.IsAadharVerified + "' >";

                            this.tblSignatoriesDtls.Rows.Add(newRow);
                            string rowId1 = newRow.UniqueID;
                            newRow.ID = rowId;
                            newRow.Cells.Add(newCell6);

                            newCell7.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveClientSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveClientSignatory_onClick("+ rowId+ ")' type='button' value='-' name='cmdRemoveClientSignatory'>";
                            newRow.Cells.Add(newCell7);
                        }
                    }
                    hdnRefNoSign.Value = oAcct.ClientSignatories.Count.ToString();
                }
                //End
                // Start CMID Mapping Controls Load
                this.chkTrustSupport.Checked = (oAcct.TrustFlag == "Y");

                if (oAcct.TrustCMIDMappings != null)
                {
                    int refCMIDs = 0;
                    foreach (TrustCmidMapping CmIdmapping in oAcct.TrustCMIDMappings)
                    {
                        System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();
                        this.tblCMIDs.Rows.Add(newRow);
                        string id = newRow.UniqueID;
                        newRow.ID = id;
                        string LinkedOnDate = "dd/mm/yyyy";
                        string DLinkedOnDate = "dd/mm/yyyy";

                        if (CmIdmapping.LinkedOn != DateTime.MinValue)
                            LinkedOnDate = CmIdmapping.LinkedOn.ToString("dd/MM/yyyy");

                        if (CmIdmapping.DLinkedOn != DateTime.MinValue)
                            DLinkedOnDate = CmIdmapping.DLinkedOn.ToString("dd/MM/yyyy");

                        ++refCMIDs;
                        newCell1.InnerHtml = "<INPUT  MaxLength='10' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtCMID" + refCMIDs.ToString() + "' name= 'txtCMID' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + CmIdmapping.CMID + "' readonly> <INPUT  onclick='cmdSearchCMID_OnClick(" + refCMIDs.ToString() + ");' class = 'InputButton' id='cmdCMIDHelpList" + refCMIDs.ToString() + "' name = 'cmdCMIDHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
                        newRow.Cells.Add(newCell1);
                        newCell2.InnerHtml = "<INPUT  MaxLength='100'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtCMName" + refCMIDs.ToString() + "' name = 'txtCMName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + CmIdmapping.CMName + "' readonly>";
                        newRow.Cells.Add(newCell2);
                        newCell3.InnerHtml = "<INPUT class = 'inputText'  id='txtExCodeName" + refCMIDs.ToString() + "' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly  type='text' size='19' name='txtExCodeName' value = '" + CmIdmapping.ExchangeID.ToString() + " - " + CmIdmapping.ExchangeName + "' readonly >";
                        newRow.Cells.Add(newCell3);
                        newCell4.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' onblur='validateDate(this,this.value)' class = 'inputText' id='txtLinkedDate" + refCMIDs.ToString() + "' name = 'txtLinkedDate' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + LinkedOnDate + "' readonly>";
                        newRow.Cells.Add(newCell4);
                        newCell5.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' onblur='validateDate(this,this.value)' class = 'inputText' id='txtDLinkedDate" + refCMIDs.ToString() + "' name = 'txtDLinkedDate' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + DLinkedOnDate + "' readonly>";
                        newRow.Cells.Add(newCell5);
                        newCell6.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveCMID" + refCMIDs.ToString() + "' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveCMID_onClick(" + id + ")' type='button' value='-' name='cmdRemoveCMID'>";
                        newRow.Cells.Add(newCell6);
                    }
                    this.hdnRefCMIDs.Value = refCMIDs.ToString();
                }
                //End CMID Mapping Controls Load
                //	chk register only
                if (oAcct.StatusCode >= 1001)
                {
                    this.chkRegisterOnly.Checked = false;
                    this.chkRegisterOnly.Disabled = true;
                }
                // Document
                foreach (ListItem document in ChklstDocumentRecieved.Items)
                {
                    if ((System.Int32.Parse(document.Value.Trim()) & oAcct.DocumentRecieved) != 0)
                    {
                        document.Selected = true;
                    }
                }
                //Special Accts

                foreach (ListItem SpecialAcct in ChkSpecialAcct.Items)
                {
                    if ((System.Int32.Parse(SpecialAcct.Value.Trim()) & oAcct.SpecialAccount) != 0)
                    {
                        SpecialAcct.Selected = true;
                    }
                }
                //client id 			
                if (oAcct.ClientId.ToString().Trim() != "" && oAcct.ClientId != -1 && oAcct.ClientId != 0)
                {
                    this.lblClient.Text = "Client [" + oAcct.ClientId + "]";
                    this.hdnClientId.Value = oAcct.ClientId.ToString();
                }
                else
                    this.lblClient.Text = "";
                // Total Number of signatures
                string sClientId = oAcctMngr.getClientIdFromAcctId(long.Parse(sAcctId));
                if (sClientId == "" || sClientId.Length == 0)
                    txtTotalNoOfImages.Value = (oAcctMngr.GetTotalNoOfImagesTmp(sAcctId, "CLIENT")).ToString();
                else
                    txtTotalNoOfImages.Value = (oAcctMngr.GetTotalNoOfImages(sAcctId, "CLIENT")).ToString();
                // 
                if (oAcct.StatusCode == 1008 || oAcct.StatusCode == 1002 ||
                    oAcct.StatusCode == 1004 || oAcct.StatusCode == 1009)
                {
                    this.hdnStatusCode.Value = oAcct.StatusCode.ToString().Trim();
                }

                // Get POA AccctID

                NameValueCollection oClientPOA = new NameValueCollection();
                string sMode = "";
                if (Request.QueryString["CLIENT_MODE"] == "VIEW_EXST")
                {
                    sMode = "EXST";
                }
                oClientPOA = oAcctMngr.GetPOAAccountID(sAcctId, sMode);
                if (oClientPOA.HasKeys())
                {
                    if (oClientPOA.AllKeys.Length > 0)
                    {
                        this.lstPOANumber.Items.Clear();
                        for (int i = oClientPOA.AllKeys.Length - 1; i >= 0; i--)
                        {
                            System.Web.UI.WebControls.ListItem oClientPOAId = new ListItem();
                            oClientPOAId.Text = oClientPOA.Keys[i].ToString();
                            //oClientPOAId.Value = oClientPOA.GetValues(i)[0]; 		
                            oClientPOAId.Value = oClientPOA.GetValues(i)[0] + "~" + (oAcctMngr.GetTotalNoOfImages(oClientPOA.GetValues(i)[0], "POA")).ToString() + "~" + oAcctMngr.getPOAIdFromAcctId(long.Parse(oClientPOA.GetValues(i)[0])) + " ";
                            this.lstPOANumber.Items.Add(oClientPOAId);
                        }
                    }
                }
                else
                {
                    this.lstPOANumber.SelectedIndex = 0;
                }
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "fillForm() End");
            }
            catch (Exception ex)
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "fillForm() Exception:  " + ex.Message + "");
                string sScriptHtml = "<script> alert('Error occured while loading Data ')</script>";
                this.RegisterClientScriptBlock("script", sScriptHtml);
            }
            return true;
        }

        private bool renderXMLAcctType()
        {
            AccountManager oAM = new AccountManager();
            oAM.ConnCdsl = this.oCdslCon;
            oAM.ConnSys = this.oConn;
            string script = "";
            script += "<xml id='XMLAccntTypesDetails'>";
            script += oAM.GetBeneficiaryAccountTypesDetailsXML("00");
            script += "</xml>";
            this.RegisterClientScriptBlock("xml", script);
            return true;
        }

        private bool renderXMLProducts()
        {
            AccountManager oAM = new AccountManager();
            oAM.ConnCdsl = this.oCdslCon;
            oAM.ConnSys = this.oConn;
            string script = "";
            script += "<xml id='XMLProductsDetails'>";
            script += oAM.GetProductTypesDetailsXML("00");
            script += "</xml>";
            this.RegisterClientScriptBlock("xmlPrd", script);
            return true;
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
        private bool listBind(string mode)
        {
            ///cmdAddNew
            this.cmdAddNew.Attributes["onclick"] = "return cmdAddNew_onClick();";
            ///Account Manager 					
            AccountManager oAM = new AccountManager();
            oAM.ConnCdsl = this.oCdslCon;
            oAM.ConnSys = this.oConn;
            /// CDSL Bomaster 
            CDSL.CDSLBOMaster CDSLBoMaster = new CDSLBOMaster();
            CDSLBoMaster.ConnCdsl = this.oCdslCon;
            /// CORE Bomaster 												
            BOMaster Bomaster = new BOMaster();
            Bomaster.DataConnection = this.oConn;
            //General Details : Occupation		
            /*	   
			this.lstHldrOccupation.Items.Clear();  	
			NameValueCollection oOccupations = new NameValueCollection();
			oOccupations = oAM.GetOccupations(); 			
			for (int i=oOccupations.AllKeys.Length-1  ;i>=0; i--)			
			{
				System.Web.UI.WebControls.ListItem  oOccupation = new ListItem();   
				oOccupation.Text = oOccupations.GetKey(i);
				oOccupation.Value = oOccupations.GetValues(i)[0].Trim(); 		
				this.lstHldrOccupation.Items.Add(oOccupation);  
			}			*/

            ///General Details : Annual Income									
            this.lstHldrAnnualIncome.Items.Clear();
            NameValueCollection oAnnualIncomeCodes = new NameValueCollection();
            oAnnualIncomeCodes = oAM.GetIncomeCodes();

            if (mode != "VIEW")
            {
                oAnnualIncomeCodes.Remove("1 LAKHS TO 2 LAKHS");
                oAnnualIncomeCodes.Remove("2 LAKHS TO 5 LAKHS");
                oAnnualIncomeCodes.Remove("5 LAKHS & ABOVE");
                oAnnualIncomeCodes.Remove("NOT AVAILABLE");
            }
            //oAnnualIncomeCodes.Remove("25,00,001 TO 100,00,000");
            //oAnnualIncomeCodes.Remove("MORE THAN 100,00,000");
            //oAnnualIncomeCodes.Remove("MORE THAN 25,00,000");

            for (int i = oAnnualIncomeCodes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oAnnualIncomeCode = new ListItem();

                oAnnualIncomeCode.Text = oAnnualIncomeCodes.GetKey(i);
                oAnnualIncomeCode.Value = oAnnualIncomeCodes.GetValues(i)[0].Trim();
                this.lstHldrAnnualIncome.Items.Add(oAnnualIncomeCode);
            }

            //For Second Holder
            this.lstSecHldrAnnualIncome.Items.Clear();
            NameValueCollection oAnnualSecIncomeCodes = new NameValueCollection();
            oAnnualSecIncomeCodes = oAM.GetIncomeCodes();

            if (mode != "VIEW")
            {
                oAnnualSecIncomeCodes.Remove("1 LAKHS TO 2 LAKHS");
                oAnnualSecIncomeCodes.Remove("2 LAKHS TO 5 LAKHS");
                oAnnualSecIncomeCodes.Remove("5 LAKHS & ABOVE");
                oAnnualSecIncomeCodes.Remove("NOT AVAILABLE");
            }

            for (int i = oAnnualSecIncomeCodes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oSecIncomeCode = new ListItem();

                oSecIncomeCode.Text = oAnnualSecIncomeCodes.GetKey(i);
                oSecIncomeCode.Value = oAnnualSecIncomeCodes.GetValues(i)[0].Trim();
                this.lstSecHldrAnnualIncome.Items.Add(oSecIncomeCode);
            }
            //End
            //For Third Holder
            this.lstThrdHldrAnnualIncome.Items.Clear();
            NameValueCollection oAnnualThirdIncomeCodes = new NameValueCollection();
            oAnnualThirdIncomeCodes = oAM.GetIncomeCodes();
            if (mode != "VIEW")
            {
                oAnnualThirdIncomeCodes.Remove("1 LAKHS TO 2 LAKHS");
                oAnnualThirdIncomeCodes.Remove("2 LAKHS TO 5 LAKHS");
                oAnnualThirdIncomeCodes.Remove("5 LAKHS & ABOVE");
                oAnnualThirdIncomeCodes.Remove("NOT AVAILABLE");
            }
            for (int i = oAnnualThirdIncomeCodes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oThirdIncomeCode = new ListItem();

                oThirdIncomeCode.Text = oAnnualThirdIncomeCodes.GetKey(i);
                oThirdIncomeCode.Value = oAnnualThirdIncomeCodes.GetValues(i)[0].Trim();
                this.lstThrdHldrAnnualIncome.Items.Add(oThirdIncomeCode);
            }
            //End
            ///General Details : Nationality
            this.lstHldrNationality.Items.Clear();
            NameValueCollection oNationalities = new NameValueCollection();
            oNationalities = oAM.GetNationalities();
            for (int i = oNationalities.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oNationality = new ListItem();
                oNationality.Text = oNationalities.GetKey(i);
                oNationality.Value = oNationalities.GetValues(i)[0].Trim();
                this.lstHldrNationality.Items.Add(oNationality);
            }

            DataView oDVMobileEmailRelation = oAM.GetMobileEmailRelationShipMaster();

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

            ///General Details : Geogra.
            this.lstGeograph.Items.Clear();
            NameValueCollection oGeographicalCodes = new NameValueCollection();
            oGeographicalCodes = oAM.GetGeographicalCodes();
            for (int i = oGeographicalCodes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oGeographicalCode = new ListItem();
                oGeographicalCode.Text = oGeographicalCodes.GetKey(i);
                oGeographicalCode.Value = oGeographicalCodes.GetValues(i)[0].Trim();
                this.lstGeograph.Items.Add(oGeographicalCode);
            }
            ///General Details : Education
            this.lstHldrEducation.Items.Clear();
            NameValueCollection oEducationCodes = new NameValueCollection();
            oEducationCodes = oAM.GetEducationCodes();
            for (int i = oEducationCodes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oEducationCode = new ListItem();
                oEducationCode.Text = oEducationCodes.GetKey(i);
                oEducationCode.Value = oEducationCodes.GetValues(i)[0].Trim();
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "oEducationCode.Value : " + oEducationCode.Value);
                this.lstHldrEducation.Items.Add(oEducationCode);
            }
            ///General Details : Sex			
            this.lstHldrSex.Items.Clear();
            NameValueCollection oSexCodes = new NameValueCollection();
            oSexCodes = oAM.GetSexCodes();
            for (int i = oSexCodes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oSexCode = new ListItem();
                oSexCode.Text = oSexCodes.GetKey(i);
                oSexCode.Value = oSexCodes.GetValues(i)[0].Trim();
                this.lstHldrSex.Items.Add(oSexCode);
            }
            /// Phone Ind 
            this.lstHldrPriPhoneInd.Items.Clear();
            NameValueCollection oPhoneTypes = new NameValueCollection();
            oPhoneTypes = oAM.GetPhoneTypes();
            System.Web.UI.WebControls.ListItem oPhoneType;
            oPhoneType = new ListItem();
            oPhoneType.Text = "";
            oPhoneType.Value = "";
            this.lstHldrPriPhoneInd.Items.Add(oPhoneType);
            oPhoneType = new ListItem();
            oPhoneType.Text = "";
            oPhoneType.Value = "";
            this.lstHldrSecPhoneInd.Items.Add(oPhoneType);
            oPhoneType = new ListItem();
            oPhoneType.Text = "";
            oPhoneType.Value = "";
            this.lstPOAAltPhInd.Items.Add(oPhoneType);
            oPhoneType = new ListItem();
            oPhoneType.Text = "";
            oPhoneType.Value = "";
            this.lstPOAPriPhInd.Items.Add(oPhoneType);
            oPhoneType = new ListItem();
            oPhoneType.Text = "";
            oPhoneType.Value = "";
            this.lstNRIFAltPhoneInd.Items.Add(oPhoneType);
            oPhoneType = new ListItem();
            oPhoneType.Text = "";
            oPhoneType.Value = "";
            this.lstNRIFPhoneInd.Items.Add(oPhoneType);
            oPhoneType = new ListItem();
            oPhoneType.Text = "";
            oPhoneType.Value = "";
            this.lstNRILAltPhnInd.Items.Add(oPhoneType);
            oPhoneType = new ListItem();
            oPhoneType.Text = "";
            oPhoneType.Value = "";
            this.lstNRILPhnInd.Items.Add(oPhoneType);
            oPhoneType = new ListItem();
            oPhoneType.Text = "";
            oPhoneType.Value = "";
            //this.lstNGPhnInd.Items.Add(oPhoneType); 
            oPhoneType = new ListItem();
            oPhoneType.Text = "";
            oPhoneType.Value = "";
            //this.lstGardianPhnInd.Items.Add(oPhoneType); 

            oPhoneType = new ListItem();
            oPhoneType.Text = "";
            oPhoneType.Value = "";
            //this.lstGrdAltPhnInd.Items.Add(oPhoneType);

            oPhoneType = new ListItem();
            oPhoneType.Text = "";
            oPhoneType.Value = "";
            //this.ddlSecNomineePhoneIndicator.Items.Add(oPhoneType);

            oPhoneType = new ListItem();
            oPhoneType.Text = "";
            oPhoneType.Value = "";
            //this.ddlThirdNomineePhoneIndicator.Items.Add(oPhoneType);
            for (int i = oPhoneTypes.AllKeys.Length - 1; i >= 0; i--)
            {
                oPhoneType = new ListItem();
                oPhoneType.Text = oPhoneTypes.GetKey(i);
                oPhoneType.Value = oPhoneTypes.GetValues(i)[0].Trim();
                this.lstHldrPriPhoneInd.Items.Add(oPhoneType);

                System.Web.UI.WebControls.ListItem oPhoneType2 = new ListItem();
                oPhoneType2.Text = oPhoneTypes.GetKey(i);
                oPhoneType2.Value = oPhoneTypes.GetValues(i)[0].Trim();
                this.lstHldrSecPhoneInd.Items.Add(oPhoneType2);

                System.Web.UI.WebControls.ListItem oPhoneType5 = new ListItem();
                oPhoneType5.Text = oPhoneTypes.GetKey(i);
                oPhoneType5.Value = oPhoneTypes.GetValues(i)[0].Trim();
                this.lstNRILPhnInd.Items.Add(oPhoneType5);

                System.Web.UI.WebControls.ListItem oPhoneType6 = new ListItem();
                oPhoneType6.Text = oPhoneTypes.GetKey(i);
                oPhoneType6.Value = oPhoneTypes.GetValues(i)[0].Trim();
                this.lstNRILAltPhnInd.Items.Add(oPhoneType6);

                System.Web.UI.WebControls.ListItem oPhoneType7 = new ListItem();
                oPhoneType7.Text = oPhoneTypes.GetKey(i);
                oPhoneType7.Value = oPhoneTypes.GetValues(i)[0].Trim();
                this.lstNRIFPhoneInd.Items.Add(oPhoneType7);

                System.Web.UI.WebControls.ListItem oPhoneType8 = new ListItem();
                oPhoneType8.Text = oPhoneTypes.GetKey(i);
                oPhoneType8.Value = oPhoneTypes.GetValues(i)[0].Trim();
                this.lstNRIFAltPhoneInd.Items.Add(oPhoneType8);

                System.Web.UI.WebControls.ListItem oPhoneType9 = new ListItem();
                oPhoneType9.Text = oPhoneTypes.GetKey(i);
                oPhoneType9.Value = oPhoneTypes.GetValues(i)[0].Trim();
                //this.lstNGPhnInd.Items.Add(oPhoneType9);  

                System.Web.UI.WebControls.ListItem oPhoneType13 = new ListItem();
                oPhoneType13.Text = oPhoneTypes.GetKey(i);
                oPhoneType13.Value = oPhoneTypes.GetValues(i)[0].Trim();
                //this.lstGardianPhnInd.Items.Add(oPhoneType13); 

                System.Web.UI.WebControls.ListItem oPhoneType10 = new ListItem();
                oPhoneType10.Text = oPhoneTypes.GetKey(i);
                oPhoneType10.Value = oPhoneTypes.GetValues(i)[0].Trim();
                //this.lstGrdAltPhnInd.Items.Add(oPhoneType10);    

                System.Web.UI.WebControls.ListItem oPhoneType11 = new ListItem();
                oPhoneType11.Text = oPhoneTypes.GetKey(i);
                oPhoneType11.Value = oPhoneTypes.GetValues(i)[0].Trim();
                this.lstPOAPriPhInd.Items.Add(oPhoneType11);

                System.Web.UI.WebControls.ListItem oPhoneType12 = new ListItem();
                oPhoneType12.Text = oPhoneTypes.GetKey(i);
                oPhoneType12.Value = oPhoneTypes.GetValues(i)[0].Trim();
                this.lstPOAAltPhInd.Items.Add(oPhoneType12);
                //kajal
                System.Web.UI.WebControls.ListItem oPhoneType14 = new ListItem();
                oPhoneType14.Text = oPhoneTypes.GetKey(i);
                oPhoneType14.Value = oPhoneTypes.GetValues(i)[0].Trim();
                //this.ddlSecNomineePhoneIndicator.Items.Add(oPhoneType14);

                System.Web.UI.WebControls.ListItem oPhoneType15 = new ListItem();
                oPhoneType15.Text = oPhoneTypes.GetKey(i);
                oPhoneType15.Value = oPhoneTypes.GetValues(i)[0].Trim();
                //this.ddlThirdNomineePhoneIndicator.Items.Add(oPhoneType15);  

            }
            lstHldrPriPhoneInd.Value = "M";
            ///Nominee Details : Relation ship 						
            this.lstNomineeRelation.Items.Clear();
            oDVRelations = oAM.GetNomineeGuardianRelations();
            this.lstNomineeRelation.DataSource = oDVRelations;
            this.lstNomineeRelation.DataTextField = "DESCRIPTION";
            this.lstNomineeRelation.DataValueField = "RELATIONSHIP_CODE";
            this.lstNomineeRelation.DataBind();
            // Nominee Guardian RelationShip 
            this.ddlNomineeGuardianRelationship.Items.Clear();
            oNGRelations = oAM.GetNomineeGuardianRelations();
            this.ddlNomineeGuardianRelationship.DataSource = oNGRelations;
            this.ddlNomineeGuardianRelationship.DataTextField = "DESCRIPTION";
            this.ddlNomineeGuardianRelationship.DataValueField = "RELATIONSHIP_CODE";
            this.ddlNomineeGuardianRelationship.DataBind();

            ///Second Nominee Details : Relation ship 						
            this.lstSecNomineeRelationshipCode.Items.Clear();
            oSecNomineeRelations = oAM.GetNomineeGuardianRelations();
            this.lstSecNomineeRelationshipCode.DataSource = oSecNomineeRelations;
            this.lstSecNomineeRelationshipCode.DataTextField = "DESCRIPTION";
            this.lstSecNomineeRelationshipCode.DataValueField = "RELATIONSHIP_CODE";
            this.lstSecNomineeRelationshipCode.DataBind();

            //Second Nominee Guardian RelationShip 
            this.ddlSecNomineeGuardianRelationship.Items.Clear();
            oSecgrdnRelations = oAM.GetNomineeGuardianRelations();
            this.ddlSecNomineeGuardianRelationship.DataSource = oSecgrdnRelations;
            this.ddlSecNomineeGuardianRelationship.DataTextField = "DESCRIPTION";
            this.ddlSecNomineeGuardianRelationship.DataValueField = "RELATIONSHIP_CODE";
            this.ddlSecNomineeGuardianRelationship.DataBind();


            ///Third Nominee Details : Relation ship 						
            this.ddlThirdNomineeRelationshipCode.Items.Clear();
            oThirdNomineeRelations = oAM.GetNomineeGuardianRelations();
            this.ddlThirdNomineeRelationshipCode.DataSource = oThirdNomineeRelations;
            this.ddlThirdNomineeRelationshipCode.DataTextField = "DESCRIPTION";
            this.ddlThirdNomineeRelationshipCode.DataValueField = "RELATIONSHIP_CODE";
            this.ddlThirdNomineeRelationshipCode.DataBind();

            //Third Nominee Guardian RelationShip 
            this.ddlThirdNomineeGuardianRelationship.Items.Clear();
            oThirdgrdnRelations = oAM.GetNomineeGuardianRelations();
            this.ddlThirdNomineeGuardianRelationship.DataSource = oThirdgrdnRelations;
            this.ddlThirdNomineeGuardianRelationship.DataTextField = "DESCRIPTION";
            this.ddlThirdNomineeGuardianRelationship.DataValueField = "RELATIONSHIP_CODE";
            this.ddlThirdNomineeGuardianRelationship.DataBind();

            //Guardian RelationShip

            this.lstGrdRelationshipCode.Items.Clear();
            oGRDRelations = oAM.GetNomineeGuardianRelations();
            this.lstGrdRelationshipCode.DataSource = oGRDRelations;
            this.lstGrdRelationshipCode.DataTextField = "DESCRIPTION";
            this.lstGrdRelationshipCode.DataValueField = "RELATIONSHIP_CODE";
            this.lstGrdRelationshipCode.DataBind();

            //End 
            ///Financial Details : Div bank Accnt type			
            this.lstDivBankAcctType.Items.Clear();
            NameValueCollection oBankAccntTypes = new NameValueCollection();
            oBankAccntTypes = oAM.GetBankAccntTypes();
            //Added By Jigar on 14-April...
            //Start
            System.Web.UI.WebControls.ListItem oSelectBankAcctType = new ListItem();
            oSelectBankAcctType.Text = "-- SELECT --";
            oSelectBankAcctType.Value = "-1";
            this.lstDivBankAcctType.Items.Add(oSelectBankAcctType);
            //End
            for (int i = oBankAccntTypes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oAccountType = new ListItem();
                System.Web.UI.WebControls.ListItem oAccountType2 = new ListItem();
                oAccountType.Text = oBankAccntTypes.GetKey(i);
                oAccountType2.Text = oBankAccntTypes.GetKey(i);
                oAccountType.Value = oBankAccntTypes.GetValues(i)[0].Trim();
                oAccountType2.Value = oBankAccntTypes.GetValues(i)[0].Trim();
                this.lstDivBankAcctType.Items.Add(oAccountType);
                //this.lstBankAcctType.Items.Add(oAccountType2);
            }
            //added
            this.lstDivBankAcctType.SelectedIndex = 0;
            //end

            //Added By Chandani on 30-11-2016 for Nominee Bank Acct Type
            this.ddlOtherBankAcctType.Items.Clear();
            NameValueCollection oNomineeBankAccntTypes = new NameValueCollection();
            oNomineeBankAccntTypes = oAM.GetBankAccntTypes();

            System.Web.UI.WebControls.ListItem oNomineeSelectBankAcctType = new ListItem();
            oNomineeSelectBankAcctType.Text = "-- SELECT --";
            oNomineeSelectBankAcctType.Value = "-1";
            this.ddlOtherBankAcctType.Items.Add(oNomineeSelectBankAcctType);

            //End
            for (int i = oNomineeBankAccntTypes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oAccountType = new ListItem();
                System.Web.UI.WebControls.ListItem oAccountType2 = new ListItem();
                oAccountType.Text = oNomineeBankAccntTypes.GetKey(i);
                oAccountType2.Text = oNomineeBankAccntTypes.GetKey(i);
                oAccountType.Value = oNomineeBankAccntTypes.GetValues(i)[0].Trim();
                oAccountType2.Value = oNomineeBankAccntTypes.GetValues(i)[0].Trim();
                this.ddlOtherBankAcctType.Items.Add(oAccountType);
                //this.lstBankAcctType.Items.Add(oAccountType2);
            }
            this.ddlOtherBankAcctType.SelectedIndex = 0;

            //For Second Nominee Bank Acct Type
            this.ddlSecNomineeOtherBankAcctType.Items.Clear();
            NameValueCollection oSecNomineeBankAccntTypes = new NameValueCollection();
            oSecNomineeBankAccntTypes = oAM.GetBankAccntTypes();

            System.Web.UI.WebControls.ListItem oSecNomineeSelectBankAcctType = new ListItem();
            oSecNomineeSelectBankAcctType.Text = "-- SELECT --";
            oSecNomineeSelectBankAcctType.Value = "-1";
            this.ddlSecNomineeOtherBankAcctType.Items.Add(oSecNomineeSelectBankAcctType);
            //End
            for (int i = oSecNomineeBankAccntTypes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oAccountType = new ListItem();
                System.Web.UI.WebControls.ListItem oAccountType2 = new ListItem();
                oAccountType.Text = oSecNomineeBankAccntTypes.GetKey(i);
                oAccountType2.Text = oSecNomineeBankAccntTypes.GetKey(i);
                oAccountType.Value = oSecNomineeBankAccntTypes.GetValues(i)[0].Trim();
                oAccountType2.Value = oSecNomineeBankAccntTypes.GetValues(i)[0].Trim();
                this.ddlSecNomineeOtherBankAcctType.Items.Add(oAccountType);
                //this.lstBankAcctType.Items.Add(oAccountType2);
            }
            this.ddlSecNomineeOtherBankAcctType.SelectedIndex = 0;

            //For Third Nominee Bank Acct Type
            this.ddlThirdNomineeOtherBankAcctType.Items.Clear();
            NameValueCollection oThirdNomineeBankAccntTypes = new NameValueCollection();
            oThirdNomineeBankAccntTypes = oAM.GetBankAccntTypes();

            System.Web.UI.WebControls.ListItem oThirdNomineeSelectBankAcctType = new ListItem();
            oThirdNomineeSelectBankAcctType.Text = "-- SELECT --";
            oThirdNomineeSelectBankAcctType.Value = "-1";
            this.ddlThirdNomineeOtherBankAcctType.Items.Add(oThirdNomineeSelectBankAcctType);
            //End
            for (int i = oThirdNomineeBankAccntTypes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oAccountType = new ListItem();
                System.Web.UI.WebControls.ListItem oAccountType2 = new ListItem();
                oAccountType.Text = oThirdNomineeBankAccntTypes.GetKey(i);
                oAccountType2.Text = oThirdNomineeBankAccntTypes.GetKey(i);
                oAccountType.Value = oThirdNomineeBankAccntTypes.GetValues(i)[0].Trim();
                oAccountType2.Value = oThirdNomineeBankAccntTypes.GetValues(i)[0].Trim();
                this.ddlThirdNomineeOtherBankAcctType.Items.Add(oAccountType);
                //this.lstBankAcctType.Items.Add(oAccountType2);
            }
            this.ddlThirdNomineeOtherBankAcctType.SelectedIndex = 0;
            //End 
            ///Financial Details : Currency
			this.lstDivBankCurrency.Items.Clear();
            NameValueCollection oCurrTypes = new NameValueCollection();
            oCurrTypes = oAM.GetDivBankCurrencyTypes();
            //Added By Jigar on 14-April...
            //Start
            System.Web.UI.WebControls.ListItem oSelectCurrType = new ListItem();
            oSelectCurrType.Text = "-- SELECT --";
            oSelectCurrType.Value = "-1";
            this.lstDivBankCurrency.Items.Add(oSelectCurrType);
            //End
            for (int i = oCurrTypes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oCurrType = new ListItem();
                System.Web.UI.WebControls.ListItem oCurrType2 = new ListItem();
                oCurrType.Text = oCurrTypes.GetKey(i);
                oCurrType2.Text = oCurrTypes.GetKey(i);
                oCurrType.Value = oCurrTypes.GetValues(i)[0];
                oCurrType2.Value = oCurrTypes.GetValues(i)[0];
                this.lstDivBankCurrency.Items.Add(oCurrType);
                //this.lstBankCurrency.Items.Add(oCurrType2);  				 
            }
            //added
            this.lstDivBankCurrency.SelectedIndex = 0;
            //end							
            ///OD:Charges Bank Accnt Type   
            this.lstChrBankAccntType.Items.Clear();
            NameValueCollection oCBankAccntTypes = new NameValueCollection();
            oCBankAccntTypes = Bomaster.GetChargeBankAccntTypes();

            System.Web.UI.WebControls.ListItem oSelectAccountType = new ListItem();
            oSelectAccountType.Text = "-- SELECT --";
            oSelectAccountType.Value = "-1";
            this.lstChrBankAccntType.Items.Add(oSelectAccountType);
            for (int i = oCBankAccntTypes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oAccountType = new ListItem();
                oAccountType.Text = oCBankAccntTypes.GetKey(i);
                oAccountType.Value = oCBankAccntTypes.GetValues(i)[0].Trim();
                this.lstChrBankAccntType.Items.Add(oAccountType);
            }
            /// Other Details:Statement Frequency
            this.lstStmtFreq.Items.Clear();
            NameValueCollection oFrequencies = new NameValueCollection();
            oFrequencies = oAM.GetFrequencies();
            for (int i = oFrequencies.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oFrequency = new ListItem();
                oFrequency.Text = oFrequencies.GetKey(i);
                oFrequency.Value = oFrequencies.GetValues(i)[0];
                this.lstStmtFreq.Items.Add(oFrequency);
            }
            this.lstStmtFreq.SelectedIndex = 1;
            ///Financial Details : TDS	
            ///
            this.lstHldrTaxDedStat.Items.Clear();
            NameValueCollection oTaxDedTypes = new NameValueCollection();
            oTaxDedTypes = oAM.GetTDSTypes();
            if (oTaxDedTypes == null)
            {
                this.lblMsg.Text = oAM.GetLastError();
                return false;
            }
            for (int i = oTaxDedTypes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oTaxDedType = new ListItem();
                oTaxDedType.Text = oTaxDedTypes.GetKey(i);
                oTaxDedType.Value = oTaxDedTypes.GetValues(i)[0].Trim();
                //if (oTaxDedTypes.GetValues(i)[0]== CDSL.TDS.ResidentIndividual)
                this.lstHldrTaxDedStat.Items.Add(oTaxDedType);
            }

            /// bind document check list 
            oDVRequiredDocuments = oAM.GetRequiredDocuments("00");
            this.ChklstDocumentRecieved.DataSource = oDVRequiredDocuments;
            this.ChklstDocumentRecieved.DataBind();
            //bind Corr State

            //oDVGSTState = oAM.GetGSTStateMaster(this.hdnSelectedItem.Value.Trim());

            //ddlState.Items.Clear();
            //ddlState.DataSource = oDVGSTState;
            //ddlState.DataTextField = "STATE_NAME";
            //ddlState.DataValueField = "STATE_CODE";
            //this.ddlState.DataBind();
            StateBind(null, null);
            PermStateBind(null, null);
            //end

            // Bind Group Name DropDown
            string sEmailSupport = "";
            CDSLBoMaster = new CDSLBOMaster();
            CDSLBoMaster.ConnCdsl = this.oCdslCon;
            CDSLBoMaster.Initialize();
            sEmailSupport = CDSLBoMaster.GetValueForKey("EMAIL_SUPPORT");
            if (sEmailSupport == "Y")
            {
                this.lstGroup.Items.Clear();
                DataSet dsGroups = new DataSet();
                oAM.dataConnection = this.oCdslCon;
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
                        this.lblMsg.Text = "[Error getting Group Details :] " + oAM.GetLastError();
                        string sScriptHtml = "<script> alert('" + this.lblMsg.Text + "')</script>";
                        return false;
                    }
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Error getting Group Details : " + oAM.GetLastError());
                }
            }
            return true;
        }
        public string StateBind(string sClient_Mode, string selectedVal)
        {
            try
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "StateBind() Start");
                AccountManager oAM = new AccountManager();
                oAM.ConnCdsl = this.oCdslCon;
                oAM.ConnSys = this.oConn;

                string mode = sClient_Mode;
                oDVGSTState = oAM.GetGSTStateMaster(this.hdnSelectedItem.Value.Trim(), sClient_Mode);

                ddlState.Items.Clear();
                ddlState.DataSource = oDVGSTState;
                ddlState.DataTextField = "STATE_NAME";
                ddlState.DataValueField = "STATE_NAME";
                this.ddlState.DataBind();

                ListItem item = ddlState.Items.FindByValue(selectedVal);
                if (item == null)
                {
                    ddlState.Items.Insert(1, selectedVal);
                }
            }
            catch (Exception ex)
            {
                this.lblMsg.Text = ex.Message;
                //return ex.Message;
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "StateBind() Exception: " + ex.Message + "");

            }
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "StateBind() End");
            return selectedVal;
        }
        public string PermStateBind(string sClient_Mode, string selectedVal)
        {
            try
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "PermStateBind() Start");
                AccountManager oAM = new AccountManager();
                oAM.ConnCdsl = this.oCdslCon;
                oAM.ConnSys = this.oConn;

                string mode = sClient_Mode;
                oDVGSTState = oAM.GetGSTStateMaster(this.hdnSelectedItem.Value.Trim(), sClient_Mode);

                ddlNRILState.Items.Clear();
                ddlNRILState.DataSource = oDVGSTState;
                ddlNRILState.DataTextField = "STATE_NAME";
                ddlNRILState.DataValueField = "STATE_NAME";
                this.ddlNRILState.DataBind();

                ListItem item = ddlNRILState.Items.FindByValue(selectedVal);
                if (item == null)
                {
                    ddlNRILState.Items.Insert(1, selectedVal);
                }
            }
            catch (Exception ex)
            {
                this.lblMsg.Text = ex.Message;
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "PermStateBind() Exception: " + ex.Message + "");
                //return ex.Message;
            }
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "PermStateBind() End");
            return selectedVal;
        }
        private bool validateTrustCMIDs(ref eDPBOS.CDSL.CDSLSimpleAcct oAccount)
        {
            oAccount.TrustCMIDMappings = new ArrayList();
            oAccount.TrustFlag = Convert.ToBoolean(chkTrustSupport.Checked) ? "Y" : "N";
            if (Request.Form["txtCMID"] != null)
            {
                string Cmid = Request.Form["txtCMID"].ToString();
                string cmName = Request.Form["txtCMName"].ToString();
                string ExchangeId = Request.Form["txtExCodeName"].ToString();
                string ldate = Request.Form["txtLinkedDate"].ToString();
                string dldate = Request.Form["txtDLinkedDate"].ToString();
                string[] Cmids = Cmid.Split(',');
                string[] cmNames = cmName.Split(',');
                string[] ExchangeIds = ExchangeId.Split(',');
                string[] ldates = ldate.Split(',');
                string[] dldates = dldate.Split(',');

                for (int i = 0; i < Cmids.Length; i++)
                {
                    if (Cmids[i] != string.Empty)
                    {
                        TrustCmidMapping CMIDMapping = new TrustCmidMapping();
                        //change the line so that it will start with digit 2 and not from zero
                        //oSignatory.Number  = i ;
                        CMIDMapping.CMID = Cmids[i];
                        CMIDMapping.CMName = cmNames[i];
                        CMIDMapping.ExchangeID = Convert.ToInt32(ExchangeIds[i].Split('-')[0]);
                        CMIDMapping.ExchangeName = Convert.ToString(ExchangeIds[i].Split('-')[1]);
                        //string ldate = ((HtmlInputText)tblCMIDs.Rows[i].Cells[3].Controls[0]).Value; 
                        //string dldate = ((HtmlInputText)tblCMIDs.Rows[i].Cells[4].Controls[0]).Value; 
                        try
                        {
                            if (ldates[i] != "dd/mm/yyyy")
                            {

                                CMIDMapping.LinkedOn = DateTime.Parse(ldates[i], format);

                            }
                            else
                            {
                                CMIDMapping.LinkedOn = DateTime.Now.Date;
                            }
                        }
                        catch (Exception ex)
                        {
                            CMIDMapping.LinkedOn = DateTime.Now.Date;
                        }
                        try
                        {
                            if (dldates[i] != "dd/mm/yyyy")
                            {
                                CMIDMapping.DLinkedOn = DateTime.Parse(dldates[i], format);
                            }
                            else
                            {
                                CMIDMapping.DLinkedOn = System.DateTime.MinValue; ;
                            }
                        }
                        catch (Exception ex)
                        {
                            CMIDMapping.DLinkedOn = System.DateTime.MinValue; ;
                        }
                        CMIDMapping.IsActive = "Y";
                        oAccount.TrustCMIDMappings.Add(CMIDMapping);
                    }
                }
            }
            return true;
        }
        public bool ValidateUCCdetails(ref eDPBOS.CDSL.CDSLSimpleAcct oAccount)
        {
            try
            {
                string sErrMsg = "";
                oAccount.UCCdetails = new ArrayList();
                if (Request.Form["lstConsentflag"] != null)
                {
                    string sConsentflag = Request.Form["lstConsentflag"].ToString();
                    string sExchangeId = Request.Form["txtExchangeId"].ToString();
                    string sUniqueClientCode = Request.Form["txtUniqueClientCode"].ToString();
                    string sSegmentcode = Request.Form["txtSegmentcode"].ToString();
                    string sCMID = Request.Form["txtCM_ID"].ToString();
                    string sTMCode = Request.Form["txtTMCode"].ToString();

                    char[] arr = { ',' };
                    string[] Consentflag = sConsentflag.Split(arr);
                    string[] ExchangeId = sExchangeId.Split(arr);
                    string[] UniqueClientCode = sUniqueClientCode.Split(arr);
                    string[] Segmentcode = sSegmentcode.Split(arr);
                    string[] CMID = sCMID.Split(arr);
                    string[] TMCode = sTMCode.Split(arr);
                    for (int i = 0; i < Consentflag.Length; i++)
                    {
                        POAHolderDetails oPOAHolderDtls = new POAHolderDetails();

                        if (ExchangeId[i] != "")
                            oPOAHolderDtls.EXCHANGE_ID = ExchangeId[i];
                        else
                            oPOAHolderDtls.EXCHANGE_ID = "";
                        if (UniqueClientCode[i] != "")
                            oPOAHolderDtls.UCC = UniqueClientCode[i];
                        else
                            oPOAHolderDtls.UCC = "";

                        if (Segmentcode[i] != "")
                            oPOAHolderDtls.SEGMENT_CODE = Segmentcode[i];
                        else
                            oPOAHolderDtls.SEGMENT_CODE = "";
                        if (CMID[i] != "")
                            oPOAHolderDtls.CM_ID = CMID[i];
                        else
                            oPOAHolderDtls.CM_ID = "";
                        if (TMCode[i] != "")
                            oPOAHolderDtls.TM_CODE = TMCode[i];
                        else
                            oPOAHolderDtls.TM_CODE = "";
                        if (Consentflag[i] != "")
                        {
                            oPOAHolderDtls.CONSENT_FLAG = Consentflag[i];
                            
                        }
                        else
                        {
                            oPOAHolderDtls.CONSENT_FLAG = "";
                        }
                        
                        oPOAHolderDtls.UserId = oUserSession.UserId;
                        oAccount.UCCdetails.Add(oPOAHolderDtls);
                    }
                    Session["UCCdetails"] = oAccount.UCCdetails;
                }
                return true;
            }
            catch (Exception Ex)
            {
                return false;
            }
        }
        private bool validatePOADetails(ref eDPBOS.CDSL.CDSLSimpleAcct oAccount)
        {
            string sErrMsg = "";
            // Get values for POA HOLDER Details.			
            #region // POA Holder Details.

            oAccount.Signatories = new ArrayList();
            if (Request.Form["lstHolderNo"] != null)
            {
                string sId = Request.Form["lstHolderNo"].ToString();
                string sEffectiveFrom = Request.Form["txtEffectiveFrom"].ToString();
                string sEffectiveTo = Request.Form["txtEffectiveTo"].ToString();
                string sPOAId = Request.Form["txtPoaId"].ToString();
                string sRemark = Request.Form["txtUserTxt1"].ToString();
                string sGpaBpa = Request.Form["lstPoaType"].ToString();
                char[] arr = { ',' };
                string[] Id = sId.Split(arr);
                string[] EffectiveFrom = sEffectiveFrom.Split(arr);
                string[] EffectiveTo = sEffectiveTo.Split(arr);
                string[] POAId = sPOAId.Split(arr);
                string[] Remark = sRemark.Split(arr);
                string[] GpaBpa = sGpaBpa.Split(arr);

                for (int i = 0; i < Id.Length; i++)
                {
                    POAHolderDetails oPOAHolderDtls = new POAHolderDetails();

                    oPOAHolderDtls.Number = i + 1;
                    oPOAHolderDtls.AcctId = oAccount.AcctID;
                    if (Id[i] != "")
                    {
                        oPOAHolderDtls.Id = Id[i];
                        oPOAHolderDtls.HolderIndicator = Id[i];
                    }
                    else
                    {
                        oPOAHolderDtls.Id = "";
                        oPOAHolderDtls.HolderIndicator = "";
                    }
                    string strTodate = EffectiveFrom[i];
                    string strEdate = EffectiveTo[i];

                    if (EffectiveFrom[i] != "dd/mm/yyyy")
                    {
                        try
                        {
                            oPOAHolderDtls.EffectiveFrom = DateTime.Parse(EffectiveFrom[i], format);
                        }
                        catch (Exception ex)
                        {
                            sErrMsg = "Holder " + Id[i] + ": Enter Valid Effective From Date";
                            populateErrorTable(sErrMsg);
                        }
                    }
                    else
                    {
                        sErrMsg = "Holder " + Id[i] + ": Enter Valid Effective From Date";
                        populateErrorTable(sErrMsg);
                    }

                    if (EffectiveTo[i] != "dd/mm/yyyy")
                    {
                        try
                        {
                            oPOAHolderDtls.EffectiveTo = DateTime.Parse(EffectiveTo[i], format);
                            if (oPOAHolderDtls.EffectiveTo < oPOAHolderDtls.EffectiveFrom)
                            {
                                sErrMsg = "Holder " + Id[i] + ": POA Effective To Date must be greater than From Date.";
                                populateErrorTable(sErrMsg);
                            }
                        }
                        catch (Exception ex)
                        {
                            sErrMsg = "Holder " + Id[i] + ": POA Effective To Date must be greater than From Date.";
                            populateErrorTable(sErrMsg);
                        }
                    }
                    else
                        oPOAHolderDtls.EffectiveTo = System.DateTime.MinValue;

                    oPOAHolderDtls.UserId = oUserSession.UserId;
                    oPOAHolderDtls.POAId = POAId[i].Trim();
                    if (POAId[i].Trim() == "")
                    {
                        sErrMsg = "Holder " + Id[i] + ": Enter valid POA ID";
                        populateErrorTable(sErrMsg);
                    }

                    if (Remark[i].Trim() != "")
                        oPOAHolderDtls.Remarks = Remark[i];
                    else
                        oPOAHolderDtls.Remarks = "";
                    if (GpaBpa[i].Trim() != "")
                        oPOAHolderDtls.GpaBpa = GpaBpa[i];
                    else
                        oPOAHolderDtls.GpaBpa = "";
                    if (GpaBpa[i] == "B" && Remark[i].Trim() == "")
                    {
                        sErrMsg = "Holder " + Id[i] + ": Please enter remarks for POA operation allowed(User Text1).";
                        populateErrorTable(sErrMsg);
                    }
                    oAccount.Signatories.Add(oPOAHolderDtls);
                }
                Session["SigDetails"] = oAccount.Signatories;
            }

            #endregion

            if (sErrMsg.Trim().Length == 0)
                return (true);
            else
                return (false);

        }

        private bool validateEntryForm()
        {
            string sAcctId = this.hdnSelectedItem.Value.Trim();
            // Server side validations for the inputs
            string sErrMsg = "";
            AccountManager oAmngr = new AccountManager();
            oAmngr.ConnCdsl = this.oCdslCon;
            oAmngr.ConnSys = this.oConn;
            //Added by jigar on 03-04-2006
            //Reason: TO make PAN number compulsory.
            //start
            if (this.txtHldrPAN.Value.Trim().Length == 0)
            {
                sErrMsg = "Financial Details : PAN No Missing.";
                populateErrorTable(sErrMsg);
            }
            if (this.txtHldrName.Value.Trim().Length == 0)
            {
                sErrMsg = "General : First Holder Name Missing.";
                populateErrorTable(sErrMsg);
            }
            if (!this.chkRegisterOnly.Checked)
            {
                if (this.txtSecHldrName.Value.Trim().Length > 0 && this.txtSecHldrPAN.Value.Trim().Length == 0)
                {
                    sErrMsg = "Second Holder : PAN No Missing.";
                    populateErrorTable(sErrMsg);
                }
                if (this.txtTrdHldrName.Value.Trim().Length > 0 && this.txtTrdHldrPAN.Value.Trim().Length == 0)
                {
                    sErrMsg = "Third Holder : PAN No Missing.";
                    populateErrorTable(sErrMsg);
                }
                if (this.txtHldrPAN.Value.Trim().Length > 0 && this.txtHldrPAN.Value.Trim().Length != 10)
                {
                    sErrMsg = "First Holder: PAN Number Should be of 10 digit.";
                    populateErrorTable(sErrMsg);

                }
                if (this.txtSecHldrPAN.Value.Trim().Length > 0 && this.txtSecHldrPAN.Value.Trim().Length != 10)
                {
                    sErrMsg = "Second Holder: PAN Number Should be of 10 digit.";
                    populateErrorTable(sErrMsg);

                }
                if (this.txtTrdHldrPAN.Value.Trim().Length > 0 && this.txtTrdHldrPAN.Value.Trim().Length != 10)
                {
                    sErrMsg = "Third Holder: PAN Number Should be of 10 digit.";
                    populateErrorTable(sErrMsg);

                }

                //End

                //Group Validation
                if (this.hdnGroup.Value.Trim().Trim() != "")
                {
                    bool isGroup = oAmngr.IsValidGroup(Int32.Parse(this.hdnGroup.Value.Trim()));
                    if (!isGroup)
                    {
                        sErrMsg = "Server : Group  " + this.hdnGroup.Value.Trim() + " not found ";
                        populateErrorTable(sErrMsg);
                    }
                }
                //Branch Validateion 

                if (this.hdnBranch.Value.Trim().Trim() != "")
                {
                    if (!oAmngr.IsValidBranch(this.hdnBranch.Value.Trim()))
                    {
                        sErrMsg = "Server : Branch  " + this.hdnBranch.Value.Trim() + " not found ";
                        populateErrorTable(sErrMsg);
                    }
                }

                //charge bank account No.
                /*
				if(this.chkWarnings.Checked == false)
				{
					if(this.txtChrBankAccntNo.Value.Trim() != "" )
					{
						bool isAccNoValid = oAmngr.IsvalidBankAccNo(this.txtChrBankAccntNo.Value.Trim(),this.lstChrBankAccntType.Items[this.lstChrBankAccntType.SelectedIndex].Value.ToString(),this.txtChrBankCode.Value.ToString(),this.hdnSelectedItem.Value.Trim());
						if(!isAccNoValid)
						{
						
							sErrMsg = "Other Details : Invalid Bank Account No., is already used for other Client. " ;					
							populateErrorTable(sErrMsg); 
							this.chkWarnings.Style["display"] = "inline";
							this.lblWarnigs.Style["display"] = "inline";
						}
					}
				}
				*/
                //Scheme Validate
                if (this.txtBillScheme.Value.Trim().Trim() != "")
                {

                    bool isScheme = oAmngr.IsValidScheme(this.txtBillScheme.Value.Trim());
                    if (!isScheme)
                    {
                        sErrMsg = "Server : Invalid Scheme " + this.txtBillScheme.Value.Trim();
                        populateErrorTable(sErrMsg);
                    }
                }
            }
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "sErrMsg : " + sErrMsg);
            if (sErrMsg.Trim().Length == 0)
                return (true);
            else
                return (false);
        }

        private void AddPOASignatories(CDSLSimpleAcct oAccount)
        {
            if (oAccount.Signatories != null)
            {
                int iPOACount = 0;
                foreach (POAHolderDetails oPOAHolders in oAccount.Signatories)
                {
                    iPOACount += 1;

                    // Create Table Cells.
                    System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();

                    System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();

                    string sEffectiveFrom = "dd/mm/yyyy";
                    string sEffectiveTo = "dd/mm/yyyy";

                    if (oPOAHolders.EffectiveFrom != DateTime.MinValue)
                        sEffectiveFrom = oPOAHolders.EffectiveFrom.ToString("dd/MM/yyyy");

                    if (oPOAHolders.EffectiveTo != DateTime.MinValue)
                        sEffectiveTo = oPOAHolders.EffectiveTo.ToString("dd/MM/yyyy");

                    if (hdnCommand.Value != "MODIFY" && hdnCommand.Value != "ADD")
                    {
                        if (oPOAHolders.HolderIndicator == "1")
                            newCell0.InnerHtml = "<select disabled ='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option><option value='4' >All Holders</option></select>";
                        else if (oPOAHolders.HolderIndicator == "2")
                            newCell0.InnerHtml = "<select disabled ='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option><option value='4' >All Holders</option></select>";
                        else if (oPOAHolders.HolderIndicator == "3")
                            newCell0.InnerHtml = "<select disabled ='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'selected>3rd Holder</option><option value='4' >All Holders</option></select>";
                        else if (oPOAHolders.HolderIndicator == "4")
                            newCell0.InnerHtml = "<select disabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option><option value='4' selected>All Holders</option></select>";

                        newRow.Cells.Add(newCell0);

                        if (oPOAHolders.GpaBpa == "G")
                            newCell1.InnerHtml = "<select disabled ='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' selected>General POA</option><option value='B' >Bank POA</option></select>";
                        else if (oPOAHolders.GpaBpa == "B")
                            newCell1.InnerHtml = "<select disabled ='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' >General POA</option><option value='B'selected>Bank POA</option></select>";

                        newRow.Cells.Add(newCell1);

                        this.tblSignatories.Rows.Add(newRow);
                        string rowId = newRow.UniqueID;
                        newRow.ID = rowId;

                        newCell2.InnerHtml = "<INPUT disabled ='true' MaxLength='16' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtPoaId" + iPOACount.ToString() + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAHolders.POAId + "'>&nbsp;<INPUT disabled ='true' onclick='cmdPOAHelpList_OnClick(" + iPOACount.ToString() + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
                        newRow.Cells.Add(newCell2);
                        newCell3.InnerHtml = "<INPUT disabled ='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveFrom + "'>";
                        newRow.Cells.Add(newCell3);
                        newCell4.InnerHtml = "<INPUT disabled ='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveTo + "' >";
                        newRow.Cells.Add(newCell4);
                        newCell5.InnerHtml = "<INPUT disabled ='true' MaxLength='50' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtUserTxt1' name = 'txtUserTxt1' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAHolders.Remarks + " ' >";
                        newRow.Cells.Add(newCell5);

                        newCell6.InnerHtml = "<INPUT disabled ='true' readOnly class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick(" + rowId + ")' type='button' value='-' name='cmdRemoveSignatory'>";
                        newRow.Cells.Add(newCell6);

                        this.cmdAddSignatory.Disabled = true;
                    }
                    else
                    {
                        if (oPOAHolders.HolderIndicator == "2")
                            newCell0.InnerHtml = "<select enabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option><option value='4' >All Holders</option></select>";
                        else if (oPOAHolders.HolderIndicator == "3")
                            newCell0.InnerHtml = "<select enabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'selected>3rd Holder</option><option value='4' >All Holders</option></select>";
                        else if (oPOAHolders.HolderIndicator == "4")
                            newCell0.InnerHtml = "<select enabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option><option value='4' selected>All Holders</option></select>";
                        else
                            newCell0.InnerHtml = "<select enabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option><option value='4' >All Holders</option></select>";
                        newRow.Cells.Add(newCell0);

                        if (oPOAHolders.GpaBpa == "G")
                            newCell1.InnerHtml = "<select enabled='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' selected>General POA</option><option value='B' >Bank POA</option></select>";
                        else if (oPOAHolders.GpaBpa == "B")
                            newCell1.InnerHtml = "<select enabled='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' >General POA</option><option value='B'selected>Bank POA</option></select>";
                        else
                            newCell1.InnerHtml = "<select enabled='true' name='lstPoaType' id='lstPoaType' > <option value='0' selected>--Select--</option><option value='G' >General POA</option><option value='B'>Bank POA</option></select>";
                        newRow.Cells.Add(newCell1);

                        this.tblSignatories.Rows.Add(newRow);
                        string rowId = newRow.UniqueID;
                        newRow.ID = rowId;

                        newCell2.InnerHtml = "<INPUT  enabled='true' MaxLength='16' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtPoaId" + iPOACount.ToString() + "' name = 'txtPoaId' style='WIDTH: 100px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAHolders.POAId + "'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick(" + iPOACount.ToString() + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
                        newRow.Cells.Add(newCell2);
                        newCell3.InnerHtml = "<INPUT   enabled='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveFrom + "'>";
                        newRow.Cells.Add(newCell3);
                        newCell4.InnerHtml = "<INPUT   enabled='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveTo + "' >";
                        newRow.Cells.Add(newCell4);
                        newCell5.InnerHtml = "<INPUT   enabled='true' MaxLength='50' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtUserTxt1' name = 'txtUserTxt1' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAHolders.Remarks + " ' >";
                        newRow.Cells.Add(newCell5);

                        newCell6.InnerHtml = "<INPUT  enabled='true' class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick(" + rowId + ")' type='button' value='-' name='cmdRemoveSignatory'>";
                        newRow.Cells.Add(newCell6);
                    }

                }
            }
            // End.
        }

        private void AddSignatories(CDSLSimpleAcct oAccount)
        {
            foreach (ClientSignatory oSignatory in oAccount.ClientSignatories)
            {
                System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell7 = new HtmlTableCell();

                System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();
                System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();

                newCell0.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"NUMBER\",\"!*@#$%^\")' id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference + "' >";
                newRow.Cells.Add(newCell0);

                newCell1.InnerHtml = "<INPUT MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryName' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.Name + "'>";
                newRow.Cells.Add(newCell1);

                newCell2.InnerHtml = "<INPUT MaxLength='20' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryMidname' class = 'inputText' name = 'txtSignatoryMidname' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.MidName + "'>";
                newRow.Cells.Add(newCell2);

                newCell3.InnerHtml = "<INPUT MaxLength='20' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryLastname' class = 'inputText' name = 'txtSignatoryLastname' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.LastName + "'>";
                newRow.Cells.Add(newCell3);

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
                        strIndicator = "1st Holder Authorised signatory";
                        break;
                    case 12:
                        strIndicator = "2nd  Holder Authorised signatory ";
                        break;
                    case 13:
                        strIndicator = "3rd Holder Authorised signatory";
                        break;
                }
                this.tblSignatoriesDtls.Rows.Add(newRow);
                string rowId = newRow.UniqueID;
                newRow.ID = rowId;
                newCell4.InnerHtml = "<INPUT class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '" + strIndicator + "'>"
                    + "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '" + oSignatory.Indicator + "' >";
                newRow.Cells.Add(newCell4);

                newCell5.InnerHtml = "<input  MaxLength='12' onkeypress='eventHandler(\"NUMBER\",\"!*@#$%^\")' class = 'inputText'  id='txtAadhar' name= 'txtAadhar' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Aadhar + "'>";
                newRow.Cells.Add(newCell5);

                string strIsAdharVerified = "";

                switch (oSignatory.IsAadharVerified)
                {
                    case "":
                        strIsAdharVerified = "--Select--";
                        break;
                    case "N":
                        strIsAdharVerified = "No";
                        break;
                    case "Y":
                        strIsAdharVerified = "Yes";
                        break;
                }

                newCell6.InnerHtml = "<input class = 'inputText'  id='txtIsAadharverifyText' style='WIDTH: 150px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly onclick='txtIsAadharverifyText_onclick()' type='text' size='19' name='txtIsAadharverifyText' value = '" + strIsAdharVerified + "' />"
                + "<input type = hidden id='txtIsAadharverifyValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtIsAadharverifyValue' value ='" + oSignatory.IsAadharVerified + "' >";

                this.tblSignatoriesDtls.Rows.Add(newRow);
                string rowId1 = newRow.UniqueID;
                newRow.ID = rowId;
                newRow.Cells.Add(newCell6);

                newCell7.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveClientSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveClientSignatory_onClick("
                    + rowId
                    + ")' type='button' value='-' name='cmdRemoveClientSignatory'>";

                newRow.Cells.Add(newCell7);

            }
        }


        public void AddUcc(CDSLSimpleAcct oAcct)
        {
            //if (Request.Form["txtExchangeId"] != null)
            //{
            //    if (oAcct.UCCdetails.Count == 0)
            //    {
            //        oAcct.UCCdetails = ((ArrayList)Session["UCCdetails"]);
            //    }
            //}
            if (oAcct.UCCdetails != null)
            {
                int iUCCCount = 0;
                foreach (POAHolderDetails oUCC in oAcct.UCCdetails)
                {
                    iUCCCount = iUCCCount + 1;
                    // Create Table Cells.
                    System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();

                    System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();

                        if (oUCC.CONSENT_FLAG == "1")
                            newCell0.InnerHtml = "<select enabled='true' name='lstConsentflag' id='lstConsentflag' ><option value='1' selected>linking only for BOID</option><option value='2' >linking for all bo accounts with same 1st holder PAN</option></select>";
                        if (oUCC.CONSENT_FLAG == "2")
                            newCell0.InnerHtml = "<select enabled='true' name='lstConsentflag' id='lstConsentflag' ><option value='1'>linking only for BOID</option><option value='2' selected>linking for all bo accounts with same 1st holder PAN</option></select>";
                        newRow.Cells.Add(newCell0);

                        //string rowId = newRow.UniqueID;
                        //newRow.ID = rowId;

                        newCell1.InnerHtml = "<INPUT enabled ='true' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtExchangeId" + iUCCCount.ToString() + "' name = 'txtExchangeId' style='WIDTH: 115px; HEIGHT: 20px' type='text' maxlength='2' value = '" + oUCC.EXCHANGE_ID + "'>";
                        newRow.Cells.Add(newCell1);
                        newCell2.InnerHtml = "<INPUT  enabled ='true' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class='INPUTTEXT' id='txtUniqueClientCode'   style='HEIGHT: 20px' type='text' value = '" + oUCC.UCC + "'   maxlength='11'  name='txtUniqueClientCode'>";
                        newRow.Cells.Add(newCell2);

                        newCell3.InnerHtml = "<INPUT  enabled ='true' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class='INPUTTEXT' id='txtSegmentcode'   style='HEIGHT: 20px' type='text' value = '" + oUCC.SEGMENT_CODE + "'  maxlength='2'  name='txtSegmentcode'>";
                        newRow.Cells.Add(newCell3);

                        newCell4.InnerHtml = "<INPUT  enabled ='true'  onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class='INPUTTEXT' id='txtCM_ID'   style='HEIGHT: 20px' type='text' value = '" + oUCC.CM_ID + "'  maxlength='8'   name='txtCM_ID'>";
                        newRow.Cells.Add(newCell4);

                        newCell5.InnerHtml = "<INPUT  enabled ='true' class='INPUTTEXT' id='txtTMCode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='HEIGHT: 20px' type='text' value = '" + oUCC.TM_CODE + "'  maxlength='8'  name='txtTMCode'>";
                        newRow.Cells.Add(newCell5);


                        this.tblUCC.Rows.Add(newRow);
                        string rowId = newRow.UniqueID;
                        newRow.ID = rowId;

                        newCell6.InnerHtml = "<INPUT enabled ='true'  class='inputButton' id='cmdRemoveUCC' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveUCC_onClick(" + rowId + ")' type='button' value='-' name='cmdRemoveUCC'>";
                        newRow.Cells.Add(newCell6);

                    //this.cmdRemoveUCC.Disabled = true;
                    // }

                }
                this.hdnUccRefUccId.Value = iUCCCount.ToString();
            }

        }

        private void AddCmIDMappings(CDSLSimpleAcct oAccount)
        {
            //CMID Mappings Start
            if (oAccount.TrustCMIDMappings != null)
            {
                int refCMIDs = 0;
                foreach (TrustCmidMapping CmIdmapping in oAccount.TrustCMIDMappings)
                {
                    System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();
                    this.tblCMIDs.Rows.Add(newRow);
                    string id = newRow.UniqueID;
                    newRow.ID = id;
                    string LinkedOnDate = "dd/mm/yyyy";
                    string DLinkedOnDate = "dd/mm/yyyy";

                    if (CmIdmapping.LinkedOn != DateTime.MinValue)
                        LinkedOnDate = CmIdmapping.LinkedOn.ToString("dd/MM/yyyy");

                    if (CmIdmapping.DLinkedOn != DateTime.MinValue)
                        DLinkedOnDate = CmIdmapping.DLinkedOn.ToString("dd/MM/yyyy");

                    ++refCMIDs;
                    newCell1.InnerHtml = "<INPUT  MaxLength='10' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtCMID" + refCMIDs.ToString() + "' name= 'txtCMID' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + CmIdmapping.CMID + "' readonly> <INPUT  onclick='cmdSearchCMID_OnClick(" + refCMIDs.ToString() + ");' class = 'InputButton' id='cmdCMIDHelpList" + refCMIDs.ToString() + "' name = 'cmdCMIDHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
                    newRow.Cells.Add(newCell1);
                    newCell2.InnerHtml = "<INPUT  MaxLength='100'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtCMName" + refCMIDs.ToString() + "' name = 'txtCMName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + CmIdmapping.CMName + "' readonly>";
                    newRow.Cells.Add(newCell2);
                    newCell3.InnerHtml = "<INPUT class = 'inputText'  id='txtExCodeName" + refCMIDs.ToString() + "' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly  type='text' size='19' name='txtExCodeName' value = '" + CmIdmapping.ExchangeID.ToString() + " - " + CmIdmapping.ExchangeName + "' readonly >";
                    newRow.Cells.Add(newCell3);
                    newCell4.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' onblur='validateDate(this,this.value)' class = 'inputText' id='txtLinkedDate" + refCMIDs.ToString() + "' name = 'txtLinkedDate' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + LinkedOnDate + "' readonly>";
                    newRow.Cells.Add(newCell4);
                    newCell5.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' onblur='validateDate(this,this.value)' class = 'inputText' id='txtDLinkedDate" + refCMIDs.ToString() + "' name = 'txtDLinkedDate' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + DLinkedOnDate + "' readonly>";
                    newRow.Cells.Add(newCell5);
                    newCell6.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveCMID" + refCMIDs.ToString() + "' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveCMID_onClick(" + id + ")' type='button' value='-' name='cmdRemoveCMID'>";
                    newRow.Cells.Add(newCell6);
                }
                this.hdnRefCMIDs.Value = refCMIDs.ToString();
            }
            //CMID Mappings End
        }

        public static bool IsEven(int value)
        {
            return value % 2 == 0;
        }
        #endregion
        private void cmdSaveCopy_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;
            bool valid = false;
            bool validPoa = false;
            bool validTrustCMID = false;
            bool validateUcc = false; 
            valid = validateEntryForm();
            System.Data.SqlClient.SqlTransaction oTrans = null;
            eDPBOS.CDSL.CDSLSimpleAcct oAccount = new CDSLSimpleAcct();
            oAccount.POAModule = "NEW";
            validPoa = validatePOADetails(ref oAccount);
            validTrustCMID = validateTrustCMIDs(ref oAccount);
            validateUcc=ValidateUCCdetails(ref oAccount);
            try
            {
                int AcctTypeForState = System.Int32.Parse(Request.Form["lstAccntType"].ToString());
                if (valid && validPoa)
                {
                    bool registerOnly;
                    registerOnly = this.chkRegisterOnly.Checked;
                    string debug = "";
                    #region Create/Get Account object oAccount					
                    switch (this.hdnCommand.Value.Trim())
                    {
                        case "ADD":
                            debug = debug + "adding";
                            eDPBOS.CDSL.AccountManager oAccountmanager = new AccountManager();
                            oAccountmanager.ConnCdsl = this.oCdslCon;
                            oAccountmanager.Transaction = oTrans;
                            debug = debug + "acct type = [" + Request.Form["lstAccntType"].ToString() + "]";
                            int AcctType = System.Int32.Parse(Request.Form["lstAccntType"].ToString());
                            debug = debug + "adding2";
                            int AcctSubType = System.Int32.Parse(Request.Form["lstAcctSubType"].ToString());
                            oAccount.AccntTypeCode = AcctType;
                            oAccount.AccntSubTypeCode = AcctSubType;
                            Beneficiary Holder = new Beneficiary();
                            Holder.FirstName = this.txtHldrName.Value.Trim();
                            Holder.LastName = this.txtHldrLastName.Value.Trim();

                            debug = debug + "adding2";
                            debug = debug + "[date]" + this.txtHldrDOB.Value.Trim();
                            format = new System.Globalization.CultureInfo("en-GB", true);
                            Holder.DOB = (this.txtHldrDOB.Value.Trim().Trim() != "dd/mm/yyyy") ? System.DateTime.Parse(this.txtHldrDOB.Value.Trim(), format) : DateTime.MinValue;
                            debug = debug + "adding3";
                            oAccount.Holder = Holder;
                            oAccount.ProductCode = System.Int32.Parse(Request.Form["lstProduct"].ToString());
                            debug = debug + "adding4";
                            Trace.Warn("[" + this.hdnBranch.Value.Trim() + "]");
                            oAccount.BranchCode = this.hdnBranch.Value.Trim().Trim();
                            break;
                        case "MODIFY":
                            oAccount.AcctID = this.hdnSelectedItem.Value.Trim();
                            break;
                    }

                    #endregion

                    oAccount.ConnSys = this.oConn;
                    oAccount.ConnCdsl = this.oCdslCon;
                    oAccount.Transaction = oTrans;
                    if (sClient_Mode == "EXST")
                        oAccount.Initialise();
                    else
                        oAccount.InitialiseNew();
                    #region populate oAccount 
                    /// Account details 
                    oAccount.Transaction = oTrans;
                    oAccount.AccntStmtRequirement = this.lstStmtFreq.Value.Trim();
                    if (Request.Form["lstAccntType"] != null && Request.Form["lstAccntType"].Trim().Length != 0)
                        oAccount.AccntTypeCode = System.Int32.Parse(Request.Form["lstAccntType"].ToString());

                    if (Request.Form["lstAcctSubType"] != null && Request.Form["lstAcctSubType"].Trim().Length != 0)
                        oAccount.AccntSubTypeCode = System.Int32.Parse(Request.Form["lstAcctSubType"].ToString());

                    if (Request.Form["lstProduct"] != null && Request.Form["lstProduct"].Trim().Length != 0)
                        oAccount.ProductCode = System.Int32.Parse(Request.Form["lstProduct"].ToString());
                    oAccount.ApplicationNumber = this.txtApplicationNumber.Value.Trim();
                    oAccount.BranchCode = this.hdnBranch.Value.Trim().Trim();
                    oAccount.CreditWithoutCnfm = this.chkWaiver.Checked;
                    oAccount.Group = this.hdnGroup.Value.Trim();
                    oAccount.StatementFrequncy = this.lstStmtFreq.Value.Trim();
                    oAccount.BillRateCode = this.txtBillScheme.Value.Trim();
                    oAccount.FaxIndemnity = this.chkFaxIndemnity.Checked;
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

                    oAccount.ApplicationNumber = this.txtApplicationNumber.Value.Trim();

                    Beneficiary firstHolder = new Beneficiary();
                    firstHolder.Title = this.txtHldrTitle.Value.Trim();
                    Trace.Warn("First name [" + this.txtHldrName.Value.Trim() + "]");
                    firstHolder.FirstName = this.txtHldrName.Value.Trim().Trim();
                    firstHolder.MiddleName = this.txtHldrMiddleName.Value.Trim();
                    firstHolder.LastName = this.txtHldrLastName.Value.Trim();
                    firstHolder.Suffix = this.txtHldrSuffx.Value.Trim();
                    firstHolder.FthrHsbndName = this.txtHldrFthrHsbName.Value.Trim();
                    firstHolder.GeoCode = this.lstGeograph.Value.Trim();
                    firstHolder.EduCode = this.lstHldrEducation.Value.Trim();
                    format = new System.Globalization.CultureInfo("en-GB", true);
                    firstHolder.DOB
                        = (this.txtHldrDOB.Value.Trim() != "dd/mm/yyyy") ? System.DateTime.Parse(this.txtHldrDOB.Value.Trim(), format) : System.DateTime.MinValue;
                    firstHolder.Nationality = this.lstHldrNationality.Value.Trim().Trim();
                    firstHolder.AnnualIncomeCode = System.Int32.Parse(this.lstHldrAnnualIncome.Value.Trim());
                    firstHolder.PAN = this.txtHldrPAN.Value.Trim();
                    firstHolder.Occupation = Request.Form["lstHldrOccupation"].ToString().Trim();
                    //firstHolder.Occupation = this.lstHldrOccupation.Value.Trim();
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Occupation :" + firstHolder.Occupation);
                    firstHolder.ITCircleWardDistrict = this.txtHldrITCrclPAN.Value.Trim().Trim();
                    firstHolder.SEBIRegistration = this.txtHldrSEBIRegNo.Value.Trim().Trim();
                    firstHolder.Gender = this.lstHldrSex.Value.Trim().Trim();
                    firstHolder.TDS = Request.Form["lstHldrTaxDedStat"].ToString().Trim();
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "txtHldrRBIAppDate :" + this.txtHldrRBIAppDate.Value.Trim());
                    format = new System.Globalization.CultureInfo("en-GB", true);
                    if (this.txtHldrRBIAppDate.Value.Trim().Trim() != "dd/mm/yyyy" && this.txtHldrRBIAppDate.Value.Trim().Trim() != "dd/mm/yyyy")
                        firstHolder.RBIApprovalDate = System.DateTime.Parse(this.txtHldrRBIAppDate.Value.Trim(), format);
                    else
                        firstHolder.RBIApprovalDate = System.DateTime.MinValue;

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "RBIApprovalDate :" + firstHolder.RBIApprovalDate);
                    firstHolder.RBIRefNumber = this.txtHldrRBIRefNo.Value.Trim();

                    //Added by Raghunath :
                    if (this.chkSMSFlag.Checked)
                    {
                        firstHolder.SMS_FLAG = "Y";
                    }
                    else
                    {
                        firstHolder.SMS_FLAG = "N";
                    }

                    /*  if (this.chkSmartCityFlag.Checked)
                      {
                          firstHolder.Smart_City_flag = "Y";
                      }
                      else
                      {
                          firstHolder.Smart_City_flag = "";
                      }*/

                    oAccount.BonafideFlag = this.lstBonafideFlag.Value;
                    oAccount.FirstHolderRelFlagForMobileno = this.chkFstFamilyFlagMobile.Checked ? "Y" : "N";
                    oAccount.FirstHolderRelFlagForEmail = this.chkFstFamilyFlagEmail.Checked ? "Y" : "N";
                    oAccount.FirstHolderRelCodeForMobileno = this.ddlFirstHolderMobileRelation.SelectedValue;
                    oAccount.FirstHolderRelCodeForEmail = this.ddlFirstHolderEmailRelation.SelectedValue;
                    oAccount.FirstHolderRelNameforMobileno = this.txtFirstHolderMobileName.Text;
                    oAccount.FirstHolderRelNameforEmail = this.txtFirstHolderEmailName.Text;
                    oAccount.FirstHolderRelPanforMobileno = this.txtFirstHolderMobilePAN.Text;
                    oAccount.FirstHolderRelPanforEmail = this.txtFirstHolderEmailPAN.Text;

                    // Email Details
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

                    if (chkEncPDFWithPWD.Checked)
                        oAccount.EncryptedPDF = "Y";
                    else
                        oAccount.EncryptedPDF = "N";

                    #endregion
                    //PMLA Account Category Details
                    if (this.chkStaffAcct.Checked)
                        oAccount.PMLAStaffAccount = "Y";
                    else
                        oAccount.PMLAStaffAccount = "N";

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
                    oAccount.PMLARemarks = this.txtPMLARemarks.Value;
                    oAccount.IFSC = this.txtIFSC.Value;


                    oAccount.DISIssuanceFlag = chkDisBookNow.Checked ? "Y" : "N";
                    //if (chkFATCAGreenCard.Checked)
                    //{
                    //    oAccount.FATCADetails += chkFATCAGreenCard.Value + ",";
                    //}

                    //if(chkFATCACitizenShip.Checked)
                    //{
                    //    oAccount.FATCADetails += chkFATCACitizenShip.Value + ",";
                    //}

                    //if (chkFATCAIncome.Checked)
                    //{
                    //    oAccount.FATCADetails += chkFATCAIncome.Value;
                    //}



                    oAccount.FATCADetails = chkFATCAIncome.Checked ? "Y" : "N";

                    oAccount.FATCACountry = this.txtFatcaCountryofBirth.Text;
                    oAccount.FATCAPlace = this.txtFatcaPlaceofBirth.Text;
                    oAccount.FATCATINCountry = this.txtTINCountry.Text;
                    oAccount.FATCATINNO = this.txtTINNo.Text;
                    oAccount.FATCATINTYPE = this.txtTINType.Text;
                    oAccount.GSTIN = this.txt1stHldGSTIN.Value;

                    if (optHighRisk.Checked)
                    {
                        oAccount.RiskCategory = "H";
                    }
                    else if (optMediumRisk.Checked)
                    {
                        oAccount.RiskCategory = "M";
                    }
                    else if (optLowRisk.Checked)
                    {
                        oAccount.RiskCategory = "L";
                    }

                    if (ChkEStatement.Checked)
                        oAccount.EStatement = "Y";
                    else
                        oAccount.EStatement = "N";

                    if (chkMentalDisFlag.Checked)
                        oAccount.MentalDisabilityFlag = "Y";
                    else
                        oAccount.MentalDisabilityFlag = "N";

                    oAccount.CASFlag = ddlCASFlag.Value;
                    oAccount.CASMode = ddlCASMode.Value;

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "this.lstLanguageCode.Value");

                    oAccount.LanguageCode = int.Parse(this.lstLanguageCode.Value);
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "oAccount.LanguageCode : " + oAccount.LanguageCode.ToString());

                    if (this.chkBoSettFlag.Checked)
                        oAccount.BoSettlementFlag = "Y";
                    else
                        oAccount.BoSettlementFlag = "N";

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                    "before EducationCode");
                    oAccount.EducationCode = int.Parse(this.lstHldrEducation.Value);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "before FranchiseCode");
                    if (this.txtFranchiseCode.Value != "")
                        oAccount.FranchiseCode = this.txtFranchiseCode.Value;
                    else
                        oAccount.FranchiseCode = "";

                    firstHolder.NatureOfBusiness = this.txtNatureOfBusiness.Value.Trim();
                    ContactInfo HolderAddress = new ContactInfo();
                    ContactInfo LocalAddress = new ContactInfo();
                    ContactInfo ForeignAddress = new ContactInfo();
                    ContactInfo CrrAddress = new ContactInfo();

                    /// correspondance 
                    CrrAddress.ContactPerson = this.txtCCntPerson.Value.Trim();
                    CrrAddress.Address1 = this.txtCAddress1.Value.Trim();
                    CrrAddress.Address2 = this.txtCAddress2.Value.Trim();
                    CrrAddress.Address3 = this.txtCAddress3.Value.Trim();
                    CrrAddress.Address4 = this.txtCAddress4.Value.Trim();
                    CrrAddress.PIN = this.txtCPIN.Value.Trim();
                    CrrAddress.Phone = this.txtCPhone.Value.Trim();
                    CrrAddress.Fax = this.txtCFAX.Value.Trim();
                    CrrAddress.email = this.txtCeMail.Value.Trim();
                    firstHolder.CrrpAddress = CrrAddress;

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "this.chkForeigner.Checked |");

                    if (this.chkForeigner.Checked || this.chkNRI.Checked)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Foreigner checked & NRI or nri checked");
                        oAccount.Foreignr = true;
                        /// local address 				
                        ForeignAddress.Address1 = this.txtNRIFAddress1.Value.Trim();
                        ForeignAddress.Address2 = this.txtNRIFAddress2.Value.Trim();
                        ForeignAddress.Address3 = this.txtNRIFAddress3.Value.Trim();
                        ForeignAddress.City = this.txtNRIFCity.Value.Trim();
                        ForeignAddress.State = this.txtNRIFState.Value.Trim();
                        ForeignAddress.Country = this.txtNRIFCountry.Value.Trim();

                        if (this.txtNRIFCountry.Value.Trim().ToUpper() == "INDIA")
                        {
                            ForeignAddress.CountryCodeISO = "IN";
                        }
                        else
                        {
                            ForeignAddress.CountryCodeISO = this.hdnNRIForeignCountryISOCode.Value.Trim();
                        }
                        ForeignAddress.PhoneInd = this.lstNRIFPhoneInd.Value.Trim();
                        ForeignAddress.Phone = this.txtNRIFPhone.Value.Trim();
                        ForeignAddress.AltPhoneInd = this.lstNRIFAltPhoneInd.Value.Trim();
                        ForeignAddress.AltPhone = this.txtNRIFAltPhone.Value.Trim();
                        ForeignAddress.PIN = this.txtNRIFPIN.Value.Trim();
                        ForeignAddress.Fax = this.txtNRIFFax.Value.Trim();
                        ForeignAddress.usertext1 = this.txtNRIFUserTxt1.Value.Trim();
                        ForeignAddress.usertext2 = this.txtNRIFUserTxt2.Value.Trim();
                        ForeignAddress.usertext3 =
                            (this.txtNRIFUserTxt3.Value.Trim().Trim() != "") ? System.Int32.Parse(this.txtNRIFUserTxt3.Value.Trim().ToString()) : 0;
                        firstHolder.ForeignAddress = ForeignAddress;
                    }
                    else
                    {
                        oAccount.Foreignr = false;
                    }
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "before local address ");
                    ///local address 						
                    LocalAddress.Address1 = this.txtNRILAddress1.Value.Trim();
                    LocalAddress.Address2 = this.txtNRILAddress2.Value.Trim();
                    LocalAddress.Address3 = this.txtNRILAddress3.Value.Trim();
                    LocalAddress.City = this.txtNRILCity.Value.Trim();
                    LocalAddress.CitySeqNo = this.hdnNRILCitySeqNo.Value.Trim();
                    LocalAddress.StateISOCode = this.hdnNRILStateIsoCode.Value.Trim();
                    if (txtNRILCountry.Value.ToUpper() == "INDIA")
                    {
                        LocalAddress.State = this.ddlNRILState.SelectedValue.Trim();
                    }
                    else
                    {
                        LocalAddress.State = this.txtNRILState.Value;
                    }
                    LocalAddress.Country = this.txtNRILCountry.Value.Trim();
                    LocalAddress.PIN = this.txtNRILPin.Value.Trim();
                    LocalAddress.PhoneInd = this.lstNRILPhnInd.Value.Trim();
                    LocalAddress.Phone = this.txtNRILPhone.Value.Trim();
                    LocalAddress.AltPhoneInd = this.lstNRILAltPhnInd.Value.Trim();
                    LocalAddress.AltPhone = this.txtNRILAltPhone.Value.Trim();
                    LocalAddress.usertext1 = this.txtNRILUsrTxt1.Value.Trim();
                    LocalAddress.usertext2 = this.txtNRILUsrTxt2.Value.Trim();
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "before local address calAddress.usertext ");
                    LocalAddress.usertext3 =
                        (this.txtNRILUsrTxt3.Value.Trim().Trim() != "") ? System.Int32.Parse(this.txtNRILUsrTxt3.Value.Trim().ToString()) : 0;
                    LocalAddress.Fax = this.txtNRILFax.Value.Trim();
                    // LocalAddress.email = this.txtNRILEmail.Value.Trim();
                    if (this.txtNRILCountry.Value.Trim().ToUpper() == "INDIA")
                    {
                        LocalAddress.CountryCodeISO = "IN";
                    }
                    else
                    {
                        LocalAddress.CountryCodeISO = this.hdnNRILocalCountryISOCode.Value.Trim();
                    }

                    firstHolder.LocalAddress = LocalAddress;

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "before HolderAddress.Address1 ");

                    HolderAddress.Address1 = this.txtHldrAddress1.Value.Trim();
                    HolderAddress.Address2 = this.txtHldrAddress2.Value.Trim();
                    HolderAddress.Address3 = this.txtHldrAddress3.Value.Trim();
                    HolderAddress.City = this.txtHldrCity.Value.Trim();
                    HolderAddress.CitySeqNo = this.hdnFirstHoldCitySeqNo.Value.Trim();
                    HolderAddress.StateISOCode = this.hdnFirstHoldStateIsoCode.Value.Trim();
                    if (txtHldrCountry.Value.ToUpper() == "INDIA")
                    {
                        HolderAddress.State = this.ddlState.SelectedValue.Trim();
                    }
                    else
                    {
                        HolderAddress.State = this.txtState.Value;
                    }
                    HolderAddress.Country = this.txtHldrCountry.Value.Trim();
                    HolderAddress.PhoneInd = this.lstHldrPriPhoneInd.Value.Trim();
                    HolderAddress.Phone = this.txtHldrPriPhone.Value.Trim();
                    HolderAddress.PriMobileISD = this.txtISDCode.Value.Trim();
                    HolderAddress.SecPhoneISD = this.txtSecPhISDCode.Value.Trim();
                    if (this.txtHldrCountry.Value.Trim().ToUpper() == "INDIA")
                    {
                        HolderAddress.CountryCodeISO = "IN";
                    }
                    else
                    {
                        HolderAddress.CountryCodeISO = this.hdnFirstHolderCountryISOCode.Value.Trim();
                    }
                    //HolderAddress.AddPhone = this.txtHldrAddPhone.Value.Trim();
                    HolderAddress.AltPhoneInd = this.lstHldrSecPhoneInd.Value.Trim();
                    HolderAddress.AltPhone = this.txtHldrSecPhone.Value.Trim();
                    HolderAddress.email = this.txtHldrEmail.Value.Trim();
                    HolderAddress.SecondaryEmail = this.txtHldrSecondaryEmail.Value.Trim();
                    HolderAddress.PIN = this.txtHldrPIN.Value.Trim();
                    HolderAddress.Fax = this.txtHldrFAX.Value.Trim();
                    firstHolder.Address = HolderAddress;

                    firstHolder.TradingID = this.txtTradingId.Value.Trim();

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "Stage 1");

                    oAccount.Holder = firstHolder;
                    /// Guardian details 
                    //oAccount.Guardian ;	
                    Beneficiary SecondHolder = new Beneficiary();
                    SecondHolder.Title = this.txtSecHldrTitle.Value.Trim();
                    SecondHolder.FirstName = this.txtSecHldrName.Value.Trim();
                    SecondHolder.MiddleName = this.txtSecHldrMidName.Value.Trim();
                    SecondHolder.LastName = this.txtSecHldrLstName.Value.Trim();
                    SecondHolder.Suffix = this.txtSecHldrSuffx.Value.Trim();
                    SecondHolder.FthrHsbndName = this.txtSecHldrFHName.Value.Trim();
                    SecondHolder.PAN = this.txtSecHldrPAN.Value.Trim();
                    SecondHolder.ITCircleWardDistrict = this.txtSecHldrCW.Value.Trim();

                    SecondHolder.AnnualIncomeCode = System.Int32.Parse(this.lstSecHldrAnnualIncome.Value.Trim());

                    SecondHolder.FatcaTax = this.chkSecHldrFATCAIncome.Checked ? "Y" : "N";
                    SecondHolder.FatcaBirthofCountry = this.txtSecHldeFatcaCountryofBirth.Text.Trim();
                    SecondHolder.FatcaBirthofPlace = this.txtSecHlderFatcaPlaceofBirth.Text.Trim();
                    SecondHolder.FatcaTINContry = this.txtSechlderTINCountry.Text.Trim();
                    SecondHolder.FatcaTINNo = this.txtSecHldrTINNo.Text.Trim();
                    SecondHolder.FatcaTINType = this.txtSecHlderTINType.Text.Trim();

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "Stage 2");
                    SecondHolder.Address.Address1 = txtSecAddrBldg.Value.Trim();
                    SecondHolder.Address.Address2 = txtSecAddrStreet.Value.Trim();
                    SecondHolder.Address.Address3 = txtSecAddrLocality.Value.Trim();
                    SecondHolder.Address.City = txtSecAddrCity.Value.Trim();
                    SecondHolder.Address.CitySeqNo = this.hdnSecHoldCitySeqNo.Value.Trim();
                    SecondHolder.Address.PIN = txtSecAddrPin.Value.Trim();
                    SecondHolder.Address.Phone = txtSecAddrPhone.Value.Trim();
                    SecondHolder.Address.email = txtSecAddrEmail.Value.Trim();
                    SecondHolder.Address.MobileNo = txtSecMobileNo.Value.Trim();
                    SecondHolder.Address.PriMobileISD = txtSecHoldISDCodeMobile.Value.Trim();
                    SecondHolder.Address.SecPhoneISD = txtSecHoldISDCodePhone.Value.Trim();




                    oAccount.SecondHolder = SecondHolder;
                    // third Hoilder

                    Beneficiary ThirdHolder = new Beneficiary();
                    ThirdHolder.Title = this.txtTrdHldrTitle.Value.Trim();
                    ThirdHolder.FirstName = this.txtTrdHldrName.Value.Trim();
                    ThirdHolder.MiddleName = this.txtTrdHldrMidName.Value.Trim();
                    ThirdHolder.LastName = this.txtTrdHldrLstName.Value.Trim();
                    ThirdHolder.Suffix = this.txtTrdHldrSuffx.Value.Trim();
                    ThirdHolder.FthrHsbndName = this.txtTrdHldrFHName.Value.Trim();
                    ThirdHolder.PAN = this.txtTrdHldrPAN.Value.Trim();
                    ThirdHolder.ITCircleWardDistrict = this.txtTrdHldrCW.Value.Trim();
                    ThirdHolder.AnnualIncomeCode = System.Int32.Parse(this.lstThrdHldrAnnualIncome.Value.Trim());

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "Stage 3");
                    ThirdHolder.Address.Address1 = txtThrdAddrBldg.Value.Trim();
                    ThirdHolder.Address.Address2 = txtThrdAddrStreet.Value.Trim();
                    ThirdHolder.Address.Address3 = txtThrdAddrLocality.Value.Trim();
                    ThirdHolder.Address.City = txtThrdAddrCity.Value.Trim();
                    ThirdHolder.Address.CitySeqNo = this.hdnThrdNomCitySeqNo.Value.Trim();
                    ThirdHolder.Address.PIN = txtThrdAddrPin.Value.Trim();
                    ThirdHolder.Address.Phone = txtThrdAddrPhone.Value.Trim();
                    ThirdHolder.Address.email = txtThrdAddrEmail.Value.Trim();
                    ThirdHolder.Address.MobileNo = txtThirdMobileNo.Value.Trim();
                    ThirdHolder.Address.PriMobileISD = txtThirdHoldISDCodeMobile.Value.Trim();
                    ThirdHolder.Address.SecPhoneISD = txtThirdHoldISDCodePhone.Value.Trim();


                    ThirdHolder.FatcaTax = this.chkTrdHldrFATCAIncome.Checked ? "Y" : "N";
                    ThirdHolder.FatcaBirthofCountry = this.txtTrdHldrFatcaCountryofBirth.Text.Trim();
                    ThirdHolder.FatcaBirthofPlace = this.txtTrdHlderFatcaPlaceofBirth.Text.Trim();
                    ThirdHolder.FatcaTINContry = this.txtTrdHldrTINCountry.Text.Trim();
                    ThirdHolder.FatcaTINNo = this.txtTrdHldrTINNo.Text.Trim();
                    ThirdHolder.FatcaTINType = this.txtTrdHldrTINType.Text.Trim();

                    oAccount.ThirdHolder = ThirdHolder;
                    oAccount.NGFlagNone = true;

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "Stage 4");
                    if (this.optNominee.Checked || this.optGuardian.Checked)
                    {
                        /// Nominee Details 																					
                        Beneficiary Nominee = new Beneficiary();
                        Trace.Warn("First name ", this.txtNGFrtName.Value.Trim());
                        Nominee.Title = this.txtNG_title.Value.Trim();
                        Nominee.FirstName = this.txtNGFrtName.Value.Trim();
                        Nominee.MiddleName = this.txtNGMidName.Value.Trim();
                        Trace.Warn("Nominee MiddleName", this.txtNGMidName.Value.Trim());
                        Nominee.LastName = this.txtNGLstName.Value.Trim();
                        Nominee.Suffix = this.txtNomineeSuffx.Value.Trim();
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Last name ", this.txtNGLstName.Value.Trim());
                        format = new System.Globalization.CultureInfo("en-GB", true);
                        string Dob = "";
                        Dob = this.txtNomineeDOB.Value;
                        if (Dob != "dd/mm/yyyy" && Dob.Trim() != "")
                            Nominee.DOB = System.DateTime.Parse(Dob.Trim(), format);
                        else
                            Nominee.DOB = System.DateTime.MinValue;

                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "DOB", this.txtNomineeDOB.Value.Trim());
                        //Nominee.IsMinor= this.chkNomineeIsMinor.Checked ;		
                        if (this.chkNomineeIsMinor.Checked)
                            Nominee.IsMinor = true;
                        else
                            Nominee.IsMinor = false;
                        Nominee.Relationship = this.lstNomineeRelation.Value.Trim();
                        Nominee.PAN = txtNPAN.Value.Trim();
                        Nominee.AadharId = txtNUID.Value.Trim();
                        Nominee.AadharVaultRefNo = txtNAadharRefNo.Value.Trim();
                        // Added By Chandani on 30-11-2016  New Control for Nominee 1 
                        if (this.txtSharePercentage.Text.Trim() == "")
                            Nominee.SharePercentage = 0;
                        else
                            Nominee.SharePercentage = System.Decimal.Parse(this.txtSharePercentage.Text);
                        Nominee.OtherBankAcctNo = this.txtOtherBankAcctNo.Text.Trim();
                        Nominee.OtherBankCode = this.txtOtherBankCode.Text.Trim();
                        Nominee.OtherBankName = this.txtOtherBankName.Value.Trim();
                        Nominee.OtherClientId = this.txtOtherClientId.Text.Trim();
                        Nominee.ResidualSecuritiesFlag = this.chkResidualSecuritiesFlag.Checked ? "Y" : "N";
                        Nominee.OtherBankAcctType = System.Int32.Parse(this.ddlOtherBankAcctType.Value.Trim());
                        //End
                        ContactInfo NomineeAddress = new ContactInfo();
                        NomineeAddress.Address1 = txtNGAdd1.Value.Trim();
                        NomineeAddress.Address2 = txtNGAdd2.Value.Trim();
                        NomineeAddress.Address3 = txtNGAdd3.Value.Trim();
                        NomineeAddress.City = txtNGCity.Value.Trim();
                        NomineeAddress.CitySeqNo = this.hdnFrstNomCitySeqNo.Value.Trim();
                        NomineeAddress.StateISOCode = this.hdnFrstNomStateIsoCode.Value.Trim();
                        NomineeAddress.State = txtNGState.Value.Trim();
                        NomineeAddress.Country = txtNGCountry.Value.Trim();
                        //NomineeAddress.PhoneInd=lstNGPhnInd.Value.Trim();
                        NomineeAddress.Phone = txtNGPhone.Value.Trim();
                        NomineeAddress.PIN = txtNGPIN.Value.Trim();
                        NomineeAddress.Fax = txtNGFax.Value.Trim();
                        NomineeAddress.email = txtNGEmail.Value.Trim();
                        NomineeAddress.PriMobileISD = txtFirstNomineeISDCode.Value.Trim();

                        if (this.txtNGCountry.Value.Trim().ToUpper() == "INDIA")
                        {
                            NomineeAddress.CountryCodeISO = "IN";
                        }
                        else
                        {
                            NomineeAddress.CountryCodeISO = this.hdnFirstNomineeCountryISOCode.Value.Trim();
                        }

                        Nominee.Address = NomineeAddress;

                        oAccount.Nominee = Nominee;
                        oAccount.NGFlagNone = false;
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "NGFlagNone Inside nominee " + oAccount.NGFlagNone);

                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                            "Stage 5");
                        if (this.chkNomineeIsMinor.Checked)
                        {
                            Beneficiary NomineeGuardian = new Beneficiary();
                            if (this.txtNomineeDOB.Value != "dd/mm/yyyy" && this.txtNomineeDOB.Value.Trim() != "")
                                NomineeGuardian.DOB = System.DateTime.Parse(this.txtNomineeDOB.Value, format);
                            else
                                NomineeGuardian.DOB = System.DateTime.MinValue;


                            NomineeGuardian.Title = txtMinorNomGrdTitle.Value.Trim();
                            NomineeGuardian.FirstName = txtMinorNomGrdName.Text.Trim();
                            NomineeGuardian.MiddleName = txtMinorNomGrdMiddleName.Text.Trim();
                            NomineeGuardian.LastName = txtMinorNomGrdLastName.Text.Trim();
                            NomineeGuardian.Suffix = txtMinorNomGrdSuffx.Value.Trim();
                            NomineeGuardian.Address.Address1 = txtMinorNomGrdAdd1.Text;
                            NomineeGuardian.Address.Address2 = txtMinorNomGrdAdd2.Text;
                            NomineeGuardian.Address.Address3 = txtMinorNomGrdAdd3.Text;
                            NomineeGuardian.Address.Address4 = txtMinorNomGrdAdd4.Text;
                            NomineeGuardian.Address.PIN = txtMinorNomGrdPIN.Text;
                            NomineeGuardian.Address.State = txtMinorNomGrdState.Value;
                            NomineeGuardian.Address.Country = txtMinorNomGrdCountry.Value;

                            if (this.txtMinorNomGrdCountry.Value.Trim().ToUpper() == "INDIA")
                            {
                                NomineeGuardian.Address.CountryCodeISO = "IN";
                            }
                            else
                            {
                                NomineeGuardian.Address.CountryCodeISO = this.hdnFirstMinorNomGuarCountryISOCode.Value.Trim();
                            }
                            NomineeGuardian.Relationship = this.ddlNomineeGuardianRelationship.Value.Trim();
                            NomineeGuardian.Address.CitySeqNo = this.hdnFrstNomGuarCitySeqNo.Value.Trim();
                            NomineeGuardian.Address.StateISOCode = this.hdnFrstNomGuarStateIsoCode.Value.Trim();
                            NomineeGuardian.Address.PriMobileISD = this.txtFirstNomineeGuarISDCode.Value.Trim();
                            NomineeGuardian.Address.Phone = this.txtFirstNomineeGuarPhone.Value.Trim();
                            oAccount.NomineeGaurdian = NomineeGuardian;
                        }
                        // For Second Nominee
                        Beneficiary SecNominee = new Beneficiary();
                        SecNominee.Title = this.txtSecNomineeTitle.Value.Trim();
                        SecNominee.FirstName = this.txtSecNomineeFirstName.Value.Trim();
                        SecNominee.MiddleName = this.txtSecNomineeMiddleName.Value.Trim();
                        SecNominee.LastName = this.txtSecNomineeLastName.Value.Trim();
                        SecNominee.Suffix = this.txtSecNomineeSuffix.Value.Trim();
                        format = new System.Globalization.CultureInfo("en-GB", true);

                        if (this.txtSecNomineeDob.Value != "dd/mm/yyyy" && this.txtSecNomineeDob.Value.Trim() != "")
                            SecNominee.DOB = System.DateTime.Parse(this.txtSecNomineeDob.Value, format);
                        else
                            SecNominee.DOB = System.DateTime.MinValue;
                        //SecNominee.IsMinor = this.chkSecNomineeIsMinor.Checked;
                        if (this.chkSecNomineeIsMinor.Checked)
                            SecNominee.IsMinor = true;
                        else
                            SecNominee.IsMinor = false;
                        SecNominee.Relationship = this.lstSecNomineeRelationshipCode.Value.Trim();
                        SecNominee.PAN = txtSecNomineePan.Value.Trim();
                        SecNominee.AadharId = txtSecNomineeUid.Value.Trim();
                        SecNominee.AadharVaultRefNo = txtSecNomineeAadharRefNo.Value.Trim();
                        if (this.txtSecNomineeSharePercentage.Text.Trim() == "")
                            SecNominee.SharePercentage = 0;
                        else
                            SecNominee.SharePercentage = System.Decimal.Parse(this.txtSecNomineeSharePercentage.Text);
                        SecNominee.OtherBankAcctNo = this.txtSecNomineeOtherBankAcctNo.Text.Trim();
                        SecNominee.OtherBankCode = this.txtSecNomineeOtherBankCode.Text.Trim();
                        SecNominee.OtherBankName = this.txtSecNomineeOtherBankName.Value.Trim();
                        SecNominee.OtherClientId = this.txtSecNomineeOtherClientId.Text.Trim();
                        SecNominee.ResidualSecuritiesFlag = this.chkSecNomineeResidualSecuritiesFlag.Checked ? "Y" : "N";
                        SecNominee.OtherBankAcctType = System.Int32.Parse(this.ddlSecNomineeOtherBankAcctType.Value.Trim());

                        ContactInfo SecNomineeAddress = new ContactInfo();
                        SecNomineeAddress.Address1 = txtSecNomineeAddress1.Value.Trim();
                        SecNomineeAddress.Address2 = txtSecNomineeAddress2.Value.Trim();
                        SecNomineeAddress.Address3 = txtSecNomineeAddress3.Value.Trim();
                        SecNomineeAddress.City = txtSecNomineeCity.Value.Trim();
                        SecNomineeAddress.CitySeqNo = this.hdnSecNomCitySeqNo.Value.Trim();
                        SecNomineeAddress.StateISOCode = this.hdnSecNomStateIsoCode.Value.Trim();
                        SecNomineeAddress.State = txtSecNomineeState.Value.Trim();
                        SecNomineeAddress.Country = txtSecNomineeCountry.Value.Trim();
                        //SecNomineeAddress.PhoneInd = ddlSecNomineePhoneIndicator.Value.Trim();
                        SecNomineeAddress.Phone = txtSecNomineePhone.Value.Trim();
                        SecNomineeAddress.PIN = txtSecNomineePin.Value.Trim();
                        SecNomineeAddress.Fax = txtSecNomineeFax.Value.Trim();
                        SecNomineeAddress.email = txtSecNomineeEmailId.Value.Trim();
                        SecNomineeAddress.PriMobileISD = txtSecNomineeISDCode.Value.Trim();
                        if (this.txtSecNomineeCountry.Value.Trim().ToUpper() == "INDIA")
                        {
                            SecNomineeAddress.CountryCodeISO = "IN";
                        }
                        else
                        {
                            SecNomineeAddress.CountryCodeISO = this.hdnSecNomineeCountryISOCode.Value.Trim();
                        }
                        SecNominee.Address = SecNomineeAddress;
                        oAccount.SecNominee = SecNominee;
                        //oAccount.NGFlagNone = false;
                        if (this.chkSecNomineeIsMinor.Checked)
                        {
                            Beneficiary SecNomineeGuardian = new Beneficiary();
                            if (this.txtSecNomineeDob.Value != "dd/mm/yyyy" && this.txtSecNomineeDob.Value.Trim() != "")
                                SecNomineeGuardian.DOB = System.DateTime.Parse(this.txtSecNomineeDob.Value, format);
                            else
                                SecNomineeGuardian.DOB = System.DateTime.MinValue;


                            SecNomineeGuardian.Title = txtSecNomineeGuardianTitle.Value.Trim();
                            SecNomineeGuardian.FirstName = txtSecNomineeGuardianFirstName.Text.Trim();
                            SecNomineeGuardian.MiddleName = txtSecNomineeGuardianMiddleName.Text.Trim();
                            SecNomineeGuardian.LastName = txtSecNomineeGuardianLastName.Text.Trim();
                            SecNomineeGuardian.Suffix = txtSecNomineeGuardianSuffix.Value.Trim();
                            SecNomineeGuardian.Address.Address1 = txtSecNomineeGuardianAddress1.Text;
                            SecNomineeGuardian.Address.Address2 = txtSecNomineeGuardianAddress2.Text;
                            SecNomineeGuardian.Address.Address3 = txtSecNomineeGuardianAddress3.Text;
                            SecNomineeGuardian.Address.Address4 = txtSecNomineeGuardianCity.Text;
                            SecNomineeGuardian.Address.CitySeqNo = this.hdnSecNomGuarCitySeqNo.Value.Trim();
                            SecNomineeGuardian.Address.StateISOCode = this.hdnSecNomGuarStateIsoCode.Value.Trim();
                            SecNomineeGuardian.Address.PIN = txtSecNomineeGuardianPin.Text;
                            SecNomineeGuardian.Address.State = txtSecNomineeGuardianState.Value;
                            SecNomineeGuardian.Address.Country = txtSecNomineeGuardianCountry.Value;

                            if (this.txtSecNomineeGuardianCountry.Value.Trim().ToUpper() == "INDIA")
                            {
                                SecNomineeGuardian.Address.CountryCodeISO = "IN";
                            }
                            else
                            {
                                SecNomineeGuardian.Address.CountryCodeISO = this.hdnSecMinorNomGuarCountryISOCode.Value.Trim();
                            }
                            SecNomineeGuardian.Relationship = this.ddlSecNomineeGuardianRelationship.Value.Trim();
                            SecNomineeGuardian.Address.PriMobileISD = this.txtSecNomineeGuarISDCode.Value.Trim();
                            SecNomineeGuardian.Address.Phone = this.txtSecNomineeGuarPhone.Value.Trim();
                            oAccount.SecNomineeGaurdian = SecNomineeGuardian;
                        }
                        //Second Nominee End 
                        //3rd Nominee

                        Beneficiary ThirdNominee = new Beneficiary();
                        ThirdNominee.Title = this.txtThirdNomineeTitle.Value.Trim();
                        ThirdNominee.FirstName = this.txtThirdNomineeFirstName.Value.Trim();
                        ThirdNominee.MiddleName = this.txtThirdNomineeMiddleName.Value.Trim();
                        ThirdNominee.LastName = this.txtThirdNomineeLastName.Value.Trim();
                        ThirdNominee.Suffix = this.txtThirdNomineeSuffix.Value.Trim();
                        format = new System.Globalization.CultureInfo("en-GB", true);


                        if (this.txtThirdNomineeDob.Value != "dd/mm/yyyy" && this.txtThirdNomineeDob.Value.Trim() != "")
                            ThirdNominee.DOB = System.DateTime.Parse(this.txtThirdNomineeDob.Value, format);
                        else
                            ThirdNominee.DOB = System.DateTime.MinValue;
                        //ThirdNominee.IsMinor = this.chkThirdNomineeIsMinor.Checked;
                        if (this.chkThirdNomineeIsMinor.Checked)
                            ThirdNominee.IsMinor = true;
                        else
                            ThirdNominee.IsMinor = false;
                        ThirdNominee.Relationship = this.ddlThirdNomineeRelationshipCode.Value.Trim();
                        ThirdNominee.PAN = this.txtThirdNomineePan.Value.Trim();
                        ThirdNominee.AadharId = this.txtThirdNomineeUid.Value.Trim();
                        ThirdNominee.AadharVaultRefNo = txtThirdNomineeAadharRefNo.Value.Trim();

                        if (this.txtThirdNomineeSharePercentage.Text.Trim() == "")
                            ThirdNominee.SharePercentage = 0;
                        else
                            ThirdNominee.SharePercentage = System.Decimal.Parse(this.txtThirdNomineeSharePercentage.Text);
                        ThirdNominee.OtherBankAcctNo = this.txtThirdNomineeOtherBankAcctNo.Text.Trim();
                        ThirdNominee.OtherBankCode = this.txtThirdNomineeOtherBankCode.Text.Trim();
                        ThirdNominee.OtherBankName = this.txtThirdNomineeOtherBankName.Value.Trim();
                        ThirdNominee.OtherClientId = this.txtThirdNomineeOtherClientId.Text.Trim();
                        ThirdNominee.ResidualSecuritiesFlag = this.chkThirdNomineeResidualSecuritiesFlag.Checked ? "Y" : "N";
                        ThirdNominee.OtherBankAcctType = System.Int32.Parse(this.ddlThirdNomineeOtherBankAcctType.Value.Trim());

                        ContactInfo ThirdNomineeAddress = new ContactInfo();
                        ThirdNomineeAddress.Address1 = txtThirdNomineeAddress1.Value.Trim();
                        ThirdNomineeAddress.Address2 = txtThirdNomineeAddress2.Value.Trim();
                        ThirdNomineeAddress.Address3 = txtThirdNomineeAddress3.Value.Trim();
                        ThirdNomineeAddress.City = txtThirdNomineeCity.Value.Trim();
                        ThirdNomineeAddress.CitySeqNo = this.hdnThrdNomCitySeqNo.Value.Trim();
                        ThirdNomineeAddress.StateISOCode = this.hdnThrdNomStateIsoCode.Value.Trim();
                        ThirdNomineeAddress.State = txtThirdNomineeState.Value.Trim();
                        ThirdNomineeAddress.Country = txtThirdNomineeCountry.Value.Trim();
                        //ThirdNomineeAddress.PhoneInd = ddlThirdNomineePhoneIndicator.Value.Trim();
                        ThirdNomineeAddress.Phone = txtThirdNomineePhone.Value.Trim();
                        ThirdNomineeAddress.PIN = txtThirdNomineePin.Value.Trim();
                        ThirdNomineeAddress.Fax = txtThirdNomineeFax.Value.Trim();
                        ThirdNomineeAddress.email = txtThirdNomineeEmailId.Value.Trim();
                        ThirdNomineeAddress.PriMobileISD = txtThirdNomineeISDCode.Value.Trim();
                        if (this.txtThirdNomineeCountry.Value.Trim().ToUpper() == "INDIA")
                        {
                            ThirdNomineeAddress.CountryCodeISO = "IN";
                        }
                        else
                        {
                            ThirdNomineeAddress.CountryCodeISO = this.hdnThirdNomineeCountryISOCode.Value.Trim();
                        }
                        ThirdNominee.Address = ThirdNomineeAddress;
                        oAccount.ThirdNominee = ThirdNominee;
                        //oAccount.NGFlagNone = false;
                        if (this.chkThirdNomineeIsMinor.Checked)
                        {
                            Beneficiary ThirdNomineeGuardian = new Beneficiary();
                            if (this.txtThirdNomineeDob.Value != "dd/mm/yyyy" && this.txtThirdNomineeDob.Value.Trim() != "")
                                ThirdNomineeGuardian.DOB = System.DateTime.Parse(this.txtThirdNomineeDob.Value, format);
                            else
                                ThirdNomineeGuardian.DOB = System.DateTime.MinValue;


                            ThirdNomineeGuardian.Title = txtThrdNomineeGuardianTitle.Value.Trim();
                            ThirdNomineeGuardian.FirstName = txtThrdNomineeGuardianFirstName.Text.Trim();
                            ThirdNomineeGuardian.MiddleName = txtThrdNomineeGuardianMiddleName.Text.Trim();
                            ThirdNomineeGuardian.LastName = txtThrdNomineeGuardianLastName.Text.Trim();
                            ThirdNomineeGuardian.Suffix = txtThrdNomineeGuardianSuffix.Value.Trim();
                            ThirdNomineeGuardian.Address.Address1 = txtThrdNomineeGuardianAddress1.Text;
                            ThirdNomineeGuardian.Address.Address2 = txtThrdNomineeGuardianAddress2.Text;
                            ThirdNomineeGuardian.Address.Address3 = txtThrdNomineeGuardianAddress3.Text;
                            ThirdNomineeGuardian.Address.Address4 = txtThrdNomineeGuardianCity.Text;
                            ThirdNomineeGuardian.Address.CitySeqNo = this.hdnThrdNomGuarCitySeqNo.Value.Trim();
                            ThirdNomineeGuardian.Address.StateISOCode = this.hdnThrdNomGuarStateIsoCode.Value.Trim();
                            ThirdNomineeGuardian.Address.PIN = txtThrdNomineeGuardianPin.Text;
                            ThirdNomineeGuardian.Address.State = txtThrdNomineeGuardianState.Value;
                            ThirdNomineeGuardian.Address.Country = txtThrdNomineeGuardianCountry.Value;

                            if (this.txtThrdNomineeGuardianCountry.Value.Trim().ToUpper() == "INDIA")
                            {
                                ThirdNomineeGuardian.Address.CountryCodeISO = "IN";
                            }
                            else
                            {
                                ThirdNomineeGuardian.Address.CountryCodeISO = this.hdnThirdMinorNomGuarCountryISOCode.Value.Trim();
                            }

                            ThirdNomineeGuardian.Relationship = this.ddlThirdNomineeGuardianRelationship.Value.Trim();
                            ThirdNomineeGuardian.Address.PriMobileISD = this.txtThirdNomineeGuarISDCode.Value.Trim();
                            ThirdNomineeGuardian.Address.Phone = this.txtThirdNomineeGuarPhone.Value.Trim();
                            oAccount.ThirdNomineeGaurdian = ThirdNomineeGuardian;
                        }

                        //End of 3rd Nominee

                        /// Guardian Details 
                        Beneficiary Guardian = new Beneficiary();
                        Guardian.Title = this.txtGardianTitle.Value.Trim();
                        Guardian.FirstName = this.txtGardianFrtName.Value.Trim();
                        Guardian.MiddleName = this.txtGardianMidName.Value.Trim();
                        Guardian.LastName = this.txtGardianLstName.Value.Trim();
                        Guardian.Suffix = this.txtGardianSuffx.Value.Trim();
                        Guardian.ITCircleWardDistrict = this.txtGrdITWard.Value.Trim();
                        Guardian.PAN = this.txtGrdPAN.Value.Trim();
                        Guardian.Relationship = this.lstGrdRelationshipCode.Value.Trim();
                        ContactInfo GuardianAddress = new ContactInfo();
                        //GuardianAddress.PhoneInd=this.lstGardianPhnInd.Value.Trim();  
                        GuardianAddress.Phone = this.txtGardianPhone.Value.Trim();
                        GuardianAddress.Address1 = this.txtGardianAdd1.Value.Trim();
                        //GuardianAddress.AltPhoneInd=this.lstGrdAltPhnInd.Value.Trim();
                        GuardianAddress.AltPhone = this.txtGrdAltPhn.Value.Trim();
                        GuardianAddress.Address2 = this.txtGardianAdd2.Value.Trim();
                        GuardianAddress.Address3 = this.txtGardianAdd3.Value.Trim();
                        GuardianAddress.City = this.txtGardianCity.Value.Trim();
                        GuardianAddress.CitySeqNo = this.hdnGuardianCitySeqNo.Value.Trim();
                        GuardianAddress.StateISOCode = this.hdnGuardianStateIsoCode.Value.Trim();
                        GuardianAddress.State = this.txtGardianState.Value.Trim();
                        GuardianAddress.Country = this.txtGardianCountry.Value.Trim();
                        GuardianAddress.PriMobileISD = this.txtGardianISDCode.Value.Trim();

                        if (this.txtGardianCountry.Value.Trim().ToUpper() == "INDIA")
                        {
                            GuardianAddress.CountryCodeISO = "IN";
                        }
                        else
                        {
                            GuardianAddress.CountryCodeISO = this.hdnFirstHolGuarCountryISOCode.Value.Trim();
                        }
                        GuardianAddress.Phone = this.txtGardianPhone.Value.Trim();
                        GuardianAddress.PIN = this.txtGardianPIN.Value.Trim();
                        GuardianAddress.Fax = this.txtGardianFax.Value.Trim();
                        GuardianAddress.usertext1 = this.txtGrdUsrTxt1.Value.Trim();
                        GuardianAddress.usertext2 = this.txtGrdUsrTxt2.Value.Trim();
                        GuardianAddress.usertext3 =
                            (this.txtGrdUsrTxt3.Value.Trim().Trim() != "") ? System.Int32.Parse(this.txtGrdUsrTxt3.Value.Trim().ToString()) : 0;
                        Guardian.Address = GuardianAddress;
                        oAccount.Guardian = Guardian;
                        oAccount.NGFlagNone = false;
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "NGFlagNone Inside Guardian " + oAccount.NGFlagNone);
                    }
                    else if (this.optNGNone.Checked)
                    {
                        oAccount.NGFlagNone = true;
                        if (this.chkNegativeNomination.Checked)
                            oAccount.NegativeNominationFlag = "Y";
                        else
                            oAccount.NegativeNominationFlag = "N";
                        if (this.txtNegativeNRemark.Value.Trim() != "")
                            oAccount.NegativeNominationRemark = this.txtNegativeNRemark.Value.Trim();
                        else
                            oAccount.NegativeNominationRemark = "";
                        Trace.Warn("NGFlagNone Inside NONE " + oAccount.NGFlagNone);
                    }
                    else
                    {
                        oAccount.NegativeNominationFlag = "N";
                        oAccount.NegativeNominationRemark = "";
                    }
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "Stage 6");
                    // POA Holder...	
                    POAHolder oPOAHldr = new POAHolder();
                    oPOAHldr.AccntOperator = this.chkPOAOperateAcct.Checked;
                    if (this.optPOABPA.Checked)
                        oPOAHldr.GpaBpa = "B";
                    else if (this.optPOAGPA.Checked)
                        oPOAHldr.GpaBpa = "G";
                    else
                        oPOAHldr.GpaBpa = "N";

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "Stage 7");
                    format = new System.Globalization.CultureInfo("en-GB", true);
                    oPOAHldr.EffectiveFrom =
                        (this.txtPOAFromDate.Value == "dd/mm/yyyy") ? System.DateTime.MinValue : System.DateTime.Parse(this.txtPOAFromDate.Value.Trim(), format);
                    oPOAHldr.EffectiveTo =
                        (this.txtPOAToDate.Value == "dd/mm/yyyy") ? System.DateTime.MinValue : System.DateTime.Parse(this.txtPOAToDate.Value.Trim(), format);
                    oPOAHldr.Title = this.txtPOATitle.Value.Trim();
                    oPOAHldr.SetupDate =
                        (txtPOASetUpdate.Value == "dd/mm/yyyy") ? System.DateTime.MinValue : System.DateTime.Parse(this.txtPOASetUpdate.Value.Trim(), format);
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "Stage 8");
                    oPOAHldr.FirstName = this.txtPOAFirstName.Value.Trim();
                    oPOAHldr.MiddleName = this.txtPOAMiddleName.Value.Trim();
                    oPOAHldr.LastName = this.txtPOALastName.Value.Trim();
                    oPOAHldr.FthrHsbndName = this.txtPOAFHName.Value.Trim();
                    oPOAHldr.Suffix = this.txtPOASuffix.Value.Trim();
                    oPOAHldr.PAN = this.txtPOAPANGIR.Value.Trim();
                    oPOAHldr.ITCircleWardDistrict = this.txtPOAITCrWard.Value.Trim();
                    oPOAHldr.Remark = this.txtPOARemark.Value.Trim();
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "Stage 9");
                    // Contact Info.s
                    ContactInfo oPOAAddress = new ContactInfo();
                    oPOAAddress.Address1 = this.txtPOAAddesss1.Value.Trim();
                    oPOAAddress.Address2 = this.txtPOAAddesss2.Value.Trim();
                    oPOAAddress.Address3 = this.txtPOAAddesss3.Value.Trim();
                    oPOAAddress.City = this.txtPOACity.Value.Trim();
                    oPOAAddress.State = this.txtPOAState.Value.Trim();
                    oPOAAddress.PIN = this.txtPOAPIN.Value.Trim();
                    oPOAAddress.Country = this.txtPOACountry.Value.Trim();
                    oPOAAddress.PhoneInd = this.lstPOAPriPhInd.Value.Trim();
                    oPOAAddress.Phone = this.txtPOAPriPh.Value.Trim();
                    oPOAAddress.AltPhoneInd = this.lstPOAAltPhInd.Value.Trim();
                    oPOAAddress.AltPhone = this.txtPOAAltPh.Value.Trim();
                    oPOAAddress.Fax = this.txtPOAFAX.Value.Trim();
                    oPOAAddress.email = this.txtPOAEmail.Value.Trim();
                    //Jaz
                    oPOAAddress.usertext1 = this.txtPOAUsrTxt1.Value.Trim();
                    oPOAAddress.usertext2 = this.txtPOAUsrTxt2.Value.Trim();
                    oPOAAddress.usertext3 =
                        (this.txtPOAUsrTxt3.Value.Trim() != "") ? System.Int32.Parse(this.txtPOAUsrTxt3.Value.Trim()) : 0;
                    oPOAHldr.Address = oPOAAddress;
                    oAccount.POAholder = oPOAHldr;
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "Stage 10");

                    valid = validatePOADetails(ref oAccount);
                    oAccount.POAModule = "NEW";

                    #region //SIGNATORIES 
                    oAccount.ClientSignatories = new ArrayList();
                    char[] delemiter = new char[1] { ',' };

                    if (Request.Form["txtReference"] != null)
                    {
                        for (int i = 0; i < Request.Form["txtReference"].Split(delemiter).Length; i++)
                        {
                            ClientSignatory oSignatory = new ClientSignatory();
                            //change the line so that it will start with digit 2 and not from zero
                            //oSignatory.Number  = i ;
                            oSignatory.Number = i + 1;
                            oSignatory.AcctId = oAccount.AcctID;
                            oSignatory.Reference = Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";", ",");
                            oSignatory.Name = Request.Form["txtSignatoryName"].Split(delemiter)[i].ToString().Replace(";", ",");
                            oSignatory.MidName= Request.Form["txtSignatoryMidname"].Split(delemiter)[i].ToString().Replace(";", ",");
                            oSignatory.LastName= Request.Form["txtSignatoryLastname"].Split(delemiter)[i].ToString().Replace(";", ",");
                            oSignatory.Indicator = System.Int32.Parse(Request.Form["txtCategoryValue"].Split(delemiter)[i].ToString());
                            oSignatory.Aadhar = Request.Form["txtAadhar"].Split(delemiter)[i].ToString().Replace(";", ",");
                            oSignatory.IsAadharVerified = Request.Form["txtIsAadharverifyValue"].Split(delemiter)[i].ToString().Replace(";", ",");

                            oAccount.ClientSignatories.Add(oSignatory);
                        }

                        Session["ClientSigDetails"] = oAccount.ClientSignatories;
                    }
                    #endregion



                    //AcctOperator.Title 
                    //oAccount.AcctOperator = AcctOperator;
                    int docsCode = 0;
                    foreach (ListItem document in ChklstDocumentRecieved.Items)
                    {
                        if (document.Selected)
                        {
                            docsCode += System.Int32.Parse(document.Value.Trim());
                        }

                    }
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "Stage 11");
                    oAccount.DocumentRecieved = docsCode;
                    int iSpAcctCode = 0;
                    foreach (ListItem spAcct in ChkSpecialAcct.Items)
                    {
                        if (spAcct.Selected)
                        {
                            iSpAcctCode += System.Int32.Parse(spAcct.Value.Trim());
                        }

                    }
                    oAccount.SpecialAccount = iSpAcctCode;

                    /// Bank 			
                    BankAccount Bank = new CDSL.BankAccount();
                    //			Bank.BankCode		=	this.txtBankCode.Value.Trim();
                    //			Bank.AccountNumber	=	this.txtBankAcctNo.Value.Trim();
                    //			Bank.AccountType	=	this.lstBankAcctType.Value.Trim();
                    //			Bank.Currency		=	this.lstBankCurrency.Value.Trim();
                    oAccount.Holder.Bank = Bank;
                    ///Divident Bank Details 															
                    BankAccount dividentBank = new CDSL.BankAccount();
                    dividentBank.BankCode = this.txtDivBankCode.Value.Trim();
                    dividentBank.AccountNumber = this.txtDivBankAccntNo.Value.Trim();
                    dividentBank.AccountType = this.lstDivBankAcctType.Value.Trim();
                    dividentBank.Currency = this.lstDivBankCurrency.Value.Trim();
                    dividentBank.ECS = this.chkDivBankECS.Checked;
                    oAccount.Holder.DividentBankAccnt = dividentBank;
                    /// Charges Bank details 
                    BankAccount chargesBank = new BankAccount();
                    chargesBank.AccountNumber = this.txtChrBankAccntNo.Value.Trim();
                    chargesBank.BankCode = this.txtChrBankCode.Value.Trim();
                    chargesBank.BranchCode = this.txtChrBankCode.Value.Trim();
                    chargesBank.AccountType = this.lstChrBankAccntType.Value.Trim();
                    chargesBank.MICR = this.txtChrBankMICR.Value.Trim();
                    oAccount.Holder.ChargeBankAccnt = chargesBank;
                    #endregion
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "Stage 12");
                    #region  Account status code					
                    int status = -1;
                    status = oAccount.GetTransactionStatus();

                    if (this.chkRegisterOnly.Checked)
                    {
                        oAccount.StatusCode = AccountManager.STATE_REGISTERED_AT_BO;
                    }
                    else if (status == AccountManager.STATE_REGISTERED_AT_BO)
                    {
                        oAccount.StatusCode = AccountManager.STATE_CAPTURED_AT_BO;
                    }
                    else if (status == AccountManager.CAPTURED_AT_DPM)
                    {
                        oAccount.skipNomineeEntry = false;
                        oAccount.StatusCode = AccountManager.MODIFIED;
                    }
                    else if (status == AccountManager.REJECTED_BY_DPM_IMPORT)
                    {
                        oAccount.StatusCode = AccountManager.REJECTED_BY_DPM_IMPORT;
                    }
                    else if (status == AccountManager.CAPTURED_AT_DPM)
                    {
                        oAccount.StatusCode = AccountManager.MODIFIED;
                    }
                    else if (status == AccountManager.CANCELLED_AT_BO)
                    {
                        oAccount.StatusCode = AccountManager.STATE_CAPTURED_AT_BO;
                    }
                    else
                    {
                        oAccount.StatusCode = status;
                    }
                    //STATE_CAPTURED_AT_BO
                    //MODIFIED 

                    #endregion
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(),
                        "Stage 13");
                    oTrans = this.oCdslCon.BeginTransaction();
                    oAccount.Transaction = oTrans;
                    #region Update

                    if (lstAccntType.Value.Trim() != "Individual")
                    {
                        oAccount.NRIflag = true;
                    }
                    string strladd = this.txtNRILAddress1.Value.Trim() + this.txtNRIFAddress2.Value.Trim() +
                        this.txtNRIFAddress3.Value.Trim() + this.txtNRIFCity.Value.Trim();
                    if (strladd.Length != 0)
                    {
                        oAccount.LocalFlag = true;
                    }
                    else
                    {
                        oAccount.LocalFlag = false;
                    }
                    oAccount.CategoryCode = "1";

                    //Added on 14-11 
                    //Reason: To aviod updating ENTRY_BY field in database in MODIFY Mode
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "hdnCommand.Value :" + this.hdnCommand.Value);
                    string OpId = "";
                    OpId = hdnCommand.Value.Trim();
                    oAccount.OpId = OpId.Trim();

                    oAccount.POAModule = "NEW";
                    oAccount.Client_Mode = sClient_Mode;

                    oAccount.BSDA = chkBSDA.Checked ? "Y" : "N";
                    oAccount.RGESS = chkRGESS.Checked ? "Y" : "N";
                    if (hdnVoluntaryNonBSDA.Value.ToUpper() == "TRUE")
                        oAccount.NonVoluntaryBSDA = chkNonVoluntaryBSDA.Checked ? "Y" : "N";
                    oAccount.AnnualReportFlag = lstAnnualReportFlag.Value;
                    oAccount.PledgeSIFlag = chkStandingPledge.Checked ? "Y" : "N";
                    oAccount.EmailRTA = chkEmailRTA.Checked ? "Y" : "N";
                    oAccount.AadharIdFirstHolder = txtAadharIdFirstHolder.Value;
                    oAccount.AadharIdSecondHolder = txtAadharIdSecondHolder.Value;
                    oAccount.AadharIdThirdHolder = txtAadharIdThirdHolder.Value;
                    oAccount.IsAadharVerifiedFirstHolder = chkFirstHoldAadharVerify.Checked ? "Y" : "N";
                    oAccount.IsAadharVerifiedSecondHolder = chkSecHoldAadharVerify.Checked ? "Y" : "N";
                    oAccount.IsAadharVerifiedThirdHolder = chkThrdHoldAadharVerify.Checked ? "Y" : "N";
                    oAccount.CustIdFirstHolder = txtCustIdFirstHolder.Value;
                    oAccount.CustIdSecondHolder = txtCustIdSecondHolder.Value;
                    oAccount.CustIdThirdHolder = txtCustIdThirdHolder.Value;
                    //Kajal
                    oAccount.KYCRefNoFirstHolder = txtKYCRefNo1.Value;
                    oAccount.KYCRefNoSecondHolder = txtKYCRefNo2.Value;
                    oAccount.KYCRefNoThirdHolder = txtKYCRefNo3.Value;
                    oAccount.AadharVaultRefFirstHolder = txtAadharVaultRefFirstHolder.Value;
                    oAccount.AadharVaultRefSecondHolder = txtAadharVaultRefSecHolder.Value;
                    oAccount.AadharVaultRefThirdHolder = txtAadharVaultRefThirdHolder.Value;
                    //end
                    oAccount.CustomerRemark = txtCustomerRemark.Value;
                    hdnAcctType.Value = Request.Form["lstAccntType"].ToString();
                    //New Filds added ReceiptDate and CUSTODIAN_EMAIL by Sagar
                    oAccount.DATE_OF_RECEIPT = DateTime.Parse(txtReceiptDate.Value.Trim(), new System.Globalization.CultureInfo("en-GB"));
                    oAccount.CUSTODIAN_EMAIL = txtCustodianEmailId.Value.Trim();

                    hdnAcctSubType.Value = "";
                    if (Request.Form["lstAcctSubType"] != null && Request.Form["lstAcctSubType"].Trim().Length != 0)
                        hdnAcctSubType.Value = Request.Form["lstAcctSubType"].ToString();

                    hdnOccupation.Value = "";
                    if (Request.Form["lstHldrOccupation"] != null && Request.Form["lstHldrOccupation"].Trim().Length != 0)
                        hdnOccupation.Value = Request.Form["lstHldrOccupation"].ToString();

                    DataSet dsValidatedAcctDetails = null;
                    if (oAccount.Update(oUserSession.UserId.Trim(), ref dsValidatedAcctDetails))
                    {
                        if (sClient_Mode == "NEW")
                        {
                            if (dsValidatedAcctDetails != null && dsValidatedAcctDetails.Tables.Count == 2 && dsValidatedAcctDetails.Tables[0].Rows.Count != 0)
                                oAccount.AcctID = Convert.ToString(dsValidatedAcctDetails.Tables[0].Rows[0]["ACCT_ID"]);

                            status = oAccount.GetTransactionStatusNew();
                        }
                        else
                            status = oAccount.GetTransactionStatus();

                        if (this.chkRegisterOnly.Checked)
                        {
                            oAccount.SetStatus(AccountManager.STATE_REGISTERED_AT_BO);
                            this.lblStatus.Text = "Registered [" + oAccount.AcctID + "]";
                        }
                        else if (status == AccountManager.STATE_REGISTERED_AT_BO)
                        {
                            oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
                            this.lblStatus.Text = "Captured [" + oAccount.AcctID + "]";
                        }
                        else if (status == AccountManager.CAPTURED_AT_DPM)
                        {
                            oAccount.SetStatus(AccountManager.MODIFIED);
                            this.lblStatus.Text = "Modified [" + oAccount.AcctID + "]";
                        }
                        else if (status == AccountManager.CANCELLED_AT_BO)
                        {
                            oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
                            this.lblStatus.Text = "[Modified  " + oAccount.AcctID + "]";
                        }
                        oTrans.Commit();

                        this.hdnCommand.Value = "MODIFY";
                        this.hdnSelectedItem.Value = oAccount.AcctID;
                        this.lblMsg.Text = "Information saved [" + oAccount.AcctID + "]";
                        string sScriptHtml = "<script> alert('" + this.lblMsg.Text + "')</script>";
                        this.RegisterClientScriptBlock("script", sScriptHtml);

                        this.chkWarnings.Style["display"] = "none";
                        this.lblWarnigs.Style["display"] = "none";
                        this.chkWarnings.Checked = false;

                        fillForm(this.hdnSelectedItem.Value.Trim());
                    }
                    else
                    {
                        oTrans.Rollback();
                        this.lblWarnigs.Style["display"] = "none";

                        if (dsValidatedAcctDetails != null && dsValidatedAcctDetails.Tables.Count == 2 && dsValidatedAcctDetails.Tables[1].Rows.Count != 0)
                        {
                            foreach (DataRow row in dsValidatedAcctDetails.Tables[1].Rows)
                                populateErrorTable(Convert.ToString(row["VALIDATION_MESSAGE"]));

                            this.lblMsg.Text = "[Form not valid, check Validation summary]";

                            this.RegisterClientScriptBlock("", "<script> \n bServerError = true;\n alert('" + this.lblMsg.Text + "')</script>");
                        }
                        //If Update fails It will not Take data from Database. 
                        // commented to save State of data user updated.
                        //fillForm(this.hdnSelectedItem.Value.Trim());


                        // Show POA Holder signatory details.
                        // Start.
                        AddPOASignatories(oAccount);
                        // End.
                        //

                        // Client signatories Start.
                        // Code added to Maintain user Data entry State For Client Signatories			
                        oAccount.ClientSignatories = new ArrayList();
                        Trace.Warn("Signatory Details Retrival");

                        char[] delemiters = new char[1] { ',' };

                        if (Request.Form["txtReference"] != null)
                        {
                            for (int i = 0; i < Request.Form["txtReference"].Split(delemiters).Length; i++)
                            {

                                ClientSignatory oSignatory1 = new ClientSignatory();
                                oSignatory1.Number = i + 2;
                                oSignatory1.Indicator = System.Int32.Parse(Request.Form["txtCategoryValue"].Split(delemiters)[i].ToString());
                                oSignatory1.Reference = Request.Form["txtReference"].Split(delemiters)[i].ToString().Replace(";", ",");
                                oSignatory1.Name = Request.Form["txtSignatoryName"].Split(delemiters)[i].ToString().Replace(";", ",");
                                oSignatory1.MidName = Request.Form["txtSignatoryMidname"].Split(delemiters)[i].ToString().Replace(";", ",");
                                oSignatory1.LastName = Request.Form["txtSignatoryLastname"].Split(delemiters)[i].ToString().Replace(";", ",");
                                oSignatory1.Aadhar = Request.Form["txtAadhar"].Split(delemiter)[i].ToString().Replace(";", ",");
                                oSignatory1.IsAadharVerified = Request.Form["txtIsAadharverifyValue"].Split(delemiter)[i].ToString().Replace(";", ",");

                                oAccount.ClientSignatories.Add(oSignatory1);
                            }
                        }

                        AddSignatories(oAccount);
                        //Client signatories End
                        AddUcc(oAccount);
                        //ucc

                        //CMID Mappings Start
                        AddCmIDMappings(oAccount);
                        //CMID Mappings End


                        hdnAcctType.Value = Request.Form["lstAccntType"].ToString();
                        hdnAcctSubType.Value = Request.Form["lstAcctSubType"].ToString();
                        hdnOccupation.Value = Request.Form["lstHldrOccupation"].ToString();
                    }
                    #endregion
                }
                else
                {
                    this.lblMsg.Text = "[Form not valid, check Validation summary]";

                    // Show POA Holder signatory details.
                    // Start.
                    AddPOASignatories(oAccount);
                    // End.
                    //

                    // Client signatories.


                    oAccount.ClientSignatories = new ArrayList();
                    Trace.Warn("Signatory Details Retrival");

                    char[] delemiter = new char[1] { ',' };

                    if (Request.Form["txtReference"] != null)
                    {
                        for (int i = 0; i < Request.Form["txtReference"].Split(delemiter).Length; i++)
                        {

                            ClientSignatory oSignatory1 = new ClientSignatory();
                            oSignatory1.Number = i + 2;
                            oSignatory1.Indicator = System.Int32.Parse(Request.Form["txtCategoryValue"].Split(delemiter)[i].ToString());
                            oSignatory1.Reference = Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";", ",");
                            oSignatory1.Name = Request.Form["txtSignatoryName"].Split(delemiter)[i].ToString().Replace(";", ",");
                            oSignatory1.MidName = Request.Form["txtSignatoryMidname"].Split(delemiter)[i].ToString().Replace(";", ",");
                            oSignatory1.LastName = Request.Form["txtSignatoryLastname"].Split(delemiter)[i].ToString().Replace(";", ",");
                            oSignatory1.Aadhar = Request.Form["txtAadhar"].Split(delemiter)[i].ToString().Replace(";", ",");
                            oSignatory1.IsAadharVerified = Request.Form["txtIsAadharverifyValue"].Split(delemiter)[i].ToString().Replace(";", ",");

                            oAccount.ClientSignatories.Add(oSignatory1);
                        }
                    }

                    AddSignatories(oAccount);
                    //
                    AddUcc(oAccount);
                    //CMID Mappings Start
                    AddCmIDMappings(oAccount);
                    //CMID Mappings End


                    hdnAcctType.Value = Request.Form["lstAccntType"].ToString();
                    hdnAcctSubType.Value = Request.Form["lstAcctSubType"].ToString();
                    hdnOccupation.Value = Request.Form["lstHldrOccupation"].ToString();
                    string sScriptHtml = "<script> \n bServerError = true;\n alert('" + this.lblMsg.Text + "')</script>";
                    this.RegisterClientScriptBlock("script", sScriptHtml);
                }
            }
            catch (Exception ex)
            {
                try
                {
                    oTrans.Rollback();
                }
                catch (Exception et)
                {
                    this.lblMsg.Text = "[Error populating client ]" + et.Message + "[Debug info]";
                }
                this.lblWarnigs.Style["display"] = "none";
                this.lblMsg.Text += "[Error populating client ]" + ex.Message + "[Debug info]";
                string sScriptHtml = "<script> alert('" + this.lblMsg.Text + "')</script>";
                fillForm(this.hdnSelectedItem.Value.Trim());

            }
        }


        private void cmdUserAccount_Click(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;
            //Server.Transfer("CLI_Search.aspx");	
            Response.Redirect("CLI_Search.aspx");

        }

        private void cmdAddNew_Click(object sender, System.EventArgs e)
        {
            //Server.Transfer("CLI_SimpleAcct_MPOA.aspx?DBOP_ID=ADD");		
            Response.Redirect("CLI_SimpleAcct_MPOA.aspx?DBOP_ID=ADD");
        }

        private void cmdSaveDefaultValues_ServerClick(object sender, System.EventArgs e)
        {
            string strDefValXml = System.Web.HttpUtility.UrlDecode(hdnDefaultValuesXml.Value.Trim().ToString());
            string file = Request.PhysicalApplicationPath + "CDSL/Resources/XML/DefaultValues.xml";
            XmlDocument doc = new XmlDocument();
            doc.Load(file);
            XmlNodeList node = doc.GetElementsByTagName("CLI_SimpleAcct_MPOA");
            node[0].InnerXml = strDefValXml;
            WriteXml(doc, file);
            this.RegisterClientScriptBlock("showmsg", "<script>alert('Defaults Set Successfully');</script>");
        }

        public static void WriteXml(XmlDocument doc, string file)
        {
            XmlTextWriter writer = new XmlTextWriter(file, System.Text.Encoding.UTF8);
            writer.Formatting = Formatting.Indented;
            doc.WriteTo(writer);
            writer.Flush();
            writer.Close();
        }

        private void txtNatureOfBusiness_ServerChange(object sender, System.EventArgs e)
        {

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
                xmlDoc.LoadXml(xml1);
                XmlNodeList xmlNodeList;

                string sRptName = "";

                xmlNodeList = xmlDoc.GetElementsByTagName("REPORT");
                sRptName = xmlNodeList[0].Attributes["RPTNAME"].Value.ToString();
                RptStatTrans = new Report(Server.MapPath("../CDSL/Resources/RPT/" + sRptName));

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

                eDPBOS.ConnectionManager oCdslConnMngr = new eDPBOS.ConnectionManager(Application["CDSL_DB_SERVER"].ToString()
                    , Application["CDSL_DATABASE"].ToString());

                oCRMngr.CDSLDataConnection = oCdslConnMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());
                if (!oCRMngr.GenerateCrystalReports(RptStatTrans, sExportType.ToString(), sUserId, sPwd, ref PdfFilePath))
                {
                    lblMsg.Text = oCRMngr.LastError;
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
        private string GetToken(string AadharID, string AadharIdentifier, string DOB = "", string Name = "", string Pincode = "", string Mobile = "", string Gender = "")
        {
            string AadharVaultNo = "";
            string OtherDetails = "";
            if (DOB != "" && DOB != "dd/mm/yyyy")
            {
                IFormatProvider culture = new CultureInfo("en-GB", true);
                DateTime dateVal = DateTime.Parse(DOB, culture);
                OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
            }
            else if (Name != "") { OtherDetails = "NAME:" + Name; }
            else if (Pincode != "") { OtherDetails = "PINCODE:" + Pincode; }
            else if (Mobile != "") { OtherDetails = "MOBILE:" + Mobile; }
            else if (Gender != "") { OtherDetails = "GENDER:" + Gender; }
            TokenizerSOAPServiceCall cs = new TokenizerSOAPServiceCall();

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
            if (isAadharRefForCosmos.Trim().ToString() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtAadharIdFirstHolder.Value.Trim() != "")
                {
                    string encryptPass = eDPBOS.NSDL.TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtAadharIdFirstHolder.Value.Trim(), 1, VendorId, encryptPass);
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
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }

            }
            else
            {
                txtAadharVaultRefFirstHolder.Value = GetToken(txtAadharIdFirstHolder.Value.Trim(), "First Holder", txtHldrDOB.Value.Trim(), "", txtHldrPIN.Value.Trim(), txtHldrPriPhone.Value.Trim(), lstHldrSex.Value.Trim());
            }
            
           
            hdnCurrenttab.Value = "0";

        }
        private void btnGetTokenSecondHolder_ServerClick(object sender, System.EventArgs e)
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

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtAadharIdSecondHolder.Value.Trim() != "")
                {
                    string encryptPass = eDPBOS.NSDL.TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtAadharIdSecondHolder.Value.Trim(), 1, VendorId, encryptPass);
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
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }

            }
            else
            {
                txtAadharVaultRefSecHolder.Value = GetToken(txtAadharIdSecondHolder.Value.Trim(), "Second Holder", "", "", txtSecAddrPin.Value, txtSecMobileNo.Value, "");
            }
            
            
            hdnCurrenttab.Value = "1";

        }
        private void btnGetTokenThirdHolder_ServerClick(object sender, System.EventArgs e)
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

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtAadharIdThirdHolder.Value.Trim() != "")
                {
                    string encryptPass = eDPBOS.NSDL.TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtAadharIdThirdHolder.Value.Trim(), 1, VendorId, encryptPass);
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
                            txtAadharVaultRefThirdHolder.Value = val.Value.ToString();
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
                txtAadharVaultRefThirdHolder.Value = GetToken(txtAadharIdThirdHolder.Value.Trim(), "Third Holder", "", "", txtThrdAddrPin.Value, txtThirdMobileNo.Value, "");
            }
            
           
            hdnCurrenttab.Value = "1";
        }
        private void btnGetTokenFirstNominee_ServerClick(object sender, System.EventArgs e)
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

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtNUID.Value.Trim() != "")
                {
                    string encryptPass = eDPBOS.NSDL.TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtNUID.Value.Trim(), 1, VendorId, encryptPass);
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
                            txtNAadharRefNo.Value = val.Value.ToString();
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
                txtNAadharRefNo.Value = GetToken(txtNUID.Value.Trim(), "First Nominee", "", "", txtNGPIN.Value, txtNGPhone.Value, "");
            }
            
           
            hdnCurrenttab.Value = "2";
            hdnCurrentNom.Value = "1";
            optNomineeTable1.Checked = true;
        }
        private void btnGetTokenSecondNominee_ServerClick(object sender, System.EventArgs e)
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

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtSecNomineeUid.Value.Trim() != "")
                {
                    string encryptPass = eDPBOS.NSDL.TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtSecNomineeUid.Value.Trim(), 1, VendorId, encryptPass);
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
                            txtSecNomineeAadharRefNo.Value = val.Value.ToString();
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
                txtSecNomineeAadharRefNo.Value = GetToken(txtSecNomineeUid.Value.Trim(), "Second Nominee", "", "", txtSecNomineePin.Value, txtSecNomineePhone.Value, "");
            }
            
           
            hdnCurrenttab.Value = "2";
            hdnCurrentNom.Value = "2";
            optNomineeTable2.Checked = true;
        }
        private void btnGetTokenThirdNominee_ServerClick(object sender, System.EventArgs e)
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

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtThirdNomineeUid.Value.Trim() != "")
                {
                    string encryptPass = eDPBOS.NSDL.TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", txtThirdNomineeUid.Value.Trim(), 1, VendorId, encryptPass);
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
                            txtThirdNomineeAadharRefNo.Value = val.Value.ToString();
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
                txtThirdNomineeAadharRefNo.Value = GetToken(txtThirdNomineeUid.Value.Trim(), "Third Nominee", "", "", txtThirdNomineePin.Value, txtThirdNomineePhone.Value, "");
            }
            
           
            hdnCurrenttab.Value = "2";
            hdnCurrentNom.Value = "3";
            optNomineeTable3.Checked = true;
        }

        private void btnGetAadharFirstHolder_ServerClick(object sender, EventArgs e)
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

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtAadharVaultRefFirstHolder.Value.Trim() != "")
                {
                    string encryptPass = eDPBOS.NSDL.TripleDESEncryption.Encrypt1(VendorPassword, false);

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
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }

            }
            else
            {
                txtAadharIdFirstHolder.Value = GetAadhar(txtAadharVaultRefFirstHolder.Value.Trim(), "First Holder Aadhar Ref. No.");
            }
            
            hdnCurrenttab.Value = "0";
        }
        private void btnGetAadharSecondHolder_ServerClick(object sender, EventArgs e)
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

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtAadharVaultRefSecHolder.Value.Trim() != "")
                {
                    string encryptPass = eDPBOS.NSDL.TripleDESEncryption.Encrypt1(VendorPassword, false);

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
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }

            }
            else
            {
                txtAadharIdSecondHolder.Value = GetAadhar(txtAadharVaultRefSecHolder.Value.Trim(), "Second Holder Aadhar Ref. No.");
            }
            
            hdnCurrenttab.Value = "1";
        }
        private void btnGetAadharThirdHolder_ServerClick(object sender, EventArgs e)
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

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtAadharVaultRefThirdHolder.Value.Trim() != "")
                {
                    string encryptPass = eDPBOS.NSDL.TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", txtAadharVaultRefThirdHolder.Value.Trim(), 1, VendorId, encryptPass);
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
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }

            }
            else
            {
                txtAadharIdThirdHolder.Value = GetAadhar(txtAadharVaultRefThirdHolder.Value.Trim(), "Third Holder Aadhar Ref. No.");
            }
            
            hdnCurrenttab.Value = "1";
        }
        private void btnGetAadharFirstNominee_ServerClick(object sender, EventArgs e)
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

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtNAadharRefNo.Value.Trim() != "")
                {
                    string encryptPass = eDPBOS.NSDL.TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", txtNAadharRefNo.Value.Trim(), 1, VendorId, encryptPass);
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
                            txtNUID.Value = val.Value.ToString();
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
                txtNUID.Value = GetAadhar(txtNAadharRefNo.Value.Trim(), "First Nominee Aadhar Ref. No.");
            }
            
            hdnCurrenttab.Value = "2";
            hdnCurrentNom.Value = "1";
            optNomineeTable1.Checked = true;
        }
        private void btnGetAadharSecondNominee_ServerClick(object sender, EventArgs e)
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

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtSecNomineeAadharRefNo.Value.Trim() != "")
                {
                    string encryptPass = eDPBOS.NSDL.TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", txtSecNomineeAadharRefNo.Value.Trim(), 1, VendorId, encryptPass);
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
                            txtSecNomineeUid.Value = val.Value.ToString();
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
                txtSecNomineeUid.Value = GetAadhar(txtSecNomineeAadharRefNo.Value.Trim(), "Second Nominee Aadhar Ref. No.");
            }
            
            hdnCurrenttab.Value = "2";
            hdnCurrentNom.Value = "2";
            optNomineeTable2.Checked = true;
        }
        private void btnGetAadharThirdNominee_ServerClick(object sender, EventArgs e)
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

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && txtThirdNomineeAadharRefNo.Value.Trim() != "")
                {
                    string encryptPass = eDPBOS.NSDL.TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    try
                    {
                        output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", txtThirdNomineeAadharRefNo.Value.Trim(), 1, VendorId, encryptPass);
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
                            txtThirdNomineeUid.Value = val.Value.ToString();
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
                txtThirdNomineeUid.Value = GetAadhar(txtThirdNomineeAadharRefNo.Value.Trim(), "Third Nominee Aadhar Ref. No.");
            }
            
            hdnCurrenttab.Value = "2";
            hdnCurrentNom.Value = "3";
            optNomineeTable3.Checked = true;
        }

    }
}
