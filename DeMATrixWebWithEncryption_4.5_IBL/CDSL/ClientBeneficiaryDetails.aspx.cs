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
using eDPBOS.CDSL.Components;
using OfficeOpenXml;

namespace eDPBOS.CDSL
{

	/// <summary>
	/// Summary description for ClientBeneficiaryDetails.
	/// </summary>
	/// 
	public class ClientBeneficiaryDetails : System.Web.UI.Page
	{
		protected System.Data.SqlClient.SqlConnection oSYSCon ;
		protected System.Data.SqlClient.SqlConnection oCDSLCon;
		private eDPBOS.ConnectionManager oConnMngr = null ; 
		private eDPBOS.ConnectionManager oCDSLMngr  = null ; 
		private eDPBOS.UserSession oUserSession = null ;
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
		protected DataSet dsAccount = null ;		
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrentPage;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtAcctType;
		protected int PageSize = 20 ;
		protected System.Web.UI.WebControls.Button cmdForceRelease;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtLastModifiedOn;
		protected string statusCode = "0" ;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNumberOfRecords;
		protected System.Web.UI.WebControls.Label lblPageDetails;
		protected System.Web.UI.WebControls.Label lblMsg;
		protected System.Web.UI.WebControls.TextBox txtName;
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
		protected System.Web.UI.HtmlControls.HtmlInputText txtFromClientId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtToClientId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPanelDisplay;
		private bool bSessionExpired = false ;
		protected System.Web.UI.WebControls.Button cmdFirst;
		protected System.Web.UI.WebControls.Label TotalPg;
		protected System.Web.UI.WebControls.Label currentpg;
		protected System.Web.UI.WebControls.Button cmdLast;
		protected System.Web.UI.WebControls.DropDownList lstBeneficiaryStatus;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchClientAcct;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBoStatus;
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
		protected System.Web.UI.HtmlControls.HtmlSelect lstAuthoType;
		//protected System.Web.UI.HtmlControls.HtmlSelect lstStatus;	
		protected System.Web.UI.WebControls.DropDownList lstStatus;
		protected System.Web.UI.HtmlControls.HtmlInputText txtEntryOnFrm;
		protected System.Web.UI.HtmlControls.HtmlInputText txtEntryOnTo;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdExportToExcel;


        private void Page_PreRender(object sender, System.EventArgs e)
		{
			if (bSessionExpired)
			{
				string sClientScript;
				sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
				this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);
			}
			int cnt=0;
			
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
					oCDSLMngr .ReleaseDBConnection(); 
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
			oAM.dataConnection = this.oCDSLCon ;				
			string script = "";		
			script += "<xml id='XMLAccntTypesDetails'>" ;		
			script += oAM.GetBeneficiaryAccountTypesDetailsXML();
			script += "</xml>" ;		
			this.RegisterClientScriptBlock("xml", script);			
		}
		private void Page_Load(object sender, System.EventArgs e)
		{				
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); }
			cmdView.Attributes.Add ("onClick","return cmdViewClick() ;");	
		 	oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
				,Application["SYS_DATABASE"].ToString() );		
			oCDSLMngr  = new eDPBOS.ConnectionManager (Application["CDSL_DB_SERVER"].ToString() 
				,Application["CDSL_DATABASE"].ToString() );							
			oUserSession = (UserSession)Session["USER_SESSION"];		
			if(oUserSession == null) 
			{
				this.lblMsg.Text = "Session expired.<br>";
				this.lblMsg.Text += "<a href=\"../core/login.aspx?ERR=SESSION TIMEOUT&UID=\">Login again</a>";				
				//oCDSLConn = oConnMngr.GetDefaultDBConnection(); 
				bSessionExpired = true;
				return;
			}		
			else
			{
				oConnMngr.ClearError(); 			
				oSYSCon = oConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());
				oCDSLCon = oCDSLMngr .GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());						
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
				this.hdnBDOPId.Value= Request.QueryString["DBOP_ID"];
			}
			else
			{
			}
						
			this.hdnCurrentUserId.Value = oUserSession.UserId.ToString();

			string OpID="";
			if(Request.QueryString["DBOP_ID"]!=null)
			{
				OpID= Request.QueryString["DBOP_ID"];
			}
			
			if(OpID=="VIEW_NEW")
				this.lblTitle.Text = "Beneficiary Account Search (New Accounts)" ;

			if(OpID=="VIEW_EXST")
				this.lblTitle.Text = "Beneficiary Account Search";

			if(OpID=="37_NEW")
				this.lblTitle.Text = "Beneficiary Account Search (New Accounts)";

			if(OpID=="37_EXST")
				this.lblTitle.Text = "Beneficiary Account Search";

			

			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"["+ sBDOPId+"]"); 
			if(!Page.IsPostBack)
			{	
				//outXmlForBeneficiaryAcctTypes();
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"is not post back");
				//date mask 
				//date mask 
				this.txtEntryOnFrm.Attributes["onkeydown"] = "date_onkeydown()";
				this.txtEntryOnTo.Attributes["onkeydown"] = "date_onkeydown()";
				System.Web.UI.WebControls.ListItem oNewListItemIND  =
					new System.Web.UI.WebControls.ListItem();
										
				this.hdnCurrentPage.Value = "1";	
				this.currentpg.Text = "1";
				this.StatusBind();

				this.cmdViewreport.Style["display"] = "none";
				/// code changed by ravi as by default it was showing records on load
				/// 

				sBDOPId = this.hdnBDOPId.Value.Trim();   

				DisableControl(sBDOPId);

				BeneficiaryFilterSession x ;
				x = (BeneficiaryFilterSession) Session["Filter"];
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
					
					this.txtEntryOnFrm.Value = x.FromDate.ToString();
					this.txtEntryOnTo.Value = x.ToDate.ToString();
					this.txtFromClientId.Value = x.FromClientId.ToString();
					this.txtToClientId.Value = x.ToClientId.ToString();
					this.hdnBDOPId.Value = x.sBDOPId.ToString();						
					this.hdnCurrentPage.Value =	x.PageNumber.ToString();	
					this.htxtCommand.Value   = x.command.ToString()  ; 
					this.currentpg.Text = x.PageNumber.ToString();	 
					 				
					DisableControl(this.hdnBDOPId.Value.Trim());
					this.PageBind(this.PageSize,x.PageNumber,false) ;					
					Session["Filter"] = null ;	
				}
				else
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"x is null"); 
				}
				
								
			}

			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"1["+ sBDOPId +"]");

			sBDOPId = this.hdnBDOPId.Value;
			
			lblStatus.Visible=true;
			//lblBenfStatus.Visible=true;

			if(sBDOPId == "37_EXST")
			{
                this.cmdExportToExcel.Style["display"] = "none";
            }

            if (sBDOPId == "37_NEW")
			{
                this.cmdExportToExcel.Style["display"] = "none";
            }


            if (sBDOPId == "VIEW_EXST")
			{
                //this.cmdExportToExcel.Style["display"] = "none";
            }

            if (sBDOPId == "VIEW_NEW")
			{
                this.cmdExportToExcel.Style["display"] = "none";
            }

            if (sBDOPId == "RELEASE_ACCTS")
			{
				this.cmdAuthorise.Enabled = true;
				this.cmdReject.Visible = false; 
				this.cmdCancel.Style["display"] ="none"; 
				this.cmdAuthorise.Attributes.Add("onClick","return cmdAuthorise_onClientClick()") ;	
			}
			else if(sBDOPId == "CANCEL_ACCT")
			{				
				this.cmdAuthorise.Visible = false;
				this.cmdReject.Visible = false;
				this.cmdCancel.Attributes.Add ("onClick" ,"return cmdCancel_onClientClick()");
			}
			else if(sBDOPId == "REJECT_ACCTS")
			{				
				this.cmdAuthorise.Visible = false;
				this.cmdCancel.Style["display"] ="none";
				this.cmdReject.Attributes.Add ("onClick" ,"return cmdReject_onClientClick()");												
			}
			else if(sBDOPId == "RELEASE_PENDING_ACCTS")
			{				
				this.cmdModify.Visible = false;
				this.cmdCancel.Style["display"] ="none";
				this.cmdReject.Attributes.Add ("onClick" ,"return cmdReject_onClientClick()");												
			}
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
			this.cmdFirst.Click += new System.EventHandler(this.cmdFirst_Click);
			this.cmdPrev.Click += new System.EventHandler(this.cmdPrev_Click);
			this.cmdNext.Click += new System.EventHandler(this.cmdNext_Click);
			this.cmdLast.Click += new System.EventHandler(this.cmdLast_Click);
			this.cmdForceRelease.Click += new System.EventHandler(this.cmdForceRelease_Click);
			this.cmdSearchClientAcct.ServerClick += new System.EventHandler(this.cmdSearchClientAcct_ServerClick);
			this.cmdViewreport.ServerClick += new System.EventHandler(this.cmdViewreport_ServerClick);
            this.cmdExportToExcel.ServerClick += new System.EventHandler(this.cmdExportToExcel_ServerClick);
			this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);
			this.PreRender += new System.EventHandler(this.Page_PreRender);

		}
        #endregion

        //Dinesh P | ADD Beneficiary Circular | 18092025
        //Export to Excel Report for beneficiary
        private void cmdExportToExcel_ServerClick(object sender, EventArgs e)
        {
            try
            {
                //UCCLinkDeLink oLink = new UCCLinkDeLink();
                BeneficiaryAccount oAcct = new BeneficiaryAccount();
                dsAccount = new DataSet();

                string sFromDate = this.txtEntryOnFrm.Value.Trim();
                string sToDate = this.txtEntryOnTo.Value.Trim();
                int fromYear = 0;
                int fromMonth = 0;
                int fromDay = 0;
                int toYear = 0;
                int toMonth = 0;
                int toDay = 0;

                //string PanNo = this.txtPAN.Value.ToString().Trim();
                //string ClientId = this.txtClientId.Value.ToString().Trim();
                string sFromClientId = this.txtFromClientId.Value.ToString().Trim();
                string sToClientId = this.txtToClientId.Value.ToString().Trim();
                string sStatus = this.lstStatus.SelectedValue.ToString().Trim();
                //string UCC = this.txtUCC.Value.ToString().Trim();

                DateTime fromDate;
                if (sFromDate.Trim() != "dd/mm/yyyy" && sFromDate.Trim() != "")
                {
                    fromYear = System.Int32.Parse(sFromDate.Substring(6, 4));
                    fromMonth = System.Int32.Parse(sFromDate.Substring(3, 2));
                    fromDay = System.Int32.Parse(sFromDate.Substring(0, 2));
                    fromDate = new DateTime(fromYear, fromMonth, fromDay);
                }
                else
                {
                    fromDate = DateTime.MinValue;
                }

                DateTime toDate;
                if (sToDate.Trim() != "dd/mm/yyyy" && sToDate.Trim() != "")
                {
                    toYear = System.Int32.Parse(sToDate.Substring(6, 4));
                    toMonth = System.Int32.Parse(sToDate.Substring(3, 2));
                    toDay = System.Int32.Parse(sToDate.Substring(0, 2));
                    toDate = new DateTime(toYear, toMonth, toDay);
                }
                else
                {
                    toDate = DateTime.MinValue;
                }
                oAcct.CDSLDataConnection = this.oCDSLCon;
                int totalRecs = 0;
                int currentPage = 1;
                int PageSize = 99999999;

                string OP_ID = hdnBDOPId.Value.Trim();

                if (Request.QueryString["op_id"] != null)
                {
                    OP_ID = Request.QueryString["op_id"];
                }

                dsAccount = oAcct.GetBeneficiaryDetails(
                    sFromClientId,
                    sToClientId,
                    sStatus,
                    fromDate,
                    toDate,
                    this.oUserSession.UserId.ToString(),
                    currentPage,
                    PageSize,
                    OP_ID,
                    ref totalRecs);

                string RPT_DIR = Application["RPT_FILES_PATH"].ToString();
                string Cur_Time = System.DateTime.Now.ToString("yyyyMMddHHmmssms");

                if (dsAccount == null)
                {
                    this.lblMsg.Text = "No Record Found";
                    return;
                }
                else
                {
                    this.lblMsg.Text = "";
                    //Export to Excel code added by Abhilash
                    DataTable dt = dsAccount.Tables[0];

                    string today = DateTime.Now.ToString("ddmmyyyyhhmmssfff");
                    string ExcelName = "";
                    ExcelName = RPT_DIR + "BeneficiaryDetails_" + Cur_Time + this.oUserSession.SessionId.ToString().Trim() + ".xlsx";

                    ExcelWorkSheet XL = new ExcelWorkSheet();
                    string ReportPath = ExcelName;
                    ExcelRangeBase range = XL.AddDataTable(dt);
                    //List<String> lst_groupByColumns = new List<string>();

                    //lst_groupByColumns.Add(dt.Columns[0].ColumnName.ToString());
                    //ColumnLables[] SummaryColumns = { new ColumnLables { CName = dt.Columns[0].ToString(), DName = dt.Columns[0].ToString(), SFunction = new OfficeOpenXml.Table.PivotTable.DataFieldFunctions() } };

                    //XL.AddPivotTable(range, dt.TableName, lst_groupByColumns, SummaryColumns, 0);

                    XL.Save(ReportPath);



                    if (bSessionExpired) return;
                    this.cmdNext.Visible = true;
                    this.cmdPrev.Visible = true;
                    this.cmdFirst.Visible = true;
                    this.cmdLast.Visible = true;
                    CurrentPage = System.Int32.Parse(this.hdnCurrentPage.Value);
                    currentpg.Text = CurrentPage.ToString();
                    int pageindex = System.Int32.Parse(this.hdnCurrentPage.Value) + 1;
                    //int pageindex = System.Int32.Parse(this.currentpg.Text);
                    PageSize = 20;
                    this.hdnCurrentPage.Value = pageindex.ToString();
                    currentpg.Text = pageindex.ToString();
                    PageBind(PageSize, pageindex, false);

                    //this.lblPageDetails.Text =  "</b>"+" Total records :<b>" + totalRecs +"</b>" ;
                    this.lblPageDetails.Text = "Page number :<b>" + CurrentPage + "</b>" + " Total records :<b>" + totalRecs + "</b>";

                    int totpage = (totalRecs % PageSize != 0) ? (totalRecs / PageSize) + 1 : (totalRecs / PageSize);
                    hdnLastPage.Value = totpage.ToString();
                    this.lblPageDetails.Text = "Page :<b>" + CurrentPage + "of " + totpage + "</b>";
                    this.lblTotRecs.Text = " Total records :<b>" + totalRecs + "</b>";

                    if (totalRecs > CurrentPage * this.PageSize)
                    {
                        this.cmdNext.Enabled = true;
                        this.cmdLast.Enabled = true;
                    }
                    else
                    {
                        this.cmdNext.Enabled = false;
                        this.cmdLast.Enabled = false;
                    }
                    int TotalPages = (totalRecs % PageSize != 0) ? (totalRecs / PageSize) + 1 : (totalRecs / PageSize);
                    TotalPg.Text = TotalPages.ToString();

                    string VIEW_DIR = Application["VIEW_RPT_FILES_PATH"].ToString();
                    string ViewFilePath = "";

                    ViewFilePath = VIEW_DIR + "BeneficiaryDetails_" + Cur_Time + this.oUserSession.SessionId.ToString().Trim() + ".xlsx";

                    this.RegisterClientScriptBlock("", "<script>window.open('" + ViewFilePath + "');</script>");

                }

            }
            catch (Exception ex)
            {
                this.lblMsg.Text = "ClientBeneficiaryDetails.aspx " + ex.Message;
            }
        }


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
			eDPBOS.CDSL.CDSLBOMaster oBoMaster = new CDSLBOMaster(); 
			oBoMaster.DataConnection = this.oCDSLCon ;

				oDVTransactionStatus = oBoMaster.GetDVBOSTransactionStatus();
				this.lstStatus.DataSource = oDVTransactionStatus;
				this.lstStatus.DataBind();

				//this.oDVBeneficiaryStatus = oBoMaster.GetDVBOSBeneficiaryStatus();
				//this.lstBeneficiaryStatus.DataSource = oDVBeneficiaryStatus;
				//this.lstBeneficiaryStatus.DataBind();

				// to insert "ALL" at first position
				ListItem itm1 = this.lstStatus.Items[0];

				ListItem itm = new ListItem("ALL", "0");
				this.lstStatus.Items.Insert(0, itm);
				//ListItem itmall = new ListItem("ALL", "0");
				//this.lstBeneficiaryStatus.Items.Insert(0, itmall);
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
				//eDPBOS.NSDL.AccountManager oAcctmngr =  new eDPBOS.NSDL.AccountManager();	
				BeneficiaryAccount oAcct =new BeneficiaryAccount();
				dsAccount = new DataSet();
				string sFromDate = this.txtEntryOnFrm.Value.Trim();
				string sToDate = this.txtEntryOnTo.Value.Trim();
				int fromYear = 0 ;
				int fromMonth = 0 ;
				int fromDay = 0;
				int toYear = 0;
				int toMonth = 0;
				int toDay = 0;	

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
				oAcct.CDSLDataConnection = this.oCDSLCon ;	
				int totalRecs=0;											

				string OP_ID=hdnBDOPId.Value.Trim();

				if(Request.QueryString["op_id"]!=null)
				{
					OP_ID=Request.QueryString["op_id"];
				}

				dsAccount	= 	oAcct.GetBeneficiaryDetails(
					this.txtFromClientId.Value,
					this.txtToClientId.Value,
					this.lstStatus.SelectedValue,
					fromDate, 
					toDate,
					this.oUserSession.UserId.ToString(),
					currentPage,
					pageSize,
					OP_ID, ref totalRecs) ;									
					
				this.lblPageDetails.Text =  "Page number :<b>" + currentPage +"</b>"+" Total records :<b>" + totalRecs +"</b>" ; 

				int totpage = (totalRecs%PageSize !=0)?(totalRecs/PageSize)+1:(totalRecs/PageSize);
				hdnLastPage.Value  = totpage.ToString(); 
				if (totpage == 0)
						totpage=1;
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

				int TotalPages = totalRecs / PageSize + 1;
				TotalPg.Text = TotalPages.ToString();
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Total Pages " + TotalPg.Text);

				if ( dsAccount == null )				
				{
						this.lblMsg.Text  = "No Records Found";
						cmdViewreport.Style["display"] = "none";
						return ;				
				}
				
				cmdModify.Enabled=false;
				
				if(dsAccount.Tables[0].Rows.Count != 0 )
				{					
					this.lblMsg.Text = "";
					if(sBDOPId == "CANCEL_ACCT") 
					{
						this.XmlClientAccountLookup.TransformSource 
							="css/ClientAccountHelpListCancel.xslt";						
					}
					else if (sBDOPId == "REJECT_ACCTS" )
					{
						this.XmlClientAccountLookup.TransformSource 
							= "css/BenfAccountReject.xslt";											
					}
					else if(sBDOPId == "RELEASE_ACCTS")	
					{
						this.XmlClientAccountLookup.TransformSource 
							= "css/BenfAccountHelpList.xslt";											
					}	
					else if(sBDOPId == "RELEASE_PENDING_ACCTS")	
					{
						this.XmlClientAccountLookup.TransformSource 
							="css/POAAccountHelpList.xslt";											
					}	
					else
					{
						this.XmlClientAccountLookup.TransformSource
							= "css/BenfAccountHelpListView.xslt";											
					}
					if (retValueReleaseOprtn.Count!=0 || this.retValueCancelOprtn.Count  !=0)
					{	// error array have some error messages hence use response xsl					
						ArrayList retValue = new ArrayList();
						if(sBDOPId == "CANCEL_ACCT")
						{
							this.XmlClientAccountLookup.TransformSource
								="css/ClientAccountHelpListCancelResp.xslt";						
							retValue = retValueCancelOprtn ;
						}
						else if (sBDOPId == "REJECT_ACCTS")
						{
							this.XmlClientAccountLookup.TransformSource
								= "css/BenfAccountRejectResp.xslt";						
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
						oTable = dsAccount.Tables["BeneficiaryDetails"];												
						oTable.Columns.Add("RESPONSE")  ;
						foreach(CDSL.AccountResponse retVal in retValue)
						{				
							foreach (DataRow oRow in oTable.Rows)
							{								
								if  ( oRow["BENEFICIARY_REQUEST_ID"].ToString().Trim() == retVal.clientId)
								{
									oRow["RESPONSE"] = retVal.retMessage  ; 									
								}
							}
							
						}		
						dsAccount.Tables.Remove("BeneficiaryDetails")  ;
						dsAccount.Tables.Add(oTable);
					}
					XmlDataDocument docClientAccntList = new XmlDataDocument(dsAccount); 				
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
						this.StatusBind() ;			
						this.lblTitle.Text = "Release Beneficiary Account(s)" ; 
						/*new added modified for release*/
						ListItem oList = new ListItem ("Release candidate",AccountManager.STATE_CAPTURED_AT_BO  + "," + AccountManager.MODIFIED+ "," + AccountManager.REJECTED_BY_DPM_IMPORT);
						oList.Selected = true ;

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
						this.StatusBind() ;			
						this.lblTitle.Text = "Release Beneficiary Account(s)";
						this.hdnCurrentPage.Value = "1" ;	
						this.currentpg.Text  = "1";
						/*new added modified for release*/
						ListItem oList = new ListItem ("Release candidate",AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION.ToString());
						oList.Selected = true ;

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
						this.StatusBind() ;			
						this.lblTitle.Text = "Reject Beneficiary Account(s)";
						this.hdnCurrentPage.Value =	"1" ;	
						this.currentpg.Text  = "1";
						ListItem oList = new ListItem ("Rejection candidate",AccountManager.STATE_REGISTERED_AT_BO + "," + AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +","+AccountManager.MODIFIED);
						oList.Selected = true ;

						this.cmdAuthorise.Style.Add("display","none");  
						this.cmdCancel.Style["display"]= "none";  					
						this.cmdModify.Style["display"] =  "none";
						this.cmdView.Style["display"] 	= 	"inline";
						this.cmdReject.Style["display"]  =	"inline";		
						this.cmdSetRejectionReason.Style["display"]  = "inline";									
					}
					else if (sBDOPId == "CANCEL_ACCT")
					{
			
						this.cmdModify.Visible = true;
						this.cmdView.Visible = true;
						this.cmdNext.Visible = true ;  
						this.cmdPrev.Visible = true ; 															
						this.cmdFirst.Visible = true;
						this.cmdLast.Visible = true; 

						this.StatusBind() ;			
						this.lblTitle.Text = "Cancel Beneficiary Account(s)";
						this.hdnCurrentPage.Value =	"1" ;	
						ListItem oList = new ListItem ("Cancel candidate",AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.REJECTED_BY_DPM_IMPORT + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION +","+AccountManager.MODIFIED);
						oList.Selected = true ;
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
						this.lblTitle.Text = "Beneficiary Account Search";
						string OpID="";
						if(Request.QueryString["DBOP_ID"]!=null)
						{
							OpID= Request.QueryString["DBOP_ID"];
						}

						if(OpID=="VIEW_NEW")
							this.lblTitle.Text = "Beneficiary Account Search (New Accounts)";

						if(OpID=="VIEW_EXST")
							this.lblTitle.Text = "Beneficiary Account Search";

						if(OpID=="37_NEW")
							this.lblTitle.Text = "Beneficiary Account Search (New Accounts)";

						if(OpID=="37_EXST")
							this.lblTitle.Text = "Beneficiary Account Search";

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
					bShowViewButn = oUserManager.CheckUserAccessForOperation(strUserId, OperationManager.CDSL.VIEW_CLIENT_ACCOUNT );	
					bShowAddButn = oUserManager.CheckUserAccessForOperation(strUserId, OperationManager.CDSL.ADD_CLIENT_ACCOUNT );												
					bShowAuthButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.AUTHORISE_CLIENT_ACCOUNT) ;								
					bShowEditButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.EDIT_CLIENT_ACCOUNT);
					bShowCancelButn = oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.CANCEL_CLIENT_ACCOUNT);
					bShowRejectBtn  =oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.REJECT_CLIENT_ACCOUNT);

			
					 if (sBDOPId == "RELEASE_PENDING_ACCTS")
                         this.cmdModify.Visible= false;
					else
						 this.cmdModify.Visible= bShowEditButn;
					this.cmdAuthorise.Visible= bShowAuthButn;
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
		}			
		catch (Exception ex)
		{				
			this.lblMsg.Text = "ClientBeneficiaryDetails.aspx" + ex.Message;			
		}
	
	}

		private void cmdNext_Click(object sender, System.EventArgs e)
		{			
			this.cmdPrev.Enabled = true  ; 
			this.cmdFirst.Enabled = true;
			int pageindex = System.Int32.Parse(currentpg.Text)+ 1; 							
			this.hdnCurrentPage.Value = pageindex.ToString();			
			currentpg.Text = pageindex.ToString();			
			PageBind(PageSize,pageindex,false);
		}

		private void cmdPrev_Click(object sender, System.EventArgs e)
		{		
			this.cmdNext.Enabled  = true  ; 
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

		private void cmdAuthorise_Click(object sender, System.EventArgs e)
		{	
			if (bSessionExpired) return;
			bool forceRelase = false ;
			int BoStatus=0;		
			eDPBOS.CDSL.AccountManager oAcctMngr = new eDPBOS.CDSL.AccountManager();
			BeneficiaryAccount oAcct = new BeneficiaryAccount();
			oAcct.CDSLDataConnection = this.oCDSLCon ;			
			try 
			{
				oAcctMngr.ConnCdsl= this.oCDSLCon ;									
				string id ; 
				DateTime lastTimeStamp;
				char[] delim = {','};
				char[] delimDollar = {'$'};
				string sRetMsg="";
				
				if(Request.Form["chkStatus"]!= null )
				{
					id=Request.Form["chkStatus"].ToString();
					//oAcct.POASIGAcctId=int.Parse(id);
					oAcct.CSVRelease=id;
					oAcct.EntryBy=oUserSession.UserId;
					oAcct.OpMode="R";
					string sStr="";
					//oAcct.UpdateTempTable(oAcct,ref sRetMsg);
					if(oAcct.UpdateTempTable(oAcct,ref sRetMsg,ref sStr))
					{
						this.RegisterClientScriptBlock("","<script>alert('"+sRetMsg+"');</script>");
					}
					else
					{
						this.RegisterClientScriptBlock("","<script>alert('"+sRetMsg+"');</script>");
					}
				}
			}
			catch (Exception ex)
			{
				this.lblMsg.Text = "Release operation exception ," + ex.Message ;
				//oTran.Rollback();				
			}
			//int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);				
			int currentPage = System.Int32.Parse(this.currentpg.Text);				
			PageBind(PageSize,currentPage,true);
		}

		private void cmdModify_Click(object sender, System.EventArgs e)
		{							
			if (bSessionExpired) return;		 
			BeneficiaryFilterSession  BeneficiaryAccountFilter =  new BeneficiaryFilterSession();
			BeneficiaryAccountFilter.FromClientId =this.txtFromClientId.Value  ;
			BeneficiaryAccountFilter.ToClientId=this.txtToClientId.Value;
			BeneficiaryAccountFilter.StatusCode  = this.lstStatus.SelectedValue ;
			BeneficiaryAccountFilter.ToDate     =    this.txtEntryOnTo.Value   ;
			BeneficiaryAccountFilter.FromDate  =  this.txtEntryOnFrm.Value    ;
			BeneficiaryAccountFilter.PageNumber = System.Int32.Parse( this.hdnCurrentPage.Value );
			BeneficiaryAccountFilter.sBDOPId = this.sBDOPId;
			BeneficiaryAccountFilter.sBDOPId = this.hdnBDOPId.Value.Trim();

			BeneficiaryAccountFilter.command  = this.htxtCommand.Value; 

			
			
			Page.Session.Add("Filter" , BeneficiaryAccountFilter);			
 
            //include switch on		BENEFICIARY_TYPE_CODE 	
			this.htxtCommand.Value = "MODIFY";		
			string AccountType = "";
			string Command = ""; 
			string BenfRequestId = "";
			string TimeStamp ="";
			AccountType = this.htxtAcctType.Value ;
			BenfRequestId = this.htxtSelectedItem.Value ; 
			Command = this.htxtCommand.Value ;
			TimeStamp =  this.htxtLastModifiedOn.Value ; 
			string BoStatus="";
			BoStatus = this.hdnBoStatus.Value;
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"hdnBoStatus : "+hdnBoStatus.Value);
			string PROCESS_MODE = hdnBDOPId.Value.Trim();


            //SiddheshG|28-08-2025| tmp commneted below both lines As it is not rquired or No use below - if not add class 'POASigAccount' in CDSL - seperate page. which is presebt in NSDL
            /*
			POASigAccount oPOASigAccount = new POASigAccount();
			oPOASigAccount.DataConnection = this.oCDSLCon;
			*/
            //string strPOAId = oPOASigAccount.GetPOAId(BenfRequestId);


            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(), "PROCESS_MODE : " + PROCESS_MODE);

			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"AccountType : "+AccountType);

			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(), "frmClientBeneficiaryMapping : " + "frmClientBeneficiaryMapping.aspx?BENF_REQUEST_ID=" + BenfRequestId + "&OP_ID="+Command + "&STATUS="+BoStatus+ "&PROCESS_MODE=" + PROCESS_MODE);
			Server.Transfer("frmClientBeneficiaryMapping.aspx?BENF_REQUEST_ID=" + BenfRequestId + "&OP_ID="+Command + "&STATUS="+BoStatus+ "&PROCESS_MODE=" + PROCESS_MODE) ;		
		}

		private void cmdSearchClientAcct_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			this.cmdModify.Visible = true;
			this.cmdView.Visible = true;
			this.cmdNext.Visible = true ;
			this.cmdPrev.Visible = true ;
			this.cmdFirst.Visible = true;
			this.cmdLast.Visible = true;
			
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
						string rejectionReasonCode = "" ;
						if (this.hdnRejectionCode.Value.Trim()!="" )
						rejectionReasonCode 
							= this.hdnRejectionCode.Value.Trim();

						if(!oAcctMngr.RejectBenfClient(id,rejectionReasonCode,lastTimeStamp))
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
				this.hdnRejectionCode.Value = "";
				oTran.Commit();				
			}
			catch (Exception ex)
			{
				this.lblMsg.Text = "Reject operation exception ," + ex.Message ;
				oTran.Rollback();	

			}
			int currentPage = System.Int32.Parse(this.currentpg.Text);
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
			int currentPage = System.Int32.Parse(this.currentpg.Text);
			PageBind(PageSize,currentPage,true);
			
		}

		private void cmdView_Click(object sender, System.EventArgs e)
		{	
			if (bSessionExpired) return;
			BeneficiaryFilterSession  BeneficiaryAccountFilter =  new BeneficiaryFilterSession();
			BeneficiaryAccountFilter.FromClientId = this.txtFromClientId.Value;
			BeneficiaryAccountFilter.ToClientId = this.txtToClientId.Value;
			BeneficiaryAccountFilter.StatusCode = this.lstStatus.SelectedValue;
			BeneficiaryAccountFilter.ToDate = this.txtEntryOnTo.Value;
			BeneficiaryAccountFilter.FromDate = this.txtEntryOnFrm.Value;
			

			BeneficiaryAccountFilter.PageNumber = System.Int32.Parse( this.currentpg.Text ); 
			
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),this.sBDOPId);
			BeneficiaryAccountFilter.sBDOPId = this.sBDOPId;
			BeneficiaryAccountFilter.sBDOPId = this.hdnBDOPId.Value.Trim();

			BeneficiaryAccountFilter.command  = this.htxtCommand.Value; 
			Page.Session.Add("Filter" , BeneficiaryAccountFilter);			
 
			this.htxtCommand.Value = "VIEW";		
			string AccountType = "";
			string Command = ""; 
			string BenfRequestId = "";
			string TimeStamp ="";
			//AccountType = this.htxtAcctType.Value ; 
			BenfRequestId = this.htxtSelectedItem.Value ; 
			Command = this.htxtCommand.Value ;
			TimeStamp =  this.htxtLastModifiedOn.Value ;

			BeneficiaryFilterSession tmp = (BeneficiaryFilterSession) Session["Filter"];
			if(tmp == null)
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Session is null");
			else
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Session is not null");

			string BoStatus="";
			BoStatus = this.hdnBoStatus.Value;
			
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"BoStatus : "+BoStatus);
			
			string PROCESS_MODE = hdnBDOPId.Value.Trim();

			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"POA_MODE : "+ PROCESS_MODE);

			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"AccountType : "+AccountType);

			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"NsdlInvAcct.aspx : "+ "NsdlInvAcct.aspx?BENF_REQUEST_ID=" + BenfRequestId + "&OP_ID="+Command + "&PROCESS_MODE=" + PROCESS_MODE);
			
			Server.Transfer("frmClientBeneficiaryMapping.aspx?BENF_REQUEST_ID=" + BenfRequestId + "&OP_ID=" + Command + "&STATUS=" + BoStatus + "&PROCESS_MODE=" + PROCESS_MODE);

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
				this.lblTitle.Text = "Release Beneficiary Account(s)";
				this.hdnCurrentPage.Value = "1" ;	
				this.currentpg.Text  = "1";
				ListItem oList = new ListItem ("Release candidate",AccountManager.STATE_CAPTURED_AT_BO  + "," + AccountManager.MODIFIED + "," + AccountManager.REJECTED_BY_DPM_IMPORT);
				oList.Selected = true ;
				this.cmdModify.Style["display"]="none";
				this.cmdView.Style["display"]="none";
				this.cmdReject.Style["display"]="none";		
				this.cmdSetRejectionReason.Style["display"]  = "none";
				this.cmdAuthorise.Style["display"] = "none" ;  
				this.cmdCancel.Style["display"] = "none" ;  					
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
				this.lblTitle.Text = "Release Beneficiary Account(s)";
				this.hdnCurrentPage.Value = "1" ;	
				this.currentpg.Text  = "1";
				ListItem oList = new ListItem ("Release candidate",AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION.ToString());
				oList.Selected = true ;
				this.cmdModify.Style["display"]="none";
				this.cmdView.Style["display"]="none";
				this.cmdReject.Style["display"]="none";		
				this.cmdSetRejectionReason.Style["display"]  = "none";
				this.cmdAuthorise.Style["display"] = "none" ;  
				this.cmdCancel.Style["display"] = "none" ;  					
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
				this.lblTitle.Text = "Reject Beneficiary Account(s)";
				this.hdnCurrentPage.Value =	"1" ;	
				this.currentpg.Text  = "1";
				ListItem oList = new ListItem ("Rejection candidate",AccountManager.STATE_REGISTERED_AT_BO + "," + AccountManager.STATE_CAPTURED_AT_BO+ "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION+","+AccountManager.MODIFIED);
				oList.Selected = true ;
				this.cmdAuthorise.Style.Add("display","none");  
				this.cmdCancel.Style["display"]= "none";  					
				this.cmdModify.Style["display"] =  "none";
				this.cmdView.Style["display"] 	= 	"none";
				this.cmdReject.Style["display"]  =	"none";		
				this.cmdSetRejectionReason.Style["display"]  = "none";									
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
				this.lblTitle.Text = "Cancel Beneficiary Account(s)";
				this.hdnCurrentPage.Value =	"1" ;	
				ListItem oList = new ListItem ("Cancel candidate",AccountManager.STATE_CAPTURED_AT_BO + "," + AccountManager.REJECTED_BY_DPM_IMPORT + "," + AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION+","+AccountManager.MODIFIED);
				oList.Selected = true ;
				this.cmdAuthorise.Style.Add("display","none");  
				this.cmdCancel.Style.Add("display","none");  					
				this.cmdModify.Style["display"] =  "none";
				this.cmdView.Style["display"] 	= 	"none";
				this.cmdReject.Style["display"]  =	"none";		
				this.cmdSetRejectionReason.Style["display"]  = "none";														
			}
			else
			{
				this.lblTitle.Text = "Beneficiary Account Search";
				string OpID="";
				if(Request.QueryString["DBOP_ID"]!=null)
				{
					OpID= Request.QueryString["DBOP_ID"];
				}

				if(OpID=="VIEW_NEW")
					this.lblTitle.Text = "Beneficiary Account Search (New Accounts)" ;

				if(OpID=="VIEW_EXST")
					this.lblTitle.Text = "Beneficiary Account Search";

				if(OpID=="37_NEW")
					this.lblTitle.Text = "Beneficiary Account Search (New Accounts)";

				if(OpID=="37_EXST")
					this.lblTitle.Text = "Beneficiary Account Search";
				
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
		
	}
}
