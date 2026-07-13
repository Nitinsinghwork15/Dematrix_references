using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;
using eDPBOS.Core.Components;

namespace eDPBOS.Core
{

    public  class OTPAuth : System.Web.UI.Page
    {
        protected System.Web.UI.WebControls.Label lblLoggedInUsername;
        protected System.Web.UI.WebControls.Label lblLoggedInUserMobileNo;
        protected System.Web.UI.WebControls.Label lblEnterOtp;
        protected System.Web.UI.WebControls.Label lblOTPSENT;
        //protected System.Web.UI.WebControls.TextBox TextOTP;
        protected System.Web.UI.WebControls.Button btnVerifyOTP;
        protected System.Web.UI.WebControls.Button btnGenerateOTP;
       
		protected System.Web.UI.WebControls.TextBox TxtOTP;
		protected System.Web.UI.WebControls.Label lblStatus;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnMobileNO;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnReferenceId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnOTP;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnURL;
		protected System.Web.UI.HtmlControls.HtmlForm Login;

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
			this.btnGenerateOTP.Click += new System.EventHandler(this.btnGenerateOTP_Click);
			this.btnVerifyOTP.Click += new System.EventHandler(this.btnVerifyOTP_Click);
			//this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);			
		}
		#endregion	
		OTPAuthManager getvalidateOTP;
        protected void Page_Load(object sender, EventArgs e)
        {   
			eDPBOS.ConnectionManager oConnMngr = null;
			System.Data.SqlClient.SqlConnection oConn = null;

            UserSession oUserSession = (UserSession)Session["USER_SESSION"];
            oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString(), Application["SYS_DATABASE"].ToString());
            oConn = oConnMngr.GetDefaultDBConnection();
            eDPBOS.User oUser = new eDPBOS.User(oUserSession.UserId);
            oUser.DataConnection = oConn;
            this.lblLoggedInUsername.Text = "Logged In User: " + oUserSession.UserId;
            if (!IsPostBack)
            {
                if (oUser.getKeyValue("ENABLE_TWO_FACTOR_AUTH") == "Y")
                {
                    hdnMobileNO.Value = oUser.GetUserMobileno(oUserSession.UserId);
                }
            }
            lblLoggedInUserMobileNo.Text = "Click 'Generate OTP' button to send OTP to your Mobile number: " + hdnMobileNO.Value;
            this.lblOTPSENT.Visible = false;
            this.lblEnterOtp.Visible = false;
            this.TxtOTP.Visible = false;
            this.btnVerifyOTP.Visible = false;
            this.lblStatus.Visible = false;
        }

        protected void btnGenerateOTP_Click(object sender, EventArgs e)
        {
			eDPBOS.ConnectionManager oConnMngr = null;
			System.Data.SqlClient.SqlConnection oConn = null;
            this.lblOTPSENT.Visible = false;
            UserSession oUserSession = (UserSession)Session["USER_SESSION"];
            oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString(), Application["SYS_DATABASE"].ToString());
            oConn = oConnMngr.GetDefaultDBConnection();
            eDPBOS.User oUser = new eDPBOS.User(oUserSession.UserId);

            oUser.DataConnection = oConn;
            getvalidateOTP = new OTPAuthManager(oConnMngr, oUser, Application["RPT_FILES_PATH"].ToString());
            string ReferenceID = "";
            string OTP = "";
            string Status = "";
            Status = getvalidateOTP.GetOTP(hdnMobileNO.Value, ref ReferenceID, ref OTP);
            //hdnOTP.Value = OTP;
            hdnReferenceId.Value = ReferenceID;
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), oUserSession.UserId.Trim(), this.Page.ToString(), "Status:" + Status);
            if (Status.ToUpper() == "S") //hdnOTP.Value != null && 
            {
                this.lblOTPSENT.Visible = true;
                lblOTPSENT.Text = "OTP has been sent to [" + hdnMobileNO.Value + "] with Reference Id [" + hdnReferenceId.Value + "]";
                this.btnGenerateOTP.Visible = false;
                this.TxtOTP.Visible = true;
                this.lblEnterOtp.Visible = true;
                this.btnVerifyOTP.Visible = true;
                this.lblStatus.Visible = true;
            }
            else if (Status.ToUpper() == "F")
            {
                this.lblOTPSENT.Visible = true;
                lblOTPSENT.Text = "OTP Request Failed, Try Again.";
                this.btnGenerateOTP.Text = "Re-Generate OTP";
                lblLoggedInUserMobileNo.Text = "Click 'Re-Generate OTP' button to send OTP to your Mobile number: " + hdnMobileNO.Value;
            }
            else
            {
                this.lblOTPSENT.Visible = true;
                lblOTPSENT.Text = Status + "<br/>" + "OTP Request Failed, Try Again.";
                this.btnGenerateOTP.Text = "Re-Generate OTP";
                lblLoggedInUserMobileNo.Text = "Click 'Re-Generate OTP' button to send OTP to your Mobile number: " + hdnMobileNO.Value;
            }
        }

        protected void btnVerifyOTP_Click(object sender, EventArgs e)
        {
			eDPBOS.ConnectionManager oConnMngr = null;
			System.Data.SqlClient.SqlConnection oConn = null;
            UserSession oUserSession = (UserSession)Session["USER_SESSION"];
            oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString(), Application["SYS_DATABASE"].ToString());
            oConn = oConnMngr.GetDefaultDBConnection();        
            eDPBOS.User oUser = new eDPBOS.User(oUserSession.UserId);
            oUser.DataConnection = oConn;
            getvalidateOTP = new OTPAuthManager(oConnMngr, oUser, Application["RPT_FILES_PATH"].ToString());
            string response = getvalidateOTP.ValidateOTP(hdnReferenceId.Value, TxtOTP.Text.Trim(), hdnMobileNO.Value);
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), oUserSession.UserId.Trim(), this.Page.ToString(), "Response:" + response);
            if (response.ToUpper() == "SUCCESS")
            {
                oUser.TwoFactorAuthAuditLog(oUserSession.UserId, hdnReferenceId.Value);
                string sScriptHtml = "";
                
                sScriptHtml += "<script>parent.frames.item('Header').window.location.reload();\n"
                    + "window.location.href='home.aspx';</script>";
                Response.Write(sScriptHtml);
                Response.End();
            }
            else if (response.ToUpper() == "FAILED")
            {
                lblStatus.Text = "Invalid OTP. Please enter correct OTP";
                this.btnGenerateOTP.Visible = false;
                this.TxtOTP.Visible = true;
                this.lblEnterOtp.Visible = true;
                this.btnVerifyOTP.Visible = true;
                this.lblStatus.Visible = true;
            }
            else if (response == "Blank Response")
            {
                this.lblOTPSENT.Visible = true;
                this.btnGenerateOTP.Visible = true;
                lblOTPSENT.Text = "Timeout Error. Please Re-Generate OTP";
                this.btnGenerateOTP.Text = "Re-Generate OTP";
                lblLoggedInUserMobileNo.Text = "Click 'Re-Generate OTP' button to send OTP to your Mobile number: " + hdnMobileNO.Value;
            }
            else
            {
                this.btnGenerateOTP.Text = "Re-Generate OTP";
                this.btnGenerateOTP.Visible = true;
                lblLoggedInUserMobileNo.Text = "Click 'Re-Generate OTP' button to send OTP to your Mobile number: " + hdnMobileNO.Value;
                lblOTPSENT.Visible = true;
                lblOTPSENT.Text = response;
            }
        }
    }
}