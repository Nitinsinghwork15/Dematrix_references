using System;
using System.Text;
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
using System.IO;
using System.Collections.Specialized;
using System.Collections.Generic;
using System.Configuration;
using eDPBOS.Core.Components;


namespace eDPBOS.NSDL
{
    /// <summary>
    /// Summary description for frmKYCAccountOpening.
    /// </summary>
    public class frmKYCAccountOpening : System.Web.UI.Page
    {

        private string RetVal;
        private string RetMsg;
        private string Errors = "";


        DataSet dsKRAData = new DataSet();
        DataSet dsMasters = new DataSet();
        eDPBOS.NSDL.KRAManager objKRA = new eDPBOS.NSDL.KRAManager();


        System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB", true);

        protected System.Web.UI.WebControls.Label lblTitle;
        protected System.Web.UI.WebControls.Label lblMessage;

        private bool bSessionExpired = false;
        eDPBOS.ConnectionManager oConnMngr = null;
        eDPBOS.ConnectionManager oNsdlConnMngr = null;
        private eDPBOS.UserSession oUserSession = null;
        private System.Data.SqlClient.SqlConnection oConn = null;
        private System.Data.SqlClient.SqlConnection oNsdlConn = null;
        protected System.Web.UI.HtmlControls.HtmlInputButton saveBtn;
        protected System.Web.UI.WebControls.Label CURRENT_STATUS;
        protected System.Web.UI.HtmlControls.HtmlSelect KRA_CODE;
        protected System.Web.UI.HtmlControls.HtmlInputText PAN;
        protected System.Web.UI.HtmlControls.HtmlSelect ENTITY_TYPE;
        protected System.Web.UI.HtmlControls.HtmlInputText HOLDER_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText APPLICATION_NO;
        protected System.Web.UI.HtmlControls.HtmlInputText DATE_OF_APPLICATION;
        protected System.Web.UI.HtmlControls.HtmlSelect PAN_EXEMPTION_FLAG;
        protected System.Web.UI.HtmlControls.HtmlSelect PAN_EXEMPTION_CATEGORY;
        protected System.Web.UI.HtmlControls.HtmlSelect PAN_EXEMPTION_PROOF;
        protected System.Web.UI.HtmlControls.HtmlSelect RESIDENTIAL_STATUS_PROOF;
        protected System.Web.UI.HtmlControls.HtmlInputText HOLDER_FATHER_NAME;
        protected System.Web.UI.HtmlControls.HtmlSelect GENDER;
        protected System.Web.UI.HtmlControls.HtmlSelect MARITAL_STATUS;
        protected System.Web.UI.HtmlControls.HtmlSelect NATIONALITY_FLAG;
        protected System.Web.UI.HtmlControls.HtmlSelect ENTITY_STATUS;
        protected System.Web.UI.HtmlControls.HtmlInputText ENTITY_STATUS_OTHERS;
        protected System.Web.UI.HtmlControls.HtmlSelect ID_PROOF;
        protected System.Web.UI.HtmlControls.HtmlInputText ID_PROOF_OTHERS;
        protected System.Web.UI.HtmlControls.HtmlInputText UID_DID;
        protected System.Web.UI.HtmlControls.HtmlInputText DATE_OF_BIRTH;
        protected System.Web.UI.HtmlControls.HtmlInputText PLACE_OF_INCORPORATION;
        protected System.Web.UI.HtmlControls.HtmlInputText DATE_OF_COMMENCEMENT;
        protected System.Web.UI.HtmlControls.HtmlInputText CORR_ADDRESS_1;
        protected System.Web.UI.HtmlControls.HtmlInputText CORR_ADDRESS_2;
        protected System.Web.UI.HtmlControls.HtmlInputText CORR_ADDRESS_3;
        protected System.Web.UI.HtmlControls.HtmlInputText CORR_CITY;
        protected System.Web.UI.HtmlControls.HtmlInputText CORR_PIN;
        protected System.Web.UI.HtmlControls.HtmlSelect CORR_COUNTRY;
        protected System.Web.UI.HtmlControls.HtmlSelect CORR_STATE;
        protected System.Web.UI.HtmlControls.HtmlInputText OFF_TEL_ISD;
        protected System.Web.UI.HtmlControls.HtmlInputText OFF_TEL_STD;
        protected System.Web.UI.HtmlControls.HtmlInputText OFF_TEL_NO;
        protected System.Web.UI.HtmlControls.HtmlInputText RES_TEL_ISD;
        protected System.Web.UI.HtmlControls.HtmlInputText RES_TEL_STD;
        protected System.Web.UI.HtmlControls.HtmlInputText RES_TEL_NO;
        protected System.Web.UI.HtmlControls.HtmlInputText MOB_TEL_ISD;
        protected System.Web.UI.HtmlControls.HtmlInputText ISD_2;
        protected System.Web.UI.HtmlControls.HtmlInputText FAX_TEL_ISD;
        protected System.Web.UI.HtmlControls.HtmlInputText FAX_TEL_STD;
        protected System.Web.UI.HtmlControls.HtmlInputText FAX_TEL_NO;
        protected System.Web.UI.HtmlControls.HtmlInputText HOLDER_EMAIL_ID;
        protected System.Web.UI.HtmlControls.HtmlInputText EMAIL_ID_2;
        protected System.Web.UI.HtmlControls.HtmlSelect CORR_ADD_PROOF;
        protected System.Web.UI.HtmlControls.HtmlInputText CORR_ADD_PROOF_OTHERS;
        protected System.Web.UI.HtmlControls.HtmlInputText CORR_ADD_PROOF_REF;
        protected System.Web.UI.HtmlControls.HtmlInputText CORR_ADD_PROOF_REF_EXPIRY;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox PERM_FORN_ADD_SAME_AS_CORR;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_FORN_ADDRESS_1;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_FORN_ADDRESS_2;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_FORN_ADDRESS_3;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_FORN_CITY;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_FORN_PIN;
        protected System.Web.UI.HtmlControls.HtmlSelect PERM_FORN_COUNTRY;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_FORN_ADD_COUNTRY_OTHERS;
        protected System.Web.UI.HtmlControls.HtmlSelect PERM_FORN_STATE;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_FORN_STATE_OTHERS;
        protected System.Web.UI.HtmlControls.HtmlSelect PERM_FORN_ADD_PROOF;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_FORN_ADD_PROOF_OTHERS;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_FORN_ADD_PROOF_REF;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_FORN_ADD_PROOF_REF_EXPIRY;
        protected System.Web.UI.HtmlControls.HtmlSelect GROSS_ANNUAL_INCOME;
        protected System.Web.UI.HtmlControls.HtmlInputText NETWORTH;
        protected System.Web.UI.HtmlControls.HtmlInputText NETWORTH_DATE;
        protected System.Web.UI.HtmlControls.HtmlSelect OCCUPATION;
        protected System.Web.UI.HtmlControls.HtmlInputText OCCUPATION_OTHERS;
        protected System.Web.UI.HtmlControls.HtmlSelect OTHER_INFO_FLAG;
        protected System.Web.UI.HtmlControls.HtmlTextArea OTHER_INFO_REMARKS;
        protected System.Web.UI.HtmlControls.HtmlSelect IPV_PERFORMED;
        protected System.Web.UI.HtmlControls.HtmlInputText IPV_DATE;
        protected System.Web.UI.HtmlControls.HtmlInputText CLIENT_ACTIVATION_DATE;
        protected System.Web.UI.HtmlControls.HtmlInputText CLIENT_UPDATION_DATE;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox RECEIVED_TRUE_COPIES;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox RECEIVED_SELF_CERTIFIED_COPIES;
        protected System.Web.UI.HtmlControls.HtmlInputText CONSTITUTION_TYPE_OTHERS;
        //Holder info controls end


        //signatory controls start
        protected System.Web.UI.HtmlControls.HtmlInputText SIGNATORY_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText SIGNATORY_PAN;
        protected System.Web.UI.HtmlControls.HtmlInputText SIGNATORY_UID_DID;
        protected System.Web.UI.HtmlControls.HtmlSelect RELATION_WITH_APPLICANT;
        protected System.Web.UI.HtmlControls.HtmlInputText RELATION_WITH_APPLICANT_OTHERS;
        protected System.Web.UI.HtmlControls.HtmlSelect SIGNATORY_POLITICAL_CONNECTION;
        protected System.Web.UI.HtmlControls.HtmlSelect SIGNATORY_PAN_EXEMPTION_PROOF;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_ADDRESS_LINE_1;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_ADDRESS_LINE_2;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_ADDRESS_LINE_3;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_CITY;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_PIN;
        protected System.Web.UI.HtmlControls.HtmlSelect PERM_COUNTRY;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_COUNTRY_OTHERS;
        protected System.Web.UI.HtmlControls.HtmlSelect PERM_STATE;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_STATE_OTHERS;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdNew;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdSave;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdClear;
        protected System.Web.UI.HtmlControls.HtmlInputButton cmdDelete;
        protected System.Web.UI.HtmlControls.HtmlTable signatoryAddnTbl;
        protected System.Web.UI.WebControls.Xml XmlSignatoryDetails;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdn_SERIAL_NO;
        protected System.Web.UI.HtmlControls.HtmlInputHidden HdnProcessTokenNo;
        protected System.Web.UI.HtmlControls.HtmlGenericControl errorDialog;
        protected System.Web.UI.HtmlControls.HtmlTable Tblerror;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnErrorMessages;
        protected System.Web.UI.HtmlControls.HtmlInputText CORR_COUNTRY_OTHERS;
        protected System.Web.UI.HtmlControls.HtmlInputText CORR_STATE_OTHERS;
        //protected System.Web.UI.HtmlControls.HtmlInputButton cancelBtn;
        protected System.Web.UI.HtmlControls.HtmlInputButton ModifyBtn;
        protected System.Web.UI.HtmlControls.HtmlInputButton ReleaseBtn;
        protected System.Web.UI.HtmlControls.HtmlInputButton RejectBtn;
        protected System.Web.UI.HtmlControls.HtmlInputButton CancelBtn;
        protected System.Web.UI.HtmlControls.HtmlInputButton BackBtn;
        protected System.Web.UI.HtmlControls.HtmlInputButton NewBtn;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBoKYCRefNo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnKRAType;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnMode;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFormAction;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnMenu;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnIsSaveOrUpdateSignatory;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnKRAXML;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnKRAMasterData;
        protected System.Web.UI.WebControls.Label BO_KYC_REFERENCE_NO1;
        protected System.Web.UI.WebControls.Label KRA_ACKNOWLEDGEMENT_NO1;
        protected System.Web.UI.WebControls.Label BO_STATUS1;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnIsIndividualOrNonIndividual;
        protected System.Web.UI.WebControls.DataGrid grdHolderInfo;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnDatabase;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHolderIndicator;
        protected System.Web.UI.HtmlControls.HtmlGenericControl lblHolderInfoTitle;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejectionCode;
        protected System.Web.UI.HtmlControls.HtmlSelect POLITICAL_CONNECTION;
        protected System.Web.UI.HtmlControls.HtmlInputText MOB_TEL_NO;
        protected System.Web.UI.HtmlControls.HtmlInputText MOBILE_NO_2;
        protected System.Web.UI.HtmlControls.HtmlSelect NATIONALITY;
        protected System.Web.UI.HtmlControls.HtmlInputText IPV_OFFICER_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText IPV_OFFICER_DESIGNATION;
        protected System.Web.UI.HtmlControls.HtmlInputText IPV_ORGANIZATION;
        protected System.Web.UI.HtmlControls.HtmlSelect IS_OLD_CLIENT;
        protected System.Web.UI.HtmlControls.HtmlInputText CLIENT_ID;
        protected System.Web.UI.HtmlControls.HtmlInputText DOC_RECEIPT_DATE_AT_KRA;
        protected System.Web.UI.HtmlControls.HtmlInputText NO_OF_DOCUMENTS_SUBMITTED;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox CORR_ADD_SAME_AS_PERM;
        protected System.Web.UI.WebControls.Label KYC_STATUS1;
        protected System.Web.UI.HtmlControls.HtmlInputText SIGNATORY_UID;
        //signatory controls start
        //Added By Chadnani
        protected System.Web.UI.HtmlControls.HtmlInputText APPLICANT_FIRST_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText APPLICANT_MIDDLE_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText APPLICANT_LAST_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText APPLICANT_NAME_PREFIX;
        protected System.Web.UI.HtmlControls.HtmlInputText MAIDEN_NAME_PREFIX;
        protected System.Web.UI.HtmlControls.HtmlInputText MAIDEN_FIRST_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText MAIDEN_MIDDLE_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText MAIDEN_LAST_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText MAIDEN_FULL_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText FATHER_SPOUSE_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText FATHER_SPOUSE_MIDDLE_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText FATHER_SPOUSE_LAST_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText Applicant_Mother_Name_Prefix;
        protected System.Web.UI.HtmlControls.HtmlInputText MOTHER_FIRST_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText MOTHER_MIDDLE_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText MOTHER_LAST_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText MOTHER_FULL_NAME;
        protected System.Web.UI.HtmlControls.HtmlSelect CONSTITUTION_TYPE;
        protected System.Web.UI.HtmlControls.HtmlInputFile imgFile;
        protected System.Web.UI.WebControls.DropDownList IMAGE_TYPE1;
        protected System.Web.UI.HtmlControls.HtmlInputButton Upload;
        //  protected System.Web.UI.HtmlControls.HtmlInputButton btnSave;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFileName;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPngPath;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnModevalue;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_DOB;
        protected System.Web.UI.HtmlControls.HtmlSelect REL_PER_RELATION_TYPE;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton REL_PER_RELATION_TYPE1;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton REL_PER_RELATION_TYPE2;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdn_REL_PER_SERIAL_NO;
        protected System.Web.UI.HtmlControls.HtmlSelect RESIDENTIAL_STATUS;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox RECEIVED_NOTARY;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton FATHER_SPOUSE_FLAG;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton FATHER_FLAG;
        protected System.Web.UI.HtmlControls.HtmlInputRadioButton SPOUSE_FLAG;
        protected System.Web.UI.HtmlControls.HtmlGenericControl divError;
        protected System.Web.UI.HtmlControls.HtmlSelect ACCOUNT_TYPE;
        protected System.Web.UI.HtmlControls.HtmlSelect ACCOUNT_HOLDER_TYPE_FLAG;
        protected System.Web.UI.HtmlControls.HtmlSelect ACCT_HOLDER_TYPE;
        protected System.Web.UI.HtmlControls.HtmlInputText FATHER_SPOUSE_PREFIX;
        protected System.Web.UI.HtmlControls.HtmlSelect COUNTRY_OF_INCORPORATION;
        protected System.Web.UI.HtmlControls.HtmlSelect COUNTRY_OF_RESIDENCE;
        protected System.Web.UI.HtmlControls.HtmlSelect UNIQUE_IDENTIFICATION_TYPE;
        protected System.Web.UI.HtmlControls.HtmlInputText TIN;
        protected System.Web.UI.HtmlControls.HtmlSelect TIN_COUNTRY;
        protected System.Web.UI.HtmlControls.HtmlSelect COUNTRY_OF_BIRTH;
        protected System.Web.UI.HtmlControls.HtmlInputText PLACE_OF_BIRTH;
        protected System.Web.UI.HtmlControls.HtmlSelect CORR_ADD_TYPE;
        protected System.Web.UI.HtmlControls.HtmlInputText CORR_ADD_DISTIRCT;
        protected System.Web.UI.HtmlControls.HtmlSelect PERM_FORN_ADD_TYPE;
        protected System.Web.UI.HtmlControls.HtmlInputText PERM_FORN_ADD_DISTIRCT;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox JURISDICTION_RESIDENT_OUTSIDE_INDIA_FLAG;
        protected System.Web.UI.HtmlControls.HtmlSelect JURISDICTION_RESIDENCE_COUNTRY;
        protected System.Web.UI.HtmlControls.HtmlSelect JUR_ADD_ADD_SAME_AS_PERM;
        protected System.Web.UI.HtmlControls.HtmlSelect JURISDICTION_ADDRESS_TYPE;
        protected System.Web.UI.HtmlControls.HtmlInputText JURISDICTION_ADDRESS_ADD1;
        protected System.Web.UI.HtmlControls.HtmlInputText JURISDICTION_ADDRESS_ADD2;
        protected System.Web.UI.HtmlControls.HtmlInputText JURISDICTION_ADDRESS_ADD3;
        protected System.Web.UI.HtmlControls.HtmlInputText JURISDICTION_ADDRESS_CITY;
        protected System.Web.UI.HtmlControls.HtmlInputText JURISDICTION_ADDRESS_PIN;
        protected System.Web.UI.HtmlControls.HtmlSelect JURISDICTION_ADDRESS_COUNTRY;
        protected System.Web.UI.HtmlControls.HtmlSelect JURISDICTION_ADDRESS_STATE;
        protected System.Web.UI.HtmlControls.HtmlSelect JURISDICTION_ADDRESS_PROOF_ID;
        protected System.Web.UI.HtmlControls.HtmlInputText PLACE_OF_DECLARATION;
        protected System.Web.UI.HtmlControls.HtmlSelect Risk_Category;
        protected System.Web.UI.HtmlControls.HtmlInputText ORGANISATION_CODE;
        protected System.Web.UI.HtmlControls.HtmlIframe iImage;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_PREFIX;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_FIRST_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_MIDDLE_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_LAST_NAME;
        protected System.Web.UI.HtmlControls.HtmlSelect REL_PER_GENDER;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_KYC_NO;
        protected System.Web.UI.HtmlControls.HtmlSelect REL_PER_ID_PROOF;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_IPV_OFFICER_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_IPV_OFFICER_DESIGNATION;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_IPV_OFFICER_BRANCH;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_IPV_OFFICER_CODE;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_IPV_ORGANIZATION;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_IPV_ORGANIZATION_CODE;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdncount;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnIdMaster;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnIPV_OFFICER_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnIPV_OFFICER_CODE;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnIPV_OFFICER_DESIGNATION;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnIPV_ORGANIZATION;

        protected System.Web.UI.HtmlControls.HtmlSelect ID_TYPE1;
        protected System.Web.UI.HtmlControls.HtmlSelect ID_TYPE2;
        protected System.Web.UI.HtmlControls.HtmlSelect ID_TYPE3;
        protected System.Web.UI.HtmlControls.HtmlSelect ID_TYPE4;
        protected System.Web.UI.HtmlControls.HtmlSelect ID_TYPE5;

        protected System.Web.UI.HtmlControls.HtmlInputText ID_NUMBER1;
        protected System.Web.UI.HtmlControls.HtmlInputText ID_NUMBER2;
        protected System.Web.UI.HtmlControls.HtmlInputText ID_NUMBER3;
        protected System.Web.UI.HtmlControls.HtmlInputText ID_NUMBER4;
        protected System.Web.UI.HtmlControls.HtmlInputText ID_NUMBER5;

        protected System.Web.UI.HtmlControls.HtmlInputText ID_EXPIRY_DATE1;
        protected System.Web.UI.HtmlControls.HtmlInputText ID_EXPIRY_DATE2;
        protected System.Web.UI.HtmlControls.HtmlInputText ID_EXPIRY_DATE3;
        protected System.Web.UI.HtmlControls.HtmlInputText ID_EXPIRY_DATE4;
        protected System.Web.UI.HtmlControls.HtmlInputText ID_EXPIRY_DATE5;

        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ID_PROOF_SUBMITTED1;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ID_PROOF_SUBMITTED2;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ID_PROOF_SUBMITTED3;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ID_PROOF_SUBMITTED4;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ID_PROOF_SUBMITTED5;

        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ID_VERIFICATION1;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ID_VERIFICATION2;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ID_VERIFICATION3;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ID_VERIFICATION4;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ID_VERIFICATION5;

        protected System.Web.UI.HtmlControls.HtmlInputText IPV_OFFICER_CODE;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnDelete;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnFileType;
        protected System.Web.UI.HtmlControls.HtmlIframe Iframe1;
        protected System.Web.UI.HtmlControls.HtmlInputText DATE_OF_DECLARATION;
        //End
        protected System.Web.UI.HtmlControls.HtmlForm KRAform;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNumber;
        protected System.Web.UI.HtmlControls.HtmlInputButton NextBtn;
        protected System.Web.UI.HtmlControls.HtmlInputButton PreviousBtn;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCorrAddProof;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPermAddProof;
        //Added by chandni
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_PLACE_OF_DECLARATION;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_DATE_OF_DECLARATION;
        protected System.Web.UI.HtmlControls.HtmlSelect REL_PER_DOCUMENT_RECIECVED;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_KYC_VERIFICATION_DATE;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_PAN_CARD;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_VOTER_ID;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_PASSPORT_NUMBER;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_PASSPORT_EXPIRYDATE;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_DRIVING_LICENSE;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_DRIVING_LICENSE_EXPIRYDATE;

        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_UID;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_NREGA_JOBCARD;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_OTHERS_NAME;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_OTHER_IDENTIFICATION_NUMBER;
        protected System.Web.UI.HtmlControls.HtmlInputText AADHAR_VAULT_REF_NO;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetTokenFirstHolder;
        protected System.Web.UI.HtmlControls.HtmlInputButton btnGetAadhar;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnIdProofDetails;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrenttab;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox FORM60;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox REL_PER_FORM60;
        protected System.Web.UI.HtmlControls.HtmlInputText NATIONAL_POP_REG_LETTER;
        protected System.Web.UI.HtmlControls.HtmlInputText E_KYC_AUTHENTICATION;
        protected System.Web.UI.HtmlControls.HtmlInputText OFFLINE_VERIFICATION_UID;
        protected System.Web.UI.HtmlControls.HtmlInputText IMG_NAME_PHOTOGRAPH;
        protected System.Web.UI.HtmlControls.HtmlInputText IMG_NAME_POI;
        protected System.Web.UI.HtmlControls.HtmlInputText IMG_NAME_POA_CURRENT_ADD;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox POI_SAME_AS_CURR_ADD;
        protected System.Web.UI.HtmlControls.HtmlInputText CURR_ADDRESS_1;
        protected System.Web.UI.HtmlControls.HtmlInputText CURR_ADDRESS_2;
        protected System.Web.UI.HtmlControls.HtmlInputText CURR_ADDRESS_3;
        protected System.Web.UI.HtmlControls.HtmlInputText CURR_ADDRESS_CITY;
        protected System.Web.UI.HtmlControls.HtmlInputText CURR_ADDRESS_DISTRICT;
        protected System.Web.UI.HtmlControls.HtmlSelect DOCUMENT_RECIECVED;

        protected System.Web.UI.HtmlControls.HtmlInputText CURR_ADDRESS_PIN;
        protected System.Web.UI.HtmlControls.HtmlInputText RESI_TEL_ISD;
        protected System.Web.UI.HtmlControls.HtmlInputText RESI_TEL_NO;
        protected System.Web.UI.HtmlControls.HtmlInputText OFFICE_TEL_ISD;
        protected System.Web.UI.HtmlControls.HtmlInputText OFFICE_TEL_NO;
        protected System.Web.UI.HtmlControls.HtmlInputText MOBILE_NO_ISD;
        protected System.Web.UI.HtmlControls.HtmlInputText MOBILE_NO;
        protected System.Web.UI.HtmlControls.HtmlInputText EMAIL_ID;
        protected System.Web.UI.HtmlControls.HtmlInputText REMARKS;
        protected System.Web.UI.HtmlControls.HtmlInputText REL_PER_TYPE_OTHERS;
        protected System.Web.UI.HtmlControls.HtmlSelect CURR_ADDRESS_STATE;
        protected System.Web.UI.HtmlControls.HtmlSelect CURR_ADDRESS_COUNTRY;
        protected System.Web.UI.HtmlControls.HtmlSelect PROOF_OF_ADDRESS;
        private void Page_Unload(object sender, System.EventArgs e)
        {

            if (bSessionExpired)
            {
                string sClientScript;
                sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT", sClientScript);
            }
            else
            {
                try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Start Page_Unload of" + this.Page.ToString()); }
                catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), "", this.Page.ToString(), "Start Page_Unload of" + this.Page.ToString()); }

                try
                {
                    oConnMngr.ReleaseDBConnection();
                    oNsdlConnMngr.ReleaseDBConnection();
                }
                catch { }

                try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "End Page_Unload of" + this.Page.ToString()); }
                catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "End Page_Unload of" + this.Page.ToString()); }
            }
        }


        private void Page_Load(object sender, System.EventArgs e)
        {
            try
            {
                try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Start Page_Load of" + this.Page.ToString()); }
                catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), "", this.Page.ToString(), "Start Page_Load of" + this.Page.ToString()); }

                oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString()
                    , Application["SYS_DATABASE"].ToString());

                string KRADB = "";
                if (Request.QueryString["KRA_DB"] != null)
                {
                    KRADB = Request.QueryString["KRA_DB"].ToString();//from database link or form NSDLInvAcct page or 
                    hdnMenu.Value = Request.QueryString["KRA_DB"].ToString();////for change bg color
                }
                else
                {
                    if (Request.QueryString["KRAType"] != null)
                    {
                        KRADB = Request.QueryString["KRAType"].ToString();//from frmKYCSearchAccounts page
                        hdnMenu.Value = Request.QueryString["KRAType"].ToString();//for change bg color
                    }
                }

                if (KRADB == "NDML")
                {
                    oNsdlConnMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString()
                        , Application["NSDL_DATABASE"].ToString());
                }
                else//if "CVLKRA"
                {
                    oNsdlConnMngr = new eDPBOS.ConnectionManager(Application["CDSL_DB_SERVER"].ToString()
                        , Application["CDSL_DATABASE"].ToString());
                }


                oUserSession = (eDPBOS.UserSession)Session["USER_SESSION"];
                oConnMngr.ClearError();

                if (oUserSession == null)
                {
                    this.lblMessage.Text = " Session expired.<br>";
                    this.lblMessage.Text += "<a href=\"../core/login.aspx?ERR=SESSION TIMEOUT&UID=\">Login again</a>";
                    //oConn = oConnMngr.GetDefaultDBConnection(); 
                    bSessionExpired = true;
                    return;
                }
                oConn = oConnMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());
                oNsdlConn = oNsdlConnMngr.GetDBConnection("eDPBOS_" + oUserSession.UserId.Trim().ToUpper());

                eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
                oUser.DataConnection = oConn;
                oUser.Initilize();

                objKRA.dataConnectionNSDL = this.oNsdlConn;
                objKRA.dataConnection = this.oConn;

                if (!oUser.UpdateUserSession(ref oUserSession))
                    Session["USER_SESSION"] = oUserSession;
                //lblMessage.Text = "";

                if (oConn == null)
                {
                    oConnMngr.ReleaseDBConnection();
                    return;
                }
                if (oNsdlConn == null)
                {
                    oNsdlConnMngr.ReleaseDBConnection();
                    return;
                }
                if (!IsPostBack)
                {
                    HdnProcessTokenNo.Value = oUserSession.UserId + "_" + System.DateTime.Now.ToString("yyyyMMddhhmmss");
                    InitState();
                    bindKRAType();
                    InitKRAData();//keep this method before LoadMaster()
                    hdnErrorMessages.Value = "";
                    LoadMasters();
                    BindddlInstType();
                    lblHolderInfoTitle.Visible = false;

                    if (Request.QueryString["BoRefId"] != null && Request.QueryString["KRAType"] != null && Request.QueryString["Mode"] != null && Request.QueryString["FormAction"] != null)
                    {
                        hdnBoKYCRefNo.Value = Request.QueryString["BoRefId"];
                        hdnKRAType.Value = Request.QueryString["KRAType"];
                        hdnDatabase.Value = Request.QueryString["KRAType"];//Not required now
                        hdnMode.Value = Request.QueryString["FormAction"];//Menu--Cancel/Release/Reject/View/View_New/View_Exst --return
                        hdnFormAction.Value = Request.QueryString["Mode"];//ButtornClick--Cancel/Release/Reject/Modify /View
                                                                          //Added By Chandni on 6-1-2016 to do functionality of Modification by Changing button Action from relase to Modify
                        if (hdnFormAction.Value == "RELEASE")
                        {
                            hdnFormAction.Value = "MODIFY";
                        }
                        //End
                        //in modify mode kra code and entity type should be disable
                        KRA_CODE.Disabled = true;
                        ENTITY_TYPE.Disabled = true;
                        CONSTITUTION_TYPE.Disabled = true;

                        EditKYC(hdnBoKYCRefNo.Value, "", "");//This function edit holder info
                        updateFooterStatus();
                        //in modify and view mode back button always display and save button always none	
                        BackBtn.Style["display"] = "inline";
                        saveBtn.Style["display"] = "none";
                        NewBtn.Style["display"] = "none";
                        cmdDelete.Style["display"] = "none";

                        if (hdnMode.Value == "CANCEL" || hdnMode.Value == "RELEASE" || hdnMode.Value == "REJECT" || hdnMode.Value == "VIEW" || hdnMode.Value == "VIEW_NEW" || hdnMode.Value == "VIEW_EXST" || hdnMode.Value == "VIEW_REG")
                        {
                            if (hdnFormAction.Value == "CANCEL")
                            {//cancel
                                CancelBtn.Style["display"] = "inline";
                                RejectBtn.Style["display"] = "none";
                                ReleaseBtn.Style["display"] = "none";
                                ModifyBtn.Style["display"] = "none";
                                NextBtn.Style["display"] = "none";
                                PreviousBtn.Style["display"] = "none";
                            }
                            else if (hdnFormAction.Value == "RELEASE")
                            {//release
                                CancelBtn.Style["display"] = "none";
                                RejectBtn.Style["display"] = "none";
                                ReleaseBtn.Style["display"] = "inline";
                                ModifyBtn.Style["display"] = "none";
                                NextBtn.Style["display"] = "inline";
                                PreviousBtn.Style["display"] = "inline";
                            }
                            else if (hdnFormAction.Value == "REJECT")
                            {//reject
                                CancelBtn.Style["display"] = "none";
                                RejectBtn.Style["display"] = "inline";
                                ReleaseBtn.Style["display"] = "none";
                                ModifyBtn.Style["display"] = "none";
                                NextBtn.Style["display"] = "none";
                                PreviousBtn.Style["display"] = "none";
                            }
                            else if (hdnFormAction.Value == "MODIFY")
                            {//Modify from cancel reject or release form
                                CancelBtn.Style["display"] = "none";
                                RejectBtn.Style["display"] = "none";
                                //Chandani - 6-1-2016 - when Menu is selected as Release at that time Dispaly Release Button
                                if (hdnMode.Value == "RELEASE")
                                    ReleaseBtn.Style["display"] = "inline";
                                else
                                    ReleaseBtn.Style["display"] = "none";
                                //End
                                ModifyBtn.Style["display"] = "inline";
                                NextBtn.Style["display"] = "inline";
                                PreviousBtn.Style["display"] = "inline";
                            }
                            else
                            {//only view 
                                CancelBtn.Style["display"] = "none";
                                RejectBtn.Style["display"] = "none";
                                ReleaseBtn.Style["display"] = "none";
                                ModifyBtn.Style["display"] = "none";
                                NextBtn.Style["display"] = "none";
                                PreviousBtn.Style["display"] = "none";
                            }

                        }
                        else
                        {//Modify Mode
                            CancelBtn.Style["display"] = "none";
                            RejectBtn.Style["display"] = "none";
                            ReleaseBtn.Style["display"] = "none";
                            ModifyBtn.Style["display"] = "inline";
                            NextBtn.Style["display"] = "none";
                            PreviousBtn.Style["display"] = "none";
                        }
                    }
                    else
                    {//New Mode 
                        if (KRA_CODE.Value == "3") // CKYC = 3
                        {
                            GetIPVofficerDetails();
                        }
                        string acct_id = Request.QueryString["AcctID"];
                        string OP_ID = Request.QueryString["OP_ID"];
                        if (acct_id != "" && acct_id != null)
                        {
                            if (OP_ID == "VIEW")
                            // if (Session["OP_ID"].ToString() == "VIEW")//For Release Mode
                            {
                                BackBtn.Style["display"] = "inline";
                                CancelBtn.Style["display"] = "none";
                                RejectBtn.Style["display"] = "none";
                                ReleaseBtn.Style["display"] = "inline";
                                //16-1-2017
                                ModifyBtn.Style["display"] = "inline";

                                //End
                                saveBtn.Style["display"] = "none";
                                NewBtn.Style["display"] = "none";
                                NextBtn.Style["display"] = "none";
                                PreviousBtn.Style["display"] = "none";
                                hdnMode.Value = "COPPY";
                                lblHolderInfoTitle.Visible = true;
                            }
                            else//For Save Mode
                            {
                                BackBtn.Style["display"] = "inline";
                                CancelBtn.Style["display"] = "none";
                                RejectBtn.Style["display"] = "none";
                                ReleaseBtn.Style["display"] = "inline";
                                ModifyBtn.Style["display"] = "none";
                                saveBtn.Style["display"] = "inline";
                                NewBtn.Style["display"] = "none";
                                NextBtn.Style["display"] = "none";
                                PreviousBtn.Style["display"] = "none";
                                hdnMode.Value = "COPPY";
                                lblHolderInfoTitle.Visible = true;
                            }
                            if (LoadHolderInfoGrid(acct_id))
                            {
                                //Event Call For Edit First Holder By Default
                                DataGridItem itemGrid = grdHolderInfo.Items[0];
                                Object oSource = null;
                                CommandEventArgs eCommand = new CommandEventArgs("select", "");
                                DataGrid_ItemCommand(sender, new DataGridCommandEventArgs(itemGrid, oSource, eCommand));
                            }
                            else
                            {
                                hdnErrorMessages.Value = "Fail To Load Holder Details";
                                ReleaseBtn.Disabled = true;
                                this.RegisterStartupScript("ServerSideValidation", "<script>ValidateServerSideErrors();</script>");
                            }
                        }
                        else
                        {
                            BackBtn.Style["display"] = "none";
                            CancelBtn.Style["display"] = "none";
                            RejectBtn.Style["display"] = "none";
                            ReleaseBtn.Style["display"] = "none";
                            ModifyBtn.Style["display"] = "none";
                            saveBtn.Style["display"] = "inline";
                            NewBtn.Style["display"] = "inline";
                            NextBtn.Style["display"] = "none";
                            PreviousBtn.Style["display"] = "none";
                            hdnMode.Value = "NEW";
                        }
                    }
                }
                else//loop other than post back
                {
                    hdnErrorMessages.Value = "";
                    FillSignatoryTable();//This fill from TMPPROCESS_Signatory Table against process token noumber
                    FillImageTable();
                    LoadMasters();

                }

                try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "End Page_Load of" + this.Page.ToString()); }
                catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), "", this.Page.ToString(), "End Page_Load of" + this.Page.ToString()); }
            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = ex.Message;
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT1", sClientScript);
            }
        }
        private void BindddlInstType()
        {
            eDPBOS.NSDL.KRAManager KRA = new eDPBOS.NSDL.KRAManager();
            KRA.mConnNSDL = this.oNsdlConn;


            IMAGE_TYPE1.DataSource = KRA.GetDocDetails();
            IMAGE_TYPE1.DataTextField = "DOC_DESCRIPTION";
            IMAGE_TYPE1.DataValueField = "DOC_CODE";
            IMAGE_TYPE1.DataBind();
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
            this.btnGetTokenFirstHolder.ServerClick += new System.EventHandler(this.btnGetTokenFirstHolder_ServerClick);
            this.btnGetAadhar.ServerClick += new System.EventHandler(this.btnGetAadhar_ServerClick);
            this.Upload.ServerClick += new System.EventHandler(this.Upload_ServerClick);
            this.btnDelete.ServerClick += new System.EventHandler(this.btnDelete_ServerClick);
            this.Unload += new System.EventHandler(this.Page_Unload);
            this.Load += new System.EventHandler(this.Page_Load);

        }
        #endregion

        private void LoadMasters()
        {
            try
            {
                //XmlDataDocument xmlKRAData = new XmlDataDocument(dsKRAData);
                //string OtherFieldData= xmlKRAData.InnerXml;
                string OtherFieldData = dsKRAData.GetXml();
                dsMasters = objKRA.getMasters();
                dsMasters.Tables[0].TableName = "KRA_FLD_MST_MAP";
                dsMasters.DataSetName = "KRAMASTERS";
                string row = "<xml id='KRAMASTERS'>";
                foreach (DataTable dt in dsMasters.Tables)
                {
                    foreach (DataRow dr in dt.Rows)
                    {
                        row += dr.ItemArray[0];
                    }
                }
                string MasterFielsData = row.Replace('\"', '"');
                string otherFldData = OtherFieldData.Replace("\r\n", "");
                //string script=MasterFielsData+otherFldData+"</xml>";
                //this.RegisterClientScriptBlock("CLIENT_SCRIPT2",script); //Master Data fields and other data fields dump at client side
                hdnKRAXML.Value = otherFldData;
                hdnKRAMasterData.Value = MasterFielsData + "</xml>";
                if (dsKRAData != null && dsKRAData.Tables.Count > 0 && dsKRAData.Tables[6] != null)
                {
                    if (dsKRAData.Tables[6].Rows.Count > 0)
                    {
                        hdnIdMaster.Value = dsKRAData.Tables[6].Rows[0][0].ToString();
                    }
                    dsKRAData.Tables[6].Clear();
                }

            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = "";
                if (objKRA.GetLastError() == "")
                    str = ex.Message;
                else
                    str = objKRA.GetLastError();

                if (str != "")
                {
                    sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                    this.RegisterClientScriptBlock("CLIENT_SCRIPT3", sClientScript);
                }
            }
        }

        private bool StoreKRADataToXML()
        {
            //			XmlDataDocument xmlKRAData = new XmlDataDocument(dsKRAData);
            //			string s= xmlKRAData.InnerXml;
            //			
            //			string row="";
            //			foreach(DataTable dt in dsMasters.Tables)
            //			{
            // 				foreach(DataRow dr in dt.Rows)
            //				{
            //					row += dr.ItemArray[0];
            //				}
            //			}
            //			string data="";
            //			data=row.Replace('\"','"');
            //			StreamWriter sr=new StreamWriter("C:\\alpha\\testXML.xml");
            //			string script="";
            //				script="<xml>"+data+s+"</xml>";
            //			sr.Write(script);
            //			sr.Close();
            //			return true;

            string s = dsKRAData.GetXml();
            string row = "<xml id='KRADATA'>";
            row = row.Replace('\"', '"');
            string script = row + s + "</xml>";
            Response.Write(script);
            return true;

        }

        private bool InitKRAData()
        {
            DataSet ds = new DataSet();
            SqlCommand cmd = new SqlCommand("PRC_KRA_GetKRADataStrcuture", oNsdlConn);
            cmd.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter oDbAdptr = new SqlDataAdapter(cmd);
            oDbAdptr.Fill(dsKRAData, "KRADATA");
            return true;
        }

        private void InitState()
        {
            dsKRAData = new DataSet();
            Session.Add("dsKRADATA", dsKRAData);
        }
        private void ManageState()
        {
            Session["dsKRADATA"] = dsKRAData;
        }


        private bool ReadHolderInfoUserScreenInput()
        {
            try
            {
                int flag = 0;
                dsKRAData = (DataSet)Session["dsKRADATA"];

                if (dsKRAData != null && dsKRAData.Tables[0] != null)
                {
                    DataRow dr = dsKRAData.Tables[0].NewRow();
                    dsKRAData.Tables[0].Rows.Add(dr);
                    //fill default values who has not control on page

                    dsKRAData.Tables[0].Rows[0]["PROCESS_TOKEN_NO"] = HdnProcessTokenNo.Value;
                    dsKRAData.Tables[0].Rows[0]["BO_STATUS"] = 1001;
                    dsKRAData.Tables[0].Rows[0]["ENTRY_BY"] = oUserSession.UserId;
                    dsKRAData.Tables[0].Rows[0]["ENTRY_ON"] = DateTime.Now.ToShortDateString();
                    dsKRAData.Tables[0].Rows[0]["LAST_MODIFIED_BY"] = oUserSession.UserId;
                    dsKRAData.Tables[0].Rows[0]["LAST_MODIFIED_ON"] = DateTime.Now.ToShortDateString();
                    //if(hdnKRAType.Value!="NDML")
                    //{//For CVL-KRA 
                    dsKRAData.Tables[0].Rows[0]["UPDATE_TYPE"] = 01;//it's hard coded
                                                                    //}
                    System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB", true);
                    for (int i = 0; i < dsKRAData.Tables[0].Columns.Count; i++)
                    {
                        string CtrlValue = "";
                        string colName = dsKRAData.Tables[0].Columns[i].ColumnName;
                        try
                        {
                            CtrlValue = Request.Params[colName].ToString();
                            if (dsKRAData.Tables[0].Columns[i].DataType.ToString() == "System.DateTime")
                                dsKRAData.Tables[0].Rows[0][i] = System.DateTime.Parse(CtrlValue, format);
                            else if (dsKRAData.Tables[0].Columns[i].DataType.ToString() == "System.Decimal" && CtrlValue == "")
                                dsKRAData.Tables[0].Rows[0][i] = DBNull.Value;
                            else
                                dsKRAData.Tables[0].Rows[0][i] = CtrlValue;

                        }
                        catch
                        {
                            //sr.Write("  "+colName+" \n");

                        }
                    }
                    dsKRAData.Tables[1].AcceptChanges();
                    //assing this value after above loop for Y and N otherwise it take on or off
                    if (PERM_FORN_ADD_SAME_AS_CORR.Checked == true)
                        dsKRAData.Tables[0].Rows[0]["PERM_FORN_ADD_SAME_AS_CORR"] = 'Y';
                    else
                        dsKRAData.Tables[0].Rows[0]["PERM_FORN_ADD_SAME_AS_CORR"] = 'N';

                    if (RECEIVED_SELF_CERTIFIED_COPIES.Checked == true)
                        dsKRAData.Tables[0].Rows[0]["RECEIVED_SELF_CERTIFIED_COPIES"] = 'Y';
                    else
                        dsKRAData.Tables[0].Rows[0]["RECEIVED_SELF_CERTIFIED_COPIES"] = 'N';

                    if (RECEIVED_TRUE_COPIES.Checked == true)
                        dsKRAData.Tables[0].Rows[0]["RECEIVED_TRUE_COPIES"] = "Y";
                    else
                        dsKRAData.Tables[0].Rows[0]["RECEIVED_TRUE_COPIES"] = "N";

                    if (RECEIVED_NOTARY.Checked == true)
                        dsKRAData.Tables[0].Rows[0]["RECEIVED_NOTARY"] = 'Y';
                    else
                        dsKRAData.Tables[0].Rows[0]["RECEIVED_NOTARY"] = 'N';

                    if (FATHER_FLAG.Checked == true)
                        dsKRAData.Tables[0].Rows[0]["FATHER_SPOUSE_FLAG"] = '1';

                    if (SPOUSE_FLAG.Checked == true)
                        dsKRAData.Tables[0].Rows[0]["FATHER_SPOUSE_FLAG"] = '2';

                    if (JURISDICTION_RESIDENT_OUTSIDE_INDIA_FLAG.Checked == true)
                        dsKRAData.Tables[0].Rows[0]["JURISDICTION_RESIDENT_OUTSIDE_INDIA_FLAG"] = "Y";
                    else
                        dsKRAData.Tables[0].Rows[0]["JURISDICTION_RESIDENT_OUTSIDE_INDIA_FLAG"] = "N";

                    if (FORM60.Checked == true)
                        dsKRAData.Tables[0].Rows[0]["FORM60"] = "Y";
                    else
                        dsKRAData.Tables[0].Rows[0]["FORM60"] = "N";

                    flag = 1;
                }
                else
                {
                    flag = 0;
                }
                if (flag == 1)
                    return true;
                else
                    return false;
            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = ex.Message;
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT4", sClientScript);
                return false;
            }
        }

        private bool ReadRelatedPersonInfoUserScreenInput()
        {
            try
            {
                int flag = 0;
                dsKRAData = (DataSet)Session["dsKRADATA"];
                System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB", true);
                if (dsKRAData != null && dsKRAData.Tables[3] != null)
                {
                    DataRow dr = dsKRAData.Tables[3].NewRow();
                    dsKRAData.Tables[3].Rows.Add(dr);
                    //fill default values who has not control on page

                    dsKRAData.Tables[3].Rows[0]["PROCESS_TOKEN_NO"] = HdnProcessTokenNo.Value;
                    dsKRAData.Tables[3].Rows[0]["BO_KYC_REFERENCE_NO"] = hdnBoKYCRefNo.Value;
                    for (int i = 0; i < dsKRAData.Tables[3].Columns.Count; i++)
                    {
                        string CtrlValue = "";
                        string colName = dsKRAData.Tables[3].Columns[i].ColumnName;
                        try
                        {
                            CtrlValue = Request.Params[colName].ToString();
                            if (dsKRAData.Tables[3].Columns[i].DataType.ToString() == "System.DateTime")
                                dsKRAData.Tables[3].Rows[0][i] = System.DateTime.Parse(CtrlValue, format);
                            else if (dsKRAData.Tables[3].Columns[i].DataType.ToString() == "System.Decimal" && CtrlValue == "")
                                dsKRAData.Tables[3].Rows[0][i] = DBNull.Value;
                            else
                                dsKRAData.Tables[3].Rows[0][i] = CtrlValue;

                        }
                        catch
                        {
                            //sr.Write("  "+colName+" \n");

                        }
                    }
                    dsKRAData.Tables[3].AcceptChanges();
                    //assing this value after above loop for Y and N otherwise it take on or off
                    //if (REL_PER_RELATION_TYPE.Checked == true)
                    //    dsKRAData.Tables[3].Rows[0]["REL_PER_RELATION_TYPE"] = 'G';

                    //if (REL_PER_RELATION_TYPE1.Checked == true)
                    //    dsKRAData.Tables[3].Rows[0]["REL_PER_RELATION_TYPE"] = 'A';

                    //if (REL_PER_RELATION_TYPE2.Checked == true)
                    //    dsKRAData.Tables[3].Rows[0]["REL_PER_RELATION_TYPE"] = 'R';

                    if (REL_PER_FORM60.Checked == true)
                        dsKRAData.Tables[3].Rows[0]["REL_PER_FORM60"] = "Y";
                    else
                        dsKRAData.Tables[3].Rows[0]["REL_PER_FORM60"] = "N";

                    if (POI_SAME_AS_CURR_ADD.Checked == true)
                        dsKRAData.Tables[3].Rows[0]["POI_SAME_AS_CURR_ADD"] = "Y";
                    else
                        dsKRAData.Tables[3].Rows[0]["POI_SAME_AS_CURR_ADD"] = "N";

                    flag = 1;
                }
                else
                {
                    flag = 0;
                }
                if (flag == 1)
                    return true;
                else
                    return false;
            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = ex.Message;
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT4", sClientScript);
                return false;
            }
        }

        private bool ReadIdProofInfoUserScreenInput()
        {
            try
            {
                int flag = 0;
                dsKRAData = (DataSet)Session["dsKRADATA"];
                System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB", true);
                if (dsKRAData != null && dsKRAData.Tables[5] != null)
                {
                    dsKRAData.Tables[5].Clear();
                    for (int k = 1; k <= 5; k++)
                    //for (int k = 1; k <= Convert.ToInt32(hdncount.Value); k++)
                    {

                        DataRow dr = dsKRAData.Tables[5].NewRow();
                        dsKRAData.Tables[5].Rows.Add(dr);
                        //fill default values who has not control on page

                        dsKRAData.Tables[5].Rows[k - 1]["PROCESS_TOKEN_NO"] = HdnProcessTokenNo.Value;
                        dsKRAData.Tables[5].Rows[k - 1]["BO_KYC_REFERENCE_NO"] = hdnBoKYCRefNo.Value;

                        for (int i = 0; i < dsKRAData.Tables[5].Columns.Count; i++)
                        {
                            string CtrlValue = "";
                            string colName = dsKRAData.Tables[5].Columns[i].ColumnName;


                            try
                            {
                                if (colName == "ID_PROOF_SUBMITTED")
                                {
                                    System.Web.UI.HtmlControls.HtmlInputCheckBox chkID_PROOF_SUBMITTED = (System.Web.UI.HtmlControls.HtmlInputCheckBox)Page.FindControl("ID_PROOF_SUBMITTED" + k.ToString());
                                    if (chkID_PROOF_SUBMITTED.Checked)
                                    {
                                        dsKRAData.Tables[5].Rows[k - 1]["ID_PROOF_SUBMITTED"] = "Y";
                                    }
                                    else
                                        dsKRAData.Tables[5].Rows[k - 1]["ID_PROOF_SUBMITTED"] = "N";
                                }
                                else if (colName == "ID_VERIFICATION")
                                {
                                    System.Web.UI.HtmlControls.HtmlInputCheckBox chkID_VERIFICATION = (System.Web.UI.HtmlControls.HtmlInputCheckBox)Page.FindControl("ID_VERIFICATION" + k.ToString());
                                    if (chkID_VERIFICATION.Checked)
                                    {
                                        dsKRAData.Tables[5].Rows[k - 1]["ID_VERIFICATION"] = "Y";
                                    }
                                    else
                                    {
                                        dsKRAData.Tables[5].Rows[k - 1]["ID_VERIFICATION"] = "N";
                                    }
                                }
                                else
                                {
                                    CtrlValue = Request.Params[colName + k.ToString()].ToString();
                                    if (dsKRAData.Tables[5].Columns[i].DataType.ToString() == "System.DateTime")
                                        dsKRAData.Tables[5].Rows[k - 1][i] = System.DateTime.Parse(CtrlValue, format);
                                    else if (dsKRAData.Tables[5].Columns[i].DataType.ToString() == "System.Decimal" && CtrlValue == "")
                                        dsKRAData.Tables[5].Rows[k - 1][i] = DBNull.Value;
                                    else
                                        dsKRAData.Tables[5].Rows[k - 1][i] = CtrlValue;
                                }

                            }
                            catch
                            {
                                //sr.Write("  "+colName+" \n");

                            }
                        }
                    }
                    //Added by Chandni on 18-04-2017
                    StringBuilder strIDProofXML = new StringBuilder();
                    if (dsKRAData.Tables[5].Rows.Count > 0)
                    {
                        strIDProofXML.Length = 0;
                        foreach (DataRow drID in dsKRAData.Tables[5].Rows)
                        {
                            strIDProofXML.Append("<KYC_TMP_IDENTIFICATION_TYPE_DETAILS   BO_KYC_REFERENCE_NO='");
                            strIDProofXML.Append(drID["BO_KYC_REFERENCE_NO"].ToString().Trim() + "' ");
                            strIDProofXML.Append("ID_TYPE='");
                            strIDProofXML.Append(drID["ID_TYPE"].ToString().Trim() + "' ");
                            strIDProofXML.Append("ID_NUMBER='");
                            strIDProofXML.Append(drID["ID_NUMBER"].ToString().Trim() + "' ");
                            strIDProofXML.Append("ID_EXPIRY_DATE='");
                            strIDProofXML.Append(drID["ID_EXPIRY_DATE"].ToString().Trim() + "' ");
                            strIDProofXML.Append("ID_PROOF_SUBMITTED='");
                            strIDProofXML.Append(drID["ID_PROOF_SUBMITTED"].ToString().Trim() + "' ");
                            strIDProofXML.Append("ID_VERIFICATION='");
                            strIDProofXML.Append(drID["ID_VERIFICATION"].ToString().Trim() + "' />");
                        }

                    }
                    DataRow dr6 = dsKRAData.Tables[6].NewRow();
                    dsKRAData.Tables[6].Rows.Add(dr6);
                    dsKRAData.Tables[6].Rows[0][0] = strIDProofXML;
                    //End


                    dsKRAData.Tables[5].AcceptChanges();
                    dsKRAData.Tables[6].AcceptChanges();
                    flag = 1;
                }
                else
                {
                    flag = 0;
                }
                if (flag == 1)
                    return true;
                else
                    return false;
            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = ex.Message;
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT4", sClientScript);
                return false;
            }
        }


        private bool PopulateHolderInfoToTmpTable()
        {
            try
            {
                int a = 0;
                //dsKRAData.Tables[0].Rows[0]["PROCESS_TOKEN_NO"]=HdnProcessTokenNo.Value;

                //First need to delete same entry from processes table against token noumber
                SqlCommand c = new SqlCommand("Delete from TMPPROCESS_KYC_HOLDER_INFO where PROCESS_TOKEN_NO='" + HdnProcessTokenNo.Value + "'", oNsdlConn);
                c.ExecuteNonQuery();

                //insert queary for Holder_Info
                string queary1 = "Insert into TMPPROCESS_KYC_HOLDER_INFO With(RowLock) Values (";
                for (int i = 0; i < 165; i++)
                {
                    //cols+="'{dsKRAData.Tables[0].Columns[i].ColumnName}',";
                    if (dsKRAData.Tables[0].Columns[i].DataType.ToString() == "System.String" || dsKRAData.Tables[0].Columns[i].DataType.ToString() == "System.DateTime")
                    {
                        if (dsKRAData.Tables[0].Columns[i].DataType.ToString() == "System.String")
                        {
                            dsKRAData.Tables[0].Rows[0][i] = dsKRAData.Tables[0].Rows[0][i].ToString().Replace("'", "");//
                        }
                        if (dsKRAData.Tables[0].Columns[i].DataType.ToString() == "System.DateTime" && dsKRAData.Tables[0].Rows[0][i].ToString() == "")
                        {
                            dsKRAData.Tables[0].Rows[0][i] = DBNull.Value;
                        }
                        string qry = dsKRAData.Tables[0].Rows[0][i].ToString() == DBNull.Value.ToString() ? "Null" : dsKRAData.Tables[0].Rows[0][i].ToString();
                        queary1 += "'" + qry + "',";
                        queary1 = queary1.Replace("'Null'", "Null");
                        if (dsKRAData.Tables[0].Columns[i].DataType.ToString() == "System.DateTime")
                        {
                            queary1 = queary1.Replace("'Null'", "Null");
                        }
                    }
                    else
                    {
                        if (dsKRAData.Tables[0].Columns[i].DataType.ToString() == "System.Decimal" && dsKRAData.Tables[0].Rows[0][i].ToString() == "0")
                        {
                            dsKRAData.Tables[0].Rows[0][i] = DBNull.Value;
                        }

                        queary1 += dsKRAData.Tables[0].Rows[0][i].ToString() == DBNull.Value.ToString() ? "Null" : dsKRAData.Tables[0].Rows[0][i].ToString();
                        queary1 += ",";
                        queary1 = queary1.Replace("'Null'", "Null");

                    }
                }
                int len = queary1.Length;

                queary1 = queary1.Remove(len - 1, 1);//last coma is remove from queary
                queary1 += ")";
                SqlCommand cmd = new SqlCommand(queary1, oNsdlConn);
                a = cmd.ExecuteNonQuery();


                //Added By Chandani for Related Person Info
                if (dsKRAData.Tables[3].Rows[0]["REL_PER_RELATION_TYPE"].ToString() != "0")
                {

                    int b = 0;
                SqlCommand cmd1 = new SqlCommand("Delete from KYC_TMPPROCESS_RELATED_PERSON_DETAILS where PROCESS_TOKEN_NO='" + HdnProcessTokenNo.Value + "'", oNsdlConn);
                cmd1.ExecuteNonQuery();

                SqlCommand cmddelete = new SqlCommand("Delete from KYC_TMPPROCESS_RELATED_PERSON_DETAILS where BO_KYC_REFERENCE_NO='" + hdnBoKYCRefNo.Value + "'", oNsdlConn);
                cmddelete.ExecuteNonQuery();
                string queary2 = "Insert into KYC_TMPPROCESS_RELATED_PERSON_DETAILS With(RowLock) Values (";

                string qry1 = "";
                for (int j = 0; j < dsKRAData.Tables[3].Columns.Count; j++)
                {
                    if (dsKRAData.Tables[3].Columns[j].DataType.ToString() == "System.String" || dsKRAData.Tables[3].Columns[j].DataType.ToString() == "System.DateTime")
                    {
                        //queary2 += "'" + dsKRAData.Tables[3].Rows[0][j].ToString() + "',";

                        if (dsKRAData.Tables[3].Columns[j].DataType.ToString() == "System.String" || (dsKRAData.Tables[3].Columns[j].DataType.ToString() == "System.DateTime" && dsKRAData.Tables[3].Rows[0][j].ToString() != ""))
                        {
                            dsKRAData.Tables[3].Rows[0][j] = dsKRAData.Tables[3].Rows[0][j].ToString().Replace("'", "");//
                            qry1 = dsKRAData.Tables[3].Rows[0][j].ToString();
                        }
                        if (dsKRAData.Tables[3].Columns[j].DataType.ToString() == "System.DateTime" && dsKRAData.Tables[3].Rows[0][j].ToString() == "")
                        {
                            //dsKRAData.Tables[3].Rows[0][j] = DBNull.Value;
                            qry1 = "Null";
                        }
                        //string qry1 = dsKRAData.Tables[3].Rows[0][j].ToString() == DBNull.Value.ToString() ? "Null" : dsKRAData.Tables[3].Rows[0][j].ToString();
                        queary2 += "'" + qry1 + "',";
                        //queary2 = queary2.Replace("'Null'", "Null");
                        if (dsKRAData.Tables[3].Columns[j].DataType.ToString() == "System.DateTime")
                        {
                            queary2 = queary2.Replace("'Null'", "Null");
                        }
                    }
                    else
                    {
                        queary2 += dsKRAData.Tables[3].Rows[0][j].ToString() == "" ? "null" : dsKRAData.Tables[3].Rows[0][j].ToString();
                        queary2 += ",";
                    }
                }

                int len2 = queary2.Length;
                queary2 = queary2.Remove(len2 - 1, 1);//last coma is remove from queary
                queary2 += ")";
                SqlCommand cmd2 = new SqlCommand(queary2, oNsdlConn);
                b = cmd2.ExecuteNonQuery();
                //End


                if (a == 1 && b == 1)
                    return true;
                else
                    return false;
                }
                else { return true; }
            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = ex.Message;
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT5", sClientScript);
                return false;
            }
        }



        private bool ReadSignatoryInfoUserScreenInput()
        {
            try
            {
                int flag = 0;
                System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB", true);
                if (dsKRAData != null && dsKRAData.Tables[1] != null)
                {
                    int rowCount = 0;
                    if (hdnIsSaveOrUpdateSignatory.Value == "Save")
                    {
                        DataRow dr = dsKRAData.Tables[1].NewRow();
                        dsKRAData.Tables[1].Rows.Add(dr);
                        rowCount = dsKRAData.Tables[1].Rows.Count - 1;
                    }
                    else
                    {//when update , then replace existing row , no need to add row
                        rowCount = Convert.ToInt32(hdn_SERIAL_NO.Value) - 1;

                    }
                    //fill default values who has not control on page
                    for (int i = 0; i < dsKRAData.Tables[1].Rows.Count; i++)
                    {
                        dsKRAData.Tables[1].Rows[i]["PROCESS_TOKEN_NO"] = HdnProcessTokenNo.Value;
                        dsKRAData.Tables[1].Rows[i]["BO_KYC_REFERENCE_NO"] = hdnBoKYCRefNo.Value;
                        dsKRAData.Tables[1].Rows[i]["SERIAL_NO"] = i + 1;
                    }

                    for (int c = 0; c < dsKRAData.Tables[1].Columns.Count; c++)
                    {
                        string CtrlValue = "";
                        string colName = dsKRAData.Tables[1].Columns[c].ColumnName;
                        try
                        {
                            CtrlValue = Request.Params[colName].ToString();
                            if (dsKRAData.Tables[1].Columns[c].DataType.ToString() == "System.DateTime")
                            {
                                if (CtrlValue == "dd/mm/yyyy") { CtrlValue = DateTime.MinValue.ToString(); }
                                dsKRAData.Tables[1].Rows[rowCount][c] = System.DateTime.Parse(CtrlValue, format);
                            }
                            else
                            {
                                dsKRAData.Tables[1].Rows[rowCount][c] = CtrlValue;
                            }
                        }
                        catch
                        {

                        }
                    }
                    // To keep state alive of other controls insted of signatory controls
                    for (int i = 0; i < dsKRAData.Tables[0].Columns.Count; i++)
                    {
                        string CtrlValue = "";
                        string colName = dsKRAData.Tables[0].Columns[i].ColumnName;
                        try
                        {
                            if (dsKRAData.Tables[0].Rows.Count == 0)
                            {
                                DataRow dr = dsKRAData.Tables[0].NewRow();
                                dsKRAData.Tables[0].Rows.Add(dr);
                            }

                            CtrlValue = Request.Params[colName].ToString();
                            if (dsKRAData.Tables[0].Columns[i].DataType.ToString() == "System.DateTime")
                                dsKRAData.Tables[0].Rows[0][i] = System.DateTime.Parse(CtrlValue, format);
                            else
                            {
                                if (dsKRAData.Tables[0].Columns[i].DataType.ToString() == "System.Decimal" && dsKRAData.Tables[0].Rows[0][i].ToString() == "")
                                {
                                    dsKRAData.Tables[0].Rows[0][i] = DBNull.Value;
                                }
                                else
                                {
                                    dsKRAData.Tables[0].Rows[0][i] = CtrlValue;
                                }
                            }
                        }
                        catch (Exception ex)
                        {

                        }
                    }
                    // For Related Person Details Table - To keep state alive of other controls
                    for (int i = 0; i < dsKRAData.Tables[3].Columns.Count; i++)
                    {
                        string CtrlValue = "";
                        string colName = dsKRAData.Tables[3].Columns[i].ColumnName;
                        try
                        {
                            if (dsKRAData.Tables[3].Rows.Count == 0)
                            {
                                DataRow dr = dsKRAData.Tables[3].NewRow();
                                dsKRAData.Tables[3].Rows.Add(dr);
                            }

                            CtrlValue = Request.Params[colName].ToString();
                            if (dsKRAData.Tables[3].Columns[i].DataType.ToString() == "System.DateTime")
                                dsKRAData.Tables[3].Rows[0][i] = System.DateTime.Parse(CtrlValue, format);
                            else
                            {
                                if (dsKRAData.Tables[3].Columns[i].DataType.ToString() == "System.Decimal" && dsKRAData.Tables[3].Rows[0][i].ToString() == "")
                                {
                                    dsKRAData.Tables[3].Rows[0][i] = DBNull.Value;
                                }
                                else
                                {
                                    dsKRAData.Tables[3].Rows[0][i] = CtrlValue;
                                }
                            }
                        }
                        catch (Exception ex)
                        {

                        }
                    }

                    //End
                    //For Id Proof Detail Table - To Keep alive Id Proof Detail Table 
                    //for (int k = 1; k <= Convert.ToInt32(hdncount.Value); k++)
                    for (int k = 1; k <= 5; k++)
                    {

                        DataRow dr = dsKRAData.Tables[5].NewRow();
                        dsKRAData.Tables[5].Rows.Add(dr);
                        //fill default values who has not control on page

                        dsKRAData.Tables[5].Rows[k - 1]["PROCESS_TOKEN_NO"] = HdnProcessTokenNo.Value;
                        dsKRAData.Tables[5].Rows[k - 1]["BO_KYC_REFERENCE_NO"] = hdnBoKYCRefNo.Value;

                        for (int i = 0; i < dsKRAData.Tables[5].Columns.Count; i++)
                        {
                            string CtrlValue = "";
                            string colName = dsKRAData.Tables[5].Columns[i].ColumnName;


                            try
                            {
                                if (colName == "ID_PROOF_SUBMITTED")
                                {
                                    System.Web.UI.HtmlControls.HtmlInputCheckBox chkID_PROOF_SUBMITTED = (System.Web.UI.HtmlControls.HtmlInputCheckBox)Page.FindControl("ID_PROOF_SUBMITTED" + k.ToString());
                                    if (chkID_PROOF_SUBMITTED.Checked)
                                    {
                                        dsKRAData.Tables[5].Rows[k - 1]["ID_PROOF_SUBMITTED"] = "Y";
                                    }
                                    else
                                        dsKRAData.Tables[5].Rows[k - 1]["ID_PROOF_SUBMITTED"] = "N";
                                }
                                else if (colName == "ID_VERIFICATION")
                                {
                                    System.Web.UI.HtmlControls.HtmlInputCheckBox chkID_VERIFICATION = (System.Web.UI.HtmlControls.HtmlInputCheckBox)Page.FindControl("ID_VERIFICATION" + k.ToString());
                                    if (chkID_VERIFICATION.Checked)
                                    {
                                        dsKRAData.Tables[5].Rows[k - 1]["ID_VERIFICATION"] = "Y";
                                    }
                                    else
                                    {
                                        dsKRAData.Tables[5].Rows[k - 1]["ID_VERIFICATION"] = "N";
                                    }
                                }
                                else
                                {
                                    CtrlValue = Request.Params[colName + k.ToString()].ToString();
                                    if (dsKRAData.Tables[5].Columns[i].DataType.ToString() == "System.DateTime")
                                        dsKRAData.Tables[5].Rows[k - 1][i] = System.DateTime.Parse(CtrlValue, format);
                                    else if (dsKRAData.Tables[5].Columns[i].DataType.ToString() == "System.Decimal" && CtrlValue == "")
                                        dsKRAData.Tables[5].Rows[k - 1][i] = DBNull.Value;
                                    else
                                        dsKRAData.Tables[5].Rows[k - 1][i] = CtrlValue;
                                }

                            }
                            catch
                            {
                                //sr.Write("  "+colName+" \n");

                            }
                        }
                    }
                    //End

                    flag = 1;
                }
                else
                {
                    flag = 0;
                }
                if (flag == 1)
                    return true;
                else
                    return false;
            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = ex.Message;
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT6", sClientScript);
                return false;
            }
        }

        public bool populateSignatoryInfoToTempTable()
        {
            try
            {
                int b = 0;
                //first data will delete from TMPPROCESS_KYC_SIGNATORY_INFO related to BO_KYC_REF_NO
                SqlCommand cmd1 = new SqlCommand("Delete from TMPPROCESS_KYC_SIGNATORY_INFO where PROCESS_TOKEN_NO='" + HdnProcessTokenNo.Value + "'", oNsdlConn);
                cmd1.ExecuteNonQuery();

                for (int i = 0; i < dsKRAData.Tables[1].Rows.Count; i++)
                {
                    dsKRAData.Tables[1].Rows[i]["PAN"] = PAN.Value;//applicant pan
                    string queary2 = "Insert into TMPPROCESS_KYC_SIGNATORY_INFO With(RowLock) Values (";

                    for (int j = 0; j < dsKRAData.Tables[1].Columns.Count; j++)
                    {
                        if (dsKRAData.Tables[1].Columns[j].DataType.ToString() == "System.String" || dsKRAData.Tables[1].Columns[j].DataType.ToString() == "System.DateTime")
                        {
                            queary2 += "'" + dsKRAData.Tables[1].Rows[i][j].ToString() + "',";
                        }
                        else
                        {
                            queary2 += dsKRAData.Tables[1].Rows[i][j].ToString() == "" ? "null" : dsKRAData.Tables[1].Rows[i][j].ToString();
                            queary2 += ",";
                        }
                    }

                    int len2 = queary2.Length;
                    queary2 = queary2.Remove(len2 - 1, 1);//last coma is remove from queary
                    queary2 += ")";
                    SqlCommand cmd2 = new SqlCommand(queary2, oNsdlConn);
                    b += cmd2.ExecuteNonQuery();
                }

                if (b > 0)
                    return true;
                else
                    return false;
            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = ex.Message;
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT7", sClientScript);
                return false;
            }

        }
        public void saveBtn_ServerClick(object sender, System.EventArgs e)
        {//To save Holder Info 
            try
            {
                if (bSessionExpired) return;

                if (SaveORUpdateKYC())
                {
                    saveBtn.Disabled = true;
                    ModifyBtn.Style["display"] = "inline";
                }

            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = ex.Message;
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT8", sClientScript);
            }
        }
        public bool SaveORUpdateKYC()
        {
            try
            {
                dsKRAData = (DataSet)Session["dsKRADATA"];//it is on event and when page postback then need to assingn global dsKRA from session
                for (int i = 0; i < dsKRAData.Tables[0].Rows.Count; i++)
                {
                    for (int j = 0; j < dsKRAData.Tables[0].Columns.Count; j++)
                    {
                        if (dsKRAData.Tables[0].Columns[j].ColumnName == "CORR_ADD_PROOF")
                        {
                            if (hdnCorrAddProof.Value != "99")
                            {
                                dsKRAData.Tables[0].Rows[i]["CORR_ADD_PROOF_OTHERS"] = System.DBNull.Value;
                            }
                        }
                        if (dsKRAData.Tables[0].Columns[j].ColumnName == "PERM_FORN_ADD_PROOF")
                        {
                            if (hdnPermAddProof.Value != "99")
                            {
                                dsKRAData.Tables[0].Rows[i]["PERM_FORN_ADD_PROOF_OTHERS"] = System.DBNull.Value;
                            }
                        }
                    }
                }

                if (!ReadHolderInfoUserScreenInput())
                {//error then error message is inserted in third table then call a storeKRADataToXML() so error will display on page
                    string sClientScript = null;
                    string str = "Fail to Read User Input Screen.";
                    if (str != "")
                    {
                        sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                        this.RegisterClientScriptBlock("CLIENT_SCRIPT10", sClientScript);
                    }
                    return false;
                }
                //after succesfull screen read need to manage state

                //Added By Chandni
                if (!ReadRelatedPersonInfoUserScreenInput())
                {//error then error message is inserted in third table then call a storeKRADataToXML() so error will display on page
                    string sClientScript = null;
                    string str = "Fail to Read User Input Screen.";
                    if (str != "")
                    {
                        sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                        this.RegisterClientScriptBlock("CLIENT_SCRIPT10", sClientScript);
                    }
                    return false;
                }
                // For Id Proof Details
                if (!ReadIdProofInfoUserScreenInput())
                {//error then error message is inserted in third table then call a storeKRADataToXML() so error will display on page
                    string sClientScript = null;
                    string str = "Fail to Read User Input Screen.";
                    if (str != "")
                    {
                        sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                        this.RegisterClientScriptBlock("CLIENT_SCRIPT10", sClientScript);
                    }
                    return false;
                }
                //End
                ManageState();
                ModifyHolderData();
                if (!PopulateHolderInfoToTmpTable())
                {//error then error message is inserted in third table then call a storeKRADataToXML() so error will display on page
                    string sClientScript = null;
                    string str = "Fail to Populate Holder Infomation.";
                    if (str != "")
                    {
                        sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                        this.RegisterClientScriptBlock("CLIENT_SCRIPT11", sClientScript);
                    }
                    return false;
                }
                if (!InsertIDProofInfoToTmpTable())
                {
                    string sClientScript = null;
                    string strResult = "Fail to Populate Id Proof Details";
                    if (strResult != "")
                    {
                        sClientScript = "<SCRIPT> alert(\"" + strResult + "\");</SCRIPT>";
                        this.RegisterClientScriptBlock("CLIENT_SCRIPT11", sClientScript);
                    }
                    return false;
                }

                //sucess then continue

                string BoKycRefNo = "";
                char OpMode = 'S';
                if (hdnFormAction.Value == "MODIFY")
                {
                    OpMode = 'U';
                    BoKycRefNo = hdnBoKYCRefNo.Value;
                }

                string UserID = oUserSession.UserId;
                char suppressWarning = 'N';
                string Pan = PAN.Value;

                DataTable dt = new DataTable();
                if (!objKRA.SaveData(HdnProcessTokenNo.Value, OpMode, UserID, ref BoKycRefNo, ref RetVal, ref RetMsg, ref suppressWarning, ref dt))
                {
                    if (RetVal == "FALSE")
                    {   //Display error messages
                        if (dt != null || dt.Rows.Count > 0)
                        {
                            Errors = "";
                            for (int i = 0; i < dt.Rows.Count; i++)
                            {
                                DataRow dr = dsKRAData.Tables[2].NewRow();
                                dsKRAData.Tables[2].Rows.Add(dr);

                                dsKRAData.Tables[2].Rows[i][0] = dt.Rows[i][0].ToString();//KRA_TYPE
                                dsKRAData.Tables[2].Rows[i][1] = dt.Rows[i][1].ToString();//BO_KYC_REFERENCE_NO
                                dsKRAData.Tables[2].Rows[i][2] = dt.Rows[i][2].ToString();//FIELD_NAME
                                dsKRAData.Tables[2].Rows[i][3] = dt.Rows[i][3].ToString();//MSG_TYPE
                                dsKRAData.Tables[2].Rows[i][4] = dt.Rows[i][4].ToString();//ERROR_DESCRIPTION
                                Errors += " " + (i + 1) + ". " + dt.Rows[i][4] + "~";
                            }


                        }
                        string sClientScript = null;
                        string str = RetMsg;
                        if (str != "")
                        {
                            sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                            this.RegisterClientScriptBlock("CLIENT_SCRIPT12", sClientScript);
                        }

                        hdnErrorMessages.Value = Errors;
                        this.RegisterStartupScript("ServerSideValidation", "<script>ValidateServerSideErrors();</script>");
                        EditKYC(BoKycRefNo, "", "");//Display data from session data
                        return false;
                    }
                    else
                    {
                        string sClientScript = null;
                        string str = objKRA.GetLastError();
                        if (str != "")
                        {
                            sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                            this.RegisterClientScriptBlock("CLIENT_SCRIPT13", sClientScript);
                        }
                    }
                    EditKYC(BoKycRefNo, "", "");//Display data from session data
                    return false;
                }
                else
                {
                    //success then continue 
                    string sClientScript = null;
                    string str = RetMsg;//success full message display
                    if (str != "")
                    {
                        sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                        this.RegisterClientScriptBlock("CLIENT_SCRIPT14", sClientScript);
                    }

                    string acct_id = Request.QueryString["AcctID"];
                    if (acct_id != "" && hdnMode.Value == "COPPY")
                    {
                        string holderIndicator = hdnHolderIndicator.Value;
                        objKRA.InsertKYCMapping(acct_id, holderIndicator, BoKycRefNo, oUserSession.UserId);
                        LoadHolderInfoGrid(acct_id);
                        hdnMode.Value = "VIEW_NEW";//to show from tmp_kyc_holder_info
                    }
                    //Edit page with successfully inserted data
                    dsKRAData.Clear();
                    InitKRAData();
                    ManageState();
                    EditKYC(BoKycRefNo, "", "");//Display Data successfully inserted data from Database
                    saveBtn.Disabled = true;//After save and update save or update button should be display none

                    hdnBoKYCRefNo.Value = BoKycRefNo;
                    //hdnFormAction.Value="VIEW"; // Commented by Chandni After New Entry Save All Field Should be in modify Mode
                    updateFooterStatus();
                    return true;
                }
            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = ex.Message;
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT15", sClientScript);
                return false;

            }
        }

        //Insert Id Proof Data to TMP Table
        public bool InsertIDProofInfoToTmpTable()
        {

            int RowCount = Convert.ToInt32(hdncount.Value);

            bool ResFlag = true;
            try
            {
                for (int i = 1; i <= RowCount; i++)
                {
                    if (i == 1)
                    {
                        ResFlag = InsertIdProofData(0, this.HdnProcessTokenNo.Value, this.hdnBoKYCRefNo.Value, this.ID_TYPE1.Value, this.ID_NUMBER1.Value, this.ID_EXPIRY_DATE1.Value, this.ID_PROOF_SUBMITTED1.Value, this.ID_VERIFICATION1.Value);
                    }
                    if (i == 2)
                    {
                        ResFlag = InsertIdProofData(1, this.HdnProcessTokenNo.Value, this.hdnBoKYCRefNo.Value, this.ID_TYPE2.Value, this.ID_NUMBER2.Value, this.ID_EXPIRY_DATE2.Value, this.ID_PROOF_SUBMITTED2.Value, this.ID_VERIFICATION2.Value);
                    }
                    if (i == 3)
                    {
                        ResFlag = InsertIdProofData(2, this.HdnProcessTokenNo.Value, this.hdnBoKYCRefNo.Value, this.ID_TYPE3.Value, this.ID_NUMBER3.Value, this.ID_EXPIRY_DATE3.Value, this.ID_PROOF_SUBMITTED3.Value, this.ID_VERIFICATION3.Value);
                    }
                    if (i == 4)
                    {
                        ResFlag = InsertIdProofData(3, this.HdnProcessTokenNo.Value, this.hdnBoKYCRefNo.Value, this.ID_TYPE4.Value, this.ID_NUMBER4.Value, this.ID_EXPIRY_DATE4.Value, this.ID_PROOF_SUBMITTED4.Value, this.ID_VERIFICATION4.Value);
                    }
                    if (i == 5)
                    {
                        ResFlag = InsertIdProofData(4, this.HdnProcessTokenNo.Value, this.hdnBoKYCRefNo.Value, this.ID_TYPE5.Value, this.ID_NUMBER5.Value, this.ID_EXPIRY_DATE5.Value, this.ID_PROOF_SUBMITTED5.Value, this.ID_VERIFICATION5.Value);
                    }
                }

                if (ResFlag)
                    return true;
                else
                    return false;
            }

            catch (Exception ex)
            {
                return false;
            }

        }
        //End
        public bool InsertIdProofData(int Rowid, string TokenNo, string BoFerNo, string IdType, string Number, string ExpieryDate, string ProofSubmitted, string IdVerification)
        {
            int b = 0;
            //   SqlCommand cmd1 = new SqlCommand("Delete from KYC_TMPPROCESS_IDENTIFICATION_TYPE_DETAILS where PROCESS_TOKEN_NO='" + HdnProcessTokenNo.Value + "'", oNsdlConn);
            //  cmd1.ExecuteNonQuery();

            //  SqlCommand cmddelete = new SqlCommand("Delete from KYC_TMPPROCESS_IDENTIFICATION_TYPE_DETAILS where BO_KYC_REFERENCE_NO='" + hdnBoKYCRefNo.Value + "'", oNsdlConn);
            //  cmddelete.ExecuteNonQuery();
            string queary2 = "Insert into KYC_TMPPROCESS_IDENTIFICATION_TYPE_DETAILS With(RowLock) Values (";


            for (int j = 0; j < dsKRAData.Tables[5].Columns.Count; j++)
            {
                if (dsKRAData.Tables[5].Columns[j].DataType.ToString() == "System.String" || dsKRAData.Tables[5].Columns[j].DataType.ToString() == "System.DateTime")
                {
                    queary2 += "'" + dsKRAData.Tables[5].Rows[Rowid][j].ToString() + "',";
                }
                else
                {
                    queary2 += dsKRAData.Tables[5].Rows[Rowid][j].ToString() == "" ? "null" : dsKRAData.Tables[5].Rows[Rowid][j].ToString();
                    queary2 += ",";
                }
            }

            int len2 = queary2.Length;
            queary2 = queary2.Remove(len2 - 1, 1);//last coma is remove from queary
            queary2 += ")";
            SqlCommand cmd2 = new SqlCommand(queary2, oNsdlConn);
            b = cmd2.ExecuteNonQuery();

            if (b == 1)
                return true;
            else
                return false;
        }
        public void ModifyHolderData()
        {
            if (IPV_PERFORMED.Value == "N")
            {
                dsKRAData.Tables[0].Rows[0]["IPV_DATE"] = DBNull.Value;
                dsKRAData.Tables[0].Rows[0]["IPV_OFFICER_NAME"] = DBNull.Value;

                dsKRAData.Tables[0].Rows[0]["IPV_OFFICER_CODE"] = DBNull.Value;

                dsKRAData.Tables[0].Rows[0]["IPV_OFFICER_DESIGNATION"] = DBNull.Value;
                dsKRAData.Tables[0].Rows[0]["IPV_ORGANIZATION"] = DBNull.Value;
            }
            if (IS_OLD_CLIENT.Value == "N")
            {
                dsKRAData.Tables[0].Rows[0]["CLIENT_ID"] = DBNull.Value;
                dsKRAData.Tables[0].Rows[0]["CLIENT_ACTIVATION_DATE"] = DBNull.Value;
                dsKRAData.Tables[0].Rows[0]["CLIENT_UPDATION_DATE"] = DBNull.Value;
            }
            if (KRA_CODE.Value == "1" && dsKRAData.Tables[0].Rows[0]["NATIONALITY_FLAG"].ToString() == "99" && (dsKRAData.Tables[0].Rows[0]["NATIONALITY"].ToString() == "0" || dsKRAData.Tables[0].Rows[0]["NATIONALITY"].ToString() == ""))
            {
                dsKRAData.Tables[0].Rows[0]["NATIONALITY"] = DBNull.Value;
            }
            if (KRA_CODE.Value == "2" && dsKRAData.Tables[0].Rows[0]["NATIONALITY_FLAG"].ToString() == "2" && (dsKRAData.Tables[0].Rows[0]["NATIONALITY"].ToString() == "0" || dsKRAData.Tables[0].Rows[0]["NATIONALITY"].ToString() == ""))
            {
                dsKRAData.Tables[0].Rows[0]["NATIONALITY"] = DBNull.Value;
            }
            if (CORR_ADD_PROOF_REF_EXPIRY.Value == "dd/mm/yyyy")
            {
                dsKRAData.Tables[0].Rows[0]["CORR_ADD_PROOF_REF_EXPIRY"] = DBNull.Value;
            }
            if (PERM_FORN_ADD_PROOF_REF_EXPIRY.Value == "dd/mm/yyyy")
            {
                dsKRAData.Tables[0].Rows[0]["PERM_FORN_ADD_PROOF_REF_EXPIRY"] = DBNull.Value;
            }
            if (DATE_OF_APPLICATION.Value == "dd/mm/yyyy")
            {
                dsKRAData.Tables[0].Rows[0]["DATE_OF_APPLICATION"] = DBNull.Value;
            }
            if (DATE_OF_BIRTH.Value == "dd/mm/yyyy")
            {
                dsKRAData.Tables[0].Rows[0]["DATE_OF_BIRTH"] = DBNull.Value;
            }
            if (DATE_OF_COMMENCEMENT.Value == "dd/mm/yyyy")
            {
                dsKRAData.Tables[0].Rows[0]["DATE_OF_COMMENCEMENT"] = DBNull.Value;
            }
            if (DOC_RECEIPT_DATE_AT_KRA.Value == "dd/mm/yyyy")
            {
                dsKRAData.Tables[0].Rows[0]["DOC_RECEIPT_DATE_AT_KRA"] = DBNull.Value;
            }
            if (IPV_DATE.Value == "dd/mm/yyyy")
            {
                dsKRAData.Tables[0].Rows[0]["IPV_DATE"] = DBNull.Value;
            }
            if (NETWORTH_DATE.Value == "dd/mm/yyyy")
            {
                dsKRAData.Tables[0].Rows[0]["NETWORTH_DATE"] = DBNull.Value;
            }
            if (NETWORTH.Value == "")
            {
                dsKRAData.Tables[0].Rows[0]["NETWORTH"] = DBNull.Value;
            }
            if (REL_PER_DOB.Value == "dd/mm/yyyy")
            {
                dsKRAData.Tables[3].Rows[0]["REL_PER_DOB"] = DBNull.Value;
            }
            if (REL_PER_DATE_OF_DECLARATION.Value == "dd/mm/yyyy")
            {
                dsKRAData.Tables[3].Rows[0]["REL_PER_DATE_OF_DECLARATION"] = DBNull.Value;
            }
            if (REL_PER_KYC_VERIFICATION_DATE.Value == "dd/mm/yyyy")
            {
                dsKRAData.Tables[3].Rows[0]["REL_PER_KYC_VERIFICATION_DATE"] = DBNull.Value;
            }
            if (REL_PER_PASSPORT_EXPIRYDATE.Value == "dd/mm/yyyy")
            {
                dsKRAData.Tables[3].Rows[0]["REL_PER_PASSPORT_EXPIRYDATE"] = DBNull.Value;
            }
            if (REL_PER_DRIVING_LICENSE_EXPIRYDATE.Value == "dd/mm/yyyy")
            {
                dsKRAData.Tables[3].Rows[0]["REL_PER_DRIVING_LICENSE_EXPIRYDATE"] = DBNull.Value;
            }
            dsKRAData.Tables[0].AcceptChanges();
            dsKRAData.Tables[3].AcceptChanges();
        }
        public void ClearAllControls()
        {
            APPLICANT_NAME_PREFIX.Value = "";
            APPLICANT_FIRST_NAME.Value = "";
            APPLICANT_MIDDLE_NAME.Value = "";
            APPLICANT_LAST_NAME.Value = "";
            FATHER_SPOUSE_PREFIX.Value = "";
            FATHER_SPOUSE_NAME.Value = "";
            FATHER_SPOUSE_MIDDLE_NAME.Value = "";
            FATHER_SPOUSE_LAST_NAME.Value = "";
            Applicant_Mother_Name_Prefix.Value = "";
            MOTHER_FIRST_NAME.Value = "";
            MOTHER_MIDDLE_NAME.Value = "";
            MOTHER_LAST_NAME.Value = "";
            MOTHER_FULL_NAME.Value = "";
            MAIDEN_NAME_PREFIX.Value = "";
            MAIDEN_FIRST_NAME.Value = "";
            MAIDEN_MIDDLE_NAME.Value = "";
            MAIDEN_FULL_NAME.Value = "";
            MAIDEN_LAST_NAME.Value = "";
            HOLDER_NAME.Value = "";
            APPLICATION_NO.Value = "";
            DATE_OF_APPLICATION.Value = "dd/mm/yyyy";
            UID_DID.Value = "";
            TIN.Value = "";
            DATE_OF_BIRTH.Value = "dd/mm/yyyy";
            PLACE_OF_BIRTH.Value = "";
            PLACE_OF_INCORPORATION.Value = "";

            PERM_FORN_ADDRESS_1.Value = "";
            PERM_FORN_ADDRESS_2.Value = "";
            PERM_FORN_ADDRESS_3.Value = "";
            PERM_FORN_CITY.Value = "";
            PERM_FORN_PIN.Value = "";
            PERM_FORN_ADD_DISTIRCT.Value = "";
            PERM_FORN_ADD_PROOF_OTHERS.Value = "";
            PERM_FORN_ADD_PROOF_REF.Value = "";
            CORR_ADDRESS_1.Value = "";
            CORR_ADDRESS_2.Value = "";
            CORR_ADDRESS_3.Value = "";
            CORR_CITY.Value = "";
            CORR_PIN.Value = "";
            CORR_ADD_DISTIRCT.Value = "";
            OFF_TEL_ISD.Value = "";
            RES_TEL_ISD.Value = "";
            MOB_TEL_ISD.Value = "";
            ISD_2.Value = "";
            FAX_TEL_ISD.Value = "";
            HOLDER_EMAIL_ID.Value = "";
            EMAIL_ID_2.Value = "";
            CORR_ADD_PROOF_REF.Value = "";
            JURISDICTION_ADDRESS_ADD1.Value = "";
            JURISDICTION_ADDRESS_ADD2.Value = "";
            JURISDICTION_ADDRESS_ADD3.Value = "";
            JURISDICTION_ADDRESS_CITY.Value = "";
            JURISDICTION_ADDRESS_PIN.Value = "";
            ID_PROOF_OTHERS.Value = "";
            GROSS_ANNUAL_INCOME.Value = "";
            NETWORTH.Value = "";
            OCCUPATION.Value = "";
            DATE_OF_DECLARATION.Value = "dd/mm/yyyy";
            PLACE_OF_DECLARATION.Value = "";
            ORGANISATION_CODE.Value = "";

            IPV_OFFICER_NAME.Value = "";
            IPV_OFFICER_CODE.Value = "";
            IPV_OFFICER_DESIGNATION.Value = "";
            IPV_ORGANIZATION.Value = "";

            CLIENT_ID.Value = "";
            NO_OF_DOCUMENTS_SUBMITTED.Value = "";
            DOC_RECEIPT_DATE_AT_KRA.Value = "dd/mm/yyyy";

            ID_TYPE1.Value = "";
            ID_NUMBER1.Value = "";
            ID_EXPIRY_DATE1.Value = "dd/mm/yyyy";
            ID_PROOF_SUBMITTED1.Checked = false;
            ID_VERIFICATION1.Checked = false;

            ID_TYPE2.Value = "";
            ID_NUMBER2.Value = "";
            ID_EXPIRY_DATE2.Value = "dd/mm/yyyy";
            ID_PROOF_SUBMITTED2.Checked = false;
            ID_VERIFICATION2.Checked = false;

            ID_TYPE3.Value = "";
            ID_NUMBER3.Value = "";
            ID_EXPIRY_DATE3.Value = "dd/mm/yyyy";
            ID_PROOF_SUBMITTED3.Checked = false;
            ID_VERIFICATION3.Checked = false;

            ID_TYPE4.Value = "";
            ID_NUMBER4.Value = "";
            ID_EXPIRY_DATE4.Value = "dd/mm/yyyy";
            ID_PROOF_SUBMITTED4.Checked = false;
            ID_VERIFICATION4.Checked = false;

            ID_TYPE5.Value = "";
            ID_NUMBER5.Value = "";
            ID_EXPIRY_DATE5.Value = "dd/mm/yyyy";
            ID_PROOF_SUBMITTED5.Checked = false;
            ID_VERIFICATION5.Checked = false;

           // REL_PER_RELATION_TYPE.Checked = false;
            //REL_PER_RELATION_TYPE1.Checked = false;
            //REL_PER_RELATION_TYPE2.Checked = false;

            REL_PER_PREFIX.Value = "";
            REL_PER_FIRST_NAME.Value = "";
            REL_PER_MIDDLE_NAME.Value = "";
            REL_PER_LAST_NAME.Value = "";

            REL_PER_GENDER.Value = "";
            REL_PER_DOB.Value = "dd/mm/yyyy";

            REL_PER_KYC_NO.Value = "";
            REL_PER_ID_PROOF.Value = "";
            REL_PER_IPV_OFFICER_NAME.Value = "";
            REL_PER_IPV_OFFICER_DESIGNATION.Value = "";
            REL_PER_IPV_OFFICER_BRANCH.Value = "";
            REL_PER_IPV_OFFICER_CODE.Value = "";
            REL_PER_IPV_ORGANIZATION.Value = "";
            REL_PER_IPV_ORGANIZATION_CODE.Value = "";
            REL_PER_PLACE_OF_DECLARATION.Value = "";
            REL_PER_DATE_OF_DECLARATION.Value = "dd/mm/yyyy";
            REL_PER_KYC_VERIFICATION_DATE.Value = "dd/mm/yyyy";
            REL_PER_PAN_CARD.Value = "";
            REL_PER_VOTER_ID.Value = "";
            REL_PER_PASSPORT_NUMBER.Value = "";
            REL_PER_PASSPORT_EXPIRYDATE.Value = "dd/mm/yyyy";
            REL_PER_DRIVING_LICENSE.Value = "";
            REL_PER_DRIVING_LICENSE_EXPIRYDATE.Value = "dd/mm/yyyy";
            REL_PER_UID.Value = "";
            REL_PER_NREGA_JOBCARD.Value = "";
            REL_PER_OTHERS_NAME.Value = "";
            REL_PER_OTHER_IDENTIFICATION_NUMBER.Value = "";

            CURR_ADDRESS_PIN.Value = "";
            RESI_TEL_ISD.Value = "";
            RESI_TEL_NO.Value = "";
            OFFICE_TEL_ISD.Value = "";
            OFFICE_TEL_NO.Value = "";
            MOBILE_NO_ISD.Value = "";
            MOBILE_NO.Value = "";
            EMAIL_ID.Value = "";
            REMARKS.Value = "";
            REL_PER_TYPE_OTHERS.Value = "";

            //ListItem liCustomer = new ListItem("--select--", "0");
            //ACCOUNT_TYPE.Items.Insert(0, liCustomer);
            FORM60.Checked = false;
            REL_PER_FORM60.Checked = false;
            NATIONAL_POP_REG_LETTER.Value = "";
            E_KYC_AUTHENTICATION.Value = "";
            OFFLINE_VERIFICATION_UID.Value = "";
            IMG_NAME_PHOTOGRAPH.Value = "";
            IMG_NAME_POI.Value = "";
            IMG_NAME_POA_CURRENT_ADD.Value = "";
            POI_SAME_AS_CURR_ADD.Checked = false;
            CURR_ADDRESS_1.Value = "";
            CURR_ADDRESS_2.Value = "";
            CURR_ADDRESS_3.Value = "";
            CURR_ADDRESS_CITY.Value = "";
            CURR_ADDRESS_DISTRICT.Value = "";
        }


        public void EditKYC(string BoKycRefNo, string AcctID, string Holder_Indicator)
        {
            try
            {
                if (dsKRAData != null && dsKRAData.Tables[0] != null && dsKRAData.Tables[0].Rows.Count > 0 && dsKRAData.Tables[1] != null && dsKRAData.Tables[1].Rows.Count > 0 && dsKRAData.Tables[2] != null && dsKRAData.Tables[2].Rows.Count > 0 && dsKRAData.Tables[3] != null && dsKRAData.Tables[3].Rows.Count > 0 && dsKRAData.Tables[4] == null && dsKRAData.Tables[4].Rows.Count > 0) //if data already exisit in global dataset
                                                                                                                                                                                                                                                                                                                                                                                                // if (dsKRAData != null && dsKRAData.Tables[0] != null && dsKRAData.Tables[0].Rows.Count > 0 && dsKRAData.Tables[3] != null    && dsKRAData.Tables[3].Rows.Count > 0 && dsKRAData.Tables[4] != null && dsKRAData.Tables[4].Rows.Count > 0) //if data already exisit in global dataset
                {
                    LoadMasters();
                    // StoreKRADataToXML();
                }
                else
                {
                    DataSet ds = new DataSet();
                    if (Holder_Indicator != "")
                    {
                        dsKRAData.Clear();
                        ClearAllControls();
                    }
                    if (objKRA.GetKRAData(BoKycRefNo, hdnMode.Value, AcctID, Holder_Indicator, ref RetVal, ref RetMsg, ref ds))//get successfully inserted data to edit page
                    {
                        if (RetVal == "TRUE")
                        {
                            //fill first table by successfully inserted data
                            if (ds != null && ds.Tables[0] != null)
                            {
                                DataRow dr = dsKRAData.Tables[0].NewRow();
                                dsKRAData.Tables[0].Rows.Add(dr);

                                for (int j = 0; j <= dsKRAData.Tables[0].Columns.Count; j++)
                                //for (int j=0;j<= dsKRAData.Tables[0].Columns.Count;j++)
                                {
                                    try
                                    {
                                        string colName = dsKRAData.Tables[0].Columns[j].ColumnName;
                                        //dsKRAData.Tables[0].Rows[0][colName] = ds.Tables[0].Rows[0][colName];
                                        dsKRAData.Tables[0].Rows[0][colName] = ds.Tables[0].Rows[0][colName].ToString() == "" ? DBNull.Value : ds.Tables[0].Rows[0][colName];

                                        if (colName == "FATHER_SPOUSE_FLAG")
                                        {
                                            if (dsKRAData.Tables[0].Rows[0][colName].ToString() == "1")
                                            {
                                                this.FATHER_FLAG.Checked = true;
                                            }
                                            if (dsKRAData.Tables[0].Rows[0][colName].ToString() == "2")
                                            {
                                                this.SPOUSE_FLAG.Checked = true;
                                            }
                                        }
                                    }
                                    catch { }
                                }
                            }

                            //fill second table by successfully inserted data
                            if (ds != null && ds.Tables[1] != null)
                            {
                                for (int i = 0; i < ds.Tables[1].Rows.Count; i++)
                                {
                                    DataRow dr = dsKRAData.Tables[1].NewRow();
                                    dsKRAData.Tables[1].Rows.Add(dr);

                                    for (int j = 0; j <= ds.Tables[1].Columns.Count; j++)
                                    {
                                        try
                                        {
                                            string colName = dsKRAData.Tables[1].Columns[j].ColumnName;
                                            dsKRAData.Tables[1].Rows[i][colName] = ds.Tables[1].Rows[i][colName];
                                        }
                                        catch { }
                                    }
                                }
                            }
                            //Added By Chandni on 9-2-2017 for Related Person Detail

                            if (ds != null && ds.Tables[3] != null)
                            {
                                if (ds.Tables[3].Rows.Count > 0)
                                {
                                    DataRow dr = dsKRAData.Tables[3].NewRow();
                                    dsKRAData.Tables[3].Rows.Add(dr);

                                    for (int j = 0; j <= ds.Tables[3].Columns.Count; j++)
                                    {
                                        try
                                        {
                                            string colName = dsKRAData.Tables[3].Columns[j].ColumnName;
                                            //dsKRAData.Tables[0].Rows[0][colName] = ds.Tables[0].Rows[0][colName];
                                            dsKRAData.Tables[3].Rows[0][colName] = ds.Tables[3].Rows[0][colName].ToString() == "" ? DBNull.Value : ds.Tables[3].Rows[0][colName];

                                            if (colName == "REL_PER_RELATION_TYPE")
                                            {
                                                //if (dsKRAData.Tables[3].Rows[0][colName].ToString() == "G")
                                                //{
                                                //    this.REL_PER_RELATION_TYPE.Checked = true;
                                                //}
                                                //if (dsKRAData.Tables[3].Rows[0][colName].ToString() == "A")
                                                //{
                                                //    this.REL_PER_RELATION_TYPE1.Checked = true;
                                                //}
                                                //if (dsKRAData.Tables[3].Rows[0][colName].ToString() == "R")
                                                //{
                                                //    this.REL_PER_RELATION_TYPE2.Checked = true;
                                                //}
                                            }
                                            if (colName == "REL_PER_FORM60")
                                            {
                                                if (dsKRAData.Tables[3].Rows[0][colName].ToString() == "Y")
                                                {
                                                    this.REL_PER_FORM60.Checked = true;
                                                }
                                            }

                                        }
                                        catch { }
                                    }
                                }
                            }
                            //End
                            //For Image Upload 
                            if (ds != null && ds.Tables[4] != null)
                            {
                                if (ds.Tables[4].Rows.Count > 0)
                                {
                                    for (int i = 0; i < ds.Tables[4].Rows.Count; i++)
                                    {
                                        DataRow dr = dsKRAData.Tables[4].NewRow();
                                        dsKRAData.Tables[4].Rows.Add(dr);

                                        for (int j = 0; j <= ds.Tables[4].Columns.Count; j++)
                                        {
                                            try
                                            {
                                                string colName = dsKRAData.Tables[4].Columns[j].ColumnName;
                                                //dsKRAData.Tables[0].Rows[0][colName] = ds.Tables[0].Rows[0][colName];
                                                dsKRAData.Tables[4].Rows[i][colName] = ds.Tables[4].Rows[i][colName].ToString() == "" ? DBNull.Value : ds.Tables[4].Rows[i][colName];
                                            }
                                            catch { }
                                        }
                                    }
                                }
                            }
                            //End
                            //For Multiple Id Proof
                            if (ds != null && ds.Tables[5] != null)
                            {
                                if (ds.Tables[5].Rows.Count > 0)
                                {
                                    try
                                    {
                                        dsKRAData.Tables[6].Clear();

                                        DataRow dr = dsKRAData.Tables[6].NewRow();
                                        dsKRAData.Tables[6].Rows.Add(dr);
                                        dsKRAData.Tables[6].Rows[0][0] = (ds.Tables[5].Rows[0][0]);
                                    }
                                    catch { }
                                }
                            }
                            //End
                        }
                        dsKRAData.AcceptChanges();

                        if (hdnFormAction.Value == "CANCEL" || hdnFormAction.Value == "RELEASE" || hdnFormAction.Value == "REJECT" || hdnFormAction.Value == "VIEW")
                        {
                            ManageState();
                        }

                    }
                    else
                    {
                        string Script = null;
                        string str1 = RetMsg + "\n" + objKRA.GetLastError();
                        //if (str1 != "")
                        //{
                        //    Script = "<SCRIPT> alert(\"" + str1 + "\");</SCRIPT>";
                        //    this.RegisterClientScriptBlock("CLIENT_SCRIPT16", Script);
                        //}
                    }
                }

                LoadMasters();

                //Load signatory details from gloabal dsKRAData
                DataSet ds1 = new DataSet();
                DataTable dt = new DataTable();

                dt = dsKRAData.Tables[1].Copy();
                dt.AcceptChanges();
                ds1.Tables.Add(dt);
                ds1.AcceptChanges();

                dt.TableName = "KRADATA1";
                ds1.DataSetName = "KRADATA1";


                XmlDataDocument docXML1 = new XmlDataDocument(ds1);
                this.XmlSignatoryDetails.Document = docXML1;

                ENTITY_TYPE.Value = dsKRAData.Tables[0].Rows[0]["ENTITY_TYPE"].ToString();
                KRA_CODE.Value = dsKRAData.Tables[0].Rows[0]["KRA_CODE"].ToString();
                CONSTITUTION_TYPE.Value = dsKRAData.Tables[0].Rows[0]["CONSTITUTION_TYPE"].ToString();
            }
            catch (Exception ex)
            {
                string Script = null;
                string str1 = ex.Message;
                if (str1 != "")
                {
                    Script = "<SCRIPT> alert(\"" + str1 + "\");</SCRIPT>";
                    this.RegisterClientScriptBlock("CLIENT_SCRIPT17", Script);
                }
            }
        }
        public void cmdSave_ServerClick(object sender, System.EventArgs e)
        {//For Signatroy Details
            if (bSessionExpired) return;

            dsKRAData = (DataSet)Session["dsKRADATA"];//it is event and when postback page then need to assingn global dsKRA from session
            if (!ReadSignatoryInfoUserScreenInput())
            {
                string sClientScript = null;
                string str = "Fail to read signatory information.";
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT18", sClientScript);
                return;
            }
            //sucess then continue
            ManageState();

            if (!populateSignatoryInfoToTempTable())
            {
                string sClientScript = null;
                string str = "Fail to populate signatory information.";
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT19", sClientScript);
                return;
            }
            else
            {
                //if(hdnFormAction.Value=="MODIFY")
                //{
                EditKYC(hdnBoKYCRefNo.Value, "", "");//this function edit signatory from Tmp_kyc_holder_info but process table contain changed value so below method is call to show new values
                                                     //}
                FillSignatoryTable();//signatory fills from TmpProcess_kyc_signatory_info table
            }
            ENTITY_TYPE.SelectedIndex = 1;
            this.RegisterStartupScript("CLIENT_SCRIPT20", "<script>signatoryDiv();</script>"); //to show signatory tab 

        }
        private void FillSignatoryTable()
        {
            try
            {
                DataSet ds = new DataSet();
                ds = objKRA.GetSignatoryDetails(HdnProcessTokenNo.Value);
                ds.DataSetName = "KRADATA1";
                if (ds != null)
                {
                    XmlDataDocument docXML = new XmlDataDocument(ds);
                    this.XmlSignatoryDetails.Document = docXML;

                }
                else
                {
                    //no rows found message will display from .xslt
                }
                //for clear the signatory details after save and delete
                this.RegisterStartupScript("CLIENT_SCRIPT21", "<script>clearSignatoryDetails();</script>");
            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = objKRA.GetLastError() + "\n" + ex.Message;
                if (str != "")
                {
                    sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                    this.RegisterClientScriptBlock("CLIENT_SCRIPT22", sClientScript);
                }
            }
        }

        public void cmdDelete_ServerClick(object sender, System.EventArgs e)
        {
            try
            {
                if (bSessionExpired) return;

                dsKRAData = (DataSet)Session["dsKRADATA"];//it is event and when postback page then need to assingn global dsKRA from session
                int id = Convert.ToInt32(hdn_SERIAL_NO.Value);
                if (id != 0)
                {
                    if (hdnFormAction.Value == "MODIFY")
                    {
                        dsKRAData.Tables[1].Rows.RemoveAt(id - 1);
                        dsKRAData.AcceptChanges();

                        EditKYC(hdnBoKYCRefNo.Value, "", "");
                        ENTITY_TYPE.SelectedIndex = 1;
                    }
                    else
                    {
                        objKRA.deleteSignatory(id);
                        FillSignatoryTable();

                    }
                }
                else
                {
                    string sClientScript = null;
                    string str = "Please edit signatory.";
                    if (str != "")
                    {
                        sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                        this.RegisterClientScriptBlock("CLIENT_SCRIPT23", sClientScript);
                    }
                }
                this.RegisterStartupScript("CLIENT_SCRIPT24", "<script>signatoryDiv();</script>"); //to show signatory tab 

            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = objKRA.GetLastError();
                if (str != "")
                {
                    sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                    this.RegisterClientScriptBlock("CLIENT_SCRIPT25", sClientScript);
                }
            }
        }
        public void showLastError(string error)
        {
            hdnErrorMessages.Value = Errors;
            this.RegisterStartupScript("CLIENT_SCRIPT26", "<script>ValidateServerSideErrors();</script>");
        }

        public void NewBtn_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;
            string dbType = "NDML";
            if (Request.QueryString["KRA_DB"] != null)
            {
                dbType = Request.QueryString["KRA_DB"].ToString();
                Response.Redirect("frmKYCAccountOpening.aspx?KRA_DB=" + dbType);
            }
        }

        public void ModifyBtn_ServerClick(object sender, System.EventArgs e)
        {
            try
            {
                if (bSessionExpired) return;

                if (hdnFormAction.Value == "MODIFY" && hdnIsIndividualOrNonIndividual.Value == "N")
                {
                    //for save signatory first in process table
                    dsKRAData = (DataSet)Session["dsKRADATA"];
                    for (int i = 0; i < dsKRAData.Tables[1].Rows.Count; i++)
                    {
                        dsKRAData.Tables[1].Rows[i]["PROCESS_TOKEN_NO"] = HdnProcessTokenNo.Value;
                    }

                    if (!populateSignatoryInfoToTempTable())
                    {
                        string sClientScript = null;
                        string str = "Fail to populate signatory information.";
                        sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                        this.RegisterClientScriptBlock("CLIENT_SCRIPT19", sClientScript);
                        return;
                    }
                    else
                    {
                        FillSignatoryTable();
                    }
                }
                hdnFormAction.Value = "MODIFY";
                SaveORUpdateKYC();
                //if(SaveORUpdateKYC())
                //ModifyBtn.Disabled=true;


            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = ex.Message;
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT8", sClientScript);
            }
        }

        public void ReleaseBtn_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;
            // Below Condition is Commented becuase added Functionality of Modification At Release Menu.
            //if(hdnFormAction.Value=="RELEASE")
            //{
            if (ManageKYC("RELEASE"))
            {
                ReleaseBtn.Disabled = true;
                ModifyBtn.Disabled = true;
                dsKRAData.Tables[0].Rows[0]["BO_STATUS"] = 1002;
                updateFooterStatus();
                //Write Below line Manually because want to overwrite Current Status from MODIFY to RELEASE
                CURRENT_STATUS.Text = "[RELEASE]";
                //kajal it should load another record for release if one get release successfully so below code is shifted in this block mantis id:- 0016153
                //Added By Chandni on 13-4-2017 After Release it shows Next Record for Release Account
                string BO_REF = hdnBoKYCRefNo.Value;
                hdnBoKYCRefNo.Value = objKRA.GetNextBoRefNo(BO_REF);
                string MAX_BO_NO = objKRA.GetMAXBoRefNo();
                string MIN_BO_NO = objKRA.GetMINBoRefNo();
                if (hdnBoKYCRefNo.Value.Trim() != "")
                {
                    if (Convert.ToInt32(MAX_BO_NO) >= Convert.ToInt32(hdnBoKYCRefNo.Value))
                    {
                        EditKYC(Convert.ToString(hdnBoKYCRefNo.Value), "", "");
                        updateFooterStatus();
                        NextBtn.Disabled = false;
                        ReleaseBtn.Disabled = false;
                    }
                    if (Convert.ToInt32(MAX_BO_NO) == Convert.ToInt32(hdnBoKYCRefNo.Value))
                    {
                        NextBtn.Disabled = true;
                    }
                    if (Convert.ToInt32(MIN_BO_NO) < Convert.ToInt32(hdnBoKYCRefNo.Value))
                    {
                        PreviousBtn.Disabled = false;
                    }
                }
                //End
            }
            //}

        }

        public void RejectBtn_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;

            if (hdnFormAction.Value == "REJECT")
            {
                if (ManageKYC("REJECT"))
                {
                    RejectBtn.Disabled = true;
                    dsKRAData.Tables[0].Rows[0]["BO_STATUS"] = 1006;
                    updateFooterStatus();
                }
            }
        }

        public void CancelBtn_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;

            if (hdnFormAction.Value == "CANCEL")
            {
                if (ManageKYC("CANCEL"))
                {
                    CancelBtn.Disabled = true;
                    dsKRAData.Tables[0].Rows[0]["BO_STATUS"] = 1003;
                    updateFooterStatus();
                }
            }
        }

        public void BackBtn_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;

            if (Request.QueryString["AcctID"] == null || Request.QueryString["AcctID"] == "")
            {
                string kraType = "";
                kraType = hdnDatabase.Value; // used qrystring sent from search form
                if (kraType == "CVL-KRA")
                    kraType = "CVLKRA";
                Server.Transfer("frmKYCSearchAccounts.aspx?OP_MODE=" + hdnMode.Value + "&OP_ACTION=BACK" + "&KRA_Type=" + kraType, false);
            }

            else
            {
                string acctID = Request.QueryString["AcctID"].ToString();
                string pageName = Session["PAGE"].ToString();
                string opID = Session["OP_ID"].ToString();
                string status = Session["STATUS"].ToString();
                string clientMode = Session["CLIENT_MODE"].ToString();

                //Server.Transfer(pageName+"?ACCT_ID="+ acctID+ "&OP_ID="+opID + "&STATUS="+status+ "&CLIENT_MODE="+clientMode) ;
                Response.Redirect(pageName + "?ACCT_ID=" + acctID + "&OP_ID=" + opID + "&STATUS=" + status + "&CLIENT_MODE=" + clientMode);

            }
        }
        public void NextBtn_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;
            string BO_REF = hdnBoKYCRefNo.Value;
            hdnBoKYCRefNo.Value = objKRA.GetNextBoRefNo(BO_REF);
            string MAX_BO_NO = objKRA.GetMAXBoRefNo();
            string MIN_BO_NO = objKRA.GetMINBoRefNo();
            if (hdnBoKYCRefNo.Value.Trim() != "")
            {
                if (Convert.ToInt32(MAX_BO_NO) >= Convert.ToInt32(hdnBoKYCRefNo.Value))
                {
                    EditKYC(Convert.ToString(hdnBoKYCRefNo.Value), "", "");
                    updateFooterStatus();
                    NextBtn.Disabled = false;
                    ReleaseBtn.Disabled = false;
                }
                if (Convert.ToInt32(MAX_BO_NO) == Convert.ToInt32(hdnBoKYCRefNo.Value))
                {
                    NextBtn.Disabled = true;
                }
                if (Convert.ToInt32(MIN_BO_NO) < Convert.ToInt32(hdnBoKYCRefNo.Value))
                {
                    PreviousBtn.Disabled = false;
                }
            }
            else
            {
                string sClientScript = null;
                string str = "No Further Next Record Available";
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT35", sClientScript);
                return;
            }


        }
        public void PreviousBtn_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;
            string BO_REF = hdnBoKYCRefNo.Value;
            hdnBoKYCRefNo.Value = objKRA.GetPreviousBoRefNo(BO_REF);
            string MIN_BO_NO = objKRA.GetMINBoRefNo();
            string MAX_BO_NO = objKRA.GetMAXBoRefNo();

            if (hdnBoKYCRefNo.Value.Trim() != "")
            {
                if (Convert.ToInt32(MIN_BO_NO) <= Convert.ToInt32(hdnBoKYCRefNo.Value))
                {
                    EditKYC(Convert.ToString(hdnBoKYCRefNo.Value), "", "");
                    updateFooterStatus();
                    PreviousBtn.Disabled = false;
                    ReleaseBtn.Disabled = false;
                }
                if (Convert.ToInt32(MIN_BO_NO) == Convert.ToInt32(hdnBoKYCRefNo.Value))
                {
                    PreviousBtn.Disabled = true;
                }
                if (Convert.ToInt32(MAX_BO_NO) > Convert.ToInt32(hdnBoKYCRefNo.Value))
                {
                    NextBtn.Disabled = false;
                }
            }
            else
            {
                string sClientScript = null;
                string str = "No Previous Record Available";
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT36", sClientScript);
                return;
            }

        }
        public bool ManageKYC(string OpMode)
        {
            try
            {
                dsKRAData = (DataSet)Session["dsKRADATA"];

                string UserID = oUserSession.UserId;
                string rejectionReason = hdnRejectionCode.Value;
                DataSet ds = new DataSet();
                if (objKRA.ManageKYC(hdnBoKYCRefNo.Value, OpMode, UserID, rejectionReason, ref RetVal, ref RetMsg, ref ds))
                {
                    if (hdnFormAction.Value == "CANCEL" || hdnFormAction.Value == "RELEASE" || hdnFormAction.Value == "REJECT" || hdnFormAction.Value == "VIEW")
                    {
                        EditKYC(hdnBoKYCRefNo.Value, "", "");
                    }

                    string sClientScript = null;
                    string str = RetMsg;
                    if (str != "")
                    {
                        sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                        this.RegisterClientScriptBlock("CLIENT_SCRIPT27", sClientScript);
                    }
                    return true;
                }
                else
                {
                    string sClientScript = null;
                    string str = "";
                    if (objKRA.GetLastError() != null)
                    {
                        str = objKRA.GetLastError();
                    }
                    else
                    {
                        str = RetMsg;
                    }

                    if (str != "" || str != null)
                    {
                        sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                        this.RegisterClientScriptBlock("CLIENT_SCRIPT28", sClientScript);
                    }

                    hdnErrorMessages.Value = "";
                    if (ds != null)
                    {
                        if (ds.Tables.Count > 0)
                        {
                            if (ds.Tables != null && ds.Tables[0].Rows.Count > 0)
                            {
                                Errors = "";
                                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                                {
                                    Errors += " " + (i + 1) + ". " + ds.Tables[0].Rows[i][0] + "~";//single error column get in ds
                                }

                                hdnErrorMessages.Value = Errors;
                                this.RegisterStartupScript("CLIENT_SCRIPT29", "<script>ValidateServerSideErrors();</script>");
                            }
                        }
                    }
                    if (hdnFormAction.Value == "CANCEL" || hdnFormAction.Value == "RELEASE" || hdnFormAction.Value == "REJECT" || hdnFormAction.Value == "VIEW")
                    {
                        EditKYC(hdnBoKYCRefNo.Value, "", "");
                    }
                    return false;
                }
            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = ex + "\n" + objKRA.GetLastError();
                if (str != "")
                {
                    sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                    this.RegisterClientScriptBlock("CLIENT_SCRIPT30", sClientScript);
                }
                return false;
            }
        }
        public bool LoadHolderInfoGrid(string acctID)
        {
            try
            {
                DataSet dsHolders = new DataSet();
                dsHolders = objKRA.GetHolderInfo(acctID);
                if (dsHolders != null)
                {
                    if (dsHolders.Tables[0] != null)
                    {
                        if (dsHolders.Tables[0].Rows.Count > 0)
                        {
                            grdHolderInfo.DataSource = dsHolders.Tables[0];
                            grdHolderInfo.DataBind();
                            lblHolderInfoTitle.Visible = true;
                            return true;
                        }
                        lblHolderInfoTitle.Visible = false;
                        return false;
                    }
                    lblHolderInfoTitle.Visible = false;
                    return false;
                }
                else
                {
                    string sClientScript = null;
                    string str = "Can not load holder info, Please try again";
                    sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                    this.RegisterClientScriptBlock("CLIENT_SCRIPT33", sClientScript);
                    lblHolderInfoTitle.Visible = false;
                    return false;
                }

            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = ex.Message;
                if (str != "")
                {
                    sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                    this.RegisterClientScriptBlock("CLIENT_SCRIPT33", sClientScript);
                }
                return false;
            }
        }
        public void DataGrid_ItemCommand(object sender, DataGridCommandEventArgs e)
        {
            try
            {
                if (objKRA.isKYCAllow())
                {
                    switch (e.CommandName)
                    {
                        case "select":
                            string KRAKEY = (string)grdHolderInfo.DataKeys[e.Item.ItemIndex];
                            string[] KRA_KEY = KRAKEY.Split('~');
                            string acctID = KRA_KEY[0];
                            string holder_Indicator = KRA_KEY[1];
                            string status = KRA_KEY[3];
                            string boKycRefNo = KRA_KEY[4];
                            string entityType = KRA_KEY[5];

                            InitKRAData();
                            if (boKycRefNo != "" && status == "CAPTURED")
                            {
                                hdnMode.Value = "VIEW_NEW";//for eidt from tmp_kyc_holder_info
                                                           //16-1-2017 Change hdnFormAction.Value="Release" to hdnFormAction.Value="MODIFY" (To do Modification)
                                hdnFormAction.Value = "MODIFY";//for Release
                                                               //End
                                hdnBoKYCRefNo.Value = boKycRefNo;
                                saveBtn.Style["display"] = "none";
                                //16-1-2017
                                ModifyBtn.Style["display"] = "inline";
                                //End
                                ReleaseBtn.Disabled = false;
                                NextBtn.Style["display"] = "none";
                                PreviousBtn.Style["display"] = "none";
                            }

                            else if (boKycRefNo != "" && status == "REGISTERED")
                            {
                                hdnMode.Value = "VIEW_EXST";//for edit from kyc_holder_info
                                hdnFormAction.Value = "MODIFY";//for update
                                hdnBoKYCRefNo.Value = boKycRefNo;
                                saveBtn.Style["display"] = "none";
                                ModifyBtn.Style["display"] = "none";
                                ReleaseBtn.Disabled = true;
                                NextBtn.Style["display"] = "none";
                                PreviousBtn.Style["display"] = "none";
                            }
                            else//for Not registered
                            {
                                hdnFormAction.Value = "";//for insert 
                                hdnBoKYCRefNo.Value = "";
                                saveBtn.Style["display"] = "inline";
                                saveBtn.Disabled = false;
                                ModifyBtn.Style["display"] = "none";
                                ReleaseBtn.Disabled = true;
                                NextBtn.Style["display"] = "none";
                                PreviousBtn.Style["display"] = "none";
                            }
                            EditKYC(boKycRefNo, acctID, holder_Indicator);
                            updateFooterStatus();

                            hdnMode.Value = "COPPY";
                            hdnHolderIndicator.Value = holder_Indicator;

                            if (entityType == "00")//00 is for Individual Accounts otherwise Entity Type is Non-Individual
                            {
                                ENTITY_TYPE.Value = "I";
                            }
                            else
                            {
                                ENTITY_TYPE.Value = "N";
                            }
                            break;
                    }
                }
                else
                {
                    string sClientScript = null;
                    string str = "KRA Module is not supported, Please contact to Winsoft Team";
                    if (str != "")
                    {
                        sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                        this.RegisterClientScriptBlock("CLIENT_SCRIPT33", sClientScript);
                    }
                }
            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = ex.Message;
                if (str != "")
                {
                    sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                    this.RegisterClientScriptBlock("CLIENT_SCRIPT33", sClientScript);
                }
            }
        }
        public void updateFooterStatus()
        {

            BO_KYC_REFERENCE_NO1.Text = "[" + hdnBoKYCRefNo.Value + "]";
            CURRENT_STATUS.Text = "[" + hdnFormAction.Value + "]";
            BO_STATUS1.Text = "[" + objKRA.getBoStatus(dsKRAData.Tables[0].Rows[0]["BO_STATUS"].ToString(), KRA_CODE.Value) + "]";
            KRA_ACKNOWLEDGEMENT_NO1.Text = "[" + dsKRAData.Tables[0].Rows[0]["KRA_ACKNOWLEDGEMENT_NO"].ToString() + "]";
            KYC_STATUS1.Text = "[" + objKRA.getKYC_Status(dsKRAData.Tables[0].Rows[0]["KYC_STATUS"].ToString(), KRA_CODE.Value) + "]";
        }
        public void bindKRAType()
        {
            try
            {
                DataTable dtKRATypes = new DataTable();
                dtKRATypes = objKRA.GetKRATypes();

                ListItem itm = new ListItem();
                string itmText;
                string itmValue;

                //add default group type
                //itm = new ListItem("---All---","");
                //this.lstGroupType.Items.Add(itm);
                for (int i = 0; i < dtKRATypes.Rows.Count; i++)
                {
                    itmText = dtKRATypes.Rows[i][1].ToString();
                    itmValue = dtKRATypes.Rows[i][0].ToString();
                    itm = new ListItem(itmText, itmValue);
                    this.KRA_CODE.Items.Add(itm);
                }
            }
            catch (Exception ex)
            {

            }
        }

        private void Upload_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired)
                return;
            dsKRAData = (DataSet)Session["dsKRADATA"];

            if (!ReadImageInfoUserScreenInput())
            {
                string sClientScript = null;
                string str = "Fail to read Image information.";
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT18", sClientScript);
                return;
            }
            //sucess then continue
            ManageState();
            string FileName = imgFile.PostedFile.FileName;
            string FileExtension = Path.GetExtension(FileName).Substring(1);
            string UserID = oUserSession.UserId;
            string ImageType = IMAGE_TYPE1.SelectedValue;

            if (FileExtension == "pdf")
            {
                int lenght = imgFile.PostedFile.ContentLength;
                byte[] data = new byte[lenght];
                imgFile.PostedFile.InputStream.Read(data, 0, lenght);
                DataSet ds = new DataSet();

                Session["PdfFName"] = FileName;
                Session["data"] = data;


                //if (!Directory.Exists(Application["STORE_SIGN_PAGE_FILE_PATH"].ToString() + oUserSession.UserId))
                //{
                //    Directory.CreateDirectory(Application["STORE_SIGN_PAGE_FILE_PATH"].ToString() + oUserSession.UserId);
                //}

                hdnFileName.Value = oUserSession.NSDLDPID + "_" + oUserSession.UserId + DateTime.Now.ToString("ddMMyyyyhhmmssfff");
                string strFileName1 = Application["STORE_SIGN_PAGE_FILE_PATH"].ToString() + hdnFileName.Value + ".pdf";
                imgFile.PostedFile.SaveAs(strFileName1);
                hdnPngPath.Value = hdnFileName.Value + ".pdf";


                if (!objKRA.SaveImageDetails(hdnBoKYCRefNo.Value, ImageType, strFileName1, UserID, FileExtension, HdnProcessTokenNo.Value, ref RetVal, ref RetMsg))
                {
                    if (RetVal == "FALSE")
                    {
                        string sClientScript = null;
                        string str = RetMsg;
                        if (str != "")
                        {
                            sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                            this.RegisterClientScriptBlock("CLIENT_SCRIPT12", sClientScript);
                            hdnModevalue.Value = "Upload";
                            EditKYC(hdnBoKYCRefNo.Value, "", "");
                            this.RegisterStartupScript("CLIENT_SCRIPT37", "<script>documentDetailsDiv();</script>");
                            return;
                        }
                    }
                }
                //If Success than Continue
                else
                {
                    hdnModevalue.Value = "Upload";
                    EditKYC(hdnBoKYCRefNo.Value, "", "");
                    this.RegisterStartupScript("CLIENT_SCRIPT31", "<script>documentDetailsDiv();</script>");
                }



                return;
            }
            FileInfo oFileInfo = new FileInfo(imgFile.PostedFile.FileName);

            hdnFileName.Value = oUserSession.NSDLDPID + "_" + oUserSession.UserId + DateTime.Now.ToString("ddMMyyyyhhmmssfff");
            //if (! Directory.Exists(Application["STORE_SIGN_PAGE_FILE_PATH"].ToString()+ oUserSession.UserId)){
            //    Directory.CreateDirectory(Application["STORE_SIGN_PAGE_FILE_PATH"].ToString() + oUserSession.UserId);
            //}
            string strFileName = Application["STORE_SIGN_PAGE_FILE_PATH"].ToString() + hdnFileName.Value;
            imgFile.PostedFile.SaveAs(strFileName);
            FileInfo FInfo = new FileInfo(strFileName);

            Info inf = new Info(strFileName);
            foreach (string propertyname in inf.PropertyItems.Keys)
            {

            }
            inf.Image.Dispose();

            SignatureDetails oImg = new SignatureDetails();
            oImg.SignImage = System.Drawing.Image.FromFile(strFileName);
            string pngFile = oImg.GetImgaePage(strFileName, 0);
            FileInfo pngInfo = new FileInfo(pngFile);
            hdnPngPath.Value = pngInfo.Name;

            oImg.SignImage.Dispose();

            if (!objKRA.SaveImageDetails(hdnBoKYCRefNo.Value, ImageType, strFileName, UserID, FileExtension, HdnProcessTokenNo.Value, ref RetVal, ref RetMsg))
            {

                if (RetVal == "FALSE")
                {
                    string sClientScript = null;
                    string str = RetMsg;
                    if (str != "")
                    {
                        sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                        this.RegisterClientScriptBlock("CLIENT_SCRIPT12", sClientScript);
                        hdnModevalue.Value = "Upload";
                        EditKYC(hdnBoKYCRefNo.Value, "", "");
                        this.RegisterStartupScript("CLIENT_SCRIPT37", "<script>documentDetailsDiv();</script>");
                        return;
                    }
                }
            }
            else
            {
                hdnModevalue.Value = "Upload";
                EditKYC(hdnBoKYCRefNo.Value, "", "");
                this.RegisterStartupScript("CLIENT_SCRIPT31", "<script>documentDetailsDiv();</script>");
            }
            hdnCurrenttab.Value = "2";
        }

        /*  private void btnSave_ServerClick(object sender, System.EventArgs e)
          {

            if (bSessionExpired) return;

              dsKRAData = (DataSet)Session["dsKRADATA"];//it is event and when postback page then need to assingn global dsKRA from session
              if (!ReadImageInfoUserScreenInput())
              {
                  string sClientScript = null;
                  string str = "Fail to read Image information.";
                  sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                  this.RegisterClientScriptBlock("CLIENT_SCRIPT18", sClientScript);
                  return;
              }
              //sucess then continue
              ManageState();
              string UserID=oUserSession.UserId;
              string ImageType = IMAGE_TYPE1.SelectedValue ;
              string FileType = hdnFileType.Value;
                string strImage = "";
              if(hdnFileType.Value == "pdf")
                 strImage  = Application["STORE_SIGN_PAGE_FILE_PATH"].ToString() + hdnFileName.Value + ".pdf";
              else
               strImage = Application["STORE_SIGN_PAGE_FILE_PATH"].ToString() + hdnFileName.Value;
              DataSet ds = new DataSet();
              if (objKRA.SaveImageDetails(hdnBoKYCRefNo.Value, ImageType, strImage, UserID, FileType, HdnProcessTokenNo.Value))
              {
                  hdnModevalue.Value = "Save";
              }
              EditKYC(hdnBoKYCRefNo.Value, "", "");

              this.RegisterStartupScript("CLIENT_SCRIPT32", "<script>documentDetailsDiv();</script>"); 
          }*/

        private void btnDelete_ServerClick(object sender, System.EventArgs e)
        {
            if (bSessionExpired) return;

            dsKRAData = (DataSet)Session["dsKRADATA"];
            string ImageType = IMAGE_TYPE1.SelectedValue;
            DataSet ds = new DataSet();
            bool Flag_Delete = true;
            ds = objKRA.GetImageData(HdnProcessTokenNo.Value, hdnBoKYCRefNo.Value, ref RetVal, ref RetMsg);
            if (ds.Tables[0] != null)
            {
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                {
                    if (ImageType == ds.Tables[0].Rows[i]["DOC_TYPE"].ToString())
                    {
                        objKRA.DeleteImageDetails(HdnProcessTokenNo.Value, ImageType, hdnBoKYCRefNo.Value);
                        Flag_Delete = false;
                        string sClientScript = null;
                        string str = "Image Deleted Successfully";
                        sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                        this.RegisterClientScriptBlock("CLIENT_SCRIPT18", sClientScript);
                        this.RegisterStartupScript("CLIENT_SCRIPT33", "<script>documentDetailsDiv();</script>");
                        return;
                        break;
                    }
                }
                if (Flag_Delete)
                {
                    string sClientScript = null;
                    string str = "Please select proper image type to delete image";
                    sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                    this.RegisterClientScriptBlock("CLIENT_SCRIPT18", sClientScript);
                    this.RegisterStartupScript("CLIENT_SCRIPT34", "<script>documentDetailsDiv();</script>");
                    return;
                }

            }

        }

        private bool ReadImageInfoUserScreenInput()
        {
            try
            {
                int flag = 0;
                dsKRAData = (DataSet)Session["dsKRADATA"];
                System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB", true);
                if (dsKRAData != null && dsKRAData.Tables[4] != null)
                {
                    DataRow dr = dsKRAData.Tables[4].NewRow();
                    dsKRAData.Tables[4].Rows.Add(dr);
                    //fill default values who has not control on page


                    dsKRAData.Tables[4].Rows[0]["PROCESS_TOKEN_NO"] = HdnProcessTokenNo.Value;
                    dsKRAData.Tables[4].Rows[0]["BO_KYC_REFERENCE_NO"] = hdnBoKYCRefNo.Value;
                    for (int i = 0; i < dsKRAData.Tables[4].Columns.Count; i++)
                    {
                        string CtrlValue = "";
                        string colName = dsKRAData.Tables[4].Columns[i].ColumnName;
                        try
                        {

                            CtrlValue = Request.Params[colName].ToString();
                            if (dsKRAData.Tables[4].Columns[i].DataType.ToString() == "System.DateTime")
                                dsKRAData.Tables[4].Rows[0][i] = System.DateTime.Parse(CtrlValue, format);
                            else if (dsKRAData.Tables[4].Columns[i].DataType.ToString() == "System.Decimal" && CtrlValue == "")
                                dsKRAData.Tables[4].Rows[0][i] = DBNull.Value;
                            else if (dsKRAData.Tables[4].Columns[i].DataType.ToString() == "System.byte[]")
                            {
                                dsKRAData.Tables[4].Rows[0][i] = CtrlValue;
                            }
                            else
                                dsKRAData.Tables[4].Rows[0][i] = CtrlValue;

                        }
                        catch
                        {
                            //sr.Write("  "+colName+" \n");

                        }
                    }
                    // Added By Chandni on 7/4/2017
                    for (int i = 0; i < dsKRAData.Tables[0].Columns.Count; i++)
                    {
                        string CtrlValue = "";
                        string colName = dsKRAData.Tables[0].Columns[i].ColumnName;
                        try
                        {
                            if (dsKRAData.Tables[0].Rows.Count == 0)
                            {
                                DataRow dr1 = dsKRAData.Tables[0].NewRow();
                                dsKRAData.Tables[0].Rows.Add(dr1);
                            }

                            CtrlValue = Request.Params[colName].ToString();
                            if (dsKRAData.Tables[0].Columns[i].DataType.ToString() == "System.DateTime")
                                dsKRAData.Tables[0].Rows[0][i] = System.DateTime.Parse(CtrlValue, format);
                            else
                            {
                                if (dsKRAData.Tables[0].Columns[i].DataType.ToString() == "System.Decimal" && dsKRAData.Tables[0].Rows[0][i].ToString() == "")
                                {
                                    dsKRAData.Tables[0].Rows[0][i] = DBNull.Value;
                                }
                                else
                                {
                                    dsKRAData.Tables[0].Rows[0][i] = CtrlValue;
                                }
                            }
                        }
                        catch (Exception ex)
                        {

                        }
                    }
                    //End
                    // For Related Person Details Table - To keep state alive of other controls
                    for (int i = 0; i < dsKRAData.Tables[3].Columns.Count; i++)
                    {
                        string CtrlValue = "";
                        string colName = dsKRAData.Tables[3].Columns[i].ColumnName;
                        try
                        {
                            if (dsKRAData.Tables[3].Rows.Count == 0)
                            {
                                DataRow dr2 = dsKRAData.Tables[3].NewRow();
                                dsKRAData.Tables[3].Rows.Add(dr2);
                            }

                            CtrlValue = Request.Params[colName].ToString();
                            if (dsKRAData.Tables[3].Columns[i].DataType.ToString() == "System.DateTime")
                                dsKRAData.Tables[3].Rows[0][i] = System.DateTime.Parse(CtrlValue, format);
                            else
                            {
                                if (dsKRAData.Tables[3].Columns[i].DataType.ToString() == "System.Decimal" && dsKRAData.Tables[3].Rows[0][i].ToString() == "")
                                {
                                    dsKRAData.Tables[3].Rows[0][i] = DBNull.Value;
                                }
                                else
                                {
                                    dsKRAData.Tables[3].Rows[0][i] = CtrlValue;
                                }
                            }
                        }
                        catch (Exception ex)
                        {

                        }
                    }

                    //End
                    //For Id Proof Detail Table - To Keep alive Id Proof Detail Table 
                    //   for (int k = 1; k <= Convert.ToInt32(hdncount.Value); k++)
                    dsKRAData.Tables[5].Clear();
                    for (int k = 1; k <= 5; k++)
                    {

                        DataRow dr3 = dsKRAData.Tables[5].NewRow();
                        dsKRAData.Tables[5].Rows.Add(dr3);
                        //fill default values who has not control on page

                        dsKRAData.Tables[5].Rows[k - 1]["PROCESS_TOKEN_NO"] = HdnProcessTokenNo.Value;
                        dsKRAData.Tables[5].Rows[k - 1]["BO_KYC_REFERENCE_NO"] = hdnBoKYCRefNo.Value;

                        for (int i = 0; i < dsKRAData.Tables[5].Columns.Count; i++)
                        {
                            string CtrlValue = "";
                            string colName = dsKRAData.Tables[5].Columns[i].ColumnName;


                            try
                            {
                                if (colName == "ID_PROOF_SUBMITTED")
                                {
                                    System.Web.UI.HtmlControls.HtmlInputCheckBox chkID_PROOF_SUBMITTED = (System.Web.UI.HtmlControls.HtmlInputCheckBox)Page.FindControl("ID_PROOF_SUBMITTED" + k.ToString());
                                    if (chkID_PROOF_SUBMITTED.Checked)
                                    {
                                        dsKRAData.Tables[5].Rows[k - 1]["ID_PROOF_SUBMITTED"] = "Y";
                                    }
                                    else
                                        dsKRAData.Tables[5].Rows[k - 1]["ID_PROOF_SUBMITTED"] = "N";
                                }
                                else if (colName == "ID_VERIFICATION")
                                {
                                    System.Web.UI.HtmlControls.HtmlInputCheckBox chkID_VERIFICATION = (System.Web.UI.HtmlControls.HtmlInputCheckBox)Page.FindControl("ID_VERIFICATION" + k.ToString());
                                    if (chkID_VERIFICATION.Checked)
                                    {
                                        dsKRAData.Tables[5].Rows[k - 1]["ID_VERIFICATION"] = "Y";
                                    }
                                    else
                                    {
                                        dsKRAData.Tables[5].Rows[k - 1]["ID_VERIFICATION"] = "N";
                                    }
                                }
                                else
                                {
                                    CtrlValue = Request.Params[colName + k.ToString()].ToString();
                                    if (dsKRAData.Tables[5].Columns[i].DataType.ToString() == "System.DateTime")
                                        dsKRAData.Tables[5].Rows[k - 1][i] = System.DateTime.Parse(CtrlValue, format);
                                    else if (dsKRAData.Tables[5].Columns[i].DataType.ToString() == "System.Decimal" && CtrlValue == "")
                                        dsKRAData.Tables[5].Rows[k - 1][i] = DBNull.Value;
                                    else
                                        dsKRAData.Tables[5].Rows[k - 1][i] = CtrlValue;
                                }

                            }
                            catch
                            {
                                //sr.Write("  "+colName+" \n");

                            }
                        }
                    }

                    StringBuilder strIDProofXML = new StringBuilder();
                    if (dsKRAData.Tables[5].Rows.Count > 0)
                    {
                        strIDProofXML.Length = 0;
                        foreach (DataRow drID in dsKRAData.Tables[5].Rows)
                        {
                            strIDProofXML.Append("<KYC_TMP_IDENTIFICATION_TYPE_DETAILS   BO_KYC_REFERENCE_NO='");
                            strIDProofXML.Append(drID["BO_KYC_REFERENCE_NO"].ToString().Trim() + "' ");
                            strIDProofXML.Append("ID_TYPE='");
                            strIDProofXML.Append(drID["ID_TYPE"].ToString().Trim() + "' ");
                            strIDProofXML.Append("ID_NUMBER='");
                            strIDProofXML.Append(drID["ID_NUMBER"].ToString().Trim() + "' ");
                            strIDProofXML.Append("ID_EXPIRY_DATE='");
                            strIDProofXML.Append(drID["ID_EXPIRY_DATE"].ToString().Trim() + "' ");
                            strIDProofXML.Append("ID_PROOF_SUBMITTED='");
                            strIDProofXML.Append(drID["ID_PROOF_SUBMITTED"].ToString().Trim() + "' ");
                            strIDProofXML.Append("ID_VERIFICATION='");
                            strIDProofXML.Append(drID["ID_VERIFICATION"].ToString().Trim() + "' />");
                        }

                    }
                    DataRow dr6 = dsKRAData.Tables[6].NewRow();
                    dsKRAData.Tables[6].Rows.Add(dr6);
                    dsKRAData.Tables[6].Rows[0][0] = strIDProofXML;

                    dsKRAData.Tables[3].AcceptChanges();
                    dsKRAData.Tables[5].AcceptChanges();
                    dsKRAData.Tables[4].AcceptChanges();
                    dsKRAData.Tables[6].AcceptChanges();

                    flag = 1;
                }
                else
                {
                    flag = 0;
                }
                if (flag == 1)
                    return true;
                else
                    return false;
            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = ex.Message;
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT4", sClientScript);
                return false;
            }
        }
        private void FillImageTable()
        {
            try
            {

                dsKRAData = (DataSet)Session["dsKRADATA"];
                DataSet ds = new DataSet();
                ds = objKRA.GetImageData(HdnProcessTokenNo.Value, hdnBoKYCRefNo.Value, ref RetVal, ref RetMsg);

                if (ds != null)
                {
                    if (ds.Tables[0].Rows.Count > 0)
                    {

                        for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                        {

                            DataRow dr = dsKRAData.Tables[4].NewRow();
                            dsKRAData.Tables[4].Rows.Add(dr);
                            for (int j = 0; j <= ds.Tables[0].Columns.Count; j++)
                            {
                                try
                                {
                                    string colName = dsKRAData.Tables[4].Columns[j].ColumnName;
                                    //dsKRAData.Tables[0].Rows[0][colName] = ds.Tables[0].Rows[0][colName];
                                    dsKRAData.Tables[4].Rows[i][colName] = ds.Tables[0].Rows[i][colName].ToString() == "" ? DBNull.Value : ds.Tables[0].Rows[i][colName];
                                }
                                catch { }
                            }
                        }
                    }
                }
                else
                {
                    //no rows found message will display from .xslt
                }
                //for clear the signatory details after save and delete

            }
            catch (Exception ex)
            {
                string sClientScript = null;
                string str = objKRA.GetLastError() + "\n" + ex.Message;
                if (str != "")
                {
                    sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                    this.RegisterClientScriptBlock("CLIENT_SCRIPT22", sClientScript);
                }
            }
        }

        //protected void KRA_CODE_ServerChange(object sender, EventArgs e)
        //{
        //    string acct_id = Request.QueryString["AcctID"];
        //    if (LoadHolderInfoGrid(acct_id))
        //    {
        //        //Event Call For Edit First Holder By Default
        //        DataGridItem itemGrid = grdHolderInfo.Items[0];
        //        Object oSource = null;
        //        CommandEventArgs eCommand = new CommandEventArgs("select", "");
        //        DataGrid_ItemCommand(sender, new DataGridCommandEventArgs(itemGrid, oSource, eCommand));
        //    }
        //    else
        //    {
        //        hdnErrorMessages.Value = "Fail To Load Holder Details";
        //        ReleaseBtn.Disabled = true;
        //        this.RegisterStartupScript("ServerSideValidation", "<script>ValidateServerSideErrors();</script>");
        //    }
        //}

        public void GetIPVofficerDetails()
        {
            eDPBOS.NSDL.KRAManager KRA = new eDPBOS.NSDL.KRAManager();
            KRA.mConnNSDL = this.oNsdlConn;
            DataSet dsIPVdata = null;
            dsIPVdata = KRA.GetIPVofficerDetails();

            if (dsIPVdata != null)
            {
                if (dsIPVdata.Tables.Count > 0)
                {
                    if (dsIPVdata.Tables[0].Rows.Count > 0)
                    {
                        hdnIPV_OFFICER_NAME.Value = dsIPVdata.Tables[0].Rows[0]["IPV_OFFICER_NAME"].ToString();
                        hdnIPV_OFFICER_CODE.Value = dsIPVdata.Tables[0].Rows[0]["IPV_OFFICER_CODE"].ToString();
                        hdnIPV_OFFICER_DESIGNATION.Value = dsIPVdata.Tables[0].Rows[0]["IPV_OFFICER_DESIGNATION"].ToString();
                        hdnIPV_ORGANIZATION.Value = dsIPVdata.Tables[0].Rows[0]["IPV_ORGANIZATION"].ToString();
                    }
                }
            }

        }
        private void btnGetTokenFirstHolder_ServerClick(object sender, System.EventArgs e)
        {
            string isAadharRefForCosmos = "";
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            oBOmaster.dataConnection = this.oNsdlConn;
            isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");
            string AadharValutNo = "";

            if (bSessionExpired)
                return;
            dsKRAData = (DataSet)Session["dsKRADATA"];

            if (!ReadImageInfoUserScreenInput())
            {
                string sClientScript = null;
                string str = "Fail to read information.";
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT18", sClientScript);
                return;
            }
            //sucess then continue
            ManageState();
            string AadharIdentifier = "Applicant Aadhar";

            //cosmos aadhar

            if (isAadharRefForCosmos.Trim().ToString() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && UID_DID.Value.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    output = client.Aadhaar_ReferenceKey_Vault(AppType, "Aadhaar", UID_DID.Value.Trim(), 1, VendorId, encryptPass);
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            AadharValutNo = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhaar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }
            }
            else
            {
                AadharValutNo = GetToken(UID_DID.Value.Trim(), AadharIdentifier, DATE_OF_BIRTH.Value.Trim(), "", CORR_PIN.Value.Trim(), MOB_TEL_NO.Value.Trim(), GENDER.Value.Trim());
            }


            //lstAccntType.SelectedIndex = hdnAcType.Value;
            if (dsKRAData.Tables[0].Rows.Count > 0)
            {
                //dsKRAData.Tables[0].Rows[0]["UID_DID"] = UID_DID.Value == ""? System.DBNull.Value : Convert.ToDecimal(UID_DID.Value);
                if (UID_DID.Value == "")
                {
                    dsKRAData.Tables[0].Rows[0]["UID_DID"] = System.DBNull.Value;
                }
                else
                {
                    dsKRAData.Tables[0].Rows[0]["UID_DID"] = Convert.ToDecimal(UID_DID.Value);
                }
                dsKRAData.Tables[0].Rows[0]["AADHAR_VAULT_REF_NO"] = AadharValutNo;


                dsKRAData.Tables[0].AcceptChanges();
            }
            AADHAR_VAULT_REF_NO.Value = AadharValutNo;

            hdnCurrenttab.Value = "1";
            EditKYC(hdnBoKYCRefNo.Value, "", "");
        }

        private void btnGetAadhar_ServerClick(object sender, System.EventArgs e)
        {
            string isAadharRefForCosmos = "";
            eDPBOS.NSDL.NSDLBOMaster oBOmaster = new NSDLBOMaster();
            oBOmaster.dataConnection = this.oNsdlConn;
            isAadharRefForCosmos = oBOmaster.getKeyValue("AADHAAR_REFERENCE_FOR_COSMSOS");
            string AadharID = "";

            if (bSessionExpired)
                return;
            dsKRAData = (DataSet)Session["dsKRADATA"];

            if (!ReadImageInfoUserScreenInput())
            {
                string sClientScript = null;
                string str = "Fail to read information.";
                sClientScript = "<SCRIPT> alert(\"" + str + "\");</SCRIPT>";
                this.RegisterClientScriptBlock("CLIENT_SCRIPT18", sClientScript);
                return;
            }
            //sucess then continue
            ManageState();
            string AadharIdentifier = "Applicant Vault Ref No.";

            //for cosmos

            if (isAadharRefForCosmos.Trim().ToString() == "Y")
            {
                string AppType = ConfigurationSettings.AppSettings["CosmosAadhar-APPTYPE"];
                string VendorId = ConfigurationSettings.AppSettings["CosmosAdhar-VENDORID"];
                string VendorPassword = ConfigurationSettings.AppSettings["CosmosEKYC-VENDORPWD"];

                //Logs

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "AppType = " + AppType);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorId = " + VendorId);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "VendorPassword = " + VendorPassword);

                if (VendorPassword.Trim() != "" && AppType.Trim() != "" && VendorId.Trim() != "" && UID_DID.Value.Trim() != "")
                {
                    string encryptPass = TripleDESEncryption.Encrypt1(VendorPassword, false);

                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Encrypted Password = " + encryptPass);

                    AadhaarApp.CosmosAadharSerRef.Service1Client client = new AadhaarApp.CosmosAadharSerRef.Service1Client();
                    Dictionary<string, string> output = new Dictionary<string, string>();
                    output = client.Aadhaar_ReferenceKey_Vault(AppType, "ReferenceKey", AADHAR_VAULT_REF_NO.Value.Trim(), 1, VendorId, encryptPass);
                    foreach (KeyValuePair<string, string> val in output)
                    {
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Key = " + val.Key.Trim());
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Output Value= " + val.Value.Trim());

                        if (val.Key.Trim().ToString() == "ReferenceKey" || val.Key.Trim().ToString() == "Aadhaar")
                        {
                            AadharID = val.Value.ToString();
                        }
                        else
                        {
                            string sMsg = "<script> alert(\"" + val.Value + "\") </script>";
                            Page.RegisterClientScriptBlock("Script", sMsg);
                        }
                    }
                }
                else
                {
                    string sMsg = "<script> alert('AppType, VendorId, Vendor Password or Aadhaar ID cannot be blank.') </script>";
                    Page.RegisterClientScriptBlock("Script", sMsg);
                }
            }
            else
            {
                AadharID = GetAadhar(AADHAR_VAULT_REF_NO.Value.Trim(), AadharIdentifier);
            }




            //lstAccntType.SelectedIndex = hdnAcType.Value;
            if (dsKRAData.Tables[0].Rows.Count > 0)
            {
                //dsKRAData.Tables[0].Rows[0]["UID_DID"] = AadharID == ""? System.DBNull.Value : Convert.ToDecimal(AadharID);
                if (AadharID == "")
                {
                    dsKRAData.Tables[0].Rows[0]["UID_DID"] = System.DBNull.Value;
                }
                else
                {
                    dsKRAData.Tables[0].Rows[0]["UID_DID"] = Convert.ToDecimal(AadharID);
                }
                dsKRAData.Tables[0].Rows[0]["AADHAR_VAULT_REF_NO"] = AADHAR_VAULT_REF_NO.Value;
                dsKRAData.Tables[0].AcceptChanges();
            }
            UID_DID.Value = AadharID;
            hdnCurrenttab.Value = "1";
            EditKYC(hdnBoKYCRefNo.Value, "", "");
        }
        private string GetToken(string AadharID, string AadharIdentifier, string DOB = "", string Name = "", string Pincode = "", string Mobile = "", string Gender = "")
        {
            string AadharVaultNo = "";
            string OtherDetails = "";
            if (DOB != "" && DOB != "dd/mm/yyyy")
            {
                IFormatProvider culture = new System.Globalization.CultureInfo("en-GB", true);
                DateTime dateVal = DateTime.Parse(DOB, culture);
                OtherDetails = "DOB:" + dateVal.ToString("yyyy-MM-dd");
            }
            else if (Name != "") { OtherDetails = "NAME:" + Name; }
            else if (Pincode != "") { OtherDetails = "PINCODE:" + Pincode; }
            else if (Mobile != "") { OtherDetails = "MOBILE:" + Mobile; }
            else if (Gender != "") { OtherDetails = "GENDER:" + Gender; }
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
