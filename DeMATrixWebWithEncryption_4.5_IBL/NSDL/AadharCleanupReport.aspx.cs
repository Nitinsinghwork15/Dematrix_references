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
using eDPBOS.Core.Components;
using System.Globalization;
using ExcelExport;
namespace eDPBOS.NSDL
{
	/// <summary>
	/// Summary description for AadharCleanupReport.
	/// </summary>
	public class AadharCleanupReport : System.Web.UI.Page
	{
		protected System.Web.UI.WebControls.Label lblMessage;
		protected System.Web.UI.HtmlControls.HtmlInputText txtFromClientId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtToClientId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtFromDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtToDate;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdView;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdClear;
		
		protected System.Web.UI.HtmlControls.HtmlForm Form1;
		eDPBOS.ConnectionManager oConnMngr = null;
		eDPBOS.ConnectionManager oNsdlConnMngr = null;	
		public System.Data.SqlClient.SqlConnection oConn = null;
		public System.Data.SqlClient.SqlConnection oNsdlConn = null;
		private eDPBOS.UserSession oUserSession=null;
		private bool bSessionExpired=false;
	
		private void Page_Load(object sender, System.EventArgs e)
		{
			// Put user code to initialize the page here
			try
			{
				// Put user code to initialize the page here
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
					bSessionExpired = true;
					return;
				}
				else
				{
					oConn = oConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
					oNsdlConn = oNsdlConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
				
					eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
					oUser.DataConnection = this.oConn;
					oUser.Initilize();
				
					if(!oUser.UpdateUserSession(ref oUserSession))
						Session["USER_SESSION"] = oUserSession;
					lblMessage.Text = "";	
			
				}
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
				lblMessage.Text="";
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Load of" + this.Page.ToString());
				if(!IsPostBack)
				{
					txtFromDate.Value=DateTime.Now.ToString("dd/MM/yyyy");
					txtToDate.Value=DateTime.Now.ToString("dd/MM/yyyy");
					lblMessage.Text="";
				}
			} 
			catch(Exception ex) 
			{
				ShowMessage(ex.Message);
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End of PageLoad " + this.Page.ToString());	
			}
		}
		public void ShowMessage(string Message)
		{
			string strMsg=Message;
			strMsg=strMsg.Replace("\r","").Replace("\n","").Replace("\n\r","").Replace("\"","");
			string sMsg = "<script> alert(\""+ strMsg +"\") </script>" ;					
			Page.RegisterClientScriptBlock("Script" ,sMsg) ;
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
			this.cmdView.ServerClick += new System.EventHandler(this.cmdView_ServerClick);
			this.Load += new System.EventHandler(this.Page_Load);

		}
		#endregion

		private void cmdView_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			try
			{
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start of cmdView_ " + this.Page.ToString());
				AadharReport input = new AadharReport();
				input.ClientIDFrom = txtFromClientId.Value == "" ? -1 : Decimal.Parse(txtFromClientId.Value);
				input.ClientIDTo = txtToClientId.Value == "" ? -1 : Decimal.Parse(txtToClientId.Value);
				input.StrModifiedDateFrom = txtFromDate.Value;
				input.StrModifiedDateTo = txtToDate.Value;
				ExcelExport(input);
			}
			catch(Exception ex)
			{
				ShowMessage(ex.Message);				
			}
			finally
			{
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End of cmdView_ " + this.Page.ToString());
			}
		}
		private void ExcelExport(AadharReport input)
		{
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start of ExcelExport " + this.Page.ToString());
			try
			{
				input.oConn=this.oNsdlConn;

				if(input.StrModifiedDateFrom.Trim()=="dd/mm/yyyy") 
				{					
					input.ModifiedDateFrom = DateTime.MinValue;									
				}
				else
				{
					input.ModifiedDateFrom = DateTime.Parse(input.StrModifiedDateFrom.Trim(),new CultureInfo("en-GB",true));					
				}
				if(input.StrModifiedDateTo.Trim()=="dd/mm/yyyy")
				{
					input.ModifiedDateTo = DateTime.MinValue;	
				}
				else
				{	
					input.ModifiedDateTo = DateTime.Parse(input.StrModifiedDateTo.Trim(),new CultureInfo("en-GB",true));
				}				

				string RetMsg=String.Empty;				
				DataSet ds= new DataSet();
				ds=input.GetAadharReportData(ref RetMsg);
				
				if( ds == null || ds.Tables.Count == 0 ||ds.Tables[0].Rows.Count == 0 || RetMsg != "SUCCESS")
				{
					lblMessage.Text=RetMsg;
					lblMessage.ForeColor=Color.Red;
					string sMsg = "<script> alert(\""+ RetMsg +"\") </script>" ;					
					sMsg=sMsg.Replace("\n","").Replace("\r","");
					Page.RegisterClientScriptBlock("Script" ,sMsg) ;
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End of ExcelExport " + this.Page.ToString());
				}
				else
				{
					string ReportName = string.Empty;
					string FileName = string.Empty;
					ReportName = "Holders and Nominee";
					FileName = "Aadhar_Cleanup_Report_NSDL_" + DateTime.Now.ToString("yyMMddhhmmss")+".xls";
					string ReportFilePath = Application["RPT_FILES_PATH"].ToString() +FileName;
					string ViewFilePath = Application["VIEW_RPT_FILES_PATH"].ToString()+FileName;
					ExcelWorkBook workbook = new ExcelWorkBook();
					workbook.ExportDataTableToExcel(ds.Tables[0],ReportName,0,0);					
					workbook.ExportDataTableToExcel(ds.Tables[1],"KYC",0,0);					
					workbook.Save(ReportFilePath);					
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"New window call for download","<script>var vNewWindow = window.open(''); vNewWindow.document.write('<a href=\""+ ViewFilePath +"\">Click to download report</a>');</script>"); 
					this.RegisterClientScriptBlock("","<script>var vNewWindow = window.open(''); vNewWindow.document.write('<a href=\""+ ViewFilePath +"\">Click to download report</a>');</script>"); 						
				}
			}
			catch(Exception ex)
			{
				ShowMessage(ex.Message);				
			}
			finally
			{
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End of ExcelExport " + this.Page.ToString());
			}
		}
	}
}
