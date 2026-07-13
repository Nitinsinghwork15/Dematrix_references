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
	/// Summary description for frmKYCSearchAccounts.
	/// </summary>
	/// 
	public class frmKYCSearchAccounts : System.Web.UI.Page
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
		protected DataSet dsKRAAccountList = null ;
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
		protected System.Web.UI.WebControls.Label lblMsg;
		protected System.Web.UI.WebControls.Button cmdFirst;
		protected System.Web.UI.WebControls.Button cmdPrev;
		protected System.Web.UI.WebControls.Label currentpg;
		protected System.Web.UI.WebControls.Label TotalPg;
		protected System.Web.UI.WebControls.Label lblPageDetails;
		protected System.Web.UI.WebControls.Button cmdNext;
		protected System.Web.UI.WebControls.Button cmdLast;
		protected System.Web.UI.WebControls.Label lblTotRecs;
		protected System.Web.UI.HtmlControls.HtmlInputText txtToClientId;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optAny;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optExact;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientName;
		protected System.Web.UI.HtmlControls.HtmlGenericControl chkList;
		protected System.Web.UI.HtmlControls.HtmlInputText txtShortName;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejectionCode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBoStatus;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcType;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBranchCode;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBranchName;
		protected System.Web.UI.HtmlControls.HtmlSelect lstAccntType;
		protected System.Web.UI.HtmlControls.HtmlSelect lstAcctSubType;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchClientAcct;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtSelectedItem;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtCommand;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtLastModifiedOn;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBDOPId;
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
		protected System.Web.UI.HtmlControls.HtmlTable pnlClientAccountSearch;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdModify1;
		protected System.Web.UI.HtmlControls.HtmlSelect lstSrcApplication;	
		private string OpMode="";
		protected System.Web.UI.HtmlControls.HtmlInputText txtPAN;
		protected System.Web.UI.HtmlControls.HtmlInputText txtKRAHolder;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAcctId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClientId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtIntRefNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtFromEntryDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtToEntryDate;
        protected System.Web.UI.HtmlControls.HtmlInputText txtModifiedBy;
        protected System.Web.UI.WebControls.Xml XmlKRAAccountLookup;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnKRAType;
		private string OpAction="";
		protected System.Web.UI.HtmlControls.HtmlInputHidden HdnBoRefNo;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdReject;
		private string KRAType="";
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
					oNSDLMngr.ReleaseDBConnection(); 
				}
				catch{}

				try{Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Unload of" + this.Page.ToString());} 
				catch{Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Unload of" + this.Page.ToString());}
			}
		}
		
		private void Page_Load(object sender, System.EventArgs e)
		{				
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); } 
			catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); }
			
			if(Request.QueryString.Count >= 1)
			{
				if(Request.QueryString["KRA_TYPE"] != null)
				{
					KRAType	= Request.QueryString["KRA_TYPE"];
					this.hdnKRAType.Value=KRAType;
				}	
			}

			oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
				,Application["SYS_DATABASE"].ToString() );	
	
			if(hdnKRAType.Value == "NDML")
			{
				oNSDLMngr = new eDPBOS.ConnectionManager (Application["NSDL_DB_SERVER"].ToString() 
					,Application["NSDL_DATABASE"].ToString() );							
			}
			else
			{
				oNSDLMngr = new eDPBOS.ConnectionManager (Application["CDSL_DB_SERVER"].ToString() 
					,Application["CDSL_DATABASE"].ToString() );		
			}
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
			
			if(Request.QueryString["DBOP_ID"]!=null)
			{
				sBDOPId = Request.QueryString["DBOP_ID"];
				this.hdnBDOPId.Value= Request.QueryString["DBOP_ID"];
			}
			else
			{
				sBDOPId = "";
				this.hdnBDOPId.Value = "";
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
				if(sBDOPId=="RELEASE")
				{
					//this.StatusBind() ;	
					this.lblTitle.Text = "Release KYC Detail(s)" ;

					ListItem oList = new ListItem ("Release candidate",AccountManager.STATE_CAPTURED_AT_BO  + "," + AccountManager.MODIFIED);
					oList.Selected = true ;
					this.lstStatus.Items.Add(oList);	

					this.lblStatus.Text  = "" ;
					this.lstStatus.Visible  = false;
				}

				if(sBDOPId=="CANCEL")
				{
					this.lblTitle.Text = "Cancel KYC Detail(s)" ;

					//this.StatusBind() ;			
					ListItem oList = new ListItem ("Cancel candidate",AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +","+AccountManager.STATE_RELEASED_AT_BO );
					oList.Selected = true ;
					this.lstStatus.Items.Add(oList);
					//this.lstStatus.Visible = false ; 

					this.lblStatus.Text  = "" ;
					this.lstStatus.Visible  = false;
				}

				if(sBDOPId=="REJECT")
				{
					this.lblTitle.Text = "Reject KYC Detail(s)" ;
					//this.StatusBind() ;	

					ListItem oList = new ListItem ("Rejection candidate",AccountManager.STATE_REGISTERED_AT_BO + "," + AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +","+AccountManager.MODIFIED);
					oList.Selected = true ;
					this.lstStatus.Items.Add(oList);

					this.lblStatus.Text  = "" ;
					this.lstStatus.Visible  = false;

				}

				if(sBDOPId=="VIEW" || sBDOPId=="")
				{
					this.lblTitle.Text = "Search New KYC Detail(s)" ;
					//this.StatusBind() ;	

					this.lblStatus.Text  = "Status" ;
					this.lstStatus.Visible  = true;
				}
				if(sBDOPId=="VIEW_NEW")
				{
					this.lblTitle.Text = "Search New KYC Detail(s)" ;
					//this.StatusBind() ;	

					this.lblStatus.Text  = "Status" ;
					this.lstStatus.Visible  = true;
				}
				
				if(sBDOPId=="VIEW_EXST")
				{
					this.lblTitle.Text = "Search Modification KYC Detail(s)" ;
					//lstStatus.Visible=false;
				//	lstStatus.SelectedValue=AccountManager.CAPTURED_AT_DPM.ToString();
					this.lblStatus.Text  = "" ;
					this.lstStatus.Visible  = false;
					
				}
				if(sBDOPId=="VIEW_REG")
				{
					this.lblTitle.Text = "Search Registered KYC Detail(s)" ;
                    this.lblStatus.Text = "Status";
					this.lstStatus.Visible  = true;
					this.cmdModify1.Style["display"]="none";
				}
			}
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"["+ sBDOPId+"]"); 
			if(!Page.IsPostBack)
			{	
				this.StatusBind() ;	
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"is not post back"); 
				System.Web.UI.WebControls.ListItem oNewListItemIND  = new System.Web.UI.WebControls.ListItem();
				oNewListItemIND.Text = "Individual";
				oNewListItemIND.Selected = true ;
				oNewListItemIND.Value = KRAManager.ACCOUNT_TYPE_INDIVIDUAL; 

				System.Web.UI.WebControls.ListItem oNewListItemCORP  =
					new System.Web.UI.WebControls.ListItem();
				oNewListItemCORP.Text = "Non Individual";
				oNewListItemCORP.Selected = true ;
				oNewListItemCORP.Value = KRAManager.ACCOUNT_TYPE_NONIND; 

					
			
				this.chkLstAcctType .Items.Add(oNewListItemIND);
				this.chkLstAcctType .Items.Add(oNewListItemCORP);
				//this.chkLstAcctType .Items.Add(oNewListItemCM);						         
				//this.StatusBind() ; ;											
				this.hdnCurrentPage.Value = "1";	
				this.currentpg.Text = "1";


				NSDLBOMaster oBoMaster=new NSDLBOMaster();
				oBoMaster.DataConnection = oNSDLCon;
				DataTable dt= new DataTable();
				
			 
				sBDOPId = this.hdnBDOPId.Value.Trim();   
		
				KRAFilterSession  x ;
				x = (KRAFilterSession) Session["KRAFilter"];
				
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
					if( x.ClientId != 0)
					{
						this.txtClientId.Value  = x.ClientId.ToString();
					}
					
					this.txtKRAHolder.Value = x.KRAName.Trim().ToString();
					this.txtPAN.Value = x.PAN.Trim().ToString();
					this.txtIntRefNo.Value = x.IntRefNo.Trim().ToString();
					this.txtFromEntryDate.Value = x.FromDate.ToString();   
					this.txtToEntryDate.Value = x.ToDate.ToString();
                    this.txtModifiedBy.Value = x.ModifiedBy.ToString();
                    this.txtAcctId.Value  = x.AcctId.ToString();  
					
					this.chkLstAcctType.Items.FindByValue(KRAManager.ACCOUNT_TYPE_INDIVIDUAL).Selected = x.ind ;     
					this.chkLstAcctType.Items.FindByValue(KRAManager.ACCOUNT_TYPE_NONIND ).Selected = x.NonIndv ;     
					
					
					this.hdnCurrentPage.Value =	x.PageNumber.ToString();	
					this.currentpg.Text = x.PageNumber.ToString();	 
					

					/*eDPBOS.NSDL.AccountManager oAcctmngr1 =  new eDPBOS.NSDL.AccountManager();
					oAcctmngr1.dataConnectionNSDL  = this.oNSDLCon ;	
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
					}*/

					//if(x.OpMode == "RELEASE") OpMode
					if(OpMode == "RELEASE")
					{
				
						this.cmdRelease.Style["display"] ="inline";
						this.cmdModify1.Style["display"] ="inline";
						this.cmdViewDetails.Style["display"] ="inline";
						this.cmdRelease.Disabled = false;
						this.cmdReject.Style["display"] ="none";
						this.cmdCancle.Style["display"] ="none"; 

						this.lblTitle.Text = "Release KYC Detail(s)" ;

						ListItem oList = new ListItem ("Release candidate",AccountManager.STATE_CAPTURED_AT_BO  + "," + AccountManager.MODIFIED);
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);	

						this.lblStatus.Text  = "" ;
						this.lstStatus.Visible  = false;	
					}
					else if(OpMode == "CANCEL")
					{				
						this.cmdCancle.Style["display"] ="inline";
						this.cmdModify1.Style["display"] ="inline";
						this.cmdViewDetails.Style["display"] ="inline";
						this.cmdCancle.Disabled = false;
						//this.cmdReject.Visible = false; 
						this.cmdRelease.Style["display"] ="none";
						this.cmdReject.Style["display"] ="none";

						this.lblTitle.Text = "Cancel KYC Detail(s)" ;

						//this.StatusBind() ;			
						ListItem oList = new ListItem ("Cancel candidate",AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +","+AccountManager.STATE_RELEASED_AT_BO );
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);
						//this.lstStatus.Visible = false ; 

						this.lblStatus.Text  = "" ;
						this.lstStatus.Visible  = false;
					}
					else if(OpMode=="REJECT")
					{				
						this.cmdReject.Style["display"] ="inline";
						this.cmdReject.Disabled = false;
						//this.cmdReject.Visible = false; 
						this.cmdCancle.Style["display"] ="none";
						this.cmdRelease.Style["display"] ="none";
						this.cmdModify1.Style["display"] ="inline";
						this.cmdViewDetails.Style["display"] ="inline";	
			
						this.lblTitle.Text = "Reject KYC Detail(s)" ;
						
						ListItem oList = new ListItem ("Rejection candidate",AccountManager.STATE_REGISTERED_AT_BO + "," + AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +","+AccountManager.MODIFIED);
						oList.Selected = true ;
						this.lstStatus.Items.Add(oList);

						this.lblStatus.Text  = "" ;
						this.lstStatus.Visible  = false;
					}
					else if(OpMode=="VIEW_NEW")
					{
						this.cmdModify1.Style["display"] ="inline";
						this.cmdViewDetails.Style["display"] ="inline";
						this.cmdReject.Style["display"] ="none";
						this.cmdReject.Disabled = false;
						//this.cmdReject.Visible = false; 
						this.cmdCancle.Style["display"] ="none";
						this.cmdRelease.Style["display"] ="none";
						this.lblTitle.Text = "Search New KYC Detail(s)" ;
						this.StatusBind() ;	
						this.lblStatus.Text  = "Status" ;
						this.lstStatus.Visible  = true;
					}
				
					else if(OpMode=="VIEW_EXST")
					{
						this.cmdModify1.Style["display"] ="inline";
						this.cmdViewDetails.Style["display"] ="inline";
						this.cmdReject.Style["display"] ="none";
						this.cmdReject.Disabled = false;
						//this.cmdReject.Visible = false; 
						this.cmdCancle.Style["display"] ="none";
						this.cmdRelease.Style["display"] ="none";
						this.lblTitle.Text = "Search KYC Modification Detail(s)" ;
						this.StatusBind() ;	
						this.lblStatus.Text  = "Status" ;
						this.lstStatus.Visible  = true;
					}
					else if(OpMode=="VIEW_REG")
					{
						this.cmdModify1.Style["display"] ="none";
						this.cmdViewDetails.Style["display"] ="inline";
						this.cmdReject.Style["display"] ="none";
						this.cmdReject.Disabled = false;
						//this.cmdReject.Visible = false; 
						this.cmdCancle.Style["display"] ="none";
						this.cmdRelease.Style["display"] ="none";
						this.lblTitle.Text = "Search Registered KYC Detail(s)" ;
						this.StatusBind() ;	
						this.lblStatus.Text  = "Status" ;
						this.lstStatus.Visible  = true;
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

						this.lblTitle.Text = "Search New KYC Detail(s)" ;
						this.StatusBind() ;	
						this.lblStatus.Text  = "Status" ;
						this.lstStatus.Visible  = true;
					}

//AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +","+AccountManager.STATE_RELEASED_AT_BO 

					if (x.StatusCode ==  AccountManager.STATE_CAPTURED_AT_BO.ToString() + "," + AccountManager.STATE_RELEASED_AT_BO.ToString() + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION.ToString()+ "," +","+AccountManager.STATE_RELEASED_AT_BO.ToString())				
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
					
					this.PageBind(this.PageSize,x.PageNumber,false) ;					
					Session["KRAFilter"] = null ;	
				}
				else
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"x is null"); 
				}
			}

			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"1["+ sBDOPId +"]");

			sBDOPId = this.hdnBDOPId.Value;
			
			lblStatus.Visible=true;
			
			if(OpAction == "")
			{
				if(sBDOPId == "RELEASE")
				{
				
					this.cmdRelease.Style["display"] ="inline";
					this.cmdRelease.Disabled = false;
					//this.cmdReject.Visible = false; 
					this.cmdReject.Style["display"] ="none";
					this.cmdCancle.Style["display"] ="none"; 
					this.cmdModify1.Style["display"] ="inline";
					this.cmdViewDetails.Style["display"] ="inline";
					//this.cmdAuthorise.Attributes.Add("onClick","return cmdAuthorise_onClientClick()") ;	

                    ListItem oList = new ListItem("Release candidate", AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.MODIFIED);
                    oList.Selected = true;
                    this.lstStatus.Items.Add(oList);
				}
				else if(sBDOPId == "CANCEL")
				{				
					this.cmdCancle.Style["display"] ="inline";
					this.cmdCancle.Disabled = false;
					//this.cmdReject.Visible = false; 
					this.cmdRelease.Style["display"] ="none";
					this.cmdReject.Style["display"] ="none";
					this.cmdModify1.Style["display"] ="inline";
					this.cmdViewDetails.Style["display"] ="inline";
					//this.cmdCancel.Attributes.Add ("onClick" ,"return cmdCancel_onClientClick()");
				}
				else if(sBDOPId == "REJECT")
				{				
					this.cmdReject.Style["display"] ="inline";
					this.cmdReject.Disabled = false;
					//this.cmdReject.Visible = false; 
					this.cmdCancle.Style["display"] ="none";
					this.cmdRelease.Style["display"] ="none";
					this.cmdModify1.Style["display"] ="inline";
					this.cmdViewDetails.Style["display"] ="inline";						
				}
				else if(sBDOPId=="VIEW_REG")
				{
					this.cmdViewDetails.Style["display"] ="inline";
					this.cmdRelease.Style["display"] ="none";
					this.cmdViewDetails.Disabled = false;
					//this.cmdReject.Visible = false; 
					this.cmdCancle.Style["display"] ="none";
					this.cmdReject.Style["display"] ="none";
					this.cmdModify1.Style["display"] ="none";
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
				}

				
			}
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Load of" + this.Page.ToString()); } 
			catch {Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End Page_Load of" + this.Page.ToString());  }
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
			Session["KRAFilter"] = null ;		
			this.cmdModify1.Visible = true;
			//this.cmdView.Visible = true;
			this.cmdNext.Visible = true ;
			this.cmdPrev.Visible = true ; 
			this.cmdFirst.Visible = true;
			this.cmdLast.Visible = true; 		
			
		}		
		private void StatusBind()
		{
			eDPBOS.NSDL.NSDLBOMaster oBoMaster = new NSDLBOMaster(); 
			oBoMaster.NSDLDataConnection = this.oNSDLCon ;
			//oBoMaster.DataConnection  = this.oSYSCon  ;

			oDVTransactionStatus = oBoMaster.GetDVBOSTransactionStatus(); 
			//Data View is updated for replace DPM into KRA and CDAS into KRA
			if(oDVTransactionStatus!=null)
			{
				if(oDVTransactionStatus.Table!=null)
				{
					if(oDVTransactionStatus.Table.Rows.Count>0)
					{
						for(int i=0;i<oDVTransactionStatus.Table.Rows.Count;i++)
						{
							string strval = oDVTransactionStatus.Table.Rows[i]["DESCRIPTION"].ToString();
							strval=strval.Replace("DPM","KRA");
							strval=strval.Replace("CDAS","KRA");
							oDVTransactionStatus.Table.Rows[i]["DESCRIPTION"]=strval;
						}
					}
				}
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
			System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true ); 
			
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
	
				eDPBOS.NSDL.KRAManager oKRAmngr =  new eDPBOS.NSDL.KRAManager();		

				dsKRAAccountList = new DataSet();
				
				DateTime dtFromDate;
				DateTime dtToDate;
				decimal dClientId;
				if(txtClientId.Value.Trim() != "")
					dClientId = Decimal.Parse( txtClientId.Value.Trim());
				else
					dClientId =0;

				statusCode= this.lstStatus.Items[this.lstStatus.SelectedIndex].Value.ToString().Trim();										
				
				if((txtFromEntryDate.Value.Length != 0)&& (this.txtFromEntryDate.Value != "dd/mm/yyyy"))
					dtFromDate = System.DateTime.Parse(txtFromEntryDate.Value.ToString().Trim(),format);
				else
					dtFromDate = System.DateTime.MinValue;

				if((txtToEntryDate.Value.Length != 0)&& (this.txtToEntryDate.Value != "dd/mm/yyyy"))
					dtToDate = System.DateTime.Parse(txtToEntryDate.Value.ToString().Trim(),format);
				else
					dtToDate = System.DateTime.MinValue;

				oKRAmngr.dataConnectionNSDL  = this.oNSDLCon ;	
				int totalRecs=0;		

				bool  searchforIND  =
					this.chkLstAcctType.Items.FindByValue(KRAManager.ACCOUNT_TYPE_INDIVIDUAL).Selected;     
				bool searchforNONIND = 
					this.chkLstAcctType.Items.FindByValue(KRAManager.ACCOUNT_TYPE_NONIND ).Selected;     
				
				string sMode="";
				if(this.hdnBDOPId.Value.Trim() =="" )
					sMode=OpMode;
				else
					sMode=this.hdnBDOPId.Value.Trim();

				dsKRAAccountList= oKRAmngr.GetNewKRAAccounts(
					this.txtPAN.Value.Trim(),
					this.txtKRAHolder.Value.Trim(),
					this.txtAcctId.Value.Trim(), 
					dClientId,
					this.txtIntRefNo.Value.Trim(),
					statusCode,
					dtFromDate, 
					dtToDate,
					searchforIND,
					searchforNONIND,
					sMode,
					currentPage,
					pageSize,
                    txtModifiedBy.Value.ToString().Trim(),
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

				if (dsKRAAccountList == null )				
				{
					this.lblMsg.Text  = "["+oKRAmngr.GetLastError()+"]"; 
					return ;				
				}
				
				//cmdModify1.Disabled=true;
				

				if(dsKRAAccountList.Tables[0].Rows.Count != 0 )
				{					
					this.lblMsg.Text = "";
					XmlDataDocument doc = new XmlDataDocument(dsKRAAccountList);
					this.XmlKRAAccountLookup.Document = doc;
					if(this.hdnKRAType.Value=="NDML")
					{
						this.XmlKRAAccountLookup.TransformSource = "css/KRAAcctSearch.xslt";
					}
					else
					{
						this.XmlKRAAccountLookup.TransformSource = "css/KRAAcctSearchForCVL.xslt";
					}

					this.cmdViewDetails.Style["display"] ="inline";
					this.trPaging.Style["display"] = "inline";
					//KRAAcctSearchForCVL.xslt
				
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
				this.lblMsg.Text =   "frmKYCSearchAccounts.aspx" + ex.Message;			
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
		
			this.hdnCurrentPage.Value =	pageindex.ToString(); 			
			PageBind(PageSize,pageindex,false);			
			if (pageindex<= 1 )
			{
				this.cmdPrev.Enabled = false ; 
				this.cmdFirst.Enabled = false;
			}
			
		}
		

		
		private void cmdSearchClientAcct_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;

			
			//Session["KRAFilter"] = null ;	
			this.cmdModify1.Visible = true;
			//this.cmdView.Visible = true;
			this.cmdNext.Visible = true ;
			this.cmdPrev.Visible = true ;
			this.cmdFirst.Visible = true;
			this.cmdLast.Visible = true;
			/*if(sBDOPId.ToUpper() == "VIEW_EXST")
			{
				//this.cmdViewreport.Visible  = false; 
				this.cmdModify1.Visible = false;
			}*/

			this.hdnCurrentPage.Value = "1" ;
			this.currentpg.Text  = "0";
			CurrentPage  =1;			
			currentpg.Text= CurrentPage.ToString();
			PageBind(PageSize,1,false);		
		}

		
		private void cmdFirst_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			CurrentPage =1;
			currentpg.Text=CurrentPage.ToString();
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
			int pageindex = System.Int32.Parse(this.currentpg.Text); 
			PageBind(PageSize,pageindex,false);
		
		}
		
		private void cmdViewDetails_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			
			ManageAccounts("VIEW");
		}

		
		private void ManageAccounts(string sProcessMode)
		{
			KRAFilterSession  oFilterSession =  new KRAFilterSession();

			if(this.txtClientId.Value.Trim() != "")
				oFilterSession.ClientId =Decimal.Parse(this.txtClientId.Value.Trim()) ;
			else
				oFilterSession.ClientId =0;

			if(sBDOPId != "")
				oFilterSession.OpMode=sBDOPId;
			else
				oFilterSession.OpMode=OpMode;

			oFilterSession.FormAction=OpAction;

			oFilterSession.KRAName=this.txtKRAHolder.Value.Trim();			
			
			oFilterSession.PAN=this.txtPAN.Value.Trim();
	
			oFilterSession.AcctId  = this.txtAcctId.Value.Trim() ;
			oFilterSession.IntRefNo = this.txtIntRefNo.Value.Trim(); 
			
			oFilterSession.StatusCode = this.lstStatus.SelectedItem.Value ;			
			
			oFilterSession.ToDate     =    this.txtToEntryDate.Value;
			oFilterSession.FromDate  =  this.txtFromEntryDate.Value;			
			
			oFilterSession.PageNumber = System.Int32.Parse( this.currentpg.Text ); 
			oFilterSession.ind = this.chkLstAcctType.Items.FindByValue(KRAManager.ACCOUNT_TYPE_INDIVIDUAL).Selected;     
			oFilterSession.NonIndv =this.chkLstAcctType.Items.FindByValue(KRAManager.ACCOUNT_TYPE_NONIND).Selected;
			oFilterSession.ModifiedBy = ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId;  //KN
			Page.Session.Add("KRAFilter" , oFilterSession);			
 
			string SelectedBoREfId = "";
			string sKRAType =hdnKRAType.Value.Trim();
			string BoStatus="",sFormAction;
			
			SelectedBoREfId = this.HdnBoRefNo.Value.Trim() ; 
			KRAFilterSession tmp = (KRAFilterSession) Session["KRAFilter"];
			if(tmp == null)
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Session is null");
			else
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Session is not null");

			
			
			//BoStatus = this.hdnBoStatus.Value;
			
			sFormAction=oFilterSession.OpMode;
			
			if(sFormAction=="")
			{
				if(sProcessMode == "CANCEL" ||sProcessMode == "RELEASE" || sProcessMode == "REJECT") 
				{
					sFormAction=sProcessMode;
				}
			}
			 
			Server.Transfer("frmKYCAccountOpening.aspx?BoRefId="+ SelectedBoREfId+ "&KRAType="+sKRAType+ "&Mode="+sProcessMode+ "&FormAction="+sFormAction) ;
			
		}

		private void cmdRelease_ServerClick(object sender, System.EventArgs e)
		{
			ManageAccounts("RELEASE");
		}

		private void cmdReject_ServerClick(object sender, System.EventArgs e)
		{
			ManageAccounts("REJECT");
		}

		private void cmdCancle_ServerClick(object sender, System.EventArgs e)
		{
			ManageAccounts("CANCEL");
		}

		private void cmdModify_ServerClick(object sender, System.EventArgs e)
		{
			ManageAccounts("MODIFY");
		}
		
	}
}
