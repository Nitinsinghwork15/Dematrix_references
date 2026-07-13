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
using System.Xml;
using System.Configuration;
using System.Collections.Generic;
using eDPBOS.Core.Components;

namespace eDPBOS.CDSL
{
    /// <summary>
    /// Summary description for ClientAccountModification.
    /// </summary>
    public class ClientAccountModification : System.Web.UI.Page
    {
        private eDPBOS.ConnectionManager oConnMngr = null;
        private eDPBOS.ConnectionManager oCDSLMngr = null;
        private eDPBOS.UserSession oUserSession = null;
        private System.Data.SqlClient.SqlConnection oSYSCon = null;
        private System.Data.SqlClient.SqlConnection oCDSLCon = null;
        private bool bSessionExpired = false;
        protected ArrayList POADetails = new ArrayList();
        protected ArrayList Signatories = new ArrayList();
        protected ArrayList TrustCMIDMappings = new ArrayList();
        protected ArrayList oldTrustCMIDMappings = new ArrayList();
        protected System.Web.UI.WebControls.Button Button1;
        protected System.Web.UI.WebControls.TextBox TextBox1;

        private Int64 iModificationFor = 0;
        private DataSet dsData = null;
        private DataTable dtFieldControlValue = null;

        private DataSet dsValidation = null;
        string sUserId = "";
        int iBoStatus = 0;
        bool MaskedFields = false;

        StringBuilder sbColumns = new StringBuilder();
        StringBuilder sbSPParameters = new StringBuilder();
        StringBuilder sbValues = new StringBuilder();

        private cClientAccountModification cliAccMod = null;
        private AccountManager oAM = null;
        private AccountManager oAMSYS = null;
        private BOMaster Bomaster = null;
        //private CDSLBOMaster oBoMaster = null;
        //private eDPBOS.CDSL.IndAccount indAct = null;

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
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkPOAFlag;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnAcctId;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnIS_ACHOLDER_MINOR;
        protected System.Web.UI.WebControls.Panel pnlHolderAuthFlag;
        protected System.Web.UI.WebControls.TextBox txtDpId;
        protected System.Web.UI.HtmlControls.HtmlInputText txtTotalNoOfImages;
        protected System.Web.UI.HtmlControls.HtmlSelect lstPOANumber;
        protected System.Web.UI.HtmlControls.HtmlSelect lstImageNoClient;
        protected System.Web.UI.HtmlControls.HtmlSelect lstImageSrc;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnImageSrcNo;
        protected System.Web.UI.HtmlControls.HtmlImage imgPoaSign;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnMappedPOAId;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefPOAId;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnStatusCode;
        protected System.Web.UI.HtmlControls.HtmlImage imgClientSign;
        protected System.Web.UI.HtmlControls.HtmlTable tblOCMIDs;
        protected System.Web.UI.HtmlControls.HtmlTable tblCMIDs;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRefCMIDs;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdCMIDs;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkoldTrustSupport;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkTrustSupport;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnStatus;
        protected System.Web.UI.HtmlControls.HtmlInputText txtReceiptDate;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetToken;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadhar;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHldrCity;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHldrCitySecHold;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHldrCityThrdHold;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHldrCityPerAdd;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHldrCityNom;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHldrCitySecNom;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHldrCityThrdNom;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHldrCityNomGuard;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHldrCitySecNomGuard;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHldrCityThrdNomGuard;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHldrCityGuard;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHldrCityCorpAdd;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrenttab;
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
            this.btnNew.ServerClick += new System.EventHandler(this.btnNew_ServerClick);
            this.btnGetToken.ServerClick += new System.EventHandler(this.btnGetToken_ServerClick);
            this.btnGetAadhar.ServerClick += new System.EventHandler(this.btnGetAadhar_ServerClick);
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
            //indAct = new IndAccount();
            //oBoMaster = new CDSLBOMaster();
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

            oAM.dataConnection = this.oCDSLCon;
            Bomaster.DataConnection = this.oSYSCon;
            oAMSYS.dataConnection = this.oSYSCon;
            //indAct.dataConnectionCDSL = this.oCDSLCon;
            //oBoMaster.DataConnection = oCDSLCon;
            cliAccMod.MasterConnection = this.oCDSLCon;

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
                Session.Add("sbSPParameters", sbSPParameters);
                Session.Add("sbValues", sbValues);
                Session.Add("dtFieldControlValue", dtFieldControlValue);
                Session.Add("POADetails", POADetails);
                Session.Add("Signatories", Signatories);

                InitFieldMapping();

                hdnClientId.Value = "";
                hdnModificationId.Value = "-1";

                PrepareFieldControlDataStructure();

                CDSLBOMaster oBoMstr = new CDSLBOMaster();
                oBoMstr.ConnCdsl = this.oCDSLCon;
                DPInfo oDPInfo = oBoMstr.GetDPDetails();
                txtDpId.Text = oDPInfo.Id.ToString();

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
            AADHAARFieldVaultFieldMapping = new Dictionary<string, string>();
            AADHAARFieldVaultFieldMapping.Add("01C.UNIQUE_IDENTIFICATION_NUMBER", "01C.AADHAR_VAULT_NO");
            AADHAARFieldVaultFieldMapping.Add("02C.UNIQUE_IDENTIFICATION_NUMBER", "02C.AADHAR_VAULT_NO");
            AADHAARFieldVaultFieldMapping.Add("03C.UNIQUE_IDENTIFICATION_NUMBER", "03C.AADHAR_VAULT_NO");
            AADHAARFieldVaultFieldMapping.Add("06C.UNIQUE_IDENTIFICATION_NUMBER", "06C.AADHAR_VAULT_NO");
            AADHAARFieldVaultFieldMapping.Add("6002C.UNIQUE_IDENTIFICATION_NUMBER", "6002C.AADHAR_VAULT_NO");
            AADHAARFieldVaultFieldMapping.Add("6003C.UNIQUE_IDENTIFICATION_NUMBER", "6003C.AADHAR_VAULT_NO");
            //AADHAARFieldVaultFieldMapping.Add("N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR", "N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO");
            //AADHAARFieldVaultFieldMapping.Add("N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR", "N.MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO");
            //AADHAARFieldVaultFieldMapping.Add("N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR", "N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO");

        }
        private bool PopulateScreen()
        {
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "PopulateScreen() Start : ");
            iBoStatus = 1008;

            long iClientId = Convert.ToInt64(hdnClientId.Value);
            int iModificationId = Convert.ToInt32(hdnModificationId.Value);
            bool isSignModify = false; // Added for the check Signature modification request is only for datagroup of Signature MOdification alone
            string sModificationForCSV = "";
            if (Request.Form["chkModificationFor"] != null)
                sModificationForCSV = Request.Form["chkModificationFor"].ToString();

            if (sModificationForCSV == "64")
                isSignModify = true;

            cliAccMod.GetClientModificationData(iClientId, ref iModificationId, ref sModificationForCSV, ref iBoStatus, ref dsData);
            Session["dsData"] = dsData;
            hdnModificationId.Value = iModificationId.ToString();
            hdnModificationForCSV.Value = sModificationForCSV;
            string[] arrModificationFor = sModificationForCSV.Split(',');

            // Code added for checking Signature modification request is only for datagroup of Signature MOdification alone
            if (arrModificationFor.Length > 1)
            {
                for (int i = 0; i < arrModificationFor.Length; i++)
                {
                    if (arrModificationFor[i] == "64")
                    {
                        if (isSignModify)
                            lblMessage.Text = "Data already modified for this client. Please release modified data and then modify Signature.";
                        else
                            lblMessage.Text = "Signature already modified for this client. Please release modified signature and then modify data.";
                        return false;
                    }
                }
            }

            string sStatus = "";
            hdnStatus.Value = iBoStatus.ToString();
            switch (iBoStatus)
            {
                case 1008: sStatus = "Modified"; break;
                case 1009: sStatus = "Released"; break;
                case 1004: sStatus = "Exported"; break;
                case 1010: sStatus = "Exported"; break;
                case 1013: sStatus = "Rejected"; break;
                case 1003: sStatus = "Cancelled"; break;
                case 1006: sStatus = "Rejected at CDAS Import"; break;
                case 1007: sStatus = "Captured At CDAS"; break;

            }

            if (hdnModificationId.Value != "-1")
                tdStatusBar.InnerHtml = "<span style='color:white'>Modification Id = " + hdnModificationId.Value + " Status = " + sStatus + "</span>";

            sModificationForCSV = "";
            if (Request.Form["chkModificationFor"] != null)
                sModificationForCSV = Request.Form["chkModificationFor"].ToString();


            //check if the modification is only for types 256,128,64 and no other types then skip the call for ManageStateForModifiableFieldDetails as there are no controls
            if (sModificationForCSV.Replace("256", "").Replace("128", "").Replace("64", "").Replace(",", "").Length == 0)
            {
                ManageStateForModifiableFieldDetails(dsData);
            }
            else
            {
                if (dsData == null || dsData.Tables.Count == 0 || dsData.Tables[0].Rows.Count == 0)
                {
                    lblMessage.Text = "Modification field details are not available for selected criteria, please check the selections and client id";
                    return false;
                }
                else
                {
                    ManageStateForModifiableFieldDetails(dsData);
                }
            }

            LoadControls();
            FillForm();
            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "PopulateScreen() End : ");
            return true;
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
            DataTable dtModificationTypeList = cliAccMod.getModificationForTypes();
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
            if (bSessionExpired)
            {
                string sClientScript;
                sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT", sClientScript);
            }
            else if (sbMask != null && sbMask.ToString() != "")
                this.RegisterStartupScript("MASKING", "<script type='text/javascript'>" + Environment.NewLine + "function addhandlers(){" + Environment.NewLine + sbMask.ToString() + "}</script>");
        }

        public void InitConnection()
        {
            oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString(), Application["SYS_DATABASE"].ToString());
            oCDSLMngr = new eDPBOS.ConnectionManager(Application["CDSL_DB_SERVER"].ToString(), Application["CDSL_DATABASE"].ToString());
            oUserSession = (UserSession)Session["USER_SESSION"];

            if (oUserSession == null)
            {
                oSYSCon = oConnMngr.GetDefaultDBConnection();
                oCDSLCon = oCDSLMngr.GetDefaultDBConnection();
                bSessionExpired = true;
                return;
            }
            else
            {
                sUserId = oUserSession.UserId.Trim();
                oSYSCon = oConnMngr.GetDBConnection("eDPBOS_" + sUserId.ToUpper());
                oCDSLCon = oCDSLMngr.GetDBConnection("eDPBOS_" + sUserId.ToUpper());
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
                        {
                            try
                            {
                                sValue = Convert.ToDateTime(sValue).ToString("dd/MM/yyyy");
                            }
                            catch (Exception ex)
                            {
                                PopulateError("<LI>" + ex.Message + "</li>");
                                lblMessage.Text = ex.Message;
                            }
                        }
                    }
                    lbl.Text = "";
                    if (lbl.ID.IndexOf("OLD_") != -1 && sValue != "")
                    {
                        Control newctrl = pnlMain.FindControl(sFieldName.Substring(4));
                        if (newctrl != null)
                            lbl.Text = GetOldCtrlDescription(sFieldName.Substring(4), sValue);
                        if (lbl.Text == "")
                            lbl.Text = sValue;

                        if (lbl.Text.ToUpper() == "Y")
                            lbl.Text = "Yes";
                        else if (lbl.Text.ToUpper() == "N")
                            lbl.Text = "No";
                        //KAJAL
                        if (MaskedFields == true)
                        {
                            if ((sFieldName == "01C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "02C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "03C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") ||
                                (sFieldName == "06C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "6002C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "6003C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != ""))
                            {
                                lbl.Text = EncryptAdhar(sValue);
                            }
                        }
                        //END
                    }
                    break;

                case "TEXTBOX":
                    TextBox txt = (TextBox)ctrl;
                    if (sMaskingType.ToUpper() == "DATE")
                    {
                        if (sValue == "dd/mm/yyyy" || sValue == "")
                            sValue = "dd/mm/yyyy";
                        else
                            try
                            {
                                sValue = Convert.ToDateTime(sValue).ToString("dd/MM/yyyy");
                            }
                            catch (Exception ex)
                            {
                                PopulateError("<LI>" + ex.Message + "</li>");
                                lblMessage.Text = "Invalid Date for " + sFieldName.Substring(4, sFieldName.Length - 4) + ". " + ex.Message;
                            }
                    }
                    //KAJAL
                    if (MaskedFields == true)
                    {
                        if ((sFieldName == "01C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "02C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "03C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") ||
                            (sFieldName == "06C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "6002C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "6003C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != ""))
                        {
                            sValue = EncryptAdhar(sValue);
                        }
                    }
                    //end
                    // Show branch name in case BRANCH CODE is selected
                    if (sFieldName == "01B.BRANCH_CODE" && sValue != "")
                    {
                        TextBox txtBranchName = (TextBox)pnlMain.FindControl("01B.BRANCH_NAME");
                        txtBranchName.Text = cliAccMod.GetMasterTableDescription("BRANCH_CODE", sValue);
                    }
                    txt.Text = sValue;
                    //Added By Chandani 0n 28-12-2016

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
                    //End
                    break;

                case "DROPDOWNLIST":
                    DropDownList ddl = (DropDownList)ctrl;
                    ddl.SelectedIndex = 0;
                    try { sValue = Convert.ToInt32(sValue).ToString(); }
                    catch { }
                    if (sValue != "") ddl.SelectedValue = sValue;
                    //Added By Chandani 0n 28-12-2016
                    Control ctrld = pnlMain.FindControl("OLD_" + sFieldName);
                    if (ctrld == null) break;
                    Label lbld = (Label)ctrld;
                    if ((ddl.SelectedItem.Text.Trim() == "--Select--" || ddl.SelectedItem.Text.Trim() == "-- Select --" || ddl.SelectedItem.Text.Trim() == "Select"))
                    {
                        break;
                    }

                    if ((ddl.SelectedItem.Text.Trim() != "--Select--") && lbld.Text.Trim() != ddl.SelectedItem.Text.Trim())
                    {
                        ddl.BackColor = System.Drawing.Color.Orange;
                    }
                    if ((ddl.SelectedItem.Text.Trim() != "-- Select --") && lbld.Text.Trim() != ddl.SelectedItem.Text.Trim())
                    {
                        ddl.BackColor = System.Drawing.Color.Orange;
                    }
                    if ((ddl.SelectedItem.Text.Trim() != "Select") && lbld.Text.Trim() != ddl.SelectedItem.Text.Trim())
                    {
                        ddl.BackColor = System.Drawing.Color.Orange;
                    }

                    //End                 
                    break;

                case "RADIOBUTTONLIST":
                    RadioButtonList rdolst = (RadioButtonList)ctrl;
                    rdolst.SelectedIndex = 0;
                    try { sValue = Convert.ToInt32(sValue).ToString(); }
                    catch { }
                    try { if (sValue != "") rdolst.SelectedValue = sValue; }
                    catch { }
                    break;

                case "CHECKBOX":
                    CheckBox chk = (CheckBox)ctrl;
                    string sFlag = (sValue == "" || sValue == "N") ? "N" : "Y";

                    Control ctrldummy = pnlMain.FindControl("DUMMY_" + sFieldName);
                    if (ctrldummy != null)
                    {
                        CheckBox chkdummy = (CheckBox)ctrldummy;
                        chkdummy.Checked = (sFlag == "Y");
                        //Added By Chandani 0n 28-12-2016
                        Control ctrlc = pnlMain.FindControl("OLD_" + sFieldName);
                        if (ctrlc == null) break;
                        Label lblc = (Label)ctrlc;
                        if ((lblc.Text == "N" && chkdummy.Checked) || (lblc.Text == "" && chkdummy.Checked) || (lblc.Text == "Y" && (chkdummy.Checked == false)))
                        {
                            chkdummy.BackColor = System.Drawing.Color.Orange;
                        }
                        //End
                    }
                    break;

                case "CHECKBOXLIST":
                    CheckBoxList chklst = (CheckBoxList)ctrl;
                    chklst.SelectedIndex = 0;
                    try { sValue = Convert.ToInt32(sValue).ToString(); }
                    catch { }
                    try { if (sValue != "") chklst.SelectedValue = sValue; }
                    catch { }
                    break;

                case "HTMLINPUTHIDDEN":
                    HtmlInputHidden hdn = (HtmlInputHidden)ctrl;
                    hdn.Value = sValue;
                    break;
            }
        }

        //retrieves value of control based on field name
        private string GetControlValue(string sFieldName)
        {
            string sValue = "";
            if (Request.Form[sFieldName] != null)
            {
                sValue = Request.Form[sFieldName].ToString().Trim().Trim();

                // Handle date value
                if (sValue.Length == 10 && sValue[2] == '/' && sValue[5] == '/' && sValue != "dd/mm/yyyy")
                    sValue = sValue.Substring(6) + "-" + sValue.Substring(3, 2) + "-" + sValue.Substring(0, 2);
            }
            return sValue;
        }

        private HtmlButton GetHelpListButton(string sCtrlName)
        {


            string[,] arrHelpList =
            {
                {"BRANCH_CODE", "cmdBranchSearch", "cmdBranchSearch_onclick()"},
                {"NATURE_OF_BUSINESS", "cmdBusinessNatureHelp", "cmdBusinessNatureHelp_Onclick()"},
                {"GROUP_CODE", "cmdGroupSearch", "cmdGroupSearch_onclick()"},
                {"CHARGE_BANK_BRANCH_CODE", "cmdChrgsBnkSearch", "cmdChrgsBnkSearch_onclick()"},
                {"DIV_BANK_CODE", "cmdDivBankSearch", "cmdDivBankSearch_onClick('IFSC')"},
                {"BILL_RATE_CODE", "cmdBillScheme", "cmdBillScheme_onclick()"},
                {"FRANCHISE_CODE", "cmdSearchFranchise", "cmdSearchFranchise_onclick()"},
                {"OTHER_BANK_CODE", "cmdFirstNomineeBankSearch", "cmdDivBankSearch_onClick('First')"}
             //   {"OTHER_BANK_CODE", "cmdSecondNomineeBankSearch", "cmdDivBankSearch_onClick('Second')"},
             //  {"OTHER_BANK_CODE", "cmdThirdNomineeBankSearch", "cmdDivBankSearch_onClick('Third')"}
               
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

        //Added by chandni
        private HtmlButton GetHelpListButtonForCountryandISD(string sCtrlName)
        {
            string[,] arrHelpList =
            {
                //1 st,2nd ,3rd Holder HelpList
                {"01C.COUNTRY", "cmdFirstHldCountryISOCODESearch", "cmdFirstHldCountryISOCODESearch_onClick()"},
                {"01C.PRI_MOB_ISDCODE", "cmdFirstHldPriMobISOCODESearch", "cmdFirstHldPriMobISOCODESearch_onClick()"},
                {"01C.SEC_ISDCODE", "cmdFirstHldSecISOCODESearch", "cmdFirstHldSecISOCODESearch_onClick()"},
                {"02C.PRI_MOB_ISDCODE", "cmdSecHldPriMobISOCODESearch", "cmdSecHldPriMobISOCODESearch_onClick()"},
                {"02C.SEC_ISDCODE", "cmdSecHldSecISOCODESearch", "cmdSecHldSecISOCODESearch_onClick()"},
                {"03C.PRI_MOB_ISDCODE", "cmdThirdHldPriMobISOCODESearch", "cmdThirdHldPriMobISOCODESearch_onClick()"},
                {"03C.SEC_ISDCODE", "cmdThirdHldSecISOCODESearch", "cmdThirdHldSecISOCODESearch_onClick()"},
                 {"02C.COUNTRY", "cmdSecHldCountryISOCODESearch", "cmdSecHldCountryISOCODESearch_onClick()"},
                 {"03C.COUNTRY", "cmdThirdHldCountryISOCODESearch", "cmdThirdHldCountryISOCODESearch_onClick()"},

                //1 st,2 nd, 3rd Nominee HelpList
                {"06C.COUNTRY", "cmdFirstNomineeCountryISOCODESearch", "cmdFirstNomineeCountryISOCODESearch_onClick()"},
                {"06C.PRI_MOB_ISDCODE", "cmdFirstNomineePriMobISOCODESearch", "cmdFirstNomineePriMobISOCODESearch_onClick()"},
                {"6002C.COUNTRY", "cmdSecNomineeCountryISOCODESearch", "cmdSecNomineeCountryISOCODESearch_onClick()"},
                {"6002C.PRI_MOB_ISDCODE", "cmdSecNomineePriMobISOCODESearch", "cmdSecNomineePriMobISOCODESearch_onClick()"},
                {"6003C.COUNTRY", "cmdThirdNomineeCountryISOCODESearch", "cmdThirdNomineeCountryISOCODESearch_onClick()"},
                {"6003C.PRI_MOB_ISDCODE", "cmdThirdNomineePriMobISOCODESearch", "cmdThirdNomineePriMobISOCODESearch_onClick()"},
                //1 st,2 nd, 3rd Minor Nominee Guardian HelpList
                {"08C.COUNTRY", "cmdFstMinorNomGuarCountryISOCODESearch", "cmdFstMinorNomGuarCountryISOCODESearch_onClick()"},
                {"08C.PRI_MOB_ISDCODE", "cmdFstMinorNomGuarPriMobISOCODESearch", "cmdFstMinorNomGuarPriMobISOCODESearch_onClick()"},
                {"8002C.COUNTRY", "cmdSecMinorNomGuarCountryISOCODESearch", "cmdSecMinorNomGuarCountryISOCODESearch_onClick()"},
                {"8002C.PRI_MOB_ISDCODE", "cmdSecMinorNomGuarPriMobISOCODESearch", "cmdSecMinorNomGuarPriMobISOCODESearch_onClick()"},
                {"8003C.COUNTRY", "cmdTrhMinorNomGuarCountryISOCODESearch", "cmdTrhMinorNomGuarCountryISOCODESearch_onClick()"},
                {"8003C.PRI_MOB_ISDCODE", "cmdTrhMinorNomGuarPriMobISOCODESearch", "cmdTrhMinorNomGuarPriMobISOCODESearch_onClick()"},

                //1 st Holder Guardian HelpList
                 {"07C.COUNTRY", "cmdFstHldGuarCountryISOCODESearch", "cmdFstHldGuarCountryISOCODESearch_onClick()"},
                 {"07C.PRI_MOB_ISDCODE", "cmdFstHldGuarPriMobISOCODESearch", "cmdFstHldGuarPriMobISOCODESearch_onClick()"},
                // 1 st Holder Local Country for Purpose Code -12
                 {"12C.COUNTRY", "cmdFstHldLocalCountryISOCODESearch", "cmdFstHldLocalCountryISOCODESearch_onClick()"},
                 // 1 st Holder Local Country for Purpose Code -10
                 {"10C.COUNTRY", "cmdFstHldForeignCountryISOCODESearch", "cmdFstHldForeignCountryISOCODESearch_onClick()"},
                 // for City Helplist
                {"01C.CITY", "btnCityHlist", "btnCityHlist_onclick1('01C.ZIP,01C.CITY,01C.CITY_SEQNO,01C.STATE_CODE')"},
                {"02C.CITY", "btnCityHlistSecHold", "btnCityHlist_onclick1('02C.ZIP,02C.CITY,null,null')"},
                {"03C.CITY", "btnCityHlistThrdHold", "btnCityHlist_onclick1('03C.ZIP,03C.CITY,null,null')"},
                {"06C.CITY", "btnCityHlistNom", "btnCityHlist_onclick1('06C.ZIP,06C.CITY,06C.CITY_SEQNO,06C.STATE_CODE')"},
                {"6002C.CITY", "btnCityHlistSecNom", "btnCityHlist_onclick1('6002C.ZIP,6002C.CITY,6002C.CITY_SEQNO,6002C.STATE_CODE')"},
                {"6003C.CITY", "btnCityHlistThrdNom", "btnCityHlist_onclick1('6003C.ZIP,6003C.CITY,6003C.CITY_SEQNO,6003C.STATE_CODE')"},
                {"08C.CITY", "btnCityHlistNomGuard", "btnCityHlist_onclick1('08C.ZIP,08C.CITY,08C.CITY_SEQNO,08C.STATE_CODE')"},
                {"8002C.CITY", "btnCityHlistSecNomGuard", "btnCityHlist_onclick1('8002C.ZIP,8002C.CITY,8002C.CITY_SEQNO,8002C.STATE_CODE')"},
                {"8003C.CITY", "btnCityHlistThrdNomGuard", "btnCityHlist_onclick1('8003C.ZIP,8003C.CITY,8003C.CITY_SEQNO,8003C.STATE_CODE')"},
                {"07C.CITY", "btnCityHlistGuard", "btnCityHlist_onclick1('07C.ZIP,07C.CITY,07C.CITY_SEQNO,07C.STATE_CODE')"},
                {"12C.CITY", "btnCityHlistPerAdd", "btnCityHlist_onclick1('12C.ZIP,12C.CITY,12C.CITY_SEQNO,12C.STATE_CODE')"},
                {"15C.CITY", "btnCityHlistCorpAdd", "btnCityHlist_onclick1('15C.ZIP,15C.CITY,15C.CITY_SEQNO,15C.STATE_CODE')"}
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
        //End

        public void AddCheckbox(ref Control ctrl, ref HtmlTableCell hcell, string sFieldName, string sText)
        {
            ctrl = GetControl("CHECKBOX", 0);
            ctrl.ID = sFieldName;
            hcell.Controls.Add(ctrl);

            // Create dummy checkbox for retriving value in html
            CheckBox dummyctrl = (CheckBox)GetControl("CHECKBOX", 0);
            dummyctrl.ID = "DUMMY_" + sFieldName;
            dummyctrl.Text = sText;
            dummyctrl.Attributes.Add("name", "fnCheckBoxSelection('" + sFieldName + "',this.checked)");
            dummyctrl.Attributes.Add("onclick", "fnCheckBoxSelection('" + sFieldName + "',this.checked)");

            if (sFieldName == "01O.NEGATIVE_NOMINATION_FLAG")
                ((CheckBox)dummyctrl).Attributes.Add("onclick", "NegativeNomination_onclick(true)");

            hcell.Controls.Add(dummyctrl);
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

            string sBENEFICIARY_TYPE = dsData.Tables[2].Rows[0]["BENEFICIARY_TYPE"].ToString().Trim();

            foreach (DataRow rowModType in dsData.Tables[1].Rows)
            {
                iModificationTypeCode = Convert.ToInt32(rowModType["MODIFICATION_TYPE_CODE"]);
                sModificationType = rowModType["MODIFICATION_DESCRIPTION"].ToString();
                //&& iModificationTypeCode !=  128 
                if (iModificationTypeCode != 256 && iModificationTypeCode != 64)
                {
                    tblMod = new HtmlTable();
                    if (iModificationTypeCode == 128)
                        tblMod.ID = "Signatory_tblModType" + iModificationTypeCode.ToString();
                    else if (iModificationTypeCode == 4194304)
                        tblMod.ID = "CmIDMapping_tblModType" + iModificationTypeCode.ToString();
                    else
                        tblMod.ID = "tblModType" + iModificationTypeCode.ToString();

                    tblMod.Border = 1;
                    tblMod.Width = "99%";
                    tblMod.Style["BORDER"] = "black 1px solid";
                    tblMod.Style["MARGIN"] = "1px";
                    if (iModificationTypeCode != 128 || iModificationTypeCode != 4194304)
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

                        if (sFieldName.Equals("01C.UNIQUE_IDENTIFICATION_NUMBER") && (sBENEFICIARY_TYPE.Equals("Corporate") || sBENEFICIARY_TYPE.Equals("CM"))) // Abhay  on 14/Nov/2013 : Aadhar card is not applicable for CM and Corporate type of acc.
                            continue;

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
                        hcell = new HtmlTableCell();

                        if (sCtrlType.ToUpper() == "CHECKBOX")
                            AddCheckbox(ref ctrl, ref hcell, sFieldName, "");

                        else if (sCtrlType.ToUpper() == "CHECKBOXLIST")
                        {
                            DataRow[] FieldRows = dsData.Tables[5].Select("FIELD_NAME='" + sFieldName + "'");
                            string sFieldValue = FieldRows[0][1].ToString();
                            string[] sarrFieldValues = sFieldValue.Split('~');

                            for (int i = 0; i < sarrFieldValues.Length; i += 2)
                                AddCheckbox(ref ctrl, ref hcell, sFieldName + "#" + sarrFieldValues[i], sarrFieldValues[i + 1]);

                            HtmlInputHidden hdn = new HtmlInputHidden();
                            hdn.ID = sFieldName;
                            hcell.Controls.Add(hdn);
                        }

                        else
                        {
                            ctrl = GetControl(sCtrlType, iMaxLength);
                            ctrl.ID = sFieldName;
                            hcell.Controls.Add(ctrl);
                        }

                        // Add helplist
                        //Added by chandni
                        HtmlButton btnHelpList;

                        if (ctrl.ID.Substring(4) == "COUNTRY" || ctrl.ID.Substring(4) == "PRI_MOB_ISDCODE" || ctrl.ID.Substring(4) == "SEC_ISDCODE" || ctrl.ID.Substring(6) == "COUNTRY" || ctrl.ID.Substring(6) == "PRI_MOB_ISDCODE" || ctrl.ID.Substring(6) == "SEC_ISDCODE" || ctrl.ID.Substring(4) == "CITY" || ctrl.ID.Substring(6) == "CITY")
                        {
                            btnHelpList = GetHelpListButtonForCountryandISD(ctrl.ID);
                        }
                        else
                        {
                            btnHelpList = GetHelpListButton(ctrl.ID.Substring(4));
                        }
                        if (btnHelpList != null)
                        {
                            // Add space
                            lbl = new Label();
                            lbl.Text = " ";
                            hcell.Controls.Add(lbl);

                            // Add helplist button
                            hcell.Controls.Add(btnHelpList);

                            if (ctrl.ID == "01B.BRANCH_CODE")
                            {
                                lbl = new Label();
                                lbl.Text = " ";
                                hcell.Controls.Add(lbl);

                                TextBox txt = new TextBox();
                                txt.ID = "01B.BRANCH_NAME";
                                txt.Width = new Unit("250px");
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
                                    case "STRING": sMaskDesc = "new Function (\"eventHandler('STRING','');\")"; break;
                                    case "PHONE": sMaskDesc = "new Function (\"eventHandler('PHONE','\" + getGenericMask('" + sMaskingType + "') + \"');\")"; break;
                                    case "EMAIL": sMaskDesc = "new Function (\"eventHandler('EMAIL','\" + getGenericMask('" + sMaskingType + "') + \"');\")"; break;
                                    case "REFERENCE": sMaskDesc = "new Function (\"eventHandler('NUMBER','\" + getGenericMask('" + sMaskingType + "') + \"');\")"; break;
                                    default: sMaskDesc = "new Function (\"eventHandler('STRING','\" + getGenericMask('" + sMaskingType + "') + \"');\")"; break;
                                }
                                sbMask.Append("document.getElementById('" + sFieldName + "').onkeypress = " + sMaskDesc + ";" + Environment.NewLine);
                            }
                            txt.Attributes.Add("MaskType", sMaskingType);
                        }
                        //kajal
                        if (sFieldName == "01C.ZIP" || sFieldName == "02C.ZIP" || sFieldName == "03C.ZIP" || sFieldName == "06C.ZIP" || sFieldName == "08C.ZIP" || sFieldName == "6002C.ZIP" || sFieldName == "8002C.ZIP" ||
                            sFieldName == "6003C.ZIP" || sFieldName == "8003C.ZIP" || sFieldName == "07C.ZIP" || sFieldName == "12C.ZIP" || sFieldName == "15C.ZIP")
                        {
                            TextBox txt = (TextBox)ctrl;
                            sbMask.Append("document.getElementById('" + sFieldName + "').onblur = new Function(\"PIN_onBlur('" + sFieldName + "');\");" + Environment.NewLine);

                        }
                        //end
                    }
                    if (iModificationTypeCode == 128 || iModificationTypeCode == 4194304)
                        pnlHolderAuthFlag.Controls.Add(tblMod);
                    else
                        pnlMain.Controls.Add(tblMod);
                }
            }
        }

        //Populate Control values for special types like combo, checklist etc
        private void FillForm()
        {
            string sFieldName = "";
            try
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "FillForm() Start: ");
                txtDpId.Text = hdnClientId.Value.Substring(0, 8);
                txtClientId.Text = hdnClientId.Value.Substring(8);
                string sValue = "", sMaskingType = "";

                // Fill static data for controls from table 5
                foreach (DataRow row in dsData.Tables[5].Rows)
                {
                    sFieldName = row["FIELD_NAME"].ToString().ToUpper();
                    string[] arrListItem = row["ALLOWED_VALUES"].ToString().Split('~');

                    DropDownList ddl = null;
                    //				RadioButtonList rdolst = null;
                    //				CheckBoxList chklst = null;

                    Control ctrl = pnlMain.FindControl(sFieldName);
                    string sCtrlType = "";
                    if (ctrl != null)
                        sCtrlType = ctrl.GetType().Name.ToUpper();

                    switch (sCtrlType)
                    {
                        case "DROPDOWNLIST": ddl = (DropDownList)ctrl; ddl.Items.Clear(); break;
                            //					case "RADIOBUTTONLIST": rdolst = (RadioButtonList)ctrl; rdolst.Items.Clear(); break;
                            //					case "CHECKBOXLIST": chklst = (CheckBoxList)ctrl; chklst.Items.Clear(); break;
                    }

                    for (int i = 0; i < arrListItem.Length; i += 2)
                    {
                        ListItem li = new ListItem(arrListItem[i + 1], arrListItem[i]);
                        switch (sCtrlType)
                        {
                            case "DROPDOWNLIST": ddl.Items.Add(li); break;
                                //						case "RADIOBUTTONLIST": rdolst.Items.Add(li); break;
                                //						case "CHECKBOXLIST": chklst.Items.Add(li); break;
                        }
                    }
                }

                // Assign old values from table 7 and above
                if (dsData.Tables[7].Rows.Count != 0 && dsData.Tables[7].Rows[0][0].ToString() != "NOCOLS")
                {
                    for (int tblcnt = 7; tblcnt < dsData.Tables.Count; tblcnt++)
                        foreach (DataColumn col in dsData.Tables[tblcnt].Columns)
                        {
                            DataRow[] row = dsData.Tables[0].Select("FIELD_NAME = '" + col.ColumnName + "'");
                            if (row.Length > 0)
                                sMaskingType = row[0]["MASKING_TYPE"].ToString();
                            else
                                sMaskingType = string.Empty;

                            // fill value in old control
                            sFieldName = "OLD_" + col.ColumnName;
                            if (dsData.Tables[tblcnt].Rows.Count != 0)
                                sValue = dsData.Tables[tblcnt].Rows[0][col.ColumnName].ToString();
                            else
                                sValue = "";
                            FillControlValue(sFieldName, sValue, sMaskingType);

                            // fill value in new control
                            sFieldName = col.ColumnName;
                            FillControlValue(sFieldName, sValue, sMaskingType);
                        }
                }
                else //code block to fill control values from session in case there is no data for table 7 onwards
                {
                    foreach (DataRow DrStateManagedCtrlValue in dtFieldControlValue.Rows)
                    {
                        sFieldName = DrStateManagedCtrlValue[0].ToString();
                        //DataRow length was not checked and hence sometimes it is giving error of
                        // Array out of bound  so condition added fot the same
                        DataRow[] row = dsData.Tables[0].Select("FIELD_NAME = '" + sFieldName + "'");
                        if (row.Length > 0)
                            sMaskingType = row[0]["MASKING_TYPE"].ToString();
                        else
                            sMaskingType = string.Empty;


                        sValue = DrStateManagedCtrlValue[1].ToString();

                        // fill value in new control                        
                        FillControlValue(sFieldName, sValue, sMaskingType);
                    }
                }

                // Assign new values from table 6
                if (dsData.Tables[6].Columns[0].ColumnName == "MODIFICATION_REQUEST_ID") // new entry
                {
                    //FillControlValue(sFieldName, "", sMaskingType);
                    foreach (DataRow row in dsData.Tables[6].Rows)
                    {
                        DataRow[] rows = dsData.Tables[0].Select("FIELD_NAME = '" + row["FIELD_NAME"].ToString().ToUpper() + "'");
                        if (rows.Length > 0)
                            sMaskingType = rows[0]["MASKING_TYPE"].ToString();
                        else
                            sMaskingType = string.Empty;
                        sFieldName = row["FIELD_NAME"].ToString().ToUpper();
                        sValue = row["MODIFIED_VALUE"].ToString();
                        FillControlValue(sFieldName, sValue, sMaskingType);
                    }
                }

                // Assign value to header fields from table 2
                foreach (DataRow row in dsData.Tables[2].Rows)
                {

                    hdnAcctId.Value = row["ACCT_ID"].ToString().Trim();
                    tdStatus.InnerText = row["BENEFICIARY_STATUS"].ToString().Trim();
                    tdHolder1.InnerText = row["FIRST_HOLDER_NAME"].ToString().Trim();
                    tdHolder2.InnerText = row["SECOND_HOLDER_NAME"].ToString().Trim();
                    tdHolder3.InnerText = row["THIRD_HOLDER_NAME"].ToString().Trim();
                    tdTypeSubtype.InnerText = row["BENEFICIARY_TYPE"].ToString().Trim() + " / " + row["BENEFICIARY_SUBTYPE"].ToString().Trim();
                    tdCategory.InnerText = row["BENEFICIARY_CATEGORY"].ToString().Trim();
                    tdACOpenDate.InnerText = row["AC_OPEN_DATE"].ToString().Trim();
                    if (Convert.ToString(row["DATE_OF_RECEIPT"]).Trim() != "")
                    {
                        txtReceiptDate.Value = Convert.ToString(row["DATE_OF_RECEIPT"]).Trim();
                    }
                    else
                    {
                        ///change by navnath to set entered reiept date when "DATE_OF_RECEIPT" is null

                        if (Convert.ToString(row["DATE_OF_RECEIPT"]).Trim() == "")
                            txtReceiptDate.Value = txtReceiptDate.Value;
                        else
                            txtReceiptDate.Value = "dd/mm/yyyy";
                    }
                }

                ArrayList POADetailsInSession = null;
                POADetailsInSession = (System.Collections.ArrayList)Session["POADetails"];
                if (POADetailsInSession == null || POADetailsInSession.Count == 0)
                {
                    CreatePOAMappingObjectArray(dsData.Tables[3]);
                }
                FillPOAMappingDetails();

                ArrayList SignatoriesInSession = null;
                SignatoriesInSession = (System.Collections.ArrayList)Session["Signatories"];
                if (SignatoriesInSession == null || SignatoriesInSession.Count == 0)
                {
                    CreateSignatoryObjectArray(dsData.Tables[4]);
                }

                FillSignatoryDetails();

                //Fill Controls of Trust registration Tab/CheckBox 
                ArrayList CMIDMappings = null;

                //			DataRow[] row1 = dsData.Tables[6].Select("FIELD_NAME = '19O.TRUST_FLAG'");
                //			if (row1.Length>0)
                //			{
                //				this.chkoldTrustSupport.Checked = ((Convert.ToString(row1[0]["Existing_Value"])=="Y")?true:false);
                //				this.chkTrustSupport.Checked =((Convert.ToString(row1[0]["Modified_Value"])=="Y")?true:false);
                //			}

                CMIDMappings = (System.Collections.ArrayList)Session["CMIDMappings"];

                if (CMIDMappings == null || CMIDMappings.Count == 0)
                {
                    CreateTrustCmIDMappingArray(dsData.Tables[dsData.Tables.Count - 1]);
                }
                else
                {
                    this.TrustCMIDMappings = CMIDMappings;
                }
                CreateOldTrustCmIDMappingArray(dsData.Tables[dsData.Tables.Count - 2]);
                fillTrustCMIDMapping(this.tblCMIDs);
                fillOldTrustCMIDMapping(this.tblOCMIDs);
                string sAcctId = hdnAcctId.Value;
                AccountManager oAcctMngr = new AccountManager();
                oAcctMngr.ConnCdsl = this.oCDSLCon;

                // Total Number of signatures
                string sClientId = oAcctMngr.getClientIdFromAcctId(long.Parse(sAcctId));
                if (sClientId == "" || sClientId.Length == 0)
                    txtTotalNoOfImages.Value = (oAcctMngr.GetTotalNoOfImagesTmp(sAcctId, "CLIENT")).ToString();
                else
                    txtTotalNoOfImages.Value = (oAcctMngr.GetTotalNoOfImages(sAcctId, "CLIENT")).ToString();

                NameValueCollection oClientPOA = new NameValueCollection();
                string sMode = "";
                if (Request.QueryString["CLIENT_MODE"] == "VIEW_EXST")
                {
                    sMode = "EXST";
                }
                oClientPOA = oAcctMngr.GetPOAAccountID(sAcctId, "EXST");
                if (oClientPOA.HasKeys())
                {
                    if (oClientPOA.AllKeys.Length > 0)
                    {
                        this.lstPOANumber.Items.Clear();
                        for (int i = oClientPOA.AllKeys.Length - 1; i >= 0; i--)
                        {
                            System.Web.UI.WebControls.ListItem oClientPOAId = new ListItem();
                            oClientPOAId.Text = oClientPOA.Keys[i].ToString();
                            //oClientPOAId.Value = oClientPOA.GetValues(i)[0]; 		
                            oClientPOAId.Value = oClientPOA.GetValues(i)[0] + "~" + (oAcctMngr.GetTotalNoOfImages(oClientPOA.GetValues(i)[0], "POA")).ToString() + "~" + oAcctMngr.getPOAIdFromAcctId(long.Parse(oClientPOA.GetValues(i)[0])) + " ";
                            this.lstPOANumber.Items.Add(oClientPOAId);
                        }
                    }
                }
                else
                {
                    this.lstPOANumber.SelectedIndex = 0;
                }
            }
            catch (Exception ex)
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception Caught for Field : " + sFieldName);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Exception: " + ex.Message);

                this.RegisterClientScriptBlock("", "<script>alert('Exception Occured Please check log for details')</script>");
            }
        }

        private void CreatePOAMappingObjectArray(DataTable dtPOADetails)
        {
            //POA Details
            System.IFormatProvider format = new System.Globalization.CultureInfo("en-US", true);
            foreach (DataRow row in dtPOADetails.Rows)
            {
                POAHolderDetails oPOA = new POAHolderDetails();
                if (row["CLIENT_ID"] != System.DBNull.Value)
                {
                    oPOA.ClientID = Int64.Parse(row["CLIENT_ID"].ToString());
                }
                oPOA.AcctId = row["ACCT_ID"].ToString();

                if (row["EFFECTIVE_FROM_DATE"] != System.DBNull.Value)
                    oPOA.EffectiveFrom = DateTime.Parse(row["EFFECTIVE_FROM_DATE"].ToString(), format);
                else
                    oPOA.EffectiveFrom = DateTime.MinValue;

                if (row["EFFECTIVE_TO_DATE"] != System.DBNull.Value)
                    oPOA.EffectiveTo = DateTime.Parse(row["EFFECTIVE_TO_DATE"].ToString(), format);
                else
                    oPOA.EffectiveTo = DateTime.MinValue;

                oPOA.HolderIndicator = row["HOLDER_INDICATOR"].ToString();
                oPOA.Id = row["POA_ID"].ToString();
                oPOA.GpaBpa = row["POA_TYPE"].ToString();
                if (row["REMARKS"] != System.DBNull.Value)
                    oPOA.Remarks = row["REMARKS"].ToString();
                else
                    oPOA.Remarks = "";

                POADetails.Add(oPOA);
            }
        }

        private void FillPOAMappingDetails()
        {
            if (POADetails != null)
            {
                int iPOACount = 0;
                foreach (POAHolderDetails oPOAHolders in POADetails)
                {
                    iPOACount += 1;

                    // Create Table Cells.
                    System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();

                    System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();

                    string sEffectiveFrom = "dd/mm/yyyy";
                    string sEffectiveTo = "dd/mm/yyyy";

                    if (oPOAHolders.EffectiveFrom != DateTime.MinValue)
                        sEffectiveFrom = oPOAHolders.EffectiveFrom.ToString("dd/MM/yyyy");

                    if (oPOAHolders.EffectiveTo != DateTime.MinValue)
                        sEffectiveTo = oPOAHolders.EffectiveTo.ToString("dd/MM/yyyy");

                    bool SecHldrFlag = false;
                    bool TrdHldrFlag = false;
                    string sSecName = tdHolder2.InnerText.Trim();
                    string sTrdName = tdHolder3.InnerText.Trim();

                    if (sSecName != "")
                        SecHldrFlag = true;
                    if (sTrdName != "")
                        TrdHldrFlag = true;

                    if (SecHldrFlag == false && TrdHldrFlag == false)
                    {
                        if (oPOAHolders.HolderIndicator == "1")
                            newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' selected>1st Holder</option><option value='4' >All Holders</option></select>";
                        if (oPOAHolders.HolderIndicator == "4")
                            newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' >1st Holder</option><option value='4' selected>All Holders</option></select>";
                    }
                    else if (SecHldrFlag == true && TrdHldrFlag == false)
                    {
                        if (oPOAHolders.HolderIndicator == "1")
                            newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='4' >All Holders</option></select>";
                        else if (oPOAHolders.HolderIndicator == "2")
                            newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option><option value='4' >All Holders</option></select>";
                        else if (oPOAHolders.HolderIndicator == "4")
                            newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='4' selected>All Holders</option></select>";
                    }
                    else if (SecHldrFlag == true && TrdHldrFlag == true)
                    {
                        if (oPOAHolders.HolderIndicator == "1")
                            newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' selected>1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option><option value='4' >All Holders</option></select>";
                        if (oPOAHolders.HolderIndicator == "2")
                            newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' >1st Holder</option><option value='2' selected>2nd Holder</option><option value='3'>3rd Holder</option><option value='4' >All Holders</option></select>";
                        if (oPOAHolders.HolderIndicator == "3")
                            newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3' selected>3rd Holder</option><option value='4' >All Holders</option></select>";
                        else if (oPOAHolders.HolderIndicator == "4")
                            newCell0.InnerHtml = "<select name='lstHolderNo' id='lstHolderNo'><option value='0'>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option><option value='4' selected>All Holders</option></select>";
                    }

                    newRow.Cells.Add(newCell0);

                    if (oPOAHolders.GpaBpa == "G")
                        newCell1.InnerHtml = "<select enabled='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' selected>General POA</option><option value='B' >Bank POA</option></select>";
                    else if (oPOAHolders.GpaBpa == "B")
                        newCell1.InnerHtml = "<select enabled='true' name='lstPoaType' id='lstPoaType' > <option value='0' >--Select--</option><option value='G' >General POA</option><option value='B'selected>Bank POA</option></select>";

                    newRow.Cells.Add(newCell1);

                    this.tblPOADetails.Rows.Add(newRow);
                    string rowId = newRow.UniqueID;
                    newRow.ID = rowId;

                    newCell2.InnerHtml = "<INPUT  enabled='true' MaxLength='16' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtPoaId" + iPOACount.ToString() + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAHolders.Id + "'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick(" + iPOACount.ToString() + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
                    newRow.Cells.Add(newCell2);
                    newCell3.InnerHtml = "<INPUT   enabled='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveFrom + "'>";
                    newRow.Cells.Add(newCell3);
                    newCell4.InnerHtml = "<INPUT   enabled='true' MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + sEffectiveTo + "' >";
                    newRow.Cells.Add(newCell4);
                    newCell5.InnerHtml = "<INPUT   enabled='true' MaxLength='50' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtUserTxt1' name = 'txtUserTxt1' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' value = '" + oPOAHolders.Remarks + " ' >";
                    newRow.Cells.Add(newCell5);

                    newCell6.InnerHtml = "<INPUT  enabled='true' class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemovePOADetails_onClick(" + rowId + ")' type='button' value='-' name='cmdRemoveSignatory'>";
                    newRow.Cells.Add(newCell6);
                }
                this.hdnRefNo.Value = iPOACount.ToString();
            }
        }

        private void CreateSignatoryObjectArray(DataTable dtSignatorydetails)
        {
            System.IFormatProvider format = new System.Globalization.CultureInfo("en-US", true);
            foreach (DataRow row in dtSignatorydetails.Rows)
            {
                ClientSignatory oSignatory = new ClientSignatory();
                if (row["CLIENT_ID"] != System.DBNull.Value)
                {
                    oSignatory.ClientID = Int64.Parse(row["CLIENT_ID"].ToString());
                }
                if (row["SIGNATORY_NO"] != System.DBNull.Value)
                    oSignatory.Number = System.Int32.Parse(row["SIGNATORY_NO"].ToString());
                if (row["SIGNATORY_INDICATOR"] != System.DBNull.Value)
                    oSignatory.Indicator = System.Int32.Parse(row["SIGNATORY_INDICATOR"].ToString());
                oSignatory.Name = row["SIGNATORY_NAME"].ToString();
                oSignatory.Reference = row["REFERENCE"].ToString();
                this.Signatories.Add(oSignatory);
            }
        }

        private void FillSignatoryDetails()
        {
            if (Signatories != null)
            {
                foreach (ClientSignatory oSignatory in Signatories)
                {
                    System.Web.UI.HtmlControls.HtmlTableCell newCell0 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();
                    System.Web.UI.HtmlControls.HtmlInputText txtInput = new HtmlInputText();

                    //Removed Masking because in reference Alpha Numeric Value is allowed
                    //onkeypress='eventHandler(\"NUMBER\",\"!*@#$%^\")'
                    newCell0.InnerHtml = "<INPUT MaxLength='15'  id='txtReference'  class='inputText'  name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + oSignatory.Reference + "' >";
                    newRow.Cells.Add(newCell0);

                    newCell1.InnerHtml = "<INPUT MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@#$%^\")' id='txtSignatoryName' class = 'inputText' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + oSignatory.Name + "'>";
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
                            strIndicator = "1st Holder Authorised signatory";
                            break;
                        case 12:
                            strIndicator = "2nd  Holder Authorised signatory ";
                            break;
                        case 13:
                            strIndicator = "3rd Holder Authorised signatory";
                            break;
                    }
                    this.tblSignatories.Rows.Add(newRow);
                    string rowId = newRow.UniqueID;
                    newRow.ID = rowId;
                    newCell2.InnerHtml = "<INPUT class='inputText' id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '" + strIndicator + "'>"
                        + "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 19px' type='text' size='19' name='txtCategoryValue'    value = '" + oSignatory.Indicator + "' >";
                    newRow.Cells.Add(newCell2);
                    newCell3.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveClientSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick(" + rowId
                        + ")' type='button' value='-' name='cmdRemoveClientSignatory'>";
                    newRow.Cells.Add(newCell3);
                }
                this.hdnSigRefNo.Value = Signatories.Count.ToString();
            }
        }

        //for TRUST CmID mapping creating TrustCmidMapping array 
        public void CreateTrustCmIDMappingArray(DataTable dtCmIDMapping)
        {
            if (this.TrustCMIDMappings != null)
            {
                foreach (DataRow row in dtCmIDMapping.Rows)
                {
                    TrustCmidMapping CmidMapping = new TrustCmidMapping();
                    CmidMapping.CMID = Convert.ToString(row["CM_ID"]);
                    CmidMapping.CMName = Convert.ToString(row["CM_NAME"]);
                    CmidMapping.ExchangeID = Convert.ToInt32(row["EXCHANGE_ID"]);
                    CmidMapping.ExchangeName = Convert.ToString(row["Exchange_Name"]);
                    CmidMapping.IsActive = Convert.ToString(row["IS_ACTIVE"]);
                    CmidMapping.LinkedOn = System.DateTime.Parse(Convert.ToString(row["LINKED_ON"]));
                    if (row["DE_LINKED_ON"] != System.DBNull.Value)
                        CmidMapping.DLinkedOn = System.DateTime.Parse(Convert.ToString(row["DE_LINKED_ON"]));

                    this.TrustCMIDMappings.Add(CmidMapping);
                }
            }
        }


        public void fillTrustCMIDMapping(HtmlTable oTable)
        {
            if (this.TrustCMIDMappings != null)
            {
                int refCMIDs = 0;
                foreach (TrustCmidMapping CmIdmapping in this.TrustCMIDMappings)
                {
                    System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell6 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();
                    oTable.Rows.Add(newRow);
                    string id = newRow.UniqueID;
                    newRow.ID = id;
                    string LinkedOnDate = "dd/mm/yyyy";
                    string DLinkedOnDate = "dd/mm/yyyy";

                    if (CmIdmapping.LinkedOn != DateTime.MinValue)
                        LinkedOnDate = CmIdmapping.LinkedOn.ToString("dd/MM/yyyy");

                    if (CmIdmapping.DLinkedOn != DateTime.MinValue)
                        DLinkedOnDate = CmIdmapping.DLinkedOn.ToString("dd/MM/yyyy");

                    ++refCMIDs;
                    newCell1.InnerHtml = "<INPUT  MaxLength='10' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtCMID" + refCMIDs.ToString() + "' name= 'txtCMID' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + CmIdmapping.CMID + "' readonly> <INPUT  onclick='cmdSearchCMID_OnClick(" + refCMIDs.ToString() + ");' class = 'InputButton' id='cmdCMIDHelpList" + refCMIDs.ToString() + "' name = 'cmdCMIDHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>";
                    newRow.Cells.Add(newCell1);
                    newCell2.InnerHtml = "<INPUT  MaxLength='100'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtCMName" + refCMIDs.ToString() + "' name = 'txtCMName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + CmIdmapping.CMName + "' readonly>";
                    newRow.Cells.Add(newCell2);
                    newCell3.InnerHtml = "<INPUT class = 'inputText'  id='txtExCodeName" + refCMIDs.ToString() + "' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly  type='text' size='19' name='txtExCodeName' value = '" + CmIdmapping.ExchangeID.ToString() + " - " + CmIdmapping.ExchangeName + "' readonly >";
                    newRow.Cells.Add(newCell3);
                    newCell4.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()'  class = 'inputText' id='txtLinkedDate" + refCMIDs.ToString() + "' name = 'txtLinkedDate' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + LinkedOnDate + "' readonly>";
                    newRow.Cells.Add(newCell4);
                    newCell5.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()'  class = 'inputText' id='txtDLinkedDate" + refCMIDs.ToString() + "' name = 'txtDLinkedDate' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + DLinkedOnDate + "' readonly>";
                    newRow.Cells.Add(newCell5);
                    newCell6.InnerHtml = "<INPUT class='inputButton' id='cmdRemoveCMID" + refCMIDs.ToString() + "' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveCMID_onClick(" + id + ")' type='button' value='-' name='cmdRemoveCMID'>";
                    newRow.Cells.Add(newCell6);
                }
                this.hdnRefCMIDs.Value = refCMIDs.ToString();
            }
        }

        //For old Data CMID Mapping
        public void CreateOldTrustCmIDMappingArray(DataTable dtCmIDMapping)
        {
            if (this.oldTrustCMIDMappings != null)
            {
                foreach (DataRow row in dtCmIDMapping.Rows)
                {
                    TrustCmidMapping CmidMapping = new TrustCmidMapping();
                    CmidMapping.CMID = Convert.ToString(row["CM_ID"]);
                    CmidMapping.CMName = Convert.ToString(row["CM_NAME"]);
                    CmidMapping.ExchangeID = Convert.ToInt32(row["EXCHANGE_ID"]);
                    CmidMapping.ExchangeName = Convert.ToString(row["Exchange_Name"]);
                    CmidMapping.IsActive = Convert.ToString(row["IS_ACTIVE"]);
                    CmidMapping.LinkedOn = System.DateTime.Parse(Convert.ToString(row["LINKED_ON"]));
                    if (row["DE_LINKED_ON"] != System.DBNull.Value)
                        CmidMapping.DLinkedOn = System.DateTime.Parse(Convert.ToString(row["DE_LINKED_ON"]));

                    this.oldTrustCMIDMappings.Add(CmidMapping);
                }
            }
        }

        public void fillOldTrustCMIDMapping(HtmlTable oTable)
        {
            if (this.oldTrustCMIDMappings != null)
            {
                int refCMIDs = 0;
                foreach (TrustCmidMapping CmIdmapping in this.oldTrustCMIDMappings)
                {
                    System.Web.UI.HtmlControls.HtmlTableCell newCell1 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell2 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell3 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell4 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableCell newCell5 = new HtmlTableCell();
                    System.Web.UI.HtmlControls.HtmlTableRow newRow = new HtmlTableRow();
                    oTable.Rows.Add(newRow);
                    string id = newRow.UniqueID;
                    newRow.ID = id;
                    string LinkedOnDate = "dd/mm/yyyy";
                    string DLinkedOnDate = "dd/mm/yyyy";

                    if (CmIdmapping.LinkedOn != DateTime.MinValue)
                        LinkedOnDate = CmIdmapping.LinkedOn.ToString("dd/MM/yyyy");

                    if (CmIdmapping.DLinkedOn != DateTime.MinValue)
                        DLinkedOnDate = CmIdmapping.DLinkedOn.ToString("dd/MM/yyyy");

                    ++refCMIDs;
                    newCell1.InnerHtml = "<INPUT  MaxLength='10' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtOldCMID" + refCMIDs.ToString() + "' name= 'txtOldCMID' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + CmIdmapping.CMID + "' readonly>";
                    newRow.Cells.Add(newCell1);
                    newCell2.InnerHtml = "<INPUT  MaxLength='100'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtOldCMName" + refCMIDs.ToString() + "' name = 'txtOldCMName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + CmIdmapping.CMName + "' readonly>";
                    newRow.Cells.Add(newCell2);
                    newCell3.InnerHtml = "<INPUT class = 'inputText'  id='txtOldExCodeName" + refCMIDs.ToString() + "' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly  type='text' size='19' name='txtOldExCodeName' value = '" + CmIdmapping.ExchangeID.ToString() + " - " + CmIdmapping.ExchangeName + "' readonly >";
                    newRow.Cells.Add(newCell3);
                    newCell4.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()'  class = 'inputText' id='txtOldLinkedDate" + refCMIDs.ToString() + "' name = 'txtOldLinkedDate' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + LinkedOnDate + "' readonly>";
                    newRow.Cells.Add(newCell4);
                    newCell5.InnerHtml = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()'  class = 'inputText' id='txtOldDLinkedDate" + refCMIDs.ToString() + "' name = 'txtOldDLinkedDate' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = '" + DLinkedOnDate + "' readonly>";
                    newRow.Cells.Add(newCell5);
                }
            }
        }
        //For old Data CMID Mapping End

        private void outXmlForBeneficiaryAcctTypes()
        {
            string script = "";
            script += "<xml id='XMLAccntTypesDetails'>";
            script += oAM.GetBeneficiaryAccountTypesDetailsXML("00");
            script += "</xml>";
            this.RegisterClientScriptBlock("xml", script);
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

            if (hdnClientId.Value != txtDpId.Text + txtClientId.Text)
                PrepareFieldControlDataStructure();

            Reset();

            hdnClientId.Value = txtDpId.Text + txtClientId.Text;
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

        private void ManageStateForModifiableFieldDetails(DataSet dsData)
        {
            // Build column list
            sbColumns = new StringBuilder();
            sbSPParameters = new StringBuilder();

            foreach (DataRow row in dsData.Tables[0].Rows)
            {
                sbColumns.Append(row["FIELD_NAME"].ToString().ToUpper() + "~");
                sbSPParameters.Append(row["SP_PARAMETER_NAME"].ToString().ToUpper() + "~");
            }
            if (sbColumns.Length > 1)
            {
                sbColumns.Length = sbColumns.Length - 1;
                sbSPParameters.Length = sbSPParameters.Length - 1;
            }

            Session["sbColumns"] = sbColumns;
            Session["sbSPParameters"] = sbSPParameters;
            hdnColumnList.Value = sbColumns.ToString();
        }

        private void ManageStateForUserInputData()
        {
            StringBuilder sbColumnsData = (StringBuilder)Session["sbColumns"];

            string sFieldName = "", sValue = "";
            if (sbColumnsData.Length > 0)
            {
                PrepareFieldControlDataStructure();

                string[] arrColumnName = sbColumnsData.ToString().Split('~');

                sbValues.Length = 0;
                for (int i = 0; i < arrColumnName.Length; i++)
                {
                    sFieldName = arrColumnName[i].ToString().ToUpper();
                    sValue = GetControlValue(sFieldName);
                    sbValues.Append("'" + sValue.Trim().Replace("'", "''") + "'~");
                    StoreFieldCtrlNameValue(sFieldName, sValue);
                }
                if (sbValues.Length > 1)
                    sbValues.Length = sbValues.Length - 1;

                Session["sbValues"] = sbValues;
                Session["dtFieldControlValue"] = dtFieldControlValue;
            }

            ////
            POADetails = new ArrayList();
            POAHolderDetails oPOA = new POAHolderDetails();
            char[] delemiter = new char[1] { ',' };
            if (Request.Form["lstHolderNo"] != null)
            {
                System.IFormatProvider dtformat = new System.Globalization.CultureInfo("en-GB", true);

                for (int i = 0; i < Request.Form["lstHolderNo"].Split(delemiter).Length; i++)
                {
                    oPOA = new POAHolderDetails();
                    oPOA.AcctId = hdnAcctId.Value;


                    if (Request.Form["txtEffectiveFrom"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
                    {
                        try
                        {
                            oPOA.EffectiveFrom = DateTime.Parse(Request.Form["txtEffectiveFrom"].Split(delemiter)[i].ToString(), dtformat);
                        }
                        catch (Exception ex)
                        {
                            PopulateError("<LI>" + ex.Message + "</li>");
                            lblMessage.Text = "Invalid Effective From Date for POA Mapping. " + ex.Message;
                        }
                    }
                    else
                        oPOA.EffectiveFrom = DateTime.MinValue;

                    if (Request.Form["txtEffectiveTo"].Split(delemiter)[i].ToString() != "dd/mm/yyyy")
                    {
                        try
                        {
                            oPOA.EffectiveTo = DateTime.Parse(Request.Form["txtEffectiveTo"].Split(delemiter)[i].ToString(), dtformat);
                        }
                        catch (Exception ex)
                        {
                            PopulateError("<LI>" + ex.Message + "</li>");
                            lblMessage.Text = "Invalid Effective To Date for POA Mapping. " + ex.Message;
                        }
                    }
                    else
                        oPOA.EffectiveTo = DateTime.MinValue;

                    oPOA.HolderIndicator = Request.Form["lstHolderNo"].Split(delemiter)[i].ToString();
                    oPOA.Id = Request.Form["txtPoaId"].Split(delemiter)[i].ToString();
                    oPOA.GpaBpa = Request.Form["lstPoaType"].Split(delemiter)[i].ToString();
                    oPOA.Remarks = Request.Form["txtUserTxt1"].Split(delemiter)[i].ToString();
                    oPOA.ClientID = long.Parse(hdnClientId.Value);
                    POADetails.Add(oPOA);
                }
            }
            Session["POADetails"] = POADetails;

            Signatories = new ArrayList();
            if (Request.Form["txtReference"] != null)
            {
                for (int i = 0; i < Request.Form["txtReference"].Split(delemiter).Length; i++)
                {
                    ClientSignatory oSignatory = new ClientSignatory();
                    oSignatory.Number = i + 1;
                    oSignatory.AcctId = hdnAcctId.Value;
                    oSignatory.ClientID = long.Parse(hdnClientId.Value);
                    oSignatory.Name = Request.Form["txtSignatoryName"].Split(delemiter)[i].ToString().Replace(";", ",");
                    oSignatory.Indicator = System.Int32.Parse(Request.Form["txtCategoryValue"].Split(delemiter)[i].ToString());
                    oSignatory.Reference = Request.Form["txtReference"].Split(delemiter)[i].ToString().Replace(";", ",");
                    Signatories.Add(oSignatory);
                }
            }
            Session["Signatories"] = Signatories;

            //For Trust Support CMIDs Mapping Data
            TrustCMIDMappings = new ArrayList();
            if (Request.Form["txtCMID"] != null)
            {
                System.IFormatProvider dtformat = new System.Globalization.CultureInfo("en-GB", true);
                string Cmid = Request.Form["txtCMID"].ToString();
                string cmName = Request.Form["txtCMName"].ToString();
                string ExchangeId = Request.Form["txtExCodeName"].ToString();
                string ldate = Request.Form["txtLinkedDate"].ToString();
                string dldate = Request.Form["txtDLinkedDate"].ToString();

                string[] Cmids = Cmid.Split(',');
                string[] cmNames = cmName.Split(',');
                string[] ExchangeIds = ExchangeId.Split(',');
                string[] ldates = ldate.Split(',');
                string[] dldates = dldate.Split(',');

                for (int i = 0; i < Cmids.Length; i++)
                {
                    if (Cmids[i] != string.Empty)
                    {
                        TrustCmidMapping CMIDMapping = new TrustCmidMapping();
                        //change the line so that it will start with digit 2 and not from zero
                        //oSignatory.Number  = i ;
                        CMIDMapping.CMID = Cmids[i];
                        CMIDMapping.CMName = cmNames[i];
                        CMIDMapping.ExchangeID = Convert.ToInt32(ExchangeIds[i].Split('-')[0]);
                        CMIDMapping.ExchangeName = Convert.ToString(ExchangeIds[i].Split('-')[1]);
                        //string ldate = ((HtmlInputText)tblCMIDs.Rows[i].Cells[3].Controls[0]).Value; 
                        //string dldate = ((HtmlInputText)tblCMIDs.Rows[i].Cells[4].Controls[0]).Value; 
                        try
                        {
                            if (ldates[i] != "dd/mm/yyyy")
                            {
                                try
                                {
                                    CMIDMapping.LinkedOn = DateTime.Parse(ldates[i], dtformat);
                                }
                                catch (Exception ex)
                                {
                                    PopulateError("<LI>" + ex.Message + "</li>");
                                    lblMessage.Text = "Invalid Linked on Date for TRUST. " + ex.Message;
                                }
                            }
                            else
                            {
                                CMIDMapping.LinkedOn = DateTime.Now.Date;
                            }
                        }
                        catch (Exception ex)
                        {
                            CMIDMapping.LinkedOn = DateTime.Now.Date;
                        }
                        try
                        {
                            if (dldates[i] != "dd/mm/yyyy")
                            {
                                try
                                {
                                    CMIDMapping.DLinkedOn = DateTime.Parse(dldates[i], dtformat);
                                }
                                catch (Exception ex)
                                {
                                    PopulateError("<LI>" + ex.Message + "</li>");
                                    lblMessage.Text = "Invalid DeLinked on Date for TRUST. " + ex.Message;
                                }
                            }
                            else
                            {
                                CMIDMapping.DLinkedOn = System.DateTime.MinValue; ;
                            }
                        }
                        catch (Exception ex)
                        {
                            CMIDMapping.DLinkedOn = System.DateTime.MinValue; ;
                        }
                        CMIDMapping.IsActive = "Y";
                        TrustCMIDMappings.Add(CMIDMapping);

                    }
                }
            }
            Session["CMIDMappings"] = TrustCMIDMappings;
        }

        //Gets data from controls and saves the same to table TMP_BO_CLIENT_MODIFICATIONS  
        private bool SaveData(string sSOURCE_APP_UNIQUE_ID)
        {
            ManageStateForUserInputData();
            sbColumns = (StringBuilder)Session["sbColumns"];
            sbSPParameters = (StringBuilder)Session["sbSPParameters"];
            sbValues = (StringBuilder)Session["sbValues"];
            POADetails = (System.Collections.ArrayList)Session["POADetails"];
            Signatories = (System.Collections.ArrayList)Session["Signatories"];
            TrustCMIDMappings = (System.Collections.ArrayList)Session["CMIDMappings"];
            DateTime ReceiptDate = DateTime.Parse(txtReceiptDate.Value, new System.Globalization.CultureInfo("en-GB"));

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

            string sAccountType = tdTypeSubtype.InnerText.Split('/')[0].Trim().ToUpper();

            StringBuilder sbQuery = new StringBuilder();
            sbQuery.Append("EXEC PRC_ACOPEN_MANAGETEMPDATA ");
            sbQuery.Append("@SOURCE_APP_UNIQUE_ID = '" + sSOURCE_APP_UNIQUE_ID + "',");
            sbQuery.Append("@ACCOUNT_TYPE = '" + sAccountType.ToUpper() + "',");
            sbQuery.Append("@CLIENT_ID = " + hdnClientId.Value + ",");
            sbQuery.Append("@SOURCE_APP_ID = 0" + ",");
            sbQuery.Append("@PROCESS_TOKEN_BATCH_NO = NULL,");
            sbQuery.Append("@REQUEST_TYPE = 'MODIFY',");
            sbQuery.Append("@MODIFIED_FOR = " + iModificationFor.ToString() + ",");
            sbQuery.Append("@ENTRY_BY = '" + oUserSession.UserId.Trim().ToUpper() + "',");
            sbQuery.Append("@IS_CLIENT_ACCOUNT_MODIFICATION = 'Y',");
            sbQuery.Append("@RETVAL=NULL,@RETMSG=NULL,");
            sbQuery.Append("@DATE_OF_RECEIPT='" + ReceiptDate + "',");

            string[] arrParams = sbSPParameters.ToString().Split('~');
            string[] arrParamValues = sbValues.ToString().Split('~');

            for (int cnt = 0; cnt < arrParams.Length; cnt++)
                if (arrParams[cnt] != "" && arrParamValues[cnt] != "")
                    sbQuery.Append(arrParams[cnt] + "=" + arrParamValues[cnt] + ",");

            #region POA Holder Details
            POADetails = (System.Collections.ArrayList)Session["POADetails"];
            if (POADetails != null && POADetails.Count != 0)
            {
                string sPOAId = "", sPOA_REGISTRATION_NO = "", sPOA_SETUP_DATE = "", sGPA_BPA_FLAG = "", sEFFECTIVE_FROM_DATE = "", sEFFECTIVE_TO_DATE = "", sPOA_REMARKS = "", sHOLDER_INDICATOR = "";

                foreach (POAHolderDetails oPOAHolderDtls in POADetails)
                {
                    sPOAId += oPOAHolderDtls.Id + "~";
                    sPOA_REGISTRATION_NO += Convert.ToString(oPOAHolderDtls.Number) + "~";
                    sPOA_SETUP_DATE += DateTime.Now.ToString("yyyy-MM-dd") + "~";
                    sGPA_BPA_FLAG += oPOAHolderDtls.GpaBpa + "~";
                    sEFFECTIVE_FROM_DATE += oPOAHolderDtls.EffectiveFrom.ToString("yyyy-MM-dd") + "~";
                    sEFFECTIVE_TO_DATE += ((oPOAHolderDtls.EffectiveTo != DateTime.MinValue) ? oPOAHolderDtls.EffectiveTo.ToString("yyyy-MM-dd") : "NULL") + "~";
                    sPOA_REMARKS += oPOAHolderDtls.Remarks.Trim() + "~";
                    sHOLDER_INDICATOR += oPOAHolderDtls.HolderIndicator + "~";
                }

                sbQuery.Append("@POA_ID" + "='" + sPOAId + "',");
                sbQuery.Append("@POA_REGISTRATION_NO" + "='" + sPOA_REGISTRATION_NO + "',");
                sbQuery.Append("@POA_SETUP_DATE" + "='" + sPOA_SETUP_DATE + "',");
                sbQuery.Append("@GPA_BPA_FLAG" + "='" + sGPA_BPA_FLAG + "',");
                sbQuery.Append("@EFFECTIVE_FROM_DATE" + "='" + sEFFECTIVE_FROM_DATE + "',");
                sbQuery.Append("@EFFECTIVE_TO_DATE" + "='" + sEFFECTIVE_TO_DATE + "',");
                sbQuery.Append("@POA_REMARKS" + "='" + sPOA_REMARKS + "',");
                sbQuery.Append("@HOLDER_INDICATOR" + "='" + sHOLDER_INDICATOR + "',");
            }
            #endregion

            #region SIGNATORIES
            Signatories = (System.Collections.ArrayList)Session["Signatories"];
            if (Signatories != null && Signatories.Count != 0)
            {
                string sSIGNATORY_NO = "", sSIGNATORY_NAME = "", sSIGNATORY_REFERENCE = "", sSIGNATORY_INDICATOR = "";

                foreach (ClientSignatory oSignatory in Signatories)
                {
                    sSIGNATORY_NO += oSignatory.Number + "~";
                    sSIGNATORY_NAME += oSignatory.Name + "~";
                    sSIGNATORY_REFERENCE += oSignatory.Reference + "~";
                    sSIGNATORY_INDICATOR += oSignatory.Indicator + "~";
                }

                sbQuery.Append("@SIGNATORY_NO" + "='" + sSIGNATORY_NO + "',");
                sbQuery.Append("@SIGNATORY_NAME" + "='" + sSIGNATORY_NAME + "',");
                sbQuery.Append("@SIGNATORY_REFERENCE" + "='" + sSIGNATORY_REFERENCE + "',");
                sbQuery.Append("@SIGNATORY_INDICATOR" + "='" + sSIGNATORY_INDICATOR + "',");
            }
            #endregion

            #region CMIDMappings
            TrustCMIDMappings = (ArrayList)Session["CMIDMappings"];
            if (TrustCMIDMappings != null && TrustCMIDMappings.Count != 0)
            {
                string sCMID = string.Empty, sExchangeId = string.Empty, sLinkedDate = string.Empty, sDeLinkedDate = string.Empty, sIsActive = string.Empty;

                foreach (TrustCmidMapping CMIDMapping in TrustCMIDMappings)
                {
                    sCMID += CMIDMapping.CMID + "~";
                    sExchangeId += Convert.ToString(CMIDMapping.ExchangeID) + "~";
                    sLinkedDate += CMIDMapping.LinkedOn.ToString("yyyy-MM-dd") + "~";
                    sDeLinkedDate += ((CMIDMapping.DLinkedOn != DateTime.MinValue) ? CMIDMapping.DLinkedOn.ToString("yyyy-MM-dd") : "NULL") + "~";
                    sIsActive += Convert.ToString(CMIDMapping.IsActive) + "~";
                }

                if (sCMID != string.Empty)
                {
                    sbQuery.Append("@CMID = '" + sCMID + "',");
                    sbQuery.Append("@EXCHANGEID = '" + sExchangeId + "',");
                    sbQuery.Append("@LINKED_DATE = '" + sLinkedDate + "',");
                    sbQuery.Append("@DELINKED_DATE = '" + sDeLinkedDate + "',");
                    sbQuery.Append("@CMID_IS_ACTIVE = '" + sIsActive + "',");
                }
            }
            #endregion

            sbQuery.Length = sbQuery.Length - 1;

            // Replace dd/mm/yyyy by null
            sbQuery = sbQuery.Replace("'dd/mm/yyyy'", "NULL");

            bool IsSuccessful = cliAccMod.SaveData(sbQuery.ToString());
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

            return IsSuccessful;
        }

        //Validates data stored in table TMP_BO_CLIENT_MODIFICATIONS and validations are sucessful the save the data in main tables
        private bool ValidateData(char cProcessMode, string sSOURCE_APP_UNIQUE_ID)
        {
            string RetVal = "", RetMsg = "";
            bool IsSuccessful = false;

            long iClientId = Convert.ToInt64(hdnClientId.Value);
            int iModificationId = Convert.ToInt32(hdnModificationId.Value);

            cliAccMod.LastException = null;
            cliAccMod.ValidateModificationData(ref iModificationId, cProcessMode, "DEMATRIX", sSOURCE_APP_UNIQUE_ID, ref RetVal, ref RetMsg, ref dsValidation);

            if (RetVal.ToUpper() == "FALSE")
            {
                if (dsValidation != null && dsValidation.Tables.Count != 0 && dsValidation.Tables[0].Rows.Count != 0)
                {
                    DataTable ErrTable = dsValidation.Tables[0];

                    //Builds Html for Errors to display in div
                    if (ErrTable != null)
                    {
                        string strErrors = "";
                        for (int i = 0; i < ErrTable.Rows.Count; i++)
                        {
                            strErrors += "<LI>" + ErrTable.Rows[i]["VALIDATION_MESSAGE"].ToString();
                        }
                        if (strErrors.Trim() != "")
                        {
                            //Set strErrors as innerHTML for div tag divErrors
                            this.divErrors.InnerHtml = string.Empty;
                            PopulateError(strErrors);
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
                if (cProcessMode == 'X')
                {
                    iModificationId = Convert.ToInt32(hdnModificationId.Value);

                    // Save records in tmp header table
                    lblMessage.Text = "";
                    string sSOURCE_APP_NAME = "DEMATRIX";
                    IsSuccessful = cliAccMod.SaveHeader(iModificationId, iClientId, iModificationFor, sSOURCE_APP_UNIQUE_ID, dsValidation.Tables[0].Rows[0]);
                    if (IsSuccessful)
                    {
                        DataRow[] drOldValue = dsValidation.Tables[1].Select(" SOURCE_APP_NAME = '" + sSOURCE_APP_NAME + "' and SOURCE_APP_UNIQUE_ID = '" + sSOURCE_APP_UNIQUE_ID + "'");
                        DataRow[] drNewValue = dsValidation.Tables[2].Select(" SOURCE_APP_NAME = '" + sSOURCE_APP_NAME + "' and SOURCE_APP_UNIQUE_ID = '" + sSOURCE_APP_UNIQUE_ID + "'");

                        // Prepare detail record insert query
                        for (int i = 0; i < dsValidation.Tables[1].Columns.Count; i++)
                        {
                            IsSuccessful = cliAccMod.SaveModificationDetailEntry(-1, dsValidation.Tables[1].Columns[i].ColumnName, drOldValue[0][i].ToString().Trim().Replace("'", "''"), drNewValue[0][i].ToString().Trim().Replace("'", "''"), sSOURCE_APP_NAME, sSOURCE_APP_UNIQUE_ID, "");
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
                IsSuccessful = cliAccMod.ManageModificationData(iClientId, ref iModificationId, cProcessMode, "DEMATRIX", sSOURCE_APP_UNIQUE_ID, sUserId, rejectionReasonCode, ref RetVal, ref RetMsg, ref dsValidation);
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

        private void PopulateError(string ErrorMsg)
        {
            this.divErrors.InnerHtml += ErrorMsg;
            this.divErrors.Style["display"] = "block";
        }
        private void btnSave_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired)
            {
                string sClientScript;
                sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT", sClientScript);
                return;
            }

            string sSOURCE_APP_UNIQUE_ID = DateTime.Now.ToString("yyyyMMddhhmmssfff");

            if (SaveData(sSOURCE_APP_UNIQUE_ID))
                ValidateData('S', sSOURCE_APP_UNIQUE_ID);

            PopulateScreen();
            hdnMode.Value = "MODIFY";
        }

        private void btnAuthorize_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired)
            {
                string sClientScript;
                sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT", sClientScript);
                return;
            }

            string sSOURCE_APP_UNIQUE_ID = cliAccMod.GetSourceAppUniqueId(hdnModificationId.Value);
            ValidateData('A', sSOURCE_APP_UNIQUE_ID);
            PopulateScreen();
        }

        private void btnReject_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired)
            {
                string sClientScript;
                sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT", sClientScript);
                return;
            }

            string sSOURCE_APP_UNIQUE_ID = cliAccMod.GetSourceAppUniqueId(hdnModificationId.Value);
            ValidateData('R', sSOURCE_APP_UNIQUE_ID);
            PopulateScreen();
        }

        private void btnCancel_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired)
            {
                string sClientScript;
                sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT", sClientScript);
                return;
            }

            string sSOURCE_APP_UNIQUE_ID = cliAccMod.GetSourceAppUniqueId(hdnModificationId.Value);
            ValidateData('C', sSOURCE_APP_UNIQUE_ID);
            PopulateScreen();
        }

        private void btnBack_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired)
            {
                string sClientScript;
                sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT", sClientScript);
                return;
            }

            Server.Transfer("frmCRMSearchModifiedClients.aspx?OP_MODE=" + hdnFormAction.Value + "&OP_ACTION=BACK", false);
        }

        private void btnNew_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired)
            {
                string sClientScript;
                sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT", sClientScript);
                return;
            }

            Reset();
            ClearControls();
            hdnMode.Value = "NEW";
        }

        private void Reset()
        {
            sbColumns = new StringBuilder();
            sbSPParameters = new StringBuilder();
            sbValues = new StringBuilder();

            Session["sbColumns"] = sbColumns;
            Session["sbSPParameters"] = sbSPParameters;
            Session["sbValues"] = sbValues;
            Session["POADetails"] = POADetails;
            Session["Signatories"] = Signatories;
            Session["CMIDMappings"] = TrustCMIDMappings;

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

        public static Dictionary<string, string> AADHAARFieldVaultFieldMapping;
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
            string RetVal = "", RetMsg = "";
            long iClientId = Convert.ToInt64(hdnClientId.Value);
            int iModificationId = Convert.ToInt32(hdnModificationId.Value);
            DataSet dsClient = cliAccMod.GetOtherDetailsForAadhar(iClientId, ref RetVal, ref RetMsg);
            if (cliAccMod.LastException != null)
                lblMessage.Text = cliAccMod.LastException.Message;
            else
            {
                if (RetMsg != "")
                    this.RegisterClientScriptBlock("", "<script>alert('" + RetMsg + "')</script>");
                divErrors.InnerHtml = "";
            }
            if (RetVal.ToUpper() == "TRUE")
            {
                if (FieldName == "01C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "")
                {
                    //if (GetControlValue("99B.DOB") != "" && GetControlValue("99B.DOB") != "dd/mm/yyyy")
                    //{
                    //    IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                    //    DateTime dateVal = DateTime.Parse(GetControlValue("99B.DOB"), culture);
                    //    OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                    //}
                    //else if (GetControlValue("99B.FIRST_HLDR_FIRSTNAME") != "") { OtherDetails = "NAME:" + GetControlValue("99B.FIRST_HLDR_FIRSTNAME") + GetControlValue("99B.FIRST_HLDR_MIDDLENAME") + GetControlValue("99B.FIRST_HLDR_LASTNAME"); }
                    //else if (GetControlValue("01C.ZIP") != "") { OtherDetails = "PINCODE:" + GetControlValue("01C.ZIP"); }
                    //else if (GetControlValue("01O.FIRST_HLDR_PHONE_NO") != "") { OtherDetails = "MOBILE:" + GetControlValue("01O.FIRST_HLDR_PHONE_NO"); }
                    //else if (GetControlValue("99O.SEX_CODE") != "") { OtherDetails = "GENDER:" + GetControlValue("99O.SEX_CODE"); }

                    DataView dvFH = dsClient.Tables[0].DefaultView;
                    dvFH.RowFilter = "PURPOSE_CODE=1 AND ISNULL(FIELD_VALUE,'') <>''";
                    bool exitLoop = false;
                    foreach (DataRow dr in dvFH.ToTable().Rows)
                    {
                        string Field_Value = dvFH.ToTable().Select("FIELD_NAME = '" + dr["FIELD_NAME"] + "'")[0]["FIELD_VALUE"].ToString();
                        switch (dr["FIELD_NAME"])
                        {
                            case "99B.DOB":
                                IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                                DateTime dateVal = DateTime.Parse(Field_Value, culture);
                                OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                                exitLoop = true;
                                break;
                            case "99B.FIRST_HLDR_FIRSTNAME":
                                OtherDetails = "NAME:" + Field_Value;
                                exitLoop = true;
                                break;
                            case "01C.ZIP":
                                OtherDetails = "PINCODE:" + Field_Value;
                                exitLoop = true;
                                break;
                            case "01O.FIRST_HLDR_PHONE_NO":
                                OtherDetails = "MOBILE:" + Field_Value;
                                exitLoop = true;
                                break;
                            case "99O.SEX_CODE":
                                OtherDetails = "GENDER:" + Field_Value;
                                exitLoop = true;
                                break;
                                //default:
                                //    break;
                        }
                        if (exitLoop) break;//exit foreach bool exitLoop = false;
                    }
                }

                if (FieldName == "02C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "")
                {
                    //if (GetControlValue("02C.DATE_OF_BIRTH") != "" && GetControlValue("02C.DATE_OF_BIRTH") != "dd/mm/yyyy")
                    //{
                    //    IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                    //    DateTime dateVal = DateTime.Parse(GetControlValue("02C.DATE_OF_BIRTH"), culture);
                    //    OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                    //}
                    //else if (GetControlValue("02C.FIRSTNAME") != "") { OtherDetails = "NAME:" + GetControlValue("02C.FIRSTNAME") + GetControlValue("02C.MIDDLENAME") + GetControlValue("02C.LASTNAME"); }
                    //else if (GetControlValue("02C.ZIP") != "") { OtherDetails = "PINCODE:" + GetControlValue("02C.ZIP"); }
                    //else if (GetControlValue("02C.MOBILE_NO") != "") { OtherDetails = "MOBILE:" + GetControlValue("02C.MOBILE_NO"); }

                    DataView dvSH = dsClient.Tables[0].DefaultView;
                    dvSH.RowFilter = "PURPOSE_CODE=2 AND ISNULL(FIELD_VALUE,'') <>''";
                    bool exitLoop = false;
                    foreach (DataRow dr in dvSH.ToTable().Rows)
                    {
                        string Field_Value = dvSH.ToTable().Select("FIELD_NAME = '" + dr["FIELD_NAME"] + "'")[0]["FIELD_VALUE"].ToString();
                        switch (dr["FIELD_NAME"])
                        {
                            case "02C.DATE_OF_BIRTH":
                                IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                                DateTime dateVal = DateTime.Parse(Field_Value, culture);
                                OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                                exitLoop = true;
                                break;
                            case "02C.FIRSTNAME":
                                OtherDetails = "NAME:" + Field_Value;
                                exitLoop = true;
                                break;
                            case "02C.ZIP":
                                OtherDetails = "PINCODE:" + Field_Value;
                                exitLoop = true;
                                break;
                            case "02C.MOBILE_NO":
                                OtherDetails = "MOBILE:" + Field_Value;
                                exitLoop = true;
                                break;
                                //default:
                                //    break;
                        }
                        if (exitLoop) break;//exit foreach bool exitLoop = false;
                    }
                }

                if (FieldName == "03C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "")
                {
                    //if (GetControlValue("03C.DATE_OF_BIRTH") != "" && GetControlValue("03C.DATE_OF_BIRTH") != "dd/mm/yyyy")
                    //{
                    //    IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                    //    DateTime dateVal = DateTime.Parse(GetControlValue("03C.DATE_OF_BIRTH"), culture);
                    //    OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                    //}
                    //else if (GetControlValue("03C.FIRSTNAME") != "") { OtherDetails = "NAME:" + GetControlValue("03C.FIRSTNAME") + GetControlValue("03C.MIDDLENAME") + GetControlValue("03C.LASTNAME"); }
                    //else if (GetControlValue("03C.ZIP") != "") { OtherDetails = "PINCODE:" + GetControlValue("03C.ZIP"); }
                    //else if (GetControlValue("03C.MOBILE_NO") != "") { OtherDetails = "MOBILE:" + GetControlValue("03C.MOBILE_NO"); }

                    DataView dvTH = dsClient.Tables[0].DefaultView;
                    dvTH.RowFilter = "PURPOSE_CODE=3 AND ISNULL(FIELD_VALUE,'') <>''";
                    bool exitLoop = false;
                    foreach (DataRow dr in dvTH.ToTable().Rows)
                    {
                        string Field_Value = dvTH.ToTable().Select("FIELD_NAME = '" + dr["FIELD_NAME"] + "'")[0]["FIELD_VALUE"].ToString();
                        switch (dr["FIELD_NAME"])
                        {
                            case "03C.DATE_OF_BIRTH":
                                IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                                DateTime dateVal = DateTime.Parse(Field_Value, culture);
                                OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                                exitLoop = true;
                                break;
                            case "03C.FIRSTNAME":
                                OtherDetails = "NAME:" + Field_Value;
                                exitLoop = true;
                                break;
                            case "03C.ZIP":
                                OtherDetails = "PINCODE:" + Field_Value;
                                exitLoop = true;
                                break;
                            case "03C.MOBILE_NO":
                                OtherDetails = "MOBILE:" + Field_Value;
                                exitLoop = true;
                                break;
                                //default:
                                //    break;
                        }
                        if (exitLoop) break;//exit foreach bool exitLoop = false;
                    }
                }

                if (FieldName == "06C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "")
                {
                    //if (GetControlValue("06C.DATE_OF_BIRTH") != "" && GetControlValue("06C.DATE_OF_BIRTH") != "dd/mm/yyyy")
                    //{
                    //    IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                    //    DateTime dateVal = DateTime.Parse(GetControlValue("06C.DATE_OF_BIRTH"), culture);
                    //    OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                    //}
                    //else if (GetControlValue("06C.FIRSTNAME") != "") { OtherDetails = "NAME:" + GetControlValue("06C.FIRSTNAME") + GetControlValue("06C.MIDDLENAME") + GetControlValue("06C.LASTNAME"); }
                    //else if (GetControlValue("06C.ZIP") != "") { OtherDetails = "PINCODE:" + GetControlValue("06C.ZIP"); }
                    //else if (GetControlValue("06C.PHONE") != "") { OtherDetails = "MOBILE:" + GetControlValue("06C.PHONE"); }

                    DataView dvFN = dsClient.Tables[0].DefaultView;
                    dvFN.RowFilter = "PURPOSE_CODE=6 AND ISNULL(FIELD_VALUE,'') <>''";
                    bool exitLoop = false;
                    foreach (DataRow dr in dvFN.ToTable().Rows)
                    {
                        string Field_Value = dvFN.ToTable().Select("FIELD_NAME = '" + dr["FIELD_NAME"] + "'")[0]["FIELD_VALUE"].ToString();
                        switch (dr["FIELD_NAME"])
                        {
                            case "06C.DATE_OF_BIRTH":
                                IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                                DateTime dateVal = DateTime.Parse(Field_Value, culture);
                                OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                                exitLoop = true;
                                break;
                            case "06C.FIRSTNAME":
                                OtherDetails = "NAME:" + Field_Value;
                                exitLoop = true;
                                break;
                            case "06C.ZIP":
                                OtherDetails = "PINCODE:" + Field_Value;
                                exitLoop = true;
                                break;
                            case "06C.PHONE":
                                OtherDetails = "MOBILE:" + Field_Value;
                                exitLoop = true;
                                break;
                                //default:
                                //    break;
                        }
                        if (exitLoop) break;//exit foreach bool exitLoop = false;
                    }
                }

                if (FieldName == "6002C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "")
                {
                    //if (GetControlValue("6002C.DATE_OF_BIRTH") != "" && GetControlValue("6002C.DATE_OF_BIRTH") != "dd/mm/yyyy")
                    //{
                    //    IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                    //    DateTime dateVal = DateTime.Parse(GetControlValue("6002C.DATE_OF_BIRTH"), culture);
                    //    OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                    //}
                    //else if (GetControlValue("6002C.FIRSTNAME") != "") { OtherDetails = "NAME:" + GetControlValue("6002C.FIRSTNAME") + GetControlValue("6002C.MIDDLENAME") + GetControlValue("6002C.LASTNAME"); }
                    //else if (GetControlValue("6002C.ZIP") != "") { OtherDetails = "PINCODE:" + GetControlValue("6002C.ZIP"); }
                    //else if (GetControlValue("6002C.PHONE") != "") { OtherDetails = "MOBILE:" + GetControlValue("6002C.PHONE"); }

                    DataView dvSN = dsClient.Tables[0].DefaultView;
                    dvSN.RowFilter = "PURPOSE_CODE=6002 AND ISNULL(FIELD_VALUE,'') <>''";
                    bool exitLoop = false;
                    foreach (DataRow dr in dvSN.ToTable().Rows)
                    {
                        string Field_Value = dvSN.ToTable().Select("FIELD_NAME = '" + dr["FIELD_NAME"] + "'")[0]["FIELD_VALUE"].ToString();
                        switch (dr["FIELD_NAME"])
                        {
                            case "6002C.DATE_OF_BIRTH":
                                IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                                DateTime dateVal = DateTime.Parse(Field_Value, culture);
                                OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                                exitLoop = true;
                                break;
                            case "6002C.FIRSTNAME":
                                OtherDetails = "NAME:" + Field_Value;
                                exitLoop = true;
                                break;
                            case "6002C.ZIP":
                                OtherDetails = "PINCODE:" + Field_Value;
                                exitLoop = true;
                                break;
                            case "6002C.PHONE":
                                OtherDetails = "MOBILE:" + Field_Value;
                                exitLoop = true;
                                break;
                                //default:
                                //    break;
                        }
                        if (exitLoop) break;//exit foreach bool exitLoop = false;
                    }
                }

                if (FieldName == "6003C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "")
                {
                    //if (GetControlValue("6003C.DATE_OF_BIRTH") != "" && GetControlValue("6003C.DATE_OF_BIRTH") != "dd/mm/yyyy")
                    //{
                    //    IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                    //    DateTime dateVal = DateTime.Parse(GetControlValue("6003C.DATE_OF_BIRTH"), culture);
                    //    OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                    //}
                    //else if (GetControlValue("6003C.FIRSTNAME") != "") { OtherDetails = "NAME:" + GetControlValue("6003C.FIRSTNAME") + GetControlValue("6003C.MIDDLENAME") + GetControlValue("6003C.LASTNAME"); }
                    //else if (GetControlValue("6003C.ZIP") != "") { OtherDetails = "PINCODE:" + GetControlValue("6003C.ZIP"); }
                    //else if (GetControlValue("6003C.PHONE") != "") { OtherDetails = "MOBILE:" + GetControlValue("6003C.PHONE"); }

                    DataView dvTN = dsClient.Tables[0].DefaultView;
                    dvTN.RowFilter = "PURPOSE_CODE=6003 AND ISNULL(FIELD_VALUE,'') <>''";
                    bool exitLoop = false;
                    foreach (DataRow dr in dvTN.ToTable().Rows)
                    {
                        string Field_Value = dvTN.ToTable().Select("FIELD_NAME = '" + dr["FIELD_NAME"] + "'")[0]["FIELD_VALUE"].ToString();
                        switch (dr["FIELD_NAME"])
                        {
                            case "6003C.DATE_OF_BIRTH":
                                IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                                DateTime dateVal = DateTime.Parse(Field_Value, culture);
                                OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
                                exitLoop = true;
                                break;
                            case "6003C.FIRSTNAME":
                                OtherDetails = "NAME:" + Field_Value;
                                exitLoop = true;
                                break;
                            case "6003C.ZIP":
                                OtherDetails = "PINCODE:" + Field_Value;
                                exitLoop = true;
                                break;
                            case "6003C.PHONE":
                                OtherDetails = "MOBILE:" + Field_Value;
                                exitLoop = true;
                                break;
                                //default:
                                //    break;
                        }
                        if (exitLoop) break;//exit foreach bool exitLoop = false;
                    }
                }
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
                string[] arrColumnName = sbColumnsData.ToString().Split('~');
                string OtherDetails = "";
                sbValues.Length = 0;
                dsData = (DataSet)Session["dsData"];
                for (int i = 0; i < arrColumnName.Length; i++)
                {
                    sFieldName = arrColumnName[i].ToString().ToUpper();
                    sValue = GetControlValue(sFieldName);

                    if ((sFieldName == "01C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "02C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "03C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") ||
                        (sFieldName == "06C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "6002C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "6003C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != ""))
                    {
                        if ((sFieldName == "01C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "02C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "03C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != ""))
                        {
                            hdnCurrenttab.Value = "8388608";
                        }

                        if ((sFieldName == "06C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "6002C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "6003C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != ""))
                        {
                            hdnCurrenttab.Value = "2";
                        }
                        OtherDetails = SetOtherDetails(sFieldName);
                        string AadharValutNo = GetToken(sValue, dsData.Tables[0].Select("FIELD_NAME = '" + sFieldName + "'")[0]["CONTROL_TEXT"].ToString(), OtherDetails);
                        if (dsData.Tables[6].Rows.Count > 0)
                        {
                            dsData.Tables[6].Select("FIELD_NAME = '" + sFieldName.Split('.')[0] + ".AADHAR_VAULT_NO'")[0]["MODIFIED_VALUE"] = AadharValutNo;
                        }
                        /*foreach (DataRow rowCV in dtFieldControlValue.Select("FieldCtrlName='" + AADHAARFieldVaultFieldMapping[sFieldName] + "'"))
                        {
                            rowCV["FieldCtrlValue"] = AadharValutNo;
                        }*/

                        Session["dsData"] = dsData;
                        Session["dtFieldControlValue"] = dtFieldControlValue;
                    }
                }
                ManageStateForModifiableFieldDetails(dsData);
                LoadControls();
                FillForm();
            }
        }
        private void btnGetAadhar_ServerClick(object sender, System.EventArgs e)
        {
            StringBuilder sbColumnsData = (StringBuilder)Session["sbColumns"];

            string sFieldName = "", sValue = "";
            if (sbColumnsData.Length > 0)
            {
                string[] arrColumnName = sbColumnsData.ToString().Split('~');

                sbValues.Length = 0;
                dsData = (DataSet)Session["dsData"];
                for (int i = 0; i < arrColumnName.Length; i++)
                {
                    sFieldName = arrColumnName[i].ToString().ToUpper();
                    sValue = GetControlValue(sFieldName);
                    //AADHAR_VAULT_NO UNIQUE_IDENTIFICATION_NUMBER
                    if ((sFieldName == "01C.AADHAR_VAULT_NO" && sValue != "") || (sFieldName == "02C.AADHAR_VAULT_NO" && sValue != "") || (sFieldName == "03C.AADHAR_VAULT_NO" && sValue != "") ||
                        (sFieldName == "06C.AADHAR_VAULT_NO" && sValue != "") || (sFieldName == "6002C.AADHAR_VAULT_NO" && sValue != "") || (sFieldName == "6003C.AADHAR_VAULT_NO" && sValue != ""))
                    {
                        if ((sFieldName == "01C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "02C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "03C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != ""))
                        {
                            hdnCurrenttab.Value = "8388608";
                        }

                        if ((sFieldName == "06C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "6002C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != "") || (sFieldName == "6003C.UNIQUE_IDENTIFICATION_NUMBER" && sValue != ""))
                        {
                            hdnCurrenttab.Value = "2";
                        }
                        string AadharID = GetAadhar(sValue, dsData.Tables[0].Select("FIELD_NAME = '" + sFieldName + "'")[0]["CONTROL_TEXT"].ToString());

                        if (dsData.Tables[6].Rows.Count > 0)
                        {
                            dsData.Tables[6].Select("FIELD_NAME = '" + sFieldName.Split('.')[0] + ".UNIQUE_IDENTIFICATION_NUMBER'")[0]["MODIFIED_VALUE"] = AadharID;
                        }
                        foreach (DataRow rowCV in dtFieldControlValue.Select("FieldCtrlName='" + sFieldName.Split('.')[0] + ".UNIQUE_IDENTIFICATION_NUMBER'"))
                        {
                            rowCV["FieldCtrlValue"] = AadharID;
                        }

                        Session["dsData"] = dsData;
                        Session["dtFieldControlValue"] = dtFieldControlValue;
                        ManageStateForModifiableFieldDetails(dsData);
                        LoadControls();
                        FillForm();
                    }
                }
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

            string message = cs.GetTokenFromAadhar(AadharID, OtherDetails, ref AadharVaultNo, AadharIdentifier);
            if (message.ToUpper() != "SUCCESS")
            {
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), AadharVaultNo);
                string sMsg = "<script> alert(\"" + message + "\") </script>";
                Page.RegisterClientScriptBlock("Script", sMsg);
                AadharVaultNo = "";
            }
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
            return AadharID;
        }
    }
}
