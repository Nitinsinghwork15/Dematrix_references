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
namespace eDPBOS.CDSL
{
	/// <summary>
	/// Summary description for AccountTransmissionInstruction.
	/// </summary>
	public class AccountTransmissionInstruction : System.Web.UI.Page
	{
	
		# region Declarations
		private int PageSize =100;
		private int CurrentPage =1;
		int totalRecords =0 ;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnLastPage;
//		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnVoucherNo;
//		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnTotalPage;
//		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrentPage;
//		protected System.Web.UI.WebControls.Button cmdFirst;
//		protected System.Web.UI.WebControls.Button CmdPrev;
//		protected System.Web.UI.WebControls.Label lblPageDetails;
//		protected System.Web.UI.WebControls.Button cmdNext;
//		protected System.Web.UI.WebControls.Button cmdLast;
//		protected System.Web.UI.WebControls.Label lblTotalRecords;
		protected System.Web.UI.WebControls.Label lblTitle;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSeries;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipNo;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSlipSearch;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSourceClientId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchSourceClient;
		protected System.Web.UI.WebControls.Xml xmlTransmissionSecurityDetails;
		protected System.Web.UI.WebControls.Label lblMessage;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSetRejectionReason;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdCancel;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdReject;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdRelease;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdConfirm;
		protected System.Web.UI.HtmlControls.HtmlButton cmdClear;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optCDSL;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optNSDL;
		protected System.Web.UI.HtmlControls.HtmlInputText txtDPId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchDPId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTargetClientId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchTargetClient;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSourceClientName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSecondHolderName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtThirdHolderName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtToClientId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRemarks;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBusinessDate;		
		protected System.Web.UI.HtmlControls.HtmlInputText txtExecutionDate;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSave;
		protected System.Web.UI.HtmlControls.HtmlTableRow trNSDLClient;
		protected System.Web.UI.HtmlControls.HtmlTableRow trCDSLClient;
		protected System.Web.UI.HtmlControls.HtmlTableRow trXmlTransmissionSecurityDetails;
		protected System.Web.UI.WebControls.CheckBoxList ChklstDocumentRecieved;
		protected System.Web.UI.HtmlControls.HtmlGenericControl DivToggleErros;
		protected System.Web.UI.HtmlControls.HtmlGenericControl s1;
		protected System.Web.UI.HtmlControls.HtmlGenericControl divErrors;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSupressWarnings;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optInterDP;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optAcctTransfer;
		protected System.Web.UI.HtmlControls.HtmlInputHidden txtInstId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejectionCode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnLastModifiedOn;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientId;		
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnInstCount;		
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSuppressWarnings;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnWarnings;		
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBoStatus;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHasWarnings;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnInstCode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCcid;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnMktType;
		protected System.Web.UI.WebControls.Xml XmlReleaseAllInst;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnEntryBy;
		protected System.Web.UI.HtmlControls.HtmlSelect lstType;	
		
		System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );				
		eDPBOS.ConnectionManager oConnMngr = null;
		private ArrayList  retValueReleaseOprtn = new ArrayList();	
		public System.Data.SqlClient.SqlConnection oConn = null;
		private eDPBOS.UserSession oUserSession=null;
		private bool bSessionExpired = false ;
		private AccountTrasmission objAccountTransmission = new AccountTrasmission();		
		private DataSet dsTrasmissionInstDtls = new DataSet();	
		public System.Data.DataView oDVRequiredDocuments;	
		public System.Data.DataView oDVRejReasons;	
		public System.Data.SqlClient.SqlConnection oCdslConn = null;
		public int proofofDocument;		
		System.Data.DataTable ErrTable = new DataTable();
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRequestMode;
		protected System.Web.UI.HtmlControls.HtmlButton cmdBack;		
		public string OPMode     = "ADD";
		public string strClientId   = "";
		public string strSlipSeries = "";
		public string strSlipNo     = "";				
		public string strInstCode   = "";
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkDPBillable;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCDSLBillable;
		protected System.Web.UI.HtmlControls.HtmlTableRow trNSDLDP;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCDSLDPName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCDSLClientName;			
		public string strTransNo ="";
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnTransMode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSessionUserId;
		public string strDPID ="";
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkDemiseFlagHolder1;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkDemiseFlagHolder2;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkDemiseFlagHolder3;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDemiseFlagHolder1;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDemiseFlagHolder2;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDemiseFlagHolder3;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkAccountClosure;
		protected System.Web.UI.WebControls.Button cmdFirst;
		protected System.Web.UI.WebControls.Button CmdPrev;
		protected System.Web.UI.WebControls.Label lblPageDetails;
		protected System.Web.UI.WebControls.Button cmdNext;
		protected System.Web.UI.WebControls.Button cmdLast;
		protected System.Web.UI.WebControls.Label lblTotalRecords;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrentPage;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnTotalPage;
		protected System.Web.UI.HtmlControls.HtmlInputHidden Hidden1;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdntotpage;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnTransNo;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkNSDLBillable;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSourceDpId;
		protected System.Web.UI.HtmlControls.HtmlSelect ddlInstPurpose;
		public string TransMode="N";
		
		#endregion
		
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
						
			oConnMngr = new eDPBOS.ConnectionManager(Application["CDSL_DB_SERVER"].ToString() ,Application["CDSL_DATABASE"].ToString() );
					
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
			if(oConn == null)
			{
				lblMessage.Text = oConnMngr.GetLastError();				
				oConnMngr.ReleaseDBConnection(); 
				return ;
			}						
			this.trXmlTransmissionSecurityDetails.Style["display"] = "none";
			
			if(Request.QueryString["MODE"] != null)
			{
				OPMode			= Request.QueryString["MODE"];								
				strSlipNo		= Request.QueryString["SLIP_NO"];
				strSlipSeries   = Request.QueryString["SLIP_SERIES"];
				strInstCode     = Request.QueryString["INST_TYPE"];
				strTransNo	    = Request.QueryString["TRANSNO"];
				hdnRequestMode.Value = OPMode;
			}	
			
			if(Request.QueryString["TRANS_MODE"] != null)
			{
				TransMode = Request.QueryString["TRANS_MODE"];
			}
			else
			{
				if(strInstCode=="D")
				{
					TransMode ="N";
					this.hdnTransMode.Value ="NSDL";
				}
				else
				{
					TransMode ="C";
					this.hdnTransMode.Value ="CDSL";
					this.cmdSave.Style["display"] = "none";
				}
			}
			if(TransMode == "N")
			{
				this.optNSDL.Checked=true;
				this.optCDSL.Disabled=true;
			}
			else
			{
				this.optCDSL.Checked=true;
				this.optNSDL.Disabled=true;
				this.trNSDLClient.Style["display"] = "none" ;
				this.trNSDLDP.Style["display"] = "none" ;
				this.trCDSLClient.Style["display"] = "inline" ;
				this.txtDPId.Value="";
				this.txtCDSLClientName.Value="";
				this.txtCDSLDPName.Value="";
			}
			AccountTrasmission oAccountTransmission = new AccountTrasmission();
			oAccountTransmission.mCdslConn = this.oConn;
			this.hdnSessionUserId.Value =oUserSession.UserId;

			switch(OPMode.ToUpper())
			{					
				case "MODIFY": 
					this.cmdCancel.Style["display"]				= "inline";
					this.cmdReject.Style["display"]				= "inline";
					this.cmdRelease.Style["display"]			= "inline";
					this.cmdSetRejectionReason.Style["display"]	= "inline";
					this.cmdBack.Style["display"]				= "inline";
					this.cmdClear.Style["display"]			= "none";														
					this.cmdSave.Style["display"] = "inlin";
					break;				
				case "VIEW": 
					this.cmdCancel.Style["display"]				= "none";
					this.cmdReject.Style["display"]				= "none";
					this.cmdRelease.Style["display"]			= "none";
					this.cmdSetRejectionReason.Style["display"]	= "none";
					this.cmdConfirm.Style["display"]			= "none";
					this.cmdBack.Style["display"]				= "inline";		
					LockControls();
					break;
				default:										
					this.cmdCancel.Style["display"]				= "none";
					this.cmdReject.Style["display"]				= "none";
					this.cmdRelease.Style["display"]			= "none";
					this.cmdConfirm.Style["display"]			= "none";
					this.cmdSetRejectionReason.Style["display"]	= "none";
					this.cmdBack.Style["display"]				= "none";
					break;		
			}
            if (hdnWarnings.Value.Trim() == "Y")
            {
                cmdConfirm.Visible = true;
                this.cmdConfirm.Style["display"] = "inline";
            }
            else
            {
                cmdConfirm.Visible = false;
                this.cmdConfirm.Style["display"] = "none";
            }

            if (!Page.IsPostBack)
			{
				lstType.Value="0";
				this.hdnCurrentPage.Value=CurrentPage.ToString();
				fillValues();
				if(Request.QueryString["MODE"] != null)
				{
					GetHoldingsForRelease();
				}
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
			this.cmdFirst.Click += new System.EventHandler(this.cmdFirst_Click);
			this.CmdPrev.Click += new System.EventHandler(this.CmdPrev_Click);
			this.cmdNext.Click += new System.EventHandler(this.cmdNext_Click);
			this.cmdLast.Click += new System.EventHandler(this.cmdLast_Click);
			this.cmdCancel.ServerClick += new System.EventHandler(this.cmdCancel_ServerClick);
			this.cmdReject.ServerClick += new System.EventHandler(this.cmdReject_ServerClick);
			this.cmdRelease.ServerClick += new System.EventHandler(this.cmdRelease_ServerClick);
			this.cmdSave.ServerClick += new System.EventHandler(this.cmdSave_ServerClick);
			this.cmdConfirm.ServerClick += new System.EventHandler(this.cmdConfirm_ServerClick);
			this.cmdBack.ServerClick += new System.EventHandler(this.cmdBack_ServerClick);
			this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);

		}
		#endregion

		public void fillValues()
		{
			eDPBOS.DPInfo oDPInfo;
			eDPBOS.UserManager oUserManager = new UserManager();
			oUserManager.dataConnectionCDSL = this.oConn;
			oUserManager.Initialize(); 
			oDPInfo = oUserManager.GetDPDetails(string.Empty);

			this.txtBusinessDate.Value  = oDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
			this.txtExecutionDate.Value = oDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
			strDPID=oDPInfo.CDSLDpId.ToString();
			objAccountTransmission.mCdslConn = this.oConn;
			oDVRequiredDocuments = objAccountTransmission.GetRequiredDocuments("TRANSMISSION") ;
			this.ChklstDocumentRecieved.DataSource	   =  oDVRequiredDocuments ;			
			this.ChklstDocumentRecieved.DataBind();
			oDVRejReasons=objAccountTransmission.GetRejectionReasons();
			this.ddlInstPurpose.DataSource = oDVRejReasons;
			this.ddlInstPurpose.DataTextField="REASON_DESCRIPTION";
			this.ddlInstPurpose.DataValueField="REASON_CODE";
			this.ddlInstPurpose.DataBind();
			
		}
				
		public void FillForm(DataSet dsTrasmissionInstDtls)
		{
			CDSLBOMaster oBoMaster = new CDSLBOMaster();
			oBoMaster.Initialize();
			oBoMaster.ConnCdsl= this.oConn;
			if(dsTrasmissionInstDtls != null)
			{
				if(dsTrasmissionInstDtls.Tables.Count > 0)
				{
					if(dsTrasmissionInstDtls.Tables[0].Rows.Count > 0)
					{
						if(dsTrasmissionInstDtls.Tables[0].Rows[0]["TRANS_TYPE"].ToString() != ""
							&& dsTrasmissionInstDtls.Tables[0].Rows[0]["TRANS_TYPE"]!= null)
						{
							lstType.Value	= dsTrasmissionInstDtls.Tables[0].Rows[0]["TRANS_TYPE"].ToString();
						}
						
						txtSourceClientId.Value = dsTrasmissionInstDtls.Tables[0].Rows[0]["CLIENT_ID"].ToString();	
						Decimal SourceClientId=Decimal.Parse(dsTrasmissionInstDtls.Tables[0].Rows[0]["CLIENT_ID"].ToString());
						string SourceClientName="";
						SourceClientName = oBoMaster.GetClientName(SourceClientId);
						txtSourceClientName.Value=SourceClientName;
						txtSlipSeries.Value		= dsTrasmissionInstDtls.Tables[0].Rows[0]["SLIP_SERIES"].ToString();
						txtSlipNo.Value			= dsTrasmissionInstDtls.Tables[0].Rows[0]["SLIP_NO"].ToString();
						txtRemarks.Value		= dsTrasmissionInstDtls.Tables[0].Rows[0]["REMARKS"].ToString();	
						
						if(dsTrasmissionInstDtls.Tables[0].Rows[0]["ACCOUNT_CLOSURE_FLAG"].ToString()=="N")
							this.chkAccountClosure.Checked=false;
						else
							this.chkAccountClosure.Checked=true;

						string DemiseFlag = Convert.ToString(dsTrasmissionInstDtls.Tables[0].Rows[0]["DEMISE_FLAG_HOLDER1"]);
						if(DemiseFlag == " ")
							chkDemiseFlagHolder1.Disabled = true;
						else if(DemiseFlag == "Y")
							chkDemiseFlagHolder1.Checked = true;
						else
							chkDemiseFlagHolder1.Checked = false;

						DemiseFlag = Convert.ToString(dsTrasmissionInstDtls.Tables[0].Rows[0]["DEMISE_FLAG_HOLDER2"]);
						if(DemiseFlag == " ")
							chkDemiseFlagHolder2.Disabled = true;
						else if(DemiseFlag == "Y")
							chkDemiseFlagHolder2.Checked = true;
						else
							chkDemiseFlagHolder2.Checked = false;

						DemiseFlag = Convert.ToString(dsTrasmissionInstDtls.Tables[0].Rows[0]["DEMISE_FLAG_HOLDER3"]);
						if(DemiseFlag == " ")
							chkDemiseFlagHolder3.Disabled = true;
						else if(DemiseFlag == "Y")
							chkDemiseFlagHolder3.Checked = true;
						else
							chkDemiseFlagHolder3.Checked = false;

						try
						{
							ddlInstPurpose.Value	= dsTrasmissionInstDtls.Tables[0].Rows[0]["INST_REASON"].ToString();	
						}
						catch(Exception e){}
						
						try
						{
//							txtInstConsideration.Value	= dsTrasmissionInstDtls.Tables[0].Rows[0]["INST_CONSIDERATION"].ToString();		
						}
						catch(Exception e){}
						
						txtRemarks.Value = dsTrasmissionInstDtls.Tables[0].Rows[0]["REMARKS"].ToString();	
						
						if(DateTime.Parse(dsTrasmissionInstDtls.Tables[0].Rows[0]["ENTRY_ON"].ToString()) != System.DateTime.MinValue)
							txtBusinessDate.Value	 = DateTime.Parse(dsTrasmissionInstDtls.Tables[0].Rows[0]["ENTRY_ON"].ToString()).ToString("dd/MM/yyyy",format);	
						else
							txtBusinessDate.Value	 = "dd/mm/yyyy";
						
						if(DateTime.Parse(dsTrasmissionInstDtls.Tables[0].Rows[0]["TRANSMISSION_DATE"].ToString()) != System.DateTime.MinValue)
							txtExecutionDate.Value	 =  DateTime.Parse(dsTrasmissionInstDtls.Tables[0].Rows[0]["TRANSMISSION_DATE"].ToString()).ToString("dd/MM/yyyy",format);
						else
							txtExecutionDate.Value	 = "dd/mm/yyyy";

						if(dsTrasmissionInstDtls.Tables[0].Rows[0]["TARGET_DEPOSITORY"].ToString() == "NSDL")
						{
							optNSDL.Checked = true;
							optCDSL.Checked = false;
							trCDSLClient.Style["display"] = "none";
							trNSDLClient.Style["display"] = "inline";
							trNSDLDP.Style["display"] = "inline";
							string dpId=dsTrasmissionInstDtls.Tables[0].Rows[0]["TARGET_DP_ID"].ToString();
							DPInfo dpInfo= oBoMaster.GetDPDetails();
							string DpName = dpInfo.CDSL_DP_NAME;
							txtDPId.Value = dsTrasmissionInstDtls.Tables[0].Rows[0]["TARGET_DP_ID"].ToString();
							txtCDSLDPName.Value=DpName;
							int ClientId=int.Parse(dsTrasmissionInstDtls.Tables[0].Rows[0]["TARGET_CLIENT_ID"].ToString());
							txtTargetClientId.Value = dsTrasmissionInstDtls.Tables[0].Rows[0]["TARGET_CLIENT_ID"].ToString();
							
							if(dpId == strDPID)
							{
								string ClientName = oBoMaster.GetClientName(ClientId);
								txtCDSLClientName.Value=ClientName;
							}
							else
							{
								txtCDSLClientName.Value="";
							}
						}
						else
						{
							optCDSL.Checked = true;
							optNSDL.Checked = false;
							trNSDLClient.Style["display"] = "none";	
							trNSDLDP.Style["display"] = "none";
							trCDSLClient.Style["display"] = "inline";
							
							txtToClientId.Value	=	dsTrasmissionInstDtls.Tables[0].Rows[0]["TARGET_CLIENT_ID"].ToString();
						}
						
						if (dsTrasmissionInstDtls.Tables[0].Rows[0]["DP_BILLABLE"] != System.DBNull.Value )			
						{
							if(dsTrasmissionInstDtls.Tables[0].Rows[0]["DP_BILLABLE"].ToString() == "Y")
								chkDPBillable.Checked = true;							
						}
						else
						{
							chkDPBillable.Checked = false;
						}
						if (dsTrasmissionInstDtls.Tables[0].Rows[0]["CDSL_BILLABLE"] != System.DBNull.Value)			
						{
							if(dsTrasmissionInstDtls.Tables[0].Rows[0]["CDSL_BILLABLE"].ToString() == "Y")
								chkCDSLBillable.Checked = true;							
						}
						else
						{
							chkCDSLBillable.Checked = false;
						}
						int tempDocRecievedCode = 0;												
						if (dsTrasmissionInstDtls.Tables[0].Rows[0]["PROOF_DOCUMENTS"] != System.DBNull.Value)			
						{
							tempDocRecievedCode  = System.Int32.Parse(dsTrasmissionInstDtls.Tables[0].Rows[0]["PROOF_DOCUMENTS"].ToString() );				
						}
						
						objAccountTransmission.mCdslConn = this.oConn;
						ArrayList  oArrayList = new ArrayList();
						oArrayList	= objAccountTransmission.DocsIntToArrayList(tempDocRecievedCode);
						
						foreach (ListItem document in ChklstDocumentRecieved.Items)
						{
							foreach(string DocumentCode in oArrayList)
							{
								if (document.Value.ToString().CompareTo(DocumentCode)==0 )
								{
									document.Selected = true ;
								}
							}				
						}
						if(dsTrasmissionInstDtls.Tables[0].Rows[0]["BO_STATUS"] != null)
						{
							hdnBoStatus.Value = dsTrasmissionInstDtls.Tables[0].Rows[0]["BO_STATUS"].ToString();
							if(hdnBoStatus.Value == "1002" )
							{
								cmdRelease.Disabled = true;
								cmdCancel.Disabled = true;
							}
							else if(hdnBoStatus.Value == "1003")
							{
								cmdCancel.Disabled = false;								
							}
							else if(hdnBoStatus.Value == "1013")
							{
								cmdReject.Disabled = false;								
							}
						}
						if(dsTrasmissionInstDtls.Tables[0].Rows[0]["ENTRY_BY"] != null)
						{
							hdnEntryBy.Value = dsTrasmissionInstDtls.Tables[0].Rows[0]["ENTRY_BY"].ToString();
							
						}
					}
				}
			}
		}
		
		
		private bool InitAccountTransmissionObj(ref AccountTrasmission oAccountTransmission)
		{
			try
			{	
												
				if(lstType.Value != "0")
				{
					oAccountTransmission.TransmissionType = lstType.Value;						
				}
				oAccountTransmission.Acct_closure_flag	= this.chkAccountClosure.Checked? "Y":"N";
				oAccountTransmission.SlipSeries			= this.txtSlipSeries.Value.ToString().Trim() ;
				oAccountTransmission.SlipNo				= this.txtSlipNo.Value.ToString().Trim() ;
								
				if(this.txtSourceClientId.Value.Length != 0)
					oAccountTransmission.ClientId		= Decimal.Parse(this.txtSourceDpId.Value.ToString().Trim()+ this.txtSourceClientId.Value.ToString().Trim() );
				
				oAccountTransmission.FirstHolderName    = txtSourceClientName.Value.Trim();
				oAccountTransmission.SecondHolderName   = txtSecondHolderName.Value.Trim();
				oAccountTransmission.ThirdHolderName	= txtThirdHolderName.Value.Trim();
				
				oAccountTransmission.ToDPId				= this.txtDPId.Value.ToString().Trim();
				
				if(optNSDL.Disabled)
				{
					oAccountTransmission.TargetDP		= "CDSL";
					oAccountTransmission.InstCode		= "M";
					oAccountTransmission.ToClientId		= this.txtToClientId.Value.ToString().Trim() ;
					
				}
				else
				{
					oAccountTransmission.TargetDP		= "NSDL";
					oAccountTransmission.InstCode		= "D";	
					oAccountTransmission.ToClientId		= this.txtTargetClientId.Value.ToString().Trim() ;
				}				
				oAccountTransmission.Remarks			= this.txtRemarks.Value.ToString().Trim();	

				oAccountTransmission.InstPurpose		= this.ddlInstPurpose.Value.ToString().Trim();
				//oAccountTransmission.InstConsideration  = this.txtInstConsideration.Value.ToString().Trim();								  					 
				oAccountTransmission.InstConsideration  =string.Empty;
				if(this.txtExecutionDate.Value.Trim()  != "dd/mm/yyyy" && this.txtExecutionDate.Value.Trim() != "")
					oAccountTransmission.ExecutionDate	= System.DateTime.Parse(this.txtExecutionDate.Value.Trim(),format);
				else
					oAccountTransmission.ExecutionDate	= System.DateTime.MinValue;
					
				if(this.txtBusinessDate.Value.Trim()   != "dd/mm/yyyy" && this.txtBusinessDate.Value.Trim() != "")
					oAccountTransmission.BusinessDate	= System.DateTime.Parse(this.txtBusinessDate.Value.Trim(),format);
				else
					oAccountTransmission.BusinessDate	= System.DateTime.MinValue;	
									
				oAccountTransmission.EntryBy			= oUserSession.UserId;				
				oAccountTransmission.EntryOn			= System.DateTime.Now;
				if(chkDPBillable.Checked)			
					oAccountTransmission.DPBillable		= "Y";
				else
					oAccountTransmission.DPBillable		= "N";
				
				if(chkCDSLBillable.Checked)
					oAccountTransmission.CDSLBillable	= "Y";
				else
					oAccountTransmission.CDSLBillable   = "N";
				
				oAccountTransmission.DemiseFlagHolder1 = Convert.ToChar(this.hdnDemiseFlagHolder1.Value);
				oAccountTransmission.DemiseFlagHolder2 = Convert.ToChar(this.hdnDemiseFlagHolder2.Value);
				oAccountTransmission.DemiseFlagHolder3 = Convert.ToChar(this.hdnDemiseFlagHolder3.Value);

				foreach(ListItem oLstItem in this.ChklstDocumentRecieved.Items) 
				{
					if (oLstItem.Selected) 
					{
						proofofDocument += int.Parse(oLstItem.Value);
					}
				}
				oAccountTransmission.DocumentList = this.proofofDocument  ;	
											
				return true;				
	
			}
			catch(Exception ex)
			{
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),ex.StackTrace);  
				lblMessage.Text = ex.Message;
				return false;
			}
		}

		private void LockControls()
		{							
			optNSDL.Disabled		 = true;
			lstType.Disabled		 = true;
			optCDSL.Disabled		 = true;			
			optAcctTransfer.Disabled = true;
			optInterDP.Disabled		 = true;		
			cmdCancel.Disabled		 = true;
			cmdClear.Disabled		 = true;
			cmdConfirm.Disabled		 = true;
			cmdReject.Disabled		 = true;
			cmdRelease.Disabled		 = true;
			cmdSave.Disabled		 = true;			
			cmdSearchTargetClient.Disabled = true;
			//cmdInstPurposeHelp.Disabled	   = true;
			cmdSearchDPId.Disabled		   = true;
			cmdSearchSourceClient.Disabled = true;
			cmdSetRejectionReason.Disabled = true;
			cmdSlipSearch.Disabled		   = true;
			ChklstDocumentRecieved.Enabled = false;
			chkAccountClosure.Disabled=true;
			chkDemiseFlagHolder1.Disabled = false;
			chkDemiseFlagHolder2.Disabled = false;
			chkDemiseFlagHolder3.Disabled = false;
			chkDPBillable.Disabled 		   = true;
			chkCDSLBillable.Disabled 		   = true;
			txtExecutionDate.Attributes["readonly"]		= "readonly"; 			
			txtSlipNo.Attributes["readonly"]			= "readonly"; 
			txtSlipSeries.Attributes["readonly"]		= "readonly"; 
			txtDPId.Attributes["readonly"]				= "readonly"; 
//			txtInstConsideration.Attributes["readonly"] = "readonly"; 
			ddlInstPurpose.Disabled		= true; 
			txtRemarks.Attributes["readonly"]			= "readonly"; 
			txtSecondHolderName.Attributes["readonly"]  = "readonly"; 
			txtSourceClientId.Attributes["readonly"]	= "readonly"; 
			txtThirdHolderName.Attributes["readonly"]	= "readonly"; 
			txtTargetClientId.Attributes["readonly"]	= "readonly"; 
			txtToClientId.Attributes["readonly"]		= "readonly"; 
			txtSourceClientName.Attributes["readonly"]  = "readonly"; 
		}
		private void ClearFields()
		{
			txtSlipNo.Value = "";
			txtSlipSeries.Value = "";
			txtDPId.Value = "IN";
//			txtInstConsideration.Value = "";
			ddlInstPurpose.Value = "0";
			txtRemarks.Value = "";
			txtSecondHolderName.Value = "";
			txtSourceClientId.Value=  "";
			txtThirdHolderName.Value = "";
			txtTargetClientId.Value = "";
			txtToClientId.Value = "";
			txtSourceClientName.Value = "";
			txtCDSLDPName.Value = "";
			txtCDSLClientName.Value = "";
			optNSDL.Checked = true;
			lstType.SelectedIndex	= 0;
			chkAccountClosure.Checked=false;
			chkDemiseFlagHolder1.Checked = false;
			chkDemiseFlagHolder2.Checked = false;
			chkDemiseFlagHolder3.Checked = false;
			chkCDSLBillable.Checked = false;
			chkDPBillable.Checked	= false;
			cmdConfirm.Visible = false;
			ChklstDocumentRecieved.Items.Clear();
			objAccountTransmission.mCdslConn = this.oConn;
			oDVRequiredDocuments = objAccountTransmission.GetRequiredDocuments("TRANSMISSION") ;
			this.ChklstDocumentRecieved.DataSource	   =  oDVRequiredDocuments ;			
			this.ChklstDocumentRecieved.DataBind();
		}
		
		private void BindXMLForRelease(DataSet dsTrasmissionInstDtls)
		{
			if(dsTrasmissionInstDtls != null)
			{
				if(dsTrasmissionInstDtls.Tables.Count > 0)
				{	
					if(dsTrasmissionInstDtls.Tables[0] != null)
					{
						dsTrasmissionInstDtls.Tables[0].TableName = "INSTDTLS";
					}																						
					XmlDataDocument oDoc = new XmlDataDocument(dsTrasmissionInstDtls);
					this.xmlTransmissionSecurityDetails.Document = oDoc;							
					this.trXmlTransmissionSecurityDetails.Style["display"] = "inline";				
				}
				else
				{
					this.trXmlTransmissionSecurityDetails.Style["display"] = "none";
					lblMessage.Text = "No Record Found.";
				}
			}
		}
		private void BindXML(DataSet dsTrasmissionInstDtls)
		{
			if(dsTrasmissionInstDtls != null)
			{
				if(dsTrasmissionInstDtls.Tables.Count > 0)
				{	
					if(dsTrasmissionInstDtls.Tables[0] != null)
					{
						dsTrasmissionInstDtls.Tables[0].TableName = "INSTDTLS";
					}
					if( TransMode == "X")	
					{										
						XmlDataDocument oDoc = new XmlDataDocument(dsTrasmissionInstDtls);
						this.xmlTransmissionSecurityDetails.Document = oDoc;							
						this.trXmlTransmissionSecurityDetails.Style["display"] = "inline";
					}
					
					if(dsTrasmissionInstDtls.Tables.Count > 1)
					{
						if(dsTrasmissionInstDtls.Tables[1] != null)
						{
							ErrTable = dsTrasmissionInstDtls.Tables[1];
							string strErrors="";
							for(int i =0 ; i < ErrTable.Rows.Count;i++)
							{
								strErrors += "<LI>" + ErrTable.Rows[i][1].ToString();
							}
							if(strErrors.Trim() !="")
							{
								this.divErrors.InnerHtml = strErrors ;
								this.divErrors.Style["display"] ="block"; 
								this.DivToggleErros.Style["display"] ="block"; 
								this.lblMessage.Text = objAccountTransmission.mLastError;						
								return;
							}
							else
							{						
								this.divErrors.InnerHtml = strErrors ;
								this.divErrors.Style["display"] ="none"; 
								this.DivToggleErros.Style["display"] ="none"; 
							}
						}
					}
					else
					{
						this.divErrors.InnerHtml="";
						this.divErrors.Style["display"] ="none"; 
						this.DivToggleErros.Style["display"] ="none"; 
					}
				}
				else
				{
					this.trXmlTransmissionSecurityDetails.Style["display"] = "none";
				}
			}			
		}
		private void cmdSave_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			
			try
			{
				if(TransMode == "N")
				{
					AccountTrasmission oAccountTransmission = new AccountTrasmission();
					objAccountTransmission.mCdslConn = this.oConn;
					string sWarinings = "FALSE";
					objAccountTransmission.Warnings = sWarinings;
					hdnHasWarnings.Value = "N";	
					if(InitAccountTransmissionObj(ref oAccountTransmission))
					{		
						
						dsTrasmissionInstDtls = objAccountTransmission.ManageAccountTransmissionDetails(ref oAccountTransmission,"C","N",CurrentPage,PageSize,ref totalRecords);

                        if (objAccountTransmission.Warnings.Trim() == "TRUE")
                        {
                           // cmdConfirm.Visible = true;
                            this.cmdConfirm.Style["display"] = "inline";
                            hdnWarnings.Value = hdnHasWarnings.Value = "Y";
                        }
                        else
                        {
                            //cmdConfirm.Visible = false;
                            this.cmdConfirm.Style["display"] = "none";
                            hdnWarnings.Value = hdnHasWarnings.Value = "N";
                        }

                        if (dsTrasmissionInstDtls != null)
						{
							if(dsTrasmissionInstDtls.Tables.Count > 0 )
							{								
								if(objAccountTransmission.RetValue.ToUpper() == "TRUE")
								{
									//ClearFields();
									SetViewMode();
								}
								string sResultMsg="";
								if(TransMode== "N")
								{
									if(dsTrasmissionInstDtls.Tables.Count > 1)
									{
										if(dsTrasmissionInstDtls.Tables[1].Rows.Count > 0)
										{
											sResultMsg = "Failed to Save Instruction. ";
											for(int i=0;i<dsTrasmissionInstDtls.Tables[1].Rows.Count;i++)
											{
												sResultMsg= sResultMsg + dsTrasmissionInstDtls.Tables[1].Rows[i].ItemArray[1].ToString();
											}
										}
										else
										{
                                            //cmdSave.Disabled=true;
                                            cmdSave.Attributes.Add("disabled", "disabled");
                                            cmdConfirm.Visible = false;
                                            this.cmdConfirm.Style["display"] = "none";
                                            sResultMsg = "Instruction saved successfully with id: " + objAccountTransmission.TransSrNo;
											hdnTransNo.Value=Convert.ToString(objAccountTransmission.TransSrNo);
										}
									}
									else
									{
                                        //cmdSave.Disabled=true;
                                        cmdSave.Attributes.Add("disabled", "disabled");
                                        cmdConfirm.Visible = false;
                                        this.cmdConfirm.Style["display"] = "none";
                                        sResultMsg = "Instruction saved successfully with id: " + objAccountTransmission.TransSrNo;
										hdnTransNo.Value=Convert.ToString(objAccountTransmission.TransSrNo);
									}
								}
								this.RegisterClientScriptBlock("","<script>alert(\"" + sResultMsg + "\");</script>");				
							}
						}
						else
						{
							lblMessage.Text = objAccountTransmission.mLastError;
						}		
					}
				}
				else
				{
					if(OPMode.ToUpper() == "MODIFY")
						cmdConfirm_ServerClick(sender,e);
					else
					{
						AccountTrasmission oAccountTransmission = new AccountTrasmission();
						objAccountTransmission.mCdslConn = this.oConn;
				
						if(InitAccountTransmissionObj(ref oAccountTransmission))
						{				
							dsTrasmissionInstDtls = objAccountTransmission.ManageAccountTransmissionDetails(ref oAccountTransmission,"N","Y",CurrentPage,PageSize,ref totalRecords);												
							if(dsTrasmissionInstDtls == null)
							{
								lblMessage.Text = oAccountTransmission.mLastError;
								return;
							}
							else 
							{
								if(dsTrasmissionInstDtls.Tables.Count > 0 )
								{
									BindXML(dsTrasmissionInstDtls);
									if(objAccountTransmission.RetValue.ToUpper() == "TRUE")
									{
										//ClearFields();
										SetViewMode();
									}
									string sResultMsg="";
									if(TransMode== "C")
									{
										if(dsTrasmissionInstDtls.Tables.Count > 1)
										{
											if(dsTrasmissionInstDtls.Tables[1].Rows.Count > 0)
											{
												sResultMsg = "Failed to Save Instruction. ";
												for(int i=0;i<dsTrasmissionInstDtls.Tables[1].Rows.Count;i++)
												{
													sResultMsg= sResultMsg + dsTrasmissionInstDtls.Tables[1].Rows[i].ItemArray[1].ToString();
												}
											}
											else
											{
                                                
												cmdSave.Disabled=true;
												sResultMsg = "Instruction saved successfully with id: " + objAccountTransmission.TransSrNo;
											}
										}
										else
										{
                                            
                                            cmdSave.Disabled=true;
											sResultMsg = "Instruction saved successfully with id: " + objAccountTransmission.TransSrNo;
										}
																				
									}
									else
									{
                                        //cmdSave.Attributes.Add("disabled", "disabled");
										sResultMsg = "Instruction saved successfully.";
									}
							
									this.RegisterClientScriptBlock("","<script>alert(\"" + sResultMsg + "\");</script>");				
								}
							}
							
						}
					}
				}
				
			}				
			catch(Exception ex)
			{
				lblMessage.Text = "Error to save instruction: " +  ex.Message;
			}		
		}

		private void cmdConfirm_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			
			try
			{
				AccountTrasmission oAccountTransmission = new AccountTrasmission();
				objAccountTransmission.mCdslConn = this.oConn;
				
				if(InitAccountTransmissionObj(ref oAccountTransmission))
				{				
					dsTrasmissionInstDtls = objAccountTransmission.ManageAccountTransmissionDetails(ref oAccountTransmission,"C","Y",CurrentPage,PageSize,ref totalRecords);												
					if(dsTrasmissionInstDtls != null)
					{
						if(dsTrasmissionInstDtls.Tables.Count > 0 )
						{
							BindXML(dsTrasmissionInstDtls);
							if(objAccountTransmission.RetValue.ToUpper() == "TRUE")
							{
								//ClearFields();
								SetViewMode();
							}
							string sResultMsg="";
							if(TransMode== "N")
							{
								if(dsTrasmissionInstDtls.Tables.Count > 1)
								{
									if(dsTrasmissionInstDtls.Tables[1].Rows.Count > 0)
									{
										sResultMsg = "Failed to Save Instruction.";
									}
									else
									{
                                        cmdConfirm.Disabled = true;
										sResultMsg = "Instruction saved successfully with id: " + objAccountTransmission.TransSrNo;
										hdnTransNo.Value=Convert.ToString(objAccountTransmission.TransSrNo);
									}
								}
								else
								{
                                    cmdConfirm.Disabled = true;
                                    sResultMsg = "Instruction saved successfully with id: " + objAccountTransmission.TransSrNo;
									hdnTransNo.Value=Convert.ToString(objAccountTransmission.TransSrNo);
								}
							}
							else
							{

                              
                                sResultMsg = "Instruction Modified successfully.";
							}
							
							this.RegisterClientScriptBlock("","<script>alert(\"" + sResultMsg + "\");</script>");				
						}
					}
					else
					{
						lblMessage.Text = objAccountTransmission.mLastError;
					}			
				}		
			}
			catch(Exception ex)
			{
				lblMessage.Text = "Error to confirm instruction :" + ex.Message;
			}	
		}

		private void cmdBack_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			Server.Transfer("INST_SearchTransmission.aspx");
		}

		private void cmdRelease_ServerClick(object sender, System.EventArgs e)
		{
			int totalRecords1=0;
			hdnCurrentPage.Value="1";
			if(TransMode == "X")
			{
				try
				{
			
					System.Data.DataTable ErrTable = new DataTable();
					eDPBOS.CDSL.InstructionMngr  oInstmngr 	=  new eDPBOS.CDSL.InstructionMngr();	
					oInstmngr.ConnCdsl = this.oConn;
						
					DataSet dsInstListForRelease = new DataSet();
					string RetVal = "";
					string RetMessage = "";
					string sInstructions = "";
					char[] delim = {','};
					char[] delimDollar = {'$'};
					char[] delimHash = {'#'};
					string  Instructions = "" ;
					string ClientTimeStamp ="";
					string tClientStamp = "";
					DateTime dtTempStamp ;			
					if(Request.Form["chkStatus"]!= null )
					{
						sInstructions = Request.Form["chkStatus"].ToString();
				
						string [] tmpInstList =  Request.Form["chkStatus"].Split(delim);

				
						for ( int i=0; i < tmpInstList.Length ; i++)
						{
							int startIndex = tmpInstList[i].IndexOf('#') + 1;
							int endIndex = tmpInstList[i].IndexOf('$') - 2;
							Instructions = Instructions + tmpInstList[i].Substring(startIndex,endIndex) + ",";
						}
				
						for ( int i=0; i < tmpInstList.Length ; i++)
						{
							int startIndex = tmpInstList[i].IndexOf('$') + 1;
							int endIndex = tmpInstList[i].Length - startIndex ;
							string tmpClientStamp  = "";
							
							tmpClientStamp = tmpInstList[i].Substring(startIndex,endIndex);
							if(tmpClientStamp != "")
							{					
								dtTempStamp  = System.DateTime.Parse(tmpClientStamp);					
								tClientStamp = dtTempStamp.ToString("yyyy-MM-dd HH:mm:ss.fff");					
								ClientTimeStamp = ClientTimeStamp + tClientStamp + ",";						
							}
						}
								
						int numberOfInst  = sInstructions.Length ;										
						string sInstCodeId;
					}
						
					string ReleaseAllFlag = "N";
					int totalRecs = 0;
					string strUserID	 = hdnEntryBy.Value;
					string strInstCode	 = "";
					if(optAcctTransfer.Checked)
						strInstCode = "E";
					else
						strInstCode	= "D";
				
					string strBOStatus	 = "";
					if(hdnBoStatus.Value != "")
						strBOStatus = hdnBoStatus.Value;
					else
						strBOStatus = "1001";
				
					string strSlipSeries = txtSlipSeries.Value;
					string strSlipNo	 = txtSlipNo.Value;
					string strInstId	 = txtInstId.Value;
					decimal iSourceClientId = Decimal.Parse(txtSourceDpId.Value+ txtSourceClientId.Value);
			
					DateTime EntryOn;
					DateTime ExecDate;
			
					if (this.txtBusinessDate.Value.Trim()!="dd/mm/yyyy" )
						EntryOn  = System.DateTime.Parse(this.txtBusinessDate.Value,format) ;
					else 
						EntryOn = System.DateTime.MinValue ;
					
					if (this.txtExecutionDate.Value.Trim()!="dd/mm/yyyy" )
						ExecDate  = System.DateTime.Parse(this.txtExecutionDate.Value,format) ;
					else 
						ExecDate = System.DateTime.MinValue ;
					
			
					int DPMStstus		= -1;
					int currentPage		= 1;
					int pageSize		= 2000;
					int totalRecords;
					string	sLocId = "";
					string sBranchCode = "";
					string sCCID= hdnCcid.Value;
					string sMarketType = hdnMktType.Value;
					string sSettlementNo = "";				
					string retWarning = "";
					string retMessage = "";
			
					dsInstListForRelease = oInstmngr.ReleaseAllInstructions(strUserID,strInstCode,strBOStatus,strSlipSeries,
						strSlipNo,strSlipNo,strInstId,strInstId,""
						,"" ,iSourceClientId,iSourceClientId,EntryOn,EntryOn,ExecDate,ExecDate,DPMStstus,currentPage,
						pageSize,oUserSession.UserId,												
						ref totalRecs,"",sBranchCode,sCCID,sMarketType,sSettlementNo,ReleaseAllFlag,sInstructions, ref RetVal,ref retWarning );

					if( RetVal.Trim().ToUpper() == "TRUE")
					{
						string sResultMsg = "<TR><TD>"+"</TD><TD>"+"</TD></TR>";
						DataTableCollection dtColl=dsInstListForRelease.Tables;
						foreach(DataTable dt in dtColl )
						{
							DataRowCollection drColl=dt.Rows;
							foreach(DataRow dr in drColl)
							{
								sResultMsg += "<TR><TD>"+dr[0].ToString()+"</TD><TD>"+dr[2].ToString()+"</TD></TR>";
							}
						}
						this.RegisterClientScriptBlock("","<script>DisplayOperationResult(\"" + sResultMsg + "\");</script>");
				
						this.divErrors.InnerHtml="";
						this.divErrors.Style["display"] ="none"; 
						this.DivToggleErros.Style["display"] ="none"; 			

					}				
					else
					{				
						if(dsInstListForRelease == null) 
						{			
							this.lblMessage.Text = oInstmngr.GetLastError();
							return ;
						}
						else
						{
							int cnt=0;
							cnt = dsInstListForRelease.Tables[0].Rows.Count;
							if(dsInstListForRelease.Tables[0].Rows.Count!=0)
							{
								this.divErrors.Style["display"] ="block"; 
								this.DivToggleErros.Style["display"] ="block"; 
								this.s1.InnerText ="Show Errors"; 							

								XmlDataDocument docReleaseInstList = new XmlDataDocument(dsInstListForRelease); 		
								this.XmlReleaseAllInst.Document = docReleaseInstList ;
			
							}
						}
					}		
					if(Request.QueryString["TRANSNO"] != null)
					{
						strTransNo	    = Request.QueryString["TRANSNO"];
						AccountTrasmission oAccountTransmission = new AccountTrasmission();
						oAccountTransmission.mCdslConn = this.oConn;
				
						dsTrasmissionInstDtls = oAccountTransmission.GetAcctTransmissionDtlsForRelease(int.Parse(strTransNo),CurrentPage,PageSize,ref totalRecords1);
						if(dsTrasmissionInstDtls == null)
						{
							lblMessage.Text = oAccountTransmission.mLastError;
							return;
						}
						this.lblPageDetails.Text =  "Page number :<b>" + CurrentPage +"</b>"+" Total records :<b>" + totalRecords1 +"</b>" ; 			
			
						int totpage = (totalRecords1%PageSize !=0)?(totalRecords1/PageSize)+1:(totalRecords1/PageSize);
						hdnLastPage.Value = totpage.ToString(); 
						//this.hdnCurrentPage.Value=CurrentPage.ToString();
						this.hdnTotalPage.Value=totalRecords1.ToString();
						if(totpage==0) totpage=1; 
						this.lblPageDetails.Text =  "Page :<b>" + CurrentPage +" of "+ totpage  +"</b>";				
						this.lblTotalRecords.Text  = " Total records :<b>" + totalRecords1 +"</b>" ; 							

						if (totalRecords1 >  CurrentPage * PageSize)				
						{
							this.cmdNext.Style["display"]="inline";
							this.cmdLast.Style["display"]="inline";
							this.CmdPrev.Style["display"]="inline";
							this.cmdFirst.Style["display"]="inline";
							
							this.cmdNext.Enabled=true;
							this.cmdLast.Enabled=true;
						}
						else 				
						{
							this.cmdNext.Enabled=false;
							this.cmdLast.Enabled=false; 
						}
						if(dsTrasmissionInstDtls != null)
						{
							if(dsTrasmissionInstDtls.Tables.Count > 0 )
							{
								FillForm(dsTrasmissionInstDtls);
								BindXMLForRelease(dsTrasmissionInstDtls);
							}
						}
						else
						{
							lblMessage.Text = oAccountTransmission.mLastError;
						}
					}
				}
				catch (Exception ex)
				{
					lblMessage.Text = ex.Message;
				}
			}
			else
			{
				try
				{
					eDPBOS.CDSL.InstructionMngr  oInstmngr 	=  new eDPBOS.CDSL.InstructionMngr();	
					oInstmngr.ConnCdsl = this.oConn;
					string RetVal = "";
					string RetMessage = "";
					if(oInstmngr.ManageAcctTransmissionInstructions(strTransNo,"RELEASE","",oUserSession.UserId,ref RetMessage))
					{
						string sMsg="";
						sMsg = "<script> alert(\""+RetMessage+"\") </script>" ;					
						Page.RegisterClientScriptBlock("Script" ,sMsg) ;
						SetViewMode();
					}
					else
					{
						string sMsg="";
						sMsg = "<script> alert(\""+RetMessage+"\") </script>" ;					
						Page.RegisterClientScriptBlock("Script" ,sMsg) ;
					}
				}
				catch(Exception ex)
				{
					lblMessage.Text = ex.Message;
				}
			
			}
		}

		private void cmdReject_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;	
			hdnCurrentPage.Value="1";
			eDPBOS.CDSL.InstructionMngr  oInstMngr = new eDPBOS.CDSL.InstructionMngr();	
			if(TransMode == "X")
			{
				try 
				{
					oInstMngr.ConnCdsl = this.oConn;											
					ArrayList InstList = new ArrayList(); 			
					string instCode;
					string instId ; 
					DateTime timeStamp ;
					char[] delim = {','};
					char[] delimDollar = {'$'};
					char[] delimHash = {'#'};
								
					if(Request.Form["chkStatus"]!= null )
					{
						string RejectionCode ;
						try
						{
							RejectionCode = hdnRejectionCode.Value ;
						}
						catch
						{
							RejectionCode = "";
						}

						string [] Instructions =  Request.Form["chkStatus"].Split(delim);					
						int numberOfInst  = Instructions.Length ;															
						string sInstCodeId;
						string sResultMsg="<TR><TH>INST ID</TH><TH>RESPONSE</TH></TR>";
						for (int i=0 ; i<numberOfInst ; i++)
						{	                        														
							sInstCodeId = Instructions[i].Split(delimDollar)[0];
							instCode	= sInstCodeId.Split(delimHash)[0];
							instId		= sInstCodeId.Split(delimHash)[1];
							timeStamp	= 	System.DateTime.Parse(Instructions[i].Split(delimDollar)[1]);			
						
							string []sResponse = oInstMngr.RejectInstruction(instCode, instId,RejectionCode ,timeStamp);
							retValueReleaseOprtn.Add(sResponse);
							sResultMsg += "<TR><TD>"+sResponse[0].ToString()+"</TD><TD>"+sResponse[1].ToString()+"</TD></TR>";
						}	
						this.RegisterClientScriptBlock("","<script>DisplayOperationResult(\"" + sResultMsg + "\");</script>");
				 	
						hdnRejectionCode.Value = "";									
					}	
				
					if(Request.QueryString["TRANSNO"] != null)
					{
						strTransNo	    = Request.QueryString["TRANSNO"];
						AccountTrasmission oAccountTransmission = new AccountTrasmission();
						oAccountTransmission.mCdslConn = this.oConn;
				
						dsTrasmissionInstDtls = oAccountTransmission.GetAcctTransmissionDtlsForRelease(int.Parse(strTransNo),CurrentPage,PageSize,ref totalRecords);
						if(dsTrasmissionInstDtls == null)
						{
							lblMessage.Text = oAccountTransmission.mLastError;
							return;
						}
						this.lblPageDetails.Text =  "Page number :<b>" + CurrentPage +"</b>"+" Total records :<b>" + totalRecords +"</b>" ; 			
			
						int totpage = (totalRecords%PageSize !=0)?(totalRecords/PageSize)+1:(totalRecords/PageSize);
						hdnLastPage.Value = totpage.ToString(); 
						//this.hdnCurrentPage.Value=CurrentPage.ToString();
						this.hdnTotalPage.Value=totalRecords.ToString();
						if(totpage==0) totpage=1; 
						this.lblPageDetails.Text =  "Page :<b>" + CurrentPage +" of "+ totpage  +"</b>";				
						this.lblTotalRecords.Text  = " Total records :<b>" + totalRecords +"</b>" ; 							

						if (totalRecords >  CurrentPage * PageSize)				
						{
							this.cmdNext.Style["display"]="inline";
							this.cmdLast.Style["display"]="inline";
							this.CmdPrev.Style["display"]="inline";
							this.cmdFirst.Style["display"]="inline";
							
							this.cmdNext.Enabled=true;
							this.cmdLast.Enabled=true;
						}
						else 				
						{
							this.cmdNext.Enabled=false;
							this.cmdLast.Enabled=false; 
						}
						FillForm(dsTrasmissionInstDtls);
						BindXMLForRelease(dsTrasmissionInstDtls);
					}						
				}
				catch (Exception ex)
				{
					this.lblMessage.Text = "Reject operation exception ," + ex.Message ;	
				
				}
			}
			else
			{
				try
				{
					oInstMngr = new eDPBOS.CDSL.InstructionMngr();
					oInstMngr.ConnCdsl = this.oConn;
						
					string RetVal = "";
					string RetMessage = "";
					string RejectionCode ;
					try
					{
						RejectionCode = hdnRejectionCode.Value;
					}
					catch
					{
						RejectionCode = "";
					}

					if(oInstMngr.ManageAcctTransmissionInstructions(strTransNo,"REJECT",RejectionCode,oUserSession.UserId,ref RetMessage))
					{
						string sMsg="";
						sMsg = "<script> alert(\""+RetMessage+"\") </script>" ;					
						Page.RegisterClientScriptBlock("Script" ,sMsg) ;
						SetViewMode();
					}
					else
					{
						string sMsg="";
						sMsg = "<script> alert(\""+RetMessage+"\") </script>" ;					
						Page.RegisterClientScriptBlock("Script" ,sMsg) ;
					}
				}
				catch(Exception ex)
				{
					lblMessage.Text = ex.Message;
				}
			
			}
		}

		private void cmdCancel_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;	
			hdnCurrentPage.Value="1";
			eDPBOS.CDSL.InstructionMngr  oInstMngr = new eDPBOS.CDSL.InstructionMngr();	
			if(TransMode == "X")
			{
				try 
				{
					oInstMngr.ConnCdsl = this.oConn;											
					ArrayList InstList = new ArrayList(); 			
					string instCode ; 
					string instId ; 
					DateTime timeStamp ;
					char[] delim = {','};
					char[] delimDollar = {'$'};
					char[] delimHash = {'#'}; 
					if(Request.Form["chkStatus"]!= null )
					{
						string RejectionCode ;
						try
						{
							RejectionCode = hdnRejectionCode.Value;
						}
						catch
						{
							RejectionCode = "";
						}

						string [] Instructions =  Request.Form["chkStatus"].Split(delim);					
						int numberOfInst  = Instructions.Length ;															
						string sInstCodeId;
						string sResultMsg="<TR><TH>INST ID</TH><TH>RESPONSE</TH></TR>";
						for (int i=0 ; i<numberOfInst ; i++)
						{	
							sInstCodeId = Instructions[i].Split(delimDollar)[0];
							instCode	= sInstCodeId.Split(delimHash)[0];
							instId		= sInstCodeId.Split(delimHash)[1];
							timeStamp	= System.DateTime.Parse(Instructions[i].Split(delimDollar)[1]);
							oInstMngr.ConnCdsl = this.oConn;																						
							string []sResponse = oInstMngr.CancelInstruction(instCode, instId,RejectionCode,timeStamp);
							retValueReleaseOprtn.Add(sResponse);
							sResultMsg += "<TR><TD>"+sResponse[0].ToString()+"</TD><TD>"+sResponse[1].ToString()+"</TD></TR>";
						}
						this.RegisterClientScriptBlock("","<script>DisplayOperationResult(\"" + sResultMsg.Replace(Environment.NewLine,"<br/>") + "\");</script>");
					}				
				

					if(Request.QueryString["TRANSNO"] != null)
					{
						strTransNo	    = Request.QueryString["TRANSNO"];
						AccountTrasmission oAccountTransmission = new AccountTrasmission();
						oAccountTransmission.mCdslConn = this.oConn;
				
						dsTrasmissionInstDtls = oAccountTransmission.GetAcctTransmissionDtlsForRelease(int.Parse(strTransNo),CurrentPage,PageSize,ref totalRecords);
						if(dsTrasmissionInstDtls == null)
						{
							lblMessage.Text = oAccountTransmission.mLastError;
							return;
						}
						this.lblPageDetails.Text =  "Page number :<b>" + CurrentPage +"</b>"+" Total records :<b>" + totalRecords +"</b>" ; 			
			
						int totpage = (totalRecords%PageSize !=0)?(totalRecords/PageSize)+1:(totalRecords/PageSize);
						hdnLastPage.Value = totpage.ToString(); 
						//this.hdnCurrentPage.Value=CurrentPage.ToString();
						this.hdnTotalPage.Value=totalRecords.ToString();
						if(totpage==0) totpage=1; 
						this.lblPageDetails.Text =  "Page :<b>" + CurrentPage +" of "+ totpage  +"</b>";				
						this.lblTotalRecords.Text  = " Total records :<b>" + totalRecords +"</b>" ; 							

						if (totalRecords >  CurrentPage * PageSize)				
						{
							this.cmdNext.Style["display"]="inline";
							this.cmdLast.Style["display"]="inline";
							this.CmdPrev.Style["display"]="inline";
							this.cmdFirst.Style["display"]="inline";
							
							this.cmdNext.Enabled=true;
							this.cmdLast.Enabled=true;
						}
						else 				
						{
							this.cmdNext.Enabled=false;
							this.cmdLast.Enabled=false; 
						}
						FillForm(dsTrasmissionInstDtls);
						BindXMLForRelease(dsTrasmissionInstDtls);
					}
				}
				catch (Exception ex)
				{
					this.lblMessage.Text = "Cancel operation exception ," + ex.Message ;	
					
				}
			}

			else
			{
				try
				{
					eDPBOS.CDSL.InstructionMngr  oInstmngr 	=  new eDPBOS.CDSL.InstructionMngr();	
					oInstmngr.ConnCdsl = this.oConn;
					string RetVal = "";
					string RetMessage = "";

					string RejectionCode ;
					try
					{
						RejectionCode = hdnRejectionCode.Value;
					}
					catch
					{
						RejectionCode = "";
					}

					if(oInstmngr.ManageAcctTransmissionInstructions(strTransNo,"CANCLE",RejectionCode,oUserSession.UserId,ref RetMessage))
					{
						string sMsg="";   
						sMsg = "<script> alert(\""+RetMessage+"\") </script>" ;					
						Page.RegisterClientScriptBlock("Script" ,sMsg) ;
						SetViewMode();
					}
					else
					{
						string sMsg="";
						sMsg = "<script> alert(\""+RetMessage+"\") </script>" ;					
						Page.RegisterClientScriptBlock("Script" ,sMsg) ;
					}
				}
				catch(Exception ex)
				{
					lblMessage.Text = ex.Message;
				}
			}
		}
		
		public void SetViewMode()
		{
			this.cmdCancel.Style["display"] = "none";
			this.cmdReject.Style["display"] = "none";
			this.cmdRelease.Style["display"] = "none";
			this.cmdSetRejectionReason.Style["display"]	= "none";
			//this.cmdConfirm.Style["display"] = "none";
			
			if(OPMode.ToUpper() == "MODIFY")
			{
				this.cmdBack.Style["display"] = "inline";
				this.cmdSave.Style["display"] = "none";
				this.cmdClear.Style["display"] = "none";
				LockControls();
			}
			else
			{
				this.cmdBack.Style["display"] = "none";
				this.cmdSave.Style["display"] = "inline";
				this.cmdClear.Style["display"] = "inline";
			}
		}
		public void GetHoldingsForRelease()
		{
			strSlipNo		= Request.QueryString["SLIP_NO"];
			if(strSlipNo != "")
			{
				if(strTransNo=="")
					strTransNo=hdnTransNo.Value;
				AccountTrasmission oAccountTransmission = new AccountTrasmission();
				oAccountTransmission.mCdslConn = this.oConn;
				dsTrasmissionInstDtls = oAccountTransmission.GetAcctTransmissionDtlsForRelease(int.Parse(strTransNo),CurrentPage,PageSize,ref totalRecords);
				if(dsTrasmissionInstDtls == null)
				{
					lblMessage.Text = oAccountTransmission.mLastError;
					return;
				}
				this.lblPageDetails.Text =  "Page number :<b>" + CurrentPage +"</b>"+" Total records :<b>" + totalRecords +"</b>" ; 			
			
				int totpage = (totalRecords%PageSize !=0)?(totalRecords/PageSize)+1:(totalRecords/PageSize);
				hdnLastPage.Value = totpage.ToString(); 
				//this.hdnCurrentPage.Value=CurrentPage.ToString();
				this.hdnTotalPage.Value=totalRecords.ToString();
				if(totpage==0) totpage=1; 
				this.lblPageDetails.Text =  "Page :<b>" + CurrentPage +" of "+ totpage  +"</b>";				
				this.lblTotalRecords.Text  = " Total records :<b>" + totalRecords +"</b>" ; 							

				if (totalRecords >  CurrentPage * PageSize)				
				{
					this.cmdNext.Style["display"]="inline";
					this.cmdLast.Style["display"]="inline";
					this.CmdPrev.Style["display"]="inline";
					this.cmdFirst.Style["display"]="inline";
							
					this.cmdNext.Enabled=true;
					this.cmdLast.Enabled=true;
				}
				else 				
				{
					this.cmdNext.Enabled=false;
					this.cmdLast.Enabled=false; 
				}
				if(dsTrasmissionInstDtls == null || dsTrasmissionInstDtls.Tables.Count == 0 || dsTrasmissionInstDtls.Tables[0].Rows.Count == 0) 
				{					
					this.lblMessage.Text = "No record found";
					LockControls();
				}
				else
				{
					FillForm(dsTrasmissionInstDtls);
					if(TransMode == "X")
					{
						BindXMLForRelease(dsTrasmissionInstDtls);
					}
				}
			}
		}
		public void GetHoldingDetails()
		{
			if(this.CurrentPage==1)
			{
				this.CmdPrev.Enabled = false ; 
				this.cmdFirst.Enabled = false ; 
			}
			else
			{
				this.CmdPrev.Style["display"]="inline";
				this.cmdFirst.Style["display"]="inline";
				this.CmdPrev.Enabled = true ; 
				this.cmdFirst.Enabled = true; 
			}

			int totalRecords =0 ;
			DataSet dsHoldingDetails = new DataSet();
			eDPBOS.CDSL.InstructionMngr  oInstmngr 	=  new eDPBOS.CDSL.InstructionMngr();	
			oInstmngr.ConnCdsl = this.oConn;
			//string VoucherNo=Request.QueryString["VoucherNo"].ToString();
			dsHoldingDetails=oInstmngr.getdsHoldingDetails(System.Int32.Parse(this.txtSourceClientId.Value.ToString().Trim() ),CurrentPage,PageSize,ref totalRecords);
			this.lblPageDetails.Text =  "Page number :<b>" + CurrentPage +"</b>"+" Total records :<b>" + totalRecords +"</b>" ; 			
			
			int totpage = (totalRecords%PageSize !=0)?(totalRecords/PageSize)+1:(totalRecords/PageSize);
			hdnLastPage.Value = totpage.ToString(); 
			//this.hdnCurrentPage.Value=CurrentPage.ToString();
			this.hdnTotalPage.Value=totalRecords.ToString();
			if(totpage==0) totpage=1; 
			this.lblPageDetails.Text =  "Page :<b>" + CurrentPage +" of "+ totpage  +"</b>";				
			this.lblTotalRecords.Text  = " Total records :<b>" + totalRecords +"</b>" ; 							

			if (totalRecords >  CurrentPage * PageSize)				
			{
				this.cmdNext.Style["display"]="inline";
				this.cmdLast.Style["display"]="inline";
				this.CmdPrev.Style["display"]="inline";
				this.cmdFirst.Style["display"]="inline";
							
				this.cmdNext.Enabled=true;
				this.cmdLast.Enabled=true;
			}
			else 				
			{
				this.cmdNext.Enabled=false;
				this.cmdLast.Enabled=false; 
			}
            if (hdnWarnings.Value.Trim() == "Y")
            {
                cmdConfirm.Visible = true;
                this.cmdConfirm.Style["display"] = "inline";
            }
            else
            {
                cmdConfirm.Visible = false;
                this.cmdConfirm.Style["display"] = "none";
            }
            if (dsHoldingDetails != null)
			{
				if(dsHoldingDetails.Tables.Count > 0)
				{
					BindXML(dsHoldingDetails);
				}
			}
			else
			{
			}
		}
		private void cmdFirst_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			CurrentPage =1;
			this.hdnCurrentPage.Value=CurrentPage.ToString();
			this.lblPageDetails.Text=CurrentPage.ToString();
			if(Request.QueryString["MODE"] != null || hdnTransNo.Value!="")
				GetHoldingsForRelease();
			else
			{
				GetHoldingDetails();
				cmdConfirm.Visible=true;
			}
			//this.BindXmlViewAllEntriesVoucher();
			this.cmdFirst.Enabled=false;
			this.CmdPrev.Enabled=false;
		}

		private void CmdPrev_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			
			CurrentPage=System.Int32.Parse(this.hdnCurrentPage.Value.ToString());
			CurrentPage=CurrentPage - 1;
			if (CurrentPage <= 0) 
				CurrentPage =1;
			this.hdnCurrentPage.Value=CurrentPage.ToString();
			this.lblPageDetails.Text=CurrentPage.ToString();
			if(Request.QueryString["MODE"] != null || hdnTransNo.Value!="")
				GetHoldingsForRelease();
			else
			{
				GetHoldingDetails();
				cmdConfirm.Visible=true;
			}
			//this.BindXmlViewAllEntriesVoucher();
			if(CurrentPage==1)
			{
				this.cmdFirst.Enabled=false;
				this.CmdPrev.Enabled=false;
			}
			else
			{
				this.cmdFirst.Enabled=true;
				this.CmdPrev.Enabled=true;
			}
		}

		private void cmdNext_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			
			CurrentPage=System.Int32.Parse(this.hdnCurrentPage.Value.ToString());
			CurrentPage=CurrentPage + 1;
			this.hdnCurrentPage.Value=CurrentPage.ToString();
			this.lblPageDetails.Text=CurrentPage.ToString();			
			if(Request.QueryString["MODE"] != null || hdnTransNo.Value!="")
				GetHoldingsForRelease();
			else
			{
				GetHoldingDetails();
				cmdConfirm.Visible=true;
			}
			//this.BindXmlViewAllEntriesVoucher();
			this.cmdFirst.Enabled=true;
			this.CmdPrev.Enabled=true;
		}

		private void cmdLast_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			
			CurrentPage= System.Int32.Parse(this.hdnLastPage.Value.ToString());
			hdnCurrentPage.Value=CurrentPage.ToString();
			this.lblPageDetails.Text=CurrentPage.ToString();
			if(Request.QueryString["MODE"] != null || hdnTransNo.Value!="")
				GetHoldingsForRelease();
			else
			{
				GetHoldingDetails();
				cmdConfirm.Visible=true;
			}
			//this.BindXmlViewAllEntriesVoucher();
			if(System.Int32.Parse(this.hdnTotalPage.Value.ToString()) > 1)
			{
				this.CmdPrev.Enabled=true;
				this.cmdFirst.Enabled=true;
				
			}
		}
	}
}
