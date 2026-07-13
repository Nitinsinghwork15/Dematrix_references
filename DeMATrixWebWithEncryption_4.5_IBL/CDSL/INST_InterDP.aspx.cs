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

namespace eDPBOS.CDSL
{
	/// <summary>
	/// Summary description for INST_InterDP.
	/// </summary>
	public class INST_InterDP : System.Web.UI.Page
	{
		protected System.Web.UI.WebControls.Label lblMessage;
		protected System.Web.UI.WebControls.Button cmdBack;
		protected System.Web.UI.WebControls.Button cmdReloadValues;
		protected System.Web.UI.HtmlControls.HtmlForm OnMarketInstruction;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipNo;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchSlipNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBusinessDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSrlNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTargetClientID;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTargetDPID;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optSell;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optBuy;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton OptNo;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optNotReq;
		protected System.Web.UI.HtmlControls.HtmlInputText txtISINNo;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchISIN;
		protected System.Web.UI.HtmlControls.HtmlInputText txtISINShortName;
		
		protected System.Web.UI.HtmlControls.HtmlInputText txtRemarks;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnLastModifiedOn;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkBillable;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFAX;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveCopy;
		protected System.Web.UI.HtmlControls.HtmlGenericControl DivToggleErros;
		protected System.Web.UI.HtmlControls.HtmlGenericControl s1;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveNew;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstStatus;
		protected System.Web.UI.HtmlControls.HtmlInputText txtDepositoryName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientDPID;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTargetCMBPID;
		protected System.Web.UI.HtmlControls.HtmlSelect lstTargetMarketType;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTargetSettlementNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTargetDepositoryID;
		protected System.Web.UI.HtmlControls.HtmlTableRow InstrDtls;
		protected System.Web.UI.HtmlControls.HtmlGenericControl divErrors;
		//-- User defined START
		public System.Data.SqlClient.SqlConnection oConn = null;
		public System.Data.SqlClient.SqlConnection oConnCdsl = null;
		private const int SAVE_NEW = 1; 
		private const int SAVE_COPY = 2;
		private const int SAVE_UPDATE = 3;
		private eDPBOS.ConnectionManager oConnMngr = null;
		private eDPBOS.ConnectionManager oCdslConnMngr = null;		
		private eDPBOS.UserSession oUserSession=null;
		protected System.Web.UI.HtmlControls.HtmlInputText txtQuantity;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchClientId;
		private bool bSessionExpired = false ;
		private bool bShowMessage  = false ;		
		private string sMessage = "";
		private string sUserId="";

		protected System.Web.UI.HtmlControls.HtmlInputText txtExecutionDate;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optYes;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstructionNo;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdClear;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCDASRejReason1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCDASRejReason3;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCDASRejReason4;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCDASRejReason2;
		protected System.Web.UI.HtmlControls.HtmlTableRow BORej;
		protected System.Web.UI.HtmlControls.HtmlTableRow CDASRej1;
		protected System.Web.UI.HtmlControls.HtmlTableRow CDASRej2;
		protected System.Web.UI.HtmlControls.HtmlTableRow CDASRej3;
		protected System.Web.UI.HtmlControls.HtmlTableRow CDASRej4;
		protected System.Web.UI.HtmlControls.HtmlTextArea txtBORejReason;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRejectionAccepDate;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdNew;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdOnlySave;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSeries;
		protected System.Web.UI.HtmlControls.HtmlGenericControl pnlInstId;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdNext;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdRelease;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdConfirm;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSuppressWarnings;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnWarnings;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNextInstId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejectionCode;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSetRejectionReason;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdReject;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdCancel;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstCategory;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstType;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchBranchCode;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstIdNumeric;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdPrev;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSecondHolderName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtThirdHolderName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtEntryBy;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAuthoBy;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAuthoBy2;
		protected System.Web.UI.HtmlControls.HtmlInputText txtLastModifiedBy;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnOPMode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHasWarnings;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstPurpose;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstConsideration;
		protected System.Web.UI.HtmlControls.HtmlButton cmdInstPurposeHelp;
		protected System.Web.UI.HtmlControls.HtmlSelect lstSourceExchangeId;
		protected System.Web.UI.HtmlControls.HtmlSelect lstSourceMarketType;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSourceSettlementNo;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSourceSettlementHelplist;
		protected System.Web.UI.HtmlControls.HtmlSelect lstExchangeInfo;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchSettlement;
        protected System.Web.UI.HtmlControls.HtmlButton cmdOffMarketTransfer;
        private string strUserId="";
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcctType;
		protected System.Web.UI.HtmlControls.HtmlGenericControl lblTitle;
		protected System.Web.UI.HtmlControls.HtmlSelect lstTradeReason;
		protected System.Web.UI.WebControls.CheckBox ChkConfirm;
		protected System.Web.UI.HtmlControls.HtmlTableRow TrConfirm;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnConfirm;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRelationshipCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnlstTradeReasonold;
        private string strIsSettlPocketOn="";
        //Added by chandni
        protected System.Web.UI.HtmlControls.HtmlInputText txtBankAcctNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtBankName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtBranchName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTransfereeName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtDateofIssue;
        protected System.Web.UI.HtmlControls.HtmlInputText txtChequeRefNo;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlPaymentMode;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optDP;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optClient;

        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnStampDutyRate;
        //End
        //---- User defined END

        string StmpDutyIndicator = "";

        private void Page_Load(object sender, System.EventArgs e)
		{
			oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
				,Application["SYS_DATABASE"].ToString() );
			oCdslConnMngr = new eDPBOS.ConnectionManager(Application["CDSL_DB_SERVER"].ToString(),Application["CDSL_DATABASE"].ToString() );
			oUserSession = (eDPBOS.UserSession)Session["USER_SESSION"];				
			oConnMngr.ClearError(); 
			if(oUserSession == null) 
			{
				this.lblMessage.Text  = " Session expired.<br>";
				this.lblMessage.Text += "<a href=\"../core/login.aspx?ERR=SESSION TIMEOUT&UID=\">Login again</a>";				
				bSessionExpired = true;
				return;
			}
			strUserId = oUserSession.UserId.Trim();
			oConn = oConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
			oConnCdsl = oCdslConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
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
			if(oConnCdsl == null)
			{
				Trace.Write("CDSL connection is null");
				lblMessage.Text = oCdslConnMngr.GetLastError();				
				oCdslConnMngr.ReleaseDBConnection(); 
				return;
			}
			Trace.Warn("hdnWarnings.Value : [" + hdnWarnings.Value + "]");

			if(hdnWarnings.Value.Trim() == "TRUE")
				cmdConfirm.Visible = true;
			else
				cmdConfirm.Visible = false;

			sUserId = oUser.UserID.ToString().Trim();				
			eDPBOS.CDSL.InstructionMngr oInstructionMngr;
			oInstructionMngr = new eDPBOS.CDSL.InstructionMngr();   
			oInstructionMngr.ConnCdsl= oConnCdsl;
			oInstructionMngr.Initialize();
			eDPBOS.CDSL.DPInfo oCDSLDPInfo;
			
			/// Throws variable , a flag to client side 
			/// used to check if auto fill of remark is required 
			CDSLBOMaster Bomstr  = new CDSLBOMaster();
			Bomstr.ConnCdsl = this.oConnCdsl;		
			strIsSettlPocketOn = Bomstr.IsSettlementPocketOn();
            StmpDutyIndicator = Bomstr.getKeyValue("Stamp_Duty_Payment_Indicator");
            eDPBOS.BOMaster CoreBoMst = new eDPBOS.BOMaster();
            CoreBoMst.DataConnection = this.oConn;
            hdnStampDutyRate.Value = CoreBoMst.getKeyValue("Stamp_Duty_Rate").ToString();

			oCDSLDPInfo=Bomstr.GetDPDetails();
			string remarkRequiredFlag= "";
			remarkRequiredFlag  ="<script> \n" ;
			remarkRequiredFlag += "var remarkRequiredFlag " + "\n" ;
			remarkRequiredFlag += "remarkRequiredFlag  = 'Y' "+ "\n" ;
			remarkRequiredFlag += "</script>" ;
/*
			string InstType="";
			if (Request.QueryString["INST_TYPE"]!=null)
				InstType = Request.QueryString["INST_TYPE"].ToString(); 

			//string sInstructionType = "";

			if(InstType.ToUpper() == "R")
			{
				this.optReceipt.Checked = true;
				this.optDelivery.Disabled = true;
				sInstructionType = "R";
				this.Label1.Text="Inter DP Transfer Receipt Instruction";
				if (Bomstr.IsStingInRemarkRequired(Instruction.InstructionCodes.INTER_DEPOSITORY_RECEIPT))
					this.RegisterClientScriptBlock ("Flags",remarkRequiredFlag);

			}
*/
			if (Bomstr.IsStingInRemarkRequired(Instruction.InstructionCodes.INTER_DEPOSITORY))
				this.RegisterClientScriptBlock ("Flags",remarkRequiredFlag);						

			if(!Page.IsPostBack)
			{
				// operation id 
				string operationId = "" ;
				if (Request.QueryString["OP_ID"]!=null)
					operationId = Request.QueryString["OP_ID"].ToString();  				
				else
				{
					txtBusinessDate.Value =  oCDSLDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
					this.txtExecutionDate.Value  = oCDSLDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
				}
				cInterDepositoryInstruction oInstruction;
				oInstruction = new cInterDepositoryInstruction();
				BindTradeReason(operationId);
                //BindPaymentMode();
				fillValues();
				this.cmdRelease.Visible=false;
				this.cmdNext.Visible=false;

				UserManager oUsMngr = new UserManager();
				oUsMngr.dataConnection = this.oConn;
				oUsMngr.Initialize();
                if (operationId != null)
                    this.hdnOPMode.Value = operationId;
                else
                    this.hdnOPMode.Value = "ADD";


				switch(operationId)
				{
					case "MODIFY" :
					{
						string instId  = "";
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].Trim();  	

						string HasWarnings ="";
						if(Request.QueryString["HAS_WARNINGS"]!= null)
						{
							HasWarnings = Request.QueryString["HAS_WARNINGS"].ToString();  	
							this.hdnHasWarnings.Value = HasWarnings.Trim().ToString();
						}

						Trace.Warn("Inst_Id",instId);
						oInstruction.InstId =  instId ;
						this.cmdReloadValues.Text = "Reset";
						oInstruction.ConnCdsl = this.oConnCdsl;
						//oInstruction.Initialise();
						if (!oInstruction.Initialise())
						{							 
							Trace.Warn("in if condtiotion For Date Problem in Modify",oInstruction.GetLastError());
							lblMessage.Text = "Error in modify " + oInstruction.GetLastError();
							
							this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
							this.lblMessage.Text = "";
						}
						fillForm(ref oInstruction);
						this.txtInstId.Value = oInstruction.InstId.ToString();
						//this.txtInstId.Value = instId.ToString();
						this.pnlInstId.Visible = true;
						this.hdnLastModifiedOn.Value 	= oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");							
						this.cmdSaveCopy.Value = "Update";
						this.cmdSaveCopy.Attributes["accesskey"] = "U";  
						this.cmdSaveNew.Visible  = false;
						this.cmdClear.Visible = false;
						this.cmdRelease.Visible=true;
						this.cmdNext.Visible=true;
						this.cmdBack.Visible = true;
						this.cmdReloadValues.Visible = true;
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						this.cmdRelease.Visible = true;
						this.cmdNext.Visible=true;

						this.txtSlipNo.Disabled=true;
						this.txtSlipSeries.Disabled=true;
						this.txtSlipSrlNo.Disabled=true;

						if(oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.REJECTED_AT_BO ||oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.CANCELLED_AT_BO)
							this.BORej.Style["display"]="block";
						else if(oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.REJECTED_BY_CDS_IMPORT)
						{
							if(oInstruction.CdasRejReasonCode!=-1)
								this.CDASRej1.Style["display"]="block";
							if(oInstruction.CdasRejReasonCode2!=-1)
								this.CDASRej2.Style["display"]="block";
							if(oInstruction.CdasRejReasonCode3!=-1)
								this.CDASRej3.Style["display"]="block";
							if(oInstruction.CdasRejReasonCode4!=-1)
								this.CDASRej4.Style["display"]="block";
						}

						if(txtInstStatus.Value.Trim() != "Captured At BO".ToUpper())
						{
							cmdSaveCopy.Disabled=true;
						}

						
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
						if(txtInstStatus.Value.Trim().Equals("Released at BO".ToUpper()))
						{
							cmdRelease.Disabled=true;
						}	

						break ;
					}
					case "REFRESH_MODIFY" :
					{
						string instId  = "";
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString().Trim();  	
						Trace.Warn("Inst_Id",instId);
						oInstruction.InstId =  instId ;
						oInstruction.ConnCdsl = this.oConnCdsl;
						//oInstruction.Initialise();
						if (!oInstruction.Initialise())
						{
							Trace.Warn("in if: For Date Problem in REFRESH_MODIFY");
							lblMessage.Text = "Error " + oInstruction.GetLastError();
							this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
							this.lblMessage.Text = "";
						}
						fillForm(ref oInstruction);
						//this.txtInstId.Value = instId.ToString();
						this.txtInstId.Value = oInstruction.InstId.ToString();
						this.pnlInstId.Visible = true;
						this.hdnLastModifiedOn.Value 	= oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");							
						this.cmdSaveCopy.Value= "Update";
						this.cmdSaveCopy.Attributes["accesskey"] = "U";  
						this.cmdSaveNew.Visible  = false;
						this.cmdBack.Visible = false;
						this.cmdReloadValues.Visible = true;
						this.cmdReloadValues.Text = "Refresh";
						this.cmdOnlySave.Visible=false;
						this.cmdClear.Visible = true;
						this.cmdNew.Visible=true ;		
						this.txtSlipNo.Disabled=true;
						this.txtSlipSeries.Disabled=true;
						this.txtSlipSrlNo.Disabled=true;
						string sClientScript="";
						this.sMessage =  "Details Stored successfully, Instruction Code  is " + txtInstId.Value;
						sClientScript = "<SCRIPT>ShowMessage('"+sMessage +"')</SCRIPT>";
						this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);
						
						this.cmdNext.Visible=false;
						this.cmdRelease.Visible=false;

						this.cmdRelease.Visible  
							= oUsMngr.CheckUserAccessForOperation(this.sUserId, OperationManager.CDSL.RELEASE_INSTRUCTION );
						if(txtInstStatus.Value.Trim().Equals("Released at BO".ToUpper()))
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
						string instId  = "";
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].Trim();

						string HasWarnings ="";
						if(Request.QueryString["HAS_WARNINGS"]!= null)
						{
							HasWarnings = Request.QueryString["HAS_WARNINGS"].ToString();  	
							this.hdnHasWarnings.Value = HasWarnings.Trim().ToString();
						}

						Trace.Warn("Inst_Id",instId);
						oInstruction.InstId =  instId ;
						oInstruction.ConnCdsl = this.oConnCdsl;
						//oInstruction.Initialise();
						if (!oInstruction.Initialise())
						{
							Trace.Warn("in if: For Date Problem in REFRESH_MODIFY");
							lblMessage.Text = "Error " + oInstruction.GetLastError();
							this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
							this.lblMessage.Text = "";
						}
						fillForm(ref oInstruction);
						this.txtInstId.Value = instId;
						this.pnlInstId.Visible = true;
						this.cmdBack.Visible = true;												
						this.cmdClear.Visible = false;
						this.cmdRelease.Visible=false;
						this.cmdReloadValues.Visible = false;
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						if(oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.REJECTED_AT_BO || oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.CANCELLED_AT_BO)
							this.BORej.Style["display"]="block";
						else if(oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.REJECTED_BY_CDS_IMPORT)
						{
							if(oInstruction.CdasRejReasonCode!=-1)
								this.CDASRej1.Style["display"]="block";
							if(oInstruction.CdasRejReasonCode2!=-1)
								this.CDASRej2.Style["display"]="block";
							if(oInstruction.CdasRejReasonCode3!=-1)
								this.CDASRej3.Style["display"]="block";
							if(oInstruction.CdasRejReasonCode4!=-1)
								this.CDASRej4.Style["display"]="block";
						}
						this.cmdSaveNew.Visible = false;
						this.cmdSaveCopy.Visible = false;
						this.cmdClear.Visible = false;
						LockControls();

						this.cmdNext.Visible=true;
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
						if(txtInstStatus.Value.Trim().Equals("Released at BO".ToUpper())|| (txtInstStatus.Value.Trim().ToUpper().Equals("Rejected at BO".ToUpper())))
						{
							cmdRelease.Disabled=true;

							cmdCancel.Disabled=true;
							this.cmdSetRejectionReason.Disabled=true;
							cmdReject.Disabled=true;
						}	
						if(!((txtInstStatus.Value.Trim().ToUpper().Equals("CAPTURED AT BO")) || (txtInstStatus.Value.Trim().ToUpper().Equals("RELEASED AT BO"))|| (txtInstStatus.Value.Trim().ToUpper().Equals("PENDING FOR SECOND/HO AUTHORISATION"))|| (txtInstStatus.Value.Trim().ToUpper().Equals("MODIFIED AND RELEASED"))))
						{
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
						Trace.Warn("Inst_Id",instId);
						oInstruction.InstId =  instId ;
						oInstruction.ConnCdsl = this.oConnCdsl;
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						this.txtInstId.Value = instId;
						this.pnlInstId.Visible = true;
						this.cmdBack.Visible = true;												
						this.cmdClear.Visible = false;
						this.cmdReloadValues.Visible = true;
						this.cmdReloadValues.Text = "Reset";
						this.cmdRelease.Visible=true;
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						this.cmdSaveNew.Visible = false;
						this.cmdSaveCopy.Visible = false;
						this.cmdClear.Visible = false;
						LockControls();
						string sClientScript="";
						this.sMessage =  "Details Stored successfully, Instruction Code  is " + txtInstId.Value;
						sClientScript = "<SCRIPT>ShowMessage('"+sMessage +"')</SCRIPT>";
						this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);

//						UserManager oUsMngr = new UserManager();
//						oUsMngr.dataConnection = this.oConn;
//						oUsMngr.Initialize(); 	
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

						if(txtInstStatus.Value.Trim().Equals("Released at BO".ToUpper()))
						{
							cmdRelease.Disabled=true;

							//							
							cmdCancel.Disabled=true;
							this.cmdSetRejectionReason.Disabled=true;
							cmdReject.Disabled=true;
						}	

						break ;
					}
					case "ADD" :					
					{
						oInstruction.InstId =  "" ;
						txtBusinessDate.Value = oCDSLDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
						this.hdnLastModifiedOn.Value  = "";							
						this.txtInstId.Value = "" ; 
						this.pnlInstId.Visible = false;
						this.txtExecutionDate.Value=this.txtBusinessDate.Value ;  
						break;
					}
					default :
						this.cmdReloadValues.Visible  = false;						
						this.pnlInstId.Visible = false;
						txtBusinessDate.Value = oCDSLDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
						this.InstrDtls.Style["display"]="none";
						this.cmdNew.Visible=false;
						this.cmdRelease.Visible=false;
						this.cmdNext.Visible=false;
						this.cmdCancel.Visible=false;
						this.cmdReject.Visible=false;
						this.cmdSetRejectionReason.Visible=false;

                        if (StmpDutyIndicator == "0")
                            optDP.Checked = true;
                        else
                            optClient.Checked = true;
                        
                        
                        break;
				}

			}
			txtClientDPID.Value=oCDSLDPInfo.Id.ToString();
			
			
			
		}
        //Added by chandni
        private void BindPaymentMode()
        {
            int li_Cnt;
            DataTable dtPayment;
            InstructionMngr oInstrMng;
            oInstrMng = new InstructionMngr();
            oInstrMng.ConnCdsl = oConnCdsl;
            dtPayment = oInstrMng.GetPaymentMode();
            //lstTradeReason.Items.Clear();
            if (dtPayment != null)
            {
                li_Cnt = 0;
                while (li_Cnt < dtPayment.Rows.Count)
                {
                    ListItem lstPayment = new ListItem();
                    lstPayment.Text = dtPayment.Rows[li_Cnt]["DESCRIPTION"].ToString().Trim();
                    lstPayment.Value = dtPayment.Rows[li_Cnt]["PAYMENT_MODE"].ToString().Trim();
                    ddlPaymentMode.Items.Add(lstPayment);
                    li_Cnt++;
                }
            }
        }
        //End
        private void BindTradeReason(string operationId)
		{
			int li_Cnt;
			DataTable dtTrade;
			InstructionMngr oInstrMng;
			oInstrMng = new InstructionMngr();
			oInstrMng.ConnCdsl = oConnCdsl;
			dtTrade = oInstrMng.GetTradeReasons(operationId);
			//lstTradeReason.Items.Clear();
			if (dtTrade != null)
			{	
				li_Cnt = 0;
				while (li_Cnt <dtTrade.Rows.Count)
				{
					ListItem lstTrade = new ListItem();
					lstTrade.Text = dtTrade.Rows[li_Cnt]["DESCRIPTION"].ToString().Trim();
					lstTrade.Value = dtTrade.Rows[li_Cnt]["TRADE_CODE"].ToString().Trim();
					lstTradeReason.Items.Add(lstTrade);
					li_Cnt++;
				}
			}
			if (lstTradeReason.Items.FindByText("Others")!=null)
				lstTradeReason.Items.FindByText("Others").Selected = true; 
		}
		private void fillValues()
		{
			int li_Cnt;
			DataTable dtMkt;
			InstructionMngr oInstrMng;
			oInstrMng = new InstructionMngr();
			oInstrMng.ConnCdsl = oConnCdsl;
			if(strIsSettlPocketOn == "FALSE" )
			{
				dtMkt = oInstrMng.GetMarketTypes();
				if (dtMkt != null)
				{	
					li_Cnt = 0;
					while (li_Cnt < dtMkt.Rows.Count)
					{
						ListItem lstMkt = new ListItem();
						lstMkt.Text = dtMkt.Rows[li_Cnt]["DESCRIPTION"].ToString().Trim();
						lstMkt.Value = dtMkt.Rows[li_Cnt]["MARKET_TYPE_CODE"].ToString().Trim();
						lstTargetMarketType.Items.Add(lstMkt);
						li_Cnt++;
					}
				}
			}
			InstructionMngr.TargetDpDetails oTgtDpDtls = new InstructionMngr.TargetDpDetails();
			oTgtDpDtls = oInstrMng.getTargetDpDetails();
			if(oTgtDpDtls!=null)
			{
				txtTargetDepositoryID.Value=oTgtDpDtls.DpID;
				txtDepositoryName.Value=oTgtDpDtls.DpName;
			}
		}
		private void LockControls()
		{
			this.txtSlipSeries.Attributes["readonly"]  = "readonly";
			this.txtSlipNo.Attributes["readonly"]  = "readonly";
			this.cmdSearchSlipNo.Disabled = true;
			this.txtSlipSrlNo.Attributes["readonly"]  = "readonly";
			this.txtClientId.Attributes["readonly"]  = "readonly";
			this.cmdSearchClientId.Disabled=true;
			this.txtTargetDPID.Attributes["readonly"]  = "readonly";
			this.txtTargetClientID.Attributes["readonly"]  = "readonly";
			this.txtTargetCMBPID.Attributes["readonly"]  = "readonly";
			this.lstSourceExchangeId.Disabled =true;
			this.lstSourceMarketType.Disabled = true;
			this.txtSourceSettlementNo.Attributes["readonly"] = "readonly";
			this.cmdSearchSettlement.Disabled = true; 
			this.cmdSourceSettlementHelplist.Disabled = true;
 
			this.lstExchangeInfo.Disabled = true;  
			this.lstTargetMarketType.Disabled=true;
			this.txtTargetSettlementNo.Attributes["readonly"]  = "readonly";


			this.optBuy.Disabled=true;
			this.optSell.Disabled=true;
			this.txtISINNo.Attributes["readonly"]  = "readonly";
			this.cmdSearchISIN.Disabled = true;
			this.txtQuantity.Attributes["readonly"]  = "readonly";
			this.txtExecutionDate.Attributes["readonly"]  = "readonly";
			this.txtRemarks.Attributes["readonly"]  = "readonly";
			this.chkBillable.Disabled = true;
			this.chkFAX.Disabled = true;	
			this.txtInstPurpose.Attributes["readonly"]  = "readonly";
			this.txtInstConsideration.Attributes["readonly"]  = "readonly";
            this.cmdOffMarketTransfer.Disabled = true;

        }
		private void Page_Unload(object sender, System.EventArgs e)
		{
			oConnMngr.ReleaseDBConnection(); 
			oCdslConnMngr.ReleaseDBConnection(); 
		}
		private void Page_PreRender(object sender, System.EventArgs e)
		{
			if (bSessionExpired)
			{
				string sClientScript;
				sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
				this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);
			}
			if(bShowMessage)
			{
				string sClientScript;
				sClientScript = "<SCRIPT>ShowMessage('"+sMessage +"')</SCRIPT>";
				this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);
			}
		}
		private void fillForm(ref cInterDepositoryInstruction oInstruction)
		{
			string sDepoName;
			cISIN oISIN;
			oISIN=new cISIN();
			oISIN.ConnCdsl=this.oConnCdsl ;	
			CDSLBOMaster oBOMaster;	
			oBOMaster= new CDSLBOMaster();
			oBOMaster.ConnCdsl = this.oConnCdsl; 
			InstructionMngr oInstrMng = new InstructionMngr();
			oInstrMng.ConnCdsl = this.oConnCdsl; 
			oInstrMng.Initialize();
			this.txtInstId.Value =  oInstruction.InstId.ToString();
			this.lstTradeReason.Value=oInstruction.TradeCode.ToString();
			this.hdnlstTradeReasonold.Value= oInstruction.TradeCode.ToString();
            txtSlipSeries.Value  = oInstruction.SlipSeries.ToString().Trim();
			txtSlipNo.Value  = oInstruction.SlipNo.ToString().Trim();			
			txtBusinessDate.Value = oInstruction.BusinessDate.ToString("dd/MM/yyyy"); 
			if(oInstruction.SlipSrNo!=-1)
				txtSlipSrlNo.Value = oInstruction.SlipSrNo.ToString().Trim(); 
			if (oInstruction.InstNo!=-1)
				txtInstructionNo.Value = oInstruction.InstNo.ToString();
			txtInstStatus.Value= oInstrMng.getStatusDescription(Instruction.InstructionCodes.INTER_DEPOSITORY ,oInstruction.BoStatus).ToUpper();
			txtClientDPID.Value= oInstruction.ClientId.ToString().Trim().Substring(0,8);
			txtClientId.Value = oInstruction.ClientId.ToString().Trim().Substring(8,8);
			txtClientName.Value = oBOMaster.GetClientName(oInstruction.ClientId);
			txtSecondHolderName.Value = oBOMaster.GetSecondHolderName(oInstruction.ClientId);
			txtThirdHolderName.Value = oBOMaster.GetThirdHolderName(oInstruction.ClientId);
			txtTargetDepositoryID.Value=oInstruction.TargetDepositoryId;
			txtInstPurpose.Value = oInstruction.InstPurpose.ToString().Trim();
			txtInstConsideration.Value = oInstruction.InstConsideration.ToString().Trim();

            //Added by chandni
                ddlPaymentMode.Value = oInstruction.PaymentMode.ToString().Trim();
                txtBankAcctNo.Value = oInstruction.BankAccountNo.ToString().Trim();
                txtBankName.Value = oInstruction.BankName.ToString().Trim();
                txtBranchName.Value = oInstruction.BranchName.ToString().Trim();
                txtTransfereeName.Value = oInstruction.TransfereeName.ToString().Trim();
            if (oInstruction.DateOfIssue != DateTime.MinValue)
                txtDateofIssue.Value = oInstruction.DateOfIssue.ToString("dd/MM/yyyy");
            else
                txtDateofIssue.Value = "dd/mm/yyyy";
                txtChequeRefNo.Value = oInstruction.ChequeReferenceNo.ToString().Trim();
            //End

            sDepoName =oInstrMng.getDepositoryName(txtTargetDepositoryID.Value.ToString());
			if(sDepoName!=null) txtDepositoryName.Value=sDepoName;
			if(oInstruction.TargetDpId.ToString().Trim().Length!=0)
			{
				txtTargetDPID.Value=oInstruction.TargetDpId;
				txtTargetClientID.Value=oInstruction.TargetClientId.ToString();
			}
			if(strIsSettlPocketOn.Trim().ToUpper() == "FALSE" )
			{
				if(oInstruction.TargetSettlementNo.Trim().Length!=0)
				{
					txtTargetCMBPID.Value=oInstruction.TargetCmBpId;
					lstTargetMarketType.Value = oInstruction.TargetSettlementNo.ToString().Trim().Substring(0,2);
					txtTargetSettlementNo.Value = oInstruction.TargetSettlementNo.ToString().Trim().Substring(2,7);
					this.lstSourceExchangeId.Value = "-1";
					this.lstSourceMarketType.Value = "-1";
					this.txtSourceSettlementNo.Value = "";
					this.lstExchangeInfo.Value = "-1"; 
					
					//disable the the TargetDP and Client ID
					//txtTargetDPID.Attributes["readonly"]  = "readonly";
					//txtTargetClientID.Attributes["readonly"]  = "readonly";
					//End
				}
			}
			else
			{	
				txtTargetCMBPID.Value=oInstruction.TargetCmBpId;
				lstTargetMarketType.Value = oInstruction.TargetMarketType.ToString(); 
				txtTargetSettlementNo.Value = oInstruction.TargetSettlementNo.ToString(); 
				this.lstExchangeInfo.Value = oInstruction.TargetExchangeId.ToString();
 
				this.lstSourceExchangeId.Value = oInstruction.SourceExchangeId.ToString(); 
				this.lstSourceMarketType.Value = oInstruction.SourceMarketType.ToString();
				this.txtSourceSettlementNo.Value = oInstruction.SourceSettlementNo.ToString();	
			}

//////			else
//////			{
//////				txtTargetCMBPID.Attributes["readonly"]  = "readonly";
//////				txtTargetSettlementNo.Attributes["readonly"]  = "readonly";
//////				lstTargetMarketType.Disabled=true;
//////			}
			if(oInstruction.InstType=="B")
				optBuy.Checked=true;
			else if(oInstruction.InstType=="S")
				optSell.Checked=true;
			if(oInstruction.CashTransfer=="Y")
				optYes.Checked=true;
			else if(oInstruction.CashTransfer=="N")
				OptNo.Checked=true;
			else
				optNotReq.Checked=true;
			txtISINNo.Value = oInstruction.Isin.ToString().Trim();
			oISIN.Initialize(txtISINNo.Value.ToString());
			txtISINShortName.Value=oISIN.ISINShortName;
			txtQuantity.Value = oInstruction.Quantity.ToString().Trim() ;
			txtExecutionDate.Value = oInstruction.ExecutionDate.ToString("dd/MM/yyyy"); 
			txtRemarks.Value = oInstruction.Remarks.ToString().Trim();
            hdnRelationshipCode.Value= oInstruction.Remarks.ToString().Trim();

            if (oInstruction.IsBillable.Trim().ToUpper()=="Y")
				chkBillable.Checked =true;
			else
				chkBillable.Checked =false;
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
			if(oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.REJECTED_AT_BO || oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.CANCELLED_AT_BO )
			{
				DataTable oTblRej = new DataTable();
				oTblRej=oInstrMng.getBORejectionReasonDescription(Instruction.InstructionCodes.INTER_DEPOSITORY,oInstruction.RejReasonCode);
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
			//Get description for CDAS Rejection codes
			if(oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.REJECTED_BY_CDS_IMPORT)
			{
				if(oInstruction.CdasRejReasonCode!=-1)
					txtCDASRejReason1.Value=oInstrMng.getCDASRejectionReasonDescription(Instruction.InstructionCodes.INTER_DEPOSITORY,oInstruction.CdasRejReasonCode);
				if(oInstruction.CdasRejReasonCode2 !=-1)
					txtCDASRejReason2.Value=oInstrMng.getCDASRejectionReasonDescription(Instruction.InstructionCodes.INTER_DEPOSITORY,oInstruction.CdasRejReasonCode2);
				if(oInstruction.CdasRejReasonCode3!=-1)
					txtCDASRejReason3.Value=oInstrMng.getCDASRejectionReasonDescription(Instruction.InstructionCodes.INTER_DEPOSITORY,oInstruction.CdasRejReasonCode3);
				if(oInstruction.CdasRejReasonCode4!=-1)
					txtCDASRejReason4.Value=oInstrMng.getCDASRejectionReasonDescription(Instruction.InstructionCodes.INTER_DEPOSITORY,oInstruction.CdasRejReasonCode4);
			}
			hdnLastModifiedOn.Value = oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");
			//Get Fax indemnity status
			string sFaxStatus="";
			sFaxStatus=oBOMaster.getClientFaxIndemnityStatus(oInstruction.ClientId);
			if(sFaxStatus.Trim().Length!=0)
			{
				if(sFaxStatus.ToUpper()=="N")
					this.chkFAX.Checked=false;
				else
					this.chkFAX.Checked=true;
			}
			string selectedItems = "<script> "+"\n"+"var selectedExchange ;" + "\n"
				+ " selectedExchange = '" + oInstruction.TargetExchangeId.ToString() + "' ;" + "\n"
				+" var selectedMarket ; " + "\n"
				+ "selectedMarket ='"+ oInstruction.TargetMarketType.ToString() + "' ;" + "\n"
				+ "</script>" 
				+ "<script> "+"\n"+"var selectedSourceExchange ;" + "\n"
				+ " selectedSourceExchange = '" + oInstruction.SourceExchangeId.ToString()  + "' ;" + "\n"
				+" var selectedSourceMarket ; " + "\n"
				+ "selectedSourceMarket ='"+ oInstruction.SourceMarketType.ToString() + "' ;" + "\n"
				+ "</script>";
			this.RegisterClientScriptBlock("selectedItems", selectedItems);

            if (oInstruction.stamp_duty_payment_indicator == 0)
            {
                optDP.Checked = true;
            }
            else
            {
                optClient.Checked = true;
            }
            //End		
        }
		private void ClearControls(int SaveMode)
		{
			hdnSuppressWarnings.Value = "N"; 
			cmdConfirm.Visible=false;

			if(SaveMode!=SAVE_UPDATE)
			{	
				txtInstId.Value="";
				txtQuantity.Value="";
				txtISINNo.Value="";
				txtISINShortName.Value="";
				chkBillable.Checked=true;
			}
			if (SaveMode == SAVE_NEW)
			{
				eDPBOS.CDSL.DPInfo oCDSLDPInfo;
				CDSLBOMaster Bomstr  = new CDSLBOMaster();
				Bomstr.ConnCdsl = this.oConnCdsl;			
				oCDSLDPInfo=Bomstr.GetDPDetails();
				txtSlipSeries.Value="";
				txtSlipNo.Value="";
				txtSlipSrlNo.Value ="";
				txtClientId.Value="";
				txtClientName.Value="";
				txtSecondHolderName.Value="";
				txtThirdHolderName.Value="";
				txtTargetClientID.Value="";
				txtTargetCMBPID.Value="";
				txtTargetDPID.Value="";
				lstTradeReason.Value="0";
				
				this.txtExecutionDate.Value  = oCDSLDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
				this.txtBusinessDate.Value  = oCDSLDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
				
				lstTargetMarketType.Value="-1";
				txtTargetSettlementNo.Value="";
				
				lstExchangeInfo.Value = "-1";
				lstSourceExchangeId.Value = "-1";
				lstSourceMarketType.Value = "-1";
				txtSourceSettlementNo.Value ="";

				txtRemarks.Value="";
				txtEntryBy.Value="";
				txtAuthoBy.Value="";
				txtAuthoBy2.Value="";
				txtLastModifiedBy.Value="";

				this.txtSlipNo.Disabled=false;
				this.txtSlipSeries.Disabled=false;
				this.txtSlipSrlNo.Disabled=false;

				this.cmdSaveNew.Visible=true;
				this.cmdSaveCopy.Visible=true;
				this.cmdSaveCopy.Value="Save & Copy";
				this.cmdOnlySave.Visible=true;
				this.cmdReloadValues.Visible=false;
				this.cmdNew.Visible=false;
				this.InstrDtls.Style["display"]= "none";
				this.pnlInstId.Style["display"]= "none";
				this.txtInstId.Visible = false;
				hdnConfirm.Value="";
				this.TrConfirm.Style.Add("display", "none");				
				
			}
			else
			{
				if(this.cmdSaveCopy.Value.ToUpper()!="UPDATE")
				{
					hdnConfirm.Value="";
					this.TrConfirm.Style.Add("display", "none");
					InstructionMngr oInst= new InstructionMngr();
					oInst.ConnCdsl=this.oConnCdsl;
					oInst.Initialize();
					int slipsrNo = oInst.getBlankSlipSerialNo(Instruction.InstructionCodes.INTER_DEPOSITORY,txtSlipSeries.Value.ToString(),txtSlipNo.Value.ToString());
					if(slipsrNo!=0)
					{
						this.txtSlipSrlNo.Value=slipsrNo.ToString();
					}
					else
					{
						this.txtSlipSrlNo.Value="";
						lblMessage.Text=oInst.GetLastError();
					}
				}
			}
			string selectedItems = "<script> "+"\n"+"var selectedExchange ;" + "\n"
				+ " selectedExchange = null;" + "\n"
				+" var selectedMarket ; " + "\n"
				+ "selectedMarket =null ;" + "\n"
				+ "</script>" 
				+ "<script> "+"\n"+"var selectedSourceExchange ;" + "\n"
				+ " selectedSourceExchange = null;" + "\n"
				+" var selectedSourceMarket ; " + "\n"
				+ "selectedSourceMarket =null ;" + "\n"
				+ "</script>";
			this.RegisterClientScriptBlock("selectedItems", selectedItems);	
			
		}
		private bool SaveEntry(ref string InstId, cInterDepositoryInstruction oInterDp)
		{
			string sWarinings = "FALSE";
			string sSuppressWarnings = "N";
			if(hdnSuppressWarnings.Value.Trim()== "Y") 
				sSuppressWarnings = "TRUE";
			else
				sSuppressWarnings = "FALSE";

			System.Data.DataTable ErrTable = new DataTable();
			InstructionMngr oInstMangr;
			oInstMangr = new eDPBOS.CDSL.InstructionMngr();
			oInstMangr.ConnCdsl=oConnCdsl;
			
			string selectedItems = "<script> "+"\n"+"var selectedExchange ;" + "\n"
				+ " selectedExchange = '" + Request.Form["lstExchangeInfo"].ToString().Trim() + "' ;" + "\n"
				+" var selectedMarket ; " + "\n"
				+ "selectedMarket ='"+ Request.Form["lstTargetMarketType"].ToString().Trim() + "' ;" + "\n"
				+ "</script>" 
				+ "<script> "+"\n"+"var selectedSourceExchange ;" + "\n"
				+ " selectedSourceExchange = '" + Request.Form["lstSourceExchangeId"].ToString().Trim() + "' ;" + "\n"
				+" var selectedSourceMarket ; " + "\n"
				+ "selectedSourceMarket ='"+ Request.Form["lstSourceMarketType"].ToString().Trim() + "' ;" + "\n"
				+ "</script>";
			this.RegisterClientScriptBlock("selectedItems", selectedItems);	

			try
			{
				if(oInstMangr.addInterDepositoryInstruction(oInterDp,sSuppressWarnings, ref sWarinings,ref InstId,ref ErrTable))
				{
					hdnWarnings.Value = sWarinings;
					Trace.Warn("sWarinings : ["+ sWarinings + "]"); 
					if(sWarinings.Trim() == "TRUE")

						cmdConfirm.Visible = true;
					else
						cmdConfirm.Visible = false;

					Trace.Warn("Save Succ");

					this.lblMessage.Text ="Details Stored successfully, Instruction Code  is " + InstId;
					lblMessage.Text = "";
					this.sMessage =  "Details Stored successfully, Instruction Code  is " + InstId;
					this.bShowMessage = true;

					oInterDp.InstId = InstId;
					oInterDp.ConnCdsl = this.oConnCdsl;
					oInterDp.Initialise();
					fillForm(ref oInterDp);
					this.divErrors.InnerHtml="";
					this.divErrors.Style["display"] ="none"; 
					this.DivToggleErros.Style["display"] ="none"; 
					return true;
				}
				else
				{
					hdnWarnings.Value = sWarinings;
					Trace.Warn("sWarinings : ["+ sWarinings + "]"); 
					if(sWarinings.Trim() == "TRUE")
						cmdConfirm.Visible = true;
					else
						cmdConfirm.Visible = false;

					sMessage = "Error occured while saving record.";
					this.bShowMessage = true;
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
							if(strErrors.IndexOf("Selected Client Is Dormant And Has Not Performed Transactions Since Last 6 Months")!=-1)
							{
								hdnConfirm.Value="Selected Client Is Dormant And Has Not Performed Transactions Since Last 6 Months";
								this.TrConfirm.Style.Add("display", "block");
							}
							else
							{
								hdnConfirm.Value="";
								this.TrConfirm.Style.Add("display", "none");
							}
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
						}

					}
					if(oInstMangr.BOSException.Details != null)
					{
						Trace.Warn(oInstMangr.BOSException.Details.StackTrace.ToString() ) ;
					}
					this.lblMessage.Text = oInstMangr.GetLastError();
					return false;
				}
			}
			catch(Exception ex)
			{
				lblMessage.Text = oInstMangr.GetLastError() + "[" + ex.Message + "]";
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
			this.cmdReject.ServerClick += new System.EventHandler(this.cmdReject_ServerClick);
			this.cmdCancel.ServerClick += new System.EventHandler(this.cmdCancel_ServerClick);
			this.cmdRelease.ServerClick += new System.EventHandler(this.cmdRelease_ServerClick);
			this.cmdPrev.ServerClick += new System.EventHandler(this.cmdNext_ServerClick);
			this.cmdNext.ServerClick += new System.EventHandler(this.cmdNext_ServerClick);
			this.cmdNew.ServerClick += new System.EventHandler(this.cmdNew_ServerClick);
			this.cmdOnlySave.ServerClick += new System.EventHandler(this.cmdOnlySave_ServerClick);
			this.cmdSaveNew.ServerClick += new System.EventHandler(this.cmdSaveNew_ServerClick);
			this.cmdSaveCopy.ServerClick += new System.EventHandler(this.cmdSaveCopy_ServerClick);
			this.cmdConfirm.ServerClick += new System.EventHandler(this.cmdConfirm_ServerClick);
			this.cmdClear.ServerClick += new System.EventHandler(this.cmdClear_ServerClick);
			this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);
			this.PreRender += new System.EventHandler(this.Page_PreRender);

		}
		#endregion

		private void cmdSaveNew_ServerClick(object sender, System.EventArgs e)
		{
			
			if (bSessionExpired) return;
			hdnOPMode.Value="SAVE_NEW";
			string sInstId="";
			cInterDepositoryInstruction oInterDp = new cInterDepositoryInstruction();
			Trace.Write("call init");
			if(InitInterDP(ref oInterDp) == false)
			{
				return ;
			}
			
			oInterDp.InstId ="";			
			if(SaveEntry(ref sInstId, oInterDp))
				ClearControls(SAVE_NEW);
		}

		private bool InitInterDP(ref cInterDepositoryInstruction oInterDp)
		{
			try
			{
				System.IFormatProvider format =	new System.Globalization.CultureInfo("en-GB", true);
				oInterDp.InstCode = Instruction.InstructionCodes.INTER_DEPOSITORY;
				oInterDp.SlipSeries = txtSlipSeries.Value.ToString().Trim();
				oInterDp.SlipNo = txtSlipNo.Value.ToString().Trim();
				oInterDp.SlipSrNo = System.Int32.Parse(txtSlipSrlNo.Value.ToString().Trim());
				oInterDp.BusinessDate = DateTime.Parse(this.txtBusinessDate.Value.ToString(),format);//System.DateTime.Parse(txtBusinessDate.Value);
				oInterDp.ClientId= System.Int64.Parse(this.txtClientDPID.Value.ToString() + this.txtClientId.Value.ToString().Trim());
				oInterDp.TargetDepositoryId = this.txtTargetDepositoryID.Value.ToString();
				oInterDp.InstPurpose = this.txtInstPurpose.Value.ToString().Trim();
				oInterDp.InstConsideration = this.txtInstConsideration.Value.ToString().Trim();
				oInterDp.TradeCode=System.Int32.Parse(lstTradeReason.Value.ToString());
                //Added by chandni
                //if (oInterDp.TradeCode == 2)
                //{
                    if(System.Int32.Parse(ddlPaymentMode.Value.ToString()) != 0) 
                        oInterDp.PaymentMode = System.Int32.Parse(ddlPaymentMode.Value.ToString());
                    else
                        oInterDp.PaymentMode = 0;

                    oInterDp.BankAccountNo = txtBankAcctNo.Value.ToString().Trim();
                    oInterDp.BankName = txtBankName.Value.ToString().Trim();
                    oInterDp.BranchName = txtBranchName.Value.ToString().Trim();
                    oInterDp.TransfereeName = txtTransfereeName.Value.ToString().Trim();
                    oInterDp.ChequeReferenceNo = txtChequeRefNo.Value.ToString().Trim();
                    if (txtDateofIssue.Value.ToString() != "dd/mm/yyyy")
                        oInterDp.DateOfIssue = DateTime.Parse(txtDateofIssue.Value.ToString(), format);
                    else
                        oInterDp.DateOfIssue = System.DateTime.MinValue;
                //}
                //else
                //{
                //    oInterDp.PaymentMode = 0;
                //    oInterDp.BankAccountNo = "";
                //    oInterDp.BankName = "";
                //    oInterDp.BranchName = "";
                //    oInterDp.TransfereeName = "";
                //    oInterDp.ChequeReferenceNo = "";
                //    oInterDp.DateOfIssue = System.DateTime.MinValue;
                //}
                //End

                //--Optional
                if (strIsSettlPocketOn.Trim().ToUpper() == "FALSE" )
				{
					if(this.txtTargetDPID.Value.ToString().Trim().Length!=0)
					{
						oInterDp.TargetDpId=this.txtTargetDPID.Value.ToString();
						oInterDp.TargetClientId=System.Int32.Parse(this.txtTargetClientID.Value.ToString());
					}
					else
					{
						oInterDp.TargetCmBpId=this.txtTargetCMBPID.Value.ToString();
						oInterDp.TargetSettlementNo=(this.lstTargetMarketType.Value.ToString() + this.txtTargetSettlementNo.Value.ToString());
					}
					
					oInterDp.TargetMarketType = -1;
					oInterDp.TargetExchangeId  = int.Parse(this.lstExchangeInfo.Value.ToString());

					oInterDp.SourceExchangeId = int.Parse(this.lstSourceExchangeId.Value.ToString());
					oInterDp.SourceMarketType = int.Parse(this.lstSourceMarketType.Value.ToString());
					oInterDp.SourceSettlementNo = this.txtSourceSettlementNo.Value.ToString();
				}
				else
				{
					oInterDp.TargetDpId=this.txtTargetDPID.Value.ToString();
					if(this.txtTargetClientID.Value.ToString().Trim() == "")
						oInterDp.TargetClientId=0;
					else
						oInterDp.TargetClientId=System.Int32.Parse(this.txtTargetClientID.Value.ToString());
					oInterDp.TargetCmBpId=this.txtTargetCMBPID.Value.ToString();
						oInterDp.TargetSettlementNo= this.txtTargetSettlementNo.Value.ToString();
					
					oInterDp.TargetMarketType = int.Parse(Request.Form["lstTargetMarketType"].ToString());
					oInterDp.TargetExchangeId  = int.Parse(Request.Form["lstExchangeInfo"].ToString());

					oInterDp.SourceExchangeId = int.Parse(Request.Form["lstSourceExchangeId"].ToString());
					oInterDp.SourceMarketType = int.Parse(Request.Form["lstSourceMarketType"].ToString());
					oInterDp.SourceSettlementNo = this.txtSourceSettlementNo.Value.ToString();


				}

				//--End Optional
				Trace.Write("1");
				if(optBuy.Checked==true)
					oInterDp.InstType="B";
				else
					oInterDp.InstType="S";
				if(optYes.Checked==true)
					oInterDp.CashTransfer="Y";
				else if(OptNo.Checked==true)
					oInterDp.CashTransfer="N";
				else
					oInterDp.CashTransfer="X";
				oInterDp.Isin= txtISINNo.Value.ToString().Trim();
				oInterDp.Quantity=System.Decimal.Parse(this.txtQuantity.Value.ToString());
				oInterDp.ExecutionDate = DateTime.Parse(this.txtExecutionDate.Value.ToString(),format);
				if(this.chkBillable.Checked == true )
					oInterDp.IsBillable = "Y" ;
				else
					oInterDp.IsBillable = "N";
				//oInterDp.Remarks = txtRemarks.Value.ToString().Trim();
                if (lstTradeReason.Value == "31")
                    oInterDp.Remarks = hdnRelationshipCode.Value;
                else
                    oInterDp.Remarks = txtRemarks.Value.ToString().Trim();
                oInterDp.EntryBy =sUserId;
				oInterDp.LastModifiedBy =sUserId;
				oInterDp.EntryOn = System.DateTime.Now; 
				if(this.cmdSaveCopy.Value=="Update")
				{ 
					oInterDp.LastModifiedOn = System.DateTime.Parse(hdnLastModifiedOn.Value.ToString()); 
				}
                if (optDP.Checked)
                {
                    oInterDp.stamp_duty_payment_indicator = Convert.ToInt32(optDP.Value);
                }
                else
                {
                    oInterDp.stamp_duty_payment_indicator = Convert.ToInt32(optClient.Value);
                }
                return true;
			}
			catch(Exception ex)
			{
				this.lblMessage.Text = ex.Message;
				return false;
			}
		}
		private void cmdBack_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;			
           // Server.Transfer("INST_Search.aspx");
			Response.Redirect("INST_Search.aspx");
		}

		private void cmdReloadValues_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			if(cmdReloadValues.Text.ToUpper()=="REFRESH")
				Server.Transfer("INST_InterDP.aspx?INST_ID="+ this.txtInstId.Value + "&OP_ID=REFRESH_MODIFY") ;
			else
				Server.Transfer("INST_InterDP.aspx?INST_ID="+ this.txtInstId.Value + "&OP_ID=MODIFY") ;
		}
		private void cmdSaveCopy_ServerClick(object sender, System.EventArgs e)
		{
			string sInstId="";
			hdnOPMode.Value="SAVE_COPY";
			cInterDepositoryInstruction oInterDp = new cInterDepositoryInstruction();
			if(InitInterDP(ref oInterDp)== false)
			{
				return;
			}
			//lblMessage.Text = oInterDp.LastModifiedOn.ToString(); 
			if(this.cmdSaveCopy.Value=="Update") 
				oInterDp.InstId  = this.txtInstId.Value;
			else
				oInterDp.InstId ="";
			Trace.Warn("Save Entry called"); 
			if(SaveEntry(ref sInstId, oInterDp))
			{
				Trace.Warn("Record Saved"); 
				if(this.cmdSaveCopy.Value=="Update") 
					ClearControls(SAVE_UPDATE);
				else
				{
					ClearControls(SAVE_COPY);
					this.txtEntryBy.Value="";
					this.txtAuthoBy.Value="";
					this.txtAuthoBy2.Value="";
					this.txtLastModifiedBy.Value="";
				}
				
			}
			else
			{
				lblMessage.Text = oInterDp.GetLastError();
			}
		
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
			this.txtSlipNo.Disabled=false;
			this.txtSlipSeries.Disabled=false;
			this.txtSlipSrlNo.Disabled=false;
			this.InstrDtls.Style["display"]="none";
			this.pnlInstId.Visible = false;
			this.divErrors.Style["display"]="none";
			this.DivToggleErros.Style["display"]="none";
			InstructionMngr oInst= new InstructionMngr();
			oInst.ConnCdsl=this.oConnCdsl;
			oInst.Initialize();
			int slipsrNo = oInst.getBlankSlipSerialNo(Instruction.InstructionCodes.INTER_DEPOSITORY,txtSlipSeries.Value.ToString(),txtSlipNo.Value.ToString());
			if(slipsrNo!=0)
			{
				this.txtSlipSrlNo.Value=slipsrNo.ToString();
			}
			else
			{
				this.txtSlipSrlNo.Value="";
				lblMessage.Text=oInst.GetLastError();
			}
			string selectedItems = "<script> "+"\n"+"var selectedExchange ;" + "\n"
				+ " selectedExchange = '" + Request.Form["lstExchangeInfo"].ToString().Trim() + "' ;" + "\n"
				+" var selectedMarket ; " + "\n"
				+ "selectedMarket ='"+ Request.Form["lstTargetMarketType"].ToString().Trim() + "' ;" + "\n"
				+ "</script>" 
				+ "<script> "+"\n"+"var selectedSourceExchange ;" + "\n"
				+ " selectedSourceExchange = '" + Request.Form["lstSourceExchangeId"].ToString().Trim() + "' ;" + "\n"
				+" var selectedSourceMarket ; " + "\n"
				+ "selectedSourceMarket ='"+ Request.Form["lstSourceMarketType"].ToString().Trim() + "' ;" + "\n"
				+ "</script>";
			this.RegisterClientScriptBlock("selectedItems", selectedItems);	
		}

		private void cmdOnlySave_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			hdnOPMode.Value="SAVE_UPDATE";
			string sInstId="";
			this.cmdReloadValues.Text = "Refresh";
			cInterDepositoryInstruction oInterDp = new cInterDepositoryInstruction();
			if(!InitInterDP(ref oInterDp))
				return ;
			oInterDp.InstId ="";			
			if(!SaveEntry(ref sInstId, oInterDp))
				return;
			this.txtInstId.Value=sInstId;
			oInterDp.InstId=sInstId;
			Server.Transfer("INST_InterDP.aspx?INST_ID="+ this.txtInstId.Value + "&OP_ID=REFRESH_MODIFY");
		}

		private void cmdNext_ServerClick(object sender, System.EventArgs e)
		{
			eDPBOS.CDSL.InstructionMngr oInstMangr;

			oInstMangr = new eDPBOS.CDSL.InstructionMngr();
			oInstMangr.DataConnection = this.oConnCdsl ;
			oInstMangr.Initialize();
			string nextInstId = hdnNextInstId.Value.ToString().Trim();//oInstMangr.GetNextInstruction("A",txtInstId.Value);
			Trace.Warn("INSTID",nextInstId);
			string opId = "" ;
			if(nextInstId.Equals("-1"))
			{
				string nextRecInfo;
				//modified Date: 01-12-05 By: Jigar
				// Change: Changing alert(msg) to ShowErrorForNoNextRecord()
				//nextRecInfo = "<SCRIPT>alert(msg);</SCRIPT>";
				nextRecInfo = "<SCRIPT>ShowErrorForNoNextRecord();</SCRIPT>";
				this.RegisterClientScriptBlock("Next Info Record",nextRecInfo);
				this.lblMessage.Text = "No Records To Show";
				if (Request.QueryString["OP_ID"]!=null)
					opId = Request.QueryString["OP_ID"].ToString();  				

				Trace.Warn("OPID",opId);
				Server.Transfer("INST_InterDP.aspx?INST_ID="+ txtInstId.Value.ToString().Trim()  + "&OP_ID="+opId) ;
			}
			else
			{
				try
				{
					
					if (Request.QueryString["OP_ID"]!=null)
						opId = Request.QueryString["OP_ID"].ToString();  				

					Trace.Warn("OPID",opId);	
					Server.Transfer("INST_InterDP.aspx?INST_ID="+ nextInstId + "&OP_ID="+opId) ;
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
			/*
			string nextInstId = hdnNextInstId.Value.ToString().Trim();// oInstMangr.GetNextInstruction("A",txtInstId.Value);
			this.RegisterClientScriptBlock("adsf","<script>alert('"+nextInstId+"');</script>");
			Trace.Warn("INSTID",nextInstId);
			if(nextInstId.Equals("-1"))
			{
				string nextRecInfo;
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

					Trace.Warn("OPID",opId);	
					Server.Transfer("INST_InterDP.aspx?INST_ID="+ nextInstId + "&OP_ID="+opId) ;			 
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
			}*/

			
		}

		private void cmdConfirm_ServerClick(object sender, System.EventArgs e)
		{
			if(hdnConfirm.Value=="Selected Client Is Dormant And Has Not Performed Transactions Since Last 6 Months" && ChkConfirm.Checked==false)
			{
				this.lblMessage.Text ="Client is dormant, please confirm followup done with client, by selecting confirmation checkbox on instruction form.";
				this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
				return;
			}
			hdnSuppressWarnings.Value = "Y"; 
			
			if(hdnOPMode.Value=="SAVE_UPDATE")
				cmdOnlySave_ServerClick(sender, e); //save update
			if(hdnOPMode.Value=="SAVE_COPY")
				cmdSaveCopy_ServerClick(sender,e); // save copy
			if(hdnOPMode.Value=="SAVE_NEW")
				cmdSaveNew_ServerClick(sender,e); // save new

			//cmdOnlySave_ServerClick(sender, e);
		}

		private void cmdReject_ServerClick(object sender, System.EventArgs e)
		{
            this.cmdNext_ServerClick(sender,e);		
		}

		private void cmdCancel_ServerClick(object sender, System.EventArgs e)
		{
			this.cmdNext_ServerClick(sender,e);
		}

		private void cmdRelease_ServerClick(object sender, System.EventArgs e)
		{
			this.cmdNext_ServerClick(sender,e);
		}

		private void cmdPrev_ServerClick(object sender, System.EventArgs e)
		{
			InstructionMngr oInstMangr;
			oInstMangr = new eDPBOS.CDSL.InstructionMngr();
			oInstMangr.DataConnection=this.oConnCdsl;
			oInstMangr.Initialize();
			string nextInstId = hdnNextInstId.Value.ToString().Trim();//oInstMangr.GetNextInstruction("A",txtInstId.Value);
			Trace.Warn("INSTID",nextInstId);
			if(nextInstId.Equals("-1"))
			{
				string nextRecInfo;
				
				nextRecInfo = "<SCRIPT>ShowErrorForNoNextRecord();</SCRIPT>";
				this.RegisterClientScriptBlock("Next Info Record",nextRecInfo);
				this.lblMessage.Text = "No Records To Show";
			}
			else
			{
				
				string opId = "" ;
				if (Request.QueryString["OP_ID"]!=null)
					opId = Request.QueryString["OP_ID"].ToString();  				

				Trace.Warn("OPID",opId);	
				Server.Transfer("INST_InterDP.aspx?INST_ID="+ nextInstId + "&OP_ID="+opId) ;
			}
			
			
		}

		private void cmdClear_ServerClick(object sender, System.EventArgs e)
		{
			ClearControls(SAVE_NEW);
            txtSlipSrlNo.Value="1";
		}

		
	
	}
}
