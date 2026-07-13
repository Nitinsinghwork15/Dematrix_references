using System;
using System.Collections;
using System.Collections.Specialized;
using System.ComponentModel;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Web;
using System.Web.SessionState;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.Text;
using System.Reflection;
using System.Configuration;
using System.Xml;
using eDPBOS.Core.Components;
namespace eDPBOS.NSDL
{
    /// <summary>
    /// Summary description for ClientAccountModification.
    /// </summary>
    public class ClientAccountModification : System.Web.UI.Page
    {
        private eDPBOS.ConnectionManager oConnMngr = null;
        private eDPBOS.ConnectionManager oNSDLMngr = null;
        private eDPBOS.UserSession oUserSession = null;
        private System.Data.SqlClient.SqlConnection oSYSCon = null;
        private System.Data.SqlClient.SqlConnection oNSDLCon = null;
        private bool bSessionExpired = false;
        protected ArrayList POADetails = new ArrayList();
        protected ArrayList Signatories = new ArrayList();
        protected ArrayList Coparceners = new ArrayList();

        protected System.Web.UI.WebControls.Button Button1;
        protected System.Web.UI.WebControls.TextBox TextBox1;

        private Int64 iModificationFor = 0;
        private DataSet dsData = null;
        private DataTable dtFieldControlValue = null;

        private DataSet dsValidation = null;
        string sUserId = "";
        int iBoStatus = 0;
        bool MaskedFields = false;
        string message = "";

        StringBuilder sbColumns = new StringBuilder();
        StringBuilder sbColumnsSQL = new StringBuilder();
        StringBuilder sbValues = new StringBuilder();

        private cClientAccountModification cliAccMod = null;
        private AccountManager oAM = null;
        private AccountManager oAMSYS = null;
        private BOMaster Bomaster = null;
        private NSDLBOMaster oBoMaster = null;
        private eDPBOS.NSDL.IndAccount indAct = null;

        protected System.Web.UI.WebControls.TextBox txtClientId;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnShowDetails;
        protected System.Web.UI.HtmlControls.HtmlForm Form1;
        protected System.Web.UI.WebControls.Label lblTitle;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnSave;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnAuthorize;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnReject;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnCancel;
        protected System.Web.UI.WebControls.Label lblMessage;
        protected System.Web.UI.HtmlControls.HtmlTable tblButtons;
        protected System.Web.UI.HtmlControls.HtmlTable tblTabs;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnBack;
        protected System.Web.UI.HtmlControls.HtmlGenericControl DivToggleErros;
        protected System.Web.UI.HtmlControls.HtmlGenericControl s1;
        protected System.Web.UI.HtmlControls.HtmlGenericControl divErrors;
        protected System.Web.UI.WebControls.Panel pnlMain;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnModificationForCSV;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnColumnList;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnModificationId;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnNew;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnValueList;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientId;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnEnableCriteria;
        protected System.Web.UI.HtmlControls.HtmlTableCell tdStatusBar;
        protected System.Web.UI.HtmlControls.HtmlTableCell tdShortName;
        protected System.Web.UI.HtmlControls.HtmlTableCell tdStatus;
        protected System.Web.UI.HtmlControls.HtmlTableCell tdHolder1;
        protected System.Web.UI.HtmlControls.HtmlTableCell tdHolder2;
        protected System.Web.UI.HtmlControls.HtmlTableCell tdHolder3;
        protected System.Web.UI.HtmlControls.HtmlTableCell tdTypeSubtype;
        protected System.Web.UI.HtmlControls.HtmlTableCell tdCategory;
        protected System.Web.UI.HtmlControls.HtmlTableCell tdACOpenDate;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnClientAcType;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnMode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBENEFICIARY_TYPE_CODE;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBENEFICIARY_SUBTYPE_CODE;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBENEFICIARY_CATEGORY_CODE;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBENEFICIARY_STATUS_CODE;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFormAction;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdSetRejectionReason;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejectionCode;
        protected System.Web.UI.HtmlControls.HtmlTable tblPOADetails;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdAddPOADetails;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPOARefNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefNoPOA;
        protected System.Web.UI.WebControls.Label lblSigFilePath;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkFirstHolderAuthFlag;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSecondHolderAuthFlag;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkThirdHolderAuthFlag;
        protected System.Web.UI.HtmlControls.HtmlTable tblSignatories;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdAddSignatory;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSigRefNo;
        protected System.Web.UI.HtmlControls.HtmlImage imgClientSign;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkPOAFlag;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcctId;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnIS_ACHOLDER_MINOR;
        protected System.Web.UI.WebControls.Panel pnlHolderAuthFlag;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnStatus;
        protected System.Web.UI.WebControls.DropDownList ddlReasonCode;
        protected System.Web.UI.HtmlControls.HtmlInputText txtReceiptDate;
        protected System.Web.UI.HtmlControls.HtmlTable tblCoparcener;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdAddCoparcener;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCorpRefNo;        
        protected System.Web.UI.WebControls.TextBox txtFat_Hus_Karta;
        protected System.Web.UI.WebControls.TextBox txtPANKarta;
        protected System.Web.UI.WebControls.TextBox txtAadharKarta;
        protected System.Web.UI.WebControls.DropDownList ddlChangeKarta;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetToken;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadhar;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrenttab;
        //KN
        protected System.Web.UI.WebControls.TextBox txtAdharVaultRefNo_Of_Karta;
        protected System.Web.UI.WebControls.TextBox txtKartaVID;
        protected System.Web.UI.HtmlControls.HtmlInputText txtdateOfBirthOfKarta;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optMaleKarta;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton optFemaleKarta;
		protected System.Web.UI.WebControls.Label lblkartaMale;
		protected System.Web.UI.WebControls.Label lblKartaFeMale;
        StringBuilder sbMask = null;

        #region Web Form Designer generated code
        override protected void OnInit(EventArgs e)
        {
            InitializeComponent();
            base.OnInit(e);
        }

        private void InitializeComponent()
        {
			this.btnShowDetails.ServerClick += new System.EventHandler(this.btnShowDetails_ServerClick);
			this.btnGetToken.ServerClick += new System.EventHandler(this.btnGetToken_ServerClick);
			this.btnGetAadhar.ServerClick += new System.EventHandler(this.btnGetAadhar_ServerClick);
			this.btnNew.ServerClick += new System.EventHandler(this.btnNew_ServerClick);
			this.btnSave.ServerClick += new System.EventHandler(this.btnSave_ServerClick);
			this.btnAuthorize.ServerClick += new System.EventHandler(this.btnAuthorize_ServerClick);
			this.btnReject.ServerClick += new System.EventHandler(this.btnReject_ServerClick);
			this.btnCancel.ServerClick += new System.EventHandler(this.btnCancel_ServerClick);
			this.btnBack.ServerClick += new System.EventHandler(this.btnBack_ServerClick);
			this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);
			this.PreRender += new System.EventHandler(this.Page_PreRender);

		}
        #endregion

        public ClientAccountModification()
        {
            dsValidation = new DataSet();
            oAM = new AccountManager();
            oAMSYS = new AccountManager();
            Bomaster = new BOMaster();
            indAct = new IndAccount();
            oBoMaster = new NSDLBOMaster();
            cliAccMod = new cClientAccountModification();
        }
        private void Page_Load(object sender, System.EventArgs e)
        {
            InitConnection();
            if (bSessionExpired)
            {
                string sClientScript;
                sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT", sClientScript);
                return;
            }

            oAM.dataConnectionNSDL = this.oNSDLCon;
            oAM.dataConnection = this.oNSDLCon;
            Bomaster.DataConnection = this.oSYSCon;
            indAct.dataConnectionNSDL = this.oNSDLCon;
            oBoMaster.DataConnection = oNSDLCon;
            cliAccMod.MasterConnection = this.oNSDLCon;
            oAMSYS.dataConnection = this.oSYSCon;

            PrepareModificationTabMenu();

            if (!oAMSYS.MaskedFieldsView(this.oUserSession.UserId.Trim()))
            {
                MaskedFields = true;
            }
            else
            {
                MaskedFields = false;
            }

            if (!IsPostBack) //If page is loaded first time (no roundtrip)
            {
                Session.Add("sbColumns", sbColumns);
                Session.Add("sbColumnsSQL", sbColumnsSQL);
                Session.Add("sbValues", sbValues);
                Session.Add("dtFieldControlValue", dtFieldControlValue);
                Session.Add("POADetails", POADetails);
                Session.Add("Signatories", Signatories);
                Session.Add("Coparceners", Coparceners);

                InitFieldMapping();

                hdnClientId.Value = "";
                hdnModificationId.Value = "-1";

                PrepareFieldControlDataStructure();
                /**Below Function call for modification reason dropdown code added*/
                BuildModificationDropDown();
                if (Request.QueryString["ClientId"] != null && Request.QueryString["ModificationId"] != null && Request.QueryString["Mode"] != null)
                {
                    hdnClientId.Value = Request.QueryString["ClientId"];
                    hdnModificationId.Value = Request.QueryString["ModificationId"];
                    hdnMode.Value = Request.QueryString["Mode"];
                    hdnFormAction.Value = Request.QueryString["FormAction"];

                    txtClientId.ReadOnly = true;
                    PopulateScreen();
                    btnBack.Style["display"] = "inline";
                }
                else
                {
                    btnBack.Style["display"] = "none";
                    hdnMode.Value = "NEW";
                }
            }
            else //loaded after roundtrip
            {
                dtFieldControlValue = (DataTable)Session["dtFieldControlValue"];
                ManageStateForUserInputData();
            }
        }
        private void InitFieldMapping()
        {
            AADHAARFieldVaultFieldMapping = new string[9, 2];
            AADHAARFieldVaultFieldMapping[0, 0] = "O.FIRST_HOLDER_AADHAAR";
            AADHAARFieldVaultFieldMapping[0, 1] = "O.FIRST_HOLDER_AADHAR_VAULT_NO";
            AADHAARFieldVaultFieldMapping[1, 0] = "O.SECOND_HOLDER_AADHAAR";
            AADHAARFieldVaultFieldMapping[1, 1] = "O.SECOND_HOLDER_AADHAR_VAULT_NO";
            AADHAARFieldVaultFieldMapping[2, 0] = "O.THIRD_HOLDER_AADHAAR";
            AADHAARFieldVaultFieldMapping[2, 1] = "O.THIRD_HOLDER_AADHAR_VAULT_NO";
            AADHAARFieldVaultFieldMapping[3, 0] = "N.THIRD_NOMINEE_AADHAR";
            AADHAARFieldVaultFieldMapping[3, 1] = "N.THIRD_NOMINEE_AADHAR_VAULT_NO";
            AADHAARFieldVaultFieldMapping[4, 0] = "N.SECOND_NOMINEE_AADHAR";
            AADHAARFieldVaultFieldMapping[4, 1] = "N.SECOND_NOMINEE_AADHAR_VAULT_NO";
            AADHAARFieldVaultFieldMapping[5, 0] = "N.FIRST_NOMINEE_AADHAR";
            AADHAARFieldVaultFieldMapping[5, 1] = "N.FIRST_NOMINEE_AADHAR_VAULT_NO";
            AADHAARFieldVaultFieldMapping[6, 0] = "N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR";
            AADHAARFieldVaultFieldMapping[6, 1] = "N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO";
            AADHAARFieldVaultFieldMapping[7, 0] = "N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR";
            AADHAARFieldVaultFieldMapping[7, 1] = "N.MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO";
            AADHAARFieldVaultFieldMapping[8, 0] = "N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR";
            AADHAARFieldVaultFieldMapping[8, 1] = "N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO";

        }
        private bool PopulateScreen()
        {
            iBoStatus = 1008;

            int iClientId = Convert.ToInt32(hdnClientId.Value);
            int iModificationId = Convert.ToInt32(hdnModificationId.Value);

            string sModificationForCSV = "";
            if (Request.Form["chkModificationFor"] != null)
                sModificationForCSV = Request.Form["chkModificationFor"].ToString();

            cliAccMod.GetClientModificationData(iClientId, ref iModificationId, ref sModificationForCSV, ref iBoStatus, ref dsData);
            Session["dsData"] = dsData;

            hdnModificationId.Value = iModificationId.ToString();
            hdnModificationForCSV.Value = sModificationForCSV;

            string sStatus = "";
            hdnStatus.Value = iBoStatus.ToString();
            switch (iBoStatus)
            {
                case 1008: sStatus = "Modified"; break;
                case 1009: sStatus = "Released"; break;
                case 1010: sStatus = "Exported"; break;
                case 1013: sStatus = "Rejected"; break;
                case 1003: sStatus = "Cancelled"; break;
            }

            if (hdnModificationId.Value != "-1")
                tdStatusBar.InnerHtml = "<span style='color:white'>Modification Id = " + hdnModificationId.Value + " Status = " + sStatus + "</span>";

            sModificationForCSV = "";
            if (Request.Form["chkModificationFor"] != null)
                sModificationForCSV = Request.Form["chkModificationFor"].ToString();

            //check if the modification is only for types 4096,8192,16384 and no other types then skip the call for ManageStateForModifiableFieldDetails as there are no controls
            if (sModificationForCSV.Replace("4096", "").Replace("8192", "").Replace("16384", "").Replace(",", "").Length == 0)
            {
                ManageStateForModifiableFieldDetails(dsData);
            }
            else
            {
                if (dsData == null || dsData.Tables.Count == 0 || dsData.Tables[0].Rows.Count == 0)
                {
                    lblMessage.Text = "Controls not found for the selected modification type";
                    return false;
                }
                else if (dsData.Tables[1].Rows.Count == 0)
                {
                    lblMessage.Text = "Invalid Client Id";
                    return false;
                }
                else
                {
                    ManageStateForModifiableFieldDetails(dsData);
                }
            }

            LoadControls();
            FillForm();
            return true;
        }
        private void BuildModificationDropDown()
        {
            try
            {
                cliAccMod = new cClientAccountModification();
                cliAccMod.MasterConnection = this.oNSDLCon;
                DataSet ds = cliAccMod.GetModificationResonCode();
                ddlReasonCode.DataSource = ds.Tables[0];
                ddlReasonCode.DataBind();
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        private void PrepareFieldControlDataStructure()
        {
            dtFieldControlValue = new DataTable();
            DataColumn dtCol1 = new DataColumn("FieldCtrlName");
            DataColumn dtCol2 = new DataColumn("FieldCtrlValue");
            dtFieldControlValue.Columns.Add(dtCol1);
            dtFieldControlValue.Columns.Add(dtCol2);
            Session["dtFieldControlValue"] = dtFieldControlValue;
        }

        private bool StoreFieldCtrlNameValue(string FieldCtrlName, string FieldCtrlValue)
        {
            try
            {
                dtFieldControlValue.Rows.Add(new object[] { FieldCtrlName, FieldCtrlValue });
                return true;
            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
                return false;
            }
        }

        private bool GetFieldCtrlNameValue(string FieldCtrlName, ref string FieldCtrlValue)
        {
            try
            {
                DataRow[] drFieldData = dtFieldControlValue.Select("FieldCtrlName='" + FieldCtrlName + "'");
                if (drFieldData == null || drFieldData.Length == 0)
                    return false;
                else
                    FieldCtrlValue = drFieldData[0]["FieldCtrlValue"].ToString();

                return true;
            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
                return false;
            }
        }

        private void PrepareModificationTabMenu()
        {
            DataTable dtModificationTypeList = oBoMaster.getModificationForTypes();
            foreach (DataRow drModType in dtModificationTypeList.Rows)
            {
                string sModificationTypeCode = drModType["MODIFICATION_TYPE_CODE"].ToString();
                string sModificationType = drModType["MODIFICATION_DESCRIPTION"].ToString();
                HtmlTableRow hRowModTab = new HtmlTableRow();
                HtmlTableCell hcellModTab = new HtmlTableCell();
                string sChkBox = "<input type='checkbox' id='chkModificationFor" + sModificationTypeCode + "' name='chkModificationFor' value='" + sModificationTypeCode + "' onclick=\"fnShowTab(this.value,'checkbox')\" > " + sModificationType + " </input> ";
                hcellModTab.Attributes.Add("onclick", "fnShowTab(" + sModificationTypeCode.ToString() + ",'tblTabs')");
                hcellModTab.Attributes.Add("class", "clsTabDisabled");
                hcellModTab.Attributes.Add("name", "tabs");
                hcellModTab.Attributes.Add("id", "tabs" + sModificationTypeCode.ToString());
                hcellModTab.InnerHtml = sChkBox;
                hRowModTab.Cells.Add(hcellModTab);
                tblTabs.Rows.Add(hRowModTab);
            }
        }

        private void Page_Unload(object sender, System.EventArgs e)
        {
            oConnMngr.ReleaseDBConnection();
        }

        private void Page_PreRender(object sender, System.EventArgs e)
        {
            if (sbMask != null && sbMask.ToString() != "")
                this.RegisterStartupScript("MASKING", "<script type='text/javascript'>" + Environment.NewLine + "function addhandlers(){" + Environment.NewLine + sbMask.ToString() + "}</script>");
        }

        public void InitConnection()
        {
            oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString(), Application["SYS_DATABASE"].ToString());
            oNSDLMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString(), Application["NSDL_DATABASE"].ToString());
            oUserSession = (UserSession)Session["USER_SESSION"];

            if (oUserSession == null)
            {
                oSYSCon = oConnMngr.GetDefaultDBConnection();
                oNSDLCon = oNSDLMngr.GetDefaultDBConnection();
                bSessionExpired = true;
                return;
            }
            else
            {
                sUserId = oUserSession.UserId.Trim();
                oSYSCon = oConnMngr.GetDBConnection("eDPBOS_" + sUserId.ToUpper());
                oNSDLCon = oNSDLMngr.GetDBConnection("eDPBOS_" + sUserId.ToUpper());
                eDPBOS.User oUser = new User(sUserId);
                oUser.DataConnection = this.oSYSCon;
                oUser.Initilize();
                if (!oUser.UpdateUserSession(ref oUserSession))
                    Session["USER_SESSION"] = oUserSession;
            }
            oConnMngr.ClearError();

            if (oSYSCon == null)
            {
                oConnMngr.ReleaseDBConnection();
                return;
            }
        }

        //Prepares Web Form Control as per input params
        private Control GetControl(string sControlType, int iMaxLength)
        {
            Control ctrl = null;

            switch (sControlType)
            {
                case "TEXTBOX":
                    TextBox txt = new TextBox();
                    if (iMaxLength != -1)
                    {
                        txt.MaxLength = iMaxLength;

                        // Set width
                        int iTxtBoxWidth = iMaxLength * 10;
                        if (iTxtBoxWidth > 360)
                            iTxtBoxWidth = 360;
                        else if (iTxtBoxWidth < 40)
                            iTxtBoxWidth = 40;
                        txt.Width = new Unit(iTxtBoxWidth);
                    }
                    ctrl = (Control)txt;
                    break;

                case "DROPDOWNLIST":
                    DropDownList ddl = new DropDownList();
                    ctrl = (Control)ddl;
                    break;

                case "RADIOBUTTONLIST":
                    RadioButtonList rdolst = new RadioButtonList();
                    rdolst.RepeatDirection = RepeatDirection.Horizontal;
                    ctrl = (Control)rdolst;
                    break;

                case "CHECKBOX":
                    CheckBox chk = new CheckBox();
                    chk.Checked = true;
                    chk.Attributes.Add("value", "Y");
                    ctrl = (Control)chk;
                    break;

                case "CHECKBOXLIST":
                    CheckBoxList chklst = new CheckBoxList();
                    chklst.RepeatDirection = RepeatDirection.Horizontal;
                    chklst.RepeatColumns = 4;
                    ctrl = (Control)chklst;
                    break;
            }
            return ctrl;
        }

        //Assigns Values to Control based on type of control and value specified in input params
        private void FillControlValue(string sFieldName, string sValue, string sMaskingType)
        {
            GetFieldCtrlNameValue(sFieldName, ref sValue);

            if (sValue == null || sValue == "null") sValue = "";
            sValue = sValue.Trim();

            Control ctrl = pnlMain.FindControl(sFieldName);
            if (ctrl == null) return;

            switch (ctrl.GetType().Name.ToUpper())
            {
                case "LABEL":
                    Label lbl = (Label)ctrl;
                    if (sMaskingType.ToUpper() == "DATE")
                    {
                        if (sValue == "dd/mm/yyyy" || sValue == "")
                            sValue = "";
                        else
                            sValue = Convert.ToDateTime(sValue).ToString("dd/MM/yyyy");
                    }
                    lbl.Text = "";
                    if (lbl.ID.IndexOf("OLD_") != -1 && sValue != "")
                    {
                        Control newctrl = pnlMain.FindControl(sFieldName.Substring(4));
                        if (newctrl != null)
                            lbl.Text = GetOldCtrlDescription(sFieldName.Substring(4), sValue);
                        if (lbl.Text == "")
                            lbl.Text = sValue;
                        //kajal
                        if (MaskedFields == true)
                        {
                            if ((sFieldName == "OLD_O.FIRST_HOLDER_AADHAAR" && sValue != "") || (sFieldName == "OLD_O.SECOND_HOLDER_AADHAAR" && sValue != "") || (sFieldName == "OLD_O.THIRD_HOLDER_AADHAAR" && sValue != "")
                                || (sFieldName == "OLD_N.FIRST_NOMINEE_AADHAR" && sValue != "") || (sFieldName == "OLD_N.SECOND_NOMINEE_AADHAR" && sValue != "") || (sFieldName == "OLD_N.THIRD_NOMINEE_AADHAR" && sValue != "")
                                || (sFieldName == "OLD_N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR" && sValue != "") || (sFieldName == "OLD_N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR" && sValue != "") || (sFieldName == "OLD_N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR" && sValue != ""))
                            {
                                lbl.Text = EncryptAdhar(sValue);
                            }
                        }
                        //end
                    }
                    break;

                case "TEXTBOX":
                    TextBox txt = (TextBox)ctrl;
                    if (sMaskingType.ToUpper() == "DATE")
                    {
                        if (sValue == "dd/mm/yyyy" || sValue == "")
                            sValue = "dd/mm/yyyy";
                        else
                            sValue = Convert.ToDateTime(sValue).ToString("dd/MM/yyyy");
                    }
                    //kajal
                    if (MaskedFields == true)
                    {
                        if ((sFieldName == "O.FIRST_HOLDER_AADHAAR" && sValue != "") || (sFieldName == "O.SECOND_HOLDER_AADHAAR" && sValue != "") || (sFieldName == "O.THIRD_HOLDER_AADHAAR" && sValue != "")
                            || (sFieldName == "N.FIRST_NOMINEE_AADHAR" && sValue != "") || (sFieldName == "N.SECOND_NOMINEE_AADHAR" && sValue != "") || (sFieldName == "N.THIRD_NOMINEE_AADHAR" && sValue != "")
                            || (sFieldName == "N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR" && sValue != "") || (sFieldName == "N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR" && sValue != "") || (sFieldName == "N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR" && sValue != ""))
                        {
                            sValue = EncryptAdhar(sValue);
                        }
                    }
                    //end
                    // Show branch name in case BRANCH CODE is selected
                    if (sFieldName == "B.BRANCH_CODE" && sValue != "")
                    {
                        TextBox txtBranchName = (TextBox)pnlMain.FindControl("B.BRANCH_NAME");
                        txtBranchName.Text = cliAccMod.GetMasterTableDescription("BRANCH_CODE", sValue);
                    }
                    txt.Text = sValue;

                    if (sValue != "dd/mm/yyyy")
                    {
                        Control ctrln = pnlMain.FindControl("OLD_" + sFieldName);
                        if (ctrln == null) break;
                        Label lbln = (Label)ctrln;
                        if (lbln.Text != txt.Text)
                        {
                            txt.Style.Add("background-color", "orange");
                        }
                    }
                    break;

                case "DROPDOWNLIST":
                    DropDownList ddl = (DropDownList)ctrl;
                    ddl.SelectedIndex = 0;
                    if (sValue != "") ddl.SelectedValue = sValue;

                    Control ctrld = pnlMain.FindControl("OLD_" + sFieldName);
                    if (ctrld == null) break;
                    Label lbld = (Label)ctrld;

                    if (ddl.SelectedItem.Text != "--Select Format--" && ddl.SelectedItem.Text != "--Select--" && ddl.SelectedItem.Text != "Select" && lbld.Text != ddl.SelectedItem.Text && ddl.SelectedItem.Text != "--SELECT--")
                    {
                        ddl.BackColor = System.Drawing.Color.Orange;
                    }

                    break;

                case "RADIOBUTTONLIST":
                    RadioButtonList rdolst = (RadioButtonList)ctrl;
                    rdolst.SelectedIndex = 0;
                    if (sValue != "") rdolst.SelectedValue = sValue;
                    break;

                case "CHECKBOX":
                    CheckBox chk = (CheckBox)ctrl;
                    string sFlag;

                    if (sFieldName == "O.ANCESTRAL_FLAG" && (sValue == "" || sValue == "0"))
                    {
                        sFlag = "N";
                    }
                    else if (sFieldName == "O.ANCESTRAL_FLAG" && sValue == "1")
                    {
                        sFlag = "Y";
                    }
                    else
                    {
                        sFlag = (sValue == "" || sValue == "N") ? "N" : "Y";
                    }

                    Control ctrldummy = pnlMain.FindControl("DUMMY_" + sFieldName);
                    CheckBox chkdummy;
                    if (ctrldummy != null)
                    {
                        chkdummy = (CheckBox)ctrldummy;
                        chkdummy.Checked = (sFlag == "Y");

                        Control ctrlc = pnlMain.FindControl("OLD_" + sFieldName);
                        if (ctrlc == null) break;
                        Label lblc = (Label)ctrlc;
                        if ((lblc.Text == "N" && chkdummy.Checked) || (lblc.Text == "" && chkdummy.Checked) || (lblc.Text == "Y" && (chkdummy.Checked == false)))
                        {
                            chkdummy.BackColor = System.Drawing.Color.Orange;
                        }
                    }
                    break;

                case "CHECKBOXLIST":
                    CheckBoxList chklst = (CheckBoxList)ctrl;
                    chklst.SelectedIndex = 0;
                    if (sValue != "") chklst.SelectedValue = sValue;
                    break;
            }
        }

        //retrieves value of control based on field name
        private string GetControlValue(string sFieldName)
        {
            string sValue = "";
            if (Request.Form[sFieldName] != null)
            {
                if (sFieldName == "O.ANCESTRAL_FLAG")
                {
                    sValue = Request.Form[sFieldName].ToString().Trim().Trim();
                    if (sValue == "Y")
                    {
                        sValue = "1";
                    }
                    else
                    {
                        sValue = "0";
                    }

                }
                else
                {
                    sValue = Request.Form[sFieldName].ToString().Trim().Trim();

                    // Handle date value
                    if (sValue.Length == 10 && sValue[2] == '/' && sValue[5] == '/' && sValue != "dd/mm/yyyy")
                        sValue = sValue.Substring(6) + "-" + sValue.Substring(3, 2) + "-" + sValue.Substring(0, 2);
                }
            }
            return sValue;
        }

        private HtmlButton GetHelpListButton(string sCtrlName)
        {
            string[,] arrHelpList =
            {
                {"BRANCH_CODE", "cmdBranchSearch", "cmdBranchSearch_onclick()"},
                {"NATURE_OF_BUSINESS", "cmdBusinessNatureHelp", "cmdBusinessNatureHelp_Onclick()"},
                {"INTRODUCER", "cmdClientSearch", "cmdClientSearch_onclick()"},
                {"GROUP", "cmdGroupSearch", "cmdGroupSearch_onclick()"},
                {"IFSC", "cmdDivIFSCSearch", "cmdDivIFSCSearch_onClick('IFSC')"},
                {"BANK_NAME", "cmdDivBankSearch", "cmdDivBankSearch_onClick()"},
                {"BILL_SCHEME", "cmdBillScheme", "cmdBillScheme_onclick"},
                {"FRANCHISE_CODE", "cmdSearchFranchise", "cmdSearchFranchise_onclick()"},
                {"STATEMENT_FREQUENCY", "cmdCRNSearch", "cmdSubbrokerSearchBtn_onClick()"},
                {"PAYMENT_BANK", "cmdPaymentBankBtn", "cmdPaymentBankBtn_onClick()"},
                {"FIRST_NOMINEE_BANK_CODE", "cmdFirstNomineeBankSearch", "cmdDivIFSCSearch_onClick('First')"},
                {"SECOND_NOMINEE_BANK_CODE", "cmdSecondNomineeBankSearch", "cmdDivIFSCSearch_onClick('Second')"},
                {"THIRD_NOMINEE_BANK_CODE", "cmdThirdNomineeBankSearch", "cmdDivIFSCSearch_onClick('Third')"}
            };

            HtmlButton btnHelpList = null;
            for (int i = 0; i < arrHelpList.Length / 3; i++)
            {
                if (arrHelpList[i, 0] == sCtrlName)
                {
                    btnHelpList = new HtmlButton();
                    btnHelpList.ID = arrHelpList[i, 1];
                    btnHelpList.InnerText = "...";
                    btnHelpList.Attributes.Add("name", arrHelpList[i, 1]);
                    btnHelpList.Attributes.Add("class", "InputButton");
                    btnHelpList.Attributes.Add("style", "WIDTH: 20px; HEIGHT: 20px;");
                    btnHelpList.Attributes.Add("onclick", arrHelpList[i, 2]);
                    break;
                }
            }

            arrHelpList = null;
            return btnHelpList;
        }

        //Add controls to main Panel based on output given by SP/dataset 
        private void LoadControls()
        {
            pnlMain.Controls.Clear();

            Control ctrl = null;
            Label lbl = null;
            HtmlTable tblMod = null;
            HtmlTableRow hrow = null;
            HtmlTableCell hcell = null;

            string sCtrlType = "", sFieldName = "", sMaskingType = "", sMaskDesc = "", sModificationType = "";
            int iModificationTypeCode = 0, iMaxLength = 0;

            sbMask = new StringBuilder();

            foreach (DataRow rowModType in dsData.Tables[3].Rows)
            {
                iModificationTypeCode = Convert.ToInt32(rowModType["MODIFICATION_TYPE_CODE"]);
                sModificationType = rowModType["MODIFICATION_DESCRIPTION"].ToString();
                //&& iModificationTypeCode !=  8192 
                if (iModificationTypeCode != 4096 && iModificationTypeCode != 16384)
                {
                    tblMod = new HtmlTable();
                    if (iModificationTypeCode == 8192)
                        tblMod.ID = "Signatory_tblModType" + iModificationTypeCode.ToString();
                    else
                        tblMod.ID = "tblModType" + iModificationTypeCode.ToString();

                    tblMod.Border = 1;
                    tblMod.Width = "99%";
                    tblMod.Style["BORDER"] = "black 1px solid";
                    tblMod.Style["MARGIN"] = "1px";
                    if (iModificationTypeCode != 8192)
                        tblMod.Style["display"] = "none";

                    // Add caption to the tab
                    hrow = new HtmlTableRow();
                    hrow.Attributes.Add("class", "clsTabSelected");
                    hrow.Attributes.Add("style", "font-weight:bold");

                    hcell = new HtmlTableCell();
                    hcell.ColSpan = 2;
                    hcell.InnerText = sModificationType;
                    hrow.Cells.Add(hcell);

                    hcell = new HtmlTableCell();
                    hcell.InnerText = "Old Values";
                    hrow.Cells.Add(hcell);

                    hcell = new HtmlTableCell();
                    hcell.InnerText = "New Values";
                    hrow.Cells.Add(hcell);

                    tblMod.Rows.Add(hrow);


                    foreach (DataRow row in dsData.Tables[0].Select("MODIFICATION_TYPE_CODE = " + iModificationTypeCode))
                    {
                        sFieldName = row["FIELD_NAME"].ToString().ToUpper();
                        sCtrlType = row["CONTROL_TYPE"].ToString().ToUpper();
                        iMaxLength = (row["CONTROL_MAXLENGTH"] != DBNull.Value) ? Convert.ToInt32(row["CONTROL_MAXLENGTH"]) : -1;

                        // Fill Html table
                        hrow = new HtmlTableRow();

                        // Cell 1 : Control Text
                        hcell = new HtmlTableCell();
                        hcell.Width = "20%";
                        hcell.InnerText = row["CONTROL_TEXT"].ToString();
                        hcell.ID = "LBL_" + sFieldName;
                        hrow.Cells.Add(hcell);

                        // Cell 2 : Mandatory Field
                        hcell = new HtmlTableCell();
                        hcell.Width = "3%";
                        hcell.Align = "center";
                        if (row["IS_MANDATORY"].ToString() == "M")
                        {
                            hcell.InnerHtml = "<span style='color:red;font-weight:bold' id='" + "SPAN_" + sFieldName + "'>*</span>";
                        }
                        hrow.Cells.Add(hcell);

                        // Cell 3 : Old Value
                        lbl = new Label();
                        lbl.ID = "OLD_" + sFieldName;
                        hcell = new HtmlTableCell();
                        hcell.Width = "35%";
                        hcell.Controls.Add(lbl);
                        hrow.Cells.Add(hcell);

                        // Cell 4 : New Value
                        ctrl = GetControl(sCtrlType, iMaxLength);
                        ctrl.ID = sFieldName;
                        hcell = new HtmlTableCell();
                        hcell.Controls.Add(ctrl);

                        if (sCtrlType.ToUpper() == "CHECKBOX")
                        {
                            // Create dummy checkbox for retriving value in html
                            Control dummyctrl = GetControl(sCtrlType, iMaxLength);
                            dummyctrl.ID = "DUMMY_" + sFieldName;
                            ((CheckBox)dummyctrl).Attributes.Add("onclick", "fnCheckBoxSelection('" + sFieldName + "',this.checked)");
                            hcell.Controls.Add(dummyctrl);
                        }

                        // Add helplist
                        HtmlButton btnHelpList = GetHelpListButton(ctrl.ID.Substring(2));
                        if (btnHelpList != null)
                        {
                            // Add space
                            lbl = new Label();
                            lbl.Text = " ";
                            hcell.Controls.Add(lbl);

                            // Add helplist button
                            hcell.Controls.Add(btnHelpList);

                            if (ctrl.ID == "B.BRANCH_CODE")
                            {
                                lbl = new Label();
                                lbl.Text = " ";
                                hcell.Controls.Add(lbl);

                                TextBox txt = new TextBox();
                                txt.ID = "B.BRANCH_NAME";
                                txt.Width = new Unit("136px");
                                hcell.Controls.Add(txt);
                            }
                        }
                        hrow.Cells.Add(hcell);

                        // Add row in modification table
                        tblMod.Rows.Add(hrow);

                        // Create masking code and add it in Page_PreRender event
                        sMaskingType = row["MASKING_TYPE"].ToString().Trim();
                        if (sMaskingType != "" && sCtrlType.ToUpper() == "TEXTBOX")
                        {
                            TextBox txt = (TextBox)ctrl;
                            if (sMaskingType.ToUpper() == "DATE")
                            {
                                lbl.Text = txt.Text = "dd/mm/yyyy";
                                txt.MaxLength = 10;
                                sbMask.Append("document.getElementById('" + sFieldName + "').onkeypress = new Function('date_onkeydown();');" + Environment.NewLine);
                            }
                            else
                            {
                                switch (sMaskingType.ToUpper())
                                {
                                    case "PAN": sMaskDesc = "new Function (\"eventHandler('PAN','');\")"; break;
                                    case "NUMBER": sMaskDesc = "new Function (\"eventHandler('NUMBER','');\")"; break;
                                    case "STRING": sMaskDesc = "new Function (\"eventHandler('STRING','\" + getGenericMask('OTHER') + \"');\")"; break;
                                    case "PHONE": sMaskDesc = "new Function (\"eventHandler('PHONE','\" + getGenericMask('" + sMaskingType + "') + \"');\")"; break;
                                    case "EMAIL": sMaskDesc = "new Function (\"eventHandler('EMAIL','\" + getGenericMask('" + sMaskingType + "') + \"');\")"; break;
                                    case "REFERENCE": sMaskDesc = "new Function (\"eventHandler('NUMBER','\" + getGenericMask('" + sMaskingType + "') + \"');\")"; break;
                                    default: sMaskDesc = "new Function (\"eventHandler('STRING','\" + getGenericMask('" + sMaskingType + "') + \"');\")"; break;
                                }
                                sbMask.Append("document.getElementById('" + sFieldName + "').onkeypress = " + sMaskDesc + ";" + Environment.NewLine);
                            }
                            txt.Attributes.Add("MaskType", sMaskingType);
                        }
                    }
                    if (iModificationTypeCode == 8192)
                        pnlHolderAuthFlag.Controls.Add(tblMod);
                    else
                        pnlMain.Controls.Add(tblMod);
                }
            }
        }

        //Populate Control values for special types like combo, checklist etc
        private void FillForm()
        {
            txtClientId.Text = hdnClientId.Value;
            string sColName = "", sFieldName = "", sValue = "", sMaskingType = "";

            // Fill static data for controls from table 0
            foreach (DataRow row in dsData.Tables[0].Rows)
            {
                sFieldName = row["FIELD_NAME"].ToString().ToUpper();
                sColName = row["FIELD_NAME"].ToString().ToUpper().Substring(2);

                switch (sColName)
                {
                    case "OCCUPATION_CODE": FillOccupationCode(sFieldName); break;
                    case "FINANCIAL_STATUS": FillFinancialStatus(sFieldName); break;
                    case "SECOND_HOLDER_FINANCIAL_STATUS": FillFinancialStatus(sFieldName); break;
                    case "THIRD_HOLDER_FINANCIAL_STATUS": FillFinancialStatus(sFieldName); break;

                    case "BANK_ACCT_TYPE": FillBankAccountTypes(sFieldName); break;
                    case "STATEMENT_FREQUENCY": FillStatementFrequency(sFieldName); break;
                    case "NOMINEE_GUARDIAN_RELATION": FillNomineeGuardianRelation(sFieldName); break;
                    case "CHARGE_BANK_ACCOUNT_TYPE": FillChargeBankAccountType(sFieldName); break;
                    case "DOCUMENTS_RECEIVED": FillDocumentsReceived(sFieldName); break;
                    case "SPECIAL_ACCT_REMARK": FillSpecialAccounts(sFieldName); break;

                    case "FIRST_HOLDER_AADHAAR_REASON": FillHolderReasonCode(sFieldName); break;
                    case "SECOND_HOLDER_AADHAAR_REASON": FillHolderReasonCode(sFieldName); break;
                    case "THIRD_HOLDER_AADHAAR_REASON": FillHolderReasonCode(sFieldName); break;

                    case "GENDER":
                    case "SECOND_HOLDER_GENDER":
                    case "THIRD_HOLDER_GENDER":
                    case "ADDRESS_PREFERENCE":
                    case "PAYMENT_MODE":
                    case "IS_COMPRESSED_MAIL":
                    case "REPORT_FORMAT":
                    case "ADDRESS_PREF_FLAG":
                    case "NOMINEE_GUARDIAN_INDICATOR": FillStaticListControls(sFieldName); break;
                    case "FIRST_HOLDER_NAME_CHANGE_REASON_CODE": FillStaticListControls(sFieldName); break;
                    case "SECOND_HOLDER_NAME_CHANGE_REASON_CODE": FillStaticListControls(sFieldName); break;
                    case "THIRD_HOLDER_NAME_CHANGE_REASON_CODE": FillStaticListControls(sFieldName); break;

                    case "FIRST_NOMINEE_BANK_ACCT_TYPE": FillBankAccountTypes(sFieldName); break;
                    case "THIRD_NOMINEE_BANK_ACCT_TYPE": FillBankAccountTypes(sFieldName); break;
                    case "SECOND_NOMINEE_BANK_ACCT_TYPE": FillBankAccountTypes(sFieldName); break;
                    case "FIRST_NOMINEE_RELATIONSHIP_CODE": FillNomineeGuardianRelation(sFieldName); break;
                    case "SECOND_NOMINEE_RELATIONSHIP_CODE": FillNomineeGuardianRelation(sFieldName); break;
                    case "THIRD_NOMINEE_RELATIONSHIP_CODE": FillNomineeGuardianRelation(sFieldName); break;
                    case "BSDA_FLAG": FillBSDAFlag(sFieldName); break;
                    case "FOREIGN_STATE": FillForeignState(sFieldName); break;

                    case "RELATIONSHIP_CODE": FillNomineeGuardianRelation(sFieldName); break;
                    case "GROUP_NAME": FillGroupName(sFieldName); break;
                    case "FIRST_HOLDER_REL_CODE_FOR_MOBILE_NO": FillAddtionalEmailMobileRelation(sFieldName); break;
                    case "SECOND_HOLDER_REL_CODE_FOR_MOBILE_NO": FillAddtionalEmailMobileRelation(sFieldName); break;
                    case "THIRD_HOLDER_REL_CODE_FOR_MOBILE_NO": FillAddtionalEmailMobileRelation(sFieldName); break;
                    case "FIRST_HOLDER_REL_CODE_FOR_EMAIL": FillAddtionalEmailMobileRelation(sFieldName); break;
                    case "SECOND_HOLDER_REL_CODE_FOR_EMAIL": FillAddtionalEmailMobileRelation(sFieldName); break;
                    case "THIRD_HOLDER_REL_CODE_FOR_EMAIL": FillAddtionalEmailMobileRelation(sFieldName); break;
                    case "STATEMENT_FREQ_CODE": FllStatementFrequency(sFieldName); break;
                    case "BENEFICIARY_TYPE_CODE":
                        outXmlForBeneficiaryAcctTypes();
                        TextBox txt = (TextBox)pnlMain.FindControl(sFieldName);
                        txt.Attributes.Add("onchange", "new Function(\"lstAccntType_onchange();\")");
                        break;

                }
            }

            // Assign old values from table 1
            if (dsData.Tables[1].Rows[0][0].ToString() != "NOCOLS")
            {
                foreach (DataColumn col in dsData.Tables[1].Columns)
                {
                    sMaskingType = dsData.Tables[0].Select("FIELD_NAME = '" + col.ColumnName + "'")[0]["MASKING_TYPE"].ToString();

                    // fill value in old control
                    sFieldName = "OLD_" + col.ColumnName;
                    sValue = dsData.Tables[1].Rows[0][col.ColumnName].ToString();
                    FillControlValue(sFieldName, sValue, sMaskingType);

                    // fill value in new control
                    sFieldName = col.ColumnName;
                    FillControlValue(sFieldName, sValue, sMaskingType);
                }
            }

            // Assign new values from table 2
            if (dsData.Tables[2].Columns[0].ColumnName == "MODIFICATION_REQUEST_ID") // new entry
            {
                FillControlValue(sFieldName, "", sMaskingType);
                foreach (DataRow row in dsData.Tables[2].Rows)
                {
                    sMaskingType = dsData.Tables[0].Select("FIELD_NAME = '" + row["FIELD_NAME"].ToString().ToUpper() + "'")[0]["MASKING_TYPE"].ToString();
                    sFieldName = row["FIELD_NAME"].ToString().ToUpper();
                    sValue = row["MODIFIED_VALUE"].ToString();
                    FillControlValue(sFieldName, sValue, sMaskingType);
                }
            }

            // Assign value to header fields from table 4
            foreach (DataRow row in dsData.Tables[4].Rows)
            {
                string FirstHolderName = string.Empty, SecondHolderName = string.Empty, ThirdHolderName = string.Empty;
                FirstHolderName = row["FIRST_HOLDER_NAME"].ToString().Trim() + " (" + row["FIRST_HOLDER_PAN"].ToString().Trim() + ")";
                if (row["SECOND_HOLDER_NAME"].ToString().Trim() != "")
                    SecondHolderName = row["SECOND_HOLDER_NAME"].ToString().Trim() + " (" + row["SECOND_HOLDER_PAN"].ToString().Trim() + ")";
                if (row["THIRD_HOLDER_NAME"].ToString().Trim() != "")
                    ThirdHolderName = row["THIRD_HOLDER_NAME"].ToString().Trim() + " (" + row["THIRD_HOLDER_PAN"].ToString().Trim() + ")";

                tdShortName.InnerText = row["SHORT_NAME"].ToString().Trim();
                hdnAcctId.Value = row["ACCT_ID"].ToString().Trim();
                tdStatus.InnerText = row["BENEFICIARY_STATUS"].ToString().Trim();
                tdHolder1.InnerText = FirstHolderName;
                tdHolder2.InnerText = SecondHolderName;
                tdHolder3.InnerText = ThirdHolderName;
                tdTypeSubtype.InnerText = row["BENEFICIARY_TYPE"].ToString().Trim() + " / " + row["BENEFICIARY_SUBTYPE"].ToString().Trim();
                tdCategory.InnerText = row["BENEFICIARY_CATEGORY"].ToString().Trim();
                tdACOpenDate.InnerText = row["AC_OPEN_DATE"].ToString().Trim();
                ddlReasonCode.SelectedValue = row["MODIFICATION_REASON_CODE"].ToString().Trim();
                //txtReceiptDate.Value = row["DATE_OF_RECEIPT"].ToString().Trim();

                if (Convert.ToString(row["DATE_OF_RECEIPT"]).Trim() != "")
                {
                    // txtReceiptDate.Value = Convert.ToString(row["DATE_OF_RECEIPT"].ToString("dd/MM/yyyy")).Trim();

                    txtReceiptDate.Value = System.DateTime.Parse(row["DATE_OF_RECEIPT"].ToString()).ToString("dd/MM/yyyy");
                }
                else
                {
                    ///change by navnath to set entered reiept date when "DATE_OF_RECEIPT" is null

                    if (Convert.ToString(row["DATE_OF_RECEIPT"]).Trim() == "")
                        //if(System.DateTime.Parse(row["DATE_OF_RECEIPT"].ToString()).ToString() == "")
                        txtReceiptDate.Value = txtReceiptDate.Value;
                    else
                        txtReceiptDate.Value = "dd/mm/yyyy";
                }
            }

            ArrayList POADetailsInSession = null;
            POADetailsInSession = (System.Collections.ArrayList)Session["POADetails"];
            if (POADetailsInSession == null || POADetailsInSession.Count == 0)
            {
                CreatePOAMappingObjectArray(dsData.Tables[5]);
            }
            FillPOAMappingDetails();


            ArrayList CoparcenerInSession = null;
            CoparcenerInSession = (System.Collections.ArrayList)Session["Coparceners"];
            if (hdnBENEFICIARY_TYPE_CODE.Value == "16")
            {
                if (dsData.Tables.Count == 8)
                {
                    if (CoparcenerInSession == null || CoparcenerInSession.Count == 0)
                    {

                        CreateCoparcenerObjectArray(dsData.Tables[7]);
                    }

                    FillCoparcenerDetails();
                }
            }
            if (hdnBENEFICIARY_TYPE_CODE.Value == "")
            {
                if (hdnMode.Value == "VIEW" || hdnMode.Value == "MODIFY")
                {
                    if (dsData.Tables.Count == 8)
                    {
                        if (CoparcenerInSession == null || CoparcenerInSession.Count == 0)
                        {

                            CreateCoparcenerObjectArray(dsData.Tables[7]);
                        }

                        FillCoparcenerDetails();
                    }
                }
            }

            ArrayList SignatoriesInSession = null;
            SignatoriesInSession = (System.Collections.ArrayList)Session["Signatories"];
            if (SignatoriesInSession == null || SignatoriesInSession.Count == 0)
            {
                CreateSignatoryObjectArray(dsData.Tables[6]);
            }

            FillSignatoryDetails();
            //Added by chandni for COPARCENER DETAILS




            //End
        }

        private void CreatePOAMappingObjectArray(DataTable dtPOADetails)
        {
            //POA Details
            System.IFormatProvider format = new System.Globalization.CultureInfo("en-US", true);
            foreach (DataRow row in dtPOADetails.Rows)
            {
                POA oPOA = new POA();
                if (row["CLIENT_ID"] != System.DBNull.Value)
                {
                    oPOA.ClientID = System.Int32.Parse(row["CLIENT_ID"].ToString());
                }
                oPOA.AcctId = System.Int32.Parse(row["ACCT_ID"].ToString());

                if (row["POA_CREATION_DATE"] != System.DBNull.Value)
                    oPOA.CreationDate = DateTime.Parse(row["POA_CREATION_DATE"].ToString(), format);
                else
                    oPOA.CreationDate = DateTime.MinValue;

                if (row["POA_DEACTIVATION_DATE"] != System.DBNull.Value)
                    oPOA.DeactivationDate = DateTime.Parse(row["POA_DEACTIVATION_DATE"].ToString(), format);
                else
                    oPOA.DeactivationDate = DateTime.MinValue;

                oPOA.HolderIndicator = System.Int32.Parse(row["HOLDER_INDICATOR"].ToString());
                oPOA.POAID = System.Int32.Parse(row["POA_ID"].ToString());
                oPOA.POAType = row["POA_TYPE"].ToString();
                if (row["REMARKS"] != System.DBNull.Value)
                    oPOA.Remarks = row["REMARKS"].ToString();
                else
                    oPOA.Remarks = "";

                POADetails.Add(oPOA);
            }

        }
        private void FillPOAMappingDetails()
        {
            int sRefNo = 0;
            foreach (POA oPOAEle in POADetails)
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

                if (1 == 2)//(oAcct.SignatoriesLocked)
                {
                    bool SecHldrFlag = false;
                    bool TrdHldrFlag = false;

                    if (tdHolder2.InnerText.Trim() != "")
                        SecHldrFlag = true;

                    if (tdHolder3.InnerText.Trim() != "")
                        TrdHldrFlag = true;

                    if (SecHldrFlag == true && TrdHldrFlag == true)
                    {
                        if (oPOAEle.HolderIndicator == 1)
                            newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";
                        else if (oPOAEle.HolderIndicator == 2)
                            newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";
                        else
                            newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' >2nd Holder</option><option value='3' selected>3rd Holder</option></select>";


                    }
                    else if (SecHldrFlag == true && TrdHldrFlag == false)
                    {
                        if (oPOAEle.HolderIndicator == 1)
                            newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected >1st Holder</option><option value='2' >2nd Holder</option></select>";
                        else
                            newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option></select>";

                    }
                    else
                    {
                        if (oPOAEle.HolderIndicator == 1)
                            newCell0.InnerHtml = "<select name='lstHolderNo' disabled='true' id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected>1st Holder</option></select>";

                    }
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
                        newCell3.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' onblur='CheckDate(this)' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.CreationDate.ToString("dd/MM/yyyy") + "'>";
                    else
                        newCell3.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' onblur='CheckDate(this)' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>";

                    newRow.Cells.Add(newCell3);

                    if (oPOAEle.DeactivationDate != DateTime.MinValue)
                        newCell4.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' onblur='CheckDate(this)' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.DeactivationDate.ToString("dd/MM/yyyy") + "' >";
                    else
                        newCell4.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' onblur='CheckDate(this)' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >";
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
                    bool SecHldrFlag = false;
                    bool TrdHldrFlag = false;

                    if (tdHolder2.InnerText.Trim() != "")
                        SecHldrFlag = true;

                    if (tdHolder3.InnerText.Trim() != "")
                        TrdHldrFlag = true;

                    if (SecHldrFlag == true && TrdHldrFlag == true)
                    {
                        if (oPOAEle.HolderIndicator == 1)
                            newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>";
                        else if (oPOAEle.HolderIndicator == 2)
                            newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option></select>";
                        else
                            newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0'>--Select--</option><option value='1'>1st Holder</option><option value='2' >2nd Holder</option><option value='3' selected>3rd Holder</option></select>";


                    }
                    else if (SecHldrFlag == true && TrdHldrFlag == false)
                    {
                        if (oPOAEle.HolderIndicator == 1)
                            newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected >1st Holder</option><option value='2' >2nd Holder</option></select>";
                        else
                            newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0' >--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option></select>";

                    }
                    else
                    {
                        if (oPOAEle.HolderIndicator == 1)
                            newCell0.InnerHtml = "<select name='lstHolderNo'  id='lstHolderNo'><option value='0' >--Select--</option><option value='1' selected>1st Holder</option></select>";

                    }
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
                        newCell3.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' onblur='CheckDate(this)' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.CreationDate.ToString("dd/MM/yyyy") + "'>";
                    else
                        newCell3.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' onblur='CheckDate(this)' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>";

                    newRow.Cells.Add(newCell3);

                    if (oPOAEle.DeactivationDate != DateTime.MinValue)
                        newCell4.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' onblur='CheckDate(this)' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + oPOAEle.DeactivationDate.ToString("dd/MM/yyyy") + "' >";
                    else
                        newCell4.InnerHtml = "<INPUT  MaxLength='10'  onkeydown='date_onkeydown()' onblur='CheckDate(this)' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >";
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


        private void CreateSignatoryObjectArray(DataTable dtSignatorydetails)
        {
            System.IFormatProvider format = new System.Globalization.CultureInfo("en-US", true);
            foreach (DataRow row in dtSignatorydetails.Rows)
            {
                Signatory oSignatory = new Signatory();
                if (row["CLIENT_ID"] != System.DBNull.Value)
                {
                    oSignatory.ClientID = System.Int32.Parse(row["CLIENT_ID"].ToString());
                }
                if (row["SIGNATORY_NO"] != System.DBNull.Value)
                    oSignatory.Number = System.Int32.Parse(row["SIGNATORY_NO"].ToString());
                if (row["SIGNATORY_INDICATOR"] != System.DBNull.Value)
                    oSignatory.Indicator = System.Int32.Parse(row["SIGNATORY_INDICATOR"].ToString());
                oSignatory.Name = row["SIGNATORY_NAME"].ToString();
                oSignatory.Reference = row["REFERENCE"].ToString();
                if (row["SIGNATORY_ID"] != System.DBNull.Value)
                    oSignatory.SignatoryId = Int64.Parse(row["SIGNATORY_ID"].ToString());
                else
                    oSignatory.SignatoryId = -1;

                this.Signatories.Add(oSignatory);
            }
        }
        private void FillSignatoryDetails()
        {
            foreach (Signatory oSignatory in Signatories)
            {
                int sSigRefNo = 0;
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


                if (1 == 2)//(oAcct.SignatoriesLocked)
                {

                    ///newCell2.Disabled = true ;
                    ///newCell1.Disabled = true ;					
                    ///newCell3.Disabled = true ;

                    newCell0.InnerHtml = "<INPUT enabled='false' readOnly id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + (oSignatory.SignatoryId != -1 ? oSignatory.SignatoryId.ToString() : "") + "' >";
                    //newCell0.InnerHtml += "&nbsp; <INPUT class='inputButton' id='cmdSignatoryHelpList' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick()' type='button' value='S' name='cmdSignatoryHelpList'>";
                    newRow.Cells.Add(newCell0);
                    newCell1.InnerHtml = "<INPUT  id='txtSignatoryName' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.Name.Replace(",", ";") + "'>";
                    newRow.Cells.Add(newCell1);
                    string strIndicator = "";

                    switch (oSignatory.Indicator)
                    {
                        case 1:
                            strIndicator = "1st Holder";
                            break;
                        case 2:
                            strIndicator = "2nd Holder";
                            break;
                        case 3:
                            strIndicator = "3rd Holder";
                            break;
                        case 11:
                            strIndicator = "1st Holder Authorised signaroty";
                            break;
                        case 12:
                            strIndicator = "2nd Holder Authorised signaroty ";
                            break;
                        case 13:
                            strIndicator = "3rd Holder Authorised signaroty";
                            break;
                    }
                    this.tblSignatories.Rows.Add(newRow);
                    string rowId = newRow.UniqueID;
                    newRow.ID = rowId;
                    newCell2.InnerHtml = "<INPUT enabled='false' readOnly class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' name='txtCategoryText' value = '" + strIndicator + "'>"
                        + "<INPUT  enabled='false'  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '" + oSignatory.Indicator + "' >";

                    newRow.Cells.Add(newCell2);

                    newCell4.InnerHtml = "<INPUT MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSigReference'  class='inputText'  name= 'txtSigReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference.Replace(",", ";") + "' >";
                    newRow.Cells.Add(newCell4);

                    newCell3.InnerHtml = "<INPUT  disabled ='true'  readOnly class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' type='button' value='-' name='cmdRemoveSignatory'>";
                    newRow.Cells.Add(newCell3);

                }
                else
                {
                    newCell0.InnerHtml = "<INPUT MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' id='txtReference" + sSigRefNo + "'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + (oSignatory.SignatoryId != -1 ? oSignatory.SignatoryId.ToString() : "") + "' >";
                    newCell0.InnerHtml += "&nbsp; <INPUT class='inputButton' id='cmdSignatoryHelpList" + sSigRefNo + "' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick(" + sSigRefNo + ")' type='button' value='S' name='cmdSignatoryHelpList'>";

                    newRow.Cells.Add(newCell0);

                    newCell1.InnerHtml = "<INPUT MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryName" + sSigRefNo + "' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.Name.Replace(",", ";") + "'>";
                    newRow.Cells.Add(newCell1);
                    string strIndicator = "";

                    switch (oSignatory.Indicator)
                    {
                        case 1:
                            strIndicator = "1st Holder";
                            break;
                        case 2:
                            strIndicator = "2nd Holder";
                            break;
                        case 3:
                            strIndicator = "3rd Holder";
                            break;
                        case 11:
                            strIndicator = "1st Holder Authorised signaroty";
                            break;
                        case 12:
                            strIndicator = "2nd Holder Authorised signaroty ";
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
        }
        //Added by chandni for CoparcenerDetails
        private void CreateCoparcenerObjectArray(DataTable dtCoparcenerdetails)
        {
            System.IFormatProvider format = new System.Globalization.CultureInfo("en-US", true);
            foreach (DataRow row in dtCoparcenerdetails.Rows)
            {
                eDPBOS.NSDL.Components.Coparcener oCoparcener = new eDPBOS.NSDL.Components.Coparcener();
                if (row["CLIENT_ID"] != System.DBNull.Value)
                {
                    oCoparcener.ClientID = System.Int32.Parse(row["CLIENT_ID"].ToString());
                }

                oCoparcener.CoparcenerName = row["COPARCENER_MEMBER_NAME"].ToString();
                oCoparcener.RelationWithKarta = row["RELATION_WITH_KARTA"].ToString();

                if (row["IF_COPARCENER_MEMBER"] != System.DBNull.Value)
                    oCoparcener.CoparorMember = System.Int32.Parse(row["IF_COPARCENER_MEMBER"].ToString());

                if (row["GENDER"] != System.DBNull.Value)
                    oCoparcener.Gender = System.Int32.Parse(row["GENDER"].ToString());

                if (Convert.ToString(row["DOB"]).Trim() != "")
                {
                    oCoparcener.DOB = Convert.ToDateTime(row["DOB"]);
                }


                if (row["APPOINT_KARTA"] != System.DBNull.Value)
                    oCoparcener.AppointKarta = System.Int32.Parse(row["APPOINT_KARTA"].ToString());



                if (oCoparcener.AppointKarta == 1)
                {
                    oCoparcener.PANKarta = row["KARTA_PAN"].ToString();
                    oCoparcener.AadharKarta = row["KARTA_AADHAAR"].ToString();
                    oCoparcener.FatHusKarta = row["KARTA_FATH_HUSB_NAME"].ToString();
                    if (row["CHANGE_KARTA_REASON"] != System.DBNull.Value)
                        oCoparcener.ChangeReasonKarta = System.Int32.Parse(row["CHANGE_KARTA_REASON"].ToString());
                    //KN 
                    if (Convert.ToString(row["KARTA_DOB"]).Trim() != "")
                        oCoparcener.Date_of_birthKarta = Convert.ToDateTime(row["KARTA_DOB"]);
                    else
                        oCoparcener.Date_of_birthKarta = DateTime.MinValue;
                    oCoparcener.VIDKarta= row["KARTA_VID"].ToString();
                    oCoparcener.adhar_vault_no_Karta= row["KARTA_AADHAR_VAULT_NO"].ToString();
                    //if (row["KARTA_GENDER"].ToString() == "1")
                    //    oCoparcener.Gender_of_Karta = "M";
                    //if (row["KARTA_GENDER"].ToString() == "2")
                    //    oCoparcener.Gender_of_Karta = "F";
                    if (row["KARTA_GENDER"] != System.DBNull.Value)
                        oCoparcener.Gender_of_Karta = (row["KARTA_GENDER"].ToString());
                }

                txtPANKarta.Text = row["KARTA_PAN"].ToString();
                txtAadharKarta.Text = row["KARTA_AADHAAR"].ToString();
                txtFat_Hus_Karta.Text = row["KARTA_FATH_HUSB_NAME"].ToString();
                if (row["CHANGE_KARTA_REASON"] != System.DBNull.Value)
                    ddlChangeKarta.SelectedValue = row["CHANGE_KARTA_REASON"].ToString();
                // KN 
                if (Convert.ToString(row["KARTA_DOB"]).Trim() != "")
                    this.txtdateOfBirthOfKarta.Value = System.DateTime.Parse(row["KARTA_DOB"].ToString()).ToString("dd/MM/yyyy");
                else
                    this.txtdateOfBirthOfKarta.Value = "dd/mm/yyyy";
                txtKartaVID.Text = row["KARTA_VID"].ToString();
                txtAdharVaultRefNo_Of_Karta.Text = row["KARTA_AADHAR_VAULT_NO"].ToString();
                if (row["KARTA_GENDER"].ToString() == "1" || row["KARTA_GENDER"].ToString() == "M")
                    optMaleKarta.Checked = true;
                if (row["KARTA_GENDER"].ToString() == "2" || row["KARTA_GENDER"].ToString() == "F")
                    optFemaleKarta.Checked = true;


                this.Coparceners.Add(oCoparcener);
            }
        }

        private void FillCoparcenerDetails()
        {
            int sRefNo = 0;
            //kajal
            foreach (eDPBOS.NSDL.Components.Coparcener oCoparcenerEle in Coparceners)
            {

                if (this.hdnCorpRefNo.Value != "")
                {
                    sRefNo = int.Parse(this.hdnCorpRefNo.Value);
                }
                sRefNo = (sRefNo * 1) + 1;

                this.hdnCorpRefNo.Value = sRefNo.ToString();

                System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();

                System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();

                System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();

                if (1 == 2)// if (oAcct.SignatoriesLocked)
                {
                    cmdAddCoparcener.Disabled = true;

                    newCell0.InnerHtml = "<input  MaxLength='45' readOnly onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' onblur='ValidateCoparecenerName(this)' class = 'inputText' id='txtCoparcenerName' name = 'txtCoparcenerName' style='WIDTH: 250px; HEIGHT: 20px' type='text' size='19' value = '" + oCoparcenerEle.CoparcenerName + "'>";
                    newRow.Cells.Add(newCell0);

                    if (oCoparcenerEle.Gender == 1)
                        newCell1.InnerHtml = "<select name='lstGender' disabled='true' id='lstGender'><option value='1' selected >Male</option><option value='2' >Female</option></select>";
                    else if (oCoparcenerEle.Gender == 2)
                        newCell1.InnerHtml = "<select name='lstGender' disabled='true' id='lstGender'><option value='1' >Male</option><option value='2' selected>Female</option></select>";
                    newRow.Cells.Add(newCell1);

                    if (oCoparcenerEle.DOB != DateTime.MinValue)
                        newCell2.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' onblur='CheckInputDate(this)' class = 'inputText' id='txtDOB' name = 'txtDOB' style='WIDTH: 100px; HEIGHT: 20px' type='text' size='15' value = '" + oCoparcenerEle.DOB.ToString("dd/MM/yyyy") + "'>";
                    else
                        newCell2.InnerHtml = "<INPUT  MaxLength='10' readOnly onkeydown='date_onkeydown()' onblur='CheckInputDate(this)' class = 'inputText' id='txtDOB' name = 'txtDOB' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='15' value = 'dd/mm/yyyy'>";
                    newRow.Cells.Add(newCell2);

                    newCell3.InnerHtml = "<input  MaxLength='45' readOnly onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' onblur='ValidateCoparecenerName(this)'  class = 'inputText' id='txtRelationWithKarta' name = 'txtRelationWithKarta' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='25' value = '" + oCoparcenerEle.RelationWithKarta + "'>";
                    newRow.Cells.Add(newCell3);

                    if (oCoparcenerEle.CoparorMember == 1)
                        newCell4.InnerHtml = "<select name='lsCoparorMember' disabled='true' id='lsCoparorMember' style='WIDTH: 100px; HEIGHT: 20px'><option value='1' selected >Coparcener</option><option value='2' >Member</option></select>";
                    else if (oCoparcenerEle.CoparorMember == 2)
                        newCell4.InnerHtml = "<select name='lsCoparorMember' disabled='true' id='lsCoparorMember' style='WIDTH: 100px; HEIGHT: 20px'><option value='1' >Coparcener</option><option value='2' selected>Member</option></select>";
                    newRow.Cells.Add(newCell4);

                    //if (oCoparcenerEle.AppointKarta == 1)
                    //    newCell5.InnerHtml = "<input id='rdlAppointAsKarta' selected tabindex= '18'  type= 'radio' name='rdlAppointAsKarta' value=1 >";
                    //else
                    //    newCell5.InnerHtml = "<input id='rdlAppointAsKarta' tabindex= '18'  type= 'radio' name='rdlAppointAsKarta' value=0 >";
                    //newRow.Cells.Add(newCell5);

                    if (oCoparcenerEle.AppointKarta == 1)
                        newCell5.InnerHtml = "<select name='lsAppointAsKarta' onchange='AppointAsKarta(this," + sRefNo + ")'  id='lsAppointAsKarta' style='WIDTH: 100px; HEIGHT: 20px'><option value='0' >No</option><option value='1' selected >Yes</option></select>";
                    else
                        newCell5.InnerHtml = "<select name='lsAppointAsKarta' onchange='AppointAsKarta(this," + sRefNo + ")'  id='lsAppointAsKarta' style='WIDTH: 100px; HEIGHT: 20px'><option value='0' selected >No</option><option value='1' >Yes</option></select>";
                    newRow.Cells.Add(newCell5);

                    this.tblCoparcener.Rows.Add(newRow);
                    string rowId = newRow.UniqueID;
                    newRow.ID = rowId;
                    newCell6.InnerHtml = "<INPUT class='inputButton' disabled='true' id='cmdRemoveCoparcener' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveCoparcener_onClick(" + rowId + ")' type='button' value='-' name='cmdRemoveCoparcener'>";
                    newRow.Cells.Add(newCell6);
                }
                else
                {
                    newCell0.InnerHtml = "<input  MaxLength='45'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' onblur='ValidateCoparecenerName(this)' class = 'inputText' id='txtCoparcenerName' name = 'txtCoparcenerName' style='WIDTH: 250px; HEIGHT: 20px' type='text' size='19' value = '" + oCoparcenerEle.CoparcenerName + "'>";
                    newRow.Cells.Add(newCell0);

                    if (oCoparcenerEle.Gender == 1)
                        newCell1.InnerHtml = "<select name='lstGender' id='lstGender'><option value='1' selected >Male</option><option value='2' >Female</option></select>";
                    else if (oCoparcenerEle.Gender == 2)
                        newCell1.InnerHtml = "<select name='lstGender' id='lstGender'><option value='1' >Male</option><option value='2' selected>Female</option></select>";
                    newRow.Cells.Add(newCell1);

                    if (oCoparcenerEle.DOB != DateTime.MinValue)
                        newCell2.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' onblur='CheckInputDate(this)' class = 'inputText' id='txtDOB' name = 'txtDOB' style='WIDTH: 100px; HEIGHT: 20px' type='text' size='15' value = '" + oCoparcenerEle.DOB.ToString("dd/MM/yyyy") + "'>";
                    else
                        newCell2.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' onblur='CheckInputDate(this)' class = 'inputText' id='txtDOB' name = 'txtDOB' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='15' value = 'dd/mm/yyyy'>";
                    newRow.Cells.Add(newCell2);

                    newCell3.InnerHtml = "<input  MaxLength='45'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' onblur='ValidateCoparecenerName(this)' class = 'inputText' id='txtRelationWithKarta' name = 'txtRelationWithKarta' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='25' value = '" + oCoparcenerEle.RelationWithKarta + "'>";
                    newRow.Cells.Add(newCell3);

                    if (oCoparcenerEle.CoparorMember == 1)
                        newCell4.InnerHtml = "<select name='lsCoparorMember' id='lsCoparorMember' style='WIDTH: 100px; HEIGHT: 20px'><option value='1' selected >Coparcener</option><option value='2' >Member</option></select>";
                    else if (oCoparcenerEle.CoparorMember == 2)
                        newCell4.InnerHtml = "<select name='lsCoparorMember' id='lsCoparorMember' style='WIDTH: 100px; HEIGHT: 20px'><option value='1' >Coparcener</option><option value='2' selected>Member</option></select>";
                    newRow.Cells.Add(newCell4);

                    //if (oCoparcenerEle.AppointKarta == 1)
                    //    newCell5.InnerHtml = "<input id='rdlAppointAsKarta' selected tabindex= '18'  type= 'radio' name='rdlAppointAsKarta' value=1 >";
                    //else
                    //    newCell5.InnerHtml = "<input id='rdlAppointAsKarta' tabindex= '18'  type= 'radio' name='rdlAppointAsKarta' value=0 >";
                    //newRow.Cells.Add(newCell5);

                    if (oCoparcenerEle.AppointKarta == 1)
                        newCell5.InnerHtml = "<select name='lsAppointAsKarta' onchange='AppointAsKarta(this," + sRefNo + ")' id='lsAppointAsKarta' style='WIDTH: 100px; HEIGHT: 20px'><option value='0' >No</option><option value='1' selected >Yes</option></select>";
                    else
                        newCell5.InnerHtml = "<select name='lsAppointAsKarta' onchange='AppointAsKarta(this," + sRefNo + ")' id='lsAppointAsKarta' style='WIDTH: 100px; HEIGHT: 20px'><option value='0' selected >No</option><option value='1' >Yes</option></select>";
                    newRow.Cells.Add(newCell5);

                    this.tblCoparcener.Rows.Add(newRow);
                    string rowId = newRow.UniqueID;
                    newRow.ID = rowId;
                    newCell6.InnerHtml = "<INPUT class='inputButton'  id='cmdRemoveCoparcener' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveCoparcener_onClick(" + rowId + ")' type='button' value='-' name='cmdRemoveCoparcener'>";
                    newRow.Cells.Add(newCell6);
                }

            }

        }

        //End
        private void outXmlForBeneficiaryAcctTypes()
        {
            string script = "";
            script += "<xml id='XMLAccntTypesDetails'>";
            script += oAM.GetBeneficiaryAccountTypesDetailsXML("00");
            script += "</xml>";
            this.RegisterClientScriptBlock("xml", script);
        }

        private void FillOccupationCode(string ctrlname)
        {
            Control ctrl = pnlMain.FindControl(ctrlname);
            DropDownList lstOccupation = (DropDownList)ctrl;
            lstOccupation.Items.Clear();
            NameValueCollection oOccupations = oAM.GetOccupations();
            for (int i = oOccupations.AllKeys.Length - 1; i >= 0; i--)
            {
                ListItem oOccupation = new ListItem();
                oOccupation.Text = oOccupations.GetKey(i);
                oOccupation.Value = oOccupations.GetValues(i)[0];
                lstOccupation.Items.Add(oOccupation);
            }
        }

        private void FillFinancialStatus(string ctrlname)
        {
            Control ctrl = pnlMain.FindControl(ctrlname);
            DropDownList lstFinancialStatus = (DropDownList)ctrl;
            lstFinancialStatus.Items.Clear();
            DataSet ds = indAct.GetFinancialStatusValues();
            if (ds.Tables[0].Rows.Count != 0)
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                    lstFinancialStatus.Items.Add(ds.Tables[0].Rows[i][1].ToString());
        }

        private void FillBankAccountTypes(string ctrlname)
        {
            Control ctrl = pnlMain.FindControl(ctrlname);
            DropDownList lstBnkAccntType = (DropDownList)ctrl;
            NameValueCollection oBankAccntTypes = oAM.GetBankAccntTypes();
            for (int i = oBankAccntTypes.AllKeys.Length - 1; i >= 0; i--)
            {
                ListItem oAccountType = new ListItem();
                oAccountType.Text = oBankAccntTypes.GetKey(i);
                oAccountType.Value = oBankAccntTypes.GetValues(i)[0];
                lstBnkAccntType.Items.Add(oAccountType);
            }

        }

        private void FillStatementFrequency(string ctrlname)
        {
            Control ctrl = pnlMain.FindControl(ctrlname);
            DropDownList lstStatementFrequency = (DropDownList)ctrl;
            lstStatementFrequency.Items.Clear();
            NameValueCollection oFrequencies = oAM.GetFrequencies();
            for (int i = oFrequencies.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oFrequency = new ListItem();
                oFrequency.Text = oFrequencies.GetKey(i);
                oFrequency.Value = oFrequencies.GetValues(i)[0];
                lstStatementFrequency.Items.Add(oFrequency);
            }
        }

        private void FillNomineeGuardianRelation(string ctrlname)
        {
            Control ctrl = pnlMain.FindControl(ctrlname);
            DropDownList lstRelation = (DropDownList)ctrl;
            lstRelation.Items.Clear();
            lstRelation.DataSource = oAM.GetNomineeGuardianRelations();
            lstRelation.DataTextField = "DESCRIPTION";
            lstRelation.DataValueField = "RELATIONSHIP_CODE";
            lstRelation.DataBind();

        }
        //Added by kajal
        private void FillForeignState(string ctrlname)
        {
            Control ctrl = pnlMain.FindControl(ctrlname);
            DropDownList ddlCState = (DropDownList)ctrl;
            ddlCState.Items.Clear();
            ddlCState.DataSource = oAM.GetGSTStateMaster();
            ddlCState.DataTextField = "STATE_NAME";
            ddlCState.DataValueField = "STATE_CODE";
            ddlCState.DataBind();

        }
        //end
        private void FillChargeBankAccountType(string ctrlname)
        {
            Control ctrl = pnlMain.FindControl(ctrlname);
            DropDownList lstCBankAccntType = (DropDownList)ctrl;
            lstCBankAccntType.Items.Clear();
            NameValueCollection oCBankAccntTypes = Bomaster.GetChargeBankAccntTypes();
            for (int i = oCBankAccntTypes.AllKeys.Length - 1; i >= 0; i--)
            {
                ListItem oAccountType = new ListItem();
                oAccountType.Text = oCBankAccntTypes.GetKey(i);
                oAccountType.Value = oCBankAccntTypes.GetValues(i)[0];
                lstCBankAccntType.Items.Add(oAccountType);
            }

        }

        private void FillAddtionalEmailMobileRelation(string ctrlName)
        {
            AccountManager oAM = new AccountManager();
            oAM.dataConnectionNSDL = this.oNSDLCon;
            Control ctrl = pnlMain.FindControl(ctrlName);

            DropDownList AddtionalEmailMobileRelation = (DropDownList)ctrl;
            AddtionalEmailMobileRelation.Items.Clear();
            System.Data.DataView oDVMobileEmailRelation;
            oDVMobileEmailRelation = oAM.GetMobileEmailRelationShipMasterForClientModification(hdnClientId.Value);
            AddtionalEmailMobileRelation.Items.Clear();
            AddtionalEmailMobileRelation.DataSource = oDVMobileEmailRelation;
            AddtionalEmailMobileRelation.DataTextField = "RELATIVE_DESCRIPTION";
            AddtionalEmailMobileRelation.DataValueField = "RELATIVE_CODE";
            AddtionalEmailMobileRelation.DataBind();
        }

        private void FllStatementFrequency(string ctrlName)
        {
            AccountManager oAM = new AccountManager();
            oAM.dataConnectionNSDL = this.oNSDLCon;
            Control ctrl = pnlMain.FindControl(ctrlName);

            DropDownList StatementFrequency = (DropDownList)ctrl;
            NameValueCollection oFrequencies = new NameValueCollection();
            StatementFrequency.Items.Clear();
            oFrequencies = oAM.GetFrequencies();
            for (int i = oFrequencies.AllKeys.Length - 1; i >= 0; i--)
            {
                System.Web.UI.WebControls.ListItem oFrequency = new ListItem();
                oFrequency.Text = oFrequencies.GetKey(i);
                oFrequency.Value = oFrequencies.GetValues(i)[0];
                StatementFrequency.Items.Add(oFrequency);
            }
        }
        private void FillBSDAFlag(string ctrlName)
        {

            Control ctrl = pnlMain.FindControl(ctrlName);
            DropDownList BSDAFlag = (DropDownList)ctrl;
            BSDAFlag.Items.Clear();

            DataTable table = new DataTable();
            table.Columns.Add("BSDAValue", typeof(string));
            table.Columns.Add("BSDAText", typeof(string));

            DataRow row;
            row = table.NewRow();
            row["BSDAValue"] = "";
            row["BSDAText"] = "Select";
            table.Rows.Add(row);

            row = table.NewRow();
            row["BSDAValue"] = "Y";
            row["BSDAText"] = "BSDA";
            table.Rows.Add(row);

            row = table.NewRow();
            row["BSDAValue"] = "N";
            row["BSDAText"] = "Non BSDA";
            table.Rows.Add(row);


            row = table.NewRow();
            row["BSDAValue"] = "O";
            row["BSDAText"] = "Opted Out";
            table.Rows.Add(row);


            BSDAFlag.Items.Clear();
            BSDAFlag.DataSource = table;
            BSDAFlag.DataTextField = "BSDAText";
            BSDAFlag.DataValueField = "BSDAValue";
            BSDAFlag.DataBind();
        }

        private void FillGroupName(string ctrlName)
        {
            Control ctrl = pnlMain.FindControl(ctrlName);
            DropDownList ChklstDocumentRecieved = (DropDownList)ctrl;
            ChklstDocumentRecieved.DataSource = cliAccMod.FillGroupName();
            ChklstDocumentRecieved.DataTextField = "GROUP_NAME";
            ChklstDocumentRecieved.DataValueField = "GROUP_ID";
            ChklstDocumentRecieved.DataBind();
        }
        private void FillDocumentsReceived(string ctrlname)
        {
            Control ctrl = pnlMain.FindControl(ctrlname);
            CheckBoxList ChklstDocumentRecieved = (CheckBoxList)ctrl;
            ChklstDocumentRecieved.DataSource = cliAccMod.FillDocumentsReceived(ctrlname);
            ChklstDocumentRecieved.DataTextField = "DOC_DESCRIPTION";
            ChklstDocumentRecieved.DataValueField = "DOC_CODE";
            ChklstDocumentRecieved.DataBind();
        }
        private void FillSpecialAccounts(string ctrlname)
        {
            Control ctrl = pnlMain.FindControl(ctrlname);
            CheckBoxList ChklstDocumentRecieved = (CheckBoxList)ctrl;
            ChklstDocumentRecieved.DataSource = cliAccMod.FillSpecialAccounts(ctrlname);
            ChklstDocumentRecieved.DataTextField = "REMARK";
            ChklstDocumentRecieved.DataValueField = "CODE";
            ChklstDocumentRecieved.DataBind();
        }
        private void FillHolderReasonCode(string ctrlname)
        {
            Control ctrl = pnlMain.FindControl(ctrlname);
            DropDownList ChklstHolderReasonCode = (DropDownList)ctrl;
            ChklstHolderReasonCode.Items.Clear();

            NameValueCollection oHolderReasonCode = cliAccMod.FillHolderReasonCode();
            for (int i = oHolderReasonCode.AllKeys.Length - 1; i >= 0; i--)
            {
                ListItem oReasonCode = new ListItem();
                oReasonCode.Text = oHolderReasonCode.GetKey(i);
                oReasonCode.Value = oHolderReasonCode.GetValues(i)[0];
                ChklstHolderReasonCode.Items.Add(oReasonCode);
            }
        }
        private void FillStaticListControls(string ctrlname)
        {
            string[,] arrListItem = null;
            string[,] arrGender = { { "Not Applicable", "" }, { "Female", "F" }, { "Male", "M" } };
            string[,] arrSecHoldGender = { { "Not Applicable", "" }, { "Female", "F" }, { "Male", "M" } };
            string[,] arrThhrdHoldGender = { { "Not Applicable", "" }, { "Female", "F" }, { "Male", "M" } };
            string[,] arrAddressPref = { { "Local Address", "Y" }, { "Correspondence Address", "N" } };
            string[,] arrPayMode = { { "Cash", "1" }, { "Cheque", "2" }, { "Both", "3" } };
            string[,] arrCompression = { { "No", "N" }, { "Yes", "Y" } };
            string[,] arrReportFormat = { { "--Select Format--", "" }, { "PDF", "P" }, { "HTML", "H" }, { "TEXT", "T" } };
            string[,] arrNomineeGuardian = { { "None", " " }, { "Nominee", "N" }, { "Guardian", "G" } };
            string[,] arrNameChangeReasonCode = { { "--Select--", "0" }, { "On account of marriage", "1" }, { "Other than marriage", "2" }, { "Participant Error", "3" }, { "Minor correction by the client", "4" } };



            Control ctrl = pnlMain.FindControl(ctrlname);
            switch (ctrl.ID.ToUpper().Substring(2))
            {
                case "GENDER": arrListItem = arrGender; break;
                case "SECOND_HOLDER_GENDER": arrListItem = arrSecHoldGender; break;
                case "THIRD_HOLDER_GENDER": arrListItem = arrThhrdHoldGender; break;
                case "ADDRESS_PREF_FLAG": arrListItem = arrAddressPref; break;
                case "PAYMENT_MODE": arrListItem = arrAddressPref; break;
                case "IS_COMPRESSED_MAIL": arrListItem = arrCompression; break;
                case "REPORT_FORMAT": arrListItem = arrReportFormat; break;
                case "NOMINEE_GUARDIAN_INDICATOR": arrListItem = arrNomineeGuardian; break;
                case "FIRST_HOLDER_NAME_CHANGE_REASON_CODE": arrListItem = arrNameChangeReasonCode; break;
                case "SECOND_HOLDER_NAME_CHANGE_REASON_CODE": arrListItem = arrNameChangeReasonCode; break;
                case "THIRD_HOLDER_NAME_CHANGE_REASON_CODE": arrListItem = arrNameChangeReasonCode; break;
            }

            DropDownList ddl = null;
            RadioButtonList rdolst = null;
            CheckBoxList chklst = null;

            string sCtrlType = ctrl.GetType().Name.ToUpper();

            switch (sCtrlType)
            {
                case "DROPDOWNLIST": ddl = (DropDownList)ctrl; ddl.Items.Clear(); break;
                case "RADIOBUTTONLIST": rdolst = (RadioButtonList)ctrl; rdolst.Items.Clear(); break;
                case "CHECKBOXLIST": chklst = (CheckBoxList)ctrl; chklst.Items.Clear(); break;
            }

            for (int i = 0; i < (arrListItem.Length / 2); i++)
            {
                ListItem li = new ListItem(arrListItem[i, 0], arrListItem[i, 1]);
                switch (sCtrlType)
                {
                    case "DROPDOWNLIST": ddl.Items.Add(li); break;
                    case "RADIOBUTTONLIST": rdolst.Items.Add(li); break;
                    case "CHECKBOXLIST": chklst.Items.Add(li); break;
                }
            }

            if (ctrl.ID.ToUpper().Substring(2) == "NOMINEE_GUARDIAN_INDICATOR")
            {
                rdolst = (RadioButtonList)ctrl;
                rdolst.Attributes.Add("onclick", "fnOptNomineeGuardianIndicator_click(this.value)");
            }
        }

        private string GetOldCtrlDescription(string ctrlname, string sValue)
        {
            Control newctrl = pnlMain.FindControl(ctrlname);
            if (newctrl == null) return "";

            string sDesc = "";
            string sCtrlType = newctrl.GetType().Name.ToUpper();

            switch (sCtrlType)
            {
                case "DROPDOWNLIST":
                    DropDownList ddl = (DropDownList)newctrl;
                    foreach (ListItem li in ddl.Items)
                        if (li.Value == sValue)
                        {
                            sDesc = li.Text;
                            break;
                        }
                    break;

                case "RADIOBUTTONLIST":
                    RadioButtonList rdolst = (RadioButtonList)newctrl;
                    foreach (ListItem li in rdolst.Items)
                        if (li.Value == sValue)
                        {
                            sDesc = li.Text;
                            break;
                        }
                    break;

                case "CHECKBOXLIST":
                    CheckBoxList chklst = (CheckBoxList)newctrl;
                    foreach (ListItem li in chklst.Items)
                        if (li.Value == sValue)
                        {
                            sDesc = li.Text;
                            break;
                        }
                    break;
            }
            return sDesc;
        }

        private void btnShowDetails_ServerClick(object sender, System.EventArgs e)
        {
            if (txtClientId.Text.Trim() == "") return;

            if (hdnClientId.Value != txtClientId.Text)
                PrepareFieldControlDataStructure();

            Reset();

            hdnClientId.Value = txtClientId.Text;
            hdnModificationId.Value = "-1";

            iBoStatus = 0;
            iModificationFor = 0;

            string sModificationForCSV = "";
            if (Request.Form["chkModificationFor"] != null)
                sModificationForCSV = Request.Form["chkModificationFor"].ToString();

            hdnModificationForCSV.Value = sModificationForCSV;
            if (sModificationForCSV.Length > 0)
            {
                string[] ArrModificationForCSV = sModificationForCSV.Split(',');
                for (int i = 0; i < ArrModificationForCSV.Length; i++)
                {
                    iModificationFor += Convert.ToInt64(ArrModificationForCSV[i]);
                }
            }

            //ManageStateForUserInputData();
            PopulateScreen();

            btnEnableCriteria.Disabled = false;
            btnShowDetails.Disabled = true;
            txtClientId.ReadOnly = true;
            hdnMode.Value = "MODIFY";
        }

        private void ManageStateForModifiableFieldDetails(DataSet dsDataClient)
        {
            // Build column list
            sbColumns = new StringBuilder();
            sbColumnsSQL = new StringBuilder();
            if (dsDataClient != null)
            {
                if (dsDataClient.Tables.Count > 0 && dsDataClient.Tables[0].Rows.Count > 0)
                {
                    foreach (DataRow row in dsDataClient.Tables[0].Rows)
                    {
                        sbColumns.Append(row["FIELD_NAME"].ToString().ToUpper() + ",");
                        sbColumnsSQL.Append(row["FIELD_NAME"].ToString().ToUpper().Substring(2) + ",");
                    }
                }
            }
            if (sbColumns.Length > 1)
            {
                sbColumns.Length = sbColumns.Length - 1;
                sbColumnsSQL.Length = sbColumnsSQL.Length - 1;
            }

            Session["sbColumns"] = sbColumns;
            Session["sbColumnsSQL"] = sbColumnsSQL;
            hdnColumnList.Value = sbColumns.ToString();
        }

        private void ManageStateForUserInputData()
        {
            StringBuilder sbColumnsData = (StringBuilder)Session["sbColumns"];

            string sFieldName = "", sValue = "";
            if (sbColumnsData.Length > 0)
            {
                PrepareFieldControlDataStructure();

                string[] arrColumnName = sbColumnsData.ToString().Split(',');

                sbValues.Length = 0;
                for (int i = 0; i < arrColumnName.Length; i++)
                {
                    sFieldName = arrColumnName[i].ToString().ToUpper();
                    sValue = GetControlValue(sFieldName);
                    sbValues.Append("'" + sValue.Trim().Replace("'", "''") + "',");
                    StoreFieldCtrlNameValue(sFieldName, sValue);
                }
                if (sbValues.Length > 1)
                    sbValues.Length = sbValues.Length - 1;

                Session["sbValues"] = sbValues;
                Session["dtFieldControlValue"] = dtFieldControlValue;
            }

            ////
            POADetails = new ArrayList();
            POA oPOA = new POA();
            char[] delemiter = new char[1] { ',' };
            if (Request.Form["lstHolderNo"] != null)
            {
                System.IFormatProvider dtformat =
                    new System.Globalization.CultureInfo("en-GB", true);

                for (int i = 0; i < Request.Form["lstHolderNo"].Split(delemiter).Length; i++)
                {
                    try
                    {
                        oPOA = new POA();
                        oPOA.POAID = int.Parse(Request.Form["txtPoaId"].Split(delemiter)[i].ToString());
                        oPOA.AcctId = int.Parse(hdnAcctId.Value);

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
                        oPOA.ClientID = int.Parse(hdnClientId.Value);
                        POADetails.Add(oPOA);
                    }
                    catch (Exception ex)
                    {
                    }

                }
            }
            Session["POADetails"] = POADetails;

            Signatories = new ArrayList();
            if (Request.Form["txtReference"] != null)
            {
                for (int i = 0; i < Request.Form["txtReference"].Split(delemiter).Length; i++)
                {

                    Signatory oSignatory = new Signatory();
                    //change the line so that it will start with digit 2 and not from zero
                    //oSignatory.Number  = i ;
                    oSignatory.Number = i + 1;
                    oSignatory.AcctId = hdnAcctId.Value;
                    oSignatory.ClientID = int.Parse(hdnClientId.Value);
                    if (Request.Form["txtReference"] != "")
                    {
                        try
                        {
                            oSignatory.SignatoryId = Int64.Parse(Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";", ","));
                        }
                        catch
                        {
                            oSignatory.SignatoryId = -1;
                        }
                    }
                    else
                    {
                        oSignatory.SignatoryId = -1;
                    }

                    oSignatory.Name = Request.Form["txtSignatoryName"].Split(delemiter)[i].ToString().Replace(";", ",");
                    oSignatory.Indicator = System.Int32.Parse(Request.Form["txtCategoryValue"].Split(delemiter)[i].ToString());

                    oSignatory.Reference = Request.Form["txtSigReference"].Split(delemiter)[i].ToString().Replace(";", ",");

                    Signatories.Add(oSignatory);
                }

                //Session["SigDetails"] = oAccount.Signatories; 
            }
            Session["Signatories"] = Signatories;
            //Added By chandni 
            //if(chkAppointKarta.Checked)
            //{
            //    txtFat_Hus_Karta.Enabled = true;
            //    txtPANKarta.Enabled = true;
            //    txtAadharKarta.Enabled = true;
            //    ddlChangeKarta.Enabled = true;

            //}
            //else
            //{
            //    txtFat_Hus_Karta.Enabled = false;
            //    txtPANKarta.Enabled = false;
            //    txtAadharKarta.Enabled = false;
            //    ddlChangeKarta.Enabled = false;
            //}


            Coparceners = new ArrayList();
            eDPBOS.NSDL.Components.Coparcener oCoparcener = new eDPBOS.NSDL.Components.Coparcener();

            char[] delemiters = new char[1] { ',' };
            if (Request.Form["txtCoparcenerName"] != null)
            {
                System.IFormatProvider dtformat =
                    new System.Globalization.CultureInfo("en-GB", true);
                //  eDPBOS.NSDL.Components.Coparcener oCoparcener = new eDPBOS.NSDL.Components.Coparcener();




                for (int i = 0; i < Request.Form["txtCoparcenerName"].Split(delemiter).Length; i++)
                {
                    try
                    {
                        oCoparcener = new eDPBOS.NSDL.Components.Coparcener();
                        oCoparcener.AcctId = int.Parse(hdnAcctId.Value);

                        if (Request.Form["txtCoparcenerName"].Split(delemiter)[i].ToString() != "")
                            oCoparcener.CoparcenerName = Request.Form["txtCoparcenerName"].Split(delemiter)[i].ToString();
                        oCoparcener.Gender = int.Parse(Request.Form["lstGender"].Split(delemiter)[i].ToString());
                        if (Request.Form["txtDOB"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
                            oCoparcener.DOB = DateTime.Parse(Request.Form["txtDOB"].Split(delemiter)[i].ToString(), dtformat);
                        else
                            oCoparcener.DOB = DateTime.MinValue;
                        if (Request.Form["txtRelationWithKarta"].Split(delemiter)[i].ToString() != "")
                            oCoparcener.RelationWithKarta = Request.Form["txtRelationWithKarta"].Split(delemiter)[i].ToString();
                        oCoparcener.CoparorMember = int.Parse(Request.Form["lsCoparorMember"].Split(delemiter)[i].ToString());
                                                
                        oCoparcener.AppointKarta = int.Parse(Request.Form["lsAppointAsKarta"].Split(delemiter)[i].ToString());
                        System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB", true);
                        if (oCoparcener.AppointKarta == 1)
                        {
                            oCoparcener.PANKarta = txtPANKarta.Text;
                            oCoparcener.AadharKarta = txtAadharKarta.Text;
                            oCoparcener.FatHusKarta = txtFat_Hus_Karta.Text;
                            oCoparcener.ChangeReasonKarta = int.Parse(ddlChangeKarta.SelectedValue);
                            //KN
                            if (txtdateOfBirthOfKarta.Value.ToString() != "dd/mm/yyyy")
                            {
                                oCoparcener.Date_of_birthKarta = System.DateTime.Parse(this.txtdateOfBirthOfKarta.Value, format);
                            }
                            else
                                oCoparcener.Date_of_birthKarta = System.DateTime.MinValue;
                            if (optMaleKarta.Checked)
                                oCoparcener.Gender_of_Karta = "1";
                            if (optFemaleKarta.Checked)
                                oCoparcener.Gender_of_Karta = "2";
                            oCoparcener.adhar_vault_no_Karta = txtAdharVaultRefNo_Of_Karta.Text;
                            oCoparcener.VIDKarta = txtKartaVID.Text;

                        }
                        else {
                            oCoparcener.PANKarta = DBNull.Value.ToString();
                            oCoparcener.AadharKarta = DBNull.Value.ToString();
                            oCoparcener.FatHusKarta = DBNull.Value.ToString();
                            oCoparcener.ChangeReasonKarta = 0;
                            oCoparcener.Date_of_birthKarta = System.DateTime.MinValue;
                            if (optMaleKarta.Checked)
                                oCoparcener.Gender_of_Karta = DBNull.Value.ToString();
                            if (optFemaleKarta.Checked)
                                oCoparcener.Gender_of_Karta = DBNull.Value.ToString();
                            oCoparcener.adhar_vault_no_Karta = DBNull.Value.ToString();
                            oCoparcener.VIDKarta = DBNull.Value.ToString();

                        }

                        //if (chkAppointKarta.Checked)
                        //    oCoparcener.AppointKarta = 1;
                        //else
                        //    oCoparcener.AppointKarta = 0;
                        Coparceners.Add(oCoparcener);
                    }
                    catch (Exception ex)
                    {
                    }

                }
            }
            Session["Coparceners"] = Coparceners;
            //Session["POADetails"] = POADetails;
            //End
        }

        //Gets data from controls and saves the same to table TMP_BO_CLIENT_MODIFICATIONS  
        private bool SaveData(string sSOURCE_APP_UNIQUE_ID)
        {
            ManageStateForUserInputData();
            sbColumns = (StringBuilder)Session["sbColumns"];
            sbColumnsSQL = (StringBuilder)Session["sbColumnsSQL"];
            sbValues = (StringBuilder)Session["sbValues"];
            POADetails = (System.Collections.ArrayList)Session["POADetails"];
            Signatories = (System.Collections.ArrayList)Session["Signatories"];
            Coparceners = (System.Collections.ArrayList)Session["Coparceners"];

            string sModificationForCSV = "";
            if (Request.Form["chkModificationFor"] != null)
                sModificationForCSV = Request.Form["chkModificationFor"].ToString();

            hdnModificationForCSV.Value = sModificationForCSV;
            iModificationFor = 0;

            if (sModificationForCSV.Length > 0)
            {
                string[] ArrModificationForCSV = sModificationForCSV.Split(',');
                for (int i = 0; i < ArrModificationForCSV.Length; i++)
                {
                    iModificationFor += Convert.ToInt64(ArrModificationForCSV[i]);
                }
            }
            string ModReasonCode = ddlReasonCode.SelectedValue;
            string DocReceivedDate = "";
            System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB", true);
            if (txtReceiptDate.Value.ToString() != "dd/mm/yyyy")
            {
                DocReceivedDate = DateTime.Parse(txtReceiptDate.Value.ToString(), format).ToString("yyyy-MM-dd");
            }
            else
                DocReceivedDate = "dd/mm/yyyy";
            //String DocReceivedDate = txtReceiptDate.Value.ToString("yyyy-MM-dd"); 

            string sQuery = "";
            if (sbValues.Length > 2)
            {
                sQuery = "INSERT INTO TMP_BO_CLIENT_MODIFICATIONS " +
                    "(SOURCE_APP_NAME, SOURCE_APP_UNIQUE_ID, MODIFIED_FOR, BO_STATUS, " +
                    "CLIENT_ID, ENTRY_BY, ENTRY_ON, " +
                    sbColumnsSQL.ToString() + ",MODIFICATION_REASON_CODE,DATE_OF_RECEIPT) VALUES " +
                    "('DEMATRIX', '" + sSOURCE_APP_UNIQUE_ID + "', " + iModificationFor.ToString() + ", 1008, '" +
                    hdnClientId.Value + "','" + sUserId + "', '" + DateTime.Now.ToString("yyyy-MM-dd") + "', " +
                    sbValues.ToString() + ",'" + ModReasonCode + "', '" + DocReceivedDate + "')";
            }
            else
            {
                sQuery = "INSERT INTO TMP_BO_CLIENT_MODIFICATIONS " +
                    "(SOURCE_APP_NAME, SOURCE_APP_UNIQUE_ID, MODIFIED_FOR, BO_STATUS, " +
                    "CLIENT_ID, ENTRY_BY, ENTRY_ON " +
                     ",MODIFICATION_REASON_CODE,DATE_OF_RECEIPT) VALUES " +
                    "('DEMATRIX', '" + sSOURCE_APP_UNIQUE_ID + "', " + iModificationFor.ToString() + ", 1008, '" +
                    hdnClientId.Value + "','" + sUserId + "', '" + DateTime.Now.ToString("yyyy-MM-dd") + "' " +
                     ",'" + ModReasonCode + "', '" + DocReceivedDate + "')";
            }


            // Replace dd/mm/yyyy by null
            sQuery = sQuery.Replace("'dd/mm/yyyy'", "null");

            bool IsSuccessful = cliAccMod.SaveData(sQuery);
            if (!IsSuccessful && cliAccMod.LastException != null)
            {
                lblMessage.Text = cliAccMod.LastException.Message;
                return IsSuccessful;
            }

            IsSuccessful = cliAccMod.AddPOADetails(hdnClientId.Value, "DEMATRIX", sSOURCE_APP_UNIQUE_ID, iModificationFor, POADetails);

            if (!IsSuccessful && cliAccMod.LastException != null)
            {
                lblMessage.Text = cliAccMod.LastException.Message;
                return IsSuccessful;
            }

            IsSuccessful = cliAccMod.AddSignatory(hdnClientId.Value, "DEMATRIX", sSOURCE_APP_UNIQUE_ID, iModificationFor, Signatories);

            if (!IsSuccessful && cliAccMod.LastException != null)
            {
                lblMessage.Text = cliAccMod.LastException.Message;
                return IsSuccessful;
            }

            IsSuccessful = cliAccMod.AddCoparcener(hdnClientId.Value, "DEMATRIX", sSOURCE_APP_UNIQUE_ID, iModificationFor, Coparceners);

            if (!IsSuccessful && cliAccMod.LastException != null)
            {
                lblMessage.Text = cliAccMod.LastException.Message;
                return IsSuccessful;
            }

            return IsSuccessful;
        }

        //Validates data stored in table TMP_BO_CLIENT_MODIFICATIONS and validations are sucessful the save the data in main tables
        private bool ValidateData(char cProcessMode, string sSOURCE_APP_UNIQUE_ID)
        {
            string RetVal = "", RetMsg = "";
            bool IsSuccessful = false;

            int iClientId = Convert.ToInt32(hdnClientId.Value);
            int iModificationId = Convert.ToInt32(hdnModificationId.Value);

            cliAccMod.LastException = null;
            cliAccMod.ValidateModificationData(ref iModificationId, cProcessMode, "DEMATRIX", sSOURCE_APP_UNIQUE_ID, ref RetVal, ref RetMsg, ref dsValidation);

            if (RetVal.ToUpper() == "FALSE")
            {
                if (dsValidation != null && dsValidation.Tables.Count > 0)
                {
                    DataTable ErrTable = dsValidation.Tables[0];

                    //Builds Html for Errors to display in div
                    if (ErrTable != null)
                    {
                        string strErrors = "";
                        for (int i = 0; i < ErrTable.Rows.Count; i++)
                        {
                            strErrors += "<LI>" + ErrTable.Rows[i]["MESSAGE"].ToString();
                        }
                        if (strErrors.Trim() != "")
                        {
                            //Set strErrors as innerHTML for div tag divErrors
                            this.divErrors.InnerHtml = strErrors;
                            this.divErrors.Style["display"] = "block";
                            lblMessage.Text = RetMsg;
                            return false;
                        }
                        else
                        {
                            this.divErrors.InnerHtml = strErrors;
                            this.divErrors.Style["display"] = "none";
                        }

                    }
                }
                lblMessage.Text = RetMsg;
                return false;
            }
            else if (dsValidation != null && dsValidation.Tables.Count != 0 && dsValidation.Tables[0].Rows.Count != 0)
            {
                if (cProcessMode == 'S')
                {
                    iModificationId = Convert.ToInt32(hdnModificationId.Value);

                    // Save records in tmp header table
                    lblMessage.Text = "";
                    string sSOURCE_APP_NAME = "DEMATRIX";
                    string sReasonCode = ddlReasonCode.SelectedValue;
                    string sReceiptDate;
                    System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB", true);

                    if (txtReceiptDate.Value.ToString() != "dd/mm/yyyy")
                    {
                        sReceiptDate = DateTime.Parse(txtReceiptDate.Value.ToString(), format).ToString("yyyy-MM-dd");
                    }
                    else
                        sReceiptDate = "dd/mm/yyyy";


                   // string sReceiptDate = DateTime.Parse(txtReceiptDate.Value.ToString(), format).ToString("yyyy-MM-dd");
                   // string sReceiptDate = txtReceiptDate.Value;


                    IsSuccessful = cliAccMod.SaveHeader(iModificationId, iClientId, iModificationFor, sSOURCE_APP_UNIQUE_ID, dsValidation.Tables[0].Rows[0], sReasonCode, sReceiptDate);
                    if (IsSuccessful)
                    {
                        DataRow[] drOldValue = dsValidation.Tables[1].Select(" SOURCE_APP_NAME = '" + sSOURCE_APP_NAME + "' and SOURCE_APP_UNIQUE_ID = '" + sSOURCE_APP_UNIQUE_ID + "'");
                        DataRow[] drNewValue = dsValidation.Tables[2].Select(" SOURCE_APP_NAME = '" + sSOURCE_APP_NAME + "' and SOURCE_APP_UNIQUE_ID = '" + sSOURCE_APP_UNIQUE_ID + "'");

                        // Prepare detail record insert query
                        for (int i = 0; i < dsValidation.Tables[1].Columns.Count; i++)
                        {
                            IsSuccessful = cliAccMod.SaveModificationDetailEntry(-1, dsValidation.Tables[1].Columns[i].ColumnName, drOldValue[0][i].ToString().Trim(), drNewValue[0][i].ToString().Trim(), sSOURCE_APP_NAME, sSOURCE_APP_UNIQUE_ID, "");
                        }
                    }
                }
            }
            else
                IsSuccessful = true;

            // If exception found, then do not process the record
            if (IsSuccessful && cliAccMod.LastException == null)
            {
                string rejectionReasonCode;
                rejectionReasonCode = "";
                if (this.hdnRejectionCode.Value.Trim() != "")
                    rejectionReasonCode = this.hdnRejectionCode.Value.Trim();
                // Save, Update, Authorize, Reject, Cancel modification record
                IsSuccessful = cliAccMod.ManageModificationData(iClientId, ref iModificationId, cProcessMode, "DEMATRIX", sSOURCE_APP_UNIQUE_ID, sUserId, rejectionReasonCode, ref RetVal, ref RetMsg, ref dsValidation, String.Empty);
                hdnModificationId.Value = iModificationId.ToString();
            }

            if (cliAccMod.LastException != null)
                lblMessage.Text = cliAccMod.LastException.Message;
            else
            {
                if (RetMsg != "")
                    this.RegisterClientScriptBlock("", "<script>alert('" + RetMsg + "')</script>");
                divErrors.InnerHtml = "";
            }

            if (IsSuccessful && RetVal.ToUpper() == "TRUE")
                hdnMode.Value = "NEW";

            // Return true / false based on RetVal value
            return (RetVal.ToUpper() == "TRUE");
        }

        private void btnSave_ServerClick(object sender, System.EventArgs e)
        {
            string sSOURCE_APP_UNIQUE_ID = hdnClientId.Value + "_" + sUserId + "_" + DateTime.Now.ToString("yyyyMMddhhmmss");

            if (SaveData(sSOURCE_APP_UNIQUE_ID))
                ValidateData('S', sSOURCE_APP_UNIQUE_ID);

            PopulateScreen();
            hdnMode.Value = "MODIFY";
        }

        private void btnAuthorize_ServerClick(object sender, System.EventArgs e)
        {
            string sSOURCE_APP_UNIQUE_ID = cliAccMod.GetSourceAppUniqueId(hdnModificationId.Value);
            ValidateData('A', sSOURCE_APP_UNIQUE_ID);
            PopulateScreen();
        }

        private void btnReject_ServerClick(object sender, System.EventArgs e)
        {
            string sSOURCE_APP_UNIQUE_ID = cliAccMod.GetSourceAppUniqueId(hdnModificationId.Value);
            ValidateData('R', sSOURCE_APP_UNIQUE_ID);
            PopulateScreen();
        }

        private void btnCancel_ServerClick(object sender, System.EventArgs e)
        {
            string sSOURCE_APP_UNIQUE_ID = cliAccMod.GetSourceAppUniqueId(hdnModificationId.Value);
            ValidateData('C', sSOURCE_APP_UNIQUE_ID);
            PopulateScreen();
        }

        private void btnBack_ServerClick(object sender, System.EventArgs e)
        {
            Server.Transfer("frmCRMSearchModifiedClients.aspx?OP_MODE=" + hdnFormAction.Value + "&OP_ACTION=BACK", false);
        }

        private void btnNew_ServerClick(object sender, System.EventArgs e)
        {
            Reset();
            ClearControls();
            hdnMode.Value = "NEW";
        }

        private void Reset()
        {
            sbColumns = new StringBuilder();
            sbColumnsSQL = new StringBuilder();
            sbValues = new StringBuilder();

            Session["sbColumns"] = sbColumns;
            Session["sbColumnsSQL"] = sbColumnsSQL;
            Session["sbValues"] = sbValues;
            Session["POADetails"] = POADetails;
            Session["Signatories"] = Signatories;

            hdnColumnList.Value = "";
            hdnValueList.Value = "";
            hdnClientId.Value = "";
            hdnModificationId.Value = "-1";
            hdnModificationForCSV.Value = "";

            divErrors.InnerHtml = "";
        }

        private void ClearControls()
        {
            txtClientId.Text = "";
            tdACOpenDate.InnerText = "";
            tdCategory.InnerText = "";
            tdHolder1.InnerText = "";
            tdHolder2.InnerText = "";
            tdHolder3.InnerText = "";
            tdShortName.InnerText = "";
            tdStatus.InnerText = "";
            tdStatusBar.InnerText = "";
            tdTypeSubtype.InnerText = "";

            btnEnableCriteria.Disabled = true;
            btnShowDetails.Disabled = false;
            btnSave.Disabled = false;
            txtClientId.ReadOnly = false;
        }

        private string EncryptAdhar(string AdharNo)
        {
            try
            {
                //string FirstHldAadhar = oAcct.AadharIdFirstHolder;
                string FirstHldAadhar = AdharNo;
                string retString = FirstHldAadhar.Substring(0, 8);
                string lastFour = FirstHldAadhar.Substring(8, 4);
                string NewStr = retString.Replace(retString, "XXXXXXXX");
                //txtAadharIdFirstHolder.Value = NewStr + lastFour;

                string EncAdhar = NewStr + lastFour;
                return EncAdhar;
            }
            catch (Exception ex)
            {
                return ex.Message;
            }
        }

        public static string[,] AADHAARFieldVaultFieldMapping;

        public string SetOtherDetails(String FieldName)
        {
           // StringBuilder sbColumnsData = (StringBuilder)Session["sbColumns"];
            string sFieldName = "", sValue = "", OtherDetails = "";

            /* if (sbColumnsData.Length > 0)
             {
                 string[] arrColumnName = sbColumnsData.ToString().Split(',');
                 sbValues.Length = 0;
                 dsData = (DataSet)Session["dsData"];

                 for (int i = 0; i < arrColumnName.Length; i++)
                 {
                     sFieldName = arrColumnName[i].ToString().ToUpper();*/
                    sValue = GetControlValue(FieldName);
                    
                    if (FieldName == "O.FIRST_HOLDER_AADHAAR" && sValue != "")
                    {
                        if (GetControlValue("B.DOB") != "" && GetControlValue("B.DOB") != "dd/mm/yyyy")
                        {
                            IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                            DateTime dateVal = DateTime.Parse(GetControlValue("B.DOB"), culture);
                            OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                        }                        
                        else if (GetControlValue("B.FIRST_HOLDER_NAME") != "") { OtherDetails = "NAME:" + GetControlValue("B.FIRST_HOLDER_NAME"); }
                        else if (GetControlValue("O.FIRST_HOLDER_PIN") != "") { OtherDetails = "PINCODE:" + GetControlValue("O.FIRST_HOLDER_PIN"); }
                        else if (GetControlValue("O.FIRST_HOLDER_MOBILENO") != "") { OtherDetails = "MOBILE:" + GetControlValue("O.FIRST_HOLDER_MOBILENO"); }
                        else if (GetControlValue("O.GENDER") != "") { OtherDetails = "GENDER:" + GetControlValue("O.GENDER"); }
                    }

                    if (FieldName == "O.SECOND_HOLDER_AADHAAR" && sValue != "")
                    {
                        if (GetControlValue("O.SECOND_HOLDER_DOB") != "" && GetControlValue("O.SECOND_HOLDER_DOB") != "dd/mm/yyyy")
                        {
                            IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                            DateTime dateVal = DateTime.Parse(GetControlValue("O.SECOND_HOLDER_DOB"), culture);
                            OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                        }
                        else if (GetControlValue("O.SECOND_HOLDER_NAME") != "") { OtherDetails = "NAME:" + GetControlValue("O.SECOND_HOLDER_NAME"); }
                        //else if (GetControlValue("O.FIRST_HOLDER_PIN") != "") { OtherDetails = "PINCODE:" + GetControlValue("O.FIRST_HOLDER_PIN"); }
                        else if (GetControlValue("O.SECOND_HOLDER_MOBILENO") != "") { OtherDetails = "MOBILE:" + GetControlValue("O.SECOND_HOLDER_MOBILENO"); }
                        else if (GetControlValue("O.SECOND_HOLDER_GENDER") != "") { OtherDetails = "GENDER:" + GetControlValue("O.SECOND_HOLDER_GENDER"); }
                    }

                    if (FieldName == "O.THIRD_HOLDER_AADHAAR" && sValue != "")
                    {
                        if (GetControlValue("O.THIRD_HOLDER_DOB") != "" && GetControlValue("O.THIRD_HOLDER_DOB") != "dd/mm/yyyy")
                        {
                            IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                            DateTime dateVal = DateTime.Parse(GetControlValue("O.THIRD_HOLDER_DOB"), culture);
                            OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                        }
                        else if (GetControlValue("O.THIRD_HOLDER_NAME") != "") { OtherDetails = "NAME:" + GetControlValue("O.THIRD_HOLDER_NAME"); }
                        //else if (GetControlValue("O.FIRST_HOLDER_PIN") != "") { OtherDetails = "PINCODE:" + GetControlValue("O.FIRST_HOLDER_PIN"); }
                        else if (GetControlValue("O.THIRD_HOLDER_MOBILENO") != "") { OtherDetails = "MOBILE:" + GetControlValue("O.THIRD_HOLDER_MOBILENO"); }
                        else if (GetControlValue("O.THIRD_HOLDER_GENDER") != "") { OtherDetails = "GENDER:" + GetControlValue("O.THIRD_HOLDER_GENDER"); }
                    }

                    if (FieldName == "N.FIRST_NOMINEE_AADHAR" && sValue != "")
                    {
                        if (GetControlValue("O.MINOR_NOMINEE_DOB") != "" && GetControlValue("O.MINOR_NOMINEE_DOB") != "dd/mm/yyyy")
                        {
                            IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                            DateTime dateVal = DateTime.Parse(GetControlValue("O.MINOR_NOMINEE_DOB"), culture);
                            OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                        }
                        else if (GetControlValue("O.MINOR_HOLDER_NOMINEE_NAME") != "") { OtherDetails = "NAME:" + GetControlValue("O.MINOR_HOLDER_NOMINEE_NAME"); }
                        else if (GetControlValue("O.NOMINEE_GUARDIAN_PIN") != "") { OtherDetails = "PINCODE:" + GetControlValue("O.NOMINEE_GUARDIAN_PIN"); }
                        else if (GetControlValue("N.FIRST_NOMINEE_MOBILE_NO") != "") { OtherDetails = "MOBILE:" + GetControlValue("N.FIRST_NOMINEE_MOBILE_NO"); }
                        //else if (GetControlValue("O.THIRD_HOLDER_GENDER") != "") { OtherDetails = "GENDER:" + GetControlValue("O.THIRD_HOLDER_GENDER"); }
                    }

                    if (FieldName == "N.SECOND_NOMINEE_AADHAR" && sValue != "")
                    {
                        if (GetControlValue("N.SECOND_NOMINEE_DOB") != "" && GetControlValue("N.SECOND_NOMINEE_DOB") != "dd/mm/yyyy")
                        {
                            IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                            DateTime dateVal = DateTime.Parse(GetControlValue("N.SECOND_NOMINEE_DOB"), culture);
                            OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                        }
                        else if (GetControlValue("N.SECOND_NOMINEE_NAME") != "") { OtherDetails = "NAME:" + GetControlValue("N.SECOND_NOMINEE_NAME"); }
                        else if (GetControlValue("N.SECOND_NOMINEE_PIN") != "") { OtherDetails = "PINCODE:" + GetControlValue("N.SECOND_NOMINEE_PIN"); }
                        else if (GetControlValue("N.SECOND_NOMINEE_MOBILE_NO") != "") { OtherDetails = "MOBILE:" + GetControlValue("N.SECOND_NOMINEE_MOBILE_NO"); }
                        //else if (GetControlValue("O.THIRD_HOLDER_GENDER") != "") { OtherDetails = "GENDER:" + GetControlValue("O.THIRD_HOLDER_GENDER"); }
                    }

                    if (FieldName == "N.THIRD_NOMINEE_AADHAR" && sValue != "")
                    {
                        if (GetControlValue("N.THIRD_NOMINEE_DOB") != "" && GetControlValue("N.THIRD_NOMINEE_DOB") != "dd/mm/yyyy")
                        {
                            IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                            DateTime dateVal = DateTime.Parse(GetControlValue("N.THIRD_NOMINEE_DOB"), culture);
                            OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                        }
                        else if (GetControlValue("N.THIRD_NOMINEE_NAME") != "") { OtherDetails = "NAME:" + GetControlValue("N.THIRD_NOMINEE_NAME"); }
                        else if (GetControlValue("N.THIRD_NOMINEE_PIN") != "") { OtherDetails = "PINCODE:" + GetControlValue("N.THIRD_NOMINEE_PIN"); }
                        else if (GetControlValue("N.THIRD_NOMINEE_MOBILE_NO") != "") { OtherDetails = "MOBILE:" + GetControlValue("N.THIRD_NOMINEE_MOBILE_NO"); }
                        //else if (GetControlValue("O.THIRD_HOLDER_GENDER") != "") { OtherDetails = "GENDER:" + GetControlValue("O.THIRD_HOLDER_GENDER"); }
                    }

            if (FieldName == "N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR" && sValue != "")
            {
                if (GetControlValue("O.MINOR_NOMINEE_GUARDIAN_NAME") != "") { OtherDetails = "NAME:" + GetControlValue("O.MINOR_NOMINEE_GUARDIAN_NAME"); }
                else if (GetControlValue("N.MINOR_NOMINEE_GUARDIAN_PIN") != "") { OtherDetails = "PINCODE:" + GetControlValue("N.MINOR_NOMINEE_GUARDIAN_PIN"); }
                else if (GetControlValue("N.MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE") != "") { OtherDetails = "MOBILE:" + GetControlValue("N.MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE"); }                
            }
            if (FieldName == "N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR" && sValue != "")
            {
                if (GetControlValue("N.MINOR_SECOND_NOMINEE_GUARDIAN_NAME") != "") { OtherDetails = "NAME:" + GetControlValue("N.MINOR_SECOND_NOMINEE_GUARDIAN_NAME"); }
                else if (GetControlValue("N.MINOR_SECOND_NOMINEE_GUARDIAN_PIN") != "") { OtherDetails = "PINCODE:" + GetControlValue("N.MINOR_SECOND_NOMINEE_GUARDIAN_PIN"); }
                else if (GetControlValue("N.MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE") != "") { OtherDetails = "MOBILE:" + GetControlValue("N.MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE"); }
            }
            if (FieldName == "N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR" && sValue != "")
            {
                if (GetControlValue("N.MINOR_THIRD_NOMINEE_GUARDIAN_NAME") != "") { OtherDetails = "NAME:" + GetControlValue("N.MINOR_THIRD_NOMINEE_GUARDIAN_NAME"); }
                else if (GetControlValue("N.MINOR_THIRD_NOMINEE_GUARDIAN_PIN") != "") { OtherDetails = "PINCODE:" + GetControlValue("N.MINOR_THIRD_NOMINEE_GUARDIAN_PIN"); }
                else if (GetControlValue("N.MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE") != "") { OtherDetails = "MOBILE:" + GetControlValue("N.MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE"); }
            }
            /*  }
          }*/
            return OtherDetails;
        }
        private void btnGetToken_ServerClick(object sender, System.EventArgs e)
        {
            StringBuilder sbColumnsData = (StringBuilder)Session["sbColumns"];

            string sFieldName = "", sValue = "";
            if (sbColumnsData.Length > 0)
            {
                string[] arrColumnName = sbColumnsData.ToString().Split(',');
                string OtherDetails = "";
                sbValues.Length = 0;
                dsData = (DataSet)Session["dsData"];
               
                for (int i = 0; i < arrColumnName.Length; i++)
                {
                    sFieldName = arrColumnName[i].ToString().ToUpper();
                    sValue = GetControlValue(sFieldName);

                    if ((sFieldName == "O.FIRST_HOLDER_AADHAAR" && sValue != "") || (sFieldName == "O.SECOND_HOLDER_AADHAAR" && sValue != "") || (sFieldName == "O.THIRD_HOLDER_AADHAAR" && sValue != "") ||
                        (sFieldName == "N.FIRST_NOMINEE_AADHAR" && sValue != "") || (sFieldName == "N.SECOND_NOMINEE_AADHAR" && sValue != "") || (sFieldName == "N.THIRD_NOMINEE_AADHAR" && sValue != "") ||
                        (sFieldName == "N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR" && sValue != "") || (sFieldName == "N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR" && sValue != "") || (sFieldName == "N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR" && sValue != ""))
                    {
                        OtherDetails = SetOtherDetails(sFieldName);
                        //string message = cs.GetTokenFromAadhar(sValue, ref AadharValutNo,sFieldName);
                        string AadharValutNo = GetToken(sValue, dsData.Tables[0].Select("FIELD_NAME = '" + sFieldName + "'")[0]["CONTROL_TEXT"].ToString(), OtherDetails);
                        //FillControlValue("O.FIRST_HOLDER_AADHAR_VAULT_NO", AadharValutNo, "String");
                        //DataRow row = dsData.Tables[1].Rows[0];
                        //row[sFieldName] = sValue;
                        //						if(dsData.Tables[1].Rows.Count>0)
                        //						{
                        //							dsData.Tables[1].Rows[0][sFieldName] = sValue;
                        //						}
                        for (int ia = 0; ia < AADHAARFieldVaultFieldMapping.GetLength(0); ia++)
                        {
                            if (AADHAARFieldVaultFieldMapping[ia, 0] == sFieldName)
                            {
                                //row[AADHAARFieldVaultFieldMapping[ia,1]] = AadharValutNo;
                                //row[AADHAARFieldVaultFieldMapping[sFieldName,1]] = AadharValutNo;
                                foreach (DataRow rowCV in dtFieldControlValue.Select("FieldCtrlName='" + AADHAARFieldVaultFieldMapping[ia, 1] + "'"))
                                {
                                    rowCV["FieldCtrlValue"] = AadharValutNo;
                                }
                                break;
                            }
                        }
                        Session["dsData"] = dsData;
                        Session["dtFieldControlValue"] = dtFieldControlValue;
                    }
                    ManageStateForModifiableFieldDetails(dsData);
                    LoadControls();
                    FillForm();
                }
            }
        }

        private void btnGetAadhar_ServerClick(object sender, System.EventArgs e)
        {
            StringBuilder sbColumnsData = (StringBuilder)Session["sbColumns"];

            string sFieldName = "", sValue = "";
            if (sbColumnsData.Length > 0)
            {
                string[] arrColumnName = sbColumnsData.ToString().Split(',');

                sbValues.Length = 0;
                dsData = (DataSet)Session["dsData"];
                for (int i = 0; i < arrColumnName.Length; i++)
                {
                    sFieldName = arrColumnName[i].ToString().ToUpper();
                    sValue = GetControlValue(sFieldName);

                    if ((sFieldName == "O.FIRST_HOLDER_AADHAR_VAULT_NO" && sValue != "") || (sFieldName == "O.SECOND_HOLDER_AADHAR_VAULT_NO" && sValue != "") || (sFieldName == "O.THIRD_HOLDER_AADHAR_VAULT_NO" && sValue != "") ||
                        (sFieldName == "N.FIRST_NOMINEE_AADHAR_VAULT_NO" && sValue != "") || (sFieldName == "N.SECOND_NOMINEE_AADHAR_VAULT_NO" && sValue != "") || (sFieldName == "N.THIRD_NOMINEE_AADHAR_VAULT_NO" && sValue != "") ||
                        (sFieldName == "N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO" && sValue != "") || (sFieldName == "N.MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO" && sValue != "") || (sFieldName == "N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO" && sValue != ""))
                    {
                        string AadharId = GetAadhar(sValue, dsData.Tables[0].Select("FIELD_NAME = '" + sFieldName + "'")[0]["CONTROL_TEXT"].ToString());
                        //DataRow row = dsData.Tables[1].Rows[0];
                        //row[sFieldName] = sValue;
                        //						if(dsData.Tables[1].Rows.Count>0)
                        //						{
                        //							dsData.Tables[1].Rows[0][sFieldName] = sValue;
                        //						}
                        for (int ia = 0; ia < AADHAARFieldVaultFieldMapping.GetLength(0); ia++)
                        {
                            if (AADHAARFieldVaultFieldMapping[ia, 1] == sFieldName)
                            {
                                //row[AADHAARFieldVaultFieldMapping[ia,0]] = AadharId;
                                foreach (DataRow rowCV in dtFieldControlValue.Select("FieldCtrlName='" + AADHAARFieldVaultFieldMapping[ia, 0] + "'"))
                                {
                                    rowCV["FieldCtrlValue"] = AadharId;
                                }
                                break;
                            }
                        }

                        Session["dsData"] = dsData;
                        Session["dtFieldControlValue"] = dtFieldControlValue;
                    }
                }
                ManageStateForModifiableFieldDetails(dsData);
                LoadControls();
                FillForm();
            }
        }

        private string GetToken(string AadharID, string AadharIdentifier, string OtherDetails)
        {
            string AadharVaultNo = "";
          /*  string OtherDetails = "";
			if (DOB != "" && DOB != "dd/mm/yyyy") 
			{
				IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
				DateTime dateVal = DateTime.Parse(DOB, culture);
				OtherDetails = "DOB:"+ dateVal.ToString("yyyy-MM-dd"); 
			}
            else if (Name != "") { OtherDetails = "NAME:" + Name; }
            else if (Pincode != "") { OtherDetails = "PINCODE:" + Pincode; }
            else if (Mobile != "") { OtherDetails = "MOBILE:" + Mobile; }
            else if (Gender != "") { OtherDetails = "GENDER:" + Gender; }*/
            TokenizerSOAPServiceCall cs = new TokenizerSOAPServiceCall();
			cs.LogPath = Application["RPT_FILES_PATH"].ToString();
			cs.UserID = ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId;
			cs.PageName = this.Page.ToString();
            
             message = cs.GetTokenFromAadhar(AadharID, OtherDetails, ref AadharVaultNo, AadharIdentifier);
            if (message.ToUpper() != "SUCCESS")
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), AadharVaultNo);
                string sMsg = "<script> alert(\"" + message + "\") </script>";
                Page.RegisterClientScriptBlock("Script", sMsg);
                AadharVaultNo = "";
            }
            hdnCurrenttab.Value = "1024";
            return AadharVaultNo;
        }
        private string GetAadhar(string AadharVaultNo, string AadharIdentifier)
        {
            string AadharID = "";
            TokenizerSOAPServiceCall cs = new TokenizerSOAPServiceCall();
			cs.LogPath = Application["RPT_FILES_PATH"].ToString();
			cs.UserID = ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId;
			cs.PageName = this.Page.ToString();

            string message = cs.GetAadharFromToken(AadharVaultNo, ref AadharID, AadharIdentifier);
            if (message.ToUpper() != "SUCCESS")
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), AadharID);
                string sMsg = "<script> alert(\"" + message + "\") </script>";
                Page.RegisterClientScriptBlock("Script", sMsg);
                AadharID = "";
            }
            hdnCurrenttab.Value = "1024";
            return AadharID;
        }
    }
}
