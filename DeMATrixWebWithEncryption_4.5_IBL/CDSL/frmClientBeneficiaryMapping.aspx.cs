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
using eDPBOS.CDSL; 
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using CrystalDecisions.Shared;
using CrystalDecisions.ReportSource;
using CrystalDecisions.CrystalReports.Engine;
using eDPBOS.CDSL.Resources.RPT;

namespace eDPBOS.CDSL 
{
	/// <summary>
	/// Summary description for frmClientBeneficiaryMapping.
	/// </summary>
	public class frmClientBeneficiaryMapping : System.Web.UI.Page
	{
		#region Private/Protected variables
		private eDPBOS.ConnectionManager oConnMngr = null ;
		private eDPBOS.ConnectionManager oCDSLMngr = null ; 	
		private System.Data.SqlClient.SqlConnection oSYSCon = null;	
		private System.Data.SqlClient.SqlConnection oCDSLCon = null; 
		protected System.Data.DataView oDVRequiredDocuments   = null ; 
		private eDPBOS.UserSession oUserSession=null;
        //protected eDPBOS.CDSL.ClientAccounts oClientAccounts;
        protected System.Web.UI.HtmlControls.HtmlInputHidden mDataGridFilter;
		//REQUIRED FOR PAGE BINDING 
		protected System.Web.UI.HtmlControls.HtmlTable Tblerror;
		protected System.Web.UI.HtmlControls.HtmlGenericControl errorDialog;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnStatusCode;
		
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkRegisterOnly;
		protected System.Web.UI.WebControls.Label lblMsgForm;
		protected System.Web.UI.WebControls.Label lblStatus;
		protected System.Web.UI.WebControls.Button cmdAddNew;
		protected System.Web.UI.WebControls.Label lblClient;
		protected System.Web.UI.WebControls.Label lblRegisterOnly;
		protected System.Web.UI.WebControls.Button cmdUserAccount;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSave;
		protected System.Web.UI.WebControls.Label lblTitle;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveDefaultValues;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPreviousTimeStamp;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDefaultValuesXml;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdClr;
		protected System.Web.UI.WebControls.Label lblWarnigs;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefNo;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkWarnings;
		protected System.Web.UI.HtmlControls.HtmlGenericControl divClientList;
		private bool bSessionExpired = false ;
		protected System.Web.UI.WebControls.Button cmdRelase;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSrchClientID;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdGo;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnReleaseString;		
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDPMVersion;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSessionUser;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSelectedItem;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientMode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnsave;

        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBoStatus;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCommand;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPAN;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientId;
		protected System.Web.UI.HtmlControls.HtmlSelect lstInstType;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton OptOtherDepFlagYes;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton OptOtherDepFlagNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSourceClientId;
		//protected System.Web.UI.HtmlControls.HtmlInputText txtTargetDPId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTargetClientId;
		//protected System.Web.UI.HtmlControls.HtmlInputText txtOtherDepClientCode;
		protected System.Web.UI.HtmlControls.HtmlSelect lstPanExemption;
		//protected System.Web.UI.HtmlControls.HtmlButton cmdSearcTargethDPId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchSourceClient;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchTargetClient;

		public string QryStringBenfMode="";
		public string PROCESS_MODE = "";
		#endregion
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdBranchSearch;
		string strPOAId="";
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
			if (bSessionExpired)
			{
				string sClientScript;
				sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";				
				this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);
			}
		}
        
        private void Page_Load(object sender, System.EventArgs e)
		{						
			# region Default value set 
			string script = "";	
			string sXMLdefaults = "";							
			try 
			{
				//*LOAD DEFAULT VALUE XML FOR THE PAGE*/
				System.Xml.XmlDocument XmlDefault = new XmlDocument();	
				string file =  Request.PhysicalApplicationPath + "CDSL/Resources/XML/DefaultValues.xml";
			
				XmlDefault.Load(file);			
				XmlNodeList DefaultList = XmlDefault.GetElementsByTagName("frmPOASigAcctOpening");
				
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
				script += "<frmPOASigAcctOpening>";
				script += "<CONTROL>";
				script += "<NAME>NONE</NAME>";
				script += "<VALUE>NONE</VALUE>";
				script += "<TYPE>SELECT</TYPE>";
				script += "</CONTROL>";
				script += "</frmPOASigAcctOpening>";				
				script += "</xml>" 		;
			}
			finally
			{
				this.RegisterClientScriptBlock("xmlDefaultValues", script);		
			}
			# endregion 				
			oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
				,Application["SYS_DATABASE"].ToString() );		
			oCDSLMngr = new eDPBOS.ConnectionManager (Application["CDSL_DB_SERVER"].ToString() 
				,Application["CDSL_DATABASE"].ToString() );							
			oUserSession = (UserSession)Session["USER_SESSION"];

			cmdRelase.Visible=false;
			txtSrchClientID.Visible=false;
			cmdGo.Visible=false;

			if(oUserSession == null) 
			{
				oSYSCon = oConnMngr.GetDefaultDBConnection();
				oCDSLCon = oCDSLMngr.GetDefaultDBConnection();
				
				bSessionExpired = true;
				return;
			}
			else
			{
				oSYSCon = oConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());
				oCDSLCon = oCDSLMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());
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
			Trace.Warn("in Load");

			eDPBOS.CDSL.CDSLBOMaster oBOmaster = new CDSLBOMaster();
			oBOmaster.DataConnection = this.oCDSLCon ;
			//string strDPMVersion = oBOmaster.getKeyValue("DPM_VERSION").Trim(); 
			//hdnDPMVersion.Value =  strDPMVersion;
			
			// this is to handle new account entry mode
			if(Request.QueryString["PROCESS_MODE"] !=null)
			{
				Trace.Warn("Request.QueryString [PROCESS_MODE : " + Request.QueryString["PROCESS_MODE"]);
				this.hdnClientMode.Value = Request.QueryString["PROCESS_MODE"].ToString().Trim();
				QryStringBenfMode = Request.QueryString["PROCESS_MODE"];
				PROCESS_MODE = Request.QueryString["PROCESS_MODE"];
				PROCESS_MODE = PROCESS_MODE.Substring(PROCESS_MODE.LastIndexOf("_")+1,((PROCESS_MODE.Length-1)- PROCESS_MODE.LastIndexOf("_")));

				AccountManager acMngr=new AccountManager ();
				acMngr.ConnCdsl = this.oCDSLCon;

				string BenfRequestId = Request.QueryString["BENF_REQUEST_ID"];

				/* chage to Delete Cancle Accounts from Tmp Tables */
				if(PROCESS_MODE == "EXST")
				{
					BeneficiaryAccount oCancleAcct=new BeneficiaryAccount(Convert.ToInt32(BenfRequestId));
					oCancleAcct.UpdateCancelledAccts();
				}

				/* chage to Delete Cancle Accounts from Tmp Tables Ends Here */

				if(acMngr.IsBenfInTempTable(BenfRequestId))
					PROCESS_MODE = "NEW";
				else
					PROCESS_MODE = "EXST";
			}
			else
				PROCESS_MODE = "NEW";

			Trace.Warn("PROCESS_MODE : " + PROCESS_MODE);

            if (!Page.IsPostBack)
			{
                // this binds masters' values with control. Page maintains in view state.
                string sOpId = Request.QueryString["OP_ID"];
				string sBenfRequestId = Request.QueryString["BENF_REQUEST_ID"];
				string sBoStatus = Request.QueryString["STATUS"];
				if(sBoStatus == null || sBoStatus.Trim()== "")			
					sBoStatus ="0" ;
				
				Trace.Warn("sBoStatus : " + sBoStatus); 
				this.hdnBoStatus.Value= sBoStatus;
				
				this.chkWarnings.Style["display"] = "none";
				this.lblWarnigs.Style["display"] = "none";
				this.chkWarnings.Checked = false;

				if(sOpId != null) 
					this.hdnCommand.Value = sOpId;
				else
					this.hdnCommand.Value = "ADD";
				if(sBenfRequestId != null) 
					this.hdnSelectedItem.Value = sBenfRequestId;
				else
					this.hdnSelectedItem.Value = "0";				
				this.hdnSessionUser.Value = oUserSession.UserId;		
				bool IsOperationAllowed = false;
				eDPBOS.UserManager oUserManager = new UserManager();		
				//pageBind();	
								
				this.cmdSaveDefaultValues.Visible=false;
				this.cmdClr.Visible=false;
				switch (this.hdnCommand.Value.Trim()) 
				{							
					case "ADD" :
						Trace.Warn("PROCESS_MODE  ADD: ");
						Page.RegisterClientScriptBlock("SET_DEFAULT","<script> bLoadDefaults =true; </script>");
						this.lblMsgForm.Text = "[Add new account]";  
						this.cmdUserAccount.Style["display"] = "none" ;
						this.cmdAddNew.Style["display"] = "inline";
                        break;							
					case "MODIFY":	
						Trace.Warn("PROCESS_MODE  MODIFY: ");
						Page.RegisterClientScriptBlock("SET_DEFAULT","<script> bLoadDefaults =false; </script>");
								
								
						oUserManager.dataConnection = this.oSYSCon;
						oUserManager.Initialize(); 															
						IsOperationAllowed = oUserManager.CheckUserAccessForOperation(oUserSession.UserId, OperationManager.CDSL.AUTHORISE_CLIENT_ACCOUNT );
						cmdRelase.Visible=IsOperationAllowed;
						
						fillForm(this.hdnSelectedItem.Value);

						if(lblClient.Text.Trim()!="")
							lblTitle.Text=lblTitle.Text+" Modification";

						this.lblMsgForm.Text = "Modify details for [" + this.hdnSelectedItem.Value + "]" ;  
						this.cmdAddNew.Style["display"] = "none";
						this.cmdUserAccount.Style["display"]= "inline"; 						
						//this.chkRegisterOnly.Disabled = true;
						if(PROCESS_MODE == "EXST")
						LockModifyComponents();
						else
							LockModifyNewComponents();
						break;
					case "VIEW":	
						Trace.Warn("PROCESS_MODE  VIEW: ");
						Page.RegisterClientScriptBlock("SET_DEFAULT","<script> bLoadDefaults =false; </script>");
							
						
												
						oUserManager.dataConnection = this.oSYSCon;
						oUserManager.Initialize(); 
						
						Trace.Warn("Before IsOperationAllowed  is false:");
						IsOperationAllowed = oUserManager.CheckUserAccessForOperation(oUserSession.UserId, OperationManager.CDSL.AUTHORISE_CLIENT_ACCOUNT );

						cmdRelase.Visible=IsOperationAllowed;
						txtSrchClientID.Visible=true;
						cmdGo.Visible=true;

						fillForm(this.hdnSelectedItem.Value);
						this.lblMsgForm.Text = "View details for ["+ this.hdnSelectedItem.Value + "]" ;  
						this.cmdAddNew.Style["display"] = "none";												
						this.cmdUserAccount.Style["display"]= "inline"; 
						//this.chkCopyToNGAddress.Disabled = true;
						this.chkRegisterOnly.Disabled = true;
						LockComponents(); 
						break;
				}
			}
		}
		
		private void LockComponents()
		{
			 Trace.Warn("LockComponents() ");
			this.cmdSave.Style["display"]= "none" ; 
			this.chkRegisterOnly.Disabled = true; 			
			this.txtPAN.Disabled= true;
			this.OptOtherDepFlagYes.Disabled = true;
			this.OptOtherDepFlagNo.Disabled = true;
			this.txtSourceClientId.Disabled = true;
			//this.txtTargetDPId.Disabled = true;
			this.txtTargetClientId.Disabled = true;
			//this.txtOtherDepClientCode.Disabled = true;
			this.lstPanExemption.Disabled = true;
			//this.cmdSearcTargethDPId.Disabled = true;
			this.cmdSearchSourceClient.Disabled = true;
			this.cmdSearchTargetClient.Disabled = true;
			Trace.Warn("LockComponents() END");
		}
		private void LockModifyComponents()
		{
			Trace.Warn("LockModifyComponents() ");
			this.lstInstType.Disabled = false;
			this.txtPAN.Disabled = true;
			this.OptOtherDepFlagYes.Disabled = true;
			this.OptOtherDepFlagNo.Disabled = true;
			this.txtSourceClientId.Disabled = true;
			//this.txtTargetDPId.Disabled = true;
			this.txtTargetClientId.Disabled = true;
			//this.txtOtherDepClientCode.Disabled = true;
			this.lstPanExemption.Disabled = true;
			this.cmdSave.Style["display"] = "inline";
			//this.cmdSearcTargethDPId.Disabled = true;
			this.cmdSearchSourceClient.Disabled = true;
			this.cmdSearchTargetClient.Disabled = true;
			Trace.Warn("LockModifyComponents() END");
		}

		private void LockModifyNewComponents()
		{
			Trace.Warn("LockModifyNewComponents() ");
			this.cmdSave.Style["display"] = "inline";
			Trace.Warn("LockModifyNewComponents() END");
		}
		private void cmdSave_ServerClick(object sender, System.EventArgs e)
		{
			Trace.Warn("cmdSave_ServerClick ");
			eDPBOS.CDSL.BeneficiaryAccount oAccount = new BeneficiaryAccount();
            hdnsave.Value = "s";

            Trace.Warn("Valid and " + hdnCommand.Value.ToString());
			#region Create/Get Beneficiary Account object 

			switch (this.hdnCommand.Value)
			{
				case "ADD" :
					Trace.Warn("In Mode ADD");
					oAccount = new BeneficiaryAccount();
					oAccount.CDSLDataConnection = this.oCDSLCon;
					SaveModifyDetails("I");
					
					break;
				case "MODIFY" :
					Trace.Warn("In Mode MODIFY");
					oAccount = new BeneficiaryAccount();
					oAccount.CDSLDataConnection = this.oCDSLCon;
					//oAccount.OpMode="U";		    
					oAccount.BenfrequestId =int.Parse(this.hdnSelectedItem.Value); 
					BeneficiaryAccount oBeneficiaryAccount = new BeneficiaryAccount();
					oBeneficiaryAccount.CDSLDataConnection = this.oCDSLCon;
					if(oBeneficiaryAccount.IsAccountAlreadyModified(oAccount.BenfrequestId.ToString()))
						SaveModifyDetails("U");
					else
						SaveModifyDetails("I");

					break;					
			}	
			#endregion 
		}
		
		private void cmdUserAccount_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			Server.Transfer("ClientBeneficiaryDetails.aspx", false);
		}
		
		#endregion
		#region Private Methods
		private void fillForm(string BenfRequestId)
		{	
			Trace.Warn("in fillform ");
			BeneficiaryAccount oAcct = new BeneficiaryAccount(int.Parse(BenfRequestId));							
			oAcct.CDSLDataConnection = this.oCDSLCon ;
			//oAcct.dataConnection = this.oSYSCon ;
			int transactionStatus ; 

			if(Request.QueryString["PROCESS_MODE"] !=null)
			{
				PROCESS_MODE=Request.QueryString["PROCESS_MODE"];
				PROCESS_MODE = PROCESS_MODE.Substring(PROCESS_MODE.LastIndexOf("_")+1,((PROCESS_MODE.Length-1)- PROCESS_MODE.LastIndexOf("_")));
			}
			else
				PROCESS_MODE = "NEW";

			PROCESS_MODE = PROCESS_MODE.Substring(PROCESS_MODE.LastIndexOf("_")+1,((PROCESS_MODE.Length-1)- PROCESS_MODE.LastIndexOf("_")));

			AccountManager acMngr=new AccountManager ();
			acMngr.ConnCdsl = this.oCDSLCon;

			Trace.Warn("PROCESS_MODE : " + PROCESS_MODE);

			Trace.Warn("QryStringBenfMode : " + QryStringBenfMode);

			if(QryStringBenfMode.ToUpper() == "VIEW_EXST")
			{
				PROCESS_MODE = "EXST";
			}
			else
			{
				Trace.Warn("Calling IsClientInTempTable");

				if(acMngr.IsBenfInTempTable(BenfRequestId))
					PROCESS_MODE = "NEW";
				else
					PROCESS_MODE = "EXST";

				Trace.Warn("Calling IsClientInTempTable Error : "+acMngr.GetLastError());
				Trace.Warn("Calling IsClientInTempTable Ends");
			}

			Trace.Warn("PROCESS_MODE : " + PROCESS_MODE);
			Trace.Warn("Calling GetTransactionStatus");

			if(PROCESS_MODE == "EXST")
				transactionStatus = oAcct.GetTransactionStatus();
			else
				transactionStatus = oAcct.GetTransactionStatusNew();

			this.hdnBoStatus.Value=transactionStatus.ToString();

			Trace.Warn("Status" + transactionStatus.ToString());	
			Trace.Warn("Calling GetTransactionStatus Error : "+oAcct.GetLastError());
			Trace.Warn("Calling GetTransactionStatus Ends");

			if (AccountManager.STATE_REGISTERED_AT_BO == transactionStatus ) 			
			{
				this.chkRegisterOnly.Checked = true ;
				this.chkRegisterOnly.Disabled = false; 
			}
			else
			{
				this.chkRegisterOnly.Disabled = true  ; 
				this.lblRegisterOnly.Visible = true ; 
			}
			
			bool Sucess =false;

			Trace.Warn("PROCESS_MODE : " + PROCESS_MODE);
			Trace.Warn("Calling Function Initialise");

			//if(POA_MODE=="EXST")
				//Sucess = oAcct.Initialise();
			//else
				Sucess = oAcct.InitialiseNew();
		
			Trace.Warn("Calling Function Initialise Error : "+oAcct.GetLastError());
			Trace.Warn("Calling Function Initialise Ends");

			if (!Sucess)
			{
				this.lblMsgForm.Text  = "["+oAcct.GetLastError()+"]";
				this.lblMsgForm.ToolTip = oAcct.GetLastError() ;
			}
			
			Trace.Warn("Calling Function LoadDetails");

			Sucess = oAcct.LoadDetails(BenfRequestId, PROCESS_MODE);
	
			Trace.Warn("Calling Function LoadDetails Error : "+oAcct.GetLastError());
			Trace.Warn("Calling Function LoadDetails Ends");

			if (!Sucess)
			{
				this.lblMsgForm.Text  = "Coudn't Load " + oAcct.GetLastError();
				this.lblMsgForm.ToolTip = oAcct.GetLastError();
			}	
			
			// time stamp 
			DateTime oTimeStamp = new DateTime ();
			
			Trace.Warn("Calling Function GetLastModTimeStamp");

			if(PROCESS_MODE == "NEW")
				oTimeStamp = oAcct.GetLastModTimeStampNew();	
			
			if(PROCESS_MODE == "EXST")
				//oTimeStamp = oAcct.GetLastModTimeStamp();	


			Trace.Warn("Calling Function GetLastModTimeStamp Error : "+oAcct.GetLastError());
			Trace.Warn("Calling Function GetLastModTimeStamp Ends");

			this.hdnPreviousTimeStamp.Value =  oTimeStamp.ToString();

			// status code
			int status_code = -1 ;
			status_code = System.Int32.Parse(hdnBoStatus.Value.ToString());
			this.lblStatus.Text  = AccountManager.getAcctStatusDescription(status_code);			
			this.hdnStatusCode.Value  = status_code.ToString() ;
			
			if(cmdRelase.Visible==true)
			{
				if(status_code==1008 || status_code == 1001 || status_code == 1011)
				{
					if(oAcct.EntryBy.ToUpper()!=oUserSession.UserId.ToUpper())
						cmdRelase.Enabled=true;
					else
						cmdRelase.Enabled=false;
				}
				else
					cmdRelase.Enabled=false;

				if(status_code==1011)
				{
					if((oAcct.AuthBY.ToUpper()!=oUserSession.UserId.ToUpper())&&(oAcct.EntryBy.ToUpper()!=oUserSession.UserId.ToUpper()))
						cmdRelase.Enabled=true;
					else
						cmdRelase.Enabled=false;
				}
			}

			// Start
			try
			{
				if(oAcct.InstructionType > 0 )
                {
					this.lstInstType.Value = oAcct.InstructionType.ToString();

				}
                else
                {

                }

				if(oAcct.OtherDPFlag != null)
                {
					if(oAcct.OtherDPFlag.ToUpper() == "Y")
                    {
						OptOtherDepFlagYes.Checked = true;
						OptOtherDepFlagNo.Checked = false;
                    }
                    else
                    {
						OptOtherDepFlagYes.Checked = false;
						OptOtherDepFlagNo.Checked = true;
					}
                }
                else
                {

                }

                //if ((!string.IsNullOrEmpty(oAcct.SourceClientId.ToString())) && oAcct.SourceClientId > 0)
                if (!string.IsNullOrEmpty(oAcct.SourceClientId))
                {
                    //txtSourceClientId.Value = oAcct.SourceClientId.ToString();
                    txtSourceClientId.Value = oAcct.SourceClientId;
				}
				else
				{
					txtSourceClientId.Value = string.Empty;
				}
				
				//if (!string.IsNullOrEmpty(oAcct.TargetDPId.ToString()))
				//{
				//	txtTargetDPId.Value = oAcct.TargetDPId.ToString();
				//}
				//else
				//{
				//	txtTargetDPId.Value = string.Empty;
				//}
				
                //if ((!string.IsNullOrEmpty(oAcct.TargetClientId.ToString())) && oAcct.TargetClientId > 0)
                if (!string.IsNullOrEmpty(oAcct.TargetClientId))
                    {
					//txtTargetClientId.Value = oAcct.TargetClientId.ToString();
					txtTargetClientId.Value = oAcct.TargetClientId;
				}
                else
                {
					txtTargetClientId.Value = string.Empty;

				}
				//if (!string.IsNullOrEmpty(oAcct.OtherDpClientCode.ToString()))
				//{
				//	txtOtherDepClientCode.Value = oAcct.OtherDpClientCode.ToString();
				//}
				//else
				//{
				//	txtOtherDepClientCode.Value = string.Empty;
				//}
				if (oAcct.PANFlag != null)
				{
					lstPanExemption.Value = oAcct.PANFlag;
				}
				else
				{

				}
				this.txtPAN.Value = oAcct.PAN;

			}
			catch(Exception ex)
			{
				string err="";
				err=ex.Message + ex.StackTrace ;
				Trace.Warn("ERROR : "+err);
			}

			Trace.Warn("Fill from Function End");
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
			

		private void cmdAddNew_Click(object sender, System.EventArgs e)
		{			
			Server.Transfer("frmClientBeneficiaryMapping.aspx");	
		}

		private void cmdSaveDefaultValues_ServerClick(object sender, System.EventArgs e)
		{
			
		}
		public static void WriteXml( XmlDocument doc,string file)
		{
			XmlTextWriter writer = new XmlTextWriter(file,System.Text.Encoding.UTF8);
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
			bool forceRelase = false ;
			int BoStatus=0;		
			eDPBOS.CDSL.AccountManager oAcctMngr = new eDPBOS.CDSL.AccountManager();
			BeneficiaryAccount oAcct = new BeneficiaryAccount();
			oAcct.CDSLDataConnection=this.oCDSLCon ;	
			//SqlTransaction oTran =this.oNSDLCon.BeginTransaction(); 
			//oAcct.Transaction = oTran ;		
			try 
			{
				oAcctMngr.ConnCdsl = this.oCDSLCon ;								
				//ArrayList AccountList = new ArrayList(); 			
				string id =this.hdnSelectedItem.Value; 
				DateTime lastTimeStamp;
				char[] delim = {','};
				char[] delimDollar = {'$'};
				string sRetMsg="";
				
					oAcct.CSVRelease=id;
					oAcct.EntryBy=oUserSession.UserId;
					oAcct.OpMode="R";
					string sStr="";
					//oAcct.UpdateTempTable(oAcct,ref sRetMsg);
					if(oAcct.UpdateTempTable(oAcct,ref sRetMsg,ref sStr))
					{
						this.RegisterClientScriptBlock("","<script>alert('"+sRetMsg+"');</script>");
					}
					else
					{
						this.RegisterClientScriptBlock("","<script>alert('"+sRetMsg+"');</script>");
					}
				Server.Transfer("frmClientBeneficiaryMapping.aspx?BENF_REQUEST_ID=" + id+ "&OP_ID=VIEW&PROCESS_MODE=RELEASE_ACCTS");
			}
			catch (Exception ex)
			{
				this.lblMsgForm.Text = "Release operation exception ," + ex.Message ;
				//oTran.Rollback();				
			}
		}

		private void cmdGo_ServerClick(object sender, System.EventArgs e)
		{
			
		}

		private void SaveModifyDetails(string sMode)
		{
			string  sRetMsg="";
			string sBenReqId = "";
			System.Data.SqlClient.SqlTransaction oTrans = null;
			eDPBOS.CDSL.BeneficiaryAccount oAccount = new BeneficiaryAccount();
			System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB", true);
			string response = "";
			try
			{
				oAccount.CDSLDataConnection = this.oCDSLCon ;						
				//oAccount.Transaction = oTrans;
				oAccount.OpMode=sMode;
				
                oAccount.BenfrequestId=int.Parse(hdnSelectedItem.Value);
				

				if (lstInstType.Value != "")
				{
					oAccount.InstructionType = Convert.ToInt32(lstInstType.Value);
				}
				else
				{
					oAccount.InstructionType = 0;
				}
				if (OptOtherDepFlagYes.Checked)
				{
					oAccount.OtherDPFlag = "Y";
				}
				else if (OptOtherDepFlagNo.Checked)
				{
					oAccount.OtherDPFlag = "N";
				}
                else
                {

                }
				if (txtSourceClientId.Value != "")
				{
					//oAccount.SourceClientId = Convert.ToInt32(txtSourceClientId.Value);
					oAccount.SourceClientId = txtSourceClientId.Value;
				}
				else
				{
					//oAccount.SourceClientId = 0;
					oAccount.SourceClientId = "";
				}

				//if (txtTargetDPId.Value != "")
				//{
				//	oAccount.TargetDPId = txtTargetDPId.Value.Trim();
				//}
				//else
				//{
				//	oAccount.TargetDPId = "";
				//}

				//if (txtTargetDPId.Value != "")
				//{
				//	oAccount.TargetDPId = txtTargetDPId.Value;
				//}
				//else
				//{
				//	oAccount.TargetDPId = "";
				//}

				if (txtTargetClientId.Value != "")
				{
					//oAccount.TargetClientId = Convert.ToInt32(txtTargetClientId.Value);
					oAccount.TargetClientId = txtTargetClientId.Value;
				}
				else
				{
					oAccount.TargetClientId = "";
				}

				//if (txtOtherDepClientCode.Value != "")
				//{
				//	oAccount.OtherDpClientCode = txtOtherDepClientCode.Value;
				//}
				//else
				//{
				//	oAccount.OtherDpClientCode = "";
				//}

				if (lstPanExemption.Value != "")
				{
					oAccount.PANFlag = lstPanExemption.Value;
				}
				else
				{
					oAccount.PANFlag = "";
				}


				if (txtPAN.Value !="")
				{
					oAccount.PAN=txtPAN.Value.Trim();
				}
				else
				{
					oAccount.PAN="";
				}

                
                //oAccount.OpMode="I";
                oAccount.EntryBy =oUserSession.UserId;

                if (!string.IsNullOrEmpty(hdnSelectedItem.Value))
                {
					sBenReqId = hdnSelectedItem.Value;

				}
				if(oAccount.UpdateTempTable(oAccount,ref sRetMsg,ref sBenReqId))
				{
					this.RegisterClientScriptBlock("","<script>alert(\""+sRetMsg+"\");</script>");
				}
				else
				{
					this.RegisterClientScriptBlock("","<script>alert(\""+sRetMsg+"\");</script>");
				}
				if(sBenReqId != "")
					fillForm(sBenReqId);
				else
					fillForm(this.hdnSelectedItem.Value);
				
			}
			catch(Exception ex)
			{
				
				Trace.Warn("ERROR : " +ex.Message+ex.StackTrace);
				try
				{
					oTrans.Rollback(); 
				}
				catch{}
				
				response = "Failed " + "\n" ;
				//response += "Description AccountObject:"+ oAccount.GetLastError();
				response +=  "Description Beneficiary account form :"+ ex.Message ;						
				Response.Write(response) ;
				Response.End ();				
			}
		}
	}
}
