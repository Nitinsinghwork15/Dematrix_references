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
 
namespace eDPBOS.CDSL 
{
	/// <summary>
	/// Summary description for INST_PledgeConfirmation.
	/// </summary>
	public class INST_PledgeConfirmation : System.Web.UI.Page
	{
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
		protected System.Web.UI.HtmlControls.HtmlInputText txtExpiryDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSrNo;

		eDPBOS.ConnectionManager oConnMngr = null;
		eDPBOS.ConnectionManager oCdslConnMngr = null;		
		protected System.Data.DataView oDVMarketTypes = null;
		private eDPBOS.UserSession oUserSession=null;
		public System.Data.SqlClient.SqlConnection oConn = null;
		public System.Data.SqlClient.SqlConnection oCdslConn = null;
	

		private bool bSessionExpired = false  ;
		private const bool CLEAR_PARTIAL = false ;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientTimeStamp;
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
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeValue;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optPledge;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optHypothication;
		protected System.Web.UI.WebControls.Label lblInstruction;
		protected System.Web.UI.HtmlControls.HtmlGenericControl lblTitle;
		protected System.Web.UI.HtmlControls.HtmlTableRow BORej;
		protected System.Web.UI.HtmlControls.HtmlTextArea txtBORejReason;

        //added for pledge

        protected System.Web.UI.HtmlControls.HtmlSelect ddlPledgeidentifier;
        protected System.Web.UI.HtmlControls.HtmlSelect  lstSegmentid;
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

		private const bool CLEAR_ALL = true ;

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
			oCdslConn = oCdslConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
			
			eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
			oUser.DataConnection = this.oConn;
			oUser.Initilize();
			if(!oUser.UpdateUserSession(ref oUserSession))
				Session["USER_SESSION"] = oUserSession;
			lblMessage.Text = "";
				
			//oConn = oConnMngr.GetDefaultDBConnection();
			//oCdslConn = oCdslConn.GetDefaultDBConnection(); 
			
			if(oConn == null)
			{
				lblMessage.Text = oConnMngr.GetLastError();				
				oConnMngr.ReleaseDBConnection(); 
				return ;
			}
			if(oCdslConn == null)
			{
				lblMessage.Text = oCdslConnMngr.GetLastError();				
				oCdslConnMngr.ReleaseDBConnection(); 
				return ;
			}

			# endregion 			

			CDSLBOMaster  Bomstr  = new CDSLBOMaster();
			Bomstr.ConnCdsl= this.oCdslConn ;			
			eDPBOS.CDSL.DPInfo oDPInfo;
			eDPBOS.UserManager oUserManager = new UserManager();
			oUserManager.dataConnectionCDSL = this.oCdslConn;
			oUserManager.Initialize(); 
			oDPInfo = Bomstr.GetDPDetails();

			string remarkRequiredFlag= "";
			remarkRequiredFlag  ="<script> \n" ;
			remarkRequiredFlag += "var remarkRequiredFlag " + "\n" ;
			remarkRequiredFlag += "remarkRequiredFlag  = 'Y' "+ "\n" ;
			remarkRequiredFlag += "</script>" ;			

			
			if (Bomstr.IsStingInRemarkRequired(Instruction.InstructionCodes.PLEDGE_INITIATION))
				this.RegisterClientScriptBlock ("Flags",remarkRequiredFlag);


			if(!Page.IsPostBack)
			{
				

				this.lblInstruction.Visible = false;
				this.txtInstId.Visible = false;

				#region load instruction details
				// operation id 
				string operationId = "" ;
				if (Request.QueryString["OP_ID"]!=null)
					operationId = Request.QueryString["OP_ID"].ToString();  				
				else
				{
					txtSlipSrNo.Value="1";
				}
                hdnmode.Value = operationId;
				cPledgeConfirmationInstruction oInstruction = new cPledgeConfirmationInstruction();				
				string instId = "";				
				switch(operationId)
				{
					case "MODIFY" :						
					{
						

						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId =  instId ;
						oInstruction.ConnCdsl = this.oCdslConn ;						
						oInstruction.Initialise();
						if(oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.REJECTED_AT_BO || oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.CANCELLED_AT_BO)
							this.BORej.Style["display"]="block";
						fillForm(ref oInstruction);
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
						break ;
					}
					case "REFRESH_MODIFY" :						
					{
						if(Request.QueryString["INST_ID"]!= null)
							instId = Request.QueryString["INST_ID"].ToString();  	
						oInstruction.InstId =  instId ;
						oInstruction.ConnCdsl = this.oCdslConn ;						
						oInstruction.Initialise();
						fillForm(ref oInstruction);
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
						this.lblMessage.Text ="Details Stored sucessfully, Instruction Code  is " + instId;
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
						oInstruction.ConnCdsl = this.oCdslConn ;						
						oInstruction.Initialise();
						
						if(oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.REJECTED_AT_BO || oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.CANCELLED_AT_BO)
							this.BORej.Style["display"]="block";
						fillForm(ref oInstruction);
						this.lblInstruction.Visible = true;
						this.txtInstId.Visible = true;
						this.cmdOnlySave.Visible=false;
						this.cmdNew.Visible=false;
						this.InstrDtls.Style["display"]= "block";
						this.cmdClear.Visible=false;
						LockComponents();						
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
						oInstruction.ConnCdsl = this.oCdslConn ;						
						oInstruction.Initialise();
						fillForm(ref oInstruction);
						this.lblInstruction.Visible = true;
						this.txtInstId.Visible = true;
						this.cmdBack.Visible=false;
						this.cmdReloadValues.Visible = true;
						this.cmdReloadValues.Text="Refresh";
						this.cmdNew.Visible=true;
						this.cmdOnlySave.Visible=false;
						this.cmdClear.Visible=false;
						this.lblMessage.Text ="Details Stored sucessfully, Instruction Code  is " + instId;
						LockComponents();						
						break ;
					}
					case "ADD" :					
					{
						oInstruction.InstId =  "" ;
						this.hdnClientTimeStamp.Value  = "";							
						this.txtInstId.Value = "" ; 
						break;
					}
					default :
						this.cmdReloadValues.Visible  = false;						
						this.cmdBack.Visible=false;
						txtPledgorDPId.Value = oDPInfo.CDSLDpId ;
						txtPledgorDPName.Value= oDPInfo.CDSL_DP_NAME ;
						txtBusinessDate.Value = oDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
						txtExecutionDate.Value =oDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
						this.cmdNew.Visible=false;
						break;
				}
				# endregion 				
			

				//				#region load BP information 
				//				NSDLBOMaster oBOMstr = new NSDLBOMaster(); 								
				//				oBOMstr.dataConnection = this.oCdslConn ;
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
			this.cmdReloadValues.Click += new System.EventHandler(this.cmdReloadValues_Click);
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
			if(this.cmdSaveAcTransferDetails.Value.ToUpper()=="UPDATE")
			{
				this.lblInstruction.Visible = true;
				this.txtInstId.Visible =true;
			}
		}
		private void fillForm(ref  cPledgeConfirmationInstruction   oInstruction)
		{
			
			ISIN oISIN;
			oISIN=new ISIN();
			oISIN.DataConnectionCDSL = this.oCdslConn ;	

			CDSLBOMaster oBOMaster;	
			oBOMaster= new CDSLBOMaster();
			oBOMaster.ConnCdsl = this.oCdslConn ; 	
		
			AccountManager oAcctmngr ;
			oAcctmngr = new AccountManager();
			oAcctmngr.ConnCdsl = this.oCdslConn ; 	
	
			InstructionMngr oInstMng = new InstructionMngr();
			oInstMng.ConnCdsl = this.oCdslConn; 
			oInstMng.Initialize();

			this.txtBusinessDate.Value = oInstruction.BusinessDate.ToString("dd/MM/yyyy");
			this.txtExecutionDate.Value= oInstruction.ExecutionDate.ToString("dd/MM/yyyy") ;			
			if(oInstruction.ClosureDate == System.DateTime.MinValue)
			{
				this.txtExpiryDate.Value =  "dd/mm/yyyy" ; 
			}
			else
			{
				this.txtExpiryDate.Value =  oInstruction.ClosureDate.ToString("dd/MM/yyyy") ; 
			}
			this.txtAgreementNo.Value = oInstruction.AgreementNumber;			
			this.txtPledgorDPId.Value =  oInstruction.PledgorDpId ;			
			eDPBOS.CDSL.DPInfo oDPInfo;
			oDPInfo = oBOMaster.GetDPDetails();
			this.txtPledgorDPName.Value = oDPInfo.Name ;  

			if(oInstruction.InstructionNumber !=-1 )
				this.txtInstNumber.Value = oInstruction.InstructionNumber.ToString() ;
			else 
				this.txtInstNumber.Value = "";

			if (oInstruction.PledgeNumber != -1)
				this.txtPledgeInstNo.Value  = oInstruction.PledgeNumber.ToString()  ;
			else
				this.txtPledgeInstNo.Value = "";

			this.txtPledgeValue.Value = oInstruction.PledgeValue.ToString();

			txtInstrStatus.Value= oInstMng.getStatusDescription(Instruction.InstructionCodes.PLEDGE_CONFIRMATION,oInstruction.BoStatus);
			if(oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.REJECTED_AT_BO ||oInstruction.BoStatus==(int)InstructionMngr.InstructionStatusCodes.CANCELLED_AT_BO )
			{
				DataTable oTblRej = new DataTable();
				oTblRej=oInstMng.getBORejectionReasonDescription(Instruction.InstructionCodes.PLEDGE_CONFIRMATION,oInstruction.RejReasonCode);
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

			if (oInstruction.RejectionReasonCode1 != -1 )
			{
				this.hdnRejReason1.Value =  oInstruction.RejectionReasonCode1.ToString()  ;
				this.txtRejReason1.Value = oBOMaster.GetRejectionDescription(oInstruction.RejectionReasonCode1.ToString().Trim(),"G");
			}
			else 
			{
				this.hdnRejReason1.Value = "";
				this.txtRejReason1.Value ="";	

			}


			if (oInstruction.RejectionReasonCode1 != -1 )
			{
				this.hdnRejReason2.Value = oInstruction.RejectionReasonCode2.ToString()  ;
				this.txtRejReason2.Value = oBOMaster.GetRejectionDescription(oInstruction.RejectionReasonCode2.ToString().Trim(),"G");
			}
			else 
			{
				this.hdnRejReason2.Value = "";
				this.txtRejReason2.Value ="";	
			}


			if (oInstruction.RejectionReasonCode1 != -1 )
			{
				this.hdnRejReason3.Value =  oInstruction.RejectionReasonCode3.ToString()  ;
				this.txtRejReason3.Value = oBOMaster.GetRejectionDescription(oInstruction.RejectionReasonCode3.ToString().Trim(),"G");
			}
			else 
			{
				this.hdnRejReason3.Value = "";
				this.txtRejReason3.Value ="";	
			}

			if (oInstruction.RejectionReasonCode1 != -1 )
			{
				this.hdnRejReason4.Value =  oInstruction.RejectionReasonCode4.ToString()  ;			
				this.txtRejReason4.Value = oBOMaster.GetRejectionDescription(oInstruction.RejectionReasonCode4.ToString().Trim(),"G");
			}
			else
			{
				this.hdnRejReason4.Value = "";
				this.txtRejReason4.Value ="";	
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
			if (oInstruction.SlipSrNo!=-1)
				this.txtSlipSrNo.Value = oInstruction.SlipSrNo.ToString()  ;			
			else 
				this.txtSlipSrNo.Value = "" ;			
			
			
			this.txtClientId.Value = oInstruction.ClientId.ToString() ;			
			if(this.txtClientId.Value.Trim()!="")
				this.txtClientName.Value  = oBOMaster.GetClientName(System.Int64.Parse(txtClientId.Value)).ToString();

			this.txtPledgorClientId.Value = oInstruction.PledgorClientId.ToString() ;								
			if(this.txtPledgorClientId.Value.Trim()!="")
				this.txtPledgorClientName.Value = oBOMaster.GetClientName(System.Int64.Parse(this.txtPledgorClientId.Value)).ToString();

			if (oInstruction.TransType  == "P")
				this.optPledge.Checked = true  ;
			else if(oInstruction.TransType == "H")
				this.optHypothication.Checked = true ;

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
		private void LockComponents()
		{
			
			this.cmdRejReason1.Disabled = false ; 
			this.cmdRejReason2.Disabled = false ; 
			this.cmdRejReason3.Disabled = false ; 
			this.cmdRejReason4.Disabled = false ; 

			this.cmdSearchISIN.Disabled = false ; 
			this.cmdSearchClient.Disabled = false ;  
			this.cmdSearchPledgeInstNo.Disabled = false ;  
			this.cmdSearchPledgorClient.Disabled = false ;  
			this.cmdSearchPledgorDP.Disabled = false ;  
			this.cmdSearchSlipNo.Disabled = false ;  
				

			this.optAccept.Disabled = true ; 
			this.optHypothication.Disabled = true ; 
			this.optPledge.Disabled = true ; 
			this.optReject.Disabled = true ; 

			this.txtRejReason1.Disabled = true;
			this.txtRejReason2.Disabled = true;
			this.txtRejReason2.Disabled = true;
			this.txtRejReason3.Disabled = true;
			this.txtRejReason4.Disabled = true;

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
				this.txtAgreementNo.Value = ""; 				
				this.txtClientId.Value = ""; 
				this.txtClientName.Value = "";  
				this.txtClientId.Value = "";  
				this.txtClientName.Value = "";  
				this.txtExecutionDate.Value = "";  
				this.txtISINNo.Value = "";  
				this.txtISINShortName.Value = "";  
				
				this.txtSlipSeries.Value = "";
				this.txtSlipNo.Value = "";  	

				this.txtPledgeInstNo .Value = ""; 	
				this.txtPledgorClientId .Value = ""; 
				this.txtPledgorClientName.Value = "";  
				this.txtPledgorDPId.Value = "";  
				this.txtPledgorDPName.Value = "";  
			}	
			else
			{
				InstructionMngr oInst= new InstructionMngr();
				oInst.ConnCdsl =this.oCdslConn;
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
				//txtPledgeeClientDpId.Value = "";
				//txtPledgeeDPName.Value = "";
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
			oInsMngr.ConnCdsl = this.oCdslConn;
			oInsMngr.Initialize(); 
			try 
			{				
				oInstruction.BoStatus = AccountManager.STATE_CAPTURED_AT_BO;																										

				if (this.txtClientId.Value.Trim()!="" )				
					oInstruction.ClientId = System.Int64.Parse(this.txtClientId.Value.Trim());
				else
					oInstruction.ClientId = -1 ;										
				if (this.txtPledgorClientId.Value.Trim()!="" )
					oInstruction.PledgorClientId  = System.Int64.Parse(this.txtPledgorClientId.Value);				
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
				
				if (this.txtPledgeInstNo.Value.Trim()!= "")
				{
					oInstruction.PledgeNumber =  System.Int64.Parse(this.txtPledgeInstNo.Value);	
				}
				else
				{
					oInstruction.PledgeNumber = -1;
				}
			
				if (this.txtAgreementNo.Value.Trim()!= "")
				{
					oInstruction.AgreementNumber = this.txtAgreementNo.Value.Trim();
				}
				else
				{
					oInstruction.AgreementNumber = "";
				}
				
				debug = debug + "4";
				oInstruction.InstId  = this.txtInstId.Value.Trim();	
				oInstruction.InstCode = Instruction.InstructionCodes.PLEDGE_CONFIRMATION;
				
				debug = debug + "5";
				if(this.hdnRejReason1.Value.Trim() == "" ) 
					oInstruction.RejectionReasonCode1  = -1 ;
				else 
					oInstruction.RejectionReasonCode1  = System.Int32.Parse(this.hdnRejReason1.Value);

				debug = debug + "6";
				if(this.hdnRejReason2.Value.Trim() =="" ) 
					oInstruction.RejectionReasonCode2  = -1 ;
				else 
					oInstruction.RejectionReasonCode2  = System.Int32.Parse(this.hdnRejReason2.Value);

				debug = debug + "7";
				if(this.hdnRejReason3.Value.Trim() =="" ) 
					oInstruction.RejectionReasonCode3  = -1 ;
				else 
					oInstruction.RejectionReasonCode3  = System.Int32.Parse(this.hdnRejReason3.Value);
 
				debug = debug + "8";
				if(this.hdnRejReason4.Value.Trim() =="" ) 
					oInstruction.RejectionReasonCode4  = -1 ;
				else 
					oInstruction.RejectionReasonCode4  = System.Int32.Parse(this.hdnRejReason4.Value);

		
				
				debug = debug + "9";
				if(this.optHypothication.Checked)  
					oInstruction.TransType  = "H";
				else if (this.optPledge.Checked )
					oInstruction.TransType  = "P";				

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
				debug = debug + this.txtExpiryDate.Value.Trim() ;

				if (this.txtExpiryDate.Value.Trim() == "dd/mm/yyyy")
					oInstruction.ClosureDate = System.DateTime.MinValue ;  
				else 
					oInstruction.ClosureDate = System.DateTime.Parse(this.txtExpiryDate.Value.Trim(),format);  																


				debug = debug + "15";


				if (this.hdnClientTimeStamp.Value.Trim()=="")
					oInstruction.LastModifiedOn = System.DateTime.MinValue;  
				else 
					oInstruction.LastModifiedOn = System.DateTime.Parse(this.hdnClientTimeStamp.Value,format);  												
				debug = debug + "6";
                //added by kiran 
                oInstruction.Pledgeidentifier = ddlPledgeidentifier.Value;
                if (txtExchange_id.Value.Trim() != "")
                    oInstruction.Exchangeid = Convert.ToInt32(txtExchange_id.Value);
                else
                    oInstruction.Exchangeid = 0;
                oInstruction.UCC_id = TxtUCC_id.Value;
                oInstruction.Segment_ID = lstSegmentid.Value;
                if (txtCC_ID.Value.Trim() != "")
                    oInstruction.CC_ID = Convert.ToInt32(txtCC_ID.Value);
                else
                    oInstruction.CC_ID = 0;
                oInstruction.CM_ID = txtCM_ID.Value;
                oInstruction.TM_ID = txtTM_ID.Value;
                oInstruction.CP_ID = txt_CP_ID.Value;
                //oInstruction.Entity_Identifier = txtEntity_Identifier.Value;
                if (txtMargin_Pledge_Sequence_Number.Value.Trim() != "")
                    oInstruction.Margin_Pledge_Sequence_Number = Convert.ToInt64(txtMargin_Pledge_Sequence_Number.Value);
                else
                    oInstruction.Margin_Pledge_Sequence_Number = 0;
                //

				return true ;
				
			}
			catch (Exception ex)
			{
				
				this.lblMessage.Text= "[Unable to load data [" +debug+ "]" + ex.Source.ToString() + " " + ex.Message+ ex.StackTrace+" ]" ;				 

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
			oInstMngr.ConnCdsl = this.oCdslConn ;			
			if(oInstMngr.addPledgeConfirmInstruction(oInstruction,ref InstId,ref ErrTable))
			{								
				oInstruction.InstId =  InstId ;				
				oInstruction.ConnCdsl = this.oCdslConn  ;								
				if (InstId!="")					
					oInstruction.Initialise();				
				this.lblMessage.Text ="Details Stored sucessfully, Instruction id  is " + oInstruction.InstId ;				
				//this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
				//this.lblMessage.Text = "";

				//this.RegisterClientScriptBlock("","<script>alert('"+this.lblMessage.Text+"')</script>");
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
			this.InstrDtls.Style["display"]= "none";

			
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

			this.txtExpiryDate.Value= this.txtExecutionDate.Value;

			this.InstrDtls.Style["display"]= "none";
			this.lblInstruction.Visible=false;
			this.txtInstId.Visible=false;
			this.txtInstId.Value = "";
			this.txtExecutionDate.Value = this.txtBusinessDate.Value;

			InstructionMngr oInst= new InstructionMngr();
			oInst.ConnCdsl=this.oCdslConn;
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

		
		
		
	}
}
