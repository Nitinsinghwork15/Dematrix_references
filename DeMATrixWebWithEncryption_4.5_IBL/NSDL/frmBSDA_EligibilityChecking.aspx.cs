using System;
using System.Data;
using System.IO;
using ExcelExport;
using System.Xml;

namespace eDPBOS.NSDL
{
    public partial class frmBSDA_EligibilityChecking : System.Web.UI.Page
    {
        protected System.Web.UI.WebControls.Label lbltitle;
        protected System.Web.UI.WebControls.Label lblMessage;
        protected System.Web.UI.WebControls.Label lblStatus;
        protected System.Web.UI.WebControls.Label Label3;
        protected System.Web.UI.WebControls.Label Label2;
        protected System.Web.UI.HtmlControls.HtmlInputFile MyFile;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdBulkUpload;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFileName;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnStatus;
        protected System.Web.UI.HtmlControls.HtmlTable Tblerror;
        protected System.Web.UI.HtmlControls.HtmlGenericControl errorDialog;
        protected System.Timers.Timer timer1;
        eDPBOS.ConnectionManager oConnMngr = null;
        eDPBOS.ConnectionManager oNsdlConnMngr = null;
        private eDPBOS.UserSession oUserSession = null;
        private bool bSessionExpired = false;
        public System.Data.SqlClient.SqlConnection oConn = null;
        public System.Data.SqlClient.SqlConnection oNsdlConn = null;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdinventries;
        protected System.Web.UI.WebControls.Label InvalidEntries;
        //protected System.Web.UI.WebControls.LinkButton lnkinventries;
        DataSet dsBSDAEligibility = null;
        DataSet dsValidations = null;
        DataSet DS1 = null;
        DataSet DS2 = null;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnPreview;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnDownload;
        protected System.Web.UI.WebControls.Label lblReportpath;
        protected System.Web.UI.WebControls.Label lblReportpath1;
        protected System.Web.UI.WebControls.Xml XmlBSDARemoved;
        protected System.Web.UI.WebControls.Xml XmlBSDAUpdated;
        //protected System.Web.UI.HtmlControls.HtmlInputHidden currentpg;
        protected int PageSize = 10;
        private int CurrentPage = 1;
        int totalRecords = 0;
		protected System.Web.UI.WebControls.Label Label1;        
		protected System.Web.UI.HtmlControls.HtmlForm BulkUploadHelplist;
		protected System.Web.UI.WebControls.Button cmdFirst;
		protected System.Web.UI.WebControls.Button cmdPrev;
		protected System.Web.UI.WebControls.Label lblPageDetails;
		protected System.Web.UI.WebControls.Button cmdNext;
		protected System.Web.UI.WebControls.Button cmdLast;
		protected System.Web.UI.WebControls.Label lblTotRecs;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrentPage;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtAcctType;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNumberOfRecords;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnLastPage;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdbBillRateCode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcctType;
        //protected System.Web.UI.WebControls.Xml Xml2;
        private void Page_Load(object sender, System.EventArgs e)
        {
            // Put user code to initialize the page here
            if (bSessionExpired) return;
            try
            {
                oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString()
                    , Application["SYS_DATABASE"].ToString());
                oNsdlConnMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString()
                    , Application["NSDL_DATABASE"].ToString());


                //oConnMngr = new ConnectionManager();			
                oUserSession = (eDPBOS.UserSession)Session["USER_SESSION"];
                oConnMngr.ClearError();
                if (oUserSession == null)
                {
                    this.lblMessage.Text = " Session expired.<br>";
                    this.lblMessage.Text += "<a href=\"../core/login.aspx?ERR=SESSION TIMEOUT&UID=\">Login again</a>";
                    //oNsdlConn = oConnMngr.GetDefaultDBConnection(); 
                    bSessionExpired = true;
                    return;

                }
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Inside Page Load start");

                oConn = oConnMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());
                oNsdlConn = oNsdlConnMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());

                eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
                oUser.DataConnection = this.oConn;
                oUser.Initilize();
                if (!oUser.UpdateUserSession(ref oUserSession))
                    Session["USER_SESSION"] = oUserSession;
                lblMessage.Text = "";
                // put coomments on next two lines
                //oConn = oConnMngr.GetDefaultDBConnection();
                //oNsdlConn = oNsdlConnMngr.GetDefaultDBConnection(); 

                oConn = oConnMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());
                oNsdlConn = oNsdlConnMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());

                if (oConn == null)
                {
                    lblMessage.Text = oConnMngr.GetLastError();
                    oConnMngr.ReleaseDBConnection();
                    return;
                }
                if (oNsdlConn == null)
                {
                    lblMessage.Text = oNsdlConnMngr.GetLastError();
                    oNsdlConnMngr.ReleaseDBConnection();
                    return;
                }
                if (!Page.IsPostBack)
                {
                    this.hdnCurrentPage.Value = "1";
                }

            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Inside Catch Page Load Exception :" + ex.Message);
            }
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Inside Page Load End");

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
            this.cmdBulkUpload.ServerClick += new System.EventHandler(this.cmdBulkUpload_ServerClick);
            this.Load += new System.EventHandler(this.Page_Load);
            this.btnPreview.ServerClick += new System.EventHandler(this.btnPreview_ServerClick);
            this.btnDownload.ServerClick += new System.EventHandler(this.btnDownload_ServerClick);
            this.cmdFirst.Click += new System.EventHandler(this.cmdFirst_Click);
            this.cmdPrev.Click += new System.EventHandler(this.cmdPrev_Click);
            this.cmdNext.Click += new System.EventHandler(this.cmdNext_Click);
            this.cmdLast.Click += new System.EventHandler(this.cmdLast_Click);
        }

        #endregion
        private void cmdBulkUpload_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Inside cmdBulkUpload_serverclick() Start");
            try
            {
                lblStatus.Text = "<b>Uploading File: <b>" + MyFile.Value;
                if (MyFile.PostedFile.ContentLength > 0)
                {
                    string UploadPath = "";
                    string filepath = "";
                    FileInfo oFileInfo = new FileInfo(MyFile.PostedFile.FileName);

                    UploadPath = Application["DGInstructionFilePath"].ToString();
                    if (!Directory.Exists(UploadPath))
                    {
                        Directory.CreateDirectory(UploadPath);
                    }
                    filepath = UploadPath + oFileInfo.Name;
                    MyFile.PostedFile.SaveAs(filepath);

                    if (oFileInfo.Extension.ToUpper() != ".CSV")
                    {
                        lblMessage.Text = "Invalid file type, Please select valid file.";

                        return;
                    }
                    lblMessage.ForeColor = System.Drawing.Color.Blue;
                    hdnFileName.Value = UploadPath + oFileInfo.Name;


                    lblStatus.Text = "";
                    Import();
                }
                else
                {
                    lblMessage.Text = "Invalid File, It Contain 0 character, File must be valid.";
                    return;
                }


            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Inside Catch cmdBulkUpload_serverclick() Exception:" + ex.Message);
            }
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Inside cmdBulkUpload_serverclick End");
        }
        public void Import()
        {
            if (bSessionExpired) return;

            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Inside cmdImport_ServerClick() Start");
            try
            {
                eDPBOS.Core.Components.BSDABulkModification BSDABM = new eDPBOS.Core.Components.BSDABulkModification();
                BSDABM.DataConnection = oNsdlConn;

                if (!BSDABM.TruncateTable("UPLD_BSDA_CLIENT_ELIGIBILITY"))
                {
                    lblMessage.Text = BSDABM.GetLastError().ToString();
                    return;
                }
                string sServerName = oNsdlConn.DataSource.ToString();
                string sDataBaseName = oNsdlConn.Database.ToString();
                string PackageName = "DTS_UPLD_BSDA_CLIENT_ELIGIBILITY";
                string sUserId = oUserSession.UserId;
                string status = "";
                string Message = "";
                string Cur_Time = System.DateTime.Now.ToString("yyyyMMddHHmmssms");
                string RetMsg = "";
                string RetVal = "";
                BSDABM.RPTFilepath = Application["RPT_FILES_PATH"].ToString();

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "ImportDTSFile() Start");
                if (!BSDABM.ImportDTSFileBSDA(PackageName, hdnFileName.Value, "UPLD_BSDA_CLIENT_ELIGIBILITY", sServerName, sDataBaseName, sUserId, ref Message, ref status))
                {
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "ImportDTSFile(): " + status + BSDABM.GetLastError());

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "ImportDTSFile(): inner DTS Error: " + Message);
                    lblStatus.Text = status;
                    lblMessage.Text = BSDABM.GetLastError();
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    return;
                }
                else
                {
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "ImportDTSFile(): inner DTS Error: " + Message);
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "ImportDTSFile() successful");

                    if (!BSDABM.PRC_BSDA_CHK_ELIG_CRITERIA(sUserId, ref RetVal, ref RetMsg))
                    {
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        this.lblMessage.Text = RetMsg;
                        return;
                    }
                    else
                    {
                        btnPreview.Visible = true;
                        btnDownload.Visible = true;
                        lblMessage.ForeColor = System.Drawing.Color.Blue;
                        lblMessage.Text = "Records Uploaded Sucessfully";
                    }

                }
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "ImportDTSFile() End");
            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Inside Catch cmdImport_ServerClick() Exception:" + ex.Message);

            }
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Inside cmdImport_ServerClick() End");
        }
        private void btnPreview_ServerClick(object sender, System.EventArgs e)
        {
            try
            {
                this.cmdNext.Visible = true;
                this.cmdPrev.Visible = true;
                this.cmdLast.Visible = true;
                this.cmdFirst.Visible = true;
                Label2.Visible = true;
                Label3.Visible = true;
                PageBind(10, 1, true);
            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Inside Catch btnPreview_ServerClick() Exception:" + ex.Message);
            }
        }

        private void btnDownload_ServerClick(object sender, System.EventArgs e)
        {
            try
            {
                eDPBOS.Core.Components.BSDABulkModification BSDABM = new eDPBOS.Core.Components.BSDABulkModification();
                BSDABM.DataConnection = oNsdlConn;

                BSDABM.PRC_BSDA_EXPCLIENTELIGIBILITY("DOWNLOAD", CurrentPage, PageSize, ref totalRecords, ref dsBSDAEligibility);
                lblReportpath.Text = ""; lblReportpath1.Text = "";
                if (dsBSDAEligibility.Tables.Count > 0 && dsBSDAEligibility.Tables[0].Rows.Count > 0)
                {
                    RPT_CSVFileAPI CSVApi;
                    CSVApi = new RPT_CSVFileAPI();
                    string ReportName = string.Empty;
                    string FileName = string.Empty;
                    ReportName = "BSDA Updated Report";
                    FileName = "BSDA_Updated_Report" + DateTime.Now.ToString("yyMMddhhmmss") + ".csv";
                    CSVApi.CSVFilePath = Application["RPT_FILES_PATH"].ToString() + FileName;
                    CSVApi.LeftMargin = 0;
                    CSVApi.RptTitle = "BSDA Updated Report";

                    DS1 = new DataSet();

                    DS1.Tables.Add(dsBSDAEligibility.Tables[0].Copy());
                    CSVApi.WriteCSVFileForExceptionalReport(DS1, CSVApi);
                    lblReportpath.Text = ReportName + " Generated at: " + CSVApi.CSVFilePath + "\n\r";

                    this.cmdNext.Visible = true;
                    this.cmdPrev.Visible = true;
                    this.cmdLast.Visible = true;
                    this.cmdFirst.Visible = true;
                    Label2.Visible = true;
                }
                if (dsBSDAEligibility.Tables.Count > 1 && dsBSDAEligibility.Tables[1].Rows.Count > 0)
                {
                    RPT_CSVFileAPI CSVApi;
                    CSVApi = new RPT_CSVFileAPI();
                    string ReportName = string.Empty;
                    string FileName = string.Empty;
                    ReportName = "BSDA Removed Report";
                    FileName = "BSDA_Removed_Report" + DateTime.Now.ToString("yyMMddhhmmss") + ".csv";
                    CSVApi.CSVFilePath = Application["RPT_FILES_PATH"].ToString() + FileName;
                    CSVApi.LeftMargin = 0;
                    CSVApi.RptTitle = "BSDA Removed Report";

                    DS2 = new DataSet();

                    DS2.Tables.Add(dsBSDAEligibility.Tables[1].Copy());
                    CSVApi.WriteCSVFileForExceptionalReport(DS2, CSVApi);
                    lblReportpath1.Text = ReportName + " Generated at: " + CSVApi.CSVFilePath;

                    this.cmdNext.Visible = true;
                    this.cmdPrev.Visible = true;
                    this.cmdLast.Visible = true;
                    this.cmdFirst.Visible = true;
                    Label3.Visible = true;
                }                
                PageBind(10, 1, true);
            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Inside Catch btnDownload_ServerClick() Exception:" + ex.Message);
            }
        }

        private void PageBind(int pageSize, int currentPage, bool bindReleaseResult)
        {

            if (System.Int32.Parse(this.hdnCurrentPage.Value.ToString()) == 1)
            {
                this.cmdPrev.Enabled = false;
                this.cmdFirst.Enabled = false;
            }
            else
            {
                this.cmdPrev.Enabled = true;
                this.cmdFirst.Enabled = true;
            }
            try
            {
                eDPBOS.Core.Components.BSDABulkModification BSDABM = new eDPBOS.Core.Components.BSDABulkModification();
                BSDABM.DataConnection = oNsdlConn;

                BSDABM.PRC_BSDA_EXPCLIENTELIGIBILITY("PREVIEW", currentPage, PageSize, ref totalRecords, ref dsBSDAEligibility);


                int totpage = (totalRecords % PageSize != 0) ? (totalRecords / PageSize) + 1 : (totalRecords / PageSize);
                hdnLastPage.Value = totpage.ToString();
                this.lblPageDetails.Text = "Page :<b>" + currentPage + "of " + totpage + "</b>";
                this.lblTotRecs.Text = " Total records :<b>" + totalRecords + "</b>";


                if (totalRecords > currentPage * PageSize)
                {
                    this.cmdNext.Enabled = true;
                    this.cmdLast.Enabled = true;
                }
                else
                {
                    this.cmdNext.Enabled = false;
                    this.cmdLast.Enabled = false;
                }

                if (dsBSDAEligibility.Tables[1].Rows.Count != 0)
                {
                    XmlDataDocument docXmlBSDARemoved = new XmlDataDocument(dsBSDAEligibility);
                    XmlBSDARemoved.Document = docXmlBSDARemoved;
                    XmlBSDAUpdated.Document = docXmlBSDARemoved;
                }
                else
                {
                    //this.lblMsg 
                }
            }
            catch (Exception ex)
            {
                this.lblMessage.Text = "frmBSDA_EligibilityChecking.aspx" + ex.Message;
            }

        }

        private void cmdNext_Click(object sender, System.EventArgs e)
        {
            this.cmdPrev.Enabled = true;
            int pageindex = System.Int32.Parse(this.hdnCurrentPage.Value) + 1;
            this.hdnCurrentPage.Value = pageindex.ToString();
            PageBind(PageSize, pageindex, false);
        }

        private void cmdPrev_Click(object sender, System.EventArgs e)
        {
            this.cmdNext.Enabled = true;
            this.cmdLast.Enabled = true;
            int pageindex = System.Int32.Parse(this.hdnCurrentPage.Value) - 1;
            this.hdnCurrentPage.Value = pageindex.ToString();
            PageBind(PageSize, pageindex, false);
            if (pageindex <= 1)
            {
                this.cmdPrev.Enabled = false;
                this.cmdFirst.Enabled = false;
            }

        }
        private void cmdLast_Click(object sender, System.EventArgs e)
        {
            this.cmdPrev.Enabled = true;
            int pageindex = System.Int32.Parse(this.hdnLastPage.Value);
            this.hdnCurrentPage.Value = pageindex.ToString();
            PageBind(PageSize, pageindex, false);
        }

        private void cmdFirst_Click(object sender, System.EventArgs e)
        {
            this.cmdNext.Enabled = true;
            this.cmdLast.Enabled = true;
            int pageindex = 1;
            this.hdnCurrentPage.Value = pageindex.ToString();
            PageBind(PageSize, pageindex, false);
            if (pageindex <= 1)
            {
                this.cmdPrev.Enabled = false;
                this.cmdFirst.Enabled = false;
            }

        }
    }
}