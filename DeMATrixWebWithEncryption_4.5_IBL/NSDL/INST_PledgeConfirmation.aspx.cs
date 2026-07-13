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
 
namespace eDPBOS.NSDL 
{
	/// <summary>
	/// Summary description for INST_PledgeConfirmation.
	/// </summary>
	public class INST_PledgeConfirmation : System.Web.UI.Page
	{
		const int VIEW_MODE =1;
		const int MODIFY_MODE =2 ;

		protected System.Web.UI.WebControls.Label lblMessage;
		protected System.Web.UI.HtmlControls.HtmlForm DematInstruction;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipNo;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchSlipNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBusinessDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchClient;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtISINNo;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchISIN;
		protected System.Web.UI.HtmlControls.HtmlInputText txtISINShortName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgedQty;
		protected System.Web.UI.HtmlControls.HtmlInputText txtExecutionDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAgreementNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRemarks;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkBillable;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFAX;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRejReason1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRejReason2;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRejReason3;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRejReason4;
		protected System.Web.UI.HtmlControls.HtmlButton cmdRejReason1;
		protected System.Web.UI.HtmlControls.HtmlButton cmdRejReason2;
		protected System.Web.UI.HtmlControls.HtmlButton cmdRejReason4;
		protected System.Web.UI.HtmlControls.HtmlButton cmdRejReason3;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeInstNo;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchPledgeInstNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgorDPId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchPledgorDP;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgorDPName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgorClientId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchPledgorClient;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgorClientName;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optReject;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optAccept;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveNew;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveAcTransferDetails;
		protected System.Web.UI.WebControls.Button cmdBack;
		protected System.Web.UI.WebControls.Button cmdReloadValues;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClosureDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSrNo;

		eDPBOS.ConnectionManager oConnMngr = null;
		eDPBOS.ConnectionManager oNsdlConnMngr = null;		
		protected System.Data.DataView oDVMarketTypes = null;
		private eDPBOS.UserSession oUserSession=null;
		public System.Data.SqlClient.SqlConnection oConn = null;
		public System.Data.SqlClient.SqlConnection oNsdlCon = null;
	

		private bool bSessionExpired = false  ;
		private const bool CLEAR_PARTIAL = false ;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientTimeStamp;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optHypothication;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optPledge;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstNumber;
		protected System.Web.UI.HtmlControls.HtmlGenericControl DivToggleErros;
		protected System.Web.UI.HtmlControls.HtmlGenericControl s1;
		protected System.Web.UI.HtmlControls.HtmlGenericControl divErrors;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejReason1;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejReason2;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejReason3;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejReason4;
		protected System.Web.UI.HtmlControls.HtmlButton cmdClear;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstrStatus;
		protected System.Web.UI.HtmlControls.HtmlTableRow InstrDtls;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdNew;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdOnlySave;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSeries;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnInstCount;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnInstPunched;
		protected System.Web.UI.WebControls.Label lblInstruction;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdCancel;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdReject;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSetRejectionReason;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdRelease;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdPrev;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdNext;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNextInstId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejectionCode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnLastModifiedOn;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstCategory;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstType;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchBranchCode;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstIdNumeric;
		private const bool CLEAR_ALL = true ;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnTransType;
		protected System.Web.UI.WebControls.Label lblPledge;
		protected System.Web.UI.WebControls.Label lblHypothication;
		protected System.Web.UI.HtmlControls.HtmlGenericControl lblTitle;
        protected System.Web.UI.HtmlControls.HtmlSelect lstChannelInd;
        protected System.Web.UI.HtmlControls.HtmlSelect lstPledgeRepledgeInd;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTransactionID;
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
			
			// Put user code to initialize the page here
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

			eDPBOS.DPInfo oDPInfo;
			eDPBOS.UserManager oUserManager = new UserManager();
			oUserManager.dataConnectionNSDL = this.oNsdlCon;
			oUserManager.Initialize(); 
			oDPInfo=oUserManager.GetDPDetails();						

			sUserId = oUser.UserID.ToString().Trim();

			string remarkRequiredFlag= "";
			remarkRequiredFlag  ="<script> \n" ;
			remarkRequiredFlag += "var remarkRequiredFlag " + "\n" ;
			remarkRequiredFlag += "remarkRequiredFlag  = 'Y' "+ "\n" ;
			remarkRequiredFlag += "</script>" ;			

			NSDLBOMaster  Bomstr  = new NSDLBOMaster();
			Bomstr.NSDLDataConnection = this.oNsdlCon ;			
			if (Bomstr.IsStingInRemarkRequired(Instruction.InstructionCodes.PLEDGE_INITIATION))
				this.RegisterClientScriptBlock ("Flags",remarkRequiredFlag);



			if(!Page.IsPostBack)
			{
				this.lblInstruction.Visible = false;
				this.txtInstId.Visible = false;

				/*
				this.cmdRejReason1.Disabled = false ; 
				this.cmdRejReason2.Disabled = false ; 
				this.cmdRejReason3.Disabled = false ; 
				this.cmdRejReason4.Disabled = false ; 

				this.txtRejReason1.Value = "";
				this.txtRejReason2.Value = "";
				this.txtRejReason3.Value = "";
				this.txtRejReason4.Value = "";
				
				this.hdnRejReason1.Value="";
				this.hdnRejReason2.Value="";
				this.hdnRejReason3.Value="";
				this.hdnRejReason4.Value="";

				this.txtRejReason1.Style["display"]="block";
				this.txtRejReason2.Style["display"]="block";
				this.txtRejReason3.Style["display"]="block";
				this.txtRejReason4.Style["display"]="block";
				*/
				/*	
				this.txtRejReason1.Disabled = true;
				this.txtRejReason2.Disabled = true;
				this.txtRejReason3.Disabled = true;
				this.txtRejReason4.Disabled = true;
				*/
				#region load instruction details
				UserManager oUsMngr = new UserManager();
				oUsMngr.dataConnection = this.oConn;
				oUsMngr.Initialize(); 

				this.txtClosureDate.Value = this.txtExecutionDate.Value.Trim();

				// operation id 
				string operationId = "" ;
				if (Request.QueryString["OP_ID"]!=null)
                {
                    operationId = Request.QueryString["OP_ID"].ToString();
                    hdnClientMode.Value = operationId;
                }
                else
				{
					txtSlipSrNo.Value="1";
				}

				 cPledgeConfirmationInstruction oInstruction = new cPledgeConfirmationInstruction();				
				string instId = "";				
				switch(operationId)
				{
					case "MODIFY" :						
					{
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId =  instId ;
						oInstruction.NsdlConn = this.oNsdlCon ;						
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						LockComponents(MODIFY_MODE);
						this.hdnLastModifiedOn.Value 	= oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");							
						this.cmdReloadValues.Visible = true;  
						this.cmdSaveAcTransferDetails.Value = "Update" ;
						this.cmdSaveNew.Visible = false;						
						this.cmdClear.Visible=false;
						//instruction id 
						this.lblInstruction.Visible = true;
						this.txtInstId.Visible = true;
						this.txtInstId.Value = oInstruction.InstId ; 										
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						this.InstrDtls.Style["display"]= "block";
						this.cmdRelease.Visible  
							= oUsMngr.CheckUserAccessForOperation(sUserId, OperationManager.NSDL.RELEASE_INSTRUCTION );
						this.cmdNext.Visible=true;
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
					case "REFRESH_MODIFY" :						
					{
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId =  instId ;
						oInstruction.NsdlConn = this.oNsdlCon ;						
						oInstruction.Initialise();
						fillForm(ref oInstruction);

						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"form Load[REFRESH_MODIFY]11 hdnRejReason1: "+hdnRejReason1.Value );
						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"form Load[REFRESH_MODIFY]11 txtRejReason1: "+txtRejReason1.Value);

						LockComponents(MODIFY_MODE);
						this.hdnLastModifiedOn.Value 	= oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");							

						this.lblInstruction.Visible = true;
						this.txtInstId.Visible = true;

						this.cmdReloadValues.Visible = true;  
						this.cmdSaveAcTransferDetails.Value = "Update" ;
						this.cmdSaveNew.Visible = false;						
						this.cmdClear.Visible=false;
						this.cmdBack.Visible=false;
						this.txtInstId.Value = oInstruction.InstId ; 										
						this.cmdNew.Visible=true;
						this.cmdOnlySave.Visible=false;
						this.cmdReloadValues.Text = "Refresh";
						this.lblMessage.Text ="Details Stored Successfully, Instruction Code  is " + instId;
						//this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");
						this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
			
						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"form Load[REFRESH_MODIFY]22 hdnRejReason1: "+hdnRejReason1.Value );
						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"form Load[REFRESH_MODIFY]22 txtRejReason1: "+txtRejReason1.Value);

						this.lblMessage.Text = "";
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
						this.cmdSaveAcTransferDetails.Style["display"] ="none"  ;
						this.cmdSaveNew.Style["display"]  = "none" ;
						oInstruction.InstId =  instId ;
						this.txtInstId.Value = oInstruction.InstId ; 
						oInstruction.NsdlConn = this.oNsdlCon ;						
						oInstruction.Initialise();
						this.fillForm(ref oInstruction);
						LockComponents(VIEW_MODE);
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						this.lblInstruction.Visible = true;
						this.txtInstId.Visible = true;
						this.InstrDtls.Style["display"]= "block";
						this.cmdClear.Visible=false;
						LockComponents(VIEW_MODE);		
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
					case "REFRESH_VIEW" :						
					{
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						this.cmdSaveAcTransferDetails.Style["display"] ="none"  ;
						this.cmdSaveNew.Style["display"]  = "none" ;
						oInstruction.InstId =  instId ;
						this.txtInstId.Value = oInstruction.InstId ; 
						oInstruction.NsdlConn = this.oNsdlCon ;						
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						LockComponents(VIEW_MODE);
						this.cmdBack.Visible=false;
						this.cmdReloadValues.Visible = true;
						this.cmdReloadValues.Text="Refresh";
						this.cmdNew.Visible=true;
						this.lblInstruction.Visible = true;
						this.txtInstId.Visible = true;
						this.cmdOnlySave.Visible=false;
						this.cmdClear.Visible=false;
						this.lblMessage.Text ="Details Stored Successfully, Instruction Code  is " + instId;
						//this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");
						this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
			
						this.lblMessage.Text = "";
						LockComponents(VIEW_MODE);	
	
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
						this.cmdReloadValues.Visible  = false;						
						this.cmdBack.Visible=false;
						txtPledgorDPId.Value = oDPInfo.NSDLDpId ;
						txtPledgorDPName.Value= oDPInfo.NSDL_DP_NAME ;
						txtBusinessDate.Value = oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy");
						txtExecutionDate.Value =oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy");
						this.txtClosureDate.Value= this.txtExecutionDate.Value.Trim();
						this.cmdNew.Visible=false;
						txtSlipSrNo.Value="1";
						this.cmdRelease.Visible =false;
						this.cmdCancel.Visible=false;
						this.cmdReject.Visible=false;
						this.cmdSetRejectionReason.Visible=false;
						this.cmdNext.Visible=false;
/*
						this.cmdRejReason1.Disabled = true ; 
						this.cmdRejReason2.Disabled = true ; 
						this.cmdRejReason3.Disabled = true ; 
						this.cmdRejReason4.Disabled = true ; 

						this.txtRejReason1.Value = "";
						this.txtRejReason2.Value = "";
						this.txtRejReason3.Value = "";
						this.txtRejReason4.Value = "";
				
						this.hdnRejReason1.Value="";
						this.hdnRejReason2.Value="";
						this.hdnRejReason3.Value="";
						this.hdnRejReason4.Value="";

						this.txtRejReason1.Disabled = true;
						this.txtRejReason2.Disabled = true;
						this.txtRejReason3.Disabled = true;
						this.txtRejReason4.Disabled = true;
*/
					

						break;
				}
				# endregion 				
			

//				#region load BP information 
//				NSDLBOMaster oBOMstr = new NSDLBOMaster(); 								
//				oBOMstr.dataConnection = this.oNSDLCon ;
//				BusinessPartner oBp = new BusinessPartner();				
//				oBp = oBOMstr.GetOtherDepositoryDetails();
//				this.txtToDepositoryId.Value  = oBp.BP_ID ;
//				this.txtToDepositoryName.Value = oBp.BP_NAME ;	
//				#endregion 				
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
			this.cmdBack.Click += new System.EventHandler(this.cmdBack_Click);
			this.cmdCancel.ServerClick += new System.EventHandler(this.cmdCancel_ServerClick);
			this.cmdReject.ServerClick += new System.EventHandler(this.cmdReject_ServerClick);
			this.cmdRelease.ServerClick += new System.EventHandler(this.cmdRelease_ServerClick);
			this.cmdPrev.ServerClick += new System.EventHandler(this.cmdNext_ServerClick);
			this.cmdNext.ServerClick += new System.EventHandler(this.cmdNext_ServerClick);
			this.cmdNew.ServerClick += new System.EventHandler(this.cmdNew_ServerClick);
			this.cmdOnlySave.ServerClick += new System.EventHandler(this.cmdOnlySave_ServerClick);
			this.cmdSaveNew.ServerClick += new System.EventHandler(this.cmdSaveNew_ServerClick);
			this.cmdSaveAcTransferDetails.ServerClick += new System.EventHandler(this.cmdSaveAcTransferDetails_ServerClick);
			this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);
			this.PreRender += new System.EventHandler(this.Page_PreRender);

		}
		#endregion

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
				if (this.cmdSaveAcTransferDetails.Value.ToUpper() != "UPDATE" )
				{
					ClearFields(CLEAR_PARTIAL);	
					this.txtInstId.Visible=false;
					this.txtInstId.Value="";
					this.lblInstruction.Visible=false;

				}
			}				
		}
		private void fillForm(ref  cPledgeConfirmationInstruction   oInstruction)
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
			this.txtExecutionDate.Value= oInstruction.ExecutionDate.ToString("dd/MM/yyyy") ;
            if (oInstruction.ClosureDate != System.DateTime.MinValue)
                txtClosureDate.Value = oInstruction.ClosureDate.ToString("dd/MM/yyyy");
            else
                txtClosureDate.Value = "dd/mm/yyyy";
			this.txtAgreementNo.Value = oInstruction.AgreementNumber;			
			this.txtPledgorDPId.Value =  oInstruction.PledgorDpId ;			
			eDPBOS.NSDL.DPInfo oDPInfo;
			oDPInfo = oBOMaster.GetDPDetails();
			this.txtPledgorDPName.Value = oDPInfo.Name ;  

			if(oInstruction.InstructionNumber !=-1 )
				this.txtInstNumber.Value = oInstruction.InstructionNumber.ToString() ;
			else 
				this.txtInstNumber.Value = "";

			hdnLastModifiedOn.Value = oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");
			

			if (oInstruction.PledgeNumber != -1)
				this.txtPledgeInstNo.Value  = oInstruction.PledgeNumber.ToString()  ;
			else
				this.txtPledgeInstNo.Value = "";
			txtInstrStatus.Value= oInstMng.getStatusDescription(Instruction.InstructionCodes.PLEDGE_CONFIRMATION,oInstruction.BoStatus);
			if (oInstruction.RejectionReasonCode1 != "" )
			{
				this.hdnRejReason1.Value =  oInstruction.RejectionReasonCode1.ToString()  ;
				this.txtRejReason1.Value = oBOMaster.GetRejectionDescription(oInstruction.RejectionReasonCode1.ToString().Trim(),"F");
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"FillForm  hdnRejReason1: "+hdnRejReason1.Value );
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"FillForm  txtRejReason1: "+txtRejReason1.Value);
				//Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"hdnRejReason1: "+hdnRejReason1.Value );
				//Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"txtRejReason1: "+txtRejReason1.Value);
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"FillForm  oInstruction.RejectionReasonCode1: "+oInstruction.RejectionReasonCode1.ToString());

				//this.txtRejReason1.Value =  oInstruction.RejectionReasonCode1.ToString()  ;
			}
			else 
			{
				this.hdnRejReason1.Value = "";
				this.txtRejReason1.Value = ""; 
			}

			if (oInstruction.RejectionReasonCode2 != "" )
			{
				this.hdnRejReason2.Value = oInstruction.RejectionReasonCode2.ToString()  ;
				this.txtRejReason2.Value = oBOMaster.GetRejectionDescription(this.hdnRejReason2.Value.Trim(),"F");
				//this.txtRejReason2.Value =  oInstruction.RejectionReasonCode1.ToString()  ;
			}
			else 
			{
				this.hdnRejReason2.Value = "";
				this.txtRejReason2.Value =  "";
			}


			if (oInstruction.RejectionReasonCode3 != "" )
			{
				this.hdnRejReason3.Value =  oInstruction.RejectionReasonCode3.ToString()  ;
				this.txtRejReason3.Value = oBOMaster.GetRejectionDescription(this.hdnRejReason3.Value.Trim(),"F");
				//this.txtRejReason3.Value =  oInstruction.RejectionReasonCode1.ToString()  ;
			}
			else 
			{
				this.hdnRejReason3.Value = "";
				this.txtRejReason3.Value = "";
			}

			if (oInstruction.RejectionReasonCode4 != "" )
			{
				this.hdnRejReason4.Value =  oInstruction.RejectionReasonCode4.ToString()  ;
				this.txtRejReason4.Value = oBOMaster.GetRejectionDescription(this.hdnRejReason4.Value.Trim(),"F");
				//this.txtRejReason4.Value =  oInstruction.RejectionReasonCode4.ToString()  ;
			}
			else
			{
				this.hdnRejReason4.Value = "" ;
				this.txtRejReason4.Value = "" ;
			}

            if (oInstruction.PledgeRepledgeInd != null && oInstruction.PledgeRepledgeInd.ToString().Trim() != "")
                this.lstPledgeRepledgeInd.Value = oInstruction.PledgeRepledgeInd.ToString().Trim();
            else
                this.lstPledgeRepledgeInd.Value = "";

            if (oInstruction.ChannelInd.ToString().Trim() != "" && oInstruction.ChannelInd.ToString().Trim() != "0")
                this.lstChannelInd.Value = oInstruction.ChannelInd.ToString().Trim();

            if (oInstruction.TransactionID == 0)
                this.txtTransactionID.Value = "";
            else
                this.txtTransactionID.Value = oInstruction.TransactionID.ToString().Trim();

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
			if (oInstruction.SlipSrNo!=-1)
				this.txtSlipSrNo.Value = oInstruction.SlipSrNo.ToString()  ;			
			else 
				this.txtSlipSrNo.Value = "" ;			
			
			
			this.txtClientId.Value = oInstruction.ClientId.ToString() ;			
			if(this.txtClientId.Value.Trim()!="")
				this.txtClientName.Value  = oBOMaster.GetClientName(System.Int32.Parse(txtClientId.Value)).ToString();

			this.txtPledgorClientId.Value = oInstruction.PledgorClientId.ToString() ;								
			if(this.txtPledgorClientId.Value.Trim()!="")
				this.txtPledgorClientName.Value = oBOMaster.GetClientName(System.Int32.Parse(this.txtPledgorClientId.Value)).ToString();

			if (oInstruction.TransType  == "P")
			{
				this.optPledge.Checked = true  ;
				this.optHypothication.Style["display"] = "none";
				this.lblHypothication.Style["display"] = "none";
			}
			else if(oInstruction.TransType == "H")
			{
				this.optHypothication.Checked = true ;
				this.optPledge.Style["display"] = "none";
				this.lblPledge.Style["display"] = "none";
			}

			
			if(this.optPledge.Checked==true)
			{
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Fillform : Pledge option is selected.");
			}
			if(this.optHypothication.Checked==true)
			{
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Fillform: Hypothication option is selected.");
			}

			this.optAccept.Checked  = (oInstruction.Accept == "A");
			this.optReject .Checked = (oInstruction.Accept == "R");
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
		private void LockComponents(int iMode)
		{
			
			/*
			if(this.optPledge.Checked==true)
			{
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"LockComponents : Pledge option is selected.");

			}
			if(this.optHypothication.Checked==true)
			{
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"LockComponents: Hypothication option is selected.");
			}*/

			if(this.optReject.Checked == true )
			{
				this.cmdRejReason1.Disabled = false ; 
				this.cmdRejReason2.Disabled = false ; 
				this.cmdRejReason3.Disabled = false ; 
				this.cmdRejReason4.Disabled = false ; 

				this.txtRejReason1.Disabled = false;
				this.txtRejReason2.Disabled = false;
				this.txtRejReason2.Disabled = false;
				this.txtRejReason3.Disabled = false;
				this.txtRejReason4.Disabled = false;
			}
			else
			{
				this.cmdRejReason1.Disabled = true ; 
				this.cmdRejReason2.Disabled = true ; 
				this.cmdRejReason3.Disabled = true ; 
				this.cmdRejReason4.Disabled = true ; 

				this.txtRejReason1.Disabled = true;
				this.txtRejReason2.Disabled = true;
				this.txtRejReason2.Disabled = true;
				this.txtRejReason3.Disabled = true;
				this.txtRejReason4.Disabled = true;

				this.txtRejReason1.Value = "";
				this.txtRejReason2.Value = "";
				this.txtRejReason2.Value = "";
				this.txtRejReason3.Value = "";
				this.txtRejReason4.Value = "";

				this.hdnRejReason1.Value="";
				this.hdnRejReason2.Value="";
				this.hdnRejReason3.Value="";
				this.hdnRejReason4.Value="";


			}
			this.cmdSearchISIN.Disabled = false ; 
			this.cmdSearchClient.Disabled = false ;  
			this.cmdSearchPledgeInstNo.Disabled = false ;  
			this.cmdSearchPledgorClient.Disabled = false ;  
			this.cmdSearchPledgorDP.Disabled = false ;  
			this.cmdSearchSlipNo.Disabled = false ;  
				

			//this.optAccept.Disabled = true ; 
			//this.optHypothication.Disabled = true ; 
			//this.optPledge.Disabled = true ; 
			//this.optReject.Disabled = true ; 

			

			this.txtPledgorDPId.Disabled = true;
			this.txtPledgeInstNo.Disabled = true; 
			this.txtPledgorClientId.Disabled = true; 
			this.txtInstNumber.Disabled = true; 
			this.txtInstId.Disabled = true; 
			this.txtSlipSrNo.Disabled = true; 

			this.txtRemarks.Disabled = true;
			this.txtSlipSeries.Disabled = true;
			this.txtSlipNo.Disabled = true;
			this.txtPledgedQty.Disabled = true;
			this.txtAgreementNo.Disabled = true;
			this.txtClientId.Disabled = true;
			this.txtClientName.Disabled = true;
			this.txtClientId.Disabled = true;
			this.txtClientName.Disabled = true;
			this.txtExecutionDate.Disabled = true;
			this.txtISINNo.Disabled = true;
			this.txtISINShortName.Disabled = true;			
			this.chkBillable.Disabled=true;

            this.lstChannelInd.Disabled = true;
            this.lstPledgeRepledgeInd.Disabled = true;
            this.txtTransactionID.Disabled = true;

            this.txtPledgeInstNo.Disabled =true;

			this.txtPledgedQty.Disabled= true;
			this.txtRemarks.Disabled = true;
			this.txtSlipSrNo.Disabled=true;
			this.chkBillable.Disabled = true;
			this.txtSlipSeries.Disabled = true;
			this.txtSlipNo.Disabled = true;
			this.cmdSearchSlipNo.Disabled = true;
			this.txtSlipSrNo.Disabled=true;
			this.cmdSearchPledgeInstNo.Disabled = true;
			this.txtExecutionDate.Disabled = true;
			this.txtClosureDate.Disabled= true;

			if (iMode!=VIEW_MODE)	 
			{
				//this.txtActualQty.Disabled=false; 
				this.txtPledgedQty.Disabled= false;
				this.txtRemarks.Disabled = false;
				this.txtSlipSrNo.Disabled=true;
				this.chkBillable.Disabled = true;
				this.txtSlipSeries.Disabled = false;
				this.txtSlipNo.Disabled = false;
				this.cmdSearchSlipNo.Disabled = false;
				this.txtSlipSrNo.Disabled=false;
				this.cmdSearchPledgeInstNo.Disabled = false;
				this.txtExecutionDate.Disabled = false;
				this.txtClosureDate.Disabled= false;
            }

        }
		private void ClearFields(bool ClearAll)
		{
			
			this.txtRejReason1.Value = "";  
			this.txtRejReason2 .Value = ""; 
			this.txtRejReason2.Value = ""; 
			this.txtRejReason3.Value = "";  
			this.txtRejReason4.Value = "";  
			this.txtRemarks .Value = ""; 
			
			//this.txtPledgedQty.Value = "";  
	//		this.txtBusinessDate.Value = "dd/mm/yyyy" 
			if (ClearAll)  
			{
				this.txtSlipSeries.Value = "";
				this.txtSlipNo.Value = "";  							

				this.txtAgreementNo.Value = ""; 				
				this.txtClientId.Value = ""; 
				this.txtInstId.Value = "";
				this.txtClientName.Value = "";  
				this.txtClientId.Value = "";  
				this.txtClientName.Value = "";  
				//this.txtExecutionDate.Value = "";  
				this.txtExecutionDate.Value = this.txtBusinessDate.Value.Trim();
				this.txtClosureDate.Value = "dd/mm/yyyy";
				this.txtPledgedQty.Value="";

				this.txtISINNo.Value = "";  
				this.txtISINShortName.Value = "";  
				
				this.txtPledgeInstNo .Value = ""; 	
				this.txtPledgorClientId .Value = ""; 
				this.txtPledgorClientName.Value = "";
                //this.txtPledgorDPId.Value = "";  
                //this.txtPledgorDPName.Value = "";  
                this.lstChannelInd.Value = "";
                this.lstPledgeRepledgeInd.Value = "";
                this.txtTransactionID.Value = "";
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

		private void cmdBack_Click(object sender, System.EventArgs e)
		{			
			if (bSessionExpired) return;		
			Server.Transfer("INST_Search.aspx");		
		}
		private void cmdReloadValues_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			if(cmdReloadValues.Text.ToUpper()=="REFRESH")
				Server.Transfer("INST_PledgeConfirmation.aspx?INST_ID="+ this.txtInstId.Value + "&OP_ID=REFRESH_MODIFY") ;
			else
				Server.Transfer("INST_PledgeConfirmation.aspx?INST_ID="+ this.txtInstId.Value + "&OP_ID=MODIFY") ;
		}
		private bool populate (ref cPledgeConfirmationInstruction   oInstruction)
		{				
			string debug = "";
			InstructionMngr oInsMngr = new InstructionMngr();
			oInsMngr.DataConnectionNSDL = this.oNsdlCon;
			oInsMngr.Initialize(); 
			try 
			{				
				oInstruction.BoStatus = AccountManager.STATE_CAPTURED_AT_BO;																										

				if (this.txtClientId.Value.Trim()!="" )				
					oInstruction.ClientId = System.Int32.Parse(this.txtClientId.Value);
				else
 				   oInstruction.ClientId = -1 ;										
				if (this.txtPledgorClientId.Value.Trim()!="" )
					oInstruction.PledgorClientId  = System.Int32.Parse(this.txtPledgorClientId.Value);				
				else
					oInstruction.PledgorClientId = -1 ;				
					oInstruction.PledgorDpId  = this.txtPledgorDPId.Value;
				
				debug = debug + "1";
				oInstruction.EntryBy = oUserSession.UserId;				
				oInstruction.EntryOn = System.DateTime.Now ;					

				debug = debug + "2";
				oInstruction.LastModifiedBy = oUserSession.UserId;								
				System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );  					 																
				oInstruction.ExecutionDate = System.DateTime.Parse(this.txtExecutionDate.Value.Trim(),format);																								
	
				debug = debug + "3";
				oInstruction.BusinessDate  = System.DateTime.Parse(this.txtBusinessDate.Value.Trim(),format);

				if (this.txtInstNumber.Value.Trim()!= "")
					oInstruction.InstructionNumber   = System.Int64.Parse(this.txtInstNumber.Value) ;                
				else
					oInstruction.InstructionNumber = -1;
				oInstruction.PledgeNumber =  System.Int64.Parse(this.txtPledgeInstNo.Value);				
				
				oInstruction.AgreementNumber = this.txtAgreementNo.Value ;			

				debug = debug + "4";
				oInstruction.InstId  = this.txtInstId.Value.Trim();	
				oInstruction.InstCode = Instruction.InstructionCodes.PLEDGE_CONFIRMATION;
				
				debug = debug + "5";
				if(this.hdnRejReason1.Value.Trim() == "" ) 
					oInstruction.RejectionReasonCode1  = "" ;
				else 
					oInstruction.RejectionReasonCode1  = this.hdnRejReason1.Value;

				debug = debug + "6";
				if(this.hdnRejReason2.Value.Trim() =="" ) 
					oInstruction.RejectionReasonCode2  = "" ;
				else 
					oInstruction.RejectionReasonCode2  = this.hdnRejReason2.Value;

				debug = debug + "7";
				if(this.hdnRejReason3.Value.Trim() =="" ) 
					oInstruction.RejectionReasonCode3  ="" ;
				else 
					oInstruction.RejectionReasonCode3  = this.hdnRejReason3.Value;

				debug = debug + "8";
				if(this.hdnRejReason4.Value.Trim() =="" ) 
					oInstruction.RejectionReasonCode4  = "" ;
				else 
					oInstruction.RejectionReasonCode4  = this.hdnRejReason4.Value;

                if (this.txtTransactionID.Value.Trim() != "" && this.txtTransactionID.Value.Trim() != null)
                    oInstruction.TransactionID = System.Int64.Parse(this.txtTransactionID.Value);
                else
                    oInstruction.TransactionID = 0;

                oInstruction.PledgeRepledgeInd = this.lstPledgeRepledgeInd.Value;

                if (this.lstChannelInd.Value != "" && this.lstChannelInd.Value != null)
                    oInstruction.ChannelInd = System.Int32.Parse(this.lstChannelInd.Value);
                else
                    oInstruction.ChannelInd = 0;
                debug = debug + "9";
				
				/*
				if(this.txtInstId.Visible == false)
				{
					oInstruction.TransType  = this.hdnTransType.Value.Trim();
				}
				else
				{
					oInstruction.TransType  = "P";
				}*/
				//Temporarily hardcoded "P", need to handle this case.

				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"populate: Hiddedn.TransType  is: "+hdnTransType.Value);
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"populate: oInstruction.TransType  is: "+oInstruction.TransType);
				
				if(this.optHypothication.Checked == true)  
				{
					oInstruction.TransType  = "H";
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"populate: oInstruction.TransType  is H ");
				}
				else if (this.optPledge.Checked == true)
				{
					oInstruction.TransType  = "P";				
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"populate: oInstruction.TransType  is P ");
				}
				
				debug = debug + "10";
				if (this.chkBillable.Checked )
					oInstruction.IsBillable = "Y" ;
				else 
					oInstruction.IsBillable = "N" ;
				oInstruction.Isin = this.txtISINNo.Value;	
								
				debug = debug + "11";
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

				debug = debug + "12";
				if (this.txtPledgedQty.Value.Trim()!="" )
					oInstruction.PledgeQtty  = System.Decimal.Parse(this.txtPledgedQty.Value);
				else
					oInstruction.PledgeQtty = 0 ;
                
				debug = debug + "13";
				if(this.optAccept.Checked)
					oInstruction.Accept = "A";
				else if(this.optReject.Checked  )
					oInstruction.Accept = "R";
		        			
				debug = debug + "14";
				debug = debug + this.txtClosureDate.Value.Trim() ;

				if (this.txtClosureDate.Value.Trim() == "dd/mm/yyyy" || this.txtClosureDate.Value.Trim() == "" )
					oInstruction.ClosureDate = System.DateTime.MinValue ;  
				else 
					oInstruction.ClosureDate = System.DateTime.Parse(this.txtClosureDate.Value.Trim(),format);  																


				debug = debug + "15";


				if (this.hdnClientTimeStamp.Value.Trim()=="")
					oInstruction.LastModifiedOn = System.DateTime.MinValue;  
				else 
					oInstruction.LastModifiedOn = System.DateTime.Parse(this.hdnClientTimeStamp.Value,format);  												
				debug = debug + "6";
				return true ;
				
			}
			catch (Exception ex)
			{
				
				this.lblMessage.Text= "[Unable to load data [" +debug+ "]" + ex.Source.ToString() + " " + ex.Message+ " ]" ;				 

				return false ;
			}
		
		}
		private bool SaveEntry() 
		{
			string InstId = "";
			System.Data.DataTable ErrTable = new DataTable();			
			InstructionMngr oInstMngr = new InstructionMngr(); 						
			cPledgeConfirmationInstruction    oInstruction
				= new cPledgeConfirmationInstruction(); 
			// populates the instruction object 				
			if(!populate(ref oInstruction ))
			{
				this.lblMessage.Text = this.lblMessage.Text + "\nerror populating Instruction Object \n";
				return false;			
			}				
			oInstMngr.DataConnectionNSDL = this.oNsdlCon ;			
			if(oInstMngr.addPledgeConfirmInstruction(oInstruction,ref InstId,ref ErrTable))
			{								
				oInstruction.InstId =  InstId ;				
				oInstruction.NsdlConn = this.oNsdlCon  ;								
				if (InstId!="")					
					oInstruction.Initialise();
				//string msg="";
				//msg= "Details Stored Successfully, Instruction id  is " + oInstruction.InstId ;				
				//this.lblMessage.Text ="Details Stored Successfully, Instruction id  is " + oInstruction.InstId ;				
				//this.RegisterClientScriptBlock("","<script>alert('"+response+"')</script>");
				this.lblMessage.Text ="Details Stored Successfully, Instruction id  is " + oInstruction.InstId ;				
				//this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");

				//this.RegisterClientScriptBlock("","<script>alert('"+this.lblMessage.Text+"')</script>");
				this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
			
				this.lblMessage.Text = "";
				
				/***/
				this.txtInstId.Value=InstId;
				this.fillForm(ref oInstruction); 				
				this.divErrors.InnerHtml="";
				this.divErrors.Style["display"] ="none"; 
				this.DivToggleErros.Style["display"] ="none"; 
				/***/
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

		private void cmdOnlySave_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			this.lblMessage.Text = "";
			if(!SaveEntry())
				return;
			
			Server.Transfer("INST_PledgeConfirmation.aspx?INST_ID="+ this.txtInstId.Value + "&OP_ID=REFRESH_MODIFY") ;

			this.cmdNext.Visible=false;
			this.cmdRelease.Visible=false; 
			this.cmdCancel.Visible=false;
			this.cmdReject.Visible=false;
			this.cmdSetRejectionReason.Visible=false;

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
			this.cmdBack.Visible=false;
			this.txtInstId.Value="";
			//txtPledgedQty.Value="";
			 
			//this.txtISINNo.Value="";
			//this.txtAgreementNo.Value="";
			//this.txtPledgedQty.Value="";

			//txtPledgorClientName.Value="";
			//txtISINShortName.Value="";

			//txtPledgorDPId.Value="";
			//txtPledgorClientId.Value="";
			
			this.optAccept.Checked=true;		
			txtInstrStatus.Value="";
			
			txtRejReason1.Value="";
			txtRejReason2.Value="";
			txtRejReason3.Value="";
			txtRejReason4.Value="";
			this.txtRemarks.Value="";

			txtRejReason1.Disabled= true;
			txtRejReason2.Disabled= true;
			txtRejReason3.Disabled= true;
			txtRejReason4.Disabled= true;

			this.cmdRejReason1.Disabled=true;
			this.cmdRejReason2.Disabled=true;
			this.cmdRejReason3.Disabled=true;
			this.cmdRejReason4.Disabled=true;

			hdnRejReason1.Value= "" ;
			hdnRejReason2.Value= "" ;
			hdnRejReason3.Value = "" ;
			hdnRejReason4.Value = ""; 	
		
			//this.optAccept.Checked = false;
			//this.optReject.Checked = false;

			//this.txtClosureDate.Value= this.txtExecutionDate.Value;

			this.InstrDtls.Style["display"]= "none";
			this.lblInstruction.Visible=false;
			this.txtInstId.Visible=false;
			//this.txtExecutionDate.Value = this.txtBusinessDate.Value;

			/*
			if(this.hdnTransType.Value.Trim() == "P")
			{
				this.optPledge.Checked = true;
				this.optHypothication.Style["display"] = "none";

			}
			else
			{
				this.optHypothication.Checked= true;
				this.optPledge.Style["display"] = "none";
			}*/
			InstructionMngr oInst= new InstructionMngr();
			oInst.DataConnectionNSDL=this.oNsdlCon;
			oInst.Initialize();
			int slipsrNo = oInst.getBlankSlipSerialNo(Instruction.InstructionCodes.PLEDGE_CONFIRMATION,txtSlipSeries.Value.ToString(),txtSlipNo.Value.ToString());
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

		private void cmdCancel_ServerClick(object sender, System.EventArgs e)
		{
			this.cmdNext_ServerClick(sender,e);
		}

		private void cmdReject_ServerClick(object sender, System.EventArgs e)
		{
			this.cmdNext_ServerClick(sender,e);
		}

		private void cmdRelease_ServerClick(object sender, System.EventArgs e)
		{
			this.cmdNext_ServerClick(sender,e);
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
					if (Request.QueryString["OP_ID"]!=null)
                    {
                        opId = Request.QueryString["OP_ID"].ToString();
                        hdnClientMode.Value = opId;
                    }
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"OPID",opId);	
					Server.Transfer("INST_PledgeConfirmation.aspx?INST_ID="+ nextInstId + "&OP_ID="+opId) ;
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

	

		
		
	}
}
