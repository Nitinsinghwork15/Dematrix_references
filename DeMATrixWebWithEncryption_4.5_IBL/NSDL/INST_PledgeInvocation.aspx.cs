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
	/// Summary description for INST_PledgeInvocation.
	/// </summary>
	public class INST_PledgeInvocation : System.Web.UI.Page
	{
		const int VIEW_MODE =1;
		const int MODIFY_MODE =2 ;
		private const int SAVE_NEW = 1; 
		private const int SAVE_COPY = 2;
		eDPBOS.ConnectionManager oConnMngr = null;
		eDPBOS.NSDL.InstructionMngr oInstructionMngr = null;
		eDPBOS.ConnectionManager oNsdlConnMngr = null;		
		private eDPBOS.UserSession oUserSession=null;
		public System.Data.SqlClient.SqlConnection oConn = null;
		public System.Data.SqlClient.SqlConnection oNsdlConn = null;
		
		private bool bSessionExpired = false ;
		
		protected System.Web.UI.WebControls.Label lblMessage;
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
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveNew;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeInstNo;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchPledgeInstNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtActualQty;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgorDPId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgorClientId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchPledgorClient;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchPledgorDP;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgorDPName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgorClientName;
		protected System.Web.UI.HtmlControls.HtmlGenericControl DivToggleErros;
		protected System.Web.UI.HtmlControls.HtmlGenericControl s1;
		protected System.Web.UI.HtmlControls.HtmlGenericControl divErrors;
		protected System.Web.UI.HtmlControls.HtmlForm PledgeInvocation;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveCopy;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstrId;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optPledge;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optHypothication;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSrNo;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientTimeStamp;
		protected System.Web.UI.WebControls.Label lblInstID;
		protected System.Web.UI.WebControls.Button cmdReloadValues;
		protected System.Web.UI.WebControls.Button cmdBack;
		protected System.Web.UI.HtmlControls.HtmlButton cmdClear;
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
		protected System.Web.UI.HtmlControls.HtmlInputText txtClosureDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPendingQty;
		protected System.Web.UI.WebControls.Label lblPledge;
		protected System.Web.UI.WebControls.Label lblHypothication;
		protected System.Web.UI.HtmlControls.HtmlGenericControl lblTitle;
		string sUserId;
        protected System.Web.UI.HtmlControls.HtmlInputText txtConsideration;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optSTPClient;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optSTPDP;
		protected System.Web.UI.HtmlControls.HtmlButton cmdStampDuty;
		protected System.Web.UI.HtmlControls.HtmlInputText txtOriginalOrderRefNo;
        protected System.Web.UI.HtmlControls.HtmlSelect lstPledgeRepledgeInd;
        protected System.Web.UI.HtmlControls.HtmlSelect lstChannelInd;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientMode;

        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnStampDutyRate;
        private void Page_Unload(object sender, System.EventArgs e)
		{
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); }
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End  Page_Unload of" + this.Page.ToString()); }
		}

		private void Page_Load(object sender, System.EventArgs e)
		{
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); }
			
			oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
				,Application["SYS_DATABASE"].ToString() );
			oNsdlConnMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString() 
				,Application["NSDL_DATABASE"].ToString() );
			oUserSession = (eDPBOS.UserSession)Session["USER_SESSION"];				
			oConnMngr.ClearError(); 
			if(oUserSession == null) 
			{
				this.lblMessage.Text  = " Session expired.<br>";
				this.lblMessage.Text += "<a href=\"../core/login.aspx?ERR=SESSION TIMEOUT&UID=\">Login again</a>";				
				//oNsdlConn = oConnMngr.GetDefaultDBConnection(); 
				oInstructionMngr = new eDPBOS.NSDL.InstructionMngr();   
				oInstructionMngr.DataConnectionNSDL= oNsdlConn;
				oInstructionMngr.Initialize();
				oConn = oConnMngr.GetDefaultDBConnection();
				oNsdlConn = oNsdlConnMngr.GetDefaultDBConnection(); 		
				sUserId = "";
				return;
			}
			else
			{
				oConn = oConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
				oNsdlConn = oNsdlConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
			
				eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
				oUser.DataConnection = this.oConn;
				oUser.Initilize();
				if(!oUser.UpdateUserSession(ref oUserSession))
					Session["USER_SESSION"] = oUserSession;
				lblMessage.Text = "";

				sUserId = oUser.UserID.ToString().Trim();
				
			}			
			if(oConn == null)
			{
				lblMessage.Text = oConnMngr.GetLastError();				
				oConnMngr.ReleaseDBConnection(); 
				return ;
			}
			if(oNsdlConn == null)
			{
				lblMessage.Text = oNsdlConnMngr.GetLastError();				
				oNsdlConnMngr.ReleaseDBConnection(); 
				return;
			}
			
			eDPBOS.DPInfo oDPInfo;
			eDPBOS.UserManager oUserManager = new UserManager();
			oUserManager.dataConnectionNSDL = this.oNsdlConn;
			oUserManager.Initialize(); 
			oDPInfo=oUserManager.GetDPDetails();	
		
			
			
			if(!Page.IsPostBack)
			{			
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
				cPledgeInvocation  oInstruction = new cPledgeInvocation();
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Operation " + operationId);

				this.cmdRelease.Visible=false;
				//this.cmdNext.Visible=false;
				this.lblInstID.Visible = false;
				this.txtInstrId.Visible = false;

				UserManager oUsMngr = new UserManager();
				oUsMngr.dataConnection = this.oConn;
				oUsMngr.Initialize(); 
				switch(operationId)
				{
					case "MODIFY" :
					{
						string instId  = "";
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId =  instId ;
						oInstruction.NsdlConn = this.oNsdlConn;
						oInstruction.Initialise(); 
						fillForm(ref oInstruction );
						this.hdnLastModifiedOn.Value 	= oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");							

						if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
							this.BORej.Style["display"]="block";
						if(oInstruction.DpmRejReasonCode!= "")
							this.DPMRej1.Style["display"]="block";
						LockControls(MODIFY_MODE);
						this.cmdReloadValues.Visible=true;
						this.cmdReloadValues.Enabled=true;
						this.cmdClear.Visible=false;
						this.cmdSaveCopy.Value= "Update";
						this.cmdSaveNew.Visible = false;
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						this.InstrDtls.Style["display"]= "block";
						this.lblInstID.Visible = true;
						this.txtInstrId.Visible = true;
						this.cmdRelease.Visible  
							= oUsMngr.CheckUserAccessForOperation(sUserId, OperationManager.NSDL.RELEASE_INSTRUCTION );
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
						string instId  = "";
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId =  instId ;
						oInstruction.NsdlConn = this.oNsdlConn;
						oInstruction.Initialise(); 
						fillForm(ref oInstruction );
						this.hdnLastModifiedOn.Value = oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");							
						
						//LockControls(MODIFY_MODE);
						this.cmdClear.Visible=false;
						this.cmdReloadValues.Visible=true;
						this.cmdReloadValues.Text = "Refresh";
						this.cmdReloadValues.Enabled=true;
						this.cmdClear.Visible=false;
						this.cmdSaveCopy.Value= "Update";
						this.cmdSaveNew.Visible = false;
						this.cmdOnlySave.Visible = false;
						this.cmdBack.Visible=false;
						this.cmdNew.Visible=true;
						this.lblMessage.Text ="Details Stored Successfully, Instruction Code  is " + instId;

						this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");
						this.lblMessage.Text = "";

						this.lblInstID.Visible = true;
						this.txtInstrId.Visible = true;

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
					case "ADD" :
					{
						oInstruction.InstId =  "" ;
						this.hdnClientTimeStamp.Value  = "";							
						this.hdnLastModifiedOn.Value  = "";	
						this.txtInstrId.Value = "" ; 
						break;
					}
					case "VIEW" :
					{
						string instId  = "";
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  							
						oInstruction.InstId =  instId ;
						//lblMessage.Text = oInstruction.InstId;
						lblMessage.Text = "";

						oInstruction.NsdlConn = this.oNsdlConn;
						Trace.Warn ("View");
						if (!oInstruction.Initialise())
							Trace.Warn (oInstruction.GetLastError());

						fillForm(ref oInstruction);
						if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
							this.BORej.Style["display"]="block";
						if(oInstruction.DpmRejReasonCode!= "")
							this.DPMRej1.Style["display"]="block";
						LockControls(VIEW_MODE);
						this.cmdClear.Visible = false ;
						this.cmdReloadValues.Visible = false ;
						this.cmdSaveNew.Visible=false;
						this.cmdSaveCopy.Visible=false;
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						this.InstrDtls.Style["display"]= "block";
						this.lblInstID.Visible = true;
						this.txtInstrId.Visible = true;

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
						string instId  = "";
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  							
						oInstruction.InstId =  instId ;
						//lblMessage.Text = oInstruction.InstId;
						lblMessage.Text ="";
						oInstruction.NsdlConn = this.oNsdlConn;
						Trace.Warn ("View");
						if (!oInstruction.Initialise())
							Trace.Warn (oInstruction.GetLastError());

						fillForm(ref oInstruction);
						LockControls(VIEW_MODE);
						this.cmdClear.Visible = false ;
						this.cmdReloadValues.Visible = true;
						this.cmdReloadValues.Text="Refresh";
						this.cmdSaveNew.Visible=false;
						this.cmdSaveCopy.Visible=false;
						this.cmdNew.Visible=true;
						this.cmdBack.Visible=false;
						this.cmdOnlySave.Visible=false;
						this.lblMessage.Text ="Details Stored Successfully, Instruction Code  is " + instId;
						this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");
						this.lblMessage.Text = "";

						this.lblInstID.Visible = true;
						this.txtInstrId.Visible = true;
	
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
					default :
						txtPledgorDPId.Value = oDPInfo.NSDLDpId ;
						txtPledgorDPName.Value= oDPInfo.NSDL_DP_NAME ;
						this.cmdReloadValues.Visible  = false;
						this.cmdBack.Visible=false; 
						this.cmdNew.Visible=false;
						//txtInstrId.Visible=false;
						//lblInstID.Visible=false;
						txtBusinessDate.Value = oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy");
						txtExecutionDate.Value =oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy");
						this.cmdRelease.Visible =false;
						this.cmdCancel.Visible=false;
						this.cmdReject.Visible=false;
						this.cmdSetRejectionReason.Visible=false;
						this.cmdNext.Visible=false;

                        eDPBOS.NSDL.NSDLBOMaster oBOmst = new NSDLBOMaster();
                        oBOmst.dataConnection = this.oNsdlConn;
                        string StmpDutyIndicator = oBOmst.GetValueForKey("Stamp_Duty_Payment_Indicator");
                        eDPBOS.BOMaster CoreBoMst = new eDPBOS.BOMaster();
                        CoreBoMst.DataConnection = this.oConn;
                        hdnStampDutyRate.Value = CoreBoMst.getKeyValue("Stamp_Duty_Rate").ToString();
                        if (StmpDutyIndicator == "0")
                            optSTPDP.Checked = true;
                        else
                            optSTPClient.Checked = true;
                        break;
				}
				
			}
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Load of" + this.Page.ToString()); } catch {Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End Page_Load of" + this.Page.ToString());  }
		}

		private void LockControls(int iMode)
		{
			this.txtSlipSeries.Disabled = true;
			this.txtSlipNo.Disabled = true;
			this.cmdSearchSlipNo.Disabled = true;
			this.txtSlipSrNo.Disabled=true;

			this.txtPledgeInstNo.Disabled=true;
			this.cmdSearchPledgeInstNo.Disabled=true;
			this.txtBusinessDate.Disabled = true;			
			this.txtClientId.Disabled = true;
			this.cmdSearchClient.Disabled = true;

			this.txtPledgorDPId.Disabled=true;
			this.txtPledgorDPName.Disabled=true;
			this.cmdSearchPledgorDP.Disabled=true;
			
			this.txtPledgorClientId.Disabled=true;
			this.cmdSearchPledgorClient.Disabled=true; 

			this.txtISINNo.Disabled = true;
			this.cmdSearchISIN.Disabled = true;
			this.txtISINShortName.Disabled = true;
			this.txtPledgedQty.Disabled=true;
			this.txtActualQty.Disabled=true;
			this.txtAgreementNo.Disabled=true;
			this.optHypothication.Disabled=true;
			this.optPledge.Disabled=true;
			this.txtRemarks.Disabled = true;
			this.chkBillable.Disabled = true;
			this.chkFAX.Disabled = true;		
			this.txtExecutionDate.Disabled = false;
			this.txtClosureDate.Disabled=true;

			this.cmdSearchPledgeInstNo.Disabled = true;
			this.txtExecutionDate.Disabled = true;
			this.txtClosureDate.Disabled= true;
            this.txtConsideration.Disabled = true;
            this.txtOriginalOrderRefNo.Disabled = true;
            this.lstPledgeRepledgeInd.Disabled = true;
            this.lstChannelInd.Disabled = true;

			if (iMode!=VIEW_MODE)	 
			{
				this.txtActualQty.Disabled=false; 	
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
				this.txtClosureDate.Disabled= false;
            }

        }
		
		private bool SaveEntry(ref string InstId, cPledgeInvocation oPledgeInvocation)
		{	
			
			try
			{
				System.Data.DataTable ErrTable = new DataTable();
				
				oInstructionMngr = new eDPBOS.NSDL.InstructionMngr();   
				oInstructionMngr.DataConnectionNSDL= oNsdlConn;
				oInstructionMngr.Initialize();

				if(oInstructionMngr.addPledgeInvocationInstruction(oPledgeInvocation ,ref InstId,ref ErrTable))
				{
					
					//this.RegisterClientScriptBlock("","<script>alert('"+this.lblMessage.Text+"')</script>");
					oPledgeInvocation.NsdlConn = this.oNsdlConn;
					oPledgeInvocation.Initialise();

					this.txtInstrId.Value=InstId;
					this.lblMessage.Text ="Details Stored Successfully, Instruction Code  is " + InstId;
					this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");
					this.lblMessage.Text = "";
					
					fillForm(ref oPledgeInvocation);
					this.txtInstrId.Value = InstId;
					this.divErrors.InnerHtml="";
					this.divErrors.Style["display"] ="none"; 
					this.DivToggleErros.Style["display"] ="none"; 
					return true;
				}
				else
				{		
					this.lblMessage.Text  = oInstructionMngr.GetLastError();
					this.cmdReloadValues.Enabled = true;
					this.fillForm(ref oPledgeInvocation); 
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
							//this.divErrors.InnerHtml="";
							this.divErrors.InnerHtml = strErrors ;
							this.divErrors.Style["display"] ="none"; 
							this.DivToggleErros.Style["display"] ="none"; 
						}
						
					}
					Trace.Warn (oInstructionMngr.GetLastError());
					
					return false;
				}
			}
			catch(Exception ex)
			{
				this.lblMessage.Text = ex.Message; 
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"UNEXPECTED",ex.Message);
				return false;
			}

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
			this.cmdCancel.ServerClick += new System.EventHandler(this.cmdCancel_ServerClick);
			this.cmdReject.ServerClick += new System.EventHandler(this.cmdReject_ServerClick);
			this.cmdRelease.ServerClick += new System.EventHandler(this.cmdRelease_ServerClick);
			this.cmdPrev.ServerClick += new System.EventHandler(this.cmdNext_ServerClick);
			this.cmdNext.ServerClick += new System.EventHandler(this.cmdNext_ServerClick);
			this.cmdNew.ServerClick += new System.EventHandler(this.cmdNew_ServerClick);
			this.cmdOnlySave.ServerClick += new System.EventHandler(this.cmdOnlySave_ServerClick);
			this.cmdSaveNew.ServerClick += new System.EventHandler(this.cmdSaveNew_ServerClick);
			this.cmdSaveCopy.ServerClick += new System.EventHandler(this.cmdSaveCopy_ServerClick);
			this.cmdClear.ServerClick += new System.EventHandler(this.cmdClear_ServerClick);
			this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);

		}
		#endregion

		private void cmdSaveNew_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			string InstId="";
			 
			cPledgeInvocation  oPledgeInv = new cPledgeInvocation();			
			if(!InitPledgeInvObj(ref oPledgeInv))			
			{
				this.lblMessage.Text ="\n Error In Initialization" + oPledgeInv.GetLastError();			
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),oPledgeInv.GetLastError());
			}
			if(this.cmdSaveCopy.Value=="Update")
			{
				oPledgeInv.InstId = this.txtInstrId.Value;
				this.lblInstID.Visible=true;
				this.txtInstrId.Visible=true;
			}
			else
			{
				oPledgeInv.InstId  ="";	
				this.lblInstID.Visible=false;
				this.txtInstrId.Visible=false;
			}
			if(SaveEntry(ref InstId, oPledgeInv))
			{
				ClearControls(SAVE_NEW);	
			}
			else 			
			{
				Trace.Warn ("Failed to save");
				fillForm(ref oPledgeInv);
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),oPledgeInv.GetLastError());
			}
			this.lblInstID.Visible=false;
			this.txtInstrId.Visible=false;

		}
		private bool InitPledgeInvObj(ref cPledgeInvocation  oPledgeInv)
		{
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Inside Init");
			try
			{
				System.IFormatProvider format =	new System.Globalization.CultureInfo("en-GB", true);
				//oPledgeInv = new eDPBOS.NSDL.cDeliveryOut();
				oPledgeInv.InstCode = Instruction.InstructionCodes.PLEDGE_INVOCATION ;
				oPledgeInv.InstId  = this.txtInstrId.Value.Trim(); 
				oPledgeInv.SlipSeries = txtSlipSeries.Value.ToString().Trim();
				oPledgeInv.SlipNo = txtSlipNo.Value.ToString().Trim();
				oPledgeInv.SlipSrNo = System.Int32.Parse(txtSlipSrNo.Value.ToString().Trim());
				oPledgeInv.PledgeNo = System.Int64.Parse(txtPledgeInstNo.Value.ToString().Trim());
				oPledgeInv.BusinessDate = DateTime.Parse(this.txtBusinessDate.Value.ToString(),format);//System.DateTime.Parse(txtBusinessDate.Value);
				oPledgeInv.ClientId= System.Int32.Parse(this.txtClientId.Value.ToString().Trim());
				oPledgeInv.PledgorClientId = System.Int32.Parse(this.txtPledgorClientId.Value.ToString().Trim());
				oPledgeInv.Isin= txtISINNo.Value.ToString().Trim();
				oPledgeInv.PledgorDpId=txtPledgorDPId.Value.ToString().Trim(); 
		
				oPledgeInv.InvokeQty =System.Decimal.Parse(this.txtActualQty.Value.ToString());
				oPledgeInv.PledgeQty = System.Decimal.Parse(this.txtPledgedQty.Value.ToString());
				oPledgeInv.BoStatus = 1001;
				oPledgeInv.ExecutionDate = DateTime.Parse(this.txtExecutionDate.Value.ToString(),format);
				if(this.txtClosureDate.Value.Trim() == "dd/mm/yyyy" || txtClosureDate.Value.Trim() == "")
				{
					oPledgeInv.ClosureDate = System.DateTime.MinValue;
				}
				else
				{
					oPledgeInv.ClosureDate = DateTime.Parse(this.txtClosureDate.Value.ToString(),format);
				}
				oPledgeInv.AgreementNumber = this.txtAgreementNo.Value.ToString().Trim();
				//oPledgeInv.TransType = optPledge.Checked ? "P" : "H";
				if (this.optPledge.Checked)
					oPledgeInv.TransType= "P";
				else if(this.optHypothication.Checked)
					oPledgeInv.TransType = "H" ;

				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Init Pledge 1");
				oPledgeInv.IsBillable =  this.chkBillable.Checked ? "Y" : "N" ;
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Init Pledge 2");
				oPledgeInv.Remarks = txtRemarks.Value.ToString().Trim();
				oPledgeInv.EntryBy =sUserId;
				oPledgeInv.LastModifiedBy =sUserId;
				oPledgeInv.EntryOn = System.DateTime.Now; 
		
				oPledgeInv.PendingQty =  System.Decimal.Parse(this.txtPendingQty.Value.ToString()); 
                oPledgeInv.InstConsideration= txtConsideration.Value.ToString().Trim();
                if (this.optSTPDP.Checked)
                    oPledgeInv.StampDutyPaymentIndicator = "0";
                else if (this.optSTPClient.Checked)
                    oPledgeInv.StampDutyPaymentIndicator = "1";
                //txtPendingQty
                //if (this.hdnClientTimeStamp.Value.Trim()=="")
                //	oPledgeInv.LastModifiedOn = System.DateTime.MinValue;  
                //else 

                //Added by Abhilash
                if (this.txtOriginalOrderRefNo.Value.Trim() != "" && this.txtOriginalOrderRefNo.Value.Trim() != null)
                    oPledgeInv.OriginalOrderRefNo = System.Int64.Parse(this.txtOriginalOrderRefNo.Value);
                else
                    oPledgeInv.OriginalOrderRefNo = 0;

                oPledgeInv.PledgeRepledgeInd = this.lstPledgeRepledgeInd.Value;
                if (this.lstChannelInd.Value != "" && this.lstChannelInd.Value != null)
                    oPledgeInv.ChannelInd = System.Int32.Parse(this.lstChannelInd.Value);
                else
                    oPledgeInv.ChannelInd = 0;

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"in init",hdnClientTimeStamp.Value);
				if(this.cmdSaveCopy.Value.ToUpper()=="UPDATE")
					oPledgeInv.LastModifiedOn = System.DateTime.Parse(this.hdnClientTimeStamp.Value,format);  												

				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"in init after ",hdnClientTimeStamp.Value 
					+" [ " + oPledgeInv.LastModifiedOn );
				return true;
			}
			catch(Exception ex)
			{
				this.lblMessage.Text = ex.Message;
				return false;
			}
		}

		/*private void ClearControls()
		{
			int iSlip;
			//this.txtSlipNo.Value="";
			this.txtPledgeInstNo.Value="";
			
			this.lblInstruction.Visible=false;
			this.txtInstrId.Visible=false;

			//this.txtBusinessDate.Value="";			
			this.txtClientId.Value="";
			this.txtPledgorDPId.Value="";
			this.txtPledgorDPName.Value="";
			this.txtPledgorClientId.Value="";
			this.txtPledgorClientName.Value="";
			this.txtInstrId.Value="";
			this.txtISINNo.Value="";
			this.txtISINShortName.Value="";
			this.txtPledgedQty.Value="";
			this.txtActualQty.Value="";
			this.txtAgreementNo.Value="";
			this.txtRemarks.Value="";
			this.chkBillable.Value="";
			this.chkFAX.Value="";		
			this.txtExecutionDate.Value="";
			this.txtClosureDate.Value=""; 
			iSlip= System.Int32.Parse(txtSlipSrNo.Value)+1;
			txtSlipSrNo.Value = iSlip.ToString();
			
		}*/

		private void ClearControls(int SaveMode)
		{
			int iSlip;
			if (this.cmdSaveCopy.Value!="Update")
			{
				txtInstrId.Value="";
			}
			txtRemarks.Value="";
			chkBillable.Checked=true;
			txtActualQty.Value="";

			//this.txtSlipNo.Value="";
			//this.txtPledgeInstNo.Value="";
			
			this.lblInstID.Visible=false;
			this.txtInstrId.Visible=false;

			if (SaveMode == SAVE_NEW)
			{
				txtSlipSeries.Value="";
				txtSlipNo.Value="";
				txtSlipSrNo.Value="";
				txtClientId.Value="";
				this.txtISINNo.Value="";
				this.txtISINShortName.Value="";
				this.txtPledgedQty.Value="";
				txtClientName.Value="";
				txtPledgeInstNo.Value="";
				this.txtPledgorDPId.Value="";
				this.txtPledgorDPName.Value="";
				this.txtPledgorClientId.Value="";
				this.txtPledgorClientName.Value="";
				
				txtExecutionDate.Value="";
				txtPendingQty.Value="";
				txtClosureDate.Value="";
				txtRemarks.Value="";
				txtAgreementNo.Value="";
                txtConsideration.Value = "";
                txtOriginalOrderRefNo.Value = "";
                lstPledgeRepledgeInd.Value = "";
			}
			else
			{
				InstructionMngr oInst= new InstructionMngr();
				oInst.DataConnectionNSDL=this.oNsdlConn;
				oInst.Initialize();
				int slipsrNo = oInst.getBlankSlipSerialNo(Instruction.InstructionCodes.PLEDGE_INVOCATION,txtSlipSeries.Value.ToString(),txtSlipNo.Value.ToString());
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
		private void fillForm(ref cPledgeInvocation  oInstruction)
		{
	
			ISIN oISIN;
			oISIN=new ISIN();
			oISIN.DataConnectionNSDL=this.oNsdlConn ;	

			NSDLBOMaster oBOMaster;	
			
			oBOMaster= new NSDLBOMaster();
			oBOMaster.NSDLDataConnection = this.oNsdlConn; 

			InstructionMngr oInstMng = new InstructionMngr();
			oInstMng.DataConnectionNSDL = this.oNsdlConn;
			oInstMng.Initialize();
			

			if(this.cmdSaveCopy.Value=="Update")
			{
				this.txtInstrId.Value=oInstruction.InstId  ;
				this.lblInstID.Visible = true;
				this.txtInstrId.Visible =true;
			}
			if(oInstruction.InstId.Length > 0 )
			{
				this.txtInstrId.Value=oInstruction.InstId  ;
				this.lblInstID.Visible = true;
				this.txtInstrId.Visible =true;
			}
			else
			{
				this.txtInstrId.Value="";
				this.lblInstID.Visible = false;
				this.txtInstrId.Visible =false;
			}


			if(oInstruction.IsBillable.Trim().ToUpper()=="Y")
				chkBillable.Checked =true;
			else
				chkBillable.Checked =false;

			if(oInstruction.TransType == "P" )
			{
				optPledge.Checked = true ; 
				lblHypothication.Style["display"] = "none";
				optHypothication.Style["display"] = "none";
			}
			else if(oInstruction.TransType == "H" )
			{
				optHypothication.Checked = true ;
				lblPledge.Style["display"] = "none";
				optPledge.Style["display"] = "none";
			}

			txtSlipSeries.Value  = oInstruction.SlipSeries.ToString().Trim();
			txtSlipNo.Value  = oInstruction.SlipNo.ToString().Trim();
			if(oInstruction.SlipSrNo!=-1)
				txtSlipSrNo.Value = oInstruction.SlipSrNo.ToString().Trim();
			if (oInstruction.InstrNo!=-1)
				txtInstrNo.Value = ""+oInstruction.InstrNo;
			txtInstrStatus.Value= oInstMng.getStatusDescription(Instruction.InstructionCodes.PLEDGE_INVOCATION,oInstruction.BoStatus);
			this.txtInstrId.Value = oInstruction.InstId ;
			txtPledgeInstNo.Value = oInstruction.PledgeNo.ToString() ;
			txtPledgorClientId.Value = oInstruction.PledgorClientId.ToString();
			txtPledgorDPId.Value=oInstruction.PledgorDpId.ToString(); 
			txtAgreementNo.Value = oInstruction.AgreementNumber;  
			txtClientName.Value  = oBOMaster.GetClientName(oInstruction.ClientId);

			//this.txtPendingQty.Value = oInstruction.PendingQty.ToString();
			string PledgeNo = "";
			PledgeNo = oInstruction.PledgeNo.ToString();
			string PendingQty = "";
			PendingQty = oBOMaster.GetPendingQtyFromPlgInst(PledgeNo);
			txtPendingQty.Value = PendingQty  ;

			txtClientId.Value = oInstruction.ClientId.ToString().Trim(); 						
			txtISINNo.Value = oInstruction.Isin.ToString().Trim(); 
			
			if (oISIN.Initialize(txtISINNo.Value)==false)
			{
				lblMessage.Text = oISIN.GetLastError();
			}
			txtISINShortName.Value= oISIN.CompanyName;
			txtPledgedQty.Value = oInstruction.PledgeQty .ToString().Trim();
			txtActualQty.Value= oInstruction.InvokeQty.ToString().Trim();
			txtRemarks.Value = oInstruction.Remarks.ToString().Trim(); 
			if(oInstruction.ExecutionDate != System.DateTime.MinValue)
				txtExecutionDate.Value = oInstruction.ExecutionDate.ToString("dd/MM/yyyy");		
			else
				txtExecutionDate.Value = "";
			txtBusinessDate.Value = oInstruction.BusinessDate.ToString("dd/MM/yyyy");
			if(oInstruction.ClosureDate == System.DateTime.MinValue)
			{
				txtClosureDate.Value = "dd/mm/yyyy";
			}
			else
			{
				txtClosureDate.Value = oInstruction.ClosureDate.ToString("dd/MM/yyyy");  
			}
            txtConsideration.Value = oInstruction.InstConsideration.ToString().Trim();
            //Added by Abhilash
            if (oInstruction.OriginalOrderRefNo == 0)
                this.txtOriginalOrderRefNo.Value = "";
            else
                this.txtOriginalOrderRefNo.Value = oInstruction.OriginalOrderRefNo.ToString().Trim();
            this.lstPledgeRepledgeInd.Value = oInstruction.PledgeRepledgeInd.ToString().Trim();
            this.lstChannelInd.Value = oInstruction.ChannelInd.ToString().Trim();

            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"in fillform",hdnClientTimeStamp.Value 
				+" [ " + oInstruction.LastModifiedOn );

			this.hdnClientTimeStamp.Value   
				= oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");													
		
			this.hdnLastModifiedOn.Value   
				= oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");													
		
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"in fillform after",hdnClientTimeStamp.Value 
				+" [ " + oInstruction.LastModifiedOn );

			
			//Get description for BO Rejection codes
			if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
			{
				if(oInstruction.RejectionReasonCode!="")
				{
					DataTable oTblRej = new DataTable();
					oTblRej=oInstMng.getBORejectionReasonDescription(Instruction.InstructionCodes.PLEDGE_INVOCATION,oInstruction.RejectionReasonCode);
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
				txtDPMRejReason1.Value=oInstMng.getDPMRejectionReasonDescription(Instruction.InstructionCodes.PLEDGE_INVOCATION,oInstruction.DpmRejReasonCode);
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
            this.txtConsideration.Value = oInstruction.InstConsideration;
            this.optSTPDP.Checked = (oInstruction.StampDutyPaymentIndicator == "0");
            this.optSTPClient.Checked = (oInstruction.StampDutyPaymentIndicator == "1");
            //End

        }

		private void cmdSaveCopy_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			string InstId="";
			cPledgeInvocation  oPledgeInv = new cPledgeInvocation();			
			if(!InitPledgeInvObj(ref oPledgeInv))			
			{
				this.lblMessage.Text ="\n Error In Initialization" + oPledgeInv.GetLastError();			
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),oPledgeInv.GetLastError());
			}
			if(this.cmdSaveCopy.Value=="Update")
				oPledgeInv.InstId = this.txtInstrId.Value;
			else
				oPledgeInv.InstId  ="";	
			if(SaveEntry(ref InstId, oPledgeInv))
			{

				fillForm(ref oPledgeInv);			

			}
			else 			
			{
				Trace.Warn ("Failed to save");
				fillForm(ref oPledgeInv);
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),oPledgeInv.GetLastError());
			}
			if (this.cmdSaveCopy.Value.ToUpper() != "UPDATE" )
			{
				this.ClearControls(SAVE_COPY);	
				this.txtInstrId.Visible=false;
				this.lblInstID.Visible=false;
			}
			else
			{
				this.txtInstrId.Visible=true;
				this.lblInstID.Visible=true;
			}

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
				Server.Transfer("INST_PledgeInvocation.aspx?INST_ID="+ txtInstrId.Value + "&OP_ID=REFRESH_MODIFY") ;
			else
				Server.Transfer("INST_PledgeInvocation.aspx?INST_ID="+ txtInstrId.Value + "&OP_ID=MODIFY") ;

		}

		private void cmdNew_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			this.cmdClear.Visible=true;
			this.cmdSaveNew.Visible=true;
			this.cmdSaveCopy.Visible=true;
			this.cmdSaveCopy.Value="Save & Copy";
			this.cmdOnlySave.Visible=true;
			this.cmdReloadValues.Visible=false;
			this.cmdNew.Visible=false;
			this.InstrDtls.Style["display"]= "none";
			this.txtInstrId.Visible = false;
			this.lblInstID.Visible = false;

			if(this.optPledge.Checked == true )
			{
				this.lblHypothication.Style["display"] = "none";
				this.optHypothication.Style["display"] = "none";
			}
			else if(this.optHypothication.Checked == true )
			{
				this.lblPledge.Style["display"] = "none";
				this.optPledge.Style["display"] = "none";
			}

			InstructionMngr oInst= new InstructionMngr();
			oInst.DataConnectionNSDL =this.oNsdlConn;
			oInst.Initialize();
			int slipsrNo = oInst.getBlankSlipSerialNo(Instruction.InstructionCodes.PLEDGE_INVOCATION,txtSlipSeries.Value.ToString(),txtSlipNo.Value.ToString());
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
			string InstId="";
			cPledgeInvocation  oPledgeInv = new cPledgeInvocation();			
			if(!InitPledgeInvObj(ref oPledgeInv))			
			{
				this.lblMessage.Text ="\n Error In Initialization" + oPledgeInv.GetLastError();			
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),oPledgeInv.GetLastError());
			}
			oPledgeInv.InstId  ="";	
			if(!SaveEntry(ref InstId, oPledgeInv))
				return;
			
			Server.Transfer("INST_PledgeInvocation.aspx?INST_ID="+ txtInstrId.Value + "&OP_ID=REFRESH_MODIFY") ;		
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
			oInstMangr.DataConnectionNSDL= this.oNsdlConn;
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
					Server.Transfer("INST_PledgeInvocation.aspx?INST_ID="+ nextInstId + "&OP_ID="+opId) ;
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

		private void cmdClear_ServerClick(object sender, System.EventArgs e)
		{
		
		}	


	}
}
