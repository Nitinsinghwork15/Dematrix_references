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
using eDPBOS.CDSL;

namespace eDPBOS.CDSL 
{
	/// <summary>
	/// Summary description for INST_OffMkt.
	/// </summary>
	public class INST_OffMkt : System.Web.UI.Page
	{
		protected System.Web.UI.WebControls.Label lblMessage;
		protected System.Web.UI.WebControls.Button cmdBack;
		protected System.Web.UI.WebControls.Button cmdReloadValues;
		protected System.Web.UI.HtmlControls.HtmlForm OnMarketInstruction;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipNo;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchSlipNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSrlNo;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchClient;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientName;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchSettlement;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRemarks;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnLastModifiedOn;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkBillable;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFAX;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveNew;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveCopy;
		protected System.Web.UI.HtmlControls.HtmlGenericControl DivToggleErros;
		protected System.Web.UI.HtmlControls.HtmlGenericControl s1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtISINNo;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchISIN;
		protected System.Web.UI.HtmlControls.HtmlInputText txtISINShortName;
        protected System.Web.UI.HtmlControls.HtmlButton cmdOffMarketTransfer;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optSell;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optBuy;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTargetClientID;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchTargetClientID;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTargetDPID;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTargetDPName;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optYes;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton OptNo;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optNotReq;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstructionNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstStatus;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTargetClientName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientDPID;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchTargetDpId;
		protected System.Web.UI.HtmlControls.HtmlGenericControl divErrors;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRelationshipCode;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optDP;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optClient;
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
		private bool bSessionExpired = false ;
		private bool bShowMessage  = false ;		
		private string sMessage = "";
		protected System.Web.UI.HtmlControls.HtmlTableRow InstrDtls;
		protected System.Web.UI.HtmlControls.HtmlTableRow TradeID;
		protected System.Web.UI.HtmlControls.HtmlSelect lstTradeReason;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTradeId;
		protected System.Web.UI.HtmlControls.HtmlForm OffMarketInstruction;
		protected System.Web.UI.HtmlControls.HtmlInputText txtExecutionDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBusinessDate;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdClear;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnExchangeId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCDASRejReason1;
		protected System.Web.UI.HtmlControls.HtmlTableRow BORej;
		protected System.Web.UI.HtmlControls.HtmlTableRow CDASRej1;
		protected System.Web.UI.HtmlControls.HtmlTextArea txtBORejReason;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTargetClientDPID;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdNew;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdOnlySave;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSeries;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstId;
		protected System.Web.UI.HtmlControls.HtmlGenericControl pnlInstId;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdRelease;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdNext;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSuppressWarnings;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnWarnings;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdConfirm;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNextInstId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejectionCode;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdCancel;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdReject;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSetRejectionReason;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdPrev;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstCategory;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstType;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchBranchCode;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchInstIdNumeric;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHasWarnings;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSecondHolderName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtThirdHolderName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSettlementNo1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtEntryBy;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAuthoBy;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAuthoBy2;
		protected System.Web.UI.HtmlControls.HtmlInputText txtLastModifiedBy;
		protected System.Web.UI.HtmlControls.HtmlSelect lstExchangeInfo;
		protected System.Web.UI.HtmlControls.HtmlSelect lstMarketType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnOPMode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnlstTradeReasonold;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnIsSettlementPockectOn;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstPurpose;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstConsideration;
		protected System.Web.UI.HtmlControls.HtmlButton cmdInstPurposeHelp;
		protected System.Web.UI.HtmlControls.HtmlSelect lstSourceExchangeId;
		protected System.Web.UI.HtmlControls.HtmlSelect lstSourceMarketType;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSourceSettlementHelplist;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSourceSettlementNo;
		private string sUserId="";
		protected System.Web.UI.HtmlControls.HtmlGenericControl lblTitle;
		protected System.Web.UI.WebControls.CheckBox ChkConfirm;
		protected System.Web.UI.HtmlControls.HtmlTableRow TrConfirm;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnConfirm;
        //Added by chandni
        protected System.Web.UI.HtmlControls.HtmlInputText txtBankAcctNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtBankName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtBranchName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTransfereeName;
        protected System.Web.UI.HtmlControls.HtmlInputText txtDateofIssue;
        protected System.Web.UI.HtmlControls.HtmlInputText txtChequeRefNo;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlPaymentMode;

        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnStampDutyRate;
        //End
        string strIsSettlPocketOn ="";
        string StmpDutyIndicator = "";
        //---- User defined END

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
			sUserId = oUser.UserID.ToString().Trim();		
		
			Trace.Warn("hdnWarnings.Value : [" + hdnWarnings.Value + "]");

			if(hdnWarnings.Value.Trim() == "TRUE")
				cmdConfirm.Visible = true;
			else
				cmdConfirm.Visible = false;


			eDPBOS.CDSL.InstructionMngr oInstructionMngr;
			oInstructionMngr = new eDPBOS.CDSL.InstructionMngr();   
			oInstructionMngr.ConnCdsl= oConnCdsl;
			oInstructionMngr.Initialize();
			eDPBOS.CDSL.DPInfo oCDSLDPInfo;
			
			/// Throws variable , a flag to client side 
			/// used to check if auto fill of remark is required 
			CDSLBOMaster Bomstr  = new CDSLBOMaster();
			
			Bomstr.ConnCdsl = this.oConnCdsl;	
			strIsSettlPocketOn =	Bomstr.IsSettlementPocketOn();
            StmpDutyIndicator = Bomstr.getKeyValue("Stamp_Duty_Payment_Indicator");
            eDPBOS.BOMaster CoreBoMst = new eDPBOS.BOMaster();
            CoreBoMst.DataConnection = this.oConn;
            hdnStampDutyRate.Value = CoreBoMst.getKeyValue("Stamp_Duty_Rate").ToString();

            //hdnIsSettlementPockectOn.Value = strIsSettlPocketOn;
            oCDSLDPInfo =Bomstr.GetDPDetails();
			string remarkRequiredFlag= "";
			remarkRequiredFlag  ="<script> \n" ;
			remarkRequiredFlag += "var remarkRequiredFlag " + "\n" ;
			remarkRequiredFlag += "remarkRequiredFlag  = 'Y' "+ "\n" ;
			remarkRequiredFlag += "</script>" ;
			if (Bomstr.IsStingInRemarkRequired(Instruction.InstructionCodes.OFF_MARKET))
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
					this.txtExecutionDate.Value = txtBusinessDate.Value;
				}
				fillValues(operationId);
                //BindPaymentMode();
                cOffMarketInstruction oInstruction;
				oInstruction = new cOffMarketInstruction();
				oInstruction.IsSettlementPocketOn = strIsSettlPocketOn;    
				UserManager oUsMngr = new UserManager();
				oUsMngr.dataConnection = this.oConn;
				oUsMngr.Initialize();
                if (operationId != null)
                    this.hdnOPMode.Value = operationId;
                else
                    this.hdnOPMode.Value = "ADD";
                hdnSuppressWarnings.Value = "N";
				switch(operationId)
				{
					case "MODIFY" :
					{
						string instId  = "";
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString().Trim();  	
						string HasWarnings ="";
						if(Request.QueryString["HAS_WARNINGS"]!= null)
						{
							HasWarnings = Request.QueryString["HAS_WARNINGS"].ToString();  	
							this.hdnHasWarnings.Value = HasWarnings.Trim().ToString();
						}

						oInstruction.InstId =  instId ;
						oInstruction.ConnCdsl = this.oConnCdsl;
						oInstruction.IsSettlementPocketOn = strIsSettlPocketOn; 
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
						this.InstrDtls.Style["display"]="inline";
						this.hdnLastModifiedOn.Value 	= oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");							
						this.cmdSaveCopy.Value= "Update";
						this.cmdSaveCopy.Attributes["accesskey"] = "U";  
						this.cmdSaveNew.Visible  = false;
						this.cmdClear.Visible = false;
						
						this.cmdNext.Visible=true;
						this.cmdBack.Visible = true;
						this.cmdReloadValues.Visible = true;
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						
						this.txtSlipNo.Disabled=true;
						this.txtSlipSeries.Disabled=true;
						this.txtSlipSrlNo.Disabled=true;

						if(oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.REJECTED_AT_BO || oInstruction.BoStatus== (int)InstructionMngr.InstructionStatusCodes.CANCELLED_AT_BO)
							this.BORej.Style["display"]="block";
						else if(oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.REJECTED_BY_CDS_IMPORT)
						{
							if(oInstruction.CdasRejReasonCode!=-1)
								this.CDASRej1.Style["display"]="block";
						}
						if(txtInstStatus.Value.Trim() != "Captured At BO".ToUpper())
						{
							cmdSaveCopy.Disabled=true;
						}

						this.cmdNext.Visible=true;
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
						oInstruction.InstId =  instId ;
						this.pnlInstId.Visible = true;
						oInstruction.ConnCdsl = this.oConnCdsl;
						oInstruction.IsSettlementPocketOn = strIsSettlPocketOn;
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
						this.pnlInstId.Visible = true;
						this.hdnLastModifiedOn.Value 	= oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");							
						this.cmdSaveCopy.Value= "Update";
						this.cmdSaveCopy.Attributes["accesskey"] = "U";  
						this.cmdSaveNew.Visible  = false;
						this.cmdBack.Visible = false;
						this.cmdReloadValues.Visible = true;
						this.cmdReloadValues.Text = "Refresh";
						this.cmdNext.Visible=true;
						this.cmdOnlySave.Visible=false;
						this.cmdClear.Visible = true;
						this.cmdNew.Visible=true;
						this.txtSlipNo.Disabled=true;
						this.txtSlipSeries.Disabled=true;
						this.txtSlipSrlNo.Disabled=true;
						this.lblMessage.Text ="Details Stored successfully, Instruction Code  is " + instId;
						this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
						this.lblMessage.Text = "";
						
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
							instId = Request.QueryString["INST_ID"].ToString();  							
						oInstruction.InstId =  instId ;
						//Added by jigar on 11-May
						// Reason: to display warning when user clicks on Release Button.
						string HasWarnings ="";
						if(Request.QueryString["HAS_WARNINGS"]!= null)
						{
							HasWarnings = Request.QueryString["HAS_WARNINGS"].ToString();  	
							this.hdnHasWarnings.Value = HasWarnings.Trim().ToString();
						}
						//end		
						this.pnlInstId.Visible = true;
						this.InstrDtls.Style["display"]= "inline";
						oInstruction.ConnCdsl = this.oConnCdsl;
						oInstruction.IsSettlementPocketOn = strIsSettlPocketOn;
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
						this.cmdBack.Visible = true;												
						this.cmdRelease.Visible=false;
						this.cmdClear.Visible = false;
						this.cmdNext.Visible=true;
						this.cmdReloadValues.Visible = false;
						if(oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.REJECTED_AT_BO || oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.CANCELLED_AT_BO)
							this.BORej.Style["display"]="block";
						else if(oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.REJECTED_BY_CDS_IMPORT)
						{
							if(oInstruction.CdasRejReasonCode!=-1)
								this.CDASRej1.Style["display"]="block";
						}
						this.cmdSaveNew.Visible = false;
						this.cmdSaveCopy.Visible = false;
						this.cmdClear.Visible = false;
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						LockControls();
				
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
						oInstruction.InstId =  instId ;
						this.pnlInstId.Visible = true;
						this.InstrDtls.Style["display"]="inline";
						oInstruction.ConnCdsl = this.oConnCdsl;
						oInstruction.IsSettlementPocketOn = strIsSettlPocketOn;
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						this.txtInstId.Value = instId;
						this.pnlInstId.Visible = true;
						this.cmdBack.Visible = false;												
						this.cmdReloadValues.Visible = true;
						this.cmdReloadValues.Text = "Refresh";
						this.cmdSaveNew.Visible = false;
						this.cmdRelease.Visible=false;
						this.cmdSaveCopy.Visible = false;
						this.cmdClear.Visible = false;
						this.cmdOnlySave.Visible=false;
						this.cmdClear.Visible = true;
						this.cmdNew.Visible=true;
						this.cmdNext.Visible=true;
						LockControls();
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

							
							cmdCancel.Disabled=true;
							this.cmdSetRejectionReason.Disabled=true;
							cmdReject.Disabled=true;
						}
						break ;
					}
					case "ADD" :					
					{
						oInstruction.InstId =  "" ;
						this.hdnLastModifiedOn.Value  = "";							
						this.txtInstId.Value = "" ; 
						this.pnlInstId.Visible = false;
						break;
					}
					default :
						this.cmdReloadValues.Visible  = false;						
						txtBusinessDate.Value = oCDSLDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
						this.InstrDtls.Style["display"]="none";
						this.TradeID.Style["display"]="none";
						this.cmdNew.Visible=false;
						
						this.pnlInstId.Visible = false;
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
        private void fillValues(string operationId)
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
		private void LockControls()
		{
			this.txtSlipSeries.Disabled = true;
			this.txtSlipNo.Disabled = true;
			this.cmdSearchSlipNo.Disabled = true;
			this.txtSlipSrlNo.Disabled=true;
			this.txtClientId.Disabled=true;
			this.cmdSearchClient.Disabled=true;
			this.txtTargetClientID.Disabled=true;
			this.cmdSearchTargetClientID.Disabled=true;
			this.txtTargetDPID.Disabled=true;
			this.cmdSearchTargetDpId.Disabled=true;
			this.lstTradeReason.Disabled=true;
			this.optBuy.Disabled=true;
			this.optSell.Disabled=true;
			this.lstSourceExchangeId.Disabled = true;
			this.lstSourceMarketType.Disabled = true;
			this.txtSourceSettlementNo.Disabled = true;
 
			//this.txtSettlementNo.Disabled=true;
			this.lstExchangeInfo.Disabled=true;
			this.lstMarketType.Disabled=true;
			this.txtSettlementNo1.Disabled=true;
			this.txtISINNo.Disabled = true;
			this.cmdSearchISIN.Disabled = true;
			this.txtQuantity.Disabled=true;
			this.txtRemarks.Disabled=true;
			this.chkBillable.Disabled = true;
			this.chkFAX.Disabled = true;		
			this.txtExecutionDate.Disabled = true;
			this.cmdSearchSettlement.Disabled=true;
			this.txtInstPurpose.Disabled = true;
			this.txtInstConsideration.Disabled=true;
            this.cmdOffMarketTransfer.Disabled = true;
            this.cmdInstPurposeHelp.Disabled = true;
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
		private void fillForm(ref cOffMarketInstruction oInstruction)
		{
	
				cISIN oISIN;
				oISIN=new cISIN();
				oISIN.ConnCdsl=this.oConnCdsl ;	
				CDSLBOMaster oBOMaster;	
				oBOMaster= new CDSLBOMaster();
				oBOMaster.ConnCdsl = this.oConnCdsl; 
				InstructionMngr oInstMng = new InstructionMngr();
				oInstMng.ConnCdsl= this.oConnCdsl; 
				oInstMng.Initialize();
				this.txtInstId.Value =  oInstruction.InstId.ToString();
			
				txtSlipSeries.Value  = oInstruction.SlipSeries.ToString().Trim();;
				txtSlipNo.Value  = oInstruction.SlipNo.ToString().Trim();;
				txtBusinessDate.Value = oInstruction.BusinessDate.ToString("dd/MM/yyyy"); 
				if(oInstruction.SlipSrNo!=-1)
					txtSlipSrlNo.Value = oInstruction.SlipSrNo.ToString().Trim(); 
				if(oInstruction.InstNo!=-1)
					txtInstructionNo.Value = oInstruction.InstNo.ToString();
				txtInstStatus.Value=oInstMng.getStatusDescription(Instruction.InstructionCodes.OFF_MARKET,oInstruction.BoStatus).ToUpper();
				txtClientDPID.Value = oInstruction.ClientId.ToString().Trim().Substring(0,8);
				txtClientId.Value = oInstruction.ClientId.ToString().Trim().Substring(8,8);
				txtClientName.Value = oBOMaster.GetClientName(oInstruction.ClientId);
				txtSecondHolderName.Value = oBOMaster.GetSecondHolderName(oInstruction.ClientId);
				txtThirdHolderName.Value = oBOMaster.GetThirdHolderName(oInstruction.ClientId);
				txtTargetDPID.Value=oInstruction.TargetClientId.ToString().Trim().Substring(0,8);
				txtTargetClientDPID.Value=txtTargetDPID.Value;
				txtTargetClientID.Value=oInstruction.TargetClientId.ToString().Trim().Substring(8,8);
				txtInstPurpose.Value = oInstruction.InstPurpose.ToString().Trim();
				txtInstConsideration.Value = oInstruction.InstConsideration.ToString().Trim();
				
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
            txtTargetDPName.Value = oInstMng.getDPName(txtTargetDPID.Value.ToString().Substring(3));
				txtTargetClientName.Value = oBOMaster.GetClientName(oInstruction.TargetClientId);
				if(oInstruction.InstType=="B")
					optBuy.Checked=true;
				else if(oInstruction.InstType=="S")
					optSell.Checked=true;
				//txtSettlementNo.Value=oInstruction.TargetSettlementNo;
			
			
				lstSourceExchangeId.Value=oInstruction.ExchangeId.ToString();
				lstSourceMarketType.Value=oInstruction.MarketType.ToString();
				if(oInstruction.TargetSettlementNo.ToString().Trim().Length > 7)
				{
					string  SettlementNo= "";
					SettlementNo = oInstruction.TargetSettlementNo.Trim();
					int len = oInstruction.TargetSettlementNo.Trim().Length;
					int end1 = len - 7;
					string SettlementNoPart1 = "";
					SettlementNoPart1 = SettlementNo.Substring(0,end1);
						
					int end2 = SettlementNo.Length;
					int start2 = end2 - 7;
						
					Trace.Warn("SettlementNo :"+SettlementNo);
					Trace.Warn("len :"+len);
					Trace.Warn("end1 :"+end1);
					Trace.Warn("SettlementNoPart1 :"+SettlementNoPart1);
					Trace.Warn("end2 :"+end2);
					Trace.Warn("start2 :"+start2);

					string SettlementNoPart2 = "";
					//SettlementNoPart2 = SettlementNo.Substring(start2,end2);
					SettlementNoPart2 = SettlementNo.Substring(start2,7);
						
					//this.txtSettlementNo.Value=SettlementNoPart1;
					this.txtSourceSettlementNo.Value = SettlementNoPart2;
				}
				else
				{
					this.txtSourceSettlementNo.Value = oInstruction.TargetSettlementNo.ToString().Trim();
				}

				lstExchangeInfo.Value = oInstruction.CounterExchangeId.ToString();
				lstMarketType.Value = oInstruction.CounterMarketType.ToString();
				txtSettlementNo1.Value = oInstruction.CounterSettlementNo.ToString();
				if(oInstruction.CounterSettlementNo.ToString().Trim().Length > 7)
				{
					string  CounterSettlementNo= "";
					CounterSettlementNo = oInstruction.CounterSettlementNo.Trim();
					int Counterlen = oInstruction.CounterSettlementNo.Trim().Length;
					int Counterend1 = Counterlen - 7;
					string CounterSettlementNoPart1 = "";
					CounterSettlementNoPart1 = CounterSettlementNo.Substring(0,Counterend1);
							
					int Counterend2 = CounterSettlementNo.Length;
					int Counterstart2 = Counterend2 - 7;
							
					Trace.Warn("CounterSettlementNo :"+CounterSettlementNo);
					Trace.Warn("Counterlen :"+Counterlen);
					Trace.Warn("Counterend1 :"+Counterend1);
					Trace.Warn("CounterSettlementNoPart1 :"+CounterSettlementNoPart1);
					Trace.Warn("Counterend2 :"+Counterend2);
					Trace.Warn("Counterstart2 :"+Counterstart2);

					string CounterSettlementNoPart2 = "";
					//SettlementNoPart2 = SettlementNo.Substring(start2,end2);
					CounterSettlementNoPart2 = CounterSettlementNo.Substring(Counterstart2,7);
							
					//this.txtSettlementNo.Value=SettlementNoPart1;
					this.txtSettlementNo1.Value = CounterSettlementNoPart2;
				}
				else
				{
					this.txtSettlementNo1.Value = oInstruction.CounterSettlementNo.ToString().Trim();
				}
			


				string selectedItems = "";
				selectedItems = "<script> "+"\n"+"var selectedSourceExchange ;" + "\n"
					+ " selectedSourceExchange = '" + oInstruction.ExchangeId.ToString().Trim() + "' ;" + "\n"
					+" var selectedSourceMarket ; " + "\n"
					+ "selectedSourceMarket ='"+ oInstruction.MarketType.ToString().Trim() + "' ;" + "\n"
					+ "</script>" 
					+ "<script> "+"\n"+"var selectedExchange ;" + "\n"
					+ " selectedExchange = '" + oInstruction.CounterExchangeId.ToString().Trim()  + "' ;" + "\n"
					+" var selectedMarket ; " + "\n"
					+ "selectedMarket ='"+ oInstruction.CounterMarketType.ToString().Trim() + "' ;" + "\n"
					+ "</script>";

				this.RegisterClientScriptBlock("selectedItems", selectedItems);
                hdnlstTradeReasonold.Value = oInstruction.TradeCode.ToString();
                lstTradeReason.Value=oInstruction.TradeCode.ToString();
				txtISINNo.Value = oInstruction.Isin.ToString().Trim();
				oISIN.Initialize(txtISINNo.Value.ToString());
				txtISINShortName.Value=oISIN.ISINShortName;
				txtQuantity.Value = oInstruction.Quantity.ToString().Trim() ;
				txtRemarks.Value = oInstruction.Remarks.ToString().Trim();
                hdnRelationshipCode.Value= oInstruction.Remarks.ToString().Trim();
                txtExecutionDate.Value = oInstruction.ExecutionDate.ToString("dd/MM/yyyy"); 
				if(oInstruction.IsBillable.Trim().ToUpper()=="Y")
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
				if(oInstruction.CashTransfer=="X")
					optNotReq.Checked=true;
				else if(oInstruction.CashTransfer=="N")
					OptNo.Checked=true;
				else if(oInstruction.CashTransfer=="Y")
					optYes.Checked=true;
				if(oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.REJECTED_AT_BO ||oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.CANCELLED_AT_BO )
				{
					DataTable oTblRej = new DataTable();
					oTblRej=oInstMng.getBORejectionReasonDescription(Instruction.InstructionCodes.OFF_MARKET,oInstruction.RejReasonCode);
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
						txtCDASRejReason1.Value=oInstMng.getCDASRejectionReasonDescription(Instruction.InstructionCodes.OFF_MARKET,oInstruction.CdasRejReasonCode);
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
                if(oInstruction.stamp_duty_payment_indicator == 0)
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
			if (SaveMode!=SAVE_UPDATE)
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
                txtTargetClientID.Value="";
				txtTargetClientName.Value="";
				txtTargetDPID.Value="";
				txtTargetClientDPID.Value="";
				txtTargetDPName.Value="";
				lstTradeReason.Value="0";
				txtSettlementNo1.Value="";
				txtSecondHolderName.Value = "";
				//this.txtSettlementNo1.Value="";
				txtRemarks.Value="";
				this.txtExecutionDate.Value  = oCDSLDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
				this.txtBusinessDate.Value  = oCDSLDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
				this.pnlInstId.Visible = false;
				this.InstrDtls.Style["display"]="none";
				this.txtInstId.Value="";
				txtEntryBy.Value="";
				txtAuthoBy.Value="";
				txtAuthoBy2.Value="";
				txtLastModifiedBy.Value="";
				lstExchangeInfo.Value="-1";
				lstMarketType.Value="-1";

				lstSourceExchangeId.Value = "-1";
				lstSourceMarketType.Value = "-1";
				txtSourceSettlementNo.Value ="";

				this.cmdSaveNew.Visible=true;
				this.cmdSaveCopy.Visible=true;
				this.cmdSaveCopy.Value="Save & Copy";
				this.cmdOnlySave.Visible=true;
				this.cmdReloadValues.Visible=false;
				this.cmdNew.Visible=false;
				this.txtSlipNo.Disabled=false;
				this.txtSlipSeries.Disabled=false;
				this.txtSlipSrlNo.Disabled=false;
				this.pnlInstId.Visible = false;
				this.InstrDtls.Style["display"]="none";

				string selectedItems = "";
				selectedItems = "<script> "+"\n"+"var selectedExchange ;" + "\n"
					+ " selectedExchange = null ;" + "\n"
					+" var selectedMarket ; " + "\n"
					+ "selectedMarket =null ;" + "\n"
					+ "</script>" 
					+ "<script> "+"\n"+"var selectedSourceExchange ;" + "\n"
					+ " selectedSourceExchange = null ;" + "\n"
					+" var selectedSourceMarket ; " + "\n"
					+ "selectedSourceMarket = null;" + "\n"
					+ "</script>";
				this.RegisterClientScriptBlock("clearItems", selectedItems);	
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
					int slipsrNo = oInst.getBlankSlipSerialNo(Instruction.InstructionCodes.OFF_MARKET,txtSlipSeries.Value.ToString(),txtSlipNo.Value.ToString());
					if(slipsrNo!=0)
					{
						this.txtSlipSrlNo.Value=slipsrNo.ToString();
					}
					else
					{	
						this.txtSlipSrlNo.Value="";
						lblMessage.Text=oInst.GetLastError();
					}
					this.pnlInstId.Visible = false;
					this.InstrDtls.Style["display"]="none";

					this.txtInstId.Value="";
				}
			}
			
		}

		private bool SaveEntry(ref string InstId, cOffMarketInstruction offMarket)
		{
			string sWarinings = "FALSE";
			string sSuppressWarnings = "N";
			if(hdnSuppressWarnings.Value.Trim()== "Y") 
				//sSuppressWarnings = "TRUE";
				sSuppressWarnings = "Y";
			else
				//sSuppressWarnings = "FALSE";
				sSuppressWarnings = "N";

			System.Data.DataTable ErrTable = new DataTable();
			InstructionMngr oInstMangr;
			oInstMangr = new eDPBOS.CDSL.InstructionMngr();
			oInstMangr.ConnCdsl=oConnCdsl;
			oInstMangr.SettlemenPocketSupport = strIsSettlPocketOn; 
			
			try
			{
				if(oInstMangr.addOffMarketInstruction(offMarket,sSuppressWarnings, ref sWarinings,ref InstId,ref ErrTable))
				{
					Trace.Warn("addOffMarketInstruction has returned TRUE");
					hdnWarnings.Value = sWarinings;
					Trace.Warn("sWarinings : ["+ sWarinings + "]"); 
					if(sWarinings.Trim() == "TRUE")

						cmdConfirm.Visible = true;
					else
						cmdConfirm.Visible = false;

					Trace.Warn("Save Succ");

					this.lblMessage.Text ="Details Stored successfully, Instruction Code  is " + InstId;
					this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
					this.lblMessage.Text = "";
					this.sMessage =  "Details Stored successfully, Instruction Code  is " + InstId;
					this.bShowMessage = false;

					offMarket.InstId = InstId;
					offMarket.ConnCdsl = this.oConnCdsl;
					offMarket.IsSettlementPocketOn = strIsSettlPocketOn;
					offMarket.Initialise();
					Trace.Warn("addOffMarketInstruction TRUE and calling FillForm");
					fillForm(ref offMarket);
					Trace.Warn("addOffMarketInstruction TRUE and AFTER calling FillForm");
					this.divErrors.InnerHtml="";
					this.divErrors.Style["display"] ="none"; 
					this.DivToggleErros.Style["display"] ="none"; 
					return true;
				}
				else
				{	
					Trace.Warn("addOffMarketInstruction has returned FALSE");
					hdnWarnings.Value = sWarinings;
					Trace.Warn("sWarinings : ["+ sWarinings + "]"); 


					if(sWarinings.Trim() == "TRUE")
						cmdConfirm.Visible = true;
					else
						cmdConfirm.Visible = false;


					//sMessage = "Error occured while saving record.";
					// To fix Bug # 0002350 Reported by Niranjan.
					sMessage = "Please enter proper Details.";
					this.bShowMessage = true;

					string selectedItems = "";
					selectedItems = "<script> "+"\n"+"var selectedExchange ;" + "\n"
						+ " selectedExchange = '" + Request.Form["lstExchangeInfo"].ToString().Trim() + "' ;" + "\n"
						+" var selectedMarket ; " + "\n"
						+ "selectedMarket ='"+ Request.Form["lstMarketType"].ToString().Trim() + "' ;" + "\n"
						+ "</script>" 
						+ "<script> "+"\n"+"var selectedSourceExchange ;" + "\n"
						+ " selectedSourceExchange = '" + Request.Form["lstSourceExchangeId"].ToString().Trim() + "' ;" + "\n"
						+" var selectedSourceMarket ; " + "\n"
						+ "selectedSourceMarket ='"+ Request.Form["lstSourceMarketType"].ToString().Trim() + "' ;" + "\n"
						+ "</script>";
					this.RegisterClientScriptBlock("selectedItems", selectedItems);	

					Trace.Write("in Save entry else");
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
					this.lblMessage.Text = oInstMangr.GetLastError();



					return false;
				}
			}
			catch(Exception ex)
			{
				lblMessage.Text = oInstMangr.GetLastError() + " " + ex.Message;
				return false;
			}
		}
		private void cmdSaveNew_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			hdnOPMode.Value="SAVE_NEW";
			string sInstId="";
			cOffMarketInstruction offMarket = new cOffMarketInstruction();
			if(InitOffMarket(ref offMarket) == false)
			{
					return ;
			}
			offMarket.InstId ="";			
			if(SaveEntry(ref sInstId, offMarket))
				ClearControls(SAVE_NEW);
		}
		private bool InitOffMarket(ref cOffMarketInstruction oOffMarket)
		{
			try
			{
				System.IFormatProvider format =	new System.Globalization.CultureInfo("en-GB", true);
				if(txtInstId.Value.ToString().Trim()!="")
                    oOffMarket.InstId=txtInstId.Value.ToString().Trim();
				else
					oOffMarket.InstId="";
				oOffMarket.InstCode = eDPBOS.CDSL.Instruction.InstructionCodes.OFF_MARKET;
				oOffMarket.SlipSeries = txtSlipSeries.Value.ToString().Trim();
				oOffMarket.SlipNo = txtSlipNo.Value.ToString().Trim();
				oOffMarket.SlipSrNo = System.Int32.Parse(txtSlipSrlNo.Value.ToString().Trim());
				oOffMarket.BusinessDate = DateTime.Parse(this.txtBusinessDate.Value.ToString(),format);//System.DateTime.Parse(txtBusinessDate.Value);
/*
				if(strIsSettlPocket.Trim().ToUpper() == "FALSE")
				{
				*/
					oOffMarket.ExchangeId  = System.Int32.Parse(Request.Form["lstSourceExchangeId"].ToString().Trim());
					oOffMarket.MarketType  = System.Int32.Parse(Request.Form["lstSourceMarketType"].ToString().Trim());
					oOffMarket.TargetSettlementNo  = this.txtSourceSettlementNo.Value.ToString();

					oOffMarket.CounterExchangeId = System.Int32.Parse(Request.Form["lstExchangeInfo"].ToString().Trim());
					oOffMarket.CounterMarketType=System.Int32.Parse(Request.Form["lstMarketType"].ToString().Trim());
					oOffMarket.CounterSettlementNo = this.txtSettlementNo1.Value.ToString();


					/*
				}
				else
				{
					oOffMarket.CounterExchangeId =	System.Int32.Parse(Request.Form["lstExchangeInfo"].ToString().Trim());
					oOffMarket.CounterMarketType =	System.Int32.Parse(Request.Form["lstMarketType"].ToString().Trim());
					oOffMarket.CounterSettlementNo = this.txtSettlementNo1.Value.ToString();
					oOffMarket.ExchangeId = System.Int32.Parse(Request.Form["lstSourceExchangeId"].ToString().Trim());
					oOffMarket.MarketType=System.Int32.Parse(Request.Form["lstSourceMarketType"].ToString().Trim());
					oOffMarket.TargetSettlementNo = this.txtSourceSettlementNo.Value.ToString();
				}
				*/

				// ADDED ON 5 JUN 2008 : SETTING VALUE FOR INST PURPOSE AND CONSIDERATION IN OACCOUNT TRANSFER
				oOffMarket.InstPurpose = this.txtInstPurpose.Value.ToString().Trim();
				oOffMarket.InstConsideration = this.txtInstConsideration.Value.ToString().Trim();
                



                Trace.Write("0");
				oOffMarket.ClientId= System.Int64.Parse(this.txtClientDPID.Value.ToString() + this.txtClientId.Value.ToString().Trim());
				Trace.Write("1");
				Trace.Write(this.txtTargetDPID.Value.ToString());
				Trace.Write(this.txtTargetClientID.Value.ToString());
				oOffMarket.TargetClientId=System.Int64.Parse("1234567890123456".ToString());
				Trace.Write(oOffMarket.TargetClientId.ToString());
				oOffMarket.TargetClientId=System.Int64.Parse(this.txtTargetDPID.Value.ToString()+ this.txtTargetClientID.Value.ToString());
				Trace.Write("before trade");
				Trace.Write(lstTradeReason.Value.ToString());
				oOffMarket.TradeCode=System.Int32.Parse(lstTradeReason.Value.ToString());
                //Added by chandni
                //if (oOffMarket.TradeCode == 2)
                //{
                    if(this.txtInstConsideration.Value.ToString().Trim() != "0")
                        oOffMarket.PaymentMode = System.Int32.Parse(ddlPaymentMode.Value.ToString());
                    else
                        oOffMarket.PaymentMode = 0;

                    oOffMarket.BankAccountNo = txtBankAcctNo.Value.ToString().Trim();
                    oOffMarket.BankName = txtBankName.Value.ToString().Trim();
                    oOffMarket.BranchName = txtBranchName.Value.ToString().Trim();
                    oOffMarket.TransfereeName = txtTransfereeName.Value.ToString().Trim();
                    oOffMarket.ChequeReferenceNo = txtChequeRefNo.Value.ToString().Trim();
                    if (txtDateofIssue.Value.ToString() != "dd/mm/yyyy")
                        oOffMarket.DateOfIssue = DateTime.Parse(txtDateofIssue.Value.ToString(), format);
                    else
                        oOffMarket.DateOfIssue = System.DateTime.MinValue;
                //}
                //else
                //{
                //    oOffMarket.PaymentMode = 0;
                //    oOffMarket.BankAccountNo = "";
                //    oOffMarket.BankName = "";
                //    oOffMarket.BranchName = "";
                //    oOffMarket.TransfereeName = "";
                //    oOffMarket.ChequeReferenceNo = "";
                //    oOffMarket.DateOfIssue = System.DateTime.MinValue;
                //}
                //End
                Trace.Write(System.Int32.Parse(lstTradeReason.Value.ToString()).ToString());
				//oOffMarket.TargetSettlementNo=this.txtSettlementNo.Value.ToString();
				//oOffMarket.TargetSettlementNo = this.txtSettlementNo.Value.ToString() + this.txtSettlementNo1.Value.ToString();
				
				

				if(optBuy.Checked==true)
					oOffMarket.InstType="B";
				else
					oOffMarket.InstType="S";
				oOffMarket.Isin= txtISINNo.Value.ToString().Trim();
				oOffMarket.Quantity=System.Decimal.Parse(this.txtQuantity.Value.ToString());
				if(this.optNotReq.Checked==true)
					oOffMarket.CashTransfer="X";
				else if(this.OptNo.Checked==true)
					oOffMarket.CashTransfer="N";	
				else if(this.optYes.Checked==true)
					oOffMarket.CashTransfer="Y";	
				if(this.chkBillable.Checked == true )
					oOffMarket.IsBillable = "Y" ;
				else
					oOffMarket.IsBillable = "N";
                if (lstTradeReason.Value == "31")
                    oOffMarket.Remarks = hdnRelationshipCode.Value;
                else
                    oOffMarket.Remarks = txtRemarks.Value.ToString().Trim();
				oOffMarket.EntryBy =sUserId;
				oOffMarket.LastModifiedBy =sUserId;
				oOffMarket.EntryOn = System.DateTime.Now; 
				Trace.Write("before exec date");
				Trace.Write(this.txtExecutionDate.Value.ToString());
				oOffMarket.ExecutionDate = DateTime.Parse(this.txtExecutionDate.Value.ToString(),format);
				Trace.Write(oOffMarket.ExecutionDate.ToString("dd/mm/yyyy"));
				if(this.cmdSaveCopy.Value=="Update")
				{ 
					oOffMarket.LastModifiedOn = System.DateTime.Parse(hdnLastModifiedOn.Value.ToString()); 
				}
                if (optDP.Checked)
                {
                    oOffMarket.stamp_duty_payment_indicator = Convert.ToInt32(optDP.Value);
                }
                else 
                {
                       oOffMarket.stamp_duty_payment_indicator = Convert.ToInt32(optClient.Value);
                }
				return true;
			}
			catch(Exception ex)
			{
				this.lblMessage.Text = ex.Message;
				Trace.Warn(ex.Message + " : " +ex.StackTrace);
				return false;
			}
		}
		private void cmdBack_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;			
			Server.Transfer("INST_Search.aspx");
			//Response.Redirect("INST_Search.aspx");
		}

		private void cmdReloadValues_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			if(cmdReloadValues.Text.ToUpper()=="REFRESH")
				Server.Transfer("INST_OffMkt.aspx?INST_ID="+ this.txtInstId.Value + "&OP_ID=REFRESH_MODIFY") ;
			else
				Server.Transfer("INST_OffMkt.aspx?INST_ID="+ this.txtInstId.Value + "&OP_ID=MODIFY") ;
		}
		private void cmdSaveCopy_ServerClick(object sender, System.EventArgs e)
		{
			
			string sInstId=""; 
			hdnOPMode.Value="SAVE_COPY";
			cOffMarketInstruction oOffMarket = new cOffMarketInstruction();
			if(InitOffMarket(ref oOffMarket) == false)
			{
				return ;
			}
			//lblMessage.Text = oOffMarket.LastModifiedOn.ToString(); 
			if(this.cmdSaveCopy.Value=="Update") 
				oOffMarket.InstId  = this.txtInstId.Value;
			else
				oOffMarket.InstId ="";			
			if(SaveEntry(ref sInstId, oOffMarket))
			{
				if(this.cmdSaveCopy.Value=="Update") 
				{
					ClearControls(SAVE_UPDATE);
				}
				else
				{
					ClearControls(SAVE_COPY);
					//this.pnlInstId.Visible = true;
					txtEntryBy.Value="";
					txtAuthoBy.Value="";
					txtAuthoBy2.Value="";
					txtLastModifiedBy.Value="";
					
				}
			}
			else
			{
				//lblMessage.Text = oDematDtls.GetLastError();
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
			this.cmdPrev.ServerClick += new System.EventHandler(this.cmdPrev_ServerClick);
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

			this.pnlInstId.Visible = false;
			this.InstrDtls.Style["display"]="none";
			InstructionMngr oInst= new InstructionMngr();
			oInst.ConnCdsl=this.oConnCdsl;
			oInst.Initialize();
			int slipsrNo = oInst.getBlankSlipSerialNo(Instruction.InstructionCodes.OFF_MARKET,txtSlipSeries.Value.ToString(),txtSlipNo.Value.ToString());
			if(slipsrNo!=0)
			{
				this.txtSlipSrlNo.Value=slipsrNo.ToString();
			}
			else
			{
				this.txtSlipSrlNo.Value="";
				lblMessage.Text=oInst.GetLastError();
				this.divErrors.Style["display"]="none";
				this.DivToggleErros.Style["display"]="none";
				this.pnlInstId.Visible = true;
			}
			this.pnlInstId.Visible = false;
			this.InstrDtls.Style["display"]="none";
			this.txtInstId.Value="";

			string selectedItems = "";
			try
			{
				selectedItems = "<script> "+"\n"+"var selectedExchange ;" + "\n"
					+ " selectedExchange = '" + Request.Form["lstExchangeInfo"].ToString().Trim() + "' ;" + "\n"
					+" var selectedMarket ; " + "\n"
					+ "selectedMarket ='"+ Request.Form["lstMarketType"].ToString().Trim() + "' ;" + "\n"
					+ "</script>" 
					+ "<script> "+"\n"+"var selectedSourceExchange ;" + "\n"
					+ " selectedSourceExchange = '" + Request.Form["lstSourceExchangeId"].ToString().Trim() + "' ;" + "\n"
					+" var selectedSourceMarket ; " + "\n"
					+ "selectedSourceMarket ='"+ Request.Form["lstSourceMarketType"].ToString().Trim() + "' ;" + "\n"
					+ "</script>";
				this.RegisterClientScriptBlock("selectedItems", selectedItems);	
			}
			catch(Exception ex)
			{
				Trace.Warn(ex.Message);
			}
		}

		private void cmdOnlySave_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			hdnOPMode.Value="SAVE_UPDATE";
			Trace.Warn("inside cmdOnlySave_ServerClick()");
			string sInstId="";
			cOffMarketInstruction offMarket = new cOffMarketInstruction();
			if(InitOffMarket(ref offMarket) == false)
			{
				Trace.Warn("InitOffMarket has return False");
				return ;
			}
			//offMarket.InstId ="";	
			Trace.Warn("calling SaveEntry");
			if(!SaveEntry(ref sInstId, offMarket))
			{
				Trace.Warn("SaveEntry has return False");
				return;
			}
			this.txtInstId.Value=sInstId;
			offMarket.InstId=sInstId;
			Server.Transfer("INST_OffMkt.aspx?INST_ID="+ this.txtInstId.Value + "&OP_ID=REFRESH_MODIFY") ;
		}

		private void cmdClear_ServerClick(object sender, System.EventArgs e)
		{
			ClearControls(SAVE_NEW);
			txtSlipSrlNo.Value="1";
			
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
				Server.Transfer("INST_OffMkt.aspx?INST_ID="+ txtInstId.Value.ToString().Trim() + "&OP_ID="+opId) ;
			}
			else
			{
				try
				{
					
					if (Request.QueryString["OP_ID"]!=null)
						opId = Request.QueryString["OP_ID"].ToString();  				

					Trace.Warn("OPID",opId);	
					Server.Transfer("INST_OffMkt.aspx?INST_ID="+ nextInstId + "&OP_ID="+opId) ;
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
					Server.Transfer("INST_OffMkt.aspx?INST_ID="+ nextInstId + "&OP_ID="+opId) ;			 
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
			*/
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
				Server.Transfer("INST_OffMkt.aspx?INST_ID="+ nextInstId + "&OP_ID="+opId) ;
			}

			
		}

		

		

		

		

	}
}
