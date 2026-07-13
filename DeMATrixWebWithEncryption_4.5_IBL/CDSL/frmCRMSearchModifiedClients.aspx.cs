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
using System.Xml ;
using System.Data.SqlClient ;
using CrystalDecisions.Shared;
using CrystalDecisions.ReportSource;
using CrystalDecisions.CrystalReports.Engine;
using eDPBOS.CDSL.Resources.RPT;

namespace eDPBOS.CDSL
{ 
	
	/// <summary>
	/// Summary description for frmCRMSearchModifiedClients.
	/// </summary>
	/// 
	public class frmCRMSearchModifiedClients : System.Web.UI.Page
	{
		protected System.Data.SqlClient.SqlConnection oSYSCon ;
		protected System.Data.SqlClient.SqlConnection oCDSLCon;
		private eDPBOS.ConnectionManager oConnMngr = null ; 
		private eDPBOS.ConnectionManager oCDSLMngr = null ; 
		private eDPBOS.UserSession oUserSession = null ;
		protected System.Data.DataView oDVClientAccounts = null;  
		protected System.Data.DataView oDVTransactionStatus = null ; 
		protected System.Data.DataView oDVBeneficiaryStatus = null ; 
		cClientAccountModification cliAccMod;
		protected string strUserId ;
		int CurrentPage;
		protected DataSet dsClientAccountList = null ;
		protected int PageSize = 10;
		protected string statusCode = "0" ;
		private ArrayList  retValueReleaseOprtn = new ArrayList();
		private ArrayList  retValueCancelOprtn = new ArrayList();
		private string sBDOPId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtFromDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtToDate;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPanelDisplay;
		private bool bSessionExpired = false ;
		protected System.Web.UI.WebControls.Label lblTitle;
		protected System.Web.UI.WebControls.CheckBoxList chkModificationFor;
		protected System.Web.UI.WebControls.Label lblStatus;
		protected System.Web.UI.WebControls.DropDownList lstStatus;
		protected System.Web.UI.WebControls.CheckBoxList chkLstAcctType;
		protected System.Web.UI.HtmlControls.HtmlGenericControl divErrors;
		protected System.Web.UI.WebControls.Label lblMsg;
		protected System.Web.UI.WebControls.Button cmdFirst;
		protected System.Web.UI.WebControls.Button cmdPrev;
		protected System.Web.UI.WebControls.Label currentpg;
		protected System.Web.UI.WebControls.Label TotalPg;
		protected System.Web.UI.WebControls.Label lblPageDetails;
		protected System.Web.UI.WebControls.Button cmdNext;
		protected System.Web.UI.WebControls.Button cmdLast;
		protected System.Web.UI.WebControls.Label lblTotRecs;
		protected System.Web.UI.WebControls.Xml XmlClientAccountLookup;
		protected System.Web.UI.HtmlControls.HtmlInputText txtFromClientId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtToClientId;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optAny;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optExact;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientName;
		protected System.Web.UI.HtmlControls.HtmlGenericControl chkList;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBranchCode;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBranchName;
		protected System.Web.UI.HtmlControls.HtmlSelect lstAccntType;
		protected System.Web.UI.HtmlControls.HtmlSelect lstAcctSubType;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchClientAcct;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtSelectedItem;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtCommand;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtLastModifiedOn;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBDOPId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnModification;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNumberOfRecords;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtAcctType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrentPage;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdbBillRateCode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcctType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrentUserId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnEntryBy;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnLastPage;
		protected System.Web.UI.HtmlControls.HtmlInputHidden RptXml;
		protected System.Web.UI.HtmlControls.HtmlInputHidden ExportType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientName;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPANNameChkMsg;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnIPVChkMsg;
		protected System.Web.UI.HtmlControls.HtmlInputHidden HdnAcctSubType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden HdnAcctTypeValue;
		protected System.Web.UI.HtmlControls.HtmlInputHidden HdnAcctSubTypeValue;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdViewDetails;
		protected System.Web.UI.HtmlControls.HtmlTableRow trPaging;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSelectedClient;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSelectedModId;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdRelease;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdCancle;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdReject;
        //code by navnath
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdSetRejectionReason;
        protected System.Web.UI.WebControls.DropDownList ddlpagesize;
        //end code by navnath
		protected System.Web.UI.HtmlControls.HtmlTable pnlClientAccountSearch;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdModify1;
		protected System.Web.UI.HtmlControls.HtmlSelect lstSrcApplication;	
		private string OpMode="";
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejectionCode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBoStatus;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcType;
		protected System.Web.UI.HtmlControls.HtmlGenericControl DivToggleErros;
		protected System.Web.UI.HtmlControls.HtmlGenericControl s1;
		private string OpAction="";
        private cClientAccountModification cliAccMod1 = null;  //added by navnath
        protected System.Web.UI.HtmlControls.HtmlInputText txtModifiedBy;

        private void Page_PreRender(object sender, System.EventArgs e)
		{
			if (bSessionExpired)
			{
				string sClientScript;
				sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
				this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);
			}
			int cnt=0;
			foreach(ListItem li in lstStatus.Items)
			{
				if(li.Selected == true)
					cnt++;
			}
			if(cnt > 1)
				lstStatus.Items[0].Selected=false;

			cnt=0;
			/*foreach(ListItem li in lstBeneficiaryStatus.Items)
			{
				if(li.Selected == true)
					cnt++;
			}
			if(cnt > 1)
				lstBeneficiaryStatus.Items[0].Selected=false;*/
			
		}
			
		private void Page_Unload(object sender, System.EventArgs e)
		{
			if (bSessionExpired)
			{
				string sClientScript;
				sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
				this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);
			}
			else
			{
				try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); } 
				catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); }
				
				try
				{
					oConnMngr.ReleaseDBConnection(); 
					oCDSLMngr.ReleaseDBConnection(); 
				}
				catch{}

				try{Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Unload of" + this.Page.ToString());} 
				catch{Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Unload of" + this.Page.ToString());}
			}
		}
		private void outXmlForBeneficiaryAcctTypes()
		{
			//General Details : Render xml for Account Type 			
			AccountManager oAM = new AccountManager();
			oAM.ConnCdsl = this.oCDSLCon;
			string script = "";		
			script += "<xml id='XMLAccntTypesDetails'>" ;		
			script += oAM.GetBeneficiaryAccountTypesDetailsXML();
			script += "</xml>" ;		
			this.RegisterClientScriptBlock("xml", script);			
		}
		private void Page_Load(object sender, System.EventArgs e)
		{		
			try
			{
		
				try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); } 
				catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); }
				
				oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
					,Application["SYS_DATABASE"].ToString() );		
				oCDSLMngr = new eDPBOS.ConnectionManager (Application["CDSL_DB_SERVER"].ToString() 
					,Application["CDSL_DATABASE"].ToString() );							
				oUserSession = (UserSession)Session["USER_SESSION"];		
				if(oUserSession == null) 
				{
					this.lblMsg.Text = "Session expired.<br>";
					this.lblMsg.Text += "<a href=\"../core/login.aspx?ERR=SESSION TIMEOUT&UID=\">Login again</a>";				
					bSessionExpired = true;
					return;
				}		
				else
				{
					oConnMngr.ClearError(); 			
					oSYSCon = oConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());
					oCDSLCon = oCDSLMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());						
					eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
					oUser.DataConnection = this.oSYSCon;
					oUser.Initilize();
					if(!oUser.UpdateUserSession(ref oUserSession))
						Session["USER_SESSION"] = oUserSession;
					strUserId = this.oUserSession.UserId.ToString(); 
  			   
				}
				if(oSYSCon == null )
				{
					oConnMngr.ReleaseDBConnection(); 
					return ;
				}
				outXmlForBeneficiaryAcctTypes();
			
				if(Request.QueryString["DBOP_ID"]!=null)
				{
					this.hdnBDOPId.Value= Request.QueryString["DBOP_ID"];
				}
				else
				{
					eDPBOS.CDSL.CDSLBOMaster oCDSLBOMaster;
					oCDSLBOMaster = new eDPBOS.CDSL.CDSLBOMaster();   
					oCDSLBOMaster.ConnCdsl = oCDSLCon;
					oCDSLBOMaster.Initialize();
					eDPBOS.CDSL.DPInfo oDoInfo;
					oDoInfo=oCDSLBOMaster.GetDPDetails();
					if(oDoInfo!=null)
					{
						hdnBDOPId.Value = oDoInfo.Id.ToString().Trim();
					}
					cliAccMod = new cClientAccountModification();
				
					cliAccMod.MasterConnection = this.oCDSLCon;
				}
							
				this.hdnCurrentUserId.Value = oUserSession.UserId.ToString();
				this.cmdViewDetails.Style["display"] = "none";
				this.trPaging.Style["display"] = "none";
			
				if(Request.QueryString["OP_MODE"]!=null)
				{
					OpMode= Request.QueryString["OP_MODE"];
				}
			
				if(Request.QueryString["OP_ACTION"]!=null)
				{
					OpAction= Request.QueryString["OP_ACTION"];
				}

				if(OpAction == "")
				{
					if(OpMode=="RELEASE")
					{
						this.lblTitle.Text = "Release Client Account Modification(s)" ;

						/*ListItem oList = new ListItem ("Release candidate",AccountManager.STATE_CAPTURED_AT_BO  + "," + AccountManager.MODIFIED+ "," + AccountManager.REJECTED_BY_DPM_IMPORT);
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);	

						this.lblStatus.Text  = "" ;
						this.lstStatus.Visible  = false;*/
					}

					if(OpMode=="CANCEL")
					{
						this.lblTitle.Text = "Cancel Client Account Modification(s)" ;

						ListItem oList = new ListItem ("Cancel candidate",AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.REJECTED_BY_DPM_IMPORT + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +","+AccountManager.MODIFIED);
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);

						this.lblStatus.Text  = "" ;
						this.lstStatus.Visible = false;
					}

					if(OpMode=="REJECT")
					{
						this.lblTitle.Text = "Reject Client Account Modification(s)" ;
						ListItem oList = new ListItem ("Rejection candidate",AccountManager.STATE_REGISTERED_AT_BO + "," + AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +","+AccountManager.MODIFIED);
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);
						this.lblStatus.Text  = "" ;
						this.lstStatus.Visible  = false;
					}

					if(OpMode=="VIEW" || OpMode=="")
					{
						this.lblTitle.Text = "Search Client Account Modification(s)" ;
						this.lblStatus.Text  = "Status" ;
						this.lstStatus.Visible  = true;
					}
				}
			
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"["+ sBDOPId+"]"); 
				if(!Page.IsPostBack)
				{	
					this.StatusBind() ;	
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"is not post back"); 
				
					//date mask 
					this.txtFromDate.Attributes["onkeydown"] = "date_onkeydown()" ;
					this.txtToDate.Attributes["onkeydown"]   = "date_onkeydown()" ;
					System.Web.UI.WebControls.ListItem oNewListItemIND  =
						new System.Web.UI.WebControls.ListItem();
					oNewListItemIND.Text = "Individual";
					oNewListItemIND.Selected = true ;
					oNewListItemIND.Value = AccountManager.ACCOUNT_TYPE_INDIVIDUAL; 

					System.Web.UI.WebControls.ListItem oNewListItemCORP  =
						new System.Web.UI.WebControls.ListItem();
					oNewListItemCORP.Text = "Corporate";
					oNewListItemCORP.Selected = true ;
					oNewListItemCORP.Value = AccountManager.ACCOUNT_TYPE_CORPORATE; 

					System.Web.UI.WebControls.ListItem oNewListItemCM  =
						new System.Web.UI.WebControls.ListItem();
					oNewListItemCM.Text = "Clearing Member";
					oNewListItemCM.Selected = true ;
					oNewListItemCM.Value = AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER;			
			
					this.chkLstAcctType .Items.Add(oNewListItemIND);
					this.chkLstAcctType .Items.Add(oNewListItemCORP);
					this.chkLstAcctType .Items.Add(oNewListItemCM);						         
					//this.StatusBind() ; ;											
					this.hdnCurrentPage.Value = "1";	
					this.currentpg.Text = "1";


					CDSLBOMaster oBoMaster=new CDSLBOMaster();
					oBoMaster.ConnCdsl = oCDSLCon;
					DataTable dt= new DataTable();
				
			 
					dt= oBoMaster.getModificationForTypes();
					for(int i = 0;i<dt.Rows.Count;i++)
					{
						ListItem itm1 = new ListItem();
						itm1.Value = dt.Rows[i]["MODIFICATION_TYPE_CODE"].ToString();
						itm1.Text = dt.Rows[i]["MODIFICATION_DESCRIPTION"].ToString();
						chkModificationFor.Items.Add(itm1);
					}

				
					sBDOPId = this.hdnBDOPId.Value.Trim();   

					//DisableControl(sBDOPId);				

					//	FilterSession x ;
					ClientModificationFilterSession  x ;
					x = (ClientModificationFilterSession) Session["CDSL_CliModFilter"];
					//if(x != null  && sender.ToString().IndexOf("ClientAccountModification.aspx")!=-1)
					if(x != null  && OpAction=="BACK")
					{
						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"x is not null"); 
						if(x.PageNumber >= 1 ) 
						{
							//this.cmdModify1.Visible = true;
							//this.cmdView.Visible = true;
							this.cmdNext.Visible = true ;  
							this.cmdPrev.Visible = true ; 										
							this.cmdFirst.Visible = true;
							this.cmdLast.Visible= true;
						}					
						this.txtFromClientId.Value  = x.FClientId.ToString();
						this.txtToClientId.Value  = x.TClientId.ToString();
						this.txtClientName.Value = x.ClientName.ToString();
						this.txtFromDate.Value = x.FromDate.ToString();   
						this.txtBranchName.Value  = x.BranchName.ToString();  
						this.txtBranchCode.Value = x.BranchCode.ToString();
                        this.txtModifiedBy.Value = x.ModifiedBy.ToString();
                        this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_INDIVIDUAL).Selected = x.ind ;     
						this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CORPORATE ).Selected = x.corp ;     
						this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER).Selected= x.cm;     
						this.txtToDate.Value = x.ToDate.ToString();								
						this.hdnCurrentPage.Value =	x.PageNumber.ToString();	
						this.currentpg.Text = x.PageNumber.ToString();	 
						this.HdnAcctTypeValue.Value=x.AcctType.ToString();
						this.hdnAcType.Value=x.AcctType.ToString();
						this.HdnAcctSubTypeValue.Value=x.AcctSubType.ToString();
						this.HdnAcctSubType.Value=x.AcctSubType.ToString();

						if(x.ModifiedForFlag == "A")
							this.optAny.Checked=true;
						else
							this.optExact.Checked=true;

					

						eDPBOS.CDSL.AccountManager oAcctmngr1 =  new eDPBOS.CDSL.AccountManager();
						oAcctmngr1.ConnCdsl = this.oCDSLCon;
						ArrayList  oArrayList = new ArrayList();
						int iSum=0;
						iSum = x.ModifiedCSV;
						oArrayList	= oAcctmngr1.ModTypeToArrayList(iSum);
						
						foreach (ListItem document in chkModificationFor.Items)
						{
							foreach(string DocumentCode in oArrayList)
							{
								if (document.Value.ToString().CompareTo(DocumentCode)==0 )
								{
									document.Selected = true ;
								}
							}				
						}

						if(x.OpMode == "RELEASE")
						{
				
							this.cmdRelease.Style["display"] ="inline";
							this.cmdModify1.Style["display"] ="inline";
							this.cmdViewDetails.Style["display"] ="inline";
							this.cmdRelease.Disabled = false;
							this.cmdReject.Style["display"] ="none";
							this.cmdCancle.Style["display"] ="none"; 

							this.StatusBind() ;	
							this.lblTitle.Text = "Release Client Account Modification(s)" ;

							/*ListItem oList = new ListItem ("Release candidate",AccountManager.STATE_CAPTURED_AT_BO  + "," + AccountManager.MODIFIED+ "," + AccountManager.REJECTED_BY_DPM_IMPORT);
							oList.Selected = true ;
							this.lstStatus.Items.Add(oList);	
							this.lblStatus.Text  = "" ;
							this.lstStatus.Visible  = false;*/
							//this.cmdAuthorise.Attributes.Add("onClick","return cmdAuthorise_onClientClick()") ;	
						}
						else if(x.OpMode == "CANCEL")
						{				
							this.cmdCancle.Style["display"] ="inline";
							this.cmdModify1.Style["display"] ="inline";
							this.cmdViewDetails.Style["display"] ="inline";
							this.cmdCancle.Disabled = false;
							//this.cmdReject.Visible = false; 
							this.cmdRelease.Style["display"] ="none";
							this.cmdReject.Style["display"] ="none";

                            /////new code by navnath for cancel
                            this.cmdSetRejectionReason.Style["display"] = "inline";
                            this.cmdSetRejectionReason.Disabled = false;
                            ////END new code by navnath for cancel


							this.lblTitle.Text = "Cancel Client Account Modification(s)" ;

							this.StatusBind() ;			
							ListItem oList = new ListItem ("Cancel candidate",AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.REJECTED_BY_DPM_IMPORT + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +","+AccountManager.MODIFIED);
							oList.Selected = true ;
							this.lstStatus.Items.Add(oList);
							this.lblStatus.Text  = "" ;
							this.lstStatus.Visible  = false;
							//this.lstStatus.Visible = false ; 

							//this.cmdCancel.Attributes.Add ("onClick" ,"return cmdCancel_onClientClick()");
						}
						else if(x.OpMode=="REJECT")
						{				
							this.cmdReject.Style["display"] ="inline";
							this.cmdReject.Disabled = false;

                            ////new code by navnath for reject
                            this.cmdSetRejectionReason.Style["display"] = "inline";
                            this.cmdSetRejectionReason.Disabled = false;
                            ////END new code by navnath for reject

							//this.cmdReject.Visible = false; 
							this.cmdCancle.Style["display"] ="none";
							this.cmdRelease.Style["display"] ="none";
							this.cmdModify1.Style["display"] ="inline";
							this.cmdViewDetails.Style["display"] ="inline";	
			
							this.lblTitle.Text = "Reject Client Account Modification(s)" ;
							this.StatusBind() ;	

							ListItem oList = new ListItem ("Rejection candidate",AccountManager.STATE_REGISTERED_AT_BO + "," + AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +","+AccountManager.MODIFIED);
							oList.Selected = true ;
							this.lstStatus.Items.Add(oList);
							this.lblStatus.Text  = "" ;
							this.lstStatus.Visible  = false;
						}
						else
						{
							this.cmdModify1.Style["display"] ="inline";
							this.cmdViewDetails.Style["display"] ="inline";
							this.cmdReject.Style["display"] ="none";
							this.cmdReject.Disabled = false;
							//this.cmdReject.Visible = false; 
							this.cmdCancle.Style["display"] ="none";
							this.cmdRelease.Style["display"] ="none";

							this.lblTitle.Text = "Search Client Account Modification(s)" ;
							this.StatusBind() ;	
							this.lblStatus.Text  = "Status" ;
							this.lstStatus.Visible  = true;
						}


						if (x.StatusCode ==  AccountManager.STATE_CAPTURED_AT_BO.ToString() + "," + AccountManager.STATE_RELEASED_AT_BO )				
						{
							ListItem oList = new ListItem ("Cancel candidate",AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.STATE_RELEASED_AT_BO + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION);
							oList.Selected = true ;
							this.lstStatus.Items.Add(oList);
							this.lstStatus.Visible = false ;  
						}
						else 
						{
					
							this.lstStatus.SelectedIndex  = 
								this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(x.StatusCode)); 
						}				 				
						//DisableControl(this.hdnBDOPId.Value.Trim());
						this.PageBind(this.PageSize,x.PageNumber,false) ;					
						Session["CDSL_CliModFilter"] = null ;	
					}
					else
					{
						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"x is null"); 
					}
				}

				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"1["+ sBDOPId +"]");

				//			string ModifyOP_ID="";
				//			if(Request.QueryString["op_id"]!=null)
				//			{
				//				ModifyOP_ID=Request.QueryString["op_id"];
				//			}
			
				sBDOPId = this.hdnBDOPId.Value;
			
				lblStatus.Visible=true;
			
				if(OpAction == "")
				{
					if(OpMode == "RELEASE")
					{
				
						this.cmdRelease.Style["display"] ="inline";
						this.cmdRelease.Disabled = false;
						//this.cmdReject.Visible = false; 
						this.cmdReject.Style["display"] ="none";
						this.cmdCancle.Style["display"] ="none"; 
						this.cmdModify1.Style["display"] ="inline";
						this.cmdViewDetails.Style["display"] ="inline";

                        ////new code by navnath for reject
                        this.cmdSetRejectionReason.Style["display"] = "none";
                        ////END new code by navnath for reject.

						//this.cmdAuthorise.Attributes.Add("onClick","return cmdAuthorise_onClientClick()") ;	
					}
					else if(OpMode == "CANCEL")
					{				
						this.cmdCancle.Style["display"] ="inline";
						this.cmdCancle.Disabled = false;
						//this.cmdReject.Visible = false; 
						this.cmdRelease.Style["display"] ="none";
						this.cmdReject.Style["display"] ="none";
						this.cmdModify1.Style["display"] ="inline";
						this.cmdViewDetails.Style["display"] ="inline";

                        /////new code by navnath for cancel
                        this.cmdSetRejectionReason.Style["display"] = "inline";
                        this.cmdSetRejectionReason.Disabled = false;
                        ////END new code by navnath for cancel

						//this.cmdCancel.Attributes.Add ("onClick" ,"return cmdCancel_onClientClick()");
					}
					else if(OpMode == "REJECT")
					{				
						this.cmdReject.Style["display"] ="inline";
						this.cmdReject.Disabled = false;

                        ////new code by navnath for reject
                        this.cmdSetRejectionReason.Style["display"] = "inline";
                        this.cmdSetRejectionReason.Disabled = false;
                        ////END new code by navnath for reject.

						//this.cmdReject.Visible = false; 
						this.cmdCancle.Style["display"] ="none";
						this.cmdRelease.Style["display"] ="none";
						this.cmdModify1.Style["display"] ="inline";
						this.cmdViewDetails.Style["display"] ="inline";						
					}
			
					else
					{             
						this.cmdViewDetails.Style["display"] ="inline";
						this.cmdRelease.Style["display"] ="none";
						this.cmdViewDetails.Disabled = false;
						//this.cmdReject.Visible = false; 
						this.cmdCancle.Style["display"] ="none";
						this.cmdReject.Style["display"] ="none";
						this.cmdModify1.Style["display"] ="inline";
						this.cmdViewDetails.Style["display"] ="inline";

                        ////new code by navnath for reject
                        this.cmdSetRejectionReason.Style["display"] = "none";
                        ////END new code by navnath for reject.
					}

					if(sBDOPId.ToUpper() == "VIEW_EXST")
					{
						//this.cmdViewreport.Visible = false;
						//this.cmdModify.Visible = false;
					}
				}
				try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Load of" + this.Page.ToString()); } 
				catch {Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End Page_Load of" + this.Page.ToString());  }
			}
			catch (Exception ex)
			{				
				this.lblMsg.Text = "frmCRMSearchModifiedClients.aspx" + ex.Message;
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
			this.cmdFirst.Click += new System.EventHandler(this.cmdFirst_Click);
			this.cmdPrev.Click += new System.EventHandler(this.cmdPrev_Click);
			this.cmdNext.Click += new System.EventHandler(this.cmdNext_Click);
			this.cmdLast.Click += new System.EventHandler(this.cmdLast_Click);
			this.cmdSearchClientAcct.ServerClick += new System.EventHandler(this.cmdSearchClientAcct_ServerClick);
			this.cmdViewDetails.ServerClick += new System.EventHandler(this.cmdViewDetails_ServerClick);
			this.cmdModify1.ServerClick += new System.EventHandler(this.cmdModify_ServerClick);
			this.cmdRelease.ServerClick += new System.EventHandler(this.cmdRelease_ServerClick);
			this.cmdCancle.ServerClick += new System.EventHandler(this.cmdCancle_ServerClick);
			this.cmdReject.ServerClick += new System.EventHandler(this.cmdReject_ServerClick);
			this.Load += new System.EventHandler(this.Page_Load);
			this.PreRender += new System.EventHandler(this.Page_PreRender);

		}
		#endregion		

		private void cmdSearchClientAccount_Click(object sender, System.EventArgs e)
		{				
			Session["CDSL_CliModFilter"] = null ;		
			this.cmdModify1.Visible = true;
			//this.cmdView.Visible = true;
			this.cmdNext.Visible = true ;
			this.cmdPrev.Visible = true ; 
			this.cmdFirst.Visible = true;
			this.cmdLast.Visible = true; 		
			if(sBDOPId.ToUpper() == "VIEW_EXST")
			{
				//this.cmdViewreport.Visible = false;
				this.cmdModify1.Visible = false;
			}
		}		
		private void StatusBind()
		{
			eDPBOS.CDSL.CDSLBOMaster oBoMaster = new CDSLBOMaster(); 
			oBoMaster.ConnCdsl = this.oCDSLCon ;

			oDVTransactionStatus = oBoMaster.GetDVBOSTransactionStatus(); 
			if (OpMode=="RELEASE")
			{
				oDVTransactionStatus.RowFilter = " STATUS_CODE IN (1007,1008,1009,1010)";
			}
			this.lstStatus.DataSource =	oDVTransactionStatus ;								
			this.lstStatus.DataBind (); 	
			
			//this.oDVBeneficiaryStatus = oBoMaster.GetDVBOSBeneficiaryStatus();
			//this.lstBeneficiaryStatus.DataSource =  oDVBeneficiaryStatus;
			//this.lstBeneficiaryStatus.DataBind(); 
			

			// to insert "ALL" at first position
			ListItem itm1 = this.lstStatus.Items[0];
			ListItem itm = new ListItem("ALL","0") ;	
			this.lstStatus.Items.Insert(0, itm);			
			ListItem itmben = new ListItem("All","0");
			//this.lstBeneficiaryStatus.Items.Insert(0,itmben); */

			
		}
		private void PageBind(int pageSize,int currentPage,bool bindReleaseResult)
		{	
			this.sBDOPId = this.hdnBDOPId.Value;
			if(currentPage==1) 		
			{
				this.cmdPrev.Enabled = false ; 
				this.cmdFirst.Enabled = false;
			}
			else 
			{
				this.cmdPrev.Enabled = true ; 
				this.cmdFirst.Enabled = true;
			}	
			try
			{			
				eDPBOS.CDSL.AccountManager oAcctmngr =  new eDPBOS.CDSL.AccountManager();			
				dsClientAccountList = new DataSet();
				string sFromDate = this.txtFromDate.Value.Trim();
				string sToDate = this.txtToDate.Value.Trim();
				int fromYear = 0 ;
				int fromMonth = 0 ;
				int fromDay = 0;
				int toYear = 0;
				int toMonth = 0;
				int toDay = 0;	
				int AcctType  = -1;
				int AcctSubType = -1;
				string ModificationFor="";
				string ModificationForFlag="";
				string AppType="";
				statusCode = this.lstStatus.Items[this.lstStatus.SelectedIndex].Value.ToString().Trim();
                
                string benefi_code = "";
				
				if(hdnAcType.Value != "")
				{
					AcctType = int.Parse(hdnAcType.Value);
					this.HdnAcctTypeValue.Value = hdnAcType.Value;
				}
				
				if(HdnAcctSubType.Value != "")
				{
					AcctSubType = int.Parse(HdnAcctSubType.Value);
					this.HdnAcctSubTypeValue.Value = HdnAcctSubType.Value;
				}

				AppType=lstSrcApplication.Value.Trim();
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Beneficiary Code",benefi_code);  
				
				DateTime fromDate ; 
				if (sFromDate.Trim() != "dd/mm/yyyy" && sFromDate.Trim() != "")
				{
					fromYear = System.Int32.Parse(sFromDate.Substring(6,4)); 
					fromMonth = System.Int32.Parse(sFromDate.Substring(3,2)); 
					fromDay = System.Int32.Parse(sFromDate.Substring(0,2)); 					
					fromDate = new DateTime(fromYear,fromMonth,fromDay);
				}	
				else 
				{
					fromDate = DateTime.MinValue;
				}	

				DateTime toDate; 	
				if (sToDate.Trim() != "dd/mm/yyyy" && sToDate.Trim()!="" )
				{
					toYear = System.Int32.Parse(sToDate.Substring(6,4)); 
					toMonth = System.Int32.Parse(sToDate.Substring(3,2)); 
					toDay = System.Int32.Parse(sToDate.Substring(0,2)); 
					toDate = new DateTime(toYear,toMonth,toDay);
				}
				else 
				{					
					toDate = DateTime.MinValue ;
				}			
				oAcctmngr.ConnCdsl = this.oCDSLCon;
				int totalRecs=0;		

				bool  searchforIND  =
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_INDIVIDUAL).Selected;     
				bool searchforCORP = 
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CORPORATE ).Selected;     
				bool searchforCM  = 
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER).Selected;     															

				foreach(ListItem oLstItem in this.chkModificationFor.Items) 
				{
					if (oLstItem.Selected) 
					{
						ModificationFor+=oLstItem.Value+",";
					}
				}
				if(optAny.Checked)
				{
					ModificationForFlag="A";
				}
				else
				{
					ModificationForFlag="E";
				}

				dsClientAccountList	= 	oAcctmngr.DSGetClientModificationAccountList(
					this.txtClientName.Value,
					this.txtBranchCode.Value.Trim(), 
					(this.txtFromClientId.Value != "" ? this.hdnBDOPId.Value : "") + this.txtFromClientId.Value,
					(this.txtToClientId.Value != "" ? this.hdnBDOPId.Value : "") + this.txtToClientId.Value,
					statusCode,
					fromDate, 
					toDate,
					ModificationFor,
					ModificationForFlag,
					searchforIND,
					searchforCORP,
					searchforCM,
					AppType,		
					AcctType,
					AcctSubType,
                    this.txtModifiedBy.Value.Trim(),
                    //statusCode,
                    currentPage,
					pageSize,
					ref totalRecs) ;									
					
				this.lblPageDetails.Text =  "Page number :<b>" + currentPage +"</b>"+" Total records :<b>" + totalRecs +"</b>" ; 

				int totpage = (totalRecs%PageSize !=0)?(totalRecs/PageSize)+1:(totalRecs/PageSize);
				hdnLastPage.Value  = totpage.ToString(); 
				this.lblPageDetails.Text =  "Page :<b>" + currentPage +"of "+ totpage  +"</b>";
				this.lblTotRecs.Text  = " Total records :<b>" + totalRecs +"</b>" ; 							

				if (totalRecs >  currentPage * this.PageSize )				
				{
					this.cmdNext.Enabled = true ;
					this.cmdLast.Enabled = true ;
				}
				else 				
				{
					this.cmdNext.Enabled = false  ; 
					this.cmdLast.Enabled = false ;
				}
				
				int TotalPages = (totalRecs %PageSize !=0)?(totalRecs/PageSize)+1:(totalRecs/PageSize) ;
				TotalPg.Text = TotalPages.ToString();
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Total Pages " + TotalPg.Text);

				if ( dsClientAccountList == null )				
				{
					this.lblMsg.Text  = "["+oAcctmngr.GetLastError()+"]"; 
					return ;				
				}

				if(dsClientAccountList.Tables[0].Rows.Count != 0 )
				{					
					this.lblMsg.Text = "";
					XmlDataDocument doc = new XmlDataDocument(dsClientAccountList);
					this.XmlClientAccountLookup.Document = doc;
					this.cmdViewDetails.Style["display"] ="inline";
					this.trPaging.Style["display"] = "inline";
				}	
				else 
				{				
					this.cmdNext.Enabled = false ; 
					this.cmdLast.Enabled=false;
					this.lblMsg.Text = "[No Record found]";
					this.trPaging.Style["display"] = "none";
				}		
			}			
			catch (Exception ex)
			{				
				this.lblMsg.Text = "frmCRMSearchModifiedClients.aspx" + ex.Message;
			}
		}

		private void cmdNext_Click(object sender, System.EventArgs e)
		{
            // code by navnath 
            PageSize = Convert.ToInt32(ddlpagesize.SelectedValue);
            //END code by navnath 

            this.cmdPrev.Enabled = true  ; 
			this.cmdFirst.Enabled = true;
			this.pnlClientAccountSearch.Style["display"] =  this.hdnPanelDisplay.Value.Trim();  
			int pageindex = System.Int32.Parse(currentpg.Text)+ 1; 							
			this.hdnCurrentPage.Value = pageindex.ToString();			
			currentpg.Text = pageindex.ToString();			
			PageBind(PageSize,pageindex,false);
		}

		private void cmdPrev_Click(object sender, System.EventArgs e)
		{
            // code by navnath 
            PageSize = Convert.ToInt32(ddlpagesize.SelectedValue);
            //END code by navnath 

			this.cmdNext.Enabled  = true  ; 
			this.pnlClientAccountSearch.Style["display"] =  this.hdnPanelDisplay.Value.Trim();  

			int pageindex = System.Int32.Parse(currentpg.Text)- 1; 							
			this.hdnCurrentPage.Value = pageindex.ToString();			
			this.currentpg.Text = pageindex.ToString();			
		
			this.hdnCurrentPage.Value =	pageindex.ToString(); 			
			PageBind(PageSize,pageindex,false);			
			if (pageindex<= 1 )
			{
				this.cmdPrev.Enabled = false ; 
				this.cmdFirst.Enabled = false;
			}
		}
		
		private bool RecordThridPartyModifications(string RetMsg)
		{
			char cProcessMode = 'S'; 
			string sSOURCE_APP_UNIQUE_ID="",sSOURCE_APP_NAME="";
			int iClientId;
			long iModifiedFor;
			string RetVal = "";
			bool IsSuccessful = false;
			int ModificationId=-1;
			cClientAccountModification cliAccMod = new cClientAccountModification();
			

			DataSet dsValidation = new DataSet();  
			cliAccMod.ValidateModificationData(ref ModificationId, 'S',"ALLTHIRDPARTYAPPS", "", ref RetVal, ref RetMsg, ref dsValidation);

			if(RetVal == "TRUE" && dsValidation != null && dsValidation.Tables.Count != 0 && dsValidation.Tables[0].Rows.Count != 0)
			{
				string sQuery = "";
				foreach(DataRow drHeader in dsValidation.Tables[0].Rows)
				{
					sSOURCE_APP_UNIQUE_ID = drHeader["SOURCE_APP_UNIQUE_ID"].ToString(); 
					sSOURCE_APP_NAME = drHeader["SOURCE_APP_NAME"].ToString();
					iClientId = Int32.Parse(drHeader["CLIENT_ID"].ToString());
					iModifiedFor = Int64.Parse(drHeader["MODIFIED_FOR"].ToString());
					IsSuccessful = cliAccMod.SaveHeader(-1, iClientId , iModifiedFor , sSOURCE_APP_UNIQUE_ID, drHeader);
					ModificationId=-1;
					if(IsSuccessful)
					{
						DataRow[] drOldValue = dsValidation.Tables[1].Select(" SOURCE_APP_NAME = '"+sSOURCE_APP_NAME+"' and   SOURCE_APP_UNIQUE_ID = '"+sSOURCE_APP_UNIQUE_ID+"'");
						DataRow[] drNewValue = dsValidation.Tables[2].Select(" SOURCE_APP_NAME = '"+sSOURCE_APP_NAME+"' and   SOURCE_APP_UNIQUE_ID = '"+sSOURCE_APP_UNIQUE_ID+"'");
						// Prepare detail record insert query
						//for(int i=0; i<dsValidation.Tables[1].Columns.Count; i++)
						foreach(DataRow drColumnsForModification in dsValidation.Tables[3].Select(" SOURCE_APP_NAME = '"+sSOURCE_APP_NAME+"' and   SOURCE_APP_UNIQUE_ID = '"+sSOURCE_APP_UNIQUE_ID+"'"))  
						{
							IsSuccessful  = cliAccMod.SaveModificationDetailEntry(-1,drColumnsForModification["FIELD_NAME"].ToString(),drOldValue[0][drColumnsForModification["OLD_FIELD_NAME"].ToString()].ToString().Trim().Replace("'","''"),drNewValue[0][drColumnsForModification["NEW_FIELD_NAME"].ToString()].ToString().Trim().Replace("'","''"),sSOURCE_APP_NAME,sSOURCE_APP_UNIQUE_ID,"");
						}
						DataSet ds1 = new DataSet(); 
						IsSuccessful = cliAccMod.ManageModificationData(iClientId, ref ModificationId, cProcessMode,sSOURCE_APP_NAME, sSOURCE_APP_UNIQUE_ID, oUserSession.UserId,""  , ref RetVal, ref RetMsg, ref ds1);
					}
				}
			}
			return true;
		}

		
		private void cmdSearchClientAcct_ServerClick(object sender, System.EventArgs e)
		{
            PageSize = Convert.ToInt32(ddlpagesize.SelectedValue);
			if (bSessionExpired) return;

			//Invoke process to read and record new Modification records from third party applications
			RecordThridPartyModifications("");

			//Session["CDSL_CliModFilter"] = null ;	
			this.cmdModify1.Visible = true;
			//this.cmdView.Visible = true;
			this.cmdNext.Visible = true ;
			this.cmdPrev.Visible = true ;
			this.cmdFirst.Visible = true;
			this.cmdLast.Visible = true;
			if(sBDOPId.ToUpper() == "VIEW_EXST")
			{
				//this.cmdViewreport.Visible  = false; 
				this.cmdModify1.Visible = false;
			}

			this.hdnCurrentPage.Value = "1" ;
			this.currentpg.Text  = "0";
			CurrentPage  =1;			
			currentpg.Text= CurrentPage.ToString();
			PageBind(PageSize,1,false);		
		}

		private void cmdFirst_Click(object sender, System.EventArgs e)
		{
            // code by navnath 
            PageSize = Convert.ToInt32(ddlpagesize.SelectedValue);
            //END code by navnath 
			if (bSessionExpired) return;
			CurrentPage =1;
			currentpg.Text=CurrentPage.ToString();
			int pageindex = System.Int32.Parse(this.currentpg.Text); 		
			PageBind(PageSize,pageindex,false);;
		}

		private void cmdLast_Click(object sender, System.EventArgs e)
		{
            // code by navnath 
            PageSize = Convert.ToInt32(ddlpagesize.SelectedValue);
            //END code by navnath 

			if (bSessionExpired) return;
			int TotalPages = Int32.Parse(TotalPg.Text);
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),TotalPg.Text);
			CurrentPage = TotalPages;
			currentpg.Text=CurrentPage.ToString();
			int pageindex = System.Int32.Parse(this.currentpg.Text); 
			PageBind(PageSize,pageindex,false);
		
		}

		private void DisableControl(string hdnBDOPId)
		{
			sBDOPId = hdnBDOPId ;   
			if (sBDOPId == "RELEASE_ACCTS")						
			{				
				this.cmdModify1.Visible = false;
				this.cmdNext.Visible = false;  
				this.cmdPrev.Visible = false ;
				this.cmdFirst.Visible = false ;
				this.cmdLast.Visible = false ; 
				this.StatusBind() ; ;			
				this.lblTitle.Text = "Release Account(s)" ;
				this.hdnCurrentPage.Value = "1" ;	
				this.currentpg.Text  = "1";
				/*new added modified for release*/
				ListItem oList = new ListItem ("Release candidate",AccountManager.STATE_CAPTURED_AT_BO  + "," + AccountManager.MODIFIED + "," + AccountManager.REJECTED_BY_DPM_IMPORT);
				oList.Selected = true ;
				this.lstStatus.Items.Add(oList);					
			
				this.lblStatus.Text  = "" ;
				this.lstStatus.Visible  = false;

				this.cmdModify1.Style["display"]="none";
		
			}
			else if (sBDOPId == "RELEASE_PENDING_ACCTS")						
			{				
				this.cmdModify1.Visible = false;
				//this.cmdView.Visible = false;
				this.cmdNext.Visible = false;  
				this.cmdPrev.Visible = false;
				this.cmdFirst.Visible = false;
				this.cmdLast.Visible = false; 
				this.StatusBind() ; ;			
				this.lblTitle.Text = "Release Account(s)" ;
				this.hdnCurrentPage.Value = "1" ;	
				this.currentpg.Text  = "1";
				/*new added modified for release*/
				ListItem oList = new ListItem ("Release candidate",AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION.ToString());
				oList.Selected = true ;
				this.lstStatus.Items.Add(oList);					
				/**/
				this.lblStatus.Text  = "" ;
				this.lstStatus.Visible  = false;

				this.cmdModify1.Style["display"]="none";
	
			}
			else if (sBDOPId == "REJECT_ACCTS")
			{
				this.cmdModify1.Visible = false;
				//this.cmdView.Visible = false;
				this.cmdNext.Visible = false ;  
				this.cmdPrev.Visible = false; 															
				this.cmdFirst.Visible = false;
				this.cmdLast.Visible = false;
				this.StatusBind() ; ;			
				this.lblTitle.Text = "Reject Account(s)" ;
				this.hdnCurrentPage.Value =	"1" ;	
				this.currentpg.Text  = "1";
				ListItem oList = new ListItem ("Rejection candidate",AccountManager.STATE_REGISTERED_AT_BO + "," + AccountManager.STATE_CAPTURED_AT_BO+ "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION+","+AccountManager.MODIFIED);
				oList.Selected = true ;
				this.lstStatus.Items.Add(oList);
				this.lstStatus.Visible = false ; 					
				this.lblStatus.Text = "" ;
				this.cmdModify1.Style["display"] =  "none";
								
			}
			else if (sBDOPId == "CANCEL_ACCT")
			{
			
				this.cmdModify1.Visible = false;
				//this.cmdView.Visible = false;
				this.cmdNext.Visible = false ;  
				this.cmdPrev.Visible = false ; 															
				this.cmdFirst.Visible = false;
				this.cmdLast.Visible = false; 

				this.StatusBind() ; ;			
				this.lblTitle.Text = "Cancel Account(s)" ;
				this.hdnCurrentPage.Value =	"1" ;	
				ListItem oList = new ListItem ("Cancel candidate",AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.REJECTED_BY_DPM_IMPORT + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION+","+AccountManager.MODIFIED);
				oList.Selected = true ;
				this.lstStatus.Items.Add(oList);
				this.lstStatus.Visible = false ; 
				//this.lstStatus.SelectedIndex  = 
				//this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
				this.lblStatus.Text = "" ;					
				//this.cmdAuthorise.Style.Add("display","none");  
				//this.cmdCancel.Style.Add("display","none");  					
				this.cmdModify1.Style["display"] =  "none";
				//this.cmdView.Style["display"] 	= 	"none";
				//this.cmdReject.Style["display"]  =	"none";		
				//this.cmdSetRejectionReason.Style["display"]  = "none";														
				//this.PageBind(this.PageSize,1,false) ;					
			}
			else
			{
				

				this.cmdModify1.Style["display"] =  "none";
				//this.cmdView.Style["display"] 	= 	"none";
				//this.cmdReject.Style["display"]  =	"none";		
				//this.cmdSetRejectionReason.Style["display"]  = "none";
				//this.cmdAuthorise.Style["display"] = "none" ;  
				//this.cmdCancel.Style["display"] = "none" ;  				
			}		
			if(sBDOPId.ToUpper() == "VIEW_EXST")
			{
			//	this.cmdViewreport.Visible = false; 
				this.cmdModify1.Visible = false;
			}
		}

		private void cmdViewDetails_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			ManageAccounts("VIEW");
		}
		
		private void ManageAccounts(string sProcessMode)
		{
			ClientModificationFilterSession  oFilterSession =  new ClientModificationFilterSession();
			oFilterSession.FClientId =this.txtFromClientId.Value  ;
			oFilterSession.OpMode=OpMode;
			oFilterSession.FormAction=OpAction;
			oFilterSession.TClientId =this.txtToClientId.Value  ;
			oFilterSession.ClientName=this.txtClientName.Value  ;			
			oFilterSession.BranchCode  = this.txtBranchCode.Value ;
            oFilterSession.ModifiedBy = this.txtModifiedBy.Value;
			oFilterSession.BranchName = this.txtBranchName.Value  ; 
			oFilterSession.StatusCode = this.lstStatus.SelectedItem.Value ;			
			oFilterSession.ToDate     =    this.txtToDate.Value   ;
			oFilterSession.FromDate  =  this.txtFromDate.Value    ;			
			//oFilterSession.PageNumber = System.Int32.Parse( this.hdnCurrentPage.Value ); 
			oFilterSession.PageNumber = System.Int32.Parse( this.currentpg.Text ); 
			oFilterSession.ind = this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_INDIVIDUAL).Selected;     
			oFilterSession.corp =this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CORPORATE ).Selected;      ;
			oFilterSession.cm  = this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER ).Selected;     ;						
			
			if(optAny.Checked)
			{
				oFilterSession.ModifiedForFlag="A";
			}
			else
			{
				oFilterSession.ModifiedForFlag="E";
			}

			foreach(ListItem oLstItem in this.chkModificationFor.Items) 
			{
			
				if (oLstItem.Selected) 
				{
					oFilterSession.ModifiedCSV+=int.Parse(oLstItem.Value.ToString());
				}
			}
			
			if(HdnAcctTypeValue.Value != "")
			{
				oFilterSession.AcctType=int.Parse(this.HdnAcctTypeValue.Value);
			}
			else
			{
				oFilterSession.AcctType=-1;
			}
			if(HdnAcctSubTypeValue.Value != "")
			{
				oFilterSession.AcctSubType=int.Parse(this.HdnAcctSubTypeValue.Value);
			}
			else
			{
				oFilterSession.AcctSubType=-1;
			}
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),this.sBDOPId); 
			//	oFilterSession.sBDOPId = this.sBDOPId;
			//oFilterSession.sBDOPId = this.hdnBDOPId.Value.Trim();   

			//oFilterSession.command  = this.htxtCommand.Value; 
			Page.Session.Add("CDSL_CliModFilter" , oFilterSession);			
 
			//include switch on		BENEFICIARY_TYPE_CODE 	
			this.htxtCommand.Value = "VIEW";		
			string AccountType = "";
			string Command = ""; 
			string AccountId = "";
			string TimeStamp ="";
			AccountType = this.htxtAcctType.Value ; 
			TimeStamp =  this.htxtLastModifiedOn.Value ; 
			string SelectedClient = "";
			string SelectedModId ="";
			string sFormAction ="";
			
			SelectedClient = this.hdnSelectedClient.Value.Trim() ; 
			SelectedModId = this.hdnSelectedModId.Value.Trim() ; 
			ClientModificationFilterSession tmp = (ClientModificationFilterSession) Session["CDSL_CliModFilter"];
			if(tmp == null)
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Session is null");
			else
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Session is not null");

			
			string BoStatus="";
			BoStatus = this.hdnBoStatus.Value;
			sFormAction=oFilterSession.OpMode;

			if(sProcessMode== "VIEW")
			{
				Server.Transfer("ClientAccountModification.aspx?ClientId="+ SelectedClient+ "&ModificationId="+SelectedModId+ "&Mode="+sProcessMode+ "&FormAction="+sFormAction ) ;
			}
	
			else if(sProcessMode== "RELEASE")
			{
				Server.Transfer("ClientAccountModification.aspx?ClientId="+ SelectedClient+ "&ModificationId="+SelectedModId+ "&Mode="+sProcessMode+ "&FormAction="+sFormAction   ) ;
			}

			else if(sProcessMode== "REJECT")
			{
                

				Server.Transfer("ClientAccountModification.aspx?ClientId="+ SelectedClient+ "&ModificationId="+SelectedModId+ "&Mode="+sProcessMode+ "&FormAction="+sFormAction   ) ;
			}

			else if(sProcessMode== "CANCEL")
			{
				Server.Transfer("ClientAccountModification.aspx?ClientId="+ SelectedClient+ "&ModificationId="+SelectedModId+ "&Mode="+sProcessMode+ "&FormAction="+sFormAction   ) ;
			}

			else if(sProcessMode== "MODIFY")
			{
				//sProcessMode=sProcessMode+"_"+OpMode;
				Server.Transfer("ClientAccountModification.aspx?ClientId="+ SelectedClient+ "&ModificationId="+SelectedModId+ "&Mode="+sProcessMode+ "&FormAction="+sFormAction   ) ;
			}

			

		}
		private bool ValidateData(char cProcessMode, string sSOURCE_APP_UNIQUE_ID,long iClientId,string sModificationId)
		{
			
			string RetVal = "", RetMsg = "";
			bool IsSuccessful = false;
			DataSet dsValidation=new  DataSet();

			//long iClientId = Convert.ToInt64(sClientId);
			int iModificationId = Convert.ToInt32(sModificationId);

			cliAccMod.LastException = null;
			cliAccMod.ValidateModificationData(ref iModificationId, cProcessMode,"DEMATRIX", sSOURCE_APP_UNIQUE_ID, ref RetVal, ref RetMsg, ref dsValidation);

			if(RetVal.ToUpper() == "FALSE")
			{
				if(dsValidation != null && dsValidation.Tables.Count != 0 && dsValidation.Tables[0].Rows.Count != 0)
				{
					DataTable ErrTable = dsValidation.Tables[0];

					//Builds Html for Errors to display in div
					if(ErrTable != null)
					{
						string strErrors="";
						for(int i =0 ; i < ErrTable.Rows.Count;i++)
						{
							strErrors += "<LI>" + ErrTable.Rows[i]["VALIDATION_MESSAGE"].ToString();
						}
						if(strErrors.Trim() !="")
						{
							//Set strErrors as innerHTML for div tag divErrors
							this.divErrors.InnerHtml = strErrors;
							this.divErrors.Style["display"] = "block";
							lblMsg.Text = RetMsg;
							return false;
						}
						else
						{
							this.divErrors.InnerHtml = strErrors;
							this.divErrors.Style["display"] = "none";
						}

					}
				}
				lblMsg.Text = RetMsg;
				return false;
			}
			else if(dsValidation != null && dsValidation.Tables.Count != 0 && dsValidation.Tables[0].Rows.Count != 0)
			{
				if(cProcessMode == 'X')
				{
					iModificationId = Convert.ToInt32(sModificationId);

					// Save records in tmp header table
					lblMsg.Text = "";
					string sSOURCE_APP_NAME = "DEMATRIX";
					//IsSuccessful = cliAccMod.SaveHeader(iModificationId, iClientId, iModificationFor, sSOURCE_APP_UNIQUE_ID, dsValidation.Tables[0].Rows[0]);
					if(IsSuccessful)
					{
						DataRow[] drOldValue = dsValidation.Tables[1].Select(" SOURCE_APP_NAME = '" + sSOURCE_APP_NAME + "' and SOURCE_APP_UNIQUE_ID = '" + sSOURCE_APP_UNIQUE_ID+"'");
						DataRow[] drNewValue = dsValidation.Tables[2].Select(" SOURCE_APP_NAME = '" + sSOURCE_APP_NAME + "' and SOURCE_APP_UNIQUE_ID = '" + sSOURCE_APP_UNIQUE_ID+"'");
						
						// Prepare detail record insert query
						for(int i=0; i<dsValidation.Tables[1].Columns.Count; i++)
						{
							IsSuccessful = cliAccMod.SaveModificationDetailEntry(-1,dsValidation.Tables[1].Columns[i].ColumnName,drOldValue[0][i].ToString().Trim().Replace("'","''"),drNewValue[0][i].ToString().Trim().Replace("'","''"),sSOURCE_APP_NAME,sSOURCE_APP_UNIQUE_ID,"");
						}
					}
				}
			}
			else
				IsSuccessful = true;
			
			// If exception found, then do not process the record
			if(IsSuccessful && cliAccMod.LastException == null)
			{
				string rejectionReasonCode;
				rejectionReasonCode = "";
				if (this.hdnRejectionCode.Value.Trim()!="" )
					rejectionReasonCode = this.hdnRejectionCode.Value.Trim();
				
				// Save, Update, Authorize, Reject, Cancel modification record
				IsSuccessful = cliAccMod.ManageModificationData(iClientId, ref iModificationId, cProcessMode,"DEMATRIX" ,sSOURCE_APP_UNIQUE_ID, strUserId,rejectionReasonCode, ref RetVal, ref RetMsg, ref dsValidation);
				//hdnModificationId.Value = iModificationId.ToString();
			}
			
			if(cliAccMod.LastException != null)
				lblMsg.Text = cliAccMod.LastException.Message;
			else
			{
				if(RetMsg != "")
					this.RegisterClientScriptBlock("","<script>alert('" + RetMsg + "')</script>");
				divErrors.InnerHtml = "";
			}
			
			
			return (RetVal.ToUpper() == "TRUE");
		}


		private void cmdRelease_ServerClick(object sender, System.EventArgs e)
		{
			string values=Request.Form["chkAuthorised"];
			char[] delmin={','};
			string[] modification_Ids=values.Split(delmin);			
			foreach( string modification_Id in modification_Ids)
			{		
				long sClient_id=  cliAccMod.GetClientId(modification_Id);
				string sSOURCE_APP_UNIQUE_ID = cliAccMod.GetSourceAppUniqueId(modification_Id);
				
				ValidateData('A',sSOURCE_APP_UNIQUE_ID,sClient_id,modification_Id);
				
			}
			hdnModification.Value=null;
           
			
		}

		private void cmdReject_ServerClick(object sender, System.EventArgs e)
		{
          //New code added by navnath for multiple reject
            string values = Request.Form["chkAuthorised"];
            if (values!=null)
            {
                char[] delmin = { ',' };
                string[] modification_Ids = values.Split(delmin);
                foreach (string modification_Id in modification_Ids)
                {
                    long sClient_id = cliAccMod.GetClientId(modification_Id);
                    string sSOURCE_APP_UNIQUE_ID = cliAccMod.GetSourceAppUniqueId(modification_Id);

                    ValidateData('R', sSOURCE_APP_UNIQUE_ID, sClient_id, modification_Id);

                }
                hdnModification.Value = null;
                hdnRejectionCode.Value = null;
                hdnSelectedClient.Value = null;
            }
            else                
            ManageAccounts("REJECT");

            //END New code added by navnath for multiple reject

		}

       

		private void cmdCancle_ServerClick(object sender, System.EventArgs e)
		{
            //New code added by navnath for multiple reject
            string values = Request.Form["chkAuthorised"];
            if (values != null)
            {
                char[] delmin = { ',' };
                string[] modification_Ids = values.Split(delmin);
                foreach (string modification_Id in modification_Ids)
                {
                    long sClient_id = cliAccMod.GetClientId(modification_Id);
                    string sSOURCE_APP_UNIQUE_ID = cliAccMod.GetSourceAppUniqueId(modification_Id);

                    ValidateData('C', sSOURCE_APP_UNIQUE_ID, sClient_id, modification_Id);

                }
                hdnModification.Value = null;
                hdnRejectionCode.Value = null;
                hdnSelectedClient.Value = null;
            }
            else 
			ManageAccounts("CANCEL");
		}

		private void cmdModify_ServerClick(object sender, System.EventArgs e)
		{
			ManageAccounts("MODIFY");
		}
		
	}
}
