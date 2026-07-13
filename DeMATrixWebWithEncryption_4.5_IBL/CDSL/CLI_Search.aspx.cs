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
using eDPBOS.NSDL.Resources.RPT;

namespace eDPBOS.CDSL
{ 
	
	/// <summary>
	/// Summary description for ClientAccounts.
	/// </summary>
	/// 
	public class CLI_Search : System.Web.UI.Page
	{
		protected System.Data.SqlClient.SqlConnection oSYSCon ;
		protected System.Data.SqlClient.SqlConnection oCDSLCon;
		private eDPBOS.ConnectionManager oConnMngr = null ; 
		private eDPBOS.ConnectionManager oCDSLMngr = null ; 
		private eDPBOS.UserSession oUserSession = null ;
		protected System.Data.DataView oDVClientAccounts = null;  
		protected System.Data.DataView oDVTransactionStatus = null ; 
		protected System.Data.DataView oDVBeneficiaryStatus = null ; 
		protected string strUserId ;
		protected DataSet dsClientAccountList = null ;
		protected int PageSize = 10;
		protected string statusCode = "0" ;
		private ArrayList  retValueReleaseOprtn = new ArrayList();
		private ArrayList  retValueCancelOprtn = new ArrayList();
		private string sBDOPId;
		protected System.Web.UI.WebControls.TextBox txtClientName;
		protected System.Web.UI.WebControls.TextBox txtShortName;
		protected System.Web.UI.WebControls.TextBox txtAcctId;
		protected System.Web.UI.WebControls.Label lblStatus;
		protected System.Web.UI.WebControls.DropDownList lstStatus;
		protected System.Web.UI.WebControls.CheckBoxList chkLstAcctType;
		protected System.Web.UI.WebControls.TextBox txtFromDate;
		protected System.Web.UI.WebControls.TextBox txtToDate;
		protected System.Web.UI.WebControls.Button cmdView;
		protected System.Web.UI.WebControls.Button cmdAuthorise;
		protected System.Web.UI.WebControls.Button cmdReject;
		protected System.Web.UI.WebControls.Button cmdCancel;
		protected System.Web.UI.WebControls.Label Label1;
		protected System.Web.UI.WebControls.Button cmdFirst;
		protected System.Web.UI.WebControls.Button cmdPrev;
		protected System.Web.UI.WebControls.Label lblPageDetails;
		protected System.Web.UI.WebControls.Button cmdNext;
		protected System.Web.UI.WebControls.Button cmdLast;
		protected System.Web.UI.WebControls.Label lblTotRecs;
		protected System.Web.UI.WebControls.Xml XmlClientAccountLookup;
		protected System.Web.UI.WebControls.Label lblMsg;
		protected System.Web.UI.WebControls.Button cmdForceRelease;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBranchName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBranchCode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejectionCode;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchClientAcct;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSetRejectionReason;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtSelectedItem;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtCommand;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtLastModifiedOn;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBDOPId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrentPage;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtAcctType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNumberOfRecords;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnLastPage;
		protected System.Web.UI.HtmlControls.HtmlInputText txtLocation;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchLocations;
		protected System.Web.UI.HtmlControls.HtmlInputText txtLocationName;
		protected System.Web.UI.WebControls.DropDownList lstBeneficiaryStatus;
		protected System.Web.UI.HtmlControls.HtmlInputText txtDpId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientId;
		protected System.Web.UI.HtmlControls.HtmlButton cmdSearchClientId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBankAcctNo;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdbBillRateCode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcctType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrentUserId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnEntryBy;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnToggleFilterFlag;
		protected System.Web.UI.HtmlControls.HtmlButton cmdToggleFilerView;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSelectedRecordCount;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPAN;
		protected System.Web.UI.WebControls.Label lblBenefStatus;
		protected System.Web.UI.WebControls.Button cmdModify;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdViewreport;
		protected System.Web.UI.HtmlControls.HtmlInputHidden RptXml;
		protected System.Web.UI.HtmlControls.HtmlInputHidden ExportType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientName;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCliMode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPANNameChkMsg;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnIPVChkMsg;
		protected System.Web.UI.WebControls.Label lblTitle;
		protected System.Web.UI.WebControls.TextBox txtTradingID;
		protected System.Web.UI.HtmlControls.HtmlSelect lstBSDA;
		protected System.Web.UI.HtmlControls.HtmlSelect lstRGESS;
		protected System.Web.UI.WebControls.Button btnUnRelease;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnUnReleaseAccID;
        protected System.Web.UI.HtmlControls.HtmlInputText txtPhoneNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtEmailId;
        protected System.Web.UI.HtmlControls.HtmlInputText txtModifiedBy;
        private bool bSessionExpired = false ;		
	
		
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
			foreach(ListItem li in lstBeneficiaryStatus.Items)
			{
				if(li.Selected == true)
					cnt++;
			}
            if (cnt > 1)
                lstBeneficiaryStatus.Items[0].Selected = false;
	}

			
		private void Page_Unload(object sender, System.EventArgs e)
		{
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); }
			oConnMngr.ReleaseDBConnection(); 
			oCDSLMngr.ReleaseDBConnection(); 
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End  Page_Unload of" + this.Page.ToString()); }
		}
		private void Page_Load(object sender, System.EventArgs e)
		{	
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); }
			cmdModify.Attributes.Add ("onClick","return cmdModify_Click() ;");					
			cmdView.Attributes.Add ("onClick","return cmdView_Click() ;");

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
			this.txtFromDate.Attributes.Add("onkeydown","date_onkeydown()");
			this.txtToDate.Attributes.Add("onkeydown","date_onkeydown()");
			if(oSYSCon == null )
			{		
				oConnMngr.ReleaseDBConnection(); 
				return ;
			}			

			// check for embeded op_id in query string  
			
			if(Request.QueryString["DBOP_ID"]!=null)
			{
				this.hdnCliMode.Value = Request.QueryString["DBOP_ID"].ToString().Trim();
				sBDOPId = Request.QueryString["DBOP_ID"];
				this.hdnBDOPId.Value =  Request.QueryString["DBOP_ID"];	
			}

			if(sBDOPId =="VIEW_EXST")
			{
				this.cmdViewreport.Style["display"] = "none";
				this.cmdModify.Style["display"] = "none";
			}
			else
				this.cmdModify.Style["display"] = "inline";
			

			if(Request.QueryString["DBOP_ID"]!=null)
			{
				if(Request.QueryString["DBOP_ID"] == "MODIFY_EXST")
				{
					this.cmdModify.Style["display"] = "inline";
					sBDOPId = "VIEW_EXST";
					this.hdnBDOPId.Value =  "VIEW_EXST";					
				}								
			}
					
			
			this.hdnCurrentUserId.Value = oUserSession.UserId.ToString();

			if(sBDOPId=="VIEW_NEW")
			{
				this.lblTitle.Text = "Client Account Search (New Accounts)" ;				
			}
			if(sBDOPId=="VIEW_EXST")
			{
				this.lblTitle.Text = "Client Account Search" ;
			}
            if (sBDOPId == "UN_RELEASE")
            {
                this.lblTitle.Text = "UnRelease Client Account(s)";
                this.cmdModify.Visible = false;
                this.lstStatus.Visible = false;
                this.lblStatus.Visible = false;
            }
			if(!Page.IsPostBack)
			{					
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
				this.StatusBind() ;											
				this.hdnCurrentPage.Value = "1";	

				eDPBOS.CDSL.DPInfo oDPInfo;
				CDSLBOMaster oBoMstr=new CDSLBOMaster();
				oBoMstr.ConnCdsl = this.oCDSLCon;
				oDPInfo=oBoMstr.GetDPDetails();
				txtDpId.Value = oDPInfo.Id.ToString();
				
				this.cmdNext.Enabled = false;  
				this.cmdPrev.Enabled= false; 
				this.cmdLast.Enabled = false;
				this.cmdFirst.Enabled =false;		
				//this.cmdViewreport.Visible = false;
				//cmdViewreport.Disabled=true;
				this.cmdViewreport.Style["display"] = "none";
				DisableControl(this.hdnBDOPId.Value.ToString());
       
				FilterSession x ;
				x = (FilterSession) Session["CDSLAcctSearchFilter"];
				if(x != null  && this.hdnBDOPId.Value.Trim()=="")
				{
					if(x.PageNumber >= 1 ) 
					{
						this.cmdNext.Visible = true ;  
						this.cmdPrev.Visible = true ; 
						this.cmdLast.Visible = true ;
						this.cmdFirst.Visible = true ;				
					}					
					this.StatusBind() ;			
					//Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),x.ClientId.Trim().ToString()); 
					if(x.ClientId.Trim().Length > 8)
					{
						this.txtDpId.Value = x.ClientId.ToString().Substring(0,8);
						this.txtClientId.Value  = x.ClientId.ToString().Substring(8,(x.ClientId.Length)-8);
					}
					else
					{
						//Modified on 13-April

						//this.txtDpId.Value = "";
						//this.txtClientId.Value = x.ClientId.ToString();
						this.txtDpId.Value = x.ClientId.ToString();
						this.txtClientId.Value = "";
					}
					
					this.txtClientName.Text = x.ClientName.ToString();
					this.txtFromDate.Text  = (x.FromDate.ToString().Trim()=="")?"dd/mm/yyyy": x.FromDate.ToString().Trim();   
					this.txtBranchName.Value  = x.BranchName.ToString();  
					this.txtBranchCode.Value = x.BranchCode.ToString();    
					this.txtLocation.Value = x.LocId.ToString(); 
					this.txtLocationName.Value = x.LocName.ToString();  
					this.txtShortName.Text  = x.ShortName.ToString();  				
					this.txtAcctId.Text = x.AcctId.ToString();
                    this.txtPhoneNo.Value = x.PhoneNo.ToString();
                    this.txtEmailId.Value = x.EmailId.ToString();
                    this.txtModifiedBy.Value = x.EmailId.ToString();                    

                    this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_INDIVIDUAL).Selected = x.ind ;     
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CORPORATE ).Selected = x.corp ;     
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER).Selected= x.cm;     
					this.txtToDate.Text = (x.ToDate.ToString().Trim()=="")?"dd/mm/yyyy":x.ToDate.ToString().Trim();								
					this.hdnCurrentPage.Value =	x.PageNumber.ToString();		
					this.sBDOPId = x.SearchPageCommand.ToString();  
					this.hdnBDOPId.Value = x.SearchPageCommand.ToString();   
					this.txtBankAcctNo.Value = x.BankAcctNo.ToString();
					this.txtTradingID.Text = x.TradingID.ToString();
                    DisableControl(this.hdnBDOPId.Value.ToString());
					this.lstBeneficiaryStatus.SelectedIndex  = 
						this.lstBeneficiaryStatus.Items.IndexOf(this.lstBeneficiaryStatus.Items.FindByValue(x.BeneficiaryStatus));
                    
					
					/* IMPORTANT */
					if (x.StatusCode ==  AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.STATE_RELEASED_AT_BO )				
					{
						ListItem oList = new ListItem ("Cancel candidate",AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.STATE_RELEASED_AT_BO);
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);
						this.lstStatus.Visible = false ;  
					}
					else 
					{
                        foreach (ListItem oItm in this.lstStatus.Items)
                        {
                            oItm.Selected = false;
                        }

						this.lstStatus.SelectedIndex  = 
							this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(x.StatusCode)); 
					}		
		 			
			
				//DisableControl(this.hdnBDOPId.Value.ToString());
					this.PageBind(this.PageSize,x.PageNumber,false) ;
					Session["CDSLAcctSearchFilter"]= null ;					
				}		
				/*
				sBDOPId = this.hdnBDOPId.Value.Trim();   
				if (sBDOPId == "RELEASE_ACCTS")						
				{				
					this.lblTitle.Text = "Release Client Account(s)";
					this.cmdNext.Visible = true ;  					
					this.cmdPrev.Visible = true ; 
					this.cmdLast.Visible = true ;
					this.cmdFirst.Visible = true ; 					
					this.StatusBind() ;			
					this.hdnCurrentPage.Value = "1" ;	

					ListItem oList = new ListItem ("Release candidate",AccountManager.STATE_CAPTURED_AT_BO  + "," + AccountManager.REJECTED_BY_DPM_IMPORT + "," + AccountManager.MODIFIED);
					oList.Selected = true ;
					this.lstStatus.Items.Add(oList);
					this.lstStatus.Visible = false ;
					//this.lstStatus.SelectedIndex  = 
					//	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
					this.lblStatus.Text = "Status" ;
					this.cmdAuthorise.Style.Add("display","inline");  
					this.cmdView.Style.Add("display","inline");  		
					this.cmdModify.Style.Add("display","inline");  		
					this.cmdCancel.Style.Add("display","none"); 
					this.cmdSetRejectionReason.Style.Add("display","none");  				
					//this.PageBind(this.PageSize,1,false) ;
				}
				else if (sBDOPId == "RELEASE_PENDING_ACCTS")						
				{				
					this.lblTitle.Text = "Release Client Account(s)";
					this.cmdNext.Visible = true ;  					
					this.cmdPrev.Visible = true ; 
					this.cmdLast.Visible = true ;
					this.cmdFirst.Visible = true ; 					
					this.StatusBind() ;			
					this.hdnCurrentPage.Value = "1" ;	

					ListItem oList = new ListItem ("Release candidate",AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION.ToString());
					oList.Selected = true ;
					this.lstStatus.Items.Add(oList);
					this.lstStatus.Visible = false ;
					//this.lstStatus.SelectedIndex  = 
					//	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
					this.lblStatus.Text = "Status" ;
					this.cmdAuthorise.Style.Add("display","inline");  
					this.cmdView.Style.Add("display","inline");  		
					this.cmdModify.Style.Add("display","inline");  		
					this.cmdCancel.Style.Add("display","none"); 
					this.cmdReject.Style.Add("display","none"); 
					this.cmdSetRejectionReason.Style.Add("display","none");  				
					this.PageBind(this.PageSize,1,false) ;
				}
				else if (sBDOPId == "REJECT_ACCTS")
				{
					this.lblTitle.Text = "Reject Client Account(s)";
					this.cmdNext.Visible = true ;  
					this.cmdPrev.Visible = true ; 															
					this.cmdLast.Visible = true ;
					this.cmdFirst.Visible = true ;
					this.StatusBind() ;			
					this.hdnCurrentPage.Value =	"1" ;	
					ListItem oList = new ListItem ("Rejection candidate",AccountManager.STATE_REGISTERED_AT_BO + "," + AccountManager.STATE_CAPTURED_AT_BO);
					oList.Selected = true ;
					this.lstStatus.Items.Add(oList);
					this.lstStatus.Visible = false ; 					
					this.lblStatus.Text = "" ;
					this.cmdAuthorise.Style.Add("display","none");  
					this.cmdCancel.Style.Add("display","none");  					
					this.cmdSetRejectionReason.Style.Add("display","inline");  
					this.cmdModify.Style.Add("display","none");  					 
					this.cmdView.Style["display"] = "inline";
					//this.PageBind(this.PageSize,1,false) ;				
				}
				else if (sBDOPId == "CANCEL_ACCTS")
				{
					this.lblTitle.Text = "Cancel Client Account(s)";			
					this.cmdNext.Visible = true ;  
					this.cmdPrev.Visible = true ; 															
					this.cmdLast.Visible = true ;
					this.cmdFirst.Visible = true ; 
					this.StatusBind() ;			
					this.hdnCurrentPage.Value =	"1" ;	
					ListItem oList = new ListItem ("Cancel candidate",AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.REJECTED_BY_DPM_IMPORT);
					oList.Selected = true ;
					this.lstStatus.Items.Add(oList);
					this.lstStatus.Visible = false ; 
					//this.lstStatus.SelectedIndex  = 
					//this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
					this.lblStatus.Text = "" ;
					this.cmdAuthorise.Style.Add("display","none");  
					this.cmdModify.Style.Add("display","none");  
					this.cmdCancel.Style.Add("display","inline");  		
					this.cmdView.Style.Add("display","inline");  		
					this.cmdSetRejectionReason.Style.Add("display","none");
					//this.PageBind(this.PageSize,1,false) ;					
				}
				else 
				{
					this.lblTitle.Text = "Client Account Search ";
					this.cmdReject.Style.Add("display","none");  		
					this.cmdSetRejectionReason.Style.Add("display","none");  		
					this.cmdAuthorise.Style.Add("display","none");  		
					this.cmdView.Style.Add("display","inline");  		
				}*/
				
			}
			/// Initialise form button properties 
			/*  commented by ravi 
			UserManager oUserManager = new UserManager();
			oUserManager.dataConnection = this.oSYSCon ;
			oUserManager.Initialize(); 	
			bool bShowEditButn ;		
			bool bShowAddButn ;
			bool bShowAuthButn;	
			bool bShowCancelButn;	
			bool bShowViewButn ;
			bool bShowRejectBtn ; 
			bShowViewButn = oUserManager.CheckUserAccessForOperation(strUserId, OperationManager.CDSL.VIEW_CLIENT_ACCOUNT );	
			bShowAddButn = oUserManager.CheckUserAccessForOperation(strUserId, OperationManager.CDSL .ADD_CLIENT_ACCOUNT );												
			bShowAuthButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.AUTHORISE_CLIENT_ACCOUNT) ;								
			bShowEditButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.EDIT_CLIENT_ACCOUNT);
			bShowCancelButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.CANCEL_CLIENT_ACCOUNT);
			bShowRejectBtn  =oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.REJECT_CLIENT_ACCOUNT);
			
			this.cmdModify.Visible= bShowEditButn;
			this.cmdAuthorise.Visible= bShowAuthButn;
			this.cmdCancel.Visible= bShowCancelButn;
			this.cmdView.Visible=  bShowViewButn ;
			this.cmdReject.Visible= bShowRejectBtn;

			*/
			sBDOPId = this.hdnBDOPId.Value.ToString();   
			if(sBDOPId=="VIEW_NEW")
			{
				this.lblTitle.Text = "Client Account Search (New Accounts)" ;
			
				lstBeneficiaryStatus.Visible=false;				
				string tmpStatus=lstStatus.SelectedValue;
				if(lstStatus.Items.FindByValue(AccountManager.CAPTURED_AT_DPM.ToString())!=null)
				{
					lstStatus.SelectedValue=AccountManager.CAPTURED_AT_DPM.ToString();
					lstStatus.Items.Remove(lstStatus.SelectedItem);					
				}
				lstStatus.SelectedValue=tmpStatus;
			}
            if (sBDOPId == "UN_RELEASE")
            {
                //this.lblTitle.Text = "UnRelease Client Account(s)";
                //this.cmdModify.Enabled = false;
                //this.btnUnRelease.Attributes.Add("onClick", "return btnUnRelease_onClientClick()");
                //lstStatus.SelectedValue = "1002";


                this.btnUnRelease.Enabled = false;
                this.cmdAuthorise.Enabled = false;
                this.cmdReject.Visible = false;
                this.cmdCancel.Visible = false;
                this.lblStatus.Visible = false;
                this.btnUnRelease.Attributes.Add("onClick", "return btnUnRelease_onClientClick()");
            }
			if(sBDOPId == "RELEASE_ACCTS")
			{
				this.cmdAuthorise.Enabled = false;
				this.cmdReject.Visible = false; 
				this.cmdCancel.Visible = false; 
				this.lblStatus.Visible = false;
				this.cmdAuthorise.Attributes.Add("onClick","return cmdAuthorise_onClientClick()") ;	
			}
			else if(sBDOPId == "CANCEL_ACCTS")
			{				
				this.cmdAuthorise.Visible = false;
				this.cmdReject.Visible = false;				 
				this.cmdCancel.Attributes.Add ("onClick" ,"return cmdCancel_onClientClick()");
			}
			else if(sBDOPId == "REJECT_ACCTS")
			{				
				this.cmdAuthorise.Visible = false;
				this.cmdCancel.Visible = false;
				this.cmdReject.Attributes.Add ("onClick" ,"return cmdReject_onClientClick()");												
			}
			else
			{             
				this.cmdCancel.Visible = false; 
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
			this.cmdModify.Click += new System.EventHandler(this.cmdModify_Click);
			this.cmdView.Click += new System.EventHandler(this.cmdView_Click);
			this.cmdAuthorise.Click += new System.EventHandler(this.cmdAuthorise_Click);
			this.cmdReject.Click += new System.EventHandler(this.cmdReject_Click);
			this.cmdCancel.Click += new System.EventHandler(this.cmdCancel_Click);
			this.btnUnRelease.Click += new System.EventHandler(this.btnUnRelease_Click);
			this.cmdFirst.Click += new System.EventHandler(this.cmdFirst_Click);
			this.cmdPrev.Click += new System.EventHandler(this.cmdPrev_Click);
			this.cmdNext.Click += new System.EventHandler(this.cmdNext_Click);
			this.cmdLast.Click += new System.EventHandler(this.cmdLast_Click);
			this.cmdForceRelease.Click += new System.EventHandler(this.cmdForceRelease_Click);
			this.cmdSearchClientAcct.ServerClick += new System.EventHandler(this.cmdSearchClientAcct_ServerClick);
			this.cmdViewreport.ServerClick += new System.EventHandler(this.cmdViewreport_ServerClick);
			this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);
			this.PreRender += new System.EventHandler(this.Page_PreRender);

		}
		#endregion		

		private void cmdSearchClientAccount_Click(object sender, System.EventArgs e)
		{				
			Session["CDSLAcctSearchFilter"] = null ;		
			this.cmdNext.Visible = true ;
			this.cmdPrev.Visible = true ; 
			this.cmdLast.Visible = true ;
			this.cmdFirst.Visible = true ;
			
		}		
		private void StatusBind()
		{
			eDPBOS.CDSL.CDSLBOMaster oBoMaster = new CDSLBOMaster(); 
			oBoMaster.ConnCdsl = this.oCDSLCon ;
			//oBoMaster.ConnSys  = this.oSYSCon; 
			oDVTransactionStatus = oBoMaster.GetDVBOSTransactionStatus(); 
			this.lstStatus.DataSource =	oDVTransactionStatus ;								
			this.lstStatus.DataBind (); 	
			
			this.oDVBeneficiaryStatus = oBoMaster.GetDVBOSBeneficiaryStatus() ;
			this.lstBeneficiaryStatus.DataSource =	oDVBeneficiaryStatus ;								
			this.lstBeneficiaryStatus.DataBind (); 	

			// to insert "ALL" at first position
			ListItem itm1 = this.lstStatus.Items[0];

			ListItem itm = new ListItem("ALL","0") ;	
			this.lstStatus.Items.Insert(0, itm);			
			ListItem itmall = new ListItem("ALL","0") ;
			this.lstBeneficiaryStatus.Items.Insert(0,itmall);

		}
		private void PageBind(int pageSize,int currentPage,bool bindReleaseResult)
		{	
			//this.hdnToggleFilterFlag.Value = this.cmdToggleFilerView.InnerHtml.ToString();
			sBDOPId = this.hdnBDOPId.Value.Trim();   
			if(currentPage==1) 		
			{
				this.cmdPrev.Enabled = false ; 
				this.cmdFirst.Enabled = false ; 
			}
			else 
			{
				this.cmdPrev.Enabled = true ; 
				this.cmdFirst.Enabled = true ;
			}	
			try
			{			
				eDPBOS.CDSL.AccountManager oAcctmngr =  new eDPBOS.CDSL.AccountManager();			
				dsClientAccountList = new DataSet();
				string sFromDate = this.txtFromDate.Text.Trim();
				string sToDate = this.txtToDate.Text.Trim();
				int fromYear = 0 ;
				int fromMonth = 0 ;
				int fromDay = 0;
				int toYear = 0;
				int toMonth = 0;
				int toDay = 0;	
				string PanNo = this.txtPAN.Value.ToString().Trim(); 
					 	
				statusCode	=
					this.lstStatus.Items[this.lstStatus.SelectedIndex].Value.ToString().Trim();										
				string benefCode =
					this.lstBeneficiaryStatus.Items[this.lstBeneficiaryStatus.SelectedIndex].Value.ToString().Trim();
               // if (sBDOPId != "VIEW_EXST")
                //{
                  //  benefCode  = "0";
                //}					

				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Beneficiary Code",benefCode);

				string LocId = txtLocation.Value.Trim();
				//Added
				string BankAcctNo ="";
				BankAcctNo = this.txtBankAcctNo.Value.Trim();
				string TradingID ="";
				TradingID = this.txtTradingID.Text.Trim();
                string PhoneNo = "";
                PhoneNo = this.txtPhoneNo.Value.Trim();
                string EmailId = "";
                EmailId = this.txtEmailId.Value.Trim();
                string ModifiedBy = "";
                ModifiedBy = this.txtModifiedBy.Value.Trim();
                //End
                DateTime fromDate ; 
				if (sFromDate.Trim() != "dd/mm/yyyy" )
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
				if (sToDate.Trim() != "dd/mm/yyyy")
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
				oAcctmngr.ConnCdsl=this.oCDSLCon ;	
				int totalRecs=0;		


				bool  searchforIND  =
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_INDIVIDUAL).Selected;     
				bool searchforCORP = 
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CORPORATE ).Selected;     
				bool searchforCM  = 
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER).Selected;     															
				
				string sDB_OPID = "";
				if(this.hdnBDOPId.Value !=null)
				{
					sDB_OPID = this.hdnBDOPId.Value.ToString();
				}
				
				dsClientAccountList	= 	oAcctmngr.DSGetClientAccountList(
					this.txtClientName.Text,
					this.txtShortName.Text,
					this.txtBranchCode.Value.Trim(),
					this.txtAcctId.Text , 
					(this.txtClientId.Value.Trim().Length == 0?"*":this.txtDpId.Value + "" + this.txtClientId.Value.Trim()),
					LocId,
					statusCode, 
					benefCode,
					fromDate, 
					toDate,
					searchforIND,
					searchforCORP,
					searchforCM,
					BankAcctNo,		
					currentPage,
					pageSize,
					this.oUserSession.UserId.ToString(), ref totalRecs, PanNo,sDB_OPID,TradingID,
					this.lstBSDA.Value,
					this.lstRGESS.Value,
                    this.txtPhoneNo.Value,
                    this.txtEmailId.Value,
                    this.txtModifiedBy.Value
                    ) ;									
				
				this.lblPageDetails.Text =  "Page number :<b>" + currentPage +"</b>"+" Total records :<b>" + totalRecs +"</b>" ; 

				int totpage = (totalRecs%PageSize !=0)?(totalRecs/PageSize)+1:(totalRecs/PageSize);
				hdnLastPage.Value = totpage.ToString(); 
				if(totalRecs > 0 )
				{
					this.lblPageDetails.Text =  "Page :<b>" + currentPage +"of "+ totpage  +"</b>";
				}
				else
				{
					this.lblPageDetails.Text =  "Page : <b> 0 <b>";
				}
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

				if ( dsClientAccountList == null )
				{
					this.lblMsg.Text  = "["+oAcctmngr.GetLastError()+"]"  ;
					//cmdViewreport.Visible=false;
					cmdViewreport.Style["display"] = "none";
				}
				
				if( dsClientAccountList==null )
				{
					this.cmdNext.Enabled = false ; 
					this.cmdLast.Enabled = false ; 
					this.lblMsg.Text = "[No Records found]";
					//this.cmdViewreport.Visible = false;
					cmdViewreport.Style["display"] = "none";
				}
	
				if(dsClientAccountList.Tables[0].Rows.Count != 0 )
				{	
					Util.HandleXSLData(ref dsClientAccountList);
					dsClientAccountList.AcceptChanges();
					
					this.lblMsg.Text = "";					
					if(sBDOPId == "CANCEL_ACCTS") 
					{
						this.XmlClientAccountLookup.TransformSource 
							="css/ClientAccountHelpListCancel.xslt";						
					}
					else if (sBDOPId == "REJECT_ACCTS" )
					{
						this.XmlClientAccountLookup.TransformSource 
							="css/ClientAccountReject.xslt";						
					
					}
					else if (sBDOPId == "RELEASE_ACCTS" )
					{
						this.XmlClientAccountLookup.TransformSource 
							="css/ClientAccountHelpList.xslt";											
					}
					else if (sBDOPId == "RELEASE_PENDING_ACCTS" )
					{
						this.XmlClientAccountLookup.TransformSource 
							="css/ClientAccountHelpList.xslt";											
					}
					else if (sBDOPId == "UN_RELEASE" )
					{
						this.XmlClientAccountLookup.TransformSource 
							="css/ClientAccountHelpList.xslt";											
					}
					else 	
					{
						this.XmlClientAccountLookup.TransformSource ="css/ClientAccountHelpList2.xslt";											
					}					
					if (retValueReleaseOprtn.Count!=0 || this.retValueCancelOprtn.Count  !=0)
					{	// error array have some error messages hence use response xsl					
						ArrayList retValue = new ArrayList();
						//if (this.lstStatus.SelectedItem.Value.ToString()== AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.STATE_RELEASED_AT_BO )
						if(sBDOPId == "CANCEL_ACCTS")
						{ 
							this.XmlClientAccountLookup.TransformSource
								="css/ClientAccountHelpListCancelResp.xslt";						
							retValue = retValueCancelOprtn ;
						}
						else if (sBDOPId == "REJECT_ACCTS")
						{
							this.XmlClientAccountLookup.TransformSource
								="css/ClientAccountRejectResp.xslt";						
							retValue = retValueCancelOprtn ;
						
						}
						else 						
						{
							this.XmlClientAccountLookup.TransformSource 
								="css/ClientAccountHelpListResp.xslt";
							retValue = retValueReleaseOprtn;
						}
						// bind with retValueReleaseOprtn or this.retValueCancelOprtn
						
							DataTable oTable = new DataTable();						
							oTable = dsClientAccountList.Tables["CLIENT_ACCTS"];												
							oTable.Columns.Add("RESPONSE")  ;
						try
						{
							foreach( CDSL.AccountResponse retVal in retValue)
							{				
								foreach (DataRow oRow in oTable.Rows)
								{								
									if  ( oRow["ACCT_ID"].ToString().Trim() == retVal.clientId)
									{
										oRow["RESPONSE"] = retVal.retMessage  ; 									
									}
								}
							
							}	
						}
						catch {}
						dsClientAccountList.Tables.Remove("CLIENT_ACCTS")  ;
						dsClientAccountList.Tables.Add(oTable);
					}
					XmlDataDocument docClientAccntList = new XmlDataDocument(dsClientAccountList); 				
					this.XmlClientAccountLookup.Document = docClientAccntList;		
				/// code added by ravi
					
					if (sBDOPId == "RELEASE_ACCTS")						
					{				
						this.lblTitle.Text = "Release Client Account(s)";
						this.cmdNext.Visible = true ;  					
						this.cmdPrev.Visible = true ; 
						this.cmdLast.Visible = true ;
						this.cmdFirst.Visible = true ; 					
						//this.StatusBind() ;			
						//this.hdnCurrentPage.Value = "1" ;	

						ListItem oList = new ListItem ("Release candidate",AccountManager.STATE_CAPTURED_AT_BO  + "," + AccountManager.REJECTED_BY_DPM_IMPORT + "," + AccountManager.MODIFIED);
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);
						this.lstStatus.Visible = false;
						//this.lstStatus.SelectedIndex  = 
						//	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
						this.lblStatus.Text = "" ;
						this.cmdAuthorise.Style.Add("display","inline");  
						this.cmdView.Style.Add("display","inline");  		
						this.cmdModify.Style.Add("display","inline");  		
						this.cmdCancel.Style.Add("display","none"); 
						this.cmdSetRejectionReason.Style.Add("display","none");  				        this.cmdAuthorise.Style.Add("display","inline");
						this.cmdReject.Style.Add("display","none");
						
					}
                    else if (sBDOPId == "UN_RELEASE")
                    {
                        this.lblTitle.Text = "UnRelease Client Account(s)";
                        this.cmdNext.Visible = true;
                        this.cmdPrev.Visible = true;
                        this.cmdLast.Visible = true;
                        this.cmdFirst.Visible = true;
                        this.btnUnRelease.Visible = true;
                        //this.StatusBind() ;			
                        //this.hdnCurrentPage.Value = "1" ;	

                        ListItem oList = new ListItem("Release candidate", AccountManager.STATE_RELEASED_AT_BO.ToString());
                        oList.Selected = true;
                        this.lstStatus.Items.Add(oList);
                        this.lstStatus.Visible = false;
                        //this.lstStatus.SelectedIndex  = 
                        //	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
                        this.lblStatus.Text = "";
                        this.cmdAuthorise.Style.Add("display", "none");
                        this.cmdView.Style.Add("display", "inline");
                        this.cmdModify.Style.Add("display", "none");
                        this.cmdCancel.Style.Add("display", "none");
                        this.cmdSetRejectionReason.Style.Add("display", "none"); 
                        this.cmdAuthorise.Style.Add("display", "none");
                        this.cmdReject.Style.Add("display", "none");
                        this.btnUnRelease.Style.Add("display", "inline");
                   }
					else if (sBDOPId == "RELEASE_PENDING_ACCTS")						
					{				
						this.lblTitle.Text = "Release Client Account(s)";
						this.cmdNext.Visible = true ;  					
						this.cmdPrev.Visible = true ; 
						this.cmdLast.Visible = true ;
						this.cmdFirst.Visible = true ; 					
						this.lblStatus.Visible = false;
						//this.StatusBind() ;			
						//this.hdnCurrentPage.Value = "1" ;	

						ListItem oList = new ListItem ("Release candidate",AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION.ToString());
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);
						this.lstStatus.Visible = false ;
						//this.lstStatus.SelectedIndex  = 
						//	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
						this.lblStatus.Text = "Status" ;
						this.cmdAuthorise.Style.Add("display","inline");  
						this.cmdView.Style.Add("display","inline");  		
						this.cmdModify.Style.Add("display","inline");  		
						this.cmdCancel.Style.Add("display","none"); 
						this.cmdReject.Style.Add("display","none"); 
						this.cmdSetRejectionReason.Style.Add("display","none");  				
						
					}
					else if (sBDOPId == "REJECT_ACCTS")
					{
						this.lblTitle.Text = "Reject Client Account(s)";
						this.cmdNext.Visible = true ;  
						this.cmdPrev.Visible = true ; 															
						this.cmdLast.Visible = true ;
						this.cmdFirst.Visible = true ;
						//this.StatusBind() ;			
						//this.hdnCurrentPage.Value =	"1" ;	
						ListItem oList = new ListItem ("Rejection candidate",AccountManager.STATE_REGISTERED_AT_BO + "," + AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +"," + AccountManager.MODIFIED );
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);
						this.lstStatus.Visible = false ; 					
						this.lblStatus.Text = "" ;
						this.cmdAuthorise.Style.Add("display","none");  
						this.cmdCancel.Style.Add("display","none");  					
						this.cmdSetRejectionReason.Style.Add("display","inline");  
						this.cmdModify.Style.Add("display","none");  							        this.cmdReject.Style.Add("display","inline");
						this.cmdView.Style["display"] = "inline";
								
					}
					else if (sBDOPId == "CANCEL_ACCTS")
					{
						this.lblTitle.Text = "Cancel Client Account(s)";			
						this.cmdNext.Visible = true ;  
						this.cmdPrev.Visible = true ; 															
						this.cmdLast.Visible = true ;
						this.cmdFirst.Visible = true ; 
						//this.StatusBind() ;			
						//this.hdnCurrentPage.Value =	"1" ;	
						ListItem oList = new ListItem ("Cancel candidate",AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.REJECTED_BY_DPM_IMPORT + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +"," + AccountManager.MODIFIED);
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);
						this.lstStatus.Visible = false ; 
						//this.lstStatus.SelectedIndex  = 
						//this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
						this.lblStatus.Text = "" ;
						this.cmdAuthorise.Style.Add("display","none");  
						this.cmdModify.Style.Add("display","none");  
						this.cmdCancel.Style.Add("display","inline");  		 
						this.cmdReject.Style.Add("display","none");
						this.cmdView.Style.Add("display","inline");  		
						this.cmdSetRejectionReason.Style.Add("display","none");
									
					}
					else if(sBDOPId == "VIEW_NEW")
					{
						this.lblTitle.Text = "Client Account Search (New Accounts)";
						lblBenefStatus.Visible = false;
						lstBeneficiaryStatus.Visible = false;
						this.cmdView.Style.Add("display","inline");
					}
					else if(sBDOPId == "VIEW_EXST")
					{
						this.lblTitle.Text = "Client Account Search ";
						lblStatus.Visible = false;
						lstStatus.Visible = false;
						this.cmdView.Style.Add("display","inline");
					}
					else 
					{
						this.lblTitle.Text = "Client Account Search ";
						this.cmdReject.Style.Add("display","none");  		
						this.cmdSetRejectionReason.Style.Add("display","none");  		
						this.cmdAuthorise.Style.Add("display","none");  		
						this.cmdView.Style.Add("display","inline");  		
						this.cmdCancel.Style["display"] = "none" ;  	
						this.cmdModify.Style["display"] =  "inline";
					}


					/// code added by ravi 
					UserManager oUserManager = new UserManager();
					oUserManager.dataConnection = this.oSYSCon ;
					oUserManager.Initialize(); 	
					bool bShowEditButn ;		
					bool bShowAddButn ;
					bool bShowAuthButn;	
					bool bShowCancelButn;	
					bool bShowViewButn ;
					bool bShowRejectBtn ; 
					bShowViewButn = oUserManager.CheckUserAccessForOperation(strUserId, OperationManager.CDSL.VIEW_CLIENT_ACCOUNT );	
					bShowAddButn = oUserManager.CheckUserAccessForOperation(strUserId, OperationManager.CDSL .ADD_CLIENT_ACCOUNT );												
					bShowAuthButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.AUTHORISE_CLIENT_ACCOUNT) ;								
					bShowEditButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.EDIT_CLIENT_ACCOUNT);
					bShowCancelButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.CANCEL_CLIENT_ACCOUNT);
					bShowRejectBtn  =oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.REJECT_CLIENT_ACCOUNT);
			
					this.cmdModify.Visible= bShowEditButn;
					this.cmdAuthorise.Visible= bShowAuthButn;
					this.cmdCancel.Visible= bShowCancelButn;
					this.cmdView.Visible=  bShowViewButn ;
					this.cmdReject.Visible= bShowRejectBtn; 

				}	
				else 
				{				
					this.cmdNext.Enabled = false ; 
					this.cmdLast.Enabled = false ; 
					this.lblMsg.Text = "[No Records found]";
					//this.cmdViewreport.Visible = false;
					cmdViewreport.Style["display"] = "none";
				}		
				if(sBDOPId=="UN_RELEASE")
				{
                    this.lblTitle.Text = "UnRelease Client Account(s)";
                    this.cmdNext.Visible = true;
                    this.cmdPrev.Visible = true;
                    this.cmdLast.Visible = true;
                    this.cmdFirst.Visible = true;
                    this.btnUnRelease.Visible = true;
                    //this.StatusBind() ;			
                    //this.hdnCurrentPage.Value = "1" ;	

                    ListItem oList = new ListItem("Release candidate", AccountManager.STATE_RELEASED_AT_BO.ToString());
                    oList.Selected = true;
                    this.lstStatus.Items.Add(oList);
                    this.lstStatus.Visible = false;
                    //this.lstStatus.SelectedIndex  = 
                    //	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
                    this.lblStatus.Text = "";
                    this.cmdAuthorise.Style.Add("display", "none");
                    this.cmdView.Style.Add("display", "inline");
                    this.cmdModify.Style.Add("display", "none");
                    this.cmdCancel.Style.Add("display", "none");
                    this.cmdSetRejectionReason.Style.Add("display", "none");
                    this.cmdAuthorise.Style.Add("display", "none");
                    this.cmdReject.Style.Add("display", "none");
                    this.btnUnRelease.Style.Add("display", "inline");
				}
			}			
			catch (Exception ex)
			{				
				this.lblMsg.Text =   "ClientAccounts.aspx" + ex.Message;			
			}
	
		}

		private void cmdNext_Click(object sender, System.EventArgs e)
		{
			this.hdnToggleFilterFlag.Value = this.cmdToggleFilerView.InnerHtml.ToString();
			this.cmdPrev.Enabled = true  ; 
			int pageindex = System.Int32.Parse(this.hdnCurrentPage.Value)+ 1; 							
			this.hdnCurrentPage.Value = pageindex.ToString();			
			PageBind(PageSize,pageindex,false);
		}

		private void cmdPrev_Click(object sender, System.EventArgs e)
		{		
			this.hdnToggleFilterFlag.Value = this.cmdToggleFilerView.InnerHtml.ToString();
			this.cmdNext.Enabled  = true  ; 
			this.cmdLast.Enabled = true ;			
			int pageindex = System.Int32.Parse(this.hdnCurrentPage.Value)- 1; 			
			this.hdnCurrentPage.Value =	pageindex.ToString(); 			
			PageBind(PageSize,pageindex,false);			
			if (pageindex<= 1 )
			{
				this.cmdPrev.Enabled = false ; 				
				this.cmdFirst.Enabled = false;
			}
			
		}
		
		//		DO NOT DELETE  : PUHSPENDRA 	
		//		private void cmdNew_Click(object sender, System.EventArgs e)
		//		{
		//			
		//			///set filter session
		//			 
		//			FilterSession  ClientAccountFilter =  new FilterSession();
		//			ClientAccountFilter.ClientId =this.txtClientId.Text  ;
		//			ClientAccountFilter.ClientName=this.txtClientName.Text  ;			
		//			ClientAccountFilter.BranchCode  = this.txtBranchCode.Value ;
		//			ClientAccountFilter.BranchName = this.txtBranchName.Value  ; 						
		//			ClientAccountFilter.ShortName=  this.txtShortName.Text  ;
		//			ClientAccountFilter.StatusCode = this.lstStatus.SelectedItem.Value  ;			
		//			ClientAccountFilter.ToDate     =    this.txtToDate.Text  ;
		//			ClientAccountFilter.FromDate  =  this.txtFromDate.Text   ;
		//			ClientAccountFilter.PageNumber = System.Int32.Parse(this.hdnCurrentPage.Value) ; 
		//			Page.Session.Add("Filter" , ClientAccountFilter);
		//			// set command ADD
		//			this.htxtCommand.Value = "ADD";
		//			Server.Transfer("NsdlInvAcct.aspx") ;
		//		}

		private void cmdAuthorise_Click(object sender, System.EventArgs e)
		{	
			if (bSessionExpired) return;
			bool forceRelase = false ;		
			int BoStatus=0;
			eDPBOS.CDSL.AccountManager oAcctMngr = new eDPBOS.CDSL.AccountManager();			
			SqlTransaction oTran =this.oCDSLCon.BeginTransaction(); 
			oAcctMngr.Transaction = oTran ;		
			try 
			{
				oAcctMngr.ConnCdsl  = this.oCDSLCon ;								
				ArrayList AccountList = new ArrayList(); 			
				string id ; 
				DateTime lastTimeStamp;
				char[] delim = {','}; 
				char[] delimDollar = {'$'};

				if(Request.Form["chkStatus"]!= null )
				{
					string [] Accounts =  Request.Form["chkStatus"].Split(delim);
					int numberOfAcct = Accounts.Length ;
					for (int i=0 ; i<numberOfAcct ; i++)
					{
						string[] sIdAndTimeStamp = Accounts[i].Split(delimDollar); 

						id = sIdAndTimeStamp[0];
						lastTimeStamp = System.DateTime.Parse(sIdAndTimeStamp[1]);
						//AccountList.Add(id);
						//if(!oAcctMngr.AuthoriseClientAcct(id, lastTimeStamp, forceRelase,oUserSession.UserId))

						int iActiveClientCnt=0;
						if(Application["DPACTIVECLIENTCOUNT"].ToString() !="")
						{
							iActiveClientCnt=int.Parse(Application["DPACTIVECLIENTCOUNT"].ToString());
						}

						if(!oAcctMngr.AuthoriseClientAcct(id, lastTimeStamp, forceRelase,oUserSession.UserId,iActiveClientCnt, ref BoStatus))
						{
							AccountResponse oRes = new AccountResponse();
							oRes.clientId = id;
							oRes.retMessage = oAcctMngr.GetLastError(); 
							if(oRes.retMessage !="")
							{
								this.RegisterClientScriptBlock("","<script>alert('"+oRes.retMessage+"');</script>");
							}
							retValueReleaseOprtn.Add(oRes); 
						}	
						else
						{
							string sResultMsg="";
							if(BoStatus == 1011)
							{
								if(this.hdnSelectedRecordCount.Value.Trim() == "1")
								{
									sResultMsg = "Account " + id +" is pending for Double Authorisation";
								}
								else
								{
									sResultMsg = this.hdnSelectedRecordCount.Value + " Accounts are pending for Double Authorisation";
								}
							}
							else
							{
								if(this.hdnSelectedRecordCount.Value.Trim() == "1")
								{
									sResultMsg = "Account " + id +" Released Successfully";
								}
								else
								{
									sResultMsg = this.hdnSelectedRecordCount.Value + " Accounts Released Successfully";
								}	
								
							}
							this.RegisterClientScriptBlock("","<script>alert('"+sResultMsg+"');</script>");			
						}

					}																		
				}
				oTran.Commit();							
			}
			catch (Exception ex)
			{
				this.lblMsg.Text = "Release operation exception ," + ex.Message ;
				oTran.Rollback();				
			}
			int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);				
			PageBind(PageSize,currentPage,true);
		}

		private void cmdModify_Click(object sender, System.EventArgs e)
		{					
			if (bSessionExpired) return;		 
			FilterSession  ClientAccountFilter =  new FilterSession();
			ClientAccountFilter.ClientId =this.txtDpId.Value +""+ this.txtClientId.Value ;
			ClientAccountFilter.AcctId = this.txtAcctId.Text ; 
			ClientAccountFilter.ClientName=this.txtClientName.Text  ;			
			ClientAccountFilter.BranchCode  = this.txtBranchCode.Value ;
			ClientAccountFilter.BranchName = this.txtBranchName.Value  ; 
			ClientAccountFilter.ShortName=  this.txtShortName.Text  ;
			ClientAccountFilter.StatusCode = this.lstStatus.SelectedItem.Value ;			
			ClientAccountFilter.LocId = this.txtLocation.Value.Trim(); 
			ClientAccountFilter.LocName = this.txtLocationName.Value.Trim();
			ClientAccountFilter.BeneficiaryStatus = this.lstBeneficiaryStatus.SelectedItem.Value;  
			ClientAccountFilter.ToDate     =    this.txtToDate.Text  ;
			ClientAccountFilter.FromDate  =  this.txtFromDate.Text   ;
            ClientAccountFilter.PhoneNo = this.txtPhoneNo.Value;
            ClientAccountFilter.EmailId = this.txtEmailId.Value;
            ClientAccountFilter.ModifiedBy = this.txtModifiedBy.Value;
            ClientAccountFilter.PageNumber = System.Int32.Parse( this.hdnCurrentPage.Value ); 
			ClientAccountFilter.ind = this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_INDIVIDUAL).Selected;     
			ClientAccountFilter.corp =this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CORPORATE ).Selected;      ;
			ClientAccountFilter.cm  = this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER ).Selected;     ;			
												
			//include switch on		BENEFICIARY_TYPE_CODE 	
			///p this.htxtCommand.Value = "MODIFY";
			string AccountType = "";
			string Command = ""; 
			string AccountId = "";
			string TimeStamp ="";
			AccountType = this.htxtAcctType.Value ; 
			AccountId = this.htxtSelectedItem.Value ; 
			Command = "MODIFY" ;				
			TimeStamp =  this.htxtLastModifiedOn.Value ; 
			sBDOPId = this.hdnBDOPId.Value ; 
			if(sBDOPId =="VIEW_EXST")
				sBDOPId = "MODIFY_EXST" ;
			if(sBDOPId =="VIEW_NEW")
				sBDOPId = "MODIFY_NEW" ;
				
			ClientAccountFilter.SearchPageCommand = sBDOPId;   			
			//ClientAccountFilter.SearchPageCommand = this.hdnBDOPId.Value ;   
			ClientAccountFilter.BankAcctNo = this.txtBankAcctNo.Value.Trim();
			ClientAccountFilter.TradingID = this.txtTradingID.Text.Trim();

			Page.Session.Add("CDSLAcctSearchFilter" , ClientAccountFilter);	
			switch(AccountType)
			{
				case AccountManager.ACCOUNT_TYPE_INDIVIDUAL:
					Server.Transfer("CLI_SimpleAcct_MPOA.aspx?ACCT_ID="+ AccountId+ "&OP_ID="+Command + "&CLIENT_MODE="+ sBDOPId) ;
					break;  
				case AccountManager.ACCOUNT_TYPE_CORPORATE :
					Server.Transfer("CLI_CorpAcct_MPOA.aspx?ACCT_ID="+ AccountId + "&OP_ID="+Command + "&CLIENT_MODE="+ sBDOPId) ;
					break ;
				case AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER :
					Server.Transfer("CLI_CMAcct.aspx?ACCT_ID="+ AccountId+ "&OP_ID="+Command + "&CLIENT_MODE="+ sBDOPId) ;			
					break ; 
				default :
					this.lblMsg.Text = "[Unknown Account type ]" + "Account type = " + AccountType;
					int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value );
					this.PageBind(this.PageSize,currentPage,false);   
					break;
			}		
		}

		private void cmdSearchClientAcct_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			Session["CDSLClientFilter"] = null ;			
			this.cmdNext.Visible = true ;
			this.cmdPrev.Visible = true ; 			
			this.cmdLast.Visible = true ;
			this.cmdFirst.Visible = true ; 
			//this.cmdViewreport.Visible = true;
			//cmdViewreport.Style["display"] = "inline";
			//this.cmdViewreport.Disabled = true;
			this.hdnCurrentPage.Value = "1" ;
			//this.hdnToggleFilterFlag.Value = this.cmdToggleFilerView.InnerHtml.ToString();
			PageBind(PageSize,1,false);		
		}

		private void cmdReject_Click(object sender, System.EventArgs e)
		{				
			if (bSessionExpired) return;
			eDPBOS.CDSL.AccountManager oAcctMngr = new eDPBOS.CDSL.AccountManager();			
			SqlTransaction oTran =this.oCDSLCon.BeginTransaction(); 
			oAcctMngr.Transaction = oTran ;		
			try 
			{
				oAcctMngr.ConnCdsl = this.oCDSLCon ;								
				ArrayList AccountList = new ArrayList(); 			
				string id ; 
				DateTime lastTimeStamp;
				char[] delim = {','};
				char[] delimDollar = {'$'};
				if(Request.Form["chkReject"]!= null )
				{
					string [] Accounts =  Request.Form["chkReject"].Split(delim);
					int numberOfAcct = Accounts.Length ;
					for (int i=0 ; i<numberOfAcct ; i++)
					{
						string[] sIdAndTimeStamp = Accounts[i].Split(delimDollar); 
						id = sIdAndTimeStamp[0];
						lastTimeStamp = System.DateTime.Parse(sIdAndTimeStamp[1]);
						string rejectionReasonCode = "";
						if (this.hdnRejectionCode.Value.Trim()!="" )
							rejectionReasonCode 
								= this.hdnRejectionCode.Value.Trim();

						if(!oAcctMngr.RejectClient(id,rejectionReasonCode,lastTimeStamp))
						{
							AccountResponse oRes = new AccountResponse();
							oRes.clientId = id;
							oRes.retMessage = oAcctMngr.GetLastError(); 	
							retValueCancelOprtn.Add(oRes); 
						}		
						else
						{
							string sResultMsg="";
							sResultMsg = "Account Rejected Successfully";
							this.RegisterClientScriptBlock("","<script>alert('"+sResultMsg+"');</script>");			
						}
		
					}													
					
				}
				oTran.Commit();				
			}
			catch (Exception ex)
			{
				this.lblMsg.Text = "Reject operation exception ," + ex.Message ;
				oTran.Rollback();	

			}
			int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);
			PageBind(PageSize,currentPage,true);
			
		}

		private void cmdCancel_Click(object sender, System.EventArgs e)
		{				
			if (bSessionExpired) return;
			eDPBOS.CDSL.AccountManager oAcctMngr = new eDPBOS.CDSL.AccountManager();			
			SqlTransaction oTran =this.oCDSLCon.BeginTransaction(); 
			oAcctMngr.Transaction = oTran ;		
			try 
			{
				oAcctMngr.ConnCdsl = this.oCDSLCon ;								
				ArrayList AccountList = new ArrayList(); 			
				string id ; 
				DateTime lastTimeStamp;
				char[] delim = {','};
				char[] delimDollar = {'$'};
				if(Request.Form["chkCancel"]!= null )
				{
					string [] Accounts =  Request.Form["chkCancel"].Split(delim);
					int numberOfAcct = Accounts.Length ;
					for (int i=0 ; i<numberOfAcct ; i++)
					{
						string[] sIdAndTimeStamp = Accounts[i].Split(delimDollar); 
						id = sIdAndTimeStamp[0];
						lastTimeStamp = System.DateTime.Parse(sIdAndTimeStamp[1]);
						if(!oAcctMngr.CancelClient(id, lastTimeStamp))
						{
							AccountResponse oRes = new AccountResponse();
							oRes.clientId = id;
							oRes.retMessage = oAcctMngr.GetLastError(); 	
							retValueCancelOprtn.Add(oRes); 
						}		
						else
						{
							string sResultMsg="";
							sResultMsg = "Account Cancelled Successfully";
							this.RegisterClientScriptBlock("","<script>alert('"+sResultMsg+"');</script>");			
						}		
					}																		
				}
				oTran.Commit();				
			}
			catch (Exception ex)
			{
				this.lblMsg.Text = "Release operation exception ," + ex.Message ;
				oTran.Rollback();	

			}
			int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);
			PageBind(PageSize,currentPage,true);
			
		}

		private void cmdView_Click(object sender, System.EventArgs e)
		{	
			if (bSessionExpired) return;
			FilterSession  ClientAccountFilter =  new FilterSession();			
			//Commented on 19-04
			//ClientAccountFilter.ClientId = (this.txtClientId.Value.Trim().Length == 0?this.txtDpId.Value + "*":this.txtDpId.Value + "" + this.txtClientId.Value.Trim());
			ClientAccountFilter.ClientId = (this.txtClientId.Value.Trim().Length == 0?this.txtDpId.Value + "":this.txtDpId.Value + "" + this.txtClientId.Value.Trim());
			//end
			
			ClientAccountFilter.ClientName=this.txtClientName.Text  ;	
			ClientAccountFilter.AcctId = this.txtAcctId.Text ;
			ClientAccountFilter.BranchCode  = this.txtBranchCode.Value ;
			ClientAccountFilter.BranchName = this.txtBranchName.Value  ; 
			ClientAccountFilter.ShortName=  this.txtShortName.Text  ;
			ClientAccountFilter.StatusCode = this.lstStatus.SelectedItem.Value ;			
			ClientAccountFilter.LocId = this.txtLocation.Value.Trim(); 
			ClientAccountFilter.LocName = this.txtLocationName.Value.Trim();
			ClientAccountFilter.BeneficiaryStatus = this.lstBeneficiaryStatus.SelectedItem.Value;
			ClientAccountFilter.ToDate     =    this.txtToDate.Text  ;
			ClientAccountFilter.FromDate  =  this.txtFromDate.Text   ;
            ClientAccountFilter.EmailId = this.txtEmailId.Value;
            ClientAccountFilter.ModifiedBy = this.txtModifiedBy.Value;
            ClientAccountFilter.PhoneNo = this.txtPhoneNo.Value;
			ClientAccountFilter.PageNumber = System.Int32.Parse( this.hdnCurrentPage.Value ); 
			ClientAccountFilter.ind = this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_INDIVIDUAL).Selected;     
			ClientAccountFilter.corp =this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CORPORATE ).Selected;      ;
			ClientAccountFilter.cm  = this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER ).Selected;     ;			
			   
			  
			ClientAccountFilter.BankAcctNo = this.txtBankAcctNo.Value.Trim();
			ClientAccountFilter.TradingID = this.txtTradingID.Text.Trim();
			
			Page.Session.Add("CDSLAcctSearchFilter",ClientAccountFilter);			
 
			//include switch on		BENEFICIARY_TYPE_CODE 	
			///p this.htxtCommand.Value = "VIEW";		
			string AccountType = "";
			string Command = "VIEW"; 
			string AccountId = "";
			string TimeStamp ="";
			AccountType = this.htxtAcctType.Value ; 
			AccountId = this.htxtSelectedItem.Value ;								
			TimeStamp =  this.htxtLastModifiedOn.Value ; 
			sBDOPId = this.hdnBDOPId.Value;
			if(sBDOPId =="VIEW_EXST" || sBDOPId =="MODIFY_EXST")
				sBDOPId = "VIEW_EXST" ;
			if(sBDOPId =="VIEW_NEW" || sBDOPId =="MODIFY_NEW")
				sBDOPId = "VIEW_NEW" ;

			ClientAccountFilter.SearchPageCommand = sBDOPId;
			ClientAccountFilter.SearchPageCommand = this.hdnBDOPId.Value ; 

			switch(AccountType)
			{
				case AccountManager.ACCOUNT_TYPE_INDIVIDUAL:
					Server.Transfer("CLI_SimpleAcct_MPOA.aspx?ACCT_ID="+ AccountId+ "&OP_ID="+Command + "&CLIENT_MODE="+ sBDOPId) ;
					break;  
				case AccountManager.ACCOUNT_TYPE_CORPORATE :
					Server.Transfer("CLI_CorpAcct_MPOA.aspx?ACCT_ID="+ AccountId + "&OP_ID="+Command+ "&CLIENT_MODE="+ sBDOPId) ;
					break ;
				case AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER :
					Server.Transfer("CLI_CMAcct.aspx?ACCT_ID="+ AccountId+ "&OP_ID="+Command + "&CLIENT_MODE="+ sBDOPId) ;			
					break ; 
				default :
					this.lblMsg.Text = "[Unknown Account type ]" + "Account type = " + AccountType;
					int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value );
					this.PageBind(this.PageSize,currentPage,false);   
					break;
			}		
		}

		private void cmdForceRelease_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
		}

		private void cmdLast_Click(object sender, System.EventArgs e)
		{
			this.hdnToggleFilterFlag.Value = this.cmdToggleFilerView.InnerHtml.ToString();
			this.cmdPrev.Enabled = true  ; 
			int pageindex = System.Int32.Parse(this.hdnLastPage.Value); 							
				this.hdnCurrentPage.Value = pageindex.ToString();			
			PageBind(PageSize,pageindex,false);
		}

		private void cmdFirst_Click(object sender, System.EventArgs e)
		{
			this.hdnToggleFilterFlag.Value = this.cmdToggleFilerView.InnerHtml.ToString();
			this.cmdNext.Enabled  = true  ; 
			this.cmdLast.Enabled = true ; 
			int pageindex = 1; 			
			this.hdnCurrentPage.Value =	pageindex.ToString(); 			
			PageBind(PageSize,pageindex,false);			
			if (pageindex<= 1 )
			{
				this.cmdPrev.Enabled = false ; 
				this.cmdFirst.Enabled = false; 
			}
			
		}	

		private void DisableControl(string hdnBDOPId )
		{
			sBDOPId = hdnBDOPId;   
			if (sBDOPId == "RELEASE_ACCTS")						
			{				
				this.lblTitle.Text = "Release Client Account(s)";
				this.cmdNext.Visible = false ;  					
				this.cmdPrev.Visible = false ; 
				this.cmdLast.Visible = false ;
				this.cmdFirst.Visible = false ; 					
				this.StatusBind() ;			
				this.hdnCurrentPage.Value = "1" ;	

				ListItem oList = new ListItem ("Release candidate",AccountManager.STATE_CAPTURED_AT_BO  + "," + AccountManager.REJECTED_BY_DPM_IMPORT + "," + AccountManager.MODIFIED);
				oList.Selected = true ;
				this.lstStatus.Items.Add(oList);
				this.lstStatus.Visible = false ;
				//this.lstStatus.SelectedIndex  = 
				//	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
				this.lblStatus.Text = "Status" ;
				this.cmdAuthorise.Style.Add("display","none");  
				this.cmdView.Style.Add("display","none");  		
				this.cmdModify.Style.Add("display","none");  		
				this.cmdCancel.Style.Add("display","none"); 
				this.cmdSetRejectionReason.Style.Add("display","none");  				
				//this.PageBind(this.PageSize,1,false) ;
			}
           else if (sBDOPId == "UN_RELEASE")
            {
                this.lblTitle.Text = "UnRelease Client Account(s)";
                this.cmdNext.Visible = false;
                this.cmdPrev.Visible = false;
                this.cmdLast.Visible = false;
                this.cmdFirst.Visible = false;
                this.StatusBind();
                this.hdnCurrentPage.Value = "1";

                ListItem oList = new ListItem("Release candidate", AccountManager.STATE_RELEASED_AT_BO.ToString());
                oList.Selected = true;
                this.lstStatus.Items.Add(oList);
                this.lstStatus.Visible = false;
                //this.lstStatus.SelectedIndex  = 
                //	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
                this.lblStatus.Text = "";
                this.cmdAuthorise.Style.Add("display", "none");
                this.cmdView.Style.Add("display", "none");
                this.cmdModify.Style.Add("display", "none");
                this.cmdCancel.Style.Add("display", "none");
                this.cmdSetRejectionReason.Style.Add("display", "none");
                //this.PageBind(this.PageSize,1,false) ;
            }
			else if (sBDOPId == "RELEASE_PENDING_ACCTS")						
			{				
				this.lblTitle.Text = "Release Client Account(s)";
				this.cmdNext.Visible = false ;  					
				this.cmdPrev.Visible = false; 
				this.cmdLast.Visible = false ;
				this.cmdFirst.Visible = false ; 	
				this.lblStatus.Visible = false;
				this.StatusBind() ;			
				this.hdnCurrentPage.Value = "1" ;	

				ListItem oList = new ListItem ("Release candidate",AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION.ToString());
				oList.Selected = true ;
				this.lstStatus.Items.Add(oList);
				this.lstStatus.Visible = false ;
				//this.lstStatus.SelectedIndex  = 
				//	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
				this.lblStatus.Text = "Status" ;
				this.cmdAuthorise.Style.Add("display","none");  
				this.cmdView.Style.Add("display","none");  		
				this.cmdModify.Style.Add("display","none");  		
				this.cmdCancel.Style.Add("display","none"); 
				this.cmdReject.Style.Add("display","none"); 
				this.cmdSetRejectionReason.Style.Add("display","none");  				
					
			}
			else if (sBDOPId == "REJECT_ACCTS")
			{
				this.lblTitle.Text = "Reject Client Account(s)";
				this.cmdNext.Visible = false ;  
				this.cmdPrev.Visible = false ; 															
				this.cmdLast.Visible = false ;
				this.cmdFirst.Visible = false ;
				this.StatusBind() ;			
				this.hdnCurrentPage.Value =	"1" ;	
				ListItem oList = new ListItem ("Rejection candidate",AccountManager.STATE_REGISTERED_AT_BO + "," + AccountManager.STATE_CAPTURED_AT_BO+ "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION + "," +AccountManager.MODIFIED);
				oList.Selected = true ;
				this.lstStatus.Items.Add(oList);
				this.lstStatus.Visible = false ; 					
				this.lblStatus.Text = "" ;
				this.cmdAuthorise.Style.Add("display","none");  
				this.cmdCancel.Style.Add("display","none");  					
				this.cmdSetRejectionReason.Style.Add("display","none");  
				this.cmdModify.Style.Add("display","none");  					        this.cmdReject.Style["display"] = "none";
				this.cmdView.Style["display"] = "none";
				//this.PageBind(this.PageSize,1,false) ;				
			}
			else if (sBDOPId == "CANCEL_ACCTS")
			{
				this.lblTitle.Text = "Cancel Client Account(s)";			
				this.cmdNext.Visible = false ;  
				this.cmdPrev.Visible = false ; 															
				this.cmdLast.Visible = false ;
				this.cmdFirst.Visible = false ; 
				this.StatusBind() ;			
				this.hdnCurrentPage.Value =	"1" ;	
				ListItem oList = new ListItem ("Cancel candidate",AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.REJECTED_BY_DPM_IMPORT+ "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION + "," +AccountManager.MODIFIED);
				oList.Selected = true ;
				this.lstStatus.Items.Add(oList);
				this.lstStatus.Visible = false ; 
				//this.lstStatus.SelectedIndex  = 
				//this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
				this.lblStatus.Text = "" ;
				this.cmdAuthorise.Style.Add("display","none");  
				this.cmdModify.Style.Add("display","none");  
				this.cmdCancel.Style.Add("display","none");  		
				this.cmdView.Style.Add("display","none");  		
				this.cmdSetRejectionReason.Style.Add("display","none");
				//this.PageBind(this.PageSize,1,false) ;					
			}			
			else 
			{
				this.lblTitle.Text = "Client Account Search ";
				this.cmdReject.Style.Add("display","none");  		
				this.cmdSetRejectionReason.Style.Add("display","none");  		
				this.cmdAuthorise.Style.Add("display","none");  		
				this.cmdView.Style.Add("display","none");  
				if(sBDOPId == "VIEW_NEW")
					{
						this.lblTitle.Text = "Client Account Search (New Accounts)";
						lblBenefStatus.Visible = false;
						lstBeneficiaryStatus.Visible = false;
						this.cmdView.Style.Add("display","inline");  
					}
			   if(sBDOPId == "VIEW_EXST")
					{
						this.lblTitle.Text = "Client Account Search ";
		 			    lblStatus.Visible = false;
						lstStatus.Visible = false;
						this.cmdView.Style.Add("display","inline"); 
						this.cmdModify.Style.Add("display","none");						
						this.cmdViewreport.Style["display"] = "none";
					}		
					
			}
		
		}

		private void cmdViewreport_ServerClick(object sender, System.EventArgs e)
		{
			try
			{
				if (bSessionExpired) return;
				ShowReport();//pdf
				//PageBind(PageSize,1,false);	
				cmdSearchClientAcct_ServerClick(sender,e);
			}
			catch(Exception ex)
			{
				string sMsg="Report not Generated";
				sMsg = "<script> alert(\""+ ex.Message +"\") </script>" ;					
				Page.RegisterClientScriptBlock("Script" ,sMsg) ;
			}
		}		
		private void ShowReport()//pdf
		{			
			try
			{	
				System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB", true);
				string sUserId;
				string sPwd;
				CrystalDecisions.Shared.TableLogOnInfo mLogOnInfo = new CrystalDecisions.Shared.TableLogOnInfo();
				string Cur_Time = System.DateTime.Now.ToString("yyyyMMddHHmmssms") ;
				
				string RPT_DIR = Application["RPT_FILES_PATH"].ToString();
				//string TxtFilePath= RPT_DIR + "Transaction_"+ Cur_Time + this.oUserSession.SessionId.ToString().Trim() + ".txt";
				string sExportType;	
				CrystalReportManager oCRMngr = new CrystalReportManager();
				Report RptStatTrans; 
				
				string xml1 = "";
				xml1 = System.Web.HttpUtility.UrlDecode(RptXml.Value.ToString());
			
				XmlDocument xmlDoc = new XmlDocument();
				xml1=xml1.Replace("&","and");	
				xmlDoc.LoadXml(xml1);
				XmlNodeList xmlNodeList ;
				
				string sRptName="";

				xmlNodeList = xmlDoc.GetElementsByTagName("REPORT");  
				sRptName=xmlNodeList[0].Attributes["RPTNAME"].Value.ToString();  
				RptStatTrans = new Report(Server.MapPath("../CDSL/Resources/RPT/"+sRptName));	
				
				//Set Values
				sUserId= "eDPBOS_" + oUserSession.UserId.Trim().ToUpper();
				sPwd = Util.Encrypt(sUserId);
				
				sExportType=xmlNodeList[0].Attributes["EXPORTTYPE"].Value.ToString();  
				
				ParameterFieldDefinitions crParameterFieldDefinitions; 
				ParameterFieldDefinition crParameterFieldDefinition; 
				ParameterValues crParameterValues;
				ParameterDiscreteValue crParameterDiscreteValue;
				crParameterFieldDefinitions = RptStatTrans.DataDefinition.ParameterFields;
		
				xmlNodeList = xmlDoc.GetElementsByTagName("PARAM");  
				foreach(XmlNode xmlNode in xmlNodeList)
				{
					crParameterFieldDefinition = crParameterFieldDefinitions[xmlNode.Attributes["NAME"].Value.ToString()];
					crParameterValues = crParameterFieldDefinition.CurrentValues;
					crParameterDiscreteValue = new ParameterDiscreteValue();
					
					if(xmlNode.Attributes["TYPE"].Value.ToString()=="INT")
					{
						if(xmlNode.Attributes["VALUE"].Value.ToString().ToUpper()=="NULL")
						{
							crParameterDiscreteValue.Value = null;
						}
						else
						{
							crParameterDiscreteValue.Value = System.Int64.Parse(xmlNode.Attributes["VALUE"].Value.ToString());
						}
					}
					else if(xmlNode.Attributes["TYPE"].Value.ToString()=="DECIMAL")
					{
						if(xmlNode.Attributes["VALUE"].Value.ToString().ToUpper()=="NULL")
						{
							crParameterDiscreteValue.Value = null;
						}
						else
						{
							crParameterDiscreteValue.Value = System.Decimal.Parse(xmlNode.Attributes["VALUE"].Value.ToString());
						}
					}
                    
					else if(xmlNode.Attributes["TYPE"].Value.ToString()=="FLOAT")
					{
						if(xmlNode.Attributes["VALUE"].Value.ToString().ToUpper()=="NULL")
						{
							crParameterDiscreteValue.Value = null;
						}
						else
						{ 
							crParameterDiscreteValue.Value = System.Decimal.Parse(xmlNode.Attributes["VALUE"].Value.ToString());
						}
					}

					else if(xmlNode.Attributes["TYPE"].Value.ToString()=="BOOLEAN")
					{
						if(xmlNode.Attributes["VALUE"].Value.ToString().ToUpper()=="T")
						{
							crParameterDiscreteValue.Value = true;
						}
						else
						{
							crParameterDiscreteValue.Value = false;
						}
					}
					else if(xmlNode.Attributes["TYPE"].Value.ToString()=="DATETIME")
					{
						if(xmlNode.Attributes["VALUE"].Value.ToString().ToUpper()=="NULL")
						{
							crParameterDiscreteValue.Value = null;
						}
						else
						{
							crParameterDiscreteValue.Value =DateTime.Parse(xmlNode.Attributes["VALUE"].Value.ToString(),format);
						}
					}
					else if(xmlNode.Attributes["TYPE"].Value.ToString()=="DATETIMEVAR")
					{
						if(xmlNode.Attributes["VALUE"].Value.ToString().ToUpper()=="NULL")
						{
							crParameterDiscreteValue.Value = null;
						}
						else
						{
							crParameterDiscreteValue.Value = DateTime.Parse(xmlNode.Attributes["VALUE"].Value.ToString(),format).ToString("yyyy-MM-dd");
						}
					}
					else
					{
						if(xmlNode.Attributes["VALUE"].Value.ToString().ToUpper()=="NULL")
						{
							crParameterDiscreteValue.Value = null;
						}
						else
						{
							crParameterDiscreteValue.Value = xmlNode.Attributes["VALUE"].Value.ToString();
						}
					}
					
					crParameterValues.Add(crParameterDiscreteValue);
					crParameterFieldDefinition.ApplyCurrentValues(crParameterValues);
				}

				xmlNodeList = xmlDoc.GetElementsByTagName("FRMFLD");  
				foreach(XmlNode xmlNode in xmlNodeList)
				{
					RptStatTrans.DataDefinition.FormulaFields[xmlNode.Attributes["NAME"].Value.ToString()].Text = "'" + xmlNode.Attributes["VALUE"].Value.ToString() + "'";
				}
				
			
				string RPT_DIRn = Application["RPT_FILES_PATH"].ToString();
				string PdfFilePath= "";

				PdfFilePath = RPT_DIRn;
				oCRMngr = new CrystalReportManager(); 
				
				eDPBOS.ConnectionManager oCdslConnMngr = new eDPBOS.ConnectionManager(Application["CDSL_DB_SERVER"].ToString() 
					,Application["CDSL_DATABASE"].ToString() );
				
				oCRMngr.CDSLDataConnection = oCdslConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());
				if(!oCRMngr.GenerateCrystalReports(RptStatTrans,sExportType.ToString(),sUserId,sPwd,ref PdfFilePath) )
				{
					lblMsg.Text = oCRMngr.LastError; 
				}
				//string sMsg = "<script> alert(\""+this.lblMessage.Text+"\") </script>" ;					
				//Page.RegisterClientScriptBlock("Script" ,sMsg) ;
				xmlNodeList = xmlDoc.GetElementsByTagName("DISPLAYSETTING");  
				string DisplayType="";
				DisplayType=xmlNodeList[0].Attributes["TYPE"].Value.ToString();  ;
				
				if(DisplayType.ToUpper()=="DOWNLOAD")
				{
					string VIEW_DIR=Application["VIEW_RPT_FILES_PATH"].ToString();
					string ViewFilePath = PdfFilePath ;//VIEW_DIR+"Transaction_"+ Cur_Time + this.oUserSession.SessionId.ToString().Trim() + ".txt";
					ViewFilePath = ViewFilePath.Replace(RPT_DIRn,VIEW_DIR);
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"New window call for download","<script>var vNewWindow = window.open(''); vNewWindow.document.write('<a href=\""+ ViewFilePath +"\">Click to download report</a>');</script>"); 
					this.RegisterClientScriptBlock("","<script>var vNewWindow = window.open(''); vNewWindow.document.write('<a href=\""+ ViewFilePath +"\">Click to download report</a>');</script>"); 						
				}
				else
				{
					string VIEW_DIR=Application["VIEW_RPT_FILES_PATH"].ToString();
					string ViewFilePath = PdfFilePath ;//VIEW_DIR+"Transaction_"+ Cur_Time + this.oUserSession.SessionId.ToString().Trim() + ".txt";
					ViewFilePath = ViewFilePath.Replace(RPT_DIRn,VIEW_DIR);
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Virtual path for PDF view option",ViewFilePath); 
					this.RegisterClientScriptBlock("","<script>window.open('" + ViewFilePath + "');</script>"); 						
				}
								
			}
			catch(Exception ex)
			{
				string sMsg="Report not Generated";
				sMsg = "<script> alert(\""+ ex.Message +"\") </script>" ;					
				Page.RegisterClientScriptBlock("Script" ,sMsg) ;
			}
		
		}

		private void btnUnRelease_Click(object sender, System.EventArgs e)
		{
			try 
			{	
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"btnUnRelease_Click()","Start"); 
				AccountManager objAccMgr=new AccountManager();
				objAccMgr.dataConnection=this.oCDSLCon ;								
				string RetMsg=String.Empty;
							
				ArrayList AccountList = new ArrayList(); 			
				string id ; 
				DateTime lastTimeStamp;
				char[] delim = {','}; 
				char[] delimDollar = {'$'};
                string sFinalResultMsg="";
                if (Request.Form["chkStatus"] != null)
                {
                    string[] Accounts = Request.Form["chkStatus"].Split(delim);
                    int numberOfAcct = Accounts.Length;
                    for (int i = 0; i < numberOfAcct; i++)
                    {
                        string[] sIdAndTimeStamp = Accounts[i].Split(delimDollar);

                        id = sIdAndTimeStamp[0];
                        lastTimeStamp = System.DateTime.Parse(sIdAndTimeStamp[1]);
                        //AccountList.Add(id);
                        //if(!oAcctMngr.AuthoriseClientAcct(id, lastTimeStamp, forceRelase,oUserSession.UserId))
                        int iActiveClientCnt;
                        iActiveClientCnt = int.Parse(Application["DPACTIVECLIENTCOUNT"].ToString());

                        if (!objAccMgr.UnReleaseAccount(id, ref RetMsg))
                        {
                            AccountResponse oRes = new AccountResponse();
                            oRes.clientId = id;
                            oRes.retMessage = objAccMgr.GetLastError();
                            if (oRes.retMessage != "")
                            {
                                this.RegisterClientScriptBlock("", "<script>alert('" + oRes.retMessage + "');</script>");
                            }
                            retValueReleaseOprtn.Add(oRes); 
                        }
                        else
                        {
                            string sResultMsg;
                            if (this.hdnSelectedRecordCount.Value.Trim() == "1")
                            {
                                sResultMsg = "Account " + id + " UnReleased Successfully";
                                sFinalResultMsg += "<TR><TD>" + sResultMsg.ToString() + "</TD></TR>";
                            }
                            else
                            {
                                sResultMsg = "Account "+ id + " UnReleased Successfully";
                                sFinalResultMsg += "<TR><TD>" + sResultMsg.ToString() + "</TD></TR>";

                                //this.RegisterClientScriptBlock("","<script>alert('"+sResultMsg+"');</script>");			
                            }
                            
                        }
                        	                       
                    }
                }
                if (sFinalResultMsg != "")
                    this.RegisterClientScriptBlock("", "<script>DisplayOperationResult(\"" + sFinalResultMsg + "\");</script>");	
			 PageBind(PageSize,1,true);
			}
			catch(Exception ex)
			{
				string sMsg="";
				sMsg = "<script> alert(\""+ ex.Message +"\") </script>" ;					
				Page.RegisterClientScriptBlock("Script" ,sMsg) ;
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"btnUnRelease_Click()Exception  ",ex.Message); 
			}
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"btnUnRelease_Click()","End"); 
		}
	}
}
