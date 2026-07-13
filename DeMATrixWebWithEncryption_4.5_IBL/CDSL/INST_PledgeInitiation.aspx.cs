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
using eDPBOS.CDSL;  
using System.Data.SqlClient;

namespace eDPBOS.CDSL
{
	/// <summary>
	/// Summary description for INST_PledgeInitiation.
	/// </summary>
	public class INST_PledgeInitiation : System.Web.UI.Page
	{
		eDPBOS.ConnectionManager oConnMngr = null;
		eDPBOS.ConnectionManager oCdslConnMngr = null;		
		protected System.Data.DataView oDVMarketTypes = null;
		private eDPBOS.UserSession oUserSession=null;
		public System.Data.SqlClient.SqlConnection oConn = null;
		public System.Data.SqlClient.SqlConnection oCdslCon = null;
	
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
		protected System.Web.UI.HtmlControls.HtmlInputText txtExpiryDate;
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
		protected System.Web.UI.HtmlControls.HtmlButton cmdClear;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdHoldings;
		protected System.Web.UI.HtmlControls.HtmlButton cmdValuation;
		protected System.Web.UI.HtmlControls.HtmlTextArea txtBORejReason;
		protected System.Web.UI.HtmlControls.HtmlInputText txtDPMRejReason1;
		protected System.Web.UI.HtmlControls.HtmlTableRow BORej;
		protected System.Web.UI.HtmlControls.HtmlTableRow DPMRej1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstrNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtLockReleaseDt;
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
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientDpId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeValue;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optFreeBal;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optLockinBal;
		protected System.Web.UI.HtmlControls.HtmlSelect lstLockReason;
		protected System.Web.UI.HtmlControls.HtmlInputText txtDate;
		protected System.Web.UI.HtmlControls.HtmlGenericControl lblTitle;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeeClientDpId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtLockinId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdLockinId;
        //added for pledge

        protected System.Web.UI.HtmlControls.HtmlSelect ddlPledgeidentifier;
        protected System.Web.UI.HtmlControls.HtmlSelect lstSegmentid;
        protected System.Web.UI.HtmlControls.HtmlInputText txtExchange_id;
        protected System.Web.UI.HtmlControls.HtmlInputText TxtUCC_id;
        //protected System.Web.UI.HtmlControls.HtmlInputText txtSegment_ID;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCC_ID;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCM_ID;
        //protected System.Web.UI.HtmlControls.HtmlInputText txtTM_ID_CP_ID;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTM_ID;
        protected System.Web.UI.HtmlControls.HtmlInputText txt_CP_ID;
        //protected System.Web.UI.HtmlControls.HtmlInputText txtEntity_Identifier;
        protected System.Web.UI.HtmlControls.HtmlInputText txtMargin_Pledge_Sequence_Number;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnmode;
        //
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
			oCdslConnMngr = new eDPBOS.ConnectionManager(Application["CDSL_DB_SERVER"].ToString() 
				,Application["CDSL_DATABASE"].ToString() );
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
			oCdslCon = oCdslConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
			
			eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
			oUser.DataConnection = this.oConn;
			oUser.Initilize();
			if(!oUser.UpdateUserSession(ref oUserSession))
				Session["USER_SESSION"] = oUserSession;
			lblMessage.Text = "";
				
			//oConn = oConnMngr.GetDefaultDBConnection();
			//oCdslCon = oCdslConnMngr.GetDefaultDBConnection(); 
			
			if(oConn == null)
			{
				lblMessage.Text = oConnMngr.GetLastError();				
				oConnMngr.ReleaseDBConnection(); 
				return ;
			}
			if(oCdslCon == null)
			{
				lblMessage.Text = oCdslConnMngr.GetLastError();				
				oCdslConnMngr.ReleaseDBConnection(); 
				return ;
			}

			# endregion 			
			// Put user code to initialize the page here			
			CDSLBOMaster  Bomstr  = new CDSLBOMaster();
			Bomstr.ConnCdsl = this.oCdslCon ;		

			eDPBOS.CDSL.DPInfo oDPInfo;
			eDPBOS.UserManager oUserManager = new UserManager();
			oUserManager.dataConnectionCDSL= this.oCdslCon;
			oUserManager.Initialize(); 
			oDPInfo=Bomstr.GetDPDetails();			
			this.txtBusinessDate.Value = oDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
			//this.txtBusinessDate.Disabled=true;

			//this.lblInstruction.Visible = true;
			//this.txtInstId.Visible = true;

			sUserId = oUser.UserID.ToString().Trim();
			
			string remarkRequiredFlag= "";
			remarkRequiredFlag  ="<script> \n" ;
			remarkRequiredFlag += "var remarkRequiredFlag " + "\n" ;
			remarkRequiredFlag += "remarkRequiredFlag  = 'Y' "+ "\n" ;
			remarkRequiredFlag += "</script>" ;			


			if (Bomstr.IsStingInRemarkRequired(Instruction.InstructionCodes.PLEDGE_INITIATION))
				this.RegisterClientScriptBlock ("Flags",remarkRequiredFlag);

			if(!Page.IsPostBack)
			{
				loadLockReason(lstLockReason);
				#region load instruction details
				// operation id 
				string operationId = "" ;
				if (Request.QueryString["OP_ID"]!=null)
					operationId = Request.QueryString["OP_ID"].ToString();  				
                hdnmode.Value = operationId;
				cPledgeInitiaionInstruction oInstruction = new cPledgeInitiaionInstruction();				

				string instId = "";	
				this.cmdRelease.Visible=false;
				//this.cmdNext.Visible=false;
				this.lblInstruction.Visible = false;
				this.txtInstId.Visible = false;

				this.txtExecutionDate.Value = oDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");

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
						oInstruction.ConnCdsl= this.oCdslCon ;						
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						this.hdnLastModifiedOn.Value 	= oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");							

						if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO) || oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.CANCELLED_AT_BO))
							this.BORej.Style["display"]="block";
						if(oInstruction.DpmRejReasonCode!=-1)
							this.DPMRej1.Style["display"]="block";
						this.cmdReloadValues.Visible = true;  
						this.cmdSaveAcTransferDetails.Value = "Update" ;
						this.cmdSaveNew.Visible = false;
						this.cmdClear.Visible=false;
						this.txtInstId.Value = oInstruction.InstId ; 										
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						this.InstrDtls.Style["display"]= "block";
						this.lblInstruction.Visible = true;
						this.txtInstId.Visible = true;
						this.cmdRelease.Visible  
							= oUsMngr.CheckUserAccessForOperation(sUserId, OperationManager.CDSL.RELEASE_INSTRUCTION );
						this.cmdNext.Visible=true;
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
					case "REFRESH_MODIFY" :						
					{
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId  =  instId ;
						oInstruction.ConnCdsl = this.oCdslCon ;						
						oInstruction.Initialise();
						fillForm(ref oInstruction);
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
						this.lblMessage.Text ="Details Stored sucessfully, Instruction Code  is " + instId;
						this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");
						this.lblMessage.Text = "";

						this.lblInstruction.Visible = true;
						this.txtInstId.Visible = true;
						this.cmdNext.Visible=false;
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
						oInstruction.ConnCdsl = this.oCdslCon  ;						
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO) || oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.CANCELLED_AT_BO))
							this.BORej.Style["display"]="block";
						if(oInstruction.DpmRejReasonCode!=-1)
							this.DPMRej1.Style["display"]="block";
						this.lblInstruction.Visible=true;
						this.txtInstId.Visible=true;
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						this.cmdSaveNew.Visible  = false ;
						this.cmdSaveAcTransferDetails.Visible  = false ;
						this.cmdReloadValues.Visible = false ;
						this.InstrDtls.Style["display"]= "block";
						this.cmdClear.Visible=false;
						LockComponents();	
						this.lblInstruction.Visible = true;
						this.txtInstId.Visible = true;
						this.cmdRelease.Visible  
							= oUsMngr.CheckUserAccessForOperation(sUserId, OperationManager.CDSL.RELEASE_INSTRUCTION );

                            /*i(txtInstrStatus.Value.Trim().Equals("Released at BO"))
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
						oInstruction.ConnCdsl = this.oCdslCon ;						
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						this.cmdReloadValues.Text="Refresh";
						this.cmdReloadValues.Visible = false;
						this.cmdNew.Visible=true;
						this.cmdOnlySave.Visible=false;
						this.cmdSaveNew.Visible  = false ;
						this.cmdSaveAcTransferDetails.Visible  = false ;
						this.cmdClear.Visible=false;
						this.lblMessage.Text ="Details Stored sucessfully, Instruction Code  is " + instId;
						this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");
						this.lblMessage.Text = "";
						LockComponents();	
						this.lblInstruction.Visible = true;
						this.txtInstId.Visible = true;
						this.cmdRelease.Visible  
							= oUsMngr.CheckUserAccessForOperation(sUserId, OperationManager.CDSL.RELEASE_INSTRUCTION );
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
						this.lblInstruction.Visible=false;
						this.txtInstId.Visible=false;
						break;
					}
					default :
						txtPledgeeDPId.Value=oDPInfo.CDSLDpId; 
						txtClientDpId.Value=oDPInfo.CDSLDpId; 
						txtPledgeeClientDpId.Value=oDPInfo.CDSLDpId; 
						txtPledgeeDPName.Value=oDPInfo.CDSL_DP_NAME ; 
						this.cmdReloadValues.Visible  = false;		
						this.cmdBack.Visible=false; 
						txtBusinessDate.Value = oDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
						txtExecutionDate.Value =oDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
						this.cmdNew.Visible=false;
						this.cmdRelease.Visible =false;
						this.cmdCancel.Visible=false;
						this.lblInstruction.Visible=false;
						this.txtInstId.Visible=false;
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
			this.txtExpiryDate.Disabled=true;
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
			this.txtPledgeeClientDpId .Disabled = true ;
			this.txtPledgeeClientName.Disabled = true ;  			
			this.optLockinBal.Disabled = true ;			
			this.optFreeBal.Disabled = true ;
			this.chkBillable.Disabled = true ;						
			this.cmdClear.Visible=false;
			this.txtClientDpId.Disabled=true;
			this.txtInstrStatus.Disabled=true;
			this.optFreeBal.Disabled=true;
			this.optLockinBal.Disabled=true;
			this.txtLockinId.Disabled=true;
			this.txtLockReleaseDt.Disabled=true;
			this.lstLockReason.Disabled=true;
			this.txtBORejReason.Disabled=true;
			this.cmdSetRejectionReason.Disabled=true;
			this.cmdCancel.Disabled=true;
			this.cmdReject.Disabled=true;
			this.cmdLockinId.Disabled=true;

            this.ddlPledgeidentifier.Disabled = true;
            this.txtExchange_id.Disabled = true;
            this.TxtUCC_id.Disabled = true;
            this.lstSegmentid.Disabled = true;
            this.txtCC_ID.Disabled = true;
            this.txtCM_ID.Disabled = true;
            this.txtTM_ID.Disabled = true;
            this.txt_CP_ID.Disabled = true;
            this.txtMargin_Pledge_Sequence_Number.Disabled = true;



		}

		private void fillForm(ref  cPledgeInitiaionInstruction  oInstruction)
		{
			
			ISIN oISIN;
			oISIN=new ISIN();
			oISIN.DataConnectionCDSL= this.oCdslCon ;	

			//Added on 31-07
			cISIN objISIN;
			objISIN=new cISIN();
			objISIN.ConnCdsl=this.oCdslCon;	
			//end

			CDSLBOMaster oBOMaster;	
			oBOMaster= new CDSLBOMaster();
			oBOMaster.ConnCdsl = this.oCdslCon ; 	
		
			AccountManager oAcctmngr ;
			oAcctmngr = new AccountManager();
			oAcctmngr.ConnCdsl = this.oCdslCon ; 	

			InstructionMngr oInstMng = new InstructionMngr();
			oInstMng.ConnCdsl = this.oCdslCon;
			oInstMng.Initialize();
	
			this.txtBusinessDate.Value = oInstruction.BusinessDate.ToString("dd/MM/yyyy");
			this.txtExecutionDate.Value= oInstruction.ExecutionDate.ToString("dd/MM/yyyy") ;
			this.txtExpiryDate.Value =  oInstruction.ExpiryDate.ToString("dd/MM/yyyy") ; 
			this.txtAgreementNo.Value = oInstruction.AgreementNumber;			
			this.txtPledgeeDPId.Value =  oInstruction.PledgeeDpId ;
			eDPBOS.CDSL.DPInfo oDPInfo;
			oDPInfo = oBOMaster.GetDPDetails();
			string sDPId = "";
			sDPId =oDPInfo.Id;
			if(sDPId.Trim() == oInstruction.PledgeeDpId.Trim())
			{
				this.txtPledgeeDPName.Value = oDPInfo.Name ;  
			}
			else
			{
				this.txtPledgeeDPName.Value = "";  
			}

			//timestamp 			
			this.hdnClientTimeStamp.Value   
				= oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");													
			this.txtISINNo.Value=  oInstruction.Isin;			

			// Added on 06-11-2006  =====
			if( oInstruction.LockReason != -1 && oInstruction.LockReleasedate != System.DateTime.MinValue)
			{
				this.optLockinBal.Checked = true;
				this.cmdLockinId.Disabled=false;
				this.txtLockinId.Disabled=false;
				this.lstLockReason.Disabled = false;
				//this.txtLockReleaseDt.Disabled = false;
				this.txtDate.Disabled= false;
			}
			else
			{
				this.cmdLockinId.Disabled=true;
				this.txtLockinId.Disabled=true;
				this.optFreeBal.Checked = true;
				this.lstLockReason.Disabled = true;
				//this.txtLockReleaseDt.Disabled = true;
				this.txtDate.Disabled = true;
				
			}
			if(oInstruction.LockReleasedate == System.DateTime.MinValue)
			{
				//this.txtLockReleaseDt.Value = "dd/mm/yyyy";
				this.txtDate.Value = "dd/mm/yyyy";
				
			}
			else
			{
				this.txtLockReleaseDt.Value = oInstruction.LockReleasedate.ToString("dd/MM/yyyy");
				this.txtDate.Value = oInstruction.LockReleasedate.ToString("dd/MM/yyyy");
				
			}
			if(oInstruction.LockReason == -1)
			{
				this.lstLockReason.Value = "0";
			}
			else
			{
				this.lstLockReason.Value = oInstruction.LockReason.ToString();
			}
			//end 06-11
			//oISIN.Initialize(txtISINNo.Value.ToString());
			//this.txtISINShortName.Value  =oISIN.CompanyName + oISIN.ISINShortName ; 
			objISIN.Initialize(txtISINNo.Value.ToString());
			txtISINShortName.Value=objISIN.ISINShortName;
			this.txtLockinId.Value=oInstruction.LockinId.ToString().Trim();
			this.txtPledgedQty.Value= oInstruction.PledgeQtty.ToString() ;
			this.txtPledgeValue.Value= oInstruction.PledgeValuation.ToString() ;
			this.txtRemarks.Value = oInstruction.Remarks;				
			this.txtSlipSeries.Value = oInstruction.SlipSeries;	
			this.txtSlipNo.Value = oInstruction.SlipNo;	
			if(oInstruction.SlipSrNo!=-1)
				this.txtSlipSrNo.Value = oInstruction.SlipSrNo.ToString()  ;			
			if (oInstruction.InstrNo!=-1)
				txtInstrNo.Value = ""+oInstruction.InstrNo;
			txtInstrStatus.Value= oInstMng.getStatusDescription(Instruction.InstructionCodes.PLEDGE_INITIATION,oInstruction.BoStatus);
			
			this.txtClientDpId.Value = oInstruction.ClientId.ToString().Substring(0,8) ;			
			this.txtClientId.Value = oInstruction.ClientId.ToString().Substring(8,8) ;			
			if(this.txtClientId.Value.Trim()!="")
				this.txtClientName.Value  = oBOMaster.GetClientName(System.Int64.Parse(oInstruction.ClientId.ToString())).ToString();
			 
			hdnLastModifiedOn.Value = oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");
			
            //pledge 

            if (oInstruction.Pledgeidentifier != "")
            {
                if (oInstruction.Pledgeidentifier == "MP")
                {
                    this.ddlPledgeidentifier.Value = "MP";
                }
                else if (oInstruction.Pledgeidentifier == "MR")
                {
                    this.ddlPledgeidentifier.Value = "MR";

                }
                else
                {
                    this.ddlPledgeidentifier.Value = "";
                }
                if (oInstruction.Exchangeid == 0)
                    txtExchange_id.Value = "";
                else
                txtExchange_id.Value = oInstruction.Exchangeid.ToString();
                TxtUCC_id.Value = oInstruction.UCC_id;
                lstSegmentid.Value = oInstruction.Segment_ID;
                if (oInstruction.CC_ID == 0)
                    txtCC_ID.Value = "";
                else
                txtCC_ID.Value = oInstruction.CC_ID.ToString();
                txtCM_ID.Value = oInstruction.CM_ID;
                txtTM_ID.Value = oInstruction.TM_ID;
                txt_CP_ID.Value = oInstruction.CP_ID;
                if (oInstruction.Margin_Pledge_Sequence_Number == 0)
                    txtMargin_Pledge_Sequence_Number.Value = "";
                else
                txtMargin_Pledge_Sequence_Number.Value = oInstruction.Margin_Pledge_Sequence_Number.ToString();


            }

            //

			this.txtPledgeeClientDpId.Value = oInstruction.PledgeeClientId.ToString().Trim().Substring(0,8);
			this.txtPledgeeClientId.Value = oInstruction.PledgeeClientId.ToString().Trim().Substring(8,8);						
			if(this.txtPledgeeClientId.Value.Trim()!="")
				this.txtPledgeeClientName.Value = oBOMaster.GetClientName(System.Int64.Parse(this.txtPledgeeClientDpId.Value.ToString() + this.txtPledgeeClientId.Value.ToString())).ToString();

			if (oInstruction.BalanceType.ToString()  == "F")
				this.optFreeBal.Checked = true  ;
			else if(oInstruction.BalanceType.ToString()  == "L")
				this.optLockinBal.Checked = true ;
			
			if(this.cmdSaveAcTransferDetails.Value=="Update")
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

			//Get description for BO Rejection codes
			if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO) ||oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.CANCELLED_AT_BO) )
			{
				if(oInstruction.RejReasonCode!="-1")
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
			if(oInstruction.DpmRejReasonCode!=-1)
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
					this.txtPledgeValue.Value = "";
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
			//this.txtPledgeeClientId.Value = ""; 
			//this.txtPledgeeClientName.Value =""; 
			this.txtISINNo.Value="";
			this.txtISINShortName.Value ="";								
			this.txtRemarks.Value ="";				
			
			if (ClearAll)  
			{				
				this.txtInstId.Value = ""; 				
				this.txtSlipSeries.Value="";
				this.txtSlipNo.Value="";
				this.txtSlipSrNo.Value = "" ;
				this.txtClientId.Value ="";
				this.txtClientName.Value="";				
				this.txtInstId.Value = "";
				
				this.lblInstruction.Visible=false;
				this.txtInstId.Visible=false;

				this.txtPledgeValue.Value= "";
				this.txtPledgeeClientId.Value ="";
				this.txtPledgeeClientDpId.Value ="";
				this.txtPledgeeClientName.Value="";
				this.txtClientId .Value = "";
				this.txtClientName .Value = "";
				this.txtExpiryDate.Value = "dd/mm/yyyy";
				this.txtISINNo.Value = ""; 
				this.txtISINShortName.Value = "";
				this.txtPledgedQty.Value = ""; 
				//this.txtPledgeeDPId.Value = ""; 
				//this.txtPledgeeDPName.Value = ""; 
				this.txtRemarks.Value = ""; 
				this.txtAgreementNo.Value="";

			}
			else
			{
				InstructionMngr oInst= new InstructionMngr();
				oInst.ConnCdsl =this.oCdslCon;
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
				txtPledgeeClientId.Value = "";
				txtPledgeeClientName.Value="";
				//txtPledgeeClientDpId.Value = "";
				//txtPledgeeDPName.Value = "";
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
				this.lblMessage.Text = this.lblMessage.Text + " Error Populating Instruction Object";
				this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
				this.lblMessage.Text = "";
				return false;			
			}				

			if(this.cmdSaveAcTransferDetails.Value=="Update")
				oInstruction.InstId  = this.txtInstId.Value;
			else
				oInstruction.InstId ="";	

			oInstMngr.ConnCdsl = this.oCdslCon ;			
			if(oInstMngr.addPledgeInitiationInstruction(oInstruction,ref InstId,ref ErrTable))
			{								
				oInstruction.InstId =  InstId ;				
				oInstruction.ConnCdsl = this.oCdslCon  ;								
				if (InstId!="")					
					oInstruction.Initialise();				
				this.lblMessage.Text ="Details Stored sucessfully, Instruction id  is " + oInstruction.InstId ;				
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
				if(optLockinBal.Checked==true)
				{
					lstLockReason.Disabled=false;
					txtLockReleaseDt.Disabled=false;
				}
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
			System.IFormatProvider format =	new System.Globalization.CultureInfo("en-GB", true);
			string debug = "";
			InstructionMngr oInsMngr = new InstructionMngr();
			oInsMngr.ConnCdsl = this.oCdslCon;
			oInsMngr.Initialize(); 
			try 
			{				
				oInstruction.BoStatus = AccountManager.STATE_CAPTURED_AT_BO;																										

				if (this.txtClientId.Value.Trim()!="" )
				{
					string sClid = this.txtClientDpId.Value.ToString().Trim() +""+ this.txtClientId.Value.ToString().Trim();
					oInstruction.ClientId = System.Int64.Parse(sClid);
				}
				
				// added on 06-11
				if(this.optLockinBal.Checked == true)
				{
					oInstruction.LockReason=System.Int32.Parse(this.lstLockReason.Value.ToString());
					//oInstruction.LockReleasedate = System.DateTime.Parse(this.txtLockReleaseDt.Value.Trim(),format);
					oInstruction.LockReleasedate = System.DateTime.Parse(this.txtDate.Value.Trim(),format);
					
				}
				else
				{
					oInstruction.LockReason= -1;
					oInstruction.LockReleasedate = System.DateTime.MinValue;
					
				}
				// end 06-11==============/
				
				if (this.txtPledgeeClientId.Value.Trim()!="" )
				{
					oInstruction.PledgeeClientId = System.Int64.Parse(this.txtPledgeeClientDpId.Value.ToString() + this.txtPledgeeClientId.Value.ToString().Trim());
				}											
				oInstruction.PledgeeDpId = this.txtPledgeeDPId.Value ;
				oInstruction.AgreementNumber = this.txtAgreementNo.Value  ;				
				oInstruction.Isin = this.txtISINNo.Value ;				
				oInstruction.LockinId = this.txtLockinId.Value.ToString();
				oInstruction.EntryBy = oUserSession.UserId;				
				oInstruction.EntryOn = System.DateTime.Now ;					
				oInstruction.LastModifiedBy = oUserSession.UserId;								
				//System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );  					 																
				oInstruction.ExecutionDate = System.DateTime.Parse(this.txtExecutionDate.Value.Trim(),format);																								
				oInstruction.BusinessDate  = System.DateTime.Parse(this.txtBusinessDate.Value.ToString(),format);															
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Populate : Business date"+ oInstruction.BusinessDate );
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Populate : Business date"+ oInstruction.ExecutionDate);

				oInstruction.InstId  = this.txtInstId.Value.Trim();				
				oInstruction.InstCode = Instruction.InstructionCodes.INTER_DEPOSITORY;																
				
				if(this.optLockinBal.Checked)  
					oInstruction.BalanceType  = "L";
				else if (this.optFreeBal.Checked )
					oInstruction.BalanceType = "F";				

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

				if(this.txtPledgeValue.Value != "")
				{
					oInstruction.PledgeValuation = System.Decimal.Parse(this.txtPledgeValue.Value) ;
				}
				else 
				{
					oInstruction.PledgeValuation = 0;
				}				

				oInstruction.Remarks = this.txtRemarks.Value ;	
				oInstruction.SlipSeries = this.txtSlipSeries.Value ;
				oInstruction.SlipNo = this.txtSlipNo.Value ;
				if (this.txtSlipSrNo.Value.Trim() != "")
				{
					oInstruction.SlipSrNo = System.Int32.Parse(this.txtSlipSrNo.Value);				
				}		

				if (this.txtPledgedQty.Value.Trim()!="" )
					oInstruction.PledgeQtty  = System.Decimal.Parse(this.txtPledgedQty.Value);
				else
					oInstruction.PledgeQtty = 0 ;

				if (this.txtPledgeValue.Value.Trim()!="" )
					oInstruction.PledgeValuation  = System.Decimal.Parse(this.txtPledgeValue.Value);
				else
					oInstruction.PledgeValuation = 0 ;

		        
				if (this.txtPledgeeClientId.Value.Trim()!="")
				{
					oInstruction.PledgeeClientId = System.Int64.Parse(this.txtPledgeeClientDpId.Value.ToString() + this.txtPledgeeClientId.Value.ToString().Trim());
				}									   			

				debug = debug + "4";
				if (this.txtExpiryDate.Value.Trim() == "dd/mm/yyyy")
					oInstruction.ExpiryDate= System.DateTime.MinValue ;  
				else 
					oInstruction.ExpiryDate = System.DateTime.Parse(this.txtExpiryDate.Value,format);  																
				


				if (this.hdnClientTimeStamp.Value.Trim()=="")
					oInstruction.LastModifiedOn = System.DateTime.MinValue;  
				else 
					oInstruction.LastModifiedOn = System.DateTime.Parse(this.hdnClientTimeStamp.Value,format);  												
				debug = debug + "6";

                //added by kiran 
                oInstruction.Pledgeidentifier = ddlPledgeidentifier.Value;
                if (this.txtExchange_id.Value.Trim() != "")
                oInstruction.Exchangeid = Convert.ToInt32(txtExchange_id.Value);
                else
                    oInstruction.Exchangeid = 0;
                oInstruction.UCC_id = TxtUCC_id.Value;
                oInstruction.Segment_ID = lstSegmentid.Value;
                if (this.txtCC_ID.Value.Trim() != "")
                oInstruction.CC_ID = int.Parse(txtCC_ID.Value);
                else
                    oInstruction.CC_ID = 0;
                oInstruction.CM_ID = txtCM_ID.Value;
                oInstruction.TM_ID = txtTM_ID.Value;
                oInstruction.CP_ID = txt_CP_ID.Value;
                //oInstruction.Entity_Identifier = txtEntity_Identifier.Value;
                if (this.txtMargin_Pledge_Sequence_Number.Value.Trim() != "")
                oInstruction.Margin_Pledge_Sequence_Number =   Convert.ToInt64(txtMargin_Pledge_Sequence_Number.Value.ToString());
                else
                    oInstruction.Margin_Pledge_Sequence_Number = 0;
                //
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
			this.lblInstruction.Visible = false;
			this.txtInstId.Visible = false;

			InstructionMngr oInst= new InstructionMngr();
			oInst.ConnCdsl=this.oCdslCon;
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
			oInstMangr = new eDPBOS.CDSL.InstructionMngr();
			oInstMangr.ConnCdsl= oCdslCon;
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
						opId = Request.QueryString["OP_ID"].ToString();
                    hdnmode.Value = opId;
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
		private void loadLockReason(System.Web.UI.HtmlControls.HtmlSelect lstLockReason)
		{
			string querry = "select 'None' DESCRIPTION ,'0' LOCKIN_CODE " ;
			querry += " union ";
			querry += " select DESCRIPTION, LOCKIN_CODE from LOCKIN_REASON_MASTER ";
			querry += " order by LOCKIN_CODE ";			
			
			SqlCommand cmd=new SqlCommand (querry,oCdslCon);
			SqlDataAdapter da=new SqlDataAdapter (cmd);
			DataSet ds=new DataSet ();
			da.Fill (ds);	
			DataTable dt=ds.Tables [0];	
			lstLockReason.DataTextField ="DESCRIPTION";
			lstLockReason.DataValueField ="LOCKIN_CODE";
			lstLockReason.DataSource =dt;
			lstLockReason.DataBind ();
			
		}
				
	}
}
