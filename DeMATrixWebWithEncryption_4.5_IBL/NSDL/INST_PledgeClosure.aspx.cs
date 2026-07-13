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
using System.Data.SqlClient;

namespace eDPBOS.NSDL
{
	/// <summary>
	/// Summary description for INST_PledgeClosure.
	/// </summary>
	public class INST_PledgeClosure : System.Web.UI.Page
	{
		#region Declarations
		
		const int VIEW_MODE =1;
		const int MODIFY_MODE =2 ;

		eDPBOS.NSDL.InstructionMngr oInstructionMngr = null;
		eDPBOS.ConnectionManager oConnMngr = null;
		eDPBOS.ConnectionManager oNsdlConnMngr = null;
		private eDPBOS.UserSession oUserSession=null;
		public System.Data.SqlClient.SqlConnection oConn = null;
		public System.Data.SqlClient.SqlConnection oNsdlConn = null;
		protected System.Web.UI.WebControls.Label lblMessage;
		protected System.Web.UI.HtmlControls.HtmlForm DematInstruction;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipNo;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchSlipNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBusinessDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchClient;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeeDepId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeeDPName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeeClientId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeeClientName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtISINNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtISINShortName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtExecutionDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAgreementNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRemarks;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkBillable;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFAX;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeInstNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPendingQty;
		protected System.Web.UI.HtmlControls.HtmlInputText txtQty;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchPledgeeDP;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClosureDate;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchPledgeInstNo;
		private const int SAVE_NEW = 1; 
		private const int SAVE_COPY = 2;
		protected System.Web.UI.HtmlControls.HtmlGenericControl DivToggleErros;
		protected System.Web.UI.HtmlControls.HtmlGenericControl s1;
		protected System.Web.UI.HtmlControls.HtmlGenericControl divErrors;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSrNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstructionNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstrId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnLastModifiedOn;


		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientId;
		protected System.Web.UI.HtmlControls.HtmlTextArea txtBORejReason;
		protected System.Web.UI.HtmlControls.HtmlInputText txtDPMRejReason1;
		protected System.Web.UI.HtmlControls.HtmlTableRow BORej;
		protected System.Web.UI.HtmlControls.HtmlTableRow DPMRej1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstrStatus;
		protected System.Web.UI.HtmlControls.HtmlTableRow InstrDtls;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveCopy;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdClear;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveNew;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdOnlySave;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdNew;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSeries;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnInstCount;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnInstPunched;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNextInstId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejectionCode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden Hidden1;
		protected System.Web.UI.WebControls.Button cmdReloadValues;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdCancel;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdReject;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSetRejectionReason;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdRelease;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdPrev;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdNext;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstCategory;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstType;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchBranchCode;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstIdNumeric;
		protected System.Web.UI.WebControls.Label lblInstruction;
		private bool bSessionExpired = false ;
		protected System.Web.UI.WebControls.Button cmdBack;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgedQty;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPledgeQuantity;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optNormal;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optUnilateral;
		protected System.Web.UI.HtmlControls.HtmlGenericControl lblTitle;
		string sUserId="";
        protected System.Web.UI.HtmlControls.HtmlInputText txtOriginalOrderRefNo;
        protected System.Web.UI.HtmlControls.HtmlSelect lstPledgeRepledgeInd;
        protected System.Web.UI.HtmlControls.HtmlSelect lstChannelInd;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientMode;
        #endregion

        #region Page Load and unload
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
			oNsdlConn = oNsdlConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
			
			eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
			oUser.DataConnection = this.oConn;
			oUser.Initilize();
			if(!oUser.UpdateUserSession(ref oUserSession))
				Session["USER_SESSION"] = oUserSession;
			lblMessage.Text = "";
			
			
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
				return ;
			}
			oInstructionMngr = new eDPBOS.NSDL.InstructionMngr();   
			oInstructionMngr.DataConnectionNSDL= oNsdlConn;
			oInstructionMngr.Initialize();
			eDPBOS.DPInfo oDPInfo;
			eDPBOS.UserManager oUserManager = new UserManager();
			oUserManager.dataConnectionNSDL = this.oNsdlConn;
			oUserManager.Initialize(); 
			oDPInfo=oUserManager.GetDPDetails();
			
			/// Throws variable , a flag to client side 
			/// used to check if auto fill of remark is required 
			
			sUserId = oUser.UserID.ToString().Trim();

			NSDLBOMaster  Bomstr  = new NSDLBOMaster();
			Bomstr.NSDLDataConnection = this.oNsdlConn ;			
			string remarkRequiredFlag= "";
			remarkRequiredFlag  ="<script> \n" ;
			remarkRequiredFlag += "var remarkRequiredFlag " + "\n" ;
			remarkRequiredFlag += "remarkRequiredFlag  = 'Y' "+ "\n" ;
			remarkRequiredFlag += "</script>" ;
			if (Bomstr.IsStingInRemarkRequired(Instruction.InstructionCodes.PLEDGE_CLOSURE))
				this.RegisterClientScriptBlock ("Flags",remarkRequiredFlag);
			if(!Page.IsPostBack)
			{				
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
						
				cPledgeClosure oInstruction = null;
				oInstruction = new cPledgeClosure();
				string instId  = "";
				this.lblInstruction.Visible = false;
				this.txtInstrId.Visible = false;

				this.txtExecutionDate.Value = oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy");
				
				UserManager oUsMngr = new UserManager();
				oUsMngr.dataConnection = this.oConn;
				oUsMngr.Initialize(); 
				switch(operationId)
				{
					case "MODIFY" :
											
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId =  instId ;
						oInstruction.NsdlConn = this.oNsdlConn;
						
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						LockControls(MODIFY_MODE);
						if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
							this.BORej.Style["display"]="block";
						if(oInstruction.DpmRejReasonCode!="")
							this.DPMRej1.Style["display"]="block";
						this.txtInstrId.Value = instId.ToString();
						this.cmdSaveCopy.Value= "Update";
						this.cmdSaveCopy.Attributes["accesskey"] = "U";  
						this.cmdSaveNew.Visible = false;
						this.cmdBack.Visible = true;
						this.cmdReloadValues.Visible  = true;
						this.cmdReloadValues.Enabled = true;
						this.cmdClear.Visible = false;
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						this.InstrDtls.Style["display"]= "block";
						this.lblInstruction.Visible = true;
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
					case "REFRESH_MODIFY" :
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId =  instId ;
						oInstruction.NsdlConn = this.oNsdlConn;
						
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						//LockControls(MODIFY_MODE);
						if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
							this.BORej.Style["display"]="block";
						if(oInstruction.DpmRejReasonCode!= "")
							this.DPMRej1.Style["display"]="block";
						this.txtInstrId.Value = instId.ToString();
						this.cmdSaveCopy.Value= "Update";
						this.cmdSaveCopy.Attributes["accesskey"] = "U";  
						this.cmdSaveNew.Visible = false;
						this.cmdBack.Visible = false;
						this.cmdReloadValues.Visible  = true;
						this.cmdReloadValues.Text = "Refresh";
						this.cmdReloadValues.Enabled = true;
						this.cmdClear.Visible = false;
						this.cmdNew.Visible=true;
						this.cmdOnlySave.Visible=false;
						this.lblMessage.Text ="Details Stored Successfully, Instruction Code  is " + instId;
						this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");
						this.lblMessage.Text = "";
						this.lblInstruction.Visible = true;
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
					case "ADD" :
					{
						oInstruction.InstId =  "" ;
						//this.hdnClientTimeStamp.Value  = "";							
						this.hdnLastModifiedOn.Value  = "";	
						this.txtInstrId.Value = "" ; 
						break;
					}
					case "VIEW" :
						
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId =  instId ;
						oInstruction.NsdlConn = this.oNsdlConn;
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
							this.BORej.Style["display"]="block";
						if(oInstruction.DpmRejReasonCode!= "")
							this.DPMRej1.Style["display"]="block";
						this.txtInstrId.Value = instId.ToString();
						this.cmdBack.Visible = true;
						this.cmdClear.Visible = false;
						this.cmdReloadValues.Visible = false;
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						this.InstrDtls.Style["display"]= "block";
						this.cmdSaveNew.Visible = false;
						this.cmdSaveCopy.Visible = false;
						LockControls(VIEW_MODE);
						this.lblInstruction.Visible = true;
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
					case "REFRESH_VIEW" :
						
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId =  instId ;
						oInstruction.NsdlConn = this.oNsdlConn;
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						LockControls(VIEW_MODE);
						if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
							this.BORej.Style["display"]="block";
						if(oInstruction.DpmRejReasonCode!= "")
							this.DPMRej1.Style["display"]="block";
						this.txtInstrId.Value = instId.ToString();
						this.cmdBack.Visible = false;
						this.cmdClear.Visible = false;
						this.cmdReloadValues.Visible = true;
						this.cmdReloadValues.Text="Refresh";
						this.cmdNew.Visible=true;
						this.cmdOnlySave.Visible=false;
						this.cmdSaveNew.Visible = false;
						this.cmdSaveCopy.Visible = false;
						this.lblMessage.Text ="Details Stored Successfully, Instruction Code  is " + instId;
						this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");
						this.lblMessage.Text = "";
						LockControls(VIEW_MODE);
						this.lblInstruction.Visible = true;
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
					default :
						this.cmdReloadValues.Visible  = false;
						this.cmdBack.Visible=false; 
						txtPledgeeDepId.Value = oDPInfo.NSDLDpId ;
						txtPledgeeDPName.Value= oDPInfo.NSDL_DP_NAME ;
						this.txtBusinessDate.Value = oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy");
						this.txtExecutionDate.Value = oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy");
						this.cmdNew.Visible=false;
						this.cmdRelease.Visible =false;
						this.cmdCancel.Visible=false;
						this.cmdReject.Visible=false;
						this.cmdSetRejectionReason.Visible=false;
						this.cmdNext.Visible=false;
						break;
				}
				
			}
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Load of" + this.Page.ToString()); } catch {Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End Page_Load of" + this.Page.ToString());  }			
		}
		#endregion

		
		#region Private Methods		
		
		private void LockControls(int iMode)
		{	
			this.txtSlipSeries.Disabled = true;
			this.txtSlipNo.Disabled = true;
			this.cmdSearchSlipNo.Disabled = true;
			//this.txtISINNo.Disabled = true;
			this.txtISINShortName.Disabled = true;
			this.txtRemarks.Disabled = true;
			this.chkBillable.Disabled = true;
			this.chkFAX.Disabled = true;		
			this.txtExecutionDate.Disabled = true;
			this.txtBusinessDate.Disabled = true;			
			this.txtSlipSrNo.Disabled = true;
			this.txtInstrId.Disabled = true;
			this.optNormal.Disabled=true;
			this.optUnilateral.Disabled=true;

			this.txtPendingQty.Disabled= true;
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
			this.txtOriginalOrderRefNo.Disabled= true;
			this.lstPledgeRepledgeInd.Disabled= true;
			this.lstChannelInd.Disabled= true;

			if (iMode!=VIEW_MODE)	 
			{
				//this.txtActualQty.Disabled=false; 
				this.txtPendingQty.Disabled= false;
				this.txtRemarks.Disabled = false;
				this.txtSlipSrNo.Disabled=true;
				this.chkBillable.Checked=true;
				this.chkBillable.Disabled = true;
				this.txtSlipSeries.Disabled = false;
				this.txtSlipNo.Disabled = false;
				this.cmdSearchSlipNo.Disabled = false;
				this.txtSlipSrNo.Disabled=false;
				this.cmdSearchPledgeInstNo.Disabled = false;
				this.txtExecutionDate.Disabled = false;
				this.txtClosureDate.Disabled= false;
                this.lstPledgeRepledgeInd.Disabled = false;
            }
        }
		private bool SaveEntry(ref string InstId, cPledgeClosure oPledgeClosure)
		{	 
			try
			{
				System.Data.DataTable ErrTable = new DataTable();
				oInstructionMngr = new eDPBOS.NSDL.InstructionMngr();   
				oInstructionMngr.DataConnectionNSDL= oNsdlConn;
				oInstructionMngr.Initialize();

				string  PledgeQty = "";
				PledgeQty = this.txtPledgedQty.Value;
				this.hdnPledgeQuantity.Value = PledgeQty;

				//Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"inside SaveEntry  hdnPledgeQuantity: "+hdnPledgeQuantity.Value);
				//Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"inside SaveEntry  txtPledgedQty: "+txtPledgedQty.Value);

				if(oInstructionMngr.addPledgeClosureInstruction(oPledgeClosure ,ref InstId,ref ErrTable))
				{
					this.lblMessage.Text ="Details Stored Successfully, Instruction Code  is " + InstId;
					this.RegisterClientScriptBlock("","<script>alert('"+this.lblMessage.Text+"')</script>");
					this.lblMessage.Text = "";

					fillForm(ref oPledgeClosure);
					this.txtInstrId.Value = InstId;
					this.divErrors.InnerHtml="";
					this.divErrors.Style["display"] ="none"; 
					this.DivToggleErros.Style["display"] ="none"; 
					return true;
				}
				else
				{				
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
					this.lblMessage.Text = oInstructionMngr.GetLastError();
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"UNEXPECTED ERROR");
					return false;
				}
			}
			catch(Exception ex)
			{
				this.lblMessage.Text = ex.Message+ex.StackTrace; 
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"UNEXPECTED",ex.Message);
				return false;
			}
		}
		private void fillForm(ref cPledgeClosure oInstruction)
		{
			try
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
					this.lblInstruction.Visible = true;
					this.txtInstrId.Visible =true;
				}
				if(oInstruction.InstId.Length > 0 )
				{
					this.txtInstrId.Value=oInstruction.InstId  ;
					this.lblInstruction.Visible = true;
					this.txtInstrId.Visible =true;
				}
				else
				{
					this.txtInstrId.Value="";
					this.lblInstruction.Visible = false;
					this.txtInstrId.Visible =false;
				}
				txtSlipSeries.Value=oInstruction.SlipSeries;
				txtSlipNo.Value=oInstruction.SlipNo;
				if(oInstruction.SlipSrNo!=-1)
					txtSlipSrNo.Value=oInstruction.SlipSrNo.ToString();
				if (oInstruction.InstructionNo!=-1)
					txtInstructionNo.Value = oInstruction.InstructionNo.ToString();
				txtInstrStatus.Value= oInstMng.getStatusDescription(Instruction.InstructionCodes.PLEDGE_CLOSURE,oInstruction.BoStatus);
				if (oInstruction.BusinessDate != DateTime.MinValue)
					txtBusinessDate.Value=oInstruction.BusinessDate.ToString("dd/MM/yyyy");
				else
					txtBusinessDate.Value="";
				txtPledgeInstNo.Value=oInstruction.PledgeNo.ToString();
				txtClientId.Value=oInstruction.ClientId.ToString();
				txtPledgeeDepId.Value=oInstruction.PledgeeDpId;
				txtPledgeeClientId.Value=oInstruction.PledgeeClientId.ToString();
				txtISINNo.Value=oInstruction.Isin;
				txtQty.Value=oInstruction.ClosedQty.ToString();

				if(oInstruction.ExecutionDate != System.DateTime.MinValue)
					txtExecutionDate.Value = oInstruction.ExecutionDate.ToString("dd/MM/yyyy");
				else
					txtExecutionDate.Value = "dd/mm/yyyy";
				txtPendingQty.Value=oInstruction.PendingQty.ToString();
				if(oInstruction.ClosureDate != System.DateTime.MinValue)
					txtClosureDate.Value = oInstruction.ClosureDate.ToString("dd/MM/yyyy");		
				else
					txtClosureDate.Value = "dd/mm/yyyy";
				txtRemarks.Value=oInstruction.Remarks;
				if(oInstruction.ClosureType.Trim()=="N")
					optNormal.Checked=true;
				else
					optUnilateral.Checked=true;
		
				//Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"hdnPledgeQuantity inside FillForm: "+hdnPledgeQuantity.Value );
				//this.txtPledgedQty.Value = this.hdnPledgeQuantity.Value;

				string PledgeNo = "";
				PledgeNo = oInstruction.PledgeNo.ToString();
				string PledgeQty= "";
				PledgeQty = oBOMaster.GetPledgeQtyFromPlgConf(PledgeNo);
				this.txtPledgedQty.Value = PledgeQty;
				//Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"txtPledgedQty inside FillForm: "+txtPledgedQty.Value );

				if(oInstruction.IsBillable.Trim()=="Y")
					chkBillable.Checked =true;
				else
					chkBillable.Checked =false;
				if (oInstruction.BusinessDate !=DateTime.MinValue)
					txtBusinessDate.Value = oInstruction.BusinessDate.ToString("dd/MM/yyyy");
				else
					txtBusinessDate.Value ="";

				this.txtAgreementNo.Value = oInstruction.AgreementNo;	

				//Names
				if (oISIN.Initialize(txtISINNo.Value)==false)
				{
					lblMessage.Text = oISIN.GetLastError();
				}
				txtISINShortName.Value=oISIN.CompanyName;
				txtClientName.Value = oBOMaster.GetClientName(oInstruction.ClientId);
				txtPledgeeClientName.Value= oBOMaster.GetClientName(oInstruction.PledgeeClientId);
				eDPBOS.NSDL.BusinessPartner oBp;			
				oBp = oBOMaster.GetBPDetails(oInstruction.PledgeeDpId,NSDLBOMaster.BP_ROLE_DP); 
				txtPledgeeDPName.Value=oBp.BP_NAME;
				hdnLastModifiedOn.Value = oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");

                //Added by Abhilash
                if (oInstruction.OriginalOrderRefNo == 0)
                    this.txtOriginalOrderRefNo.Value = "";
                else
                    this.txtOriginalOrderRefNo.Value = oInstruction.OriginalOrderRefNo.ToString().Trim();
                this.lstPledgeRepledgeInd.Value = oInstruction.PledgeRepledgeInd.ToString().Trim();
                this.lstChannelInd.Value = oInstruction.ChannelInd.ToString().Trim();

                //Get description for BO Rejection codes
                if (oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
				{
					if(oInstruction.RejReasonCode!="")
					{
						DataTable oTblRej = new DataTable();
						oTblRej=oInstMng.getBORejectionReasonDescription(Instruction.InstructionCodes.PLEDGE_CLOSURE,oInstruction.RejReasonCode);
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
					txtDPMRejReason1.Value=oInstMng.getDPMRejectionReasonDescription(Instruction.InstructionCodes.PLEDGE_CLOSURE,oInstruction.DpmRejReasonCode);
				//end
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
			catch(Exception ex)
			{
				lblMessage.Text = ex.Message;
			}

		}
		private bool InitPledgeClosure(ref cPledgeClosure oPldgClosure)
		{
			try
			{
				System.IFormatProvider format =	new System.Globalization.CultureInfo("en-GB", true);
				oPldgClosure.InstCode = Instruction.InstructionCodes.PLEDGE_CLOSURE;
				oPldgClosure.SlipSeries = txtSlipSeries.Value.ToString().Trim();
				oPldgClosure.SlipNo = txtSlipNo.Value.ToString().Trim();
				oPldgClosure.SlipSrNo = System.Int32.Parse(txtSlipSrNo.Value.ToString().Trim());
				oPldgClosure.BusinessDate = DateTime.Parse(this.txtBusinessDate.Value.ToString(),format);//System.DateTime.Parse(txtBusinessDate.Value);
				oPldgClosure.ClientId= System.Int32.Parse(this.txtClientId.Value.ToString().Trim());
				oPldgClosure.PledgeNo=System.Int64.Parse(this.txtPledgeInstNo.Value.ToString().Trim());
				Trace.Write("in Init" + this.txtPledgeeDepId.Value.ToString().Trim());
				oPldgClosure.PledgeeDpId= this.txtPledgeeDepId.Value.ToString().Trim();
				oPldgClosure.PledgeeClientId= System.Int32.Parse(this.txtPledgeeClientId.Value.ToString().Trim());
				oPldgClosure.Isin= txtISINNo.Value.ToString().Trim();
				oPldgClosure.ClosedQty=System.Decimal.Parse(this.txtQty.Value.ToString());
				oPldgClosure.PendingQty=System.Decimal.Parse(this.txtPendingQty.Value.ToString());
				if (this.txtClosureDate.Value.Trim() == "dd/mm/yyyy")
					oPldgClosure.ClosureDate = System.DateTime.MinValue ;  
				else
					oPldgClosure.ClosureDate = DateTime.Parse(this.txtClosureDate.Value.ToString(),format);
				if (this.txtExecutionDate.Value.Trim() == "dd/mm/yyyy")
					oPldgClosure.ExecutionDate = DateTime.MinValue;
				else
					oPldgClosure.ExecutionDate = DateTime.Parse(this.txtExecutionDate.Value.ToString(),format);
				if (this.optNormal.Checked==true)
					oPldgClosure.ClosureType = "N";  
				else
					oPldgClosure.ClosureType  = "U"; 

				if(this.chkBillable.Checked == true )
					oPldgClosure.IsBillable = "Y" ;
				else
					oPldgClosure.IsBillable = "N";
				oPldgClosure.Remarks = txtRemarks.Value.ToString().Trim();
				oPldgClosure.EntryBy =oUserSession.UserId;
				oPldgClosure.LastModifiedBy =oUserSession.UserId;
				oPldgClosure.EntryOn = System.DateTime.Now; 
				
				oPldgClosure.AgreementNo = this.txtAgreementNo.Value ;										
				
				if(this.cmdSaveCopy.Value=="Update")
				{ 
					oPldgClosure.LastModifiedOn = System.DateTime.Parse(hdnLastModifiedOn.Value.ToString()); 
				}
                //Added by Abhilash
                if (this.txtOriginalOrderRefNo.Value.Trim() != "" && this.txtOriginalOrderRefNo.Value.Trim() != null)
                    oPldgClosure.OriginalOrderRefNo = System.Int64.Parse(this.txtOriginalOrderRefNo.Value);
                else
                    oPldgClosure.OriginalOrderRefNo = 0;

                oPldgClosure.PledgeRepledgeInd = this.lstPledgeRepledgeInd.Value;

                if (this.lstChannelInd.Value != "" && this.lstChannelInd.Value != null)
                    oPldgClosure.ChannelInd = System.Int32.Parse(this.lstChannelInd.Value);
                else
                    oPldgClosure.ChannelInd = 0;

                return true;
			}
			catch(Exception ex)
			{
				this.lblMessage.Text = ex.Message;
				return false;
			}
		}
		private void ClearControls(int SaveMode)
		{
			if (this.cmdSaveCopy.Value!="Update")
			{
				txtInstrId.Value="";
			}
			txtRemarks.Value="";
			chkBillable.Checked=true;
			optNormal.Checked=true;
			txtQty.Value="";

			this.lblInstruction.Visible=false;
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
				txtPledgeeDepId.Value="";
				txtPledgeeDPName.Value="";
				txtPledgeeClientId.Value="";
				txtPledgeeClientName.Value="";
				txtExecutionDate.Value="";
				txtPendingQty.Value="";
				txtClosureDate.Value="";
				txtRemarks.Value="";
				txtAgreementNo.Value="";
                txtOriginalOrderRefNo.Value="";
                lstPledgeRepledgeInd.Value="";
			}
			else
			{
				InstructionMngr oInst= new InstructionMngr();
				oInst.DataConnectionNSDL=this.oNsdlConn;
				oInst.Initialize();
				int slipsrNo = oInst.getBlankSlipSerialNo(Instruction.InstructionCodes.PLEDGE_CLOSURE,txtSlipSeries.Value.ToString(),txtSlipNo.Value.ToString());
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
		
		
		#endregion
		private void cmdBack_Click(object sender, System.EventArgs e)
		{
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"inside cmdBack_Click");
			if (bSessionExpired) return;			
			Server.Transfer("INST_Search.aspx");
		}

		private void cmdReloadValues_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			if(cmdReloadValues.Text.ToUpper()=="REFRESH")
				Server.Transfer("INST_PledgeClosure.aspx?INST_ID="+ this.txtInstrId.Value + "&OP_ID=REFRESH_MODIFY") ;
			else
				Server.Transfer("INST_PledgeClosure.aspx?INST_ID="+ this.txtInstrId.Value + "&OP_ID=MODIFY") ;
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
			this.cmdReject.ServerClick += new System.EventHandler(this.cmdReject_ServerClick);
			this.cmdCancel.ServerClick += new System.EventHandler(this.cmdCancel_ServerClick);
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

		private void cmdClear_ServerClick(object sender, System.EventArgs e)
		{
			ClearControls(SAVE_NEW);
		}
		
		#region cmdSaveCopy ServerClick
		private void cmdSaveCopy_ServerClick(object sender, System.EventArgs e)
		{
			try
			{
				if (bSessionExpired) return;		
				string InstId="";
				cPledgeClosure oPledgeClsInst = new cPledgeClosure();			
				if(!InitPledgeClosure (ref oPledgeClsInst))			
					this.lblMessage.Text ="\n Error In Initialization\n";			
				if(this.cmdSaveCopy.Value=="Update")
					oPledgeClsInst.InstId  = this.txtInstrId.Value;
				else
					oPledgeClsInst.InstId ="";

				if(SaveEntry(ref InstId, oPledgeClsInst))
				{
					if(this.cmdSaveCopy.Value.ToUpper()  == "SAVE & COPY" )
					{
						int newSlipNo ;
						newSlipNo  = System.Int32.Parse(this.txtSlipSrNo.Value) + 1 ;
						this.txtSlipSrNo.Value =  newSlipNo.ToString(); 
					}	
				
					if (this.cmdSaveCopy.Value.ToUpper() != "UPDATE" )
					{
						this.ClearControls(SAVE_COPY);			
						this.txtInstrId.Visible=false;
						this.lblInstruction.Visible=false;
					}
					else
					{
						this.txtInstrId.Visible=true;
						this.lblInstruction.Visible=true;
					}
				}
				//fillForm(ref oPledgeClsInst);	
				
			}
			catch(Exception ex)
			{
				lblMessage.Text = ex.Message;
			}
		
		}
		#endregion
		#region SaveNew ServerClick
		private void cmdSaveNew_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			string InstId="";
			cPledgeClosure oPldCls = new cPledgeClosure();			
			if(!InitPledgeClosure (ref oPldCls))			
				this.lblMessage.Text ="\n Error In Initialization\n";			
			if(this.cmdSaveCopy.Value=="Update")
				oPldCls.InstId = this.txtInstrId.Value;
			else
				oPldCls.InstId ="";			
			if(SaveEntry(ref InstId, oPldCls))
				ClearControls(SAVE_NEW);	
			else 			
				fillForm(ref oPldCls);
		
		}
		#endregion

		private void cmdOnlySave_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			string InstId="";
			cPledgeClosure oPldCls = new cPledgeClosure();			
			if(!InitPledgeClosure (ref oPldCls))			
				this.lblMessage.Text ="\n Error In Initialization\n";			
			oPldCls.InstId ="";			
			if(!SaveEntry(ref InstId, oPldCls))
				return;	
			
			Server.Transfer("INST_PledgeClosure.aspx?INST_ID="+ this.txtInstrId.Value + "&OP_ID=REFRESH_MODIFY") ;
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
			this.cmdBack.Visible = false;
			this.InstrDtls.Style["display"]= "none";
			InstructionMngr oInst= new InstructionMngr();
			oInst.DataConnectionNSDL=this.oNsdlConn;
			oInst.Initialize();
			int slipsrNo = oInst.getBlankSlipSerialNo(Instruction.InstructionCodes.PLEDGE_CLOSURE,txtSlipSeries.Value.ToString(),txtSlipNo.Value.ToString());
			if(slipsrNo!=0)
			{
				this.txtSlipSrNo.Value=slipsrNo.ToString();
				lblMessage.Text="";
			}
			else
			{
				this.txtSlipSrNo.Value="";
				lblMessage.Text=oInst.GetLastError();
			}
			
			this.divErrors.InnerHtml="";
			this.divErrors.Style["display"] ="none"; 
			this.DivToggleErros.Style["display"] ="none";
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
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"inside cmdNext_ServerClick");
			InstructionMngr oInstMangr;
			oInstMangr = new eDPBOS.NSDL.InstructionMngr();
			oInstMangr.DataConnectionNSDL= this.oNsdlConn;
			oInstMangr.Initialize();
			string nextInstId =  hdnNextInstId.Value.ToString().Trim(); // oInstMangr.GetNextInstruction(eDPBOS.NSDL.Instruction.InstructionCodes.PLEDGE_INITIATION ,txtInstrId.Value);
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
					Server.Transfer("INST_PledgeClosure.aspx?INST_ID="+ nextInstId + "&OP_ID="+opId) ;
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
