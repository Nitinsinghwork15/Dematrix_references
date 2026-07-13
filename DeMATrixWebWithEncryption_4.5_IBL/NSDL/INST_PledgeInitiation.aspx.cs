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
using eDPBOS.NSDL;  

namespace eDPBOS
{
	/// <summary>
	/// Summary description for INST_PledgeInitiation.
	/// </summary>
	public class INST_PledgeInitiation : System.Web.UI.Page
	{
		eDPBOS.ConnectionManager oConnMngr = null;
		eDPBOS.ConnectionManager oNsdlConnMngr = null;		
		protected System.Data.DataView oDVMarketTypes = null;
		private eDPBOS.UserSession oUserSession=null;
		public System.Data.SqlClient.SqlConnection oConn = null;
		public System.Data.SqlClient.SqlConnection oNsdlCon = null;
	
		protected System.Web.UI.WebControls.Label lblMessage;
		protected System.Web.UI.HtmlControls.HtmlForm DematInstruction;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipNo;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchSlipNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchClient;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtISINNo;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchISIN;
		protected System.Web.UI.HtmlControls.HtmlInputText txtISINShortName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgedQty;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRemarks;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkBillable;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFAX;
		protected System.Web.UI.HtmlControls.HtmlInputText txtExecutionDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtLockReleaseDt;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeeClientId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchPledgeeClient;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeeClientName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeeDPId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchPledgeeDP;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAgreementNo;
		protected System.Web.UI.HtmlControls.HtmlInputText Text1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeeDPName;
		protected System.Web.UI.HtmlControls.HtmlGenericControl DivToggleErros;
		protected System.Web.UI.HtmlControls.HtmlGenericControl s1;
		protected System.Web.UI.HtmlControls.HtmlGenericControl divErrors;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClosureDate;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optPledge;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optHypothication;
		protected System.Web.UI.WebControls.Label lblInstruction;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientTimeStamp;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSrNo;
		private const bool CLEAR_PARTIAL = false ;
		private const bool CLEAR_ALL = true ;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveNew;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveAcTransferDetails;
		protected System.Web.UI.WebControls.Button cmdReloadValues;
		protected System.Web.UI.WebControls.Button cmdBack;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdHoldings;
		protected System.Web.UI.HtmlControls.HtmlButton cmdValuation;
		protected System.Web.UI.HtmlControls.HtmlTextArea txtBORejReason;
		protected System.Web.UI.HtmlControls.HtmlInputText txtDPMRejReason1;
		protected System.Web.UI.HtmlControls.HtmlTableRow BORej;
		protected System.Web.UI.HtmlControls.HtmlTableRow DPMRej1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstrNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstrStatus;
		protected System.Web.UI.HtmlControls.HtmlTableRow InstrDtls;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdNew;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdOnlySave;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSeries;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnInstCount;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnInstPunched;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdRelease;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdNext;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBusinessDate;
		private bool bSessionExpired = false ;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdPrev;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNextInstId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejectionCode;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdCancel;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdReject;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSetRejectionReason;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnLastModifiedOn;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstCategory;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstType;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchBranchCode;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstIdNumeric;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optFreeBal;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optLockedBal;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHouseDpId;
		protected System.Web.UI.HtmlControls.HtmlSelect lstLockReason;
		protected System.Web.UI.HtmlControls.HtmlButton cmdClear;
		protected System.Web.UI.HtmlControls.HtmlInputText txtEntryBy;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAuthoBy;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAuthoBy2;
		protected System.Web.UI.HtmlControls.HtmlInputText txtLastModifiedBy;
		protected System.Web.UI.HtmlControls.HtmlGenericControl lblTitle;
        protected System.Web.UI.HtmlControls.HtmlInputText txtOriginalOrderRefNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTMID;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCMID;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCCID;
        protected System.Web.UI.HtmlControls.HtmlInputText txtUCCCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCPCode;
        protected System.Web.UI.HtmlControls.HtmlSelect lstPledgeRepledgeInd;
        protected System.Web.UI.HtmlControls.HtmlSelect lstExchangeCode;
        protected System.Web.UI.HtmlControls.HtmlSelect lstSegment;
        protected System.Web.UI.HtmlControls.HtmlSelect lstChannelInd;
        protected System.Web.UI.HtmlControls.HtmlInputText txtOriginalOrderDPID;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientMode;

        string sUserId;
		
		private void Page_PreRender(object sender, System.EventArgs e)
		{
			if (bSessionExpired)
			{
				string sClientScript;
				sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
				this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);
			}
		}
		private void Page_Unload(object sender, System.EventArgs e)
		{
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); }
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End  Page_Unload of" + this.Page.ToString()); }
		}

		private void Page_Load(object sender, System.EventArgs e)
		{
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); }
			
			#region connection and user session 
			oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
				,Application["SYS_DATABASE"].ToString() );
			oNsdlConnMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString() 
				,Application["NSDL_DATABASE"].ToString() );
			//oConnMngr = new ConnectionManager();			
			oUserSession = (eDPBOS.UserSession)Session["USER_SESSION"];				
			oConnMngr.ClearError(); 
			if(oUserSession == null) 
			{
				this.lblMessage.Text  = " Session expired.<br>";
				this.lblMessage.Text += "<a href=\"../core/login.aspx?ERR=SESSION TIMEOUT&UID=\">Login again</a>";				
				
				bSessionExpired = true;
				return;
			}
			oConn = oConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
			oNsdlCon = oNsdlConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
			
			eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
			oUser.DataConnection = this.oConn;
			oUser.Initilize();
			if(!oUser.UpdateUserSession(ref oUserSession))
				Session["USER_SESSION"] = oUserSession;
			lblMessage.Text = "";
				
			//oConn = oConnMngr.GetDefaultDBConnection();
			//oNsdlCon = oNsdlConnMngr.GetDefaultDBConnection(); 
			
			if(oConn == null)
			{
				lblMessage.Text = oConnMngr.GetLastError();				
				oConnMngr.ReleaseDBConnection(); 
				return ;
			}
			if(oNsdlCon == null)
			{
				lblMessage.Text = oNsdlConnMngr.GetLastError();				
				oNsdlConnMngr.ReleaseDBConnection(); 
				return ;
			}

			# endregion 			
			// Put user code to initialize the page here			
			eDPBOS.DPInfo oDPInfo;
			eDPBOS.UserManager oUserManager = new UserManager();
			oUserManager.dataConnectionNSDL = this.oNsdlCon;
			oUserManager.Initialize(); 
			oDPInfo=oUserManager.GetDPDetails();			
			this.txtBusinessDate.Value = oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy");
			this.hdnHouseDpId.Value = oDPInfo.NSDLDpId.ToString();
			//this.txtBusinessDate.Disabled=true;

			//this.lblInstruction.Visible = true;
			//this.txtInstId.Visible = true;

			sUserId = oUser.UserID.ToString().Trim();
			
			string remarkRequiredFlag= "";
			remarkRequiredFlag  ="<script> \n" ;
			remarkRequiredFlag += "var remarkRequiredFlag " + "\n" ;
			remarkRequiredFlag += "remarkRequiredFlag  = 'Y' "+ "\n" ;
			remarkRequiredFlag += "</script>" ;			

			NSDLBOMaster  Bomstr  = new NSDLBOMaster();
			Bomstr.NSDLDataConnection = this.oNsdlCon ;		
			
			System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );

			if (Bomstr.IsStingInRemarkRequired(Instruction.InstructionCodes.PLEDGE_INITIATION))
				this.RegisterClientScriptBlock ("Flags",remarkRequiredFlag);

			if(!Page.IsPostBack)
			{
				#region load instruction details
				// operation id 
				string operationId = "" ;
                if (Request.QueryString["OP_ID"] != null)
                {
                    operationId = Request.QueryString["OP_ID"].ToString();
                    hdnClientMode.Value = operationId;
                }
                else
                {
                    txtSlipSrNo.Value = "1";
                }
				cPledgeInitiaionInstruction oInstruction = new cPledgeInitiaionInstruction();				

				this.cmdPrev.Visible=false;
				string instId = "";	
				this.cmdRelease.Visible=false;
				//this.cmdNext.Visible=false;
				this.lblInstruction.Visible = false;
				this.txtInstId.Visible = false;

				this.txtExecutionDate.Value = oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy");
				//this.txtClosureDate.Value = this.txtExecutionDate.Value.Trim();
				//string sClosureDate =  oDPInfo.NSDLBusinessDate.AddYears(1).ToString();
				//this.txtClosureDate.Value = oDPInfo.NSDLBusinessDate.AddYears(1).ToString();
				//this.txtClosureDate.Value = oDPInfo.NSDLBusinessDate.AddYears(1).ToString("dd/MM/yyyy");
				UserManager oUsMngr = new UserManager();
				oUsMngr.dataConnection = this.oConn;
				oUsMngr.Initialize(); 

				switch(operationId)
				{
					case "MODIFY" :						
					{
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId  =  instId ;
						oInstruction.NsdlConn = this.oNsdlCon ;						
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						this.hdnLastModifiedOn.Value 	= oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");							

						if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
							this.BORej.Style["display"]="block";
						if(oInstruction.DpmRejReasonCode!= "")
							this.DPMRej1.Style["display"]="block";
						this.cmdReloadValues.Visible = true;  
						this.cmdSaveAcTransferDetails.Value = "Update" ;
						this.cmdSaveAcTransferDetails.Attributes["accesskey"] = "U";
						this.cmdSaveNew.Visible = false;
						this.cmdClear.Visible=false;
						this.txtInstId.Value = oInstruction.InstId ; 										
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						this.InstrDtls.Style["display"]= "block";
						this.lblInstruction.Visible = true;
						this.txtInstId.Visible = true;
						this.cmdRelease.Visible  
							= oUsMngr.CheckUserAccessForOperation(sUserId, OperationManager.NSDL.RELEASE_INSTRUCTION );
						this.cmdNext.Visible=true;
						this.cmdPrev.Visible=true;
						/*if(txtInstrStatus.Value.Trim().Equals("Released at BO"))
						{
							cmdRelease.Disabled=true;
						}*/
						if(this.cmdRelease.Visible==true)
						{
							//	this.cmdReject.Visible=true;
							this.cmdCancel.Visible=true;
							this.cmdSetRejectionReason.Visible=true;
						}
						else
						{
							this.cmdCancel.Visible=false;
							this.cmdReject.Visible=false;
							this.cmdSetRejectionReason.Visible=false;
						}
						if(!((txtInstrStatus.Value.Trim().ToUpper().Equals("CAPTURED AT BO")) || (txtInstrStatus.Value.Trim().ToUpper().Equals("PENDING FOR SECOND/HO AUTHORISATION"))))
						{
							cmdRelease.Disabled=true;
							cmdCancel.Disabled=true;
							this.cmdSetRejectionReason.Disabled=true;
							cmdReject.Disabled=true;
							cmdSaveAcTransferDetails.Disabled=true;
						}
						else
						{
							cmdRelease.Disabled=false;
							cmdCancel.Disabled=false;
							this.cmdSetRejectionReason.Disabled=false;
							cmdReject.Disabled=false;
							cmdSaveAcTransferDetails.Disabled=false;
						}
						break ;
					}
					case "REFRESH_MODIFY" :						
					{
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId  =  instId ;
						oInstruction.NsdlConn = this.oNsdlCon ;						
						oInstruction.Initialise();
						this.fillForm(ref oInstruction);
						this.hdnLastModifiedOn.Value = oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");							
						this.cmdReloadValues.Visible = true;  
						this.cmdReloadValues.Text = "Refresh";
						this.cmdSaveAcTransferDetails.Value = "Update" ;
						this.cmdSaveNew.Visible = false;
						this.cmdClear.Visible=false;
						this.cmdOnlySave.Visible=false;
						this.cmdBack.Visible = false;
						this.cmdNew.Visible=true;
						this.txtInstId.Value = oInstruction.InstId ; 										
						this.lblMessage.Text ="Details Stored Successfully, Instruction Code  is " + instId;
						this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");
						this.lblMessage.Text = "";

						this.lblInstruction.Visible = true;
						this.txtInstId.Visible = true;
						this.cmdNext.Visible=false;
						this.cmdPrev.Visible=false;
						this.cmdRelease.Visible=false;

						if(!((txtInstrStatus.Value.Trim().ToUpper().Equals("CAPTURED AT BO")) || (txtInstrStatus.Value.Trim().ToUpper().Equals("PENDING FOR SECOND/HO AUTHORISATION"))))
						{
							cmdRelease.Disabled=true;
							
							cmdCancel.Disabled=true;
							this.cmdSetRejectionReason.Disabled=true;
							cmdReject.Disabled=true;
						}
						this.cmdNext.Visible=false;
						this.cmdRelease.Visible=false;
						this.cmdCancel.Visible=false;
						this.cmdReject.Visible=false;
						this.cmdSetRejectionReason.Visible=false;



						break ;
					}
					case "VIEW" :						
					{
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId =  instId ;
						this.txtInstId.Value = oInstruction.InstId ; 
						oInstruction.NsdlConn = this.oNsdlCon ;						
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
							this.BORej.Style["display"]="block";
						if(oInstruction.DpmRejReasonCode!= "")
							this.DPMRej1.Style["display"]="block";
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						this.cmdSaveNew.Visible  = false ;
						this.cmdSaveAcTransferDetails.Visible  = false ;
						this.cmdReloadValues.Visible = false ;
						this.InstrDtls.Style["display"]= "block";
						this.cmdClear.Visible=false;
						this.cmdNext.Visible=true;
						this.cmdPrev.Visible=true;
						LockComponents();	
						this.lblInstruction.Visible = true;
						this.txtInstId.Visible = true;
						this.cmdRelease.Visible  
							= oUsMngr.CheckUserAccessForOperation(sUserId, OperationManager.NSDL.RELEASE_INSTRUCTION );

						/*if(txtInstrStatus.Value.Trim().Equals("Released at BO"))
						{
							cmdRelease.Disabled=true;
						}*/
						if(this.cmdRelease.Visible==true)
						{
							//	this.cmdReject.Visible=true;
							this.cmdCancel.Visible=true;
							this.cmdSetRejectionReason.Visible=true;
						}
						else
						{
							this.cmdCancel.Visible=false;
							this.cmdReject.Visible=false;
							this.cmdSetRejectionReason.Visible=false;
						}
						if(!((txtInstrStatus.Value.Trim().ToUpper().Equals("CAPTURED AT BO")) || (txtInstrStatus.Value.Trim().ToUpper().Equals("PENDING FOR SECOND/HO AUTHORISATION"))))
						{
							cmdRelease.Disabled=true;
							cmdCancel.Disabled=true;
							this.cmdSetRejectionReason.Disabled=true;
							cmdReject.Disabled=true;
						}

						break ;
					}
					case "REFRESH_VIEW" :						
					{
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId =  instId ;
						this.txtInstId.Value = oInstruction.InstId ; 
						oInstruction.NsdlConn = this.oNsdlCon ;						
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						this.cmdReloadValues.Text="Refresh";
						this.cmdReloadValues.Visible = false;
						this.cmdNew.Visible=true;
						this.cmdOnlySave.Visible=false;
						this.cmdSaveNew.Visible  = false ;
						this.cmdNext.Visible=true;
						this.cmdPrev.Visible=true;
						this.cmdSaveAcTransferDetails.Visible  = false ;
						this.cmdClear.Visible=false;
						this.lblMessage.Text ="Details Stored Successfully, Instruction Code  is " + instId;
						this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");
						this.lblMessage.Text = "";
						LockComponents();	
						this.lblInstruction.Visible = true;
						this.txtInstId.Visible = true;
						this.cmdRelease.Visible  
							= oUsMngr.CheckUserAccessForOperation(sUserId, OperationManager.NSDL.RELEASE_INSTRUCTION );
						if(this.cmdRelease.Visible==true)
						{
							//	this.cmdReject.Visible=true;
							this.cmdCancel.Visible=true;
							this.cmdSetRejectionReason.Visible=true;
						}
						else
						{
							this.cmdCancel.Visible=false;
							this.cmdReject.Visible=false;
							this.cmdSetRejectionReason.Visible=false;
						}
						if(!((txtInstrStatus.Value.Trim().ToUpper().Equals("CAPTURED AT BO")) || (txtInstrStatus.Value.Trim().ToUpper().Equals("PENDING FOR SECOND/HO AUTHORISATION"))))
						{
							cmdRelease.Disabled=true;
							cmdCancel.Disabled=true;
							this.cmdSetRejectionReason.Disabled=true;
							cmdReject.Disabled=true;
						}
						 
						break ;
					}
					case "ADD" :					
					{
						oInstruction.InstId =  "" ;
						this.hdnClientTimeStamp.Value  = "";							
						this.hdnLastModifiedOn.Value  = "";	
						this.txtInstId.Value = "" ; 
						break;
					}
					default :
						txtPledgeeDPId.Value=oDPInfo.NSDLDpId; 
						txtPledgeeDPName.Value=oDPInfo.NSDL_DP_NAME ; 
						this.cmdReloadValues.Visible  = false;		
						this.cmdBack.Visible=false; 
						txtBusinessDate.Value = oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy");
						txtExecutionDate.Value =oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy");
						//this.txtClosureDate.Value= this.txtExecutionDate.Value.Trim();
						this.cmdNew.Visible=false;
						this.cmdRelease.Visible =false;
						this.cmdCancel.Visible=false;
						this.cmdReject.Visible=false;
						this.cmdSetRejectionReason.Visible=false;
						this.cmdNext.Visible=false;
						break;
				}
				# endregion 				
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
			this.cmdReloadValues.Click += new System.EventHandler(this.cmdReloadValues_Click);
			this.cmdBack.Click += new System.EventHandler(this.cmdBack_Click);
			this.chkBillable.ServerChange += new System.EventHandler(this.chkBillable_ServerChange);
			this.cmdCancel.ServerClick += new System.EventHandler(this.cmdCancel_ServerClick);
			this.cmdReject.ServerClick += new System.EventHandler(this.cmdReject_ServerClick);
			this.cmdRelease.ServerClick += new System.EventHandler(this.cmdRelease_ServerClick);
			this.cmdPrev.ServerClick += new System.EventHandler(this.cmdNext_ServerClick);
			this.cmdNext.ServerClick += new System.EventHandler(this.cmdNext_ServerClick);
			this.cmdNew.ServerClick += new System.EventHandler(this.cmdNew_ServerClick);
			this.cmdOnlySave.ServerClick += new System.EventHandler(this.cmdOnlySave_ServerClick);
			this.cmdSaveNew.ServerClick += new System.EventHandler(this.cmdSaveNew_ServerClick);
			this.cmdSaveAcTransferDetails.ServerClick += new System.EventHandler(this.cmdSaveAcTransferDetails_ServerClick);
			this.cmdClear.ServerClick += new System.EventHandler(this.cmdClear_ServerClick);
			this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);
			this.PreRender += new System.EventHandler(this.Page_PreRender);

		}
		#endregion

		private void LockComponents()
		{
			this.txtPledgeeDPId.Disabled=true;
			this.cmdSearchClient.Disabled = true ;
			this.cmdSearchISIN.Disabled = true;
			this.cmdSearchSlipNo.Disabled = true;							
			this.cmdSearchPledgeeClient.Disabled = true;
			this.cmdSearchPledgeeDP.Disabled=true;
			this.txtRemarks.Disabled= true;
			this.txtAgreementNo.Disabled=true;
			this.txtInstId.Disabled  =true; 			
			this.txtClosureDate.Disabled=true;
			this.txtExecutionDate.Disabled = true ;
			this.txtISINNo.Disabled = true ;
			txtBORejReason.Disabled=true;
			this.txtPledgedQty.Disabled = true ;
			this.txtRemarks.Disabled = true ;
			this.txtSlipSeries.Disabled = true ;
			this.txtSlipNo.Disabled = true ;
			this.txtSlipSrNo.Disabled = true ;
			this.txtClientId.Disabled = true ;
			this.txtClientName.Disabled = true ;
			this.txtPledgeeClientId .Disabled = true ;
			this.txtPledgeeClientName.Disabled = true ;  			
			this.optHypothication.Disabled = true ;			
			this.optPledge.Disabled = true ;
			this.chkBillable.Disabled = true ;
            this.txtOriginalOrderRefNo.Disabled = true;
            this.txtTMID.Disabled = true;
            this.txtCMID.Disabled = true;
            this.txtCCID.Disabled = true;
            this.txtUCCCode.Disabled = true;
            this.txtCPCode.Disabled = true;
            this.lstPledgeRepledgeInd.Disabled = true;
            this.lstExchangeCode.Disabled = true;
            this.lstSegment.Disabled = true;
            this.lstChannelInd.Disabled = true;
            this.txtOriginalOrderDPID.Disabled = true;
            this.cmdClear.Visible=false;
		}

		private void fillForm(ref  cPledgeInitiaionInstruction  oInstruction)
		{
			
			ISIN oISIN;
			oISIN=new ISIN();
			oISIN.DataConnectionNSDL= this.oNsdlCon ;	

			NSDLBOMaster oBOMaster;	
			oBOMaster= new NSDLBOMaster();
			oBOMaster.NSDLDataConnection = this.oNsdlCon ; 	
		
			AccountManager oAcctmngr ;
			oAcctmngr = new AccountManager();
			oAcctmngr.dataConnectionNSDL  = this.oNsdlCon ; 	

			InstructionMngr oInstMng = new InstructionMngr();
			oInstMng.DataConnectionNSDL = this.oNsdlCon;
			oInstMng.Initialize();
	
			this.txtBusinessDate.Value = oInstruction.BusinessDate.ToString("dd/MM/yyyy");
			//=====
			if( oInstruction.LockReason != -1 && oInstruction.LockReleasedate != System.DateTime.MinValue)
			{
				this.optLockedBal.Checked = true;
				this.lstLockReason.Disabled = false;
				this.txtLockReleaseDt.Disabled = false;
			}
			else
			{
				this.optFreeBal.Checked = true;
				this.lstLockReason.Disabled = true;
				this.txtLockReleaseDt.Disabled = true;
			}
			if(oInstruction.LockReleasedate == System.DateTime.MinValue)
			{
				this.txtLockReleaseDt.Value = "dd/mm/yyyy";
			}
			else
			{
				this.txtLockReleaseDt.Value = oInstruction.LockReleasedate.ToString("dd/MM/yyyy");
			}
			if(oInstruction.LockReason == -1)
			{
				this.lstLockReason.Value = "0";
			}
			else
			{
				this.lstLockReason.Value = oInstruction.LockReason.ToString();
			}
			
			//====/
			this.txtExecutionDate.Value= oInstruction.ExecutionDate.ToString("dd/MM/yyyy") ;
            if (oInstruction.ClosureDate == System.DateTime.MinValue)
            {
                this.txtClosureDate.Value = "dd/mm/yyyy";
            }
            else
            {
                this.txtClosureDate.Value = oInstruction.ClosureDate.ToString("dd/MM/yyyy");
            }
            //this.txtClosureDate.Value =  oInstruction.ClosureDate.ToString("dd/MM/yyyy") ; 
			this.txtAgreementNo.Value = oInstruction.AgreementNumber;			
			this.txtPledgeeDPId.Value =  oInstruction.PledgeeDpId ;

			if(this.txtPledgeeDPId.Value.Trim().Length != 0)
			{
				this.txtPledgeeDPName.Value = oBOMaster.GetDpName(oInstruction.PledgeeDpId.ToString().Trim());
			}
			else
			{
				this.txtPledgeeDPName.Value = "";
			}

			//timestamp 			
			this.hdnClientTimeStamp.Value   
				= oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");													
			this.txtISINNo.Value=  oInstruction.Isin;			
			oISIN.Initialize(txtISINNo.Value.ToString());
			this.txtISINShortName.Value  =oISIN.CompanyName + oISIN.ISINShortName ; 
			this.txtPledgedQty.Value= oInstruction.PledgeQtty.ToString() ;
			this.txtRemarks.Value = oInstruction.Remarks;				
			this.txtSlipSeries.Value = oInstruction.SlipSeries;	
			this.txtSlipNo.Value = oInstruction.SlipNo;	
			if(oInstruction.SlipSrNo!=-1)
				this.txtSlipSrNo.Value = oInstruction.SlipSrNo.ToString()  ;			
			if (oInstruction.InstrNo!=-1)
				txtInstrNo.Value = ""+oInstruction.InstrNo;
			txtInstrStatus.Value= oInstMng.getStatusDescription(Instruction.InstructionCodes.PLEDGE_INITIATION,oInstruction.BoStatus);
			
			this.txtClientId.Value = oInstruction.ClientId.ToString() ;			
			if(this.txtClientId.Value.Trim()!="")
			this.txtClientName.Value  = oBOMaster.GetClientName(System.Int32.Parse(txtClientId.Value)).ToString();
			
			hdnLastModifiedOn.Value = oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");
			
			this.txtPledgeeClientId.Value = oInstruction.PledgeeClientId.ToString() ;								
			if(this.txtPledgeeClientId.Value.Trim()!="")
			{
				if(hdnHouseDpId.Value.Trim() == this.txtPledgeeDPId.Value.Trim())
				{
					this.txtPledgeeClientName.Value = oBOMaster.GetClientName(System.Int32.Parse(this.txtPledgeeClientId.Value)).ToString();
				}
				else
				{
					this.txtPledgeeClientName.Value = "";
				}
			}
			if (oInstruction.TransType.ToString()  == "P")
				this.optPledge.Checked = true  ;
			else if(oInstruction.TransType.ToString()  == "H")
				this.optHypothication.Checked = true ;
            if (oInstruction.OriginalOrderRefNo == 0)
                this.txtOriginalOrderRefNo.Value = "";
            else
                this.txtOriginalOrderRefNo.Value = oInstruction.OriginalOrderRefNo.ToString().Trim();
            this.txtTMID.Value = oInstruction.TMID.ToString().Trim();
            this.txtCMID.Value = oInstruction.CMID.ToString().Trim();
            this.txtCCID.Value = oInstruction.CCID.ToString().Trim();
            this.txtUCCCode.Value = oInstruction.UCCCode.ToString().Trim();
            this.txtCPCode.Value = oInstruction.CPCode.ToString().Trim();
            this.txtOriginalOrderDPID.Value = oInstruction.OriginalOrderDPID.ToString().Trim();

            if (oInstruction.PledgeRepledgeInd.ToString().Trim() != "" && oInstruction.PledgeRepledgeInd != null)
                this.lstPledgeRepledgeInd.Value = oInstruction.PledgeRepledgeInd.ToString().Trim();
            else
                this.lstPledgeRepledgeInd.Value = "";
            this.lstExchangeCode.Value = oInstruction.ExchangeCode.ToString().Trim();

            if (oInstruction.Segment.ToString().Trim() != "" && oInstruction.Segment != null)
                this.lstSegment.Value = oInstruction.Segment.ToString().Trim();
            else
                this.lstSegment.Value = "";

            this.lstChannelInd.Value = oInstruction.ChannelInd.ToString().Trim();

            if (this.cmdSaveAcTransferDetails.Value=="Update")
			{
				this.txtInstId.Value=oInstruction.InstId  ;
				this.lblInstruction.Visible = true;
				this.txtInstId.Visible =true;
			}
			if(oInstruction.InstId.Length > 0 )
			{
				this.txtInstId.Value=oInstruction.InstId  ;
				this.lblInstruction.Visible = true;
				this.txtInstId.Visible =true;
			}
			else
			{
				this.txtInstId.Value="";
				this.lblInstruction.Visible = false;
				this.txtInstId.Visible =false;
			}

			if(oInstruction.EntryOn != System.DateTime.MinValue)
			{
				txtEntryBy.Value=oInstruction.EntryBy.ToString()+" On: "+oInstruction.EntryOn.ToString("dd/MM/yyyy HH:mm:ss");
			}
			else
			{
				txtEntryBy.Value="";
			}  
			if(oInstruction.AuthorisedOn != System.DateTime.MinValue)
			{
				txtAuthoBy.Value=oInstruction.AuthorisedBy.ToString()+ " On: "+oInstruction.AuthorisedOn.ToString("dd/MM/yyyy HH:mm:ss");
			}
			else
			{
				txtAuthoBy.Value="";
			}
			if(oInstruction.AuthorisedOn2 != System.DateTime.MinValue)
			{
				txtAuthoBy2.Value=oInstruction.AuthorisedBy2.ToString()+ " On: "+oInstruction.AuthorisedOn2.ToString("dd/MM/yyyy HH:mm:ss");
			}
			else
			{
				txtAuthoBy2.Value="";
			}
			if(oInstruction.LastModifiedOn != System.DateTime.MinValue)
			{
				txtLastModifiedBy.Value=oInstruction.LastModifiedBy.ToString()+ " On: "+oInstruction.LastModifiedOn.ToString("dd/MM/yyyy HH:mm:ss");
			}
			else
			{
				txtLastModifiedBy.Value="";
			}

			//Get description for BO Rejection codes
			if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
			{
				if(oInstruction.RejReasonCode!="")
				{
					DataTable oTblRej = new DataTable();
					oTblRej=oInstMng.getBORejectionReasonDescription(Instruction.InstructionCodes.PLEDGE_INITIATION,oInstruction.RejReasonCode);
					if(oTblRej!=null)
					{
						string sReasons="";
						foreach(DataRow oRow in oTblRej.Rows)
						{
							sReasons=sReasons+oRow["REJ_REASON"] + "\n";
						}
						txtBORejReason.Value=sReasons;
					}
				}
			}
			//Get description for DPM Rejection codes
			if(oInstruction.DpmRejReasonCode!= "")
				txtDPMRejReason1.Value=oInstMng.getDPMRejectionReasonDescription(Instruction.InstructionCodes.PLEDGE_INITIATION,oInstruction.DpmRejReasonCode);
			//Get Fax indemnity status
			string sFaxStatus="";
			sFaxStatus=oBOMaster.getClientFaxIndemnityStatus(oInstruction.ClientId);
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),sFaxStatus);
			if(sFaxStatus.Trim().Length!=0)
			{
				if(sFaxStatus.ToUpper()=="N")
					this.chkFAX.Checked=false;
				else
					this.chkFAX.Checked=true;
			}
			//End
		}


		private void cmdSaveAcTransferDetails_ServerClick(object sender, System.EventArgs e)
		{		
			
			// create instruction object  
			if (bSessionExpired) return;		
			this.lblMessage.Text = "";

			if(SaveEntry())				
			{				
				/// slip numberincriment 
				if(this.cmdSaveAcTransferDetails.Value.ToUpper()  == "SAVE & COPY" )
				{
					int newSlipNo ;
					newSlipNo  = System.Int32.Parse(this.txtSlipSrNo.Value) + 1 ;
					this.txtSlipSrNo.Value =  newSlipNo.ToString(); 
				}				
				/*if(this.cmdSaveAcTransferDetails.Value.ToUpper()=="UPDATE")
				{
					this.txtInstrId.Value=oInstruction.InstId  ;
					this.lblInstruction.Visible = true;
					this.txtInstrId.Visible =true;
				}*/
				if (this.cmdSaveAcTransferDetails.Value.ToUpper() != "UPDATE" )
				{
					ClearFields(CLEAR_PARTIAL);			
					this.txtInstId.Visible=false;
					this.lblInstruction.Visible=false;
				}
			}				
		
		}

		private void cmdSaveNew_ServerClick(object sender, System.EventArgs e)
		{
			// create instruction object 
			if (bSessionExpired) return;		
			this.lblMessage.Text = "";
			if(SaveEntry())
				ClearFields(CLEAR_ALL);				
		}

		private void ClearFields(bool ClearAll)
		{
			this.txtPledgedQty.Value="";
			
			
			this.txtISINNo.Value="";
			this.txtISINShortName.Value ="";								
			this.txtRemarks.Value ="";				
			this.txtEntryBy.Value= "";
			this.txtLastModifiedBy.Value= ""; 
			this.txtAuthoBy.Value= ""; 
			this.txtAuthoBy2.Value= ""; 

			if (ClearAll)  
			{				
				this.txtPledgeeClientId.Value = ""; 
				this.txtPledgeeClientName.Value =""; 
				this.txtInstId.Value = ""; 				
				this.txtSlipSeries.Value="";
				this.txtSlipNo.Value="";
				this.txtSlipSrNo.Value = "" ;
				this.txtClientId.Value ="";
				this.txtClientName.Value="";				
				this.txtInstId.Value = "";
				
				this.lblInstruction.Visible=false;
				this.txtInstId.Visible=false;

				this.txtClientId .Value = "";
				this.txtClientName .Value = "";
				this.txtClosureDate.Value = "dd/mm/yyyy";
				this.txtISINNo.Value = ""; 
				this.txtISINShortName.Value = "";
				this.txtPledgedQty.Value = ""; 
				//this.txtPledgeeDPId.Value = ""; 
				//this.txtPledgeeDPName.Value = ""; 
				this.txtRemarks.Value = ""; 
				this.txtAgreementNo.Value="";
                this.txtOriginalOrderRefNo.Value = "";
                this.txtTMID.Value = "";
                this.txtCMID.Value = "";
                this.txtCCID.Value = "";
                this.txtUCCCode.Value = "";
                this.txtCPCode.Value = "";
                this.lstPledgeRepledgeInd.Value = "";
                this.lstExchangeCode.Value = "";
                this.lstSegment.Value = "";
                this.lstChannelInd.Value = "";
                this.txtOriginalOrderDPID.Value = "";
            }			
			else
			{
				InstructionMngr oInst= new InstructionMngr();
				oInst.DataConnectionNSDL=this.oNsdlCon;
				oInst.Initialize();
				int slipsrNo = oInst.getBlankSlipSerialNo(Instruction.InstructionCodes.PLEDGE_INITIATION,txtSlipSeries.Value.ToString(),txtSlipNo.Value.ToString());
				if(slipsrNo!=0)
				{
					this.txtSlipSrNo.Value=slipsrNo.ToString();
				}
				else
				{
					this.txtSlipSrNo.Value="";
					lblMessage.Text=oInst.GetLastError();
				}
			}
		}


		#region save entry 
		private bool SaveEntry() 
		{
			string InstId = "";
			System.Data.DataTable ErrTable = new DataTable();			
			InstructionMngr oInstMngr = new InstructionMngr(); 						
			cPledgeInitiaionInstruction  oInstruction
				= new cPledgeInitiaionInstruction(); 

			// populates the instruction object 				
			if(!populate(ref oInstruction ))
			{
				this.lblMessage.Text = this.lblMessage.Text + "\nerror populating Instruction Object \n";
				this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");
				this.lblMessage.Text = "";
				return false;			
			}				

			if(this.cmdSaveAcTransferDetails.Value=="Update")
				oInstruction.InstId  = this.txtInstId.Value;
			else
				oInstruction.InstId ="";	

			oInstMngr.DataConnectionNSDL = this.oNsdlCon ;			
			if(oInstMngr.addPledgeInitiationInstruction(oInstruction,ref InstId,ref ErrTable))
			{								
				oInstruction.InstId =  InstId ;				
				oInstruction.NsdlConn = this.oNsdlCon  ;								
				if (InstId!="")					
				oInstruction.Initialise();				
				this.lblMessage.Text ="Details Stored Successfully, Instruction id  is " + oInstruction.InstId ;				
				this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");
				this.lblMessage.Text = "";
				this.txtInstId.Value=InstId;
				this.fillForm(ref oInstruction); 				
				this.divErrors.InnerHtml="";
				this.divErrors.Style["display"] ="none"; 
				this.DivToggleErros.Style["display"] ="none"; 
				return true;
			}
			else			
			{
				this.lblMessage.Text  = oInstMngr.GetLastError();
				this.cmdReloadValues.Enabled = true;
				this.fillForm(ref oInstruction); 				
				if(ErrTable != null)
				{
					string strErrors="";
					for(int i =0 ; i < ErrTable.Rows.Count;i++)
					{
						strErrors += "<LI>" + ErrTable.Rows[i][1].ToString();
					}
					if(strErrors.Trim() !="")
					{
						this.divErrors.InnerHtml="";
						this.divErrors.InnerHtml = strErrors ;
						//this.divErrors.Attributes.Add("display","inline");  
						this.divErrors.Style["display"] ="block"; 
						this.DivToggleErros.Style["display"] ="block"; 						
						return false;
					}
					else
					{
						this.divErrors.InnerHtml="";
						this.divErrors.InnerHtml = strErrors ;
						this.divErrors.Style["display"] ="none"; 
						this.DivToggleErros.Style["display"] ="none"; 
						return false;
					}
				}			
	
				Trace.Warn (oInstMngr.GetLastError());
				return false;
			}

		}
		#endregion 
		private bool populate (ref cPledgeInitiaionInstruction  oInstruction)
		{	
			string debug = "";
			InstructionMngr oInsMngr = new InstructionMngr();
			oInsMngr.DataConnectionNSDL = this.oNsdlCon;
			oInsMngr.Initialize(); 
			try 
			{				
				System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );  					 																
				
				oInstruction.BoStatus = AccountManager.STATE_CAPTURED_AT_BO;																										

				if (this.txtClientId.Value.Trim()!="" )
				{
					oInstruction.ClientId = System.Int32.Parse(this.txtClientId.Value);
				}
				
				//========
				if(this.optLockedBal.Checked == true)
				{
					oInstruction.LockReason=System.Int32.Parse(this.lstLockReason.Value.ToString());
					oInstruction.LockReleasedate = System.DateTime.Parse(this.txtLockReleaseDt.Value.Trim(),format);
				}
				else
				{
					oInstruction.LockReason= -1;
					oInstruction.LockReleasedate = System.DateTime.MinValue;
				}
				//==============/
				
				if (this.txtPledgeeClientId.Value.Trim()!="" )
				{
					oInstruction.PledgeeClientId = System.Int32.Parse(this.txtPledgeeClientId.Value);
				}											
				oInstruction.PledgeeDpId = this.txtPledgeeDPId.Value ;
				oInstruction.AgreementNumber = this.txtAgreementNo.Value  ;				
				oInstruction.Isin = this.txtISINNo.Value ;				
				
				oInstruction.EntryBy = oUserSession.UserId;				
				oInstruction.EntryOn = System.DateTime.Now ;					
				oInstruction.LastModifiedBy = oUserSession.UserId;								
				oInstruction.ExecutionDate = System.DateTime.Parse(this.txtExecutionDate.Value.Trim(),format);																								
				oInstruction.BusinessDate  = System.DateTime.Parse(this.txtBusinessDate.Value.Trim(),format);															
				
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Populate : Business date"+ oInstruction.BusinessDate );
				oInstruction.InstId  = this.txtInstId.Value.Trim();				
				oInstruction.InstCode = Instruction.InstructionCodes.INTER_DEPOSITORY;																
				
				if(this.optHypothication.Checked)  
					oInstruction.TransType  = "H";
				else if (this.optPledge.Checked )
					oInstruction.TransType  = "P";				

				if (this.chkBillable.Checked )
					oInstruction.IsBillable = "Y" ;
				else 
					oInstruction.IsBillable = "N" ;
				oInstruction.Isin = this.txtISINNo.Value;	
								
				if(this.txtPledgedQty.Value != "")
				{
					oInstruction.PledgeQtty = System.Decimal.Parse(this.txtPledgedQty.Value) ;
				}
				else 
				{
				oInstruction.PledgeQtty = 0;
				}				
				oInstruction.Remarks = this.txtRemarks.Value ;	
				oInstruction.SlipSeries = this.txtSlipSeries.Value ;
				oInstruction.SlipNo = this.txtSlipNo.Value ;
				if (this.txtSlipSrNo.Value.Trim() != "")
				{
					oInstruction.SlipSrNo = System.Int32.Parse(this.txtSlipSrNo.Value);				
				}

                //Int64 m = System.Int64.Parse(this.txtOriginalOrderRefNo.Value);
                //Int32 k = System.Int32.Parse(this.txtOriginalOrderRefNo.Value);

                if (this.txtOriginalOrderRefNo.Value.Trim() != "" && this.txtOriginalOrderRefNo.Value.Trim() != null)
                    oInstruction.OriginalOrderRefNo = System.Int64.Parse(this.txtOriginalOrderRefNo.Value);
                else
                    oInstruction.OriginalOrderRefNo = 0;

                oInstruction.TMID = this.txtTMID.Value;
                oInstruction.CMID = this.txtCMID.Value;
                oInstruction.CCID = this.txtCCID.Value;
                oInstruction.UCCCode = this.txtUCCCode.Value;
                oInstruction.CPCode = this.txtCPCode.Value;
                oInstruction.OriginalOrderDPID = this.txtOriginalOrderDPID.Value;

                oInstruction.PledgeRepledgeInd = this.lstPledgeRepledgeInd.Value;
                oInstruction.ExchangeCode = this.lstExchangeCode.Value;
                oInstruction.Segment = this.lstSegment.Value;
                if (this.lstChannelInd.Value != "" && this.lstChannelInd.Value != null)
                    oInstruction.ChannelInd = System.Int32.Parse(this.lstChannelInd.Value);
                else
                    oInstruction.ChannelInd = 0;

                if (this.txtPledgedQty.Value.Trim()!="" )
					oInstruction.PledgeQtty  = System.Decimal.Parse(this.txtPledgedQty.Value);
				else
					oInstruction.PledgeQtty = 0 ;
                
		        
				if (this.txtPledgeeClientId.Value.Trim()!="")
				{
					oInstruction.PledgeeClientId = System.Int32.Parse(this.txtPledgeeClientId.Value);
				}									   			

				debug = debug + "4";
				if (this.txtClosureDate.Value.Trim() == "dd/mm/yyyy")
					oInstruction.ClosureDate = System.DateTime.MinValue ;  
				else 
					oInstruction.ClosureDate = System.DateTime.Parse(this.txtClosureDate.Value,format);  																
				


				if (this.hdnClientTimeStamp.Value.Trim()=="")
					oInstruction.LastModifiedOn = System.DateTime.MinValue;  
				else 
					oInstruction.LastModifiedOn = System.DateTime.Parse(this.hdnClientTimeStamp.Value,format);  
				
				debug = debug + "6";
				return true ;
				
			}
			catch (Exception ex)
			{
				this.lblMessage.Text= "[Unable to load data [" +debug+ "]" + ex.Message+ " ]" ;				 
				return false ;
			}
		
		}

		private void cmdReloadValues_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			if(cmdReloadValues.Text.ToUpper()=="REFRESH")
				Server.Transfer("INST_PledgeInitiation.aspx?INST_ID="+ txtInstId.Value + "&OP_ID=REFRESH_MODIFY");
			else
				Server.Transfer("INST_PledgeInitiation.aspx?INST_ID="+ txtInstId.Value + "&OP_ID=MODIFY");
			
		
		}

		private void cmdBack_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			Server.Transfer("INST_Search.aspx");
		}

		private void cmdNew_ServerClick(object sender, System.EventArgs e)
		{

			if (bSessionExpired) return;
			this.cmdClear.Visible=true;
			this.cmdSaveNew.Visible=true;
			this.cmdSaveAcTransferDetails.Visible=true;
			this.cmdSaveAcTransferDetails.Value="Save & Copy";
			this.cmdOnlySave.Visible=true;
			this.cmdReloadValues.Visible=false;
			this.cmdNew.Visible=false;
			this.cmdRelease.Visible =false;
			this.cmdCancel.Visible=false;
			this.cmdReject.Visible=false;
			this.cmdSetRejectionReason.Visible=false;
			this.cmdNext.Visible=false;
						
			this.InstrDtls.Style["display"]= "none";
			txtInstId.Value="";
			this.lblInstruction.Visible=false;
			this.txtInstId.Visible=false;

			//this.txtAgreementNo.Value="";
			//this.txtClosureDate.Value="dd/mm/yyyy";
			//this.txtPledgeeClientId.Value="";
			this.txtISINNo.Value="";
			//this.txtClosureDate.Value= this.txtExecutionDate.Value;
			this.txtRemarks.Value="";
			//this.txtPledgeeClientName.Value="";
			//this.txtPledgeeDPId.Value="";
			//this.txtPledgeeDPName.Value="";
			
			
			InstructionMngr oInst= new InstructionMngr();
			oInst.DataConnectionNSDL=this.oNsdlCon;
			oInst.Initialize();
			int slipsrNo = oInst.getBlankSlipSerialNo(Instruction.InstructionCodes.PLEDGE_INITIATION,txtSlipSeries.Value.ToString(),txtSlipNo.Value.ToString());
			if(slipsrNo!=0)
			{
				this.txtSlipSrNo.Value=slipsrNo.ToString();
			}
			else
			{
				this.txtSlipSrNo.Value="";
				lblMessage.Text=oInst.GetLastError();
			}
		}

		private void cmdOnlySave_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			this.lblMessage.Text = "";
			if(!SaveEntry())
				return;
			
			Server.Transfer("INST_PledgeInitiation.aspx?INST_ID="+ txtInstId.Value + "&OP_ID=REFRESH_MODIFY") ;			

			this.cmdNext.Visible=false;
			this.cmdRelease.Visible=false; 
			this.cmdCancel.Visible=false;
			this.cmdReject.Visible=false;
			this.cmdSetRejectionReason.Visible=false;

		}

		private void cmdNext_ServerClick(object sender, System.EventArgs e)
		{
			InstructionMngr oInstMangr;
			oInstMangr = new eDPBOS.NSDL.InstructionMngr();
			oInstMangr.DataConnectionNSDL= oNsdlCon;
			oInstMangr.Initialize();
			string nextInstId =  hdnNextInstId.Value.ToString().Trim(); // oInstMangr.GetNextInstruction(eDPBOS.NSDL.Instruction.InstructionCodes.PLEDGE_INITIATION ,txtInstId.Value);
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"INSTID",nextInstId);
			if(nextInstId.Equals("-1"))
			{
				string nextRecInfo;
				//nextRecInfo = "<SCRIPT>alert(msg);</SCRIPT>";
				nextRecInfo = "<SCRIPT>ShowErrorForNoNextRecord();</SCRIPT>";
				this.RegisterClientScriptBlock("Next Info Record",nextRecInfo);
				this.lblMessage.Text = "No Records To Show";
			}
			else
			{
				try
				{
					string opId = "" ;
                    if (Request.QueryString["OP_ID"] != null)
                    {
                        opId = Request.QueryString["OP_ID"].ToString();
                        hdnClientMode.Value = opId;
                    }				

					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"OPID",opId);	
					Server.Transfer("INST_PledgeInitiation.aspx?INST_ID="+ nextInstId + "&OP_ID="+opId) ;
				}
				catch(Exception ex)
				{
					string nextRecInfo;
					string msg = "No records to show for selected instruction id.";
					lblMessage.Text = msg ;
					//nextRecInfo = "<SCRIPT>alert(msg);</SCRIPT>";
					nextRecInfo = "<SCRIPT>ShowErrorForNoNextRecord();</SCRIPT>";
					this.RegisterClientScriptBlock("Next Info Record",nextRecInfo);
				}
				
			}
		}

		private void cmdRelease_ServerClick(object sender, System.EventArgs e)
		{
			this.cmdNext_ServerClick(sender,e);
		}

		private void chkBillable_ServerChange(object sender, System.EventArgs e)
		{
		
		}

		private void cmdReject_ServerClick(object sender, System.EventArgs e)
		{
			this.cmdNext_ServerClick(sender,e);
		}

		private void cmdCancel_ServerClick(object sender, System.EventArgs e)
		{
			this.cmdNext_ServerClick(sender,e);
		}

		private void cmdClear_ServerClick(object sender, System.EventArgs e)
		{
			this.txtPledgedQty.Value="";
			this.txtPledgeeClientId.Value= ""; 
			this.txtPledgeeClientName.Value=""; 
			this.txtISINNo.Value="";

			eDPBOS.DPInfo oDPInfo;
			eDPBOS.UserManager oUserManager = new UserManager();
			oUserManager.dataConnectionNSDL = this.oNsdlCon;
			oUserManager.Initialize(); 
			oDPInfo=oUserManager.GetDPDetails();			
			this.txtBusinessDate.Value = oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy");
			this.txtClosureDate.Value = oDPInfo.NSDLBusinessDate.AddYears(1).ToString("dd/MM/yyyy");

			this.txtISINShortName.Value="";								
			this.txtRemarks.Value="";					
			this.txtExecutionDate.Value	= this.txtBusinessDate.Value;									
			this.txtSlipNo.Value="";
			this.txtSlipSeries.Value="";
			this.txtAgreementNo.Value="";
			this.txtSlipSrNo.Value= "" ;
			this.txtClientId.Value="";
			this.txtClientName.Value="";				
			this.txtClientId.Value= "";
			this.txtClientName.Value= "";			
			this.txtISINNo.Value= ""; 
			this.txtISINShortName.Value= "";
			this.txtPledgedQty.Value= ""; 
			this.txtRemarks.Value= ""; 
			this.lblMessage.Text= ""; 

			this.txtEntryBy.Value= "";
			this.txtLastModifiedBy.Value= ""; 
			this.txtAuthoBy.Value= ""; 
			this.txtAuthoBy2.Value= "";

            this.txtOriginalOrderRefNo.Value = "";
            this.txtTMID.Value = "";
            this.txtCMID.Value = "";
            this.txtCCID.Value = "";
            this.txtUCCCode.Value = "";
            this.txtCPCode.Value = "";
            this.lstPledgeRepledgeInd.Value = "";
            this.lstExchangeCode.Value = "";
            this.lstSegment.Value = "";
            this.lstChannelInd.Value = "";
            this.txtOriginalOrderDPID.Value = "";

            this.divErrors.InnerHtml =  "";
			this.divErrors.Style["display"] ="none"; 
			this.DivToggleErros.Style["display"]="none";
			lstLockReason.Value="0";
			
		}

		
	}
}
