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
using System.Xml ;
using CrystalDecisions.Shared;
using CrystalDecisions.ReportSource;
using CrystalDecisions.CrystalReports.Engine;
using eDPBOS.NSDL.Resources.RPT;

namespace eDPBOS.CDSL 
{
	/// <summary>
	/// Summary description for CLI_CMAcct.
	/// </summary>
	public class CLI_CMAcct : System.Web.UI.Page
	{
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
		protected System.Web.UI.HtmlControls.HtmlInputText txtHldrCity;
		protected System.Web.UI.HtmlControls.HtmlInputText txtHldrPIN;
		protected System.Web.UI.HtmlControls.HtmlInputText txtHldrCountry;
        protected System.Web.UI.HtmlControls.HtmlInputText txtState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILCity;
        protected System.Web.UI.HtmlControls.HtmlInputText txtNRILState;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnCountryHlist;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnCityHlist;
        protected System.Web.UI.HtmlControls.HtmlSelect lstHldrPriPhoneInd;
		protected System.Web.UI.HtmlControls.HtmlInputText txtHldrPriPhone;
		protected System.Web.UI.HtmlControls.HtmlInputText txtHldrFAX;
		protected System.Web.UI.HtmlControls.HtmlSelect lstHldrSecPhoneInd;
		protected System.Web.UI.HtmlControls.HtmlInputText txtHldrSecPhone;
		protected System.Web.UI.HtmlControls.HtmlInputText txtHldrEmail;
		protected System.Web.UI.HtmlControls.HtmlSelect lstProduct;
		protected System.Web.UI.HtmlControls.HtmlInputText txtHldrPAN;
		protected System.Web.UI.HtmlControls.HtmlInputText txtHldrITCrclPAN;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optCheque;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCommand;
		protected System.Web.UI.HtmlControls.HtmlInputText hdnGroup;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDivBank;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRelation;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnChrBank;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNRILCity;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFirstHoldCitySeqNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFirstHoldStateIsoCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHldrCity;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNRILCitySeqNo;
      

        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNRILStateIsoCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFirstHolderCountryISOCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNRILocalCountryISOCode;

        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPaymentBank;
		protected System.Web.UI.HtmlControls.HtmlTableRow pnlCDASInfo;
		protected bool bSessionExpired = false ; 
		eDPBOS.ConnectionManager oConnMngr = null;
		eDPBOS.ConnectionManager oCdslConnMngr = null;		
		System.IFormatProvider format;  					 											
		protected System.Data.DataView oDVMarketTypes = null;
		private eDPBOS.UserSession oUserSession=null;
		public System.Data.SqlClient.SqlConnection oConn = null;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchName;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkWaiver;
		protected System.Web.UI.HtmlControls.HtmlInputText txtChequeAmt;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTrdHldrPAN;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTrdHldrSuffx;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSelectedItem;
		public System.Data.SqlClient.SqlConnection oCdslCon = null;
		
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPreviousTimeStamp;
		protected System.Web.UI.HtmlControls.HtmlGenericControl errorDialog;
		protected System.Web.UI.HtmlControls.HtmlTable Tblerror;	
		protected string lastError="";
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchGroup;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAMiddleName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOATitle;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAFirstName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOALastName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAFromDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAToDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAFHName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOARemark;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCAddress;
		protected System.Web.UI.HtmlControls.HtmlInputText txtNRILTitle;
		protected System.Web.UI.HtmlControls.HtmlInputText txtNRILFirstName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtNRILMidName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtNRILLastName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtNRILSuffix;
		protected System.Web.UI.HtmlControls.HtmlInputText txtNRILFHName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFTitle;
		protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFFirstName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFMidName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFLastName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFSuffix;
		protected System.Web.UI.HtmlControls.HtmlInputText txtNRIFFHName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAAddesss1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAAddesss2;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAAddesss3;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOACity;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAPIN;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAState;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOACountry;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAUsrTxt1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAUsrTxt2;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAUsrTxt3;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAITCrWard;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAPANGIR;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAEmail;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAFAX;
		protected System.Web.UI.HtmlControls.HtmlInputText hdnBranch;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBranch;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOASetUpdate;
		protected System.Web.UI.HtmlControls.HtmlForm Form1;
		protected System.Web.UI.WebControls.CheckBoxList ChklstDocumentRecieved;
		protected System.Data.DataView oDVRelations;
		protected System.Web.UI.HtmlControls.HtmlInputText txtHldrCCID;
		protected System.Web.UI.HtmlControls.HtmlSelect lstHldrStockEx;
		protected System.Web.UI.HtmlControls.HtmlInputText txtHldrSEBIRegNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOASuffix;
		protected System.Web.UI.HtmlControls.HtmlSelect lstPOAPriPhInd;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAPriPh;
		protected System.Web.UI.HtmlControls.HtmlSelect lstPOAAltPhInd;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPOAAltPh;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCAddress1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCPhone;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCAddress2;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCAddress3;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCorpState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCFAX;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCPIN;
		protected System.Web.UI.WebControls.DropDownList ddlNRILState;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCCntPerson;		
		protected System.Web.UI.HtmlControls.HtmlInputText txtCE_mail;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdBillScheme;
		protected System.Web.UI.HtmlControls.HtmlImage imgClientSign;
		protected System.Web.UI.HtmlControls.HtmlImage imgPoaSign;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkRegisterOnly;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveCopy;
		protected System.Web.UI.WebControls.Label lblMsg;
		protected System.Web.UI.WebControls.Label lblStatus;
		protected System.Web.UI.WebControls.Button cmdUserAccount;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkPOAOperateAcct;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optPOAGPA;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optPOABPA;
		protected System.Web.UI.WebControls.Button cmdAddNew;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTradingId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSecurityAccessCode;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdCopyDetails;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCBnkBranchName;
		protected System.Web.UI.WebControls.Label lblClient;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBillSchemeName;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkGetChargeBankDetails;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDefaultValuesXml;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveDefaultValues;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdClr;
		protected System.Web.UI.HtmlControls.HtmlInputText txtStatus;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAcOpenDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAcCloseDate;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkDivBankECS;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCopyFinBnkDetails;
		protected System.Web.UI.HtmlControls.HtmlInputText txtDivBankName;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdDivBankSearch;
		protected System.Web.UI.HtmlControls.HtmlInputText txtDivBankCode;
		protected System.Web.UI.HtmlControls.HtmlInputText txtDivBankAccntNo;
		protected System.Web.UI.HtmlControls.HtmlSelect lstDivBankAcctType;
		protected System.Web.UI.HtmlControls.HtmlSelect lstDivBankCurrency;
		protected System.Web.UI.WebControls.Label lblWarnigs;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkWarnings;
		protected System.Web.UI.HtmlControls.HtmlInputText txtHldrCMID;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchCMID;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnProductType;
		protected System.Web.UI.WebControls.Label lblSameAsFnDtl;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCAddress5;
		protected System.Web.UI.HtmlControls.HtmlSelect lstHldrTaxDedStat;
		protected System.Web.UI.HtmlControls.HtmlSelect lstBoCategory;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBoCategory;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSMSFlag;
		protected System.Web.UI.HtmlControls.HtmlInputButton Button1;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdbBoStatus;
		protected System.Data.DataView oDVRequiredDocuments   = null ;
		public string sClient_Mode="";
		protected System.Web.UI.HtmlControls.HtmlSelect lstImageNoClient;
		protected System.Web.UI.HtmlControls.HtmlSelect lstImageSrc;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnImageSrcNo;
		protected System.Web.UI.HtmlControls.HtmlTable tblSignatoriesDtls;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdAddClientSignatory;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefNoSign;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTotalNoOfImages;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnStatusCode;
		protected System.Web.UI.HtmlControls.HtmlTable tblSignatories;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdAddSignatory;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefNo;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefPOAId;
		protected System.Web.UI.HtmlControls.HtmlSelect lstPOANumber;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnMappedPOAId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientId;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdViewreport;
		protected System.Web.UI.HtmlControls.HtmlInputHidden ExportType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden RptXml;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBankAcctNoChkMsg;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientMode;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkIPVPerformed;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optActualIPV;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optWebCamIPV;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdViewIPV;
		protected System.Web.UI.HtmlControls.HtmlSelect lstGroup;
		protected System.Web.UI.HtmlControls.HtmlSelect lstCompression;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSignPDFDigitally;
		protected System.Web.UI.HtmlControls.HtmlSelect lstReportFormat;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkEncPDFWithPWD;
		protected System.Web.UI.WebControls.CheckBoxList ChkSpecialAcct;
		protected System.Web.UI.HtmlControls.HtmlTable tblPMLA;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkStaffAcct;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkHouseAcct;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSuspBackground;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCircTrading;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkAcctClosetoEstablishEntities;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkOthers;
		protected System.Web.UI.HtmlControls.HtmlTextArea txtPMLARemarks;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdKYCCompliance;
		protected System.Web.UI.HtmlControls.HtmlInputText txtIFSC;
		protected System.Web.UI.HtmlControls.HtmlTable tbEmailDetails;
		protected System.Web.UI.HtmlControls.HtmlInputText txtHldrDOB;
		protected System.Web.UI.WebControls.Label lblSigFilePath;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkBoSettFlag;
		protected System.Web.UI.HtmlControls.HtmlSelect lstHldrEducation;
		protected System.Web.UI.HtmlControls.HtmlSelect lstLanguageCode;
		protected System.Web.UI.HtmlControls.HtmlInputText txtFranchiseCode;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdFranchise;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox ChkFirstHldrPanExemption;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox ChkSecHldrPanExemption;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox ChkThirdHldrPanExemption;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkBSDA;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkRGESS;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAadharIdFirstHolder;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkStandingPledge;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkEmailRTA;
		protected System.Web.UI.HtmlControls.HtmlSelect lstAnnualReportFlag;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCustIdFirstHolder;
		protected System.Web.UI.HtmlControls.HtmlInputText Text1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtHldrAddPhone;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCustodianEmailId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtReceiptDate;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGSTINNo;
        protected System.Web.UI.WebControls.DropDownList ddlCorpState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtKYCRefNo1;

        protected System.Web.UI.HtmlControls.HtmlInputText txtISDCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSecPhISDCode;
        protected System.Data.DataView oDVGSTState;

		public string QryStringClientMode="";
        bool MaskedFields = false;
        public const string DP_IBL = "13029500";
        public const string DP_Kotak = "12025100";
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnUccRefUccId;
		protected System.Web.UI.HtmlControls.HtmlInputButton btnaddUCC;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnUccRefNo;
        protected System.Web.UI.HtmlControls.HtmlTable tblUCC;

		private void Page_Unload(object sender, System.EventArgs e)
		{
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); }
			oCdslConnMngr.ReleaseDBConnection(); 
			oConnMngr.ReleaseDBConnection(); 
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End  Page_Unload of" + this.Page.ToString()); }
		}
		private void Page_PreRender(object sender, System.EventArgs e)
		{
			if (bSessionExpired)
			{
				string sClientScript;
				sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
				this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);
			}
		}
		private void Page_Load(object sender, System.EventArgs e)
		{
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); }
			this.hdnBranch.Attributes.Add("onchange","hdnBranch_onChange()");

			# region Default value set 
			string script = "";	
			string sXMLdefaults = "";							
			try 
			{
		
				//*LOAD DEFAULT VALUE XML FOR THE PAGE*/
				System.Xml.XmlDocument XmlDefault = new XmlDocument();	
				string file =  Request.PhysicalApplicationPath + "CDSL/Resources/XML/DefaultValues.xml";
			
				XmlDefault.Load(file);			
				XmlNodeList DefaultList = XmlDefault.GetElementsByTagName("CLI_CMAcct");
				
				for(int i=0;i<DefaultList.Count;i++)
				{
				
					sXMLdefaults = sXMLdefaults + DefaultList[i].OuterXml;			
				}						
				script += "<xml id='XMLDefaultValues'>" ;		
				script += sXMLdefaults ;
				script += "</xml>" ;						
					
			}
			catch (Exception ex)
			{	
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),ex.Message.ToString());
				script += "<xml id='XMLDefaultValues'>" ;						
				script += "<CLI_CMAcct>";
				script += "<CONTROL>";
				script += "<NAME>NONE</NAME>";
				script += "<VALUE>NONE</VALUE>";
				script += "<TYPE>SELECT</TYPE>";
				script += "</CONTROL>";
				script += "</CLI_CMAcct>";				
				script += "</xml>" 		;
			}
			finally
			{
			  this.RegisterClientScriptBlock("xmlDefaultValues", script);		
			}
		# endregion 	

		    format = new System.Globalization.CultureInfo("en-GB",true ); 
			#region connection and user session 
		oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
																				  ,Application["SYS_DATABASE"].ToString() );
		oCdslConnMngr = new eDPBOS.ConnectionManager(Application["CDSL_DB_SERVER"].ToString() 
																					   ,Application["CDSL_DATABASE"].ToString());
		//oConnMngr = new ConnectionManager();			
		oUserSession = (eDPBOS.UserSession)Session["USER_SESSION"];				
		oConnMngr.ClearError(); 
		if(oUserSession == null) 
	{				
		bSessionExpired = true;
		return;
	}
			oConn = oConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
			oCdslCon = oCdslConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
			
			eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
			oUser.DataConnection = this.oConn;
			oUser.Initilize();
			if(!oUser.UpdateUserSession(ref oUserSession))
				Session["USER_SESSION"] = oUserSession;
			///lblMessage.Text = "";
				
			//oConn = oConnMngr.GetDefaultDBConnection();
			//oNsdlCon = oNsdlConnMngr.GetDefaultDBConnection(); 
			
			if(oConn == null)
			{
				///lblMessage.Text = oConnMngr.GetLastError();				
				oConnMngr.ReleaseDBConnection(); 
				return ;
			}
			if(oCdslCon == null)
			{
				///lblMessage.Text = oNsdlConnMngr.GetLastError();				
				oCdslConnMngr.ReleaseDBConnection(); 
				return ;
			}

			# endregion 			
			renderXMLAcctType();
			renderXMLProducts();	
			renderXMLTaxDeductionStatus();
			renderXMLOccupationCode();
			if(Request.QueryString["CLIENT_MODE"]!=null)
			{
				// Get Client Mode.
				QryStringClientMode =Request.QueryString["CLIENT_MODE"];
				this.hdnClientMode.Value =  Request.QueryString["CLIENT_MODE"].ToString().Trim();
				
				sClient_Mode =Request.QueryString["CLIENT_MODE"];
				sClient_Mode =sClient_Mode.Substring(sClient_Mode.LastIndexOf("_")+1,((sClient_Mode.Length-1)-sClient_Mode.LastIndexOf("_")));

				AccountManager acMngr=new AccountManager ();
				acMngr.ConnCdsl =this.oCdslCon;

				string AccountId = Request.QueryString["ACCT_ID"];

				/* chage to Delete Cancle Accounts from Tmp Tables */
				if(sClient_Mode =="EXST")
				{
					CDSLCMAcct oCDSLCM = new CDSLCMAcct();
					oCDSLCM.ConnCdsl = this.oCdslCon;
					oCDSLCM.AcctID = AccountId;
					oCDSLCM.UpdateCancelledAccts();					
				}

				if(acMngr.IsClientInTempTable(AccountId))
					sClient_Mode ="NEW";
				else
					sClient_Mode ="EXST";
			}
			else
				sClient_Mode ="NEW";
			
			cmdViewreport.Disabled=true;
			if(!Page.IsPostBack)
			{
                eDPBOS.CDSL.DPInfo oDPInfo = new CDSL.DPInfo();
                eDPBOS.CDSL.CDSLBOMaster boMstr = new CDSLBOMaster();
                boMstr.ConnCdsl = this.oCdslCon;
                boMstr.Initialize();
                oDPInfo = boMstr.GetDPDetails();
                if (listBind())
				{
					this.txtPOASetUpdate.Value   = oDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy") ;
					this.txtPOAFromDate.Value  = oDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy") ;				
				
					if(Request.QueryString["OP_ID"]!=null)
					{
						if(Request.QueryString["OP_ID"] == "DefVal")
							this.hdnCommand.Value = "DefVal";
						else if(Request.QueryString["CLIENT_MODE"] == "MODIFY_EXST" || Request.QueryString["CLIENT_MODE"] == "MODIFY_NEW" || Request.QueryString["OP_ID"] == "MODIFY" )
							this.hdnCommand.Value = "MODIFY";
						else if(Request.QueryString["CLIENT_MODE"] == "VIEW_EXST" || Request.QueryString["CLIENT_MODE"] == "VIEW_NEW" || Request.QueryString["OP_ID"] == "VIEW")
							this.hdnCommand.Value = "VIEW";						
					}
					else 
					{
						this.hdnCommand.Value = "ADD";
					}
                    string DPId = oDPInfo.CDSLDpId.ToString();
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
                    this.chkWarnings.Style["display"] = "none";
					this.lblWarnigs.Style["display"] = "none";
					this.chkWarnings.Checked = false;

					string sAcctId = Request.QueryString["ACCT_ID"];
					if(sAcctId != null) 
						this.hdnSelectedItem.Value = sAcctId;
					else
						this.hdnSelectedItem.Value = "0";				
					this.cmdSaveDefaultValues.Visible = false;
					this.cmdClr.Visible = false;
					// Get BOStatus.
					string sBoStatus="";
					if(Request.QueryString["STATUS"] != null)
					{
						sBoStatus = Request.QueryString["STATUS"];
					}
					if(sBoStatus == null || sBoStatus.Trim()== "")			
						sBoStatus ="0" ;
					this.hdbBoStatus.Value = sBoStatus;
					// End.

					switch (this.hdnCommand.Value.Trim()) 
					{							
						case "ADD" :			
							Page.RegisterClientScriptBlock("SET_DEFAULT","<script> bLoadDefaults = true </script>");
							this.lblMsg.Text = "[Add new account]";  
							this.cmdAddNew.Style["display"] = "inline";
							this.cmdUserAccount.Style["display"] = "none";
							this.pnlCDASInfo.Style["display"] = "none";
							break;							
						case "MODIFY":					
							Page.RegisterClientScriptBlock("SET_DEFAULT","<script> bLoadDefaults = false </script>");		
							if (fillForm(this.hdnSelectedItem.Value))
								this.lblMsg.Text = "[Modify details for   :" + this.hdnSelectedItem.Value + "]" ;  						
							else 
								this.lblMsg.Text = "[Error loading details :" + this.lastError + "]"; 
							this.cmdAddNew.Style["display"] = "none";
							//this.imgClientSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=CLIENT&amp;IMAGE_NO=1";		
							//this.imgPoaSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=POA&amp;IMAGE_NO=1";	
							this.cmdUserAccount.Style["display"] = "inline";
							if (this.txtStatus.Value.Trim()!="")
								this.pnlCDASInfo.Style["display"] = "inline";						
							else
								this.pnlCDASInfo.Style["display"] = "none";

							if (this.txtStatus.Value.Trim()!="")
								this.pnlCDASInfo.Style["display"] = "inline";						
							else
								this.pnlCDASInfo.Style["display"] = "none";

							this.cmdSaveCopy.Value = "Update"; 
												
							break;

						case "VIEW":	
							Page.RegisterClientScriptBlock("SET_DEFAULT","<script> bLoadDefaults = false </script>");
							if (fillForm(this.hdnSelectedItem.Value))
								this.lblMsg.Text= "[View details for  " + this.hdnSelectedItem.Value + "]" ;  
							else 
								this.lblMsg.Text = "[Error loading details :" + this.lastError + "]"; 
							this.cmdAddNew.Style["display"] = "none";
							this.cmdUserAccount.Style["display"] = "inline";
							if (this.txtStatus.Value.Trim()!="")
								this.pnlCDASInfo.Style["display"] = "inline";						
							else
								this.pnlCDASInfo.Style["display"] = "none";
							LockComponents(); 
							//this.imgClientSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=CLIENT&amp;IMAGE_NO=1";		
							//this.imgPoaSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=POA&amp;IMAGE_NO=1";		
							break;
						case "DefVal":
							Page.RegisterClientScriptBlock("SET_DEFAULT","<script> bLoadDefaults =true </script>");
							this.lblMsg.Text = "[Add new account]";  
							this.cmdAddNew.Style["display"] = "inline";	
							this.cmdUserAccount.Style["display"] = "none";						
							this.cmdSaveCopy.Visible = false;
							this.cmdAddNew.Visible=false;
							this.cmdClr.Visible = true;
							this.cmdSaveDefaultValues.Visible = true;
							break;
						default :
							Page.RegisterClientScriptBlock("SET_DEFAULT","<script> bLoadDefaults = false </script>");
							break ;
					}
				}	
				else
				{
					this.cmdSaveCopy.Style["display"] = "none";
				}
				//for navigate to kyc account opening
				string sOpId=Request.QueryString["OP_ID"];
				string client=Request.QueryString["CLIENT_MODE"];
				if(sOpId==null || sOpId=="")
					sOpId="VIEW";
				if(client==null || client=="")
					client="NEW";
				Session.Add("OP_ID",sOpId);
				Session.Add("STATUS",this.hdbBoStatus.Value);
				Session.Add("CLIENT_MODE",client);
				Session.Add("PAGE","../CDSL/CLI_CMAcct.aspx");
			}
			
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Load of" + this.Page.ToString()); } catch {Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End Page_Load of" + this.Page.ToString());  }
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
		
		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()
		{   
			this.cmdUserAccount.Click += new System.EventHandler(this.cmdUserAccount_Click);
			this.cmdAddNew.Click += new System.EventHandler(this.cmdAddNew_Click);
			this.cmdViewreport.ServerClick += new System.EventHandler(this.cmdViewreport_ServerClick);
			this.cmdSaveDefaultValues.ServerClick += new System.EventHandler(this.cmdSaveDefaultValues_ServerClick);
			this.cmdSaveCopy.ServerClick += new System.EventHandler(this.cmdSaveCopy_ServerClick);
			this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);
			this.PreRender += new System.EventHandler(this.Page_PreRender);

		}
		#endregion	

        public string StateBind(string sClient_Mode, string selectedVal)
        {
            AccountManager oAM = new AccountManager();
            oAM.ConnCdsl = this.oCdslCon;
            oAM.ConnSys = this.oConn;

            string mode = sClient_Mode;
            oDVGSTState = oAM.GetGSTStateMaster(this.hdnSelectedItem.Value.Trim(), sClient_Mode);

            ddlCorpState.DataSource = oDVGSTState;
            ddlCorpState.DataTextField = "STATE_NAME";
            ddlCorpState.DataValueField = "STATE_NAME";
            this.ddlCorpState.DataBind();

            ListItem item = ddlCorpState.Items.FindByValue(selectedVal);
            if (item == null)
            {
                ddlCorpState.Items.Insert(1, selectedVal);
            }

            return selectedVal;
        }
        public string PermStateBind(string sClient_Mode, string selectedVal)
        {
            AccountManager oAM = new AccountManager();
            oAM.ConnCdsl = this.oCdslCon;
            oAM.ConnSys = this.oConn;
            
            string mode = sClient_Mode;
            oDVGSTState = oAM.GetGSTStateMaster(this.hdnSelectedItem.Value.Trim(), sClient_Mode);

            ddlNRILState.DataSource = oDVGSTState;
            ddlNRILState.DataTextField = "STATE_NAME";
            ddlNRILState.DataValueField = "STATE_NAME";
            this.ddlNRILState.DataBind();

            ListItem item = ddlNRILState.Items.FindByValue(selectedVal);
            if (item == null)
            {
                ddlNRILState.Items.Insert(1, selectedVal);
            }

            return selectedVal;
        }

		# region private functions 
		
		private bool LockComponents()
		{
			
			this.chkFaxIndemnity  .Disabled=true ;			
			this.ChklstDocumentRecieved.Enabled =false ;						
			this.chkPOAOperateAcct  .Disabled=true ;
			this.chkRegisterOnly  .Disabled=true ;
			this.chkWaiver  .Disabled=true ;			
			this.cmdBranchSearch  .Style["display"]="none"  ;
			this.cmdChrgsBnkSearch  .Style["display"]="none"  ;		
			//Added By Jigar on 09-June zzzz
			//start
			this.cmdDivBankSearch.Style["display"]="none"  ;	
			this.lstDivBankAcctType.Disabled = true ; 
			this.lstDivBankCurrency.Disabled = true ; 
			//end
			this.cmdRelSearch  .Style["display"]="none"  ;
			this.cmdSaveCopy  .Style["display"]="none"  ;			
			this.cmdSearchGroup  .Style["display"]="none"  ;
			this.lstAccntType  .Disabled = true ; 
			this.lstAcctSubType  .Disabled = true ; 					
			this.lstChrBankAccntType  .Disabled = true ; 
			this.cmdCopyDetails.Style["display"]="none"  ;
			//this.lstHldrOccupation  .Disabled = true ; 
			//this.lstHldrPriPhoneInd  .Disabled = true ; 
			this.lstHldrSecPhoneInd  .Disabled = true ; 
			this.lstPOAAltPhInd  .Disabled = true ; 
			this.lstPOAPriPhInd  .Disabled = true ; 
			this.lstProduct.Disabled = true ; 
			this.lstBoCategory.Disabled = true ; 
			this.lstStmtFreq  .Disabled = true ; 
			this.optBoth  .Disabled = true ;
			this.optCash  .Disabled = true ;
			this.optCheque  .Disabled = true ;
			this.optPOABPA  .Disabled = true ;
			this.optPOAGPA  .Disabled = true ;
			this.chkRegisterOnly.Disabled  = true ;
			this.txtApplicationNumber  .Disabled = true ;
			this.txtBillScheme  .Disabled = true ;
			this.txtTradingId.Disabled = true;
			this.txtBranch  .Disabled = true ;			
			this.txtCAddress1  .Disabled = true ;
			this.txtCAddress2  .Disabled = true ;
			this.txtCAddress3  .Disabled = true ;
			this.ddlNRILState.Enabled = false ;
			this.txtCash  .Disabled = true ;
			this.txtCCntPerson .Disabled = true ;			
			this.txtHldrCCID.Disabled = true ;			
			this.txtHldrCMID.Disabled = true ;	
			this.cmdSearchCMID.Disabled = true;
			this.lstHldrStockEx.Disabled = true ;			
			this.txtHldrSEBIRegNo.Disabled = true ;			
			this.txtCE_mail.Disabled = true ;			
			this.txtCFAX  .Disabled = true ;
			this.txtChequeAmt  .Disabled = true ;
			this.txtChequeNo  .Disabled = true ;
			this.txtChrBankAccntNo  .Disabled = true ;
			this.txtChrBankCode  .Disabled = true ;
			this.txtChrBankMICR  .Disabled = true ;
			this.txtChrBankName  .Disabled = true ;
			this.txtCBnkBranchName.Disabled = true;
			this.txtCPhone  .Disabled = true ;
			this.txtCPIN  .Disabled = true ;
			this.txtDepositAmt  .Disabled = true ;
			this.txtDepositRcpt  .Disabled = true ;
			this.txtFees  .Disabled = true ;
			this.txtGroup  .Disabled = true ;
			this.hdnGroup.Disabled = true ; 
			this.txtHldrAddress1  .Disabled = true ;
			this.txtHldrAddress2  .Disabled = true ;
			this.txtHldrAddress3  .Disabled = true ;
			this.txtHldrCity  .Disabled = true ;
			this.txtHldrCountry  .Disabled = true ;
            //this.txtNRILCity.Disabled = true;
            this.txtHldrEmail  .Disabled = true ;
			this.txtHldrFAX  .Disabled = true ;
			this.txtHldrFthrHsbName  .Disabled = true ;
			this.txtHldrITCrclPAN  .Disabled = true ;
			this.txtHldrLastName  .Disabled = true ;
			this.txtHldrMiddleName  .Disabled = true ;
			this.txtHldrName  .Disabled = true ;
			this.txtHldrPAN  .Disabled = true ;
			this.txtHldrPIN  .Disabled = true ;

			this.txtHldrPriPhone  .Disabled = true ;
			this.txtHldrAddPhone.Disabled = true;
			this.txtHldrSecPhone  .Disabled = true ;
			this.ddlCorpState.Enabled  = false ;
            this.txtKYCRefNo1.Disabled = true;
			this.txtHldrSuffx  .Disabled = true ;
			this.txtHldrTitle  .Disabled = true ;
			this.txtPaymentBankName  .Disabled = true ;
			this.txtPOAAddesss1  .Disabled = true ;
			this.txtPOAAddesss2  .Disabled = true ;
			this.txtPOAAddesss3  .Disabled = true ;
			this.txtPOAAltPh  .Disabled = true ;
			this.txtPOACity  .Disabled = true ;
			this.txtPOACountry  .Disabled = true ;
			this.txtPOAEmail  .Disabled = true ;
			this.txtPOAFAX  .Disabled = true ;
			this.txtPOAFHName  .Disabled = true ;
			this.txtPOAFirstName  .Disabled = true ;
			this.txtPOAFromDate  .Disabled = true ;
			this.txtPOAITCrWard .Disabled  = true ;
			this.txtPOALastName  .Disabled = true ;
			this.txtPOAMiddleName  .Disabled = true ;
			this.txtPOAPANGIR  .Disabled = true ;
			this.txtPOAPIN  .Disabled = true ;
			this.txtPOAPriPh  .Disabled = true ;
			this.txtPOARemark  .Disabled = true ;
			this.txtPOASetUpdate  .Disabled = true ;
			this.txtPOAState  .Disabled = true ;
			this.txtPOASuffix  .Disabled = true ;
			this.txtPOATitle  .Disabled = true ;
			this.txtPOAToDate  .Disabled = true ;
			this.txtPOAUsrTxt1  .Disabled = true ;
			this.txtPOAUsrTxt2  .Disabled = true ;
			this.txtPOAUsrTxt3  .Disabled = true ;
			this.txtRcptNo  .Disabled = true ;
			this.txtRelationId  .Disabled = true ;			
			this.txtSecHldrCW  .Disabled = true ;
			this.txtSecHldrFHName  .Disabled = true ;
			this.txtSecHldrLstName  .Disabled = true ;
			this.txtSecHldrMidName  .Disabled = true ;
			this.txtSecHldrName  .Disabled = true ;
			this.txtSecHldrPAN  .Disabled = true ;
			this.txtSecHldrSuffx  .Disabled = true ;
			this.txtSecHldrTitle  .Disabled = true ;
			this.txtTrdHldrCW  .Disabled = true ;
			this.txtTrdHldrFHName  .Disabled = true ;
			this.txtTrdHldrLstName  .Disabled = true ;
			this.txtTrdHldrMidName  .Disabled = true ;
			this.txtTrdHldrName  .Disabled = true ;
			this.txtTrdHldrPAN  .Disabled = true ;
			this.txtTrdHldrSuffx  .Disabled = true ;
			this.txtTrdHldrTitle  .Disabled = true ;	
			this.txtHldrDOB   .Disabled = true ;
							
			lstGroup.Disabled = true;
			lstCompression.Disabled = true;
			lstReportFormat.Disabled = true;
			chkSignPDFDigitally.Disabled = true;
			chkEncPDFWithPWD.Disabled = true;
			
			// PMLA Details
			this.chkStaffAcct.Disabled=true;
			this.chkHouseAcct.Disabled=true;
			this.chkSuspBackground.Disabled=true;
			this.chkCircTrading.Disabled=true;
			this.chkAcctClosetoEstablishEntities.Disabled=true;
			this.chkOthers.Disabled=true;
			this.txtPMLARemarks.Disabled=true;
			this.txtIFSC.Disabled=true;

			
			this.lstHldrEducation.Disabled=true;
			this.lstLanguageCode.Disabled=true;
			this.chkBoSettFlag.Disabled=true;
			this.txtFranchiseCode.Disabled=true;

			this.chkBSDA.Disabled = true;
			this.chkRGESS.Disabled = true;
			this.chkSMSFlag.Disabled = true;
			this.chkStandingPledge.Disabled = true;
			this.chkEmailRTA.Disabled = true;
			this.lstAnnualReportFlag.Disabled = true;
			this.txtAadharIdFirstHolder.Disabled = true;
			this.txtCustIdFirstHolder.Disabled = true;
			this.txtCustodianEmailId.Disabled=true;
			this.txtReceiptDate.Disabled=true;

			return false;
		}
		private bool fillForm(string AccountId)
		{
			if(AccountId == "" || AccountId == "0") return true;

			try
			{
				CDSLCMAcct oAcct=new CDSLCMAcct(AccountId);							
				oAcct.ConnCdsl=this.oCdslCon;
				oAcct.ConnSys=this.oConn;	
				int iTransactionStatus ;
			
				if(Request.QueryString["CLIENT_MODE"]!=null)
				{
					sClient_Mode = Request.QueryString["CLIENT_MODE"];
					sClient_Mode = sClient_Mode.Substring(sClient_Mode.LastIndexOf("_")+1,((sClient_Mode.Length-1)-sClient_Mode.LastIndexOf("_")));

				}
				else
					sClient_Mode ="NEW";
				
				sClient_Mode = sClient_Mode.Substring(sClient_Mode.LastIndexOf("_")+1,((sClient_Mode.Length-1)-sClient_Mode.LastIndexOf("_")));
			
				AccountManager acMngr=new AccountManager ();
				acMngr.ConnCdsl=this.oCdslCon;

				if(QryStringClientMode.ToUpper() == "VIEW_EXST")
				{
					sClient_Mode ="EXST";
				}
				else
				{				
					if(acMngr.IsClientInTempTable(AccountId))
						sClient_Mode ="NEW";
					else
						sClient_Mode ="EXST";			
				}
				
				if(sClient_Mode =="EXST")
					iTransactionStatus = oAcct.GetTransactionStatus();
				else
					iTransactionStatus = oAcct.GetTransactionStatusNew();
				
				if(AccountManager.STATE_REGISTERED_AT_BO == iTransactionStatus)
				{
					this.chkRegisterOnly.Disabled = false;
				}
				else
				{
					this.chkRegisterOnly.Disabled = true;
				}
				if(sClient_Mode =="EXST")
				{
					if (!oAcct.Initialise())		
					{
						this.lastError= "[Coudn't Initialise component " + oAcct.GetLastError()+ "]"; 											
						return false ;
					}
					else
					{
						if (!oAcct.LoadDetails())
						{
							this.lastError= "[Coudn't load component " + oAcct.GetLastError()+ "]"; 							            				
							return false ;
						}
					}
				}
				if(sClient_Mode =="NEW")
				{
					if(!oAcct.InitialiseNew())
					{
						this.lastError= "[Coudn't Initialise component " + oAcct.GetLastError()+ "]"; 											
						return false ;
					}
					else
					{
						if (!oAcct.LoadDetailsNew())
						{
							this.lastError= "[Coudn't load component " + oAcct.GetLastError()+ "]"; 							            				
							return false ;
						}
					}
				}									
					
				DateTime oTimeStamp = new DateTime ();
				oTimeStamp = oAcct.LastModifiedOn; 			
				this.hdnPreviousTimeStamp.Value=oTimeStamp.ToString();						
				this.txtApplicationNumber.Value=oAcct.ApplicationNumber; 	
				this.chkWaiver.Checked=oAcct.CreditWithoutCnfm;
				if (oAcct.BeneficiaryStatusCode !=-1)
				{
					this.txtStatus.Value = oAcct.GetBeneficiaryStatusDescription();
					this.txtAcOpenDate.Value = oAcct.AcOpenDate.ToString("dd/MM/yyyy");
					this.txtAcCloseDate.Value = oAcct.AcCloseDate==DateTime.MinValue?"dd/mm/yyyy":oAcct.AcCloseDate.ToString("dd/MM/yyyy");
				}

				//this.lst.lstCa;				oAccount.CategoryCode = 
				this.hdnBranch.Value=oAcct.BranchCode;												
				this.lblStatus.Text  = AccountManager.getAcctStatusDescription(oAcct.StatusCode);			

				AccountManager  oAcctMngr = new AccountManager();
				oAcctMngr.ConnCdsl = this.oCdslCon;
				oAcctMngr.ConnSys = this.oConn;
				this.txtBranch.Value = oAcctMngr.getBranchName(oAcct.BranchCode);
				this.hdnGroup.Value = oAcct.Group;
				this.txtGroup.Value = oAcctMngr.getGroupName(oAcct.Group); 					
				this.txtGroup.Disabled  = oAcct.IsGroupHead ;
				this.hdnGroup.Disabled  = oAcct.IsGroupHead ;
				this.cmdSearchGroup.Disabled = oAcct.IsGroupHead ;
				this.txtApplicationNumber.Value= oAcct.ApplicationNumber; 
				lstBoCategory.Value=oAcct.CategoryCode;

				this.chkBSDA.Checked = (oAcct.BSDA == "Y");
				this.chkRGESS.Checked = (oAcct.RGESS == "Y");
				this.lstAnnualReportFlag.Value = oAcct.AnnualReportFlag;
				this.chkStandingPledge.Checked = (oAcct.PledgeSIFlag == "Y");
				this.chkEmailRTA.Checked = (oAcct.EmailRTA == "Y");
				this.txtAadharIdFirstHolder.Value = oAcct.AadharIdFirstHolder;
				this.txtCustIdFirstHolder.Value = oAcct.CustIdFirstHolder;				
				if( oAcct.DATE_OF_RECEIPT != DateTime.MinValue	 )
				{                					
					this.txtReceiptDate.Value=oAcct.DATE_OF_RECEIPT.ToString("dd/MM/yyyy");
				}
				else
				{
					this.txtReceiptDate.Value="dd/mm/yyyy";
				}
				this.txtCustodianEmailId.Value=oAcct.CUSTODIAN_EMAIL;
                this.txtGSTINNo.Value = oAcct.GSTINNo;
                this.txtKYCRefNo1.Value = oAcct.KYCRefNo;

				if (oAcct.BranchCodeLocked)
				{
					this.txtBranch.Disabled = true ; 				
					this.hdnBranch.Disabled = true ; 
					this.cmdBranchSearch.Disabled =true; 
				}
				if(oAcct.AccntTypeCodeLocked)
				{
					this.lstAccntType.Disabled =true;
					this.lstAccntType.Attributes["tabIndex"] = "-1";			
				}				
				if(oAcct.AccntSubTypeCodeLocked)
				{
					this.lstAcctSubType.Disabled=true;  
					this.lstAcctSubType.Attributes["tabIndex"]= "-1"; 
				}				
				if(oAcct.ProductCodeLocked)
				{
					this.lstProduct.Disabled =true;
					this.lstProduct.Attributes["tabIndex"] = "-1";  
				}				
				if(oAcct.CategoryCodeLocked)
				{
					this.lstBoCategory.Disabled =true;
					this.lstBoCategory.Attributes["tabIndex"] = "-1";  
				}

				if(oAcct.GroupLocked)
				{
					this.txtGroup.Disabled=true;
					this.hdnGroup.Disabled = true ; 
					this.txtGroup.Attributes ["tabIndex"]= "-1";  
				}
				if(oAcct.ApplicationNumberLocked){}
				if(oAcct.ApplicationDateLocked){}
				if(oAcct.BillRateCodeLocked)
				{
					this.txtBillScheme.Disabled = true ;				
					this.cmdBillScheme.Disabled =true ; 
				}
				if(oAcct.FaxIndemnityLocked)
				{
					this.chkFaxIndemnity.Disabled=true;  
				}			
				if(oAcct.HolderLocked)
				{
					this.cmdCopyDetails.Disabled=true;  
					this.txtHldrAddress1.Disabled=true;
					this.txtHldrAddress2.Disabled=true ;
					this.txtHldrAddress3.Disabled=true;
					this.txtHldrCity .Disabled=true;
					this.txtHldrCountry.Disabled=true;				
					this.txtHldrEmail.Disabled=true;
					this.txtHldrFAX.Disabled=true;
					this.txtHldrFthrHsbName.Disabled=true ;
					this.txtHldrITCrclPAN.Disabled=true ;
					this.txtHldrLastName.Disabled=true ;
					this.txtHldrMiddleName.Disabled=true ;
					this.txtHldrName.Disabled=true;				
					this.txtHldrPAN.Disabled=true;
					this.txtHldrPIN.Disabled=true;
					this.txtHldrPriPhone.Disabled=true;
					this.txtHldrAddPhone.Disabled = true;
					this.txtHldrSecPhone.Disabled=true;
					this.ddlCorpState.Enabled=false;
                    this.txtKYCRefNo1.Disabled = true;
					this.txtHldrSuffx.Disabled=true;
					this.txtHldrTitle.Disabled=true;
					this.txtTradingId.Disabled = true;  
					this.txtSecurityAccessCode.Disabled = true ;
					//this.lstHldrOccupation.Disabled = true;
					//this.lstHldrOccupation.Disabled=true; 
					this.lstHldrPriPhoneInd.Disabled=true; 
					this.lstHldrSecPhoneInd.Disabled=true; 
					this.txtHldrDOB.Disabled=true;
					// ADRESSES 				
					// CORRESPONDANCE
					this.txtCAddress1.Disabled=true;  
					this.txtCAddress2.Disabled=true; 
					this.txtCAddress3.Disabled=true;
                    this.ddlNRILState.Enabled = false ; 
					this.txtCCntPerson.Disabled=true; 
					this.txtCFAX.Disabled=true; 				
					this.txtCPhone.Disabled=true; 
					this.txtCPIN.Disabled=true; 				
					//LOCAL 						
				
				}				
				if(oAcct.POAHolderLocked )
				{
				
					this.optPOABPA.Disabled =true ;
					this.optPOAGPA.Disabled =true ; 
					this.chkPOAOperateAcct.Disabled =true ;
					this.lstPOAAltPhInd .Disabled =true ;
					this.lstPOAPriPhInd.Disabled =true ; 
					this.txtPOAAddesss1.Disabled =true ; 
					this.txtPOAAddesss2.Disabled =true ; 
					this.txtPOAAddesss3.Disabled =true ; 
					this.txtPOAAltPh.Disabled =true ;
					this.txtPOACity.Disabled =true;
					this.txtPOACountry.Disabled =true ;
					this.txtPOAEmail.Disabled =true ; 
					this.txtPOAFAX.Disabled =true ; 
					this.txtPOAFHName.Disabled =true ; 
					this.txtPOAFirstName.Disabled =true ; 
					this.txtPOAFromDate.Disabled =true ; 
					this.txtPOAITCrWard.Disabled =true ; 
					this.txtPOALastName.Disabled =true ; 
					this.txtPOAMiddleName.Disabled =true ; 
					this.txtPOAPANGIR.Disabled =true ; 				
					this.txtPOAPIN.Disabled =true ; 
					this.txtPOAPriPh.Disabled =true ; 
					this.txtPOARemark.Disabled =true ; 
					this.txtPOASetUpdate.Disabled =true ; 
					this.txtPOAState.Disabled =true ; 
					this.txtPOASuffix.Disabled =true ; 
					this.txtPOATitle.Disabled =true ; 
					this.txtPOAToDate.Disabled =true ; 
					this.txtPOAUsrTxt1.Disabled =true ; 
					this.txtPOAUsrTxt2.Disabled =true ; 
					this.txtPOAUsrTxt3.Disabled =true ;				
				}
				if(oAcct.SecondHolderLocked)
				{
					this.txtSecHldrCW.Disabled = true ;
					this.txtSecHldrFHName.Disabled = true ;
					this.txtSecHldrLstName.Disabled = true ;
					this.txtSecHldrMidName.Disabled = true ;
					this.txtSecHldrName.Disabled = true ; 
					this.txtSecHldrSuffx.Disabled = true ;
					this.txtSecHldrTitle.Disabled = true ;
					this.txtSecHldrPAN.Disabled = true ;
				}				
				if(oAcct.ThirdHolderLocked)
				{
					this.txtTrdHldrCW.Disabled = true ;
					this.txtTrdHldrFHName.Disabled = true ;
					this.txtTrdHldrLstName.Disabled = true ;
					this.txtTrdHldrMidName.Disabled = true ;
					this.txtTrdHldrName.Disabled = true ; 
					this.txtTrdHldrSuffx.Disabled = true ;
					this.txtTrdHldrTitle.Disabled = true ;
					this.txtTrdHldrPAN.Disabled = true ;		
			
				}				
				if(oAcct.CreditWithoutCnfmLocked)
				{
					this.chkWaiver.Disabled =true;		
				}
				if(oAcct.StatementFrequncyLocked)
				{
					this.lstStmtFreq.Disabled =true;
				}
				if(oAcct.AccntStmtRequirementLocked)
				{
					this.lstStmtFreq.Disabled=true;  
				}
				// Added By Jigar on 09-June zzzzzzz
				//Start
				if(oAcct.DividentBankLocked)
				{
					this.txtDivBankAccntNo.Disabled =true ;
					this.txtDivBankCode.Disabled =true ;
					this.txtDivBankName.Disabled =true ;
					this.chkDivBankECS.Disabled =true ;
					this.lstDivBankAcctType.Disabled =true ; 
					this.lstDivBankCurrency.Disabled =true ;
					this.cmdDivBankSearch.Disabled =true; 

					
					/*this.txtBankAcctNo.Disabled =true ;  
					this.txtBankCode.Disabled =true ;  
					this.txtBankName.Disabled =true ;  
					this.lstBankAcctType.Disabled =true ;  
					this.lstBankCurrency.Disabled =true ; 
					this.cmdBankSearch.Disabled=true ;  */
					

				}				
				//End
				if(Request.QueryString["CLIENT_MODE"] == "MODIFY_EXST")
				{	
					this.lstAcctSubType.Disabled=true;  
					this.lstAcctSubType.Attributes["tabIndex"]= "-1"; 
					this.lstAccntType.Disabled =true;
					this.lstAccntType.Attributes["tabIndex"] = "-1";
					this.lstProduct.Disabled =true;
					this.lstProduct.Attributes["tabIndex"] = "-1";  
					// Changes done to allow modification for client name incase of Modify Mode.
					/*this.txtHldrLastName.Disabled=false ;
					this.txtHldrMiddleName.Disabled=false ;
					this.txtHldrName.Disabled=false;						
					this.txtHldrSuffx.Disabled=false;
					this.txtHldrTitle.Disabled=false;*/

					this.txtSecHldrLstName.Disabled = true ;
					this.txtSecHldrMidName.Disabled = true ;
					this.txtSecHldrName.Disabled = true ; 
					this.txtSecHldrSuffx.Disabled = true ;
					this.txtSecHldrTitle.Disabled = true ;
					this.txtTrdHldrLstName.Disabled = true ;
					this.txtTrdHldrMidName.Disabled = true ;
					this.txtTrdHldrName.Disabled = true ; 
					this.txtTrdHldrSuffx.Disabled = true ;
					this.txtTrdHldrTitle.Disabled = true ;	
					//this.txtDivBankAccntNo.Disabled =true ;
					//this.txtDivBankCode.Disabled =true ;
					this.txtDivBankName.Disabled =true ;					
					//this.lstDivBankAcctType.Disabled =true ; 
					//this.lstDivBankCurrency.Disabled =true ;
					//this.cmdDivBankSearch.Disabled =true; 	
					this.txtHldrCCID.Disabled = true;
					this.txtHldrCMID.Disabled = true;
					this.cmdSearchCMID.Disabled = true;
					this.lstHldrStockEx.Disabled = true;

				}
				if(oAcct.ChargesBankLocked)
				{
					this.txtChrBankAccntNo.Disabled = true ;
					this.txtChrBankCode .Disabled = true ;
					this.txtChrBankMICR.Disabled =true ;
					this.txtChrBankName.Disabled = true ;
					this.txtCBnkBranchName.Disabled = true ; 
					this.lstChrBankAccntType.Disabled =true; 
					this.cmdChrgsBnkSearch .Disabled =true;

				}
				if(oAcct.OccupationLocked )
				{
				 
				}			
				if(oAcct.DocumentRecievedLocked)
				{
					this.ChklstDocumentRecieved.Enabled = false;
				}
			
				if(oAcct.PaymentDetailsLocked)
				{
					this.txtRcptNo.Disabled =true ;
					this.txtDepositAmt.Disabled =true;
					this.txtDepositRcpt.Disabled =true ;
					this.txtFees.Disabled = true ;
					this.txtCash.Disabled = true ;
					this.txtPaymentBankName.Disabled = true ;
					this.txtChequeAmt.Disabled = true ;
					this.txtChequeNo.Disabled = true ;
					this.optBoth.Disabled = true ; 
					this.optCash.Disabled = true ; 
					this.optCheque.Disabled = true ; 
				
				}

				this.txtApplicationNumber.Value=oAcct.ApplicationNumber; 	
				this.chkWaiver.Checked=oAcct.CreditWithoutCnfm;
				//this.lst.lstCa;				oAccount.CategoryCode = 
				this.hdnBranch.Value=oAcct.BranchCode;										
				foreach (ListItem document in ChklstDocumentRecieved.Items)
				{
					if ((System.Int32.Parse(document.Value)& oAcct.DocumentRecieved)!=0 )
					{
						document.Selected = true ;
					}				
				}					
				//oAccount.AcctID  
				//oAccount.ApplicationDate  	
				string selectedItems = "";						
				selectedItems = "<script> "+"\n"+"var accntType ;" + "\n"
					+ "accntType = '" + Convert.ToString(oAcct.AccntTypeCode).Trim() + "' ;" + "\n"
					+" var accntSubType ; " + "\n"
					+ "accntSubType ='"+ Convert.ToString(oAcct.AccntSubTypeCode).Trim()+ "' ;" + "\n"
					+" var product ; " + "\n"
					+ "product ='"+ Convert.ToString(oAcct.ProductCode).Trim()+ "' ;" + "\n"
					+ "var occupationCode ='"+ Convert.ToString(oAcct.Holder.Occupation).Trim()+ "' ;" + "\n"
					+ "var TdsCode ='"+ Convert.ToString(oAcct.Holder.TDS).Trim()+ "' ;" + "\n"
					+ "</script>" ;

				this.RegisterClientScriptBlock("selectedItems", selectedItems);																		
				this.txtPaymentBankName.Value=oAcct.oPaymentDetails.BankName;   			
				this.hdnPaymentBank.Value=oAcct.oPaymentDetails.BankCode; 
   
//				this.txtCash.Value= (oAcct.oPaymentDetails.CashAmount==-1)?"":oAcct.oPaymentDetails.CashAmount.ToString() ; 
//				this.txtChequeAmt.Value= (oAcct.oPaymentDetails.ChequeAmount==-1)?"":oAcct.oPaymentDetails.ChequeAmount.ToString();  
//				this.txtDepositAmt.Value=(oAcct.oPaymentDetails.DepositAmount==-1)?"":oAcct.oPaymentDetails.DepositAmount.ToString() ;  
//				this.txtFees.Value= (oAcct.oPaymentDetails.MemberShipFees==-1)?"":oAcct.oPaymentDetails.MemberShipFees.ToString() ; 						
//				
				if(oAcct.oPaymentDetails.CashAmount.ToString() !="0")
					this.txtCash.Value= (oAcct.oPaymentDetails.CashAmount==-1)?"":oAcct.oPaymentDetails.CashAmount.ToString() ; 
				else
					this.txtCash.Value="";
				if(oAcct.oPaymentDetails.ChequeAmount.ToString() !="0")
					this.txtChequeAmt.Value= (oAcct.oPaymentDetails.ChequeAmount==-1)?"":oAcct.oPaymentDetails.ChequeAmount.ToString();  
				else
					this.txtChequeAmt.Value= "";
				if(oAcct.oPaymentDetails.DepositAmount.ToString() !="0")
					this.txtDepositAmt.Value=(oAcct.oPaymentDetails.DepositAmount==-1)?"":oAcct.oPaymentDetails.DepositAmount.ToString() ;  
				else
					this.txtDepositAmt.Value="";
				if(oAcct.oPaymentDetails.MemberShipFees.ToString() !="0")
					this.txtFees.Value= (oAcct.oPaymentDetails.MemberShipFees==-1)?"":oAcct.oPaymentDetails.MemberShipFees.ToString() ; 						
				else
					this.txtFees.Value= "";

				this.txtChequeNo.Value=oAcct.oPaymentDetails.ChequeNo;			
				this.txtDepositRcpt.Value=oAcct.oPaymentDetails.DepositRcptNo;
				this.txtRcptNo.Value=oAcct.oPaymentDetails.ReciptNumber;			
				switch(oAcct.oPaymentDetails.PaymentMode )
				{
					case "B":
						this.optBoth.Checked =true ; 
						this.optCash.Checked =false ; 
						this.optCheque.Checked=false;  
						break;
					case "C":
						this.optCash.Checked =true ; 
						this.optBoth.Checked =false ; 					
						this.optCheque.Checked=false; 
						txtChequeAmt.Disabled = true;
						txtChequeNo.Disabled = true;
						txtPaymentBankName.Disabled = true;
						break;
					case "Q":
						this.optCheque.Checked=true; 
						this.optBoth.Checked =false ; 
						this.optCash.Checked =false ;
						txtCash.Disabled = true;
						break;			
				}
				if( oAcct.Holder.SMS_FLAG =="Y")
				{
					chkSMSFlag.Checked = true;
				}
				else
				{
					chkSMSFlag.Checked = false;
				}

				this.txtHldrTitle.Value=oAcct.Holder.Title;  			
				this.txtHldrName.Value=oAcct.Holder.FirstName;
				this.txtHldrMiddleName.Value=oAcct.Holder.MiddleName;			
				this.txtHldrLastName.Value=oAcct.Holder.LastName;   
				this.txtHldrSuffx.Value=oAcct.Holder.Suffix;   			
				this.txtHldrFthrHsbName.Value=oAcct.Holder.FthrHsbndName;
				this.txtHldrPAN.Value=oAcct.Holder.PAN; 
				this.txtHldrSEBIRegNo.Value  =oAcct.Holder.SEBIRegistration;						
				this.txtHldrCCID.Value = (oAcct.Holder.CCCH == -1 )?"":oAcct.Holder.CCCH.ToString();			
				this.txtHldrCMID.Value= oAcct.Holder.CMID ;		
				this.txtSecurityAccessCode.Value = (oAcct.Holder.SecurityAccessCode== -1 )?"":oAcct.Holder.SecurityAccessCode.ToString();   
				this.txtTradingId.Value = oAcct.Holder.TradingID ;  
				this.lstHldrStockEx.SelectedIndex=
					this.lstHldrStockEx.Items.IndexOf(this.lstHldrStockEx.Items.FindByValue(oAcct.Holder.StockExchange.ToString()));
				this.txtHldrITCrclPAN.Value=oAcct.Holder.ITCircleWardDistrict; 			
				this.txtHldrDOB.Value=(oAcct.Holder.DOB==DateTime.MinValue)?"dd/mm/yyyy":oAcct.Holder.DOB.ToString("dd/MM/yyyy");			 			
				
				this.lstHldrPriPhoneInd.SelectedIndex=
					this.lstHldrPriPhoneInd.Items.IndexOf(this.lstHldrPriPhoneInd.Items.FindByValue(oAcct.Holder.Address.PhoneInd));
				this.lstHldrSecPhoneInd.SelectedIndex= 
					this.lstHldrSecPhoneInd.Items.IndexOf(this.lstHldrSecPhoneInd.Items.FindByValue(oAcct.Holder.Address.AltPhoneInd));				
					
				
				this.lstChrBankAccntType.SelectedIndex=
					this.lstChrBankAccntType.Items.IndexOf(this.lstChrBankAccntType.Items.FindByValue(oAcct.Holder.ChargeBankAccnt.AccountType));
			//	this.lstHldrOccupation.SelectedIndex=
			//		this.lstHldrOccupation.Items.IndexOf(this.lstHldrOccupation.Items.FindByValue(oAcct.Holder.Occupation)) ;
				this.txtHldrAddress1.Value=oAcct.Holder.Address.Address1;
				this.txtHldrAddress2.Value=oAcct.Holder.Address.Address2;
				this.txtHldrAddress3.Value=oAcct.Holder.Address.Address3;
				this.txtHldrCity.Value=oAcct.Holder.Address.City;
                //Added by kiran
                this.hdnFirstHoldCitySeqNo.Value = oAcct.Holder.Address.CitySeqNo;
                this.hdnFirstHoldStateIsoCode.Value = oAcct.Holder.Address.StateISOCode;
                //end
                this.txtISDCode.Value = oAcct.Holder.Address.PriMobileISD;
                this.txtSecPhISDCode.Value = oAcct.Holder.Address.SecPhoneISD;
                this.hdnFirstHolderCountryISOCode.Value = oAcct.Holder.Address.CountryCodeISO;

                if (oAcct.Holder.Address.Country.ToUpper() == "INDIA")
                {
                    if (StateBind(sClient_Mode, oAcct.Holder.Address.State) != "" || StateBind(sClient_Mode, oAcct.Holder.Address.State) != null)
                    {
                        this.ddlCorpState.SelectedValue = StateBind(sClient_Mode, oAcct.Holder.Address.State);
                    }
                }
                else
                {
                    this.txtCorpState.Value = oAcct.Holder.Address.State;
                }
                
				this.txtHldrCountry.Value=oAcct.Holder.Address.Country;			
				this.txtHldrPriPhone.Value=oAcct.Holder.Address.Phone;
				this.txtHldrAddPhone.Value = oAcct.Holder.Address.AddPhone;
				this.txtHldrSecPhone.Value=oAcct.Holder.Address.AltPhone;
				this.txtHldrEmail.Value=oAcct.Holder.Address.email;
				this.txtHldrFAX.Value=oAcct.Holder.Address.Fax;   
				this.txtHldrPIN.Value=oAcct.Holder.Address.PIN;				
				this.txtSecHldrTitle.Value=oAcct.SecondHolder.Title;
				this.txtSecHldrName.Value=oAcct.SecondHolder.FirstName;
				this.txtSecHldrMidName.Value=oAcct.SecondHolder.MiddleName;
				this.txtSecHldrLstName.Value=oAcct.SecondHolder.LastName;
				this.txtSecHldrSuffx.Value=oAcct.SecondHolder.Suffix;
				this.txtSecHldrFHName.Value=oAcct.SecondHolder.FthrHsbndName;
				this.txtSecHldrPAN.Value=oAcct.SecondHolder.PAN;
				this.txtSecHldrCW.Value=oAcct.SecondHolder.ITCircleWardDistrict;   

				this.txtTrdHldrTitle.Value=oAcct.ThirdHolder.Title;
				this.txtTrdHldrName.Value=oAcct.ThirdHolder.FirstName;
				this.txtTrdHldrMidName.Value=oAcct.ThirdHolder.MiddleName;
				this.txtTrdHldrLstName.Value=oAcct.ThirdHolder.LastName;
				this.txtTrdHldrSuffx.Value=oAcct.ThirdHolder.Suffix;
				this.txtTrdHldrFHName.Value=oAcct.ThirdHolder.FthrHsbndName;
				this.txtTrdHldrPAN.Value=oAcct.ThirdHolder.PAN;			
				this.txtTrdHldrCW.Value=oAcct.ThirdHolder.ITCircleWardDistrict; 
               

				//Added by jigar on 09-June zzzzzzzzzzz
				//Start
				/// div Bank				
				if(oAcct.Holder.DividentBankAccnt.BankCode!=null)
					this.txtDivBankCode.Value=oAcct.Holder.DividentBankAccnt.BankCode.ToString().Trim();  			
				this.txtDivBankAccntNo.Value=oAcct.Holder.DividentBankAccnt.AccountNumber;			
				if(oAcct.Holder.DividentBankAccnt.AccountType!=null)						
					this.lstDivBankAcctType.SelectedIndex=
						this.lstDivBankAcctType.Items.IndexOf(this.lstDivBankAcctType.Items.FindByValue(oAcct.Holder.DividentBankAccnt.AccountType));			
				if(oAcct.Holder.DividentBankAccnt.Currency!=null)
					this.lstDivBankCurrency.SelectedIndex=
						this.lstDivBankCurrency.Items.IndexOf(this.lstDivBankCurrency.Items.FindByValue(oAcct.Holder.DividentBankAccnt.Currency));
				this.chkDivBankECS.Checked=oAcct.Holder.DividentBankAccnt.ECS;

				this.txtDivBankName.Value=oAcctMngr.getBankName(oAcct.Holder.DividentBankAccnt.BankCode, oAcct.IFSC); 

				if (oAcct.StatusCode ==  AccountManager.STATE_CAPTURED_AT_BO || oAcct.StatusCode == AccountManager.STATE_REGISTERED_AT_BO || oAcct.StatusCode == AccountManager.CAPTURED_AT_DPM)
				{
					this.chkDivBankECS.Disabled = false;
					this.chkCopyFinBnkDetails.Disabled = false;
				}
				else
				{
					this.chkDivBankECS.Disabled = true;
					this.chkCopyFinBnkDetails.Disabled = true;
				}
				//End 09-june 

				//other details 
				this.txtBillScheme.Value  = oAcct.BillRateCode;
				this.txtTradingId.Value = oAcct.Holder.TradingID;
				if (oAcct.BillRateCode.ToString().Trim()!="")
				{
					this.txtBillSchemeName.Value = oAcctMngr.getBillSchemeName(oAcct.BillRateCode);			
				}

				this.chkFaxIndemnity.Checked = oAcct.FaxIndemnity;
				// IPV Details
				if(oAcct.IPVPerformed == "Y")
				{
					chkIPVPerformed.Checked = true;
					if(oAcct.IPVType == "A")
						optActualIPV.Checked = true;
					else if(oAcct.IPVType == "W")
						optWebCamIPV.Checked = true;
				}
				else
				{
					chkIPVPerformed.Checked = false;
				}
				
				// Email Group details
				if(oAcct.GroupName != null)
					this.lstGroup.Value  =  oAcct.GroupName.Trim();		
				else
					this.lstGroup.Value  =  "---Select Group---";		
								
				if(oAcct.CompressedMail == "Y")
					lstCompression.Value = "Y";
				else
					lstCompression.Value = "N";
				if(oAcct.ReportFormat == "P")
					lstReportFormat.Value = "P";	
				else if(oAcct.ReportFormat == "H")
					lstReportFormat.Value = "H";
				else if(oAcct.ReportFormat == "T")
					lstReportFormat.Value = "T";
				else
					lstReportFormat.Value = "0";
					
				if(oAcct.SignedPDF == "Y")
					chkSignPDFDigitally.Checked = true;
				else
					chkSignPDFDigitally.Checked = false;
			
				if(oAcct.EncryptedPDF == "Y")
					chkEncPDFWithPWD.Checked = true;
				else
					chkEncPDFWithPWD.Checked = false;
				// PMLA Details
				if(oAcct.PMLAStaffAccount  == "Y")
					chkStaffAcct.Checked = true;
				else
					chkStaffAcct.Checked = false;
			
				if(oAcct.PMLAHouseAccount  == "Y")
					chkHouseAcct.Checked = true;
				else
					chkHouseAcct.Checked = false;
			
				if(oAcct.PMLAAcctWithSuspBackground  == "Y")
					chkSuspBackground.Checked = true;
				else
					chkSuspBackground.Checked = false;

				if(oAcct.PMLACircularTradingAccts  == "Y")
					chkCircTrading.Checked = true;
				else
					chkCircTrading.Checked = false;

				if(oAcct.PMLAEstabishedBussEntitiesAccts  == "Y")
					chkAcctClosetoEstablishEntities.Checked = true;
				else
					chkAcctClosetoEstablishEntities.Checked = false;

				if(oAcct.PMLAOtherAccts  == "Y")
					chkOthers.Checked = true;
				else
					chkOthers.Checked = false;
			
				this.txtPMLARemarks.Value=oAcct.PMLARemarks;

				this.txtIFSC.Value=oAcct.IFSC;

				this.txtFranchiseCode.Value=oAcct.FranchiseCode;
				if(oAcct.BoSettlementFlag  == "Y")
					chkBoSettFlag.Checked = true;
				else
					chkBoSettFlag.Checked = false;

				if(oAcct.LanguageCode.ToString() != null)
					this.lstLanguageCode.Value  =  oAcct.LanguageCode.ToString() ;		
				else
					this.lstLanguageCode.Value  =  "-- Select --";	


				if(oAcct.EducationCode.ToString() != null)
					this.lstHldrEducation.Value  =  oAcct.EducationCode.ToString() ;		
			

				// chrg Bank
				this.txtChrBankAccntNo.Value=oAcct.Holder.ChargeBankAccnt.AccountNumber;
				this.txtChrBankCode.Value=oAcct.Holder.ChargeBankAccnt.BranchCode;			
				this.txtChrBankMICR.Value=oAcct.Holder.ChargeBankAccnt.MICR.ToString().Trim();			
				this.lstStmtFreq.SelectedIndex= 
					this.lstStmtFreq.Items.IndexOf(this.lstStmtFreq.Items.FindByValue(oAcct.StatementFrequncy));						
				this.txtChrBankName.Value=oAcct.Holder.ChargeBankAccnt.BankName.ToString().Trim(); 
				this.txtCBnkBranchName.Value = oAcct.Holder.ChargeBankAccnt.BranchName.ToString().Trim() ;  

				// correspondance details 
				this.txtCCntPerson.Value = oAcct.Holder.CrrpAddress.ContactPerson.ToString().Trim();
				this.txtCAddress1.Value = oAcct.Holder.CrrpAddress.Address1.ToString().Trim();
				this.txtCAddress2.Value = oAcct.Holder.CrrpAddress.Address2.ToString().Trim();
				this.txtCAddress3.Value = oAcct.Holder.CrrpAddress.Address3.ToString().Trim();

                //added by kiran
                this.hdnNRILCitySeqNo.Value = oAcct.Holder.CrrpAddress.CitySeqNo.ToString().Trim();
                this.hdnNRILStateIsoCode.Value = oAcct.Holder.CrrpAddress.StateISOCode.ToString().Trim();

                //end


                this.ddlNRILState.SelectedValue = PermStateBind(sClient_Mode,oAcct.Holder.CrrpAddress.Address4.ToString().Trim());


                //if (oAcct.Holder.LocalAddress.Country.ToUpper() == "INDIA")
                //{
                //    if (PermStateBind(sClient_Mode, oAcct.Holder.LocalAddress.State) != "" || PermStateBind(sClient_Mode, oAcct.Holder.LocalAddress.State) != null)
                //    {
                //        this.ddlNRILState.SelectedValue = PermStateBind(sClient_Mode, oAcct.Holder.LocalAddress.State);
                //    }
                //}
                //else
                //{
                //    this.txtNRILState.Value = oAcct.Holder.LocalAddress.State;
                //}

                this.txtCAddress5.Value = oAcct.Holder.CrrpAddress.Country.ToString().Trim();
                this.hdnNRILocalCountryISOCode.Value = oAcct.Holder.CrrpAddress.CountryCodeISO.ToString().Trim();
                this.txtCPIN.Value  = oAcct.Holder.CrrpAddress.PIN;
				this.txtCPhone.Value = oAcct.Holder.CrrpAddress.Phone;
				this.txtCFAX.Value  = oAcct.Holder.CrrpAddress.Fax;
				this.txtCE_mail.Value = oAcct.Holder.CrrpAddress.email;
			
				// POA 			
				this.chkPOAOperateAcct.Checked = oAcct.POAholder.AccntOperator ;
				this.optPOABPA.Checked=(oAcct.POAholder.GpaBpa=="B")?true:false;
				this.optPOAGPA.Checked=(oAcct.POAholder.GpaBpa=="G")?true:false;
				this.txtPOAFromDate.Value= (oAcct.POAholder.EffectiveFrom==DateTime.MinValue)?"dd/mm/yyyy":oAcct.POAholder.EffectiveFrom.ToString("dd/MM/yyyy") ;				
				this.txtPOAToDate.Value=(oAcct.POAholder.EffectiveTo==DateTime.MinValue)?"dd/mm/yyyy":oAcct.POAholder.EffectiveTo.ToString("dd/MM/yyyy") ;				
				this.txtPOATitle.Value=oAcct.POAholder.Title ;
				this.txtPOAFirstName.Value= oAcct.POAholder.FirstName;
				this.txtPOAMiddleName.Value =oAcct.POAholder.MiddleName;
				this.txtPOALastName.Value =oAcct.POAholder.LastName;
				this.txtPOAFHName.Value =oAcct.POAholder.FthrHsbndName;  
				this.txtPOASuffix.Value =oAcct.POAholder.Suffix;
				this.txtPOAPANGIR.Value =oAcct.POAholder.PAN;
				this.txtPOAITCrWard.Value = oAcct.POAholder.ITCircleWardDistrict; 
				this.txtPOARemark.Value =oAcct.POAholder.Remark; 
				this.txtPOAAddesss1.Value =oAcct.POAholder.Address.Address1;
				this.txtPOAAddesss2.Value= oAcct.POAholder.Address.Address2 ;
				this.txtPOAAddesss3.Value =oAcct.POAholder.Address.Address3;
				this.txtPOACity.Value =oAcct.POAholder.Address.City ;
				this.txtPOAState.Value= oAcct.POAholder.Address.State;
				this.txtPOAPIN.Value= oAcct.POAholder.Address.PIN;
				this.txtPOACountry.Value =oAcct.POAholder.Address.Country; 
				this.txtPOAFAX.Value =oAcct.POAholder.Address.Fax;
			
				this.txtPOAEmail.Value =oAcct.POAholder.Address.email;

				if (this.txtPOAUsrTxt1.Value!="0")
					this.txtPOAUsrTxt1.Value= oAcct.POAholder.Address.usertext1;

				if (this.txtPOAUsrTxt2.Value!="0")
					this.txtPOAUsrTxt2.Value = oAcct.POAholder.Address.usertext2;

				if (oAcct.POAholder.Address.usertext3!=-1)
					this.txtPOAUsrTxt3.Value =oAcct.POAholder.Address.usertext3.ToString();							
				else 
					this.txtPOAUsrTxt3.Value="";

				this.txtPOASetUpdate.Value =(oAcct.POAholder.SetupDate==DateTime.MinValue)?"dd/mm/yyyy":oAcct.POAholder.SetupDate.ToString("dd/MM/yyyy");
				this.txtPOAPriPh.Value= oAcct.POAholder.Address.Phone ; 
				this.txtPOAAltPh.Value = oAcct.POAholder.Address.AltPhone ;
				this.lstPOAAltPhInd.SelectedIndex =
					lstPOAAltPhInd.Items.IndexOf(lstPOAAltPhInd.Items.FindByValue(oAcct.POAholder.Address.AltPhoneInd )) ; 
				this.lstPOAPriPhInd .SelectedIndex =
					lstPOAPriPhInd.Items.IndexOf(lstPOAPriPhInd.Items.FindByValue(oAcct.POAholder.Address.PhoneInd)) ; 
				//	chk register only

				if (Request.Form["txtPoaId"]!=null )
				{
					if(oAcct.Signatories.Count==0)
					{
						oAcct.Signatories = ((ArrayList) Session["SigDetails"]);
					}
				}
				if (Request.Form["txtReference"]!=null )
				{
					if(oAcct.ClientSignatories.Count==0)
					{
						oAcct.ClientSignatories = ((ArrayList) Session["ClientSigDetails"]);
					}
				}
				// Code to Show POA Holder signatory details.
				// Start.
				if(oAcct.Signatories != null)
				{
					int iPOACount = 0;
					foreach (POAHolderDetails  oPOAHolders in oAcct.Signatories)
					{
						iPOACount = iPOACount + 1;
						// Create Table Cells.
						System.Web.UI.HtmlControls.HtmlTableCell newCell0 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell1 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell2 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell3 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell4 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell5 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell6 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();				
			
						System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();	
		   			
						string sEffectiveFrom = "dd/mm/yyyy";
						string sEffectiveTo = "dd/mm/yyyy";

						if(oPOAHolders.EffectiveFrom != DateTime.MinValue)  
							sEffectiveFrom = oPOAHolders.EffectiveFrom.ToString("dd/MM/yyyy");

						if(oPOAHolders.EffectiveTo != DateTime.MinValue)  
							sEffectiveTo = oPOAHolders.EffectiveTo.ToString("dd/MM/yyyy");
					
						if(hdnCommand.Value !="MODIFY"|| oAcct.StatusCode == 1008
							|| oAcct.StatusCode ==1002 || oAcct.StatusCode ==1004 || oAcct.StatusCode ==1009)
						{
							if(oPOAHolders.HolderIndicator =="1")
								newCell0.InnerHtml = "<select disabled ='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";
							else if(oPOAHolders.HolderIndicator =="2")
								newCell0.InnerHtml = "<select disabled ='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";
							else if(oPOAHolders.HolderIndicator =="3")
								newCell0.InnerHtml = "<select disabled ='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'selected>3rd Holder</option></select>";
							newRow.Cells.Add(newCell0);

							if(oPOAHolders.GpaBpa =="G")
								newCell1.InnerHtml = "<select disabled ='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' selected>General POA</option><option value='B' >Bank POA</option></select>";		
							else if(oPOAHolders.GpaBpa =="B")
								newCell1.InnerHtml = "<select disabled ='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' >General POA</option><option value='B'selected>Bank POA</option></select>";		

							newRow.Cells.Add(newCell1);	
	
							this.tblSignatories.Rows.Add( newRow );
							string rowId  = newRow.UniqueID ;
							newRow.ID = rowId ;

							newCell2.InnerHtml = "<INPUT disabled ='true' MaxLength='16' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtPoaId" + iPOACount.ToString() + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '"+ oPOAHolders.POAId +"'>&nbsp;<INPUT disabled ='true' onclick='cmdPOAHelpList_OnClick(" + iPOACount.ToString() + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";		
							newRow.Cells.Add(newCell2);		
							newCell3.InnerHtml = "<INPUT disabled ='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveFrom + "'>";		
							newRow.Cells.Add(newCell3);	
							newCell4.InnerHtml = "<INPUT disabled ='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveTo + "' >";		
							newRow.Cells.Add(newCell4);	
							newCell5.InnerHtml = "<INPUT disabled ='true' MaxLength='50' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtUserTxt1' name = 'txtUserTxt1' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAHolders.Remarks + " ' >";		
							newRow.Cells.Add(newCell5);
	
							newCell6.InnerHtml = "<INPUT disabled ='true' readOnly class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick("+ rowId +")' type='button' value='-' name='cmdRemoveSignatory'>";	
							newRow.Cells.Add(newCell6);
	
							this.cmdAddSignatory.Disabled = true;
						}
						else
						{
							if(oPOAHolders.HolderIndicator =="1")
								newCell0.InnerHtml = "<select enabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";
							else if(oPOAHolders.HolderIndicator =="2")
								newCell0.InnerHtml = "<select enabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";
							else if(oPOAHolders.HolderIndicator =="3")
								newCell0.InnerHtml = "<select enabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'selected>3rd Holder</option></select>";
							newRow.Cells.Add(newCell0);

							if(oPOAHolders.GpaBpa =="G")
								newCell1.InnerHtml = "<select enabled='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' selected>General POA</option><option value='B' >Bank POA</option></select>";		
							else if(oPOAHolders.GpaBpa =="B")
								newCell1.InnerHtml = "<select enabled='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' >General POA</option><option value='B'selected>Bank POA</option></select>";		

							newRow.Cells.Add(newCell1);	
	
							this.tblSignatories.Rows.Add( newRow );
							string rowId  = newRow.UniqueID ;
							newRow.ID = rowId ;

							newCell2.InnerHtml = "<INPUT  enabled='true' MaxLength='16' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtPoaId" + iPOACount.ToString() + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '"+ oPOAHolders.POAId +"'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick(" + iPOACount.ToString() + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";		
							newRow.Cells.Add(newCell2);		
							newCell3.InnerHtml = "<INPUT   enabled='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveFrom + "'>";		
							newRow.Cells.Add(newCell3);	
							newCell4.InnerHtml = "<INPUT   enabled='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveTo + "' >";		
							newRow.Cells.Add(newCell4);	
							newCell5.InnerHtml = "<INPUT   enabled='true' MaxLength='50' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtUserTxt1' name = 'txtUserTxt1' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAHolders.Remarks + " ' >";		
							newRow.Cells.Add(newCell5);
	
							newCell6.InnerHtml = "<INPUT  enabled='true' class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick("+ rowId +")' type='button' value='-' name='cmdRemoveSignatory'>";	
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
                            if (oUCC.CONSENT_FLAG == "1")
                                newCell0.InnerHtml = "<select disabled ='true' name='lstConsentflag' id='lstConsentflag' ><option value='1' selected>linking only for BOID</option><option value='2' >linking for all bo accounts with same 1st holder PAN</option></select>";
                            if (oUCC.CONSENT_FLAG == "2")
                                newCell0.InnerHtml = "<select disabled ='true' name='lstConsentflag' id='lstConsentflag' ><option value='1'>linking only for BOID</option><option value='2' selected>linking for all bo accounts with same 1st holder PAN</option></select>";
                            newRow.Cells.Add(newCell0);

                            string rowId = newRow.UniqueID;
                            newRow.ID = rowId;

                            newCell1.InnerHtml = "<INPUT disabled ='true' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtExchangeId" + iUCCCount.ToString() + "' name = 'txtExchangeId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + oUCC.EXCHANGE_ID + "'>";
                            newRow.Cells.Add(newCell1);
                            newCell2.InnerHtml = "<INPUT  disabled ='true' class='INPUTTEXT' id='txtUniqueClientCode'   style='HEIGHT: 20px' type='text' value = '" + oUCC.UCC + "'   name='txtUniqueClientCode'>";
                            newRow.Cells.Add(newCell2);

                            newCell3.InnerHtml = "<INPUT  disabled ='true' class='INPUTTEXT' id='txtSegmentcode'   style='HEIGHT: 20px' type='text' value = '" + oUCC.SEGMENT_CODE + "'   name='txtSegmentcode'>";
                            newRow.Cells.Add(newCell3);

                            newCell4.InnerHtml = "<INPUT  disabled ='true' class='INPUTTEXT' id='txtCM_ID'   style='HEIGHT: 20px' type='text' value = '" + oUCC.CM_ID + "'   name='txtCM_ID'>";
                            newRow.Cells.Add(newCell4);

                            newCell5.InnerHtml = "<INPUT  disabled ='true' class='INPUTTEXT' id='txtTMCode' /*onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'*/  style='WIDTH: 115px; HEIGHT: 20px' type='text' value = '" + oUCC.TM_CODE + "'   name='txtTMCode'>";
                            newRow.Cells.Add(newCell5);

                            this.tblUCC.Rows.Add(newRow);
                            rowId = newRow.UniqueID;
                            newRow.ID = rowId;

                            newCell6.InnerHtml = "<INPUT disabled ='true' class='inputButton' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' id='cmdRemoveUCC' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveUCC_onClick(" + rowId + ")' type='button' value='-' name='cmdRemoveUCC'>";
                            newRow.Cells.Add(newCell6);
                            this.tblUCC.Rows.Add(newRow);
                            //this.cmdRemoveUCC.Disabled = true;
                        }
                        else
                        {
                            if (oUCC.CONSENT_FLAG == "1")
                                newCell0.InnerHtml = "<select enabled='true' name='lstConsentflag' id='lstConsentflag' ><option value='1' selected>linking only for BOID</option><option value='2' >linking for all bo accounts with same 1st holder PAN</option></select>";
                            if (oUCC.CONSENT_FLAG == "2")
                                newCell0.InnerHtml = "<select enabled='true' name='lstConsentflag' id='lstConsentflag' ><option value='1'>linking only for BOID</option><option value='2' selected>linking for all bo accounts with same 1st holder PAN</option></select>";
                            newRow.Cells.Add(newCell0);

                            //string rowId = newRow.UniqueID;
                            //newRow.ID = rowId;

                            newCell1.InnerHtml = "<INPUT enabled ='true' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtExchangeId" + iUCCCount.ToString() + "' name = 'txtExchangeId' maxlength='2' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + oUCC.EXCHANGE_ID + "'>";
                            newRow.Cells.Add(newCell1);
                            newCell2.InnerHtml = "<INPUT  enabled ='true' class='INPUTTEXT' id='txtUniqueClientCode' maxlength='11'  style='HEIGHT: 20px' type='text' value = '" + oUCC.UCC + "'   name='txtUniqueClientCode'>";
                            newRow.Cells.Add(newCell2);

                            newCell3.InnerHtml = "<INPUT  enabled ='true' class='INPUTTEXT' id='txtSegmentcode' maxlength='2'  style='HEIGHT: 20px' type='text' value = '" + oUCC.SEGMENT_CODE + "'   name='txtSegmentcode'>";
                            newRow.Cells.Add(newCell3);

                            newCell4.InnerHtml = "<INPUT  enabled ='true' class='INPUTTEXT' id='txtCM_ID' maxlength='8'  style='HEIGHT: 20px' type='text' value = '" + oUCC.CM_ID + "'   name='txtCM_ID'>";
                            newRow.Cells.Add(newCell4);

                            newCell5.InnerHtml = "<INPUT  enabled ='true' class='INPUTTEXT' id='txtTMCode' maxlength='8' /*onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' */ style='WIDTH: 115px; HEIGHT: 20px' type='text' value = '" + oUCC.TM_CODE + "'   name='txtTMCode'>";
                            newRow.Cells.Add(newCell5);

                            this.tblUCC.Rows.Add(newRow);
                            string rowId = newRow.UniqueID;
                            newRow.ID = rowId;

                            newCell6.InnerHtml = "<INPUT enabled ='true' class='inputButton' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' id='cmdRemoveUCC' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveUCC_onClick(" + rowId + ")' type='button' value='-' name='cmdRemoveUCC'>";
                            newRow.Cells.Add(newCell6);

                            //this.cmdRemoveUCC.Disabled = true;
                        }

                    }
                    this.hdnUccRefUccId.Value = iUCCCount.ToString();
                }
                //End

                //Client sinatory 

                if (oAcct.ClientSignatories != null)
				{
					foreach (ClientSignatory oSignatory in oAcct.ClientSignatories)
					{
						System.Web.UI.HtmlControls.HtmlTableCell newCell0 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell1 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell2 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell3 =  new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell7 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell8 = new HtmlTableCell();

                        System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();				
						System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();								
			

						if(hdnCommand.Value !="MODIFY" || oAcct.StatusCode == 1008
							|| oAcct.StatusCode ==1002 || oAcct.StatusCode ==1004 || oAcct.StatusCode ==1009)
						{					
							newCell0.InnerHtml = "<INPUT enabled='false' readOnly id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ oSignatory.Reference.Replace(",",";") +"' >";				
							newRow.Cells.Add(newCell0);
							newCell1.InnerHtml = "<INPUT enabled='false'  readOnly id='txtSignatoryName' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '"+ oSignatory.Name.Replace(",",";") +"'>";								
							newRow.Cells.Add (newCell1) ;
                            newCell2.InnerHtml = "<INPUT enabled='false'  readOnly id='txtSignatoryMidname' class = 'inputText' name = 'txtSignatoryMidname' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.MidName.Replace(",", ";") + "'>";
                            newRow.Cells.Add(newCell2);
                            newCell3.InnerHtml = "<INPUT enabled='false'  readOnly id='txtSignatoryLastname' class = 'inputText' name = 'txtSignatoryLastname' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.LastName.Replace(",", ";") + "'>";
                            newRow.Cells.Add(newCell3);
                            string strIndicator = "";
				
							switch (oSignatory.Indicator)
							{
								case 1 :
									strIndicator = "1st Holder";
									break;
								case 2:
									strIndicator = "2nd Holder";
									break;
								case 3 :
									strIndicator = "3rd Holder";
									break;	
								case 11 :
									strIndicator = "1st Holder Authorised signatory";
									break;
								case 12:
									strIndicator = "2nd  Holder Authorised signatory ";
									break;
								case 13 :
									strIndicator = "3rd Holder Authorised signatory";
									break;									
							}
							this.tblSignatoriesDtls.Rows.Add( newRow );
							string rowId  = newRow.UniqueID ;
							newRow.ID = rowId ;
							newCell4.InnerHtml = "<INPUT enabled='false' readOnly class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' name='txtCategoryText' value = '"+ strIndicator +"'>"
								+ "<INPUT  enabled='false'  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '"+oSignatory.Indicator +"' >";									

							newRow.Cells.Add (newCell4) ;
                            //Added by chandni for Display Encrypted AadharNo
                            string AadharMasked = string.Empty;
                            if (oSignatory.Aadhar.Length != 0)
                            {
                                if (MaskedFields == true)
                                {
                                    AadharMasked = acMngr.EncryptAdhar(oSignatory.Aadhar);
                                }
                                else
                                {
                                    AadharMasked = oSignatory.Aadhar;
                                }
                            }
                            //End

                            newCell5.InnerHtml = "<input enabled='false' readOnly MaxLength='12' onkeypress='eventHandler(\"NUMBER\",\"!*@#$%^\")' onkeypress='eventHandler(\"NUMBER\",\"!*@#$%^\")' class = 'inputText'  id='txtAadhar' name= 'txtAadhar' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + AadharMasked + "'>";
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

                            newCell6.InnerHtml = "<input disabled ='true' readOnly class = 'inputText'  id='txtIsAadharverifyText' style='WIDTH: 150px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly onclick='txtIsAadharverifyText_onclick()' type='text' size='19' name='txtIsAadharverifyText' value = '" + strIsAdharVerified + "' />"
                            + "<input enabled='false' type = hidden id='txtIsAadharverifyValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtIsAadharverifyValue' value ='" + oSignatory.IsAadharVerified + "' >";

                            this.tblSignatoriesDtls.Rows.Add(newRow);
                            string rowId1 = newRow.UniqueID;
                            newRow.ID = rowId;
                            newRow.Cells.Add(newCell6);

							newCell7.InnerHtml = "<INPUT  disabled ='true'  readOnly class='inputButton' id='cmdRemoveClientSignatory' style='WIDTH: 15px; HEIGHT: 18px' type='button' value='-' name='cmdRemoveClientSignatory'>" ;				
							newRow.Cells.Add (newCell7) ;

						}
						else 
						{
							newCell0.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"NUMBER\",\"!*@#$%^\")' id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ oSignatory.Reference.Replace(",",";")  +"' >";				
							newRow.Cells.Add(newCell0);

							newCell1.InnerHtml = "<INPUT MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryName' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '"+ oSignatory.Name.Replace(",",";") +"'>";								
							newRow.Cells.Add (newCell1) ;

                            newCell2.InnerHtml = "<INPUT MaxLength='20' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryMidname' class = 'inputText' name = 'txtSignatoryMidname' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.MidName.Replace(",", ";") + "'>";
                            newRow.Cells.Add(newCell2);

                            newCell3.InnerHtml = "<INPUT MaxLength='20' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryLastname' class = 'inputText' name = 'txtSignatoryLastname' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.LastName.Replace(",", ";") + "'>";
                            newRow.Cells.Add(newCell3);
                            string strIndicator = "";
				
							switch (oSignatory.Indicator)
							{
								case 1 :
									strIndicator = "1st Holder";
									break;
								case 2:
									strIndicator = "2nd Holder";
									break;
								case 3 :
									strIndicator = "3rd Holder";
									break;	
								case 11 :
									strIndicator = "1st Holder Authorised signatory";
									break;
								case 12:
									strIndicator = "2nd  Holder Authorised signatory ";
									break;
								case 13 :
									strIndicator = "3rd Holder Authorised signatory";
									break;									
							}
							this.tblSignatoriesDtls.Rows.Add( newRow );
							string rowId  = newRow.UniqueID ;
							newRow.ID = rowId ;
							newCell4.InnerHtml = "<INPUT class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '"+ strIndicator +"'>"
								+ "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '"+oSignatory.Indicator +"' >";									
							newRow.Cells.Add (newCell4) ;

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
								+")' type='button' value='-' name='cmdRemoveClientSignatory'>" ;				
							newRow.Cells.Add (newCell7) ;
										
						}
					}
					hdnRefNoSign.Value = oAcct.ClientSignatories.Count.ToString();
				}
				//End
				if(oAcct.StatusCode == 1008 || oAcct.StatusCode ==1002 ||
					oAcct.StatusCode ==1004 || oAcct.StatusCode ==1009)
				{
					this.hdnStatusCode.Value = oAcct.StatusCode.ToString().Trim();			
				}
				if(oAcct.StatusCode >= 1001)
				{
					this.chkRegisterOnly.Checked =false ;
					this.chkRegisterOnly.Disabled = true ; 
				}		
				//client id 
				if (oAcct.ClientId.ToString().Trim()!="" && oAcct.ClientId != -1 && oAcct.ClientId != 0 )
				{
					this.lblClient.Text =  "Client [" + oAcct.ClientId + "]";
					this.hdnClientId.Value = oAcct.ClientId.ToString();
				}
				else 
					this.lblClient.Text = "";
				
				string sClientId = oAcctMngr.getClientIdFromAcctId(long.Parse(AccountId));
				if(sClientId =="" || sClientId.Length ==0)	
					txtTotalNoOfImages.Value = (oAcctMngr.GetTotalNoOfImagesTmp(AccountId,"CLIENT")).ToString();
				else
					txtTotalNoOfImages.Value = (oAcctMngr.GetTotalNoOfImages(AccountId,"CLIENT")).ToString();
				// Get POA AccctID
			
				NameValueCollection oClientPOA = new NameValueCollection();

				string sMode = "";
				if(Request.QueryString["CLIENT_MODE"] == "VIEW_EXST")
				{	
					sMode = "EXST";
				}
				oClientPOA = oAcctMngr.GetPOAAccountID(AccountId,sMode);
	
				if(oClientPOA.HasKeys())
				{
					if(oClientPOA.AllKeys.Length >0)
					{	
						this.lstPOANumber.Items.Clear();
						for (int i = oClientPOA.AllKeys.Length -1  ;i>=0; i--)				
						{
							System.Web.UI.WebControls.ListItem  oClientPOAId = new ListItem();   
							oClientPOAId.Text = oClientPOA.Keys[i].ToString();
							//oClientPOAId.Value = oClientPOA.GetValues(i)[0]; 	
							oClientPOAId.Value = oClientPOA.GetValues(i)[0]+"~"+(oAcctMngr.GetTotalNoOfImages(oClientPOA.GetValues(i)[0],"POA")).ToString()+"~"+oAcctMngr.getPOAIdFromAcctId(long.Parse(oClientPOA.GetValues(i)[0]))+" "; 	
							this.lstPOANumber.Items.Add(oClientPOAId);  
						}	
					}
				}
				else
				{
					this.lstPOANumber.SelectedIndex = 0;
				}
				return true ;
			}
			catch(Exception ex)
			{

				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Exception in fillform():"+ ex.Message);
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Exception Trace: "+ ex.StackTrace);
				return false;
			}
		}
		private bool renderXMLAcctType()
		{
			AccountManager oAM = new AccountManager();
			oAM.ConnCdsl=this.oCdslCon;
			oAM.ConnSys = this.oConn;
			string script = "";		
			script += "<xml id='XMLAccntTypesDetails'>";
			script += oAM.GetBeneficiaryAccountTypesDetailsXML("02");
			script += "</xml>" ;		
			this.RegisterClientScriptBlock("xml", script);		
			return true;
		}

		private bool renderXMLProducts()
		{
			AccountManager oAM = new AccountManager();
			oAM.ConnCdsl=this.oCdslCon;
			oAM.ConnSys = this.oConn;
			string script = "";		
			script += "<xml id='XMLProductsDetails'>" ;		
			script += oAM.GetProductTypesDetailsXML("02");
			script += "</xml>" ;		
			this.RegisterClientScriptBlock("xmlPrd",script);		
			return true;
		}
		private bool renderXMLTaxDeductionStatus()
		{
			//AccountManager oAM = new AccountManager();
			//	oAM.ConnCdsl=this.oCdslCon;
			//oAM.ConnSys = this.oConn;
			string script = "";		
			script = "<xml id='XMLValidTaxDedCombination'><MAIN><ACCT_TYPE CODE= '9' DESC = 'CM-PRINCIPAL INDIVIDUAL' ><TDS> <TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS>   </TDS>        </ACCT_TYPE>   <ACCT_TYPE CODE= '10' DESC = 'CM-PRINCIPAL CORPORATE' ><TDS><TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS></TDS>        </ACCT_TYPE>   <ACCT_TYPE CODE= '11' DESC = 'CM-POOL INDIVIDUAL' ><TDS><TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS></TDS>        </ACCT_TYPE>   <ACCT_TYPE CODE= '13' DESC = 'SETTELMENT LIEN  ACCOUNT CM ESCROW' ><TDS> <TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS></TDS>        </ACCT_TYPE>   <ACCT_TYPE CODE= '14' DESC = 'CM VYAJ BADLA POOL' ><TDS>  </TDS>  </ACCT_TYPE>   <ACCT_TYPE CODE= '19' DESC= 'NSCCL CLEARING MEMBER ACCOUNT'>     <TDS>    </TDS>        </ACCT_TYPE> <ACCT_TYPE CODE= '23' DESC = 'AHEMDABAD CLEARING MEMBER ACCOUNT'><TDS>   </TDS>     </ACCT_TYPE>  <ACCT_TYPE CODE= '25' DESC = 'CSE CLEARING MEMBER ACCOUNT'><TDS>   </TDS></ACCT_TYPE>  <ACCT_TYPE CODE= '26' DESC = 'DSE CLEARING MEMBER ACCOUNT'><TDS>   </TDS></ACCT_TYPE>  <ACCT_TYPE CODE= '27' DESC = 'NSCCL ALBM ACCOUNT'><TDS>   </TDS></ACCT_TYPE>  ";
			script = script + "	<ACCT_TYPE CODE= '28' DESC = 'OTCEI CLEARING MEMBER ACCOUNT'><TDS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '29' DESC = 'CM INVESTORS SECURITIES ACCOUNT-BSE'><TDS><TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '30' DESC = 'CM INVESTORS SECURITIES ACCOUNT-NSE'><TDS>   </TDS></ACCT_TYPE>     <ACCT_TYPE CODE= '31' DESC = 'CM INVESTORS SECURITIES ACCOUNT-ASE'><TDS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '32' DESC = 'CM INVESTORS SECURITIES ACCOUNT-CSE'><TDS>  </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '33' DESC = 'CM INVESTORS SECURITIES ACCOUNT-DSE'><TDS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '34' DESC = 'CM INVESTORS SECURITIES ACCOUNT-OTCEI'><TDS>  </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '35' DESC = 'EARLY PAYIN ACCOUNT'><TDS></TDS></ACCT_TYPE> <ACCT_TYPE CODE= '38' DESC = 'NCDEX CLEARING MEMBER POOL'><TDS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '42' DESC = 'MCX CLEARING MEMBER ACCOUNT'><TDS><TAX_DED_STATUS CODE = '0'>NOT APPLICABLE</TAX_DED_STATUS></TDS></ACCT_TYPE> </MAIN> </xml>";
			/*
			script += "<xml id='XMLAccntTypesDetails'>";
			script += oAM.GetTaxDeductionStatusXML("01");
			script += "</xml>" ;		
			*/
			this.RegisterClientScriptBlock("xmlTax", script);		
			return true;
		}
		private bool renderXMLOccupationCode()
		{
			//AccountManager oAM = new AccountManager();
			//	oAM.ConnCdsl=this.oCdslCon;
			//oAM.ConnSys = this.oConn;
			string script = "";		
			script = "<xml id='XMLOccupationCode'><MAIN><ACCT_TYPE CODE= '9' DESC = 'CM-PRINCIPAL INDIVIDUAL' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION>  </ACCT_TYPE><ACCT_TYPE CODE= '10' DESC = 'CM-PRINCIPAL CORPORATE' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	</OCCUPATION>  </ACCT_TYPE><ACCT_TYPE CODE= '11' DESC = 'CM-POOL INDIVIDUAL' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE> <ACCT_TYPE CODE= '15' DESC = 'SETTLEMENT DEFAULT ACCOUNT (CH POOL)' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE>  <ACCT_TYPE CODE= '16' DESC = 'SETTLEMENT ESCROW ACCOUNT (CH ESCROW)' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE>  <ACCT_TYPE CODE= '17' DESC = 'OTHER DEPOSITORY NOSTRO ACCOUNT' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE>  <ACCT_TYPE CODE= '12' DESC = 'CM-POOL CORPORATE' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE> <ACCT_TYPE CODE= '13' DESC = 'SETTELMENT LIEN  ACCOUNT CM ESCROW' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	</OCCUPATION>  </ACCT_TYPE><ACCT_TYPE CODE= '14' DESC = 'CM VYAJ BADLA POOL' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 ";
			script = script + "<OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 	</OCCUPATION>  </ACCT_TYPE><ACCT_TYPE CODE= '19' DESC= 'NSCCL CLEARING MEMBER ACCOUNT'>  <OCCUPATION>  <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE> </OCCUPATION>  </ACCT_TYPE> <ACCT_TYPE CODE= '23' DESC = 'AHEMDABAD CLEARING MEMBER ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION>  	 </ACCT_TYPE> 	<ACCT_TYPE CODE= '25' DESC = 'CSE CLEARING MEMBER ACCOUNT'>	<OCCUPATION>  	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '26' DESC = 'DSE CLEARING MEMBER ACCOUNT'>	<OCCUPATION>	  <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> ";
			script = script + "<OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '27' DESC = 'NSCCL ALBM ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '28' DESC = 'OTCEI CLEARING MEMBER ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '29' DESC = 'CM INVESTORS SECURITIES ACCOUNT-BSE'><OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '30' DESC = 'CM INVESTORS SECURITIES ACCOUNT-NSE'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE>  <ACCT_TYPE CODE= '31' DESC = 'CM INVESTORS SECURITIES ACCOUNT-ASE'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>";
			script = script + "<OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '32' DESC = 'CM INVESTORS SECURITIES ACCOUNT-CSE'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '33' DESC = 'CM INVESTORS SECURITIES ACCOUNT-DSE'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '34' DESC = 'CM INVESTORS SECURITIES ACCOUNT-OTCEI'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE><OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE>"; 
			script = script + "<ACCT_TYPE CODE= '35' DESC = 'EARLY PAYIN ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '38' DESC = 'NCDEX CLEARING MEMBER POOL'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE><OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '42' DESC = 'MCX CLEARING MEMBER ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE> </MAIN> </xml>";
			/*
			script = "<xml id='XMLOccupationCode'><MAIN> <ACCT_TYPE CODE= '9' DESC = 'CM-PRINCIPAL INDIVIDUAL' ><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>  <ACCT_TYPE CODE= '10' DESC = 'CM-PRINCIPAL CORPORATE' ><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE>  <ACCT_TYPE CODE= '11' DESC = 'CM-POOL INDIVIDUAL' ><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> </OCCUPATION></ACCT_TYPE>  <ACCT_TYPE CODE= '13' DESC = 'SETTELMENT LIEN  ACCOUNT CM ESCROW' ><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE>  <ACCT_TYPE CODE= '14' DESC = 'CM VYAJ BADLA POOL' ><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '19' DESC= 'NSCCL CLEARING MEMBER ACCOUNT'> <OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>";
			script = script + " <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE><ACCT_TYPE CODE= '23' DESC = 'AHEMDABAD CLEARING MEMBER ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION> </ACCT_TYPE>   <ACCT_TYPE CODE= '25' DESC = 'CSE CLEARING MEMBER ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '26' DESC = 'DSE CLEARING MEMBER ACCOUNT'><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '27' DESC = 'NSCCL ALBM ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> "; 
			script = script + " <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '28' DESC = 'OTCEI CLEARING MEMBER ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '29' DESC = 'CM INVESTORS SECURITIES ACCOUNT-BSE'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '30' DESC = 'CM INVESTORS SECURITIES ACCOUNT-NSE'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '31' DESC = 'CM INVESTORS SECURITIES ACCOUNT-ASE'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE> ";
			script = script + " <ACCT_TYPE CODE= '32' DESC = 'CM INVESTORS SECURITIES ACCOUNT-CSE'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '33' DESC = 'CM INVESTORS SECURITIES ACCOUNT-DSE'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '34' DESC = 'CM INVESTORS SECURITIES ACCOUNT-OTCEI'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '35' DESC = 'EARLY PAYIN ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> ";
			script = script + " <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '38' DESC = 'NCDEX CLEARING MEMBER POOL'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '42' DESC = 'MCX CLEARING MEMBER ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE> </MAIN> </xml>";
			*/
			/*
			script += "<xml id='XMLAccntTypesDetails'>";
			script += oAM.GetTaxDeductionStatusXML("01");
			script += "</xml>" ;		
			*/
			this.RegisterClientScriptBlock("xmlOccupation", script);		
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
				new System.Web.UI.HtmlControls.HtmlTableRow() ;
			System.Web.UI.HtmlControls.HtmlTableCell cell  = 
				new System.Web.UI.HtmlControls.HtmlTableCell() ;
			cell.InnerHtml  =  "<FONT SIZE =1 COLOR=BLUE>" + sErrMsg + "</FONT>";
			row.Cells.Add(cell)  ;
			Tblerror.Rows.Add (row); 

		}
		private bool listBind()
		{			
			this.cmdAddNew.Attributes["onclick"] =  "return cmdAddNew_onClick();";
			///Account Manager 					
			AccountManager oAM = new AccountManager();
			oAM.ConnCdsl=this.oCdslCon;
			oAM.ConnSys = this.oConn;
			/// CDSL Bomaster 
			CDSL.CDSLBOMaster CDSLBoMaster = new CDSLBOMaster();
			CDSLBoMaster.ConnCdsl = this.oCdslCon; 			
			/// CORE Bomaster 												
			BOMaster Bomaster = new BOMaster(); 
			Bomaster.DataConnection=this.oConn;		
	
			///General Details : Education
			this.lstHldrEducation.Items.Clear();  	
			NameValueCollection oEducationCodes = new NameValueCollection();
			oEducationCodes = oAM.GetEducationCodes(); 			
			for (int i=oEducationCodes.AllKeys.Length-1  ;i>=0; i--)			
			{
				System.Web.UI.WebControls.ListItem  oEducationCode = new ListItem();   
				oEducationCode.Text = oEducationCodes.GetKey(i);
				oEducationCode.Value = oEducationCodes.GetValues(i)[0].Trim(); 		
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"oEducationCode.Value : "+oEducationCode.Value);
				this.lstHldrEducation.Items.Add(oEducationCode);  
			}

          
            //General Details : Occupation	
            /*		   
			this.lstHldrOccupation.Items.Clear();  	
			NameValueCollection oOccupations = new NameValueCollection();
			oOccupations = oAM.GetOccupations(); 			
			for (int i=oOccupations.AllKeys.Length-1  ;i>=0; i--)			
			{
				System.Web.UI.WebControls.ListItem  oOccupation = new ListItem();   
				if(oOccupations.GetValues(i)[0].Trim().ToUpper()=="O")
				{
					oOccupation.Text = oOccupations.GetKey(i);
					oOccupation.Value = oOccupations.GetValues(i)[0].Trim(); 		
					this.lstHldrOccupation.Items.Add(oOccupation); 
				}
			}			*/
            /// bind stock exc. list 			 
            this.lstHldrStockEx.Items.Clear();
			NameValueCollection oExchange = new NameValueCollection();
			oExchange = oAM.GetStkExchanges();  			
			for (int i=oExchange.AllKeys.Length-1  ;i>=0; i--)			
			{
				System.Web.UI.WebControls.ListItem  oExcg = new ListItem();   
				oExcg.Text = oExchange.GetKey(i);
				oExcg.Value = oExchange.GetValues(i)[0].Trim(); 					
				this.lstHldrStockEx.Items.Add(oExcg);  				
			}	
			/// Phone Ind 
			this.lstHldrPriPhoneInd.Items.Clear();  	
			NameValueCollection oPhoneTypes = new NameValueCollection();
			oPhoneTypes = oAM.GetPhoneTypes(); 			
			System.Web.UI.WebControls.ListItem  oPhoneType = new ListItem();   
			oPhoneType.Text = "";
			oPhoneType.Value = " ";
			this.lstHldrPriPhoneInd.Items.Add(oPhoneType);
			this.lstHldrSecPhoneInd.Items.Add(oPhoneType);
			this.lstPOAAltPhInd.Items.Add(oPhoneType);
			this.lstPOAPriPhInd.Items.Add(oPhoneType);
			for (int i=oPhoneTypes.AllKeys.Length-1  ;i>=0; i--)			
			{
				oPhoneType = new ListItem();   
				oPhoneType.Text = oPhoneTypes.GetKey(i);
				oPhoneType.Value = oPhoneTypes.GetValues(i)[0].Trim(); 		
				this.lstHldrPriPhoneInd.Items.Add(oPhoneType);  

				System.Web.UI.WebControls.ListItem  oPhoneType2 = new ListItem();   
				oPhoneType2.Text = oPhoneTypes.GetKey(i);
				oPhoneType2.Value = oPhoneTypes.GetValues(i)[0].Trim(); 						
				this.lstHldrSecPhoneInd.Items.Add(oPhoneType2);  
				
				System.Web.UI.WebControls.ListItem  oPhoneType5 = new ListItem();   
				oPhoneType5.Text = oPhoneTypes.GetKey(i);
				oPhoneType5.Value = oPhoneTypes.GetValues(i)[0].Trim(); 						
				this.lstPOAPriPhInd.Items.Add(oPhoneType5);    

				System.Web.UI.WebControls.ListItem  oPhoneType6 = new ListItem();   
				oPhoneType6.Text = oPhoneTypes.GetKey(i);
				oPhoneType6.Value = oPhoneTypes.GetValues(i)[0].Trim(); 						
				this.lstPOAAltPhInd.Items.Add(oPhoneType6);    				
			}
            //Added by kiran
            lstHldrPriPhoneInd.Value = "M";

            //Added By Jigar on 09-June zzzz
            ///Financial Details : Div bank Accnt type
            ///
            this.lstDivBankAcctType.Items.Clear(); 					
			NameValueCollection oBankAccntTypes = new NameValueCollection();
			oBankAccntTypes = oAM.GetBankAccntTypes(); 
			
			//Start
			System.Web.UI.WebControls.ListItem  oSelectBankAcctType = new ListItem();   
			oSelectBankAcctType.Text =  "-- SELECT --";
			oSelectBankAcctType.Value = "-1" ;
			this.lstDivBankAcctType.Items.Add(oSelectBankAcctType); 
			//End
			for (int i=oBankAccntTypes.AllKeys.Length-1  ;i>=0; i--)			
			{
				System.Web.UI.WebControls.ListItem  oAccountType = new ListItem();   
				System.Web.UI.WebControls.ListItem  oAccountType2 = new ListItem();   
				oAccountType.Text = oBankAccntTypes.GetKey(i);
				oAccountType2.Text = oBankAccntTypes.GetKey(i);
				oAccountType.Value = oBankAccntTypes.GetValues(i)[0].Trim(); 		
				oAccountType2.Value = oBankAccntTypes.GetValues(i)[0].Trim(); 		
				this.lstDivBankAcctType.Items.Add(oAccountType);  				
				//this.lstBankAcctType.Items.Add(oAccountType2);
			}
			//added
			this.lstDivBankAcctType.SelectedIndex =0;
			//end
			///Financial Details : Currency
			this.lstDivBankCurrency.Items.Clear(); 					
			NameValueCollection oCurrTypes = new NameValueCollection();
			oCurrTypes = oAM.GetDivBankCurrencyTypes(); 
			//Added By Jigar...
			//Start
			System.Web.UI.WebControls.ListItem  oSelectCurrType = new ListItem();   
			oSelectCurrType.Text=  "-- SELECT --";
			oSelectCurrType.Value = "-1" ;
			this.lstDivBankCurrency.Items.Add(oSelectCurrType); 
			//End
			for (int i=oCurrTypes.AllKeys.Length-1  ;i>=0; i--)			
			{
				System.Web.UI.WebControls.ListItem  oCurrType = new ListItem();   
				System.Web.UI.WebControls.ListItem  oCurrType2 = new ListItem();   
				oCurrType.Text = oCurrTypes.GetKey(i);
				oCurrType2.Text = oCurrTypes.GetKey(i);
				oCurrType.Value = oCurrTypes.GetValues(i)[0]; 
				oCurrType2.Value = oCurrTypes.GetValues(i)[0]; 						
				this.lstDivBankCurrency.Items.Add(oCurrType);  				
				//this.lstBankCurrency.Items.Add(oCurrType2);  				 
			}	
			//added
			this.lstDivBankCurrency.SelectedIndex =0;
			//end
														
			///OD:Charges Bank Accnt Type   
			this.lstChrBankAccntType.Items.Clear();  
			NameValueCollection oCBankAccntTypes = new NameValueCollection();
			oCBankAccntTypes = Bomaster.GetChargeBankAccntTypes(); 

			System.Web.UI.WebControls.ListItem  oSelectAccountType = new ListItem();   
			oSelectAccountType.Text =  "-- SELECT --";
			oSelectAccountType.Value = "-1" ;
			this.lstChrBankAccntType.Items.Add(oSelectAccountType); 

			for (int i=oCBankAccntTypes.AllKeys.Length-1  ;i>=0; i--)			
			{
				System.Web.UI.WebControls.ListItem  oAccountType = new ListItem();   
				oAccountType.Text = oCBankAccntTypes.GetKey(i);
				oAccountType.Value = oCBankAccntTypes.GetValues(i)[0].Trim(); 					
				this.lstChrBankAccntType.Items.Add(oAccountType);  				
			}	
			/// Other Details:Statement Frequency
			this.lstStmtFreq.Items.Clear(); 
			NameValueCollection oFrequencies = new NameValueCollection();
			oFrequencies = oAM.GetFrequencies();
			for (int i = oFrequencies.AllKeys.Length -1  ;i>=0; i--)			
			{
				System.Web.UI.WebControls.ListItem  oFrequency = new ListItem();   
				oFrequency.Text = oFrequencies.GetKey(i);
				oFrequency.Value = oFrequencies.GetValues(i)[0]; 		
				this.lstStmtFreq.Items.Add(oFrequency);  
			}				
			/// bind document check list 
			oDVRequiredDocuments = oAM.GetRequiredDocuments("02") ;
			this.ChklstDocumentRecieved.DataSource =  oDVRequiredDocuments ;
			this.ChklstDocumentRecieved.DataBind();  						

			//call to fill category codes for CM account
			DataSet oDSCategory = new DataSet(); 
			oDSCategory=oAM.GetBoCategory(); 
			if(oDSCategory != null)
			{
				foreach (DataRow oRow in oDSCategory.Tables[0].Rows) 
				{
					ListItem oLi = new ListItem();
					oLi.Text = oRow["CATEGORY_DESC"].ToString(); 
					oLi.Value = oRow["BENEFICIARY_CATEGORY_CODE"].ToString(); 
					lstBoCategory.Items.Add(oLi);
				}
			}

			// Bind Group Name DropDown
			string sEmailSupport="";
			CDSLBoMaster  = new CDSLBOMaster();									
			CDSLBoMaster.ConnCdsl = this.oCdslCon; 
			CDSLBoMaster.Initialize(); 
			sEmailSupport=CDSLBoMaster.GetValueForKey("EMAIL_SUPPORT");
			if(sEmailSupport== "Y")
			{
				this.lstGroup.Items.Clear();
				DataSet dsGroups = new DataSet();
				oAM.dataConnection = this.oCdslCon;
				dsGroups		 = oAM.GetGroupDtls();
				if(dsGroups != null)
				{
					if(dsGroups.Tables[0].Rows.Count != 0)
					{
						for(int i=0; i<dsGroups.Tables[0].Rows.Count;i++)
						{					
							lstGroup.Items.Add(dsGroups.Tables[0].Rows[i][1].ToString());
						}
					}
				}
				else
				{
					if(oAM.GetLastError().ToString() != "")
					{
						this.lblMsg.Text = "[Error getting Group Details :] " + oAM.GetLastError(); 				
						string sScriptHtml = "<script> alert('"+this.lblMsg.Text+"')</script>";					
						return false;
					}
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Error getting Group Details : " + oAM.GetLastError()); 
				}	 
			}

            string a = lstHldrPriPhoneInd.Value;
            StateBind(null,null);
            PermStateBind(null,null);
           


            return true;
			
		}
		private bool validatePOADetails(ref eDPBOS.CDSL.CDSLCMAcct oAccount)
		{
			string sErrMsg = "";
			// Get values for POA HOLDER Details.			
			#region // POA Holder Details.
				                							
			oAccount.Signatories = new ArrayList();
			if(Request.Form["lstHolderNo"] != null)
			{
				string  sId = Request.Form["lstHolderNo"].ToString();
				string  sEffectiveFrom = Request.Form["txtEffectiveFrom"].ToString();
				string  sEffectiveTo = Request.Form["txtEffectiveTo"].ToString();
				string  sPOAId = Request.Form["txtPoaId"].ToString();				
				string  sRemark = Request.Form["txtUserTxt1"].ToString();
				string  sGpaBpa = Request.Form["lstPoaType"].ToString();
				char [] arr = {','};
				string [] Id = sId.Split(arr);
				string [] EffectiveFrom =sEffectiveFrom.Split(arr) ;
				string [] EffectiveTo =sEffectiveTo.Split(arr);
				string [] POAId =sPOAId.Split(arr) ;				
				string [] Remark = sRemark.Split(arr);
				string [] GpaBpa =sGpaBpa.Split(arr) ;

				for (int i =0 ; i < Id.Length; i++ ) 
				{		
					POAHolderDetails oPOAHolderDtls = new POAHolderDetails();

					oPOAHolderDtls.Number = i+1;
					oPOAHolderDtls.AcctId = oAccount.AcctID;
					if(Id[i] !="")
					{
						oPOAHolderDtls.Id = Id[i];
						oPOAHolderDtls.HolderIndicator = Id[i];
					}
					else
					{
						oPOAHolderDtls.Id = "";
						oPOAHolderDtls.HolderIndicator = "";
					}
					if(EffectiveFrom[i] !="dd/mm/yyyy")
						oPOAHolderDtls.EffectiveFrom = DateTime.Parse(EffectiveFrom[i],format);
					else
					{
						sErrMsg = "Holder "+ Id[i] +": Enter Valid Effective From Date" ;					
						populateErrorTable(sErrMsg); 
					}

					if(EffectiveTo[i] !="dd/mm/yyyy")
					{
						oPOAHolderDtls.EffectiveTo = DateTime.Parse(EffectiveTo[i],format);
						if(oPOAHolderDtls.EffectiveTo < oPOAHolderDtls.EffectiveFrom)
						{
							sErrMsg = "Holder "+ Id[i] +": POA Effective To Date must be greater than From Date." ;					
							populateErrorTable(sErrMsg); 
						}
					}
					else
						oPOAHolderDtls.EffectiveTo = System.DateTime.MinValue;
					
					oPOAHolderDtls.UserId = oUserSession.UserId;
					oPOAHolderDtls.POAId = POAId[i].Trim();
					if(POAId[i].Trim() == "")
					{
						sErrMsg = "Holder "+ Id[i] +": Enter valid POA ID" ;					
						populateErrorTable(sErrMsg); 
					}

					if(Remark[i].Trim() !="")
						oPOAHolderDtls.Remarks = Remark[i];
					else
						oPOAHolderDtls.Remarks = "";
					if(GpaBpa[i].Trim() !="")
						oPOAHolderDtls.GpaBpa = GpaBpa[i] ;
					else
						oPOAHolderDtls.GpaBpa ="" ;
					if(GpaBpa[i] =="B" && Remark[i].Trim() =="")
					{
						sErrMsg = "Holder "+ Id[i] +": Please enter remarks for POA operation allowed(User Text1)." ;					
						populateErrorTable(sErrMsg); 
					}
					oAccount.Signatories.Add(oPOAHolderDtls);											
				}
				Session["SigDetails"] = oAccount.Signatories; 
			}
			
			#endregion 

			if (sErrMsg.Trim().Length == 0 )
				return(true);
			else
				return(false);

		}

        public bool ValidateUCCdetails(ref eDPBOS.CDSL.CDSLCMAcct oAccount)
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

                if (sErrMsg.Trim().Length == 0)
                    return (true);
                else
                    return (false);
            }
            catch (Exception Ex)
            {
                return false;
            }
        }
        private bool  validateEntryForm()
		{
			string sAcctId = this.hdnSelectedItem.Value.Trim();

			// Server side validations for the inputs
			string sErrMsg ;
			sErrMsg = "" ;			
			AccountManager oAmngr = new AccountManager();	
			oAmngr.ConnCdsl = this.oCdslCon;
			oAmngr.ConnSys  = this.oConn;
			if (this.hdnGroup.Value.Trim() != "" )
			{				
				
				bool isGroup = oAmngr.IsValidGroup(Int32.Parse(this.hdnGroup.Value)) ;
				if (!isGroup)
				{
					sErrMsg = "Server : Group  " + this.hdnGroup.Value  + " not found ";
					populateErrorTable(sErrMsg);
				}
			}

			if (this.hdnBranch.Value.Trim() != "" )
			{				
				if (!oAmngr.IsValidBranch(this.hdnBranch.Value))
				{
					sErrMsg = "Server : Branch  " + this.hdnBranch.Value  + " not found ";
					populateErrorTable(sErrMsg);
				}				
			}

			//Validate CM 
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Ex ID - "+this.lstHldrStockEx.Value);
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"CM ID -"+ this.txtHldrCMID.Value);
			//The Following check has been commented becuase of unavailibility of
			//CM id in CDSL Masters, CDSL updates the master only after the account entry 
			//by DPs  (as confirmed By Dinesh Kadam CDSL)
			//Commented By Basavraj
			/*
			if (this.txtHldrCMID.Value.Trim()!="")
			{
				if(!oAmngr.CMBelongsStockEx(this.txtHldrCMID.Value,this.lstHldrStockEx.Value))
				{
					sErrMsg = "Server : Invalid CM,for selected exchange" ;
					populateErrorTable(sErrMsg);					
				}
			}
			*/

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
			if (this.txtBillScheme.Value.Trim() != "" )
			{				
				
				bool isScheme = oAmngr.IsValidScheme(this.txtBillScheme.Value ) ;
				if (!isScheme)
				{
					sErrMsg = "Server : Invalid Scheme " + this.txtBillScheme.Value ;
					populateErrorTable(sErrMsg);
				}
			}

			//Dividand Bank Details validations
			if(this.txtDivBankCode.Value.Trim().Length > 0)
			{
				if(txtDivBankAccntNo.Value.Trim().Length<= 0)
				{
					sErrMsg = "Financial Details : Dividend Bank Account Number missing." ;
					populateErrorTable(sErrMsg);
				}
				if(this.lstDivBankAcctType.SelectedIndex == 0)
				{
					sErrMsg = "Financial Details : Please Select Dividend Bank Account Type." ;
					populateErrorTable(sErrMsg);
				}
				if(this.lstDivBankCurrency.SelectedIndex == 0)
				{
					sErrMsg = "Financial Details : Please Select Dividend Bank Currency Type." ;
					populateErrorTable(sErrMsg);
				}
			}
			if (sErrMsg.CompareTo("")== 0 )
			{
                this.hdnProductType.Value = Request.Form["lstProduct"].ToString();
                this.hdnBoCategory.Value = Request.Form["lstBoCategory"].ToString();
                return (true);
			}
			else
			{
				this.hdnProductType.Value = Request.Form["lstProduct"].ToString();
				this.hdnBoCategory.Value = Request.Form["lstBoCategory"].ToString();								
				return(false);
			}
		}


        public void AddUcc(CDSLCMAcct oAcct)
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

                    newCell5.InnerHtml = "<INPUT  enabled ='true' class='INPUTTEXT' id='txtTMCode' /*onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'*/  style='HEIGHT: 20px' type='text' value = '" + oUCC.TM_CODE + "'  maxlength='8'  name='txtTMCode'>";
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

        #endregion
        private void cmdSaveCopy_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			bool valid ;
			bool validPoa = false ;
            bool validateUcc = false;
            string debug ="";
			valid=validateEntryForm();	
			System.Data.SqlClient.SqlTransaction oTrans=null;
			oTrans=this.oCdslCon.BeginTransaction();
			eDPBOS.CDSL.CDSLCMAcct oAccount=new CDSLCMAcct();
			validPoa = validatePOADetails(ref oAccount);
            validateUcc = ValidateUCCdetails(ref oAccount);
            try
            {
				if (valid && validPoa)
				{
					bool registerOnly;
					registerOnly=this.chkRegisterOnly.Checked ;
					//eDPBOS.CDSL.CDSLCMAcct oAccount=new CDSLCMAcct();				
					#region Create/Get Account object oAccount					
					switch (this.hdnCommand.Value)
					{
						case "ADD" :
							debug= debug + "adding";
							eDPBOS.CDSL.AccountManager oAccountmanager=new AccountManager();						
							oAccountmanager.ConnCdsl=this.oCdslCon  ;	
							oAccountmanager.Transaction=oTrans;														
							debug= debug + "acct type = [" + Request.Form["lstAccntType"].ToString()+"]" ;
							int AcctType=System.Int32.Parse(Request.Form["lstAccntType"].ToString());
							debug= debug + "adding2";
							int AcctSubType=System.Int32.Parse(Request.Form["lstAcctSubType"].ToString());													
							oAccount.AccntTypeCode=AcctType ;
							oAccount.AccntSubTypeCode=AcctSubType;
							Beneficiary Holder=new Beneficiary();
							Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Name ["+this.txtHldrName.Value+"]") ;
							Holder.FirstName=this.txtHldrName.Value.Trim()  ;
							Holder.LastName=this.txtHldrLastName.Value ; 																						
							oAccount.Holder=Holder;	
							oAccount.ProductCode=System.Int32.Parse(Request.Form["lstProduct"].ToString());								
							oAccount.CategoryCode= Request.Form["lstBoCategory"].ToString();								
							Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"oAccount.CategoryCode:"+oAccount.CategoryCode.ToString());
							debug= debug + "adding4";
							format = new System.Globalization.CultureInfo("en-GB",true );  						
							Holder.DOB = (this.txtHldrDOB.Value.Trim()!="dd/mm/yyyy")?System.DateTime.Parse(this.txtHldrDOB.Value,format): DateTime.MinValue; 
							oAccount.BranchCode=this.hdnBranch.Value ; 
							break;
						case "MODIFY" :							
							oAccount.AcctID=this.hdnSelectedItem.Value ; 																
							break;										   
					}
						#endregion 								

					oAccount.ConnSys = this.oConn;
					oAccount.ConnCdsl = this.oCdslCon;
					oAccount.Transaction = oTrans;
					if(sClient_Mode =="EXST")
						oAccount.Initialise();
					else
						oAccount.InitialiseNew();

					#region populate oAccount 
					/// Account details 
					oAccount.Transaction=oTrans; 
					oAccount.AccntStmtRequirement=this.lstStmtFreq.Value ;
					if(! this.lstAccntType.Disabled )
					{
						if (Request.Form["lstAccntType"]!= null || Request.Form["lstAccntType"].Trim().Length != 0 )				
							oAccount.AccntTypeCode =  System.Int32.Parse( Request.Form["lstAccntType"].ToString());	
					}					
					if(! this.lstAcctSubType.Disabled)
					{
						if(Request.Form["lstAcctSubType"]!=null || Request.Form["lstAcctSubType"].Trim().Length != 0)
								oAccount.AccntSubTypeCode=System.Int32.Parse(Request.Form["lstAcctSubType"].ToString());	
					}					
					if(! this.lstProduct.Disabled)
					{
						if(Request.Form["lstProduct"]!=null || Request.Form["lstProduct"].Trim().Length != 0)
								oAccount.ProductCode= System.Int32.Parse(Request.Form["lstProduct"].ToString());
					}					
					if(Request.Form["lstBoCategory"] != null)
						oAccount.CategoryCode= Request.Form["lstBoCategory"].ToString();								
					oAccount.ApplicationNumber = this.txtApplicationNumber.Value ;
					oAccount.BranchCode=this.hdnBranch.Value ;							
					oAccount.CreditWithoutCnfm=this.chkWaiver.Checked ;  
					oAccount.Group=this.hdnGroup.Value;  					
					oAccount.StatementFrequncy = this.lstStmtFreq.Value ;					
					oAccount.BillRateCode =this.txtBillScheme.Value ;
					oAccount.FaxIndemnity=this.chkFaxIndemnity.Checked ;  
					if(chkIPVPerformed.Checked)
						oAccount.IPVPerformed = "Y";
					else
						oAccount.IPVPerformed = "N";
					
					if(chkIPVPerformed.Checked)
					{
						if(optActualIPV.Checked)
							oAccount.IPVType = "A";
						else if(optWebCamIPV.Checked)
							oAccount.IPVType = "W";						
					}
					else
						oAccount.IPVType = "";
						
					// Email Details
					# region EMAIL Details		
					if(lstGroup.SelectedIndex != 0)
						oAccount.GroupName		= lstGroup.Value;
					else
						oAccount.GroupName		= "";
					if(lstReportFormat.Value != "0")
						oAccount.CompressedMail = lstCompression.Value;
					else
						oAccount.CompressedMail = "N";
					if(lstReportFormat.SelectedIndex != 0)
						oAccount.ReportFormat	= lstReportFormat.Value;
					else
						oAccount.ReportFormat	= "";
					
					if(chkSignPDFDigitally.Checked)
						oAccount.SignedPDF		= "Y";
					else
						oAccount.SignedPDF		= "N";
					
					if(chkEncPDFWithPWD.Checked)
						oAccount.EncryptedPDF	= "Y";
					else
						oAccount.EncryptedPDF	= "N";
					
					# endregion
					//PMLA Account Category Details
					if (this.chkStaffAcct.Checked )
						oAccount.PMLAStaffAccount  = "Y" ;
					else 
						oAccount.PMLAStaffAccount  = "N";

					if (this.chkHouseAcct.Checked )
						oAccount.PMLAHouseAccount  = "Y" ;
					else 
						oAccount.PMLAHouseAccount  = "N";

					if (this.chkSuspBackground.Checked )
						oAccount.PMLAAcctWithSuspBackground  = "Y" ;
					else 
						oAccount.PMLAAcctWithSuspBackground  = "N";

					if (this.chkCircTrading.Checked )
						oAccount.PMLACircularTradingAccts  = "Y" ;
					else 
						oAccount.PMLACircularTradingAccts  = "N";

					if (this.chkAcctClosetoEstablishEntities.Checked )
						oAccount.PMLAEstabishedBussEntitiesAccts  = "Y" ;
					else 
						oAccount.PMLAEstabishedBussEntitiesAccts  = "N";

					if (this.chkOthers.Checked )
						oAccount.PMLAOtherAccts  = "Y" ;
					else 
						oAccount.PMLAOtherAccts  = "N";		
					oAccount.PMLARemarks  = this.txtPMLARemarks.Value;
					oAccount.IFSC = this.txtIFSC.Value;

					oAccount.LanguageCode =int.Parse(this.lstLanguageCode.Value);

					if (this.chkBoSettFlag.Checked )
						oAccount.BoSettlementFlag  = "Y" ;
					else 
						oAccount.BoSettlementFlag  = "N";	
					oAccount.EducationCode =int.Parse(this.lstHldrEducation.Value);
					
					if (this.txtFranchiseCode.Value !="" )
					{
						oAccount.FranchiseCode = this.txtFranchiseCode.Value;
					}
					else
					{
						oAccount.FranchiseCode = "";
					}

					
					ArrayList oDocuments =  new ArrayList(); 
					int docsCode= 0 ;
					foreach(ListItem document in ChklstDocumentRecieved.Items)
					{						 
						if (document.Selected)
						{
							docsCode += System.Int32.Parse(document.Value);
						}

					}
					oAccount.DocumentRecieved=docsCode;
					//oAccount.DocumentSubmitted = ;			
					//oAccount.CategoryCode = this.lstCa;				
					//oAccount.AcctID  
					//oAccount.ApplicationDate  	
					debug= debug + "2";					
					PaymentDetails oPaymentDetails=new PaymentDetails();				 
					oPaymentDetails.BankCode=this.hdnPaymentBank.Value;	
					if(this.txtCash.Value.Trim()!="")				
						oPaymentDetails.CashAmount=System.Decimal.Parse(this.txtCash.Value);
					else 
						oPaymentDetails.CashAmount=-1;
					if(this.txtChequeAmt.Value.Trim()!="")
						oPaymentDetails.ChequeAmount=System.Decimal.Parse(this.txtChequeAmt.Value);					
					else 
						oPaymentDetails.ChequeAmount=-1;					
					if(this.txtDepositAmt.Value.Trim()!="" )
						oPaymentDetails.DepositAmount=System.Decimal.Parse(this.txtDepositAmt.Value);
					else 
						oPaymentDetails.DepositAmount=-1;
					/*  payment mode												
						bank name */
					if (this.txtFees.Value.Trim()!="")
						oPaymentDetails.MemberShipFees=System.Decimal.Parse(this.txtFees.Value);					
					else 
						oPaymentDetails.MemberShipFees=-1;
					oPaymentDetails.ChequeNo=this.txtChequeNo.Value ;					
					oPaymentDetails.DepositRcptNo=this.txtDepositRcpt.Value;					
					oPaymentDetails.ReciptNumber=this.txtRcptNo.Value;					
					if (this.optBoth.Checked){oPaymentDetails.PaymentMode="B";}						
					else if(this.optCash.Checked){oPaymentDetails.PaymentMode="C";}	
					else if(this.optCheque.Checked){oPaymentDetails.PaymentMode="Q";}	
					oPaymentDetails.BankName=this.txtPaymentBankName.Value;
					oAccount.oPaymentDetails=oPaymentDetails;
					debug= debug + "3";
					Beneficiary firstHolder=new Beneficiary();  					
					firstHolder.Title=this.txtHldrTitle.Value  ;
					firstHolder.FirstName=this.txtHldrName.Value;
					firstHolder.MiddleName=this.txtHldrMiddleName.Value;
					firstHolder.TradingID = this.txtTradingId.Value ; 
					firstHolder.SecurityAccessCode
						=(this.txtSecurityAccessCode.Value.Trim()=="")?-1:System.Int32.Parse(this.txtSecurityAccessCode.Value);   
					//txtSecurityAccessCode					
					firstHolder.LastName=this.txtHldrLastName.Value;
					firstHolder.Suffix=this.txtHldrSuffx.Value;
					firstHolder.FthrHsbndName=this.txtHldrFthrHsbName.Value;
					firstHolder.PAN=this.txtHldrPAN.Value ; 
					firstHolder.EduCode=this.lstHldrEducation.Value.Trim();
					if(Request.Form["lstHldrOccupation"] != null)
						firstHolder.Occupation = Request.Form["lstHldrOccupation"].ToString().Trim();
					else 
						firstHolder.Occupation = "";
					//  Nationality code
					firstHolder.Nationality = "1";
					
					format = new System.Globalization.CultureInfo("en-GB",true );  						
					firstHolder.DOB
						=(this.txtHldrDOB.Value!="dd/mm/yyyy")?System.DateTime.Parse(this.txtHldrDOB.Value,format):System.DateTime.MinValue;   

					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"occupation Code:"+firstHolder.Occupation);
					if(Request.Form["lstHldrTaxDedStat"] != null)
						firstHolder.TDS = Request.Form["lstHldrTaxDedStat"].ToString().Trim();
					else
						firstHolder.TDS = "";
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"TDS Code:"+firstHolder.TDS);
					
					firstHolder.ITCircleWardDistrict=this.txtHldrITCrclPAN.Value; 
					firstHolder.CMID=this.txtHldrCMID.Value;	
					////
					if(chkSMSFlag.Checked)
					{
						firstHolder.SMS_FLAG = "Y";
					}
					else
					{
						firstHolder.SMS_FLAG = "N";
					}
					AccountManager acm = new AccountManager();
					acm.ConnCdsl = this.oCdslCon ;
					acm.Transaction = oTrans;
					firstHolder.CCCH=
						(this.txtHldrCCID.Value.Trim()!="")?System.Int32.Parse(this.txtHldrCCID.Value):System.Int32.Parse(acm.getCCID(firstHolder.CMID,this.lstHldrStockEx.Value));
					Trace.Warn ("ACM error " + acm.GetLastError());
					Trace.Warn ("CCCH " + firstHolder.CCCH);

					firstHolder.StockExchange=(this.lstHldrStockEx.Value=="")?-1:System.Int32.Parse(this.lstHldrStockEx.Value);
					firstHolder.SEBIRegistration=txtHldrSEBIRegNo.Value ;
					ContactInfo CrrAddress= new ContactInfo();
					/// correspondance 
					CrrAddress.ContactPerson = this.txtCCntPerson.Value;
					CrrAddress.Address1 = this.txtCAddress1.Value;
					CrrAddress.Address2 = this.txtCAddress2.Value;
					CrrAddress.Address3 = this.txtCAddress3.Value;
					CrrAddress.Address4 = this.ddlNRILState.SelectedValue;
                    //added by kiran
                    CrrAddress.CitySeqNo = this.hdnNRILCitySeqNo.Value;
                    CrrAddress.StateISOCode = this.hdnNRILStateIsoCode.Value;
                    //end


                    //added on 31-10-2006


                    CrrAddress.Country= this.txtCAddress5.Value;
                   

                    if (txtCAddress5.Value.ToUpper() == "INDIA")
                    {
                        CrrAddress.State = this.ddlNRILState.SelectedValue.Trim();
                    }
                    else
                    {
                        CrrAddress.State = this.txtNRILState.Value;
                    }
                    if (this.txtCAddress5.Value.Trim().ToUpper() == "INDIA")
                    {
                        CrrAddress.CountryCodeISO = "IN";
                    }
                    else
                    {
                        CrrAddress.CountryCodeISO = this.hdnNRILocalCountryISOCode.Value.Trim();
                    }


                    //end 31-10-2006
                    CrrAddress.PIN = this.txtCPIN.Value ;
					CrrAddress.Phone=this.txtCPhone.Value; 
					CrrAddress.Fax =this.txtCFAX.Value ;
					CrrAddress.email =this.txtCE_mail.Value; 
					firstHolder.CrrpAddress=CrrAddress;						

					ContactInfo HolderAddress=new ContactInfo(); 						
					HolderAddress.Address1=this.txtHldrAddress1.Value;
					HolderAddress.Address2=this.txtHldrAddress2.Value;
					HolderAddress.Address3=this.txtHldrAddress3.Value;										
					HolderAddress.City=this.txtHldrCity.Value;

                    if (txtHldrCountry.Value.ToUpper() == "INDIA")
                    {
                        HolderAddress.State = this.ddlCorpState.SelectedValue.Trim();
                    }
                    else
                    {
                        HolderAddress.State = this.txtCorpState.Value;
                    }

                   // HolderAddress.State=this.ddlCorpState.SelectedValue;
                    //added by kiran
                    HolderAddress.CitySeqNo = this.hdnFirstHoldCitySeqNo.Value;
                    HolderAddress.StateISOCode = this.hdnFirstHoldStateIsoCode.Value;

                    HolderAddress.PriMobileISD = this.txtISDCode.Value.Trim();
                    HolderAddress.SecPhoneISD = this.txtSecPhISDCode.Value.Trim();
                  
                    //HolderAddress.Country=this.txtHldrCountry.Value;
                    HolderAddress.Country = this.txtHldrCountry.Value.Trim();
                    
                    if (this.txtHldrCountry.Value.Trim().ToUpper() == "INDIA")
                    {
                        HolderAddress.CountryCodeISO = "IN";
                    }
                    else
                    {
                        HolderAddress.CountryCodeISO = this.hdnFirstHolderCountryISOCode.Value.Trim();
                    }

                    HolderAddress.PhoneInd= this.lstHldrPriPhoneInd.Value.ToString().Trim();
					HolderAddress.Phone=this.txtHldrPriPhone.Value.ToString().Trim() ;
					HolderAddress.AddPhone = this.txtHldrAddPhone.Value.Trim();
					HolderAddress.AltPhoneInd=this.lstHldrSecPhoneInd.Value.ToString().Trim();
					HolderAddress.AltPhone=this.txtHldrSecPhone.Value.ToString().Trim();
					HolderAddress.email=this.txtHldrEmail.Value;
					HolderAddress.PIN=this.txtHldrPIN.Value;	
					HolderAddress.Fax=this.txtHldrFAX.Value;  
					firstHolder.Address=HolderAddress ;														
					
					firstHolder.TradingID = this.txtTradingId.Value.Trim();

					debug= debug + "4";
					oAccount.Holder=firstHolder;										
					/// Guardian details 
					//oAccount.Guardian ;	
					Beneficiary SecondHolder=new Beneficiary();  					
					SecondHolder.Title=this.txtSecHldrTitle.Value  ;
					SecondHolder.FirstName=this.txtSecHldrName.Value;
					SecondHolder.MiddleName=this.txtSecHldrMidName.Value;
					SecondHolder.LastName=this.txtSecHldrLstName.Value;
					SecondHolder.Suffix=this.txtSecHldrSuffx.Value;
					SecondHolder.FthrHsbndName=this.txtSecHldrFHName.Value;
					SecondHolder.PAN=this.txtSecHldrPAN.Value ; 
					SecondHolder.ITCircleWardDistrict=this.txtSecHldrCW.Value;   
					oAccount.SecondHolder=SecondHolder;	
					// third Hoilder
					debug= debug + "5";
					Beneficiary ThirdHolder=new Beneficiary();  					
					ThirdHolder.Title=this.txtTrdHldrTitle.Value  ;
					ThirdHolder.FirstName=this.txtTrdHldrName.Value;
					ThirdHolder.MiddleName=this.txtTrdHldrMidName.Value;
					ThirdHolder.LastName=this.txtTrdHldrLstName.Value;
					ThirdHolder.Suffix=this.txtTrdHldrSuffx.Value;
					ThirdHolder.FthrHsbndName=this.txtTrdHldrFHName.Value;
					ThirdHolder.PAN=this.txtTrdHldrPAN.Value ; 		
					ThirdHolder.ITCircleWardDistrict=this.txtTrdHldrCW.Value;   								
					oAccount.ThirdHolder=ThirdHolder;										
					
					POAHolder oPOAHldr  = new POAHolder();
					oPOAHldr.AccntOperator= this.chkPOAOperateAcct.Checked;
					oPOAHldr.GpaBpa=(this.optPOABPA.Checked)?"G":"B";
					format = new System.Globalization.CultureInfo("en-GB",true ); 
					oPOAHldr.EffectiveFrom=						
						(this.txtPOAFromDate.Value=="dd/mm/yyyy")?System.DateTime.MinValue:System.DateTime.Parse(this.txtPOAFromDate.Value,format);
					oPOAHldr.EffectiveTo=					
						(this.txtPOAToDate.Value=="dd/mm/yyyy")?System.DateTime.MinValue:System.DateTime.Parse(this.txtPOAToDate.Value,format);
					oPOAHldr.Title = this.txtPOATitle.Value;
					oPOAHldr.SetupDate= (txtPOASetUpdate.Value.Equals("dd/mm/yyyy")) ? System.DateTime.MinValue : System.DateTime.Parse(this.txtPOASetUpdate.Value,format);
					oPOAHldr.FirstName=this.txtPOAFirstName.Value;
					oPOAHldr.MiddleName=this.txtPOAMiddleName.Value;
					oPOAHldr.LastName=this.txtPOALastName.Value;
					oPOAHldr.FthrHsbndName=this.txtPOAFHName.Value;  
					oPOAHldr.Suffix=this.txtPOASuffix.Value;
					oPOAHldr.PAN=this.txtPOAPANGIR.Value;
					
					oPOAHldr.ITCircleWardDistrict=this.txtPOAITCrWard.Value; 
					oPOAHldr.Remark=this.txtPOARemark.Value; 
					ContactInfo  oPOAAddress = new ContactInfo(); 
					oPOAAddress.Address1 = this.txtPOAAddesss1.Value;
					oPOAAddress.Address2 =this.txtPOAAddesss2.Value;
					oPOAAddress.Address3= this.txtPOAAddesss3.Value;
					oPOAAddress.PhoneInd=this.lstPOAPriPhInd.Value;
					oPOAAddress.Phone=this.txtPOAPriPh.Value;  
					debug= debug + "1A";
					oPOAAddress.AltPhoneInd=this.lstPOAAltPhInd.Value;
					oPOAAddress.AltPhone=this.txtPOAAltPh.Value;
					oPOAAddress.City = this.txtPOACity.Value;
					oPOAAddress.State= this.txtPOAState.Value;
					oPOAAddress.PIN= this.txtPOAPIN.Value;
					oPOAAddress.Country = this.txtPOACountry.Value;
					oPOAAddress.Fax=this.txtPOAFAX.Value;
					oPOAAddress.email= this.txtPOAEmail.Value;
					oPOAAddress.usertext1=this.txtPOAUsrTxt1.Value;
					debug= debug + "1B";
					oPOAAddress.usertext2=this.txtPOAUsrTxt2.Value ;
					oPOAAddress.usertext3=
						(this.txtPOAUsrTxt3.Value!="")?System.Int32.Parse(this.txtPOAUsrTxt3.Value):-1 ;
					oPOAHldr.Address = oPOAAddress ;
					oAccount.POAholder= oPOAHldr;
					// Added By jigar on 09-June  zzzz
					//start
					///Divident Bank Details 															
					BankAccount dividentBank=new CDSL.BankAccount();  
					dividentBank.BankCode = this.txtDivBankCode.Value.Trim();
					dividentBank.AccountNumber=this.txtDivBankAccntNo.Value.Trim();
					dividentBank.AccountType=this.lstDivBankAcctType.Value.Trim();
					dividentBank.Currency=this.lstDivBankCurrency.Value.Trim();
					dividentBank.ECS=this.chkDivBankECS.Checked ;
					oAccount.Holder.DividentBankAccnt=dividentBank;
					//end
					/// Charges Bank details 
					BankAccount chargesBank=new BankAccount();  
					chargesBank.AccountNumber=this.txtChrBankAccntNo.Value;
					chargesBank.BankCode=this.txtChrBankCode.Value;
					chargesBank.BranchCode=this.txtChrBankCode.Value;
					chargesBank.AccountType=this.lstChrBankAccntType.Value;
					chargesBank.MICR=this.txtChrBankMICR.Value;				
					oAccount.Holder.ChargeBankAccnt=chargesBank;
					// Signatory Details
					#region //SIGNATORY
					oAccount.ClientSignatories = new ArrayList();  	
					char[] delemiter = new char[1] {','};

					if (Request.Form["txtReference"]!=null )
					{
						for (int i =0 ; i < Request.Form["txtReference"].Split(delemiter).Length   ; i++ ) 
						{					
							ClientSignatory oSignatory = new ClientSignatory();
							//change the line so that it will start with digit 2 and not from zero
							//oSignatory.Number  = i ;
							oSignatory.Number  = i+1 ;
							oSignatory.AcctId = oAccount.AcctID ;
							oSignatory.Reference = Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";",",");

							if(Request.Form["txtSignatoryName"] != null)
								oSignatory.Name = Request.Form["txtSignatoryName"].Split(delemiter)[i].ToString().Replace(";",",");
                            if(Request.Form["txtSignatoryMidname"] != null)
                            oSignatory.MidName = Request.Form["txtSignatoryMidname"].Split(delemiter)[i].ToString().Replace(";", ",");
                            if(Request.Form["txtSignatoryLastname"] != null)
                            oSignatory.LastName = Request.Form["txtSignatoryLastname"].Split(delemiter)[i].ToString().Replace(";", ",");

							if(Request.Form["txtCategoryValue"] != null)
								oSignatory.Indicator = System.Int32.Parse( Request.Form["txtCategoryValue"].Split(delemiter)[i].ToString () );

                            if (Request.Form["txtAadhar"] != null)
                            oSignatory.Aadhar = Request.Form["txtAadhar"].Split(delemiter)[i].ToString().Replace(";", ",");

                            if (Request.Form["txtIsAadharverifyValue"] != null)
                            oSignatory.IsAadharVerified = Request.Form["txtIsAadharverifyValue"].Split(delemiter)[i].ToString().Replace(";", ",");

							oAccount.ClientSignatories.Add(oSignatory);
						}
						Session["ClientSigDetails"] = oAccount.ClientSignatories; 
					}
					#endregion

					# endregion 					
					# region  Account status code					
					int status = -1;
					status = oAccount.GetTransactionStatus();
                    
					if(this.chkRegisterOnly.Checked)					
					{
						oAccount.StatusCode= AccountManager.STATE_REGISTERED_AT_BO;						
					}
					else if (status==AccountManager.STATE_REGISTERED_AT_BO)
					{
						oAccount.StatusCode = AccountManager.STATE_CAPTURED_AT_BO;
					}
					else if (status==AccountManager.CAPTURED_AT_DPM)
					{
						oAccount.StatusCode = AccountManager.MODIFIED;					
					}
					else if(status == AccountManager.REJECTED_BY_DPM_IMPORT)
					{
						oAccount.StatusCode = AccountManager.REJECTED_BY_DPM_IMPORT;
					}				
					else if (status ==AccountManager.CAPTURED_AT_DPM)
					{
						oAccount.StatusCode = AccountManager.MODIFIED;
					}
					else if (status ==AccountManager.CANCELLED_AT_BO)
					{
						oAccount.StatusCode = AccountManager.STATE_CAPTURED_AT_BO;
					}
					else 
					{
						oAccount.StatusCode = status  ;
					}												
					//STATE_CAPTURED_AT_BO
					//MODIFIED 

					# endregion 
					oAccount.Transaction=oTrans;					
					debug = debug + "[session user name "+oUserSession.UserId.Trim()+"]";

					//Added on 14-11 
					//Reason: To aviod updating ENTRY_BY field in database in MODIFY Mode
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"hdnCommand.Value :"+this.hdnCommand.Value);
					string OpId = "";
					OpId = hdnCommand.Value.Trim();
					oAccount.OpId = OpId.Trim();
					oAccount.Client_Mode = sClient_Mode;

					oAccount.BSDA = chkBSDA.Checked ? "Y" : "N";
					oAccount.RGESS = chkRGESS.Checked ? "Y" : "N";
					oAccount.AnnualReportFlag = lstAnnualReportFlag.Value; 
					oAccount.PledgeSIFlag = chkStandingPledge.Checked ? "Y" : "N";
					oAccount.EmailRTA = chkEmailRTA.Checked ? "Y" : "N";
					oAccount.AadharIdFirstHolder = txtAadharIdFirstHolder.Value;
					oAccount.CustIdFirstHolder = txtCustIdFirstHolder.Value;
					oAccount.DATE_OF_RECEIPT=DateTime.Parse(txtReceiptDate.Value.Trim(),new System.Globalization.CultureInfo("en-GB"));						
					oAccount.CUSTODIAN_EMAIL=txtCustodianEmailId.Value.Trim();
                    oAccount.GSTINNo = txtGSTINNo.Value.Trim();
                    oAccount.KYCRefNo = txtKYCRefNo1.Value.Trim();

					DataSet dsValidatedAcctDetails = null;
					if (oAccount.Update(oUserSession.UserId.Trim(),ref dsValidatedAcctDetails))
					{		
						if(sClient_Mode=="NEW")
						{
							if(dsValidatedAcctDetails != null && dsValidatedAcctDetails.Tables.Count == 2 && dsValidatedAcctDetails.Tables[0].Rows.Count != 0)
								oAccount.AcctID = Convert.ToString(dsValidatedAcctDetails.Tables[0].Rows[0]["ACCT_ID"]);

							status = oAccount.GetTransactionStatusNew();
						}
						else
							status = oAccount.GetTransactionStatus();

						if(this.chkRegisterOnly.Checked) 
						{
							oAccount.SetStatus(AccountManager.STATE_REGISTERED_AT_BO);
							this.lblStatus.Text =  "Registered [" + oAccount.AcctID +"]"; 
						}
						else if (status == AccountManager.STATE_REGISTERED_AT_BO)
						{
							oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
							this.lblStatus.Text =  "Captured ["+oAccount.AcctID +"]"; 
						}
						else if (status == AccountManager.CAPTURED_AT_DPM)
						{
							oAccount.SetStatus(AccountManager.MODIFIED);	
							this.lblStatus.Text =  "Modified ["+oAccount.AcctID +"]"; 
						}
						else if (status == AccountManager.CANCELLED_AT_BO )
						{
							oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
							this.lblStatus.Text =  "[Modified  "+oAccount.AcctID +"]"; 
						}
						oTrans.Commit();    
						this.hdnCommand.Value   = "MODIFY";										
						this.hdnSelectedItem.Value  = oAccount.AcctID;						
						this.lblMsg.Text= "Information saved ["+oAccount.AcctID+"]";
						string sScriptHtml = "<script> alert('Information saved successfully["+oAccount.AcctID+"]')</script>";					
						this.RegisterClientScriptBlock("script",sScriptHtml); 								

						this.chkWarnings.Style["display"] = "none";
						this.lblWarnigs.Style["display"] = "none";
						this.chkWarnings.Checked = false;

						fillForm(this.hdnSelectedItem.Value);			
					}
					else
					{
						oTrans.Rollback();
						this.lblWarnigs.Style["display"] = "none";

						if(dsValidatedAcctDetails != null && dsValidatedAcctDetails.Tables.Count == 2 && dsValidatedAcctDetails.Tables[1].Rows.Count != 0)
						{
							foreach(DataRow row in dsValidatedAcctDetails.Tables[1].Rows)
								populateErrorTable(Convert.ToString(row["VALIDATION_MESSAGE"]));

							this.lblMsg.Text = "[Form not valid, check Validation summary]";
							this.RegisterClientScriptBlock("","<script> \n bServerError = true;\n alert('"+this.lblMsg.Text+"')</script>");
						}
						fillForm(this.hdnSelectedItem.Value.Trim());

                        AddUcc(oAccount);

                    }
                }
				else
				{				
					this.lblMsg.Text = "[Form not valid, check Validation summary]"; 											
					string sScriptHtml="";
					sScriptHtml = "<script> \n bServerError = true;\n alert('"+this.lblMsg.Text+"')</script>";
					this.RegisterClientScriptBlock("script",sScriptHtml); 

					// Show POA Holder signatory details.
					// Start.
					if(oAccount.Signatories != null)
					{
						int iPOACount = 0;
						foreach (POAHolderDetails  oPOAHolders in oAccount.Signatories)
						{
							iPOACount += 1;

							// Create Table Cells.
							System.Web.UI.HtmlControls.HtmlTableCell newCell0 =  new HtmlTableCell();					   
							System.Web.UI.HtmlControls.HtmlTableCell newCell1 =  new HtmlTableCell();					   
							System.Web.UI.HtmlControls.HtmlTableCell newCell2 =  new HtmlTableCell();					   
							System.Web.UI.HtmlControls.HtmlTableCell newCell3 =  new HtmlTableCell();					   
							System.Web.UI.HtmlControls.HtmlTableCell newCell4 =  new HtmlTableCell();					   
							System.Web.UI.HtmlControls.HtmlTableCell newCell5 =  new HtmlTableCell();					   
							System.Web.UI.HtmlControls.HtmlTableCell newCell6 =  new HtmlTableCell();					   
							System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();				
			
							System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();	

							string sEffectiveFrom = "dd/mm/yyyy";
							string sEffectiveTo = "dd/mm/yyyy";

							if(oPOAHolders.EffectiveFrom != DateTime.MinValue)  
								sEffectiveFrom = oPOAHolders.EffectiveFrom.ToString("dd/MM/yyyy");

							if(oPOAHolders.EffectiveTo != DateTime.MinValue)  
								sEffectiveTo = oPOAHolders.EffectiveTo.ToString("dd/MM/yyyy");
					
							if(hdnCommand.Value !="MODIFY" && hdnCommand.Value !="ADD")
							{
								if(oPOAHolders.HolderIndicator =="1")
									newCell0.InnerHtml = "<select disabled ='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";
								else if(oPOAHolders.HolderIndicator =="2")
									newCell0.InnerHtml = "<select disabled ='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";
								else if(oPOAHolders.HolderIndicator =="3")
									newCell0.InnerHtml = "<select disabled ='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'selected>3rd Holder</option></select>";
								newRow.Cells.Add(newCell0);

								if(oPOAHolders.GpaBpa =="G")
									newCell1.InnerHtml = "<select disabled ='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' selected>General POA</option><option value='B' >Bank POA</option></select>";		
								else if(oPOAHolders.GpaBpa =="B")
									newCell1.InnerHtml = "<select disabled ='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' >General POA</option><option value='B'selected>Bank POA</option></select>";		

								newRow.Cells.Add(newCell1);	
	
								this.tblSignatories.Rows.Add( newRow );
								string rowId  = newRow.UniqueID ;
								newRow.ID = rowId ;

								newCell2.InnerHtml = "<INPUT disabled ='true' MaxLength='16' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtPoaId" + iPOACount.ToString() + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '"+ oPOAHolders.POAId +"'>&nbsp;<INPUT disabled ='true' onclick='cmdPOAHelpList_OnClick(" + iPOACount.ToString() + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";		
								newRow.Cells.Add(newCell2);		
								newCell3.InnerHtml = "<INPUT disabled ='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveFrom + "'>";		
								newRow.Cells.Add(newCell3);	
								newCell4.InnerHtml = "<INPUT disabled ='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveTo + "' >";		
								newRow.Cells.Add(newCell4);	
								newCell5.InnerHtml = "<INPUT disabled ='true' MaxLength='50' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtUserTxt1' name = 'txtUserTxt1' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAHolders.Remarks + " ' >";		
								newRow.Cells.Add(newCell5);
	
								newCell6.InnerHtml = "<INPUT disabled ='true' class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick("+ rowId +")' type='button' value='-' name='cmdRemoveSignatory'>";	
								newRow.Cells.Add(newCell6);
	
								this.cmdAddSignatory.Disabled = true;
							}
							else
							{
								if(oPOAHolders.HolderIndicator =="1")
									newCell0.InnerHtml = "<select enabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";
								else if(oPOAHolders.HolderIndicator =="2")
									newCell0.InnerHtml = "<select enabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";
								else if(oPOAHolders.HolderIndicator =="3")
									newCell0.InnerHtml = "<select enabled='true' name='lstHolderNo' id='lstHolderNo' ><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'selected>3rd Holder</option></select>";
								newRow.Cells.Add(newCell0);

								if(oPOAHolders.GpaBpa =="G")
									newCell1.InnerHtml = "<select enabled='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' selected>General POA</option><option value='B' >Bank POA</option></select>";		
								else if(oPOAHolders.GpaBpa =="B")
									newCell1.InnerHtml = "<select enabled='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' >General POA</option><option value='B'selected>Bank POA</option></select>";		

								newRow.Cells.Add(newCell1);	
	
								this.tblSignatories.Rows.Add( newRow );
								string rowId  = newRow.UniqueID ;
								newRow.ID = rowId ;

								newCell2.InnerHtml = "<INPUT  enabled='true' MaxLength='16' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtPoaId" + iPOACount.ToString() + "' name = 'txtPoaId' style='WIDTH: 100px; HEIGHT: 20px' type='text' size='19' value = '"+ oPOAHolders.POAId +"'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick(" + iPOACount.ToString() + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";		
								newRow.Cells.Add(newCell2);		
								newCell3.InnerHtml = "<INPUT   enabled='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveFrom + "'>";		
								newRow.Cells.Add(newCell3);	
								newCell4.InnerHtml = "<INPUT   enabled='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveTo + "' >";		
								newRow.Cells.Add(newCell4);	
								newCell5.InnerHtml = "<INPUT   enabled='true' MaxLength='50' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtUserTxt1' name = 'txtUserTxt1' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAHolders.Remarks + " ' >";		
								newRow.Cells.Add(newCell5);
	
								newCell6.InnerHtml = "<INPUT  enabled='true' class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick("+ rowId +")' type='button' value='-' name='cmdRemoveSignatory'>";	
								newRow.Cells.Add(newCell6);		
							}
									
						}	
					}
                    // End.
                    AddUcc(oAccount);
                    // Client signatories.				
                    oAccount.ClientSignatories = new ArrayList();
					Trace.Warn("Signatory Details Retrival");

					char[] delemiter = new char[1] {','};

					if (Request.Form["txtReference"]!=null )
					{
						for (int i =0 ; i < Request.Form["txtReference"].Split(delemiter).Length   ; i++ ) 
						{														  
						
							ClientSignatory oSignatory1  = new ClientSignatory();						
							oSignatory1.Number  = i+2;
							oSignatory1.Indicator  =  System.Int32.Parse( Request.Form["txtCategoryValue"].Split(delemiter)[i].ToString() ) ;						
							oSignatory1.Reference =		Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";",",")    ;
							
							if(Request.Form["txtSignatoryName"] != null)
								oSignatory1.Name = Request.Form["txtSignatoryName"].Split(delemiter)[i].ToString().Replace(";",",");
                            if (Request.Form["txtSignatoryMidname"] != null)
                                oSignatory1.MidName = Request.Form["txtSignatoryMidname"].Split(delemiter)[i].ToString().Replace(";", ",");
                            if (Request.Form["txtSignatoryLastname"] != null)
                                oSignatory1.LastName = Request.Form["txtSignatoryLastname"].Split(delemiter)[i].ToString().Replace(";", ",");

                            oAccount.ClientSignatories.Add(oSignatory1);						
						}
					}

					foreach (ClientSignatory oSignatory in oAccount.ClientSignatories)
					{
						System.Web.UI.HtmlControls.HtmlTableCell newCell0 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell1 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell2 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell3 =  new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell7 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell8 = new HtmlTableCell();

                        System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();				
						System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();								
			
						newCell0.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"NUMBER\",\"!*@#$%^\")' id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ oSignatory.Reference +"' >";				
						newRow.Cells.Add(newCell0);

						newCell1.InnerHtml = "<INPUT MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryName' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '"+ oSignatory.Name +"'>";								
						newRow.Cells.Add (newCell1) ;

                        newCell2.InnerHtml = "<INPUT MaxLength='20' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryMidname' class = 'inputText' name = 'txtSignatoryMidname' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.MidName + "'>";
                        newRow.Cells.Add(newCell2);

                        newCell3.InnerHtml = "<INPUT MaxLength='20' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryLastname' class = 'inputText' name = 'txtSignatoryLastname' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.LastName + "'>";
                        newRow.Cells.Add(newCell3);

                        string strIndicator = "";
			
						switch (oSignatory.Indicator)
						{
							case 1 :
								strIndicator = "1st Holder";
								break;
							case 2:
								strIndicator = "2nd Holder";
								break;
							case 3 :
								strIndicator = "3rd Holder";
								break;	
							case 11 :
								strIndicator = "1st Holder Authorised signatory";
								break;
							case 12:
								strIndicator = "2nd  Holder Authorised signatory ";
								break;
							case 13 :
								strIndicator = "3rd Holder Authorised signatory";
								break;									
						}
						this.tblSignatoriesDtls.Rows.Add( newRow );
						string rowId  = newRow.UniqueID ;
						newRow.ID = rowId ;
						newCell4.InnerHtml = "<INPUT class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '"+ strIndicator +"'>"
							+ "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '"+oSignatory.Indicator +"' >";									
						newRow.Cells.Add (newCell4) ;
						newCell5.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveClientSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveClientSignatory_onClick("
							+ rowId
							+")' type='button' value='-' name='cmdRemoveClientSignatory'>" ;				
						newRow.Cells.Add (newCell5) ;
								
					}	
										
				}
			}
			catch(Exception ex)
			{
				oTrans.Rollback();
				this.lblWarnigs.Style["display"] = "none";
				this.lblMsg.Text = "[Error populating client ]" + ex.Message + "[Debug info]"+ debug ; 				
				string sScriptHtml = "<script> alert('"+this.lblMsg.Text+"')</script>";					
				fillForm(this.hdnSelectedItem.Value.Trim());
			}              
	}			

		private void cmdUserAccount_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			Server.Transfer("CLI_Search.aspx",false);		
		}

		private void cmdAddNew_Click(object sender, System.EventArgs e)
		{ 			
			Response.Redirect("CLI_CMAcct.aspx?DBOP_ID=ADD");		
		}

		private void cmdSaveDefaultValues_ServerClick(object sender, System.EventArgs e)
		{
			string strDefValXml = System.Web.HttpUtility.UrlDecode(hdnDefaultValuesXml.Value.ToString());
			string file =  Request.PhysicalApplicationPath + "CDSL/Resources/XML/DefaultValues.xml";
			XmlDocument doc = new XmlDocument();
			doc.Load(file);
			XmlNodeList node = doc.GetElementsByTagName("CLI_CMAcct");
			node[0].InnerXml = strDefValXml;
			WriteXml(doc,file);
			this.RegisterClientScriptBlock("showmsg","<script>alert('Defaults Set Successfully');</script>");
		}

		public static void WriteXml( XmlDocument doc,string file)
		{
			XmlTextWriter writer = new XmlTextWriter(file,System.Text.Encoding.UTF8);
			writer.Formatting = Formatting.Indented;
			doc.WriteTo(writer);
			writer.Flush();
			writer.Close();
		}

		private void cmdViewreport_ServerClick(object sender, System.EventArgs e)
		{
			try
			{
				if (bSessionExpired) return;
				ShowReport();//pdf
			}
			catch(Exception ex)
			{
				string sMsg="Report not Generated";
				sMsg = "<script> alert(\""+ ex.Message +"\") </script>" ;					
				Page.RegisterClientScriptBlock("Script" ,sMsg) ;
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
				string Cur_Time = System.DateTime.Now.ToString("yyyyMMddHHmmssms") ;
				
				string RPT_DIR = Application["RPT_FILES_PATH"].ToString();
				//string TxtFilePath= RPT_DIR + "Transaction_"+ Cur_Time + this.oUserSession.SessionId.ToString().Trim() + ".txt";
				string sExportType;	
				CrystalReportManager oCRMngr = new CrystalReportManager();
				Report RptStatTrans; 
				
				string xml1 = "";
				xml1 = System.Web.HttpUtility.UrlDecode(RptXml.Value.ToString());
				xml1=xml1.Replace("&","and");
				XmlDocument xmlDoc = new XmlDocument();
					
				xmlDoc.LoadXml(xml1);
				XmlNodeList xmlNodeList ;
				
				string sRptName="";

				xmlNodeList = xmlDoc.GetElementsByTagName("REPORT");  
				sRptName=xmlNodeList[0].Attributes["RPTNAME"].Value.ToString();  
				RptStatTrans = new Report(Server.MapPath("../CDSL/Resources/RPT/"+sRptName));	
				
				//Set Values
				sUserId= "eDPBOS_" + oUserSession.UserId.Trim().ToUpper();
				sPwd = Util.Encrypt(sUserId);
				
				sExportType=xmlNodeList[0].Attributes["EXPORTTYPE"].Value.ToString();  
				
				ParameterFieldDefinitions crParameterFieldDefinitions; 
				ParameterFieldDefinition crParameterFieldDefinition; 
				ParameterValues crParameterValues;
				ParameterDiscreteValue crParameterDiscreteValue;
				crParameterFieldDefinitions = RptStatTrans.DataDefinition.ParameterFields;
		
				xmlNodeList = xmlDoc.GetElementsByTagName("PARAM");  
				foreach(XmlNode xmlNode in xmlNodeList)
				{
					crParameterFieldDefinition = crParameterFieldDefinitions[xmlNode.Attributes["NAME"].Value.ToString()];
					crParameterValues = crParameterFieldDefinition.CurrentValues;
					crParameterDiscreteValue = new ParameterDiscreteValue();
					
					if(xmlNode.Attributes["TYPE"].Value.ToString()=="INT")
					{
						if(xmlNode.Attributes["VALUE"].Value.ToString().ToUpper()=="NULL")
						{
							crParameterDiscreteValue.Value = null;
						}
						else
						{
							crParameterDiscreteValue.Value = System.Int64.Parse(xmlNode.Attributes["VALUE"].Value.ToString());
						}
					}
					else if(xmlNode.Attributes["TYPE"].Value.ToString()=="DECIMAL")
					{
						if(xmlNode.Attributes["VALUE"].Value.ToString().ToUpper()=="NULL")
						{
							crParameterDiscreteValue.Value = null;
						}
						else
						{
							crParameterDiscreteValue.Value = System.Decimal.Parse(xmlNode.Attributes["VALUE"].Value.ToString());
						}
					}
                    
					else if(xmlNode.Attributes["TYPE"].Value.ToString()=="FLOAT")
					{
						if(xmlNode.Attributes["VALUE"].Value.ToString().ToUpper()=="NULL")
						{
							crParameterDiscreteValue.Value = null;
						}
						else
						{ 
							crParameterDiscreteValue.Value = System.Decimal.Parse(xmlNode.Attributes["VALUE"].Value.ToString());
						}
					}

					else if(xmlNode.Attributes["TYPE"].Value.ToString()=="BOOLEAN")
					{
						if(xmlNode.Attributes["VALUE"].Value.ToString().ToUpper()=="T")
						{
							crParameterDiscreteValue.Value = true;
						}
						else
						{
							crParameterDiscreteValue.Value = false;
						}
					}
					else if(xmlNode.Attributes["TYPE"].Value.ToString()=="DATETIME")
					{
						if(xmlNode.Attributes["VALUE"].Value.ToString().ToUpper()=="NULL")
						{
							crParameterDiscreteValue.Value = null;
						}
						else
						{
							crParameterDiscreteValue.Value =DateTime.Parse(xmlNode.Attributes["VALUE"].Value.ToString(),format);
						}
					}
					else if(xmlNode.Attributes["TYPE"].Value.ToString()=="DATETIMEVAR")
					{
						if(xmlNode.Attributes["VALUE"].Value.ToString().ToUpper()=="NULL")
						{
							crParameterDiscreteValue.Value = null;
						}
						else
						{
							crParameterDiscreteValue.Value = DateTime.Parse(xmlNode.Attributes["VALUE"].Value.ToString(),format).ToString("yyyy-MM-dd");
						}
					}
					else
					{
						if(xmlNode.Attributes["VALUE"].Value.ToString().ToUpper()=="NULL")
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
				foreach(XmlNode xmlNode in xmlNodeList)
				{
					RptStatTrans.DataDefinition.FormulaFields[xmlNode.Attributes["NAME"].Value.ToString()].Text = "'" + xmlNode.Attributes["VALUE"].Value.ToString() + "'";
				}
				
			
				string RPT_DIRn = Application["RPT_FILES_PATH"].ToString();
				string PdfFilePath= "";

				PdfFilePath = RPT_DIRn;
				oCRMngr = new CrystalReportManager(); 
				
				eDPBOS.ConnectionManager oCdslConnMngr = new eDPBOS.ConnectionManager(Application["CDSL_DB_SERVER"].ToString() 
					,Application["CDSL_DATABASE"].ToString() );
				
				oCRMngr.CDSLDataConnection = oCdslConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());
				if(!oCRMngr.GenerateCrystalReports(RptStatTrans,sExportType.ToString(),sUserId,sPwd,ref PdfFilePath) )
				{
					lblMsg.Text = oCRMngr.LastError; 
				}
				//string sMsg = "<script> alert(\""+this.lblMessage.Text+"\") </script>" ;					
				//Page.RegisterClientScriptBlock("Script" ,sMsg) ;
				xmlNodeList = xmlDoc.GetElementsByTagName("DISPLAYSETTING");  
				string DisplayType="";
				DisplayType=xmlNodeList[0].Attributes["TYPE"].Value.ToString();  ;
				
				if(DisplayType.ToUpper()=="DOWNLOAD")
				{
					string VIEW_DIR=Application["VIEW_RPT_FILES_PATH"].ToString();
					string ViewFilePath = PdfFilePath ;//VIEW_DIR+"Transaction_"+ Cur_Time + this.oUserSession.SessionId.ToString().Trim() + ".txt";
					ViewFilePath = ViewFilePath.Replace(RPT_DIRn,VIEW_DIR);
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"New window call for download","<script>var vNewWindow = window.open(''); vNewWindow.document.write('<a href=\""+ ViewFilePath +"\">Click to download report</a>');</script>"); 
					this.RegisterClientScriptBlock("","<script>var vNewWindow = window.open(''); vNewWindow.document.write('<a href=\""+ ViewFilePath +"\">Click to download report</a>');</script>"); 						
				}
				else
				{
					string VIEW_DIR=Application["VIEW_RPT_FILES_PATH"].ToString();
					string ViewFilePath = PdfFilePath ;//VIEW_DIR+"Transaction_"+ Cur_Time + this.oUserSession.SessionId.ToString().Trim() + ".txt";
					ViewFilePath = ViewFilePath.Replace(RPT_DIRn,VIEW_DIR);
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Virtual path for PDF view option",ViewFilePath); 
					this.RegisterClientScriptBlock("","<script>window.open('" + ViewFilePath + "');</script>"); 						
				}
								
			}
			catch(Exception ex)
			{
				string sMsg="Report not Generated";
				sMsg = "<script> alert(\""+ ex.Message +"\") </script>" ;					
				Page.RegisterClientScriptBlock("Script" ,sMsg) ;
			}
		
		}
		
	}	
}
