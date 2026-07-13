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

namespace eDPBOS.NSDL
{ 
	
	/// <summary>
	/// Summary description for ClientAccounts.
	/// </summary>
	/// 
	public class ClientAccounts : System.Web.UI.Page
	{
		protected System.Data.SqlClient.SqlConnection oSYSCon ;
		protected System.Data.SqlClient.SqlConnection oNSDLCon;
		private eDPBOS.ConnectionManager oConnMngr = null ; 
		private eDPBOS.ConnectionManager oNSDLMngr = null ; 
		private eDPBOS.UserSession oUserSession = null ;
		protected System.Data.DataView oDVClientAccounts = null;  
		protected System.Data.DataView oDVTransactionStatus = null ; 
		protected System.Data.DataView oDVBeneficiaryStatus = null ; 

		protected string strUserId ;
		int CurrentPage;

		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtSelectedItem;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtCommand;
		protected System.Web.UI.WebControls.Button cmdModify;
		protected System.Web.UI.WebControls.Button cmdPrev;
		protected System.Web.UI.WebControls.Button cmdNext;
		protected System.Web.UI.WebControls.Xml XmlClientAccountLookup;
		protected System.Web.UI.WebControls.Button cmdAuthorise;
		protected DataSet dsClientAccountList = null ;		
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrentPage;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtAcctType;
		protected int PageSize = 20 ;
		protected System.Web.UI.WebControls.Button cmdForceRelease;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtLastModifiedOn;
		protected string statusCode = "0" ;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNumberOfRecords;
		protected System.Web.UI.WebControls.Label lblPageDetails;
		protected System.Web.UI.WebControls.Label lblMsg;
		protected System.Web.UI.WebControls.TextBox txtClientName;
		protected System.Web.UI.WebControls.TextBox txtClientId;
		protected System.Web.UI.WebControls.TextBox txtShortName;
		protected System.Web.UI.WebControls.DropDownList lstStatus;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBranchName;
		protected System.Web.UI.WebControls.CheckBoxList chkLstAcctType;
		protected System.Web.UI.WebControls.Button cmdCancel;
		private ArrayList  retValueReleaseOprtn = new ArrayList();
		protected System.Web.UI.WebControls.Label lblStatus;
		private ArrayList  retValueCancelOprtn = new ArrayList();
		protected System.Web.UI.WebControls.Button cmdView;
		protected System.Web.UI.WebControls.TextBox txtAcctId;
		private string sBDOPId;
		protected System.Web.UI.WebControls.Button cmdReject;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejectionCode;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSetRejectionReason;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBDOPId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtFromDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtToDate;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPanelDisplay;
		private bool bSessionExpired = false ;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBranchCode;
		protected System.Web.UI.WebControls.Button cmdFirst;
		protected System.Web.UI.WebControls.Label TotalPg;
		protected System.Web.UI.WebControls.Label currentpg;
		protected System.Web.UI.WebControls.Button cmdLast;
		protected System.Web.UI.HtmlControls.HtmlInputText txtLocation;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchLocations;
		protected System.Web.UI.HtmlControls.HtmlInputText txtLocationName;
		protected System.Web.UI.WebControls.DropDownList lstBeneficiaryStatus;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchClientAcct;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBoStatus;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBankAcctNo;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdbBillRateCode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcctType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrentUserId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnEntryBy;
		protected System.Web.UI.WebControls.Label lblTotRecs;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnLastPage;
		protected System.Web.UI.WebControls.Label lblBenfStatus;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPAN;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdViewreport;
		protected System.Web.UI.HtmlControls.HtmlInputHidden RptXml;
		protected System.Web.UI.HtmlControls.HtmlInputHidden ExportType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientName;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPANNameChkMsg;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnIPVChkMsg;
		protected System.Web.UI.WebControls.Label lblTitle;
		protected System.Web.UI.HtmlControls.HtmlSelect lstAccntType;
		protected System.Web.UI.HtmlControls.HtmlSelect lstAcctSubType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden HdnAcctSubType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden HdnAcctTypeValue;
		protected System.Web.UI.HtmlControls.HtmlInputHidden HdnAcctSubTypeValue;
		protected System.Web.UI.HtmlControls.HtmlSelect lstDocumentStatus;
		protected System.Web.UI.WebControls.TextBox txtTradingID;
		protected System.Web.UI.HtmlControls.HtmlSelect lstBSDA;
		protected System.Web.UI.HtmlControls.HtmlSelect lstRGESS;
		protected System.Web.UI.WebControls.Button btnUnRelease;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnUnReleaseAccID;	
		protected System.Web.UI.HtmlControls.HtmlTable pnlClientAccountSearch;
        protected System.Web.UI.HtmlControls.HtmlInputText txtMobileNo;
        protected System.Web.UI.HtmlControls.HtmlInputText txtEmailId;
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
			foreach(ListItem li in lstBeneficiaryStatus.Items)
			{
				if(li.Selected == true)
					cnt++;
			}
			if(cnt > 1)
				lstBeneficiaryStatus.Items[0].Selected=false;
			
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
					oNSDLMngr.ReleaseDBConnection(); 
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
			oAM.dataConnection = this.oNSDLCon ;				
			string script = "";		
			script += "<xml id='XMLAccntTypesDetails'>" ;		
			script += oAM.GetBeneficiaryAccountTypesDetailsXML();
			script += "</xml>" ;		
			this.RegisterClientScriptBlock("xml", script);			
		}
		private void Page_Load(object sender, System.EventArgs e)
		{				
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); }
				
		 	oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
				,Application["SYS_DATABASE"].ToString() );		
			oNSDLMngr = new eDPBOS.ConnectionManager (Application["NSDL_DB_SERVER"].ToString() 
				,Application["NSDL_DATABASE"].ToString() );							
			oUserSession = (UserSession)Session["USER_SESSION"];		
			if(oUserSession == null) 
			{
				this.lblMsg.Text = "Session expired.<br>";
				this.lblMsg.Text += "<a href=\"../core/login.aspx?ERR=SESSION TIMEOUT&UID=\">Login again</a>";				
				//oNsdlConn = oConnMngr.GetDefaultDBConnection(); 
				bSessionExpired = true;
				return;
			}		
			else
			{
				oConnMngr.ClearError(); 			
				oSYSCon = oConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());
				oNSDLCon = oNSDLMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());						
				eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
				oUser.DataConnection = this.oSYSCon;
				oUser.Initilize();
				if(!oUser.UpdateUserSession(ref oUserSession))
					Session["USER_SESSION"] = oUserSession;
				strUserId = this.oUserSession.UserId.ToString();   		
			}
			if(oSYSCon == null )
			{
				//lblMessage.Text = oConnMngr.GetLastError();				
				oConnMngr.ReleaseDBConnection(); 
				return ;
			}
			outXmlForBeneficiaryAcctTypes();
			// check for embeded op_id in query string 
			/*if(hdnAcType.Value != "")
				this.lstAccntType.Value = hdnAcType.Value;

			if(HdnAcctSubType.Value != "")
				this.lstAcctSubType.Value = HdnAcctSubType.Value;*/
 
			if(Request.QueryString["DBOP_ID"]!=null)
			{
				//sBDOPId = Request.QueryString["DBOP_ID"];
				this.hdnBDOPId.Value= Request.QueryString["DBOP_ID"];
			}
			else
			{
				//sBDOPId = "";
				//this.hdnBDOPId.Value = "";
			}
			
			cmdModify.Attributes.Add("OnClick","return ValidateName();");
						
			this.hdnCurrentUserId.Value = oUserSession.UserId.ToString();

			string OpID="";
			if(Request.QueryString["DBOP_ID"]!=null)
			{
				OpID= Request.QueryString["DBOP_ID"];
			}
			
			if(OpID=="VIEW_NEW")
				this.lblTitle.Text = "Client Account Search (New Accounts)" ;

			if(OpID=="VIEW_EXST")
				this.lblTitle.Text = "Client Account Search" ;

			if(OpID=="37_NEW")
				this.lblTitle.Text = "Client Account Search (New Accounts)" ;

			if(OpID=="37_EXST")
				this.lblTitle.Text = "Client Account Search" ;

			

			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"["+ sBDOPId+"]"); 
			if(!Page.IsPostBack)
			{	

                //Added By Chandni

                string sOpId = Request.QueryString["OP_ID"];
                string sAcctId = Request.QueryString["ACCT_ID"];
                string sBoStatus = Request.QueryString["STATUS"];
                string client = Request.QueryString["CLIENT_MODE"];

                Trace.Warn("sBoStatus : " + sBoStatus);
                this.hdnBoStatus.Value = sBoStatus;  

                //End
				//outXmlForBeneficiaryAcctTypes();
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
				this.StatusBind() ;											
				this.hdnCurrentPage.Value = "1";	
				this.currentpg.Text = "1";
				
				//this.cmdViewreport.Visible = false;
				//cmdViewreport.Disabled=true;
				this.cmdViewreport.Style["display"] = "none";
				/// code changed by ravi as by default it was showing records on load
				/// 

				sBDOPId = this.hdnBDOPId.Value.Trim();   

				DisableControl(sBDOPId);				

				FilterSession x ;
				x = (FilterSession) Session["Filter"];
				if(x != null && this.hdnBDOPId.Value.Trim()=="")
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"x is not null"); 
					if(x.PageNumber >= 1 ) 
					{
						this.cmdModify.Visible = true;
						this.cmdView.Visible = true;
						this.cmdNext.Visible = true ;  
						this.cmdPrev.Visible = true ; 										
						this.cmdFirst.Visible = true;
						this.cmdLast.Visible= true;
					}					
					this.txtClientId.Text  = x.ClientId.ToString();
					this.txtClientName.Text = x.ClientName.ToString();
					this.txtFromDate.Value = x.FromDate.ToString();   
					this.txtBranchName.Value  = x.BranchName.ToString();  
					this.txtBranchCode.Value = x.BranchCode.ToString();
                    this.txtMobileNo.Value = x.MobileNo.ToString();
                    this.txtEmailId.Value = x.EmailId.ToString();
                    this.txtModifiedBy.Value = x.ModifiedBy.ToString();
                    this.txtShortName.Text  = x.ShortName.ToString();  		
					this.txtAcctId.Text = x.AcctId;
					this.txtLocation.Value = x.LocID.ToString(); 
					this.txtLocationName.Value = x.LocName.ToString();
					//this.sBDOPId = x.sBDOPId.ToString();
					this.hdnBDOPId.Value = x.sBDOPId.ToString();
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_INDIVIDUAL).Selected = x.ind ;     
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CORPORATE ).Selected = x.corp ;     
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER).Selected= x.cm;     
					this.txtToDate.Value = x.ToDate.ToString();								
					this.hdnCurrentPage.Value =	x.PageNumber.ToString();	
					this.htxtCommand.Value   = x.command.ToString()  ; 
					this.currentpg.Text = x.PageNumber.ToString();	 
					this.txtBankAcctNo.Value = x.BankAccNo.ToString();
					this.txtTradingID.Text = x.TradingId.ToString();
                    DisableControl(this.hdnBDOPId.Value.Trim());
					this.lstBeneficiaryStatus.SelectedIndex  = 
						this.lstBeneficiaryStatus.Items.IndexOf(this.lstBeneficiaryStatus.Items.FindByValue(x.BenficiaryStatusCode)); 

					//this.lstAccntType.SelectedIndex  = 
						//this.lstAccntType.Items.IndexOf(this.lstAccntType.Items.FindByValue(x.AcctType.ToString())); 
					//this.lstAcctSubType.SelectedIndex  = 
						//this.lstAcctSubType.Items.IndexOf(this.lstAcctSubType.Items.FindByValue(x.AcctSubType.ToString()));
					this.HdnAcctTypeValue.Value=x.AcctType.ToString();
					this.hdnAcType.Value=x.AcctType.ToString();
					this.HdnAcctSubTypeValue.Value=x.AcctSubType.ToString();
					this.HdnAcctSubType.Value=x.AcctSubType.ToString();

					//this.lstAccntType.Value  =x.AcctType.ToString();
						//this.lstAccntType.Items.IndexOf(this.lstAccntType.Items.FindByValue(x.AcctType)); 

					//this.lstAcctSubType.Value  =  x.AcctSubType.ToString();
						//this.lstAcctSubType.Items.IndexOf(this.lstAcctSubType.Items.FindByValue(x.AcctSubType));

					/* IMPORTANT */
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
					Session["Filter"] = null ;	
				}
				else
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"x is null"); 
				}
				
								/// Initialise form button properties 
			/*  Commented by ravi 
				//REmoving gkjdfgjkg//				
				UserManager oUserManager = new UserManager();
				oUserManager.dataConnection = this.oSYSCon ;
				oUserManager.Initialize(); 	
				bool bShowEditButn ;		
				bool bShowAddButn ;
				bool bShowAuthButn;	
				bool bShowCancelButn;	
				bool bShowViewButn ;
				bool bShowRejectBtn ; 
				bShowViewButn = oUserManager.CheckUserAccessForOperation(strUserId, OperationManager.NSDL.VIEW_CLIENT_ACCOUNT );	
				bShowAddButn = oUserManager.CheckUserAccessForOperation(strUserId, OperationManager.NSDL.ADD_CLIENT_ACCOUNT );												
				bShowAuthButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.NSDL.AUTHORISE_CLIENT_ACCOUNT) ;								
				bShowEditButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.NSDL.EDIT_CLIENT_ACCOUNT);
				bShowCancelButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.NSDL.CANCEL_CLIENT_ACCOUNT);
				bShowRejectBtn  =oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.NSDL.REJECT_CLIENT_ACCOUNT);

			
				this.cmdModify.Visible= bShowEditButn;
				this.cmdAuthorise.Visible= bShowAuthButn;
				if(bShowCancelButn)
					this.cmdCancel.Style["display"] = "inline";
				else 
					this.cmdCancel.Style["display"] = "none";
				this.cmdView.Visible=  bShowViewButn ;
				this.cmdReject.Visible= bShowRejectBtn;		
			 end commented by ravi */


                //Added By Chandani

                //for navigate to kyc account opening
                if (sBoStatus == null || sBoStatus == "" || sBoStatus == "0")
                    sBoStatus = hdnBoStatus.Value;
                if (sOpId == null || sOpId == "")
                    sOpId = "VIEW_NEW";
                if (client == null || client == "")
                    client = "NEW";
               
                Session.Add("OP_ID", sOpId);
                Session.Add("STATUS", sBoStatus);
                Session.Add("CLIENT_MODE", client);
                Session.Add("PAGE", "ClientAccounts.aspx");

                //End
				
			}

			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"1["+ sBDOPId +"]");

//			string ModifyOP_ID="";
//			if(Request.QueryString["op_id"]!=null)
//			{
//				ModifyOP_ID=Request.QueryString["op_id"];
//			}
			
			sBDOPId = this.hdnBDOPId.Value;
			
			lblStatus.Visible=true;
			lblBenfStatus.Visible=true;

			if(sBDOPId == "37_EXST")
			{
				lstStatus.Visible=false;
				//lstStatus.SelectedValue=AccountManager.CAPTURED_AT_DPM.ToString();
				lstStatus.SelectedValue="0";
				lblStatus.Visible=false;
			}

			if(sBDOPId == "37_NEW")
			{
				lstBeneficiaryStatus.Visible=false;
				lblBenfStatus.Visible=false;
				string tmpStatus=lstStatus.SelectedValue;
				if(lstStatus.Items.FindByValue(AccountManager.CAPTURED_AT_DPM.ToString())!=null)
				{
					lstStatus.SelectedValue=AccountManager.CAPTURED_AT_DPM.ToString();
					lstStatus.Items.Remove(lstStatus.SelectedItem);
				}
				lstStatus.SelectedValue=tmpStatus;
			}


			if(sBDOPId == "VIEW_EXST")
			{
				lstStatus.Visible=false;
				//lstStatus.SelectedValue=AccountManager.CAPTURED_AT_DPM.ToString();
				lstStatus.SelectedValue="0";
				lblStatus.Visible=false;
			}

			if(sBDOPId == "VIEW_NEW")
			{
				lstBeneficiaryStatus.Visible=false;
				lblBenfStatus.Visible=false;
				string tmpStatus=lstStatus.SelectedValue;
				if(lstStatus.Items.FindByValue(AccountManager.CAPTURED_AT_DPM.ToString())!=null)
				{
					lstStatus.SelectedValue=AccountManager.CAPTURED_AT_DPM.ToString();
					lstStatus.Items.Remove(lstStatus.SelectedItem);
				}
				lstStatus.SelectedValue=tmpStatus;

			}

			if(sBDOPId == "RELEASE_ACCTS")
			{
                lstBeneficiaryStatus.Visible = false;
				lblBenfStatus.Visible=false;
				this.cmdAuthorise.Enabled = true;
				this.cmdReject.Visible = false; 
				this.cmdCancel.Style["display"] ="none"; 
				this.cmdAuthorise.Attributes.Add("onClick","return cmdAuthorise_onClientClick()") ;	
			}
			else if(sBDOPId == "CANCEL_ACCT")
			{				
				lstBeneficiaryStatus.Visible=false;
				lblBenfStatus.Visible=false;
				this.cmdAuthorise.Visible = false;
				this.cmdReject.Visible = false;
				this.cmdCancel.Attributes.Add ("onClick" ,"return cmdCancel_onClientClick()");
			}
			else if(sBDOPId == "REJECT_ACCTS")
			{				
				lstBeneficiaryStatus.Visible=false;
				lblBenfStatus.Visible=false;
				this.cmdAuthorise.Visible = false;
				this.cmdCancel.Style["display"] ="none";
				this.cmdReject.Attributes.Add ("onClick" ,"return cmdReject_onClientClick()");												
			}
			else if(sBDOPId == "RELEASE_PENDING_ACCTS")
			{				
				lstBeneficiaryStatus.Visible=false;
				lblBenfStatus.Visible=false;
				this.cmdModify.Visible = false;
				this.cmdCancel.Style["display"] ="none";
				this.cmdReject.Attributes.Add ("onClick" ,"return cmdReject_onClientClick()");												
			}
                //added on 21/03/2017
            else if (sBDOPId == "UN_RELEASE")
            {
                lstBeneficiaryStatus.Visible = false;
                lblBenfStatus.Visible = false;
                this.cmdModify.Visible = true;
                lstStatus.SelectedValue = "1002";
                this.cmdCancel.Style["display"] = "none";
                this.btnUnRelease.Attributes.Add("onClick", "return btnUnRelease_onClientClick()");
            }
                //end
			else
			{             
				this.cmdCancel.Style["display"] ="none";
			}

			if(sBDOPId.ToUpper() == "VIEW_EXST")
			{
				this.cmdViewreport.Visible = false;
				this.cmdModify.Visible = false;
			}
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Load of" + this.Page.ToString()); } catch {Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End Page_Load of" + this.Page.ToString());  }

      
            //End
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
			Session["Filter"] = null ;		
			this.cmdModify.Visible = true;
			this.cmdView.Visible = true;
			this.cmdNext.Visible = true ;
			this.cmdPrev.Visible = true ; 
			this.cmdFirst.Visible = true;
			this.cmdLast.Visible = true; 		
			if(sBDOPId.ToUpper() == "VIEW_EXST")
			{
				this.cmdViewreport.Visible = false;
				this.cmdModify.Visible = false;
			}
		}		
		private void StatusBind()
		{
			eDPBOS.NSDL.NSDLBOMaster oBoMaster = new NSDLBOMaster(); 
			oBoMaster.NSDLDataConnection = this.oNSDLCon ;
			//oBoMaster.DataConnection  = this.oSYSCon  ;

			oDVTransactionStatus = oBoMaster.GetDVBOSTransactionStatus(); 
			this.lstStatus.DataSource =	oDVTransactionStatus ;								
			this.lstStatus.DataBind (); 	
			
			this.oDVBeneficiaryStatus = oBoMaster.GetDVBOSBeneficiaryStatus();
			this.lstBeneficiaryStatus.DataSource =  oDVBeneficiaryStatus;
			this.lstBeneficiaryStatus.DataBind(); 
			

			// to insert "ALL" at first position
			ListItem itm1 = this.lstStatus.Items[0];
			ListItem itm = new ListItem("ALL","0") ;	
			this.lstStatus.Items.Insert(0, itm);			
			ListItem itmben = new ListItem("All","0");
			this.lstBeneficiaryStatus.Items.Insert(0,itmben); 
			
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
				eDPBOS.NSDL.AccountManager oAcctmngr =  new eDPBOS.NSDL.AccountManager();			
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
				string TradingId="";

				string PanNo = this.txtPAN.Value.ToString().Trim();					 	
				statusCode	=
				this.lstStatus.Items[this.lstStatus.SelectedIndex].Value.ToString().Trim();

                string benefi_code = this.lstBeneficiaryStatus.Items[this.lstBeneficiaryStatus.SelectedIndex].Value.ToString();
               // if (sBDOPId != "VIEW_EXST")
                //{
                //  benefi_code = "0";
                //}

                
				
				if(hdnAcType.Value != "")
				{
					AcctType	= int.Parse(hdnAcType.Value);
					this.HdnAcctTypeValue.Value = hdnAcType.Value;
				}
				if(HdnAcctSubType.Value != "")
				{
					AcctSubType = int.Parse(HdnAcctSubType.Value);
					this.HdnAcctSubTypeValue.Value = HdnAcctSubType.Value;
				}

//				try
//				{
//					AcctType =int.Parse( this.lstAccntType.Items[this.lstAccntType.SelectedIndex].Value.ToString().Trim()); 
//					
//				}
//				catch{}
//				
//				try
//				{
//					AcctSubType = int.Parse(hdnAcType.Value) ;//this.lstAcctSubType.Items[this.lstAcctSubType.SelectedIndex].Value.ToString().Trim()); 
//					
//				}
//				catch{}
			
				//AcctType=System.Int32.Parse( Request.Form["lstAccntType"].ToString());				
				//AcctSubType =System.Int32.Parse( Request.Form["lstAcctSubType"].ToString()) ;

				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Beneficiary Code",benefi_code);  
	
				//Added by kajal 29/11/2016
                string MobileNo = "";
                MobileNo = this.txtMobileNo.Value.Trim();
                string EmailId = "";
                EmailId = this.txtEmailId.Value.Trim();
                string ModifiedBy = "";
                ModifiedBy = this.txtModifiedBy.Value.Trim();
                string BankAcctNo ="";
				BankAcctNo = this.txtBankAcctNo.Value.Trim();
				//End
				TradingId=this.txtTradingID.Text.Trim();
				string LocId = this.txtLocation.Value.Trim(); 
				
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
				oAcctmngr.dataConnectionNSDL  = this.oNSDLCon ;	
				int totalRecs=0;		


				bool  searchforIND  =
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_INDIVIDUAL).Selected;     
				bool searchforCORP = 
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CORPORATE ).Selected;     
				bool searchforCM  = 
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER).Selected;     															

				string OP_ID=hdnBDOPId.Value.Trim();

				if(Request.QueryString["op_id"]!=null)
				{
					OP_ID=Request.QueryString["op_id"];
				}

				/*if(OP_ID == "RELEASE_ACCTS" || OP_ID == "CANCEL_ACCT" ||OP_ID == "REJECT_ACCTS" || OP_ID == "RELEASE_PENDING_ACCTS" )
					OP_ID=OP_ID;
				else
					OP_ID="";*/

				
				dsClientAccountList	= 	oAcctmngr.DSGetClientAccountList(
					this.txtClientName.Text,
					this.txtShortName.Text,
					this.txtBranchCode.Value.Trim(), 
					LocId,  
					this.txtAcctId.Text , 
					this.txtClientId.Text,
					statusCode,
					benefi_code, 
					fromDate, 
					toDate,
					searchforIND,
					searchforCORP,
					searchforCM,							
					BankAcctNo,
					AcctType,
					AcctSubType,
					currentPage,
					pageSize,
					this.oUserSession.UserId.ToString(),
					OP_ID, 
					ref totalRecs,
					1,
					PanNo,
					this.lstDocumentStatus.Value,TradingId,
					this.lstBSDA.Value,
					this.lstRGESS.Value,
                    MobileNo,
                    EmailId,
                    ModifiedBy);									
				//this.lblPageDetails.Text =  "</b>"+" Total records :<b>" + totalRecs +"</b>" ;
 
					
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
				//int TotalPages = totalRecs / PageSize + 1;
				TotalPg.Text = TotalPages.ToString();
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Total Pages " + TotalPg.Text);

				if ( dsClientAccountList == null )				
				{
						this.lblMsg.Text  = "["+oAcctmngr.GetLastError()+"]"; 
						//cmdViewreport.Visible=false;
						cmdViewreport.Style["display"] = "none";
						return ;				
				}
				
				cmdModify.Enabled=false;
				

				if(dsClientAccountList.Tables[0].Rows.Count != 0 )
				{		
					// Changes to handle single quoate
					Util.HandleXSLData(ref dsClientAccountList);
					dsClientAccountList.AcceptChanges();

					this.lblMsg.Text = "";
					if(sBDOPId == "CANCEL_ACCT") 
					{
						this.XmlClientAccountLookup.TransformSource 
							="css/ClientAccountHelpListCancel.xslt";						
					}
					else if (sBDOPId == "REJECT_ACCTS" )
					{
						this.XmlClientAccountLookup.TransformSource 
							="css/ClientAccountReject.xslt";											
					}
					else if(sBDOPId == "RELEASE_ACCTS")	
					{
						this.XmlClientAccountLookup.TransformSource 
							="css/ClientAccountHelpList.xslt";											
					}	
					else if(sBDOPId == "RELEASE_PENDING_ACCTS")	
					{
						this.XmlClientAccountLookup.TransformSource 
							="css/ClientAccountHelpList.xslt";											
					}
					else if(sBDOPId == "UN_RELEASE")	
					{
						this.XmlClientAccountLookup.TransformSource 
							="css/ClientAccountHelpList.xslt";											
					}
					else
					{
						this.XmlClientAccountLookup.TransformSource
							="css/ClientAccountHelpListView.xslt";											
					}
					if (retValueReleaseOprtn.Count!=0 || this.retValueCancelOprtn.Count  !=0)
					{	// error array have some error messages hence use response xsl					
						ArrayList retValue = new ArrayList();
						//if (this.lstStatus.SelectedItem.Value.ToString()== AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.STATE_RELEASED_AT_BO )
						if(sBDOPId == "CANCEL_ACCT")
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
						/*else if(sBDOPId == "RELEASE_ACCTS")	
						{
							this.XmlClientAccountLookup.TransformSource 
								="css/ClientAccountHelpList.xslt";											
						}	*/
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
						foreach( NSDL.AccountResponse retVal in retValue)
						{				
							foreach (DataRow oRow in oTable.Rows)
							{								
								if  ( oRow["ACCT_ID"].ToString().Trim() == retVal.clientId)
								{
									oRow["RESPONSE"] = retVal.retMessage  ; 									
								}
							}
							
						}		
						dsClientAccountList.Tables.Remove("CLIENT_ACCTS")  ;
						dsClientAccountList.Tables.Add(oTable);
					}
					XmlDataDocument docClientAccntList = new XmlDataDocument(dsClientAccountList); 				
					this.XmlClientAccountLookup.Document = docClientAccntList;				
		
					/************************CODE ADDED BY RAVI****************************/

					if (sBDOPId == "RELEASE_ACCTS")						
					{				
						this.cmdModify.Visible = true;
						this.cmdView.Visible = true;
						this.cmdNext.Visible = true ;  
						this.cmdPrev.Visible = true ;
						this.cmdFirst.Visible = true;
						this.cmdLast.Visible = true; 
						//this.StatusBind() ;			
						this.lblTitle.Text = "Release Account(s)" ;
						this.hdnCurrentPage.Value = "1" ;	
						//this.currentpg.Text  = "1";
						///this.lstStatus.SelectedIndex  = 
						///	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
						/*new added modified for release*/
						ListItem oList = new ListItem ("Release candidate",AccountManager.STATE_CAPTURED_AT_BO  + "," + AccountManager.MODIFIED+ "," + AccountManager.REJECTED_BY_DPM_IMPORT);
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);					
						/**/
						this.lblStatus.Text  = "" ;
						this.lstStatus.Visible  = false;

						this.cmdModify.Style["display"]="inline";
						this.cmdView.Style["display"]="inline";
						this.cmdReject.Style["display"]="none";		
						this.cmdSetRejectionReason.Style["display"]  = "none";
						this.cmdAuthorise.Style["display"] = "inline" ;  
						this.cmdCancel.Style["display"] = "none" ;  			
					}
					else if (sBDOPId == "RELEASE_PENDING_ACCTS")						
					{				
						this.cmdModify.Visible = false;
						this.cmdView.Visible = true;
						this.cmdNext.Visible = true ;  
						this.cmdPrev.Visible = true ;
						this.cmdFirst.Visible = true;
						this.cmdLast.Visible = true; 
						//this.StatusBind() ;			
						this.lblTitle.Text = "Release Account(s)" ;
						this.hdnCurrentPage.Value = "1" ;	
						this.currentpg.Text  = "1";
						///this.lstStatus.SelectedIndex  = 
						///	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
						/*new added modified for release*/
						ListItem oList = new ListItem ("Release candidate",AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION.ToString());
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);					
						/**/
						this.lblStatus.Text  = "" ;
						this.lstStatus.Visible  = false;

						this.cmdModify.Style["display"]="inline";
						this.cmdView.Style["display"]="inline";
						this.cmdReject.Style["display"]="none";		
						this.cmdSetRejectionReason.Style["display"]  = "none";
						this.cmdAuthorise.Style["display"] = "inline" ;  
						this.cmdCancel.Style["display"] = "none" ;  					
				
					}
					else if (sBDOPId == "REJECT_ACCTS")
					{
						this.cmdModify.Visible = true;
						this.cmdView.Visible = true;
						this.cmdNext.Visible = true ;  
						this.cmdPrev.Visible = true ; 															
						this.cmdFirst.Visible = true;
						this.cmdLast.Visible = true;
						//this.StatusBind() ;			
						this.lblTitle.Text = "Reject Account(s)" ;
						this.hdnCurrentPage.Value =	"1" ;	
						this.currentpg.Text  = "1";
						ListItem oList = new ListItem ("Rejection candidate",AccountManager.STATE_REGISTERED_AT_BO + "," + AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +","+AccountManager.MODIFIED);
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);
						this.lstStatus.Visible = false ; 					
						this.lblStatus.Text = "" ;

						this.cmdAuthorise.Style.Add("display","none");  
						this.cmdCancel.Style["display"]= "none";  					
						this.cmdModify.Style["display"] =  "none";
						this.cmdView.Style["display"] 	= 	"inline";
						this.cmdReject.Style["display"]  =	"inline";		
						this.cmdSetRejectionReason.Style["display"]  = "inline";									
					}
                  else  if (sBDOPId == "UN_RELEASE")
                    {
                        btnUnRelease.Visible = true;
                        this.btnUnRelease.Enabled = false;
                        this.cmdModify.Visible = true;
                        this.cmdModify.Enabled = false;
                        this.cmdView.Visible = true;
                        this.cmdNext.Visible = true;
                        this.cmdPrev.Visible = true;
                        this.cmdFirst.Visible = true;
                        this.cmdLast.Visible = true;
                        //this.StatusBind() ;			
                        this.lblTitle.Text = "UnRelease Account(s)";
                        this.hdnCurrentPage.Value = "1";
                        //this.currentpg.Text  = "1";
                        ///this.lstStatus.SelectedIndex  = 
                        ///	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
                        /*new added modified for release*/
                        ListItem oList = new ListItem("Release candidate", AccountManager.STATE_RELEASED_AT_BO.ToString());
                        oList.Selected = true;
                        this.lstStatus.Items.Add(oList);
                        /**/
                        this.lblStatus.Text = "";
                        this.lstStatus.Visible = false;

                        this.cmdModify.Style["display"] = "inline";
                        this.cmdView.Style["display"] = "inline";
                        this.cmdReject.Style["display"] = "none";
                        this.cmdSetRejectionReason.Style["display"] = "none";
                        this.cmdAuthorise.Style["display"] = "none";
                        this.cmdCancel.Style["display"] = "none";
                        cmdView.Enabled = true;
                        

                    }
					else if (sBDOPId == "CANCEL_ACCT")
					{
			
						this.cmdModify.Visible = true;
						this.cmdView.Visible = true;
						this.cmdNext.Visible = true ;  
						this.cmdPrev.Visible = true ; 															
						this.cmdFirst.Visible = true;
						this.cmdLast.Visible = true; 

						//this.StatusBind() ;			
						this.lblTitle.Text = "Cancel Account(s)" ;
						this.hdnCurrentPage.Value =	"1" ;	
						ListItem oList = new ListItem ("Cancel candidate",AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.REJECTED_BY_DPM_IMPORT + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +","+AccountManager.MODIFIED);
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);
						this.lstStatus.Visible = false ; 
						//this.lstStatus.SelectedIndex  = 
						//this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
						this.lblStatus.Text = "" ;					
						this.cmdAuthorise.Style.Add("display","none");  
						this.cmdCancel.Style.Add("display","inline");  					
						this.cmdModify.Style["display"] =  "none";
						this.cmdView.Style["display"] 	= 	"inline";
						this.cmdReject.Style["display"]  =	"none";		
						this.cmdSetRejectionReason.Style["display"]  = "none";														
					
					}
					else
					{


						this.lblTitle.Text = "Client Account Search";
						string OpID="";
						if(Request.QueryString["DBOP_ID"]!=null)
						{
							OpID= Request.QueryString["DBOP_ID"];
						}

						if(OpID=="VIEW_NEW")
							this.lblTitle.Text = "Client Account Search (New Accounts)" ;

						if(OpID=="VIEW_EXST")
							this.lblTitle.Text = "Client Account Search" ;

						if(OpID=="37_NEW")
							this.lblTitle.Text = "Client Account Search (New Accounts)" ;

						if(OpID=="37_EXST")
							this.lblTitle.Text = "Client Account Search" ;

						this.cmdModify.Style["display"] =  "inline";
						if(sBDOPId.ToUpper() == "VIEW_EXST")
						{
							this.cmdViewreport.Style["display"] =  "none";
							this.cmdModify.Style["display"] =  "none";
						}

						this.cmdView.Style["display"] 	= 	"inline";
						this.cmdReject.Style["display"]  =	"none";		
						this.cmdSetRejectionReason.Style["display"]  = "none";
						this.cmdAuthorise.Style["display"] = "none" ;  
						this.cmdCancel.Style["display"] = "none" ;  					
					}


					UserManager oUserManager = new UserManager();
					oUserManager.dataConnection = this.oSYSCon ;
					oUserManager.Initialize(); 	
					bool bShowEditButn ;		
					bool bShowAddButn ;
					bool bShowAuthButn;	
					bool bShowCancelButn;	
					bool bShowViewButn ;
					bool bShowRejectBtn ; 
					bShowViewButn = oUserManager.CheckUserAccessForOperation(strUserId, OperationManager.NSDL.VIEW_CLIENT_ACCOUNT );	
					bShowAddButn = oUserManager.CheckUserAccessForOperation(strUserId, OperationManager.NSDL.ADD_CLIENT_ACCOUNT );												
					bShowAuthButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.NSDL.AUTHORISE_CLIENT_ACCOUNT) ;								
					bShowEditButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.NSDL.EDIT_CLIENT_ACCOUNT);
					bShowCancelButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.NSDL.CANCEL_CLIENT_ACCOUNT);
					bShowRejectBtn  =oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.NSDL.REJECT_CLIENT_ACCOUNT);

			
					 if (sBDOPId == "RELEASE_PENDING_ACCTS")
                         this.cmdModify.Visible= false;
					else
						 this.cmdModify.Visible= bShowEditButn;
					this.cmdAuthorise.Visible= bShowAuthButn;
					/*if(bShowCancelButn)
						this.cmdCancel.Style["display"] = "inline";
					else 
						this.cmdCancel.Style["display"] = "none";
					*/
					this.cmdCancel.Visible = bShowCancelButn;
					this.cmdView.Visible=  bShowViewButn ;
					this.cmdReject.Visible= bShowRejectBtn;			


					/***********************END CODE ADDED BY RAVI*****************************/
				}	
				else 
				{				
					this.cmdNext.Enabled = false ; 
					this.cmdLast.Enabled=false;
					this.lblMsg.Text = "[No Record found]";
					//this.cmdViewreport.Visible = false;
					cmdViewreport.Style["display"] = "none";
				}	
				if(sBDOPId == "UN_RELEASE")
				{
                    btnUnRelease.Visible = true;
                    this.btnUnRelease.Enabled = false;
                    this.cmdModify.Visible = true;
                    this.cmdModify.Enabled = false;
                    this.cmdView.Visible = true;
                    this.cmdNext.Visible = true;
                    this.cmdPrev.Visible = true;
                    this.cmdFirst.Visible = true;
                    this.cmdLast.Visible = true;
                    //this.StatusBind() ;			
                    this.lblTitle.Text = "UnRelease Account(s)";
                    this.hdnCurrentPage.Value = "1";
                    //this.currentpg.Text  = "1";
                    ///this.lstStatus.SelectedIndex  = 
                    ///	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
                    /*new added modified for release*/
                    ListItem oList = new ListItem("Release candidate", AccountManager.STATE_RELEASED_AT_BO.ToString());
                    oList.Selected = true;
                    this.lstStatus.Items.Add(oList);
                    /**/
                    this.lblStatus.Text = "";
                    this.lstStatus.Visible = false;

                    this.cmdModify.Style["display"] = "inline";
                    this.cmdView.Style["display"] = "inline";
                    this.cmdReject.Style["display"] = "none";
                    this.cmdSetRejectionReason.Style["display"] = "none";
                    this.cmdAuthorise.Style["display"] = "none";
                    this.cmdCancel.Style["display"] = "none";
                    cmdView.Enabled = true;
				}
		}			
		catch (Exception ex)
		{				
			this.lblMsg.Text =   "ClientAccounts.aspx" + ex.Message;			
		}
	
	}

		private void cmdNext_Click(object sender, System.EventArgs e)
		{			
			this.cmdPrev.Enabled = true  ; 
			this.cmdFirst.Enabled = true;
			this.pnlClientAccountSearch.Style["display"] =  this.hdnPanelDisplay.Value.Trim();  
			//int pageindex = System.Int32.Parse(this.hdnCurrentPage.Value)+ 1; 							
			int pageindex = System.Int32.Parse(currentpg.Text)+ 1; 							
			this.hdnCurrentPage.Value = pageindex.ToString();			
			currentpg.Text = pageindex.ToString();			
			PageBind(PageSize,pageindex,false);
		}

		private void cmdPrev_Click(object sender, System.EventArgs e)
		{		
			this.cmdNext.Enabled  = true  ; 

			this.pnlClientAccountSearch.Style["display"] =  this.hdnPanelDisplay.Value.Trim();  

			int pageindex = System.Int32.Parse(currentpg.Text)- 1; 							
			this.hdnCurrentPage.Value = pageindex.ToString();			
			this.currentpg.Text = pageindex.ToString();			
			
			//currentpg.Text=CurrentPage.ToString();
			//int pageindex = System.Int32.Parse(this.hdnCurrentPage.Value)- 1; 			
			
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
			eDPBOS.NSDL.AccountManager oAcctMngr = new eDPBOS.NSDL.AccountManager();			
			SqlTransaction oTran =this.oNSDLCon.BeginTransaction(); 
			oAcctMngr.Transaction = oTran ;		
			try 
			{
				oAcctMngr.dataConnectionNSDL = this.oNSDLCon ;								
				ArrayList AccountList = new ArrayList(); 			
				string id ; 
				DateTime lastTimeStamp;
				char[] delim = {','};
				char[] delimDollar = {'$'};
				string sFinalResultMsg="";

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
						int iActiveClientCnt;
						iActiveClientCnt=int.Parse(Application["DPACTIVECLIENTCOUNT"].ToString());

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
								sResultMsg = "Account " + id +" is pending for Double Authorisation";
							}
							else
							if(BoStatus == 1002 || BoStatus == 1009)
							{
								sResultMsg = "Account " + id +" Released Successfully";
							}
							else
							if(BoStatus == 1007)
							{
								sResultMsg = "Account " + id +" Moved To Main Table From Temp Table";
							}
							//sResultMsg = "Account "+ id +" Released Successfully";
							sFinalResultMsg += "<TR><TD>"+BoStatus.ToString()+"</TD><TD>"+sResultMsg.ToString()+"</TD></TR>";

							//this.RegisterClientScriptBlock("","<script>alert('"+sResultMsg+"');</script>");			
						}


					}		
					if(sFinalResultMsg!="")
                        this.RegisterClientScriptBlock("","<script>DisplayOperationResult(\"" + sFinalResultMsg + "\");</script>");											
				}
				oTran.Commit();							
			}
			catch (Exception ex)
			{
				this.lblMsg.Text = "Release operation exception ," + ex.Message ;
				oTran.Rollback();				
			}
			//int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);				
			int currentPage = System.Int32.Parse(this.currentpg.Text);				
			PageBind(PageSize,currentPage,true);
		}

		private void cmdModify_Click(object sender, System.EventArgs e)
		{							
			//sBDOPId
			if (bSessionExpired) return;		 
			FilterSession  ClientAccountFilter =  new FilterSession();
			ClientAccountFilter.ClientId =this.txtClientId.Text  ;
			ClientAccountFilter.ClientName=this.txtClientName.Text  ;			
			ClientAccountFilter.AcctId = this.txtAcctId.Text.Trim();
			ClientAccountFilter.LocID = this.txtLocation.Value.Trim();
			ClientAccountFilter.LocName = this.txtLocationName.Value.Trim(); 
			ClientAccountFilter.BranchCode  = this.txtBranchCode.Value ;
            ClientAccountFilter.MobileNo = this.txtMobileNo.Value;
            ClientAccountFilter.EmailId = this.txtEmailId.Value;
            ClientAccountFilter.ModifiedBy = this.txtModifiedBy.Value;
            ClientAccountFilter.BranchName = this.txtBranchName.Value  ; 
			ClientAccountFilter.ShortName=  this.txtShortName.Text  ;
			ClientAccountFilter.StatusCode = this.lstStatus.SelectedItem.Value ;			
			ClientAccountFilter.BenficiaryStatusCode = this.lstBeneficiaryStatus.SelectedItem.Value;  
			ClientAccountFilter.ToDate     =    this.txtToDate.Value   ;
			ClientAccountFilter.FromDate  =  this.txtFromDate.Value    ;			
			ClientAccountFilter.PageNumber = System.Int32.Parse( this.hdnCurrentPage.Value ); 
			ClientAccountFilter.ind = this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_INDIVIDUAL).Selected;     
			ClientAccountFilter.corp =this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CORPORATE ).Selected;      ;
			ClientAccountFilter.cm  = this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER ).Selected;     ;						
			ClientAccountFilter.sBDOPId = this.sBDOPId;
			ClientAccountFilter.sBDOPId = this.hdnBDOPId.Value.Trim();   
			ClientAccountFilter.BankAccNo = this.txtBankAcctNo.Value.ToString();
			ClientAccountFilter.TradingId = this.txtTradingID.Text.ToString();

			if(HdnAcctTypeValue.Value != "")
			{
				ClientAccountFilter.AcctType=int.Parse(this.HdnAcctTypeValue.Value);//int.Parse(this.lstAccntType.Value);
			}
			else
			{
				ClientAccountFilter.AcctType=-1;
			}
			if(HdnAcctSubTypeValue.Value != "")
			{
				ClientAccountFilter.AcctSubType=int.Parse(this.HdnAcctSubTypeValue.Value);//int.Parse(this.lstAcctSubType.Value);
			}
			else
			{
				ClientAccountFilter.AcctSubType=-1;
			}

			ClientAccountFilter.command  = this.htxtCommand.Value; 
			
			Page.Session.Add("Filter" , ClientAccountFilter);			
 
            //include switch on		BENEFICIARY_TYPE_CODE 	
			this.htxtCommand.Value = "MODIFY";		
			string AccountType = "";
			string Command = ""; 
			string AccountId = "";
			string TimeStamp ="";
			AccountType = this.htxtAcctType.Value ; 
			AccountId = this.htxtSelectedItem.Value ; 
			Command = this.htxtCommand.Value ;
			TimeStamp =  this.htxtLastModifiedOn.Value ; 
			string BoStatus="";
			BoStatus = this.hdnBoStatus.Value;
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"hdnBoStatus : "+hdnBoStatus.Value);
			string CLIENT_MODE=hdnBDOPId.Value.Trim();
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"CLIENT_MODE : "+CLIENT_MODE);

//			if(Request.QueryString["op_id"]!=null)
//			{
//				CLIENT_MODE=Request.QueryString["op_id"];
//			}

			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"AccountType : "+AccountType);
			switch(AccountType)
			{
				case AccountManager.ACCOUNT_TYPE_INDIVIDUAL:
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"NsdlInvAcct.aspx : "+"NsdlInvAcct.aspx?ACCT_ID="+ AccountId+ "&OP_ID="+Command + "&STATUS="+BoStatus+ "&CLIENT_MODE="+CLIENT_MODE);
					Server.Transfer("NsdlInvAcct.aspx?ACCT_ID="+ AccountId+ "&OP_ID="+Command + "&STATUS="+BoStatus+ "&CLIENT_MODE="+CLIENT_MODE) ;
					break;  
				}
				case AccountManager.ACCOUNT_TYPE_CORPORATE :
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"NsdlCorpAcct.aspx : "+"NsdlCorpAcct.aspx?ACCT_ID="+ AccountId + "&OP_ID="+Command + "&STATUS="+BoStatus+ "&CLIENT_MODE="+CLIENT_MODE);
					Server.Transfer("NsdlCorpAcct.aspx?ACCT_ID="+ AccountId + "&OP_ID="+Command + "&STATUS="+BoStatus+ "&CLIENT_MODE="+CLIENT_MODE) ;
					break ;
				}
				case AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER :
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"NsdlCMAcct.aspx : "+"NsdlCMAcct.aspx?ACCT_ID="+ AccountId+ "&OP_ID="+Command + "&STATUS="+BoStatus+ "&CLIENT_MODE="+CLIENT_MODE);
					Server.Transfer("NsdlCMAcct.aspx?ACCT_ID="+ AccountId+ "&OP_ID="+Command + "&STATUS="+BoStatus+ "&CLIENT_MODE="+CLIENT_MODE) ;			
					break ; 
				}
				default :
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"[Unknown Account type ]" + "Account type = " + AccountType);
					this.lblMsg.Text = "[Unknown Account type ]" + "Account type = " + AccountType;
					int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value );
					this.PageBind(this.PageSize,currentPage,false);   
					break;
				}
			}		
		}

		private void cmdSearchClientAcct_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			//Session["Filter"] = null ;	
			this.cmdModify.Visible = true;
			this.cmdView.Visible = true;
			this.cmdNext.Visible = true ;
			this.cmdPrev.Visible = true ;
			this.cmdFirst.Visible = true;
			this.cmdLast.Visible = true;
			//this.cmdViewreport.Visible = true;
			//cmdViewreport.Style["display"] = "inline";
			//this.cmdViewreport.Disabled = true;
			
			if(sBDOPId.ToUpper() == "VIEW_EXST")
			{
				this.cmdViewreport.Visible  = false; 
				this.cmdModify.Visible = false;
			}

			this.hdnCurrentPage.Value = "1" ;
			this.currentpg.Text  = "0";
			CurrentPage  =1;			
			currentpg.Text= CurrentPage.ToString();
			PageBind(PageSize,1,false);		
			//lstAccntType.Value = hdnAcType.Value;
			//lstAcctSubType.Value = HdnAcctSubType.Value;
		}

		private void cmdReject_Click(object sender, System.EventArgs e)
		{				
			if (bSessionExpired) return;
			eDPBOS.NSDL.AccountManager oAcctMngr = new eDPBOS.NSDL.AccountManager();			
			SqlTransaction oTran =this.oNSDLCon.BeginTransaction(); 
			oAcctMngr.Transaction = oTran ;		
			try 
			 {
				oAcctMngr.dataConnectionNSDL = this.oNSDLCon ;								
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
						string rejectionReasonCode = "" ;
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
					//	this.retValueCancelOprtn  = oAcctMngr.CancelClient(AccountList,
					//	System.DateTime.Parse(this.htxtLastModifiedOn.Value)); 
					//	if(this.retValueCancelOprtn ==null)
					//	{
					//		throw new Exception (oAcctMngr.GetLastError());
					//	}
				}
				this.hdnRejectionCode.Value = "";
				oTran.Commit();				
			}
			catch (Exception ex)
			{
				this.lblMsg.Text = "Reject operation exception ," + ex.Message ;
				oTran.Rollback();	

			}
			//int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);
			int currentPage = System.Int32.Parse(this.currentpg.Text);
			PageBind(PageSize,currentPage,true);
			
		}

		private void cmdCancel_Click(object sender, System.EventArgs e)
		{				
			if (bSessionExpired) return;
			eDPBOS.NSDL.AccountManager oAcctMngr = new eDPBOS.NSDL.AccountManager();			
			SqlTransaction oTran =this.oNSDLCon.BeginTransaction(); 
			oAcctMngr.Transaction = oTran ;		
			try 
			{
				oAcctMngr.dataConnectionNSDL = this.oNSDLCon ;								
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
				//	this.retValueCancelOprtn  = oAcctMngr.CancelClient(AccountList,
				//	System.DateTime.Parse(this.htxtLastModifiedOn.Value)); 
				//	if(this.retValueCancelOprtn ==null)
				//	{
				//		throw new Exception (oAcctMngr.GetLastError());
				//	}
				}
				oTran.Commit();				
			}
			catch (Exception ex)
			{
				this.lblMsg.Text = "Release operation exception ," + ex.Message ;
				oTran.Rollback();	

			}
			//int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);
			int currentPage = System.Int32.Parse(this.currentpg.Text);
			PageBind(PageSize,currentPage,true);
			
		}

		private void cmdView_Click(object sender, System.EventArgs e)
		{	
			if (bSessionExpired) return;
			FilterSession  ClientAccountFilter =  new FilterSession();
			ClientAccountFilter.ClientId =this.txtClientId.Text  ;
            ClientAccountFilter.MobileNo = this.txtMobileNo.Value;
            ClientAccountFilter.EmailId = this.txtEmailId.Value;
            ClientAccountFilter.ModifiedBy = this.txtModifiedBy.Value;
            ClientAccountFilter.ClientName=this.txtClientName.Text  ;			
			ClientAccountFilter.BranchCode  = this.txtBranchCode.Value ;
			ClientAccountFilter.BranchName = this.txtBranchName.Value  ; 
			ClientAccountFilter.ShortName=  this.txtShortName.Text  ;
			ClientAccountFilter.LocID = this.txtLocation.Value.Trim(); 
			ClientAccountFilter.LocName = this.txtLocationName.Value.Trim(); 
			ClientAccountFilter.StatusCode = this.lstStatus.SelectedItem.Value ;			
			ClientAccountFilter.BenficiaryStatusCode = this.lstBeneficiaryStatus.SelectedItem.Value;  
			ClientAccountFilter.AcctId = this.txtAcctId.Text.Trim();
			ClientAccountFilter.ToDate     =    this.txtToDate.Value   ;
			ClientAccountFilter.FromDate  =  this.txtFromDate.Value    ;			
			//ClientAccountFilter.PageNumber = System.Int32.Parse( this.hdnCurrentPage.Value ); 
			ClientAccountFilter.PageNumber = System.Int32.Parse( this.currentpg.Text ); 
			ClientAccountFilter.ind = this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_INDIVIDUAL).Selected;     
			ClientAccountFilter.corp =this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CORPORATE ).Selected;      ;
			ClientAccountFilter.cm  = this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER ).Selected;     ;						
			ClientAccountFilter.BankAccNo = this.txtBankAcctNo.Value.ToString().Trim();
			ClientAccountFilter.TradingId = this.txtTradingID.Text.ToString().Trim();

			if(HdnAcctTypeValue.Value != "")
			{
				ClientAccountFilter.AcctType=int.Parse(this.HdnAcctTypeValue.Value);//int.Parse(this.lstAccntType.Value);
			}
			else
			{
				ClientAccountFilter.AcctType=-1;
			}
			if(HdnAcctSubTypeValue.Value != "")
			{
				ClientAccountFilter.AcctSubType=int.Parse(this.HdnAcctSubTypeValue.Value);//int.Parse(this.lstAcctSubType.Value);
			}
			else
			{
				ClientAccountFilter.AcctSubType=-1;
			}
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),this.sBDOPId); 
			ClientAccountFilter.sBDOPId = this.sBDOPId;
			ClientAccountFilter.sBDOPId = this.hdnBDOPId.Value.Trim();   

			ClientAccountFilter.command  = this.htxtCommand.Value; 
			Page.Session.Add("Filter" , ClientAccountFilter);			
 
			//include switch on		BENEFICIARY_TYPE_CODE 	
			this.htxtCommand.Value = "VIEW";		
			string AccountType = "";
			string Command = ""; 
			string AccountId = "";
			string TimeStamp ="";
			AccountType = this.htxtAcctType.Value ; 
			AccountId = this.htxtSelectedItem.Value ; 
			Command = this.htxtCommand.Value ;
			TimeStamp =  this.htxtLastModifiedOn.Value ; 

			FilterSession tmp = (FilterSession) Session["Filter"];
			if(tmp == null)
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Session is null");
			else
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Session is not null");

			

			string BoStatus="";
			BoStatus = this.hdnBoStatus.Value;
			
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"BoStatus : "+BoStatus);
			
			string CLIENT_MODE=hdnBDOPId.Value.Trim();

			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"CLIENT_MODE : "+CLIENT_MODE);

//			if(Request.QueryString["op_id"]!=null)
//			{
//				CLIENT_MODE=Request.QueryString["op_id"];
//			}

			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"AccountType : "+AccountType);

			switch(AccountType)
			{
				case AccountManager.ACCOUNT_TYPE_INDIVIDUAL:
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"NsdlInvAcct.aspx : "+"NsdlInvAcct.aspx?ACCT_ID="+ AccountId+ "&OP_ID="+Command + "&CLIENT_MODE="+CLIENT_MODE);
					Server.Transfer("NsdlInvAcct.aspx?ACCT_ID="+ AccountId+ "&OP_ID="+Command + "&CLIENT_MODE="+CLIENT_MODE) ;
					break;  
				}
				case AccountManager.ACCOUNT_TYPE_CORPORATE :
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"NsdlCorpAcct.aspx : "+"NsdlCorpAcct.aspx?ACCT_ID="+ AccountId + "&OP_ID="+Command + "&CLIENT_MODE="+CLIENT_MODE);
					Server.Transfer("NsdlCorpAcct.aspx?ACCT_ID="+ AccountId + "&OP_ID="+Command + "&CLIENT_MODE="+CLIENT_MODE) ;
					break ;
				}
				case AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER :
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"NsdlCMAcct.aspx : "+"NsdlCMAcct.aspx?ACCT_ID="+ AccountId+ "&OP_ID="+Command + "&CLIENT_MODE="+CLIENT_MODE);
					Server.Transfer("NsdlCMAcct.aspx?ACCT_ID="+ AccountId+ "&OP_ID="+Command + "&CLIENT_MODE="+CLIENT_MODE) ;			
					break ; 
				}
				default :
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"[Unknown Account type ]" + "Account type = " + AccountType);
					this.lblMsg.Text = "[Unknown Account type ]" + "Account type = " + AccountType;
					//int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value );
					int currentPage = System.Int32.Parse(this.currentpg.Text );
					this.PageBind(this.PageSize,currentPage,false);   
					break;
				}
			}		
		}

		private void cmdForceRelease_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
		}

		private void cmdFirst_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			CurrentPage =1;
			currentpg.Text=CurrentPage.ToString();
			//int pageindex = System.Int32.Parse(this.hdnCurrentPage.Value)+ 1; 		
			int pageindex = System.Int32.Parse(this.currentpg.Text); 		
			PageBind(PageSize,pageindex,false);;
		}

		private void cmdLast_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			int TotalPages = Int32.Parse(TotalPg.Text);
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),TotalPg.Text);
			CurrentPage = TotalPages;
			currentpg.Text=CurrentPage.ToString();
			//int pageindex = System.Int32.Parse(this.hdnCurrentPage.Value)+ 1; 		
			int pageindex = System.Int32.Parse(this.currentpg.Text); 
			PageBind(PageSize,pageindex,false);
		
		}

		private void DisableControl(string hdnBDOPId)
		{
			sBDOPId = hdnBDOPId ;   
			if (sBDOPId == "RELEASE_ACCTS")						
			{				
				this.cmdModify.Visible = false;
				this.cmdView.Visible = false;
				this.cmdNext.Visible = false;  
				this.cmdPrev.Visible = false ;
				this.cmdFirst.Visible = false ;
				this.cmdLast.Visible = false ; 
				this.StatusBind() ;			
				this.lblTitle.Text = "Release Account(s)" ;
				this.hdnCurrentPage.Value = "1" ;	
				this.currentpg.Text  = "1";
				///this.lstStatus.SelectedIndex  = 
				///	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
				/*new added modified for release*/
				ListItem oList = new ListItem ("Release candidate",AccountManager.STATE_CAPTURED_AT_BO  + "," + AccountManager.MODIFIED + "," + AccountManager.REJECTED_BY_DPM_IMPORT);
				oList.Selected = true ;
				this.lstStatus.Items.Add(oList);					
				/**/
				this.lblStatus.Text  = "" ;
				this.lstStatus.Visible  = false;

				this.cmdModify.Style["display"]="none";
				this.cmdView.Style["display"]="none";
				this.cmdReject.Style["display"]="none";		
				this.cmdSetRejectionReason.Style["display"]  = "none";
				this.cmdAuthorise.Style["display"] = "none" ;  
				this.cmdCancel.Style["display"] = "none" ;  					
				//this.PageBind(this.PageSize,1,false) ;
			}
                //Added By Chandni on 20-04-2017
            else if (sBDOPId == "UN_RELEASE")
            {
             
                this.cmdModify.Visible = true;
                this.cmdModify.Enabled = false;
                this.cmdView.Visible = true;
                this.cmdNext.Visible = false;
                this.cmdPrev.Visible = false;
                this.cmdFirst.Visible = false;
                this.cmdLast.Visible = false;
                this.StatusBind();
                this.lblTitle.Text = "UnRelease Account(s)";
                this.hdnCurrentPage.Value = "1";
                this.currentpg.Text = "1";
                ///this.lstStatus.SelectedIndex  = 
                ///	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
                /*new added modified for release*/
                ListItem oList = new ListItem("Release candidate", AccountManager.STATE_RELEASED_AT_BO.ToString());
                oList.Selected = true;
                this.lstStatus.Items.Add(oList);
                /**/
                this.lblStatus.Text = "";
               
                this.lstStatus.Visible = false;

                this.cmdModify.Style["display"] = "none";
                this.cmdView.Style["display"] = "none";
                this.cmdReject.Style["display"] = "none";
                this.cmdSetRejectionReason.Style["display"] = "none";
                this.cmdAuthorise.Style["display"] = "none";
                this.cmdCancel.Style["display"] = "none";
                //this.PageBind(this.PageSize,1,false) ;
            }
			else if (sBDOPId == "RELEASE_PENDING_ACCTS")						
			{				
				this.cmdModify.Visible = false;
				this.cmdView.Visible = false;
				this.cmdNext.Visible = false;  
				this.cmdPrev.Visible = false;
				this.cmdFirst.Visible = false;
				this.cmdLast.Visible = false; 
				this.StatusBind() ;			
				this.lblTitle.Text = "Release Account(s)" ;
				this.hdnCurrentPage.Value = "1" ;	
				this.currentpg.Text  = "1";
				///this.lstStatus.SelectedIndex  = 
				///	this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
				/*new added modified for release*/
				ListItem oList = new ListItem ("Release candidate",AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION.ToString());
				oList.Selected = true ;
				this.lstStatus.Items.Add(oList);					
				/**/
				this.lblStatus.Text  = "" ;
				this.lstStatus.Visible  = false;

				this.cmdModify.Style["display"]="none";
				this.cmdView.Style["display"]="none";
				this.cmdReject.Style["display"]="none";		
				this.cmdSetRejectionReason.Style["display"]  = "none";
				this.cmdAuthorise.Style["display"] = "none" ;  
				this.cmdCancel.Style["display"] = "none" ;  					
				//this.PageBind(this.PageSize,1,false) ;
			}
			else if (sBDOPId == "REJECT_ACCTS")
			{
				this.cmdModify.Visible = false;
				this.cmdView.Visible = false;
				this.cmdNext.Visible = false ;  
				this.cmdPrev.Visible = false; 															
				this.cmdFirst.Visible = false;
				this.cmdLast.Visible = false;
				this.StatusBind() ;			
				this.lblTitle.Text = "Reject Account(s)" ;
				this.hdnCurrentPage.Value =	"1" ;	
				this.currentpg.Text  = "1";
				ListItem oList = new ListItem ("Rejection candidate",AccountManager.STATE_REGISTERED_AT_BO + "," + AccountManager.STATE_CAPTURED_AT_BO+ "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION+","+AccountManager.MODIFIED);
				oList.Selected = true ;
				this.lstStatus.Items.Add(oList);
				this.lstStatus.Visible = false ; 					
				this.lblStatus.Text = "" ;

				this.cmdAuthorise.Style.Add("display","none");  
				this.cmdCancel.Style["display"]= "none";  					
				this.cmdModify.Style["display"] =  "none";
				this.cmdView.Style["display"] 	= 	"none";
				this.cmdReject.Style["display"]  =	"none";		
				this.cmdSetRejectionReason.Style["display"]  = "none";									
					

				//this.PageBind(this.PageSize,1,false) ;				
			}
			else if (sBDOPId == "CANCEL_ACCT")
			{
			
				this.cmdModify.Visible = false;
				this.cmdView.Visible = false;
				this.cmdNext.Visible = false ;  
				this.cmdPrev.Visible = false ; 															
				this.cmdFirst.Visible = false;
				this.cmdLast.Visible = false; 

				this.StatusBind() ;			
				this.lblTitle.Text = "Cancel Account(s)" ;
				this.hdnCurrentPage.Value =	"1" ;	
				ListItem oList = new ListItem ("Cancel candidate",AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.REJECTED_BY_DPM_IMPORT + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION+","+AccountManager.MODIFIED);
				oList.Selected = true ;
				this.lstStatus.Items.Add(oList);
				this.lstStatus.Visible = false ; 
				//this.lstStatus.SelectedIndex  = 
				//this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(AccountManager.STATE_CAPTURED_AT_BO.ToString()) ); 
				this.lblStatus.Text = "" ;					
				this.cmdAuthorise.Style.Add("display","none");  
				this.cmdCancel.Style.Add("display","none");  					
				this.cmdModify.Style["display"] =  "none";
				this.cmdView.Style["display"] 	= 	"none";
				this.cmdReject.Style["display"]  =	"none";		
				this.cmdSetRejectionReason.Style["display"]  = "none";														
				//this.PageBind(this.PageSize,1,false) ;					
			}
			else
			{
				this.lblTitle.Text = "Client Account Search" ;
				string OpID="";
				if(Request.QueryString["DBOP_ID"]!=null)
				{
					OpID= Request.QueryString["DBOP_ID"];
				}

				if(OpID=="VIEW_NEW")
					this.lblTitle.Text = "Client Account Search (New Accounts)" ;

				if(OpID=="VIEW_EXST")
					this.lblTitle.Text = "Client Account Search" ;

				if(OpID=="37_NEW")
					this.lblTitle.Text = "Client Account Search (New Accounts)" ;

				if(OpID=="37_EXST")
					this.lblTitle.Text = "Client Account Search" ;

				

				this.cmdModify.Style["display"] =  "none";
				this.cmdView.Style["display"] 	= 	"none";
				this.cmdReject.Style["display"]  =	"none";		
				this.cmdSetRejectionReason.Style["display"]  = "none";
				this.cmdAuthorise.Style["display"] = "none" ;  
				this.cmdCancel.Style["display"] = "none" ;  				
			}		
			if(sBDOPId.ToUpper() == "VIEW_EXST")
			{
				this.cmdViewreport.Visible = false; 
				this.cmdModify.Visible = false;
			}

			
		}

		private void cmdViewreport_ServerClick(object sender, System.EventArgs e)
		{
			try
			{
				if (bSessionExpired) return;
					ShowReport();//pdf
				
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
				RptStatTrans = new Report(Server.MapPath("../NSDL/Resources/RPT/"+sRptName));	
				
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
				
				eDPBOS.ConnectionManager oNsdlConnMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString() 
					,Application["NSDL_DATABASE"].ToString() );
				
				oCRMngr.NSDLDataConnection = oNsdlConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());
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
				objAccMgr.dataConnectionNSDL = this.oNSDLCon ;								
				string RetMsg=String.Empty;

                string id;
                DateTime lastTimeStamp;
                char[] delim = { ',' };
                char[] delimDollar = { '$' };
                string sFinalResultMsg = "";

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
                        else {
                            string retmsg;

                            retmsg="Record for id " +id+ " Unreleased Sucessfully";

                            sFinalResultMsg += "<TR><TD>" + retmsg.ToString() + "</TD></TR>";
                        }
                    }
                }
                if (sFinalResultMsg != "")
                    this.RegisterClientScriptBlock("", "<script>DisplayOperationResult(\"" + sFinalResultMsg + "\");</script>");	

				int currentPage = System.Int32.Parse(this.currentpg.Text);
				PageBind(PageSize,currentPage,true);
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
