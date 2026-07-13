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
using System.Collections.Specialized;
using eDPBOS.NSDL;
using CrystalDecisions.Shared;
using CrystalDecisions.ReportSource;
using CrystalDecisions.CrystalReports.Engine;
using eDPBOS.NSDL.Resources.RPT;
using System.Data.SqlClient;


namespace eDPBOS.NSDL
{
    /// <summary>
    /// Summary description for NsdlCMAcct.
    /// </summary>
    public class NsdlCMAcct : System.Web.UI.Page
    {
        #region Private/Protected variables

        protected System.Web.UI.WebControls.TextBox txtLAddress1;
        protected System.Web.UI.WebControls.TextBox txtLAddress2;
        protected System.Web.UI.WebControls.TextBox txtLAddress3;
        protected System.Web.UI.WebControls.TextBox txtLAddress4;
        protected System.Web.UI.WebControls.TextBox txtLPIN;
        protected System.Web.UI.WebControls.TextBox txtBnkAccntNo;
        protected System.Web.UI.WebControls.TextBox txtBnkName;
        protected System.Web.UI.WebControls.TextBox txtBnkMICR;
        protected System.Web.UI.WebControls.TextBox txtBnkAddress;
        protected System.Web.UI.WebControls.TextBox txtITPANo;
        protected System.Web.UI.WebControls.TextBox txtBnkAddress2;
        protected System.Web.UI.WebControls.TextBox txtDeductStatus;
        protected System.Web.UI.WebControls.TextBox txtBnkAddress3;
        protected System.Web.UI.WebControls.TextBox txtBnkPIN;
        protected System.Web.UI.HtmlControls.HtmlInputText txtGSTIN;
        protected System.Web.UI.WebControls.TextBox txtRBIRefNo;
        protected System.Web.UI.WebControls.TextBox txtBillScheme;
        protected System.Web.UI.WebControls.TextBox txtCBankName;
        protected System.Web.UI.WebControls.TextBox txtCMICR;
        protected System.Web.UI.WebControls.TextBox txtPDFees;
        protected System.Web.UI.WebControls.TextBox txtPDDepositAmt;
        protected System.Web.UI.WebControls.TextBox txtPDRecepient;
        protected System.Web.UI.WebControls.TextBox txtPDDepoRecNo;
        protected System.Web.UI.WebControls.DropDownList lstPDPM;
        protected System.Web.UI.WebControls.TextBox txtPDCash;
        protected System.Web.UI.WebControls.TextBox txtPDChequeAmount;
        protected System.Web.UI.WebControls.TextBox txtPDChequeNumber;
        protected System.Web.UI.WebControls.TextBox txtPDBankName;
        protected System.Web.UI.WebControls.CheckBoxList ChklstDocumentRecieved;

        private eDPBOS.ConnectionManager oConnMngr = null;
        private eDPBOS.ConnectionManager oNSDLMngr = null;
        private eDPBOS.UserSession oUserSession = null;
        private System.Data.SqlClient.SqlConnection oSYSCon = null;
        private System.Data.SqlClient.SqlConnection oNSDLCon = null;
        protected System.Web.UI.HtmlControls.HtmlSelect lstStatementFrequency;
        protected System.Web.UI.HtmlControls.HtmlSelect lstCBankAccntType;
        protected System.Web.UI.HtmlControls.HtmlSelect lstBnkAccntType;
        protected System.Data.DataView oDVRequiredDocuments = null;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdSave;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkRegisterOnly;
        protected System.Web.UI.WebControls.Label lblMsgForm;
        protected System.Web.UI.WebControls.TextBox txtContactPerson;
        protected System.Web.UI.HtmlControls.HtmlSelect lstAcctSubType;
        protected System.Web.UI.WebControls.TextBox txtAcctOpeningDate;
        protected System.Web.UI.HtmlControls.HtmlSelect lstAccntType;
        protected System.Web.UI.WebControls.TextBox txtARN;
        protected System.Web.UI.WebControls.TextBox txtCAddress2;
        protected System.Web.UI.WebControls.TextBox txtCAddress3;
        protected System.Web.UI.WebControls.DropDownList ddlCState;
        protected System.Web.UI.WebControls.TextBox txtCPhone;
        protected System.Web.UI.WebControls.TextBox txtCPIN;
        protected System.Web.UI.WebControls.TextBox txtCAddress1;
        protected System.Web.UI.WebControls.TextBox txtLPhone;
        protected System.Web.UI.WebControls.TextBox txtEmail;
        protected System.Web.UI.WebControls.TextBox txtLFax;
        protected System.Web.UI.WebControls.TextBox txtCBankAcctNumber;
        protected System.Web.UI.WebControls.TextBox txtIntroducerRefID;
        protected System.Web.UI.WebControls.Button cmdUserAccount;
        protected eDPBOS.NSDL.ClientAccounts oClientAccounts;
        protected System.Web.UI.HtmlControls.HtmlInputHidden mDataGridFilter;
        protected System.Web.UI.WebControls.TextBox txtCBankCode;
        protected System.Web.UI.HtmlControls.HtmlTable tblSignatories;
        //REQUIRED FOR PAGE BINDING 
        protected System.Data.DataView oDVBeneficiaryAccnt;
        protected System.Web.UI.HtmlControls.HtmlTable Tblerror;

        protected System.Web.UI.HtmlControls.HtmlGenericControl errorDialog;
        protected System.Web.UI.HtmlControls.HtmlForm NsdlInvAcct;
        protected System.Web.UI.WebControls.TextBox txtSebiRegNo;
        protected System.Web.UI.WebControls.Label lblStatus;
        protected System.Web.UI.HtmlControls.HtmlImage imgClientSign;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdAddSignatory;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdDivBankSearch;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdBillScheme;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdPaymentBankBtn;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdClientSearch;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdGroupSearch;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnStatusCode;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdCopyDetails;
        protected System.Web.UI.WebControls.TextBox txtRelId;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdCRNSearch;

        protected System.Data.DataView oDVRelations;
        protected System.Data.DataView oDVState;
        protected System.Data.DataView oDVCountry;
        protected System.Data.DataView dpmState;
        protected System.Web.UI.HtmlControls.HtmlInputText txtRBIApprovalDate;
        protected System.Web.UI.WebControls.TextBox txtBranch;
        protected System.Web.UI.WebControls.TextBox txtBranchCode;
        protected System.Web.UI.WebControls.TextBox txtShortName;
        protected System.Web.UI.WebControls.TextBox txtCMBPID;
        protected System.Web.UI.WebControls.TextBox txtName;
        protected System.Web.UI.WebControls.TextBox txtCCCMID;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdBranchSearch;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdCMSearch;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCommand;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSelectedItem;
        protected System.Web.UI.HtmlControls.HtmlInputText hdnGroupId;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkGetDivBankDetails;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkGetChargeBankDetails;
        protected System.Web.UI.WebControls.Button cmdAddNew;
        protected System.Web.UI.WebControls.TextBox txtBnkAddress4;
        protected System.Web.UI.WebControls.Label lblClient;
        protected System.Web.UI.WebControls.Label lblRegisterOnly;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCBranchName;
        protected System.Web.UI.WebControls.Label lblTitle;
        protected System.Web.UI.WebControls.TextBox txtCCID;
        protected System.Web.UI.WebControls.TextBox txtGroup;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcSubType;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcType;
        protected System.Web.UI.HtmlControls.HtmlInputText txtBillSchemeDesc;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCopyDivBank;
        protected System.Web.UI.WebControls.CheckBox ChkSI;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFaxIndemnity;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBnkBranchCode;
        protected System.Web.UI.WebControls.TextBox txtBeneficiaryStatus;
        protected System.Web.UI.WebControls.TextBox txtAcctClosureDate;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDefaultValuesXml;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPreviousTimeStamp;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdClr;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveDefaultValues;
        protected System.Web.UI.HtmlControls.HtmlGenericControl DivAcClose;
        protected System.Web.UI.HtmlControls.HtmlGenericControl DivAcOpen;
        protected System.Web.UI.HtmlControls.HtmlGenericControl DIVStatus;
        protected System.Web.UI.WebControls.TextBox txtFstMobileNo;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFstSMSFlag;
        protected System.Web.UI.WebControls.TextBox txtFstMapinId;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBoStatus;
        private bool bSessionExpired = false;
        protected System.Web.UI.WebControls.Label lblWarnigs;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefNo;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkWarnings;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBenfStatusCode;
        public string client_mode = "";
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdKYCCompliance;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientId;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdViewreport;
        protected System.Web.UI.HtmlControls.HtmlInputHidden RptXml;
        protected System.Web.UI.HtmlControls.HtmlInputHidden ExportType;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBankAcctNoChkMsg;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientMode;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkIPVPerformed;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optActualIPV;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optWebCamIPV;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdViewIPV;
        protected System.Web.UI.HtmlControls.HtmlInputText txtSIExecDate;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkStaffAcct;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkHouseAcct;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSuspBackground;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCircTrading;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkAcctClosetoEstablishEntities;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkOthers;
        protected System.Web.UI.HtmlControls.HtmlTextArea txtPMLARemarks;
        protected System.Web.UI.WebControls.Button cmdRelase;
        protected System.Web.UI.HtmlControls.HtmlSelect lstGroup;
        protected System.Web.UI.HtmlControls.HtmlSelect lstCompression;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSignPDFDigitally;
        protected System.Web.UI.HtmlControls.HtmlSelect lstReportFormat;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkEncPDFWithPWD;
        protected System.Web.UI.HtmlControls.HtmlTable tblPMLA;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDPMVersion;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCommodityFlag;
        protected System.Web.UI.WebControls.TextBox txtIFSC;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFirstHolderAuthFlag;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecondHolderAuthFlag;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThirdHolderAuthFlag;
        protected System.Web.UI.HtmlControls.HtmlTable tblPOADetails;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdAddPOADetails;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPOARefNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDocTypeCode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnInwardMandetory;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdDivIFSCSearch;
        protected System.Web.UI.HtmlControls.HtmlTable tblEmailDetails;
        protected System.Web.UI.WebControls.Label lblSigFilePath;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefNoPOA;
        public string QryStringClientMode = "";
        int sRefNo = 0;
        protected System.Web.UI.HtmlControls.HtmlInputText txtFranchiseCode;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchFranchise;
        protected System.Web.UI.HtmlControls.HtmlInputText txtAadharIdFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkBSDA;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkRGESS;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFirstEmailRTA;
        protected System.Web.UI.HtmlControls.HtmlTableRow trCBSDetails;
        protected System.Web.UI.HtmlControls.HtmlInputText txtCustIdFirstHolder;
        protected System.Web.UI.WebControls.DropDownList ddlLAddress4;
        protected System.Web.UI.WebControls.DropDownList ddlCAddress4;
        protected System.Web.UI.WebControls.DropDownList ddlBnkAddress4;
        protected System.Web.UI.WebControls.TextBox txtITPANo1;
        protected System.Web.UI.WebControls.DropDownList ddlLCountry;
        protected System.Web.UI.WebControls.DropDownList ddlDState;
        protected System.Web.UI.WebControls.DropDownList ddlCCountry;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkCSC;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optHighRisk;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optMediumRisk;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optLowRisk;
        protected System.Web.UI.HtmlControls.HtmlInputText txtKYCRefNo1;
        protected System.Web.UI.WebControls.TextBox txtCAddress4;
        //17-10-16
        protected System.Web.UI.WebControls.CheckBox chkCCF;
        protected System.Data.DataView oDVCorState;
        int sSigRefNo = 0;

        #endregion
        #region Web Form Designer generated code
        override protected void OnInit(EventArgs e)
        {
            InitializeComponent();
            base.OnInit(e);
        }

        private void InitializeComponent()
        {
            this.cmdUserAccount.Click += new System.EventHandler(this.cmdUserAccount_Click);
            this.cmdRelase.Click += new System.EventHandler(this.cmdRelase_Click);
            this.cmdAddNew.Click += new System.EventHandler(this.cmdAddNew_Click);
            this.cmdSave.ServerClick += new System.EventHandler(this.cmdSave_ServerClick);
            this.Unload += new System.EventHandler(this.Page_Unload);
            this.Load += new System.EventHandler(this.Page_Load);
            this.PreRender += new System.EventHandler(this.Page_PreRender);

        }
        #endregion
        #region Events

        private void Page_Unload(object sender, System.EventArgs e)
        {
            try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Start Page_Unload of" + this.Page.ToString()); }
            catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), "", this.Page.ToString(), "Start Page_Unload of" + this.Page.ToString()); }
            try
            {
                if (Session["CONN_MNGR"] != null)
                {
                    oConnMngr = (eDPBOS.ConnectionManager)Session["CONN_MNGR"];
                    oConnMngr.ReleaseDBConnection();
                }
            }
            catch (Exception ex) { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), "", this.Page.ToString(), "ReleaseDBConnection Page_Unload " + this.Page.ToString() + " Error description : " + ex.ToString()); }
            try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "End Page_Unload of" + this.Page.ToString()); }
            catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), "", this.Page.ToString(), "End  Page_Unload of" + this.Page.ToString()); }
        }


        private void Page_PreRender(object sender, System.EventArgs e)
        {
            if (bSessionExpired)
            {
                string sClientScript;
                sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT", sClientScript);
            }
            this.cmdAddNew.Attributes["onclick"] = "return cmdAddNew_onClick();";
            this.cmdRelase.Attributes.Add("onclick", "return cmdRelease_OnClick();");
        }

        private void Page_Load(object sender, System.EventArgs e)
        {
            txtBnkName.Attributes.Add("readonly", "readonly");
            txtBillSchemeDesc.Attributes.Add("readonly", "readonly");
            txtCBankName.Attributes.Add("readonly", "readonly");
            txtCBankCode.Attributes.Add("readonly", "readonly");
            txtCBranchName.Attributes.Add("readonly", "readonly");
            txtCMICR.Attributes.Add("readonly", "readonly");

            try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Start Page_Load of" + this.Page.ToString()); }
            catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), "", this.Page.ToString(), "Start Page_Load of" + this.Page.ToString()); }
            #region Default value set 
            string script = "";
            string sXMLdefaults = "";
            try
            {

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "LOAD DEFAULT VALUE XML FOR THE PAGE");
                //*LOAD DEFAULT VALUE XML FOR THE PAGE*/
                System.Xml.XmlDocument XmlDefault = new XmlDocument();
                string file = Request.PhysicalApplicationPath + "NSDL/Resources/XML/DefaultValues.xml";

                XmlDefault.Load(file);
                XmlNodeList DefaultList = XmlDefault.GetElementsByTagName("NsdlCMAcct");

                for (int i = 0; i < DefaultList.Count; i++)
                {

                    sXMLdefaults = sXMLdefaults + DefaultList[i].OuterXml;
                }
                script += "<xml id='XMLDefaultValues'>";
                script += sXMLdefaults;
                script += "</xml>";

            }
            catch (Exception ex)
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), ex.Message.ToString());
                script += "<xml id='XMLDefaultValues'>";
                script += "<NsdlCMAcct>";
                script += "<CONTROL>";
                script += "<NAME>NONE</NAME>";
                script += "<VALUE>NONE</VALUE>";
                script += "<TYPE>SELECT</TYPE>";
                script += "</CONTROL>";
                script += "</NsdlCMAcct>";
                script += "</xml>";
            }
            finally
            {
                this.RegisterClientScriptBlock("xmlDefaultValues", script);
            }
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "LOAD DEFAULT VALUE XML FOR THE PAGE END");
            #endregion

            /// Hide Release Button
            cmdRelase.Visible = false;

            this.txtContactPerson.Attributes.Add("onchange", "txtContactPerson_onChange()");
            this.txtLAddress4.Attributes.Add("onchange", "txtLAddress4_onChange()");
            this.txtLAddress3.Attributes.Add("onchange", "txtLAddress3_onChange()");
            this.txtCAddress3.Attributes.Add("onchange", "txtCAddress3_onChange()");
            this.txtName.Attributes.Add("onchange", "txtName_onChange()");

            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Added Client Side Events");

            oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString()
                , Application["SYS_DATABASE"].ToString());
            oNSDLMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString()
                , Application["NSDL_DATABASE"].ToString());
            oUserSession = (UserSession)Session["USER_SESSION"];
            Session["CONN_MNGR"] = oConnMngr;
            this.txtBranchCode.Attributes.Add("onchange", "txtBranch_code_onChange()");

            if (oUserSession == null)
            {
                oSYSCon = oConnMngr.GetDefaultDBConnection();
                oNSDLCon = oNSDLMngr.GetDefaultDBConnection();
                bSessionExpired = true;
                return;
            }
            else
            {
                oSYSCon = oConnMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());
                oNSDLCon = oNSDLMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());
                eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
                oUser.DataConnection = this.oSYSCon;
                oUser.Initilize();
                if (!oUser.UpdateUserSession(ref oUserSession))
                    Session["USER_SESSION"] = oUserSession;
            }
            oConnMngr.ClearError();
            this.cmdSaveDefaultValues.Visible = false;

            if (oSYSCon == null)
            {
                oConnMngr.ReleaseDBConnection();
                return;
            }
            outXmlForBeneficiaryAcctTypes();
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "handling new account entry mode");

            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            oBOmaster.dataConnection = this.oNSDLCon;
            string strDPMVersion = oBOmaster.getKeyValue("DPM_VERSION").Trim();
            hdnDPMVersion.Value = strDPMVersion;

            // this is to handle new account entry mode
            if (Request.QueryString["CLIENT_MODE"] != null)
            {
                client_mode = Request.QueryString["CLIENT_MODE"];
                QryStringClientMode = Request.QueryString["CLIENT_MODE"];
                client_mode = client_mode.Substring(client_mode.LastIndexOf("_") + 1, ((client_mode.Length - 1) - client_mode.LastIndexOf("_")));

                AccountManager acMngr = new AccountManager();
                acMngr.dataConnectionNSDL = this.oNSDLCon;
                string AccountId = Request.QueryString["ACCT_ID"];
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "chage to Delete Cancle Accounts from Tmp Tables");
                /* chage to Delete Cancle Accounts from Tmp Tables */
                if (client_mode == "EXST")
                {
                    CMAccount oCancleAcct = new CMAccount();
                    oCancleAcct.DPMVersion = hdnDPMVersion.Value;
                    oCancleAcct.dataConnectionNSDL = this.oNSDLCon;
                    oCancleAcct.AcctID = AccountId;
                    oCancleAcct.UpdateCancelledAccts();
                }
                /* chage to Delete Cancle Accounts from Tmp Tables Ends Here */

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "chage to Delete Cancle Accounts from Tmp Tables Ends Here");

                if (acMngr.IsClientInTempTable(AccountId))
                    client_mode = "NEW";
                else
                    client_mode = "EXST";

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "CliEnt Mode" + client_mode);
            }
            else
                client_mode = "NEW";

            cmdViewreport.Disabled = true;
            if (!Page.IsPostBack)
            {
                // this binds masters' values with control. Page maintains in view state.
                string sOpId = Request.QueryString["OP_ID"];
                string sAcctId = Request.QueryString["ACCT_ID"];
                string client = Request.QueryString["CLIENT_MODE"];

                string sBoStatus = "";
                sBoStatus = Request.QueryString["STATUS"];
                if (sBoStatus == null || sBoStatus.Trim() == "")
                    sBoStatus = "0";
                this.hdnBoStatus.Value = sBoStatus;

                if (sOpId != null)
                {
                    if (sOpId == "DefVal")
                        this.hdnCommand.Value = "DefVal";
                    else
                        this.hdnCommand.Value = sOpId;
                }
                else
                    this.hdnCommand.Value = "ADD";
                if (sAcctId != null)
                    this.hdnSelectedItem.Value = sAcctId;
                else
                    this.hdnSelectedItem.Value = "0";
                if (pageBind())
                {
                    this.cmdClr.Visible = false;
                    this.cmdSaveDefaultValues.Visible = false;

                    this.chkWarnings.Style["display"] = "none";
                    this.lblWarnigs.Style["display"] = "none";
                    this.chkWarnings.Checked = false;
                    string strIsMandetory = "";
                    bool IsOperationAllowed = false;
                    eDPBOS.UserManager oUserManager = new UserManager();

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Form Mode" + hdnCommand.Value);

                    switch (this.hdnCommand.Value)
                    {
                        case "ADD":
                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "in Add Mode");
                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults =true; </script>");
                            this.ChkSI.Checked = true;
                            this.lblMsgForm.Text = "[Add new account]";
                            this.cmdUserAccount.Style["display"] = "none";
                            this.chkGetDivBankDetails.Checked = true;
                            this.chkGetChargeBankDetails.Checked = true;
                            this.cmdAddNew.Style["display"] = "inline";
                            this.cmdUserAccount.Style["display"] = "none";
                            this.DivAcClose.Style["display"] = "none";
                            this.DivAcOpen.Style["display"] = "none";
                            this.DIVStatus.Style["display"] = "none";
                            this.txtBeneficiaryStatus.Style["display"] = "none";
                            this.txtAcctClosureDate.Style["display"] = "none";
                            this.txtAcctOpeningDate.Style["display"] = "none";
                            this.hdnDocTypeCode.Value = "1";
                            strIsMandetory = oBOmaster.GetIsInwardMandetory(this.hdnDocTypeCode.Value, "");
                            hdnInwardMandetory.Value = strIsMandetory;
                            break;
                        case "MODIFY":
                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "in Modify Mode");
                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults =false; </script>");
                            //this.imgClientSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=CLIENT";		
                            //this.imgPoaSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=POA";		
                            oUserManager.dataConnection = this.oSYSCon;
                            oUserManager.Initialize();
                            IsOperationAllowed = oUserManager.CheckUserAccessForOperation(oUserSession.UserId, OperationManager.NSDL.AUTHORISE_CLIENT_ACCOUNT);
                            cmdRelase.Visible = IsOperationAllowed;
                            //Modification request
                            //this.hdnDocTypeCode.Value="3";	
                            strIsMandetory = oBOmaster.GetIsInwardMandetory("", "MODIFY");
                            hdnInwardMandetory.Value = strIsMandetory;
                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling Fill Form");
                            fillForm(this.hdnSelectedItem.Value);

                            if (lblClient.Text.Trim() != "")
                                lblTitle.Text = lblTitle.Text + " Modification";

                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling Fill Form End");
                            this.lblMsgForm.Text = "Modify details for [" + this.hdnSelectedItem.Value + "]";
                            this.cmdAddNew.Style["display"] = "none";
                            this.cmdUserAccount.Style["display"] = "inline";
                            //this.chkRegisterOnly.Disabled = true;
                            break;
                        case "VIEW":
                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "in View Mode");
                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults =false; </script>");
                            //this.imgClientSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=CLIENT";		
                            //this.imgPoaSign.Src="signature.aspx?reqId=GET&amp;ACCT_ID="+ this.hdnSelectedItem.Value +"&amp;SIGTYPE=POA";		
                            oUserManager.dataConnection = this.oSYSCon;
                            oUserManager.Initialize();
                            IsOperationAllowed = oUserManager.CheckUserAccessForOperation(oUserSession.UserId, OperationManager.NSDL.AUTHORISE_CLIENT_ACCOUNT);
                            cmdRelase.Visible = IsOperationAllowed;

                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling Fill Form");
                            fillForm(this.hdnSelectedItem.Value);
                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling Fill Form End");
                            this.cmdAddNew.Style["display"] = "none";
                            this.cmdUserAccount.Style["display"] = "inline";
                            this.lblMsgForm.Text = "View details for [" + this.hdnSelectedItem.Value + "]";
                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling LockComponents");
                            LockComponents();
                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling LockComponents End");
                            break;
                        case "DefVal":
                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "In DefVal");
                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults =true; </script>");
                            this.ChkSI.Checked = true;
                            this.lblMsgForm.Text = "[Add new account]";
                            this.cmdUserAccount.Style["display"] = "none";
                            this.chkGetDivBankDetails.Checked = true;
                            this.chkGetChargeBankDetails.Checked = true;
                            this.cmdAddNew.Style["display"] = "inline";
                            this.cmdUserAccount.Style["display"] = "none";
                            this.cmdSave.Visible = false;
                            this.cmdAddNew.Visible = false;
                            this.cmdClr.Visible = true;
                            this.cmdSaveDefaultValues.Visible = true;
                            break;
                        default:
                            Page.RegisterClientScriptBlock("SET_DEFAULT", "<script> bLoadDefaults =false; </script>");
                            break;
                    }
                }
                else
                {
                    this.cmdSave.Style["display"] = "none";
                }
                //for navigate to kyc account opening
                if (sBoStatus == null || sBoStatus == "" || sBoStatus == "0")
                    sBoStatus = hdnStatusCode.Value;
                if (sOpId == null || sOpId == "")
                    sOpId = "VIEW";
                if (client == null || client == "")
                    client = "NEW";
                Session.Add("OP_ID", sOpId);
                Session.Add("STATUS", sBoStatus);
                Session.Add("CLIENT_MODE", client);
                Session.Add("PAGE", "NsdlCMAcct.aspx");
            }
            try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "End Page_Load of" + this.Page.ToString()); }
            catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), "", this.Page.ToString(), "End Page_Load of" + this.Page.ToString()); }
        }

        private void LockComponents()
        {
            this.cmdAddSignatory.Style["display"] = "none";
            this.cmdBillScheme.Style["display"] = "none";
            this.cmdBranchSearch.Style["display"] = "none";
            this.cmdClientSearch.Style["display"] = "none";
            this.cmdCMSearch.Style["display"] = "none";
            this.cmdCopyDetails.Style["display"] = "none";
            this.cmdCRNSearch.Style["display"] = "none";
            this.cmdDivBankSearch.Style["display"] = "none";
            this.cmdGroupSearch.Style["display"] = "none";
            this.cmdPaymentBankBtn.Style["display"] = "none";
            this.cmdSave.Style["display"] = "none";

            //lock controls for view
            this.ddlDState.Enabled = false;

            this.ddlDState.Enabled = false;
            this.chkRegisterOnly.Disabled = true;
            this.cmdSave.Visible = false;
            this.hdnGroupId.Disabled = true;
            this.txtRelId.Enabled = false;
            this.cmdCRNSearch.Disabled = true;
            this.txtARN.Enabled = false;
            this.txtCMBPID.Enabled = false;
            this.cmdCMSearch.Disabled = true;
            this.txtCCCMID.Enabled = false;
            this.txtShortName.Enabled = false;
            this.txtAcctOpeningDate.Enabled = false;
            this.txtBranch.Enabled = false;
            this.txtBranchCode.Enabled = false;
            this.cmdBranchSearch.Disabled = true;
            this.txtBranchCode.Enabled = false;
            this.txtSebiRegNo.Enabled = false;
            this.lstAccntType.Disabled = true;
            this.lstAcctSubType.Disabled = true;
            this.EnableViewState = true;
            this.ChkSI.Enabled = false;
            this.txtSIExecDate.Disabled = true;
            this.txtName.Enabled = false;
            this.txtContactPerson.Enabled = false;
            this.txtIntroducerRefID.Enabled = false;
            this.cmdClientSearch.Disabled = true;
            this.txtBillScheme.Enabled = false;
            this.cmdBillScheme.Disabled = true;
            this.chkFaxIndemnity.Disabled = true;
            this.lstStatementFrequency.Disabled = true;
            this.txtITPANo.Enabled = false;
            this.txtFstMapinId.Enabled = false;
            this.txtFstMobileNo.Enabled = false;
            this.chkFstSMSFlag.Disabled = true;
            this.txtDeductStatus.Enabled = false;
            this.txtRBIRefNo.Enabled = false;
            this.txtRBIApprovalDate.Disabled = true;
            this.txtLAddress1.Enabled = false;
            this.txtLAddress2.Enabled = false;
            this.txtLAddress3.Enabled = false;
            this.txtLAddress4.Enabled = false;
            this.ddlLCountry.Enabled = false;
            this.txtLFax.Enabled = false;
            this.txtLPhone.Enabled = false;
            this.txtLPIN.Enabled = false;
            this.txtCAddress1.Enabled = false;
            this.txtCAddress2.Enabled = false;
            this.txtCAddress3.Enabled = false;
            this.txtCAddress3.Enabled = false;
            this.ddlCState.Enabled = false;
            this.ddlCCountry.Enabled = false;
            this.txtCPhone.Enabled = false;
            this.txtCPIN.Enabled = false;
            this.txtEmail.Enabled = false;
            this.txtBnkAccntNo.Enabled = false;
            this.txtBnkAddress.Enabled = false;
            this.txtBnkAddress2.Enabled = false;
            this.txtBnkAddress3.Enabled = false;
            this.txtBnkAddress4.Enabled = false;

            this.txtBnkMICR.Enabled = false;
            this.txtBnkName.Enabled = false;
            this.txtBnkPIN.Enabled = false;
            this.cmdDivBankSearch.Disabled = true;
            this.lstBnkAccntType.Disabled = true;
            this.lstBnkAccntType.Disabled = true;
            this.hdnGroupId.Disabled = true;
            this.txtGroup.Enabled = true;
            this.txtCBankAcctNumber.Enabled = false;
            this.chkCopyDivBank.Disabled = true;
            this.txtCBankName.Enabled = false;
            this.txtCMICR.Enabled = false;
            this.txtCBankCode.Enabled = false;
            this.lstCBankAccntType.Disabled = true;
            this.cmdPaymentBankBtn.Disabled = true;
            this.txtPDBankName.Enabled = false;
            this.txtPDCash.Enabled = false;
            this.txtPDChequeAmount.Enabled = false;
            this.txtPDChequeNumber.Enabled = false;
            this.txtPDDepoRecNo.Enabled = false;
            this.txtPDFees.Enabled = false;
            this.txtPDRecepient.Enabled = false;
            this.txtPDDepositAmt.Enabled = false;
            this.lstPDPM.Enabled = false;
            this.ChklstDocumentRecieved.Enabled = false;
            this.cmdAddSignatory.Disabled = true;

            //PMLA details
            this.chkStaffAcct.Disabled = true;
            this.chkHouseAcct.Disabled = true;
            this.chkSuspBackground.Disabled = true;
            this.chkCircTrading.Disabled = true;
            this.chkAcctClosetoEstablishEntities.Disabled = true;
            this.chkOthers.Disabled = true;
            this.chkCSC.Disabled = true;
            this.txtPMLARemarks.Disabled = true;

            //Risk Category 
            this.optHighRisk.Disabled = true;
            this.optLowRisk.Disabled = true;
            this.optMediumRisk.Disabled = true;

            lstGroup.Disabled = true;
            lstCompression.Disabled = true;
            lstReportFormat.Disabled = true;
            chkSignPDFDigitally.Disabled = true;
            chkEncPDFWithPWD.Disabled = true;
            this.cmdDivIFSCSearch.Disabled = true;
            this.txtFranchiseCode.Disabled = true;

            this.chkBSDA.Disabled = true;
            this.chkRGESS.Disabled = true;
            //17-10-16
            this.chkCCF.Enabled = false;
            this.chkFirstEmailRTA.Disabled = true;
            this.txtAadharIdFirstHolder.Disabled = true;
            this.txtCustIdFirstHolder.Disabled = true;

            if (hdnDPMVersion.Value == "12.0")
            {
                chkCommodityFlag.Disabled = true;
                txtIFSC.Enabled = false;
                chkFirstHolderAuthFlag.Disabled = true;
                chkSecondHolderAuthFlag.Disabled = true;
                chkThirdHolderAuthFlag.Disabled = true;
            }
        }


        private void cmdSave_ServerClick(object sender, System.EventArgs e)
        {
            string Acct_Id = "";
            string retMsg = "";
            if (bSessionExpired) return;
            bool valid = false;
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "In cmdSave_ServerClick");
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling validateEntryForm");
            valid = validateEntryForm();
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling validateEntryForm End");
            eDPBOS.NSDL.CMAccount oAccount = new CMAccount();
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            oBOmaster.dataConnection = this.oNSDLCon;
            oAccount.AcctOpenInsertModeSP = oBOmaster.getKeyValue("ACCT_OPEN_INSERT_MODE_SP");
            System.Data.SqlClient.SqlTransaction oTrans = null;
            oTrans = this.oNSDLCon.BeginTransaction();


            oAccount.DPMVersion = hdnDPMVersion.Value;
            oAccount.IsInwardMandetory = hdnInwardMandetory.Value;


            #region Update information for account Object
            if (valid)
            {
                bool registerOnly;
                registerOnly = this.chkRegisterOnly.Checked;
                //         oAccount = new CMAccount();
                oAccount.DPMVersion = hdnDPMVersion.Value;
                oAccount.OP_ID = hdnCommand.Value.ToString();
                /// Create Account object if Page  request is 'ADD' new account 
                /// fetch account object if Page  request is 'MODIFY' 
                /// an existing account.

                #region Create/Get  Account object 
                switch (this.hdnCommand.Value)
                {
                    case "ADD":
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "In Add Mode");
                        eDPBOS.NSDL.AccountManager oAccountmanager = new eDPBOS.NSDL.AccountManager();
                        oAccount.DPMVersion = hdnDPMVersion.Value;
                        oAccountmanager.dataConnectionNSDL = this.oNSDLCon;
                        oAccountmanager.dataConnection = this.oSYSCon;
                        oAccountmanager.Transaction = oTrans;
                        oAccount.dataConnection = this.oSYSCon;
                        oAccount.dataConnectionNSDL = this.oNSDLCon;
                        oAccount.ShortName = this.txtShortName.Text;
                        oAccount.Name = this.txtName.Text;
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling createCMAccount");
                        if (oAccount.AcctOpenInsertModeSP.ToString().Trim().ToUpper() == "Y")
                        {

                        }
                        else
                        {
                            oAccount = oAccountmanager.createCMAccount(this.txtName.Text, this.txtShortName.Text);
                        }
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling createCMAccount : " + oAccountmanager.GetLastError());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling createCMAccount End");

                        if (oAccount == null)
                        {
                            this.lblMsgForm.Text = "[" + oAccountmanager.GetLastError() + "]";
                        }
                        break;
                    case "MODIFY":
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "In Modify Mode");
                        oAccount.dataConnection = this.oSYSCon;
                        oAccount.dataConnectionNSDL = this.oNSDLCon;
                        oAccount.AcctID = this.hdnSelectedItem.Value;
                        break;
                }
                #endregion

                /// Update all fields 
                /// set page request as 'MODIFY' 
                /// if the method call results in sucessful run 
                /// else handle error 											
                oAccount.Transaction = oTrans;
                oAccount.Transaction = oTrans;

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "client_mode : " + client_mode);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling Initialise");
                if (oAccount.AcctOpenInsertModeSP.ToString().Trim().ToUpper() == "Y")
                {

                }
                else
                {
                    if (client_mode == "EXST")
                        oAccount.Initialise();
                    else
                        oAccount.InitialiseNew();
                }

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling Initialise : " + oAccount.LastError.Message);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling Initialise End");


                if (oAccount == null)
                {
                    this.lblMsgForm.Text = "[Account creation failed]";
                    return;
                }
                oAccount.ShortName = this.txtShortName.Text;
                oAccount.Name = this.txtName.Text;
                oAccount.RelId = this.txtRelId.Text;
                oAccount.ARN = this.txtARN.Text;
                if (this.hdnStatusCode.Value != "-1" || this.hdnStatusCode.Value.Trim() != "")
                    oAccount.StatusCode = System.Int32.Parse(this.hdnStatusCode.Value);
                if (this.hdnGroupId.Value != "")
                {
                    oAccount.AccountGroup = System.Int32.Parse(this.hdnGroupId.Value);
                }
                else
                {
                    oAccount.AccountGroup = -1;
                }

                oAccount.CMBPId = this.txtCMBPID.Text;
                oAccount.Branch = this.txtBranchCode.Text;
                oAccount.ContactPerson = this.txtContactPerson.Text;


                oAccount.SebiRegNumber = this.txtSebiRegNo.Text;

                if (this.chkFaxIndemnity.Checked)
                    oAccount.FaxIndemnity = true;
                else
                    oAccount.FaxIndemnity = false;
                if (chkIPVPerformed.Checked)
                    oAccount.IPVPerformed = "Y";
                else
                    oAccount.IPVPerformed = "N";

                if (chkIPVPerformed.Checked)
                {
                    if (optActualIPV.Checked)
                        oAccount.IPVType = "A";
                    else if (optWebCamIPV.Checked)
                        oAccount.IPVType = "W";
                }
                else
                    oAccount.IPVType = "";


                System.IFormatProvider format =
                    new System.Globalization.CultureInfo("en-GB", true);

                if (this.ChkSI.Checked)
                {
                    oAccount.StandingInstructionIndicator = true;
                    if (this.txtSIExecDate.Value != "dd/mm/yyyy")
                        oAccount.StandingInstructionExecDate = DateTime.Parse(this.txtSIExecDate.Value, format);
                    else
                        oAccount.StandingInstructionExecDate = DateTime.MinValue;
                }
                else
                {
                    oAccount.StandingInstructionIndicator = false;
                    oAccount.StandingInstructionExecDate = DateTime.MinValue;
                }

                if (this.txtIntroducerRefID.Text.Trim().CompareTo("") != 0)
                {
                    oAccount.IntroducerRefID = System.Int32.Parse(this.txtIntroducerRefID.Text);
                }
                else
                {
                    oAccount.IntroducerRefID = -1;
                }

                if (this.txtAcctOpeningDate.Text.Length == 0)
                    oAccount.AcctOpeningDate = System.DateTime.MinValue;
                else
                    oAccount.AcctOpeningDate = System.DateTime.Parse(this.txtAcctOpeningDate.Text, format);

                if (!this.lstAccntType.Disabled)
                {
                    if (Request.Form["lstAccntType"] == null || Request.Form["lstAccntType"].Trim().Length == 0)
                        oAccount.AccntType = -1;
                    else
                        oAccount.AccntType = System.Int32.Parse(Request.Form["lstAccntType"].ToString());
                }
                if (!this.lstAcctSubType.Disabled)
                {
                    if (Request.Form["lstAcctSubType"] == null || Request.Form["lstAcctSubType"].Trim().Length == 0)
                        oAccount.AcctSubType = -1;
                    else
                        oAccount.AcctSubType = System.Int32.Parse(Request.Form["lstAcctSubType"].ToString());
                }

                //we will insert correspondennce address in bo_client_master_other details now
                #region // Correspondance details
                Address ocorrespondanceaddress = new Address();
                ocorrespondanceaddress.Address1 = this.txtCAddress1.Text;
                ocorrespondanceaddress.Address2 = this.txtCAddress2.Text;
                ocorrespondanceaddress.Address3 = this.txtCAddress3.Text;
                ocorrespondanceaddress.Address4 = this.txtCAddress4.Text;
                ocorrespondanceaddress.Country = this.ddlCCountry.SelectedValue;
                ocorrespondanceaddress.ZIP = this.txtCPIN.Text;
                ocorrespondanceaddress.Phone = this.txtCPhone.Text;
                ocorrespondanceaddress.Email = this.txtEmail.Text;
                oAccount.CorrespondanceAddress = ocorrespondanceaddress;
                #endregion

                #region //Local Address	
                Address oLocalAddress = new Address();
                oLocalAddress.LState = this.ddlDState.SelectedValue;
                oLocalAddress.Address1 = this.txtLAddress1.Text;
                oLocalAddress.FAX = this.txtLFax.Text;
                oLocalAddress.Address2 = this.txtLAddress2.Text;
                oLocalAddress.Address3 = this.txtLAddress3.Text;
                oLocalAddress.Phone = this.txtLPhone.Text;
                oLocalAddress.Address4 = this.txtLAddress4.Text;
                oLocalAddress.Country = this.ddlLCountry.SelectedValue;
                oLocalAddress.ZIP = this.txtLPIN.Text;
                oAccount.LocalAddress = oLocalAddress;
                #endregion

                #region //FINANCIAL DETAILS 
                //Divident Bank Details   
                Bank oDividentBank = new Bank();
                oDividentBank.AccountNumber = this.txtBnkAccntNo.Text;
                oDividentBank.AccountType = this.lstBnkAccntType.Value;
                oDividentBank.Name = this.txtBnkName.Text;
                oDividentBank.MICR = this.txtBnkMICR.Text;
                oDividentBank.Address1 = this.txtBnkAddress.Text;
                oDividentBank.Address2 = this.txtBnkAddress2.Text;
                oDividentBank.Address3 = this.txtBnkAddress3.Text;
                oDividentBank.Address4 = this.txtBnkAddress4.Text;
                oDividentBank.PIN = this.txtBnkPIN.Text;
                oDividentBank.GSTIN = this.txtGSTIN.Value;
                oAccount.DividentBank = oDividentBank;
                oAccount.ITPANumber = this.txtITPANo.Text;
                oAccount.MAPINId = this.txtFstMapinId.Text;
                oAccount.MobileNo = this.txtFstMobileNo.Text;
                oAccount.SMSFlag = this.chkFstSMSFlag.Checked ? "Y" : "N";
                oAccount.TaxDeductStatus = this.txtDeductStatus.Text;
                oAccount.RBIReferenceNumber = this.txtRBIRefNo.Text;
                if (this.txtRBIApprovalDate.Value.ToUpper() == "DD/MM/YYYY")
                    oAccount.RBIApprovalDate = System.DateTime.MinValue;
                else
                    oAccount.RBIApprovalDate =
                        System.DateTime.Parse(this.txtRBIApprovalDate.Value, format);
                #endregion
                #region //SIGNATORIES 
                oAccount.Signatories = new ArrayList();
                char[] delemiter = new char[1] { ',' };

                if (Request.Form["txtReference"] != null)
                {
                    for (int i = 0; i < Request.Form["txtReference"].Split(delemiter).Length; i++)
                    {

                        Signatory oSignatory = new Signatory();
                        oSignatory.Number = i + 2;
                        oSignatory.AcctId = oAccount.AcctID;
                        oSignatory.Indicator = System.Int32.Parse(Request.Form["txtCategoryValue"].Split(delemiter)[i].ToString());
                        if (hdnDPMVersion.Value == "12.0")
                        {
                            if (Request.Form["txtReference"] != "")
                            {
                                try
                                {
                                    oSignatory.SignatoryId = Int64.Parse(Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";", ","));
                                    //oSignatory.Reference =	"";
                                }
                                catch (Exception ex)
                                {
                                    oSignatory.SignatoryId = -1;
                                }
                            }
                            else
                            {
                                oSignatory.SignatoryId = -1;
                            }
                        }
                        else
                        {
                            oSignatory.Reference = Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";", ",");
                            oSignatory.SignatoryId = -1;
                        }
                        oSignatory.Name = Request.Form["txtSignatoryName"].Split(delemiter)[i].ToString();
                        oSignatory.Reference = Request.Form["txtSigReference"].Split(delemiter)[i].ToString().Replace(";", ",");
                        oAccount.Signatories.Add(oSignatory);
                    }
                    Session["SigDetails"] = oAccount.Signatories;
                }
                #endregion

                if (hdnDPMVersion.Value == "12.0")
                {

                    oAccount.POADetails = new ArrayList();
                    oAccount.DPMVersion = hdnDPMVersion.Value;
                    if (Request.Form["lstHolderNo"] != null)
                    {

                        System.IFormatProvider dtformat =
                            new System.Globalization.CultureInfo("en-GB", true);
                        for (int i = 0; i < Request.Form["lstHolderNo"].Split(delemiter).Length; i++)
                        {
                            POA oPOA = new POA();
                            if (oAccount.AcctID != "")
                            {
                                oPOA.AcctId = int.Parse(oAccount.AcctID);
                            }
                            else
                            {
                                if (hdnSelectedItem.Value.Trim() != "")
                                {
                                    oPOA.AcctId = int.Parse(hdnSelectedItem.Value.Trim());
                                }
                            }

                            if (Request.Form["txtEffectiveFrom"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
                                oPOA.CreationDate = DateTime.Parse(Request.Form["txtEffectiveFrom"].Split(delemiter)[i].ToString(), dtformat);
                            else
                                oPOA.CreationDate = DateTime.MinValue;


                            if (Request.Form["txtEffectiveTo"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
                                oPOA.DeactivationDate = DateTime.Parse(Request.Form["txtEffectiveTo"].Split(delemiter)[i].ToString(), dtformat);
                            else
                                oPOA.DeactivationDate = DateTime.MinValue;


                            oPOA.HolderIndicator = int.Parse(Request.Form["lstHolderNo"].Split(delemiter)[i].ToString());
                            oPOA.POAID = int.Parse(Request.Form["txtPoaId"].Split(delemiter)[i].ToString());
                            oPOA.POAType = Request.Form["lstPoaType"].Split(delemiter)[i].ToString();
                            oPOA.Remarks = Request.Form["txtRemarks"].Split(delemiter)[i].ToString();
                            oAccount.POADetails.Add(oPOA);

                        }
                        Session["POADetails"] = oAccount.POADetails;
                    }
                }

                //Other	details 
                oAccount.StatementFrequiency = lstStatementFrequency.Value;
                oAccount.BillScheme = this.txtBillScheme.Text;
                #region // Payment Details 
                PaymentDetails oPaymentDetails = new PaymentDetails();
                if (this.txtPDFees.Text.ToString().Trim().Length == 0)
                    oPaymentDetails.MembershipFees = 0;
                else
                    oPaymentDetails.MembershipFees = System.Double.Parse(this.txtPDFees.Text);

                if (this.txtPDDepositAmt.Text.ToString().Trim().Length == 0)
                    oPaymentDetails.DepositAmount = 0;
                else
                    oPaymentDetails.DepositAmount = System.Double.Parse(this.txtPDDepositAmt.Text);

                if (this.txtPDCash.Text.ToString().Trim().Length == 0)
                    oPaymentDetails.CashAmount = -1;
                else
                    oPaymentDetails.CashAmount = System.Double.Parse(this.txtPDCash.Text);

                if (this.txtPDChequeAmount.Text.ToString().Trim().Length == 0)
                    oPaymentDetails.ChequeAmount = 0;
                else
                    oPaymentDetails.ChequeAmount = System.Double.Parse(this.txtPDChequeAmount.Text);
                oPaymentDetails.ReceiptNumber = this.txtPDRecepient.Text;
                oPaymentDetails.DepositReceiptNumber = this.txtPDDepoRecNo.Text;
                oPaymentDetails.PaymentMode = System.Char.Parse(this.lstPDPM.Items[this.lstPDPM.SelectedIndex].Value); //'C';//this.lstPDPM.DataValueField.ToCharArray()[0];

                oPaymentDetails.ChequeNumber = this.txtPDChequeNumber.Text;
                oPaymentDetails.BankName = this.txtPDBankName.Text;
                oAccount.oPaymentDetails = oPaymentDetails;
                #endregion
                #region //charges Account properties ...  					
                Bank oChargesBank = new Bank();
                oChargesBank.AccountNumber = this.txtCBankAcctNumber.Text;
                oChargesBank.AccountType = this.lstCBankAccntType.Value;
                oChargesBank.Name = this.txtCBankName.Text;
                oChargesBank.MICR = this.txtCMICR.Text;
                oChargesBank.BankCode = this.txtCBankCode.Text;
                oAccount.ChargesBank = oChargesBank;
                #endregion
                #region // document submitted list 
                ArrayList oDocuments = new ArrayList();
                foreach (ListItem document in ChklstDocumentRecieved.Items)
                {
                    if (document.Selected)
                    {
                        oDocuments.Add(document);
                    }

                }
                oAccount.oDocumentRecieved = oDocuments;
                #endregion

                //PMLA Account Category Details
                if (this.chkStaffAcct.Checked)
                    oAccount.PMLAStaffAccount = "Y";
                else
                    oAccount.PMLAStaffAccount = "N";

                if (this.chkHouseAcct.Checked)
                    oAccount.PMLAHouseAccount = "Y";
                else
                    oAccount.PMLAHouseAccount = "N";

                if (this.chkSuspBackground.Checked)
                    oAccount.PMLAAcctWithSuspBackground = "Y";
                else
                    oAccount.PMLAAcctWithSuspBackground = "N";

                if (this.chkCircTrading.Checked)
                    oAccount.PMLACircularTradingAccts = "Y";
                else
                    oAccount.PMLACircularTradingAccts = "N";

                if (this.chkAcctClosetoEstablishEntities.Checked)
                    oAccount.PMLAEstabishedBussEntitiesAccts = "Y";
                else
                    oAccount.PMLAEstabishedBussEntitiesAccts = "N";

                oAccount.PMLAClientWithSpecialCategory = chkCSC.Checked ? "Y" : "N";

                if (this.chkOthers.Checked)
                    oAccount.PMLAOtherAccts = "Y";
                else
                    oAccount.PMLAOtherAccts = "N";

                //if (this.txtPMLARemarks.Value != "" )
                //{
                oAccount.PMLARemarks = this.txtPMLARemarks.Value;
                //}

                //Risk Category
                if (this.optHighRisk.Checked)
                    oAccount.RiskCategory = "H";
                if (this.optLowRisk.Checked)
                    oAccount.RiskCategory = "L";
                if (this.optMediumRisk.Checked)
                    oAccount.RiskCategory = "M";

                #region EMAIL Details		

                if (lstGroup.SelectedIndex != 0)
                    oAccount.GroupName = lstGroup.Value;
                else
                    oAccount.GroupName = "";

                if (lstReportFormat.Value != "0")
                    oAccount.CompressedMail = lstCompression.Value;
                else
                    oAccount.CompressedMail = "";

                if (lstReportFormat.SelectedIndex != 0)
                    oAccount.ReportFormat = lstReportFormat.Value;
                else
                    oAccount.ReportFormat = "";

                if (chkSignPDFDigitally.Checked)
                    oAccount.SignedPDF = "Y";
                else
                    oAccount.SignedPDF = "N";

                if (chkEncPDFWithPWD.Checked)
                    oAccount.EncryptedPDF = "Y";
                else
                    oAccount.EncryptedPDF = "N";

                if (hdnDPMVersion.Value == "12.0")
                {
                    if (chkFirstHolderAuthFlag.Checked)
                        oAccount.FirstHolderAuthFlag = "Y";
                    else
                        oAccount.FirstHolderAuthFlag = "N";

                    if (chkSecondHolderAuthFlag.Checked)
                        oAccount.SecondHolderAuthFlag = "Y";
                    else
                        oAccount.SecondHolderAuthFlag = "N";

                    if (chkThirdHolderAuthFlag.Checked)
                        oAccount.ThirdHolderAuthFlag = "Y";
                    else
                        oAccount.ThirdHolderAuthFlag = "N";

                    if (chkCommodityFlag.Checked)
                        oAccount.CommodityFlag = "Y";
                    else
                        oAccount.CommodityFlag = "N";

                    oAccount.IFSC = txtIFSC.Text.Trim();

                    if (this.txtFranchiseCode.Value != "")
                    {
                        oAccount.FranchiseCode = this.txtFranchiseCode.Value;
                    }
                    else
                    {
                        oAccount.FranchiseCode = "";
                    }

                }

                #endregion
                /// check if time stamp is a match 										
                DateTime currentTimeStamp = oAccount.GetLastModTimeStamp();
                if (this.hdnPreviousTimeStamp.Value != currentTimeStamp.ToString() && this.hdnCommand.Value != "ADD")
                {
                    this.lblMsgForm.Text = "[Modification denied ,account have changed]";
                    if (oTrans != null)
                    {
                        oTrans.Rollback();
                    }
                    fillForm(this.hdnSelectedItem.Value);
                    return;
                }
                // OBJECT UPDATE COMMAND 					
                oAccount.Client_Mode = client_mode;

                oAccount.BSDA = chkBSDA.Checked ? "Y" : "N";
                oAccount.RGESS = chkRGESS.Checked ? "Y" : "N";
                //17-10-16
                oAccount.CCF = chkCCF.Checked ? "Y" : "N";
                oAccount.FirstEmailRTA = chkFirstEmailRTA.Checked ? "Y" : "N";
                oAccount.AadharIdFirstHolder = txtAadharIdFirstHolder.Value;
                oAccount.CustIdFirstHolder = txtCustIdFirstHolder.Value;
                oAccount.KYCRefNo = txtKYCRefNo1.Value;
                // putting corres address in foreign address 
                #region Foregin Address

                Address oForeignAddress = new Address();
                oForeignAddress.Address1 = this.txtCAddress1.Text.Trim();
                oForeignAddress.Address2 = this.txtCAddress2.Text.Trim();
                oForeignAddress.Address3 = this.txtCAddress3.Text.Trim();
                oForeignAddress.Address4 = this.txtCAddress4.Text.Trim();
                oForeignAddress.State = this.ddlCState.SelectedValue.Trim();
                oForeignAddress.Country = this.ddlCCountry.SelectedValue;
                oForeignAddress.ZIP = this.txtCPIN.Text.Trim();
                oForeignAddress.Phone = this.txtCPhone.Text.Trim();
                oAccount.ForeignAddress = oForeignAddress;
                #endregion

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Callinf Update Function");

                if (oAccount.AcctOpenInsertModeSP.ToString().Trim().ToUpper() == "Y")
                {
                    if (!oAccount.Update(this.oUserSession.UserId, ref Acct_Id, ref retMsg))
                    {
                        this.lblMsgForm.Text = "[" + oAccount.GetLastError().Message + "]";
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling Update Function Error : " + oAccount.GetLastError().Message);
                        oTrans.Rollback();
                    }
                    else
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling GetTransactionStatus");

                        int status = 1000;
                        oAccount.AcctID = Acct_Id;
                        if (client_mode == "NEW")
                            status = oAccount.GetTransactionStatusNew();
                        else
                            status = oAccount.GetTransactionStatus();

                        //Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Calling GetTransactionStatus Error : "+oAccount.GetLastError().Message);
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling GetTransactionStatus End");

                        this.hdnCommand.Value = "MODIFY";
                        oAccount.OP_ID = hdnCommand.Value.ToString();
                        this.hdnSelectedItem.Value = oAccount.AcctID;
                        this.lblMsgForm.Text = "Information saved  [" + oAccount.AcctID + "]";
                        if (this.chkRegisterOnly.Checked)
                        {
                            oAccount.SetStatus(AccountManager.STATE_REGISTERED_AT_BO);
                            this.lblMsgForm.Text = "Registered [" + oAccount.AcctID + "]";
                        }
                        else if (status == AccountManager.STATE_REGISTERED_AT_BO)
                        {
                            oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
                            this.lblMsgForm.Text = "Captured [" + oAccount.AcctID + "]";
                        }
                        else if (status == AccountManager.CAPTURED_AT_DPM)
                        {
                            oAccount.SetStatus(AccountManager.MODIFIED);
                            this.lblMsgForm.Text = "Modified [" + oAccount.AcctID + "]";
                        }
                        else if (status == AccountManager.CANCELLED_AT_BO)
                        {
                            oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
                            this.lblMsgForm.Text = "[Modified  " + oAccount.AcctID + "]";
                        }

                        string sScriptHtml = "<script> alert('" + this.lblMsgForm.Text + "' )</script>";
                        this.RegisterClientScriptBlock("script", sScriptHtml);
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Comiiting Trans");
                        oTrans.Commit();

                        bool IsOperationAllowed = false;
                        eDPBOS.UserManager oUserManager = new UserManager();
                        oUserManager.dataConnection = this.oSYSCon;
                        oUserManager.Initialize();
                        IsOperationAllowed = oUserManager.CheckUserAccessForOperation(oUserSession.UserId, OperationManager.NSDL.AUTHORISE_CLIENT_ACCOUNT);
                        cmdRelase.Visible = IsOperationAllowed;

                        this.chkWarnings.Style["display"] = "none";
                        this.lblWarnigs.Style["display"] = "none";
                        this.chkWarnings.Checked = false;

                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling Fill Form");
                        fillForm(this.hdnSelectedItem.Value);
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling Fill Form End");
                    }
                }
                else
                {
                    if (!oAccount.Update(this.oUserSession.UserId, ref Acct_Id, ref retMsg))
                    {
                        this.lblMsgForm.Text = "[" + oAccount.GetLastError().Message + "]";
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling Update Function Error : " + oAccount.GetLastError().Message);
                        oTrans.Rollback();
                    }
                    else
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling GetTransactionStatus");

                        int status = 1000;
                        if (client_mode == "NEW")
                            status = oAccount.GetTransactionStatusNew();
                        else
                            status = oAccount.GetTransactionStatus();

                        //Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Calling GetTransactionStatus Error : "+oAccount.GetLastError().Message);
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling GetTransactionStatus End");

                        this.hdnCommand.Value = "MODIFY";
                        oAccount.OP_ID = hdnCommand.Value.ToString();
                        this.hdnSelectedItem.Value = oAccount.AcctID;
                        this.lblMsgForm.Text = "Information saved  [" + oAccount.AcctID + "]";
                        if (this.chkRegisterOnly.Checked)
                        {
                            oAccount.SetStatus(AccountManager.STATE_REGISTERED_AT_BO);
                            this.lblMsgForm.Text = "Registered [" + oAccount.AcctID + "]";
                        }
                        else if (status == AccountManager.STATE_REGISTERED_AT_BO)
                        {
                            oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
                            this.lblMsgForm.Text = "Captured [" + oAccount.AcctID + "]";
                        }
                        else if (status == AccountManager.CAPTURED_AT_DPM)
                        {
                            oAccount.SetStatus(AccountManager.MODIFIED);
                            this.lblMsgForm.Text = "Modified [" + oAccount.AcctID + "]";
                        }
                        else if (status == AccountManager.CANCELLED_AT_BO)
                        {
                            oAccount.SetStatus(AccountManager.STATE_CAPTURED_AT_BO);
                            this.lblMsgForm.Text = "[Modified  " + oAccount.AcctID + "]";
                        }

                        string sScriptHtml = "<script> alert('" + this.lblMsgForm.Text + "' )</script>";
                        this.RegisterClientScriptBlock("script", sScriptHtml);
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Comiiting Trans");
                        oTrans.Commit();

                        bool IsOperationAllowed = false;
                        eDPBOS.UserManager oUserManager = new UserManager();
                        oUserManager.dataConnection = this.oSYSCon;
                        oUserManager.Initialize();
                        IsOperationAllowed = oUserManager.CheckUserAccessForOperation(oUserSession.UserId, OperationManager.NSDL.AUTHORISE_CLIENT_ACCOUNT);
                        cmdRelase.Visible = IsOperationAllowed;

                        this.chkWarnings.Style["display"] = "none";
                        this.lblWarnigs.Style["display"] = "none";
                        this.chkWarnings.Checked = false;

                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling Fill Form");
                        fillForm(this.hdnSelectedItem.Value);
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Calling Fill Form End");
                    }
                }
                oAccount.Dispose();
            }
            else
            {
                this.lblMsgForm.Text = "[Form not valid, check Validation summary]";

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Form not valid, check Validation summary");

                CMAccount OSigAccount = new CMAccount();
                OSigAccount.DPMVersion = hdnDPMVersion.Value;
                OSigAccount.Signatories = new ArrayList();
                OSigAccount.POADetails = new ArrayList();

                char[] delemiter = new char[1] { ',' };

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Code For Maintaing Signatory Details");
                if (Request.Form["txtReference"] != null)
                {
                    for (int i = 0; i < Request.Form["txtReference"].Split(delemiter).Length; i++)
                    {

                        Signatory oSignatory1 = new Signatory();
                        oSignatory1.Number = i + 2;
                        oSignatory1.Indicator = System.Int32.Parse(Request.Form["txtCategoryValue"].Split(delemiter)[i].ToString());
                        if (hdnDPMVersion.Value == "12.0")
                        {
                            if (Request.Form["txtReference"] != "")
                            {
                                oSignatory1.SignatoryId = Int64.Parse(Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";", ","));
                                //oSignatory1.Reference =	"";
                            }
                            else
                            {
                                oSignatory1.SignatoryId = -1;
                            }
                        }
                        else
                        {
                            oSignatory1.Reference = Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";", ",");
                            oSignatory1.SignatoryId = -1;
                        }

                        //oSignatory1.Reference =		Request.Form["txtReference"].Split(delemiter)[i].ToString()    ;
                        oSignatory1.Name = Request.Form["txtSignatoryName"].Split(delemiter)[i].ToString();
                        oSignatory1.Reference = Request.Form["txtSigReference"].Split(delemiter)[i].ToString().Replace(";", ",");
                        OSigAccount.Signatories.Add(oSignatory1);
                    }
                }

                if (hdnDPMVersion.Value == "12.0")
                {
                    POA oPOA = new POA();
                    if (Request.Form["lstHolderNo"] != null)
                    {
                        System.IFormatProvider dtformat =
                            new System.Globalization.CultureInfo("en-GB", true);
                        for (int i = 0; i < Request.Form["lstHolderNo"].Split(delemiter).Length; i++)
                        {
                            if (oAccount.AcctID != "")
                            {
                                oPOA.AcctId = int.Parse(oAccount.AcctID);
                            }
                            else
                            {

                                oPOA.AcctId = int.Parse(hdnSelectedItem.Value);
                            }

                            if (Request.Form["txtEffectiveFrom"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
                                oPOA.CreationDate = DateTime.Parse(Request.Form["txtEffectiveFrom"].Split(delemiter)[i].ToString(), dtformat);
                            else
                                oPOA.CreationDate = DateTime.MinValue;

                            if (Request.Form["txtEffectiveTo"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
                                oPOA.DeactivationDate = DateTime.Parse(Request.Form["txtEffectiveTo"].Split(delemiter)[i].ToString(), dtformat);
                            else
                                oPOA.DeactivationDate = DateTime.MinValue;


                            oPOA.HolderIndicator = int.Parse(Request.Form["lstHolderNo"].Split(delemiter)[i].ToString());
                            oPOA.POAID = int.Parse(Request.Form["txtPoaId"].Split(delemiter)[i].ToString());
                            oPOA.POAType = Request.Form["lstPoaType"].Split(delemiter)[i].ToString();
                            oPOA.Remarks = Request.Form["txtRemarks"].Split(delemiter)[i].ToString();
                            OSigAccount.POADetails.Add(oPOA);
                        }
                    }
                    foreach (POA oPOAEle in OSigAccount.POADetails)
                    {
                        System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                        System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();

                        System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();
                        string rowId = newRow.UniqueID;
                        newRow.ID = rowId;
                        System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();

                        /*bool SecHldrFlag=false;
						bool TrdHldrFlag=false;

						if(txtSecHolderName.Text.Trim() != "")
							SecHldrFlag=true;

						if(txtTrdHolderName.Text.Trim() != "")
							TrdHldrFlag=true;

						if(SecHldrFlag == true && TrdHldrFlag== true )
						{
							if(oPOAEle.HolderIndicator == 1)
								newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";	
							else if(oPOAEle.HolderIndicator == 2)
								newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";	
							else
								newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' >2nd Holder</option><option value='3' selected>3rd Holder</option></select>";	


						}
						else if(SecHldrFlag == true && TrdHldrFlag== false )
						{
							if(oPOAEle.HolderIndicator == 1)
								newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected >1st Holder</option><option value='2' >2nd Holder</option></select>";
							else
								newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option></select>";

						}
						else
						{*/
                        if (oPOAEle.HolderIndicator == 1)
                            newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' >--Select--</option><option value='1'>1st Holder</option></select>";

                        //}
                        newRow.Cells.Add(newCell0);

                        if (oPOAEle.POAType == "H")
                            newCell1.InnerHtml = "<select name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='H'  selected>Individual POA</option><option value='C' >Corporate POA</option></select>";
                        else if (oPOAEle.POAType == "C")
                            newCell1.InnerHtml = "<select name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='H'>Individual POA</option><option value='C' selected>Corporate POA</option></select>";
                        else
                            newCell1.InnerHtml = "<select name='lstPoaType' id='lstPoaType' > <option value='0' selected>--Select--</option><option value='H'>Individual POA</option><option value='C' >Corporate POA</option></select>";

                        newRow.Cells.Add(newCell1);

                        newCell2.InnerHtml = "<INPUT MaxLength='8' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText' id='txtPoaId" + sRefNo + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAEle.POAID + "'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick(" + sRefNo + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
                        newRow.Cells.Add(newCell2);

                        if (oPOAEle.CreationDate != DateTime.MinValue)
                            newCell3.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.CreationDate.ToString("dd/MM/yyyy") + "'>";
                        else
                            newCell3.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>";

                        newRow.Cells.Add(newCell3);

                        if (oPOAEle.DeactivationDate != DateTime.MinValue)
                            newCell4.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.DeactivationDate.ToString("dd/MM/yyyy") + "' >";
                        else
                            newCell4.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >";
                        newRow.Cells.Add(newCell4);

                        newCell5.InnerHtml = "<INPUT  MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtRemarks' name = 'txtRemarks' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value='" + oPOAEle.Remarks + "' >";
                        newRow.Cells.Add(newCell5);

                        newCell6.InnerHtml = "<INPUT class='inputButton' id='cmdRemovePOADetails' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemovePOADetails_onClick(" + rowId + ")' type='button' value='-' name='cmdRemovePOADetails'>";
                        newRow.Cells.Add(newCell6);

                        this.tblPOADetails.Rows.Add(newRow);

                    }
                }

                foreach (Signatory oSignatory in OSigAccount.Signatories)
                {
                    System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();
                    System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();

                    if (hdnDPMVersion.Value == "12.0")
                    {
                        newCell0.InnerHtml = "<INPUT MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' id='txtReference" + sSigRefNo + "'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + (oSignatory.SignatoryId != -1 ? oSignatory.SignatoryId.ToString() : "") + "' >";
                        newCell0.InnerHtml += "&nbsp; <INPUT class='inputButton' id='cmdSignatoryHelpList' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick(" + sSigRefNo + ")' type='button' value='S' name='cmdSignatoryHelpList'>";
                    }
                    else
                        newCell0.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference + "' >";
                    //newCell0.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ oSignatory.Reference +"' >";				
                    newRow.Cells.Add(newCell0);

                    newCell1.InnerHtml = "<INPUT MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryName' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.Name + "'>";
                    newRow.Cells.Add(newCell1);
                    string strIndicator = "";

                    switch (oSignatory.Indicator)
                    {
                        case 11:
                            strIndicator = "1st Holder Authorised signaroty";
                            break;
                        case 12:
                            strIndicator = "2nd  Holder Authorised signaroty ";
                            break;
                        case 13:
                            strIndicator = "3rd Holder Authorised signaroty";
                            break;
                    }
                    this.tblSignatories.Rows.Add(newRow);
                    string rowId = newRow.UniqueID;
                    newRow.ID = rowId;
                    newCell2.InnerHtml = "<INPUT class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '" + strIndicator + "'>"
                        + "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '" + oSignatory.Indicator + "' >";
                    newRow.Cells.Add(newCell2);
                    newCell4.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSigReference'  class='inputText'  name= 'txtSigReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference.Replace(",", ";") + "' >";
                    newRow.Cells.Add(newCell4);

                    newCell3.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick("
                        + rowId
                        + ")' type='button' value='-' name='cmdRemoveSignatory'>";
                    newRow.Cells.Add(newCell3);
                }

                string sScriptHtml = "";
                sScriptHtml = "<script> \n bServerError = true;\n alert('" + this.lblMsgForm.Text + "')</script>";
                this.RegisterClientScriptBlock("script", sScriptHtml);

                // send script variables for account type and subtype to browser
                int AcctType = -1;
                int AcctSubType = -1;
                if (!this.lstAccntType.Disabled)
                {
                    if (Request.Form["lstAccntType"] == null || Request.Form["lstAccntType"].Trim().Length == 0)
                        AcctType = -1;
                    else
                        AcctType = System.Int32.Parse(Request.Form["lstAccntType"].ToString());
                }
                else
                {
                    AcctType = Int32.Parse(hdnAcType.Value);
                }

                if (!this.lstAcctSubType.Disabled)
                {

                    if (Request.Form["lstAcctSubType"] == null || Request.Form["lstAcctSubType"].Trim().Length == 0)
                        AcctSubType = -1;
                    else
                        AcctSubType = System.Int32.Parse(Request.Form["lstAcctSubType"].ToString());
                }
                else
                {
                    AcctSubType = Int32.Parse(hdnAcSubType.Value);
                }

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Code For Maintaing Signatory Details Ends");

                string AccountType = "var accntSubType = " + AcctSubType;
                AccountType = "<script> accntType = "
                    + AcctType + ";" + "\n"
                    + " accntSubType = "
                    + AcctSubType + ";" + "\n"
                    + "</script>";
                this.RegisterClientScriptBlock("AccountType", AccountType);
            }
            #endregion
        }

        private void cmdUserAccount_Click(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;
            Server.Transfer("ClientAccounts.aspx", false);
        }

        #endregion
        #region Private Methods

        private void fillForm(string AccountId)
        {
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "In Fill Form");
            CMAccount oAcct = new CMAccount(AccountId);
            oAcct.DPMVersion = hdnDPMVersion.Value;
            oAcct.dataConnectionNSDL = this.oNSDLCon;
            oAcct.dataConnection = this.oSYSCon;

            int transactionStatus;

            if (Request.QueryString["CLIENT_MODE"] != null)
            {
                client_mode = Request.QueryString["CLIENT_MODE"];
                client_mode = client_mode.Substring(client_mode.LastIndexOf("_") + 1, ((client_mode.Length - 1) - client_mode.LastIndexOf("_")));

            }
            else
                client_mode = "NEW";

            client_mode = client_mode.Substring(client_mode.LastIndexOf("_") + 1, ((client_mode.Length - 1) - client_mode.LastIndexOf("_")));

            AccountManager acMngr = new AccountManager();
            acMngr.dataConnectionNSDL = this.oNSDLCon;

            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Client Mode : " + client_mode);
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "QryStringClientMode : " + QryStringClientMode);

            if (QryStringClientMode.ToUpper() == "VIEW_EXST")
            {
                client_mode = "EXST";
            }
            else
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "calling IsClientInTempTable ");

                if (acMngr.IsClientInTempTable(AccountId))
                    client_mode = "NEW";
                else
                    client_mode = "EXST";
            }

            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Client Mode : " + client_mode);
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "calling IsClientInTempTable End");

            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "calling GetTransactionStatus");

            if (client_mode == "EXST")
                transactionStatus = oAcct.GetTransactionStatus();
            else
                transactionStatus = oAcct.GetTransactionStatusNew();

            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "calling GetTransactionStatus Error : " + oAcct.GetLastError().Message);
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "calling GetTransactionStatus End");

            if (transactionStatus == AccountManager.STATE_REGISTERED_AT_BO)
            {
                this.chkRegisterOnly.Checked = true;
                this.chkRegisterOnly.Disabled = false;
            }
            else
            {
                this.chkRegisterOnly.Disabled = true;
                this.lblRegisterOnly.Visible = true;
            }

            bool Sucess = false;

            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "calling Initialise");
            if (client_mode == "EXST")
                Sucess = oAcct.Initialise();
            else
                Sucess = oAcct.InitialiseNew();

            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "calling Initialise Error : " + oAcct.GetLastError().Message);
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "calling Initialise End");


            if (!Sucess)
            {
                this.lblMsgForm.Text = "[Problem getting account details " + oAcct.GetLastError().Message + "]";
            }

            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "calling Load Details");
            /*if(client_mode=="NEW")
				Sucess = oAcct.LoadDetailsNew();
			
			if(client_mode=="EXST")
				Sucess = oAcct.LoadDetails();*/
            Sucess = oAcct.LoadDetailsSP(client_mode);

            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "calling Load Details Error : " + oAcct.GetLastError().Message);
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "calling Load Details End");

            if (!Sucess)
            {
                this.lblMsgForm.Text = oAcct.GetLastError().Message;
                this.lblMsgForm.ToolTip = oAcct.GetLastError().Details.Message;
            }


            // group 
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            oBOmaster.dataConnection = this.oNSDLCon;
            if (oAcct.AccountGroup == -1)
            {
                this.txtGroup.Text = "";
                this.hdnGroupId.Value = "";
            }
            else
            {
                this.txtGroup.Text = oBOmaster.GetGroup(oAcct.AccountGroup); ;
                this.hdnGroupId.Value = oAcct.AccountGroup.ToString();
                this.txtGroup.Enabled = !oAcct.IsGroupHead;
                this.hdnGroupId.Disabled = oAcct.IsGroupHead;
                this.txtGroup.Enabled = !oAcct.IsGroupHead;
                this.cmdGroupSearch.Disabled = oAcct.IsGroupHead;

            }

            hdnBenfStatusCode.Value = oAcct.BeneficiaryStatusCode.ToString().Trim();
            // BeneficiaryStatus
            if (this.hdnCommand.Value == "MODIFY" || this.hdnCommand.Value == "VIEW")
            {
                this.txtBeneficiaryStatus.Text = oBOmaster.GetBeneficiaryStatusDescription(oAcct.BeneficiaryStatusCode);
            }

            // time stamp 
            DateTime oTimeStamp = new DateTime();
            oTimeStamp = oAcct.GetLastModTimeStamp();
            this.hdnPreviousTimeStamp.Value = oTimeStamp.ToString();


            //	RelId	
            if (oAcct.RelIdLocked)
            {
                this.txtRelId.Enabled = false;
                this.cmdCRNSearch.Disabled = true;
            }
            this.txtRelId.Text = oAcct.RelId;
            //ARN
            /*if ( oAcct.ARNLocked  )
			{
				this.txtARN.Enabled = false ;  	
			}*/
            this.txtARN.Text = oAcct.ARN;
            //client id 
            if (oAcct.ClientId.Trim() != "")
                this.lblClient.Text = "Client [" + oAcct.ClientId + "]";
            else
                this.lblClient.Text = "";

            // status code
            int status_code = -1;

            status_code = System.Int32.Parse(oAcct.StatusCode.ToString());
            this.lblStatus.Text = AccountManager.getAcctStatusDescription(status_code);
            this.hdnStatusCode.Value = status_code.ToString();

            // cmbpID
            if (oAcct.CMBPIdLocked)
            {
                this.txtCMBPID.Enabled = false;
                this.cmdCMSearch.Disabled = true;
                this.txtCCCMID.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtCMBPID.Enabled = false;
                    this.cmdCMSearch.Disabled = true;
                    this.txtCCCMID.Enabled = false;
                }
            }
            this.txtCMBPID.Text = oAcct.CMBPId.Trim();
            eDPBOS.NSDL.BusinessPartner oBP = oBOmaster.GetBPDetails(oAcct.CMBPId, eDPBOS.NSDL.NSDLBOMaster.BP_ROLE_CM);
            this.txtCCCMID.Text = oBP.CC_CM_ID;
            this.txtName.Text = oBP.BP_NAME;
            this.txtCCID.Text = oBP.CC_ID;

            if (cmdRelase.Visible == true)
            {
                if (status_code == 1008 || status_code == 1001 || status_code == 1011)
                {
                    if (oAcct.EntryBy.ToUpper() != oUserSession.UserId.ToUpper())
                        cmdRelase.Enabled = true;
                    else
                        cmdRelase.Enabled = false;

                }
                else
                    cmdRelase.Enabled = false;

                if (status_code == 1011)
                {
                    if ((oAcct.AUTHORISED_BY.ToUpper() != oUserSession.UserId.ToUpper()) && (oAcct.EntryBy.ToUpper() != oUserSession.UserId.ToUpper()))
                        cmdRelase.Enabled = true;
                    else
                        cmdRelase.Enabled = false;
                }
            }
            //ShortName
            if (oAcct.ShortNameLocked)
            {
                this.txtShortName.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtShortName.Enabled = true;
                }
            }
            this.txtShortName.Text = oAcct.ShortName.Trim();


            //AcctOpeningDate
            if (oAcct.AcctOpeningDateLocked)
            {
                this.txtAcctOpeningDate.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtAcctOpeningDate.Enabled = false;
                }
            }
            if (oAcct.AcctOpeningDate != DateTime.MinValue)
                this.txtAcctOpeningDate.Text = oAcct.AcctOpeningDate.ToString("dd/MM/yyyy");
            else this.txtAcctOpeningDate.Text = "";

            if (oAcct.AcctCloseDate != DateTime.MinValue)
                this.txtAcctClosureDate.Text = oAcct.AcctCloseDate.ToString("dd/MM/yyyy");
            else
                this.txtAcctClosureDate.Text = "";



            //Branch 
            if (oAcct.BranchLocked)
            {
                this.txtBranch.Enabled = false;
                this.txtBranchCode.Enabled = false;
                this.cmdBranchSearch.Disabled = true;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtBranch.Enabled = true;
                    this.txtBranchCode.Enabled = true;
                    this.cmdBranchSearch.Disabled = false;
                }
            }
            eDPBOS.NSDL.NSDLBOMaster oBOMaster = new eDPBOS.NSDL.NSDLBOMaster();
            oBOMaster.DataConnection = this.oNSDLCon;
            this.txtBranch.Text = oBOMaster.getBranchName(oAcct.Branch);
            this.txtBranch.Attributes.Add("title", this.txtBranch.Text);
            this.txtBranchCode.Text = oAcct.Branch;



            // Sebi registration date 
            if (oAcct.SebiRegNumberLocked)
            {
                this.txtSebiRegNo.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtSebiRegNo.Enabled = true;
                }
            }
            if (oAcct.SebiRegNumber != null)
            {
                this.txtSebiRegNo.Text = oAcct.SebiRegNumber.Trim();
            }

            //AccntType & sub type 			

            // send script variables for account type and subtype to browser
            string AccountType = "var accntSubType = " + oAcct.AcctSubType;
            AccountType = "<script> accntType = "
                + oAcct.AccntType + ";" + "\n"
                + " accntSubType = "
                + oAcct.AcctSubType + ";" + "\n"
                + "</script>";
            this.RegisterClientScriptBlock("AccountType", AccountType);
            if (oAcct.AccntTypeLocked)
            {
                this.lstAccntType.Disabled = true;
                this.EnableViewState = true;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.lstAccntType.Disabled = true;
                    //this.EnableViewState = true ;
                }
            }

            if (oAcct.AcctSubTypeLocked)
            {
                this.lstAcctSubType.Disabled = true;
                this.EnableViewState = true;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.lstAcctSubType.Disabled = true;
                    //this.EnableViewState = true ;
                }
            }
            ///account type and subtype finished
            ///
            hdnAcType.Value = oAcct.AccntType.ToString();
            hdnAcSubType.Value = oAcct.AcctSubType.ToString();

            //StandingInstructionIndicator
            if (oAcct.StandingInstructionIndicatorLocked)
            {
                this.ChkSI.Enabled = false;
                this.txtSIExecDate.Disabled = true;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.ChkSI.Enabled = true;
                    this.txtSIExecDate.Disabled = false;
                }
            }
            this.ChkSI.Checked = oAcct.StandingInstructionIndicator;

            if (oAcct.StandingInstructionExecDate != DateTime.MinValue)
                this.txtSIExecDate.Value = oAcct.StandingInstructionExecDate.ToString("dd/MM/yyyy");    //oAcct.DOB.Day +"/"+ oAcct.DOB.Month +"/"+ oAcct.DOB.Year ; 
            else
                this.txtSIExecDate.Value = "dd/mm/yyyy";

            //Name
            if (oAcct.NameLocked)
            {
                this.txtName.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtName.Enabled = true;
                }
            }
            this.txtName.Text = oAcct.Name;


            //ContactPerson
            if (oAcct.ContactPersonLocked)
            {
                this.txtContactPerson.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtContactPerson.Enabled = true;
                }
            }

            this.txtContactPerson.Text = oAcct.ContactPerson.Trim();

            //IntroducerRefID 
            if (oAcct.IntroducerRefIDLocked)
            {
                this.txtIntroducerRefID.Enabled = false;
                this.cmdClientSearch.Disabled = true;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtIntroducerRefID.Enabled = false;
                    this.cmdClientSearch.Disabled = true;
                }
            }

            if (oAcct.IntroducerRefID == -1)
                this.txtIntroducerRefID.Text = "";
            else
                this.txtIntroducerRefID.Text = oAcct.IntroducerRefID.ToString();

            //BillScheme 
            if (oAcct.BillSchemeLocked)
            {
                this.txtBillScheme.Enabled = false;
                this.cmdBillScheme.Disabled = true;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1009")
                {
                    this.txtBillScheme.Enabled = false;
                    this.cmdBillScheme.Disabled = true;
                }
            }
            this.txtBillScheme.Text = oAcct.BillScheme;
            eDPBOS.NSDL.cBillScheme oBill = new eDPBOS.NSDL.cBillScheme(oAcct.BillScheme);
            oBill.DataConnection = this.oNSDLCon;
            if (oBill.Initilize())
            {
                this.txtBillSchemeDesc.Value = oBill.SchemeDescription;
            }
            else
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), oBill.LastError.Message);
            }
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), oBill.SchemeDescription);

            //FaxIndemnity 
            if (oAcct.FaxIndemnityLocked)
            {
                this.chkFaxIndemnity.Disabled = true;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.chkFaxIndemnity.Disabled = true;
                }
            }
            this.chkFaxIndemnity.Checked = oAcct.FaxIndemnity;
            // IPV Details
            if (oAcct.IPVPerformed == "Y")
            {
                chkIPVPerformed.Checked = true;
                if (oAcct.IPVType == "A")
                    optActualIPV.Checked = true;
                else if (oAcct.IPVType == "W")
                    optWebCamIPV.Checked = true;
            }
            else
            {
                chkIPVPerformed.Checked = false;
            }
            //Risk Category
            if (oAcct.RiskCategory == "H")
                this.optHighRisk.Checked = true;
            else if (oAcct.RiskCategory == "L")
                this.optLowRisk.Checked = true;
            else if (oAcct.RiskCategory == "M")
                this.optMediumRisk.Checked = true;

            // PMLA Details
            if (oAcct.PMLAStaffAccount == "Y")
                chkStaffAcct.Checked = true;
            else
                chkStaffAcct.Checked = false;

            if (oAcct.PMLAHouseAccount == "Y")
                chkHouseAcct.Checked = true;
            else
                chkHouseAcct.Checked = false;

            if (oAcct.PMLAAcctWithSuspBackground == "Y")
                chkSuspBackground.Checked = true;
            else
                chkSuspBackground.Checked = false;

            if (oAcct.PMLACircularTradingAccts == "Y")
                chkCircTrading.Checked = true;
            else
                chkCircTrading.Checked = false;

            if (oAcct.PMLAEstabishedBussEntitiesAccts == "Y")
                chkAcctClosetoEstablishEntities.Checked = true;
            else
                chkAcctClosetoEstablishEntities.Checked = false;

            chkCSC.Checked = oAcct.PMLAClientWithSpecialCategory == "Y" ? true : false;

            if (oAcct.PMLAOtherAccts == "Y")
                chkOthers.Checked = true;
            else
                chkOthers.Checked = false;

            this.txtPMLARemarks.Value = oAcct.PMLARemarks;

            if (oAcct.GroupName != null)
                this.lstGroup.Value = oAcct.GroupName.Trim();
            else
                this.lstGroup.Value = "---Select Group---";
            if (oAcct.CompressedMail == "Y")
                lstCompression.Value = "Y";
            else
                lstCompression.Value = "N";
            if (oAcct.ReportFormat == "P")
                lstReportFormat.Value = "P";
            else if (oAcct.ReportFormat == "H")
                lstReportFormat.Value = "H";
            else if (oAcct.ReportFormat == "T")
                lstReportFormat.Value = "T";
            else
                lstReportFormat.Value = "0";

            if (oAcct.SignedPDF == "Y")
                chkSignPDFDigitally.Checked = true;
            else
                chkSignPDFDigitally.Checked = false;

            if (oAcct.EncryptedPDF == "Y")
                chkEncPDFWithPWD.Checked = true;
            else
                chkEncPDFWithPWD.Checked = false;

            chkBSDA.Checked = (oAcct.BSDA == "Y");
            chkRGESS.Checked = (oAcct.RGESS == "Y");
            //17-10-16
            chkCCF.Checked = (oAcct.CCF == "Y");
            chkFirstEmailRTA.Checked = (oAcct.FirstEmailRTA == "Y");
            txtAadharIdFirstHolder.Value = oAcct.AadharIdFirstHolder;
            txtCustIdFirstHolder.Value = oAcct.CustIdFirstHolder;
            txtKYCRefNo1.Value = oAcct.KYCRefNo;
            if (hdnDPMVersion.Value == "12.0")
            {
                if (oAcct.FirstHolderAuthFlag == "Y")
                    chkFirstHolderAuthFlag.Checked = true;
                else
                    chkFirstHolderAuthFlag.Checked = false;

                if (oAcct.SecondHolderAuthFlag == "Y")
                    chkSecondHolderAuthFlag.Checked = true;
                else
                    chkSecondHolderAuthFlag.Checked = false;

                if (oAcct.ThirdHolderAuthFlag == "Y")
                    chkThirdHolderAuthFlag.Checked = true;
                else
                    chkThirdHolderAuthFlag.Checked = false;

                if (oAcct.CommodityFlag == "Y")
                    chkCommodityFlag.Checked = true;
                else
                    chkCommodityFlag.Checked = false;

                txtIFSC.Text = oAcct.IFSC.Trim();
                this.txtFranchiseCode.Value = oAcct.FranchiseCode.Trim();

            }

            //StatementFrequiency 
            if (oAcct.StatementFrequiencyLocked)
            {
                this.lstStatementFrequency.Disabled = true;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.lstStatementFrequency.Disabled = true;
                }
            }
            this.lstStatementFrequency.SelectedIndex =
                this.lstStatementFrequency.Items.IndexOf
                (lstStatementFrequency.Items.FindByValue(oAcct.StatementFrequiency));

            //ITPANumber 
            if (oAcct.ITPANumberLocked)
            {
                this.txtITPANo.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtITPANo.Enabled = true;
                }
            }
            if (oAcct.ITPANumber != null)
                this.txtITPANo.Text = oAcct.ITPANumber.Trim(); ;

            this.txtFstMapinId.Text = oAcct.MAPINId.Trim();
            this.txtFstMobileNo.Text = oAcct.MobileNo.Trim();
            this.chkFstSMSFlag.Checked = oAcct.SMSFlag == "Y" ? true : false;

            // Tax deduct status
            if (oAcct.TaxDeductStatusLocked)
            {
                this.txtDeductStatus.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtDeductStatus.Enabled = true;
                }
            }
            this.txtDeductStatus.Text = oAcct.TaxDeductStatus;


            //RBIReferenceNumber
            if (oAcct.RBIReferenceNumberLocked)
            {
                this.txtRBIRefNo.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtRBIRefNo.Enabled = true;
                }
            }
            this.txtRBIRefNo.Text = oAcct.RBIReferenceNumber.Trim();
            //RBIApprovalDate
            if (oAcct.RBIApprovalDateLocked)
            {
                this.txtRBIApprovalDate.Disabled = true;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtRBIApprovalDate.Disabled = false;
                }
            }
            if (oAcct.RBIApprovalDate != DateTime.MinValue)
                this.txtRBIApprovalDate.Value = oAcct.RBIApprovalDate.ToString("dd/MM/yyyy");
            else this.txtRBIApprovalDate.Value = "dd/mm/yyyy";
            //Address LocalAddress ; 
            if (oAcct.LocalAddressLocked)
            {
                this.txtLAddress1.Enabled = false;
                this.txtLAddress2.Enabled = false;
                this.txtLAddress3.Enabled = false;
                this.txtLAddress4.Enabled = false;
                this.ddlLCountry.Enabled = false;
                this.txtLFax.Enabled = false;
                this.txtLPhone.Enabled = false;
                this.txtLPIN.Enabled = false;
                this.ddlDState.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtLAddress1.Enabled = true;
                    this.txtLAddress2.Enabled = true;
                    this.txtLAddress3.Enabled = true;
                    this.txtLAddress4.Enabled = true;
                    this.ddlLCountry.Enabled = true;
                    this.txtLFax.Enabled = true;
                    this.txtLPhone.Enabled = true;
                    this.txtLPIN.Enabled = true;
                    this.ddlDState.Enabled = true;
                }
            }
            if ((this.ddlDState.Items.FindByValue(oAcct.LocalAddress.LState.ToString())) != null)
            {
                if (oAcct.LocalAddress.LState != null && oAcct.LocalAddress.Country == "356" && oAcct.LocalAddress.LState != "")
                    this.ddlDState.SelectedValue = Convert.ToString(oAcct.LocalAddress.LState);
            }
            else
            {
                ListItem li = new ListItem(oAcct.LocalAddress.LState, oAcct.LocalAddress.LState);
                this.ddlDState.Items.Add(li);
                this.ddlDState.SelectedValue = li.Value;
            }

            if (oAcct.LocalAddress.Address1 != null)
                this.txtLAddress1.Text = oAcct.LocalAddress.Address1.Trim();

            if (oAcct.LocalAddress.Address2 != null)
                this.txtLAddress2.Text = oAcct.LocalAddress.Address2.Trim();

            if (oAcct.LocalAddress.Address3 != null)
                this.txtLAddress3.Text = oAcct.LocalAddress.Address3.Trim();

            if (oAcct.LocalAddress.Address4 != null)
                this.txtLAddress4.Text = oAcct.LocalAddress.Address4.Trim();

            if ((this.ddlLCountry.Items.FindByValue(oAcct.LocalAddress.Country.ToString())) != null)
            {
                if (oAcct.LocalAddress.Country != null && oAcct.LocalAddress.Country != "")
                    this.ddlLCountry.SelectedValue = Convert.ToString(oAcct.LocalAddress.Country.Trim());
            }
            else
            {
                ListItem li = new ListItem(oAcct.LocalAddress.Country, oAcct.LocalAddress.Country);
                this.ddlLCountry.Items.Add(li);
                this.ddlLCountry.SelectedValue = li.Value;
            }


            if (oAcct.LocalAddress.FAX != null)
                this.txtLFax.Text = oAcct.LocalAddress.FAX.Trim();

            if (oAcct.LocalAddress.Phone != null)
                this.txtLPhone.Text = oAcct.LocalAddress.Phone.Trim();

            if (oAcct.LocalAddress.ZIP != null)
                this.txtLPIN.Text = oAcct.LocalAddress.ZIP.Trim();
            //Address ForeignAddress
            if (oAcct.ForeignAddressLocked)
            {

            }

            //Address CorrespondanceAddress 
            if (oAcct.CorrespondanceAddressLocked)
            {
                this.txtCAddress1.Enabled = false;
                this.txtCAddress2.Enabled = false;
                this.txtCAddress3.Enabled = false;
                this.txtCAddress3.Enabled = false;
                this.txtCAddress4.Enabled = false;
                this.ddlCState.Enabled = false;
                this.ddlCCountry.Enabled = false;
                this.txtCPhone.Enabled = false;
                this.txtCPIN.Enabled = false;
                this.txtEmail.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtCAddress1.Enabled = true;
                    this.txtCAddress2.Enabled = true;
                    this.txtCAddress3.Enabled = true;
                    this.txtCAddress4.Enabled = true;
                    this.ddlCState.Enabled = true;
                    this.ddlCCountry.Enabled = true;
                    this.txtCPhone.Enabled = true;
                    this.txtCPIN.Enabled = true;
                    this.txtEmail.Enabled = true;
                }
            }
            /*	this.txtCAddress1.Text   =    oAcct.CorrespondanceAddress.Address1.Trim() ; 
				this.txtCAddress2.Text  =  oAcct.CorrespondanceAddress.Address2.Trim()   ;
				this.txtCAddress3.Text   = oAcct.CorrespondanceAddress.Address3.Trim() ;
				this.ddlCState.Text   =oAcct.CorrespondanceAddress.Address4.Trim() ;			
				this.txtCPhone.Text   	= oAcct.CorrespondanceAddress.Phone.Trim() ;
				this.txtCPIN.Text  	   = oAcct.CorrespondanceAddress.ZIP.Trim() ;			
				this.txtEmail.Text  = oAcct.CorrespondanceAddress.Email.Trim() ; 
			*/
            if (oAcct.ForeignAddress.Address1 != null)
                this.txtCAddress1.Text = oAcct.ForeignAddress.Address1.Trim();

            if (oAcct.ForeignAddress.Address2 != null)
                this.txtCAddress2.Text = oAcct.ForeignAddress.Address2.Trim();

            if (oAcct.ForeignAddress.Address3 != null)
                this.txtCAddress3.Text = oAcct.ForeignAddress.Address3.Trim();

            if (oAcct.ForeignAddress.Address4 != null)
                this.txtCAddress4.Text = oAcct.ForeignAddress.Address4.Trim();


            if ((this.ddlCState.Items.FindByValue(oAcct.ForeignAddress.State.ToString())) != null)
            {
                if (oAcct.ForeignAddress.State != null && oAcct.ForeignAddress.State != "")
                    this.ddlCState.SelectedValue = oAcct.ForeignAddress.State.Trim();
            }
            else
            {
                ListItem li = new ListItem(oAcct.ForeignAddress.State, oAcct.ForeignAddress.State);
                this.ddlCState.Items.Add(li);
                this.ddlCState.SelectedValue = li.Value;
            }

            if ((this.ddlCCountry.Items.FindByValue(oAcct.ForeignAddress.Country.ToString())) != null)
            {
                if (oAcct.ForeignAddress.Country != null && oAcct.ForeignAddress.Country != "")
                    this.ddlCCountry.SelectedValue = oAcct.ForeignAddress.Country.Trim();
            }
            else
            {
                ListItem li = new ListItem(oAcct.ForeignAddress.Country, oAcct.ForeignAddress.Country);
                this.ddlCCountry.Items.Add(li);
                this.ddlCCountry.SelectedValue = li.Value;
            }

            if (oAcct.ForeignAddress.Phone != null)
                this.txtCPhone.Text = oAcct.ForeignAddress.Phone.Trim();

            if (oAcct.ForeignAddress.ZIP != null)
                this.txtCPIN.Text = oAcct.ForeignAddress.ZIP.Trim();

            if (oAcct.CorrespondanceAddress.ZIP != null)
                this.txtCPIN.Text = oAcct.CorrespondanceAddress.ZIP.Trim();

            if (oAcct.CorrespondanceAddress.Email != null)
                this.txtEmail.Text = oAcct.CorrespondanceAddress.Email.Trim();


            // short name	
            this.txtShortName.Text = oAcct.ShortName.Trim();


            //Bank DividentBank
            if (oAcct.DividentBankLocked)
            {
                this.txtBnkAccntNo.Enabled = false;
                this.txtBnkAddress.Enabled = false;
                this.txtBnkAddress2.Enabled = false;
                this.txtBnkAddress3.Enabled = false;
                this.txtBnkAddress4.Enabled = false;

                this.txtBnkMICR.Enabled = false;
                this.txtBnkName.Enabled = false;
                this.txtBnkPIN.Enabled = false;
                this.txtGSTIN.Disabled = true;
                this.cmdDivBankSearch.Disabled = true;
                int statusCode = System.Int32.Parse(this.hdnStatusCode.Value);
                this.lstBnkAccntType.Disabled = true;

            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtBnkAccntNo.Enabled = true;
                    this.txtBnkAddress.Enabled = true;
                    this.txtBnkAddress2.Enabled = true;
                    this.txtBnkAddress3.Enabled = true;
                    this.txtBnkAddress4.Enabled = true;

                    this.txtBnkMICR.Enabled = true;
                    this.txtBnkName.Enabled = true;
                    this.txtBnkPIN.Enabled = true;
                    this.txtGSTIN.Disabled = false;
                    this.cmdDivBankSearch.Disabled = false;
                    int statusCode = System.Int32.Parse(this.hdnStatusCode.Value);
                    this.lstBnkAccntType.Disabled = false;

                }
            }
            //if (this.hdnStatusCode.Value == AccountManager.CAPTURED_AT_DPM.ToString() )
            //	this.lstBnkAccntType.Disabled = true ; 

            if (oAcct.DividentBank.AccountNumber != null)
                this.txtBnkAccntNo.Text = oAcct.DividentBank.AccountNumber.Trim();

            if (oAcct.DividentBank.Address1 != null)
                this.txtBnkAddress.Text = oAcct.DividentBank.Address1.Trim();

            if (oAcct.DividentBank.Address2 != null)
                this.txtBnkAddress2.Text = oAcct.DividentBank.Address2.Trim();

            if (oAcct.DividentBank.Address3 != null)
                this.txtBnkAddress3.Text = oAcct.DividentBank.Address3.Trim();

            if (oAcct.DividentBank.Address4 != null)
                this.txtBnkAddress4.Text = oAcct.DividentBank.Address4.Trim();

            this.hdnBnkBranchCode.Value = oAcct.ChargesBank.BankCode;
            if (oAcct.DividentBank.MICR != null)
                this.txtBnkMICR.Text = oAcct.DividentBank.MICR.Trim();

            if (oAcct.DividentBank.Name != null)
                this.txtBnkName.Text = oAcct.DividentBank.Name.Trim();

            if (oAcct.DividentBank.PIN != null)
                this.txtBnkPIN.Text = oAcct.DividentBank.PIN.Trim();

            if (oAcct.DividentBank.GSTIN != null)
                this.txtGSTIN.Value = oAcct.DividentBank.GSTIN.Trim();

            if (oAcct.DividentBank.AccountType != null)
            {
                this.lstBnkAccntType.SelectedIndex =
                    this.lstBnkAccntType.Items.IndexOf(this.lstBnkAccntType.Items.FindByValue(oAcct.DividentBank.AccountType));
            }
            //Bank ChargesBank 
            if (oAcct.ChargesBankLocked)
            {
                this.chkCopyDivBank.Disabled = true;
                this.txtCBankAcctNumber.Enabled = false;
                this.txtCBankName.Enabled = false;
                this.txtCMICR.Enabled = false;
                this.txtCBankCode.Enabled = false;
                this.lstCBankAccntType.Disabled = true;
                this.cmdPaymentBankBtn.Disabled = true;


            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.chkCopyDivBank.Disabled = false;
                    this.txtCBankAcctNumber.Enabled = true;
                    this.txtCBankName.Enabled = true;
                    this.txtCMICR.Enabled = true;
                    this.txtCBankCode.Enabled = true;
                    this.lstCBankAccntType.Disabled = false;
                    this.cmdPaymentBankBtn.Disabled = false;

                }
            }

            this.txtCBankAcctNumber.Text = oAcct.ChargesBank.AccountNumber;
            this.txtCBankName.Text = oAcct.ChargesBank.Name;
            this.txtCBankName.Attributes["TITLE"] = oAcct.ChargesBank.Name
                + "(" + oAcct.ChargesBank.Branch + ")";
            this.txtCMICR.Text = oAcct.ChargesBank.MICR;
            this.txtCBankCode.Text = oAcct.ChargesBank.BankCode;
            /// check is database returns null 
            /// value for charges bank type 
            if (oAcct.ChargesBank.AccountType != null)
            {
                this.lstCBankAccntType.SelectedIndex =
                    this.lstCBankAccntType.Items.IndexOf(this.lstCBankAccntType.Items.FindByValue(oAcct.ChargesBank.AccountType.ToString()));
            }

            //PaymentDetails PaymentDetails 
            if (oAcct.PaymentDetailsLocked)
            {
                this.txtPDBankName.Enabled = false;
                this.txtPDCash.Enabled = false;
                this.txtPDChequeAmount.Enabled = false;
                this.txtPDChequeNumber.Enabled = false;
                this.txtPDDepoRecNo.Enabled = false;
                this.txtPDFees.Enabled = false;
                this.txtPDRecepient.Enabled = false;
                this.txtPDDepositAmt.Enabled = false;
                this.lstPDPM.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.txtPDBankName.Enabled = true;
                    this.txtPDCash.Enabled = true;
                    this.txtPDChequeAmount.Enabled = true;
                    this.txtPDChequeNumber.Enabled = true;
                    this.txtPDDepoRecNo.Enabled = true;
                    this.txtPDFees.Enabled = true;
                    this.txtPDRecepient.Enabled = true;
                    this.txtPDDepositAmt.Enabled = true;
                    this.lstPDPM.Enabled = true;

                }
            }
            this.txtPDBankName.Text = oAcct.oPaymentDetails.BankName;

            this.txtPDCash.Text = oAcct.oPaymentDetails.CashAmount.ToString() == "-1" ? "" : oAcct.oPaymentDetails.CashAmount.ToString();
            this.txtPDChequeAmount.Text = oAcct.oPaymentDetails.ChequeAmount.ToString() == "-1" ? "" : oAcct.oPaymentDetails.ChequeAmount.ToString();
            this.txtPDChequeNumber.Text = oAcct.oPaymentDetails.ChequeNumber;
            this.txtPDDepositAmt.Text = oAcct.oPaymentDetails.DepositAmount.ToString() == "-1" ? "" : oAcct.oPaymentDetails.DepositAmount.ToString();
            this.txtPDDepoRecNo.Text = oAcct.oPaymentDetails.DepositReceiptNumber;
            if (oAcct.oPaymentDetails.MembershipFees.ToString() == "-1" || oAcct.oPaymentDetails.MembershipFees.ToString() == "0")
                this.txtPDFees.Text = "";
            else
                this.txtPDFees.Text = oAcct.oPaymentDetails.MembershipFees.ToString();
            this.txtPDRecepient.Text = oAcct.oPaymentDetails.ReceiptNumber;
            this.lstPDPM.SelectedIndex =
                this.lstPDPM.Items.IndexOf(lstPDPM.Items.FindByValue(oAcct.oPaymentDetails.PaymentMode.ToString()));
            switch (lstPDPM.SelectedItem.Value.ToUpper().Trim())
            {
                case "C":
                    txtPDCash.Enabled = true;
                    txtPDChequeAmount.Enabled = false;
                    txtPDChequeNumber.Enabled = false;
                    txtPDBankName.Enabled = false;
                    break;
                case "Q":
                    txtPDCash.Enabled = false;
                    txtPDChequeAmount.Enabled = true;
                    txtPDChequeNumber.Enabled = true;
                    txtPDBankName.Enabled = true;
                    break;
            }
            //client id 
            if (oAcct.ClientId.Trim() != "")
            {
                this.lblClient.Text = "Client [" + oAcct.ClientId + "]";
                this.hdnClientId.Value = oAcct.ClientId.ToString().Trim();
            }
            else
                this.lblClient.Text = "";

            //ArrayList DocumentRecieved    
            if (oAcct.DocumentRecievedLocked)
            {
                this.ChklstDocumentRecieved.Enabled = false;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1009")
                {
                    this.ChklstDocumentRecieved.Enabled = false;
                }
            }
            foreach (ListItem document in ChklstDocumentRecieved.Items)
            {
                foreach (string DocumentCode in oAcct.oDocumentRecieved)
                {
                    if (document.Value.ToString().CompareTo(DocumentCode) == 0)
                    {
                        document.Selected = true;
                    }
                }
            }
            //ArrayList Signatories 			
            if (oAcct.SignatoriesLocked)
            {
                this.cmdAddSignatory.Disabled = true;
            }
            else
            {
                if (this.hdnBoStatus.Value == "1007" || this.hdnBoStatus.Value == "1008" || this.hdnBoStatus.Value == "1009")
                {
                    this.cmdAddSignatory.Disabled = false;
                }
            }

            //ArrayList POA details 
            if (hdnDPMVersion.Value == "12.0")
            {
                if (Request.Form["lstHolderNo"] != null)
                {
                    if (oAcct.POADetails.Count == 0)
                    {
                        oAcct.POADetails = ((ArrayList)Session["POADetails"]);
                    }
                }
            }

            //Added on 19-08
            if (System.Int32.Parse(this.hdnBoStatus.Value.Trim()) >= 1004 && System.Int32.Parse(this.hdnBoStatus.Value.Trim()) != 1011)
            {
                //txtShortName.Enabled= false;
                //txtARN.Enabled= false;
                //txtShortName.Enabled = false;
                txtCMBPID.Enabled = false;
                cmdCMSearch.Disabled = true;
                txtName.Enabled = false;
                txtCCCMID.Enabled = false;
                txtCCID.Enabled = false;
                txtBeneficiaryStatus.Enabled = false;

                txtAcctOpeningDate.Enabled = false;
                txtAcctClosureDate.Enabled = false;
                lstAccntType.Disabled = true;
                lstAcctSubType.Disabled = true;
                txtIntroducerRefID.Enabled = false;
                hdnGroupId.Disabled = true;
                txtGroup.Enabled = false;
                txtFstMapinId.Enabled = false;
                cmdClientSearch.Disabled = false;
                cmdGroupSearch.Disabled = false;
            }
            ///////////////////////////////////////////
            if (hdnDPMVersion.Value == "12.0")
            {
                foreach (POA oPOAEle in oAcct.POADetails)
                {
                    if (this.hdnRefNoPOA.Value != "")
                    {
                        sRefNo = int.Parse(this.hdnRefNoPOA.Value);
                    }
                    sRefNo = (sRefNo * 1) + 1;
                    this.hdnRefNoPOA.Value = sRefNo.ToString();

                    System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();

                    System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();

                    System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();

                    if (oAcct.SignatoriesLocked)
                    {
                        /*bool SecHldrFlag=false;
						bool TrdHldrFlag=false;

						if(txtSecHolderName.Text.Trim() != "")
							SecHldrFlag=true;

						if(txtTrdHolderName.Text.Trim() != "")
							TrdHldrFlag=true;

						if(SecHldrFlag == true && TrdHldrFlag== true )
						{
							if(oPOAEle.HolderIndicator == 1)
								newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";	
							else if(oPOAEle.HolderIndicator == 2)
								newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";	
							else
								newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' >2nd Holder</option><option value='3' selected>3rd Holder</option></select>";	


						}
						else if(SecHldrFlag == true && TrdHldrFlag== false )
						{
							if(oPOAEle.HolderIndicator == 1)
								newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected >1st Holder</option><option value='2' >2nd Holder</option></select>";
							else
								newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option></select>";

						}
						else
						{*/
                        //if(oPOAEle.HolderIndicator == 1)
                        newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected>1st Holder</option></select>";

                        //}
                        newRow.Cells.Add(newCell0);

                        if (oPOAEle.POAType == "H")
                            newCell1.InnerHtml = "<select name='lstPoaType' disabled='true' id='lstPoaType' > <option value='0' >--Select--</option><option value='H'  selected>Individual POA</option><option value='C' >Corporate POA</option></select>";
                        else if (oPOAEle.POAType == "C")
                            newCell1.InnerHtml = "<select name='lstPoaType' disabled='true' id='lstPoaType' > <option value='0' >--Select--</option><option value='H'>Individual POA</option><option value='C' selected>Corporate POA</option></select>";
                        else
                            newCell1.InnerHtml = "<select name='lstPoaType' disabled='true' id='lstPoaType' > <option value='0' selected>--Select--</option><option value='H'>Individual POA</option><option value='C' >Corporate POA</option></select>";

                        newRow.Cells.Add(newCell1);

                        newCell2.InnerHtml = "<INPUT MaxLength='8' readOnly onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText' id='txtPoaId" + sRefNo + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAEle.POAID + "'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick(" + sRefNo + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
                        newRow.Cells.Add(newCell2);

                        if (oPOAEle.CreationDate != DateTime.MinValue)
                            newCell3.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.CreationDate.ToString("dd/MM/yyyy") + "'>";
                        else
                            newCell3.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>";

                        newRow.Cells.Add(newCell3);

                        if (oPOAEle.DeactivationDate != DateTime.MinValue)
                            newCell4.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.DeactivationDate.ToString("dd/MM/yyyy") + "' >";
                        else
                            newCell4.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >";
                        newRow.Cells.Add(newCell4);

                        newCell5.InnerHtml = "<INPUT  MaxLength='255' readOnly onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtRemarks' name = 'txtRemarks' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value='" + oPOAEle.Remarks + "' >";
                        newRow.Cells.Add(newCell5);



                        this.tblPOADetails.Rows.Add(newRow);
                        string rowId = newRow.UniqueID;
                        newRow.ID = rowId;
                        newCell6.InnerHtml = "<INPUT class='inputButton' disabled='true' id='cmdRemovePOADetails' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemovePOADetails_onClick(" + rowId + ")' type='button' value='-' name='cmdRemovePOADetails'>";
                        newRow.Cells.Add(newCell6);
                    }
                    else
                    {
                        /*bool SecHldrFlag=false;
						bool TrdHldrFlag=false;

						if(txtSecHolderName.Text.Trim() != "")
							SecHldrFlag=true;

						if(txtTrdHolderName.Text.Trim() != "")
							TrdHldrFlag=true;

						if(SecHldrFlag == true && TrdHldrFlag== true )
						{
							if(oPOAEle.HolderIndicator == 1)
								newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";	
							else if(oPOAEle.HolderIndicator == 2)
								newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";	
							else
								newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' >2nd Holder</option><option value='3' selected>3rd Holder</option></select>";	


						}
						else if(SecHldrFlag == true && TrdHldrFlag== false )
						{
							if(oPOAEle.HolderIndicator == 1)
								newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected >1st Holder</option><option value='2' >2nd Holder</option></select>";
							else
								newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option></select>";

						}
						else
						{*/
                        //if(oPOAEle.HolderIndicator == 1)
                        newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected>1st Holder</option></select>";

                        //}
                        newRow.Cells.Add(newCell0);

                        if (oPOAEle.POAType == "H")
                            newCell1.InnerHtml = "<select name='lstPoaType'  id='lstPoaType' > <option value='0' >--Select--</option><option value='H'  selected>Individual POA</option><option value='C' >Corporate POA</option></select>";
                        else if (oPOAEle.POAType == "C")
                            newCell1.InnerHtml = "<select name='lstPoaType'  id='lstPoaType' > <option value='0' >--Select--</option><option value='H'>Individual POA</option><option value='C' selected>Corporate POA</option></select>";
                        else
                            newCell1.InnerHtml = "<select name='lstPoaType'  id='lstPoaType' > <option value='0' selected>--Select--</option><option value='H'>Individual POA</option><option value='C' >Corporate POA</option></select>";

                        newRow.Cells.Add(newCell1);

                        newCell2.InnerHtml = "<INPUT MaxLength='8'  onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText' id='txtPoaId" + sRefNo + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAEle.POAID + "'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick(" + sRefNo + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
                        newRow.Cells.Add(newCell2);

                        if (oPOAEle.CreationDate != DateTime.MinValue)
                            newCell3.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.CreationDate.ToString("dd/MM/yyyy") + "'>";
                        else
                            newCell3.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>";

                        newRow.Cells.Add(newCell3);

                        if (oPOAEle.DeactivationDate != DateTime.MinValue)
                            newCell4.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.DeactivationDate.ToString("dd/MM/yyyy") + "' >";
                        else
                            newCell4.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >";
                        newRow.Cells.Add(newCell4);

                        newCell5.InnerHtml = "<INPUT  MaxLength='255'  onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtRemarks' name = 'txtRemarks' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value='" + oPOAEle.Remarks + "' >";
                        newRow.Cells.Add(newCell5);



                        this.tblPOADetails.Rows.Add(newRow);
                        string rowId = newRow.UniqueID;
                        newRow.ID = rowId;
                        newCell6.InnerHtml = "<INPUT class='inputButton'  id='cmdRemovePOADetails' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemovePOADetails_onClick(" + rowId + ")' type='button' value='-' name='cmdRemovePOADetails'>";
                        newRow.Cells.Add(newCell6);

                    }

                }
            }
            foreach (Signatory oSignatory in oAcct.Signatories)
            {
                if (this.hdnRefNo.Value != "")
                {
                    sSigRefNo = int.Parse(this.hdnRefNo.Value);
                }
                sSigRefNo = (sSigRefNo * 1) + 1;
                this.hdnRefNo.Value = sSigRefNo.ToString();

                System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();
                System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();


                if (oAcct.SignatoriesLocked)
                {
                    // lock add button
                    this.cmdAddSignatory.Style.Add("display", "none");
                    ///newCell2.Disabled = true ;
                    ///newCell1.Disabled = true ;					
                    newCell3.Disabled = true;
                    if (hdnDPMVersion.Value == "12.0")
                    {
                        newCell0.InnerHtml = "<INPUT enabled='false' readOnly id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + (oSignatory.SignatoryId != -1 ? oSignatory.SignatoryId.ToString() : "") + "' >";
                        //newCell0.InnerHtml += "&nbsp; <INPUT class='inputButton' id='cmdSignatoryHelpList' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick()' type='button' value='S' name='cmdSignatoryHelpList'>";
                    }
                    else
                        newCell0.InnerHtml = "<INPUT enabled='false' readOnly id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference.Replace(",", ";") + "' >";
                    //newCell0.InnerHtml = "<INPUT readOnly id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '"+ oSignatory.Reference +"' >";				
                    newRow.Cells.Add(newCell0);
                    newCell1.InnerHtml = "<INPUT id='txtSignatoryName' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.Name + "'>";
                    newRow.Cells.Add(newCell1);
                    string strIndicator = "";

                    switch (oSignatory.Indicator)
                    {
                        case 11:
                            strIndicator = "1st Holder Authorised signaroty";
                            break;
                        case 12:
                            strIndicator = "2nd  Holder Authorised signaroty ";
                            break;
                        case 13:
                            strIndicator = "3rd Holder Authorised signaroty";
                            break;
                    }
                    this.tblSignatories.Rows.Add(newRow);
                    string rowId = newRow.UniqueID;
                    newRow.ID = rowId;
                    newCell2.InnerHtml = "<INPUT readOnly class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' name='txtCategoryText' value = '" + strIndicator + "'>"
                        + "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '" + oSignatory.Indicator + "' >";

                    newRow.Cells.Add(newCell2);
                    newCell4.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSigReference'  class='inputText'  name= 'txtSigReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference.Replace(",", ";") + "' >";
                    newRow.Cells.Add(newCell4);

                    newCell3.InnerHtml = "<INPUT readOnly class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' type='button' value='-' name='cmdRemoveSignatory'>";
                    newRow.Cells.Add(newCell3);

                }
                else
                {
                    if (hdnDPMVersion.Value == "12.0")
                    {
                        newCell0.InnerHtml = "<INPUT MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' id='txtReference" + sSigRefNo + "'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + (oSignatory.SignatoryId != -1 ? oSignatory.SignatoryId.ToString() : "") + "' >";
                        newCell0.InnerHtml += "&nbsp; <INPUT class='inputButton' id='cmdSignatoryHelpList' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick(" + sSigRefNo + ")' type='button' value='S' name='cmdSignatoryHelpList'>";
                    }
                    else
                        newCell0.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference.Replace(",", ";") + "' >";
                    newRow.Cells.Add(newCell0);

                    newCell1.InnerHtml = "<INPUT MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryName" + sSigRefNo + "' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.Name + "'>";
                    newRow.Cells.Add(newCell1);
                    string strIndicator = "";

                    switch (oSignatory.Indicator)
                    {
                        case 11:
                            strIndicator = "1st Holder Authorised signaroty";
                            break;
                        case 12:
                            strIndicator = "2nd  Holder Authorised signaroty ";
                            break;
                        case 13:
                            strIndicator = "3rd Holder Authorised signaroty";
                            break;
                    }
                    this.tblSignatories.Rows.Add(newRow);
                    string rowId = newRow.UniqueID;
                    newRow.ID = rowId;
                    newCell2.InnerHtml = "<INPUT class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '" + strIndicator + "'>"
                        + "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '" + oSignatory.Indicator + "' >";
                    newRow.Cells.Add(newCell2);
                    newCell4.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSigReference'  class='inputText'  name= 'txtSigReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference.Replace(",", ";") + "' >";
                    newRow.Cells.Add(newCell4);
                    newCell3.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick("
                        + rowId
                        + ")' type='button' value='-' name='cmdRemoveSignatory'>";
                    newRow.Cells.Add(newCell3);



                }

            }

            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Fill Form Function End");

        }
        /// <summary>
        /// This function throws xml string for Acct type and subtype in browser
        /// </summary>
        private void outXmlForBeneficiaryAcctTypes()
        {
            //General Details : Render xml for Account Type 			
            AccountManager oAM = new AccountManager();
            oAM.dataConnection = this.oNSDLCon;
            string script = "";
            script += "<xml id='XMLAccntTypesDetails'>";
            script += oAM.GetBeneficiaryAccountTypesDetailsXML(AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER);
            script += "</xml>";
            this.RegisterClientScriptBlock("xml", script);
        }
        /// <summary>
        /// This function binds list controls on the form with values from database masters
        /// </summary>
        private bool pageBind()
        {
            //General Details : Render xml for Account Type 			
            System.Web.UI.WebControls.ListItem lstItem = new System.Web.UI.WebControls.ListItem();
            AccountManager oAM = new AccountManager();
            oAM.dataConnectionNSDL = this.oNSDLCon;
            oAM.dataConnection = this.oSYSCon;
            NameValueCollection oOccupations = new NameValueCollection();
            this.lstPDPM.Attributes.Add("onchange", "lstPDPM_onChange()");
            oOccupations = oAM.GetOccupations();
            // Financial Details ->   Account Type,Other Details     ->   Account Type
            this.lstBnkAccntType.Items.Clear();

            lstItem.Text = "";
            lstItem.Value = "-1";
            lstBnkAccntType.Items.Add(lstItem);



            NameValueCollection oBankAccntTypes = new NameValueCollection();
            oBankAccntTypes = oAM.GetBankAccntTypes();
            for (int i = oBankAccntTypes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oAccountType = new ListItem();
                oAccountType.Text = oBankAccntTypes.GetKey(i);
                oAccountType.Value = oBankAccntTypes.GetValues(i)[0];
                this.lstBnkAccntType.Items.Add(oAccountType);
                //	this.lstCBankAccntType.Items.Add(oAccountType);  
            }
            // Signatories       ->   Category 
            // Other Details     ->   Statement Frequency
            this.lstStatementFrequency.Items.Clear();
            NameValueCollection oFrequencies = new NameValueCollection();
            oFrequencies = oAM.GetFrequencies();
            for (int i = oFrequencies.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oFrequency = new ListItem();
                oFrequency.Text = oFrequencies.GetKey(i);
                oFrequency.Value = oFrequencies.GetValues(i)[0];
                this.lstStatementFrequency.Items.Add(oFrequency);
            }

            //other details : charges bank 		
            this.lstCBankAccntType.Items.Clear();
            NameValueCollection oCBankAccntTypes = new NameValueCollection();

            lstItem.Text = "";
            lstItem.Value = "-1";
            lstCBankAccntType.Items.Add(lstItem);


            BOMaster Bomaster = new BOMaster();
            Bomaster.DataConnection = this.oSYSCon;
            oCBankAccntTypes = Bomaster.GetChargeBankAccntTypes();
            for (int i = oCBankAccntTypes.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oAccountType = new ListItem();
                oAccountType.Text = oCBankAccntTypes.GetKey(i);
                oAccountType.Value = oCBankAccntTypes.GetValues(i)[0];
                this.lstCBankAccntType.Items.Add(oAccountType);
            }
            // bind document check list 

            oDVRequiredDocuments = oAM.GetRequiredDocuments(AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER);
            this.ChklstDocumentRecieved.DataSource = oDVRequiredDocuments;
            this.ChklstDocumentRecieved.DataBind();
            //this.ChklstDocumentRecieved.
            string sEmailSupport = "";
            eDPBOS.NSDL.NSDLBOMaster oBOmst = new NSDLBOMaster();
            oBOmst.dataConnection = this.oNSDLCon;
            sEmailSupport = oBOmst.GetValueForKey("EMAIL_SUPPORT");
            if (sEmailSupport == "Y")
            {
                this.lstGroup.Items.Clear();
                DataSet dsGroups = new DataSet();
                oAM.dataConnectionNSDL = this.oNSDLCon;
                dsGroups = oAM.GetGroupDtls();
                if (dsGroups != null)
                {
                    if (dsGroups.Tables[0].Rows.Count != 0)
                    {
                        for (int i = 0; i < dsGroups.Tables[0].Rows.Count; i++)
                        {
                            lstGroup.Items.Add(dsGroups.Tables[0].Rows[i][1].ToString());
                        }
                    }
                }
                else
                {
                    if (oAM.GetLastError().ToString() != "")
                    {
                        this.lblMsgForm.Text = "[Error getting Group Details :] " + oAM.GetLastError();
                        string sScriptHtml = "<script> alert('" + this.lblMsgForm.Text + "')</script>";
                        return false;
                    }
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Error getting Group Details : " + oAM.GetLastError());
                }
            }
            #region SBI CAP Dropdowl list Bind
            oDVState = oAM.GetStateMaster();

            ddlBnkAddress4.Items.Clear();
            ddlBnkAddress4.DataSource = oDVState;
            ddlBnkAddress4.DataTextField = "STATE_NAME";
            ddlBnkAddress4.DataValueField = "STATE_VALUE";
            this.ddlBnkAddress4.DataBind();

            ddlLAddress4.Items.Clear();
            ddlLAddress4.DataSource = oDVState;
            ddlLAddress4.DataTextField = "STATE_NAME";
            ddlLAddress4.DataValueField = "STATE_VALUE";
            this.ddlLAddress4.DataBind();

            #endregion
            #region PMLA Country Dropdown list Bind
            oDVCountry = oAM.GetCountryMaster();


            ddlLCountry.DataSource = oDVCountry;
            ddlLCountry.DataTextField = "COUNTRY_NAME";
            ddlLCountry.DataValueField = "COUNTRY_CODE";
            ddlLCountry.DataBind();

            ddlCCountry.DataSource = oDVCountry;
            ddlCCountry.DataTextField = "COUNTRY_NAME";
            ddlCCountry.DataValueField = "COUNTRY_CODE";
            ddlCCountry.DataBind();
            #endregion

            dpmState = oAM.GetDPMStateMaster();
            ddlDState.DataSource = dpmState;
            ddlDState.DataTextField = "STATE_NAME";
            ddlDState.DataValueField = "STATE_CODE";
            this.ddlDState.DataBind();



            oDVCorState = oAM.GetGSTStateMaster();
            ddlCState.Items.Clear();
            ddlCState.DataSource = oDVCorState;
            ddlCState.DataTextField = "STATE_NAME";
            ddlCState.DataValueField = "STATE_CODE";
            this.ddlCState.DataBind();
            return true;
        }
        /// <summary>
        /// server side validation 
        /// </summary>
        /// <returns>boolean value ,which indicates the
        /// validity of the input form 
        /// </returns>
        private bool validateEntryForm()
        {
            string sAcctId = this.hdnSelectedItem.Value.Trim();

            // Server side validations for the inputs
            string sErrMsg;
            sErrMsg = "";

            AccountManager oAmngr = new AccountManager();
            oAmngr.dataConnectionNSDL = this.oNSDLCon;
            oAmngr.dataConnection = this.oSYSCon;
            // Introducer exists in bo_client_master 
            if (this.txtIntroducerRefID.Text.Trim() != "")
            {

                bool isclient = false;
                isclient = oAmngr.IsClient(this.txtIntroducerRefID.Text.Trim());
                if (!isclient)
                {
                    sErrMsg = "General : Client reference " + this.txtIntroducerRefID.Text.Trim() + " not found ";
                    populateErrorTable(sErrMsg);
                }
            }

            // CM exists 
            if (this.txtCMBPID.Text.Trim() != "")
            {
                bool isCM = false;
                isCM = oAmngr.IsCM(this.txtCMBPID.Text.Trim(), true, true);
                if (!isCM)
                {
                    sErrMsg = "General : Inactive/Invalid CMBPID ";
                    populateErrorTable(sErrMsg);
                }
            }

            // Validate if requested BSDA client has already one more BSDA account in same DP
            if (this.chkBSDA.Checked && this.txtITPANo.Text != "")
            {
                bool IsBSDAAccountExists = oAmngr.IsBSDAAccountExists(this.txtITPANo.Text, sAcctId);
                if (IsBSDAAccountExists)
                {
                    sErrMsg = "General : BSDA account for PAN [" + this.txtITPANo.Text + "] already exists, so BSDA facility is not applicable for it.";
                    populateErrorTable(sErrMsg);
                }
            }

            // Validate if requested BSDA client has already one more BSDA account in same DP
            if (this.chkBSDA.Checked && this.txtITPANo.Text != "")
            {
                bool IsFirstHolderPANExists = oAmngr.IsFirstHolderPANExists(this.txtITPANo.Text, sAcctId);
                if (IsFirstHolderPANExists)
                {
                    sErrMsg = "General : Account for PAN [" + this.txtITPANo.Text + "] already exists, so BSDA facility is not applicable for it.";
                    populateErrorTable(sErrMsg);
                }
            }

            // Branch Code 			
            if (!oAmngr.IsValidBranch(txtBranchCode.Text.Trim()))
            {
                sErrMsg = "General : Branch " + txtBranchCode.Text + " not found ";
                populateErrorTable(sErrMsg);
            }
            string strMode = "";
            string strRecFrom = "";
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            oBOmaster.dataConnection = this.oNSDLCon;
            //Validate Inward no.
            if (this.hdnInwardMandetory.Value == "Y")
            {
                if (hdnCommand.Value == "MODIFY")
                {
                    strMode = "MODIFY";
                    strRecFrom = this.hdnClientId.Value;
                }
                else
                {
                    strMode = "";
                    strRecFrom = this.txtName.Text.Trim();
                }
                if (oBOmaster.IsDocumentInwarded(txtARN.Text.Trim(), this.hdnDocTypeCode.Value, strMode))
                {
                    if (oBOmaster.ValidateDocumentInward(txtARN.Text.Trim(), this.hdnDocTypeCode.Value, txtBranchCode.Text.Trim(), strMode))
                    {
                        bool isInward = oBOmaster.ValidateInwardRecFrom(txtARN.Text.Trim(), this.hdnDocTypeCode.Value, strRecFrom, strMode);
                        if (!isInward)
                        {
                            if (strMode == "")
                            {
                                sErrMsg = "General : Entered Inward Id is not allocated for specified Name.";
                                populateErrorTable(sErrMsg);
                            }
                            else
                            {
                                sErrMsg = "General : Entered Inward Id is not allocated for specified Client Id.";
                                populateErrorTable(sErrMsg);
                            }
                        }
                    }
                }
                else
                {
                    sErrMsg = "General : Invalid Inward Id.";
                    populateErrorTable(sErrMsg);
                }
            }

            //Group
            if (this.hdnGroupId.Value.Trim() != "")
            {
                bool isGroup = oAmngr.IsValidGroup(Int32.Parse(this.hdnGroupId.Value));
                if (!isGroup)
                {
                    sErrMsg = "General : Group  " + this.txtGroup.Text + " not found ";
                    populateErrorTable(sErrMsg);
                }
            }
            //App Form Number
            if (this.txtARN.Text.Trim() != "")
            {
                eDPBOS.NSDL.NSDLBOMaster oBoMst = new NSDLBOMaster();
                oBoMst.dataConnection = this.oNSDLCon;
                bool isValid = true;
                if (hdnCommand.Value == "MODIFY")
                {
                    isValid = oBoMst.ValidateAppFormNoForModify(this.txtARN.Text, this.hdnSelectedItem.Value);
                }
                else
                {
                    isValid = oBoMst.ValidateAppFormNo(this.txtARN.Text);
                }
                if (!isValid)
                {
                    sErrMsg = "General : App Form No.  " + this.txtARN.Text + " already exists ";
                    populateErrorTable(sErrMsg);
                }
            }

            //Scheme Validate
            if (this.txtBillScheme.Text.Trim() != "")
            {

                bool isScheme = oAmngr.IsValidScheme(this.txtBillScheme.Text);
                if (!isScheme)
                {
                    sErrMsg = "Other Details : Invalid Scheme " + this.txtBillScheme.Text;
                    populateErrorTable(sErrMsg);
                }
            }

            // validate Charge Bank Account No. 
            /*
			if(this.chkWarnings.Checked == false)
			{
				if(this.txtCBankAcctNumber.Text.Trim() != "")
				{
					bool isAccNoValid = oAmngr.IsvalidBankAccNo(this.txtCBankAcctNumber.Text.Trim(),this.lstCBankAccntType.Items[this.lstCBankAccntType.SelectedIndex].Value.ToString(),this.txtCBankCode.Text.ToString(),this.hdnSelectedItem.Value);
					if(!isAccNoValid)
					{
						sErrMsg = "Other Details : Invalid Bank Account No., is already used for other Client. " ;
						populateErrorTable(sErrMsg);
						this.chkWarnings.Style["display"] = "inline";
						this.lblWarnigs.Style["display"] = "inline";
					}
				}
			}
			*/
            // PIN is 6 digit 
            if (this.txtLPIN.Text.ToString().Trim().CompareTo("") != 0)
            {
                if (this.txtLPIN.Text.Length != 6)
                {
                    sErrMsg = "Addresses : PIN Not 6 DIGIT  ";
                    populateErrorTable(sErrMsg);
                }
            }
            System.IFormatProvider format =
                new System.Globalization.CultureInfo("en-GB", true);
            if (this.txtRBIApprovalDate.Value != "dd/mm/yyyy")
            {
                try
                {
                    DateTime dt = System.DateTime.Parse(this.txtRBIApprovalDate.Value.ToString().Trim(), format);
                }
                catch (Exception ex)
                {
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), ex.Message.ToString());
                    if (this.txtRBIApprovalDate.Value.ToString().Trim().Length != 0)
                    {
                        sErrMsg = "Financial Details : RBI Approval date not correct ";
                        populateErrorTable(sErrMsg);
                    }
                }
            }


            if (sErrMsg.CompareTo("") == 0)
            {
                return (true);
            }
            else
            {
                return (false);
            }
        }
        /// <summary>
        /// populates error display  with rows 
        /// of error messages  
        /// Populates server run HTML TABLE control 'Tblerror'
        /// </summary>
        /// <param name="sErrMsg"></param>
        private void populateErrorTable(string sErrMsg)
        {

            System.Web.UI.HtmlControls.HtmlTableRow row =
                new System.Web.UI.HtmlControls.HtmlTableRow();
            System.Web.UI.HtmlControls.HtmlTableCell cell =
                new System.Web.UI.HtmlControls.HtmlTableCell();
            cell.InnerHtml = "<FONT SIZE =1 COLOR=BLUE>" + sErrMsg + "</FONT>";
            row.Cells.Add(cell);
            Tblerror.Rows.Add(row);

        }

        #endregion

        private void cmdAddNew_Click(object sender, System.EventArgs e)
        {
            Server.Transfer("NsdlCMAcct.aspx");
        }

        private void cmdSaveDefaultValues_ServerClick(object sender, System.EventArgs e)
        {
            string strDefValXml = System.Web.HttpUtility.UrlDecode(hdnDefaultValuesXml.Value.ToString());
            string file = Request.PhysicalApplicationPath + "NSDL/Resources/XML/DefaultValues.xml";
            XmlDocument doc = new XmlDocument();
            doc.Load(file);
            XmlNodeList node = doc.GetElementsByTagName("NsdlCMAcct");
            node[0].InnerXml = strDefValXml;
            WriteXml(doc, file);
            this.RegisterClientScriptBlock("showmsg", "<script>alert('Defaults Set Successfully');</script>");
        }

        public static void WriteXml(XmlDocument doc, string file)
        {

            XmlTextWriter writer = new XmlTextWriter(file, System.Text.Encoding.UTF8);
            writer.Formatting = Formatting.Indented;
            doc.WriteTo(writer);
            writer.Flush();
            writer.Close();
        }

        private void cmdViewreport_ServerClick(object sender, System.EventArgs e)
        {
            try
            {
                if (bSessionExpired) return;
                ShowReport();//pdf

            }
            catch (Exception ex)
            {
                string sMsg = "Report not Generated";
                sMsg = "<script> alert(\"" + ex.Message + "\") </script>";
                Page.RegisterClientScriptBlock("Script", sMsg);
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
                string Cur_Time = System.DateTime.Now.ToString("yyyyMMddHHmmssms");

                string RPT_DIR = Application["RPT_FILES_PATH"].ToString();
                //string TxtFilePath= RPT_DIR + "Transaction_"+ Cur_Time + this.oUserSession.SessionId.ToString().Trim() + ".txt";
                string sExportType;
                CrystalReportManager oCRMngr = new CrystalReportManager();
                Report RptStatTrans;

                string xml1 = "";
                xml1 = System.Web.HttpUtility.UrlDecode(RptXml.Value.ToString());

                XmlDocument xmlDoc = new XmlDocument();
                xml1 = xml1.Replace("&", "and");
                xml1 = xml1.Replace("'", "''");
                xmlDoc.LoadXml(xml1);
                XmlNodeList xmlNodeList;

                string sRptName = "";

                xmlNodeList = xmlDoc.GetElementsByTagName("REPORT");
                sRptName = xmlNodeList[0].Attributes["RPTNAME"].Value.ToString();
                RptStatTrans = new Report(Server.MapPath("../NSDL/Resources/RPT/" + sRptName));

                //Set Values
                sUserId = "eDPBOS_" + oUserSession.UserId.Trim().ToUpper();
                sPwd = Util.Encrypt(sUserId);

                sExportType = xmlNodeList[0].Attributes["EXPORTTYPE"].Value.ToString();

                ParameterFieldDefinitions crParameterFieldDefinitions;
                ParameterFieldDefinition crParameterFieldDefinition;
                ParameterValues crParameterValues;
                ParameterDiscreteValue crParameterDiscreteValue;
                crParameterFieldDefinitions = RptStatTrans.DataDefinition.ParameterFields;

                xmlNodeList = xmlDoc.GetElementsByTagName("PARAM");
                foreach (XmlNode xmlNode in xmlNodeList)
                {
                    crParameterFieldDefinition = crParameterFieldDefinitions[xmlNode.Attributes["NAME"].Value.ToString()];
                    crParameterValues = crParameterFieldDefinition.CurrentValues;
                    crParameterDiscreteValue = new ParameterDiscreteValue();

                    if (xmlNode.Attributes["TYPE"].Value.ToString() == "INT")
                    {
                        if (xmlNode.Attributes["VALUE"].Value.ToString().ToUpper() == "NULL")
                        {
                            crParameterDiscreteValue.Value = null;
                        }
                        else
                        {
                            crParameterDiscreteValue.Value = System.Int64.Parse(xmlNode.Attributes["VALUE"].Value.ToString());
                        }
                    }
                    else if (xmlNode.Attributes["TYPE"].Value.ToString() == "DECIMAL")
                    {
                        if (xmlNode.Attributes["VALUE"].Value.ToString().ToUpper() == "NULL")
                        {
                            crParameterDiscreteValue.Value = null;
                        }
                        else
                        {
                            crParameterDiscreteValue.Value = System.Decimal.Parse(xmlNode.Attributes["VALUE"].Value.ToString());
                        }
                    }

                    else if (xmlNode.Attributes["TYPE"].Value.ToString() == "FLOAT")
                    {
                        if (xmlNode.Attributes["VALUE"].Value.ToString().ToUpper() == "NULL")
                        {
                            crParameterDiscreteValue.Value = null;
                        }
                        else
                        {
                            crParameterDiscreteValue.Value = System.Decimal.Parse(xmlNode.Attributes["VALUE"].Value.ToString());
                        }
                    }

                    else if (xmlNode.Attributes["TYPE"].Value.ToString() == "BOOLEAN")
                    {
                        if (xmlNode.Attributes["VALUE"].Value.ToString().ToUpper() == "T")
                        {
                            crParameterDiscreteValue.Value = true;
                        }
                        else
                        {
                            crParameterDiscreteValue.Value = false;
                        }
                    }
                    else if (xmlNode.Attributes["TYPE"].Value.ToString() == "DATETIME")
                    {
                        if (xmlNode.Attributes["VALUE"].Value.ToString().ToUpper() == "NULL")
                        {
                            crParameterDiscreteValue.Value = null;
                        }
                        else
                        {
                            crParameterDiscreteValue.Value = DateTime.Parse(xmlNode.Attributes["VALUE"].Value.ToString(), format);
                        }
                    }
                    else if (xmlNode.Attributes["TYPE"].Value.ToString() == "DATETIMEVAR")
                    {
                        if (xmlNode.Attributes["VALUE"].Value.ToString().ToUpper() == "NULL")
                        {
                            crParameterDiscreteValue.Value = null;
                        }
                        else
                        {
                            crParameterDiscreteValue.Value = DateTime.Parse(xmlNode.Attributes["VALUE"].Value.ToString(), format).ToString("yyyy-MM-dd");
                        }
                    }
                    else
                    {
                        if (xmlNode.Attributes["VALUE"].Value.ToString().ToUpper() == "NULL")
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
                foreach (XmlNode xmlNode in xmlNodeList)
                {
                    RptStatTrans.DataDefinition.FormulaFields[xmlNode.Attributes["NAME"].Value.ToString()].Text = "'" + xmlNode.Attributes["VALUE"].Value.ToString() + "'";
                }


                string RPT_DIRn = Application["RPT_FILES_PATH"].ToString();
                string PdfFilePath = "";

                PdfFilePath = RPT_DIRn;
                oCRMngr = new CrystalReportManager();

                eDPBOS.ConnectionManager oNsdlConnMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString()
                    , Application["NSDL_DATABASE"].ToString());

                oCRMngr.NSDLDataConnection = oNsdlConnMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());
                if (!oCRMngr.GenerateCrystalReports(RptStatTrans, sExportType.ToString(), sUserId, sPwd, ref PdfFilePath))
                {
                    lblMsgForm.Text = oCRMngr.LastError;
                }
                //string sMsg = "<script> alert(\""+this.lblMessage.Text+"\") </script>" ;					
                //Page.RegisterClientScriptBlock("Script" ,sMsg) ;
                xmlNodeList = xmlDoc.GetElementsByTagName("DISPLAYSETTING");
                string DisplayType = "";
                DisplayType = xmlNodeList[0].Attributes["TYPE"].Value.ToString(); ;

                if (DisplayType.ToUpper() == "DOWNLOAD")
                {
                    string VIEW_DIR = Application["VIEW_RPT_FILES_PATH"].ToString();
                    string ViewFilePath = PdfFilePath;//VIEW_DIR+"Transaction_"+ Cur_Time + this.oUserSession.SessionId.ToString().Trim() + ".txt";
                    ViewFilePath = ViewFilePath.Replace(RPT_DIRn, VIEW_DIR);
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "New window call for download", "<script>var vNewWindow = window.open(''); vNewWindow.document.write('<a href=\"" + ViewFilePath + "\">Click to download report</a>');</script>");
                    this.RegisterClientScriptBlock("", "<script>var vNewWindow = window.open(''); vNewWindow.document.write('<a href=\"" + ViewFilePath + "\">Click to download report</a>');</script>");
                }
                else
                {
                    string VIEW_DIR = Application["VIEW_RPT_FILES_PATH"].ToString();
                    string ViewFilePath = PdfFilePath;//VIEW_DIR+"Transaction_"+ Cur_Time + this.oUserSession.SessionId.ToString().Trim() + ".txt";
                    ViewFilePath = ViewFilePath.Replace(RPT_DIRn, VIEW_DIR);
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Virtual path for PDF view option", ViewFilePath);
                    this.RegisterClientScriptBlock("", "<script>window.open('" + ViewFilePath + "');</script>");
                }

            }
            catch (Exception ex)
            {
                string sMsg = "Report not Generated";
                sMsg = "<script> alert(\"" + ex.Message + "\") </script>";
                Page.RegisterClientScriptBlock("Script", sMsg);
            }

        }

        private void cmdRelase_Click(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;
            eDPBOS.NSDL.IndAccount oAccount = new IndAccount();
            oAccount.DPMVersion = hdnDPMVersion.Value;
            oAccount.dataConnection = this.oSYSCon;
            oAccount.dataConnectionNSDL = this.oNSDLCon;
            oAccount.AcctID = this.hdnSelectedItem.Value;
            SqlTransaction oTran = this.oNSDLCon.BeginTransaction();
            System.IFormatProvider format =
                new System.Globalization.CultureInfo("en-GB", true);
            oAccount.Transaction = oTran;

            try
            {
                string ReleaseString = String.Empty;
                string LastModified = oAccount.GetLastModTimeStampNew().ToString();

                ReleaseString = oAccount.AcctID + "$" + LastModified;

                bool forceRelase = false;
                int BoStatus = 0;
                eDPBOS.NSDL.AccountManager oAcctMngr = new eDPBOS.NSDL.AccountManager();
                oAcctMngr.Transaction = oTran;
                oAcctMngr.dataConnectionNSDL = this.oNSDLCon;

                string id;
                DateTime lastTimeStamp = DateTime.Now;
                char[] delim = { ',' };
                char[] delimDollar = { '$' };

                string[] sIdAndTimeStamp = ReleaseString.Split(delimDollar);

                id = sIdAndTimeStamp[0];
                lastTimeStamp = System.DateTime.Parse(sIdAndTimeStamp[1]);
                int iActiveClientCnt;
                iActiveClientCnt = int.Parse(Application["DPACTIVECLIENTCOUNT"].ToString());

                if (!oAcctMngr.AuthoriseClientAcct(id, lastTimeStamp, forceRelase, oUserSession.UserId, iActiveClientCnt, ref BoStatus))
                {
                    AccountResponse oRes = new AccountResponse();
                    oRes.clientId = id;
                    oRes.retMessage = oAcctMngr.GetLastError();
                    this.lblMsgForm.Text = "Release operation Fail" + oRes.retMessage;
                }
                else
                {
                    string sResultMsg = "";
                    if (BoStatus == 1011)
                    {
                        sResultMsg = "Account " + id + " is pending for Double Authorisation";
                    }
                    else
                    {
                        sResultMsg = "Account " + id + " Released Successfully";
                    }
                    //sResultMsg = "Account "+ id +" Released Successfully";
                    this.RegisterClientScriptBlock("", "<script>alert('" + sResultMsg + "');</script>");
                }

                oTran.Commit();
                Server.Transfer("NsdlInvAcct.aspx?ACCT_ID=" + id + "&OP_ID=VIEW&CLIENT_MODE=RELEASE_ACCTS");
            }
            catch (Exception ex)
            {
                this.lblMsgForm.Text = "Release operation exception ," + ex.Message + ex.StackTrace;
                oTran.Rollback();
            }
        }



        #region Web Form Designer generated code		

        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>

        #endregion
    }
}
