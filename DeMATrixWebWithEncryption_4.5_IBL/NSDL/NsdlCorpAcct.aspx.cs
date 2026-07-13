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
using System.Xml; 
using System.Collections.Specialized;    
using eDPBOS.NSDL; 
using CrystalDecisions.Shared;
using CrystalDecisions.ReportSource;
using CrystalDecisions.CrystalReports.Engine;
using eDPBOS.NSDL.Resources.RPT; 
using System.Data.SqlClient;


namespace eDPBOS.NSDL
{
	/// <summary>
	/// Summary description for NsdlCorpAcct.
	/// </summary>
	public class NsdlCorpAcct : System.Web.UI.Page
	{
		#region Private/Protected variables

		protected System.Web.UI.WebControls.TextBox txtSecHolderName;
		protected System.Web.UI.WebControls.TextBox txtTrdHolderName;
		protected System.Web.UI.WebControls.TextBox txtLAddress1;
		protected System.Web.UI.WebControls.TextBox txtLAddress2;
		protected System.Web.UI.WebControls.TextBox txtLAddress3;
		protected System.Web.UI.WebControls.TextBox txtLPIN;

		protected System.Web.UI.WebControls.TextBox txtBnkAccntNo;
		protected System.Web.UI.WebControls.TextBox txtBnkName;
		protected System.Web.UI.WebControls.TextBox txtBnkMICR;
		protected System.Web.UI.WebControls.TextBox txtBnkAddress;
		protected System.Web.UI.WebControls.TextBox txtBnkAddress2;
		protected System.Web.UI.WebControls.TextBox txtDeductStatus;
		protected System.Web.UI.WebControls.TextBox txtBnkAddress3;
		protected System.Web.UI.WebControls.TextBox txtBnkPIN;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGSTIN;
		protected System.Web.UI.WebControls.TextBox txtRBIRefNo;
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
		
		private eDPBOS.ConnectionManager oConnMngr = null ;
		private eDPBOS.ConnectionManager oNSDLMngr = null ; 	
		private eDPBOS.UserSession oUserSession = null ;
		private System.Data.SqlClient.SqlConnection oSYSCon = null;	
		private System.Data.SqlClient.SqlConnection oNSDLCon = null;
		protected System.Web.UI.HtmlControls.HtmlSelect lstStatementFrequency;
		protected System.Web.UI.HtmlControls.HtmlSelect lstCBankAccntType;
		protected System.Web.UI.HtmlControls.HtmlSelect lstBnkAccntType; 
		protected System.Data.DataView oDVRequiredDocuments   = null ;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSave;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkRegisterOnly;
		protected System.Web.UI.WebControls.Label lblMsgForm;
		protected System.Web.UI.WebControls.TextBox txtContactPerson;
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
		protected System.Web.UI.WebControls.TextBox txtLFax;
		protected System.Web.UI.WebControls.TextBox txtCBankAcctNumber;
		protected System.Web.UI.WebControls.TextBox txtIntroducerRefID;		
		protected System.Web.UI.WebControls.Button cmdUserAccount; 
		protected eDPBOS.NSDL.ClientAccounts oClientAccounts ;  
		protected System.Web.UI.HtmlControls.HtmlInputHidden mDataGridFilter;
		protected System.Web.UI.WebControls.TextBox txtCBankCode;
		protected System.Web.UI.HtmlControls.HtmlTable tblSignatories;		
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSelectedItem;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCommand;
		//REQUIRED FOR PAGE BINDING 
		protected System.Data.DataView oDVBeneficiaryAccnt  ;
		protected System.Data.DataView oDVState;
        protected System.Data.DataView oDVCorState;
		protected System.Data.DataView oDVCountry;
        protected System.Data.DataView dpmState;
        protected System.Data.DataView oDVMobileEmailRelation;
		protected System.Web.UI.HtmlControls.HtmlTable Tblerror;	
		
		protected System.Web.UI.HtmlControls.HtmlGenericControl errorDialog;
		protected System.Web.UI.WebControls.TextBox txtShortName;
		protected System.Web.UI.WebControls.TextBox txtBranch;
		protected System.Web.UI.WebControls.TextBox txtName;		
		protected System.Web.UI.HtmlControls.HtmlForm NsdlInvAcct;
		protected System.Web.UI.WebControls.TextBox txtSebiRegNo;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPreviousTimeStamp;
		protected System.Web.UI.WebControls.Label lblStatus;
		protected System.Web.UI.WebControls.Label lblRegisterOnly;
		protected System.Web.UI.HtmlControls.HtmlImage imgClientSign;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdAddSignatory;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdBranchSearch;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdDivBankSearch;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdBillScheme;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdPaymentBankBtn;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdClientSearch;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optHouse;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optNonHouse;
		protected System.Web.UI.HtmlControls.HtmlInputText hdnGroupId;
		protected System.Web.UI.WebControls.TextBox txtGroup;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdGroupSearch;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnStatusCode;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdCopyDetails;
		protected System.Web.UI.WebControls.TextBox txtBranchCode;
		
		protected System.Data.DataView  oDVRelations;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRBIApprovalDate;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkGetChargeBankDetails;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkGetDivBankDetails;
		protected System.Web.UI.WebControls.Button cmdAddNew;
		protected System.Web.UI.WebControls.Label lblClient;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCBranchName;
		protected System.Web.UI.WebControls.Label lblTitle;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFaxIndemnity;
		protected System.Web.UI.WebControls.TextBox txtRelId;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdCRNSearch;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcSubType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcType;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBillSchemeDesc;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCopyDivBank;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBnkBranchCode;
		protected System.Web.UI.WebControls.TextBox txtBeneficiaryStatus;
		protected System.Web.UI.WebControls.TextBox txtAcctClosureDate;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDefaultValuesXml;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveDefaultValues;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdClr;
		protected System.Web.UI.HtmlControls.HtmlGenericControl DIVStatus;
		protected System.Web.UI.HtmlControls.HtmlGenericControl DivAcOpen;
		protected System.Web.UI.HtmlControls.HtmlGenericControl DivAcClose;
		protected System.Web.UI.WebControls.TextBox txtFstMapinId;
		protected System.Web.UI.WebControls.TextBox txtFstMobileNo;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFstSMSFlag;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBoStatus;
		protected System.Web.UI.WebControls.TextBox txtSecPAN;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecondHolderPanNo;
		protected System.Web.UI.WebControls.TextBox txtTrdPAN;
		protected System.Web.UI.WebControls.TextBox txtSecMapinId;
		protected System.Web.UI.WebControls.TextBox txtTrdMapinId;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThirdHolderPanNo;
		protected System.Web.UI.HtmlControls.HtmlSelect lstAddressPref;
		protected System.Web.UI.WebControls.Label lblWarnigs;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefNo;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkWarnings;
		protected System.Web.UI.HtmlControls.HtmlGenericControl divClientList;
		private bool bSessionExpired = false ;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkPOAFlag;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBenfStatusCode;		
		public string client_mode="";
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdKYCCompliance;
		protected System.Web.UI.WebControls.TextBox txtNatureOfBusiness;
		protected System.Web.UI.HtmlControls.HtmlSelect lstFinancialStatus;
		protected System.Web.UI.HtmlControls.HtmlButton cmdBusinessNatureHelp;
		protected System.Web.UI.HtmlControls.HtmlInputButton Button1;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientId;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdViewreport;
		protected System.Web.UI.HtmlControls.HtmlInputHidden RptXml;
		protected System.Web.UI.HtmlControls.HtmlInputHidden ExportType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBankAcctNoChkMsg;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientMode;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkIPVPerformed;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optActualIPV;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optWebCamIPV;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdViewIPV;
		protected System.Web.UI.WebControls.CheckBox ChkSI;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSIExecDate;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkStaffAcct;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkHouseAcct;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSuspBackground;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCircTrading;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkAcctClosetoEstablishEntities;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkOthers;
		protected System.Web.UI.HtmlControls.HtmlTextArea txtPMLARemarks;
		protected System.Web.UI.WebControls.Button cmdRelase;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox Checkbox1;
		protected System.Web.UI.HtmlControls.HtmlSelect lstGroup;
		protected System.Web.UI.HtmlControls.HtmlSelect lstCompression;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSignPDFDigitally;
		protected System.Web.UI.HtmlControls.HtmlSelect lstReportFormat;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkEncPDFWithPWD;
		protected System.Web.UI.HtmlControls.HtmlTable tblPMLA;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDPMVersion;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCommodityFlag;
		protected System.Web.UI.WebControls.TextBox txtIFSC;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFirstHolderAuthFlag;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecondHolderAuthFlag;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThirdHolderAuthFlag;
		protected System.Web.UI.HtmlControls.HtmlTable tblPOADetails;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdAddPOADetails;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPOARefNo;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnInwardMandetory;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDocTypeCode;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdDivIFSCSearch;
		protected System.Web.UI.HtmlControls.HtmlTable tblEmailDetails;
		protected System.Web.UI.WebControls.Label lblSigFilePath;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefNoPOA;
		public string QryStringClientMode="";
		int sRefNo=0;
		protected System.Web.UI.HtmlControls.HtmlInputText txtFranchiseCode;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchFranchise;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAddPrefFlag;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkBSDA;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkRGESS;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAadharIdFirstHolder;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFirstEmailRTA;
		protected System.Web.UI.HtmlControls.HtmlTableRow trCBSDetails;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCustIdFirstHolder;
		protected System.Web.UI.WebControls.CheckBox chkPledge;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton chkDisBookLater;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton chkDisBookNow;
		//protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFATCACountry;
		//protected System.Web.UI.HtmlControls.HtmlInputText txtFATCACountry;
		//protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFATCAPlace;
		//protected System.Web.UI.HtmlControls.HtmlInputText txtFATCAPlace;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFATCAIncome;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optHighRisk;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optMediumRisk;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optLowRisk;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox ChkEStatement;
		protected System.Web.UI.WebControls.DropDownList ddlBnkAddress4;
		protected System.Web.UI.WebControls.DropDownList ddlLAddress4;
		protected System.Web.UI.WebControls.TextBox txtLAddress4;
		protected System.Web.UI.WebControls.DropDownList ddlCAddress4;
		protected System.Web.UI.WebControls.TextBox txtBnkAddress4;
		protected System.Web.UI.WebControls.TextBox txtITPANo1;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCorpPanNo1;
		protected System.Web.UI.WebControls.TextBox txtITPANo;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCorpPanNo;
		protected System.Web.UI.WebControls.DropDownList ddlLCountry;
		protected System.Web.UI.WebControls.DropDownList ddlCCountry;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCSC;
		protected System.Web.UI.WebControls.TextBox txtAlternateEmail;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFstFamilyFlagMobile;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFstFamilyFlagEmail;
		protected System.Web.UI.WebControls.DropDownList ddlFirstHolderMobileRelation;
		protected System.Web.UI.WebControls.DropDownList ddlFirstHolderEmailRelation;
		protected System.Web.UI.WebControls.TextBox txtFirstHolderMobileName;
		protected System.Web.UI.WebControls.TextBox txtFirstHolderEmailName;
		protected System.Web.UI.WebControls.TextBox txtFirstHolderMobilePAN;
		protected System.Web.UI.WebControls.TextBox txtFirstHolderEmailPAN;
	//	protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDuplicateEmailMobileMsg;
        protected System.Web.UI.WebControls.CheckBox chkCCF;
        //Added By Chandni on 11-1-2017
        //protected System.Web.UI.WebControls.TextBox txtFatcaCountryofBirth;
        //protected System.Web.UI.WebControls.TextBox txtFatcaPlaceofBirth;
        protected System.Web.UI.WebControls.TextBox txtTINCountry;
        protected System.Web.UI.WebControls.TextBox txtTINNo;
        protected System.Web.UI.WebControls.TextBox txtTINType;
        protected System.Web.UI.HtmlControls.HtmlInputText txtKYCRefNo1;
        protected System.Web.UI.WebControls.DropDownList ddlCState;
        protected System.Web.UI.WebControls.DropDownList ddlDState;
        protected System.Web.UI.WebControls.DropDownList ddlDState1;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDuplicateEmailMobileMsg;
		int sSigRefNo=0;

		#endregion
		#region Web Form Designer generated code
		override protected void OnInit(EventArgs e)
		{			
			InitializeComponent();
			base.OnInit(e);
		}
				
		private void InitializeComponent()
		{   			
			this.cmdUserAccount.Click += new System.EventHandler(this.cmdUserAccount_Click);
			this.cmdRelase.Click += new System.EventHandler(this.cmdRelase_Click);
			this.cmdAddNew.Click += new System.EventHandler(this.cmdAddNew_Click);
			this.hdnStatusCode.ServerChange += new System.EventHandler(this.hdnStatusCode_ServerChange);
			this.cmdViewreport.ServerClick += new System.EventHandler(this.cmdViewreport_ServerClick);
			this.cmdSaveDefaultValues.ServerClick += new System.EventHandler(this.cmdSaveDefaultValues_ServerClick);
			this.cmdSave.ServerClick += new System.EventHandler(this.cmdSave_ServerClick);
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
			this.cmdRelase.Attributes.Add("onclick","return cmdRelease_OnClick();");
			if (bSessionExpired)
			{
				string sClientScript;
				sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
				this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);
			}
			this.cmdAddNew.Attributes["onclick"] =  "return cmdAddNew_onClick();";
		}

		private void Page_Load(object sender, System.EventArgs e)
		{
            txtBnkName.Attributes.Add("readonly", "readonly");
            txtBillSchemeDesc.Attributes.Add("readonly", "readonly");
            txtBillScheme.Attributes.Add("readonly", "readonly");
            txtCBankCode.Attributes.Add("readonly", "readonly");
            txtCMICR.Attributes.Add("readonly", "readonly");
            txtCBranchName.Attributes.Add("readonly", "readonly");
            Trace.Warn("In Page Load");

			# region Default value set 
			string script = "";	
			string sXMLdefaults = "";							
			try 
			{
		
				Trace.Warn("LOAD DEFAULT VALUE XML FOR THE PAGE");
				//*LOAD DEFAULT VALUE XML FOR THE PAGE*/
				System.Xml.XmlDocument XmlDefault = new XmlDocument();	
				string file =  Request.PhysicalApplicationPath + "NSDL/Resources/XML/DefaultValues.xml";
			
				XmlDefault.Load(file);			
				XmlNodeList DefaultList = XmlDefault.GetElementsByTagName("NsdlCorpAcct");
				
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
				Trace.Warn(ex.Message.ToString());
				script += "<xml id='XMLDefaultValues'>" ;						
				script += "<NsdlCorpAcct>";
				script += "<CONTROL>";
				script += "<NAME>NONE</NAME>";
				script += "<VALUE>NONE</VALUE>";
				script += "<TYPE>SELECT</TYPE>";
				script += "</CONTROL>";
				script += "</NsdlCorpAcct>";				
				script += "</xml>" 		;		
			}
			finally
			{
				this.RegisterClientScriptBlock("xmlDefaultValues", script);		
			}
			Trace.Warn("LOAD DEFAULT VALUE XML FOR THE PAGE End");
			# endregion 						


			oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
				,Application["SYS_DATABASE"].ToString() );		
			oNSDLMngr = new eDPBOS.ConnectionManager (Application["NSDL_DB_SERVER"].ToString() 
				,Application["NSDL_DATABASE"].ToString() );							
			oUserSession = (UserSession)Session["USER_SESSION"];

			/// Hide Release Button
			cmdRelase.Visible	=	false;
			Trace.Warn("Adding Client Side Events");
			
			this.txtLAddress4.Attributes.Add("onchange","txtLAddress4_onChange()");
			this.txtContactPerson.Attributes.Add("onchange","txtContactPerson_onChange()");
			this.txtCAddress4.Attributes.Add("onchange","txtCAddress4_onChange()");
			this.txtName.Attributes.Add("onchange","txtName_onChange()");
			

			if(oUserSession == null) 
			{
				oSYSCon = oConnMngr.GetDefaultDBConnection();
				oNSDLCon = oNSDLMngr.GetDefaultDBConnection();
				bSessionExpired = true;
				return;
			}
			else
			{
				oSYSCon = oConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());
				oNSDLCon = oNSDLMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());
				eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
				oUser.DataConnection = this.oSYSCon;		
				oUser.Initilize();
				if(!oUser.UpdateUserSession(ref oUserSession))
					Session["USER_SESSION"] = oUserSession;
			}			
			oConnMngr.ClearError();
			
			if(oSYSCon == null )
			{				
				oConnMngr.ReleaseDBConnection(); 
				return ;
			}			
			outXmlForBeneficiaryAcctTypes();			
			
			Trace.Warn("this is to handle new account entry mode");

			eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
			oBOmaster.dataConnection = this.oNSDLCon ;
			string strDPMVersion = oBOmaster.getKeyValue("DPM_VERSION").Trim(); 
			hdnDPMVersion.Value =  strDPMVersion;

			// this is to handle new account entry mode
			if(Request.QueryString["CLIENT_MODE"]!=null)
			{
				this.hdnClientMode.Value=Request.QueryString["CLIENT_MODE"];
				QryStringClientMode=Request.QueryString["CLIENT_MODE"];
				client_mode=Request.QueryString["CLIENT_MODE"];
				client_mode=client_mode.Substring(client_mode.LastIndexOf("_")+1,((client_mode.Length-1)-client_mode.LastIndexOf("_")));

				AccountManager acMngr=new AccountManager ();
				acMngr.dataConnectionNSDL=this.oNSDLCon;

				string AccountId = Request.QueryString["ACCT_ID"];
			
				Trace.Warn("client_mode : "+client_mode);
				/* chage to Delete Cancle Accounts from Tmp Tables */
				if(client_mode=="EXST")
				{
					CorpAccount oCancleAcct=new CorpAccount ();
					oCancleAcct.DPMVersion = hdnDPMVersion.Value;
					oCancleAcct.dataConnectionNSDL=this.oNSDLCon;
					oCancleAcct.AcctID=AccountId;
					oCancleAcct.UpdateCancelledAccts();
				}
				/* chage to Delete Cancle Accounts from Tmp Tables Ends Here */

				Trace.Warn("Calling IsClientInTempTable");
				
				if(acMngr.IsClientInTempTable(AccountId))
					client_mode="NEW";
				else
					client_mode="EXST";

				Trace.Warn("Calling IsClientInTempTable Error : "+acMngr.GetLastError());
				Trace.Warn("Calling IsClientInTempTable End");
			}
			else
				client_mode="NEW";
			cmdViewreport.Disabled=true;
			if(!Page.IsPostBack)
			{				
				// this binds masters' values with control. Page maintains in view state.
				string sOpId = Request.QueryString["OP_ID"];
				string sAcctId = Request.QueryString["ACCT_ID"];
				string client=Request.QueryString["CLIENT_MODE"];
					
				string sBoStatus ="";
				sBoStatus =  Request.QueryString["STATUS"];
				if(sBoStatus == null || sBoStatus.Trim()== "")							
					sBoStatus ="0" ;
				this.hdnBoStatus.Value= sBoStatus;

				this.chkWarnings.Style["display"] = "none";
				this.lblWarnigs.Style["display"] = "none";
				this.chkWarnings.Checked = false;

				this.lstPDPM.Attributes.Add("onchange","lstPDPM_onChange()");
				this.txtBranchCode.Attributes.Add("onchange","txtBranch_code_onChange()");
				if(sOpId != null) 
				{
					if(sOpId == "DefVal")
						this.hdnCommand.Value = "DefVal";
					else
						this.hdnCommand.Value = sOpId;
				}
				else
					this.hdnCommand.Value = "ADD";
				if(sAcctId != null) 
					this.hdnSelectedItem.Value = sAcctId;
				else
					this.hdnSelectedItem.Value = "0";				
				if(pageBind())
				{
					bool IsOperationAllowed = false;
					eDPBOS.UserManager oUserManager = new UserManager();	
					string strIsMandetory="";
					this.cmdSaveDefaultValues.Visible=false;
					this.cmdClr.Visible=false;
				
					switch (this.hdnCommand.Value) 
					{							
						case "ADD" :
							Trace.Warn("In Mode ADD");
							Page.RegisterClientScriptBlock("SET_DEFAULT","<script> bLoadDefaults = true; </script>");
							this.ChkSI.Checked = true ; 
							this.lblMsgForm.Text = "[Add new account]";  
							this.cmdUserAccount.Style["display"] = "none" ;						
							this.chkGetDivBankDetails.Checked = true; 
							this.chkGetChargeBankDetails.Checked = true ; 						
							this.cmdAddNew.Style["display"] = "inline";												
							this.cmdUserAccount.Style["display"]= "none"; 
							this.DivAcClose.Style["display"]= "none"; 
							this.DivAcOpen.Style["display"]= "none"; 
							this.DIVStatus.Style["display"]= "none"; 
							this.txtBeneficiaryStatus.Style["display"]= "none"; 
							this.txtAcctClosureDate.Style["display"]= "none"; 
							this.txtAcctOpeningDate.Style["display"]= "none";  
							this.hdnDocTypeCode.Value="1";
							strIsMandetory= oBOmaster.GetIsInwardMandetory(this.hdnDocTypeCode.Value,"");
							hdnInwardMandetory.Value=strIsMandetory;
						
							break;
						case "MODIFY":				
							Trace.Warn("In Mode MODIFY");
							Page.RegisterClientScriptBlock("SET_DEFAULT","<script> bLoadDefaults =false; </script>");
							//this.imgClientSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=CLIENT";		
							//this.imgPoaSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=POA";
						
							oUserManager.dataConnection = this.oSYSCon;
							oUserManager.Initialize(); 															
							IsOperationAllowed = oUserManager.CheckUserAccessForOperation(oUserSession.UserId, OperationManager.NSDL.AUTHORISE_CLIENT_ACCOUNT );
							cmdRelase.Visible=IsOperationAllowed;
							//Modification request
							//this.hdnDocTypeCode.Value="3";	
							strIsMandetory= oBOmaster.GetIsInwardMandetory("","MODIFY");
							hdnInwardMandetory.Value=strIsMandetory;
							Trace.Warn("Calling Fill Form");
							fillForm(this.hdnSelectedItem.Value);

							if(lblClient.Text.Trim()!="")
								lblTitle.Text=lblTitle.Text+" Modification";

							Trace.Warn("Calling Fill Form End");
							if(this.lblMsgForm.Text == "")
							{
								this.lblMsgForm.Text = "[Modify details for  " + this.hdnSelectedItem.Value + "]" ; 
							}
							this.cmdAddNew.Style["display"] = "none";												
							this.cmdUserAccount.Style["display"]= "inline"; 
							//this.chkRegisterOnly.Disabled = true;
							break;
						case "VIEW":	
							Trace.Warn("In Mode VIEW");
							Page.RegisterClientScriptBlock("SET_DEFAULT","<script> bLoadDefaults =false; </script>");
							//this.imgClientSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=CLIENT";		
							//this.imgClientSign.Src="SignatureMPOA.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+ this.hdnSelectedItem.Value;// +"&ClientId=" + this.hdnClientId.Value;		

							//this.frmClientSignature.Src = "ViewScannedSignature.aspx?reqId=VIEW&SIGTYPE=CLIENT&ACCT_ID="+ this.hdnSelectedItem.Value ;//+"&ClientId=" + ClientID;		

							oUserManager.dataConnection = this.oSYSCon;
							oUserManager.Initialize(); 															
							IsOperationAllowed = oUserManager.CheckUserAccessForOperation(oUserSession.UserId, OperationManager.NSDL.AUTHORISE_CLIENT_ACCOUNT );
							cmdRelase.Visible=IsOperationAllowed;
						
							//this.imgPoaSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=POA";		
							Trace.Warn("Calling Fill Form ");
							fillForm(this.hdnSelectedItem.Value);
							Trace.Warn("Calling Fill Form End");
							this.lblMsgForm.Text = "[View details for  " + this.hdnSelectedItem.Value + "]" ;  
							this.cmdAddNew.Style["display"] = "none";												
							this.cmdUserAccount.Style["display"]= "inline"; 
							this.chkRegisterOnly.Disabled = true;
							Trace.Warn("Calling LockComponents");
							LockComponents(); 
							Trace.Warn("Calling LockComponents End");
							break;
						case "HOUSE_DETAILS":							
							Trace.Warn("Calling HOUSE_DETAILS");
							houseDetails();
							Trace.Warn("Calling HOUSE_DETAILS End");
							break;
						case "DefVal":
							Trace.Warn("In Mode DefVal");
							Page.RegisterClientScriptBlock("SET_DEFAULT","<script> bLoadDefaults =true; </script>");
							this.ChkSI.Checked = true ; 
							this.lblMsgForm.Text = "[Add new account]";  
							this.cmdUserAccount.Style["display"] = "none" ;						
							this.chkGetDivBankDetails.Checked = true; 
							this.chkGetChargeBankDetails.Checked = true ; 						
							this.cmdAddNew.Style["display"] = "inline";												
							this.cmdUserAccount.Style["display"]= "none"; 						
							this.cmdAddNew.Visible=false;
							this.cmdSave.Visible=false;
							this.cmdClr.Visible=true;
							this.cmdSaveDefaultValues.Visible=true;
							break;
						default :
							Page.RegisterClientScriptBlock("SET_DEFAULT","<script> bLoadDefaults =false; </script>");
							break ;
					}
				}
				else
				{
					this.cmdSave.Style["display"]= "none"; 
				}
				if(sBoStatus==null || sBoStatus=="" || sBoStatus=="0")
					sBoStatus=hdnStatusCode.Value;
				if(sOpId==null || sOpId=="")
					sOpId="VIEW";
				if(client==null || client=="")
					client="NEW";
				Session.Add("OP_ID",sOpId);
				Session.Add("STATUS",sBoStatus);
				Session.Add("CLIENT_MODE",client);
				Session.Add("PAGE","NsdlCorpAcct.aspx");
			}
		}

		private void LockComponents()
		{
			this.chkPOAFlag.Disabled=true;	
			this.cmdAddSignatory.Style["display"]= "none"  ; 
			this.cmdBillScheme.Style["display"]= "none"  ; 
			this.cmdBranchSearch.Style["display"]= "none"  ; 
			this.cmdClientSearch.Style["display"]= "none"  ; 
			this.cmdCopyDetails.Style["display"]= "none"  ; 
			this.cmdCRNSearch.Style["display"]= "none"  ; 
			this.cmdDivBankSearch.Style["display"]= "none"  ; 
			this.cmdGroupSearch.Style["display"]= "none"  ; 
			this.cmdPaymentBankBtn.Style["display"]= "none"  ; 
			this.cmdSave.Style["display"]= "none"  ;
            this.ddlDState.Enabled = false;
            this.ddlDState1.Enabled = false;

			this.txtGroup.Enabled = false ;
			this.chkRegisterOnly.Disabled = true; 			
			this.txtRelId.Enabled = false ;
			this.cmdCRNSearch.Style["display"]= "none"  ; 
			this.txtARN.Enabled = false ;  			
			this.txtShortName.Enabled = false ;			
			this.txtAcctOpeningDate.Enabled = false ;				
			this.txtBranch.Enabled = false ;			
			this.txtBranchCode.Enabled = false ;
			this.optHouse.Disabled = true  ;
			this.optNonHouse.Disabled = true ;				 			
			this.txtSebiRegNo.Enabled = false ;
			this.lstAccntType.Disabled = true ; 					 			
			this.lstAcctSubType.Disabled = true ; 					 
			this.ChkSI.Enabled  = false ;
			this.txtSIExecDate.Disabled= true ;
			this.chkPledge.Enabled = false;
			this.txtName.Enabled = false ;				
			this.txtContactPerson.Enabled = false ;  			
			this.txtIntroducerRefID.Enabled = false ;

			//Risk Category 
			this.optHighRisk.Disabled = true;
			this.optLowRisk.Disabled = true;
			this.optMediumRisk.Disabled = true;

			////
			this.txtNatureOfBusiness.Enabled = false;
			this.lstFinancialStatus.Disabled = true;

			this.txtBillScheme.Enabled = false ;  						
			this.chkFaxIndemnity.Disabled = true ;				 			
			this.lstStatementFrequency.Disabled  = true ;  
			this.txtITPANo.Enabled  = false ;  
			this.txtFstMapinId.Enabled  = false ;  
			this.txtFstMobileNo.Enabled = false;
			this.chkFstSMSFlag.Disabled = true;;
			this.txtDeductStatus.Enabled = false;
			this.txtRBIRefNo.Enabled  = false ;  
			this.txtRBIApprovalDate.Disabled   = true ;  			
			this.txtLAddress1.Enabled = false;  
			this.txtLAddress2.Enabled = false;  
			this.txtLAddress3.Enabled = false;  
			this.txtLAddress4.Enabled = false;  
			this.ddlLCountry.Enabled=false;
			this.txtLFax.Enabled  = false;
			this.txtLPhone.Enabled  = false ;
			this.txtLPIN.Enabled = false;	
			this.txtCAddress1.Enabled = false ;  
			this.txtCAddress2.Enabled = false ;  
			this.txtCAddress3.Enabled = false ;  
			this.txtCAddress3.Enabled = false ;  
			this.txtCAddress4.Enabled = false ;
			this.ddlCCountry.Enabled = false;
            this.ddlCState.Enabled = false;
			this.txtCPhone.Enabled= false ; 
			this.txtCPIN .Enabled = false ;				
			this.txtEmail.Enabled = false  ;
			this.txtAlternateEmail.Enabled = false  ;
			this.txtSecHolderName.Enabled = false ;
			this.txtShortName.Enabled=false ;
			this.txtTrdHolderName.Enabled= false ;											
			this.txtBnkAccntNo.Enabled= false ;  
			this.txtBnkAddress.Enabled= false ;
			this.txtBnkAddress2.Enabled = false ;
			this.txtBnkAddress3.Enabled = false ; 		
			this.txtBnkAddress4.Enabled = false ;

			this.hdnGroupId.Disabled = true ;
			this.txtGroup.Enabled = false ;
 
			this.txtBnkMICR.Enabled = false ;
			this.txtBnkName.Enabled = false ; 
			this.txtBnkPIN.Enabled 	= false ; 
			this.cmdDivBankSearch.Disabled = true ; 
			this.lstBnkAccntType.Disabled = true ;			
			this.txtCBankAcctNumber.Enabled = false;
			this.chkCopyDivBank.Disabled = true ;
			this.txtCBankName.Enabled = false;
			this.txtCBranchName.Disabled = true;
			this.txtCMICR.Enabled = false;
			this.txtCBankCode.Enabled = false ;				
			this.lstCBankAccntType.Disabled = true ; 
			this.cmdPaymentBankBtn.Disabled = true ; 
			this.txtPDBankName.Enabled= false ;  
			this.txtPDCash.Enabled= false ;   
			this.txtPDChequeAmount.Enabled = false ;  
			this.txtPDChequeNumber.Enabled = false ;  
			this.txtPDDepoRecNo.Enabled	= false ;  
			this.txtPDFees.Enabled= false ;  
			this.txtPDRecepient.Enabled	= false ;  
			this.txtPDDepositAmt.Enabled= false ;  
			this.lstPDPM.Enabled = false ; 			
			this.cmdAddSignatory.Disabled = true ;
		
			//PMLA details
			this.chkStaffAcct.Disabled=true;
			this.chkHouseAcct.Disabled=true;
			this.chkSuspBackground.Disabled=true;
			this.chkCircTrading.Disabled=true;
			this.chkAcctClosetoEstablishEntities.Disabled=true;
			this.chkCSC.Disabled = true;
			this.chkOthers.Disabled=true;
			this.txtPMLARemarks.Disabled=true;
			
			this.chkDisBookLater.Disabled = true;
			this.chkDisBookNow.Disabled = true;
			//this.chkFATCACountry.Disabled = true;
			//this.chkFATCAPlace.Disabled = true;
			this.chkFATCAIncome.Disabled = true;
            //this.txtFatcaCountryofBirth.Enabled = false;
            //this.txtFatcaPlaceofBirth.Enabled = false;
            this.txtTINCountry.Enabled = false;
            this.txtTINNo.Enabled = false;
            this.txtTINType.Enabled = false;

			//this.txtFATCACountry.Disabled = true;
			//this.txtFATCAPlace.Disabled = true;

			lstGroup.Disabled = true;
			lstCompression.Disabled = true;
			lstReportFormat.Disabled = true;
			chkSignPDFDigitally.Disabled = true;
			chkEncPDFWithPWD.Disabled = true;
			ChkEStatement.Disabled = true;

			if(hdnDPMVersion.Value == "12.0")
			{
				chkCommodityFlag.Disabled=true;
				txtIFSC.Enabled=false;
				chkFirstHolderAuthFlag.Disabled=true;
				chkSecondHolderAuthFlag.Disabled=true;
				chkThirdHolderAuthFlag.Disabled=true;
			}

			this.cmdDivIFSCSearch.Disabled=true;
			this.txtFranchiseCode.Disabled=true;

			this.chkBSDA.Disabled = true;
			this.chkRGESS.Disabled = true;
            //17-10-16
            this.chkCCF.Enabled = false;
			this.chkFirstEmailRTA.Disabled = true;
			this.txtAadharIdFirstHolder.Disabled = true;
			this.txtCustIdFirstHolder.Disabled = true;

			chkFstFamilyFlagMobile.Disabled = true;
			chkFstFamilyFlagEmail.Disabled = true;

			ddlFirstHolderMobileRelation.Enabled = false;
			ddlFirstHolderEmailRelation.Enabled = false;

			txtFirstHolderMobileName.Enabled = false;
			txtFirstHolderEmailName.Enabled = false;
			txtFirstHolderMobilePAN.Enabled = false;
			txtFirstHolderEmailPAN.Enabled = false;
			
		}

		private void houseDetails()
		{
			string dpId = "";
			eDPBOS.NSDL.NSDLBOMaster  oBOMast = new eDPBOS.NSDL.NSDLBOMaster();		
			oBOMast.dataConnection  = this.oNSDLCon ;
			dpId = oBOMast.GetNSDLDPId(); 
			eDPBOS.NSDL.BusinessPartner oBp = new BusinessPartner();
			oBp = oBOMast.GetBPDetails( dpId,eDPBOS.NSDL.NSDLBOMaster.BP_ROLE_DP);
			string response = "<RES>";			
			response += "<ADDRESS1>" + oBp.ADDRESS1 +"</ADDRESS1>" ;
			response += "<ADDRESS2>" + oBp.ADDRESS2 +"</ADDRESS2>" ;
			response += "<ADDRESS3>" + oBp.ADDRESS3 +"</ADDRESS3>" ;
			response += "<ADDRESS4>" + oBp.ADDRESS4 +"</ADDRESS4>" ;
			response += "<BP_CATEGORY_CODE >" +oBp.BP_CATEGORY_CODE +"</BP_CATEGORY_CODE >" ;
			response += "<BP_ID>"			 + oBp.BP_ID			+"</BP_ID>" ;
			response += "<BP_NAME>"			 + oBp.BP_NAME			+"</BP_NAME>" ;
			response += "<BP_ROLE_CODE>"	 + oBp.BP_ROLE_CODE		+"</BP_ROLE_CODE>" ;		
			response += "<BP_ROLE_CODE>"	 + oBp.BP_ROLE_CODE		+"</BP_ROLE_CODE>" ;
			response += "<BP_STATUS_CODE>"	 + oBp.BP_STATUS_CODE	+"</BP_STATUS_CODE>" ;
			response += "<CC_CM_ID>"		 + oBp.CC_CM_ID			+"</CC_CM_ID>" ;
			response += "<CC_ID>"			 + oBp.CC_ID			+"</CC_ID>" ;
			response += "<DP_ID>"			 + oBp.DP_ID		    +"</DP_ID>" ;
			response += "<PHONE>"			 + oBp.PHONE			+"</PHONE>" ;
			response += "<PIN>"				 + oBp.PIN 				+"</PIN>" ;		
			response += "</RES>";

		
			Response.Write (response);
			Response.End(); 
			return ;
		}
		
		private void cmdSave_ServerClick(object sender, System.EventArgs e)
		{
            string Acct_Id = "";
            string retMsg = "";
            Trace.Warn("cmdSave_ServerClick");
			System.Data.SqlClient.SqlTransaction oTrans = null;
			eDPBOS.NSDL.CorpAccount oAccount = new CorpAccount();
			oAccount.DPMVersion = hdnDPMVersion.Value;
			oAccount.IsInwardMandetory=hdnInwardMandetory.Value;
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            oBOmaster.dataConnection = this.oNSDLCon;
            string response = "";
			try
			{
                oAccount.AcctOpenInsertModeSP = oBOmaster.getKeyValue("ACCT_OPEN_INSERT_MODE_SP");
                if (bSessionExpired) return;
				bool valid ;
				valid = validateEntryForm();		
				//System.Data.SqlClient.SqlTransaction oTrans = null;
				oAccount.AcctID = this.hdnSelectedItem.Value ; 
				oTrans = this.oNSDLCon.BeginTransaction();  
	  
				#region Update information for account Object
				if (valid) 		
				{	
					bool registerOnly ;			
					registerOnly = this.chkRegisterOnly.Checked ;
                    //CorpAccount
                    //Commented, putting it out side TRY so that it can be used in Catch block.
                    // eDPBOS.NSDL.CorpAccount oAccount = new CorpAccount();


                    /// Create Account object if Page  request is 'ADD' new account 
                    /// fetch account object if Page  request is 'MODIFY' 
                    /// an existing account.
                    /// 
                    oAccount.OP_ID = hdnCommand.Value.ToString();
                    #region Create/Get  Account object 
                    switch (this.hdnCommand.Value)
					{
						case "ADD" :
							Trace.Warn("In ADD");
							eDPBOS.NSDL.AccountManager oAccountmanager = new eDPBOS.NSDL.AccountManager();
							oAccountmanager.dataConnectionNSDL = this.oNSDLCon ;
                            oAccount.dataConnection = this.oSYSCon;
                            oAccount.dataConnectionNSDL = this.oNSDLCon;
                            oAccountmanager.Transaction = oTrans;
							oAccount.ShortName = this.txtShortName.Text  ;
							oAccount.Name =	this.txtName.Text;
                            if (oAccount.AcctOpenInsertModeSP.ToString().Trim().ToUpper() == "Y")
                            {

                            }
                            else
                            {
                                oAccount = oAccountmanager.createCorpAccount(this.txtName.Text, this.txtShortName.Text);
                            }
							oAccount.DPMVersion=hdnDPMVersion.Value;
							Trace.Warn(oAccountmanager.GetLastError());
							break;
						case "MODIFY" :
							Trace.Warn("In MODIFY");
							oAccount.dataConnection = this.oSYSCon ;
							oAccount.dataConnectionNSDL = this.oNSDLCon ;							    						
							oAccount.AcctID = this.hdnSelectedItem.Value ; 
							break;					
					}				
					#endregion 
					
					/// Update all fields 
					/// set page request as 'MODIFY' 
					/// if the method call results in sucessful run 
					/// else handle error 	
					oAccount.Transaction = oTrans;
				
					Trace.Warn("client_mode : "+client_mode);

					Trace.Warn("Calling Initialise ");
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
					Trace.Warn("Calling Initialise Error : "+oAccount.GetLastError().Message);
					Trace.Warn("Calling Initialise End");

					if(oAccount== null )
					{
						this.lblMsgForm.Text = "["+ oAccount.GetLastError() + "]" ;							
					}															
					oAccount.ShortName = this.txtShortName.Text  ;
					oAccount.Name =	this.txtName.Text;					
					oAccount.RelId = this.txtRelId.Text  ;
					oAccount.ARN = this.txtARN.Text  ;
					if(this.hdnStatusCode.Value != "-1" ||this.hdnStatusCode.Value.Trim()!= "")
						oAccount.StatusCode = System.Int32.Parse(this.hdnStatusCode.Value); 
					if (this.hdnGroupId.Value !="")
					{
						oAccount.AccountGroup = System.Int32.Parse(this.hdnGroupId.Value) ;
					}
					else 
					{
						oAccount.AccountGroup = - 1 ;					
					}

					oAccount.Branch = this.txtBranchCode.Text  ;														
					oAccount.ContactPerson = this.txtContactPerson.Text ;	
					if (this.optHouse.Checked)
					{
						oAccount.Category = System.Int32.Parse(this.optHouse.Value) ;
					}
					else if (this.optNonHouse.Checked )
					{
						oAccount.Category = System.Int32.Parse(this.optNonHouse.Value ) ;															
					}

					//Risk Category
					if(this.optHighRisk.Checked)
						oAccount.RiskCategory = "H";
					if(this.optLowRisk.Checked)
						oAccount.RiskCategory="L";
					if(this.optMediumRisk.Checked)
						oAccount.RiskCategory="M";
					
					oAccount.SebiRegNumber = this.txtSebiRegNo.Text ;

					if (this.chkFaxIndemnity.Checked )
						oAccount.FaxIndemnity  = true ;
					else 
						oAccount.FaxIndemnity  = false;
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

					System.IFormatProvider format = 
						new System.Globalization.CultureInfo("en-GB",true );  				


					if (this.ChkSI.Checked )
					{
						oAccount.StandingInstructionIndicator = true ;
						if(this.txtSIExecDate.Value != "dd/mm/yyyy")
							oAccount.StandingInstructionExecDate =DateTime.Parse(this.txtSIExecDate.Value,format);
						else
							oAccount.StandingInstructionExecDate =DateTime.MinValue;
					}
					else 
					{
						oAccount.StandingInstructionIndicator = false;
						oAccount.StandingInstructionExecDate =DateTime.MinValue;
					}
					oAccount.StandingInstructionPledge = this.chkPledge.Checked;
					if (this.txtIntroducerRefID.Text.Trim().CompareTo("")!=0  )
					{
						oAccount.IntroducerRefID =	System.Int32.Parse( this.txtIntroducerRefID.Text );				
					}
					else
					{
						oAccount.IntroducerRefID = -1;
					}	
					
					if (this.txtAcctOpeningDate.Text.Length ==0  )
						oAccount.AcctOpeningDate =  System.DateTime.MinValue ; 
					else 
						oAccount.AcctOpeningDate	=  System.DateTime.Parse(this.txtAcctOpeningDate.Text,format) ;																			
					if(oAccount.AcctCloseDate != DateTime.MinValue) 
						this.txtAcctClosureDate.Text  = oAccount.AcctCloseDate.ToString("dd/MM/yyyy");
					else
						this.txtAcctClosureDate.Text  = "";

					
					if(!this.lstAccntType.Disabled  )
					{
						if (Request.Form["lstAccntType"]== null || Request.Form["lstAccntType"].Trim().Length == 0 )				
							oAccount.AccntType = -1 ;
						else 
							oAccount.AccntType =  System.Int32.Parse( Request.Form["lstAccntType"].ToString());				 
					}
						
					if(!this.lstAcctSubType.Disabled )
					{
						if (Request.Form["lstAcctSubType"] == null ||  Request.Form["lstAcctSubType"].Trim().Length == 0  )
							oAccount.AcctSubType = -1;
						else 			
							oAccount.AcctSubType = System.Int32.Parse( Request.Form["lstAcctSubType"].ToString()) ;													
					}

					#region // Correspondance details
					Address oCorrespondanceAddress = new Address();  
					oCorrespondanceAddress.Address1 =  this.txtCAddress1.Text ;
					oCorrespondanceAddress.Address2 = this.txtCAddress2.Text;
					oCorrespondanceAddress.Address3 = this.txtCAddress3.Text ;
					oCorrespondanceAddress.Address4 = this.txtCAddress4.Text ;
					oCorrespondanceAddress.Country= this.ddlCCountry.SelectedValue;
                    oCorrespondanceAddress.State = this.ddlCState.SelectedValue;
					oCorrespondanceAddress.ZIP  = this.txtCPIN.Text ;
					oCorrespondanceAddress.Phone = this.txtCPhone.Text ;	
					oCorrespondanceAddress.Email = this.txtEmail.Text ;
					oAccount.CorrespondanceAddress = oCorrespondanceAddress;
					#endregion
					oAccount.AlternateEmailId  = this.txtAlternateEmail.Text;
						
					
					// putting corres address in foreign address 
					#region Foregin Address
				
					Address oForeignAddress = new Address();
                    oForeignAddress.CState = this.ddlDState1.SelectedValue;
                    oForeignAddress.Address1 =  this.txtCAddress1.Text.Trim() ;
					oForeignAddress.Address2 =  this.txtCAddress2.Text.Trim();
					oForeignAddress.Address3 = this.txtCAddress3.Text.Trim() ;
					oForeignAddress.Address4 = this.txtCAddress4.Text.Trim() ;
					oForeignAddress.Country = this.ddlCCountry.SelectedValue;
                    oForeignAddress.State = this.ddlCState.SelectedValue;
					oForeignAddress.ZIP   = this.txtCPIN.Text.Trim() ;
					oForeignAddress.Phone  = this.txtCPhone.Text.Trim() ;	
					oAccount.ForeignAddress = oForeignAddress ;
					#endregion

					#region //Local Address	
					Address oLocalAddress = new Address();
                    oLocalAddress.LState = this.ddlDState.SelectedValue;
                    oLocalAddress.Address1 =  this.txtLAddress1.Text ;
					oLocalAddress.FAX = this.txtLFax.Text ;
					oLocalAddress.Address2 =  this.txtLAddress2.Text ;
					oLocalAddress.Address3 = this.txtLAddress3.Text ;
					oLocalAddress.Phone =  this.txtLPhone.Text ;
					oLocalAddress.Address4 =  this.txtLAddress4.Text ;
					oLocalAddress.Country = this.ddlLCountry.SelectedValue;
					oLocalAddress.ZIP =  this.txtLPIN.Text;
					string sAddPrefFlaf = "Y";
					sAddPrefFlaf=this.lstAddressPref.Items[this.lstAddressPref.SelectedIndex].Value.ToString();
					oAccount.LocalAddress = oLocalAddress ;					
					oAccount.AddressPrefFlag = sAddPrefFlaf;
					#endregion
					#region //Holder details	
					// ADDRESSES 
					Holder 	oSecondHolder = new Holder(); 
					oSecondHolder.HolderName   = this.txtSecHolderName.Text ;
					//added 29-03
					oSecondHolder.PAN = this.txtSecPAN.Text ; 
					oSecondHolder.MAPINid =	this.txtSecMapinId.Text  ;
					//end
					oAccount.SecondHolder = oSecondHolder;

					Holder	oThirdHolder = new Holder(); 	
					oThirdHolder.HolderName  = 	this.txtTrdHolderName.Text  ;	
					//added 29-03										
					oThirdHolder.PAN =  	this.txtTrdPAN.Text ;
					oThirdHolder.MAPINid =	this.txtTrdMapinId.Text  ;
					//end
					oAccount.ThirdHolder = oThirdHolder;
					#endregion
					#region //Nominee Guardian	
									
					#endregion
					#region //FINANCIAL DETAILS 
					//Divident Bank Details   
					Bank oDividentBank =  new Bank(); 
					oDividentBank.AccountNumber  =    this.txtBnkAccntNo.Text ;
					oDividentBank.AccountType =  this.lstBnkAccntType.Value;
					oDividentBank.Name = this.txtBnkName.Text ;					
					oDividentBank.MICR =   this.txtBnkMICR.Text ;
					oDividentBank.Address1 = this.txtBnkAddress.Text	;
					oDividentBank.Address2 = this.txtBnkAddress2.Text ;
					oDividentBank.Address3 = this.txtBnkAddress3.Text ;
					oDividentBank.Address4  = this.txtBnkAddress4.Text;				
					//ADDED BY RAGHUNATH : TO SET FinancialStatus & NatureOfBusiness.	
					oDividentBank.FinancialStatus = this.lstFinancialStatus.Value;
					oDividentBank.NatureOfBusiness = this.txtNatureOfBusiness.Text;
					//END.	
					oDividentBank.PIN = this.txtBnkPIN.Text	;
                    oDividentBank.GSTIN = this.txtGSTIN.Value;
					oAccount.DividentBank = oDividentBank ;
					oAccount.ITPANumber = 	this.txtITPANo.Text ;	
					oAccount.MAPINId = this.txtFstMapinId.Text; 
					oAccount.MobileNo = this.txtFstMobileNo.Text;
					oAccount.SMSFlag = this.chkFstSMSFlag.Checked?"Y":"N"; 
					oAccount.TaxDeductStatus = this.txtDeductStatus.Text; 		
					oAccount.RBIReferenceNumber =   this.txtRBIRefNo.Text 	;

					oAccount.FirstHolderRelFlagForMobileno = this.chkFstFamilyFlagMobile.Checked?"Y":"N"; 
					oAccount.FirstHolderRelFlagForEmail = this.chkFstFamilyFlagEmail.Checked?"Y":"N"; 

					oAccount.FirstHolderRelCodeForMobileno = this.ddlFirstHolderMobileRelation.SelectedValue; 
					oAccount.FirstHolderRelCodeForEmail = this.ddlFirstHolderEmailRelation.SelectedValue;
					
					oAccount.FirstHolderRelNameforMobileno = this.txtFirstHolderMobileName.Text ;
					oAccount.FirstHolderRelNameforEmail = this.txtFirstHolderEmailName.Text ;
					oAccount.FirstHolderRelPanforMobileno = this.txtFirstHolderMobilePAN.Text ;
					oAccount.FirstHolderRelPanforEmail = this.txtFirstHolderEmailPAN.Text ;


					if(this.txtRBIApprovalDate.Value  == "dd/mm/yyyy" ) 					
						oAccount.RBIApprovalDate =  System.DateTime.MinValue ;  
					else
						oAccount.RBIApprovalDate = 
							System.DateTime.Parse(this.txtRBIApprovalDate.Value,format) ;															                 				
					//Added on 28-03 by jigar
					// Reason: to make PAN no compulsory.
					//Start 
					
					if(this.chkCorpPanNo.Checked == true )
					{
						oAccount.FirstHolderPanFlag = "Y";
					}
					else
					{
						oAccount.FirstHolderPanFlag = "N";
					}
					if(this.txtSecHolderName.Text.Trim().Length > 0 && this.chkSecondHolderPanNo.Checked == true )
					{
						oAccount.SecondHolderPanFlag = "Y";
					}
					else
					{
						oAccount.SecondHolderPanFlag = "N";
					}
					if(this.txtTrdHolderName.Text.Trim().Length > 0 && this.chkThirdHolderPanNo.Checked == true )
					{
						oAccount.ThirdHolderPanFlag= "Y";
					}
					else
					{
						oAccount.ThirdHolderPanFlag = "N";
					}

					oAccount.SecondHolder.MAPINid = this.txtSecMapinId.Text;
					oAccount.ThirdHolder.MAPINid = this.txtTrdMapinId.Text;
					// End
					#endregion
					#region //SIGNATORIES 
					oAccount.Signatories = new ArrayList();  	
					char[] delemiter = new char[1] {','};

					if (Request.Form["txtReference"]!=null )
					{
						for (int i =0 ; i < Request.Form["txtReference"].Split(delemiter).Length ; i++ ) 
						{														  
							
							Signatory oSignatory = new Signatory(); 
							oSignatory.Number  = i+1 ;
							oSignatory.AcctId = oAccount.AcctID ;
							if(hdnDPMVersion.Value == "12.0")	
							{
								try
								{
									if(Request.Form["txtReference"] != "")
									{
										oSignatory.SignatoryId = Int64.Parse(Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";",","));
									}
									else
									{
										oSignatory.SignatoryId=-1;
									}
								}
								catch(Exception ex)
								{
									oSignatory.SignatoryId=-1;
								}
							}
							else
							{
								oSignatory.Reference =	Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";",",")    ;
								oSignatory.SignatoryId = -1;
							}
							oSignatory.Indicator  =  System.Int32.Parse( Request.Form["txtCategoryValue"].Split(delemiter)[i].ToString () ) ;						
							//oSignatory.Reference =		Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";",",")    ;
							oSignatory.Name =			Request.Form["txtSignatoryName"].Split(delemiter)[i].ToString().Replace(";",",") ;												
							oSignatory.Reference =	Request.Form["txtSigReference"].Split(delemiter)[i].ToString().Replace(";",",")    ;
							oAccount.Signatories.Add(oSignatory);
						}
						Session["SigDetails"] = oAccount.Signatories;
					}
					#endregion

					if(hdnDPMVersion.Value == "12.0")
					{
						oAccount.POADetails = new ArrayList(); 
						if(Request.Form["lstHolderNo"] != null)
						{
							
							System.IFormatProvider dtformat = 
								new System.Globalization.CultureInfo("en-GB",true ); 
							for (int i =0 ; i < Request.Form["lstHolderNo"].Split(delemiter).Length   ; i++ ) 
							{
								POA oPOA = new POA();						  
								oPOA.AcctId = int.Parse(oAccount.AcctID);
							
								if(Request.Form["txtEffectiveFrom"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
									oPOA.CreationDate = DateTime.Parse(Request.Form["txtEffectiveFrom"].Split(delemiter)[i].ToString(),dtformat);
								else
									oPOA.CreationDate = DateTime.MinValue;


								if(Request.Form["txtEffectiveTo"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
									oPOA.DeactivationDate  = DateTime.Parse(Request.Form["txtEffectiveTo"].Split(delemiter)[i].ToString(),dtformat);
								else
									oPOA.DeactivationDate  = DateTime.MinValue;
							
							
								oPOA.HolderIndicator = int.Parse(Request.Form["lstHolderNo"].Split(delemiter)[i].ToString());
								oPOA.POAID = int.Parse(Request.Form["txtPoaId"].Split(delemiter)[i].ToString());
								oPOA.POAType = Request.Form["lstPoaType"].Split(delemiter)[i].ToString();
								oPOA.Remarks = Request.Form["txtRemarks"].Split(delemiter)[i].ToString();
								oAccount.POADetails.Add( oPOA);

							}
							Session["POADetails"] = oAccount.POADetails; 
						}
					}

					//Other	details 
					oAccount.StatementFrequiency =	lstStatementFrequency.Value; 
					oAccount.BillScheme = this.txtBillScheme.Text  ; 
					#region // Payment Details 
					PaymentDetails oPaymentDetails =   new PaymentDetails(); 
					if(this.txtPDFees.Text.ToString().Trim().Length == 0)
						oPaymentDetails.MembershipFees  = 0;
					else 
						oPaymentDetails.MembershipFees  =   System.Double.Parse(this.txtPDFees.Text);
					
					if(this.txtPDDepositAmt.Text.ToString().Trim().Length == 0)
						oPaymentDetails.DepositAmount  = 0;
					else 
						oPaymentDetails.DepositAmount  =   System.Double.Parse(this.txtPDDepositAmt.Text);

					if(this.txtPDCash.Text.ToString().Trim().Length == 0)
						oPaymentDetails.CashAmount  = -1;
					else 
						oPaymentDetails.CashAmount  =   System.Double.Parse(this.txtPDCash.Text);
		
					if(this.txtPDChequeAmount.Text.ToString().Trim().Length == 0)
						oPaymentDetails.ChequeAmount  = 0;
					else 
						oPaymentDetails.ChequeAmount  =   System.Double.Parse(this.txtPDChequeAmount.Text);
					oPaymentDetails.ReceiptNumber  = this.txtPDRecepient.Text ;
					oPaymentDetails.DepositReceiptNumber =  this.txtPDDepoRecNo.Text ;
					oPaymentDetails.PaymentMode = System.Char.Parse(this.lstPDPM.Items[this.lstPDPM.SelectedIndex].Value); //'C';//this.lstPDPM.DataValueField.ToCharArray()[0];
						
					oPaymentDetails.ChequeNumber = this.txtPDChequeNumber.Text ;
					oPaymentDetails.BankName = this.txtPDBankName.Text ;
					oAccount.oPaymentDetails = oPaymentDetails;
					#endregion
					#region //charges Account properties ...  					
					Bank oChargesBank =  new Bank(); 
					oChargesBank.AccountNumber = 	this.txtCBankAcctNumber.Text  ;
					oChargesBank.AccountType =  	this.lstCBankAccntType.Value;
					oChargesBank.Name = 			this.txtCBankName.Text;
					oChargesBank.MICR =				this.txtCMICR.Text;
					oChargesBank.BankCode =  this.txtCBankCode.Text;
					oAccount.ChargesBank = oChargesBank ;				
					#endregion
					#region // document submitted list 
					ArrayList oDocuments =  new ArrayList(); 
					foreach(ListItem document in ChklstDocumentRecieved.Items)
					{						 
						if (document.Selected)
						{
							oDocuments.Add (document);							
						}

					}
					oAccount.oDocumentRecieved = oDocuments;
					#endregion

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
					
					oAccount.PMLAClientWithSpecialCategory = chkCSC.Checked?"Y":"N";

					if (this.chkOthers.Checked )
						oAccount.PMLAOtherAccts  = "Y" ;
					else 
						oAccount.PMLAOtherAccts  = "N";

					//if (this.txtPMLARemarks.Value != "" )
					//{
					oAccount.PMLARemarks  = this.txtPMLARemarks.Value;
					//}


					oAccount.DISIssuanceFlag = chkDisBookNow.Checked ?"Y":"N";
                    //if (chkFATCACountry.Checked)
                    //{
                    //    oAccount.FATCADetails += chkFATCACountry.Value + ",";
                    //    oAccount.FATCACountry = txtFATCACountry.Value;
                    //}

                    //if(chkFATCAPlace.Checked)
                    //{
                    //    oAccount.FATCADetails += chkFATCAPlace.Value + ",";
                    //    oAccount.FATCAPlace = txtFATCAPlace.Value;
                    //}
					
					//if(chkFATCAIncome.Checked)
					//{
					//	oAccount.FATCADetails+= chkFATCAIncome.Value;
					//}

                    oAccount.FATCADetails = chkFATCAIncome.Checked ? "Y" : "N";

                    //oAccount.FATCACountry = txtFatcaCountryofBirth.Text;
                    //oAccount.FATCAPlace = txtFatcaPlaceofBirth.Text;
                    oAccount.FATCATINCountry = txtTINCountry.Text;
                    oAccount.FATCATINNO = txtTINNo.Text;
                    oAccount.FATCATINTYPE = txtTINType.Text;
                    oAccount.KYCRefNo = txtKYCRefNo1.Value;
					if (this.txtFranchiseCode.Value != "" )
					{
						oAccount.FranchiseCode  = this.txtFranchiseCode.Value;
					}
					else
					{
						oAccount.FranchiseCode  = "";
					}
					
					# region EMAIL Details		
					if(lstGroup.SelectedIndex != 0)
						oAccount.GroupName		= lstGroup.Value;
					else
						oAccount.GroupName		= "";
						
					if(lstReportFormat.Value != "0")
						oAccount.CompressedMail = lstCompression.Value;
					else
						oAccount.CompressedMail = "";
						
					if(lstReportFormat.SelectedIndex != 0)
						oAccount.ReportFormat	= lstReportFormat.Value;
					else
						oAccount.ReportFormat	= "";
						
					if(chkSignPDFDigitally.Checked)
						oAccount.SignedPDF		= "Y";
					else
						oAccount.SignedPDF		= "N";
						
					if(ChkEStatement.Checked)
						oAccount.Estatment = "Y";
					else
						oAccount.Estatment = "N";

					if(chkEncPDFWithPWD.Checked)
						oAccount.EncryptedPDF	= "Y";
					else
						oAccount.EncryptedPDF	= "N";

					if(hdnDPMVersion.Value == "12.0")
					{
						if(chkFirstHolderAuthFlag.Checked)
							oAccount.FirstHolderAuthFlag = "Y";
						else
							oAccount.FirstHolderAuthFlag = "N";

						if(chkSecondHolderAuthFlag.Checked)
							oAccount.SecondHolderAuthFlag  = "Y";
						else
							oAccount.SecondHolderAuthFlag = "N";

						if(chkThirdHolderAuthFlag.Checked)
							oAccount.ThirdHolderAuthFlag = "Y";
						else
							oAccount.ThirdHolderAuthFlag = "N";

						if(chkCommodityFlag.Checked)
							oAccount.CommodityFlag = "Y";
						else
							oAccount.CommodityFlag = "N";

						oAccount.IFSC = txtIFSC.Text.Trim(); 
						
					}
						
					# endregion
										
					/// check if time stamp is a match 										
					DateTime currentTimeStamp = oAccount.GetLastModTimeStamp(); 
					if(this.hdnPreviousTimeStamp.Value != currentTimeStamp.ToString() &&  this.hdnCommand.Value !="ADD") 
					{
						this.lblMsgForm.Text  = "[Modification denied ,account have changed]" ;					
						try
						{
							oTrans.Rollback(); 
						}
						catch{}
						fillForm(this.hdnSelectedItem.Value);
						return ;
					}		
					// OBJECT UPDATE COMMAND 	
					if(chkPOAFlag.Checked==true)
						oAccount.Poa_flag="Y";
					else
						oAccount.Poa_flag="N";

					oAccount.Client_Mode=client_mode;

					oAccount.BSDA = chkBSDA.Checked ? "Y" : "N";
					oAccount.RGESS = chkRGESS.Checked ? "Y" : "N";
                    //17-10-16
                    oAccount.CCF = chkCCF.Checked ? "Y" : "N";
					oAccount.FirstEmailRTA = chkFirstEmailRTA.Checked ? "Y" : "N";
					oAccount.AadharIdFirstHolder = txtAadharIdFirstHolder.Value;
					oAccount.CustIdFirstHolder = txtCustIdFirstHolder.Value;

					Trace.Warn("Calling Update");
                    if (oAccount.AcctOpenInsertModeSP.ToString().Trim().ToUpper() == "Y")
                    {
                        if (!oAccount.Update(this.oUserSession.UserId, ref Acct_Id, ref retMsg))
                        {
                            this.lblMsgForm.Text = "[" + oAccount.GetLastError().Message + "]";
                            Trace.Warn("Calling Update Error" + oAccount.GetLastError().Message);
                            Trace.Warn("Calling Update Rollback");
                            oTrans.Rollback();
                        }
                        else
                        {
                            int status = 1000;
                            oAccount.AcctID = Acct_Id;
                            Trace.Warn("client_mode : " + client_mode);

                            Trace.Warn("Caling  GetTransactionStatus");
                            if (client_mode == "NEW")
                                status = oAccount.GetTransactionStatusNew();
                            else
                                status = oAccount.GetTransactionStatus();

                            //Trace.Warn("Caling  GetTransactionStatus Error : "+oAccount.GetLastError().Message);
                            Trace.Warn("Caling  GetTransactionStatus End");

                            this.hdnCommand.Value = "MODIFY";
                            this.hdnSelectedItem.Value = oAccount.AcctID;
                            this.lblMsgForm.Text = "[Information saved  " + oAccount.AcctID + "]";
                            if (this.chkRegisterOnly.Checked)
                            {
                                oAccount.SetStatus(AccountManager.STATE_REGISTERED_AT_BO);
                                this.lblMsgForm.Text = "[Registered " + oAccount.AcctID + "]";
                            }
                            else if (status == AccountManager.STATE_REGISTERED_AT_BO)
                            {
                                oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
                                this.lblMsgForm.Text = "[Captured  " + oAccount.AcctID + "]";
                            }
                            else if (status == AccountManager.CAPTURED_AT_DPM)
                            {
                                oAccount.SetStatus(AccountManager.MODIFIED);
                                this.lblMsgForm.Text = "[Modified  " + oAccount.AcctID + "]";
                            }
                            else if (status == AccountManager.CANCELLED_AT_BO)
                            {
                                oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
                                this.lblMsgForm.Text = "[Modified  " + oAccount.AcctID + "]";
                            }
                            string sScriptHtml = "<script> alert('" + this.lblMsgForm.Text + "')</script>";
                            this.RegisterClientScriptBlock("script", sScriptHtml);
                            Trace.Warn("Caling  Commit");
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

                            Trace.Warn("Caling Fill Form");
                            fillForm(this.hdnSelectedItem.Value);
                            Trace.Warn("Caling Fill Form End");
                        }
                    }
                    else { 
                    if (!oAccount.Update(this.oUserSession.UserId, ref Acct_Id, ref retMsg))
                    {
                        this.lblMsgForm.Text = "[" + oAccount.GetLastError().Message + "]";
                        Trace.Warn("Calling Update Error" + oAccount.GetLastError().Message);
                        Trace.Warn("Calling Update Rollback");
                        oTrans.Rollback();
                    }
                    else
                    {
                        int status = 1000;

                        Trace.Warn("client_mode : " + client_mode);

                        Trace.Warn("Caling  GetTransactionStatus");
                        if (client_mode == "NEW")
                            status = oAccount.GetTransactionStatusNew();
                        else
                            status = oAccount.GetTransactionStatus();

                        //Trace.Warn("Caling  GetTransactionStatus Error : "+oAccount.GetLastError().Message);
                        Trace.Warn("Caling  GetTransactionStatus End");

                        this.hdnCommand.Value = "MODIFY";
                        this.hdnSelectedItem.Value = oAccount.AcctID;
                        this.lblMsgForm.Text = "[Information saved  " + oAccount.AcctID + "]";
                        if (this.chkRegisterOnly.Checked)
                        {
                            oAccount.SetStatus(AccountManager.STATE_REGISTERED_AT_BO);
                            this.lblMsgForm.Text = "[Registered " + oAccount.AcctID + "]";
                        }
                        else if (status == AccountManager.STATE_REGISTERED_AT_BO)
                        {
                            oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
                            this.lblMsgForm.Text = "[Captured  " + oAccount.AcctID + "]";
                        }
                        else if (status == AccountManager.CAPTURED_AT_DPM)
                        {
                            oAccount.SetStatus(AccountManager.MODIFIED);
                            this.lblMsgForm.Text = "[Modified  " + oAccount.AcctID + "]";
                        }
                        else if (status == AccountManager.CANCELLED_AT_BO)
                        {
                            oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
                            this.lblMsgForm.Text = "[Modified  " + oAccount.AcctID + "]";
                        }
                        string sScriptHtml = "<script> alert('" + this.lblMsgForm.Text + "')</script>";
                        this.RegisterClientScriptBlock("script", sScriptHtml);
                        Trace.Warn("Caling  Commit");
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

                        Trace.Warn("Caling Fill Form");
                        fillForm(this.hdnSelectedItem.Value);
                        Trace.Warn("Caling Fill Form End");
                    }
                    }
                    oAccount.Dispose(); 
					
				}
				else 
				{				
					this.lblMsgForm.Text = "[Form not valid, check Validation summary]"; 
					
					// this code is for maintaining Signatory Details

					Trace.Warn("Form not valid, check Validation summary");

					Trace.Warn("Code For Retriving Signatories");

					CorpAccount OSigAccount=new CorpAccount ();
					OSigAccount.Signatories = new ArrayList(); 
					OSigAccount.POADetails = new ArrayList();
					char[] delemiter = new char[1] {','};

					if (Request.Form["txtReference"]!=null )
					{
						for (int i =0 ; i < Request.Form["txtReference"].Split(delemiter).Length ; i++ ) 
						{														  
							
							Signatory oSignatory1 = new Signatory(); 
							oSignatory1.Number  = i+1 ;
							oSignatory1.Indicator  =  System.Int32.Parse( Request.Form["txtCategoryValue"].Split(delemiter)[i].ToString () ) ;						
							//oSignatory1.Reference =		Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(",",";")    ;
							if(hdnDPMVersion.Value == "12.0")	
							{
								try
								{
									if(Request.Form["txtReference"]!= "")
									{
										oSignatory1.SignatoryId = Int64.Parse(Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";",","));
									}
									else
									{
										oSignatory1.SignatoryId = -1;
									}
								}
								catch(Exception ex)
								{
									oSignatory1.SignatoryId = -1;
								}
							}
							else
							{
								oSignatory1.Reference =	Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";",",")    ;
								oSignatory1.SignatoryId = -1;
							}
							oSignatory1.Name = Request.Form["txtSignatoryName"].Split(delemiter)[i].ToString().Replace(",",";") ;												
							oSignatory1.Reference =	 Request.Form["txtSigReference"].Split(delemiter)[i].ToString().Replace(";",",")    ;
							OSigAccount.Signatories.Add(oSignatory1);
						}
					}
					
					if(hdnDPMVersion.Value == "12.0")
					{
						POA oPOA = new POA();
						if(Request.Form["lstHolderNo"] != null)
						{
							System.IFormatProvider dtformat = 
								new System.Globalization.CultureInfo("en-GB",true ); 
							for (int i =0 ; i < Request.Form["lstHolderNo"].Split(delemiter).Length   ; i++ ) 
							{														  
								oPOA.AcctId = int.Parse(oAccount.AcctID);
							
								if(Request.Form["txtEffectiveFrom"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
									oPOA.CreationDate = DateTime.Parse(Request.Form["txtEffectiveFrom"].Split(delemiter)[i].ToString(),dtformat);
								else
									oPOA.CreationDate = DateTime.MinValue;

								if(Request.Form["txtEffectiveTo"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
									oPOA.DeactivationDate = DateTime.Parse(Request.Form["txtEffectiveTo"].Split(delemiter)[i].ToString(),dtformat);
								else
									oPOA.DeactivationDate = DateTime.MinValue;
							
							
								oPOA.HolderIndicator = int.Parse(Request.Form["lstHolderNo"].Split(delemiter)[i].ToString());
								oPOA.POAID = int.Parse(Request.Form["txtPoaId"].Split(delemiter)[i].ToString());
								oPOA.POAType = Request.Form["lstPoaType"].Split(delemiter)[i].ToString();
								oPOA.Remarks = Request.Form["txtRemarks"].Split(delemiter)[i].ToString();
								OSigAccount.POADetails.Add( oPOA);
							}
						}
						foreach (POA oPOAEle in OSigAccount.POADetails)
						{
							System.Web.UI.HtmlControls.HtmlTableCell newCell0 =  new HtmlTableCell();					   
							System.Web.UI.HtmlControls.HtmlTableCell newCell1 =  new HtmlTableCell();					   
							System.Web.UI.HtmlControls.HtmlTableCell newCell2 =  new HtmlTableCell();					   
							System.Web.UI.HtmlControls.HtmlTableCell newCell3 =  new HtmlTableCell();
							System.Web.UI.HtmlControls.HtmlTableCell newCell4 =  new HtmlTableCell();
							System.Web.UI.HtmlControls.HtmlTableCell newCell5 =  new HtmlTableCell();
							System.Web.UI.HtmlControls.HtmlTableCell newCell6 =  new HtmlTableCell();

							System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();				
							string rowId  = newRow.UniqueID ;
							newRow.ID = rowId ;
							System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();

							bool SecHldrFlag=false;
							bool TrdHldrFlag=false;

							if(txtSecHolderName.Text.Trim() != "")
								SecHldrFlag=true;

							if(txtTrdHolderName.Text.Trim() != "")
								TrdHldrFlag=true;

							if(SecHldrFlag == true && TrdHldrFlag== true )
							{
								if(oPOAEle.HolderIndicator == 1)
									newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";	
								else if(oPOAEle.HolderIndicator == 2)
									newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";	
								else
									newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' >2nd Holder</option><option value='3' selected>3rd Holder</option></select>";	


							}
							else if(SecHldrFlag == true && TrdHldrFlag== false )
							{
								if(oPOAEle.HolderIndicator == 1)
									newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected >1st Holder</option><option value='2' >2nd Holder</option></select>";
								else
									newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option></select>";

							}
							else
							{
								if(oPOAEle.HolderIndicator == 1)
									newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' >--Select--</option><option value='1'>1st Holder</option></select>";

							}
							newRow.Cells.Add(newCell0);

							if(oPOAEle.POAType == "H")
								newCell1.InnerHtml = "<select name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='H'  selected>Individual POA</option><option value='C' >Corporate POA</option></select>";
							else if(oPOAEle.POAType == "C")
								newCell1.InnerHtml = "<select name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='H'>Individual POA</option><option value='B' selected>Corporate POA</option></select>";
							else
								newCell1.InnerHtml = "<select name='lstPoaType' id='lstPoaType' > <option value='0' selected>--Select--</option><option value='H'>Individual POA</option><option value='B' >Corporate POA</option></select>";
							
							newRow.Cells.Add(newCell1);

							//newCell2.InnerHtml = "<INPUT MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText' id='txtPoaId' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '"+ oPOAEle.POAID +"'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick();' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
							newCell2.InnerHtml = "<INPUT MaxLength='8' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText' id='txtPoaId"+ sRefNo+"' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '"+ oPOAEle.POAID +"'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick("+ sRefNo+");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
							newRow.Cells.Add(newCell2);

							if(oPOAEle.CreationDate !=  DateTime.MinValue)
								newCell3.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.CreationDate.ToString("dd/MM/yyyy") + "'>";
							else
								newCell3.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>";

							newRow.Cells.Add(newCell3);

							if(oPOAEle.DeactivationDate !=  DateTime.MinValue)
								newCell4.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.DeactivationDate.ToString("dd/MM/yyyy") + "' >";
							else
								newCell4.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >";
							newRow.Cells.Add(newCell4);

							newCell5.InnerHtml = "<INPUT  MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtRemarks' name = 'txtRemarks' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value='" + oPOAEle.Remarks + "' >";	
							newRow.Cells.Add(newCell5);
		
							newCell6.InnerHtml = "<INPUT class='inputButton' id='cmdRemovePOADetails' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemovePOADetails_onClick("+ rowId +")' type='button' value='-' name='cmdRemovePOADetails'>";
							newRow.Cells.Add(newCell6);

							this.tblPOADetails.Rows.Add( newRow	);
	
						}
					}

					foreach (Signatory oSignatory in OSigAccount.Signatories)
					{
						if(this.hdnRefNo.Value != "")
						{
							sSigRefNo =int.Parse(this.hdnRefNo.Value);
						}
						sSigRefNo = (sSigRefNo*1) + 1 ;
						this.hdnRefNo.Value = sSigRefNo.ToString() ;

						System.Web.UI.HtmlControls.HtmlTableCell newCell0 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell1 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell2 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell3 =  new HtmlTableCell();	
						System.Web.UI.HtmlControls.HtmlTableCell newCell4 =  new HtmlTableCell();	
						System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();				
						System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();								
						
						if(hdnDPMVersion.Value == "12.0")
						{
							//newCell0.InnerHtml = "<INPUT MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+   (oSignatory.SignatoryId != -1 ? oSignatory.SignatoryId.ToString() : "")  +"' >";
							newCell0.InnerHtml = "<INPUT MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' id='txtReference"+ sSigRefNo+"'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+   (oSignatory.SignatoryId != -1 ? oSignatory.SignatoryId.ToString() : "")  +"' >";
							newCell0.InnerHtml += "&nbsp; <INPUT class='inputButton' id='cmdSignatoryHelpList' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick("+ sSigRefNo+")' type='button' value='S' name='cmdSignatoryHelpList'>";
						}
						else
							newCell0.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ oSignatory.Reference +"' >";				
				
						newRow.Cells.Add(newCell0);

						newCell1.InnerHtml = "<INPUT id='txtSignatoryName' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '"+ oSignatory.Name.Replace(",",";") +"'>";								
						newRow.Cells.Add (newCell1) ;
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
								strIndicator = "1st Holder Authorised signaroty";
								break;
							case 12:
								strIndicator = "2nd  Holder Authorised signaroty ";
								break;
							case 13 :
								strIndicator = "3rd Holder Authorised signaroty";
								break;									
						}
						this.tblSignatories.Rows.Add( newRow );
						string rowId  = newRow.UniqueID ;
						newRow.ID = rowId ;
						newCell2.InnerHtml = "<INPUT class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '"+ strIndicator +"'>"
							+ "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '"+oSignatory.Indicator +"' >";									
						newRow.Cells.Add (newCell2) ;
						newCell4.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSigReference'  class='inputText'  name= 'txtSigReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ oSignatory.Reference.Replace(",",";")  +"' >";				
						newRow.Cells.Add(newCell4);
						newCell3.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick("
							+ rowId
							+")' type='button' value='-' name='cmdRemoveSignatory'>" ;				
						newRow.Cells.Add (newCell3) ;
					}

					// code for maintaining Signatory Details Ends Here

					string sScriptHtml="";
					sScriptHtml = "<script> \n bServerError = true;\n alert('"+this.lblMsgForm.Text+"')</script>";
					this.RegisterClientScriptBlock("script",sScriptHtml); 
					// send script variables for account type and subtype to browser
					int AcctType  = -1;
					int AcctSubType = -1;
					if(! this.lstAccntType.Disabled )
					{
						if (Request.Form["lstAccntType"]== null || Request.Form["lstAccntType"].Trim().Length == 0 )				
							AcctType = -1 ;
						else 
							AcctType=  System.Int32.Parse( Request.Form["lstAccntType"].ToString());				 
					}
					else
					{
						AcctType = Int32.Parse(hdnAcType.Value);
					}

					if(!this.lstAcctSubType.Disabled )
					{
						
						if (Request.Form["lstAcctSubType"] == null ||  Request.Form["lstAcctSubType"].Trim().Length == 0  )
							AcctSubType = -1;
						else 			
							AcctSubType = System.Int32.Parse( Request.Form["lstAcctSubType"].ToString()) ;									
					}
					else
					{
						AcctSubType = Int32.Parse(hdnAcSubType.Value);
					}

					Trace.Warn("Code For Retriving Signatories Ends");

					string AccountType = "var accntSubType = " + AcctSubType ;
					AccountType = "<script> accntType = " 
						+  AcctType + ";" + "\n"
						+" accntSubType = "	
						+  AcctSubType + ";" + "\n"
						+ "</script>" ;
					this.RegisterClientScriptBlock("AccountType", AccountType);	
				}
				#endregion
			}
			catch(Exception ex)
			{
				try
				{
					oTrans.Rollback(); 
				}
				catch{}
				response = "Failed " + "\n" ;
				response += "Description AccountObject:"+ oAccount.GetLastError();
				response +=  "Description Individual account form :"+ ex.Message ;						
				Response.Write(response) ;
				Response.End ();		
									
				Trace.Warn("ERROR : "+ex.Message+ex.StackTrace);
			}
		}
		
		private void cmdUserAccount_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			Server.Transfer("ClientAccounts.aspx",false);
		}
	
		#endregion
		#region Private Methods
		private void fillForm(string AccountId)
		{	
			try
			{
				Trace.Warn(" In Fill form");
				CorpAccount   oAcct = new CorpAccount(AccountId);	
				oAcct.DPMVersion = hdnDPMVersion.Value;
				oAcct.dataConnectionNSDL = this.oNSDLCon ;
				oAcct.dataConnection = this.oSYSCon ;
				int transactionStatus ; 
			

				if(Request.QueryString["CLIENT_MODE"]!=null)
				{
					client_mode=Request.QueryString["CLIENT_MODE"];
					client_mode=client_mode.Substring(client_mode.LastIndexOf("_")+1,((client_mode.Length-1)-client_mode.LastIndexOf("_")));
				
				}
				else
					client_mode="NEW";

				client_mode=client_mode.Substring(client_mode.LastIndexOf("_")+1,((client_mode.Length-1)-client_mode.LastIndexOf("_")));

				Trace.Warn(" client_mode : "+client_mode);

				AccountManager acMngr=new AccountManager ();
				acMngr.dataConnectionNSDL=this.oNSDLCon;

				Trace.Warn(" QryStringClientMode : "+client_mode);

				if(QryStringClientMode.ToUpper() == "VIEW_EXST")
				{
					client_mode="EXST";
				}
				else
				{
					Trace.Warn("Calling IsClientInTempTable");
				
					if(acMngr.IsClientInTempTable(AccountId))
						client_mode="NEW";
					else
						client_mode="EXST";

					Trace.Warn("Calling IsClientInTempTable Error : "+acMngr.GetLastError());
					Trace.Warn("Calling IsClientInTempTable End");
				}

				Trace.Warn(" client_mode : "+client_mode);
				Trace.Warn("Calling GetTransactionStatus");
				if(client_mode=="EXST")
					transactionStatus = oAcct.GetTransactionStatus();
				else
					transactionStatus = oAcct.GetTransactionStatusNew();

				Trace.Warn("Calling GetTransactionStatus Error : "+oAcct.GetLastError().Message);
				Trace.Warn("Calling GetTransactionStatus End");

				if (AccountManager.STATE_REGISTERED_AT_BO == transactionStatus ) 			
				{
					this.chkRegisterOnly .Checked = true ;
					this.chkRegisterOnly.Disabled = false; 
				}
				else 
				{
					this.chkRegisterOnly.Disabled = true; 
					this.chkRegisterOnly.Visible = true ; 
				}

			
				bool Sucess =false;

				Trace.Warn("Calling GetTransactionStatus");
				Trace.Warn("client_mode : "+client_mode);

				if(client_mode=="EXST")
					Sucess = oAcct.Initialise();
				else
					Sucess = oAcct.InitialiseNew();

				Trace.Warn("Calling Initialise Error : "+oAcct.GetLastError().Message);
				Trace.Warn("Calling Initialise End");

				if (!Sucess)
				{
					this.lblMsgForm.Text  = "[Problem getting account details " + oAcct.GetLastError().Message + "]";
				}
			
				Trace.Warn("Calling LoadDetails ");

                /*if(client_mode=="NEW")
					Sucess = oAcct.LoadDetailsNew();
			
				if(client_mode=="EXST")
					Sucess = oAcct.LoadDetails();*/

                Sucess = oAcct.LoadDetailsSP(client_mode);
                Trace.Warn("Calling LoadDetails Error : "+oAcct.GetLastError().Message);

				if(oAcct.LastError.Details != null)
				{
					Trace.Warn("Calling LoadDetails Exception Message : "+oAcct.LastError.Details.Message);
					Trace.Warn("Calling LoadDetails Exception StackTrace : "+oAcct.LastError.Details.StackTrace);
					Trace.Warn("Calling LoadDetails Exception Source : "+oAcct.LastError.Details.Source);
				}
				Trace.Warn("Calling LoadDetails End");

				if (!Sucess)
				{
					this.lblMsgForm.Text  = oAcct.GetLastError().Message;
					this.lblMsgForm.ToolTip = oAcct.GetLastError().Details.Message ;
				
				}		
				Trace.Warn("after if (!Sucess)");
				// group 

				eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
				oBOmaster.dataConnection = this.oNSDLCon ;
			
				Trace.Warn("Before Setting Group Details");
				if (oAcct.AccountGroup == -1)			
				{				
					this.txtGroup.Text = "";
					this.hdnGroupId.Value = "";
				}
				else 
				{
					this.txtGroup.Text = oBOmaster.GetGroup(oAcct.AccountGroup);
					this.hdnGroupId.Value =  oAcct.AccountGroup.ToString(); 
					this.hdnGroupId.Disabled = oAcct.IsGroupHead ;
					this.txtGroup.Enabled  = !oAcct.IsGroupHead ;
					this.cmdGroupSearch.Disabled = oAcct.IsGroupHead ;
				}
				Trace.Warn("after Setting Group Details");
			 
				hdnBenfStatusCode.Value=oAcct.BeneficiaryStatusCode.ToString().Trim();
				Trace.Warn("after Setting hdnBenfStatusCode.Value");
				// BeneficiaryStatus
				if (this.hdnCommand.Value == "MODIFY" ||this.hdnCommand.Value == "VIEW")
				{				
					this.txtBeneficiaryStatus.Text =   oBOmaster.GetBeneficiaryStatusDescription(oAcct.BeneficiaryStatusCode) ;
				}
				Trace.Warn("after Setting txtBeneficiaryStatus.Text");
				// time stamp 
				DateTime oTimeStamp = new DateTime ();
				oTimeStamp = oAcct.GetLastModTimeStamp();			
				this.hdnPreviousTimeStamp.Value =  oTimeStamp.ToString();
				Trace.Warn("after Setting hdnPreviousTimeStamp.value");
				//	RelId	
				if (oAcct.RelIdLocked)
				{
					this.txtRelId.Enabled = false ;
					this.cmdCRNSearch.Disabled = true ; 
					this.txtRelId.TabIndex = -1 ;
				}
				this.txtRelId.Text =oAcct.RelId ; 
				Trace.Warn("after Setting this.txtRelId.Text");
				//ARN

				/*if ( oAcct.ARNLocked  )
				{
					this.txtARN.Enabled = false ;  
					this.txtARN.TabIndex = -1 ;
				
				}	*/	
				this.txtARN.Text = oAcct.ARN; 
				Trace.Warn("after Setting this.txtARN.Text");
			
				// status code
				int status_code = -1 ;
				status_code = System.Int32.Parse(oAcct.StatusCode.ToString()) ;

				this.lblStatus.Text = AccountManager.getAcctStatusDescription(status_code);
				this.hdnStatusCode.Value  = status_code.ToString() ;
				Trace.Warn("after Setting hdnStatusCode.Value");

				if(cmdRelase.Visible==true)
				{
					if(status_code==1008 || status_code == 1001 || status_code == 1011)
					{
						if(oAcct.EntryBy.ToUpper()!= oUserSession.UserId.ToUpper())
							cmdRelase.Enabled=true;
						else
							cmdRelase.Enabled=false;

					}
					else
						cmdRelase.Enabled=false;

					if(status_code==1011)
					{
						if((oAcct.AUTHORISED_BY.ToUpper()!=oUserSession.UserId.ToUpper())&&(oAcct.EntryBy.ToUpper()!=oUserSession.UserId.ToUpper()))
							cmdRelase.Enabled=true;
						else
							cmdRelase.Enabled=false;
					}
				}
				
				//ShortName
				if ( oAcct.ShortNameLocked  )
				{
					this.txtShortName.Enabled = false ;
					this.txtShortName.TabIndex = -1 ;
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtShortName.Enabled = true ;
						//this.txtShortName.TabIndex = -1 ;
					}
				}
				this.txtShortName.Text  = oAcct.ShortName.Trim() ; 
				Trace.Warn("after Setting txtShortName.Text");

				//client id 
				if (oAcct.ClientId.Trim()!="")
				{
					this.lblClient.Text =  "Client [" + oAcct.ClientId + "]";
					this.hdnClientId.Value = oAcct.ClientId.ToString().Trim();
				}
				
				else 
					this.lblClient.Text = "";


				//AcctOpeningDate
				if (oAcct.AcctOpeningDateLocked )
				{
					this.txtAcctOpeningDate.Enabled = false ;
					this.txtAcctOpeningDate.TabIndex = -1 ;
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtAcctOpeningDate.Enabled = true ;
						//this.txtAcctOpeningDate.TabIndex = -1 ;
					}
				}
				Trace.Warn("after Setting 1 txtAcctOpeningDate.Text");
				if(oAcct.AcctOpeningDate != DateTime.MinValue) 
					this.txtAcctOpeningDate.Text  = oAcct.AcctOpeningDate.ToString("dd/MM/yyyy");
				else this.txtAcctOpeningDate.Text  = "";
				Trace.Warn("after Setting 2 txtAcctOpeningDate.Text");

				if(oAcct.AcctCloseDate != DateTime.MinValue) 
					this.txtAcctClosureDate.Text  = oAcct.AcctCloseDate.ToString("dd/MM/yyyy");
				else
					this.txtAcctClosureDate.Text  = "";
				//Branch 
				if (oAcct.BranchLocked )
				{
					this.txtBranch.Enabled = false ;
					this.txtBranchCode.Enabled = false ;
					this.cmdBranchSearch.Disabled = true;  
					this.txtBranch.TabIndex = -1 ;
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtBranch.Enabled = true ;
						this.txtBranchCode.Enabled = true;
						this.cmdBranchSearch.Disabled = true;  
						//this.txtBranch.TabIndex = -1 ;
					}
				}
				Trace.Warn("after Setting hdnBoStatus");

				eDPBOS.NSDL.NSDLBOMaster oBOMaster = new eDPBOS.NSDL.NSDLBOMaster();
				oBOMaster.DataConnection = this.oNSDLCon; 
				this.txtBranch.Text  = oBOMaster.getBranchName(oAcct.Branch);			
				this.txtBranch.Attributes.Add("title",this.txtBranch.Text);  
				this.txtBranchCode.Text = oAcct.Branch ;			
				//Category 		
				if (oAcct.CategoryLocked )
				{
					this.optHouse.Disabled = true  ;
					this.optNonHouse.Disabled = true ;				 
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.optHouse.Disabled = true  ;
						this.optNonHouse.Disabled = true ;				 
					}
				}

				//Risk Category
				if(oAcct.RiskCategory=="H")
					this.optHighRisk.Checked = true;
				else if (oAcct.RiskCategory=="L")
					this.optLowRisk.Checked=true;
				else if (oAcct.RiskCategory=="M")
					this.optMediumRisk.Checked=true;

				Trace.Warn("Cat" + oAcct.Category.ToString());
				if (oAcct.Category == AccountManager.CATEGORYCODE_HOUSE_BENEFICIARY)
				{
					this.optNonHouse.Checked =false; 
					this.optHouse.Checked = true ; 		
				}
				else 
				{
					this.optNonHouse.Checked = true ;
					this.optHouse.Checked = false; 		
				}
				Trace.Warn("after Setting hdnBoStatus");

				// Sebi registration date 
				if (oAcct.SebiRegNumberLocked )
				{
					this.txtSebiRegNo.Enabled = false ;
					this.txtSebiRegNo.TabIndex = -1 ; 
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtSebiRegNo.Enabled = true ;
						//this.txtSebiRegNo.TabIndex = -1 ; 
					}
				}
				Trace.Warn("after Setting txtSebiRegNo");
				if(oAcct.SebiRegNumber != null)
					this.txtSebiRegNo.Text = oAcct.SebiRegNumber.Trim() ;
				else
					this.txtSebiRegNo.Text = "";
				//AccntType & sub type 	
			
				if (oAcct.AccntTypeLocked)
				{
					Trace.Warn("oAcct.AccntTypeLocked is true");
					this.lstAccntType.Disabled = true ; 					 
				}    		
				else
				{
					Trace.Warn("oAcct.AccntTypeLocked is false");
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.lstAccntType.Disabled = true ; 		
					}
				}
				Trace.Warn("after Setting hdnBoStatus");
				if ( oAcct.AcctSubTypeLocked )
				{
					this.lstAcctSubType.Disabled = true ; 					 
				}		
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.lstAcctSubType.Disabled = true ; 		
					}
				}		
				Trace.Warn("after Setting lstAcctSubType");
				// send script variables for account type and subtype to browser
				string AccountType = "var accntSubType = " +  oAcct.AcctSubType ;
				AccountType = "<script> accntType = " 
					+  oAcct.AccntType + ";" + "\n"
					+" accntSubType = "	
					+ oAcct.AcctSubType + ";" + "\n"
					+ "</script>" ;
				this.RegisterClientScriptBlock("AccountType", AccountType);																										
				///account type and subtype finished
				hdnAcType.Value = oAcct.AccntType.ToString() ;
				hdnAcSubType.Value = oAcct.AcctSubType.ToString() ;   
				Trace.Warn("after Setting lstAcctSubType 2");
				if (oAcct.StandingInstructionIndicatorLocked)
				{
					this.ChkSI.Enabled  = false ;
					this.txtSIExecDate.Disabled  = true ;
					this.ChkSI.TabIndex = -1 ; 
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.ChkSI.Enabled  = true ;
						this.txtSIExecDate.Disabled  = false ;
						this.ChkSI.TabIndex = -1 ; 
					}
				}

				this.ChkSI.Checked = oAcct.StandingInstructionIndicator;  

				if (oAcct.StandingInstructionPledgeLocked)
				{
					this.chkPledge.Enabled = false;
					this.chkPledge.TabIndex = -1;
				}
				else
				{
					this.chkPledge.Enabled = true;
				}
				this.chkPledge.Checked = oAcct.StandingInstructionPledge;

				if (oAcct.StandingInstructionExecDate != DateTime.MinValue)  
					this.txtSIExecDate.Value = oAcct.StandingInstructionExecDate.ToString("dd/MM/yyyy"); 	//oAcct.DOB.Day +"/"+ oAcct.DOB.Month +"/"+ oAcct.DOB.Year ; 
				else 
					this.txtSIExecDate.Value = "dd/mm/yyyy";

				Trace.Warn("after Setting StandingInstructionIndicator");
				//Name
				if ( oAcct.NameLocked )
				{
					this.txtName.Enabled = false ;				
					this.txtName.TabIndex = -1 ;
				}	
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtName.Enabled = true ;				
						//this.txtName.TabIndex = -1 ;
					}
				}
				this.txtName.Text = oAcct.Name.Trim() ;
				Trace.Warn("after Setting txtName");
									
				//ContactPerson
				if ( oAcct.ContactPersonLocked )
				{
					this.txtContactPerson.Enabled = false ;  
					this.txtContactPerson.TabIndex = -1 ; 
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtContactPerson.Enabled = true ;  
						//this.txtContactPerson.TabIndex = -1 ;
					}
				}
				this.txtContactPerson.Text = oAcct.ContactPerson.Trim() ;
				Trace.Warn("after Setting txtContactPerson");
				//IntroducerRefID 
				if ( oAcct.IntroducerRefIDLocked )
				{
					this.txtIntroducerRefID.Enabled = false ;
					this.cmdClientSearch.Disabled = true ; 				
					this.txtIntroducerRefID.TabIndex = -1;
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtIntroducerRefID.Enabled = false ;
						this.cmdClientSearch.Disabled = true ; 				
						this.txtIntroducerRefID.TabIndex = -1;
					}
				}
				Trace.Warn("after Setting IntroducerRefID 1");
				if (oAcct.IntroducerRefID == -1 )			
					this.txtIntroducerRefID.Text = ""; 
				else
					this.txtIntroducerRefID.Text = oAcct.IntroducerRefID.ToString().Trim()  ; 
				Trace.Warn("after Setting IntroducerRefID 2");
			
				//BillScheme 
				if ( oAcct.BillSchemeLocked)
				{
					this.txtBillScheme.Enabled = false ;  
					this.cmdBillScheme.Disabled = true ; 
					this.txtBillScheme.TabIndex = -1 ;

				}
				else
				{
					if (this.hdnBoStatus.Value == "1009" )
					{
						this.txtBillScheme.Enabled = false ;  
						this.cmdBillScheme.Disabled = true ; 
						this.txtBillScheme.TabIndex = -1 ;
					}
				}
				Trace.Warn("before Setting txtBillScheme");
				this.txtBillScheme.Text  = oAcct.BillScheme ;
				eDPBOS.NSDL.cBillScheme oBill = new eDPBOS.NSDL.cBillScheme(oAcct.BillScheme);
				oBill.DataConnection = this.oNSDLCon; 
				if(oBill.Initilize())
				{
					this.txtBillSchemeDesc.Value = oBill.SchemeDescription; 
				}	
				else
				{
					Trace.Warn(oBill.LastError.Message );    
				}			
				Trace.Warn("before Setting SchemeDescription");
				Trace.Warn(oBill.SchemeDescription); 

				//FaxIndemnity 
				if ( oAcct.FaxIndemnityLocked)
				{
					this.chkFaxIndemnity.Disabled = true ;				 
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.chkFaxIndemnity.Disabled = true ;				 
					}
				}
				this.chkFaxIndemnity.Checked  = oAcct.FaxIndemnity  ;  
				Trace.Warn("before Setting chkFaxIndemnity");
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

				 chkCSC.Checked= oAcct.PMLAClientWithSpecialCategory=="Y"?true:false;
				if(oAcct.PMLAOtherAccts  == "Y")
					chkOthers.Checked = true;
				else
					chkOthers.Checked = false;
		
				this.txtPMLARemarks.Value=oAcct.PMLARemarks;

				if(oAcct.DISIssuanceFlag == "Y")
				{
					this.chkDisBookNow.Checked=true;
				}
				else
				{
					this.chkDisBookLater.Checked = true;
				}
				
                //if(oAcct.FATCADetails.IndexOf("1")!=-1)
                //{
                //    chkFATCACountry.Checked = true;
                //    txtFATCACountry.Value = oAcct.FATCACountry;
                //    txtFATCACountry.Style["display"]="";
                //}
                //if(oAcct.FATCADetails.IndexOf("2")!=-1)
                //{
                //    chkFATCAPlace.Checked = true;
                //    txtFATCAPlace.Value = oAcct.FATCAPlace;
                //    txtFATCAPlace.Style["display"]="";
                //}
				//if(oAcct.FATCADetails.IndexOf("3")!=-1)
				//{
				//	chkFATCAIncome.Checked = true;
				//}

                if (oAcct.FATCADetails == "Y")
                    this.chkFATCAIncome.Checked = true;
                else
                    this.chkFATCAIncome.Checked = false;

                //this.txtFatcaCountryofBirth.Text = oAcct.FATCACountry.ToString();
               // this.txtFatcaPlaceofBirth.Text = oAcct.FATCAPlace.ToString();

                this.txtTINCountry.Text = oAcct.FATCATINCountry.ToString();
                this.txtTINNo.Text = oAcct.FATCATINNO.ToString();
                this.txtTINType.Text = oAcct.FATCATINTYPE.ToString();
                this.txtKYCRefNo1.Value = oAcct.KYCRefNo.ToString();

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

				if(oAcct.Estatment=="Y")
					ChkEStatement.Checked=true;
				else
					ChkEStatement.Checked=false;

				chkBSDA.Checked = (oAcct.BSDA == "Y");
				chkRGESS.Checked = (oAcct.RGESS == "Y");
                //17-10-16
                chkCCF.Checked = (oAcct.CCF == "Y");
				chkFirstEmailRTA.Checked = (oAcct.FirstEmailRTA == "Y");
				txtAadharIdFirstHolder.Value = oAcct.AadharIdFirstHolder;
				txtCustIdFirstHolder.Value = oAcct.CustIdFirstHolder;

				if(hdnDPMVersion.Value == "12.0")
				{
					if(oAcct.FirstHolderAuthFlag == "Y")
						chkFirstHolderAuthFlag.Checked = true;
					else
						chkFirstHolderAuthFlag.Checked = false;

					if(oAcct.SecondHolderAuthFlag == "Y")
						chkSecondHolderAuthFlag.Checked = true;
					else
						chkSecondHolderAuthFlag.Checked = false;

					if(oAcct.ThirdHolderAuthFlag  == "Y")
						chkThirdHolderAuthFlag.Checked = true;
					else
						chkThirdHolderAuthFlag.Checked = false;

					if(oAcct.CommodityFlag  == "Y")
						chkCommodityFlag.Checked = true;
					else
						chkCommodityFlag.Checked = false;

					txtIFSC.Text = oAcct.IFSC.Trim();
					this.txtFranchiseCode.Value=oAcct.FranchiseCode.Trim();

				}
				
				//StatementFrequiency 
				if ( oAcct.StatementFrequiencyLocked)
				{
					this.lstStatementFrequency.Disabled  = true ;  

				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.lstStatementFrequency.Disabled  = true ;  
					}
				}
				this.lstStatementFrequency.SelectedIndex  =	
					this.lstStatementFrequency.Items.IndexOf
					(lstStatementFrequency.Items.FindByValue(oAcct.StatementFrequiency )) ;

				//ITPANumber 
				if ( oAcct.ITPANumberLocked)
				{
					this.txtITPANo.Enabled  = false ;  
					this.txtITPANo.TabIndex = -1 ; 
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtITPANo.Enabled  = true ;  
						//this.txtITPANo.TabIndex = -1 ; 
					}
				}
				// Added on 28-03 by jigar
				//Reason: To make PAN No compulsory.
				// Start
				if(oAcct.SecondHolder.PAN != null)
					this.txtSecPAN.Text  = oAcct.SecondHolder.PAN.Trim(); 
				if(oAcct.ThirdHolder.PAN != null)
					this.txtTrdPAN.Text  = oAcct.ThirdHolder.PAN.Trim() ; 

				try
				{
					DateTime ClientActivationDate = oAcct.AcctOpeningDate;
					int StatusCode = oAcct.BeneficiaryStatusCode;
					string dt ="2006/10/01";
					string dt1 = "2006/04/01";
					
					DateTime DeadLineDate = System.DateTime.Parse(dt);
					DateTime StartDate =System.DateTime.Parse(dt1);
					DateTime CurrentDate = System.DateTime.Today;
				
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						if(oAcct.FirstHolderPanFlag == "Y")
						{
							this.chkCorpPanNo.Checked = true;
						}
						else
						{
							this.chkCorpPanNo.Checked = false;
						}
						this.chkCorpPanNo.Disabled= false;

						if(oAcct.SecondHolderPanFlag == "Y")
						{
							this.chkSecondHolderPanNo.Checked= true;	
						}
						else
						{
							this.chkSecondHolderPanNo.Checked= false;	
						}
						this.chkSecondHolderPanNo.Disabled= false;

						if(oAcct.ThirdHolderPanFlag == "Y")
						{
							this.chkThirdHolderPanNo.Checked= true;
						}
						else
						{
							this.chkThirdHolderPanNo.Checked= false;

						}
						this.chkThirdHolderPanNo.Disabled= false;

					}
					else
					{
						if(StatusCode == 6 || CurrentDate >= DeadLineDate || ClientActivationDate >= StartDate || oAcct.StatusCode.ToString() == "1001" || oAcct.StatusCode.ToString() == "1011" || oAcct.StatusCode.ToString() == "1003")//this.hdnBoStatus.Value.ToString() == "1001")
						{
							// Compulsory
					
					
							if(oAcct.FirstHolderPanFlag == "Y")
							{
								this.chkCorpPanNo.Checked = true;
							}
							else
							{
								this.chkCorpPanNo.Checked = false;
							}
							this.chkCorpPanNo.Disabled= true;

							if(oAcct.SecondHolderPanFlag == "Y")
							{
								this.chkSecondHolderPanNo.Checked= true;	
							}
							else
							{
								this.chkSecondHolderPanNo.Checked= false;	
							}
							this.chkSecondHolderPanNo.Disabled= false;

							if(oAcct.ThirdHolderPanFlag == "Y")
							{
								this.chkThirdHolderPanNo.Checked= true;
							}
							else
							{
								this.chkThirdHolderPanNo.Checked= false;

							}
							this.chkThirdHolderPanNo.Disabled= false;

						}
						else if ( ClientActivationDate < StartDate && CurrentDate < DeadLineDate)
						{
							// Not Compulsory
							if(this.txtITPANo.Enabled == true)
							{
								if(oAcct.FirstHolderPanFlag == "Y")
								{
									this.chkCorpPanNo.Checked = true;
								}
								else
								{
									this.chkCorpPanNo.Checked = false;
								}
								this.chkCorpPanNo.Disabled= false;
							}

					
							if(this.txtSecPAN.Enabled == true)
							{
								if( oAcct.SecondHolderPanFlag == "Y")
								{
									this.chkSecondHolderPanNo.Checked= true;
								}
								else
								{
									this.chkSecondHolderPanNo.Checked= false;
								}
								this.chkSecondHolderPanNo.Disabled= false;
							}
							if(this.txtTrdPAN.Enabled == true)
							{
								if(oAcct.ThirdHolderPanFlag == "Y")
								{
									this.chkThirdHolderPanNo.Checked= true;
								}
								else
								{
									this.chkThirdHolderPanNo.Checked= false;
								}
								this.chkThirdHolderPanNo.Disabled= false;
							}
					
						}
					}
				}
				catch(Exception ex)
				{
					string err="";
					err=ex.Message + ex.StackTrace ;
					Trace.Warn("ERROR : "+err);
				}

				if(oAcct.SecondHolder.MAPINid != null)
					this.txtSecMapinId.Text = oAcct.SecondHolder.MAPINid.Trim();
				if(oAcct.ThirdHolder.MAPINid != null)
					this.txtTrdMapinId.Text = oAcct.ThirdHolder.MAPINid.Trim();
				// End
				if(oAcct.ITPANumber != null)
					this.txtITPANo.Text = oAcct.ITPANumber.Trim() ; 
				if(oAcct.MAPINId != null)
					this.txtFstMapinId.Text = oAcct.MAPINId.Trim();
				if( oAcct.MobileNo != null)
					this.txtFstMobileNo.Text = oAcct.MobileNo.Trim();
				this.chkFstSMSFlag.Checked = oAcct.SMSFlag=="Y"?true:false;

				this.chkFstFamilyFlagMobile.Checked=oAcct.FirstHolderRelFlagForMobileno=="Y"?true:false;
				this.chkFstFamilyFlagEmail.Checked=oAcct.FirstHolderRelFlagForEmail=="Y"?true:false;
				this.ddlFirstHolderMobileRelation.SelectedValue=oAcct.FirstHolderRelCodeForMobileno ; 
				this.ddlFirstHolderEmailRelation.SelectedValue=oAcct.FirstHolderRelCodeForEmail  ;
				this.txtFirstHolderMobileName.Text =oAcct.FirstHolderRelNameforMobileno ;
				this.txtFirstHolderEmailName.Text=oAcct.FirstHolderRelNameforEmail   ;
				this.txtFirstHolderMobilePAN.Text=oAcct.FirstHolderRelPanforMobileno   ;
				this.txtFirstHolderEmailPAN.Text=oAcct.FirstHolderRelPanforEmail   ;

				// Tax deduct status
				if (oAcct.TaxDeductStatusLocked) 
				{
					this.txtDeductStatus.Enabled = false;
					this.txtDeductStatus.TabIndex = -1 ; 
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtDeductStatus.Enabled = true;
						//this.txtDeductStatus.TabIndex = -1 ; 
					}
				}
				this.txtDeductStatus.Text = oAcct.TaxDeductStatus; 
			

				//RBIReferenceNumber
				if ( oAcct.RBIReferenceNumberLocked)
				{
					this.txtRBIRefNo.Enabled  = false ;  
					this.txtRBIRefNo.TabIndex = -1 ; 
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtRBIRefNo.Enabled  = true ;  
						//this.txtRBIRefNo.TabIndex = -1 ; 
					}
				}
				this.txtRBIRefNo.Text = oAcct.RBIReferenceNumber.Trim() ; 	
				//RBIApprovalDate
				if ( oAcct.RBIApprovalDateLocked)
				{
					this.txtRBIApprovalDate.Disabled  = true ;  				
				}					
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtRBIApprovalDate.Disabled  = false ;  				
					}
				}
				if(oAcct.RBIApprovalDate != DateTime.MinValue) 
					this.txtRBIApprovalDate.Value   = oAcct.RBIApprovalDate.ToString("dd/MM/yyyy"); 
				else
					this.txtRBIApprovalDate.Value  = "dd/mm/yyyy";

				//Address LocalAddress ; 
				if ( oAcct.LocalAddressLocked)
				{
                    this.ddlDState.Enabled = false;
                    this.txtLAddress1.Enabled  = false;  
					this.txtLAddress2.Enabled  = false;  
					this.txtLAddress3.Enabled  = false;  
					this.txtLAddress4.Enabled  = false;  
					this.ddlLCountry.Enabled = false;
					this.txtLFax.Enabled 	   = false;
					this.txtLPhone.Enabled 	   = false ;
					this.txtLPIN.Enabled 	   = false;			

					this.txtLAddress1.TabIndex  = -1 ;  
					this.txtLAddress2.TabIndex  = -1 ;  
					this.txtLAddress3.TabIndex  = -1 ;  
					this.txtLAddress4.TabIndex  = -1 ;  
					this.txtLFax.TabIndex  = -1 ;  
					this.txtLPhone.TabIndex  = -1 ;  
					this.txtLPIN.TabIndex  = -1 ;  


				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
                        this.ddlDState.Enabled = true;
                        this.txtLAddress1.Enabled  = true;  
						this.txtLAddress2.Enabled  = true;  
						this.txtLAddress3.Enabled  = true;  
						this.txtLAddress4.Enabled  = true;  
						this.ddlLCountry.Enabled = true;
						this.txtLFax.Enabled 	   = true;
						this.txtLPhone.Enabled 	   = true ;
						this.txtLPIN.Enabled 	   = true;			

					}
				}
                if(oAcct.LocalAddress.LState!=null && oAcct.LocalAddress.Country=="356" && oAcct.LocalAddress.LState!="")
                this.ddlDState.SelectedValue = Convert.ToString(oAcct.LocalAddress.LState);
                this.txtLAddress1.Text = oAcct.LocalAddress.Address1.Trim();  
				this.txtLAddress2.Text = oAcct.LocalAddress.Address2.Trim();
				this.txtLAddress3.Text = oAcct.LocalAddress.Address3.Trim();
				this.txtLAddress4.Text = oAcct.LocalAddress.Address4.Trim();

                if ((this.ddlLCountry.Items.FindByValue(oAcct.LocalAddress.Country.ToString())) != null)
                {
                    if (oAcct.LocalAddress.Country != null && oAcct.LocalAddress.Country != "")
                        this.ddlLCountry.SelectedValue = Convert.ToString(oAcct.LocalAddress.Country.Trim());
                    else
                        this.ddlLCountry.SelectedValue = "";
                }
                else
                {
                    ListItem li = new ListItem(oAcct.LocalAddress.Country, oAcct.LocalAddress.Country);
                    this.ddlLCountry.Items.Add(li);
                    this.ddlLCountry.SelectedValue = li.Value;
                }    


                this.txtLFax.Text = oAcct.LocalAddress.FAX.Trim() ; 
				this.txtLPhone.Text = oAcct.LocalAddress.Phone.Trim() ; 
				this.txtLPIN.Text = oAcct.LocalAddress.ZIP.Trim() ;
			
				//Address ForeignAddress
				if ( oAcct.ForeignAddressLocked)
				{
                    ddlDState1.Enabled = false;
				}
			
				//Address CorrespondanceAddress 
				if ( oAcct.CorrespondanceAddressLocked )
				{
					this.txtCAddress1.Enabled   = false ;  
					this.txtCAddress2.Enabled   = false ;  
					this.txtCAddress3.Enabled   = false ;  
					this.txtCAddress3.Enabled   = false ;  
					this.txtCAddress4.Enabled   = false ;
				    this.ddlCCountry.Enabled = false;
                    this.ddlCState.Enabled = false;
					this.txtCPhone.Enabled		= false ; 
					this.txtCPIN .Enabled = false ;				
					this.txtEmail.Enabled = false  ;
					txtAlternateEmail.Enabled = false  ;
                    this.ddlDState1.Enabled = false;
                    this.txtCAddress1.TabIndex  = -1 ;  
					this.txtCAddress2.TabIndex  = -1 ;  
					this.txtCAddress3.TabIndex  = -1 ;  
					this.txtCAddress3.TabIndex  = -1 ;  
					this.txtCAddress4.TabIndex  = -1 ;  
					this.txtCPhone.TabIndex  = -1 ;  
					this.txtCPIN.TabIndex  = -1 ;  
					this.txtEmail.TabIndex  = -1 ;  
					this.txtAlternateEmail.TabIndex  = -1 ;  

				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtCAddress1.Enabled   = true ;  
						this.txtCAddress2.Enabled   = true ;  
						this.txtCAddress3.Enabled   = true ;  
						this.txtCAddress3.Enabled   = true ;  
						this.txtCAddress4.Enabled   = true ;
						this.ddlCCountry.Enabled = true;
                        this.ddlCState.Enabled = true;
						this.txtCPhone.Enabled		= true ; 
						this.txtCPIN .Enabled = true ;				
						this.txtEmail.Enabled = true  ;
						this.txtAlternateEmail.Enabled = true  ;
                        this.ddlDState1.Enabled = true;

                    }
				}
                //			this.txtCAddress1.Text   =    oAcct.CorrespondanceAddress.Address1.Trim() ; 
                //			this.txtCAddress2.Text  =  oAcct.CorrespondanceAddress.Address2.Trim()   ;
                //			this.txtCAddress3.Text   = oAcct.CorrespondanceAddress.Address3.Trim() ;
                //			this.txtCAddress4.Text   =oAcct.CorrespondanceAddress.Address4.Trim() ;			
                //			this.txtCPhone.Text   	= oAcct.CorrespondanceAddress.Phone.Trim() ;
                //			this.txtCPIN.Text  	   = oAcct.CorrespondanceAddress.ZIP.Trim() ;			
                //			this.txtEmail.Text  = oAcct.CorrespondanceAddress.Email.Trim() ; 
                if ((this.ddlDState1.Items.FindByValue(oAcct.ForeignAddress.CState.ToString())) != null)
                {
                    if (oAcct.ForeignAddress.CState != null && oAcct.ForeignAddress.Country == "356" && oAcct.ForeignAddress.CState != "")
                        this.ddlDState1.SelectedValue = Convert.ToString(oAcct.ForeignAddress.CState);
                }
                else
                {
                    ListItem li = new ListItem(oAcct.ForeignAddress.CState, oAcct.ForeignAddress.CState);
                    this.ddlDState1.Items.Add(li);
                    this.ddlDState1.SelectedValue = li.Value;
                }
                this.txtCAddress1.Text   =    oAcct.ForeignAddress.Address1.Trim() ; 
				this.txtCAddress2.Text  =  oAcct.ForeignAddress.Address2.Trim()   ;
				this.txtCAddress3.Text   = oAcct.ForeignAddress.Address3.Trim() ;
				this.txtCAddress4.Text   =oAcct.ForeignAddress.Address4.Trim() ;

                if ((this.ddlCCountry.Items.FindByValue(oAcct.ForeignAddress.Country.ToString())) != null)
                {
                    if (oAcct.ForeignAddress.Country != null && oAcct.ForeignAddress.Country != "")
                        this.ddlCCountry.SelectedValue = Convert.ToString(oAcct.ForeignAddress.Country);
                }
                else
                {
                    ListItem li = new ListItem(oAcct.ForeignAddress.Country, oAcct.ForeignAddress.Country);
                    this.ddlCCountry.Items.Add(li);
                    this.ddlCCountry.SelectedValue = li.Value;
                }

                if ((this.ddlCState.Items.FindByValue(oAcct.ForeignAddress.State.ToString())) != null)
                {
                    if (oAcct.ForeignAddress.State != null && oAcct.ForeignAddress.State != "" && oAcct.ForeignAddress.Country == "356")
                        this.ddlCState.SelectedValue = oAcct.ForeignAddress.State;
                }
                else
                {
                    ListItem li = new ListItem(oAcct.ForeignAddress.State, oAcct.ForeignAddress.State);
                    this.ddlCState.Items.Add(li);
                    this.ddlCState.SelectedValue = li.Value;
                }

                    
				this.txtCPhone.Text   	= oAcct.ForeignAddress.Phone.Trim() ;
				this.txtCPIN.Text  	   = oAcct.ForeignAddress.ZIP.Trim() ;			
				this.txtEmail.Text  = oAcct.CorrespondanceAddress.Email.Trim() ; 
				this.txtAlternateEmail.Text  = oAcct.AlternateEmailId.Trim() ; 

				if(oAcct.AddressPrefFlag.Trim().ToUpper() == "N")
				{
					lstAddressPref.Value="N";
				}
				else
				{
					lstAddressPref.Value="Y";
				}

				//Holder SeconHolder 
				if ( oAcct.SecondHolderLocked)
				{				
					this.txtSecHolderName.Enabled  = false ;
					//this.txtShortName.Enabled  = false ;
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtSecHolderName.Enabled  = false ;
						//this.txtShortName.Enabled  = true ;
					}
				}
			
				this.txtSecHolderName.Text  = oAcct.SecondHolder.HolderName.Trim() ;  
			
				// short name	
				this.txtShortName.Text  = oAcct.ShortName.Trim() ; 

				//Holder ThirdHolder 
		
				if ( oAcct.ThirdHolderLocked)
				{
					this.txtTrdHolderName.Enabled  = false ;				
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtTrdHolderName.Enabled  = false ;				
					} 
				}
			
				this.txtTrdHolderName.Text   = oAcct.ThirdHolder.HolderName.Trim() ;  			
				
				if(oAcct.Poa_flag!=null && oAcct.Poa_flag=="Y")
					this.chkPOAFlag.Checked=true;
				else
					this.chkPOAFlag.Checked=false;

				if(oAcct.PoaFlagLocked)
				{
					chkPOAFlag.Disabled=true;
				}
				else
				{
					chkPOAFlag.Disabled=false;
				}

				//Bank DividentBank
				if ( oAcct.DividentBankLocked) 
				{
					this.txtBnkAccntNo.Enabled   = false ;  
					this.txtBnkAddress.Enabled  = false ;
					this.txtBnkAddress2.Enabled = false ;
					this.txtBnkAddress3.Enabled = false ; 
					this.txtBnkAddress4.Enabled = false ;  

			
					this.txtBnkMICR.Enabled = false ;
					this.txtBnkName.Enabled = false ; 
					this.txtBnkPIN.Enabled 	= false ;
                    this.txtGSTIN.Disabled = true;
					this.cmdDivBankSearch.Disabled = true ; 
					this.lstBnkAccntType.Disabled = true ;

					this.txtBnkAccntNo.TabIndex  = -1 ;  
					this.txtBnkAddress.TabIndex  = -1 ;  
					this.txtBnkAddress2.TabIndex  = -1 ;  
					this.txtBnkAddress3.TabIndex  = -1 ; 
					this.txtBnkAddress4.TabIndex   = -1 ;  
					this.txtBnkMICR.TabIndex  = -1 ;  
					this.txtBnkName.TabIndex  = -1 ;  
					this.txtBnkPIN.TabIndex  = -1 ;  
				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtBnkAccntNo.Enabled   = true ;  
						this.txtBnkAddress.Enabled  = true ;
						this.txtBnkAddress2.Enabled = true;
						this.txtBnkAddress3.Enabled = true ; 
						this.txtBnkAddress4.Enabled = true ;  
			
						this.txtBnkMICR.Enabled = true ;
						this.txtBnkName.Enabled = true ; 
						this.txtBnkPIN.Enabled 	= true ; 
						this.cmdDivBankSearch.Disabled = false ; 
						this.lstBnkAccntType.Disabled = false ;

					}
				}


				//if (this.hdnStatusCode.Value  == AccountManager.CAPTURED_AT_DPM.ToString() )
				//	this.lstBnkAccntType.Disabled = false ; 

				this.txtBnkAccntNo.Text = oAcct.DividentBank.AccountNumber.Trim() ; 
				this.txtBnkAddress.Text = oAcct.DividentBank.Address1.Trim() ;
				this.txtBnkAddress2.Text = oAcct.DividentBank.Address2.Trim() ;
				this.txtBnkAddress3.Text =oAcct.DividentBank.Address3.Trim() ;			
				this.txtBnkAddress4.Text =oAcct.DividentBank.Address4.Trim()  ;						
				this.txtBnkMICR.Text =oAcct.DividentBank.MICR.Trim() ;
				this.hdnBnkBranchCode.Value =  oAcct.ChargesBank.BankCode;
				this.txtBnkName.Text =oAcct.DividentBank.Name.Trim() ;
				this.txtBnkPIN.Text =oAcct.DividentBank.PIN.Trim() ;
                this.txtGSTIN.Value = oAcct.DividentBank.GSTIN.Trim();
				this.lstBnkAccntType.SelectedIndex = 
					this.lstBnkAccntType.Items.IndexOf(this.lstBnkAccntType.Items.FindByValue(oAcct.DividentBank.AccountType));				
				//ADDED BY RAGHUNATH : 
				this.txtNatureOfBusiness.Text = oAcct.DividentBank.NatureOfBusiness;
				this.lstFinancialStatus.Value = oAcct.DividentBank.FinancialStatus;
				//Bank ChargesBank 
				if ( oAcct.ChargesBankLocked)
				{
					this.chkCopyDivBank.Disabled = true ;
					this.txtCBankAcctNumber.Enabled = false;
					this.txtCBankName.Enabled = false;
					this.txtCBranchName.Disabled = true;
					this.txtCMICR.Enabled = false;
					this.txtCBankCode.Enabled = false ;				
					this.lstCBankAccntType.Disabled = true ; 
					this.cmdPaymentBankBtn.Disabled = true ; 

				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.chkCopyDivBank.Disabled = false;
						this.txtCBankAcctNumber.Enabled = true;
						this.txtCBankName.Enabled = true;
						this.txtCBranchName.Disabled = false;
						this.txtCMICR.Enabled = true;
						this.txtCBankCode.Enabled = true;				
						this.lstCBankAccntType.Disabled = false; 
						this.cmdPaymentBankBtn.Disabled = false; 

					}
				}

				this.txtCBankAcctNumber.Text  = oAcct.ChargesBank.AccountNumber.ToString().Trim() ; 
				this.txtCBankName.Text  = oAcct.ChargesBank.Name;
				this.txtCBranchName.Value  = oAcct.ChargesBank.Branch ;
				this.txtCBankName.Attributes["TITLE"]   = oAcct.ChargesBank.Name
					+ "(" +oAcct.ChargesBank.Branch + ")"; 
				this.txtCMICR.Text  = oAcct.ChargesBank.MICR ; 											
				this.txtCBankCode.Text =  oAcct.ChargesBank.BankCode ; 		
	
				/// check is database returns null 
				/// value for charges bank type 
				if(oAcct.ChargesBank.AccountType!= null )
				{
					this.lstCBankAccntType.SelectedIndex  =  
						this.lstCBankAccntType.Items.IndexOf(this.lstCBankAccntType.Items.FindByValue(oAcct.ChargesBank.AccountType.ToString() )) ;			   					
				}
				//PaymentDetails PaymentDetails 
				if ( oAcct.PaymentDetailsLocked)
				{
					this.txtPDBankName.Enabled		= false ;  
					this.txtPDCash.Enabled			= false ;   
					this.txtPDChequeAmount.Enabled  = false ;  
					this.txtPDChequeNumber.Enabled  = false ;  
					this.txtPDDepoRecNo.Enabled		= false ;  
					this.txtPDFees.Enabled			= false ;  
					this.txtPDRecepient.Enabled		= false ;  
					this.txtPDDepositAmt.Enabled	= false ;  
					this.lstPDPM.Enabled = false ; 

					this.txtPDBankName.TabIndex = -1 ;  
					this.txtPDCash.TabIndex = -1 ;  
					this.txtPDChequeAmount.TabIndex = -1 ;  
					this.txtPDChequeNumber.TabIndex = -1 ;  
					this.txtPDDepoRecNo.TabIndex = -1 ;  
					this.txtPDFees.TabIndex = -1 ;  
					this.txtPDRecepient.TabIndex = -1 ;  
					this.txtPDDepositAmt.TabIndex = -1 ;  
					this.lstPDPM.TabIndex = -1 ;  


				}
				else
				{
					if (this.hdnBoStatus.Value == "1007" ||this.hdnBoStatus.Value == "1008" ||this.hdnBoStatus.Value == "1009" )
					{
						this.txtPDBankName.Enabled		= true ;  
						this.txtPDCash.Enabled			= true ;   
						this.txtPDChequeAmount.Enabled  = true ;  
						this.txtPDChequeNumber.Enabled  = true ;  
						this.txtPDDepoRecNo.Enabled		= true ;  
						this.txtPDFees.Enabled			= true ;  
						this.txtPDRecepient.Enabled		= true ;  
						this.txtPDDepositAmt.Enabled	= true ;  
						this.lstPDPM.Enabled = true ; 

					}
				}
				this.txtPDBankName.Text  = oAcct.oPaymentDetails.BankName.Trim() ;		
				this.txtPDCash.Text = oAcct.oPaymentDetails.CashAmount.ToString().Trim()=="-1" ? "" :oAcct.oPaymentDetails.CashAmount.ToString().Trim() ;
				this.txtPDChequeAmount.Text  = oAcct.oPaymentDetails.ChequeAmount.ToString()=="-1" ? "" :oAcct.oPaymentDetails.ChequeAmount.ToString().Trim() ;
				this.txtPDChequeNumber.Text  = oAcct.oPaymentDetails.ChequeNumber.Trim(); 
				this.txtPDDepositAmt.Text  	= oAcct.oPaymentDetails.DepositAmount.ToString().Trim()=="-1" ? "" : oAcct.oPaymentDetails.DepositAmount.ToString().Trim() ;
				this.txtPDDepoRecNo.Text  = oAcct.oPaymentDetails.DepositReceiptNumber.Trim();
				if (oAcct.oPaymentDetails.MembershipFees.ToString().Trim()=="-1" || oAcct.oPaymentDetails.MembershipFees.ToString().Trim()=="0")
					this.txtPDFees.Text  = "" ;
				else 
					this.txtPDFees.Text      = oAcct.oPaymentDetails.MembershipFees.ToString().Trim() ;						  		
				this.txtPDRecepient.Text  =	oAcct.oPaymentDetails.ReceiptNumber.Trim();			
				this.lstPDPM.SelectedIndex  =  
					this.lstPDPM.Items.IndexOf(lstPDPM.Items.FindByValue(oAcct.oPaymentDetails.PaymentMode.ToString().Trim() )) ;			   					
				//ArrayList DocumentRecieved    
				if (oAcct.DocumentRecievedLocked)
				{				
					this.ChklstDocumentRecieved.Enabled = false ; 				
				}
				else
				{
					if (this.hdnBoStatus.Value == "1009" )
					{
						this.ChklstDocumentRecieved.Enabled = false ; 				
					}
				}


				foreach(ListItem document in ChklstDocumentRecieved.Items)
				{
				
					foreach(string DocumentCode in oAcct.oDocumentRecieved)
					{

						if (document.Value.ToString().CompareTo(DocumentCode)==0 )
						{
							document.Selected = true ;				
  
						}
					
					}								
 
				}

				//ArrayList Signatories 
				if ( oAcct.SignatoriesLocked)
				{			
					this.cmdAddSignatory.Disabled = true ;									
				}
				else
				{
					if (this.hdnBoStatus.Value == "1009" )
					{
						this.cmdAddSignatory.Disabled = true ;									
					}
				}

				if(hdnDPMVersion.Value == "12.0" )
				{
					if (Request.Form["lstHolderNo"]!=null )
					{
						if(oAcct.POADetails.Count==0)
						{
							oAcct.POADetails = ((ArrayList) Session["POADetails"]);
						}
					}
				}

				if (System.Int32.Parse(this.hdnBoStatus.Value.Trim())>= 1004 && System.Int32.Parse(this.hdnBoStatus.Value.Trim())!= 1011)
				{
					//txtShortName.Enabled=false;
					//txtName.Enabled=false;
					txtSecHolderName.Enabled=false;
					txtTrdHolderName.Enabled=false;
					txtBeneficiaryStatus.Enabled=false;
					txtAcctOpeningDate.Enabled=false;
					txtAcctClosureDate.Enabled=false;
					//txtARN.Enabled=false;
					lstAccntType.Disabled=true;
					lstAcctSubType.Disabled=true;
					////
					//				txtNatureOfBusiness.Enabled = false;
					//				lstFinancialStatus.Disabled = true;

					txtIntroducerRefID.Enabled=false;
					cmdClientSearch.Disabled=true;
					hdnGroupId.Disabled=true;
					txtGroup.Enabled=false;
					cmdGroupSearch.Disabled=true;

				}


			
				/// Allow to modify Second Holder & Third Holder name if it is not blank.	
				if (this.hdnBoStatus.Value == "1007")
				{				
					if(txtTrdHolderName.Text.Trim() != "")
					{
						this.txtTrdHolderName.Enabled  = true ;
						this.txtTrdHolderName.ReadOnly = false;
					}
					if(txtSecHolderName.Text.Trim() != "")
					{
						this.txtSecHolderName.Enabled  = true;				
						this.txtSecHolderName.ReadOnly = false;
					}
				}
				/// 

				if(hdnDPMVersion.Value == "12.0")
				{
					foreach (POA oPOAEle in oAcct.POADetails)
					{
						if(this.hdnRefNoPOA.Value != "")
						{
							sRefNo =int.Parse(this.hdnRefNoPOA.Value);
						}
						sRefNo = (sRefNo*1) + 1 ;
						this.hdnRefNoPOA.Value = sRefNo.ToString() ;

						System.Web.UI.HtmlControls.HtmlTableCell newCell0 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell1 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell2 =  new HtmlTableCell();					   
						System.Web.UI.HtmlControls.HtmlTableCell newCell3 =  new HtmlTableCell();
						System.Web.UI.HtmlControls.HtmlTableCell newCell4 =  new HtmlTableCell();
						System.Web.UI.HtmlControls.HtmlTableCell newCell5 =  new HtmlTableCell();
						System.Web.UI.HtmlControls.HtmlTableCell newCell6 =  new HtmlTableCell();

						System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();				
					
						System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();
					
						if (oAcct.SignatoriesLocked)
						{
							bool SecHldrFlag=false;
							bool TrdHldrFlag=false;

							if(txtSecHolderName.Text.Trim() != "")
								SecHldrFlag=true;

							if(txtTrdHolderName.Text.Trim() != "")
								TrdHldrFlag=true;

							if(SecHldrFlag == true && TrdHldrFlag== true )
							{
								if(oPOAEle.HolderIndicator == 1)
									newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";	
								else if(oPOAEle.HolderIndicator == 2)
									newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";	
								else
									newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' >2nd Holder</option><option value='3' selected>3rd Holder</option></select>";	


							}
							else if(SecHldrFlag == true && TrdHldrFlag== false )
							{
								if(oPOAEle.HolderIndicator == 1)
									newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected >1st Holder</option><option value='2' >2nd Holder</option></select>";
								else
									newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option></select>";

							}
							else
							{
								if(oPOAEle.HolderIndicator == 1)
									newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected>1st Holder</option></select>";

							}
							newRow.Cells.Add(newCell0);

							if(oPOAEle.POAType == "H")
								newCell1.InnerHtml = "<select name='lstPoaType' disabled='true' id='lstPoaType' > <option value='0' >--Select--</option><option value='H'  selected>Individual POA</option><option value='C' >Corporate POA</option></select>";
							else if(oPOAEle.POAType == "C")
								newCell1.InnerHtml = "<select name='lstPoaType' disabled='true' id='lstPoaType' > <option value='0' >--Select--</option><option value='H'>Individual POA</option><option value='C' selected>Corporate POA</option></select>";
							else
								newCell1.InnerHtml = "<select name='lstPoaType' disabled='true' id='lstPoaType' > <option value='0' selected>--Select--</option><option value='H'>Individual POA</option><option value='C' >Corporate POA</option></select>";
							
							newRow.Cells.Add(newCell1);

							newCell2.InnerHtml = "<INPUT MaxLength='8'  onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText' id='txtPoaId"+ sRefNo+"' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '"+ oPOAEle.POAID +"'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick("+ sRefNo+");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
							newRow.Cells.Add(newCell2);

							if(oPOAEle.CreationDate !=  DateTime.MinValue)
								newCell3.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.CreationDate.ToString("dd/MM/yyyy") + "'>";
							else
								newCell3.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>";

							newRow.Cells.Add(newCell3);

							if(oPOAEle.DeactivationDate !=  DateTime.MinValue)
								newCell4.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.DeactivationDate.ToString("dd/MM/yyyy") + "' >";
							else
								newCell4.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >";
							newRow.Cells.Add(newCell4);

							newCell5.InnerHtml = "<INPUT  MaxLength='255' readOnly onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtRemarks' name = 'txtRemarks' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value='" + oPOAEle.Remarks + "' >";	
							newRow.Cells.Add(newCell5);
		
					

							this.tblPOADetails.Rows.Add( newRow	);
							string rowId  = newRow.UniqueID ;
							newRow.ID = rowId ;
							newCell6.InnerHtml = "<INPUT class='inputButton' disabled='true' id='cmdRemovePOADetails' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemovePOADetails_onClick("+ rowId +")' type='button' value='-' name='cmdRemovePOADetails'>";
							newRow.Cells.Add(newCell6);
						}
						else
						{
							bool SecHldrFlag=false;
							bool TrdHldrFlag=false;

							if(txtSecHolderName.Text.Trim() != "")
								SecHldrFlag=true;

							if(txtTrdHolderName.Text.Trim() != "")
								TrdHldrFlag=true;

							if(SecHldrFlag == true && TrdHldrFlag== true )
							{
								if(oPOAEle.HolderIndicator == 1)
									newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";	
								else if(oPOAEle.HolderIndicator == 2)
									newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";	
								else
									newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' >2nd Holder</option><option value='3' selected>3rd Holder</option></select>";	


							}
							else if(SecHldrFlag == true && TrdHldrFlag== false )
							{
								if(oPOAEle.HolderIndicator == 1)
									newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected >1st Holder</option><option value='2' >2nd Holder</option></select>";
								else
									newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option></select>";

							}
							else
							{
								if(oPOAEle.HolderIndicator == 1)
									newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected>1st Holder</option></select>";

							}
							newRow.Cells.Add(newCell0);

							if(oPOAEle.POAType == "H")
								newCell1.InnerHtml = "<select name='lstPoaType'  id='lstPoaType' > <option value='0' >--Select--</option><option value='H'  selected>Individual POA</option><option value='C' >Corporate POA</option></select>";
							else if(oPOAEle.POAType == "C")
								newCell1.InnerHtml = "<select name='lstPoaType'  id='lstPoaType' > <option value='0' >--Select--</option><option value='H'>Individual POA</option><option value='C' selected>Corporate POA</option></select>";
							else
								newCell1.InnerHtml = "<select name='lstPoaType'  id='lstPoaType' > <option value='0' selected>--Select--</option><option value='H'>Individual POA</option><option value='C' >Corporate POA</option></select>";
							
							newRow.Cells.Add(newCell1);

							newCell2.InnerHtml = "<INPUT MaxLength='8'  onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText' id='txtPoaId"+ sRefNo+"' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '"+ oPOAEle.POAID +"'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick("+ sRefNo+");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
							newRow.Cells.Add(newCell2);

							if(oPOAEle.CreationDate !=  DateTime.MinValue)
								newCell3.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.CreationDate.ToString("dd/MM/yyyy") + "'>";
							else
								newCell3.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>";

							newRow.Cells.Add(newCell3);

							if(oPOAEle.DeactivationDate !=  DateTime.MinValue)
								newCell4.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.DeactivationDate.ToString("dd/MM/yyyy") + "' >";
							else
								newCell4.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >";
							newRow.Cells.Add(newCell4);

							newCell5.InnerHtml = "<INPUT  MaxLength='255'  onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtRemarks' name = 'txtRemarks' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value='" + oPOAEle.Remarks + "' >";	
							newRow.Cells.Add(newCell5);
		
					

							this.tblPOADetails.Rows.Add( newRow	);
							string rowId  = newRow.UniqueID ;
							newRow.ID = rowId ;
							newCell6.InnerHtml = "<INPUT class='inputButton'  id='cmdRemovePOADetails' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemovePOADetails_onClick("+ rowId +")' type='button' value='-' name='cmdRemovePOADetails'>";
							newRow.Cells.Add(newCell6);

						}
	
					}
				}


				foreach (Signatory oSignatory in oAcct.Signatories)
				{

					if(this.hdnRefNo.Value != "")
					{
						sSigRefNo =int.Parse(this.hdnRefNo.Value);
					}
					sSigRefNo = (sSigRefNo*1) + 1 ;
					this.hdnRefNo.Value = sSigRefNo.ToString() ;

					System.Web.UI.HtmlControls.HtmlTableCell newCell0 =  new HtmlTableCell();					   
					System.Web.UI.HtmlControls.HtmlTableCell newCell1 =  new HtmlTableCell();					   
					System.Web.UI.HtmlControls.HtmlTableCell newCell2 =  new HtmlTableCell();					   
					System.Web.UI.HtmlControls.HtmlTableCell newCell3 =  new HtmlTableCell();
					System.Web.UI.HtmlControls.HtmlTableCell newCell4 =  new HtmlTableCell();   
					System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();				
					System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();								
			
				
					if ( oAcct.SignatoriesLocked)
					{
						// lock add button					
						this.cmdAddSignatory.Style.Add("display","none");
						///newCell2.Disabled = true ;
						///newCell1.Disabled = true ;					
						newCell3.Disabled = true ;
						if(hdnDPMVersion.Value == "12.0")
						{
							newCell0.InnerHtml = "<INPUT enabled='false' readOnly id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ (oSignatory.SignatoryId != -1 ? oSignatory.SignatoryId.ToString() : "") +"' >";				
							//newCell0.InnerHtml += "&nbsp; <INPUT class='inputButton' id='cmdSignatoryHelpList' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick()' type='button' value='S' name='cmdSignatoryHelpList'>";
						}
						else	
							newCell0.InnerHtml = "<INPUT enabled='false' readOnly id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ oSignatory.Reference.Replace(",",";") +"' >";				
						//newCell0.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' readOnly id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ oSignatory.Reference.Replace(",",";") +"' >";				

						newRow.Cells.Add(newCell0);
						newCell1.InnerHtml = "<INPUT MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryName' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '"+ oSignatory.Name.Replace(",",";") +"'>";								
						newRow.Cells.Add (newCell1) ;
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
								strIndicator = "1st Holder Authorised signaroty";
								break;
							case 12:
								strIndicator = "2nd  Holder Authorised signaroty ";
								break;
							case 13 :
								strIndicator = "3rd Holder Authorised signaroty";
								break;									
						}
						this.tblSignatories.Rows.Add( newRow );
						string rowId  = newRow.UniqueID ;
						newRow.ID = rowId ;
						newCell2.InnerHtml = "<INPUT readOnly class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' name='txtCategoryText' value = '"+ strIndicator +"'>"
							+ "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '"+oSignatory.Indicator +"' >";									

						newRow.Cells.Add (newCell2) ;
						
						newCell4.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSigReference'  class='inputText'  name= 'txtSigReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ oSignatory.Reference.Replace(",",";")  +"' >";				
						newRow.Cells.Add(newCell4);

						newCell3.InnerHtml = "<INPUT readOnly class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' type='button' value='-' name='cmdRemoveSignatory'>" ;				
						newRow.Cells.Add (newCell3) ;

					}
					else 
					{
						if(hdnDPMVersion.Value == "12.0")
						{
							//newCell0.InnerHtml = "<INPUT MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ (oSignatory.SignatoryId != -1 ? oSignatory.SignatoryId.ToString() : "") +"' >";	
							newCell0.InnerHtml = "<INPUT MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' id='txtReference"+ sSigRefNo+"'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ (oSignatory.SignatoryId != -1 ? oSignatory.SignatoryId.ToString() : "") +"' >";	
							newCell0.InnerHtml += "&nbsp; <INPUT class='inputButton' id='cmdSignatoryHelpList' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick("+ sSigRefNo+")' type='button' value='S' name='cmdSignatoryHelpList'>";
						}
						else
							newCell0.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ oSignatory.Reference.Replace(",",";")  +"' >";				
						newRow.Cells.Add(newCell0);

						newCell1.InnerHtml = "<INPUT id='txtSignatoryName"+ sSigRefNo+"' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '"+ oSignatory.Name.Replace(",",";") +"'>";								
						newRow.Cells.Add (newCell1) ;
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
								strIndicator = "1st Holder Authorised signaroty";
								break;
							case 12:
								strIndicator = "2nd  Holder Authorised signaroty ";
								break;
							case 13 :
								strIndicator = "3rd Holder Authorised signaroty";
								break;									
						}
						this.tblSignatories.Rows.Add( newRow );
						string rowId  = newRow.UniqueID ;
						newRow.ID = rowId ;
						newCell2.InnerHtml = "<INPUT class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '"+ strIndicator +"'>"
							+ "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '"+oSignatory.Indicator +"' >";									
						newRow.Cells.Add (newCell2) ;

						newCell4.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSigReference'  class='inputText'  name= 'txtSigReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ oSignatory.Reference.Replace(",",";")  +"' >";				
						newRow.Cells.Add(newCell4);

						newCell3.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick("
							+ rowId
							+")' type='button' value='-' name='cmdRemoveSignatory'>" ;				
						newRow.Cells.Add (newCell3) ;


										
					}
									
				}
			
					
				Trace.Warn("Fill Form Function End");
			}
			catch(Exception e)
			{
				lblTitle.Text = e.Message + " : " +e.StackTrace.ToString();
				Trace.Warn(e.Message + " : " +e.StackTrace.ToString()); 
			
			}
		}
		/// <summary>
		/// This function throws xml string for Acct type and subtype in browser
		/// </summary>
		private void outXmlForBeneficiaryAcctTypes()
		{
			//General Details : Render xml for Account Type 			
			AccountManager oAM = new AccountManager();
			oAM.dataConnection = this.oNSDLCon ;				
			string script = "";		
			script += "<xml id='XMLAccntTypesDetails'>" ;		
			script += oAM.GetBeneficiaryAccountTypesDetailsXML(AccountManager.ACCOUNT_TYPE_CORPORATE);
			script += "</xml>" ;		
			this.RegisterClientScriptBlock("xml", script);			
		}
		/// <summary>
		/// This function binds list controls on the form with values from database masters
		/// </summary>
		private bool pageBind()
		{
			//General Details : Render xml for Account Type 			
			AccountManager oAM = new AccountManager();
			oAM.dataConnectionNSDL = this.oNSDLCon ;			
			oAM.dataConnection = this.oSYSCon ;
			NameValueCollection oOccupations = new NameValueCollection();
			oOccupations = oAM.GetOccupations(); 			

			// Financial Details ->   Account Type,Other Details     ->   Account Type
			this.lstBnkAccntType.Items.Clear(); 		
			//this.lstCBankAccntType.Items.Clear();  

			System.Web.UI.WebControls.ListItem  lstItem = new ListItem();   
			lstItem.Text = "";
			lstItem.Value = "-1";
			lstBnkAccntType.Items.Add(lstItem);
	 
			NameValueCollection oBankAccntTypes = new NameValueCollection();
			oBankAccntTypes = oAM.GetBankAccntTypes(); 
			for (int i=oBankAccntTypes.AllKeys.Length-1  ;i>=0; i--)			
			{
				System.Web.UI.WebControls.ListItem  oAccountType = new ListItem();   
				oAccountType.Text = oBankAccntTypes.GetKey(i);
				oAccountType.Value = oBankAccntTypes.GetValues(i)[0]; 		
				this.lstBnkAccntType.Items.Add(oAccountType);  
				//	this.lstCBankAccntType.Items.Add(oAccountType);  
			}
			// Signatories       ->   Category 
			// Other Details     ->   Statement Frequency
			this.lstStatementFrequency.Items.Clear(); 
			NameValueCollection oFrequencies = new NameValueCollection();
			oFrequencies = oAM.GetFrequencies();
			for (int i = oFrequencies.AllKeys.Length -1  ;i>=0; i--)			
			{
				System.Web.UI.WebControls.ListItem  oFrequency = new ListItem();   
				oFrequency.Text = oFrequencies.GetKey(i);
				oFrequency.Value = oFrequencies.GetValues(i)[0]; 		
				this.lstStatementFrequency.Items.Add(oFrequency);  
			}	
			
			oDVMobileEmailRelation = oAM.GetMobileEmailCorpRelationShipMaster();
			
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

            //Bind State Master For SBI CAP
            #region SBI CAP Dropdowl list Bind
            dpmState = oAM.GetDPMStateMaster();
            ddlDState.Items.Clear();
            ddlDState.DataSource = dpmState;
            ddlDState.DataTextField = "STATE_NAME";
            ddlDState.DataValueField = "STATE_CODE";
            this.ddlDState.DataBind();
            ddlDState1.Items.Clear();
            ddlDState1.DataSource = dpmState;
            ddlDState1.DataTextField = "STATE_NAME";
            ddlDState1.DataValueField = "STATE_CODE";
            this.ddlDState1.DataBind();

            oDVState = oAM.GetStateMaster();
			
			ddlBnkAddress4.Items.Clear();
			ddlBnkAddress4.DataSource = oDVState;
			ddlBnkAddress4.DataTextField = "STATE_NAME";
			ddlBnkAddress4.DataValueField = "STATE_VALUE";
			this.ddlBnkAddress4.DataBind();
			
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

            oDVCorState = oAM.GetGSTStateMaster();
            ddlCState.Items.Clear();
            ddlCState.DataSource = oDVCorState;
            ddlCState.DataTextField = "STATE_NAME";
            ddlCState.DataValueField = "STATE_CODE";
            this.ddlCState.DataBind();
			#endregion

			#region PMLA Country Dropdown list Bind
			oDVCountry = oAM.GetCountryMaster();

			
			ddlLCountry.DataSource=oDVCountry;
			ddlLCountry.DataTextField= "COUNTRY_NAME";
			ddlLCountry.DataValueField="COUNTRY_CODE";
			ddlLCountry.DataBind();

			ddlCCountry.DataSource=oDVCountry;
			ddlCCountry.DataTextField= "COUNTRY_NAME";
			ddlCCountry.DataValueField="COUNTRY_CODE";
			ddlCCountry.DataBind();
			#endregion

			//ADDED BY RAGHUNATH : TO GET FINANCIAL STATUS
			this.lstFinancialStatus.Items.Clear();
			eDPBOS.NSDL.IndAccount indAct = new IndAccount();
			indAct.DPMVersion = hdnDPMVersion.Value;
			indAct.dataConnectionNSDL = this.oNSDLCon;
			DataSet ds = new DataSet();
			ds= indAct.GetFinancialStatusValues();
			if(ds.Tables[0].Rows.Count != 0)
			{
				for(int i=0; i<ds.Tables[0].Rows.Count;i++)
				{					
					lstFinancialStatus.Items.Add(ds.Tables[0].Rows[i][1].ToString());
				}
			}
			//END.
			//other details : charges bank 		
			this.lstCBankAccntType.Items.Clear();  
			NameValueCollection oCBankAccntTypes = new NameValueCollection();
			BOMaster Bomaster = 	new BOMaster(); 
			Bomaster.DataConnection = this.oSYSCon ;
			//System.Web.UI.WebControls.ListItem  lstItem = new ListItem(); 
			lstItem.Text = "";
			lstItem.Value = "-1";
			lstCBankAccntType.Items.Add(lstItem);

			oCBankAccntTypes = Bomaster.GetChargeBankAccntTypes(); 
			for (int i=oCBankAccntTypes.AllKeys.Length-1  ;i>=0; i--)			
			{
				System.Web.UI.WebControls.ListItem  oAccountType = new ListItem();   
				oAccountType.Text = oCBankAccntTypes.GetKey(i);
				oAccountType.Value = oCBankAccntTypes.GetValues(i)[0]; 					
				this.lstCBankAccntType.Items.Add(oAccountType);  
			}	
			// bind document check list 
			oDVRequiredDocuments = oAM.GetRequiredDocuments(AccountManager.ACCOUNT_TYPE_CORPORATE) ;			
			this.ChklstDocumentRecieved.DataSource =  oDVRequiredDocuments ;
			this.ChklstDocumentRecieved.DataBind();  					
			
			string sEmailSupport="";
			eDPBOS.NSDL.NSDLBOMaster oBOmst = new NSDLBOMaster();
			oBOmst.dataConnection = this.oNSDLCon;
			sEmailSupport=oBOmst.GetValueForKey("EMAIL_SUPPORT");
			if(sEmailSupport == "Y")
			{
				this.lstGroup.Items.Clear();
				DataSet dsGroups = new DataSet();
				oAM.dataConnectionNSDL = this.oNSDLCon;
				dsGroups = oAM.GetGroupDtls();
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
						this.lblMsgForm.Text = "[Error getting Group Details :] " + oAM.GetLastError(); 				
						string sScriptHtml = "<script> alert('"+this.lblMsgForm.Text+"')</script>";	
						return false;
					}
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Error getting Group Details : " + oAM.GetLastError()); 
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
		private bool  validateEntryForm()
		{
			string sAcctId = this.hdnSelectedItem.Value.Trim();

			// Server side validations for the inputs
			string sErrMsg ;
			sErrMsg = "" ;	
			AccountManager oAmngr = new AccountManager();				
			oAmngr.dataConnectionNSDL = this.oNSDLCon ;
			oAmngr.dataConnection = this.oSYSCon ;					
			// Introducer exists in bo_client_master 
			if (this.txtIntroducerRefID.Text.Trim() != "" )
			{
				
				bool isclient = false ;
				isclient = oAmngr.IsClient(this.txtIntroducerRefID.Text.Trim()) ;
				if (!isclient)
				{
					sErrMsg = "General : Client reference " + this.txtIntroducerRefID.Text.Trim() + " not found ";
					populateErrorTable(sErrMsg);
				}
			}

			if (this.txtARN.Text.Trim() != "" )
			{
				eDPBOS.NSDL.NSDLBOMaster oBoMst = new NSDLBOMaster();
				oBoMst.dataConnection = this.oNSDLCon ;
				bool isValid=true;
				if(hdnCommand.Value =="MODIFY")
				{ 
					isValid = oBoMst.ValidateAppFormNoForModify(this.txtARN.Text,this.hdnSelectedItem.Value) ;
				}
				else
				{
					isValid = oBoMst.ValidateAppFormNo(this.txtARN.Text) ;
				}
				if (!isValid)
				{
					sErrMsg = "General : App Form No.  " + this.txtARN.Text  + " already exists ";
					populateErrorTable(sErrMsg);
				}
			}

			string strMode="";
			string strRecFrom="";
			eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
			oBOmaster.dataConnection = this.oNSDLCon ;
			if (this.hdnInwardMandetory.Value == "Y" )
			{	
				if(hdnCommand.Value =="MODIFY")
				{
					strMode="MODIFY";
					strRecFrom=this.hdnClientId.Value;
				}
				else
				{
					strMode="";
					strRecFrom=this.txtName.Text.Trim();
				}

				/*if (this.txtARN.Text.Trim() != "" )
				{
					eDPBOS.NSDL.NSDLBOMaster oBoMst = new NSDLBOMaster();
					oBoMst.dataConnection = this.oNSDLCon ;
					bool isValid = oBoMst.ValidateAppFormNo(this.txtARN.Text) ;
					if (!isValid)
					{
						sErrMsg = "General : App Form No.  " + this.txtARN.Text  + " already exists ";
						populateErrorTable(sErrMsg);
					}
				}*/

				if(oBOmaster.IsDocumentInwarded(txtARN.Text.Trim(),this.hdnDocTypeCode.Value,strMode))
				{
					if (oBOmaster.ValidateDocumentInward(txtARN.Text.Trim(),this.hdnDocTypeCode.Value,txtBranchCode.Text.Trim(),strMode))
					{
						bool isInward = oBOmaster.ValidateInwardRecFrom(txtARN.Text.Trim(),this.hdnDocTypeCode.Value,strRecFrom,strMode);
						if(!isInward)
						{
							if(strMode =="")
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
			
			//Added on 28-03 by jigar
			//Reason: to make PAN Number compulsory.
			string sAddPrefFlaf = "";
			sAddPrefFlaf=this.lstAddressPref.Items[this.lstAddressPref.SelectedIndex].Value.ToString();
					
			if((txtContactPerson.Text.Trim().Length == 0 ||  txtCAddress1.Text.Trim().Length == 0 || txtCAddress4.Text.Trim().Length == 0 || txtCPIN.Text.Trim().Length == 0 ) && sAddPrefFlaf == "N" )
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
				
				
			}
			/*if((txtContactPerson.Text.Trim().Length == 0 ||  txtCAddress1.Text.Trim().Length == 0 || txtCAddress4.Text.Trim().Length == 0 || txtCPIN.Text.Trim().Length == 0 ) && sAddPrefFlaf == "N" )
			{
				sErrMsg = "Please Fill All Required Correspondence Address Details.";
				this.lstAddressPref.SelectedIndex = 0;
				populateErrorTable(sErrMsg);
			}*/
      
			if(this.txtITPANo.Text.Trim().Length > 0 && this.txtITPANo.Text.Trim().Length != 10 && hdnBenfStatusCode.Value!="3") 
				
			{
				sErrMsg = "First Holder: PAN Number Should be of 10 digit.";
				populateErrorTable(sErrMsg);

			}
			if(this.txtSecPAN.Text.Trim().Length > 0 && this.txtSecPAN.Text.Trim().Length != 10 && hdnBenfStatusCode.Value!="3")
			{
				sErrMsg = "Second Holder: PAN Number Should be of 10 digit.";
				populateErrorTable(sErrMsg);

			}
			if(this.txtTrdPAN.Text.Trim().Length > 0 && this.txtTrdPAN.Text.Trim().Length != 10 && hdnBenfStatusCode.Value!="3")
			{
				sErrMsg = "Third Holder: PAN Number Should be of 10 digit.";
				populateErrorTable(sErrMsg);

			}
			if(this.txtFstMapinId.Text.Trim().Length > 0 && this.txtFstMapinId.Text.Trim().Length != 9)
			{
				sErrMsg = "First Holder: MAPIN Id Should be of 9 digit.";
				populateErrorTable(sErrMsg);

			}
			if(this.txtSecMapinId.Text.Trim().Length > 0 && this.txtSecMapinId.Text.Trim().Length != 9)
			{
				sErrMsg = "Second Holder: MAPIN Id Should be of 9 digit.";
				populateErrorTable(sErrMsg);

			}
			if(this.txtTrdMapinId.Text.Trim().Length > 0 && this.txtTrdMapinId.Text.Trim().Length != 9)
			{
				sErrMsg = "Third Holder: MAPIN Id Should be of 9 digit.";
				populateErrorTable(sErrMsg);

			}

			if(( txtITPANo.Text.Trim().Length== 0) || (txtITPANo.Text=="NA"))
			{
				sErrMsg = "First Holder PAN Number Missing.";
				populateErrorTable(sErrMsg);
			}
			if(txtITPANo.Text.Trim().Length <10 && txtITPANo.Text!="NA" && txtITPANo.Text.Trim().Length!= 0)
			{
				sErrMsg = "First Holder PAN Number should be of 10 digit.";
				populateErrorTable(sErrMsg);
			}
			
			if(this.txtSecHolderName.Text.Trim().Length > 0)
			{
				if(txtSecPAN.Text.Length == 0 || txtSecPAN.Text == "NA")
				{
					sErrMsg = "Second Holder PAN Number Missing.";
					populateErrorTable(sErrMsg);
					
				}
				if(txtSecPAN.Text.Trim().Length <10 && txtSecPAN.Text!="NA" && txtSecPAN.Text.Trim().Length!= 0)
				{
					sErrMsg = "Second Holder PAN Number should be of 10 digit.";
					populateErrorTable(sErrMsg);
				}
			}
			if(this.txtTrdHolderName.Text.Trim().Length > 0)
			{
				if(txtTrdPAN.Text.Length == 0 || txtTrdPAN.Text=="NA")
				{
					sErrMsg = "Third Holder PAN Number Missing.";
					populateErrorTable(sErrMsg);
				}
				if(txtTrdPAN.Text.Trim().Length <10 && txtTrdPAN.Text!="NA" && txtTrdPAN.Text.Trim().Length!= 0)
				{
					sErrMsg = "Third Holder PAN Number should be of 10 digit.";
					populateErrorTable(sErrMsg);
				}
			}
			
			//End
			
			// code for bank validation starts
			// This Validation is not Valid for Dividend bank Account
//			if(hdnBnkBranchCode.Value!="")
//			{
//				if (!oAmngr.IsValidBank(hdnBnkBranchCode.Value.Trim()))
//				{
//					sErrMsg = "Financial : Bank "+hdnBnkBranchCode.Value.Trim()+" not found ";
//					populateErrorTable(sErrMsg);
//				}
//			}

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

			// code for bank validation End

			// Branch Code 			
			if (!oAmngr.IsValidBranch(txtBranchCode.Text.Trim()))
			{
				sErrMsg = "General : Branch "+txtBranchCode.Text+" not found ";
				populateErrorTable(sErrMsg);
			}
			
			// validate Charge Bank Account No. 
			if(this.chkWarnings.Checked == false)
			{
				// Code commented y Poonam on 16/02/2012 as Bank MICR is not Mandetory

				/*if(this.txtBnkMICR.Text.Trim() == "")
				{
					sErrMsg = "Financial  Details : Bank MICR is not present. " ;
					populateErrorTable(sErrMsg);
					this.chkWarnings.Style["display"] = "inline";
					this.lblWarnigs.Style["display"] = "inline";
				}*
				
				
				
				/*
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
				*/
			}
						
			//Group
			if (this.hdnGroupId.Value.Trim() != "" )
			{								
				bool isGroup = oAmngr.IsValidGroup(Int32.Parse(this.hdnGroupId.Value)) ;
				if (!isGroup)
				{
					sErrMsg = "General : Group  " + this.txtGroup.Text + " not found ";
					populateErrorTable(sErrMsg);
				}
			}			
			//Scheme Validate
			if (this.txtBillScheme.Text.Trim() != "" )
			{				
				
				bool isScheme = oAmngr.IsValidScheme(this.txtBillScheme.Text) ;
				if (!isScheme)
				{
					sErrMsg = "Other Details : Invalid Scheme " + this.txtBillScheme.Text ;
					populateErrorTable(sErrMsg);
				}
			}

			System.IFormatProvider format = 
				new System.Globalization.CultureInfo("en-GB",true );  					 				
			try
			{
				//if(this.txtRBIApprovalDate.Value.ToString() == "dd/mm/yyyy" || this.txtRBIApprovalDate.Value.ToString().Trim() == "")
				//{
					
				DateTime dt = System.DateTime.Parse(this.txtRBIApprovalDate.Value.ToString().Trim() ,format)  ;
					
				//sErrMsg = "Server : RBI Approval date not correct." ;
				//populateErrorTable(sErrMsg);
				//}
				/*else
				{
					sErrMsg = "Server : RBI Approval date not correct." ;
					populateErrorTable(sErrMsg);
				}*/
			}
			catch(Exception ex)
			{
				Trace.Warn(ex.Message.ToString());
				if(this.txtRBIApprovalDate.Value!= "dd/mm/yyyy"  )
				{
					sErrMsg = "Financial Details : RBI Approval date not correct." ;
					populateErrorTable(sErrMsg);
				}
			}			
			if (sErrMsg.CompareTo("")== 0 )
			{		
				return(true);
			}
			else
			{
				return(false);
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
				new System.Web.UI.HtmlControls.HtmlTableRow() ;
			System.Web.UI.HtmlControls.HtmlTableCell cell  = 
				new System.Web.UI.HtmlControls.HtmlTableCell() ;
			cell.InnerHtml  =  "<FONT SIZE =1 COLOR=BLUE>" + sErrMsg + "</FONT>";
			row.Cells.Add(cell)  ;
			Tblerror.Rows.Add (row); 

		}

		#endregion		

		private void hdnStatusCode_ServerChange(object sender, System.EventArgs e)
		{
		
		}

		private void cmdAddNew_Click(object sender, System.EventArgs e)
		{
			Server.Transfer("NsdlCorpAcct.aspx");			
		}

		private void cmdSaveDefaultValues_ServerClick(object sender, System.EventArgs e)
		{
			string strDefValXml = System.Web.HttpUtility.UrlDecode(hdnDefaultValuesXml.Value.ToString());
			string file =  Request.PhysicalApplicationPath + "NSDL/Resources/XML/DefaultValues.xml";
			XmlDocument doc = new XmlDocument();
			doc.Load(file);
			XmlNodeList node = doc.GetElementsByTagName("NsdlCorpAcct");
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
			
				XmlDocument xmlDoc = new XmlDocument();
				xml1=xml1.Replace("&","and");
				xml1=xml1.Replace("'","''");
				xmlDoc.LoadXml(xml1);
				XmlNodeList xmlNodeList ;
				
				string sRptName="";

				xmlNodeList = xmlDoc.GetElementsByTagName("REPORT");  
				sRptName=xmlNodeList[0].Attributes["RPTNAME"].Value.ToString();  
				RptStatTrans = new Report(Server.MapPath("../NSDL/Resources/RPT/"+sRptName));	
				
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
				
				eDPBOS.ConnectionManager oNsdlConnMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString() 
					,Application["NSDL_DATABASE"].ToString() );
				
				oCRMngr.NSDLDataConnection = oNsdlConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());
				if(!oCRMngr.GenerateCrystalReports(RptStatTrans,sExportType.ToString(),sUserId,sPwd,ref PdfFilePath) )
				{
					lblMsgForm.Text = oCRMngr.LastError; 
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

		private void cmdRelase_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			eDPBOS.NSDL.CorpAccount oAccount = new CorpAccount(); 
			oAccount.DPMVersion = hdnDPMVersion.Value;
			oAccount.dataConnection = this.oSYSCon ;
			oAccount.dataConnectionNSDL = this.oNSDLCon ;							    
			oAccount.AcctID = this.hdnSelectedItem.Value ; 	
			SqlTransaction oTran =this.oNSDLCon.BeginTransaction(); 
			System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB", true);
			oAccount.Transaction = oTran ;	
			
			try
			{
				string ReleaseString	=	String.Empty;	
				string LastModified		=	oAccount.GetLastModTimeStampNew().ToString();
				
				ReleaseString			=	oAccount.AcctID+"$"+LastModified;

				bool forceRelase		= false ;
				int BoStatus=0;		
				eDPBOS.NSDL.AccountManager oAcctMngr = new eDPBOS.NSDL.AccountManager();			
				oAcctMngr.Transaction = oTran ;		
				oAcctMngr.dataConnectionNSDL = this.oNSDLCon ;								
					
				string id ; 
				DateTime lastTimeStamp=DateTime.Now;
				char[] delim = {','};
				char[] delimDollar = {'$'};

				string[] sIdAndTimeStamp = ReleaseString.Split(delimDollar); 

				id = sIdAndTimeStamp[0];
				lastTimeStamp = System.DateTime.Parse(sIdAndTimeStamp[1]);
				int iActiveClientCnt;
				iActiveClientCnt=int.Parse(Application["DPACTIVECLIENTCOUNT"].ToString());

				if(!oAcctMngr.AuthoriseClientAcct(id, lastTimeStamp, forceRelase,oUserSession.UserId,iActiveClientCnt, ref BoStatus))
				{
					AccountResponse oRes = new AccountResponse();
					oRes.clientId = id;
					oRes.retMessage = oAcctMngr.GetLastError(); 	
					this.lblMsgForm.Text = "Release operation Fail"+oRes.retMessage ;
				}			
				else
				{
					string sResultMsg="";
					if(BoStatus == 1011)
					{
						sResultMsg = "Account " + id +" is pending for Double Authorisation";
					}
					else
					{
						sResultMsg = "Account " + id +" Released Successfully";
					}					
					this.RegisterClientScriptBlock("","<script>alert('"+sResultMsg+"');</script>");			
				}
					
				oTran.Commit();							
				Server.Transfer("NsdlCorpAcct.aspx?ACCT_ID="+ id+ "&OP_ID=VIEW&CLIENT_MODE=RELEASE_ACCTS");
			}
			catch(Exception ex)
			{
				this.lblMsgForm.Text = "Release operation exception ," + ex.Message+ex.StackTrace ;
				oTran.Rollback();	
			}
		}
		
		#region Web Form Designer generated code		
		
		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		
		#endregion
	}
}

