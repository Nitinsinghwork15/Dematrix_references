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
using System.Data.SqlClient;
namespace eDPBOS.NSDL
{
	/// <summary>
	/// Summary description for frmIssueSlipsToNewClients.
	/// </summary>
	public class frmIssueSlipsToNewClients : System.Web.UI.Page
	{
		eDPBOS.ConnectionManager oConnMngr = null;
		eDPBOS.ConnectionManager oNsdlConnMngr = null;		
		private eDPBOS.UserSession oUserSession=null;
		public System.Data.SqlClient.SqlConnection oConn = null;
		public System.Data.SqlClient.SqlConnection oNsdlConn = null;
		public bool bSessionExpired = false;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBranchCode;
		protected System.Web.UI.HtmlControls.HtmlInputText txtFromClientId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtTodate;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearch;
		protected System.Web.UI.HtmlControls.HtmlInputText txtToClientId;
		protected System.Web.UI.HtmlControls.HtmlSelect cmbStatus;
		protected System.Web.UI.WebControls.Button cmdFirst;
		protected System.Web.UI.WebControls.Button CmdPrev;
		protected System.Web.UI.WebControls.Label currentpg;
		protected System.Web.UI.WebControls.Label TotalPg;
		protected System.Web.UI.WebControls.Button cmdNext;
		protected System.Web.UI.WebControls.Button cmdLast;
		protected System.Web.UI.WebControls.Label lblInstructionDetails;
		protected System.Web.UI.HtmlControls.HtmlInputText txtFromDate;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdIssue;
		protected System.Web.UI.WebControls.Label lblTitle;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPageSize;
        protected cDTS_Inward ocDTS = new cDTS_Inward();			
		//view
		int CurrentPage;
		protected System.Web.UI.WebControls.Xml XmlIssueSlipsToNewClients;
		protected System.Web.UI.WebControls.Label lblMessage;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdCancel;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchBranchCode;
		protected System.Web.UI.HtmlControls.HtmlButton cmdClientID;
		protected System.Web.UI.HtmlControls.HtmlButton cmdClientIDTo;
		protected System.Web.UI.HtmlControls.HtmlTable pnlSearch;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlTotalrecoredperpage;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optAllClients;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optClientsRange;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optClientsSelected;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSingleClient;
        protected System.Web.UI.HtmlControls.HtmlInputText hdnClientList;
        
        int PageSize;	
	
		private void Page_Load(object sender, System.EventArgs e)
		{
			// Put user code to initialize the page here

			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); } 
			catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); }
			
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
				//oNsdlConn = oConnMngr.GetDefaultDBConnection(); 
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
				
			//oConn = oConnMngr.GetDefaultDBConnection();
			//oNsdlConn = oNsdlConnMngr.GetDefaultDBConnection(); 
			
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
			
			eDPBOS.DPInfo oDPInfo;
			eDPBOS.UserManager oUserManager = new UserManager();
			oUserManager.dataConnectionNSDL = this.oNsdlConn;
			oUserManager.Initialize(); 
			oDPInfo=oUserManager.GetDPDetails();

			if(!Page.IsPostBack)
			{			
				txtBranchCode.Value="";
				txtFromClientId.Value="";
				txtToClientId.Value="";
				txtFromDate.Value="dd/mm/yyyy";
				txtTodate.Value="dd/mm/yyyy";
				cmbStatus.Value="--ALL--";	
				//document.all("pnlSearch").style["display"]="none";
 			    this.pnlSearch.Style["display"] = "none";
				//FillStatus();				
				
			}


		}
		void FillStatus()
		{
			cDTS_Inward  oDTS = new cDTS_Inward ();
			oDTS.DataConnectionNSDL = this.oNsdlConn ;
			cmbStatus.Items.Clear();
			foreach(DataRow dr in oDTS.GetInwardStatus().Rows )
			{
				ListItem lst = new ListItem(dr["DOCUMENT_STATUS_DESC"].ToString(),dr["DOCUMENT_STATUS_CODE"].ToString());
				cmbStatus.Items.Add(lst);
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
			this.CmdPrev.Click += new System.EventHandler(this.CmdPrev_Click);
			this.cmdNext.Click += new System.EventHandler(this.cmdNext_Click);
			this.cmdLast.Click += new System.EventHandler(this.cmdLast_Click);
			this.cmdSearch.ServerClick += new System.EventHandler(this.cmdSearch_ServerClick);
			this.cmdIssue.ServerClick += new System.EventHandler(this.cmdIssue_ServerClick);
			this.Load += new System.EventHandler(this.Page_Load);

		}
		#endregion

		private void cmdFirst_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			CurrentPage =1;
			currentpg.Text=CurrentPage.ToString();
			BindXmlIssueSlipDetails();
		}

		private void CmdPrev_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;			
			CurrentPage=	Int32.Parse(currentpg.Text.ToString().Trim());
			CurrentPage=CurrentPage - 1;
			if (CurrentPage <= 0) 
				CurrentPage =1;
			currentpg.Text=CurrentPage.ToString();
			BindXmlIssueSlipDetails();
		}

		private void cmdNext_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;			
			CurrentPage=Int32.Parse(currentpg.Text.ToString().Trim());
			CurrentPage=CurrentPage + 1;
			currentpg.Text=CurrentPage.ToString();
			BindXmlIssueSlipDetails();
		}

		private void cmdLast_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			int TotalPages = Int32.Parse(TotalPg.Text);
			CurrentPage= TotalPages;
			currentpg.Text=CurrentPage.ToString();
			BindXmlIssueSlipDetails();
		}


		private void BindXmlIssueSlipDetails()
		{	
			
			
			string Status="";			
			string ClientIdForm="";
			string ClientIdTo="";
            string BulkClientIdCSV = "";
            string BranchCode="";
			System.DateTime ActiveToDate;
			System.DateTime ActiveFromDate;
//			string ActiveToDate;
//			string ActiveFromDate;
			System.IFormatProvider format =	new System.Globalization.CultureInfo("en-GB", true);
			
			

			Trace.Warn ("Inside bind");
			if (System.Int32.Parse(this.currentpg.Text.ToString()) == 1 )			
			{
				this.CmdPrev.Enabled = false ; 
				this.cmdFirst.Enabled = false ; 
			}
			else
			{
				this.CmdPrev.Enabled = true ; 
				this.cmdFirst.Enabled = true; 
			}
			int totalRecords =0 ;			
			
			DataSet dsDTSInward = new DataSet();
			try
			{
				//ActiveFromDate =txtFromDate.Value.Trim();
				//ActiveToDate =txtTodate.Value.Trim();
				ClientIdForm =txtFromClientId.Value.Trim();
				ClientIdTo=txtToClientId.Value.Trim();
                PageSize = Convert.ToInt32(ddlTotalrecoredperpage.Value);
                if (this.hdnClientList.Value != "")
                    BulkClientIdCSV = hdnClientList.Value;
                else
                    BulkClientIdCSV = "";
                BranchCode =txtBranchCode.Value.Trim();
				Status=cmbStatus.Value.Trim();

				if ((this.txtFromDate.Value.Trim()=="")||(this.txtFromDate.Value == "dd/mm/yyyy"))
					ActiveFromDate =System.DateTime.Parse("01/01/1800");
				else 
					ActiveFromDate = System.DateTime.Parse(this.txtFromDate.Value,format);
				if ((this.txtTodate.Value.Trim()=="")|| (this.txtTodate.Value == "dd/mm/yyyy"))			
					ActiveToDate = System.DateTime.Now ;  
				else  
					ActiveToDate = System.DateTime.Parse(this.txtTodate.Value ,format);
				
				SlipBookInventoryMngr slipInv = new SlipBookInventoryMngr();				
				slipInv.DataConnectionNsdl = this.oNsdlConn;		
				//cDTS_Inward  oDTSInward = new cDTS_Inward();
				//oDTSInward.DataConnectionNSDL = this.oNsdlConn;			
				dsDTSInward = slipInv.getSlipIssueToNewClient(ActiveFromDate, ActiveToDate, ClientIdForm, ClientIdTo, BranchCode, Status, CurrentPage, PageSize,BulkClientIdCSV, ref totalRecords);		
				this.lblInstructionDetails.Text = "Total Records <b>"+ totalRecords+"</b>" ;
				Trace.Warn ( "Total instr" + totalRecords);
				
				if (dsDTSInward == null )
				{
					//throw new Exception("Coudn't load details " + oDTSInward.GetLastError); 
				}
			}
			catch(Exception ex)
			{
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),ex.Message) ;
			}			

			if (totalRecords >  CurrentPage *PageSize)
			{
				this.cmdNext.Enabled = true;
				this.cmdLast.Enabled = true;
			}
			else 
			{
				this.cmdNext.Enabled = false; 
				this.cmdLast.Enabled = false;
			}
			Trace.Warn ("Total records " + totalRecords);
			//total record prashant.
			int TotalPages;
			if(totalRecords % PageSize == 0)
				TotalPages = totalRecords / PageSize;
			else
				TotalPages = totalRecords / PageSize + 1;
			//
			//int TotalPages = totalRecords / PageSize + 1;
			TotalPg.Text = TotalPages.ToString();			
			
			if(dsDTSInward != null)
			{	
				if(dsDTSInward.Tables[0].Rows.Count!=0)
				{
					this.cmdNext.Visible=true;
					this.CmdPrev.Visible=true;
					XmlDataDocument doc = new XmlDataDocument(dsDTSInward);
					this.XmlIssueSlipsToNewClients.Document = doc;
				}
				else
				{
					string sAlert = "<SCRIPT>alert('No Record Found.')</SCRIPT>";
					RegisterClientScriptBlock("xx",sAlert);
					this.pnlSearch.Style["display"] = "none";
				}
			}
			
		}	

		

		private void cmdSearch_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			 this.pnlSearch.Style["display"] = "inline";
			CurrentPage=1;
			currentpg.Text=CurrentPage.ToString();
			this.CmdPrev.Enabled = false ;
			this.cmdFirst.Enabled = false ; 
			BindXmlIssueSlipDetails();
		}

		private void cmdIssue_ServerClick(object sender, System.EventArgs e)
		{
			string strCSV = "";
			string strOut="";
			//string UserID="";
			//string status="";
			strCSV = Request.Form["chkIssueSlip"].ToString();	
			//status="A";
			SlipBookInventoryMngr slipInv = new SlipBookInventoryMngr();
			//DataSet dsCnfrmBookRecptFrmVendor = new DataSet(); 
			//cDTS_Inward  oDTSInward = new cDTS_Inward();
			slipInv.DataConnectionNsdl = this.oNsdlConn;			
			strOut= slipInv.AssignSlipBooksToNewClients(strCSV);	
			if(strOut=="")
			{
				string sScript = "<SCRIPT>alert('Record(s) are not Issued.');</script>";				
				RegisterClientScriptBlock("xx",sScript);
				
			}
			else
			{
				//string sScript = "<SCRIPT>alert('"+ strOut +"');</script>";	
				string sScript = "<SCRIPT>alert(\"" + strOut + "\");</SCRIPT>";
				RegisterClientScriptBlock("xx",sScript);
			}
			//this.lblInstructionDetails.Text = "Total Records <b>"+ totalRecords+"</b>" ;
			CurrentPage=Int32.Parse(currentpg.Text.ToString().Trim());
			BindXmlIssueSlipDetails();
		}

	}
}
