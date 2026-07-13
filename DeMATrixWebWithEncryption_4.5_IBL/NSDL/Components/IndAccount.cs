using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Collections.Specialized;
using System.Data.SqlClient;
using System.Data;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Security;
using System.Xml;
using System.Data.SqlTypes;

namespace eDPBOS.NSDL
{
    public class IndAccount : eDPBOSClient
    {
        System.IFormatProvider format = new System.Globalization.CultureInfo("en-US", true);
        public enum AddressType
        {
            FOREIGN = 01,
            CORRESPONDANCE = 02,
            LOCAL = 03
        }

        #region private variables 		
        protected Nominee mFirstNominee = new Nominee();
        protected Nominee mSecondNominee = new Nominee();
        protected Nominee mThirdNominee = new Nominee();

        protected Guardian mFirstGuardian = new Guardian();
        protected string mFHName = "";
        protected string mOccupation = "";
        protected System.DateTime mDOB;
        protected System.DateTime mNetWorthDt;
        protected string mClient_Mode = string.Empty;
        protected string mPoa_Flag = string.Empty;
        protected string mEntryBy = string.Empty;
        protected string mAUTHORISED_BY = string.Empty;
        protected string mAUTHORISED_BY2 = string.Empty;
        protected string mDPMVersion = string.Empty;
        protected string sHUFName = string.Empty;
        protected string mIsInwardMandetory = string.Empty;
        protected string sDisIssuanceFlag = string.Empty;
        protected string sFatcaDetails = string.Empty;
        protected string sFATCACountry = string.Empty;
        protected string sFATCAPlace = string.Empty;
        protected string sFATCATINCountry = string.Empty;
        protected string sFATCATINNO = string.Empty;
        protected string sFATCATINTYPE = string.Empty;
        protected string sKYCRefNo = string.Empty;
        protected string sGSTIN = string.Empty;
        protected string mAcctOpenInsertModeSP = "";

        //SBI CAP
        protected string sCareOfAddressFlag = string.Empty;
        protected string sMinorHolderNomineeFlag = string.Empty;
        protected string sMinorHolderNomineeName = string.Empty;
        protected string sMinorHolderNomineeAdd1 = string.Empty;
        protected string sMinorHolderNomineeAdd2 = string.Empty;
        protected string sMinorHolderNomineeAdd3 = string.Empty;
        protected string sMinorHolderNomineeAdd4 = string.Empty;
        protected string sMinorHolderNomineeCountry = string.Empty;
        protected string sMinorHolderNomineePin = string.Empty;
        protected int hNoOfMembers;
        protected int hAncestralflg;
        protected string hUPIID;
        protected char hFrstHldrAadharAuthUIDAI;
        protected char hSecHldrAadharAuthUIDAI;
        protected char hthrdHldrAadharAuthUIDAI;
        protected int hFrstHldrReasonofAdhrNonupdate;
        protected int hSecHldrReasonofAdhrNonupdate;
        protected int hThrdHldrReasonofAdhrNonupdate;


        #endregion
        //
        #region Update flags  
        protected bool bFHName = false;
        protected bool bOccupation = false;
        protected bool bDOB = false;
        protected bool bNetWorthDt = false;
        protected bool bFirstNominee = false;
        protected bool bSecondNominee = false;
        protected bool bThirdNominee = false;

        protected bool bFirstGuardian = false;
        protected bool bNomineeGuardianIndicator = false;
        #endregion

        public string FinancialPANFlag
        {
            get { return this.mFinancialPANFlag; }
            set { this.mFinancialPANFlag = value; this.bFinancialPANFlag = true; }
        }

        public string SecondHolderPANFlag
        {
            get { return this.mSecondHolderPANFlag; }
            set { this.mSecondHolderPANFlag = value; this.bSecondHolderPANFlag = true; }
        }
        public string ThirdHolderPANFlag
        {
            get { return this.mThirdHolderPANFlag; }
            set { this.mThirdHolderPANFlag = value; this.bThirdHolderPANFlag = true; }
        }

        //
        #region  Lock Info properties
        public bool FHNameLocked
        {
            get
            {
                switch (this.mTransactionStatusCode)
                {
                    case AccountManager.STATE_REGISTERED_AT_BO:
                        return (false);
                    case AccountManager.STATE_CAPTURED_AT_BO:
                        return (false);
                    case AccountManager.STATE_RELEASED_AT_BO:
                        return (true);
                    case AccountManager.CANCELLED_AT_BO:
                        return (false);
                    case AccountManager.EXPORTED_TO_DPM:
                        return (true);

                    case AccountManager.REJECTED_BY_DPM_IMPORT:
                        if (this.mClientID != "")// same as CAPTURED_AT_BO
                            return (true);
                        else
                            return (false);
                    case AccountManager.CAPTURED_AT_DPM:
                        return (false);
                    case AccountManager.MODIFIED:
                        return (false);
                    case AccountManager.MODIFICATION_RELEASED:
                        return (true);
                    case AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION:
                        return (false);
                    default:
                        return (true);
                }

            }

        }

        public bool OccupationLocked
        {
            get
            {
                switch (this.mTransactionStatusCode)
                {
                    case AccountManager.STATE_REGISTERED_AT_BO:
                        return (false);
                    case AccountManager.STATE_CAPTURED_AT_BO:
                        return (false);
                    case AccountManager.STATE_RELEASED_AT_BO:
                        return (true);
                    case AccountManager.CANCELLED_AT_BO:
                        return (false);
                    case AccountManager.EXPORTED_TO_DPM:
                        return (true);
                    case AccountManager.REJECTED_BY_DPM_IMPORT:
                        if (this.mClientID != "")// same as CAPTURED_AT_BO
                            return (true);
                        else
                            return (false);
                    case AccountManager.CAPTURED_AT_DPM:
                        return (false);
                    case AccountManager.MODIFIED:
                        return (false);
                    case AccountManager.MODIFICATION_RELEASED:
                        return (true);
                    case AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION:
                        return (false);
                    default:
                        return (true);
                }

            }

        }

        public bool DOBLocked

        {
            get
            {
                switch (this.mTransactionStatusCode)
                {
                    case AccountManager.STATE_REGISTERED_AT_BO:
                        return (false);
                    case AccountManager.STATE_CAPTURED_AT_BO:
                        return (false);
                    case AccountManager.STATE_RELEASED_AT_BO:
                        return (true);
                    case AccountManager.CANCELLED_AT_BO:
                        return (false);
                    case AccountManager.EXPORTED_TO_DPM:
                        return (true);
                    case AccountManager.REJECTED_BY_DPM_IMPORT:
                        if (this.mClientID != "")// same as CAPTURED_AT_BO
                            return (true);
                        else
                            return (false);
                    case AccountManager.CAPTURED_AT_DPM:
                        return (false);
                    case AccountManager.MODIFIED:
                        return (true);
                    case AccountManager.MODIFICATION_RELEASED:
                        return (true);
                    case AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION:
                        return (false);
                    default:
                        return (true);
                }

            }

        }

        public bool NomineeGuardianIndicatorLocked
        {
            get
            {
                switch (this.mTransactionStatusCode)
                {
                    case AccountManager.STATE_REGISTERED_AT_BO:
                        return (false);
                    case AccountManager.STATE_CAPTURED_AT_BO:
                        return (false);
                    case AccountManager.STATE_RELEASED_AT_BO:
                        return (true);
                    case AccountManager.CANCELLED_AT_BO:
                        return (false);
                    case AccountManager.EXPORTED_TO_DPM:
                        return (true);
                    case AccountManager.REJECTED_BY_DPM_IMPORT:
                        if (this.mClientID != "")// same as CAPTURED_AT_BO
                            return (true);
                        else
                            return (false);
                    case AccountManager.CAPTURED_AT_DPM:
                        return (false);
                    case AccountManager.MODIFIED:
                        return (false);
                    case AccountManager.MODIFICATION_RELEASED:
                        return (true);
                    case AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION:
                        return (false);
                    default:
                        return (true);
                }

            }

        }

        public bool FirstGuardianLocked
        {
            get
            {
                switch (this.mTransactionStatusCode)
                {
                    case AccountManager.STATE_REGISTERED_AT_BO:
                        return (false);
                    case AccountManager.STATE_CAPTURED_AT_BO:
                        return (false);
                    case AccountManager.STATE_RELEASED_AT_BO:
                        return (true);
                    case AccountManager.CANCELLED_AT_BO:
                        return (false);
                    case AccountManager.EXPORTED_TO_DPM:
                        return (true);
                    case AccountManager.REJECTED_BY_DPM_IMPORT:
                        if (this.mClientID != "")// same as CAPTURED_AT_BO
                            return (true);
                        else
                            return (false);
                    case AccountManager.CAPTURED_AT_DPM:
                        return (false);
                    case AccountManager.MODIFIED:
                        return (true);
                    case AccountManager.MODIFICATION_RELEASED:
                        return (true);
                    case AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION:
                        return (false);
                    default:
                        return (true);
                }

            }

        }
        public bool FirstNomineeLocked
        {
            get
            {
                switch (this.mTransactionStatusCode)
                {
                    case AccountManager.STATE_REGISTERED_AT_BO:
                        return (false);
                    case AccountManager.STATE_CAPTURED_AT_BO:
                        return (false);
                    case AccountManager.STATE_RELEASED_AT_BO:
                        return (true);
                    case AccountManager.CANCELLED_AT_BO:
                        return (false);
                    case AccountManager.EXPORTED_TO_DPM:
                        return (true);
                    case AccountManager.REJECTED_BY_DPM_IMPORT:
                        if (this.mClientID != "")// same as CAPTURED_AT_BO
                            return (true);
                        else
                            return (false);
                    case AccountManager.CAPTURED_AT_DPM:
                        return (false);
                    case AccountManager.MODIFIED:
                        return (false);
                    case AccountManager.MODIFICATION_RELEASED:
                        return (true);
                    case AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION:
                        return (false);
                    default:
                        return (true);
                }

            }

        }
        #endregion

        #region public properties	
        //		 /// <summary>
        //		 /// 
        //		 /// </summary>

        public string IsInwardMandetory
        {
            get { return (this.mIsInwardMandetory); }
            set { this.mIsInwardMandetory = value; }
        }

        public string AcctOpenInsertModeSP
        {
            get { return (this.mAcctOpenInsertModeSP); }
            set { this.mAcctOpenInsertModeSP = value; }
        }

        public string AUTHORISED_BY
        {
            get { return (this.mAUTHORISED_BY); }
            set { this.mAUTHORISED_BY = value; }
        }

        public string DPMVersion
        {
            get { return (this.mDPMVersion); }
            set { this.mDPMVersion = value; }
        }

        public string AUTHORISED_BY2
        {
            get { return (this.mAUTHORISED_BY2); }
            set { this.mAUTHORISED_BY2 = value; }
        }
        public string EntryBy
        {
            get { return (this.mEntryBy); }
            set { this.mEntryBy = value; }
        }

        public string Client_Mode
        {
            get { return (this.mClient_Mode); }
            set { this.mClient_Mode = value; }
        }

        public string FHName
        {
            get { return (this.mFHName); }
            set { this.bFHName = true; this.mFHName = value; }
        }
        public string Occupation
        {
            get { return (this.mOccupation); }
            set { this.bOccupation = true; this.mOccupation = value; }
        }
        public DateTime DOB
        {
            get { return (this.mDOB); }
            set { this.bDOB = true; this.mDOB = value; }
        }

        public DateTime NetWorthDt
        {
            get { return (this.mNetWorthDt); }
            set { this.bNetWorthDt = true; this.mNetWorthDt = value; }
        }

        public Nominee FirstNominee
        {
            get { return (this.mFirstNominee); }
            set { this.mFirstNominee = value; this.bFirstNominee = true; }
        }
        public Nominee SecondNominee
        {
            get { return (this.mSecondNominee); }
            set { this.mSecondNominee = value; this.bSecondNominee = true; }
        }
        public Nominee ThirdNominee
        {
            get { return (this.mThirdNominee); }
            set { this.mThirdNominee = value; this.bThirdNominee = true; }
        }

        public Guardian FirstGuardian
        {
            get { return (this.mFirstGuardian); }
            set { this.mFirstGuardian = value; this.bFirstGuardian = true; }
        }

        public string NomineeGuardianIndicator
        {

            get { return (this.mNomineeGuardianIndicator); }
            set { this.mNomineeGuardianIndicator = value; this.bNomineeGuardianIndicator = true; }
        }

        public string Poa_flag
        {

            get { return (this.mPoa_Flag); }
            set { this.mPoa_Flag = value; }
        }

        public string HUFName
        {
            get { return (this.sHUFName); }
            set { this.sHUFName = value; }
        }
        public string DISIssuanceFlag
        {
            get { return (this.sDisIssuanceFlag); }
            set { this.sDisIssuanceFlag = value; }
        }
        public string FATCADetails
        {
            get { return (this.sFatcaDetails); }
            set { this.sFatcaDetails = value; }
        }
        public string FATCACountry
        {
            get { return (this.sFATCACountry); }
            set { this.sFATCACountry = value; }
        }
        public string FATCAPlace
        {
            get { return (this.sFATCAPlace); }
            set { this.sFATCAPlace = value; }
        }
        public string FATCATINCountry
        {
            get { return (this.sFATCATINCountry); }
            set { this.sFATCATINCountry = value; }
        }
        public string FATCATINNO
        {
            get { return (this.sFATCATINNO); }
            set { this.sFATCATINNO = value; }
        }
        public string FATCATINTYPE
        {
            get { return (this.sFATCATINTYPE); }
            set { this.sFATCATINTYPE = value; }
        }
        public string KYCRefNo
        {
            get { return (this.sKYCRefNo); }
            set { this.sKYCRefNo = value; }
        }
        public string GSTIN
        {
            get { return (this.sGSTIN); }
            set { this.sGSTIN = value; }
        }
        //SBI CAP
        public string CareOfAddressFlag
        {
            get { return this.sCareOfAddressFlag; }
            set { this.sCareOfAddressFlag = value; }
        }

        public string MinorHolderNomineeFlag
        {
            get { return this.sMinorHolderNomineeFlag; }
            set { this.sMinorHolderNomineeFlag = value; }
        }

        public string MinorHolderNomineeName
        {
            get { return this.sMinorHolderNomineeName; }
            set { this.sMinorHolderNomineeName = value; }
        }

        public string MinorHolderNomineeAdd1
        {
            get { return this.sMinorHolderNomineeAdd1; }
            set { this.sMinorHolderNomineeAdd1 = value; }
        }

        public string MinorHolderNomineeAdd2
        {
            get { return this.sMinorHolderNomineeAdd2; }
            set { this.sMinorHolderNomineeAdd2 = value; }
        }

        public string MinorHolderNomineeAdd3
        {
            get { return this.sMinorHolderNomineeAdd3; }
            set { this.sMinorHolderNomineeAdd3 = value; }
        }

        public string MinorHolderNomineeAdd4
        {
            get { return this.sMinorHolderNomineeAdd4; }
            set { this.sMinorHolderNomineeAdd4 = value; }
        }
        public string MinorHolderNomineeCountry
        {
            get { return this.sMinorHolderNomineeCountry; }
            set { this.sMinorHolderNomineeCountry = value; }
        }
        public string MinorHolderNomineePin
        {
            get { return this.sMinorHolderNomineePin; }
            set { this.sMinorHolderNomineePin = value; }
        }
        //SBI CAP END

        //added by kajal for huf
        public int NoOfMembers
        {
            get { return this.hNoOfMembers; }
            set { this.hNoOfMembers = value; }
        }
        public int Ancestralflg
        {
            get { return this.hAncestralflg; }
            set { this.hAncestralflg = value; }
        }
        public string UPIID
        {
            get { return this.hUPIID; }
            set { this.hUPIID = value; }
        }
        public char FrstHldrAadharAuthUIDAI
        {
            get { return this.hFrstHldrAadharAuthUIDAI; }
            set { this.hFrstHldrAadharAuthUIDAI = value; }
        }
        public char SecHldrAadharAuthUIDAI
        {
            get { return this.hSecHldrAadharAuthUIDAI; }
            set { this.hSecHldrAadharAuthUIDAI = value; }
        }
        public char thrdHldrAadharAuthUIDAI
        {
            get { return this.hthrdHldrAadharAuthUIDAI; }
            set { this.hthrdHldrAadharAuthUIDAI = value; }
        }
        public int FrstHldrReasonofAdhrNonupdate
        {
            get { return this.hFrstHldrReasonofAdhrNonupdate; }
            set { this.hFrstHldrReasonofAdhrNonupdate = value; }
        }
        public int SecHldrReasonofAdhrNonupdate
        {
            get { return this.hSecHldrReasonofAdhrNonupdate; }
            set { this.hSecHldrReasonofAdhrNonupdate = value; }
        }
        public int ThrdHldrReasonofAdhrNonupdate
        {
            get { return this.hThrdHldrReasonofAdhrNonupdate; }
            set { this.hThrdHldrReasonofAdhrNonupdate = value; }
        }

        public string OP_ID="";
        //end
        #endregion

        #region public methods
        /// <summary>
        /// 
        /// </summary>
        /// <returns></returns>
        public int GetTransactionStatus()
        {
            int statusCode = 0;
            SqlCommand oCommand = new SqlCommand();
            try
            {
                if (this.Transaction != null)
                    oCommand.Transaction = this.Transaction;
                oCommand.CommandText = "SELECT STATUS_CODE FROM BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.AcctID + "'";
                oCommand.Connection = this.mConnNSDL;
                if (oCommand.ExecuteScalar() != System.DBNull.Value)
                    statusCode = System.Int32.Parse(oCommand.ExecuteScalar().ToString());
                oCommand.Dispose();
                return (statusCode);
            }
            catch (Exception ex)
            {
                oCommand.Dispose();
                try
                {
                    this.Transaction.Rollback();
                }
                catch { }
                this.mLastError.Message = ex.Message;
                this.mLastError.Details = ex;
                return (-1);
            }
        }

        public int GetTransactionStatusNew()
        {
            int statusCode = 0;
            SqlCommand oCommand = new SqlCommand();
            try
            {
                if (this.Transaction != null)
                    oCommand.Transaction = this.oTrans;
                oCommand.CommandText = "SELECT STATUS_CODE FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.AcctID + "'";
                oCommand.Connection = this.mConnNSDL;
                if (oCommand.ExecuteScalar() != System.DBNull.Value)
                    statusCode = System.Int32.Parse(oCommand.ExecuteScalar().ToString());
                oCommand.Dispose();
                return (statusCode);
            }
            catch (Exception ex)
            {
                oCommand.Dispose();
                try
                {
                    this.Transaction.Rollback();
                }
                catch { }
                this.mLastError.Message = ex.Message;
                this.mLastError.Details = ex;
                return (-1);
            }
        }
        /// <summary>
        /// 
        /// </summary>
        private System.ComponentModel.Container components = null;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="docsRevieved"></param>
        /// <returns></returns>
        private ArrayList DocsIntToArrayList(int docsRevieved)
        {
            SqlCommand oCommand = new SqlCommand();
            ArrayList SelectedDocuments = new ArrayList();
            SqlDataReader oReader = null;
            string strAllDocuments = "";
            int currentDocCode = 0;
            strAllDocuments = "SELECT DOC_CODE,DOC_DESCRIPTION FROM  ACCTOPENDOCS_MASTER WHERE ACCOUNT_TYPE LIKE '"
                + AccountManager.ACCOUNT_TYPE_INDIVIDUAL + "'";
            oCommand.CommandText = strAllDocuments;
            oCommand.Connection = this.mConnNSDL;
            oReader = oCommand.ExecuteReader();
            while (oReader.Read())
            {
                currentDocCode = System.Int32.Parse(oReader["DOC_CODE"].ToString());
                if ((docsRevieved & currentDocCode) != 0)/*CHECK IF DOC IS SELECTED ONE */
                {
                    SelectedDocuments.Add(currentDocCode.ToString());
                }
            }
            oReader.Close();
            return (SelectedDocuments);

        }

        private ArrayList SpecialAcctsIntToArrayList(int docsRevieved)
        {
            SqlCommand oCommand = new SqlCommand();
            ArrayList SelectedDocuments = new ArrayList();
            SqlDataReader oReader = null;
            string strAllDocuments = "";
            int currentDocCode = 0;
            strAllDocuments = "SELECT CODE FROM BO_CLIENT_SPECIAL_REMARK_MASTER";
            oCommand.CommandText = strAllDocuments;
            oCommand.Connection = this.mConnNSDL;
            oReader = oCommand.ExecuteReader();
            while (oReader.Read())
            {
                currentDocCode = System.Int32.Parse(oReader["CODE"].ToString());
                if ((docsRevieved & currentDocCode) != 0)/*CHECK IF SPECIAL REMARK IS SELECTED ONE */
                {
                    SelectedDocuments.Add(currentDocCode.ToString());
                }
            }
            oReader.Close();
            return (SelectedDocuments);
        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="container"></param>
        public IndAccount(System.ComponentModel.IContainer container)
        {
            container.Add(this);
            InitializeComponent();

        }
        /// <summary>
        /// 
        /// </summary>

        public IndAccount()
        {
            InitializeComponent();
        }
        /// <summary>
        /// 
        /// </summary>
        /// <param name="AccountID"></param>

        public IndAccount(string AccountID)
        {
            this.mAcctID = AccountID;
        }


        #region Component Designer generated code
        private void InitializeComponent()
        {
            components = new System.ComponentModel.Container();
        }
        #endregion

        public bool UpdateCancelledAccts()
        {
            try
            {
                SqlCommand oCommand = new SqlCommand();

                string StrCanQuery = "SELECT * FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.mAcctID + "' AND STATUS_CODE in(1003,1013)";
                oCommand.CommandText = StrCanQuery;

                if (this.oTrans != null)
                    oCommand.Transaction = this.oTrans;

                oCommand.Connection = this.mConnNSDL;
                SqlDataAdapter dtApt = new SqlDataAdapter(oCommand);
                DataSet ds = new DataSet();
                dtApt.Fill(ds);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    oCommand.CommandText = "DELETE NR FROM "
                        + "TMP_BO_CLIENT_MASTER BCM JOIN TMP_NOMINEE_REGISTER NR "
                        + "ON NR.ACCT_ID=BCM.ACCT_ID "
                        + "WHERE BCM.ACCT_ID= '" + this.mAcctID + "' ";

                    oCommand.Connection = this.mConnNSDL;
                    oCommand.ExecuteScalar();

                    oCommand.CommandText = "DELETE ACD FROM "
                        + "TMP_BO_CLIENT_MASTER BCM JOIN TMP_ACCT_CORRESPONDANCE_DETAILS ACD "
                        + "ON ACD.ACCT_ID=BCM.ACCT_ID "
                        + "WHERE BCM.ACCT_ID= '" + this.mAcctID + "' ";

                    oCommand.ExecuteScalar();

                    oCommand.CommandText = "DELETE BCOD FROM "
                        + "TMP_BO_CLIENT_MASTER BCM JOIN TMP_BO_CLIENT_MASTER_OTHER_DETAILS BCOD "
                        + "ON BCOD.ACCT_ID=BCM.ACCT_ID "
                        + "WHERE BCM.ACCT_ID= '" + this.mAcctID + "' ";

                    oCommand.ExecuteScalar();

                    oCommand.CommandText = "DELETE FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID= '" + this.mAcctID + "' ";

                    oCommand.ExecuteScalar();
                    return true;
                }
                return true;
            }
            catch (Exception ex)
            {
                this.mLastError.Message = ex.Message;
                this.mLastError.Details = ex;
                return false;
            }
        }

        public override bool Update()
        {
            throw (new Exception("UNEXPECTED ERROR"));
            return false;
        }
        public bool UpdateTempTable()
        {
            try
            {
                string makeHistory = "";
                SqlCommand oCommand = new SqlCommand();


                string StrQuery = "SELECT * FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.mAcctID + "' ";
                oCommand.CommandText = StrQuery;
                if (this.oTrans != null)
                    oCommand.Transaction = this.oTrans;
                oCommand.Connection = this.mConnNSDL;
                if (oCommand.ExecuteNonQuery() == -1)
                {

                    oCommand.CommandText = "INSERT INTO TMP_BO_CLIENT_MASTER"
                    + " SELECT *,NULL 'SIGNATURE_MOD',NULL 'SI_MOD', NULL 'PRI_MOD' FROM BO_CLIENT_MASTER "
                    + " WHERE ACCT_ID= '" + this.mAcctID + "' ";

                    oCommand.Connection = this.mConnNSDL;
                    //this.mLastError = this.mLastError + "UPDATE TMP_BO_CLIENT_MASTER" ;
                    oCommand.ExecuteScalar();
                    //this.mLastError = this.mLastError + "UPDATE TMP_BO_CLIENT_MASTER 2A" ;

                    oCommand.CommandText = "	INSERT INTO TMP_ACCT_CORRESPONDANCE_DETAILS "
                    + " SELECT ACD.* FROM BO_CLIENT_MASTER BCM JOIN ACCT_CORRESPONDANCE_DETAILS ACD "
                    + " ON ACD.ACCT_ID=BCM.ACCT_ID "
                    + " WHERE BCM.ACCT_ID= '" + this.mAcctID + "' ";

                    //this.mLastError = this.mLastError + "UPDATE TMP_ACCT_CORRESPONDANCE_DETAILS" ;
                    oCommand.ExecuteScalar();
                    //this.mLastError = this.mLastError + "UPDATE TMP_ACCT_CORRESPONDANCE_DETAILS 2A" ;

                    oCommand.CommandText = " INSERT INTO TMP_NOMINEE_REGISTER "
                    + " SELECT NR.* FROM BO_CLIENT_MASTER BCM JOIN NOMINEE_REGISTER NR "
                    + " ON NR.ACCT_ID=BCM.ACCT_ID "
                    + " WHERE BCM.ACCT_ID= '" + this.mAcctID + "' AND IS_CANCELED='N' ";

                    //this.mLastError = this.mLastError + "UPDATE TMP_NOMINEE_REGISTER" ;
                    oCommand.ExecuteScalar();
                    //this.mLastError = this.mLastError + "UPDATE TMP_NOMINEE_REGISTER 2A" ;

                    oCommand.CommandText = " INSERT INTO TMP_BO_CLIENT_MASTER_OTHER_DETAILS "
                        + " (ACCT_ID,FIRST_HOLDER_FATHER_NAME,FIRST_HOLDER_ADDRESS_1,FIRST_HOLDER_ADDRESS_2,FIRST_HOLDER_ADDRESS_3,"
                        + " FIRST_HOLDER_ADDRESS_4,FIRST_HOLDER_PIN,FIRST_HOLDER_PHONE,FIRST_HOLDER_FAX,SECOND_HOLDER_NAME,"
                        + " SECOND_HOLDER_FATHER_NAME,SECOND_HOLDER_BUILDING,SECOND_HOLDER_STREET,SECOND_HOLDER_LOCALITY,"
                        + " SECOND_HOLDER_CITY,SECOND_HOLDER_PIN,SECOND_HOLDER_PHONE,THIRD_HOLDER_NAME,THIRD_HOLDER_FATHER_NAME,"
                        + " THIRD_HOLDER_BUILDING,THIRD_HOLDER_STREET,THIRD_HOLDER_LOCALITY,THIRD_HOLDER_CITY,THIRD_HOLDER_PIN,"
                        + " THIRD_HOLDER_PHONE,FIRST_HOLDER_PAN,SECOND_HOLDER_PAN,THIRD_HOLDER_PAN,ADDRESS_PREF_FLAG,NOMINEE_GUARDIAN_INDICATOR,"
                        + " NOMINEE_GUARDIAN_NAME,NOMINEE_GUARDIAN_ADDRESS_1,NOMINEE_GUARDIAN_ADDRESS_2,NOMINEE_GUARDIAN_ADDRESS_3,"
                        + " NOMINEE_GUARDIAN_ADDRESS_4,NOMINEE_GUARDIAN_PIN,BANK_ACCT_NO,BANK_ACCT_TYPE,BANK_NAME,BANK_MICR,BANK_ADDRESS_1,"
                        + " BANK_ADDRESS_2,BANK_ADDRESS_3,BANK_ADDRESS_4,BANK_ADDRESS_PIN,RBI_REF_NO,RBI_APPROVAL_DATE,SEBI_REG_NO,"
                        + " TAX_DEDUCT_STATUS,FOREIGN_ADDRESS_1,FOREIGN_ADDRESS_2,FOREIGN_ADDRESS_3,FOREIGN_ADDRESS_4,FOREIGN_PIN,"
                        + " FOREIGN_PHONE,FOREIGN_FAX,CHARGE_BANK_ACCT_NO,CHARGE_BANK_ACCT_TYPE,CHARGE_BANK_CODE,FIRST_HOLDER_MAPIN,"
                        + " FIRST_HOLDER_MOBILENO,FIRST_HOLDER_SMS_FLAG,SECOND_HOLDER_EMAIL,SECOND_HOLDER_MAPIN,SECOND_HOLDER_MOBILENO,"
                        + " SECOND_HOLDER_SMS_FLAG,THIRD_HOLDER_EMAIL,THIRD_HOLDER_MAPIN,THIRD_HOLDER_MOBILENO,THIRD_HOLDER_SMS_FLAG,"
                        + " Minor_Nominee_Guardian_Name,Minor_Nominee_Guardian_Addr1,Minor_Nominee_Guardian_Addr2,Minor_Nominee_Guardian_Addr3,"
                        + " Minor_Nominee_Guardian_Addr4,Minor_Nominee_Guardian_Pin,NOMINEE_MINOR_INDICATOR,MINOR_NOMINEE_DOB,FIRST_HOLDER_PAN_FLAG,"
                        + " SECOND_HOLDER_PAN_FLAG,THIRD_HOLDER_PAN_FLAG,POA_FLAG,NATURE_OF_BUSINESS,FINANCIAL_STATUS,NEGATIVE_NOMINATION_FLAG,NEGATIVE_NOMINATION_REMARKS,"
                        + " IPV_TYPE,IPV_PERFORMED,SI_EXECUTION_DATE,PMLA_IS_STAFF,PMLA_IS_HOUSE_ACCT,PMLA_IS_CIRCULAR_TRADING,"
                        + " PMLA_IS_SIMILAR_CLOSE_NAME,PMLA_IS_OTHER,PMLA_REMARKS,GENDER,SPECIAL_ACCT_REMARK,"
                        + " GROUP_NAME,IS_COMPRESSED_MAIL,REPORT_FORMAT,IS_SIGNED_PDF,IS_ENCRYPTED_PDF,FIRST_HOLDER_AUTH_FLAG,SECOND_HOLDER_AUTH_FLAG,THIRD_HOLDER_AUTH_FLAG,"
                        + " COMMODITY_FLAG,IFSC,FRANCHISE_CODE,RISK_CATEGORY,IS_ESTATEMENT,CARE_OF_ADD_FLAG,MINOR_HOLDER_NOMINEE_NAME,MINOR_HOLDER_NOMINEE_ADDR1,"
                        + " MINOR_HOLDER_NOMINEE_ADDR2,MINOR_HOLDER_NOMINEE_ADDR3,MINOR_HOLDER_NOMINEE_ADDR4,MINOR_HOLDER_NOMINEE_PIN,MINOR_HOLDER_NOMINEE_INDICATOR,"
                        + " PMLA_IS_SPECIAL_CATEGORY,Minor_Nominee_Guardian_Country,FOREIGN_COUNTRY,FIRST_HOLDER_COUNTRY,NOMINEE_GUARDIAN_COUNTRY,SECOND_HOLDER_COUNTRY,"
                        + " THIRD_HOLDER_COUNTRY,MINOR_HOLDER_NOMINEE_COUNTRY,SECOND_HOLDER_DOB,THIRD_HOLDER_DOB,SECOND_HOLDER_FINANCIAL_STATUS,THIRD_HOLDER_FINANCIAL_STATUS,FIRST_HOLDER_VID,SECOND_HOLDER_VID,THIRD_HOLDER_VID,GSEC_IDT_FLAG,KARTA_FATHER_HUSB_NAME,KARTA_GENDER,KARTA_DOB,KARTA_PAN,KARTA_AADHAAR,KARTA_VID,KARTA_AADHAR_VAULT_NO,FIRST_HOLDER_STATE ,FOREIGN_ADDRESS_STATE ,GROSS_ANNUAL_INCOME_RANGE,NET_WORTH,NET_WORTH_DATE,LEI_NO,FIRST_HOLDER_ISD_CODE_MOBILE_NO,SECOND_HOLDER_ISD_CODE_MOBILE_NO,THIRD_HOLDER_ISD_CODE_MOBILE_NO, PAN_FLAG_FIRST_HOLDER,PAN_FLAG_SECOND_HOLDER,PAN_FLAG_THIRD_HOLDER)"

                    + " SELECT "
                    + "	BCOD.ACCT_ID,BCOD.FIRST_HOLDER_FATHER_NAME,BCOD.FIRST_HOLDER_ADDRESS_1,BCOD.FIRST_HOLDER_ADDRESS_2,BCOD.FIRST_HOLDER_ADDRESS_3"
                    + "	,BCOD.FIRST_HOLDER_ADDRESS_4,BCOD.FIRST_HOLDER_PIN,BCOD.FIRST_HOLDER_PHONE,BCOD.FIRST_HOLDER_FAX,BCOD.SECOND_HOLDER_NAME"
                    + "	,BCOD.SECOND_HOLDER_FATHER_NAME,BCOD.SECOND_HOLDER_BUILDING,BCOD.SECOND_HOLDER_STREET,BCOD.SECOND_HOLDER_LOCALITY"
                    + "	,BCOD.SECOND_HOLDER_CITY,BCOD.SECOND_HOLDER_PIN,BCOD.SECOND_HOLDER_PHONE,BCOD.THIRD_HOLDER_NAME,BCOD.THIRD_HOLDER_FATHER_NAME"
                    + "	,BCOD.THIRD_HOLDER_BUILDING,BCOD.THIRD_HOLDER_STREET,BCOD.THIRD_HOLDER_LOCALITY,BCOD.THIRD_HOLDER_CITY,BCOD.THIRD_HOLDER_PIN"
                    + "	,BCOD.THIRD_HOLDER_PHONE,BCOD.FIRST_HOLDER_PAN,BCOD.SECOND_HOLDER_PAN,BCOD.THIRD_HOLDER_PAN,BCOD.ADDRESS_PREF_FLAG,BCOD.NOMINEE_GUARDIAN_INDICATOR"
                    + "	,BCOD.NOMINEE_GUARDIAN_NAME,BCOD.NOMINEE_GUARDIAN_ADDRESS_1,BCOD.NOMINEE_GUARDIAN_ADDRESS_2,BCOD.NOMINEE_GUARDIAN_ADDRESS_3"
                    + "	,BCOD.NOMINEE_GUARDIAN_ADDRESS_4,BCOD.NOMINEE_GUARDIAN_PIN,BCOD.BANK_ACCT_NO,BCOD.BANK_ACCT_TYPE,BCOD.BANK_NAME,BCOD.BANK_MICR,BCOD.BANK_ADDRESS_1"
                    + "	,BCOD.BANK_ADDRESS_2,BCOD.BANK_ADDRESS_3,BCOD.BANK_ADDRESS_4,BCOD.BANK_ADDRESS_PIN,BCOD.RBI_REF_NO,BCOD.RBI_APPROVAL_DATE,BCOD.SEBI_REG_NO"
                    + "	,BCOD.TAX_DEDUCT_STATUS,BCOD.FOREIGN_ADDRESS_1,BCOD.FOREIGN_ADDRESS_2,BCOD.FOREIGN_ADDRESS_3,BCOD.FOREIGN_ADDRESS_4,BCOD.FOREIGN_PIN"
                    + "	,BCOD.FOREIGN_PHONE,BCOD.FOREIGN_FAX,BCOD.CHARGE_BANK_ACCT_NO,BCOD.CHARGE_BANK_ACCT_TYPE,BCOD.CHARGE_BANK_CODE,BCOD.FIRST_HOLDER_MAPIN"
                    + "	,BCOD.FIRST_HOLDER_MOBILENO,BCOD.FIRST_HOLDER_SMS_FLAG,BCOD.SECOND_HOLDER_EMAIL,BCOD.SECOND_HOLDER_MAPIN,BCOD.SECOND_HOLDER_MOBILENO"
                    + "	,BCOD.SECOND_HOLDER_SMS_FLAG,BCOD.THIRD_HOLDER_EMAIL,BCOD.THIRD_HOLDER_MAPIN,BCOD.THIRD_HOLDER_MOBILENO,BCOD.THIRD_HOLDER_SMS_FLAG"
                    + "	,BCOD.Minor_Nominee_Guardian_Name,BCOD.Minor_Nominee_Guardian_Addr1,BCOD.Minor_Nominee_Guardian_Addr2,BCOD.Minor_Nominee_Guardian_Addr3"
                    + "	,BCOD.Minor_Nominee_Guardian_Addr4,BCOD.Minor_Nominee_Guardian_Pin,BCOD.NOMINEE_MINOR_INDICATOR,BCOD.MINOR_NOMINEE_DOB,BCOD.FIRST_HOLDER_PAN_FLAG"
                    + "	,BCOD.SECOND_HOLDER_PAN_FLAG,BCOD.THIRD_HOLDER_PAN_FLAG,BCOD.POA_FLAG,BCOD.NATURE_OF_BUSINESS,BCOD.FINANCIAL_STATUS,NEGATIVE_NOMINATION_FLAG,NEGATIVE_NOMINATION_REMARKS"
                    + " ,BCOD.IPV_TYPE,BCOD.IPV_PERFORMED,BCOD.SI_EXECUTION_DATE,BCOD.PMLA_IS_STAFF,BCOD.PMLA_IS_HOUSE_ACCT,BCOD.PMLA_IS_CIRCULAR_TRADING,BCOD.PMLA_IS_SIMILAR_CLOSE_NAME,BCOD.PMLA_IS_OTHER,BCOD.PMLA_REMARKS"
                    + " ,BCOD.GENDER,BCOD.SPECIAL_ACCT_REMARK"
                    + " ,BCOD.GROUP_NAME,BCOD.IS_COMPRESSED_MAIL,BCOD.REPORT_FORMAT,BCOD.IS_SIGNED_PDF,BCOD.IS_ENCRYPTED_PDF,BCOD.FIRST_HOLDER_AUTH_FLAG,BCOD.SECOND_HOLDER_AUTH_FLAG,BCOD.THIRD_HOLDER_AUTH_FLAG,BCOD.COMMODITY_FLAG,"
                    + "	BCOD.IFSC,BCOD.FRANCHISE_CODE,BCOD.RISK_CATEGORY,BCOD.IS_ESTATEMENT,BCOD.CARE_OF_ADD_FLAG,BCOD.MINOR_HOLDER_NOMINEE_NAME,BCOD.MINOR_HOLDER_NOMINEE_ADDR1,BCOD.MINOR_HOLDER_NOMINEE_ADDR2,BCOD.MINOR_HOLDER_NOMINEE_ADDR3,"
                    + "	BCOD.MINOR_HOLDER_NOMINEE_ADDR4,BCOD.MINOR_HOLDER_NOMINEE_PIN,BCOD.MINOR_HOLDER_NOMINEE_INDICATOR,BCOD.PMLA_IS_SPECIAL_CATEGORY,BCOD.Minor_Nominee_Guardian_Country,BCOD.FOREIGN_COUNTRY,BCOD.FIRST_HOLDER_COUNTRY,"
                    + "	BCOD.NOMINEE_GUARDIAN_COUNTRY,BCOD.SECOND_HOLDER_COUNTRY,BCOD.THIRD_HOLDER_COUNTRY,BCOD.MINOR_HOLDER_NOMINEE_COUNTRY,BCOD.SECOND_HOLDER_DOB,BCOD.THIRD_HOLDER_DOB,BCOD.SECOND_HOLDER_FINANCIAL_STATUS,BCOD.THIRD_HOLDER_FINANCIAL_STATUS,BCOD.FIRST_HOLDER_VID,BCOD.SECOND_HOLDER_VID,BCOD.THIRD_HOLDER_VID,BCOD.GSEC_IDT_FLAG,BCOD.KARTA_FATHER_HUSB_NAME,BCOD.KARTA_GENDER,BCOD.KARTA_DOB,BCOD.KARTA_PAN,BCOD.KARTA_AADHAAR,BCOD.KARTA_VID,BCOD.KARTA_AADHAR_VAULT_NO,BCOD.FIRST_HOLDER_STATE,BCOD.FOREIGN_ADDRESS_STATE ,BCOD.GROSS_ANNUAL_INCOME_RANGE,BCOD.NET_WORTH,BCOD.NET_WORTH_DATE,BCOD.LEI_NO,BCOD.FIRST_HOLDER_ISD_CODE_MOBILE_NO,BCOD.SECOND_HOLDER_ISD_CODE_MOBILE_NO,BCOD.THIRD_HOLDER_ISD_CODE_MOBILE_NO, BCOD.PAN_FLAG_FIRST_HOLDER,BCOD.PAN_FLAG_SECOND_HOLDER,BCOD.PAN_FLAG_THIRD_HOLDER"
                    + "	FROM BO_CLIENT_MASTER BCM JOIN BO_CLIENT_MASTER_OTHER_DETAILS BCOD "
                    + " ON BCOD.ACCT_ID=BCM.ACCT_ID "
                    
                    + " WHERE BCM.ACCT_ID= '" + this.mAcctID + "' ";

                    //this.mLastError = this.mLastError + "UPDATE TMP_BO_CLIENT_MASTER_OTHER_DETAILS" ;
                    oCommand.ExecuteScalar();
                    //this.mLastError = this.mLastError + "UPDATE TMP_BO_CLIENT_MASTER_OTHER_DETAILS 2A" ;

                    return true;
                }
                return true;
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In UpdateTempTable:" + ex.Message;
                this.mLastError.Details = ex;
                return false;
            }
        }
        public override bool Update(string sUserId)
        {
            throw new NotImplementedException();
        }
        public override bool Update(string sUserId, ref string Acct_Id, ref string retMsg)
        {

            bool retVal = false;
            SqlConnection oConn = new SqlConnection();
            ArrayList alstUpdateBoClientMaster = new ArrayList();
            ArrayList alstUpdateBoClientMasterOtherDetail = new ArrayList();
            if (this.mClient_Mode == "EXST")
            {


                UpdateTempTable();
            }
            try
            {

                #region single fields - I 
                if (this.AcctOpenInsertModeSP.Trim().ToUpper() == "Y")
                {
                    alstUpdateBoClientMaster.Add("FIRST_HOLDER_NAME = '" + this.Name + "'");
                    alstUpdateBoClientMaster.Add("SHORT_NAME = '" + this.ShortName + "'");
                    if (this.OP_ID.ToString().Trim().ToUpper() == "ADD")
                    {
                        alstUpdateBoClientMaster.Add("STATUS_CODE = '" + AccountManager.STATE_REGISTERED_AT_BO + "'");
                    }
                    else
                    {
                        alstUpdateBoClientMaster.Add("STATUS_CODE = '" + this.StatusCode + "'");
                    }
                    alstUpdateBoClientMaster.Add("BENEFICIARY_CATEGORY_CODE = '" + AccountManager.CATEGORYCODE_NONHOUSE_BENEFICIARY + "'");
                }
                if (this.bARN)
                {
                    alstUpdateBoClientMaster.Add("APP_REF_NO = '" + this.mARN + "'");
                }


                if (this.bAcctSubType) { alstUpdateBoClientMaster.Add(" BENEFICIARY_SUBTYPE_CODE = " + this.mAcctSubType); }
                //if (this.bAccountGroup){alstUpdateBoClientMaster.Add(" [GROUP]  = " + this.mAccountGroup ) ;}
               
                if (this.bAccountGroup)
                {
                    if (this.mAccountGroup != -1)
                        alstUpdateBoClientMaster.Add(" [GROUP]  = " + this.mAccountGroup);
                    else
                        alstUpdateBoClientMaster.Add(" [GROUP]  = null ");
                }
               
                if (this.bAccntType) { alstUpdateBoClientMaster.Add("BENEFICIARY_TYPE_CODE = " + this.mAccntType); }
                if (this.bBillScheme) { alstUpdateBoClientMaster.Add("BILL_RATE_CODE= '" + this.mBillScheme + "'"); }
                if (this.bBranch) { alstUpdateBoClientMaster.Add("BRANCH_CODE	= '" + this.mBranch + "'"); }

                if (this.bDOB)
                {
                    string sDOB;
                    if (this.mDOB == DateTime.MinValue)
                        sDOB = "null";
                    else
                        sDOB = "'" + this.DOB.ToString("yyyy-MM-dd") + "'";
                    alstUpdateBoClientMaster.Add("DOB = " + sDOB);
                }
                if (this.bName) { alstUpdateBoClientMaster.Add("FIRST_HOLDER_NAME= '" + this.mName.Replace("'", "''") + "'"); }
                if (this.bOccupation) { alstUpdateBoClientMaster.Add("OCCUPATION_CODE= '" + this.mOccupation + "'"); }
                if (this.bShortName) { alstUpdateBoClientMaster.Add("SHORT_NAME	= '" + this.mShortName.Replace("'", "''") + "'"); }
                if (this.bStatementFrequiency) { alstUpdateBoClientMaster.Add("STATEMENT_FREQ_CODE	= '" + this.mStatementFrequiency + "'"); }
                char Value = 'N';
                if (this.mStandingInstructionIndicator)
                {
                    Value = 'Y';
                }
                else
                {
                    Value = 'N';
                }
                if (this.bStandingInstructionIndicator) { alstUpdateBoClientMaster.Add("STANDING_INST_INDICATOR	= '" + Value + "'"); }
                //PMLA Details
                /*
				Value = 'N';
				if (this.mPMLAStaffAccount)
				{
					Value = 'Y';
				}
				else 
				{
					Value = 'N';
				}
				if(this.bPMLAStaffAccount){alstUpdateBoClientMaster.Add ( "PMLA_IS_STAFF	= '" + Value + "'") ;}		

				Value = 'N';
				if (this.mPMLAHouseAccount)
				{
					Value = 'Y';
				}
				else 
				{
					Value = 'N';
				}
				if(this.bPMLAHouseAccount){alstUpdateBoClientMaster.Add ( "PMLA_IS_HOUSE_ACCT	= '" + Value + "'") ;}	//
				Value = 'N';
				if (this.mPMLAAcctWithSuspBackground)
				{
					Value = 'Y';
				}
				else 
				{
					Value = 'N';
				}
				if(this.bPMLAAcctWithSuspBackground){alstUpdateBoClientMaster.Add ( "PMLA_IS_SUSP_BACKGROUND	= '" + Value + "'") ;}	

//
				Value = 'N';
				if (this.mPMLACircularTradingAccts)
				{
					Value = 'Y';
				}
				else 
				{
					Value = 'N';
				}
				if(this.bPMLACircularTradingAccts){alstUpdateBoClientMaster.Add ( "PMLA_IS_CIRCULAR_TRADING	= '" + Value + "'") ;}	
//
				Value = 'N';
				if (this.mPMLAEstabishedBussEntitiesAccts)
				{
					Value = 'Y';
				}
				else 
				{
					Value = 'N';
				}
				if(this.bPMLAEstabishedBussEntitiesAccts){alstUpdateBoClientMaster.Add ( "PMLA_IS_SIMILAR_CLOSE_NAME	= '" + Value + "'") ;}	
//
				Value = 'N';
				if (this.mPMLAOtherAccts)
				{
					Value = 'Y';
				}
				else 
				{
					Value = 'N';
				}
				if(this.bPMLAOtherAccts){alstUpdateBoClientMaster.Add ( "PMLA_IS_OTHER	= '" + Value + "'") ;}	
//
*/
                Value = 'N';
                if (this.mFaxIndemnity)
                {
                    Value = 'Y';
                }
                else
                {
                    Value = 'N';
                }
                if (this.bFaxIndemnity) { alstUpdateBoClientMaster.Add("FAX_INDEMNITY	= '" + Value + "'"); }

                if (this.bIntroducerRefID)
                {
                    string sRefClientId;
                    int iRefClientId = this.mIntroducerRefID;
                    if (this.mIntroducerRefID != -1)
                        sRefClientId = iRefClientId.ToString();
                    else
                        sRefClientId = "null";
                    alstUpdateBoClientMaster.Add("INTRODUCER_CLIENT_ID	= " + sRefClientId);
                }

                //IntroducerRefID
                if (this.bDocumentRecieved)
                {
                    int documentRecieved = 0;
                    foreach (ListItem document in this.mDocumentRecieved)
                    {
                        documentRecieved = documentRecieved + System.Int32.Parse(document.Value.ToString());
                    }
                    alstUpdateBoClientMaster.Add("DOC_RCVD = " + documentRecieved);
                }
                /*int TransStatus;


                if (this.mClient_Mode == "EXST")
                    TransStatus = this.GetTransactionStatus();
                else
                    TransStatus = this.GetTransactionStatusNew();

                if (TransStatus == AccountManager.CAPTURED_AT_DPM || TransStatus == AccountManager.MODIFIED)
                {
                    alstUpdateBoClientMaster.Add("STATUS_CODE = " + AccountManager.MODIFIED);



                }*/

                #endregion

                #region single fields -II 

                if (this.bRBIApprovalDate)
                {
                    string sRBIDate;
                    if (this.RBIApprovalDate == DateTime.MinValue)
                        sRBIDate = "null";
                    else
                        sRBIDate = "'" + this.RBIApprovalDate.ToString("yyyy-MM-dd") + "'";
                    if (this.bRBIApprovalDate) {
                        if (this.mAccntType.ToString().Trim() == "16")
                        {
                            alstUpdateBoClientMasterOtherDetail.Add("DATE_OF_FORMATION = " + sRBIDate);
                        }
                        else
                        {
                            alstUpdateBoClientMasterOtherDetail.Add("RBI_APPROVAL_DATE = " + sRBIDate);
                        }
                    }
                }
                if (this.bRBIReferenceNumber) { alstUpdateBoClientMasterOtherDetail.Add("RBI_REF_NO = '" + this.mRBIReferenceNumber + "'"); }
                if (this.bITPANumber) alstUpdateBoClientMasterOtherDetail.Add(" FIRST_HOLDER_PAN = '" + this.mITPANumber + "'");
                //if (this.bMAPINId)alstUpdateBoClientMasterOtherDetail.Add (" FIRST_HOLDER_MAPIN = '" + this.mMAPINId +  "'");
                if (this.bMAPINId)
                {
                    alstUpdateBoClientMasterOtherDetail.Add(" FIRST_HOLDER_MAPIN = '" + this.mMAPINId + "'");
                }
                if (this.bMobileNo) alstUpdateBoClientMasterOtherDetail.Add(" FIRST_HOLDER_MOBILENO = '" + this.mMobileNo + "'");
                //by Sanju
                if (this.bISDCode) alstUpdateBoClientMasterOtherDetail.Add(" FIRST_HOLDER_ISD_CODE_MOBILE_NO = '" + this.mISDCode + "'");
                if (this.bLEINo) alstUpdateBoClientMasterOtherDetail.Add("LEI_NO ='" + this.mLEINo + "'");
                //if (this.bNetWorth) alstUpdateBoClientMasterOtherDetail.Add("NET_WORTH ='" + Convert.ToInt16(this.mNetWorth) + "'");
                if(this.bNetWorth )
                {
                    string sNetWorth;
                    if (this.mNetWorth == "")
                        sNetWorth = "Null";
                    else
                        sNetWorth = "'" + Convert.ToDouble(this.mNetWorth) + "'";
                    alstUpdateBoClientMasterOtherDetail.Add("NET_WORTH = " + sNetWorth);
                }
                
                if (this.bNetWorthDt)
                {
                    string sNetWorthDt;
                    if (this.mNetWorthDt == DateTime.MinValue)
                        sNetWorthDt = "null";
                    else
                        sNetWorthDt = "'" + this.mNetWorthDt.ToString("yyyy-MM-dd") + "'";
                    alstUpdateBoClientMasterOtherDetail.Add("NET_WORTH_DATE = " + sNetWorthDt);
                }
                //if (this.bNetWorthDt) alstUpdateBoClientMasterOtherDetail.Add("NET_WORTH_DATE ='" + this.mNetWorthDt + "'");
                if (this.bFinancialPANFlag) alstUpdateBoClientMasterOtherDetail.Add("PAN_FLAG_FIRST_HOLDER ='" + this.mFinancialPANFlag + "'");
                if (this.bGIncomeRange) alstUpdateBoClientMasterOtherDetail.Add("GROSS_ANNUAL_INCOME_RANGE ='" + this.mGIncomeRange + "'");

                //end
                if (this.bSMSFlag) alstUpdateBoClientMasterOtherDetail.Add(" FIRST_HOLDER_SMS_FLAG = '" + this.mSMSFlag + "'");
                Trace.Write(" From inside component : Nominee guardian ind " + this.mNomineeGuardianIndicator.Trim());
                if (this.bNomineeGuardianIndicator) alstUpdateBoClientMasterOtherDetail.Add(" NOMINEE_GUARDIAN_INDICATOR ='" + this.mNomineeGuardianIndicator.Trim() + "'");
                if (this.bTaxDeductStatus) alstUpdateBoClientMasterOtherDetail.Add("TAX_DEDUCT_STATUS  = '" + this.mTaxDeductStatus + "'");
                //if (this.bFHName)alstUpdateBoClientMasterOtherDetail.Add ("FIRST_HOLDER_FATHER_NAME  = '" + this.mFHName.Replace("'","''")+  "'");
                if (this.bFHName)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_FATHER_NAME  = '" + this.mFHName.Replace("'", "''") + "'");
                }
                alstUpdateBoClientMasterOtherDetail.Add("POA_FLAG  = '" + this.Poa_flag + "'");

                if (this.bSIExecDate)
                {
                    string sSIExecDate;
                    if (this.mSIExecDate == DateTime.MinValue)
                        sSIExecDate = "null";
                    else
                        sSIExecDate = "'" + this.StandingInstructionExecDate.ToString("yyyy-MM-dd") + "'";
                    alstUpdateBoClientMasterOtherDetail.Add("SI_EXECUTION_DATE = " + sSIExecDate);
                }
                if (this.bStandingInstructionPledge)
                {
                    if (this.mStandingInstructionPledge)
                    {
                        Value = 'Y';
                    }
                    else
                    {
                        Value = 'N';
                    }
                    alstUpdateBoClientMasterOtherDetail.Add("AUTO_PLEDGE_SI_FLAG = '" + Value + "'");
                }

                alstUpdateBoClientMasterOtherDetail.Add("HUF_NAME = '" + this.HUFName + "'");
                alstUpdateBoClientMasterOtherDetail.Add("CARE_OF_ADD_FLAG = '" + this.CareOfAddressFlag.Replace("'", "''") + "'");
                //PMLA Details
                if (this.bPMLAStaffAccount) alstUpdateBoClientMasterOtherDetail.Add(" PMLA_IS_STAFF = '" + this.mPMLAStaffAccount + "'");
                if (this.bPMLAHouseAccount) alstUpdateBoClientMasterOtherDetail.Add(" PMLA_IS_HOUSE_ACCT = '" + this.mPMLAHouseAccount + "'");
                if (this.bPMLAAcctWithSuspBackground) alstUpdateBoClientMasterOtherDetail.Add(" PMLA_IS_SUSP_BACKGROUND = '" + this.mPMLAAcctWithSuspBackground + "'");
                if (this.bPMLACircularTradingAccts) alstUpdateBoClientMasterOtherDetail.Add(" PMLA_IS_CIRCULAR_TRADING = '" + this.mPMLACircularTradingAccts + "'");
                if (this.bPMLAEstabishedBussEntitiesAccts) alstUpdateBoClientMasterOtherDetail.Add(" PMLA_IS_SIMILAR_CLOSE_NAME = '" + this.mPMLAEstabishedBussEntitiesAccts + "'");
                if (this.bPMLAOtherAccts) alstUpdateBoClientMasterOtherDetail.Add(" PMLA_IS_OTHER = '" + this.mPMLAOtherAccts + "'");
                if (this.bPMLAClientWithSpecialCategory) alstUpdateBoClientMasterOtherDetail.Add(" PMLA_IS_SPECIAL_CATEGORY = '" + this.mPMLAClientWithSpecialCategory + "'");
                if (this.bPMLARemarks) alstUpdateBoClientMasterOtherDetail.Add(" PMLA_REMARKS = '" + this.mPMLARemarks + "'");
                //Gender
                if (this.mGender != "")
                {
                    if (this.bGender) alstUpdateBoClientMasterOtherDetail.Add(" GENDER = '" + this.mGender + "'");
                }
                if (this.bRiskCategory)
                {
                    alstUpdateBoClientMasterOtherDetail.Add(" RISK_CATEGORY = '" + this.mRiskCategory + "'");
                }

                //Special accts
                if (this.bSpecialAccts)
                {
                    int SpecialAccts = 0;
                    foreach (ListItem SplAcct in this.mSpecialAccts)
                    {
                        SpecialAccts = SpecialAccts + System.Int32.Parse(SplAcct.Value.ToString());
                    }
                    alstUpdateBoClientMasterOtherDetail.Add("SPECIAL_ACCT_REMARK = " + SpecialAccts);
                }
                // DIS and FATCA Details
                alstUpdateBoClientMasterOtherDetail.Add("DIS_ISSUANCE_FLAG = '" + sDisIssuanceFlag + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FATCA_DETAILS = '" + sFatcaDetails + "'");

                alstUpdateBoClientMasterOtherDetail.Add("FATCA_COUNTRY = '" + sFATCACountry + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FATCA_PLACE = '" + sFATCAPlace + "'");

                alstUpdateBoClientMasterOtherDetail.Add("FATCA_TIN_COUNTRY = '" + sFATCATINCountry + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FATCA_TIN = '" + sFATCATINNO + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FATCA_TIN_TYPE = '" + sFATCATINTYPE + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_GSTIN_NO = '" + GSTIN + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_KYC_REF_NO='" + KYCRefNo + "'");


                alstUpdateBoClientMasterOtherDetail.Add("PROOF_OF_ADDRESS_NOT_SUBMITTED = '" + this.AddressProofNotReceived + "'");
                alstUpdateBoClientMasterOtherDetail.Add("SARAL = '" + this.SARALFlag + "'");
                alstUpdateBoClientMasterOtherDetail.Add("POSITIVE_CONFIRMATION = '" + this.PositiveConfirmationFlag + "'");

                //alstUpdateBoClientMasterOtherDetail.Add ("ALTERNATE_EMAIL_ID = '" + this.AlternateEmailId+  "'");
                alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_REL_CODE_FOR_EMAIL = '" + this.FirstHolderRelCodeForEmail + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_REL_CODE_FOR_MOBILE_NO = '" + this.FirstHolderRelCodeForMobileno + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_REL_FLAG_FOR_EMAIL = '" + this.FirstHolderRelFlagForEmail + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_REL_FLAG_FOR_MOBILE_NO = '" + this.FirstHolderRelFlagForMobileno + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_REL_NAME_FOR_EMAIL = '" + this.FirstHolderRelNameforEmail + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_REL_NAME_FOR_MOBILE_NO = '" + this.FirstHolderRelNameforMobileno + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_REL_PAN_FOR_EMAIL = '" + this.FirstHolderRelPanforEmail + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_REL_PAN_FOR_MOBILE_NO = '" + this.FirstHolderRelPanforMobileno + "'");
                alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_REL_CODE_FOR_EMAIL = '" + this.SecondHolderRelCodeForEmail + "'");
                alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_REL_CODE_FOR_MOBILE_NO = '" + this.SecondHolderRelCodeForMobileno + "'");
                alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_REL_FLAG_FOR_EMAIL = '" + this.SecondHolderRelFlagForEmail + "'");
                alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_REL_FLAG_FOR_MOBILE_NO = '" + this.SecondHolderRelFlagForMobileno + "'");
                alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_REL_NAME_FOR_EMAIL = '" + this.SecondHolderRelNameforEmail + "'");
                alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_REL_NAME_FOR_MOBILE_NO = '" + this.SecondHolderRelNameforMobileno + "'");
                alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_REL_PAN_FOR_EMAIL = '" + this.SecondHolderRelPanforEmail + "'");
                alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_REL_PAN_FOR_MOBILE_NO = '" + this.SecondHolderRelPanforMobileno + "'");
                alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_REL_CODE_FOR_EMAIL = '" + this.ThirdHolderRelCodeForEmail + "'");
                alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_REL_CODE_FOR_MOBILE_NO = '" + this.ThirdHolderRelCodeForMobileno + "'");
                alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_REL_FLAG_FOR_EMAIL = '" + this.ThirdHolderRelFlagForEmail + "'");
                alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_REL_FLAG_FOR_MOBILE_NO = '" + this.ThirdHolderRelFlagForMobileno + "'");
                alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_REL_NAME_FOR_EMAIL = '" + this.ThirdHolderRelNameforEmail + "'");
                alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_REL_NAME_FOR_MOBILE_NO = '" + this.ThirdHolderRelNameforMobileno + "'");
                alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_REL_PAN_FOR_EMAIL = '" + this.ThirdHolderRelPanforEmail + "'");
                alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_REL_PAN_FOR_MOBILE_NO = '" + this.ThirdHolderRelPanforMobileno + "'");

                #endregion

                #region dividentBank 

                if (this.bDividentBank)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("BANK_ACCT_NO = '" + this.mDividentBank.AccountNumber + "'");
                    // if (this.mDividentBank.AccountType == "-1") Comment bcz Database Insert for --Select-- is at '0' position
                    if (this.mDividentBank.AccountType == "0")
                        alstUpdateBoClientMasterOtherDetail.Add("BANK_ACCT_TYPE =  ");
                    //alstUpdateBoClientMasterOtherDetail.Add("BANK_ACCT_TYPE = NULL ");
                    else
                        alstUpdateBoClientMasterOtherDetail.Add("BANK_ACCT_TYPE = " + System.Int32.Parse(this.mDividentBank.AccountType));

                    alstUpdateBoClientMasterOtherDetail.Add("BANK_ADDRESS_1 = '" + this.mDividentBank.Address1.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("BANK_ADDRESS_2 = '" + this.mDividentBank.Address2.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("BANK_ADDRESS_3 = '" + this.mDividentBank.Address3.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("BANK_ADDRESS_4 = '" + this.mDividentBank.Address4.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("BANK_MICR = '" + this.mDividentBank.MICR + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("BANK_NAME = '" + this.mDividentBank.Name.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("BANK_ADDRESS_PIN = '" + this.mDividentBank.PIN + "'");

                    // ADDED BY RAGHUNATH : TO SAVE NATURE_OF_BUSINESS AND FINANCIAL STATUS.
                    alstUpdateBoClientMasterOtherDetail.Add("NATURE_OF_BUSINESS = '" + this.mDividentBank.NatureOfBusiness + "'");
                    if(this.mDividentBank.FinancialStatus != "")
                    {
                        this.mDividentBank.FinancialStatus = this.mDividentBank.FinancialStatus.Replace("<=", "lte").Replace(">", "gt").Replace("&","and");
                    }
                    alstUpdateBoClientMasterOtherDetail.Add("FINANCIAL_STATUS = '" + this.mDividentBank.FinancialStatus + "'");
                    // END.				 
                }
                #endregion

                #region Charges Bank
                if (this.bChargesBank)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("CHARGE_BANK_ACCT_NO = '" + this.mChargesBank.AccountNumber + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("CHARGE_BANK_CODE = '" + this.mChargesBank.BankCode + "'");
                    if (ChargesBank.AccountType == "-1")
                    {
                        //alstUpdateBoClientMasterOtherDetail.Add("CHARGE_BANK_ACCT_TYPE = NULL ");
                        alstUpdateBoClientMasterOtherDetail.Add("CHARGE_BANK_ACCT_TYPE =  ");
                    }
                    else
                    {
                        alstUpdateBoClientMasterOtherDetail.Add("CHARGE_BANK_ACCT_TYPE = " + System.Int32.Parse(this.ChargesBank.AccountType));
                    }
                }
                #endregion

                #region Local address	
                if (this.bLocalAddress)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_ADDRESS_1 = '" + this.mLocalAddress.Address1.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_ADDRESS_2 = '" + this.mLocalAddress.Address2.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_ADDRESS_3 = '" + this.mLocalAddress.Address3.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_ADDRESS_4 = '" + this.mLocalAddress.Address4.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_FAX = '" + this.mLocalAddress.FAX + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_PHONE = '" + this.mLocalAddress.Phone + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_PIN = '" + this.mLocalAddress.ZIP + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("ALTERNATE_EMAIL_ID = '" + this.mLocalAddress.AlternateEmail + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_COUNTRY = '" + this.mLocalAddress.Country + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_STATE  = '" + this.mLocalAddress.LState + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("ADDRESS_PREF_FLAG = '" + this.mAddressPrefFlag + "'");
                }
                #endregion

                #region foreignAddress


                if (this.bForeignAddress)
                {
                    alstUpdateBoClientMasterOtherDetail.Add(" FOREIGN_ADDRESS_1= '" + this.mForeignAddress.Address1.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add(" FOREIGN_ADDRESS_2 = '" + this.mForeignAddress.Address2.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add(" FOREIGN_ADDRESS_3 = '" + this.mForeignAddress.Address3.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add(" FOREIGN_ADDRESS_4= '" + this.mForeignAddress.Address4.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add(" FOREIGN_STATE= '" + this.mForeignAddress.State.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add(" FOREIGN_COUNTRY= '" + this.mForeignAddress.Country.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add(" FOREIGN_FAX= '" + this.mForeignAddress.FAX + "'");
                    alstUpdateBoClientMasterOtherDetail.Add(" FOREIGN_PHONE = '" + this.mForeignAddress.Phone + "'");
                    alstUpdateBoClientMasterOtherDetail.Add(" FOREIGN_PIN = '" + this.mForeignAddress.ZIP + "'");
                    alstUpdateBoClientMasterOtherDetail.Add(" FOREIGN_ADDRESS_STATE = '" + this.mForeignAddress.CState.Replace("'", "''") + "'");
                    
                }
                #endregion

                #region Second Holder
                if (this.bSecondHolder)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_NAME = '" + this.SecondHolder.HolderName.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_FATHER_NAME = '" + this.SecondHolder.FatherHusbandName.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_PAN  = '" + this.SecondHolder.PAN + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_MAPIN  = '" + this.SecondHolder.MAPINid + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_MOBILENO  = '" + this.SecondHolder.MobileNo + "'");
                    //BY SANJU
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_ISD_CODE_MOBILE_NO ='" + this.SecondHolder.ISDCode + "'");
                    //Sanjay 12/08/2021
                    alstUpdateBoClientMasterOtherDetail.Add("PAN_FLAG_SECOND_HOLDER ='" + this.SecondHolder.PANFlag2ndholder + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_SMS_FLAG  = '" + this.SecondHolder.SMSFlag + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_EMAIL  = '" + this.SecondHolder.EMail + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("ALTERNATE_SECOND_HOLDER_EMAIL  = '" + this.SecondHolder.AlternateEMail + "'");
                    if (this.SecondHolder.FinancialStatusSecHolder != "")
                    {
                        this.SecondHolder.FinancialStatusSecHolder = this.SecondHolder.FinancialStatusSecHolder.Replace("<=", "lte").Replace(">", "gt").Replace("&", "and");
                    }
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_FINANCIAL_STATUS  = '" + this.SecondHolder.FinancialStatusSecHolder + "'");

                    alstUpdateBoClientMasterOtherDetail.Add("SEC_HOLDER_FATCA_DETAILS  = '" + this.SecondHolder.FatcaTax + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SEC_HOLDER_FATCA_COUNTRY  = '" + this.SecondHolder.FatcaBirthofCountry + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SEC_HOLDER_FATCA_PLACE  = '" + this.SecondHolder.FatcaBirthofPlace + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SEC_HOLDER_FATCA_TIN  = '" + this.SecondHolder.FatcaTINNo + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SEC_HOLDER_FATCA_TIN_COUNTRY  = '" + this.SecondHolder.FatcaTINContry + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SEC_HOLDER_FATCA_TIN_TYPE  = '" + this.SecondHolder.FatcaTINType + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_KYC_REF_NO='" + this.SecondHolder.KYCRefNo + "'");
                    if (this.SecondHolder.NameAsAadhar != "")
                        alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_NAME_AS_PER_AADHAR='" + this.SecondHolder.NameAsAadhar + "'");
                    else
                        alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_NAME_AS_PER_AADHAR = NULL");
                    alstUpdateBoClientMasterOtherDetail.Add("SHARE_SECOND_HOLDER_AADHAR='" + this.SecondHolder.ShareAadharDetails + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_AADHAR_VAULT_NO='" + this.SecondHolder.AadharVaultno + "'");

                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_VID='" + this.SecondHolder.VID + "'");


                    string strDate = string.Empty;
                    if (this.SecondHolder.DOB == DateTime.MinValue)
                        strDate = "NULL";
                    else
                        strDate = "'" + this.SecondHolder.DOB.ToString("yyyy-MM-dd") + "'";
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_DOB  = " + strDate);

                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_BUILDING  = '" + this.SecondHolder.Address_Building.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_STREET  = '" + this.SecondHolder.Address_Street.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_LOCALITY  = '" + this.SecondHolder.Address_Locality.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_CITY  = '" + this.SecondHolder.Address_City.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_PIN  = '" + this.SecondHolder.Address_Pin + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_PHONE  = '" + this.SecondHolder.Address_Phone + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_COUNTRY  = '" + this.SecondHolder.Address_Country + "'");

                    if (this.SecondHolder.mGender != "")
                    {
                        if (this.SecondHolder.bGender) alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_GENDER = '" + this.SecondHolder.mGender + "'");
                    }
                }
                #endregion

                #region third holder 
                if (this.bThirdHolder)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_NAME = '" + this.ThirdHolder.HolderName.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_FATHER_NAME = '" + this.ThirdHolder.FatherHusbandName.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_PAN  = '" + this.ThirdHolder.PAN + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_MAPIN  = '" + this.ThirdHolder.MAPINid + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_MOBILENO  = '" + this.ThirdHolder.MobileNo + "'");
                    //sanju
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_ISD_CODE_MOBILE_NO ='" + this.ThirdHolder.ISDCode + "'");
                    //Sanjay 12/08/2021
                    alstUpdateBoClientMasterOtherDetail.Add("PAN_FLAG_THIRD_HOLDER ='" + this.ThirdHolder.PANFlag3rdholder + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_SMS_FLAG  = '" + this.ThirdHolder.SMSFlag + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_EMAIL  = '" + this.ThirdHolder.EMail + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("ALTERNATE_THIRD_HOLDER_EMAIL  = '" + this.ThirdHolder.AlternateEMail + "'");
                    if (this.ThirdHolder.FinancialStatusThrdHolder != "")
                    {
                        this.ThirdHolder.FinancialStatusThrdHolder = this.ThirdHolder.FinancialStatusThrdHolder.Replace("<=", "lte").Replace(">", "gt").Replace("&", "and");
                    }
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_FINANCIAL_STATUS  = '" + this.ThirdHolder.FinancialStatusThrdHolder + "'");

                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_FATCA_DETAILS  = '" + this.ThirdHolder.FatcaTax + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_FATCA_COUNTRY  = '" + this.ThirdHolder.FatcaBirthofCountry + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_FATCA_PLACE  = '" + this.ThirdHolder.FatcaBirthofPlace + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_FATCA_TIN  = '" + this.ThirdHolder.FatcaTINNo + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_FATCA_TIN_COUNTRY  = '" + this.ThirdHolder.FatcaTINContry + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_FATCA_TIN_TYPE  = '" + this.ThirdHolder.FatcaTINType + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_KYC_REF_NO='" + this.ThirdHolder.KYCRefNo + "'");
                    if (this.ThirdHolder.NameAsAadhar != "")
                        alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_NAME_AS_PER_AADHAR='" + this.ThirdHolder.NameAsAadhar + "'");
                    else
                        alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_NAME_AS_PER_AADHAR = NULL");
                    alstUpdateBoClientMasterOtherDetail.Add("SHARE_THIRD_HOLDER_AADHAR ='" + this.ThirdHolder.ShareAadharDetails + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_AADHAR_VAULT_NO = '" + this.ThirdHolder.AadharVaultno + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_VID = '" + this.ThirdHolder.VID + "'");
                    string strDate = string.Empty;
                    if (this.ThirdHolder.DOB == DateTime.MinValue)
                        strDate = "NULL";
                    else
                        strDate = "'" + this.ThirdHolder.DOB.ToString("yyyy-MM-dd") + "'";
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_DOB  = " + strDate);

                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_BUILDING  = '" + this.ThirdHolder.Address_Building.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_STREET  = '" + this.ThirdHolder.Address_Street.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_LOCALITY  = '" + this.ThirdHolder.Address_Locality.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_CITY  = '" + this.ThirdHolder.Address_City.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_PIN  = '" + this.ThirdHolder.Address_Pin + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_PHONE  = '" + this.ThirdHolder.Address_Phone + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_COUNTRY  = '" + this.ThirdHolder.Address_Country + "'");
                    if (this.ThirdHolder.mGender != "")
                    {
                        if (this.ThirdHolder.bGender) alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_GENDER = '" + this.ThirdHolder.mGender + "'");
                    }
                }
                #endregion

                #region guardian/nominee/none  
                if (this.bFirstGuardian)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_ADDRESS_1 = '" + this.FirstGuardian.Address1.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_ADDRESS_2 = '" + this.FirstGuardian.Address2.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_ADDRESS_3 = '" + this.FirstGuardian.Address3.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_ADDRESS_4 = '" + this.FirstGuardian.Address4.Replace("'", "''") + "'");
                    //alstUpdateBoClientMasterOtherDetail.Add ( "NOMINEE_GUARDIAN_COUNTRY = '" + this.FirstGuardian.Country.Replace("'","''") + "'"); 												
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_NAME  = '" + this.FirstGuardian.Name.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_PIN = '" + this.FirstGuardian.ZIP + "'");

                    //SBI CAP Minor Holder Nominee
                    alstUpdateBoClientMasterOtherDetail.Add("MINOR_HOLDER_NOMINEE_INDICATOR = '" + this.MinorHolderNomineeFlag.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("MINOR_HOLDER_NOMINEE_NAME = '" + this.MinorHolderNomineeName.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("MINOR_HOLDER_NOMINEE_ADDR1 = '" + this.MinorHolderNomineeAdd1.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("MINOR_HOLDER_NOMINEE_ADDR2 = '" + this.MinorHolderNomineeAdd2.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("MINOR_HOLDER_NOMINEE_ADDR3 = '" + this.MinorHolderNomineeAdd3.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("MINOR_HOLDER_NOMINEE_ADDR4 = '" + this.MinorHolderNomineeAdd4.Replace("'", "''") + "'");
                    //alstUpdateBoClientMasterOtherDetail.Add ( "MINOR_HOLDER_NOMINEE_COUNTRY = '"+ this.MinorHolderNomineeCountry.Replace("'","''") +"'");
                    alstUpdateBoClientMasterOtherDetail.Add("MINOR_HOLDER_NOMINEE_PIN = '" + this.MinorHolderNomineePin.Replace("'", "''") + "'");



                    /*alstUpdateBoClientMasterOtherDetail.Add ( "MINOR_NOMINEE_GUARDIAN_NAME = '" + this.FirstGuardian.ZIP + "'");
					alstUpdateBoClientMasterOtherDetail.Add ( "MINOR_NOMINEE_GUARDIAN_ADDR1 = '" + this.FirstGuardian.ZIP + "'");
					alstUpdateBoClientMasterOtherDetail.Add ( "MINOR_NOMINEE_GUARDIAN_ADDR2 = '" + this.FirstGuardian.ZIP + "'");
					alstUpdateBoClientMasterOtherDetail.Add ( "MINOR_NOMINEE_GUARDIAN_ADDR4 = '" + this.FirstGuardian.ZIP + "'");
					alstUpdateBoClientMasterOtherDetail.Add ( "MINOR_NOMINEE_GUARDIAN_PIN = '" + this.FirstGuardian.ZIP + "'");
					*/
                }
                else if (this.bFirstNominee)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_ADDRESS_1 = '" + this.FirstNominee.Address1.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_ADDRESS_2 = '" + this.FirstNominee.Address2.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_ADDRESS_3 = '" + this.FirstNominee.Address3.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_ADDRESS_4 = '" + this.FirstNominee.Address4.Replace("'", "''") + "'");
                    if (this.FirstNominee.Country == null)
                        this.FirstNominee.Country = "";
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_COUNTRY = '" + this.FirstNominee.Country.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_NAME  = '" + this.FirstNominee.Name.Replace("'", "''") + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_PIN = '" + this.FirstNominee.ZIP + "'");
                    if (FirstNominee.IsMinor)
                    {
                        alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_GUARDIAN_NAME = '" + this.FirstNominee.MinorNomineeGuardianName + "'");
                        alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_GUARDIAN_ADDR1 = '" + this.FirstNominee.MinorNomineeGuardianAddress1.Replace("'", "''") + "'");
                        alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_GUARDIAN_ADDR2 = '" + this.FirstNominee.MinorNomineeGuardianAddress2.Replace("'", "''") + "'");
                        alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_GUARDIAN_ADDR3 = '" + this.FirstNominee.MinorNomineeGuardianAddress3.Replace("'", "''") + "'");
                        alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_GUARDIAN_ADDR4 = '" + this.FirstNominee.MinorNomineeGuardianAddress4.Replace("'", "''") + "'");
                        alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_GUARDIAN_COUNTRY = '" + this.FirstNominee.MinorNomineeGuardianCountry.Replace("'", "''") + "'");
                        alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_GUARDIAN_PIN = '" + this.FirstNominee.MinorNomineeGuardianPin + "'");
                    }
                }
                else
                {


                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_ADDRESS_1 = ''");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_ADDRESS_2 = ''");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_ADDRESS_3 = ''");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_ADDRESS_4 = ''");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_COUNTRY = ''");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_NAME  = ''");
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_GUARDIAN_PIN = ''");
                    alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_GUARDIAN_NAME = ''");
                    alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_GUARDIAN_ADDR1 = ''");
                    alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_GUARDIAN_ADDR2 = ''");
                    alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_GUARDIAN_ADDR3 = ''");
                    alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_GUARDIAN_ADDR4 = ''");
                    alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_GUARDIAN_COUNTRY= ''");
                    alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_GUARDIAN_PIN = ''");


                }
                //Added by jigar on 28-03
                //Reason : To make PAN No Compulosry.
                //alstUpdateBoClientMasterOtherDetail.Add ( "NOMINEE_MINOR_INDICATOR = ''");
                //alstUpdateBoClientMasterOtherDetail.Add ( "MINOR_NOMINEE_DOB = NULL");

                //changed on 01-April
                if (this.FirstNominee.IsMinor == true)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_MINOR_INDICATOR = 'Y'");
                }
                else
                {
                    alstUpdateBoClientMasterOtherDetail.Add("NOMINEE_MINOR_INDICATOR = 'N'");
                }
                //start
                // added on 13-April
                //Reason: to handle case when DOB is not entered.

                string sMinorDOB;
                if (this.FirstNominee.Date == DateTime.MinValue)
                    sMinorDOB = "null";
                else
                    sMinorDOB = "'" + this.FirstNominee.Date.ToString("yyyy-MM-dd") + "'";
                alstUpdateBoClientMasterOtherDetail.Add("MINOR_NOMINEE_DOB = " + sMinorDOB);


                //end	
                // alstUpdateBoClientMasterOtherDetail.Add ( "MINOR_NOMINEE_DOB = '" + this.FirstNominee.Date + "'");
                // 1st april end

                alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_PAN_FLAG = '" + this.mFirstHolderPanFlag + "'");
                alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_PAN_FLAG = '" + this.mSecondHolderPanFlag + "'");

                alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_PAN_FLAG = '" + this.mThirdHolderPanFlag + "'");
                // Negative Nomination  details
                alstUpdateBoClientMasterOtherDetail.Add("NEGATIVE_NOMINATION_FLAG = '" + this.FirstNominee.NegativeNominationFlag + "'");
                alstUpdateBoClientMasterOtherDetail.Add("NEGATIVE_NOMINATION_REMARKS = '" + this.FirstNominee.NegativeNominationRemark + "'");

                //End

                #endregion

                #region IPV
                Value = 'N';
                if (this.mIPVPerformed == "Y")
                {
                    Value = 'Y';
                }
                else
                {
                    Value = 'N';
                }
                if (this.bIPVPerformed)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("IPV_PERFORMED	= '" + Value + "'");
                }
                if (this.bIPVType)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("IPV_TYPE	= '" + mIPVType + "'");
                }
                alstUpdateBoClientMasterOtherDetail.Add("GSEC_IDT_FLAG	= '" + this.mOnetimedeclareation + "'");
                #endregion

                #region EMAIL Details

                if (this.bGroupName) alstUpdateBoClientMasterOtherDetail.Add(" GROUP_NAME			= '" + this.GroupName + "'");
                if (this.bCompressedMail) alstUpdateBoClientMasterOtherDetail.Add(" IS_COMPRESSED_MAIL  = '" + this.CompressedMail + "'");
                if (this.bReportFormat) alstUpdateBoClientMasterOtherDetail.Add(" REPORT_FORMAT		= '" + this.ReportFormat + "'");
                if (this.bSignedPDF) alstUpdateBoClientMasterOtherDetail.Add(" IS_SIGNED_PDF		= '" + this.SignedPDF + "'");
                if (this.bEncryptedPDF) alstUpdateBoClientMasterOtherDetail.Add(" IS_ENCRYPTED_PDF	= '" + this.EncryptedPDF + "'");
                if (this.bEstatement) alstUpdateBoClientMasterOtherDetail.Add(" IS_ESTATEMENT = '" + this.mEstatement + "'");
                #endregion

                #region DPM Version 12.0
                if (this.DPMVersion == "12.0")
                {
                    if (this.bFirstHolderAuthFlag) alstUpdateBoClientMasterOtherDetail.Add(" FIRST_HOLDER_AUTH_FLAG			= '" + this.FirstHolderAuthFlag + "'");
                    if (this.bSecondHolderAuthFlag) alstUpdateBoClientMasterOtherDetail.Add(" SECOND_HOLDER_AUTH_FLAG			= '" + this.SecondHolderAuthFlag + "'");
                    if (this.bThirdHolderAuthFlag) alstUpdateBoClientMasterOtherDetail.Add(" THIRD_HOLDER_AUTH_FLAG			= '" + this.ThirdHolderAuthFlag + "'");
                    if (this.bIFSC) alstUpdateBoClientMasterOtherDetail.Add(" IFSC			= '" + this.IFSC + "'");
                    if (this.bCommodityFlag) alstUpdateBoClientMasterOtherDetail.Add(" COMMODITY_FLAG			= '" + this.CommodityFlag + "'");
                    if (this.bFranchiseCode) alstUpdateBoClientMasterOtherDetail.Add(" FRANCHISE_CODE			= '" + this.FranchiseCode + "'");
                }
                #endregion

                #region BSDA
                alstUpdateBoClientMasterOtherDetail.Add("BSDA_FLAG  = '" + this.BSDA + "'");
                if (this.NonVoluntaryBSDA != "" && this.NonVoluntaryBSDA != null)
                    alstUpdateBoClientMasterOtherDetail.Add("VOLUNTARY_NON_BSDA_FLAG  = '" + this.NonVoluntaryBSDA + "'");
                alstUpdateBoClientMasterOtherDetail.Add("RGESS_FLAG  = '" + this.RGESS + "'");
                alstUpdateBoClientMasterOtherDetail.Add("CUSTODIAL_CLIENT_FLAG  = '" + this.CCF + "'");

                alstUpdateBoClientMasterOtherDetail.Add("FIRST_NO_DOWNLOAD_EMAIL_TO_RTA  = '" + this.FirstEmailRTA + "'");
                alstUpdateBoClientMasterOtherDetail.Add("SECOND_NO_DOWNLOAD_EMAIL_TO_RTA  = '" + this.SecondEmailRTA + "'");
                alstUpdateBoClientMasterOtherDetail.Add("THIRD_NO_DOWNLOAD_EMAIL_TO_RTA  = '" + this.ThirdEmailRTA + "'");

                if (this.AadharIdFirstHolder != "")
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_AADHAAR  = '" + this.AadharIdFirstHolder + "'");
                else
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_AADHAAR  = NULL");

                if (this.AadharIdSecondHolder != "")
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_AADHAAR  = '" + this.AadharIdSecondHolder + "'");
                else
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_AADHAAR  = NULL");

                if (this.AadharIdThirdHolder != "")
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_AADHAAR  = '" + this.AadharIdThirdHolder + "'");
                else
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_AADHAAR  = NULL");

                if (this.NameAsAadhar != "")
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_NAME_AS_PER_AADHAR='" + this.NameAsAadhar + "'");
                else
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_NAME_AS_PER_AADHAR = NULL");

                if (this.ShareAadharDetails != "")
                    alstUpdateBoClientMasterOtherDetail.Add("SHARE_FIRST_HOLDER_AADHAR='" + this.ShareAadharDetails + "'");
                else
                    alstUpdateBoClientMasterOtherDetail.Add("SHARE_FIRST_HOLDER_AADHAR= NULL");
                if (this.AadharVaultno != "")
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_AADHAR_VAULT_NO='" + this.AadharVaultno + "'");
                else
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_AADHAR_VAULT_NO='" + this.AadharVaultno + "'");

                 alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_VID='" + this.VID + "'");
                //added by kiran for KaratFileds
                alstUpdateBoClientMasterOtherDetail.Add("KARTA_FATHER_HUSB_NAME='" + this.KartafatherName + "'");
                alstUpdateBoClientMasterOtherDetail.Add("KARTA_GENDER='" + this.KaratGender + "'");
                //if (this.bKaratDOB)
                //{
                    string KaratDOB;
                    if (this.mKartaDateofbirth == DateTime.MinValue)
                        KaratDOB = "null";
                    else
                        KaratDOB = "'" + this.KartaDateofbirth.ToString("yyyy-MM-dd") + "'";
                alstUpdateBoClientMasterOtherDetail.Add("KARTA_DOB=" + KaratDOB );
                //}
                alstUpdateBoClientMasterOtherDetail.Add("KARTA_PAN='" + this.kartaPAN + "'");
                if (this.karatAdharId != "")
                    alstUpdateBoClientMasterOtherDetail.Add("KARTA_AADHAAR='" + this.karatAdharId + "'");
                else
                    alstUpdateBoClientMasterOtherDetail.Add("KARTA_AADHAAR= NULL");
                alstUpdateBoClientMasterOtherDetail.Add("KARTA_VID='" + this.karataVID + "'");
                if (this.karataAdharvaultno != "")
                    alstUpdateBoClientMasterOtherDetail.Add("KARTA_AADHAR_VAULT_NO  = '" + this.karataAdharvaultno + "'");
                else
                    alstUpdateBoClientMasterOtherDetail.Add("KARTA_AADHAR_VAULT_NO  = NULL");
                //alstUpdateBoClientMasterOtherDetail.Add("KARTA_AADHAR_VAULT_NO='" + this.karataAdharvaultno + "'");
                //Added by kajal for HUF
                if (this.NoOfMembers == 0)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("NO_OF_COPARCENERS_MEMBERS= NULL");
                }
                else
                {
                    alstUpdateBoClientMasterOtherDetail.Add("NO_OF_COPARCENERS_MEMBERS='" + this.NoOfMembers + "'");
                }
                alstUpdateBoClientMasterOtherDetail.Add("ANCESTRAL_FLAG='" + this.Ancestralflg + "'");
                alstUpdateBoClientMasterOtherDetail.Add("UPI_ID='" + this.UPIID + "'");
                if (AccntType == 1 || AccntType == 4 || AccntType == 7 || AccntType == 13)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("IS_FIRST_HOLDER_AADHAAR_VERIFIED='" + this.FrstHldrAadharAuthUIDAI.ToString() + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("IS_SECOND_HOLDER_AADHAAR_VERIFIED='" + this.SecHldrAadharAuthUIDAI.ToString() + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("IS_THIRD_HOLDER_AADHAAR_VERIFIED='" + this.thrdHldrAadharAuthUIDAI.ToString() + "'");
                }
                if (this.FrstHldrReasonofAdhrNonupdate != 0)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_AADHAAR_REASON='" + this.FrstHldrReasonofAdhrNonupdate + "'");
                }
                else
                {
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_AADHAAR_REASON= NULL");
                }
                if (this.SecHldrReasonofAdhrNonupdate != 0)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_AADHAAR_REASON='" + this.SecHldrReasonofAdhrNonupdate + "'");
                }
                else
                {
                    alstUpdateBoClientMasterOtherDetail.Add("SECOND_HOLDER_AADHAAR_REASON= NULL");
                }
                if (this.ThrdHldrReasonofAdhrNonupdate != 0)
                {
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_AADHAAR_REASON='" + this.ThrdHldrReasonofAdhrNonupdate + "'");
                }
                else
                {
                    alstUpdateBoClientMasterOtherDetail.Add("THIRD_HOLDER_AADHAAR_REASON= NULL");
                }
                //end kajal



                #endregion

                #region Update TMP_BO_CLIENT_MASTER

                // UPDATE TMP_BO_CLIENT_MASTER ; 
                System.Data.SqlClient.SqlCommand oCommandp = new SqlCommand();
                oCommandp.Connection = this.mConnNSDL;
                if (this.Transaction != null)
                    oCommandp.Transaction = this.Transaction;
                string strUpdateBoClientMaster = "";

                strUpdateBoClientMaster = "UPDATE TMP_BO_CLIENT_MASTER SET ";

                int count = alstUpdateBoClientMaster.Count;
                string InputXMLBoClientMaster = "";
                if (count != 0)
                {
                	//commentp
                  //  for (int i = 0; i < count; ++i)
                  //  {
                  //      strUpdateBoClientMaster =
                   //         strUpdateBoClientMaster + alstUpdateBoClientMaster[i] + ",";
                   // }
                    if (this.mStatusCode != AccountManager.STATE_CAPTURED_AT_BO && this.mStatusCode != AccountManager.STATE_REGISTERED_AT_BO && this.mStatusCode != AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION)
                    {

                        alstUpdateBoClientMaster.Add("ENTRY_ON = getdate()");
                        alstUpdateBoClientMaster.Add("ENTRY_BY =   '" + sUserId + "'");
                        alstUpdateBoClientMaster.Add("AUTHORISED_BY =  null");
                        alstUpdateBoClientMaster.Add("AUTHORISED_ON = null ");

                        /*
                        strUpdateBoClientMaster += "ENTRY_ON = getdate()" + ",";
                        strUpdateBoClientMaster += "ENTRY_BY = '" + sUserId + "',";
                        strUpdateBoClientMaster += "AUTHORISED_BY = null,";
                        strUpdateBoClientMaster += "AUTHORISED_ON = null,";*/

                    }
                  //  if (OP_ID.ToUpper().Trim() == "MODIFY")
                  //  {
                        alstUpdateBoClientMaster.Add("LAST_MODIFIED_ON = getdate()");
                        alstUpdateBoClientMaster.Add("LAST_MODIFIED_BY =   '" + sUserId + "'");
                   // }
                    count = alstUpdateBoClientMaster.Count;

                    if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                    {

                        InputXMLBoClientMaster = this.ConvertArrayListToXML(alstUpdateBoClientMaster);

                    }
                    /*
                    strUpdateBoClientMaster += "LAST_MODIFIED_ON = getdate()" + ",";
                    strUpdateBoClientMaster += "LAST_MODIFIED_BY = '" + sUserId + "'";*/
                    else
                    {
                        for (int i = 0; i < count; ++i)
                        {
                            strUpdateBoClientMaster =
                                strUpdateBoClientMaster + alstUpdateBoClientMaster[i] + ",";
                        }

                        strUpdateBoClientMaster = strUpdateBoClientMaster.Substring(0, strUpdateBoClientMaster.Length - 1);

                    strUpdateBoClientMaster += " WHERE ACCT_ID = '" + this.mAcctID + "'";

                    }
                }
                if (this.mStatusCode == AccountManager.CAPTURED_AT_DPM)
                {
                    string makeHistory = "";
                    //					if(this.mClient_Mode=="EXST")
                    //                        //makeHistory = "INSERT INTO BO_CLIENT_MASTER_HIST  SELECT ACCT_ID,CLIENT_ID,SHORT_NAME,FIRST_HOLDER_NAME,BRANCH_CODE,BENEFICIARY_TYPE_CODE,BENEFICIARY_SUBTYPE_CODE,BENEFICIARY_CATEGORY_CODE,OCCUPATION_CODE,BP_ID,DOB,CLIENT_ACTIVATION_DATE_TIME,STANDING_INST_INDICATOR,BENEFICIARY_STATUS_CHANGE_REASON,BENEFICIARY_AC_CLOSURE_DATE,BENEFICIARY_STATUS_CODE,STATUS_CODE,BILL_RATE_CODE,STATEMENT_FREQ_CODE,INTRODUCER_CLIENT_ID,FAX_INDEMNITY,DOC_RCVD,APP_REF_NO,REMARKS,ENTRY_BY,ENTRY_ON,LAST_MODIFIED_BY,[GROUP],LAST_MODIFIED_ON,AUTHORISED_BY,AUTHORISED_ON FROM BO_CLIENT_MASTER WHERE ACCT_ID = '"+ this.mAcctID +"' ";
                    //						makeHistory = "INSERT INTO BO_CLIENT_MASTER_HIST  SELECT * FROM BO_CLIENT_MASTER WHERE ACCT_ID = '"+ this.mAcctID +"' ";
                    //					else
                    //						//makeHistory = "INSERT INTO BO_CLIENT_MASTER_HIST  SELECT ACCT_ID,CLIENT_ID,SHORT_NAME,FIRST_HOLDER_NAME,BRANCH_CODE,BENEFICIARY_TYPE_CODE,BENEFICIARY_SUBTYPE_CODE,BENEFICIARY_CATEGORY_CODE,OCCUPATION_CODE,BP_ID,DOB,CLIENT_ACTIVATION_DATE_TIME,STANDING_INST_INDICATOR,BENEFICIARY_STATUS_CHANGE_REASON,BENEFICIARY_AC_CLOSURE_DATE,BENEFICIARY_STATUS_CODE,STATUS_CODE,BILL_RATE_CODE,STATEMENT_FREQ_CODE,INTRODUCER_CLIENT_ID,FAX_INDEMNITY,DOC_RCVD,APP_REF_NO,REMARKS,ENTRY_BY,ENTRY_ON,LAST_MODIFIED_BY,[GROUP],LAST_MODIFIED_ON,AUTHORISED_BY,AUTHORISED_ON FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID = '"+ this.mAcctID +"' ";
                    //						makeHistory = "INSERT INTO BO_CLIENT_MASTER_HIST  SELECT * FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID = '"+ this.mAcctID +"' ";
                    // Modified by jigar on 28-03
                    //Reason: 3 new fields are added in bo client master and history tables.
                    // so adding those fields here.
                    //	makeHistory = "INSERT INTO BO_CLIENT_MASTER_HIST  SELECT ACCT_ID,CLIENT_ID,SHORT_NAME,FIRST_HOLDER_NAME,BRANCH_CODE,BENEFICIARY_TYPE_CODE,BENEFICIARY_SUBTYPE_CODE,BENEFICIARY_CATEGORY_CODE,OCCUPATION_CODE,BP_ID,DOB,CLIENT_ACTIVATION_DATE_TIME,STANDING_INST_INDICATOR,BENEFICIARY_STATUS_CHANGE_REASON,BENEFICIARY_AC_CLOSURE_DATE,BENEFICIARY_STATUS_CODE,STATUS_CODE,BILL_RATE_CODE,STATEMENT_FREQ_CODE,INTRODUCER_CLIENT_ID,FAX_INDEMNITY,DOC_RCVD,APP_REF_NO,REMARKS,ENTRY_BY,ENTRY_ON,LAST_MODIFIED_BY,[GROUP],LAST_MODIFIED_ON,AUTHORISED_BY,AUTHORISED_ON,FIRST_HOLDER_PAN_FLAG,SECOND_HOLDER_PAN_FLAG,THIRD_HOLDER_PAN_FLAG FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID = '"+ this.mAcctID +"' ";
                    //					oCommandp.CommandText =  makeHistory ;				
                    //					mLastError.Message += "Bo Client Hist " + makeHistory;
                    //					oCommandp.ExecuteNonQuery();  

                    /* Update Bo_client_master Status to get details from 
					 * Temp bo_client_master in Next ittration
					 * */

                }

                if (this.AcctOpenInsertModeSP.ToString().Trim() != "Y")
                {
                oCommandp.CommandText = strUpdateBoClientMaster;
                mLastError.Message += "Bo Client Master " + strUpdateBoClientMaster;
                try
                {
                    oCommandp.ExecuteNonQuery();
                }
                catch (Exception ex)
                {
                    string err = ex.Message + ex.StackTrace;
                    this.mLastError.Message = "Update TMP_BO_CLIENT_MASTER: " + ex.Message;
                    return false;
                }
                }

                string InputXMLBoClientMasterOtherDtl = "";
                if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                {
                    InputXMLBoClientMasterOtherDtl = this.ConvertArrayListToXML(alstUpdateBoClientMasterOtherDetail);
                }
                else
                {

                #endregion

                #region update TMP_BO_CLIENT_MASTER_OTHER_DETAILS 
                // UPDATE TMP_BO_CLIENT_MASTER_OTHER_DETAILS  

                string strUpdateBoClientMasterOtherDetail = "";
                strUpdateBoClientMasterOtherDetail = "UPDATE TMP_BO_CLIENT_MASTER_OTHER_DETAILS  SET ";

                count = alstUpdateBoClientMasterOtherDetail.Count;
                if (count != 0)
                {
                    for (int i = 0; i < count - 1; ++i)
                    {
                        strUpdateBoClientMasterOtherDetail += alstUpdateBoClientMasterOtherDetail[i] + ",";
                    }
                    strUpdateBoClientMasterOtherDetail += alstUpdateBoClientMasterOtherDetail[count - 1];
                    strUpdateBoClientMasterOtherDetail += " WHERE ACCT_ID = '" + this.mAcctID + "'";
                }
                if (this.mStatusCode == AccountManager.CAPTURED_AT_DPM)
                {
                    string makeHistory = "";
                    //makeHistory = "INSERT INTO BO_CLIENT_MASTER_OTHER_DETAILS_HIST SELECT * FROM TMP_BO_CLIENT_MASTER_OTHER_DETAILS WHERE ACCT_ID = '"+ this.AcctID+"'" ;
                    //oCommandp.CommandText =  makeHistory ;
                    //oCommandp.ExecuteNonQuery(); 
                }

                oCommandp.CommandText = strUpdateBoClientMasterOtherDetail;
                try
                {
                    oCommandp.ExecuteNonQuery();
                }
                catch (Exception ex)
                {
                    string err = ex.Message + ex.StackTrace;
                    this.mLastError.Message = "Update TMP_BO_CLIENT_MASTER_OTHER_DETAILS: " + ex.Message;
                    return false;
                }
                }


                #endregion

                #region Update ACCT_CORRESPONDANCE_DETAILS
                /*
                //REMOVE OLD CORRESPONDANCE DETAILS 
                if (this.bCorrespondanceAddress)
                {
                    string strUpdateAcctCorrespondanceDetails = "";
                   4Rd oCommand = new SqlCommand();
                    if (this.Transaction != null)
                        oCommand.Transaction = this.Transaction;
                    oCommand.Connection = this.mConnNSDL;
                    strUpdateAcctCorrespondanceDetails = "DELETE FROM TMP_ACCT_CORRESPONDANCE_DETAILS WHERE ACCT_ID = '" + this.AcctID + "'";
                    oCommand.CommandText = strUpdateAcctCorrespondanceDetails;
                    oCommand.ExecuteNonQuery();
                    // INSERT NEW CORRESPONDANCE DETAILS 		
                    ArrayList alstUpdateAcctCorrespondanceDetails = new ArrayList();

                    strUpdateAcctCorrespondanceDetails = "INSERT INTO TMP_ACCT_CORRESPONDANCE_DETAILS "
                        + "(ACCT_ID,"
                        + "CONTACT_PERSON,"
                        + "ADDRESS_1,"
                        + "ADDRESS_2,"
                        + "ADDRESS_3,"
                        + "ADDRESS_4,"
                        + "PIN,"
                        + "EMAIL_ID,"
                        + "PHONE,"
                        + "FAX)"
                        + "VALUES('"
                        + this.AcctID + "','"
                        + this.ContactPerson + "','"
                        + this.CorrespondanceAddress.Address1.Replace("'", "''") + "','"
                        + this.CorrespondanceAddress.Address2.Replace("'", "''") + "','"
                        + this.CorrespondanceAddress.Address3.Replace("'", "''") + "','"
                        + this.CorrespondanceAddress.Address4.Replace("'", "''") + "','"
                        + this.CorrespondanceAddress.ZIP + "','"
                        + this.CorrespondanceAddress.Email + "','"
                        + this.CorrespondanceAddress.Phone + "','"
                        + this.CorrespondanceAddress.FAX + "' )";

                    oCommand.CommandText = strUpdateAcctCorrespondanceDetails;
                    try
                    {
                        oCommand.ExecuteNonQuery();
                    }
                    catch (Exception ex)
                    {
                        this.mLastError.Message = "Inserting into TMP_ACCT_CORRESPONDANCE_DETAILS: " + ex.Message;
                        return false;
                    }
               }*/
                #endregion

                #region Acct_corr_details SP
                string InputXMLAcctCorrespondanceDetails = "";
                if (this.bCorrespondanceAddress)
                {
                    string strUpdateAcctCorrespondanceDetails = "";
                    string strInsertAcctCorrespondanceDetails = "";
                    

                    // INSERT NEW CORRESPONDANCE DETAILS 		
                    ArrayList alstUpdateAcctCorrespondanceDetails = new ArrayList();
                    alstUpdateAcctCorrespondanceDetails.Add("ACCT_ID = " + this.AcctID);
                    alstUpdateAcctCorrespondanceDetails.Add("CONTACT_PERSON = '" + this.ContactPerson + "'");
                    alstUpdateAcctCorrespondanceDetails.Add("ADDRESS_1 = '" + this.CorrespondanceAddress.Address1.Replace("'", "''") + "'");
                    alstUpdateAcctCorrespondanceDetails.Add("ADDRESS_2 = '" + this.CorrespondanceAddress.Address2.Replace("'", "''") + "'");
                    alstUpdateAcctCorrespondanceDetails.Add("ADDRESS_3 = '" + this.CorrespondanceAddress.Address3.Replace("'", "''") + "'");
                    alstUpdateAcctCorrespondanceDetails.Add("ADDRESS_4 = '" + this.CorrespondanceAddress.Address4.Replace("'", "''") + "'");
                    alstUpdateAcctCorrespondanceDetails.Add("PIN = '" + this.CorrespondanceAddress.ZIP + "'");
                    alstUpdateAcctCorrespondanceDetails.Add("EMAIL_ID = '" + this.CorrespondanceAddress.Email + "'");
                    alstUpdateAcctCorrespondanceDetails.Add("PHONE = '" + this.CorrespondanceAddress.Phone + "'");
                    alstUpdateAcctCorrespondanceDetails.Add("FAX = '" + this.CorrespondanceAddress.FAX + "'");

                    if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                    {
                        InputXMLAcctCorrespondanceDetails = this.ConvertArrayListToXML(alstUpdateAcctCorrespondanceDetails);
                    }
                    else
                    {                        
                        System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
                        if (this.Transaction != null)
                            oCommand.Transaction = this.Transaction;
                        oCommand.Connection = this.mConnNSDL;
                        strUpdateAcctCorrespondanceDetails = "DELETE FROM TMP_ACCT_CORRESPONDANCE_DETAILS WHERE ACCT_ID = '" + this.AcctID + "'";
                        oCommand.CommandText = strUpdateAcctCorrespondanceDetails;
                        oCommand.ExecuteNonQuery();

                        strInsertAcctCorrespondanceDetails = "INSERT INTO TMP_ACCT_CORRESPONDANCE_DETAILS " + "(ACCT_ID," + "CONTACT_PERSON," + "ADDRESS_1," + "ADDRESS_2," + "ADDRESS_3," + "ADDRESS_4," + "PIN," + "EMAIL_ID," + "PHONE," + "FAX)" + "VALUES(";

                        count = alstUpdateAcctCorrespondanceDetails.Count;
                        if (count != 0)
                        {
                            for (int i = 0; i <= count - 1; ++i)
                            {
                                strInsertAcctCorrespondanceDetails += alstUpdateAcctCorrespondanceDetails[i].ToString().Split('=').GetValue(1) + ",";
                            }
                            strInsertAcctCorrespondanceDetails = strInsertAcctCorrespondanceDetails.Substring(0, strInsertAcctCorrespondanceDetails.Length - 1);
                            strInsertAcctCorrespondanceDetails += " )";
                        }
                        oCommand.CommandText = strInsertAcctCorrespondanceDetails;
                        try
                        {
                            oCommand.ExecuteNonQuery();
                        }
                        catch (Exception ex)
                        {
                            this.mLastError.Message = "Inserting into TMP_ACCT_CORRESPONDANCE_DETAILS: " + ex.Message;
                            return false;
                        }
                    }
                }
                #endregion

                

                #region Update ACCT_PAY_DETAILS
                // REMOVE OLD  PAYMENT DETAILS 
               /* if (this.bPaymentDetails)
                {
                    string strUpdateAcctPayDetails = "";
                    System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
                    oCommand.Connection = this.mConnNSDL;
                    if (this.Transaction != null)
                        oCommand.Transaction = this.Transaction;

                    strUpdateAcctPayDetails = "DELETE FROM  ACCT_PAY_DETAILS WHERE ACCT_ID = '" + this.AcctID + "'";
                    oCommand.CommandText = strUpdateAcctPayDetails;
                    oCommand.ExecuteNonQuery();
                    // INSERT NEW PAYMENT DETAILS 		
                    ArrayList alstUpdateAcctPayDetails = new ArrayList();
                    strUpdateAcctPayDetails = "INSERT INTO ACCT_PAY_DETAILS ("
                        + "ACCT_ID, MEMBERSHIP_FEES, MEMBER_RECEIPT_NUMBER,"
                        + "DEPOSIT_AMOUNT, DEPOSIT_RECEIPT_NUMBER, "
                        + "CASH_CHEQUE_FLAG, CASH_VALUE, "
                        + "CHEQUE_NUMBER, CHEQUE_VALUE,"
                        + "BANK_NAME)VALUES('"
                        + this.AcctID + "',"
                        + this.oPaymentDetails.MembershipFees + ",'"
                        + this.oPaymentDetails.ReceiptNumber + "',";
                    if (oPaymentDetails.DepositAmount == 0)
                        strUpdateAcctPayDetails += "NULL";
                    else
                        strUpdateAcctPayDetails += this.oPaymentDetails.DepositAmount;

                    strUpdateAcctPayDetails += ",'" + this.oPaymentDetails.DepositReceiptNumber + "','"
                        + this.oPaymentDetails.PaymentMode + "',";

                    if (this.oPaymentDetails.CashAmount == -1)
                        strUpdateAcctPayDetails += "NULL";
                    else
                        strUpdateAcctPayDetails += this.oPaymentDetails.CashAmount;

                    strUpdateAcctPayDetails += ",'"
                        + this.oPaymentDetails.ChequeNumber + "',";

                    if (this.oPaymentDetails.ChequeAmount == 0)
                        strUpdateAcctPayDetails += "NULL";
                    else
                        strUpdateAcctPayDetails += this.oPaymentDetails.ChequeAmount;

                    strUpdateAcctPayDetails += ",'"
                        + this.oPaymentDetails.BankName + "' )";
                    LastError.Message = strUpdateAcctPayDetails;
                    oCommand.CommandText = strUpdateAcctPayDetails;
                    try
                    {
                        oCommand.ExecuteNonQuery();
                    }
                    catch (Exception ex)
                    {
                        this.mLastError.Message = "Inserting into ACCT_PAY_DETAILS: " + ex.Message;
                        return false;
                    }
                }*/

                #endregion



                #region  ACCT_PAY_DETAILS SP CALL
                // REMOVE OLD  PAYMENT DETAILS 
                string InputXMLAcctPayDetails = "";
                if (this.bPaymentDetails)
                {
                    string strUpdateAcctPayDetails = "";
                    string strInsertAcctPayDetails = "";
                    
                    // INSERT NEW PAYMENT DETAILS 		
                    ArrayList alstUpdateAcctPayDetails = new ArrayList();

                    alstUpdateAcctPayDetails.Add("ACCT_ID = " + this.AcctID);
                    alstUpdateAcctPayDetails.Add("MEMBERSHIP_FEES = " + this.oPaymentDetails.MembershipFees);
                    alstUpdateAcctPayDetails.Add("MEMBER_RECEIPT_NUMBER = '" + this.oPaymentDetails.ReceiptNumber + "'");
                    if (oPaymentDetails.DepositAmount == 0)
                        alstUpdateAcctPayDetails.Add("DEPOSIT_AMOUNT = NULL");
                    else
                        alstUpdateAcctPayDetails.Add("DEPOSIT_AMOUNT = " + oPaymentDetails.DepositAmount);

                    alstUpdateAcctPayDetails.Add("DEPOSIT_RECEIPT_NUMBER = '" + this.oPaymentDetails.DepositReceiptNumber + "'");

                    alstUpdateAcctPayDetails.Add("CASH_CHEQUE_FLAG = '" + this.oPaymentDetails.PaymentMode + "'");

                    if (this.oPaymentDetails.CashAmount == -1)
                        alstUpdateAcctPayDetails.Add("CASH_VALUE = NULL");
                    else
                        alstUpdateAcctPayDetails.Add("CASH_VALUE = " + this.oPaymentDetails.CashAmount);

                    alstUpdateAcctPayDetails.Add("CHEQUE_NUMBER = '" + this.oPaymentDetails.ChequeNumber + "'");

                    if (this.oPaymentDetails.ChequeAmount == 0)
                        alstUpdateAcctPayDetails.Add("CHEQUE_VALUE = NULL");
                    else
                        alstUpdateAcctPayDetails.Add("CHEQUE_VALUE = " + this.oPaymentDetails.ChequeAmount);

                    alstUpdateAcctPayDetails.Add("BANK_NAME = '" + this.oPaymentDetails.BankName + "'");


                    if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                    {
                        InputXMLAcctPayDetails = this.ConvertArrayListToXML(alstUpdateAcctPayDetails);
                    }
                    else
                    {
                        System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
                        oCommand.Connection = this.mConnNSDL;
                        if (this.Transaction != null)
                            oCommand.Transaction = this.Transaction;

                        strUpdateAcctPayDetails = "DELETE FROM  ACCT_PAY_DETAILS WHERE ACCT_ID = '" + this.AcctID + "'";
                        oCommand.CommandText = strUpdateAcctPayDetails;
                        oCommand.ExecuteNonQuery();

                        strInsertAcctPayDetails = "INSERT INTO ACCT_PAY_DETAILS ("
                        + "ACCT_ID, MEMBERSHIP_FEES, MEMBER_RECEIPT_NUMBER,"
                        + "DEPOSIT_AMOUNT, DEPOSIT_RECEIPT_NUMBER, "
                        + "CASH_CHEQUE_FLAG, CASH_VALUE, "
                        + "CHEQUE_NUMBER, CHEQUE_VALUE,"
                        + "BANK_NAME)VALUES(";

                        count = alstUpdateAcctPayDetails.Count;
                        if (count != 0)
                        {
                            for (int i = 0; i <= count - 1; ++i)
                            {
                                strInsertAcctPayDetails += alstUpdateAcctPayDetails[i].ToString().Split('=').GetValue(1) + ",";
                            }
                            strInsertAcctPayDetails = strInsertAcctPayDetails.Substring(0, strInsertAcctPayDetails.Length - 1);
                            strInsertAcctPayDetails += ")";
                        }
                        oCommand.CommandText = strInsertAcctPayDetails;
                        try
                        {
                            oCommand.ExecuteNonQuery();
                        }
                        catch (Exception ex)
                        {
                            this.mLastError.Message = "Inserting into ACCT_PAY_DETAILS: " + ex.Message;
                            return false;
                        }
                    }
                }

                #endregion


                string InputXMLNomineeDetails = "";
                #region Insert NOMINE_REGISTER
                // NOMINEE 
                if (this.bFirstNominee || this.bSecondNominee || this.bThirdNominee)// && this.StatusCode != AccountManager.CAPTURED_AT_DPM)
                {
                    if (!AddNominee(sUserId, ref InputXMLNomineeDetails))
                    {
                        throw (new Exception());
                    }
                }
                #endregion

                #region delete nominee entry 

                if (this.NomineeGuardianIndicator == ""){
                    if (this.AcctOpenInsertModeSP.Trim().ToUpper() == "N"){
                    if (!DeleteNominee())
                    {
                        throw (new Exception());
                    }
                }
                }
                #endregion delete nominee entry

                #region Insert TMP_SIGNATORY_DETAILS 	
                string InputXMLSignatoryDetails ="";
                // SIGNATORY 
                if (this.bSignatories)
                {
                    if (!AddSignatory(ref InputXMLSignatoryDetails))
                    {
                        throw (new Exception());
                    }
                }
                retVal = true;
                #endregion

                

                #region Insert TMP_NSDL_POA_CLIENT_MAPPING 	
                // POA Details
                string InputXMLPOADetails = "";
                if (this.DPMVersion == "12.0")
                {
                    if (this.bPOADetails)
                    {
                        if (!AddPOADetails(sUserId,ref InputXMLPOADetails))
                        {
                            throw (new Exception());
                        }
                    }
                    retVal = true;
                }
                #endregion

                #region Insert TMP_COPARCENER_DETAILS
                string InputXMLCopercenerDetails = "";
                if (this.bCopercenerDetails)
                {
                    if (!AddCopercener(ref InputXMLCopercenerDetails))
                    {
                        throw (new Exception());
                    }
                }
                #endregion

                #region DPCLIENT_CBSCUSTOMERID_MAP
                /*
                string strCBS = "DELETE FROM DPCLIENT_CBSCUSTOMERID_MAP WHERE ACCT_ID = " + this.AcctID + ";";

                if (this.CustIdFirstHolder != "" || this.CustIdSecondHolder != "" || this.CustIdThirdHolder != "")
                {
                    strCBS += "INSERT INTO DPCLIENT_CBSCUSTOMERID_MAP VALUES (NULL,'" + this.AcctID + "','" +
                        this.CustIdFirstHolder + "','" + this.CustIdSecondHolder + "','" + this.CustIdThirdHolder + "');";
                }

                System.Data.SqlClient.SqlCommand oCommandCBS = new SqlCommand();
                oCommandCBS.Connection = this.mConnNSDL;
                if (this.Transaction != null)
                    oCommandCBS.Transaction = this.Transaction;
                oCommandCBS.CommandText = strCBS;
                try
                {
                    oCommandCBS.ExecuteNonQuery();
                }
                catch (Exception ex)
                {
                    this.mLastError.Message = "Inserting into DPCLIENT_CBSCUSTOMERID_MAP: " + ex.Message;
                    return false;
                }*/
                #endregion

                #region DPCLIENT_CBSCUSTOMERID_MAP SP call


                string InputXMLDpclientCbsCustomerIdMapDetails = "";
                string strInsertDpclientCbsCustomerIdMapDetails = "";

                ArrayList alstUpdateDpclientCbsCustomerIdMap = new ArrayList();
                if (this.CustIdFirstHolder != "" || this.CustIdSecondHolder != "" || this.CustIdThirdHolder != "")
                {
                    alstUpdateDpclientCbsCustomerIdMap.Add("CLIENT_ID = NULL");
                    alstUpdateDpclientCbsCustomerIdMap.Add("ACCT_ID = '" + this.AcctID + "'");
                    alstUpdateDpclientCbsCustomerIdMap.Add("FIRST_HOLDER_CUSTID = '" + this.CustIdFirstHolder + "'");
                    alstUpdateDpclientCbsCustomerIdMap.Add("SECOND_HOLDER_CUSTID = '" + this.CustIdSecondHolder + "'");
                    alstUpdateDpclientCbsCustomerIdMap.Add("THIRD_HOLDER_CUSTID = '" + this.CustIdThirdHolder + "'");




                    if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                    {
                        InputXMLDpclientCbsCustomerIdMapDetails = this.ConvertArrayListToXML(alstUpdateDpclientCbsCustomerIdMap);
                    }
                    else
                    {
                        string strCBS = "DELETE FROM DPCLIENT_CBSCUSTOMERID_MAP WHERE ACCT_ID = " + this.AcctID + ";";
                        System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
                        oCommand.Connection = this.mConnNSDL;
                        if (this.Transaction != null)
                            oCommand.Transaction = this.Transaction;
                        oCommand.CommandText = strCBS;
                        oCommand.ExecuteNonQuery();

                        if (this.CustIdFirstHolder != "" || this.CustIdSecondHolder != "" || this.CustIdThirdHolder != "")
                        {
                            strInsertDpclientCbsCustomerIdMapDetails = "INSERT INTO DPCLIENT_CBSCUSTOMERID_MAP VALUES (";


                            count = alstUpdateDpclientCbsCustomerIdMap.Count;
                            if (count != 0)
                            {
                                for (int i = 0; i <= count - 1; ++i)
                                {
                                    strInsertDpclientCbsCustomerIdMapDetails += alstUpdateDpclientCbsCustomerIdMap[i].ToString().Split('=').GetValue(1) + ",";
                                }
                                strInsertDpclientCbsCustomerIdMapDetails = strInsertDpclientCbsCustomerIdMapDetails.Substring(0, strInsertDpclientCbsCustomerIdMapDetails.Length - 1);
                                strInsertDpclientCbsCustomerIdMapDetails += ")";
                            }

                            oCommand.CommandText = strInsertDpclientCbsCustomerIdMapDetails;
                            try
                            {
                                oCommand.ExecuteNonQuery();
                            }
                            catch (Exception ex)
                            {
                                this.mLastError.Message = "Inserting into DPCLIENT_CBSCUSTOMERID_MAP: " + ex.Message;
                                return false;
                            }
                        }
                    }
                }
                #endregion
                string InputXMLDocumentInwardStatusChangeHistory = "";
                string InputXMLDocumentInwardRegister = "";

                if (IsInwardMandetory == "Y")
                {

                    #region Update DOCUMENT_INWARD_REGISTER
                    /*
                    string statusUpdate = "";
                    statusUpdate = "UPDATE DOCUMENT_INWARD_REGISTER SET STATUS = 1002,OPERATIONAL_STATUS=@OP_STATUS WHERE cast(INWARD_SR_NO as varchar(20)) = '" + this.mARN + "'";
                    try
                    {
                        SqlCommand oComm = new SqlCommand();
                        oComm.Connection = this.mConnNSDL;
                        if (this.Transaction != null)
                            oComm.Transaction = this.Transaction;

                        System.Data.SqlClient.SqlParameter oParam;
                        oParam = new System.Data.SqlClient.SqlParameter();
                        oParam.ParameterName = "@OP_STATUS";
                        oParam.SqlDbType = SqlDbType.Int;
                        if (this.mStatusCode == -1)
                        {
                            oParam.Value = 1001;
                        }
                        else
                        {
                            oParam.Value = this.mStatusCode;
                        }
                        oComm.Parameters.Add(oParam);

                        oComm.CommandText = statusUpdate;

                        oComm.ExecuteNonQuery();
                        retVal = true;
                    }
                    catch (Exception ex)
                    {
                        try
                        {
                            this.Transaction.Rollback();
                        }
                        catch { }
                        this.mLastError.Message = "Updating DOCUMENT_INWARD_REGISTER: " + Global.GetErrorMsg("ERR00050.2");
                        this.mLastError.Details = ex;
                        retVal = false;

                    }*/
                    #endregion

                    ArrayList alstUpdateDocumentInwardRegister = new ArrayList();
                    //int count = 0;                    
                    //alstUpdateDocumentInwardRegister.Add("INWARD_SR_NO = '" + this.mARN + "'");
                    if (this.mStatusCode == -1)
                    {
                        alstUpdateDocumentInwardRegister.Add("OPERATIONAL_STATUS = 1001");
                    }
                    else
                    {
                        alstUpdateDocumentInwardRegister.Add("OPERATIONAL_STATUS = " + this.mStatusCode);
                    }
                    alstUpdateDocumentInwardRegister.Add("INWARD_SR_NO = '"+this.mARN+"'");

                    #region Update DOCUMENT_INWARD_REGISTER should handle in SP

                    string statusUpdate = "";
                    count = alstUpdateDocumentInwardRegister.Count;
                    statusUpdate = "UPDATE DOCUMENT_INWARD_REGISTER SET STATUS = 1002";

                    if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                    {

                        InputXMLDocumentInwardRegister = this.ConvertArrayListToXML(alstUpdateDocumentInwardRegister);

                    }
                    /*
                    strUpdateBoClientMaster += "LAST_MODIFIED_ON = getdate()" + ",";
                    strUpdateBoClientMaster += "LAST_MODIFIED_BY = '" + sUserId + "'";*/
                    else
                    {
                        SqlCommand oComm = new SqlCommand();
                        oComm.Connection = this.mConnNSDL;
                        if (this.Transaction != null)
                            oComm.Transaction = this.Transaction;
                        for (int i = 0; i < count; ++i)
                        {
                            statusUpdate =
                                statusUpdate + alstUpdateDocumentInwardRegister[i] + ",";
                        }
                        statusUpdate = statusUpdate.Substring(0, statusUpdate.Length - 1);
                        statusUpdate += "WHERE cast(INWARD_SR_NO as varchar(20)) = '" + this.mARN + "'";

                        oComm.CommandText = statusUpdate;

                        try
                        {
                            oComm.ExecuteNonQuery();
                        }
                        catch (Exception ex)
                        {
                            try
                            {
                                this.Transaction.Rollback();
                            }
                            catch { }
                            this.mLastError.Message = "Updating DOCUMENT_INWARD_REGISTER: " + Global.GetErrorMsg("ERR00050.2");
                            this.mLastError.Details = ex;
                            retVal = false;
                        }

                    }
                    #endregion

                    #region Insert into DOCUMENT_INWARD_REGISTER History
                    /*
                    string strInward = "";
                    string strInwardId = "";
                    //strInwardId	=this.mARN;
                    strInward = "INSERT INTO DOCUMENT_INWARD_STATUS_CHANGE_HISTORY(LOCATION_ID,INWARD_SR_NO,STATUS_FROM,STATUS_TO,MODIFIED_BY,MODIFIED_ON,REMARKS)SELECT DIR.LOCATION_ID,cast(@INWARD_ID as varchar(20)),1001,1002,DIR.ENTRY_BY,getdate(),DIR.REMARK FROM DOCUMENT_INWARD_REGISTER DIR WHERE cast(INWARD_SR_NO as varchar(20)) = '" + this.mARN + "'";
                    try
                    {
                        SqlCommand oComm = new SqlCommand();
                        oComm.Connection = this.mConnNSDL;

                        if (this.Transaction != null)
                            oComm.Transaction = this.Transaction;
                        System.Data.SqlClient.SqlParameter oParam;

                        oParam = new System.Data.SqlClient.SqlParameter();
                        oParam.ParameterName = "@INWARD_ID";
                        oParam.SqlDbType = SqlDbType.VarChar;
                        oParam.Value = this.mARN;
                        oComm.Parameters.Add(oParam);

                        oComm.CommandText = strInward;
                        oComm.ExecuteNonQuery();
                        retVal = true;
                    }
                    catch (Exception ex)
                    {
                        try
                        {
                            this.Transaction.Rollback();
                        }
                        catch { }
                        this.mLastError.Message = "Inserting into DOCUMENT_INWARD_REGISTER: " + Global.GetErrorMsg("ERR00050.2");
                        this.mLastError.Details = ex;
                        retVal = false;

                    }*/
                    #endregion

                    #region DOCUMENT_INWARD_STATUS_CHANGE_HISTORY SP Call
                    string strInward = "";
                    string strInwardId = "";
                    
                    ArrayList alstUpdateDocumentInwardStatusChangeHst = new ArrayList();
                    count = alstUpdateDocumentInwardStatusChangeHst.Count;
                    alstUpdateDocumentInwardStatusChangeHst.Add("INWARD_SR_NO = '" + this.mARN + "'");
                    //strInwardId        =this.mARN;
                    strInward = "INSERT INTO DOCUMENT_INWARD_STATUS_CHANGE_HISTORY(LOCATION_ID,INWARD_SR_NO,STATUS_FROM,STATUS_TO,MODIFIED_BY,MODIFIED_ON,REMARKS)SELECT DIR.LOCATION_ID,";
                    if (count != 0)
                    {
                        for (int i = 0; i <= count - 1; ++i)
                        {
                            strInward += alstUpdateDocumentInwardStatusChangeHst[i].ToString().Split('=').GetValue(1) + ",";
                        }
                        strInward += "1001,1002,DIR.ENTRY_BY,getdate(),DIR.REMARK FROM DOCUMENT_INWARD_REGISTER DIR WHERE cast(INWARD_SR_NO as varchar(20)) = '" + this.mARN + "'";
                    }
                    try
                    {
                        SqlCommand oComm = new SqlCommand();
                        oComm.Connection = this.mConnNSDL;
                       
                        if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                        {
                            InputXMLDocumentInwardStatusChangeHistory = this.ConvertArrayListToXML(alstUpdateDocumentInwardStatusChangeHst);
                        }
                        else
                        {
                            if (this.Transaction != null)
                                oComm.Transaction = this.Transaction;
                            oComm.CommandText = strInward;
                            oComm.ExecuteNonQuery();
                            retVal = true;
                        }
                    }
                    catch (Exception ex)
                    {
                        try
                        {
                            this.Transaction.Rollback();
                        }
                        catch { }
                        this.mLastError.Message = "Inserting into DOCUMENT_INWARD_REGISTER: " + Global.GetErrorMsg("ERR00050.2");
                        this.mLastError.Details = ex;
                        retVal = false;
                    }
                    #endregion
                }

                    if (this.AcctOpenInsertModeSP.ToUpper() == "Y")
                    {
                        if(!this.AccOpenValidateData(InputXMLBoClientMaster, InputXMLBoClientMasterOtherDtl, InputXMLAcctCorrespondanceDetails, InputXMLAcctPayDetails, InputXMLNomineeDetails, InputXMLSignatoryDetails, InputXMLPOADetails, InputXMLCopercenerDetails, InputXMLDpclientCbsCustomerIdMapDetails,InputXMLDocumentInwardRegister,InputXMLDocumentInwardStatusChangeHistory,  ref retMsg, ref Acct_Id))
                        {
                        retVal = false;
                        }
                        else
                        {

                        retVal = true;
                    }
                    }
            }
            catch (Exception ex)
            {

                try
                {
                    this.Transaction.Rollback();
                }
                catch { }

                this.mLastError.Message += Global.GetErrorMsg("ERR00050.1");
                this.mLastError.Details = ex;//.Message + ex.StackTrace ;
                retVal = false;
            }
            return (retVal);

        }

        public bool AddPOADetails(string sUserId)
        {
            try
            {

                System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
                if (this.Transaction != null)
                    oCommand.Transaction = this.Transaction;

                // Remove old signatory  infornmation 
                oCommand.Connection = this.mConnNSDL;
                string strRemovePOADetails = "";
                strRemovePOADetails = "DELETE FROM TMP_NSDL_POA_CLIENT_MAPPING WHERE ACCT_ID  = '" + this.mAcctID + "'";
                oCommand.CommandText = strRemovePOADetails;
                oCommand.ExecuteNonQuery();

                oCommand.CommandText = "UPDATE KEY_VALUE WITH(ROWLOCK) SET VALUE = value WHERE [KEY] = 'POA_MAPPING_ID'";
                oCommand.Connection = this.mConnNSDL;
                oCommand.ExecuteNonQuery();

                int iMappingId;
                oCommand.CommandText = "SELECT VALUE FROM KEY_VALUE WHERE [KEY] = 'POA_MAPPING_ID'";

                iMappingId = System.Int32.Parse(oCommand.ExecuteScalar().ToString()) + 1;

                string strUpdatePOADetails = "";
                ArrayList alstUpdatePOADetails = new ArrayList();
                foreach (POA p in this.POADetails)
                {

                    oCommand.Parameters.Clear();
                    strUpdatePOADetails = "INSERT INTO TMP_NSDL_POA_CLIENT_MAPPING "
                        + "( MAPPING_ID,"
                        + "POA_ID,"
                        + "CLIENT_ID,"
                        + "POA_CREATION_DATE,"
                        + "POA_DEACTIVATION_DATE,"
                        + "HOLDER_INDICATOR,"
                        + "MAPPING_STATUS,"
                        + "POA_TYPE,"
                        + "CREATION_MODIFICATION,"
                        + "REMARKS,"
                        + "BO_STATUS,"
                        + "ENTRY_BY,"
                        + "ENTRY_ON,"
                        + "AUTH_BY,"
                        + "AUTH_ON,"
                        + "LAST_MODIFIED_BY,"
                        + "LAST_MODIFIED_ON,"
                        + "REJECTION_CODE,"
                        + "INSTRUCTION_NO,"
                        + "REJ_REASON_CODE,"
                        + "ACCT_ID"
                        + ")"
                        + "VALUES ("
                        + "@MAPPING_ID,"
                        + "@POA_ID,"
                        + "@CLIENT_ID,"
                        + "@POA_CREATION_DATE,"
                        + "@POA_DEACTIVATION_DATE,"
                        + "@HOLDER_INDICATOR,"
                        + "@MAPPING_STATUS,"
                        + "@POA_TYPE,"
                        + "@CREATION_MODIFICATION,"
                        + "@REMARKS,"
                        + "@BO_STATUS,"
                        + "@ENTRY_BY,"
                        + "@ENTRY_ON,"
                        + "@AUTH_BY,"
                        + "@AUTH_ON,"
                        + "@LAST_MODIFIED_BY,"
                        + "@LAST_MODIFIED_ON,"
                        + "@REJECTION_CODE,"
                        + "@INSTRUCTION_NO,"
                        + "@REJ_REASON_CODE,"
                        + "@ACCT_ID"
                        + ")";

                    System.Data.SqlClient.SqlParameter oParam;

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@MAPPING_ID";
                    oParam.SqlDbType = SqlDbType.Int;
                    oParam.Value = iMappingId;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@POA_ID";
                    oParam.SqlDbType = SqlDbType.Int;
                    oParam.Value = p.POAID;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@CLIENT_ID";
                    oParam.SqlDbType = SqlDbType.Int;
                    oParam.Value = System.DBNull.Value;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@POA_CREATION_DATE";
                    oParam.SqlDbType = SqlDbType.DateTime;
                    if (p.CreationDate != DateTime.MinValue)
                        oParam.Value = p.CreationDate;
                    else
                        oParam.Value = System.DBNull.Value;

                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@POA_DEACTIVATION_DATE";
                    oParam.SqlDbType = SqlDbType.DateTime;
                    if (p.DeactivationDate != DateTime.MinValue)
                        oParam.Value = p.DeactivationDate;
                    else
                        oParam.Value = System.DBNull.Value;


                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@HOLDER_INDICATOR";
                    oParam.SqlDbType = SqlDbType.Int;
                    oParam.Value = p.HolderIndicator;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@MAPPING_STATUS";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    oParam.Value = "A";
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@POA_TYPE";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    oParam.Value = p.POAType;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@CREATION_MODIFICATION";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    oParam.Value = "C";
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@REMARKS";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    oParam.Value = p.Remarks;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@BO_STATUS";
                    oParam.SqlDbType = SqlDbType.Int;
                    oParam.Value = 1001;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@ENTRY_BY";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    oParam.Value = "Demo";
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@ENTRY_ON";
                    oParam.SqlDbType = SqlDbType.DateTime;
                    oParam.Value = DateTime.Now;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@AUTH_BY";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    oParam.Value = System.DBNull.Value;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@AUTH_ON";
                    oParam.SqlDbType = SqlDbType.DateTime;
                    oParam.Value = System.DBNull.Value;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@LAST_MODIFIED_BY";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    oParam.Value = System.DBNull.Value;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@LAST_MODIFIED_ON";
                    oParam.SqlDbType = SqlDbType.DateTime;
                    oParam.Value = System.DBNull.Value;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@REJECTION_CODE";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    oParam.Value = System.DBNull.Value;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@INSTRUCTION_NO";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    oParam.Value = System.DBNull.Value;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@REJ_REASON_CODE";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    oParam.Value = System.DBNull.Value;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@ACCT_ID";
                    oParam.SqlDbType = SqlDbType.Int;
                    oParam.Value = this.mAcctID;
                    oCommand.Parameters.Add(oParam);


                    oCommand.CommandText = strUpdatePOADetails;

                    //inserts  signatory 
                    oCommand.ExecuteNonQuery();

                    iMappingId = iMappingId + 1;
                }

                oCommand.CommandText = "UPDATE KEY_VALUE SET  VALUE = " + (iMappingId) + " WHERE [KEY] LIKE 'POA_MAPPING_ID'";
                oCommand.ExecuteNonQuery();


                return (true);
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In function AddPOADetails:" + ex.Message;
                this.mLastError.Details = ex;
                try
                {
                    this.Transaction.Rollback();
                }
                catch { }
                return false;
            }
        }

        public bool AddPOADetails(string sUserId, ref string InputXMLPOADetails)
        {
            int count;
            int iMappingId = 0;
            InputXMLPOADetails = "<?xml version='1.0' encoding='UTF-8'?><ACCOPEN>";
            try
            {
                System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();

                if (this.Transaction != null)
                    oCommand.Transaction = this.Transaction;

                // Remove old signatory  infornmation 
                oCommand.Connection = this.mConnNSDL;
                string strRemovePOADetails = "";
                if (this.AcctOpenInsertModeSP.ToString().Trim() != "Y")
                {
                    strRemovePOADetails = "DELETE FROM TMP_NSDL_POA_CLIENT_MAPPING WHERE ACCT_ID  = '" + this.mAcctID + "'";
                    oCommand.CommandText = strRemovePOADetails;
                    oCommand.ExecuteNonQuery();

                    oCommand.CommandText = "UPDATE KEY_VALUE WITH(ROWLOCK) SET VALUE = value WHERE [KEY] = 'POA_MAPPING_ID'";
                    oCommand.Connection = this.mConnNSDL;
                    oCommand.ExecuteNonQuery();

                    oCommand.CommandText = "SELECT VALUE FROM KEY_VALUE WHERE [KEY] = 'POA_MAPPING_ID'";

                    iMappingId = System.Int32.Parse(oCommand.ExecuteScalar().ToString()) + 1;

                }

                

                string strUpdatePOADetails = "";
                ArrayList alstUpdatePOADetails = new ArrayList();
                foreach (POA p in this.POADetails)
                {
                    if (this.AcctOpenInsertModeSP.ToString().Trim() != "Y")
                    {
                        alstUpdatePOADetails.Add("MAPPING_ID = " + iMappingId);
                    }      
                    alstUpdatePOADetails.Add("POA_ID = " + p.POAID);
                    alstUpdatePOADetails.Add("CLIENT_ID = NULL");
                    
                    if (p.CreationDate != DateTime.MinValue)
                        alstUpdatePOADetails.Add("POA_CREATION_DATE = '" + p.CreationDate.ToString("yyyy-MM-dd") + "'");
                    else
                        alstUpdatePOADetails.Add("POA_CREATION_DATE = NULL");

                    if (p.DeactivationDate != DateTime.MinValue)
                        alstUpdatePOADetails.Add("POA_DEACTIVATION_DATE = '" + p.DeactivationDate.ToString("yyyy-MM-dd") + "'");
                    else
                        alstUpdatePOADetails.Add("POA_DEACTIVATION_DATE = NULL");

                    alstUpdatePOADetails.Add("HOLDER_INDICATOR = " + p.HolderIndicator);
                    alstUpdatePOADetails.Add("MAPPING_STATUS = 'A'");
                    alstUpdatePOADetails.Add("POA_TYPE = '" + p.POAType + "'");
                    alstUpdatePOADetails.Add("CREATION_MODIFICATION = 'C'");
                    alstUpdatePOADetails.Add("REMARKS = '" + p.Remarks + "'");
                    alstUpdatePOADetails.Add("BO_STATUS = 1001");
                    alstUpdatePOADetails.Add("ENTRY_BY = 'Demo'");
                    alstUpdatePOADetails.Add("ENTRY_ON = '" + DateTime.Now.ToString("yyyy-MM-dd") + "'");
                    alstUpdatePOADetails.Add("AUTH_BY = NULL");
                    alstUpdatePOADetails.Add("AUTH_ON = NULL");
                    alstUpdatePOADetails.Add("LAST_MODIFIED_BY = NULL");
                    alstUpdatePOADetails.Add("LAST_MODIFIED_ON = NULL");
                    alstUpdatePOADetails.Add("REJECTION_CODE = NULL");
                    alstUpdatePOADetails.Add("INSTRUCTION_NO = NULL");
                    alstUpdatePOADetails.Add("REJ_REASON_CODE = NULL");
                    alstUpdatePOADetails.Add("ACCT_ID = " + this.mAcctID);

                    oCommand.Parameters.Clear();

                    if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                    {
                        InputXMLPOADetails += this.ConvertArrayListToXMLForDynamicControls(alstUpdatePOADetails);
                        alstUpdatePOADetails.Clear();
                    }
                    else
                    {
                        strUpdatePOADetails = "INSERT INTO TMP_NSDL_POA_CLIENT_MAPPING ( ";
                        if (this.AcctOpenInsertModeSP.ToString().Trim() != "Y")
                        {
                            strUpdatePOADetails += "MAPPING_ID,";
                        }

                        strUpdatePOADetails += "POA_ID,"
                        + "CLIENT_ID,"
                        + "POA_CREATION_DATE,"
                        + "POA_DEACTIVATION_DATE,"
                        + "HOLDER_INDICATOR,"
                        + "MAPPING_STATUS,"
                        + "POA_TYPE,"
                        + "CREATION_MODIFICATION,"
                        + "REMARKS,"
                        + "BO_STATUS,"
                        + "ENTRY_BY,"
                        + "ENTRY_ON,"
                        + "AUTH_BY,"
                        + "AUTH_ON,"
                        + "LAST_MODIFIED_BY,"
                        + "LAST_MODIFIED_ON,"
                        + "REJECTION_CODE,"
                        + "INSTRUCTION_NO,"
                        + "REJ_REASON_CODE,"
                        + "ACCT_ID"
                        + ")"
                        + "VALUES (";
                        count = alstUpdatePOADetails.Count;
                        if (count != 0)
                        {
                            for (int i = 0; i <= count - 1; ++i)
                            {
                                strUpdatePOADetails += alstUpdatePOADetails[i].ToString().Split('=').GetValue(1) + ",";
                            }
                            strUpdatePOADetails = strUpdatePOADetails.Substring(0, strUpdatePOADetails.Length - 1);
                            strUpdatePOADetails += ")";
                        }
                        oCommand.CommandText = strUpdatePOADetails;
                        try
                        {
                            oCommand.ExecuteNonQuery();
                            alstUpdatePOADetails.Clear();
                        }
                        catch (Exception ex)
                        {
                            this.mLastError.Message = "Inserting into TMP_NSDL_POA_CLIENT_MAPPING: " + ex.Message;
                            return false;
                        }
                    }

                    //inserts  signatory 
                    //oCommand.ExecuteNonQuery();
                    if (this.AcctOpenInsertModeSP.ToString().Trim() != "Y")
                    {
                        iMappingId = iMappingId + 1;
                    }
                }
                if (this.AcctOpenInsertModeSP.ToString().Trim() != "Y")
                {
                    oCommand.CommandText = "UPDATE KEY_VALUE SET  VALUE = " + (iMappingId) + " WHERE [KEY] LIKE 'POA_MAPPING_ID'";
                    oCommand.ExecuteNonQuery();
                }
                InputXMLPOADetails += "</ACCOPEN>";

                return (true);
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In function AddPOADetails:" + ex.Message;
                this.mLastError.Details = ex;
                try
                {
                    this.Transaction.Rollback();
                }
                catch { }
                return false;
            }
        }

        public bool AddCopercener(ref string InputXMLCopercenerDetails)
        {
            
            int count;
            InputXMLCopercenerDetails = "<?xml version='1.0' encoding='UTF-8'?><ACCOPEN>";
            try
            {

                System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
                if (this.Transaction != null)
                    oCommand.Transaction = this.Transaction;

                // Remove old signatory  infornmation

                string strUpdateCopercenerDetails = "";
                ArrayList alstUpdateCopercenerDetails = new ArrayList();

                foreach (eDPBOS.NSDL.Components.Coparcener c in this.mCopercenerDetails)
                {
                    alstUpdateCopercenerDetails.Add("ACCT_ID = " + c.AcctId);
                    if (c.CoparcenerName != "" && c.CoparcenerName != null)
                    {
                        alstUpdateCopercenerDetails.Add("COPARCENER_MEMBER_NAME = '" + c.CoparcenerName + "'");
                    }
                    else
                    {
                        alstUpdateCopercenerDetails.Add("COPARCENER_MEMBER_NAME = NULL");
                    }

                    alstUpdateCopercenerDetails.Add("GENDER = " + c.Gender);
                    if (c.DOB != DateTime.MinValue)
                        alstUpdateCopercenerDetails.Add("DOB = '" + c.DOB.ToString("yyyy-MM-dd") + "'");
                    else
                        alstUpdateCopercenerDetails.Add("DOB = NULL");

                    if (c.RelationWithKarta != "" && c.RelationWithKarta != null)
                    {
                        alstUpdateCopercenerDetails.Add("RELATION_WITH_KARTA = '" + c.RelationWithKarta + "'");
                    }
                    else
                    {
                        alstUpdateCopercenerDetails.Add("RELATION_WITH_KARTA = NULL");
                    }

                    alstUpdateCopercenerDetails.Add("IF_COPARCENER_MEMBER = " + c.CoparorMember);

                    //oCommand.Parameters.Clear();


                    if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                    {

                        InputXMLCopercenerDetails += this.ConvertArrayListToXMLForDynamicControls(alstUpdateCopercenerDetails);

                    }
                    else
                    {
                        oCommand.Connection = this.mConnNSDL;
                        string strRemoveSignatories = "";
                        strRemoveSignatories = "DELETE FROM TMP_COPARCENER_DETAILS WHERE ACCT_ID  = '" + this.mAcctID + "'";
                        oCommand.CommandText = strRemoveSignatories;
                        oCommand.ExecuteNonQuery();

                        strUpdateCopercenerDetails = "INSERT INTO TMP_COPARCENER_DETAILS "
                        + "( ACCT_ID,"
                        + "COPARCENER_MEMBER_NAME,"
                        + "GENDER,"
                        + "DOB,"
                        + "RELATION_WITH_KARTA,"
                        + "IF_COPARCENER_MEMBER"
                        + ")"
                        + "VALUES (";
                        count = alstUpdateCopercenerDetails.Count;
                        if (count != 0)
                        {
                            for (int i = 0; i <= count - 1; ++i)
                            {
                                strUpdateCopercenerDetails += alstUpdateCopercenerDetails[i].ToString().Split('=').GetValue(1) + ",";
                            }
                            strUpdateCopercenerDetails = strUpdateCopercenerDetails.Substring(0, strUpdateCopercenerDetails.Length - 1);
                            strUpdateCopercenerDetails += ")";
                        }
                        oCommand.CommandText = strUpdateCopercenerDetails;
                        try
                        {
                            oCommand.ExecuteNonQuery();
                        }
                        catch (Exception ex)
                        {
                            this.mLastError.Message = "Inserting into TMP_COPARCENER_DETAILS: " + ex.Message;
                            return false;
                        }
                    }

                }
                InputXMLCopercenerDetails += "</ACCOPEN>";
                return (true);
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In function AddCopercener:" + ex.Message;
                this.mLastError.Details = ex;
                try
                {
                    this.Transaction.Rollback();
                }
                catch { }
                return false;
            }
        }
        public bool AddSignatory()
        {
            try
            {

                System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
                if (this.Transaction != null)
                    oCommand.Transaction = this.Transaction;

                // Remove old signatory  infornmation 
                oCommand.Connection = this.mConnNSDL;
                string strRemoveSignatories = "";
                strRemoveSignatories = "DELETE FROM TMP_SIGNATORY_DETAILS WHERE ACCT_ID  = '" + this.mAcctID + "'";
                oCommand.CommandText = strRemoveSignatories;
                oCommand.ExecuteNonQuery();

                string strUpdateSignatoryDetails = "";
                ArrayList alstUpdateSignatoryDetails = new ArrayList();
                foreach (Signatory s in this.mSignatories)
                {
                    strUpdateSignatoryDetails = "INSERT INTO TMP_SIGNATORY_DETAILS "
                        + "( ACCT_ID,"
                        + "SIGNATORY_NO,"
                        + "SIGNATORY_INDICATOR,"
                        + "SIGNATORY_NAME,"
                        + "REFERENCE,"
                        + "SIGNATORY_ID"
                        + ")"
                        + "VALUES ('"
                        + s.AcctId + "',"
                        + s.Number + ","
                        + s.Indicator + ",'"
                        + s.Name.Replace("'", "''") + "','"
                        + s.Reference + "',"
                        + (s.SignatoryId != -1 ? s.SignatoryId.ToString() : "null")
                        + "  )";

                    oCommand.CommandText = strUpdateSignatoryDetails;

                    //inserts  signatory 
                    oCommand.ExecuteNonQuery();
                }

                return (true);
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In function AddSignatory:" + ex.Message;
                this.mLastError.Details = ex;
                try
                {
                    this.Transaction.Rollback();
                }
                catch { }
                return false;
            }
        }

        public bool AddSignatory(ref string InputXMLSignatoryDetails)
        {
            ArrayList arr1 = new ArrayList();
            InputXMLSignatoryDetails = "<?xml version='1.0' encoding='UTF-8'?><ACCOPEN>";

            try
            {
                //string InputXMLSignatoryDetails = "";
                int count;
                System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
                if (this.Transaction != null)
                    oCommand.Transaction = this.Transaction;

                // Remove old signatory  infornmation 

                string strUpdateSignatoryDetails = "";
                ArrayList alstUpdateSignatoryDetails = new ArrayList();
                if (this.AcctOpenInsertModeSP.ToString().Trim() != "Y")
                {
                    oCommand.Connection = this.mConnNSDL;
                    string strRemoveSignatories = "";
                    strRemoveSignatories = "DELETE FROM TMP_SIGNATORY_DETAILS WHERE ACCT_ID  = '" + this.mAcctID + "'";
                    oCommand.CommandText = strRemoveSignatories;
                    oCommand.ExecuteNonQuery();
                }

                foreach (Signatory s in this.mSignatories)
                {
                    alstUpdateSignatoryDetails.Add("ACCT_ID = '" + s.AcctId + "' ");
                    alstUpdateSignatoryDetails.Add("SIGNATORY_NO = " + s.Number);
                    alstUpdateSignatoryDetails.Add("SIGNATORY_INDICATOR = " + s.Indicator);
                    alstUpdateSignatoryDetails.Add("SIGNATORY_NAME = '" + s.Name.Replace("'", "''") + "'");
                    alstUpdateSignatoryDetails.Add("REFERENCE = '" + s.Reference + "'");
                    if (s.SignatoryId != -1)
                        alstUpdateSignatoryDetails.Add("SIGNATORY_ID =  '" + s.SignatoryId.ToString() + "'");
                    else
                        alstUpdateSignatoryDetails.Add("SIGNATORY_ID =  NULL");


                    if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                    {
                        InputXMLSignatoryDetails += this.ConvertArrayListToXMLForDynamicControls(alstUpdateSignatoryDetails);
                        alstUpdateSignatoryDetails.Clear();
                    }
                    else
                    {
                        strUpdateSignatoryDetails = "INSERT INTO TMP_SIGNATORY_DETAILS "
                        + "( ACCT_ID,"
                        + "SIGNATORY_NO,"
                        + "SIGNATORY_INDICATOR,"
                        + "SIGNATORY_NAME,"
                        + "REFERENCE,"
                        + "SIGNATORY_ID"
                        + ")"
                        + "VALUES (";
                        count = alstUpdateSignatoryDetails.Count;
                        if (count != 0)
                        {
                            for (int i = 0; i <= count - 1; ++i)
                            {
                                strUpdateSignatoryDetails += alstUpdateSignatoryDetails[i].ToString().Split('=').GetValue(1) + ",";
                            }
                            strUpdateSignatoryDetails = strUpdateSignatoryDetails.Substring(0, strUpdateSignatoryDetails.Length - 1);
                            strUpdateSignatoryDetails += ")";
                        }
                        oCommand.CommandText = strUpdateSignatoryDetails;
                        try
                        {
                            oCommand.ExecuteNonQuery();
                        }
                        catch (Exception ex)
                        {
                            this.mLastError.Message = "Inserting into TMP_SIGNATORY_DETAILS: " + ex.Message;
                            return false;
                        }
                        alstUpdateSignatoryDetails.Clear();
                    }
                }
                InputXMLSignatoryDetails += "</ACCOPEN>";
                return (true);
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In function AddSignatory:" + ex.Message;
                this.mLastError.Details = ex;
                try
                {
                    this.Transaction.Rollback();
                }
                catch { }
                return false;
            }
        }

        public bool AddCopercener()
        {
            try
            {

                System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
                if (this.Transaction != null)
                    oCommand.Transaction = this.Transaction;

                // Remove old signatory  infornmation 
                oCommand.Connection = this.mConnNSDL;
                string strRemoveSignatories = "";
                strRemoveSignatories = "DELETE FROM TMP_COPARCENER_DETAILS WHERE ACCT_ID  = '" + this.mAcctID + "'";
                oCommand.CommandText = strRemoveSignatories;
                oCommand.ExecuteNonQuery();

                string strUpdateCopercenerDetails = "";
                ArrayList alstUpdateSignatoryDetails = new ArrayList();

                foreach (eDPBOS.NSDL.Components.Coparcener c in this.mCopercenerDetails)
                {

                    oCommand.Parameters.Clear();
                    strUpdateCopercenerDetails = "INSERT INTO TMP_COPARCENER_DETAILS "
                        + "( ACCT_ID,"
                        + "COPARCENER_MEMBER_NAME,"
                        + "GENDER,"
                        + "DOB,"
                        + "RELATION_WITH_KARTA,"
                        + "IF_COPARCENER_MEMBER"
                        + ")"
                        + "VALUES ("
                        + "@ACCT_ID,"
                        + "@COPARCENER_MEMBER_NAME,"
                        + "@GENDER,"
                        + "@DOB,"
                        + "@RELATION_WITH_KARTA,"
                        + "@IF_COPARCENER_MEMBER"
                        + ")";

                    System.Data.SqlClient.SqlParameter oParam;

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@ACCT_ID";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    oParam.Value = c.AcctId;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@COPARCENER_MEMBER_NAME";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    if (c.CoparcenerName != "" && c.CoparcenerName != null)
                    {
                        oParam.Value = c.CoparcenerName;
                    }
                    else
                    {
                        oParam.Value = System.DBNull.Value;
                    }
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@GENDER";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    oParam.Value = c.Gender;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@DOB";
                    oParam.SqlDbType = SqlDbType.DateTime;
                    if (c.DOB != DateTime.MinValue)
                        oParam.Value = c.DOB;
                    else
                        oParam.Value = System.DBNull.Value;
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@RELATION_WITH_KARTA";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    //oParam.Value = c.RelationWithKarta;
                    if (c.RelationWithKarta != "" && c.RelationWithKarta != null)
                    {
                        oParam.Value = c.RelationWithKarta;
                    }
                    else
                    {
                        oParam.Value = System.DBNull.Value;
                    }
                    oCommand.Parameters.Add(oParam);

                    oParam = new System.Data.SqlClient.SqlParameter();
                    oParam.ParameterName = "@IF_COPARCENER_MEMBER";
                    oParam.SqlDbType = SqlDbType.VarChar;
                    oParam.Value = c.CoparorMember;
                    oCommand.Parameters.Add(oParam);

                    oCommand.CommandText = strUpdateCopercenerDetails;

                    //inserts  Copercener 
                    oCommand.ExecuteNonQuery();
                }



                return (true);
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In function AddCopercener:" + ex.Message;
                this.mLastError.Details = ex;
                try
                {
                    this.Transaction.Rollback();
                }
                catch { }
                return false;
            }
        }
        public bool CancelNominee(string sUserId)
        {
            bool retVal = false;
            this.mLastError = null;
            try
            {
                System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
                if (this.Transaction != null)
                    oCommand.Transaction = this.Transaction;
                // cancel existing nominee
                string strCancelNominee;
                eDPBOS.DPInfo oDPInfo;
                eDPBOS.UserManager oUserManager = new UserManager();
                oUserManager.dataConnectionNSDL = this.mConn;
                oUserManager.Initialize();
                oDPInfo = oUserManager.GetDPDetails();
                System.Data.SqlClient.SqlParameter oParam;
                System.Data.SqlClient.SqlParameter oParamDate;
                oParam = new System.Data.SqlClient.SqlParameter();
                oParamDate = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@IS_CANCELED";
                oParam.SqlDbType = SqlDbType.Char;
                oParam.Value = 'Y';
                oParamDate.ParameterName = "@CANCELED_ON";
                oParamDate.SqlDbType = SqlDbType.DateTime;
                oParamDate.Value = oDPInfo.NSDLBusinessDate;


                oCommand.Parameters.Add(oParam);
                oCommand.Parameters.Add(oParamDate);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ACCT_ID";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Value = this.mAcctID;
                oCommand.Parameters.Add(oParam);

                strCancelNominee = "UPDATE NOMINEE_REGISTER SET IS_CANCELED = @IS_CANCELED,CANCELED_ON=@CANCELED_ON WHERE ACCT_ID = @ACCT_ID ";
                oCommand.CommandText = strCancelNominee;
                oCommand.Connection = this.mConnNSDL;
                oCommand.ExecuteNonQuery();
                retVal = true;
            }
            catch (Exception ex)
            {

                try
                {
                    this.Transaction.Rollback();
                }
                catch { }


                this.mLastError.Message = "In function CancelNominee:" + Global.GetErrorMsg("ERR00050.2");
                this.mLastError.Details = ex;
                retVal = false;
            }
            return (retVal);

        }

        public bool setNewNominee(string sUserId)
        {
            bool retVal = false;
            this.mLastError = null;
            string db = "";
            try
            {

                System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
                if (this.Transaction != null)
                    oCommand.Transaction = this.Transaction;
                oCommand.Connection = this.mConnNSDL;

                oCommand.CommandText = "UPDATE KEY_VALUE WITH(ROWLOCK) SET VALUE = value WHERE [KEY] = 'NOMINEE_REG_NO'";
                oCommand.Connection = this.mConnNSDL;
                oCommand.ExecuteNonQuery();

                char Minor;

                if (this.FirstNominee.IsMinor)
                    Minor = 'Y';
                else
                    Minor = 'N';
                // get Nominee Registration number 

                int nomineeRegNumber;
                oCommand.CommandText = "SELECT VALUE FROM KEY_VALUE WHERE [KEY] = 'NOMINEE_REG_NO'";

                nomineeRegNumber = System.Int32.Parse(oCommand.ExecuteScalar().ToString()) + 1;
                string minorDOB = "";
                if (this.bFirstNominee)
                {
                    if (this.mFirstNominee.Date == DateTime.MinValue)
                        minorDOB = "null";
                    else
                        minorDOB = "'" + this.mFirstNominee.Date.ToString("yyyy-MM-dd") + "'";
                }



                string strBoCLientUpdate = "UPDATE  BO_CLIENT_MASTER_OTHER_DETAILS " +
                    "SET NOMINEE_GUARDIAN_INDICATOR= 'N'" +
                    ",NOMINEE_GUARDIAN_NAME= @NAME" +
                    ",NOMINEE_GUARDIAN_ADDRESS_1=@ADDRESS1" +
                    ",NOMINEE_GUARDIAN_ADDRESS_2=@ADDRESS2" +
                    ",NOMINEE_GUARDIAN_ADDRESS_3=@ADDRESS3" +
                    ",NOMINEE_GUARDIAN_ADDRESS_4=@ADDRESS4" +
                    ",NOMINEE_GUARDIAN_COUNTRY=@COUNTRY" +
                    ",NOMINEE_GUARDIAN_PIN=@PIN" +
                    ",MINOR_NOMINEE_GUARDIAN_NAME=@MnrNomGrdName" +
                    ",MINOR_NOMINEE_GUARDIAN_ADDR1=@MnrNomGrdAdd1" +
                    ",MINOR_NOMINEE_GUARDIAN_ADDR2=@MnrNomGrdAdd2" +
                    ",MINOR_NOMINEE_GUARDIAN_ADDR3=@MnrNomGrdAdd3" +
                    ",MINOR_NOMINEE_GUARDIAN_ADDR4=@MnrNomGrdAdd4" +
                    ",MINOR_NOMINEE_GUARDIAN_COUNTRY=@MnrNomGrdCountry" +
                    ",MINOR_NOMINEE_GUARDIAN_PIN=@MnrNomGrdPin" +
                    " FROM BO_CLIENT_MASTER_OTHER_DETAILS WHERE ACCT_ID = @ACCT_ID";

                oCommand.CommandText = "INSERT INTO NOMINEE_REGISTER "
                    + "("
                    + " NOMINEE_REG_NO ,ACCT_ID, "
                    + "CLIENT_ID,NAME,"
                    + "ADDRESS1,	ADDRESS2,"
                    + "	ADDRESS3,ADDRESS4,"
                    + "	PIN,RELATIONSHIP_CODE,"
                    + "	IS_MINOR,DOB,"
                    + "	REGISTRATION_DT,IS_CANCELED,"
                    + "	MINOR_NOMINEE_GUARDIAN_NAME,"
                    + "	MINOR_NOMINEE_GUARDIAN_ADDR1,"
                    + "	MINOR_NOMINEE_GUARDIAN_ADDR2,"
                    + "	MINOR_NOMINEE_GUARDIAN_ADDR3,"
                    + "	MINOR_NOMINEE_GUARDIAN_ADDR4,"
                    + "	MINOR_NOMINEE_GUARDIAN_PIN"
                      + "	)"
                    + " VALUES ( @NOMINEE_REG_NO ,@ACCT_ID, "
                    + "@CLIENT_ID, @NAME,"
                    + "@ADDRESS1,	@ADDRESS2,"
                    + "@ADDRESS3,@ADDRESS4,"
                    + "@PIN,@RELATIONSHIP_CODE,"
                    + "@IS_MINOR,	@DOB,"
                    + "@REGISTRATION_DT,@IS_CANCELED,"
                    + "@ENTRY_BY,@ENTRY_ON,@MnrNomGrdName,@MnrNomGrdAdd1,@MnrNomGrdAdd2,@MnrNomGrdAdd3,@MnrNomGrdAdd4,@MnrNomGrdPin)";

                System.Data.SqlClient.SqlParameter oParam;

                //1 NOMINEE_REG_NO
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NOMINEE_REG_NO";
                oParam.SqlDbType = SqlDbType.Char;
                oParam.Value = nomineeRegNumber;
                oCommand.Parameters.Add(oParam);
                db += "4";


                //2 ACCT_ID

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ACCT_ID";
                oParam.Size = 14;
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Value = this.mAcctID;
                oCommand.Parameters.Add(oParam);

                db += "5";
                //3+	"CLIENT_ID
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@CLIENT_ID";
                oParam.SqlDbType = SqlDbType.Int;
                oParam.Value = System.DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //NAME				 

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NAME";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Value = this.mFirstNominee.Name;
                oCommand.Parameters.Add(oParam);

                //5 +	"ADDRESS1
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ADDRESS1";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Value = this.mFirstNominee.Address1;
                oCommand.Parameters.Add(oParam);

                //6 ,	ADDRESS2,"

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ADDRESS2";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Value = this.mFirstNominee.Address2;
                oCommand.Parameters.Add(oParam);

                //7 +"	ADDRESS3

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ADDRESS3";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Value = this.mFirstNominee.Address3;
                oCommand.Parameters.Add(oParam);

                //8  ,ADDRESS4,"
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ADDRESS4";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Value = this.mFirstNominee.Address4;
                oCommand.Parameters.Add(oParam);

                //Country For Other Details
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@COUNTRY";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Value = this.mFirstNominee.Country;
                oCommand.Parameters.Add(oParam);


                db += "5.2";


                //9 +"	PIN
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@PIN";
                oParam.SqlDbType = SqlDbType.Int;
                oParam.Value = System.Int32.Parse(this.mFirstNominee.ZIP);
                oCommand.Parameters.Add(oParam);


                //10 +"	IS_MINOR
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@IS_MINOR";
                oParam.SqlDbType = SqlDbType.Char;
                if (this.mFirstNominee.IsMinor)
                    oParam.Value = 'Y';
                else
                    oParam.Value = 'N';
                oCommand.Parameters.Add(oParam);
                db += "6";
                //11 ,	DOB,"			 
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@DOB";
                oParam.SqlDbType = SqlDbType.DateTime;
                if (this.mFirstNominee.Date == DateTime.MinValue)
                    oParam.Value = System.DBNull.Value;
                else
                    oParam.Value = this.mFirstNominee.Date;
                oCommand.Parameters.Add(oParam);

                //12 +"	REGISTRATION_DT
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@REGISTRATION_DT";
                oParam.SqlDbType = SqlDbType.DateTime;
                oParam.Value = DateTime.Now;
                oCommand.Parameters.Add(oParam);



                //13 ,IS_CANCELED,"		 
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@IS_CANCELED";
                oParam.SqlDbType = SqlDbType.Char;
                oParam.Value = 'N';
                oCommand.Parameters.Add(oParam);

                db += "*7";



                //14 	ENTRY_BY
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ENTRY_BY";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Value = sUserId;
                oCommand.Parameters.Add(oParam);

                db += "8";

                //15  ENTRY_ON
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ENTRY_ON";
                oParam.SqlDbType = SqlDbType.DateTime;
                oParam.Value = DateTime.Now;
                oCommand.Parameters.Add(oParam);

                db += "9";

                //16 RELATIONSHIP_CODE			 
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@RELATIONSHIP_CODE";
                oParam.SqlDbType = SqlDbType.SmallInt;
                oParam.Value = this.mFirstNominee.RelationShip;
                oCommand.Parameters.Add(oParam);

                oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdName", SqlDbType.VarChar, 45));
                oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdAdd1", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdAdd2", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdAdd3", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdAdd4", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdCountry", SqlDbType.VarChar, 7));
                oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdPin", SqlDbType.VarChar, 7));

                if (this.mFirstNominee.MinorNomineeGuardianName != null)
                    oCommand.Parameters["@MnrNomGrdName"].Value = this.mFirstNominee.MinorNomineeGuardianName.ToString();
                else
                    oCommand.Parameters["@MnrNomGrdName"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianAddress1 != null)
                    oCommand.Parameters["@MnrNomGrdAdd1"].Value = this.mFirstNominee.MinorNomineeGuardianAddress1.ToString();
                else
                    oCommand.Parameters["@MnrNomGrdAdd1"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianAddress2 != null)
                    oCommand.Parameters["@MnrNomGrdAdd2"].Value = this.mFirstNominee.MinorNomineeGuardianAddress2.ToString();
                else
                    oCommand.Parameters["@MnrNomGrdAdd2"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianAddress3 != null)
                    oCommand.Parameters["@MnrNomGrdAdd3"].Value = this.mFirstNominee.MinorNomineeGuardianAddress3.ToString();
                else
                    oCommand.Parameters["@MnrNomGrdAdd3"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianAddress4 != null)
                    oCommand.Parameters["@MnrNomGrdAdd4"].Value = this.mFirstNominee.MinorNomineeGuardianAddress4.ToString();
                else
                    oCommand.Parameters["@MnrNomGrdAdd4"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianCountry != null)
                    oCommand.Parameters["@MnrNomGrdCountry"].Value = this.mFirstNominee.MinorNomineeGuardianCountry.ToString();
                else
                    oCommand.Parameters["@MnrNomGrdCountry"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianPin != null)
                    oCommand.Parameters["@MnrNomGrdPin"].Value = this.mFirstNominee.MinorNomineeGuardianPin.ToString();
                else
                    oCommand.Parameters["@MnrNomGrdPin"].Value = DBNull.Value;

                oCommand.ExecuteNonQuery();

                // --- 
                oCommand.CommandText = strBoCLientUpdate;
                oCommand.ExecuteNonQuery();

                //update key_value 
                oCommand.CommandText = "UPDATE KEY_VALUE SET  VALUE = " + (nomineeRegNumber + 1) + " WHERE [KEY] LIKE 'NOMINEE_REG_NO'";
                oCommand.ExecuteNonQuery();

                retVal = true;
            }
            catch (Exception ex)
            {
                try
                {
                    this.Transaction.Rollback();
                }
                catch { }
                this.mLastError.Message = "In function setNewNominee:" + Global.GetErrorMsg("ERR00050.2.1");
                this.mLastError.Details = ex;
                retVal = false;
            }
            return (retVal);
        }

        public bool AddNominee(string sUserId)
        {
            bool retVal = false;
            this.mLastError = null;
            try
            {
                System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
                if (this.Transaction != null)
                    oCommand.Transaction = this.Transaction;
                // remove all nominees 
                string strRemovAllNominees;

                oCommand.CommandText = "UPDATE KEY_VALUE WITH(ROWLOCK) SET VALUE = value WHERE [KEY] = 'NOMINEE_REG_NO'";
                oCommand.Connection = this.mConnNSDL;
                oCommand.ExecuteNonQuery();

                int nomineeRegNumber = 0;
                bool isNewNominee = false;
                oCommand.CommandText = "SELECT isnull(NOMINEE_REG_NO,0) FROM  TMP_NOMINEE_REGISTER WHERE ACCT_ID = '" + this.mAcctID + "'";
                oCommand.Connection = this.mConnNSDL;
                nomineeRegNumber = oCommand.ExecuteScalar() == null ? 0 : Convert.ToInt32(oCommand.ExecuteScalar());

                if (nomineeRegNumber == 0)
                {
                    isNewNominee = true;
                    oCommand.CommandText = "SELECT VALUE FROM KEY_VALUE WHERE [KEY] = 'NOMINEE_REG_NO'";
                    oCommand.Connection = this.mConnNSDL;
                    nomineeRegNumber = System.Int32.Parse(oCommand.ExecuteScalar().ToString());
                }

                strRemovAllNominees = "DELETE  FROM TMP_NOMINEE_REGISTER WHERE ACCT_ID = '" + this.mAcctID + "'";

                //				if (this.StatusCode == AccountManager.CAPTURED_AT_DPM )		
                //					strRemovAllNominees = "UPDATE TMP_NOMINEE_REGISTER SET IS_CANCELED = 'Y' , CANCELED_ON = getDate() WHERE ACCT_ID = '"
                //						+ this.mAcctID +"' and IS_CANCELED = 'N'";

                oCommand.CommandText = strRemovAllNominees;
                oCommand.Connection = this.mConnNSDL;
                oCommand.ExecuteNonQuery();
                // add new nominees 
                ArrayList alstUpdateNomineeRegister = new ArrayList();
                string strUpdateNomineeRegister = "";
                char Minor;
                if (this.FirstNominee.IsMinor)
                    Minor = 'Y';
                else
                    Minor = 'N';
                // get Nominee Registration number 

                string minorDOB = "";
                if (this.bFirstNominee)
                {
                    if (this.mFirstNominee.Date == DateTime.MinValue)
                        minorDOB = "null";
                    else
                        minorDOB = "'" + this.mFirstNominee.Date.ToString("yyyy-MM-dd") + "'";
                }
                string secminorDOB = "";
                if (this.bSecondNominee)
                {
                    if (this.mSecondNominee.Date == DateTime.MinValue)
                        secminorDOB = "null";
                    else
                        secminorDOB = "'" + this.mSecondNominee.Date.ToString("yyyy-MM-dd") + "'";
                }
                string thirdminorDOB = "";
                if (this.bThirdNominee)
                {
                    if (this.mThirdNominee.Date == DateTime.MinValue)
                        thirdminorDOB = "null";
                    else
                        thirdminorDOB = "'" + this.mThirdNominee.Date.ToString("yyyy-MM-dd") + "'";
                }

                /*strUpdateNomineeRegister = "INSERT INTO TMP_NOMINEE_REGISTER "
					+ "("
					+	" NOMINEE_REG_NO ,ACCT_ID, "
					+	"CLIENT_ID,NAME,"					 
					+	"ADDRESS1,	ADDRESS2,"
					+"	ADDRESS3,ADDRESS4,"
					+"	PIN,RELATIONSHIP_CODE,"
					+"	IS_MINOR,	DOB,"
					+"	REGISTRATION_DT,"
					+"	IS_CANCELED,"
					+"	ENTRY_BY,ENTRY_ON,"
					+"	MINOR_NOMINEE_GUARDIAN_NAME,"
					+"	MINOR_NOMINEE_GUARDIAN_ADDR1,"
					+"	MINOR_NOMINEE_GUARDIAN_ADDR2,"
					+"	MINOR_NOMINEE_GUARDIAN_ADDR3,"
					+"	MINOR_NOMINEE_GUARDIAN_ADDR4,"
					+"	MINOR_NOMINEE_GUARDIAN_PIN"
					+"	)"				 
					+" VALUES ("
					+  nomineeRegNumber + ",'" + this.AcctID  + "'," 
					+ "null"  + ",'" + this.FirstNominee.Name.Replace("'","''")   + "','" 
					+ this.FirstNominee.Address1.Replace("'","''")   + "','" 	+ this.FirstNominee.Address2.Replace("'","''")  + "','" 
					+ this.FirstNominee.Address3.Replace("'","''")  + "','" + this.FirstNominee.Address4.Replace("'","''")  + "'," 
					+ ((this.FirstNominee.ZIP.Trim()=="")?"null":this.FirstNominee.ZIP)  + "," + this.FirstNominee.RelationShip  + ",'" 
					+ Minor + "',"
					+ ((minorDOB==null)?"null":minorDOB ) +","  			
					+ minorDOB  +" ," 
					+ "getdate()," 
					+ "'N',"
					+ "'"+sUserId+"'," 
					+ "getdate()"  + "," 
					+ ((this.FirstNominee.MinorNomineeGuardianName.Trim()==null)?"null":"'"+this.FirstNominee.MinorNomineeGuardianName.Replace("'","''") )+"'" +","  			
					+ ((this.FirstNominee.MinorNomineeGuardianAddress1.Trim()==null)?"null":"'"+this.FirstNominee.MinorNomineeGuardianAddress1.Replace("'","''") )+"'" +","  			
					+ ((this.FirstNominee.MinorNomineeGuardianAddress2.Trim()==null)?"null":"'"+this.FirstNominee.MinorNomineeGuardianAddress2.Replace("'","''") )+"'" +","  			
					+ ((this.FirstNominee.MinorNomineeGuardianAddress3.Trim()==null)?"null":"'"+this.FirstNominee.MinorNomineeGuardianAddress3.Replace("'","''") )+"'" +","  			
					+ ((this.FirstNominee.MinorNomineeGuardianAddress4.Trim()==null)?"null":"'"+this.FirstNominee.MinorNomineeGuardianAddress4.Replace("'","''") )+"'" +","  			
					+ ((this.FirstNominee.MinorNomineeGuardianPin.Trim()==null)?"null":"'"+this.FirstNominee.MinorNomineeGuardianPin.Replace("'","''") )+"'" +")" ; 			
			
				*/
                //chandni 
                oCommand.CommandText = "INSERT INTO TMP_NOMINEE_REGISTER "
                    + "("
                    + " NOMINEE_REG_NO ,ACCT_ID, "
                    + "CLIENT_ID,NAME,"
                    + "ADDRESS1,	ADDRESS2,"
                    + "	ADDRESS3,ADDRESS4,"
                    + "	PIN,RELATIONSHIP_CODE,"
                    + "	IS_MINOR,DOB,"
                    + "	REGISTRATION_DT,IS_CANCELED,ENTRY_BY,ENTRY_ON,"
                    + "	MINOR_NOMINEE_GUARDIAN_NAME,"
                    + "	MINOR_NOMINEE_GUARDIAN_ADDR1,"
                    + "	MINOR_NOMINEE_GUARDIAN_ADDR2,"
                    + "	MINOR_NOMINEE_GUARDIAN_ADDR3,"
                    + "	MINOR_NOMINEE_GUARDIAN_ADDR4,"
                    + "	MINOR_NOMINEE_GUARDIAN_PIN,"
                    + "FIRST_NOMINEE_SHARE_PERCENTAGE,"
                    + "FIRST_NOMINEE_MOBILE_NO,"
                    + "FIRST_NOMINEE_PHONE_NO,"
                    + "FIRST_NOMINEE_FAX,"
                    + "FIRST_NOMINEE_EMAIL_ID,"
                    + "FIRST_NOMINEE_AADHAR,"
                    + "FIRST_NOMINEE_PAN,"
                    + "FIRST_NOMINEE_BANK_ACCT_NO,"
                    + "FIRST_NOMINEE_BANK_ACCT_TYPE,"
                    + "FIRST_NOMINEE_BANK_CODE,"
                    + "FIRST_NOMINEE_BANK_NAME,"
                    + "FIRST_NOMINEE_CLIENT_ID,"
                    + "SHARE_PERCENTAGE_EQUALITY_FLAG,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_PHONE,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_FAX,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_PAN,"
                    + "SECOND_NOMINEE_NAME,"
                    + "SECOND_NOMINEE_ADDRESS1,"
                    + "SECOND_NOMINEE_ADDRESS2,"
                    + "SECOND_NOMINEE_ADDRESS3,"
                    + "SECOND_NOMINEE_ADDRESS4,"
                    + "SECOND_NOMINEE_PIN,"
                    + "SECOND_NOMINEE_RELATIONSHIP_CODE,"
                    + "SECOND_NOMINEE_IS_MINOR,"
                    + "SECOND_NOMINEE_DOB,"
                    + "SECOND_NOMINEE_SHARE_PERCENTAGE,"
                    + "SECOND_NOMINEE_MOBILE_NO,"
                    + "SECOND_NOMINEE_PHONE_NO,"
                    + "SECOND_NOMINEE_FAX,"
                    + "SECOND_NOMINEE_EMAIL_ID,"
                    + "SECOND_NOMINEE_AADHAR,"
                    + "SECOND_NOMINEE_PAN,"
                    + "SECOND_NOMINEE_BANK_ACCT_NO,"
                    + "SECOND_NOMINEE_BANK_ACCT_TYPE,"
                    + "SECOND_NOMINEE_BANK_CODE,"
                    + "SECOND_NOMINEE_BANK_NAME,"
                    + "SECOND_NOMINEE_CLIENT_ID,"
                    + "FIRST_SECOND_GUARDIAN_SAME_FLAG,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_NAME,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_PIN,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_PHONE,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_FAX,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_PAN,"
                     + "THIRD_NOMINEE_NAME,"
                    + "THIRD_NOMINEE_ADDRESS1,"
                    + "THIRD_NOMINEE_ADDRESS2,"
                    + "THIRD_NOMINEE_ADDRESS3,"
                    + "THIRD_NOMINEE_ADDRESS4,"
                    + "THIRD_NOMINEE_PIN,"
                    + "THIRD_NOMINEE_RELATIONSHIP_CODE,"
                    + "THIRD_NOMINEE_IS_MINOR,"
                    + "THIRD_NOMINEE_DOB,"
                    + "THIRD_NOMINEE_SHARE_PERCENTAGE,"
                    + "THIRD_NOMINEE_MOBILE_NO,"
                    + "THIRD_NOMINEE_PHONE_NO,"
                    + "THIRD_NOMINEE_FAX,"
                    + "THIRD_NOMINEE_EMAIL_ID,"
                    + "THIRD_NOMINEE_AADHAR,"
                    + "THIRD_NOMINEE_PAN,"
                    + "THIRD_NOMINEE_BANK_ACCT_NO,"
                    + "THIRD_NOMINEE_BANK_ACCT_TYPE,"
                    + "THIRD_NOMINEE_BANK_CODE,"
                    + "THIRD_NOMINEE_BANK_NAME,"
                    + "THIRD_NOMINEE_CLIENT_ID,"
                    + "FIRST_THIRD_GUARDIAN_SAME_FLAG,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_NAME,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_PIN,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_PHONE,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_FAX,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_PAN,"
                    + "FIRST_NOMINEE_AADHAR_VAULT_NO,"
                    + "SECOND_NOMINEE_AADHAR_VAULT_NO,"
                    + "THIRD_NOMINEE_AADHAR_VAULT_NO,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO,"
                    + "MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO,"
                    + "FIRST_NOMINEE_VID,"
                    + "SECOND_NOMINEE_VID,"
                    + "THIRD_NOMINEE_VID,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_VID,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_VID,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_VID"
                    + "	)"
                    + " VALUES (@NOMINEE_REG_NO ,@ACCT_ID, "
                    + "@CLIENT_ID, @NAME,"
                    + "@ADDRESS1,	@ADDRESS2,"
                    + "@ADDRESS3,@ADDRESS4,"
                    + "@PIN,@RELATIONSHIP_CODE,"
                    + "@IS_MINOR,	@DOB,"
                    + "@REGISTRATION_DT,@IS_CANCELED,"
                    + "@ENTRY_BY,@ENTRY_ON,@MnrNomGrdName,@MnrNomGrdAdd1,@MnrNomGrdAdd2,@MnrNomGrdAdd3,@MnrNomGrdAdd4,@MnrNomGrdPin,"
                    + "@NomineeSharePercentage,@NomineeMobileNo,@NomineePhoneNo,@NomineeFax,@NomineeEmailId,@NomineeAadhar,@NomineePan,"
                    + "@NomineeBankAcctNo,@NomineeBankAcctType,@NomineeBankCode,@NomineeBankName ,@NomineeClientId,@SharePercentageEqualityFlag,"
                    + "@MinorNomineeGuardianMobile,@MinorNomineeGuardianPhone,@MinorFirstNomineeGuardianFax,@MinorNomineeGuardianEmail,@MinorNomineeGuardianAadhar,"
                    + "@MinorNomineeGuardianPan,@SecondNomineeNAME,@SecondNomineeADDRESS1,@SecondNomineeADDRESS2,@SecondNomineeADDRESS3,"
                    + "@SecondNomineeADDRESS4,@SecondNomineePIN,@SecondNomineeRELATIONSHIP_CODE,@SecondNomineeIS_MINOR,"
                    + "@SecondNomineeDOB,@SecondNomineeSharePercentage,@SecondNomineeMobileNo,@SecondNomineePhoneNo,@SecondNomineeFax,@SecondNomineeEmailId,"
                    + "@SecondNomineeAadhar,@SecondNomineePan,@SecondNomineeBankAcctNo,@SecondNomineeBankAcctType,@SecondNomineeBankCode,@SecondNomineeBankName,@SecondNomineeClientId,"
                    + "@FirstSecondGuardianSameFlag,@MnrSecNomGrdName,@MnrSecNomGrdAdd1,@MnrSecNomGrdAdd2,@MnrSecNomGrdAdd3,@MnrSecNomGrdAdd4,"
                    + "@MnrSecNomGrdPin,@MinorSecNomineeGuardianMobile,@MinorSecNomineeGuardianPhone,@MinorSecNomineeGuardianFax,"
                    + "@MinorSecNomineeGuardianEmail,@MinorSecNomineeGuardianAadhar,@MinorSecNomineeGuardianPan,"
                    + "@ThirdNomineeNAME,@ThirdNomineeADDRESS1,@ThirdNomineeADDRESS2,@ThirdNomineeADDRESS3,@ThirdNomineeADDRESS4,"
                    + "@ThirdNomineePIN,@ThirdNomineeRELATIONSHIP_CODE,@ThirdNomineeIS_MINOR,@ThirdNomineeDOB,"
                    + "@ThirdNomineeSharePercentage,@ThirdNomineeMobileNo,@ThirdNomineePhoneNo,@ThirdNomineeFax,"
                    + "@ThirdNomineeEmailId,@ThirdNomineeAadhar,@ThirdNomineePan,@ThirdNomineeBankAcctNo,@ThirdNomineeBankAcctType,"
                    + "@ThirdNomineeBankCode,@ThirdNomineeBankName,@ThirdNomineeClientId,@FirstThirdGuardianSameFlag,@MnrThrdNomGrdName,@MnrThrdNomGrdAdd1,"
                    + "@MnrThrdNomGrdAdd2,@MnrThrdNomGrdAdd3,@MnrThrdNomGrdAdd4,@MnrThrdNomGrdPin,@MinorThrdNomineeGuardianMobile,"
                    + "@MinorThrdNomineeGuardianPhone,@MinorThrdNomineeGuardianFax,@MinorThrdNomineeGuardianEmail,@MinorThrdNomineeGuardianAadhar,"
                    + "@MinorThrdNomineeGuardianPan,@FirstNomineeAadharVaultRefNo,@SecondNomineeAadharVaultRefNo,@ThirdNomineeAadharVaultRefNo,"
                    + "@MinorFirstNomineeGurAadharVaultRefNo,@MinorSecNomineeGurAadharVaultRefNo,@MinorThirdNomineeGurAadharVaultRefNo,@FIRSTNOMINEEVID,@SECONDNOMINEEVID,@THIRDNOMINEEVID,"
                     + "@MINORFIRSTNOMINEEGUARDIANVID,@MINORSECONDNOMINEEGUARDIANVID,@MINORTHIRDNOMINEEGUARDIAN_VID"
                    + ")";


                System.Data.SqlClient.SqlParameter oParam;

                //1 NOMINEE_REG_NO
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NOMINEE_REG_NO";
                oParam.SqlDbType = SqlDbType.Char;
                oParam.Value = nomineeRegNumber;
                oCommand.Parameters.Add(oParam);


                //2 ACCT_ID

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ACCT_ID";
                oParam.Size = 14;
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Value = this.mAcctID;
                oCommand.Parameters.Add(oParam);

                //3+	"CLIENT_ID
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@CLIENT_ID";
                oParam.SqlDbType = SqlDbType.Int;
                oParam.Value = System.DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //NAME				 

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NAME";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.Name != null)
                    oParam.Value = this.mFirstNominee.Name;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //5 +	"ADDRESS1
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ADDRESS1";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.Address1 != null)
                    oParam.Value = this.mFirstNominee.Address1;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //6 ,	ADDRESS2,"

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ADDRESS2";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.Address2 != null)
                    oParam.Value = this.mFirstNominee.Address2;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //7 +"	ADDRESS3

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ADDRESS3";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.Address3 != null)
                    oParam.Value = this.mFirstNominee.Address3;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //8  ,ADDRESS4,"
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ADDRESS4";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.Address4 != null)
                    oParam.Value = this.mFirstNominee.Address4;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //9 +"	PIN
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@PIN";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.ZIP != null)
                    oParam.Value = this.mFirstNominee.ZIP;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);


                //10 +"	IS_MINOR
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@IS_MINOR";
                oParam.SqlDbType = SqlDbType.Char;
                if (this.mFirstNominee.IsMinor)
                    oParam.Value = 'Y';
                else
                    oParam.Value = 'N';
                oCommand.Parameters.Add(oParam);

                //11 ,	DOB,"			 
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@DOB";
                oParam.SqlDbType = SqlDbType.DateTime;
                if (this.mFirstNominee.Date == DateTime.MinValue)
                    oParam.Value = System.DBNull.Value;
                else
                    oParam.Value = this.mFirstNominee.Date;
                oCommand.Parameters.Add(oParam);

                //12 +"	REGISTRATION_DT
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@REGISTRATION_DT";
                oParam.SqlDbType = SqlDbType.DateTime;
                oParam.Value = DateTime.Now;
                oCommand.Parameters.Add(oParam);



                //13 ,IS_CANCELED,"		 
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@IS_CANCELED";
                oParam.SqlDbType = SqlDbType.Char;
                oParam.Value = 'N';
                oCommand.Parameters.Add(oParam);


                //14 	ENTRY_BY
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ENTRY_BY";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Value = sUserId;
                oCommand.Parameters.Add(oParam);

                //15  ENTRY_ON
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ENTRY_ON";
                oParam.SqlDbType = SqlDbType.DateTime;
                oParam.Value = DateTime.Now;
                oCommand.Parameters.Add(oParam);

                //16 RELATIONSHIP_CODE			 
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@RELATIONSHIP_CODE";
                oParam.SqlDbType = SqlDbType.SmallInt;
                try
                {
                    oParam.Value = this.mFirstNominee.RelationShip;
                }
                catch
                {
                    oParam.Value = DBNull.Value;
                }
                oCommand.Parameters.Add(oParam);



                oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdName", SqlDbType.VarChar, 45));
                oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdAdd1", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdAdd2", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdAdd3", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdAdd4", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdPin", SqlDbType.VarChar, 7));

                oCommand.Parameters.Add(new SqlParameter("@MinorNomineeGuardianMobile", SqlDbType.VarChar, 13));
                oCommand.Parameters.Add(new SqlParameter("@MinorNomineeGuardianPhone", SqlDbType.VarChar, 24));
                oCommand.Parameters.Add(new SqlParameter("@MinorFirstNomineeGuardianFax", SqlDbType.VarChar, 24));
                oCommand.Parameters.Add(new SqlParameter("@MinorNomineeGuardianEmail", SqlDbType.VarChar, 50));
                oCommand.Parameters.Add(new SqlParameter("@MinorNomineeGuardianAadhar", SqlDbType.VarChar, 12));
                oCommand.Parameters.Add(new SqlParameter("@MinorNomineeGuardianPan", SqlDbType.VarChar, 30));
                oCommand.Parameters.Add(new SqlParameter("@MinorFirstNomineeGurAadharVaultRefNo", SqlDbType.VarChar, 100));
                oCommand.Parameters.Add(new SqlParameter("@MINORFIRSTNOMINEEGUARDIANVID", SqlDbType.VarChar, 100));


                if (this.mFirstNominee.MinorNomineeGuardianName != null)
                    oCommand.Parameters["@MnrNomGrdName"].Value = this.mFirstNominee.MinorNomineeGuardianName.ToString();
                else
                    oCommand.Parameters["@MnrNomGrdName"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianAddress1 != null)
                    oCommand.Parameters["@MnrNomGrdAdd1"].Value = this.mFirstNominee.MinorNomineeGuardianAddress1.ToString();
                else
                    oCommand.Parameters["@MnrNomGrdAdd1"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianAddress2 != null)
                    oCommand.Parameters["@MnrNomGrdAdd2"].Value = this.mFirstNominee.MinorNomineeGuardianAddress2.ToString();
                else
                    oCommand.Parameters["@MnrNomGrdAdd2"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianAddress3 != null)
                    oCommand.Parameters["@MnrNomGrdAdd3"].Value = this.mFirstNominee.MinorNomineeGuardianAddress3.ToString();
                else
                    oCommand.Parameters["@MnrNomGrdAdd3"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianAddress4 != null)
                    oCommand.Parameters["@MnrNomGrdAdd4"].Value = this.mFirstNominee.MinorNomineeGuardianAddress4.ToString();
                else
                    oCommand.Parameters["@MnrNomGrdAdd4"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianPin != null)
                    oCommand.Parameters["@MnrNomGrdPin"].Value = this.mFirstNominee.MinorNomineeGuardianPin.ToString();
                else
                    oCommand.Parameters["@MnrNomGrdPin"].Value = DBNull.Value;


                if (this.mFirstNominee.MinorNomineeGuardianMobile != null)
                    oCommand.Parameters["@MinorNomineeGuardianMobile"].Value = this.mFirstNominee.MinorNomineeGuardianMobile.ToString();
                else
                    oCommand.Parameters["@MinorNomineeGuardianMobile"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianPhone != null)
                    oCommand.Parameters["@MinorNomineeGuardianPhone"].Value = this.mFirstNominee.MinorNomineeGuardianPhone.ToString();
                else
                    oCommand.Parameters["@MinorNomineeGuardianPhone"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianFax != null)
                    oCommand.Parameters["@MinorFirstNomineeGuardianFax"].Value = this.mFirstNominee.MinorNomineeGuardianFax.ToString();
                else
                    oCommand.Parameters["@MinorFirstNomineeGuardianFax"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianEmail != null)
                    oCommand.Parameters["@MinorNomineeGuardianEmail"].Value = this.mFirstNominee.MinorNomineeGuardianEmail.ToString();
                else
                    oCommand.Parameters["@MinorNomineeGuardianEmail"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianAadhar != null)
                    oCommand.Parameters["@MinorNomineeGuardianAadhar"].Value = this.mFirstNominee.MinorNomineeGuardianAadhar.ToString();
                else
                    oCommand.Parameters["@MinorNomineeGuardianAadhar"].Value = DBNull.Value;

                if (this.mFirstNominee.MinorNomineeGuardianPan != null)
                    oCommand.Parameters["@MinorNomineeGuardianPan"].Value = this.mFirstNominee.MinorNomineeGuardianPan.ToString();
                else
                    oCommand.Parameters["@MinorNomineeGuardianPan"].Value = DBNull.Value;
                ///// Added bu chandni on 27/08/2018
                if (this.mFirstNominee.MinorNomineeGuardianAadharVaultRefNo != null)
                    oCommand.Parameters["@MinorFirstNomineeGurAadharVaultRefNo"].Value = this.mFirstNominee.MinorNomineeGuardianAadharVaultRefNo.ToString();
                else
                    oCommand.Parameters["@MinorFirstNomineeGurAadharVaultRefNo"].Value = DBNull.Value;

                ///kiran
                if (this.mFirstNominee.NomineeMInorVID != null)
                    oCommand.Parameters["@MINORFIRSTNOMINEEGUARDIANVID"].Value = this.mFirstNominee.NomineeMInorVID.ToString();
                else
                    oCommand.Parameters["@MINORFIRSTNOMINEEGUARDIANVID"].Value = DBNull.Value;

                //end
                //End

                ///////////////////////////////////////////Added by CHANDNI on 30/09/2016/////////////////////////////////////////////////////////////

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NomineeSharePercentage";
                oParam.SqlDbType = SqlDbType.SmallInt;
                if (this.mFirstNominee.NomineeSharePercentage == 0)
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = this.mFirstNominee.NomineeSharePercentage;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NomineeMobileNo";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.NomineeMobileNo != null)
                    oParam.Value = this.mFirstNominee.NomineeMobileNo;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@FIRSTNOMINEEVID";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.NomineeVID != null)
                    oParam.Value = this.mFirstNominee.NomineeVID;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);


                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NomineePhoneNo";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.NomineePhoneNo != null)
                    oParam.Value = this.mFirstNominee.NomineePhoneNo;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NomineeFax";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.NomineeFax != null)
                    oParam.Value = this.mFirstNominee.NomineeFax;
                else
                    oParam.Value = DBNull.Value;

                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NomineeEmailId";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.NomineeEmailId != null)
                    oParam.Value = this.mFirstNominee.NomineeEmailId;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NomineeAadhar";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.NomineeAadhar != null)
                    oParam.Value = this.mFirstNominee.NomineeAadhar;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NomineePan";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.NomineePan != null)
                    oParam.Value = this.mFirstNominee.NomineePan;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NomineeBankAcctNo";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.NomineeBankAcctNo != null)
                    oParam.Value = this.mFirstNominee.NomineeBankAcctNo;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NomineeBankAcctType";
                oParam.SqlDbType = SqlDbType.SmallInt;
                if (this.mFirstNominee.NomineeBankAcctType == 0)
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = this.mFirstNominee.NomineeBankAcctType;

                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NomineeBankCode";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.NomineeBankCode != null)
                    oParam.Value = this.mFirstNominee.NomineeBankCode;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);



                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NomineeBankName";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.NomineeBankAcctName != null)
                    oParam.Value = this.mFirstNominee.NomineeBankAcctName;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@NomineeClientId";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.NomineeClientId != null)
                    oParam.Value = this.mFirstNominee.NomineeClientId;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SharePercentageEqualityFlag";
                oParam.SqlDbType = SqlDbType.VarChar;

                if (this.mFirstNominee.SharePercentageEqualityFlag != null)
                    oParam.Value = this.mFirstNominee.SharePercentageEqualityFlag.ToString();
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //For Second Nominee

                //NAME				 

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeNAME";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.Name != null)
                    oParam.Value = this.mSecondNominee.Name;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //5 +	"ADDRESS1
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeADDRESS1";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.Address1 != null)
                    oParam.Value = this.mSecondNominee.Address1;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //6 ,	ADDRESS2,"

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeADDRESS2";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.Address2 != null)
                    oParam.Value = this.mSecondNominee.Address2;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //7 +"	ADDRESS3

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeADDRESS3";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.Address3 != null)
                    oParam.Value = this.mSecondNominee.Address3;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //8  ,ADDRESS4,"
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeADDRESS4";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.Address4 != null)
                    oParam.Value = this.mSecondNominee.Address4;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //9 +"	PIN
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineePIN";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.ZIP != null)
                    oParam.Value = this.mSecondNominee.ZIP;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);



                //16 RELATIONSHIP_CODE		
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeRELATIONSHIP_CODE";
                oParam.SqlDbType = SqlDbType.SmallInt;
                try
                {
                    oParam.Value = this.mSecondNominee.RelationShip;
                }
                catch
                {
                    oParam.Value = DBNull.Value;
                }
                oCommand.Parameters.Add(oParam);

                //10 +"	IS_MINOR
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeIS_MINOR";
                oParam.SqlDbType = SqlDbType.Char;
                if (this.mSecondNominee.IsMinor)
                    oParam.Value = 'Y';
                else
                    oParam.Value = 'N';
                oCommand.Parameters.Add(oParam);

                //11 ,	DOB,"			 
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeDOB";
                oParam.SqlDbType = SqlDbType.DateTime;
                if (this.mSecondNominee.Date == DateTime.MinValue)
                    oParam.Value = System.DBNull.Value;
                else
                    oParam.Value = this.mSecondNominee.Date;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeSharePercentage";
                oParam.SqlDbType = SqlDbType.SmallInt;
                if (mSecondNominee.NomineeSharePercentage == 0)
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = this.mSecondNominee.NomineeSharePercentage;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeMobileNo";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.NomineeMobileNo != null)
                    oParam.Value = this.mSecondNominee.NomineeMobileNo;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineePhoneNo";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.NomineePhoneNo != null)
                    oParam.Value = this.mSecondNominee.NomineePhoneNo;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeFax";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.NomineeFax != null)
                    oParam.Value = this.mSecondNominee.NomineeFax;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeEmailId";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.NomineeEmailId != null)
                    oParam.Value = this.mSecondNominee.NomineeEmailId;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeAadhar";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.NomineeAadhar != null)
                    oParam.Value = this.mSecondNominee.NomineeAadhar;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineePan";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.NomineePan != null)
                    oParam.Value = this.mSecondNominee.NomineePan;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeBankAcctNo";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.NomineeBankAcctNo != null)
                    oParam.Value = this.mSecondNominee.NomineeBankAcctNo;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);



                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeBankAcctType";
                oParam.SqlDbType = SqlDbType.SmallInt;
                if (this.mSecondNominee.NomineeBankAcctType == 0)
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = this.mSecondNominee.NomineeBankAcctType;

                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeBankCode";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.NomineeBankCode != null)
                    oParam.Value = this.mSecondNominee.NomineeBankCode;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);



                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeBankName";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.NomineeBankAcctName != null)
                    oParam.Value = this.mSecondNominee.NomineeBankAcctName;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);


                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeClientId";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.NomineeClientId != null)
                    oParam.Value = this.mSecondNominee.NomineeClientId;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);




                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@FirstSecondGuardianSameFlag";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.FirstSecondGuardianSameFlag == "Y")
                    oParam.Value = 'Y';
                else
                    oParam.Value = 'N';
                oCommand.Parameters.Add(oParam);


                oCommand.Parameters.Add(new SqlParameter("@MnrSecNomGrdName", SqlDbType.VarChar, 45));
                oCommand.Parameters.Add(new SqlParameter("@MnrSecNomGrdAdd1", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrSecNomGrdAdd2", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrSecNomGrdAdd3", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrSecNomGrdAdd4", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrSecNomGrdPin", SqlDbType.VarChar, 7));

                oCommand.Parameters.Add(new SqlParameter("@MinorSecNomineeGuardianMobile", SqlDbType.VarChar, 13));
                oCommand.Parameters.Add(new SqlParameter("@MinorSecNomineeGuardianPhone", SqlDbType.VarChar, 24));
                oCommand.Parameters.Add(new SqlParameter("@MinorSecNomineeGuardianFax", SqlDbType.VarChar, 24));
                oCommand.Parameters.Add(new SqlParameter("@MinorSecNomineeGuardianEmail", SqlDbType.VarChar, 50));
                oCommand.Parameters.Add(new SqlParameter("@MinorSecNomineeGuardianAadhar", SqlDbType.VarChar, 12));
                oCommand.Parameters.Add(new SqlParameter("@MinorSecNomineeGuardianPan", SqlDbType.VarChar, 30));
                oCommand.Parameters.Add(new SqlParameter("@MinorSecNomineeGurAadharVaultRefNo", SqlDbType.VarChar, 100));
                oCommand.Parameters.Add(new SqlParameter("@MINORSECONDNOMINEEGUARDIANVID", SqlDbType.VarChar, 100));
                if (this.mSecondNominee.MinorNomineeGuardianName != null)
                    oCommand.Parameters["@MnrSecNomGrdName"].Value = this.mSecondNominee.MinorNomineeGuardianName.ToString();
                else
                    oCommand.Parameters["@MnrSecNomGrdName"].Value = DBNull.Value;

                if (this.mSecondNominee.MinorNomineeGuardianAddress1 != null)
                    oCommand.Parameters["@MnrSecNomGrdAdd1"].Value = this.mSecondNominee.MinorNomineeGuardianAddress1.ToString();
                else
                    oCommand.Parameters["@MnrSecNomGrdAdd1"].Value = DBNull.Value;

                if (this.mSecondNominee.MinorNomineeGuardianAddress2 != null)
                    oCommand.Parameters["@MnrSecNomGrdAdd2"].Value = this.mSecondNominee.MinorNomineeGuardianAddress2.ToString();
                else
                    oCommand.Parameters["@MnrSecNomGrdAdd2"].Value = DBNull.Value;

                if (this.mSecondNominee.MinorNomineeGuardianAddress3 != null)
                    oCommand.Parameters["@MnrSecNomGrdAdd3"].Value = this.mSecondNominee.MinorNomineeGuardianAddress3.ToString();
                else
                    oCommand.Parameters["@MnrSecNomGrdAdd3"].Value = DBNull.Value;

                if (this.mSecondNominee.MinorNomineeGuardianAddress4 != null)
                    oCommand.Parameters["@MnrSecNomGrdAdd4"].Value = this.mSecondNominee.MinorNomineeGuardianAddress4.ToString();
                else
                    oCommand.Parameters["@MnrSecNomGrdAdd4"].Value = DBNull.Value;

                if (this.mSecondNominee.MinorNomineeGuardianPin != null)
                    oCommand.Parameters["@MnrSecNomGrdPin"].Value = this.mSecondNominee.MinorNomineeGuardianPin.ToString();
                else
                    oCommand.Parameters["@MnrSecNomGrdPin"].Value = DBNull.Value;


                if (this.mSecondNominee.MinorNomineeGuardianMobile != null)
                    oCommand.Parameters["@MinorSecNomineeGuardianMobile"].Value = this.mSecondNominee.MinorNomineeGuardianMobile.ToString();
                else
                    oCommand.Parameters["@MinorSecNomineeGuardianMobile"].Value = DBNull.Value;

                if (this.mSecondNominee.MinorNomineeGuardianPhone != null)
                    oCommand.Parameters["@MinorSecNomineeGuardianPhone"].Value = this.mSecondNominee.MinorNomineeGuardianPhone.ToString();
                else
                    oCommand.Parameters["@MinorSecNomineeGuardianPhone"].Value = DBNull.Value;

                if (this.mSecondNominee.MinorNomineeGuardianFax != null)
                    oCommand.Parameters["@MinorSecNomineeGuardianFax"].Value = this.mSecondNominee.MinorNomineeGuardianFax.ToString();
                else
                    oCommand.Parameters["@MinorSecNomineeGuardianFax"].Value = DBNull.Value;

                if (this.mSecondNominee.MinorNomineeGuardianEmail != null)
                    oCommand.Parameters["@MinorSecNomineeGuardianEmail"].Value = this.mSecondNominee.MinorNomineeGuardianEmail.ToString();
                else
                    oCommand.Parameters["@MinorSecNomineeGuardianEmail"].Value = DBNull.Value;

                if (this.mSecondNominee.MinorNomineeGuardianAadhar != null)
                    oCommand.Parameters["@MinorSecNomineeGuardianAadhar"].Value = this.mSecondNominee.MinorNomineeGuardianAadhar.ToString();
                else
                    oCommand.Parameters["@MinorSecNomineeGuardianAadhar"].Value = DBNull.Value;

                if (this.mSecondNominee.MinorNomineeGuardianPan != null)
                    oCommand.Parameters["@MinorSecNomineeGuardianPan"].Value = this.mSecondNominee.MinorNomineeGuardianPan.ToString();
                else
                    oCommand.Parameters["@MinorSecNomineeGuardianPan"].Value = DBNull.Value;
                //Added by chandni on 27/08/2018
                if (this.mSecondNominee.MinorNomineeGuardianAadharVaultRefNo != null)
                    oCommand.Parameters["@MinorSecNomineeGurAadharVaultRefNo"].Value = this.mSecondNominee.MinorNomineeGuardianAadharVaultRefNo.ToString();
                else
                    oCommand.Parameters["@MinorSecNomineeGurAadharVaultRefNo"].Value = DBNull.Value;

                if (this.mSecondNominee.NomineeMInorVID != null)
                    oCommand.Parameters["@MINORSECONDNOMINEEGUARDIANVID"].Value = this.mSecondNominee.NomineeMInorVID.ToString();
                else
                    oCommand.Parameters["@MINORSECONDNOMINEEGUARDIANVID"].Value = DBNull.Value;

                //End


                //END Second Nominee
                ////////////////////////////////////////////////Third Nominee Parameters////////////////////////////////////////////////////////////

                //NAME				 

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeNAME";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.Name != null)
                    oParam.Value = this.mThirdNominee.Name;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //5 +	"ADDRESS1
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeADDRESS1";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.Address1 != null)
                    oParam.Value = this.mThirdNominee.Address1;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //6 ,	ADDRESS2,"

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeADDRESS2";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.Address2 != null)
                    oParam.Value = this.mThirdNominee.Address2;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //7 +"	ADDRESS3

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeADDRESS3";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.Address3 != null)
                    oParam.Value = this.mThirdNominee.Address3;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //8  ,ADDRESS4,"
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeADDRESS4";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.Address4 != null)
                    oParam.Value = this.mThirdNominee.Address4;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                //9 +"	PIN
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineePIN";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.ZIP != null)
                    oParam.Value = this.mThirdNominee.ZIP;
                else
                    oParam.Value = DBNull.Value;

                oCommand.Parameters.Add(oParam);


                //16 RELATIONSHIP_CODE			 
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeRELATIONSHIP_CODE";
                oParam.SqlDbType = SqlDbType.SmallInt;
                try
                {
                    oParam.Value = this.mThirdNominee.RelationShip;
                }
                catch
                {
                    oParam.Value = DBNull.Value;
                }
                oCommand.Parameters.Add(oParam);

                //10 +"	IS_MINOR
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeIS_MINOR";
                oParam.SqlDbType = SqlDbType.Char;
                if (this.mThirdNominee.IsMinor)
                    oParam.Value = 'Y';
                else
                    oParam.Value = 'N';
                oCommand.Parameters.Add(oParam);

                //11 ,	DOB,"			 
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeDOB";
                oParam.SqlDbType = SqlDbType.DateTime;
                if (this.mThirdNominee.Date == DateTime.MinValue)
                    oParam.Value = System.DBNull.Value;
                else
                    oParam.Value = this.mThirdNominee.Date;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeSharePercentage";
                oParam.SqlDbType = SqlDbType.SmallInt;
                if (this.mThirdNominee.NomineeSharePercentage == 0)
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = this.mThirdNominee.NomineeSharePercentage;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeMobileNo";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.NomineeMobileNo != null)
                    oParam.Value = this.mThirdNominee.NomineeMobileNo;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineePhoneNo";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.NomineePhoneNo != null)
                    oParam.Value = this.mThirdNominee.NomineePhoneNo;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeFax";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.NomineeFax != null)
                    oParam.Value = this.mThirdNominee.NomineeFax;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeEmailId";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.NomineeEmailId != null)
                    oParam.Value = this.mThirdNominee.NomineeEmailId;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeAadhar";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.NomineeAadhar != null)
                    oParam.Value = this.mThirdNominee.NomineeAadhar;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineePan";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.NomineePan != null)
                    oParam.Value = this.mThirdNominee.NomineePan;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeBankAcctNo";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.NomineeBankAcctNo != null)
                    oParam.Value = this.mThirdNominee.NomineeBankAcctNo;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeBankAcctType";
                oParam.SqlDbType = SqlDbType.SmallInt;

                if (this.mThirdNominee.NomineeBankAcctType == 0)
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = this.mThirdNominee.NomineeBankAcctType;

                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeBankCode";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.NomineeBankCode != null)
                    oParam.Value = this.mThirdNominee.NomineeBankCode;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);


                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeBankName";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.NomineeBankAcctName != null)
                    oParam.Value = this.mThirdNominee.NomineeBankAcctName;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeClientId";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.NomineeClientId != null)
                    oParam.Value = this.mThirdNominee.NomineeClientId;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@FirstThirdGuardianSameFlag";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.FirstThirdGuardianSameFlag == "Y")
                    oParam.Value = 'Y';
                else
                    oParam.Value = 'N';
                oCommand.Parameters.Add(oParam);


                oCommand.Parameters.Add(new SqlParameter("@MnrThrdNomGrdName", SqlDbType.VarChar, 45));
                oCommand.Parameters.Add(new SqlParameter("@MnrThrdNomGrdAdd1", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrThrdNomGrdAdd2", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrThrdNomGrdAdd3", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrThrdNomGrdAdd4", SqlDbType.VarChar, 36));
                oCommand.Parameters.Add(new SqlParameter("@MnrThrdNomGrdPin", SqlDbType.VarChar, 7));

                oCommand.Parameters.Add(new SqlParameter("@MinorThrdNomineeGuardianMobile", SqlDbType.VarChar, 13));
                oCommand.Parameters.Add(new SqlParameter("@MinorThrdNomineeGuardianPhone", SqlDbType.VarChar, 24));
                oCommand.Parameters.Add(new SqlParameter("@MinorThrdNomineeGuardianFax", SqlDbType.VarChar, 24));
                oCommand.Parameters.Add(new SqlParameter("@MinorThrdNomineeGuardianEmail", SqlDbType.VarChar, 50));
                oCommand.Parameters.Add(new SqlParameter("@MinorThrdNomineeGuardianAadhar", SqlDbType.VarChar, 12));
                oCommand.Parameters.Add(new SqlParameter("@MinorThrdNomineeGuardianPan", SqlDbType.VarChar, 30));
                oCommand.Parameters.Add(new SqlParameter("@MinorThirdNomineeGurAadharVaultRefNo", SqlDbType.VarChar, 100));
                oCommand.Parameters.Add(new SqlParameter("@MINORTHIRDNOMINEEGUARDIAN_VID", SqlDbType.VarChar, 100));

                if (this.mThirdNominee.MinorNomineeGuardianName != null)
                    oCommand.Parameters["@MnrThrdNomGrdName"].Value = this.mThirdNominee.MinorNomineeGuardianName.ToString();
                else
                    oCommand.Parameters["@MnrThrdNomGrdName"].Value = DBNull.Value;

                if (this.mThirdNominee.MinorNomineeGuardianAddress1 != null)
                    oCommand.Parameters["@MnrThrdNomGrdAdd1"].Value = this.mThirdNominee.MinorNomineeGuardianAddress1.ToString();
                else
                    oCommand.Parameters["@MnrThrdNomGrdAdd1"].Value = DBNull.Value;

                if (this.mThirdNominee.MinorNomineeGuardianAddress2 != null)
                    oCommand.Parameters["@MnrThrdNomGrdAdd2"].Value = this.mThirdNominee.MinorNomineeGuardianAddress2.ToString();
                else
                    oCommand.Parameters["@MnrThrdNomGrdAdd2"].Value = DBNull.Value;

                if (this.mThirdNominee.MinorNomineeGuardianAddress3 != null)
                    oCommand.Parameters["@MnrThrdNomGrdAdd3"].Value = this.mThirdNominee.MinorNomineeGuardianAddress3.ToString();
                else
                    oCommand.Parameters["@MnrThrdNomGrdAdd3"].Value = DBNull.Value;

                if (this.mThirdNominee.MinorNomineeGuardianAddress4 != null)
                    oCommand.Parameters["@MnrThrdNomGrdAdd4"].Value = this.mThirdNominee.MinorNomineeGuardianAddress4.ToString();
                else
                    oCommand.Parameters["@MnrThrdNomGrdAdd4"].Value = DBNull.Value;

                if (this.mThirdNominee.MinorNomineeGuardianPin != null)
                    oCommand.Parameters["@MnrThrdNomGrdPin"].Value = this.mThirdNominee.MinorNomineeGuardianPin.ToString();
                else
                    oCommand.Parameters["@MnrThrdNomGrdPin"].Value = DBNull.Value;


                if (this.mThirdNominee.MinorNomineeGuardianMobile != null)
                    oCommand.Parameters["@MinorThrdNomineeGuardianMobile"].Value = this.mThirdNominee.MinorNomineeGuardianMobile.ToString();
                else
                    oCommand.Parameters["@MinorThrdNomineeGuardianMobile"].Value = DBNull.Value;

                if (this.mThirdNominee.MinorNomineeGuardianPhone != null)
                    oCommand.Parameters["@MinorThrdNomineeGuardianPhone"].Value = this.mThirdNominee.MinorNomineeGuardianPhone.ToString();
                else
                    oCommand.Parameters["@MinorThrdNomineeGuardianPhone"].Value = DBNull.Value;

                if (this.mThirdNominee.MinorNomineeGuardianFax != null)
                    oCommand.Parameters["@MinorThrdNomineeGuardianFax"].Value = this.mThirdNominee.MinorNomineeGuardianFax.ToString();
                else
                    oCommand.Parameters["@MinorThrdNomineeGuardianFax"].Value = DBNull.Value;

                if (this.mThirdNominee.MinorNomineeGuardianEmail != null)
                    oCommand.Parameters["@MinorThrdNomineeGuardianEmail"].Value = this.mThirdNominee.MinorNomineeGuardianEmail.ToString();
                else
                    oCommand.Parameters["@MinorThrdNomineeGuardianEmail"].Value = DBNull.Value;

                if (this.mThirdNominee.MinorNomineeGuardianAadhar != null)
                    oCommand.Parameters["@MinorThrdNomineeGuardianAadhar"].Value = this.mThirdNominee.MinorNomineeGuardianAadhar.ToString();
                else
                    oCommand.Parameters["@MinorThrdNomineeGuardianAadhar"].Value = DBNull.Value;

                if (this.mThirdNominee.MinorNomineeGuardianPan != null)
                    oCommand.Parameters["@MinorThrdNomineeGuardianPan"].Value = this.mThirdNominee.MinorNomineeGuardianPan.ToString();
                else
                    oCommand.Parameters["@MinorThrdNomineeGuardianPan"].Value = DBNull.Value;

                //////////////////////////////////////////////-------end--------//////////////////////////////////////////////////////
                ////Added by chandni on 27-08-2018
                if (this.mThirdNominee.MinorNomineeGuardianAadharVaultRefNo != null)
                    oCommand.Parameters["@MinorThirdNomineeGurAadharVaultRefNo"].Value = this.mThirdNominee.MinorNomineeGuardianAadharVaultRefNo.ToString();
                else
                    oCommand.Parameters["@MinorThirdNomineeGurAadharVaultRefNo"].Value = DBNull.Value;


                if (this.mThirdNominee.NomineeMInorVID != null)
                    oCommand.Parameters["@MINORTHIRDNOMINEEGUARDIAN_VID"].Value = this.mThirdNominee.NomineeMInorVID.ToString();
                else
                    oCommand.Parameters["@MINORTHIRDNOMINEEGUARDIAN_VID"].Value = DBNull.Value;
                //End
                ////Added by chandni on 24-08-2018

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@FirstNomineeAadharVaultRefNo";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mFirstNominee.NomineeAadharVaultRefNo != null)
                    oParam.Value = this.mFirstNominee.NomineeAadharVaultRefNo;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);





                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SecondNomineeAadharVaultRefNo";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.NomineeAadharVaultRefNo != null)
                    oParam.Value = this.mSecondNominee.NomineeAadharVaultRefNo;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);



                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@SECONDNOMINEEVID";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mSecondNominee.NomineeVID != null)
                    oParam.Value = this.mSecondNominee.NomineeVID;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);





                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ThirdNomineeAadharVaultRefNo";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.NomineeAadharVaultRefNo != null)
                    oParam.Value = this.mThirdNominee.NomineeAadharVaultRefNo;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@THIRDNOMINEEVID";
                oParam.SqlDbType = SqlDbType.VarChar;
                if (this.mThirdNominee.NomineeVID != null)
                    oParam.Value = this.mThirdNominee.NomineeVID;
                else
                    oParam.Value = DBNull.Value;
                oCommand.Parameters.Add(oParam);




                //End
                oCommand.ExecuteNonQuery();
                //update key_value 
                if (isNewNominee)
                {
                    oCommand.CommandText = "UPDATE KEY_VALUE SET  VALUE = " + (nomineeRegNumber + 1) + " WHERE [KEY] LIKE 'NOMINEE_REG_NO'";
                    oCommand.ExecuteNonQuery();
                }
                retVal = true;
            }
            catch (Exception ex)
            {

                try
                {
                    this.Transaction.Rollback();
                }
                catch { }
                this.mLastError.Message = "In function AddNominee" + Global.GetErrorMsg("ERR00050.2.2");
                this.mLastError.Details = ex;//.Message + ex.StackTrace ; 
                retVal = false;
            }
            return (retVal);
        }

        public bool AddNominee(string sUserId , ref string InputXMLNomineeDetails)
        {
//            string InputXMLNomineeDetails = "";
            string strUpdateNomineeDetails = "";
            int nomineeRegNumber = 0;
            bool isNewNominee = false;
            int count;
            bool retVal = false;
            this.mLastError = null;
            try
            {
                System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
                if (this.Transaction != null)
                    oCommand.Transaction = this.Transaction;
                // remove all nominees 
                string strRemovAllNominees;
                if (this.AcctOpenInsertModeSP.ToString().Trim() != "Y")
            {
                    oCommand.CommandText = "UPDATE KEY_VALUE WITH(ROWLOCK) SET VALUE = value WHERE [KEY] = 'NOMINEE_REG_NO'";
                oCommand.Connection = this.mConnNSDL;
                oCommand.ExecuteNonQuery();

                
                oCommand.CommandText = "SELECT isnull(NOMINEE_REG_NO,0) FROM  TMP_NOMINEE_REGISTER WHERE ACCT_ID = '" + this.mAcctID + "'";
                oCommand.Connection = this.mConnNSDL;
                nomineeRegNumber = oCommand.ExecuteScalar() == null ? 0 : Convert.ToInt32(oCommand.ExecuteScalar());

                if (nomineeRegNumber == 0)
        {
                    isNewNominee = true;
                    oCommand.CommandText = "SELECT VALUE FROM KEY_VALUE WHERE [KEY] = 'NOMINEE_REG_NO'";
                    oCommand.Connection = this.mConnNSDL;
                    nomineeRegNumber = System.Int32.Parse(oCommand.ExecuteScalar().ToString());
        }

                strRemovAllNominees = "DELETE  FROM TMP_NOMINEE_REGISTER WHERE ACCT_ID = '" + this.mAcctID + "'";



                oCommand.CommandText = strRemovAllNominees;
                oCommand.Connection = this.mConnNSDL;
                oCommand.ExecuteNonQuery();
                    }

                // add new nominees 
                ArrayList alstUpdateNomineeRegister = new ArrayList();
                string strUpdateNomineeRegister = "";
                char Minor;
                if (this.FirstNominee.IsMinor)
                    Minor = 'Y';
                    else
                    Minor = 'N';
                // get Nominee Registration number 

                string minorDOB = "";
                if (this.bFirstNominee)
                    {
                    if (this.mFirstNominee.Date == DateTime.MinValue)
                        minorDOB = "null";
                    else
                        minorDOB = "'" + this.mFirstNominee.Date.ToString("yyyy-MM-dd") + "'";
                    }
                string secminorDOB = "";
                if (this.bSecondNominee)
            {
                    if (this.mSecondNominee.Date == DateTime.MinValue)
                        secminorDOB = "null";
                    else
                        secminorDOB = "'" + this.mSecondNominee.Date.ToString("yyyy-MM-dd") + "'";
            }
                string thirdminorDOB = "";
                if (this.bThirdNominee)
            {
                    if (this.mThirdNominee.Date == DateTime.MinValue)
                        thirdminorDOB = "null";
                else
                        thirdminorDOB = "'" + this.mThirdNominee.Date.ToString("yyyy-MM-dd") + "'";
            }


                alstUpdateNomineeRegister.Add("NOMINEE_REG_NO = " + nomineeRegNumber);
                alstUpdateNomineeRegister.Add("ACCT_ID = '" + this.mAcctID + "'");
                alstUpdateNomineeRegister.Add("CLIENT_ID = NULL");
                if (this.mFirstNominee.Name != null)
                    alstUpdateNomineeRegister.Add("NAME = '" + this.mFirstNominee.Name + "'");
                else
                    alstUpdateNomineeRegister.Add("NAME = NULL");
                if (this.mFirstNominee.Address1 != null)
                    alstUpdateNomineeRegister.Add("ADDRESS1 = '" + this.mFirstNominee.Address1 + "'");
                else
                    alstUpdateNomineeRegister.Add("ADDRESS1 = NULL");
                if (this.mFirstNominee.Address2 != null)
                    alstUpdateNomineeRegister.Add("ADDRESS2 = '" + this.mFirstNominee.Address2 + "'");
                else
                    alstUpdateNomineeRegister.Add("ADDRESS2 = NULL");
                if (this.mFirstNominee.Address3 != null)
                    alstUpdateNomineeRegister.Add("ADDRESS3 = '" + this.mFirstNominee.Address3 + "'");
                else
                    alstUpdateNomineeRegister.Add("ADDRESS3 = NULL");
                if (this.mFirstNominee.Address4 != null)
                    alstUpdateNomineeRegister.Add("ADDRESS4 = '" + this.mFirstNominee.Address4 + "'");
                else
                    alstUpdateNomineeRegister.Add("ADDRESS4 = NULL");
                if (this.mFirstNominee.ZIP != null)
                    alstUpdateNomineeRegister.Add("PIN = '" + this.mFirstNominee.ZIP + "'");
                else
                    alstUpdateNomineeRegister.Add("PIN = NULL");
            try
            {
                    alstUpdateNomineeRegister.Add("RELATIONSHIP_CODE = '" + this.mFirstNominee.RelationShip + "'");
                }
                catch
                {
                    alstUpdateNomineeRegister.Add("RELATIONSHIP_CODE = NULL");
            }
                if (this.mFirstNominee.IsMinor)
                    alstUpdateNomineeRegister.Add("IS_MINOR = 'Y'");
                else
                    alstUpdateNomineeRegister.Add("IS_MINOR = 'N'");
                if (this.mFirstNominee.Date == DateTime.MinValue)
                    alstUpdateNomineeRegister.Add("DOB = NULL");
                else
                    alstUpdateNomineeRegister.Add("DOB = '" + this.mFirstNominee.Date.ToString("yyyy-MM-dd") + "'");
                alstUpdateNomineeRegister.Add("REGISTRATION_DT = '" + DateTime.Now.ToString("yyyy-MM-dd") + "'");
                alstUpdateNomineeRegister.Add("IS_CANCELED = 'N'");
                alstUpdateNomineeRegister.Add("ENTRY_BY = '" + sUserId + "'");
                alstUpdateNomineeRegister.Add("ENTRY_ON = '" + DateTime.Now.ToString("yyyy-MM-dd") + "'");

                if (this.mFirstNominee.MinorNomineeGuardianName != null)
                    alstUpdateNomineeRegister.Add("MINOR_NOMINEE_GUARDIAN_NAME = '" + this.mFirstNominee.MinorNomineeGuardianName.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_NOMINEE_GUARDIAN_NAME = NULL");

                if (this.mFirstNominee.MinorNomineeGuardianAddress1 != null)
                    alstUpdateNomineeRegister.Add("MINOR_NOMINEE_GUARDIAN_ADDR1 = '" + this.mFirstNominee.MinorNomineeGuardianAddress1.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_NOMINEE_GUARDIAN_ADDR1 = NULL");

                if (this.mFirstNominee.MinorNomineeGuardianAddress2 != null)
                    alstUpdateNomineeRegister.Add("MINOR_NOMINEE_GUARDIAN_ADDR2 = '" + this.mFirstNominee.MinorNomineeGuardianAddress2.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_NOMINEE_GUARDIAN_ADDR2 = NULL");

                if (this.mFirstNominee.MinorNomineeGuardianAddress3 != null)
                    alstUpdateNomineeRegister.Add("MINOR_NOMINEE_GUARDIAN_ADDR3 = '" + this.mFirstNominee.MinorNomineeGuardianAddress3.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_NOMINEE_GUARDIAN_ADDR3 = NULL");

                if (this.mFirstNominee.MinorNomineeGuardianAddress4 != null)
                    alstUpdateNomineeRegister.Add("MINOR_NOMINEE_GUARDIAN_ADDR4 = '" + this.mFirstNominee.MinorNomineeGuardianAddress4.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_NOMINEE_GUARDIAN_ADDR4 = NULL");

                if (this.mFirstNominee.MinorNomineeGuardianPin != null)
                    alstUpdateNomineeRegister.Add("MINOR_NOMINEE_GUARDIAN_PIN = '" + this.mFirstNominee.MinorNomineeGuardianPin.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_NOMINEE_GUARDIAN_PIN = NULL");
                if (this.mFirstNominee.NomineeSharePercentage == 0)
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_SHARE_PERCENTAGE = NULL");
                else
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_SHARE_PERCENTAGE = " + this.mFirstNominee.NomineeSharePercentage);
                if (this.mFirstNominee.NomineeMobileNo != null)
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_MOBILE_NO = '" + this.mFirstNominee.NomineeMobileNo + "'");
                else
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_MOBILE_NO = NULL");
                if (this.mFirstNominee.NomineePhoneNo != null)
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_PHONE_NO = '" + this.mFirstNominee.NomineePhoneNo + "'");
                else
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_PHONE_NO = NULL");
                if (this.mFirstNominee.NomineeFax != null)
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_FAX = '" + this.mFirstNominee.NomineeFax + "'");
                else
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_FAX = NULL");
                if (this.mFirstNominee.NomineeEmailId != null)
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_EMAIL_ID = '" + this.mFirstNominee.NomineeEmailId + "'");
                else
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_EMAIL_ID = NULL");
                if (this.mFirstNominee.NomineeAadhar != null)
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_AADHAR = '" + this.mFirstNominee.NomineeAadhar + "'");
                else
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_AADHAR = NULL");
                if (this.mFirstNominee.NomineePan != null)
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_PAN = '" + this.mFirstNominee.NomineePan + "'");
                else
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_PAN = NULL");
                if (this.mFirstNominee.NomineeBankAcctNo != null)
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_BANK_ACCT_NO = '" + this.mFirstNominee.NomineeBankAcctNo + "'");
                else
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_BANK_ACCT_NO = NULL");
                if (this.mFirstNominee.NomineeBankAcctType == 0)
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_BANK_ACCT_TYPE = NULL");
                else
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_BANK_ACCT_TYPE = '" + this.mFirstNominee.NomineeBankAcctType + "'");
                if (this.mFirstNominee.NomineeBankCode != null)
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_BANK_CODE = '" + this.mFirstNominee.NomineeBankCode + "'");
                else
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_BANK_CODE = NULL");
                if (this.mFirstNominee.NomineeBankAcctName != null)
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_BANK_NAME = '" + this.mFirstNominee.NomineeBankAcctName + "'");
                else
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_BANK_NAME = NULL");
                if (this.mFirstNominee.NomineeClientId != null)
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_CLIENT_ID = '" + this.mFirstNominee.NomineeClientId + "'");
                else
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_CLIENT_ID = NULL");
                if (this.mFirstNominee.SharePercentageEqualityFlag != null)
                    alstUpdateNomineeRegister.Add("SHARE_PERCENTAGE_EQUALITY_FLAG = '" + this.mFirstNominee.SharePercentageEqualityFlag.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("SHARE_PERCENTAGE_EQUALITY_FLAG = '" + this.mFirstNominee.SharePercentageEqualityFlag.ToString() + "'");
                if (this.mFirstNominee.MinorNomineeGuardianMobile != null)
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE = '" + this.mFirstNominee.MinorNomineeGuardianMobile.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE = NULL");
                if (this.mFirstNominee.MinorNomineeGuardianPhone != null)
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_PHONE = '" + this.mFirstNominee.MinorNomineeGuardianPhone.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_PHONE = NULL");
                if (this.mFirstNominee.MinorNomineeGuardianFax != null)
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_FAX = '" + this.mFirstNominee.MinorNomineeGuardianFax.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_FAX = NULL");
                if (this.mFirstNominee.MinorNomineeGuardianEmail != null)
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL = '" + this.mFirstNominee.MinorNomineeGuardianEmail.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL = NULL");
                if (this.mFirstNominee.MinorNomineeGuardianAadhar != null)
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR = '" + this.mFirstNominee.MinorNomineeGuardianAadhar.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR = NULL");
                if (this.mFirstNominee.MinorNomineeGuardianPan != null)
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_PAN = '" + this.mFirstNominee.MinorNomineeGuardianPan.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_PAN = NULL");
                if (this.mSecondNominee.Name != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_NAME = '" + this.mSecondNominee.Name + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_NAME = NULL");
                if (this.mSecondNominee.Address1 != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_ADDRESS1 = '" + this.mSecondNominee.Address1 + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_ADDRESS1 = NULL");
                if (this.mSecondNominee.Address2 != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_ADDRESS2 = '" + this.mSecondNominee.Address2 + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_ADDRESS2 = NULL");
                if (this.mSecondNominee.Address3 != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_ADDRESS3 = '" + this.mSecondNominee.Address3 + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_ADDRESS3 = NULL");
                if (this.mSecondNominee.Address4 != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_ADDRESS4 = '" + this.mSecondNominee.Address4 + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_ADDRESS4 = NULL");
                if (this.mSecondNominee.ZIP != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_PIN = '" + this.mSecondNominee.ZIP + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_PIN = NULL");
            try
            {
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_RELATIONSHIP_CODE = '" + this.mSecondNominee.RelationShip + "'");
                    }
                catch
                    {
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_RELATIONSHIP_CODE = NULL");
                    }
                if (this.mSecondNominee.IsMinor)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_IS_MINOR = 'Y'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_IS_MINOR = 'N'");
                if (this.mSecondNominee.Date == DateTime.MinValue)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_DOB = NULL");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_DOB = '" + this.mSecondNominee.Date.ToString("yyyy-MM-dd") + "'");
                if (mSecondNominee.NomineeSharePercentage == 0)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_SHARE_PERCENTAGE = NULL");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_SHARE_PERCENTAGE = " + this.mSecondNominee.NomineeSharePercentage);
                if (this.mSecondNominee.NomineeMobileNo != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_MOBILE_NO = '" + this.mSecondNominee.NomineeMobileNo + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_MOBILE_NO = NULL");
                if (this.mSecondNominee.NomineePhoneNo != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_PHONE_NO = '" + this.mSecondNominee.NomineePhoneNo + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_PHONE_NO = NULL");
                if (this.mSecondNominee.NomineeFax != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_FAX = '" + this.mSecondNominee.NomineeFax + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_FAX = NULL");
                if (this.mSecondNominee.NomineeEmailId != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_EMAIL_ID = '" + this.mSecondNominee.NomineeEmailId + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_EMAIL_ID = NULL");
                if (this.mSecondNominee.NomineeAadhar != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_AADHAR = '" + this.mSecondNominee.NomineeAadhar + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_AADHAR = NULL");
                if (this.mSecondNominee.NomineePan != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_PAN = '" + this.mSecondNominee.NomineePan + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_PAN = NULL");
                if (this.mSecondNominee.NomineeBankAcctNo != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_BANK_ACCT_NO = '" + this.mSecondNominee.NomineeBankAcctNo + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_BANK_ACCT_NO = NULL");
                if (this.mSecondNominee.NomineeBankAcctType == 0)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_BANK_ACCT_TYPE = NULL");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_BANK_ACCT_TYPE = '" + this.mSecondNominee.NomineeBankAcctType + "'");
                if (this.mSecondNominee.NomineeBankCode != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_BANK_CODE = '" + this.mSecondNominee.NomineeBankCode + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_BANK_CODE = NULL");
                if (this.mSecondNominee.NomineeBankAcctName != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_BANK_NAME = '" + this.mSecondNominee.NomineeBankAcctName + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_BANK_NAME = NULL");
                if (this.mSecondNominee.NomineeClientId != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_CLIENT_ID = '" + this.mSecondNominee.NomineeClientId + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_CLIENT_ID = NULL");
                if (this.mSecondNominee.FirstSecondGuardianSameFlag == "Y")
                    alstUpdateNomineeRegister.Add("FIRST_SECOND_GUARDIAN_SAME_FLAG = 'Y'");
                else
                    alstUpdateNomineeRegister.Add("FIRST_SECOND_GUARDIAN_SAME_FLAG = 'N'");
                if (this.mSecondNominee.MinorNomineeGuardianName != null)
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_NAME = '" + this.mSecondNominee.MinorNomineeGuardianName.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_NAME = NULL");
                if (this.mSecondNominee.MinorNomineeGuardianAddress1 != null)
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1 = '" + this.mSecondNominee.MinorNomineeGuardianAddress1.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1 = NULL");
                if (this.mSecondNominee.MinorNomineeGuardianAddress2 != null)
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2 = '" + this.mSecondNominee.MinorNomineeGuardianAddress2.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2 = NULL");
                if (this.mSecondNominee.MinorNomineeGuardianAddress3 != null)
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3 = '" + this.mSecondNominee.MinorNomineeGuardianAddress3.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3 = NULL");
                if (this.mSecondNominee.MinorNomineeGuardianAddress4 != null)
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4 = '" + this.mSecondNominee.MinorNomineeGuardianAddress4.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4 = NULL");
                if (this.mSecondNominee.MinorNomineeGuardianPin != null)
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_PIN = '" + this.mSecondNominee.MinorNomineeGuardianPin.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_PIN = NULL");
                if (this.mSecondNominee.MinorNomineeGuardianMobile != null)
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE = '" + this.mSecondNominee.MinorNomineeGuardianMobile.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE = NULL");
                if (this.mSecondNominee.MinorNomineeGuardianPhone != null)
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_PHONE = '" + this.mSecondNominee.MinorNomineeGuardianPhone.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_PHONE = NULL");
                if (this.mSecondNominee.MinorNomineeGuardianFax != null)
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_FAX = '" + this.mSecondNominee.MinorNomineeGuardianFax.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_FAX = NULL");
                if (this.mSecondNominee.MinorNomineeGuardianEmail != null)
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL = '" + this.mSecondNominee.MinorNomineeGuardianEmail.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL = NULL");
                if (this.mSecondNominee.MinorNomineeGuardianAadhar != null)
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR = '" + this.mSecondNominee.MinorNomineeGuardianAadhar.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR = NULL");
                if (this.mSecondNominee.MinorNomineeGuardianPan != null)
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR = '" + this.mSecondNominee.MinorNomineeGuardianPan.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR = NULL");
                if (this.mThirdNominee.Name != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_NAME = '" + this.mThirdNominee.Name + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_NAME = NULL");
                if (this.mThirdNominee.Address1 != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_ADDRESS1 = '" + this.mThirdNominee.Address1 + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_ADDRESS1 = NULL");
                if (this.mThirdNominee.Address2 != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_ADDRESS2 = '" + this.mThirdNominee.Address2 + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_ADDRESS2 = NULL");
                if (this.mThirdNominee.Address3 != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_ADDRESS3 = '" + this.mThirdNominee.Address3 + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_ADDRESS3 = NULL");
                if (this.mThirdNominee.Address4 != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_ADDRESS4 = '" + this.mThirdNominee.Address4 + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_ADDRESS4 = NULL");
                if (this.mThirdNominee.ZIP != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_PIN = '" + this.mThirdNominee.ZIP + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_PIN = NULL");
                try
                    {
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_RELATIONSHIP_CODE = '" + this.mThirdNominee.RelationShip + "'");
                    }
                catch
                    {
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_RELATIONSHIP_CODE = NULL");
                    }
                if (this.mThirdNominee.IsMinor)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_IS_MINOR = 'Y'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_IS_MINOR = 'N'");
                if (this.mThirdNominee.Date == DateTime.MinValue)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_DOB = NULL");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_DOB = '" + this.mThirdNominee.Date.ToString("yyyy-MM-dd") + "'");
                if (this.mThirdNominee.NomineeSharePercentage == 0)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_SHARE_PERCENTAGE = NULL");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_SHARE_PERCENTAGE = " + this.mThirdNominee.NomineeSharePercentage);
                if (this.mThirdNominee.NomineeMobileNo != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_MOBILE_NO = '" + this.mThirdNominee.NomineeMobileNo + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_MOBILE_NO = NULL");
                if (this.mThirdNominee.NomineePhoneNo != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_PHONE_NO = '" + this.mThirdNominee.NomineePhoneNo + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_PHONE_NO = NULL");
                if (this.mThirdNominee.NomineeFax != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_FAX = '" + this.mThirdNominee.NomineeFax + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_FAX = NULL");
                if (this.mThirdNominee.NomineeEmailId != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_EMAIL_ID = '" + this.mThirdNominee.NomineeEmailId + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_EMAIL_ID = NULL");
                if (this.mThirdNominee.NomineeAadhar != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_AADHAR = '" + this.mThirdNominee.NomineeAadhar + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_AADHAR = NULL");
                if (this.mThirdNominee.NomineePan != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_PAN = '" + this.mThirdNominee.NomineePan + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_PAN = NULL");
                if (this.mThirdNominee.NomineeBankAcctNo != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_BANK_ACCT_NO = '" + this.mThirdNominee.NomineeBankAcctNo + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_BANK_ACCT_NO = NULL");
                if (this.mThirdNominee.NomineeBankAcctType == 0)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_BANK_ACCT_TYPE = NULL");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_BANK_ACCT_TYPE = '" + this.mThirdNominee.NomineeBankAcctType + "'");
                if (this.mThirdNominee.NomineeBankCode != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_BANK_CODE = '" + this.mThirdNominee.NomineeBankCode + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_BANK_CODE = NULL");
                if (this.mThirdNominee.NomineeBankAcctName != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_BANK_NAME = '" + this.mThirdNominee.NomineeBankAcctName + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_BANK_NAME = NULL");
                if (this.mThirdNominee.NomineeClientId != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_CLIENT_ID = '" + this.mThirdNominee.NomineeClientId + "'");
                else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_CLIENT_ID = NULL");
                if (this.mThirdNominee.FirstThirdGuardianSameFlag == "Y")
                    alstUpdateNomineeRegister.Add("FIRST_THIRD_GUARDIAN_SAME_FLAG = 'Y'");
                else
                    alstUpdateNomineeRegister.Add("FIRST_THIRD_GUARDIAN_SAME_FLAG = 'N'");

                if (this.mThirdNominee.MinorNomineeGuardianName != null)
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_NAME = '" + this.mThirdNominee.MinorNomineeGuardianName.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_NAME = NULL");

                if (this.mThirdNominee.MinorNomineeGuardianAddress1 != null)
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1 = '" + this.mThirdNominee.MinorNomineeGuardianAddress1.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1 = NULL");

                if (this.mThirdNominee.MinorNomineeGuardianAddress2 != null)
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2 = '" + this.mThirdNominee.MinorNomineeGuardianAddress2.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2 = NULL");

                if (this.mThirdNominee.MinorNomineeGuardianAddress3 != null)
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3 = '" + this.mThirdNominee.MinorNomineeGuardianAddress3.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3 = NULL");

                if (this.mThirdNominee.MinorNomineeGuardianAddress4 != null)
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4 = '" + this.mThirdNominee.MinorNomineeGuardianAddress4.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4 = NULL");

                if (this.mThirdNominee.MinorNomineeGuardianPin != null)
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_PIN = '" + this.mThirdNominee.MinorNomineeGuardianPin.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_PIN = NULL");
                if (this.mThirdNominee.MinorNomineeGuardianMobile != null)
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE = '" + this.mThirdNominee.MinorNomineeGuardianMobile.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE = NULL");
                if (this.mThirdNominee.MinorNomineeGuardianPhone != null)
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_PHONE = '" + this.mThirdNominee.MinorNomineeGuardianPhone.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_PHONE = NULL");
                if (this.mThirdNominee.MinorNomineeGuardianFax != null)
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_FAX = '" + this.mThirdNominee.MinorNomineeGuardianFax.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_FAX = NULL");
                if (this.mThirdNominee.MinorNomineeGuardianEmail != null)
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL = '" + this.mThirdNominee.MinorNomineeGuardianEmail.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL = NULL");
                if (this.mThirdNominee.MinorNomineeGuardianAadhar != null)
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR = '" + this.mThirdNominee.MinorNomineeGuardianAadhar.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR = NULL");
                if (this.mThirdNominee.MinorNomineeGuardianPan != null)
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_PAN = '" + this.mThirdNominee.MinorNomineeGuardianPan.ToString() + "'");
                else
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_PAN = NULL");
                if (this.mFirstNominee.NomineeAadharVaultRefNo != null)
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_AADHAR_VAULT_NO = '" + this.mFirstNominee.NomineeAadharVaultRefNo + "'");
                else
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_AADHAR_VAULT_NO = NULL");
                if (this.mSecondNominee.NomineeAadharVaultRefNo != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_AADHAR_VAULT_NO = '" + this.mSecondNominee.NomineeAadharVaultRefNo + "'");
                else
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_AADHAR_VAULT_NO = NULL");
                if (this.mThirdNominee.NomineeAadharVaultRefNo != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_AADHAR_VAULT_NO = '" + this.mThirdNominee.NomineeAadharVaultRefNo + "'");
                    else
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_AADHAR_VAULT_NO = NULL");
                if (this.mFirstNominee.MinorNomineeGuardianAadharVaultRefNo != null)
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO = '" + this.mFirstNominee.MinorNomineeGuardianAadharVaultRefNo.ToString() + "'");
                    else
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO = NULL");
                if (this.mSecondNominee.MinorNomineeGuardianAadharVaultRefNo != null)
                    alstUpdateNomineeRegister.Add("MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO = '" + this.mSecondNominee.MinorNomineeGuardianAadharVaultRefNo.ToString() + "'");
                    else
                    alstUpdateNomineeRegister.Add("MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO = NULL");
                if (this.mThirdNominee.MinorNomineeGuardianAadharVaultRefNo != null)
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO = '" + this.mThirdNominee.MinorNomineeGuardianAadharVaultRefNo.ToString() + "'");
					else 
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO = NULL");
                if (this.mFirstNominee.NomineeVID != null)
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_VID = '" + this.mFirstNominee.NomineeVID + "'");
                else
                    alstUpdateNomineeRegister.Add("FIRST_NOMINEE_VID = NULL");
                if (this.mSecondNominee.NomineeVID != null)
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_VID = '" + this.mSecondNominee.NomineeVID + "'");
					else 
                    alstUpdateNomineeRegister.Add("SECOND_NOMINEE_VID = NULL");
                if (this.mThirdNominee.NomineeVID != null)
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_VID = '" + this.mThirdNominee.NomineeVID + "'");
					else 
                    alstUpdateNomineeRegister.Add("THIRD_NOMINEE_VID = NULL");
                if (this.mFirstNominee.NomineeMInorVID != null)
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_VID = '" + this.mFirstNominee.NomineeMInorVID.ToString() + "'");
					else 
                    alstUpdateNomineeRegister.Add("MINOR_FIRST_NOMINEE_GUARDIAN_VID = NULL");
                if (this.mSecondNominee.NomineeMInorVID != null)
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_VID = '" + this.mSecondNominee.NomineeMInorVID.ToString() + "'");
					else 
                    alstUpdateNomineeRegister.Add("MINOR_SECOND_NOMINEE_GUARDIAN_VID = NULL");
                if (this.mThirdNominee.NomineeMInorVID != null)
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_VID = '" + this.mThirdNominee.NomineeMInorVID.ToString() + "'");
					else 
                    alstUpdateNomineeRegister.Add("MINOR_THIRD_NOMINEE_GUARDIAN_VID = NULL");





                //chandni 
                strUpdateNomineeDetails = "INSERT INTO TMP_NOMINEE_REGISTER "
                    + "("
                    + " NOMINEE_REG_NO ,ACCT_ID, "
                    + "CLIENT_ID,NAME,"
                    + "ADDRESS1,	ADDRESS2,"
                    + "	ADDRESS3,ADDRESS4,"
                    + "	PIN,RELATIONSHIP_CODE,"
                    + "	IS_MINOR,DOB,"
                    + "	REGISTRATION_DT,IS_CANCELED,ENTRY_BY,ENTRY_ON,"
                    + "	MINOR_NOMINEE_GUARDIAN_NAME,"
                    + "	MINOR_NOMINEE_GUARDIAN_ADDR1,"
                    + "	MINOR_NOMINEE_GUARDIAN_ADDR2,"
                    + "	MINOR_NOMINEE_GUARDIAN_ADDR3,"
                    + "	MINOR_NOMINEE_GUARDIAN_ADDR4,"
                    + "	MINOR_NOMINEE_GUARDIAN_PIN,"
                    + "FIRST_NOMINEE_SHARE_PERCENTAGE,"
                    + "FIRST_NOMINEE_MOBILE_NO,"
                    + "FIRST_NOMINEE_PHONE_NO,"
                    + "FIRST_NOMINEE_FAX,"
                    + "FIRST_NOMINEE_EMAIL_ID,"
                    + "FIRST_NOMINEE_AADHAR,"
                    + "FIRST_NOMINEE_PAN,"
                    + "FIRST_NOMINEE_BANK_ACCT_NO,"
                    + "FIRST_NOMINEE_BANK_ACCT_TYPE,"
                    + "FIRST_NOMINEE_BANK_CODE,"
                    + "FIRST_NOMINEE_BANK_NAME,"
                    + "FIRST_NOMINEE_CLIENT_ID,"
                    + "SHARE_PERCENTAGE_EQUALITY_FLAG,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_PHONE,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_FAX,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_PAN,"
                    + "SECOND_NOMINEE_NAME,"
                    + "SECOND_NOMINEE_ADDRESS1,"
                    + "SECOND_NOMINEE_ADDRESS2,"
                    + "SECOND_NOMINEE_ADDRESS3,"
                    + "SECOND_NOMINEE_ADDRESS4,"
                    + "SECOND_NOMINEE_PIN,"
                    + "SECOND_NOMINEE_RELATIONSHIP_CODE,"
                    + "SECOND_NOMINEE_IS_MINOR,"
                    + "SECOND_NOMINEE_DOB,"
                    + "SECOND_NOMINEE_SHARE_PERCENTAGE,"
                    + "SECOND_NOMINEE_MOBILE_NO,"
                    + "SECOND_NOMINEE_PHONE_NO,"
                    + "SECOND_NOMINEE_FAX,"
                    + "SECOND_NOMINEE_EMAIL_ID,"
                    + "SECOND_NOMINEE_AADHAR,"
                    + "SECOND_NOMINEE_PAN,"
                    + "SECOND_NOMINEE_BANK_ACCT_NO,"
                    + "SECOND_NOMINEE_BANK_ACCT_TYPE,"
                    + "SECOND_NOMINEE_BANK_CODE,"
                    + "SECOND_NOMINEE_BANK_NAME,"
                    + "SECOND_NOMINEE_CLIENT_ID,"
                    + "FIRST_SECOND_GUARDIAN_SAME_FLAG,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_NAME,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_PIN,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_PHONE,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_FAX,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_PAN,"
                     + "THIRD_NOMINEE_NAME,"
                    + "THIRD_NOMINEE_ADDRESS1,"
                    + "THIRD_NOMINEE_ADDRESS2,"
                    + "THIRD_NOMINEE_ADDRESS3,"
                    + "THIRD_NOMINEE_ADDRESS4,"
                    + "THIRD_NOMINEE_PIN,"
                    + "THIRD_NOMINEE_RELATIONSHIP_CODE,"
                    + "THIRD_NOMINEE_IS_MINOR,"
                    + "THIRD_NOMINEE_DOB,"
                    + "THIRD_NOMINEE_SHARE_PERCENTAGE,"
                    + "THIRD_NOMINEE_MOBILE_NO,"
                    + "THIRD_NOMINEE_PHONE_NO,"
                    + "THIRD_NOMINEE_FAX,"
                    + "THIRD_NOMINEE_EMAIL_ID,"
                    + "THIRD_NOMINEE_AADHAR,"
                    + "THIRD_NOMINEE_PAN,"
                    + "THIRD_NOMINEE_BANK_ACCT_NO,"
                    + "THIRD_NOMINEE_BANK_ACCT_TYPE,"
                    + "THIRD_NOMINEE_BANK_CODE,"
                    + "THIRD_NOMINEE_BANK_NAME,"
                    + "THIRD_NOMINEE_CLIENT_ID,"
                    + "FIRST_THIRD_GUARDIAN_SAME_FLAG,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_NAME,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_PIN,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_PHONE,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_FAX,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_PAN,"
                    + "FIRST_NOMINEE_AADHAR_VAULT_NO,"
                    + "SECOND_NOMINEE_AADHAR_VAULT_NO,"
                    + "THIRD_NOMINEE_AADHAR_VAULT_NO,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO,"
                    + "MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO,"
                    + "FIRST_NOMINEE_VID,"
                    + "SECOND_NOMINEE_VID,"
                    + "THIRD_NOMINEE_VID,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_VID,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_VID,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_VID"
                    + "	)"
                    + " VALUES " + "(";
                /*"@NOMINEE_REG_NO ,@ACCT_ID, "
                + "@CLIENT_ID, @NAME,"
                + "@ADDRESS1,	@ADDRESS2,"
                + "@ADDRESS3,@ADDRESS4,"
                + "@PIN,@RELATIONSHIP_CODE,"
                + "@IS_MINOR,	@DOB,"
                + "@REGISTRATION_DT,@IS_CANCELED,"
                + "@ENTRY_BY,@ENTRY_ON,@MnrNomGrdName,@MnrNomGrdAdd1,@MnrNomGrdAdd2,@MnrNomGrdAdd3,@MnrNomGrdAdd4,@MnrNomGrdPin,"
                + "@NomineeSharePercentage,@NomineeMobileNo,@NomineePhoneNo,@NomineeFax,@NomineeEmailId,@NomineeAadhar,@NomineePan,"
                + "@NomineeBankAcctNo,@NomineeBankAcctType,@NomineeBankCode,@NomineeBankName ,@NomineeClientId,@SharePercentageEqualityFlag,"
                + "@MinorNomineeGuardianMobile,@MinorNomineeGuardianPhone,@MinorFirstNomineeGuardianFax,@MinorNomineeGuardianEmail,@MinorNomineeGuardianAadhar,"
                + "@MinorNomineeGuardianPan,@SecondNomineeNAME,@SecondNomineeADDRESS1,@SecondNomineeADDRESS2,@SecondNomineeADDRESS3,"
                + "@SecondNomineeADDRESS4,@SecondNomineePIN,@SecondNomineeRELATIONSHIP_CODE,@SecondNomineeIS_MINOR,"
                + "@SecondNomineeDOB,@SecondNomineeSharePercentage,@SecondNomineeMobileNo,@SecondNomineePhoneNo,@SecondNomineeFax,@SecondNomineeEmailId,"
                + "@SecondNomineeAadhar,@SecondNomineePan,@SecondNomineeBankAcctNo,@SecondNomineeBankAcctType,@SecondNomineeBankCode,@SecondNomineeBankName,@SecondNomineeClientId,"
                + "@FirstSecondGuardianSameFlag,@MnrSecNomGrdName,@MnrSecNomGrdAdd1,@MnrSecNomGrdAdd2,@MnrSecNomGrdAdd3,@MnrSecNomGrdAdd4,"
                + "@MnrSecNomGrdPin,@MinorSecNomineeGuardianMobile,@MinorSecNomineeGuardianPhone,@MinorSecNomineeGuardianFax,"
                + "@MinorSecNomineeGuardianEmail,@MinorSecNomineeGuardianAadhar,@MinorSecNomineeGuardianPan,"
                + "@ThirdNomineeNAME,@ThirdNomineeADDRESS1,@ThirdNomineeADDRESS2,@ThirdNomineeADDRESS3,@ThirdNomineeADDRESS4,"
                + "@ThirdNomineePIN,@ThirdNomineeRELATIONSHIP_CODE,@ThirdNomineeIS_MINOR,@ThirdNomineeDOB,"
                + "@ThirdNomineeSharePercentage,@ThirdNomineeMobileNo,@ThirdNomineePhoneNo,@ThirdNomineeFax,"
                + "@ThirdNomineeEmailId,@ThirdNomineeAadhar,@ThirdNomineePan,@ThirdNomineeBankAcctNo,@ThirdNomineeBankAcctType,"
                + "@ThirdNomineeBankCode,@ThirdNomineeBankName,@ThirdNomineeClientId,@FirstThirdGuardianSameFlag,@MnrThrdNomGrdName,@MnrThrdNomGrdAdd1,"
                + "@MnrThrdNomGrdAdd2,@MnrThrdNomGrdAdd3,@MnrThrdNomGrdAdd4,@MnrThrdNomGrdPin,@MinorThrdNomineeGuardianMobile,"
                + "@MinorThrdNomineeGuardianPhone,@MinorThrdNomineeGuardianFax,@MinorThrdNomineeGuardianEmail,@MinorThrdNomineeGuardianAadhar,"
                + "@MinorThrdNomineeGuardianPan,@FirstNomineeAadharVaultRefNo,@SecondNomineeAadharVaultRefNo,@ThirdNomineeAadharVaultRefNo,"
                + "@MinorFirstNomineeGurAadharVaultRefNo,@MinorSecNomineeGurAadharVaultRefNo,@MinorThirdNomineeGurAadharVaultRefNo,@FIRSTNOMINEEVID,@SECONDNOMINEEVID,@THIRDNOMINEEVID,"
                 + "@MINORFIRSTNOMINEEGUARDIANVID,@MINORSECONDNOMINEEGUARDIANVID,@MINORTHIRDNOMINEEGUARDIAN_VID"
                + ")";


            System.Data.SqlClient.SqlParameter oParam;

            //1 NOMINEE_REG_NO
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@NOMINEE_REG_NO";
            oParam.SqlDbType = SqlDbType.Char;
            oParam.Value = nomineeRegNumber;
            oCommand.Parameters.Add(oParam);


            //2 ACCT_ID

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ACCT_ID";
            oParam.Size = 14;
            oParam.SqlDbType = SqlDbType.VarChar;
            oParam.Value = this.mAcctID;
            oCommand.Parameters.Add(oParam);

            //3+	"CLIENT_ID
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@CLIENT_ID";
            oParam.SqlDbType = SqlDbType.Int;
            oParam.Value = System.DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //NAME				 

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@NAME";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.Name != null)
                oParam.Value = this.mFirstNominee.Name;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //5 +	"ADDRESS1
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ADDRESS1";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.Address1 != null)
                oParam.Value = this.mFirstNominee.Address1;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //6 ,	ADDRESS2,"

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ADDRESS2";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.Address2 != null)
                oParam.Value = this.mFirstNominee.Address2;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //7 +"	ADDRESS3

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ADDRESS3";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.Address3 != null)
                oParam.Value = this.mFirstNominee.Address3;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //8  ,ADDRESS4,"
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ADDRESS4";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.Address4 != null)
                oParam.Value = this.mFirstNominee.Address4;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //9 +"	PIN
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@PIN";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.ZIP != null)
                oParam.Value = this.mFirstNominee.ZIP;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);


            //10 +"	IS_MINOR
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@IS_MINOR";
            oParam.SqlDbType = SqlDbType.Char;
            if (this.mFirstNominee.IsMinor)
                oParam.Value = 'Y';
            else
                oParam.Value = 'N';
            oCommand.Parameters.Add(oParam);

            //11 ,	DOB,"			 
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@DOB";
            oParam.SqlDbType = SqlDbType.DateTime;
            if (this.mFirstNominee.Date == DateTime.MinValue)
                oParam.Value = System.DBNull.Value;
            else
                oParam.Value = this.mFirstNominee.Date;
            oCommand.Parameters.Add(oParam);

            //12 +"	REGISTRATION_DT
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@REGISTRATION_DT";
            oParam.SqlDbType = SqlDbType.DateTime;
            oParam.Value = DateTime.Now;
            oCommand.Parameters.Add(oParam);



            //13 ,IS_CANCELED,"		 
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@IS_CANCELED";
            oParam.SqlDbType = SqlDbType.Char;
            oParam.Value = 'N';
            oCommand.Parameters.Add(oParam);


            //14 	ENTRY_BY
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ENTRY_BY";
            oParam.SqlDbType = SqlDbType.VarChar;
            oParam.Value = sUserId;
            oCommand.Parameters.Add(oParam);

            //15  ENTRY_ON
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ENTRY_ON";
            oParam.SqlDbType = SqlDbType.DateTime;
            oParam.Value = DateTime.Now;
            oCommand.Parameters.Add(oParam);

            //16 RELATIONSHIP_CODE			 
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@RELATIONSHIP_CODE";
            oParam.SqlDbType = SqlDbType.SmallInt;
            try
            {
                oParam.Value = this.mFirstNominee.RelationShip;
            }
            catch
            {
                oParam.Value = DBNull.Value;
                    }
            oCommand.Parameters.Add(oParam);



            oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdName", SqlDbType.VarChar, 45));
            oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdAdd1", SqlDbType.VarChar, 36));
            oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdAdd2", SqlDbType.VarChar, 36));
            oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdAdd3", SqlDbType.VarChar, 36));
            oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdAdd4", SqlDbType.VarChar, 36));
            oCommand.Parameters.Add(new SqlParameter("@MnrNomGrdPin", SqlDbType.VarChar, 7));

            oCommand.Parameters.Add(new SqlParameter("@MinorNomineeGuardianMobile", SqlDbType.VarChar, 13));
            oCommand.Parameters.Add(new SqlParameter("@MinorNomineeGuardianPhone", SqlDbType.VarChar, 24));
            oCommand.Parameters.Add(new SqlParameter("@MinorFirstNomineeGuardianFax", SqlDbType.VarChar, 24));
            oCommand.Parameters.Add(new SqlParameter("@MinorNomineeGuardianEmail", SqlDbType.VarChar, 50));
            oCommand.Parameters.Add(new SqlParameter("@MinorNomineeGuardianAadhar", SqlDbType.VarChar, 12));
            oCommand.Parameters.Add(new SqlParameter("@MinorNomineeGuardianPan", SqlDbType.VarChar, 30));
            oCommand.Parameters.Add(new SqlParameter("@MinorFirstNomineeGurAadharVaultRefNo", SqlDbType.VarChar, 100));
            oCommand.Parameters.Add(new SqlParameter("@MINORFIRSTNOMINEEGUARDIANVID", SqlDbType.VarChar, 100));


            if (this.mFirstNominee.MinorNomineeGuardianName != null)
                oCommand.Parameters["@MnrNomGrdName"].Value = this.mFirstNominee.MinorNomineeGuardianName.ToString();
            else
                oCommand.Parameters["@MnrNomGrdName"].Value = DBNull.Value;

            if (this.mFirstNominee.MinorNomineeGuardianAddress1 != null)
                oCommand.Parameters["@MnrNomGrdAdd1"].Value = this.mFirstNominee.MinorNomineeGuardianAddress1.ToString();
            else
                oCommand.Parameters["@MnrNomGrdAdd1"].Value = DBNull.Value;

            if (this.mFirstNominee.MinorNomineeGuardianAddress2 != null)
                oCommand.Parameters["@MnrNomGrdAdd2"].Value = this.mFirstNominee.MinorNomineeGuardianAddress2.ToString();
            else
                oCommand.Parameters["@MnrNomGrdAdd2"].Value = DBNull.Value;

            if (this.mFirstNominee.MinorNomineeGuardianAddress3 != null)
                oCommand.Parameters["@MnrNomGrdAdd3"].Value = this.mFirstNominee.MinorNomineeGuardianAddress3.ToString();
            else
                oCommand.Parameters["@MnrNomGrdAdd3"].Value = DBNull.Value;

            if (this.mFirstNominee.MinorNomineeGuardianAddress4 != null)
                oCommand.Parameters["@MnrNomGrdAdd4"].Value = this.mFirstNominee.MinorNomineeGuardianAddress4.ToString();
            else
                oCommand.Parameters["@MnrNomGrdAdd4"].Value = DBNull.Value;

            if (this.mFirstNominee.MinorNomineeGuardianPin != null)
                oCommand.Parameters["@MnrNomGrdPin"].Value = this.mFirstNominee.MinorNomineeGuardianPin.ToString();
            else
                oCommand.Parameters["@MnrNomGrdPin"].Value = DBNull.Value;


            if (this.mFirstNominee.MinorNomineeGuardianMobile != null)
                oCommand.Parameters["@MinorNomineeGuardianMobile"].Value = this.mFirstNominee.MinorNomineeGuardianMobile.ToString();
            else
                oCommand.Parameters["@MinorNomineeGuardianMobile"].Value = DBNull.Value;

            if (this.mFirstNominee.MinorNomineeGuardianPhone != null)
                oCommand.Parameters["@MinorNomineeGuardianPhone"].Value = this.mFirstNominee.MinorNomineeGuardianPhone.ToString();
            else
                oCommand.Parameters["@MinorNomineeGuardianPhone"].Value = DBNull.Value;

            if (this.mFirstNominee.MinorNomineeGuardianFax != null)
                oCommand.Parameters["@MinorFirstNomineeGuardianFax"].Value = this.mFirstNominee.MinorNomineeGuardianFax.ToString();
            else
                oCommand.Parameters["@MinorFirstNomineeGuardianFax"].Value = DBNull.Value;

            if (this.mFirstNominee.MinorNomineeGuardianEmail != null)
                oCommand.Parameters["@MinorNomineeGuardianEmail"].Value = this.mFirstNominee.MinorNomineeGuardianEmail.ToString();
            else
                oCommand.Parameters["@MinorNomineeGuardianEmail"].Value = DBNull.Value;

            if (this.mFirstNominee.MinorNomineeGuardianAadhar != null)
                oCommand.Parameters["@MinorNomineeGuardianAadhar"].Value = this.mFirstNominee.MinorNomineeGuardianAadhar.ToString();
            else
                oCommand.Parameters["@MinorNomineeGuardianAadhar"].Value = DBNull.Value;

            if (this.mFirstNominee.MinorNomineeGuardianPan != null)
                oCommand.Parameters["@MinorNomineeGuardianPan"].Value = this.mFirstNominee.MinorNomineeGuardianPan.ToString();
            else
                oCommand.Parameters["@MinorNomineeGuardianPan"].Value = DBNull.Value;
            ///// Added bu chandni on 27/08/2018
            if (this.mFirstNominee.MinorNomineeGuardianAadharVaultRefNo != null)
                oCommand.Parameters["@MinorFirstNomineeGurAadharVaultRefNo"].Value = this.mFirstNominee.MinorNomineeGuardianAadharVaultRefNo.ToString();
            else
                oCommand.Parameters["@MinorFirstNomineeGurAadharVaultRefNo"].Value = DBNull.Value;

            ///kiran
            if (this.mFirstNominee.NomineeMInorVID != null)
                oCommand.Parameters["@MINORFIRSTNOMINEEGUARDIANVID"].Value = this.mFirstNominee.NomineeMInorVID.ToString();
            else
                oCommand.Parameters["@MINORFIRSTNOMINEEGUARDIANVID"].Value = DBNull.Value;

            //end
            //End

            ///////////////////////////////////////////Added by CHANDNI on 30/09/2016/////////////////////////////////////////////////////////////

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@NomineeSharePercentage";
            oParam.SqlDbType = SqlDbType.SmallInt;
            if (this.mFirstNominee.NomineeSharePercentage == 0)
                oParam.Value = DBNull.Value;
            else
                oParam.Value = this.mFirstNominee.NomineeSharePercentage;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@NomineeMobileNo";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.NomineeMobileNo != null)
                oParam.Value = this.mFirstNominee.NomineeMobileNo;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@FIRSTNOMINEEVID";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.NomineeVID != null)
                oParam.Value = this.mFirstNominee.NomineeVID;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);


            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@NomineePhoneNo";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.NomineePhoneNo != null)
                oParam.Value = this.mFirstNominee.NomineePhoneNo;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@NomineeFax";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.NomineeFax != null)
                oParam.Value = this.mFirstNominee.NomineeFax;
            else
                oParam.Value = DBNull.Value;

            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@NomineeEmailId";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.NomineeEmailId != null)
                oParam.Value = this.mFirstNominee.NomineeEmailId;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@NomineeAadhar";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.NomineeAadhar != null)
                oParam.Value = this.mFirstNominee.NomineeAadhar;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@NomineePan";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.NomineePan != null)
                oParam.Value = this.mFirstNominee.NomineePan;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@NomineeBankAcctNo";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.NomineeBankAcctNo != null)
                oParam.Value = this.mFirstNominee.NomineeBankAcctNo;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@NomineeBankAcctType";
            oParam.SqlDbType = SqlDbType.SmallInt;
            if (this.mFirstNominee.NomineeBankAcctType == 0)
                oParam.Value = DBNull.Value;
            else
                oParam.Value = this.mFirstNominee.NomineeBankAcctType;

            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@NomineeBankCode";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.NomineeBankCode != null)
                oParam.Value = this.mFirstNominee.NomineeBankCode;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);



            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@NomineeBankName";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.NomineeBankAcctName != null)
                oParam.Value = this.mFirstNominee.NomineeBankAcctName;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@NomineeClientId";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.NomineeClientId != null)
                oParam.Value = this.mFirstNominee.NomineeClientId;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SharePercentageEqualityFlag";
            oParam.SqlDbType = SqlDbType.VarChar;

            if (this.mFirstNominee.SharePercentageEqualityFlag != null)
                oParam.Value = this.mFirstNominee.SharePercentageEqualityFlag.ToString();
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //For Second Nominee

            //NAME				 

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeNAME";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.Name != null)
                oParam.Value = this.mSecondNominee.Name;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //5 +	"ADDRESS1
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeADDRESS1";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.Address1 != null)
                oParam.Value = this.mSecondNominee.Address1;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //6 ,	ADDRESS2,"

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeADDRESS2";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.Address2 != null)
                oParam.Value = this.mSecondNominee.Address2;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //7 +"	ADDRESS3

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeADDRESS3";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.Address3 != null)
                oParam.Value = this.mSecondNominee.Address3;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //8  ,ADDRESS4,"
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeADDRESS4";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.Address4 != null)
                oParam.Value = this.mSecondNominee.Address4;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //9 +"	PIN
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineePIN";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.ZIP != null)
                oParam.Value = this.mSecondNominee.ZIP;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);



            //16 RELATIONSHIP_CODE		
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeRELATIONSHIP_CODE";
            oParam.SqlDbType = SqlDbType.SmallInt;
            try
                {
                oParam.Value = this.mSecondNominee.RelationShip;
                }
            catch
            {
                oParam.Value = DBNull.Value;
            }
            oCommand.Parameters.Add(oParam);

            //10 +"	IS_MINOR
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeIS_MINOR";
            oParam.SqlDbType = SqlDbType.Char;
            if (this.mSecondNominee.IsMinor)
                oParam.Value = 'Y';
            else
                oParam.Value = 'N';
            oCommand.Parameters.Add(oParam);

            //11 ,	DOB,"			 
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeDOB";
            oParam.SqlDbType = SqlDbType.DateTime;
            if (this.mSecondNominee.Date == DateTime.MinValue)
                oParam.Value = System.DBNull.Value;
            else
                oParam.Value = this.mSecondNominee.Date;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeSharePercentage";
            oParam.SqlDbType = SqlDbType.SmallInt;
            if (mSecondNominee.NomineeSharePercentage == 0)
                oParam.Value = DBNull.Value;
            else
                oParam.Value = this.mSecondNominee.NomineeSharePercentage;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeMobileNo";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.NomineeMobileNo != null)
                oParam.Value = this.mSecondNominee.NomineeMobileNo;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineePhoneNo";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.NomineePhoneNo != null)
                oParam.Value = this.mSecondNominee.NomineePhoneNo;
                    else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeFax";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.NomineeFax != null)
                oParam.Value = this.mSecondNominee.NomineeFax;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeEmailId";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.NomineeEmailId != null)
                oParam.Value = this.mSecondNominee.NomineeEmailId;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeAadhar";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.NomineeAadhar != null)
                oParam.Value = this.mSecondNominee.NomineeAadhar;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineePan";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.NomineePan != null)
                oParam.Value = this.mSecondNominee.NomineePan;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeBankAcctNo";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.NomineeBankAcctNo != null)
                oParam.Value = this.mSecondNominee.NomineeBankAcctNo;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);



            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeBankAcctType";
            oParam.SqlDbType = SqlDbType.SmallInt;
            if (this.mSecondNominee.NomineeBankAcctType == 0)
                oParam.Value = DBNull.Value;
            else
                oParam.Value = this.mSecondNominee.NomineeBankAcctType;

            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeBankCode";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.NomineeBankCode != null)
                oParam.Value = this.mSecondNominee.NomineeBankCode;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);



            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeBankName";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.NomineeBankAcctName != null)
                oParam.Value = this.mSecondNominee.NomineeBankAcctName;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);


            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeClientId";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.NomineeClientId != null)
                oParam.Value = this.mSecondNominee.NomineeClientId;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);




            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@FirstSecondGuardianSameFlag";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.FirstSecondGuardianSameFlag == "Y")
                oParam.Value = 'Y';
                    else
                oParam.Value = 'N';
            oCommand.Parameters.Add(oParam);


            oCommand.Parameters.Add(new SqlParameter("@MnrSecNomGrdName", SqlDbType.VarChar, 45));
            oCommand.Parameters.Add(new SqlParameter("@MnrSecNomGrdAdd1", SqlDbType.VarChar, 36));
            oCommand.Parameters.Add(new SqlParameter("@MnrSecNomGrdAdd2", SqlDbType.VarChar, 36));
            oCommand.Parameters.Add(new SqlParameter("@MnrSecNomGrdAdd3", SqlDbType.VarChar, 36));
            oCommand.Parameters.Add(new SqlParameter("@MnrSecNomGrdAdd4", SqlDbType.VarChar, 36));
            oCommand.Parameters.Add(new SqlParameter("@MnrSecNomGrdPin", SqlDbType.VarChar, 7));

            oCommand.Parameters.Add(new SqlParameter("@MinorSecNomineeGuardianMobile", SqlDbType.VarChar, 13));
            oCommand.Parameters.Add(new SqlParameter("@MinorSecNomineeGuardianPhone", SqlDbType.VarChar, 24));
            oCommand.Parameters.Add(new SqlParameter("@MinorSecNomineeGuardianFax", SqlDbType.VarChar, 24));
            oCommand.Parameters.Add(new SqlParameter("@MinorSecNomineeGuardianEmail", SqlDbType.VarChar, 50));
            oCommand.Parameters.Add(new SqlParameter("@MinorSecNomineeGuardianAadhar", SqlDbType.VarChar, 12));
            oCommand.Parameters.Add(new SqlParameter("@MinorSecNomineeGuardianPan", SqlDbType.VarChar, 30));
            oCommand.Parameters.Add(new SqlParameter("@MinorSecNomineeGurAadharVaultRefNo", SqlDbType.VarChar, 100));
            oCommand.Parameters.Add(new SqlParameter("@MINORSECONDNOMINEEGUARDIANVID", SqlDbType.VarChar, 100));
            if (this.mSecondNominee.MinorNomineeGuardianName != null)
                oCommand.Parameters["@MnrSecNomGrdName"].Value = this.mSecondNominee.MinorNomineeGuardianName.ToString();
            else
                oCommand.Parameters["@MnrSecNomGrdName"].Value = DBNull.Value;

            if (this.mSecondNominee.MinorNomineeGuardianAddress1 != null)
                oCommand.Parameters["@MnrSecNomGrdAdd1"].Value = this.mSecondNominee.MinorNomineeGuardianAddress1.ToString();
            else
                oCommand.Parameters["@MnrSecNomGrdAdd1"].Value = DBNull.Value;

            if (this.mSecondNominee.MinorNomineeGuardianAddress2 != null)
                oCommand.Parameters["@MnrSecNomGrdAdd2"].Value = this.mSecondNominee.MinorNomineeGuardianAddress2.ToString();
            else
                oCommand.Parameters["@MnrSecNomGrdAdd2"].Value = DBNull.Value;

            if (this.mSecondNominee.MinorNomineeGuardianAddress3 != null)
                oCommand.Parameters["@MnrSecNomGrdAdd3"].Value = this.mSecondNominee.MinorNomineeGuardianAddress3.ToString();
            else
                oCommand.Parameters["@MnrSecNomGrdAdd3"].Value = DBNull.Value;

            if (this.mSecondNominee.MinorNomineeGuardianAddress4 != null)
                oCommand.Parameters["@MnrSecNomGrdAdd4"].Value = this.mSecondNominee.MinorNomineeGuardianAddress4.ToString();
            else
                oCommand.Parameters["@MnrSecNomGrdAdd4"].Value = DBNull.Value;

            if (this.mSecondNominee.MinorNomineeGuardianPin != null)
                oCommand.Parameters["@MnrSecNomGrdPin"].Value = this.mSecondNominee.MinorNomineeGuardianPin.ToString();
            else
                oCommand.Parameters["@MnrSecNomGrdPin"].Value = DBNull.Value;


            if (this.mSecondNominee.MinorNomineeGuardianMobile != null)
                oCommand.Parameters["@MinorSecNomineeGuardianMobile"].Value = this.mSecondNominee.MinorNomineeGuardianMobile.ToString();
            else
                oCommand.Parameters["@MinorSecNomineeGuardianMobile"].Value = DBNull.Value;

            if (this.mSecondNominee.MinorNomineeGuardianPhone != null)
                oCommand.Parameters["@MinorSecNomineeGuardianPhone"].Value = this.mSecondNominee.MinorNomineeGuardianPhone.ToString();
            else
                oCommand.Parameters["@MinorSecNomineeGuardianPhone"].Value = DBNull.Value;

            if (this.mSecondNominee.MinorNomineeGuardianFax != null)
                oCommand.Parameters["@MinorSecNomineeGuardianFax"].Value = this.mSecondNominee.MinorNomineeGuardianFax.ToString();
            else
                oCommand.Parameters["@MinorSecNomineeGuardianFax"].Value = DBNull.Value;

            if (this.mSecondNominee.MinorNomineeGuardianEmail != null)
                oCommand.Parameters["@MinorSecNomineeGuardianEmail"].Value = this.mSecondNominee.MinorNomineeGuardianEmail.ToString();
            else
                oCommand.Parameters["@MinorSecNomineeGuardianEmail"].Value = DBNull.Value;

            if (this.mSecondNominee.MinorNomineeGuardianAadhar != null)
                oCommand.Parameters["@MinorSecNomineeGuardianAadhar"].Value = this.mSecondNominee.MinorNomineeGuardianAadhar.ToString();
            else
                oCommand.Parameters["@MinorSecNomineeGuardianAadhar"].Value = DBNull.Value;

            if (this.mSecondNominee.MinorNomineeGuardianPan != null)
                oCommand.Parameters["@MinorSecNomineeGuardianPan"].Value = this.mSecondNominee.MinorNomineeGuardianPan.ToString();
            else
                oCommand.Parameters["@MinorSecNomineeGuardianPan"].Value = DBNull.Value;
            //Added by chandni on 27/08/2018
            if (this.mSecondNominee.MinorNomineeGuardianAadharVaultRefNo != null)
                oCommand.Parameters["@MinorSecNomineeGurAadharVaultRefNo"].Value = this.mSecondNominee.MinorNomineeGuardianAadharVaultRefNo.ToString();
                        else
                oCommand.Parameters["@MinorSecNomineeGurAadharVaultRefNo"].Value = DBNull.Value;

            if (this.mSecondNominee.NomineeMInorVID != null)
                oCommand.Parameters["@MINORSECONDNOMINEEGUARDIANVID"].Value = this.mSecondNominee.NomineeMInorVID.ToString();
                        else
                oCommand.Parameters["@MINORSECONDNOMINEEGUARDIANVID"].Value = DBNull.Value;

            //End


            //END Second Nominee
            ////////////////////////////////////////////////Third Nominee Parameters////////////////////////////////////////////////////////////

            //NAME				 

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeNAME";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.Name != null)
                oParam.Value = this.mThirdNominee.Name;
                        else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //5 +	"ADDRESS1
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeADDRESS1";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.Address1 != null)
                oParam.Value = this.mThirdNominee.Address1;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //6 ,	ADDRESS2,"

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeADDRESS2";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.Address2 != null)
                oParam.Value = this.mThirdNominee.Address2;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //7 +"	ADDRESS3

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeADDRESS3";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.Address3 != null)
                oParam.Value = this.mThirdNominee.Address3;
                    else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //8  ,ADDRESS4,"
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeADDRESS4";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.Address4 != null)
                oParam.Value = this.mThirdNominee.Address4;
                    else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            //9 +"	PIN
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineePIN";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.ZIP != null)
                oParam.Value = this.mThirdNominee.ZIP;
                    else
                oParam.Value = DBNull.Value;

            oCommand.Parameters.Add(oParam);


            //16 RELATIONSHIP_CODE			 
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeRELATIONSHIP_CODE";
            oParam.SqlDbType = SqlDbType.SmallInt;
            try
            {
                oParam.Value = this.mThirdNominee.RelationShip;
                }
            catch
            {
                oParam.Value = DBNull.Value;
            }
            oCommand.Parameters.Add(oParam);

            //10 +"	IS_MINOR
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeIS_MINOR";
            oParam.SqlDbType = SqlDbType.Char;
            if (this.mThirdNominee.IsMinor)
                oParam.Value = 'Y';
            else
                oParam.Value = 'N';
            oCommand.Parameters.Add(oParam);

            //11 ,	DOB,"			 
            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeDOB";
            oParam.SqlDbType = SqlDbType.DateTime;
            if (this.mThirdNominee.Date == DateTime.MinValue)
                oParam.Value = System.DBNull.Value;
            else
                oParam.Value = this.mThirdNominee.Date;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeSharePercentage";
            oParam.SqlDbType = SqlDbType.SmallInt;
            if (this.mThirdNominee.NomineeSharePercentage == 0)
                oParam.Value = DBNull.Value;
            else
                oParam.Value = this.mThirdNominee.NomineeSharePercentage;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeMobileNo";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.NomineeMobileNo != null)
                oParam.Value = this.mThirdNominee.NomineeMobileNo;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineePhoneNo";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.NomineePhoneNo != null)
                oParam.Value = this.mThirdNominee.NomineePhoneNo;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeFax";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.NomineeFax != null)
                oParam.Value = this.mThirdNominee.NomineeFax;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeEmailId";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.NomineeEmailId != null)
                oParam.Value = this.mThirdNominee.NomineeEmailId;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeAadhar";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.NomineeAadhar != null)
                oParam.Value = this.mThirdNominee.NomineeAadhar;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineePan";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.NomineePan != null)
                oParam.Value = this.mThirdNominee.NomineePan;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeBankAcctNo";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.NomineeBankAcctNo != null)
                oParam.Value = this.mThirdNominee.NomineeBankAcctNo;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeBankAcctType";
            oParam.SqlDbType = SqlDbType.SmallInt;

            if (this.mThirdNominee.NomineeBankAcctType == 0)
                oParam.Value = DBNull.Value;
            else
                oParam.Value = this.mThirdNominee.NomineeBankAcctType;

            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeBankCode";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.NomineeBankCode != null)
                oParam.Value = this.mThirdNominee.NomineeBankCode;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);


            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeBankName";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.NomineeBankAcctName != null)
                oParam.Value = this.mThirdNominee.NomineeBankAcctName;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeClientId";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.NomineeClientId != null)
                oParam.Value = this.mThirdNominee.NomineeClientId;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@FirstThirdGuardianSameFlag";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.FirstThirdGuardianSameFlag == "Y")
                oParam.Value = 'Y';
                    else
                oParam.Value = 'N';
            oCommand.Parameters.Add(oParam);


            oCommand.Parameters.Add(new SqlParameter("@MnrThrdNomGrdName", SqlDbType.VarChar, 45));
            oCommand.Parameters.Add(new SqlParameter("@MnrThrdNomGrdAdd1", SqlDbType.VarChar, 36));
            oCommand.Parameters.Add(new SqlParameter("@MnrThrdNomGrdAdd2", SqlDbType.VarChar, 36));
            oCommand.Parameters.Add(new SqlParameter("@MnrThrdNomGrdAdd3", SqlDbType.VarChar, 36));
            oCommand.Parameters.Add(new SqlParameter("@MnrThrdNomGrdAdd4", SqlDbType.VarChar, 36));
            oCommand.Parameters.Add(new SqlParameter("@MnrThrdNomGrdPin", SqlDbType.VarChar, 7));

            oCommand.Parameters.Add(new SqlParameter("@MinorThrdNomineeGuardianMobile", SqlDbType.VarChar, 13));
            oCommand.Parameters.Add(new SqlParameter("@MinorThrdNomineeGuardianPhone", SqlDbType.VarChar, 24));
            oCommand.Parameters.Add(new SqlParameter("@MinorThrdNomineeGuardianFax", SqlDbType.VarChar, 24));
            oCommand.Parameters.Add(new SqlParameter("@MinorThrdNomineeGuardianEmail", SqlDbType.VarChar, 50));
            oCommand.Parameters.Add(new SqlParameter("@MinorThrdNomineeGuardianAadhar", SqlDbType.VarChar, 12));
            oCommand.Parameters.Add(new SqlParameter("@MinorThrdNomineeGuardianPan", SqlDbType.VarChar, 30));
            oCommand.Parameters.Add(new SqlParameter("@MinorThirdNomineeGurAadharVaultRefNo", SqlDbType.VarChar, 100));
            oCommand.Parameters.Add(new SqlParameter("@MINORTHIRDNOMINEEGUARDIAN_VID", SqlDbType.VarChar, 100));

            if (this.mThirdNominee.MinorNomineeGuardianName != null)
                oCommand.Parameters["@MnrThrdNomGrdName"].Value = this.mThirdNominee.MinorNomineeGuardianName.ToString();
            else
                oCommand.Parameters["@MnrThrdNomGrdName"].Value = DBNull.Value;

            if (this.mThirdNominee.MinorNomineeGuardianAddress1 != null)
                oCommand.Parameters["@MnrThrdNomGrdAdd1"].Value = this.mThirdNominee.MinorNomineeGuardianAddress1.ToString();
            else
                oCommand.Parameters["@MnrThrdNomGrdAdd1"].Value = DBNull.Value;

            if (this.mThirdNominee.MinorNomineeGuardianAddress2 != null)
                oCommand.Parameters["@MnrThrdNomGrdAdd2"].Value = this.mThirdNominee.MinorNomineeGuardianAddress2.ToString();
            else
                oCommand.Parameters["@MnrThrdNomGrdAdd2"].Value = DBNull.Value;

            if (this.mThirdNominee.MinorNomineeGuardianAddress3 != null)
                oCommand.Parameters["@MnrThrdNomGrdAdd3"].Value = this.mThirdNominee.MinorNomineeGuardianAddress3.ToString();
            else
                oCommand.Parameters["@MnrThrdNomGrdAdd3"].Value = DBNull.Value;

            if (this.mThirdNominee.MinorNomineeGuardianAddress4 != null)
                oCommand.Parameters["@MnrThrdNomGrdAdd4"].Value = this.mThirdNominee.MinorNomineeGuardianAddress4.ToString();
            else
                oCommand.Parameters["@MnrThrdNomGrdAdd4"].Value = DBNull.Value;

            if (this.mThirdNominee.MinorNomineeGuardianPin != null)
                oCommand.Parameters["@MnrThrdNomGrdPin"].Value = this.mThirdNominee.MinorNomineeGuardianPin.ToString();
            else
                oCommand.Parameters["@MnrThrdNomGrdPin"].Value = DBNull.Value;


            if (this.mThirdNominee.MinorNomineeGuardianMobile != null)
                oCommand.Parameters["@MinorThrdNomineeGuardianMobile"].Value = this.mThirdNominee.MinorNomineeGuardianMobile.ToString();
            else
                oCommand.Parameters["@MinorThrdNomineeGuardianMobile"].Value = DBNull.Value;

            if (this.mThirdNominee.MinorNomineeGuardianPhone != null)
                oCommand.Parameters["@MinorThrdNomineeGuardianPhone"].Value = this.mThirdNominee.MinorNomineeGuardianPhone.ToString();
            else
                oCommand.Parameters["@MinorThrdNomineeGuardianPhone"].Value = DBNull.Value;

            if (this.mThirdNominee.MinorNomineeGuardianFax != null)
                oCommand.Parameters["@MinorThrdNomineeGuardianFax"].Value = this.mThirdNominee.MinorNomineeGuardianFax.ToString();
            else
                oCommand.Parameters["@MinorThrdNomineeGuardianFax"].Value = DBNull.Value;

            if (this.mThirdNominee.MinorNomineeGuardianEmail != null)
                oCommand.Parameters["@MinorThrdNomineeGuardianEmail"].Value = this.mThirdNominee.MinorNomineeGuardianEmail.ToString();
            else
                oCommand.Parameters["@MinorThrdNomineeGuardianEmail"].Value = DBNull.Value;

            if (this.mThirdNominee.MinorNomineeGuardianAadhar != null)
                oCommand.Parameters["@MinorThrdNomineeGuardianAadhar"].Value = this.mThirdNominee.MinorNomineeGuardianAadhar.ToString();
            else
                oCommand.Parameters["@MinorThrdNomineeGuardianAadhar"].Value = DBNull.Value;

            if (this.mThirdNominee.MinorNomineeGuardianPan != null)
                oCommand.Parameters["@MinorThrdNomineeGuardianPan"].Value = this.mThirdNominee.MinorNomineeGuardianPan.ToString();
            else
                oCommand.Parameters["@MinorThrdNomineeGuardianPan"].Value = DBNull.Value;

            //////////////////////////////////////////////-------end--------//////////////////////////////////////////////////////
            ////Added by chandni on 27-08-2018
            if (this.mThirdNominee.MinorNomineeGuardianAadharVaultRefNo != null)
                oCommand.Parameters["@MinorThirdNomineeGurAadharVaultRefNo"].Value = this.mThirdNominee.MinorNomineeGuardianAadharVaultRefNo.ToString();
            else
                oCommand.Parameters["@MinorThirdNomineeGurAadharVaultRefNo"].Value = DBNull.Value;


            if (this.mThirdNominee.NomineeMInorVID != null)
                oCommand.Parameters["@MINORTHIRDNOMINEEGUARDIAN_VID"].Value = this.mThirdNominee.NomineeMInorVID.ToString();
            else
                oCommand.Parameters["@MINORTHIRDNOMINEEGUARDIAN_VID"].Value = DBNull.Value;
            //End
            ////Added by chandni on 24-08-2018

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@FirstNomineeAadharVaultRefNo";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mFirstNominee.NomineeAadharVaultRefNo != null)
                oParam.Value = this.mFirstNominee.NomineeAadharVaultRefNo;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);





            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SecondNomineeAadharVaultRefNo";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.NomineeAadharVaultRefNo != null)
                oParam.Value = this.mSecondNominee.NomineeAadharVaultRefNo;
                    else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);



            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@SECONDNOMINEEVID";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mSecondNominee.NomineeVID != null)
                oParam.Value = this.mSecondNominee.NomineeVID;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);





            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@ThirdNomineeAadharVaultRefNo";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.NomineeAadharVaultRefNo != null)
                oParam.Value = this.mThirdNominee.NomineeAadharVaultRefNo;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

            oParam = new System.Data.SqlClient.SqlParameter();
            oParam.ParameterName = "@THIRDNOMINEEVID";
            oParam.SqlDbType = SqlDbType.VarChar;
            if (this.mThirdNominee.NomineeVID != null)
                oParam.Value = this.mThirdNominee.NomineeVID;
            else
                oParam.Value = DBNull.Value;
            oCommand.Parameters.Add(oParam);

*/


                //End
                if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                    {

                    InputXMLNomineeDetails = this.ConvertArrayListToXML(alstUpdateNomineeRegister);

                    }
                else
                {
                    count = alstUpdateNomineeRegister.Count;
                    if (count != 0)
                    {
                        for (int i = 0; i <= count - 1; ++i)
                    {
                            strUpdateNomineeDetails += alstUpdateNomineeRegister[i].ToString().Split('=').GetValue(1) + ",";
                        }
                        strUpdateNomineeDetails = strUpdateNomineeDetails.Substring(0, strUpdateNomineeDetails.Length - 1);
                        strUpdateNomineeDetails += ")";
                    }
                    oCommand.CommandText = strUpdateNomineeDetails;
                    try
                    {
                        oCommand.ExecuteNonQuery();
                    }
                    catch (Exception ex)
                    {
                        this.mLastError.Message = "Inserting into TMP_ACCT_CORRESPONDANCE_DETAILS: " + ex.Message;
                        return false;
                    }
                    }

                //update key_value 
                if (isNewNominee)
                {
                    oCommand.CommandText = "UPDATE KEY_VALUE SET  VALUE = " + (nomineeRegNumber + 1) + " WHERE [KEY] LIKE 'NOMINEE_REG_NO'";
                    oCommand.ExecuteNonQuery();
                }
                retVal = true;
            }
            catch (Exception ex)
            {

                try
                {
                    this.Transaction.Rollback();
                }
                catch { }
                this.mLastError.Message = "In function AddNominee" + Global.GetErrorMsg("ERR00050.2.2");
                this.mLastError.Details = ex;//.Message + ex.StackTrace ; 
                retVal = false;
            }
            return (retVal);
        }

        public bool InitialiseNew()
        {
            try
            {
                this.AcctID = this.mAcctID;
                this.mTransactionStatusCode = this.GetTransactionStatusNew();
                return (true);
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In InitialiseNew:" + Global.GetErrorMsg("ERR00050.4");
                this.mLastError.Details = ex;
                return (false);
            }
        }

        public override bool Initialise()
        {
            try
            {
                this.AcctID = this.mAcctID;
                this.mTransactionStatusCode = this.GetTransactionStatus();
                return (true);
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In Initialise:" + Global.GetErrorMsg("ERR00050.4");
                this.mLastError.Details = ex;
                return (false);

            }
        }


        //p
        public bool LoadDetailsNew()
        {

            #region load from  TMP_BO_CLIENT_MASTER
            string bo_client_query = "";
            bo_client_query = "SELECT  ACCT_ID,"
                + " CLIENT_ID ,"
                + "SHORT_NAME,"
                + "FIRST_HOLDER_NAME,"
                + "BRANCH_CODE,"
                + "BENEFICIARY_TYPE_CODE,"
                + "BENEFICIARY_SUBTYPE_CODE,"
                + "BENEFICIARY_CATEGORY_CODE,"
                + "OCCUPATION_CODE,"
                + "BP_ID,"
                + "DOB,"
                + "CLIENT_ACTIVATION_DATE_TIME,"
                + "STANDING_INST_INDICATOR,"
                + "BENEFICIARY_STATUS_CHANGE_REASON,"
                + "BENEFICIARY_AC_CLOSURE_DATE,"
                + "BENEFICIARY_STATUS_CODE,"
                + "STATUS_CODE,"
                + "BILL_RATE_CODE,"
                + "STATEMENT_FREQ_CODE,"
                + "INTRODUCER_CLIENT_ID,"
                + "FAX_INDEMNITY,"
                + "ENTRY_ON,"
                + "DOC_RCVD,"
                + "[GROUP],"
                + "APP_REF_NO,"
                + "REMARKS,"
                + "ENTRY_BY,"
                + "AUTHORISED_BY,"
                + "AUTHORISED_BY2"
                + " FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.mAcctID + "'";
            SqlDataReader oReader = null;
            SqlCommand oComm = new SqlCommand();
            try
            {
                int tempDocRecievedCode = 0;
                oComm.CommandText = bo_client_query;
                oComm.Connection = this.mConnNSDL;
                oReader = oComm.ExecuteReader();
                if (oReader.Read())
                {

                    this.mClientID = (oReader["CLIENT_ID"] == System.DBNull.Value) ? "" : oReader["CLIENT_ID"].ToString();
                    this.mShortName = oReader["SHORT_NAME"].ToString();
                    this.Name = oReader["FIRST_HOLDER_NAME"].ToString();
                    this.mBranch = oReader["BRANCH_CODE"].ToString();
                    if (oReader["GROUP"] != System.DBNull.Value)
                    {
                        this.mAccountGroup = System.Int32.Parse(oReader["GROUP"].ToString());
                    }
                    if (oReader["BENEFICIARY_TYPE_CODE"] != System.DBNull.Value)
                    {
                        this.mAccntType = System.Int32.Parse(oReader["BENEFICIARY_TYPE_CODE"].ToString());
                    }
                    if (oReader["BENEFICIARY_SUBTYPE_CODE"] != System.DBNull.Value)
                    {
                        this.mAcctSubType = System.Int32.Parse(oReader["BENEFICIARY_SUBTYPE_CODE"].ToString());
                    }
                    //oReader["BENEFICIARY_CATEGORY_CODE"]
                    this.mOccupation = oReader["OCCUPATION_CODE"].ToString();
                    //oReader["BP_ID"]
                    if (oReader["DOB"] != System.DBNull.Value)
                        this.mDOB = DateTime.Parse(oReader["DOB"].ToString(), format);
                    else this.mDOB = DateTime.MinValue;

                    if (oReader["STANDING_INST_INDICATOR"].ToString().CompareTo("Y") == 0)
                    {
                        this.StandingInstructionIndicator = true;
                    }
                    else
                    {
                        this.StandingInstructionIndicator = false;
                    }
                    if (oReader["CLIENT_ACTIVATION_DATE_TIME"] != System.DBNull.Value)
                        this.mAcctOpeningDate = DateTime.Parse(oReader["CLIENT_ACTIVATION_DATE_TIME"].ToString(), format);
                    if (oReader["BENEFICIARY_AC_CLOSURE_DATE"] != System.DBNull.Value)
                        this.mAcctCloseDate = DateTime.Parse(oReader["BENEFICIARY_AC_CLOSURE_DATE"].ToString(), format);
                    //oReader["BENEFICIARY_STATUS_CHANGE_REASON"];
                    //oReader["BENEFICIARY_AC_CLOSURE_DATE"];				
                    if (oReader["STATUS_CODE"] != System.DBNull.Value)
                        this.mStatusCode = System.Int32.Parse(oReader["STATUS_CODE"].ToString());

                    if (oReader["BENEFICIARY_STATUS_CODE"] != System.DBNull.Value)
                        this.mBeneficiaryStatusCode = System.Int32.Parse(oReader["BENEFICIARY_STATUS_CODE"].ToString());
                    this.mBillScheme = oReader["BILL_RATE_CODE"].ToString().Trim(); ;
                    this.mStatementFrequiency = oReader["STATEMENT_FREQ_CODE"].ToString();
                    if (oReader["INTRODUCER_CLIENT_ID"] != System.DBNull.Value)
                        this.mIntroducerRefID = System.Int32.Parse(oReader["INTRODUCER_CLIENT_ID"].ToString());
                    else this.mIntroducerRefID = -1;
                    if (oReader["FAX_INDEMNITY"].ToString().CompareTo("Y") == 0)
                    {
                        this.mFaxIndemnity = true;
                    }
                    else
                    {
                        this.mFaxIndemnity = false;
                    }
                    this.mARN = oReader["APP_REF_NO"].ToString();
                    //oReader["REMARKS"];*/
                    if (oReader["DOC_RCVD"] != System.DBNull.Value)
                        tempDocRecievedCode = System.Int32.Parse(oReader["DOC_RCVD"].ToString());

                        this.mEntryBy = oReader["ENTRY_BY"].ToString();
                        this.mAUTHORISED_BY = oReader["AUTHORISED_BY"].ToString();
                        this.mAUTHORISED_BY2 = oReader["AUTHORISED_BY2"].ToString();

                }

                oReader.Close();
                this.mDocumentRecieved = this.DocsIntToArrayList(tempDocRecievedCode);
                oComm.Dispose();
            }
            catch (Exception ex)
            {
                oComm.Dispose();
                this.mLastError.Message = "In LoadDetailsNew,Loading from TMP_BO_CLIENT_MASTER: " + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);
            }
            #endregion
            #region load from  ACCTS_GROUPS
            bo_client_query = "SELECT COUNT(*) FROM ACCTS_GROUPS WHERE GROUP_HEAD  = '" + this.mAcctID + "'";
            oComm = new SqlCommand();
            try
            {
                oComm.CommandText = bo_client_query;
                oComm.Connection = this.mConnNSDL;
                if (oComm.ExecuteScalar().ToString() == "0")
                    IsGroupHead = false;
                else
                    IsGroupHead = true;

                oComm.Dispose();
            }
            catch (Exception ex)
            {
                oComm.Dispose();
                this.mLastError.Message = "In LoadDetailsNew,Loading from ACCTS_GROUPS: " + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);
            }
            #endregion
            #region load from ACCOUNT_CORRESPONDANCE_DETAILS

            SqlCommand oComm2 = new SqlCommand();
            string crrspndncQuery = "";
            crrspndncQuery = "SELECT "
                + " CONTACT_PERSON ,"
                + "ADDRESS_1,"
                + "ADDRESS_2,"
                + "ADDRESS_3,"
                + "ADDRESS_4,"
                + "PIN,"
                + "EMAIL_ID,"
                + "PHONE,"
                + "FAX"
                + " FROM TMP_ACCT_CORRESPONDANCE_DETAILS WHERE ACCT_ID = '" + this.mAcctID + "'";

            try
            {
                oComm2.CommandText = crrspndncQuery;
                oComm2.Connection = this.mConnNSDL;
                oReader = oComm2.ExecuteReader();
                if (oReader.Read())
                {
                    this.mContactPerson = oReader["CONTACT_PERSON"].ToString();
                    this.mCorrespondanceAddress.Address1 = oReader["ADDRESS_1"].ToString();
                    this.mCorrespondanceAddress.Address2 = oReader["ADDRESS_2"].ToString();
                    this.mCorrespondanceAddress.Address3 = oReader["ADDRESS_3"].ToString();
                    this.mCorrespondanceAddress.Address4 = oReader["ADDRESS_4"].ToString();
                    this.mCorrespondanceAddress.ZIP = oReader["PIN"].ToString();
                    this.mCorrespondanceAddress.Phone = oReader["PHONE"].ToString();
                    this.mCorrespondanceAddress.FAX = oReader["FAX"].ToString();
                    this.mCorrespondanceAddress.Email = oReader["EMAIL_ID"].ToString();
                }
                oReader.Close();
                oComm2.Dispose();
            }

            catch (Exception ex)
            {
                oReader.Close();
                oComm2.Dispose();
                this.mLastError.Message = "In LoadDetailsNew,Loading from TMP_ACCT_CORRESPONDANCE_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);
            }

            #endregion

            #region load from TMP_BO_CLIENT_MASTER_OTHER_DETAILS

            int tempSplAcctCode = 0;
            // bo client master other details 
            SqlCommand oComm3 = new SqlCommand();
            string otherDetails = "";

            otherDetails = "SELECT * 	"
                + " FROM TMP_BO_CLIENT_MASTER_OTHER_DETAILS WHERE ACCT_ID = '" + this.mAcctID + "'";
            try
            {
                oComm3.CommandText = otherDetails;
                oComm3.Connection = this.mConnNSDL;
                oReader = oComm3.ExecuteReader();
                if (oReader.Read())
                {
                    this.mFHName = oReader["FIRST_HOLDER_FATHER_NAME"].ToString();
                    this.mLocalAddress.LState = oReader["FIRST_HOLDER_STATE"].ToString();
                    this.mLocalAddress.Address1 = oReader["FIRST_HOLDER_ADDRESS_1"].ToString();
                    this.mLocalAddress.Address2 = oReader["FIRST_HOLDER_ADDRESS_2"].ToString();
                    this.mLocalAddress.Address3 = oReader["FIRST_HOLDER_ADDRESS_3"].ToString();
                    this.mLocalAddress.Address4 = oReader["FIRST_HOLDER_ADDRESS_4"].ToString();
                    this.mLocalAddress.FAX = oReader["FIRST_HOLDER_FAX"].ToString();
                    this.mLocalAddress.Phone = oReader["FIRST_HOLDER_PHONE"].ToString();
                    this.mLocalAddress.ZIP = oReader["FIRST_HOLDER_PIN"].ToString();
                    this.mLocalAddress.AlternateEmail = oReader["ALTERNATE_EMAIL_ID"].ToString();
                    this.mLocalAddress.Country = Convert.ToString(oReader["FIRST_HOLDER_COUNTRY"]);
                    this.mITPANumber = oReader["FIRST_HOLDER_PAN"].ToString();
                    this.MAPINId = oReader["FIRST_HOLDER_MAPIN"].ToString();
                    this.MobileNo = oReader["FIRST_HOLDER_MOBILENO"].ToString();
                    this.SMSFlag = oReader["FIRST_HOLDER_SMS_FLAG"].ToString();
                    this.mNomineeGuardianIndicator = oReader["NOMINEE_GUARDIAN_INDICATOR"].ToString();
                    this.mSecondHolder.FatherHusbandName = oReader["SECOND_HOLDER_FATHER_NAME"].ToString();
                    this.mSecondHolder.HolderName = oReader["SECOND_HOLDER_NAME"].ToString();
                    this.mSecondHolder.PAN = oReader["SECOND_HOLDER_PAN"].ToString();
                    this.mSecondHolder.MAPINid = oReader["SECOND_HOLDER_MAPIN"].ToString();
                    this.mSecondHolder.MobileNo = oReader["SECOND_HOLDER_MOBILENO"].ToString();
                    this.mSecondHolder.SMSFlag = oReader["SECOND_HOLDER_SMS_FLAG"].ToString();
                    this.mSecondHolder.EMail = oReader["SECOND_HOLDER_EMAIL"].ToString();
                    this.mSecondHolder.AlternateEMail = oReader["ALTERNATE_SECOND_HOLDER_EMAIL"].ToString();

                    this.mSecondHolder.FatcaTax = oReader["SEC_HOLDER_FATCA_DETAILS"].ToString();
                    this.mSecondHolder.FatcaBirthofCountry = oReader["SEC_HOLDER_FATCA_COUNTRY"].ToString();
                    this.mSecondHolder.FatcaBirthofPlace = oReader["SEC_HOLDER_FATCA_PLACE"].ToString();
                    this.mSecondHolder.FatcaTINNo = oReader["SEC_HOLDER_FATCA_TIN"].ToString();
                    this.mSecondHolder.FatcaTINContry = oReader["SEC_HOLDER_FATCA_TIN_COUNTRY"].ToString();
                    this.mSecondHolder.FatcaTINType = oReader["SEC_HOLDER_FATCA_TIN_TYPE"].ToString();
                    this.mSecondHolder.KYCRefNo = oReader["SECOND_HOLDER_KYC_REF_NO"].ToString();
                    this.mSecondHolder.NameAsAadhar = oReader["SECOND_HOLDER_NAME_AS_PER_AADHAR"].ToString();
                    this.mSecondHolder.ShareAadharDetails = oReader["SHARE_SECOND_HOLDER_AADHAR"].ToString();
                    this.mSecondHolder.AadharVaultno = oReader["SECOND_HOLDER_AADHAR_VAULT_NO"].ToString();
                    this.mSecondHolder.VID = oReader["SECOND_HOLDER_VID"].ToString();
                    //Sanjay 12/08/2021
                    this.mSecondHolder.PANFlag2ndholder = oReader["PAN_FLAG_SECOND_HOLDER"].ToString();
                    if (oReader["SECOND_HOLDER_GENDER"] != System.DBNull.Value)
                    {
                        this.mSecondHolder.mGender = (oReader["SECOND_HOLDER_GENDER"].ToString());
                    }

                    if (oReader["SECOND_HOLDER_FINANCIAL_STATUS"] != System.DBNull.Value)
                        this.mSecondHolder.FinancialStatusSecHolder = Convert.ToString(oReader["SECOND_HOLDER_FINANCIAL_STATUS"]);
                    if (oReader["SECOND_HOLDER_DOB"] != System.DBNull.Value)
                    {
                        this.mSecondHolder.DOB = DateTime.Parse(oReader["SECOND_HOLDER_DOB"].ToString(), format);
                    }

                    this.mThirdHolder.HolderName = oReader["THIRD_HOLDER_NAME"].ToString();
                    this.mThirdHolder.FatherHusbandName = oReader["THIRD_HOLDER_FATHER_NAME"].ToString();
                    this.mThirdHolder.PAN = oReader["THIRD_HOLDER_PAN"].ToString();
                    this.mThirdHolder.MAPINid = oReader["THIRD_HOLDER_MAPIN"].ToString();
                    this.mThirdHolder.MobileNo = oReader["THIRD_HOLDER_MOBILENO"].ToString();
                    this.mThirdHolder.SMSFlag = oReader["THIRD_HOLDER_SMS_FLAG"].ToString();
                    this.mThirdHolder.EMail = oReader["THIRD_HOLDER_EMAIL"].ToString();
                    this.mThirdHolder.AlternateEMail = oReader["ALTERNATE_THIRD_HOLDER_EMAIL"].ToString();
                    this.mThirdHolder.FinancialStatusThrdHolder = oReader["THIRD_HOLDER_FINANCIAL_STATUS"].ToString();

                    this.mThirdHolder.FatcaTax = oReader["THIRD_HOLDER_FATCA_DETAILS"].ToString();
                    this.mThirdHolder.FatcaBirthofCountry = oReader["THIRD_HOLDER_FATCA_COUNTRY"].ToString();
                    this.mThirdHolder.FatcaBirthofPlace = oReader["THIRD_HOLDER_FATCA_PLACE"].ToString();
                    this.mThirdHolder.FatcaTINNo = oReader["THIRD_HOLDER_FATCA_TIN"].ToString();
                    this.mThirdHolder.FatcaTINContry = oReader["THIRD_HOLDER_FATCA_TIN_COUNTRY"].ToString();
                    this.mThirdHolder.FatcaTINType = oReader["THIRD_HOLDER_FATCA_TIN_TYPE"].ToString();
                    this.mThirdHolder.KYCRefNo = oReader["THIRD_HOLDER_KYC_REF_NO"].ToString();
                    this.mThirdHolder.NameAsAadhar = oReader["THIRD_HOLDER_NAME_AS_PER_AADHAR"].ToString();
                    this.mThirdHolder.ShareAadharDetails = oReader["SHARE_THIRD_HOLDER_AADHAR"].ToString();
                    this.mThirdHolder.AadharVaultno = oReader["THIRD_HOLDER_AADHAR_VAULT_NO"].ToString();
                    this.mThirdHolder.VID = oReader["THIRD_HOLDER_VID"].ToString();
                    //Sanjay 12/08/2021
                    this.mThirdHolder.PANFlag3rdholder = oReader["PAN_FLAG_THIRD_HOLDER"].ToString();
                    if (oReader["THIRD_HOLDER_DOB"] != System.DBNull.Value)
                    {
                        this.mThirdHolder.DOB = DateTime.Parse(oReader["THIRD_HOLDER_DOB"].ToString(), format);
                    }
                    if (oReader["THIRD_HOLDER_GENDER"] != System.DBNull.Value)
                    {
                        this.mThirdHolder.mGender = (oReader["THIRD_HOLDER_GENDER"].ToString());
                    }
                    // added by jigar on 13-03
                    this.mAddressPrefFlag = oReader["ADDRESS_PREF_FLAG"].ToString();
                    //end
                    // added by jigar on 29-03
                    //start
                    this.mFirstHolderPanFlag = oReader["FIRST_HOLDER_PAN_FLAG"].ToString();
                    this.SecondHolderPanFlag = oReader["SECOND_HOLDER_PAN_FLAG"].ToString();
                    this.ThirdHolderPanFlag = oReader["THIRD_HOLDER_PAN_FLAG"].ToString();
                    //end

                    //oReader["ADDRESS_PREF_FLAG"].ToString();				
                    this.mFirstGuardian.Name = oReader["NOMINEE_GUARDIAN_NAME"].ToString();
                    this.mFirstNominee.Name = oReader["NOMINEE_GUARDIAN_NAME"].ToString();

                    this.mFirstGuardian.Address1 = oReader["NOMINEE_GUARDIAN_ADDRESS_1"].ToString();
                    this.mFirstNominee.Address1 = oReader["NOMINEE_GUARDIAN_ADDRESS_1"].ToString();

                    this.mFirstGuardian.Address2 = oReader["NOMINEE_GUARDIAN_ADDRESS_2"].ToString();
                    this.mFirstNominee.Address2 = oReader["NOMINEE_GUARDIAN_ADDRESS_2"].ToString();

                    this.mFirstGuardian.Address3 = oReader["NOMINEE_GUARDIAN_ADDRESS_3"].ToString();
                    this.mFirstNominee.Address3 = oReader["NOMINEE_GUARDIAN_ADDRESS_3"].ToString();

                    this.mFirstGuardian.Address4 = oReader["NOMINEE_GUARDIAN_ADDRESS_4"].ToString();
                    this.mFirstNominee.Address4 = oReader["NOMINEE_GUARDIAN_ADDRESS_4"].ToString();

                    this.mFirstGuardian.Country = Convert.ToString(oReader["NOMINEE_GUARDIAN_COUNTRY"]);
                    this.mFirstNominee.Country = Convert.ToString(oReader["NOMINEE_GUARDIAN_COUNTRY"]);

                    this.FirstNominee.MinorNomineeGuardianCountry = Convert.ToString(oReader["MINOR_NOMINEE_GUARDIAN_COUNTRY"]);

                    this.mFirstGuardian.ZIP = oReader["NOMINEE_GUARDIAN_PIN"].ToString();
                    this.mFirstNominee.ZIP = oReader["NOMINEE_GUARDIAN_PIN"].ToString();

                    this.mFirstNominee.NegativeNominationFlag = oReader["NEGATIVE_NOMINATION_FLAG"].ToString();
                    this.mFirstNominee.NegativeNominationRemark = oReader["NEGATIVE_NOMINATION_REMARKS"].ToString();

                    this.mDividentBank.AccountNumber = oReader["BANK_ACCT_NO"].ToString();
                    this.mDividentBank.AccountType = oReader["BANK_ACCT_TYPE"].ToString();
                    this.mDividentBank.Name = oReader["BANK_NAME"].ToString();
                    this.mDividentBank.MICR = oReader["BANK_MICR"].ToString();
                    this.mDividentBank.Address1 = oReader["BANK_ADDRESS_1"].ToString();
                    this.mDividentBank.Address2 = oReader["BANK_ADDRESS_2"].ToString();
                    this.mDividentBank.Address3 = oReader["BANK_ADDRESS_3"].ToString();
                    this.mDividentBank.Address4 = oReader["BANK_ADDRESS_4"].ToString();
                    this.mDividentBank.PIN = oReader["BANK_ADDRESS_PIN"].ToString();

                    //ADDED ON 6JUN08 BY RAGHUNATH : TO GET NATURE_OF_BUSINESS AND FINANACIAL STATUS
                    this.mDividentBank.NatureOfBusiness = oReader["NATURE_OF_BUSINESS"].ToString();
                    this.DividentBank.FinancialStatus = oReader["FINANCIAL_STATUS"].ToString();
                    //END.
                    this.mIPVPerformed = oReader["IPV_PERFORMED"].ToString();
                    this.mOnetimedeclareation = oReader["GSEC_IDT_FLAG"].ToString();
                    this.mIPVType = oReader["IPV_TYPE"].ToString();

                    if (oReader["SI_EXECUTION_DATE"] != System.DBNull.Value)
                    {
                        this.mSIExecDate = DateTime.Parse(oReader["SI_EXECUTION_DATE"].ToString(), format);
                    }
                    else
                    {
                        this.mSIExecDate = DateTime.MinValue;
                    }
                    if (oReader["AUTO_PLEDGE_SI_FLAG"].ToString().CompareTo("Y") == 0)
                    {
                        this.StandingInstructionPledge = true;
                    }
                    else
                    {
                        this.StandingInstructionPledge = false;
                    }
                    this.mRBIReferenceNumber = oReader["RBI_REF_NO"].ToString();
                    if (this.mAccntType.ToString().Trim() == "16")
                    {
                        if (oReader["DATE_OF_FORMATION"] != System.DBNull.Value)
                            this.mRBIApprovalDate = DateTime.Parse(oReader["DATE_OF_FORMATION"].ToString(), format);
                        else this.mRBIApprovalDate = DateTime.MinValue;
                    }
                    else
                    {
                        if (oReader["RBI_APPROVAL_DATE"] != System.DBNull.Value)
                            this.mRBIApprovalDate = DateTime.Parse(oReader["RBI_APPROVAL_DATE"].ToString(), format);
                        else this.mRBIApprovalDate = DateTime.MinValue;
                    }
                    //	oReader["SEBI_REG_NO"].ToString();
                    this.mTaxDeductStatus = oReader["TAX_DEDUCT_STATUS"].ToString();
                    this.mForeignAddress.CState
                        = oReader["FOREIGN_ADDRESS_STATE"].ToString();
                    //this.mForeignAddress.Address2 =
                    this.mForeignAddress.Address1
                        = oReader["FOREIGN_ADDRESS_1"].ToString();
                    this.mForeignAddress.Address2 =
                        oReader["FOREIGN_ADDRESS_2"].ToString();
                    this.mForeignAddress.Address3 =
                        oReader["FOREIGN_ADDRESS_3"].ToString();
                    this.mForeignAddress.Address4 =
                        oReader["FOREIGN_ADDRESS_4"].ToString();
                    this.mForeignAddress.State =
                        oReader["FOREIGN_STATE"].ToString();
                    this.mForeignAddress.Country = Convert.ToString(oReader["FOREIGN_COUNTRY"]);
                    this.mForeignAddress.ZIP =
                        oReader["FOREIGN_PIN"].ToString();
                    this.mForeignAddress.Phone =
                        oReader["FOREIGN_PHONE"].ToString();
                    this.mForeignAddress.FAX =
                        oReader["FOREIGN_FAX"].ToString();

                    this.mChargesBank.AccountNumber = oReader["CHARGE_BANK_ACCT_NO"].ToString();
                    this.mChargesBank.AccountType = oReader["CHARGE_BANK_ACCT_TYPE"].ToString();
                    this.mChargesBank.BankCode = oReader["CHARGE_BANK_CODE"].ToString();
                    this.mChargesBank.AccountType = oReader["CHARGE_BANK_ACCT_TYPE"].ToString();
                    this.Poa_flag = oReader["POA_FLAG"].ToString();

                    this.mSecondHolder.Address_Building = oReader["SECOND_HOLDER_BUILDING"].ToString();
                    this.mSecondHolder.Address_Street = oReader["SECOND_HOLDER_STREET"].ToString();
                    this.mSecondHolder.Address_Locality = oReader["SECOND_HOLDER_LOCALITY"].ToString();
                    this.mSecondHolder.Address_City = oReader["SECOND_HOLDER_CITY"].ToString();
                    this.mSecondHolder.Address_Pin = oReader["SECOND_HOLDER_PIN"].ToString();
                    this.mSecondHolder.Address_Phone = oReader["SECOND_HOLDER_PHONE"].ToString();
                    this.mSecondHolder.Address_Country = Convert.ToString(oReader["SECOND_HOLDER_COUNTRY"]);

                    this.mThirdHolder.Address_Building = oReader["THIRD_HOLDER_BUILDING"].ToString();
                    this.mThirdHolder.Address_Street = oReader["THIRD_HOLDER_STREET"].ToString();
                    this.mThirdHolder.Address_Locality = oReader["THIRD_HOLDER_LOCALITY"].ToString();
                    this.mThirdHolder.Address_City = oReader["THIRD_HOLDER_CITY"].ToString();
                    this.mThirdHolder.Address_Pin = oReader["THIRD_HOLDER_PIN"].ToString();
                    this.mThirdHolder.Address_Phone = oReader["THIRD_HOLDER_PHONE"].ToString();
                    this.mThirdHolder.Address_Country = Convert.ToString(oReader["THIRD_HOLDER_COUNTRY"]);
                    //shweta
                    // this.ISDCode = oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    //this.mISDCode = oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    //By Sanjay 13/08/2021
                    string code = Convert.ToString(oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"]);
                    if (code == "0")
                    {
                        this.mISDCode = "91";//oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }
                    else
                    {
                        this.mISDCode = oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }

                    string code2 = Convert.ToString(oReader["SECOND_HOLDER_ISD_CODE_MOBILE_NO"]);
                    if( code2 == "0")
                    {
                        this.mSecondHolder.ISDCode = "91";//oReader["SECOND_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }
                    else
                    {
                        this.mSecondHolder.ISDCode = oReader["SECOND_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }

                    string code3 = Convert.ToString(oReader["THIRD_HOLDER_ISD_CODE_MOBILE_NO"]);
                    if (code3 == "0")
                    {
                        this.mThirdHolder.ISDCode = "91";//oReader["THIRD_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }
                    else
                    {
                        this.mThirdHolder.ISDCode = oReader["THIRD_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }
                    
                    this.mLEINo = Convert.ToString(oReader["LEI_NO"]);
                    this.mNetWorth = oReader["NET_WORTH"].ToString();
                    //End
                    //By Sanjay
                    if (oReader["NET_WORTH_DATE"] != System.DBNull.Value)
                    {
                        this.mNetWorthDt = DateTime.Parse(oReader["NET_WORTH_DATE"].ToString(), format);
                    }
                    else
                    {
                        this.mNetWorthDt = DateTime.MinValue;
                    }
                    //this.mNetWorthDt = DateTime.Parse(oReader["NET_WORTH_DATE"].ToString(), format);
                    this.GIncomeRange = oReader["GROSS_ANNUAL_INCOME_RANGE"].ToString();
                    //End
                    this.mFinancialPANFlag = oReader["PAN_FLAG_FIRST_HOLDER"].ToString();
                    this.mSecondHolderPANFlag = oReader["PAN_FLAG_SECOND_HOLDER"].ToString();
                    this.mThirdHolderPANFlag = oReader["PAN_FLAG_THIRD_HOLDER"].ToString();

                    
                    //end

                    /*if (oReader["PMLA_IS_STAFF"].ToString().CompareTo("Y")==0)
					{
						this.mPMLAStaffAccount =	true ;
					}
					else 
					{
						this.mPMLAStaffAccount =	false ;
					}
//
					if (oReader["PMLA_IS_HOUSE_ACCT"].ToString().CompareTo("Y")==0)
					{
						this.mPMLAHouseAccount =	true ;
					}
					else 
					{
						this.mPMLAHouseAccount =	false ;
					}
//
					if (oReader["PMLA_IS_SUSP_BACKGROUND"].ToString().CompareTo("Y")==0)
					{
						this.mPMLAAcctWithSuspBackground =	true ;
					}
					else 
					{
						this.mPMLAAcctWithSuspBackground =	false ;
					}
//
					if (oReader["PMLA_IS_CIRCULAR_TRADING"].ToString().CompareTo("Y")==0)
					{
						this.mPMLACircularTradingAccts =	true ;
					}
					else 
					{
						this.mPMLACircularTradingAccts =	false ;
					}
//
					if (oReader["PMLA_IS_SIMILAR_CLOSE_NAME"].ToString().CompareTo("Y")==0)
					{
						this.mPMLAEstabishedBussEntitiesAccts =	true ;
					}
					else 
					{
						this.mPMLAEstabishedBussEntitiesAccts =	false ;
					}
//
					if (oReader["PMLA_IS_OTHER"].ToString().CompareTo("Y")==0)
					{
						this.mPMLAOtherAccts =	true ;
					}
					else 
					{
						this.mPMLAOtherAccts =	false ;
					}*/
                    this.mPMLAStaffAccount = oReader["PMLA_IS_STAFF"].ToString();
                    this.mPMLAHouseAccount = oReader["PMLA_IS_HOUSE_ACCT"].ToString();
                    this.mPMLAAcctWithSuspBackground = oReader["PMLA_IS_SUSP_BACKGROUND"].ToString();
                    this.mPMLACircularTradingAccts = oReader["PMLA_IS_CIRCULAR_TRADING"].ToString();
                    this.mPMLAEstabishedBussEntitiesAccts = oReader["PMLA_IS_SIMILAR_CLOSE_NAME"].ToString();
                    this.mPMLAOtherAccts = oReader["PMLA_IS_OTHER"].ToString();

                    if (oReader["PMLA_IS_SPECIAL_CATEGORY"] != System.DBNull.Value)
                    this.mPMLAClientWithSpecialCategory = Convert.ToString(oReader["PMLA_IS_SPECIAL_CATEGORY"]);
                    else
                        this.mPMLAClientWithSpecialCategory = "N";

                    this.mPMLARemarks = oReader["PMLA_REMARKS"].ToString();

                    this.DISIssuanceFlag = Convert.ToString(oReader["DIS_ISSUANCE_FLAG"]);
                    this.FATCADetails = Convert.ToString(oReader["FATCA_DETAILS"]);

                    this.FATCACountry = Convert.ToString(oReader["FATCA_COUNTRY"]);
                    this.FATCAPlace = Convert.ToString(oReader["FATCA_PLACE"]);

                    this.FATCATINCountry = Convert.ToString(oReader["FATCA_TIN_COUNTRY"]);
                    this.FATCATINNO = Convert.ToString(oReader["FATCA_TIN"]);
                    this.FATCATINTYPE = Convert.ToString(oReader["FATCA_TIN_TYPE"]);
                    this.GSTIN = Convert.ToString(oReader["FIRST_HOLDER_GSTIN_NO"]);
                    this.KYCRefNo = Convert.ToString(oReader["FIRST_HOLDER_KYC_REF_NO"]);

                    this.mGender = oReader["GENDER"].ToString();
                    this.mRiskCategory = Convert.ToString(oReader["RISK_CATEGORY"]);

                    if (oReader["SPECIAL_ACCT_REMARK"] != System.DBNull.Value)
                        tempSplAcctCode = System.Int32.Parse(oReader["SPECIAL_ACCT_REMARK"].ToString());

                    if (oReader["GROUP_NAME"] != System.DBNull.Value)
                        this.mGroupName = oReader["GROUP_NAME"].ToString();
                    if (oReader["IS_COMPRESSED_MAIL"] != System.DBNull.Value)
                        this.mCompressedMail = oReader["IS_COMPRESSED_MAIL"].ToString();
                    if (oReader["REPORT_FORMAT"] != System.DBNull.Value)
                        this.mReportFormat = oReader["REPORT_FORMAT"].ToString();
                    if (oReader["IS_SIGNED_PDF"] != System.DBNull.Value)
                        this.SignedPDF = oReader["IS_SIGNED_PDF"].ToString();
                    if (oReader["IS_ENCRYPTED_PDF"] != System.DBNull.Value)
                        this.EncryptedPDF = oReader["IS_ENCRYPTED_PDF"].ToString();
                    if (oReader["IS_ESTATEMENT"] != System.DBNull.Value)
                        this.Estatment = oReader["IS_ESTATEMENT"].ToString();

                    if (oReader["HUF_NAME"] != System.DBNull.Value)
                        this.HUFName = oReader["HUF_NAME"].ToString();

                    //SBI CAP
                    if (oReader["CARE_OF_ADD_FLAG"] != System.DBNull.Value)
                        this.CareOfAddressFlag = oReader["CARE_OF_ADD_FLAG"].ToString();

                    if (oReader["MINOR_HOLDER_NOMINEE_INDICATOR"] != System.DBNull.Value)
                        this.MinorHolderNomineeFlag = oReader["MINOR_HOLDER_NOMINEE_INDICATOR"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_NAME"] != System.DBNull.Value)
                        this.MinorHolderNomineeName = oReader["MINOR_HOLDER_NOMINEE_NAME"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_ADDR1"] != System.DBNull.Value)
                        this.MinorHolderNomineeAdd1 = oReader["MINOR_HOLDER_NOMINEE_ADDR1"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_ADDR2"] != System.DBNull.Value)
                        this.MinorHolderNomineeAdd2 = oReader["MINOR_HOLDER_NOMINEE_ADDR2"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_ADDR3"] != System.DBNull.Value)
                        this.MinorHolderNomineeAdd3 = oReader["MINOR_HOLDER_NOMINEE_ADDR3"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_ADDR4"] != System.DBNull.Value)
                        this.MinorHolderNomineeAdd4 = oReader["MINOR_HOLDER_NOMINEE_ADDR4"].ToString();
                    //if (oReader["MINOR_HOLDER_NOMINEE_COUNTRY"]!=System.DBNull.Value)
                    //	this.MinorHolderNomineeCountry = oReader["MINOR_HOLDER_NOMINEE_COUNTRY"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_PIN"] != System.DBNull.Value)
                        this.MinorHolderNomineePin = oReader["MINOR_HOLDER_NOMINEE_PIN"].ToString();

                    if (this.DPMVersion == "12.0")
                    {
                        if (oReader["FIRST_HOLDER_AUTH_FLAG"] != System.DBNull.Value)
                            this.FirstHolderAuthFlag = oReader["FIRST_HOLDER_AUTH_FLAG"].ToString();

                        if (oReader["SECOND_HOLDER_AUTH_FLAG"] != System.DBNull.Value)
                            this.SecondHolderAuthFlag = oReader["SECOND_HOLDER_AUTH_FLAG"].ToString();

                        if (oReader["THIRD_HOLDER_AUTH_FLAG"] != System.DBNull.Value)
                            this.ThirdHolderAuthFlag = oReader["THIRD_HOLDER_AUTH_FLAG"].ToString();

                        if (oReader["COMMODITY_FLAG"] != System.DBNull.Value)
                            this.CommodityFlag = oReader["COMMODITY_FLAG"].ToString();

                        if (oReader["IFSC"] != System.DBNull.Value)
                            this.IFSC = oReader["IFSC"].ToString();

                        if (oReader["FRANCHISE_CODE"] != System.DBNull.Value)
                            this.FranchiseCode = oReader["FRANCHISE_CODE"].ToString();

                    }

                    if (oReader["BSDA_FLAG"] != System.DBNull.Value)
                        this.BSDA = (oReader["BSDA_FLAG"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["VOLUNTARY_NON_BSDA_FLAG"] != System.DBNull.Value || oReader["VOLUNTARY_NON_BSDA_FLAG"].ToString().Trim() != "")
                        this.NonVoluntaryBSDA = (oReader["VOLUNTARY_NON_BSDA_FLAG"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["RGESS_FLAG"] != System.DBNull.Value)
                        this.RGESS = (oReader["RGESS_FLAG"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["CUSTODIAL_CLIENT_FLAG"] != System.DBNull.Value)
                        this.CCF = (oReader["CUSTODIAL_CLIENT_FLAG"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["FIRST_NO_DOWNLOAD_EMAIL_TO_RTA"] != System.DBNull.Value)
                        this.FirstEmailRTA = (oReader["FIRST_NO_DOWNLOAD_EMAIL_TO_RTA"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["SECOND_NO_DOWNLOAD_EMAIL_TO_RTA"] != System.DBNull.Value)
                        this.SecondEmailRTA = (oReader["SECOND_NO_DOWNLOAD_EMAIL_TO_RTA"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["THIRD_NO_DOWNLOAD_EMAIL_TO_RTA"] != System.DBNull.Value)
                        this.ThirdEmailRTA = (oReader["THIRD_NO_DOWNLOAD_EMAIL_TO_RTA"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["FIRST_HOLDER_AADHAAR"] != System.DBNull.Value)
                        this.AadharIdFirstHolder = oReader["FIRST_HOLDER_AADHAAR"].ToString();

                    if (oReader["FIRST_HOLDER_NAME_AS_PER_AADHAR"] != System.DBNull.Value)
                        this.NameAsAadhar = oReader["FIRST_HOLDER_NAME_AS_PER_AADHAR"].ToString();

                    if (oReader["SHARE_FIRST_HOLDER_AADHAR"] != System.DBNull.Value)
                        this.ShareAadharDetails = oReader["SHARE_FIRST_HOLDER_AADHAR"].ToString();

                    if (oReader["FIRST_HOLDER_AADHAR_VAULT_NO"] != System.DBNull.Value)
                        this.AadharVaultno = oReader["FIRST_HOLDER_AADHAR_VAULT_NO"].ToString();
                    if (oReader["FIRST_HOLDER_VID"] != System.DBNull.Value)
                        this.VID = oReader["FIRST_HOLDER_VID"].ToString();

                    if (oReader["KARTA_FATHER_HUSB_NAME"] != System.DBNull.Value)
                        this.KartafatherName = oReader["KARTA_FATHER_HUSB_NAME"].ToString();

                    if (oReader["KARTA_GENDER"] != System.DBNull.Value)
                        this.KaratGender = oReader["KARTA_GENDER"].ToString();

                    if (oReader["KARTA_PAN"] != System.DBNull.Value)
                        this.kartaPAN = oReader["KARTA_PAN"].ToString();

                    if (oReader["KARTA_AADHAAR"] != System.DBNull.Value)
                        this.karatAdharId = oReader["KARTA_AADHAAR"].ToString();

                    if (oReader["KARTA_VID"] != System.DBNull.Value)
                        this.karataVID = oReader["KARTA_VID"].ToString();

                    if (oReader["KARTA_AADHAR_VAULT_NO"] != System.DBNull.Value)
                        this.karataAdharvaultno = oReader["KARTA_AADHAR_VAULT_NO"].ToString();

                    if (oReader["KARTA_DOB"] != System.DBNull.Value)
                        this.KartaDateofbirth = DateTime.Parse(oReader["KARTA_DOB"].ToString(), format);
                    else this.KartaDateofbirth = DateTime.MinValue;

                    if (oReader["SECOND_HOLDER_AADHAAR"] != System.DBNull.Value)
                        this.AadharIdSecondHolder = oReader["SECOND_HOLDER_AADHAAR"].ToString();
                    /*Sagar*/
                    if (oReader["THIRD_HOLDER_AADHAAR"] != System.DBNull.Value)
                        this.AadharIdThirdHolder = oReader["THIRD_HOLDER_AADHAAR"].ToString();

                    /*kajal*/
                    if (oReader["NO_OF_COPARCENERS_MEMBERS"] != System.DBNull.Value)
                        this.NoOfMembers = Convert.ToInt16(oReader["NO_OF_COPARCENERS_MEMBERS"]);
                    if (oReader["ANCESTRAL_FLAG"] != System.DBNull.Value)
                        this.Ancestralflg = Convert.ToInt16(oReader["ANCESTRAL_FLAG"]);
                    if (oReader["UPI_ID"] != System.DBNull.Value)
                        this.UPIID = oReader["UPI_ID"].ToString();
                    if (oReader["IS_FIRST_HOLDER_AADHAAR_VERIFIED"] != System.DBNull.Value)
                        this.FrstHldrAadharAuthUIDAI = Convert.ToChar(oReader["IS_FIRST_HOLDER_AADHAAR_VERIFIED"]);
                    if (oReader["IS_SECOND_HOLDER_AADHAAR_VERIFIED"] != System.DBNull.Value)
                        this.SecHldrAadharAuthUIDAI = Convert.ToChar(oReader["IS_SECOND_HOLDER_AADHAAR_VERIFIED"]);
                    if (oReader["IS_THIRD_HOLDER_AADHAAR_VERIFIED"] != System.DBNull.Value)
                        this.thrdHldrAadharAuthUIDAI = Convert.ToChar(oReader["IS_THIRD_HOLDER_AADHAAR_VERIFIED"]);
                    if (oReader["FIRST_HOLDER_AADHAAR_REASON"] != System.DBNull.Value)
                    {
                        this.FrstHldrReasonofAdhrNonupdate = Convert.ToInt16(oReader["FIRST_HOLDER_AADHAAR_REASON"]);
                    }
                    //else { this.FrstHldrReasonofAdhrNonupdate = 0; }
                    if (oReader["SECOND_HOLDER_AADHAAR_REASON"] != System.DBNull.Value)
                    {
                        this.SecHldrReasonofAdhrNonupdate = Convert.ToInt16(oReader["SECOND_HOLDER_AADHAAR_REASON"]);
                    }
                    //else { this.SecHldrReasonofAdhrNonupdate = 0; }
                    if (oReader["THIRD_HOLDER_AADHAAR_REASON"] != System.DBNull.Value)
                    {
                        this.ThrdHldrReasonofAdhrNonupdate = Convert.ToInt16(oReader["THIRD_HOLDER_AADHAAR_REASON"]);
                    }
                    //else { this.ThrdHldrReasonofAdhrNonupdate = 0; }
                    /*kajal end*/

                    this.SMSFlag = oReader["FIRST_HOLDER_SMS_FLAG"].ToString();

                    this.AddressProofNotReceived = oReader["PROOF_OF_ADDRESS_NOT_SUBMITTED"].ToString();
                    this.SARALFlag = oReader["SARAL"].ToString();
                    this.PositiveConfirmationFlag = oReader["POSITIVE_CONFIRMATION"].ToString();

                    //this.AlternateEmailId= oReader["ALTERNATE_EMAIL_ID"].ToString();
                    this.FirstHolderRelCodeForEmail = oReader["FIRST_HOLDER_REL_CODE_FOR_EMAIL"].ToString();
                    this.FirstHolderRelCodeForMobileno = oReader["FIRST_HOLDER_REL_CODE_FOR_MOBILE_NO"].ToString();
                    this.FirstHolderRelFlagForEmail = oReader["FIRST_HOLDER_REL_FLAG_FOR_EMAIL"].ToString();
                    this.FirstHolderRelFlagForMobileno = oReader["FIRST_HOLDER_REL_FLAG_FOR_MOBILE_NO"].ToString();
                    this.FirstHolderRelNameforEmail = oReader["FIRST_HOLDER_REL_NAME_FOR_EMAIL"].ToString();
                    this.FirstHolderRelNameforMobileno = oReader["FIRST_HOLDER_REL_NAME_FOR_MOBILE_NO"].ToString();
                    this.FirstHolderRelPanforEmail = oReader["FIRST_HOLDER_REL_PAN_FOR_EMAIL"].ToString();
                    this.FirstHolderRelPanforMobileno = oReader["FIRST_HOLDER_REL_PAN_FOR_MOBILE_NO"].ToString();
                    this.SecondHolderRelCodeForEmail = oReader["SECOND_HOLDER_REL_CODE_FOR_EMAIL"].ToString();
                    this.SecondHolderRelCodeForMobileno = oReader["SECOND_HOLDER_REL_CODE_FOR_MOBILE_NO"].ToString();
                    this.SecondHolderRelFlagForEmail = oReader["SECOND_HOLDER_REL_FLAG_FOR_EMAIL"].ToString();
                    this.SecondHolderRelFlagForMobileno = oReader["SECOND_HOLDER_REL_FLAG_FOR_MOBILE_NO"].ToString();
                    this.SecondHolderRelNameforEmail = oReader["SECOND_HOLDER_REL_NAME_FOR_EMAIL"].ToString();
                    this.SecondHolderRelNameforMobileno = oReader["SECOND_HOLDER_REL_NAME_FOR_MOBILE_NO"].ToString();
                    this.SecondHolderRelPanforEmail = oReader["SECOND_HOLDER_REL_PAN_FOR_EMAIL"].ToString();
                    this.SecondHolderRelPanforMobileno = oReader["SECOND_HOLDER_REL_PAN_FOR_MOBILE_NO"].ToString();
                    this.ThirdHolderRelCodeForEmail = oReader["THIRD_HOLDER_REL_CODE_FOR_EMAIL"].ToString();
                    this.ThirdHolderRelCodeForMobileno = oReader["THIRD_HOLDER_REL_CODE_FOR_MOBILE_NO"].ToString();
                    this.ThirdHolderRelFlagForEmail = oReader["THIRD_HOLDER_REL_FLAG_FOR_EMAIL"].ToString();
                    this.ThirdHolderRelFlagForMobileno = oReader["THIRD_HOLDER_REL_FLAG_FOR_MOBILE_NO"].ToString();
                    this.ThirdHolderRelNameforEmail = oReader["THIRD_HOLDER_REL_NAME_FOR_EMAIL"].ToString();
                    this.ThirdHolderRelNameforMobileno = oReader["THIRD_HOLDER_REL_NAME_FOR_MOBILE_NO"].ToString();
                    this.ThirdHolderRelPanforEmail = oReader["THIRD_HOLDER_REL_PAN_FOR_EMAIL"].ToString();
                    this.ThirdHolderRelPanforMobileno = oReader["THIRD_HOLDER_REL_PAN_FOR_MOBILE_NO"].ToString();

                }
                oComm3.Dispose();
                oReader.Close();
                this.mSpecialAccts = this.SpecialAcctsIntToArrayList(tempSplAcctCode);
                oReader = null;
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetailsNew,Loading from TMP_BO_CLIENT_MASTER_OTHER_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;

                oComm3.Dispose();
                oReader.Close();
                return (false);
            }
            #endregion

            #region load from CHARGES_BANK_DETAILS 
            /// charges bank details 
            SqlCommand oCommChrgsBnk = new SqlCommand();
            try
            {
                string chrgsBnkQuery = "";
                chrgsBnkQuery = "SELECT "
                    + "A.BANK_CODE,"
                    + "BRANCH_CODE,"
                    + "BANK_NAME,"
                    + "BRANCH_NAME,"
                    + "ADDRESS1,"
                    + "ADDRESS2,"
                    + "ADDRESS3,"
                    + "PIN,"
                    + "MICR FROM BANK_BRANCH_MASTER A "
                    + " JOIN BANK_MASTER B ON A.BANK_CODE = B.BANK_CODE "
                    + " WHERE BRANCH_CODE  = '" + this.mChargesBank.BankCode + "'";
                oCommChrgsBnk.CommandText = chrgsBnkQuery;

                oCommChrgsBnk.Connection = this.mConn;
                oReader = oCommChrgsBnk.ExecuteReader();

                while (oReader.Read())
                {
                    this.mChargesBank.BankCode = oReader["BRANCH_CODE"].ToString();
                    this.mChargesBank.Name = oReader["BANK_NAME"].ToString();
                    this.mChargesBank.Branch = oReader["BRANCH_NAME"].ToString();
                    this.mChargesBank.Address1 = oReader["ADDRESS1"].ToString();
                    this.mChargesBank.Address2 = oReader["ADDRESS2"].ToString();
                    this.mChargesBank.Address3 = oReader["ADDRESS3"].ToString();
                    this.mChargesBank.PIN = oReader["PIN"].ToString();
                    this.mChargesBank.MICR = oReader["MICR"].ToString();
                }

                oReader.Close();
                oCommChrgsBnk.Dispose();
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetailsNew,Loading from CHARGES_BANK_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);
            }
            #endregion

            #region load from TMP_SIGNATORY_DETAILS 
            // signatory details 			
            SqlCommand oCommSignatories = new SqlCommand();
            try
            {
                string strSignatoryDetails = "";
                strSignatoryDetails = "SELECT "
                    + "CLIENT_ID,"
                    + "SIGNATORY_NO,"
                    + "SIGNATORY_INDICATOR,"
                    + "SIGNATORY_NAME,"
                    + "REFERENCE,"
                    + "SIGNATORY_ID"
                    + " FROM TMP_SIGNATORY_DETAILS WHERE ACCT_ID = '" + this.AcctID + "' AND SIGNATORY_INDICATOR IN(11,12,13)";

                oCommSignatories.CommandText = strSignatoryDetails;
                oCommSignatories.Connection = this.mConnNSDL;
                oReader = oCommSignatories.ExecuteReader();

                while (oReader.Read())
                {
                    Signatory oSignatory = new Signatory();
                    if (oReader["CLIENT_ID"] != System.DBNull.Value)
                    {
                        oSignatory.ClientID = System.Int32.Parse(oReader["CLIENT_ID"].ToString());
                    }
                    if (oReader["SIGNATORY_NO"] != System.DBNull.Value)
                        oSignatory.Number = System.Int32.Parse(oReader["SIGNATORY_NO"].ToString());
                    if (oReader["SIGNATORY_INDICATOR"] != System.DBNull.Value)
                        oSignatory.Indicator = System.Int32.Parse(oReader["SIGNATORY_INDICATOR"].ToString());
                    oSignatory.Name = oReader["SIGNATORY_NAME"].ToString();

                    oSignatory.Reference = oReader["REFERENCE"].ToString();
                    if (oReader["SIGNATORY_ID"] != System.DBNull.Value)
                        oSignatory.SignatoryId = Int64.Parse(oReader["SIGNATORY_ID"].ToString());
                    else
                        oSignatory.SignatoryId = -1;
                    this.mSignatories.Add(oSignatory);
                }
                oCommSignatories.Dispose();
                oReader.Close();
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetailsNew,Loading from TMP_SIGNATORY_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);

            }
            #endregion

            #region load from TMP_COPARCENER_DETAILS 
            // signatory details 			
            SqlCommand oCommCoparcener = new SqlCommand();
            try
            {
                string strSignatoryDetails = "";
                strSignatoryDetails = "SELECT "
                    + "CLIENT_ID,"
                    + "COPARCENER_MEMBER_NAME,"
                    + "GENDER,"
                    + "DOB,"
                    + "RELATION_WITH_KARTA,"
                    + "IF_COPARCENER_MEMBER"
                    + " FROM TMP_COPARCENER_DETAILS WHERE ACCT_ID = '" + this.AcctID + "'";

                oCommCoparcener.CommandText = strSignatoryDetails;
                oCommCoparcener.Connection = this.mConnNSDL;
                oReader = oCommCoparcener.ExecuteReader();

                while (oReader.Read())
                {
                    eDPBOS.NSDL.Components.Coparcener oCoparcener = new eDPBOS.NSDL.Components.Coparcener();
                    if (oReader["CLIENT_ID"] != System.DBNull.Value)
                    {
                        oCoparcener.ClientID = System.Int32.Parse(oReader["CLIENT_ID"].ToString());
                    }
                    oCoparcener.CoparcenerName = oReader["COPARCENER_MEMBER_NAME"].ToString();
                    if (oReader["GENDER"] != System.DBNull.Value)
                        oCoparcener.Gender = System.Int32.Parse(oReader["GENDER"].ToString());
                    if (oReader["DOB"] != System.DBNull.Value)
                        oCoparcener.DOB = DateTime.Parse(oReader["DOB"].ToString(), format);
                    else
                        oCoparcener.DOB = DateTime.MinValue;
                    oCoparcener.RelationWithKarta = oReader["RELATION_WITH_KARTA"].ToString();
                    if (oReader["IF_COPARCENER_MEMBER"] != System.DBNull.Value)
                        oCoparcener.CoparorMember = System.Int32.Parse(oReader["IF_COPARCENER_MEMBER"].ToString());

                    this.mCopercenerDetails.Add(oCoparcener);
                }
                oCommCoparcener.Dispose();
                oReader.Close();
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetailsNew,Loading from TMP_COPARCENER_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);

            }
            #endregion

            #region load from TMP_NSDL_POA_CLIENT_MAPPING 
            // POA details 			
            if (this.DPMVersion == "12.0")
            {
                SqlCommand oCommPOAs = new SqlCommand();
                try
                {
                    string strPOADetails = "";
                    strPOADetails = "SELECT "
                        + "MAPPING_ID,"
                        + "POA_ID,"
                        + "CLIENT_ID,"
                        + "POA_CREATION_DATE,"
                        + "POA_DEACTIVATION_DATE,"
                        + "HOLDER_INDICATOR,"
                        + "MAPPING_STATUS,"
                        + "POA_TYPE,"
                        + "CREATION_MODIFICATION,"
                        + "REMARKS,"
                        + "BO_STATUS,"
                        + "ENTRY_BY,"
                        + "ENTRY_ON,"
                        + "AUTH_BY,"
                        + "AUTH_ON,"
                        + "LAST_MODIFIED_BY,"
                        + "LAST_MODIFIED_ON,"
                        + "REJECTION_CODE,"
                        + "INSTRUCTION_NO,"
                        + "REJ_REASON_CODE,"
                        + "ACCT_ID"
                        + " FROM TMP_NSDL_POA_CLIENT_MAPPING WHERE ACCT_ID = '" + this.AcctID + "'";

                    oCommPOAs.CommandText = strPOADetails;
                    oCommPOAs.Connection = this.mConnNSDL;
                    oReader = oCommPOAs.ExecuteReader();

                    while (oReader.Read())
                    {
                        //Signatory oSignatory = new Signatory();
                        POA oPOA = new POA();
                        if (oReader["CLIENT_ID"] != System.DBNull.Value)
                        {
                            oPOA.ClientID = System.Int32.Parse(oReader["CLIENT_ID"].ToString());
                        }
                        oPOA.AcctId = System.Int32.Parse(oReader["ACCT_ID"].ToString());

                        if (oReader["POA_CREATION_DATE"] != System.DBNull.Value)
                            oPOA.CreationDate = DateTime.Parse(oReader["POA_CREATION_DATE"].ToString(), format);
                        else
                            oPOA.CreationDate = DateTime.MinValue;

                        if (oReader["POA_DEACTIVATION_DATE"] != System.DBNull.Value)
                            oPOA.DeactivationDate = DateTime.Parse(oReader["POA_DEACTIVATION_DATE"].ToString(), format);
                        else
                            oPOA.DeactivationDate = DateTime.MinValue;

                        oPOA.HolderIndicator = System.Int32.Parse(oReader["HOLDER_INDICATOR"].ToString());
                        oPOA.POAID = System.Int32.Parse(oReader["POA_ID"].ToString());
                        oPOA.POAType = oReader["POA_TYPE"].ToString();
                        if (oReader["REMARKS"] != System.DBNull.Value)
                            oPOA.Remarks = oReader["REMARKS"].ToString();
                        else
                            oPOA.Remarks = "";

                        this.mPOADetails.Add(oPOA);
                    }
                    oCommPOAs.Dispose();
                    oReader.Close();
                }
                catch (Exception ex)
                {
                    this.mLastError.Message = "In LoadDetailsNew,Loading from TMP_NSDL_POA_CLIENT_MAPPING: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                    this.mLastError.Details = ex;
                    return (false);

                }
            }
            #endregion

            #region load from PAYMENT_DETAILS 

            //payment details 
            SqlCommand oCommPaymentDetails = new SqlCommand();
            string strPaymentDetails = "";
            try
            {
                strPaymentDetails = "SELECT "
                    + " ACCT_ID ,"
                    + "MEMBERSHIP_FEES,"
                    + "MEMBER_RECEIPT_NUMBER,"
                    + "DEPOSIT_AMOUNT,"
                    + "DEPOSIT_RECEIPT_NUMBER,"
                    + "CASH_CHEQUE_FLAG,"
                    + "CASH_VALUE,"
                    + "CHEQUE_NUMBER,"
                    + "CHEQUE_VALUE,"
                    + "BANK_NAME FROM ACCT_PAY_DETAILS "
                    + "WHERE ACCT_ID = '" + this.mAcctID + "'";

                oCommPaymentDetails.CommandText = strPaymentDetails;
                oCommPaymentDetails.Connection = this.mConnNSDL;
                oReader = oCommPaymentDetails.ExecuteReader();
                while (oReader.Read())
                {
                    this.oPaymentDetails.MembershipFees = System.Double.Parse(oReader["MEMBERSHIP_FEES"].ToString());
                    this.oPaymentDetails.ReceiptNumber = oReader["MEMBER_RECEIPT_NUMBER"].ToString();
                    if (oReader["DEPOSIT_AMOUNT"].ToString() == DBNull.Value.ToString())
                        this.oPaymentDetails.DepositAmount = -1;
                    else
                        this.oPaymentDetails.DepositAmount = System.Double.Parse(oReader["DEPOSIT_AMOUNT"].ToString());

                    this.oPaymentDetails.DepositReceiptNumber = oReader["DEPOSIT_RECEIPT_NUMBER"].ToString();
                    if (oReader["CASH_VALUE"].ToString() == DBNull.Value.ToString())
                        this.oPaymentDetails.CashAmount = -1;
                    else
                        this.oPaymentDetails.CashAmount = System.Double.Parse(oReader["CASH_VALUE"].ToString());

                    this.oPaymentDetails.ChequeNumber = oReader["CHEQUE_NUMBER"].ToString();
                    if (oReader["CHEQUE_VALUE"].ToString() == DBNull.Value.ToString())
                        this.oPaymentDetails.ChequeAmount = -1;
                    else
                        this.oPaymentDetails.ChequeAmount = System.Double.Parse(oReader["CHEQUE_VALUE"].ToString());

                    this.oPaymentDetails.BankName = oReader["BANK_NAME"].ToString();
                    this.oPaymentDetails.PaymentMode = oReader["CASH_CHEQUE_FLAG"].ToString().ToCharArray()[0];
                }
                oCommPaymentDetails.Dispose();
                oReader.Close();
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetailsNew,Loading from PAYMENT_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);
            }
            #endregion
            //chandni
            #region load from Nominee register 
            //payment details 
            SqlCommand oCommNomineeDetails = new SqlCommand();
            string strNomineeDetails = "";
            try
            {
                strNomineeDetails = "SELECT "
                    + " CLIENT_ID,"
                    + " NAME,"
                    + " ADDRESS1,"
                    + " ADDRESS2,"
                    + " ADDRESS3,"
                    + "ADDRESS4,"
                    + " PIN,"
                    + " RELATIONSHIP_CODE,"
                    + "IS_MINOR, DOB ,"
                    + "MINOR_NOMINEE_GUARDIAN_NAME,"
                    + "MINOR_NOMINEE_GUARDIAN_ADDR1,"
                    + "MINOR_NOMINEE_GUARDIAN_ADDR2,"
                    + "MINOR_NOMINEE_GUARDIAN_ADDR3,"
                    + "MINOR_NOMINEE_GUARDIAN_ADDR4,"
                    + "MINOR_NOMINEE_GUARDIAN_PIN,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_PHONE,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_FAX,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_PAN,"
                    + "FIRST_NOMINEE_SHARE_PERCENTAGE,"
                    + "FIRST_NOMINEE_MOBILE_NO,"
                    + "FIRST_NOMINEE_PHONE_NO,"
                    + "FIRST_NOMINEE_FAX,"
                    + "FIRST_NOMINEE_EMAIL_ID,"
                    + "FIRST_NOMINEE_AADHAR,"
                    + "FIRST_NOMINEE_PAN,"
                    + "FIRST_NOMINEE_BANK_ACCT_NO,"
                    + "FIRST_NOMINEE_BANK_ACCT_TYPE,"
                    + "FIRST_NOMINEE_BANK_CODE,"
                    + "FIRST_NOMINEE_BANK_NAME,"
                    + "FIRST_NOMINEE_CLIENT_ID,"
                    + "SHARE_PERCENTAGE_EQUALITY_FLAG,"

                    + "SECOND_NOMINEE_NAME,"
                    + "SECOND_NOMINEE_ADDRESS1,"
                    + "SECOND_NOMINEE_ADDRESS2,"
                    + "SECOND_NOMINEE_ADDRESS3,"
                    + "SECOND_NOMINEE_ADDRESS4,"
                    + "SECOND_NOMINEE_PIN,"
                    + "SECOND_NOMINEE_RELATIONSHIP_CODE,"
                    + "SECOND_NOMINEE_IS_MINOR,"
                    + "SECOND_NOMINEE_DOB,"
                    + "SECOND_NOMINEE_SHARE_PERCENTAGE,"
                    + "SECOND_NOMINEE_MOBILE_NO,"
                    + "SECOND_NOMINEE_PHONE_NO,"
                    + "SECOND_NOMINEE_FAX,"
                    + "SECOND_NOMINEE_EMAIL_ID,"
                    + "SECOND_NOMINEE_AADHAR,"
                    + "SECOND_NOMINEE_PAN,"
                    + "SECOND_NOMINEE_BANK_ACCT_NO,"
                    + "SECOND_NOMINEE_BANK_ACCT_TYPE,"
                    + "SECOND_NOMINEE_BANK_CODE,"
                    + "SECOND_NOMINEE_BANK_NAME,"
                    + "SECOND_NOMINEE_CLIENT_ID,"
                    + "FIRST_SECOND_GUARDIAN_SAME_FLAG,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_NAME,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_PIN,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_PHONE,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_FAX,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_PAN,"
                    + "THIRD_NOMINEE_NAME,"
                    + "THIRD_NOMINEE_ADDRESS1,"
                    + "THIRD_NOMINEE_ADDRESS2,"
                    + "THIRD_NOMINEE_ADDRESS3,"
                    + "THIRD_NOMINEE_ADDRESS4,"
                    + "THIRD_NOMINEE_PIN,"
                    + "THIRD_NOMINEE_RELATIONSHIP_CODE,"
                    + "THIRD_NOMINEE_IS_MINOR,"
                    + "THIRD_NOMINEE_DOB,"
                    + "THIRD_NOMINEE_SHARE_PERCENTAGE,"
                    + "THIRD_NOMINEE_MOBILE_NO,"
                    + "THIRD_NOMINEE_PHONE_NO,"
                    + "THIRD_NOMINEE_FAX,"
                    + "THIRD_NOMINEE_EMAIL_ID,"
                    + "THIRD_NOMINEE_AADHAR,"
                    + "THIRD_NOMINEE_PAN,"
                    + "THIRD_NOMINEE_BANK_ACCT_NO,"
                    + "THIRD_NOMINEE_BANK_ACCT_TYPE,"
                    + "THIRD_NOMINEE_BANK_CODE,"
                    + "THIRD_NOMINEE_BANK_NAME,"
                    + "THIRD_NOMINEE_CLIENT_ID,"
                    + "FIRST_THIRD_GUARDIAN_SAME_FLAG,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_NAME,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_PIN,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_PHONE,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_FAX,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_PAN,"
                    + "FIRST_NOMINEE_AADHAR_VAULT_NO,"
                    + "SECOND_NOMINEE_AADHAR_VAULT_NO,"
                    + "THIRD_NOMINEE_AADHAR_VAULT_NO,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO,"
                    + "MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO,"

                    + "FIRST_NOMINEE_VID,"
                    + "SECOND_NOMINEE_VID,"
                    + "THIRD_NOMINEE_VID,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_VID,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_VID,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_VID"
                    + " FROM TMP_NOMINEE_REGISTER "
                    + " WHERE ACCT_ID = '" + this.mAcctID + "' AND ( IS_CANCELED = 'N' or IS_CANCELED IS NULL )";


                oCommNomineeDetails.CommandText = strNomineeDetails;
                oCommNomineeDetails.Connection = this.mConnNSDL;
                oReader = oCommNomineeDetails.ExecuteReader();
                while (oReader.Read())
                {
                    // For First Nominee Load Details Select Query
                    if (oReader["ADDRESS1"] != System.DBNull.Value)
                        this.mFirstNominee.Address1 = oReader["ADDRESS1"].ToString();
                    if (oReader["ADDRESS2"] != System.DBNull.Value)
                        this.mFirstNominee.Address2 = oReader["ADDRESS2"].ToString();
                    if (oReader["ADDRESS3"] != System.DBNull.Value)
                        this.mFirstNominee.Address3 = oReader["ADDRESS3"].ToString();
                    if (oReader["ADDRESS4"] != System.DBNull.Value)
                        this.mFirstNominee.Address4 = oReader["ADDRESS4"].ToString();

                    if (oReader["DOB"] != System.DBNull.Value)
                    {
                        this.FirstNominee.Date = DateTime.Parse(oReader["DOB"].ToString(), format);
                    }
                    bool minor;
                    if (oReader["IS_MINOR"].ToString().CompareTo("Y") == 0)
                    {
                        minor = true;
                        if (oReader["MINOR_NOMINEE_GUARDIAN_NAME"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianName = oReader["MINOR_NOMINEE_GUARDIAN_NAME"].ToString();
                        if (oReader["MINOR_NOMINEE_GUARDIAN_ADDR1"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianAddress1 = oReader["MINOR_NOMINEE_GUARDIAN_ADDR1"].ToString();
                        if (oReader["MINOR_NOMINEE_GUARDIAN_ADDR2"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianAddress2 = oReader["MINOR_NOMINEE_GUARDIAN_ADDR2"].ToString();
                        if (oReader["MINOR_NOMINEE_GUARDIAN_ADDR3"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianAddress3 = oReader["MINOR_NOMINEE_GUARDIAN_ADDR3"].ToString();
                        if (oReader["MINOR_NOMINEE_GUARDIAN_ADDR4"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianAddress4 = oReader["MINOR_NOMINEE_GUARDIAN_ADDR4"].ToString();
                        if (oReader["MINOR_NOMINEE_GUARDIAN_PIN"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianPin = oReader["MINOR_NOMINEE_GUARDIAN_PIN"].ToString();
                        //Added By Chandni
                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianMobile = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE"].ToString();
                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_PHONE"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianPhone = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_PHONE"].ToString();
                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianEmail = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL"].ToString();
                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_FAX"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianFax = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_FAX"].ToString();
                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianAadhar = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR"].ToString();
                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_PAN"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianPan = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_PAN"].ToString();
                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianAadharVaultRefNo = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"].ToString();

                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_VID"] != System.DBNull.Value)
                            this.FirstNominee.NomineeMInorVID = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_VID"].ToString();

                    }
                    else
                    {
                        minor = false;
                    }
                    this.mFirstNominee.IsMinor = minor;
                    if (oReader["NAME"] != System.DBNull.Value)
                        this.mFirstNominee.Name = oReader["NAME"].ToString();
                    if (oReader["PIN"] != System.DBNull.Value)
                        this.mFirstNominee.ZIP = oReader["PIN"].ToString();
                    // Added by Chandni
                    if (oReader["FIRST_NOMINEE_SHARE_PERCENTAGE"] != System.DBNull.Value)
                    {
                        this.mFirstNominee.NomineeSharePercentage = System.Int32.Parse(oReader["FIRST_NOMINEE_SHARE_PERCENTAGE"].ToString());
                    }
                    if (oReader["FIRST_NOMINEE_MOBILE_NO"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeMobileNo = oReader["FIRST_NOMINEE_MOBILE_NO"].ToString();
                    if (oReader["FIRST_NOMINEE_PHONE_NO"] != System.DBNull.Value)
                        this.mFirstNominee.NomineePhoneNo = oReader["FIRST_NOMINEE_PHONE_NO"].ToString();
                    if (oReader["FIRST_NOMINEE_FAX"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeFax = oReader["FIRST_NOMINEE_FAX"].ToString();
                    if (oReader["FIRST_NOMINEE_EMAIL_ID"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeEmailId = oReader["FIRST_NOMINEE_EMAIL_ID"].ToString();
                    if (oReader["FIRST_NOMINEE_AADHAR"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeAadhar = oReader["FIRST_NOMINEE_AADHAR"].ToString();
                    if (oReader["FIRST_NOMINEE_PAN"] != System.DBNull.Value)
                        this.mFirstNominee.NomineePan = oReader["FIRST_NOMINEE_PAN"].ToString();
                    if (oReader["FIRST_NOMINEE_BANK_ACCT_NO"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeBankAcctNo = oReader["FIRST_NOMINEE_BANK_ACCT_NO"].ToString();
                    if (oReader["FIRST_NOMINEE_BANK_CODE"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeBankCode = oReader["FIRST_NOMINEE_BANK_CODE"].ToString();
                    if (oReader["FIRST_NOMINEE_BANK_NAME"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeBankAcctName = oReader["FIRST_NOMINEE_BANK_NAME"].ToString();
                    if (oReader["FIRST_NOMINEE_CLIENT_ID"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeClientId = oReader["FIRST_NOMINEE_CLIENT_ID"].ToString();
                    if (oReader["SHARE_PERCENTAGE_EQUALITY_FLAG"] != System.DBNull.Value)
                        this.mFirstNominee.SharePercentageEqualityFlag = oReader["SHARE_PERCENTAGE_EQUALITY_FLAG"].ToString();

                    if (oReader["RELATIONSHIP_CODE"] != System.DBNull.Value)
                        this.mFirstNominee.RelationShip = System.Int32.Parse(oReader["RELATIONSHIP_CODE"].ToString());

                    if (oReader["FIRST_NOMINEE_BANK_ACCT_TYPE"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeBankAcctType = System.Int32.Parse(oReader["FIRST_NOMINEE_BANK_ACCT_TYPE"].ToString());


                    if (oReader["FIRST_NOMINEE_AADHAR_VAULT_NO"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeAadharVaultRefNo = oReader["FIRST_NOMINEE_AADHAR_VAULT_NO"].ToString();

                    if (oReader["FIRST_NOMINEE_VID"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeVID = oReader["FIRST_NOMINEE_VID"].ToString();

                    // For Second Nominee Load Details Select Query

                    //////////////////////////Second nominee////////////////////////
                    if (oReader["SECOND_NOMINEE_ADDRESS1"] != System.DBNull.Value)
                        this.mSecondNominee.Address1 = oReader["SECOND_NOMINEE_ADDRESS1"].ToString();
                    if (oReader["SECOND_NOMINEE_ADDRESS2"] != System.DBNull.Value)
                        this.mSecondNominee.Address2 = oReader["SECOND_NOMINEE_ADDRESS2"].ToString();
                    if (oReader["SECOND_NOMINEE_ADDRESS3"] != System.DBNull.Value)
                        this.mSecondNominee.Address3 = oReader["SECOND_NOMINEE_ADDRESS3"].ToString();
                    if (oReader["SECOND_NOMINEE_ADDRESS4"] != System.DBNull.Value)
                        this.mSecondNominee.Address4 = oReader["SECOND_NOMINEE_ADDRESS4"].ToString();

                    if (oReader["SECOND_NOMINEE_DOB"] != System.DBNull.Value)
                    {
                        this.SecondNominee.Date = DateTime.Parse(oReader["SECOND_NOMINEE_DOB"].ToString(), format);
                    }
                    bool secminor;
                    if (oReader["SECOND_NOMINEE_IS_MINOR"].ToString().CompareTo("Y") == 0)
                    {
                        secminor = true;
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_NAME"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianName = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_NAME"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianAddress1 = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianAddress2 = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianAddress3 = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianAddress4 = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PIN"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianPin = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PIN"].ToString();
                        //Added By Chandni
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianMobile = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PHONE"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianPhone = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PHONE"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianEmail = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_FAX"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianFax = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_FAX"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianAadhar = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PAN"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianPan = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PAN"].ToString();
                        if (oReader["MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianAadharVaultRefNo = oReader["MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"].ToString();

                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_VID"] != System.DBNull.Value)
                            this.SecondNominee.NomineeMInorVID = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_VID"].ToString();

                    }
                    else
                    {
                        secminor = false;
                    }
                    this.mSecondNominee.IsMinor = secminor;
                    if (oReader["SECOND_NOMINEE_NAME"] != System.DBNull.Value)
                        this.mSecondNominee.Name = oReader["SECOND_NOMINEE_NAME"].ToString();
                    if (oReader["SECOND_NOMINEE_PIN"] != System.DBNull.Value)
                        this.mSecondNominee.ZIP = oReader["SECOND_NOMINEE_PIN"].ToString();
                    // Added by Chandni
                    if (oReader["SECOND_NOMINEE_SHARE_PERCENTAGE"] != System.DBNull.Value)
                    {
                        this.mSecondNominee.NomineeSharePercentage = System.Int32.Parse(oReader["SECOND_NOMINEE_SHARE_PERCENTAGE"].ToString());
                    }
                    if (oReader["SECOND_NOMINEE_MOBILE_NO"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeMobileNo = oReader["SECOND_NOMINEE_MOBILE_NO"].ToString();
                    if (oReader["SECOND_NOMINEE_PHONE_NO"] != System.DBNull.Value)
                        this.mSecondNominee.NomineePhoneNo = oReader["SECOND_NOMINEE_PHONE_NO"].ToString();
                    if (oReader["SECOND_NOMINEE_FAX"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeFax = oReader["SECOND_NOMINEE_FAX"].ToString();
                    if (oReader["SECOND_NOMINEE_EMAIL_ID"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeEmailId = oReader["SECOND_NOMINEE_EMAIL_ID"].ToString();
                    if (oReader["SECOND_NOMINEE_AADHAR"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeAadhar = oReader["SECOND_NOMINEE_AADHAR"].ToString();
                    if (oReader["SECOND_NOMINEE_PAN"] != System.DBNull.Value)
                        this.mSecondNominee.NomineePan = oReader["SECOND_NOMINEE_PAN"].ToString();
                    if (oReader["SECOND_NOMINEE_BANK_ACCT_NO"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeBankAcctNo = oReader["SECOND_NOMINEE_BANK_ACCT_NO"].ToString();
                    if (oReader["SECOND_NOMINEE_BANK_CODE"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeBankCode = oReader["SECOND_NOMINEE_BANK_CODE"].ToString();
                    if (oReader["SECOND_NOMINEE_BANK_NAME"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeBankAcctName = oReader["SECOND_NOMINEE_BANK_NAME"].ToString();
                    if (oReader["SECOND_NOMINEE_CLIENT_ID"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeClientId = oReader["SECOND_NOMINEE_CLIENT_ID"].ToString();

                    if (oReader["FIRST_SECOND_GUARDIAN_SAME_FLAG"] != System.DBNull.Value)
                        this.mSecondNominee.FirstSecondGuardianSameFlag = oReader["FIRST_SECOND_GUARDIAN_SAME_FLAG"].ToString();



                    if (oReader["SECOND_NOMINEE_RELATIONSHIP_CODE"] != System.DBNull.Value)
                        this.mSecondNominee.RelationShip = System.Int32.Parse(oReader["SECOND_NOMINEE_RELATIONSHIP_CODE"].ToString());

                    if (oReader["SECOND_NOMINEE_BANK_ACCT_TYPE"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeBankAcctType = System.Int32.Parse(oReader["SECOND_NOMINEE_BANK_ACCT_TYPE"].ToString());


                    if (oReader["SECOND_NOMINEE_AADHAR_VAULT_NO"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeAadharVaultRefNo = oReader["SECOND_NOMINEE_AADHAR_VAULT_NO"].ToString();

                    if (oReader["SECOND_NOMINEE_VID"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeVID = oReader["SECOND_NOMINEE_VID"].ToString();

                    //////////////////////////Third nominee////////////////////////
                    if (oReader["THIRD_NOMINEE_ADDRESS1"] != System.DBNull.Value)
                        this.mThirdNominee.Address1 = oReader["THIRD_NOMINEE_ADDRESS1"].ToString();
                    if (oReader["THIRD_NOMINEE_ADDRESS2"] != System.DBNull.Value)
                        this.mThirdNominee.Address2 = oReader["THIRD_NOMINEE_ADDRESS2"].ToString();
                    if (oReader["THIRD_NOMINEE_ADDRESS3"] != System.DBNull.Value)
                        this.mThirdNominee.Address3 = oReader["THIRD_NOMINEE_ADDRESS3"].ToString();
                    if (oReader["THIRD_NOMINEE_ADDRESS4"] != System.DBNull.Value)
                        this.mThirdNominee.Address4 = oReader["THIRD_NOMINEE_ADDRESS4"].ToString();

                    if (oReader["THIRD_NOMINEE_DOB"] != System.DBNull.Value)
                    {
                        this.ThirdNominee.Date = DateTime.Parse(oReader["THIRD_NOMINEE_DOB"].ToString(), format);
                    }
                    bool thrdminor;
                    if (oReader["THIRD_NOMINEE_IS_MINOR"].ToString().CompareTo("Y") == 0)
                    {
                        thrdminor = true;
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_NAME"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianName = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_NAME"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianAddress1 = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianAddress2 = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianAddress3 = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianAddress4 = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PIN"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianPin = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PIN"].ToString();
                        //Added By Chandni
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianMobile = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PHONE"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianPhone = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PHONE"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianEmail = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_FAX"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianFax = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_FAX"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianAadhar = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PAN"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianPan = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PAN"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianAadharVaultRefNo = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_VID"] != System.DBNull.Value)
                            this.ThirdNominee.NomineeMInorVID = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_VID"].ToString();

                    }
                    else
                    {
                        thrdminor = false;
                    }
                    this.mThirdNominee.IsMinor = thrdminor;
                    if (oReader["THIRD_NOMINEE_NAME"] != System.DBNull.Value)
                        this.mThirdNominee.Name = oReader["THIRD_NOMINEE_NAME"].ToString();
                    if (oReader["THIRD_NOMINEE_PIN"] != System.DBNull.Value)
                        this.mThirdNominee.ZIP = oReader["THIRD_NOMINEE_PIN"].ToString();
                    // Added by Chandni
                    if (oReader["THIRD_NOMINEE_SHARE_PERCENTAGE"] != System.DBNull.Value)
                    {
                        this.mThirdNominee.NomineeSharePercentage = System.Int32.Parse(oReader["THIRD_NOMINEE_SHARE_PERCENTAGE"].ToString());
                    }
                    if (oReader["THIRD_NOMINEE_MOBILE_NO"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeMobileNo = oReader["THIRD_NOMINEE_MOBILE_NO"].ToString();
                    if (oReader["THIRD_NOMINEE_PHONE_NO"] != System.DBNull.Value)
                        this.mThirdNominee.NomineePhoneNo = oReader["THIRD_NOMINEE_PHONE_NO"].ToString();
                    if (oReader["THIRD_NOMINEE_FAX"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeFax = oReader["THIRD_NOMINEE_FAX"].ToString();
                    if (oReader["THIRD_NOMINEE_EMAIL_ID"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeEmailId = oReader["THIRD_NOMINEE_EMAIL_ID"].ToString();
                    if (oReader["THIRD_NOMINEE_AADHAR"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeAadhar = oReader["THIRD_NOMINEE_AADHAR"].ToString();
                    if (oReader["THIRD_NOMINEE_PAN"] != System.DBNull.Value)
                        this.mThirdNominee.NomineePan = oReader["THIRD_NOMINEE_PAN"].ToString();
                    if (oReader["THIRD_NOMINEE_BANK_ACCT_NO"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeBankAcctNo = oReader["THIRD_NOMINEE_BANK_ACCT_NO"].ToString();
                    if (oReader["THIRD_NOMINEE_BANK_CODE"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeBankCode = oReader["THIRD_NOMINEE_BANK_CODE"].ToString();
                    if (oReader["THIRD_NOMINEE_BANK_NAME"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeBankAcctName = oReader["THIRD_NOMINEE_BANK_NAME"].ToString();
                    if (oReader["THIRD_NOMINEE_CLIENT_ID"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeClientId = oReader["THIRD_NOMINEE_CLIENT_ID"].ToString();

                    if (oReader["FIRST_THIRD_GUARDIAN_SAME_FLAG"] != System.DBNull.Value)
                        this.mThirdNominee.FirstThirdGuardianSameFlag = oReader["FIRST_THIRD_GUARDIAN_SAME_FLAG"].ToString();

                    if (oReader["THIRD_NOMINEE_RELATIONSHIP_CODE"] != System.DBNull.Value)
                        this.mThirdNominee.RelationShip = System.Int32.Parse(oReader["THIRD_NOMINEE_RELATIONSHIP_CODE"].ToString());

                    if (oReader["THIRD_NOMINEE_BANK_ACCT_TYPE"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeBankAcctType = System.Int32.Parse(oReader["THIRD_NOMINEE_BANK_ACCT_TYPE"].ToString());


                    if (oReader["THIRD_NOMINEE_AADHAR_VAULT_NO"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeAadharVaultRefNo = oReader["THIRD_NOMINEE_AADHAR_VAULT_NO"].ToString();
                    if (oReader["THIRD_NOMINEE_VID"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeVID = oReader["THIRD_NOMINEE_VID"].ToString();

                    ///////////////////////////////////end////////////


                }
                oCommNomineeDetails.Dispose();
                oReader.Close();
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetailsNew,Loading from TMP_NOMINEE_REGISTER: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                oReader.Close();
                return (false);
            }
            #endregion

            #region load from DPCLIENT_CBSCUSTOMERID_MAP
            SqlCommand oCommMap = new SqlCommand();
            try
            {
                oCommMap.CommandText = "SELECT * FROM DPCLIENT_CBSCUSTOMERID_MAP WHERE ACCT_ID = '" + this.AcctID + "'";
                oCommMap.Connection = this.mConnNSDL;
                oReader = oCommMap.ExecuteReader();

                if (oReader.Read())
                {
                    if (oReader["FIRST_HOLDER_CUSTID"] != System.DBNull.Value)
                        this.CustIdFirstHolder = oReader["FIRST_HOLDER_CUSTID"].ToString();

                    if (oReader["SECOND_HOLDER_CUSTID"] != System.DBNull.Value)
                        this.CustIdSecondHolder = oReader["SECOND_HOLDER_CUSTID"].ToString();

                    if (oReader["THIRD_HOLDER_CUSTID"] != System.DBNull.Value)
                        this.CustIdThirdHolder = oReader["THIRD_HOLDER_CUSTID"].ToString();
                }
                oCommMap.Dispose();
                oReader.Close();
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetailsNew,Loading from TMP_SIGNATORY_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);

            }
            #endregion

            return (true);
        }

        public bool LoadDetails()
        {

            #region load from  BO_CLIENT_MASTER
            string bo_client_query = "";
            bo_client_query = "SELECT  ACCT_ID,"
                + " CLIENT_ID ,"
                + "SHORT_NAME,"
                + "FIRST_HOLDER_NAME,"
                + "BRANCH_CODE,"
                + "BENEFICIARY_TYPE_CODE,"
                + "BENEFICIARY_SUBTYPE_CODE,"
                + "BENEFICIARY_CATEGORY_CODE,"
                + "OCCUPATION_CODE,"
                + "BP_ID,"
                + "DOB,"
                + "CLIENT_ACTIVATION_DATE_TIME,"
                + "STANDING_INST_INDICATOR,"
                + "BENEFICIARY_STATUS_CHANGE_REASON,"
                + "BENEFICIARY_AC_CLOSURE_DATE,"
                + "BENEFICIARY_STATUS_CODE,"
                + "STATUS_CODE,"
                + "BILL_RATE_CODE,"
                + "STATEMENT_FREQ_CODE,"
                + "INTRODUCER_CLIENT_ID,"
                + "FAX_INDEMNITY,"
                + "ENTRY_ON,"
                + "DOC_RCVD,"
                + "[GROUP],"
                + "APP_REF_NO,"
                + "REMARKS,"
                + "ENTRY_BY,"
                + "AUTHORISED_BY,"
                + "AUTHORISED_BY2"
                + " FROM BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.mAcctID + "'";
            SqlDataReader oReader = null;
            SqlCommand oComm = new SqlCommand();
            try
            {
                int tempDocRecievedCode = 0;
                oComm.CommandText = bo_client_query;
                oComm.Connection = this.mConnNSDL;
                oReader = oComm.ExecuteReader();
                if (oReader.Read())
                {

                    this.mClientID = (oReader["CLIENT_ID"] == System.DBNull.Value) ? "" : oReader["CLIENT_ID"].ToString();
                    this.mShortName = oReader["SHORT_NAME"].ToString();
                    this.Name = oReader["FIRST_HOLDER_NAME"].ToString();
                    this.mBranch = oReader["BRANCH_CODE"].ToString();
                    if (oReader["GROUP"] != System.DBNull.Value)
                    {
                        this.mAccountGroup = System.Int32.Parse(oReader["GROUP"].ToString());
            }
                    if (oReader["BENEFICIARY_TYPE_CODE"] != System.DBNull.Value)
            {
                        this.mAccntType = System.Int32.Parse(oReader["BENEFICIARY_TYPE_CODE"].ToString());
                    }
                    if (oReader["BENEFICIARY_SUBTYPE_CODE"] != System.DBNull.Value)
                {
                        this.mAcctSubType = System.Int32.Parse(oReader["BENEFICIARY_SUBTYPE_CODE"].ToString());
                }
                    //oReader["BENEFICIARY_CATEGORY_CODE"]
                    this.mOccupation = oReader["OCCUPATION_CODE"].ToString();
                    //oReader["BP_ID"]
                    if (oReader["DOB"] != System.DBNull.Value)
                        this.mDOB = DateTime.Parse(oReader["DOB"].ToString(), format);
                    else this.mDOB = DateTime.MinValue;

                    if (oReader["STANDING_INST_INDICATOR"].ToString().CompareTo("Y") == 0)
                    {
                        this.StandingInstructionIndicator = true;
            }
                    else
                    {
                        this.StandingInstructionIndicator = false;
                    }
                    if (oReader["CLIENT_ACTIVATION_DATE_TIME"] != System.DBNull.Value)
                        this.mAcctOpeningDate = DateTime.Parse(oReader["CLIENT_ACTIVATION_DATE_TIME"].ToString(), format);
                    if (oReader["BENEFICIARY_AC_CLOSURE_DATE"] != System.DBNull.Value)
                        this.mAcctCloseDate = DateTime.Parse(oReader["BENEFICIARY_AC_CLOSURE_DATE"].ToString(), format);
                    //oReader["BENEFICIARY_STATUS_CHANGE_REASON"];
                    //oReader["BENEFICIARY_AC_CLOSURE_DATE"];				
                    if (oReader["STATUS_CODE"] != System.DBNull.Value)
                        this.mStatusCode = System.Int32.Parse(oReader["STATUS_CODE"].ToString());

                    if (oReader["BENEFICIARY_STATUS_CODE"] != System.DBNull.Value)
                        this.mBeneficiaryStatusCode = System.Int32.Parse(oReader["BENEFICIARY_STATUS_CODE"].ToString());
                    this.mBillScheme = oReader["BILL_RATE_CODE"].ToString().Trim(); ;
                    this.mStatementFrequiency = oReader["STATEMENT_FREQ_CODE"].ToString();
                    if (oReader["INTRODUCER_CLIENT_ID"] != System.DBNull.Value)
                        this.mIntroducerRefID = System.Int32.Parse(oReader["INTRODUCER_CLIENT_ID"].ToString());
                    else this.mIntroducerRefID = -1;
                    if (oReader["FAX_INDEMNITY"].ToString().CompareTo("Y") == 0)
                    {
                        this.mFaxIndemnity = true;
                    }
                    else
                    {
                        this.mFaxIndemnity = false;
        }
                    this.mARN = oReader["APP_REF_NO"].ToString();
                    //oReader["REMARKS"];*/
                    if (oReader["DOC_RCVD"] != System.DBNull.Value)
                        tempDocRecievedCode = System.Int32.Parse(oReader["DOC_RCVD"].ToString());

                    if (oReader["ENTRY_BY"] != System.DBNull.Value)
                        this.mEntryBy = oReader["ENTRY_BY"].ToString();
                    else
                        this.mEntryBy = "";
                    if (oReader["AUTHORISED_BY"] != System.DBNull.Value)
                        this.mAUTHORISED_BY = oReader["AUTHORISED_BY"].ToString();
                    else
                        this.mAUTHORISED_BY = "";
                    if (oReader["AUTHORISED_BY2"] != System.DBNull.Value)
                        this.mAUTHORISED_BY2 = oReader["AUTHORISED_BY2"].ToString();
                    else
                        this.mAUTHORISED_BY2 = "";
                }

                oReader.Close();
                this.mDocumentRecieved = this.DocsIntToArrayList(tempDocRecievedCode);
                oComm.Dispose();
            }
            catch (Exception ex)
        {
                oComm.Dispose();
                this.mLastError.Message = "In LoadDetails,Loading from BO_CLIENT_MASTER: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);
            }
            #endregion
            #region load from  ACCTS_GROUPS
            bo_client_query = "SELECT COUNT(*) FROM ACCTS_GROUPS WHERE GROUP_HEAD  = '" + this.mAcctID + "'";
            oComm = new SqlCommand();
            try
            {
                oComm.CommandText = bo_client_query;
                oComm.Connection = this.mConnNSDL;
                if (oComm.ExecuteScalar().ToString() == "0")
                    IsGroupHead = false;
                else
                    IsGroupHead = true;

                oComm.Dispose();
            }
            catch (Exception ex)
            {
                oComm.Dispose();
                this.mLastError.Message = "n LoadDetails,Loading from ACCTS_GROUPS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);
            }
            #endregion
            #region load from ACCOUNT_CORRESPONDANCE_DETAILS

            SqlCommand oComm2 = new SqlCommand();
            string crrspndncQuery = "";
            crrspndncQuery = "SELECT "
                + " CONTACT_PERSON ,"
                + "ADDRESS_1,"
                + "ADDRESS_2,"
                + "ADDRESS_3,"
                + "ADDRESS_4,"
                + "PIN,"
                + "EMAIL_ID,"
                + "PHONE,"
                + "FAX"
                + " FROM ACCT_CORRESPONDANCE_DETAILS WHERE ACCT_ID = '" + this.mAcctID + "'";

            try
            {
                oComm2.CommandText = crrspndncQuery;
                oComm2.Connection = this.mConnNSDL;
                oReader = oComm2.ExecuteReader();
                if (oReader.Read())
                {
                    this.mContactPerson = oReader["CONTACT_PERSON"].ToString();
                    this.mCorrespondanceAddress.Address1 = oReader["ADDRESS_1"].ToString();
                    this.mCorrespondanceAddress.Address2 = oReader["ADDRESS_2"].ToString();
                    this.mCorrespondanceAddress.Address3 = oReader["ADDRESS_3"].ToString();
                    this.mCorrespondanceAddress.Address4 = oReader["ADDRESS_4"].ToString();
                    this.mCorrespondanceAddress.ZIP = oReader["PIN"].ToString();
                    this.mCorrespondanceAddress.Phone = oReader["PHONE"].ToString();
                    this.mCorrespondanceAddress.FAX = oReader["FAX"].ToString();
                    this.mCorrespondanceAddress.Email = oReader["EMAIL_ID"].ToString();
                    //   this.mCorrespondanceAddress.AlternateEmail = oReader[""].ToString();
            }
                oReader.Close();
                oComm2.Dispose();
        }

            catch (Exception ex)
            {
                oReader.Close();
                oComm2.Dispose();
                this.mLastError.Message = "In LoadDetails,Loading from ACCT_CORRESPONDANCE_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);
            }

            #endregion

            #region load from BO_CLIENT_MASTER_OTHER_DETAILS

            // bo client master other details 
            int tempSplAcctCode = 0;
            SqlCommand oComm3 = new SqlCommand();
            string otherDetails = "";

            otherDetails = "SELECT * 	"
                + " FROM BO_CLIENT_MASTER_OTHER_DETAILS WHERE ACCT_ID = '" + this.mAcctID + "'";
            try
            {
                oComm3.CommandText = otherDetails;
                oComm3.Connection = this.mConnNSDL;
                oReader = oComm3.ExecuteReader();
                if (oReader.Read())
        {
                    this.mFHName = oReader["FIRST_HOLDER_FATHER_NAME"].ToString();
                    this.mLocalAddress.LState = Convert.ToString(oReader["FIRST_HOLDER_STATE"]);
                    this.mLocalAddress.Address1 = oReader["FIRST_HOLDER_ADDRESS_1"].ToString();
                    this.mLocalAddress.Address2 = oReader["FIRST_HOLDER_ADDRESS_2"].ToString();
                    this.mLocalAddress.Address3 = oReader["FIRST_HOLDER_ADDRESS_3"].ToString();
                    this.mLocalAddress.Address4 = oReader["FIRST_HOLDER_ADDRESS_4"].ToString();
                    this.mLocalAddress.FAX = oReader["FIRST_HOLDER_FAX"].ToString();
                    this.mLocalAddress.Phone = oReader["FIRST_HOLDER_PHONE"].ToString();
                    this.mLocalAddress.ZIP = oReader["FIRST_HOLDER_PIN"].ToString();
                    this.mLocalAddress.AlternateEmail = oReader["ALTERNATE_EMAIL_ID"].ToString();
                    this.mLocalAddress.Country = Convert.ToString(oReader["FIRST_HOLDER_COUNTRY"]);
                    this.mITPANumber = oReader["FIRST_HOLDER_PAN"].ToString();
                    this.MAPINId = oReader["FIRST_HOLDER_MAPIN"].ToString();
                    this.MobileNo = oReader["FIRST_HOLDER_MOBILENO"].ToString();
                    this.SMSFlag = oReader["FIRST_HOLDER_SMS_FLAG"].ToString();
                    this.mNomineeGuardianIndicator = oReader["NOMINEE_GUARDIAN_INDICATOR"].ToString();
                    this.mSecondHolder.FatherHusbandName = oReader["SECOND_HOLDER_FATHER_NAME"].ToString();
                    this.mSecondHolder.HolderName = oReader["SECOND_HOLDER_NAME"].ToString();
                    this.mSecondHolder.PAN = oReader["SECOND_HOLDER_PAN"].ToString();
                    this.mSecondHolder.Address_Country = Convert.ToString(oReader["SECOND_HOLDER_COUNTRY"]);
                    this.mSecondHolder.MAPINid = oReader["SECOND_HOLDER_MAPIN"].ToString();
                    this.mSecondHolder.MobileNo = oReader["SECOND_HOLDER_MOBILENO"].ToString();
                    this.mSecondHolder.SMSFlag = oReader["SECOND_HOLDER_SMS_FLAG"].ToString();
                    this.mSecondHolder.EMail = oReader["SECOND_HOLDER_EMAIL"].ToString();
                    this.mSecondHolder.AlternateEMail = oReader["ALTERNATE_SECOND_HOLDER_EMAIL"].ToString();
                    if (oReader["SECOND_HOLDER_FINANCIAL_STATUS"] != System.DBNull.Value)
                        this.mSecondHolder.FinancialStatusSecHolder = Convert.ToString(oReader["SECOND_HOLDER_FINANCIAL_STATUS"]);

                    this.mSecondHolder.FatcaTax = oReader["SEC_HOLDER_FATCA_DETAILS"].ToString();
                    this.mSecondHolder.FatcaBirthofCountry = oReader["SEC_HOLDER_FATCA_COUNTRY"].ToString();
                    this.mSecondHolder.FatcaBirthofPlace = oReader["SEC_HOLDER_FATCA_PLACE"].ToString();
                    this.mSecondHolder.FatcaTINNo = oReader["SEC_HOLDER_FATCA_TIN"].ToString();
                    this.mSecondHolder.FatcaTINContry = oReader["SEC_HOLDER_FATCA_TIN_COUNTRY"].ToString();
                    this.mSecondHolder.FatcaTINType = oReader["SEC_HOLDER_FATCA_TIN_TYPE"].ToString();
                    this.mSecondHolder.KYCRefNo = oReader["SECOND_HOLDER_KYC_REF_NO"].ToString();
                    this.mSecondHolder.NameAsAadhar = oReader["SECOND_HOLDER_NAME_AS_PER_AADHAR"].ToString();
                    this.mSecondHolder.ShareAadharDetails = oReader["SHARE_SECOND_HOLDER_AADHAR"].ToString();
                    this.mSecondHolder.AadharVaultno = oReader["SECOND_HOLDER_AADHAR_VAULT_NO"].ToString();
                    this.mSecondHolder.VID = oReader["SECOND_HOLDER_VID"].ToString();
                    //Sanjay 12/08/2021
                    this.mSecondHolder.PANFlag2ndholder = oReader["PAN_FLAG_SECOND_HOLDER"].ToString();
                    if (oReader["SECOND_HOLDER_DOB"] != System.DBNull.Value)
            {
                        this.mSecondHolder.DOB = DateTime.Parse(oReader["SECOND_HOLDER_DOB"].ToString(), format);
            }
                    if (oReader["SECOND_HOLDER_GENDER"] != System.DBNull.Value)
                    {
                        this.mSecondHolder.mGender = (oReader["SECOND_HOLDER_GENDER"].ToString());
        }

                    this.mThirdHolder.HolderName = oReader["THIRD_HOLDER_NAME"].ToString();
                    this.mThirdHolder.FatherHusbandName = oReader["THIRD_HOLDER_FATHER_NAME"].ToString();
                    this.mThirdHolder.PAN = oReader["THIRD_HOLDER_PAN"].ToString();
                    this.mThirdHolder.MAPINid = oReader["THIRD_HOLDER_MAPIN"].ToString();
                    this.mThirdHolder.MobileNo = oReader["THIRD_HOLDER_MOBILENO"].ToString();
                    this.mThirdHolder.SMSFlag = oReader["THIRD_HOLDER_SMS_FLAG"].ToString();
                    this.mThirdHolder.EMail = oReader["THIRD_HOLDER_EMAIL"].ToString();
                    this.mThirdHolder.AlternateEMail = oReader["ALTERNATE_THIRD_HOLDER_EMAIL"].ToString();
                    this.mThirdHolder.FinancialStatusThrdHolder = oReader["THIRD_HOLDER_FINANCIAL_STATUS"].ToString();
                    if (oReader["THIRD_HOLDER_DOB"] != System.DBNull.Value)
        {
                        this.mThirdHolder.DOB = DateTime.Parse(oReader["THIRD_HOLDER_DOB"].ToString(), format);
                    }

                    this.mThirdHolder.FatcaTax = oReader["THIRD_HOLDER_FATCA_DETAILS"].ToString();
                    this.mThirdHolder.FatcaBirthofCountry = oReader["THIRD_HOLDER_FATCA_COUNTRY"].ToString();
                    this.mThirdHolder.FatcaBirthofPlace = oReader["THIRD_HOLDER_FATCA_PLACE"].ToString();
                    this.mThirdHolder.FatcaTINNo = oReader["THIRD_HOLDER_FATCA_TIN"].ToString();
                    this.mThirdHolder.FatcaTINContry = oReader["THIRD_HOLDER_FATCA_TIN_COUNTRY"].ToString();
                    this.mThirdHolder.FatcaTINType = oReader["THIRD_HOLDER_FATCA_TIN_TYPE"].ToString();
                    this.mThirdHolder.KYCRefNo = oReader["THIRD_HOLDER_KYC_REF_NO"].ToString();
                    this.mThirdHolder.NameAsAadhar = oReader["THIRD_HOLDER_NAME_AS_PER_AADHAR"].ToString();
                    this.mThirdHolder.ShareAadharDetails = oReader["SHARE_THIRD_HOLDER_AADHAR"].ToString();
                    this.mThirdHolder.AadharVaultno = oReader["THIRD_HOLDER_AADHAR_VAULT_NO"].ToString();
                    this.mThirdHolder.VID = oReader["THIRD_HOLDER_VID"].ToString();
                    //Sanjay 12/08/2021
                    this.mThirdHolder.PANFlag3rdholder = oReader["PAN_FLAG_THIRD_HOLDER"].ToString();
                    if (oReader["THIRD_HOLDER_GENDER"] != System.DBNull.Value)
            {
                        this.mThirdHolder.mGender = (oReader["THIRD_HOLDER_GENDER"].ToString());
                    }
                    // added by jigar on 13-03
                    this.mAddressPrefFlag = oReader["ADDRESS_PREF_FLAG"].ToString();
                    //end
                    // added by jigar on 29-03
                    //start
                    this.mFirstHolderPanFlag = oReader["FIRST_HOLDER_PAN_FLAG"].ToString();
                    this.SecondHolderPanFlag = oReader["SECOND_HOLDER_PAN_FLAG"].ToString();
                    this.ThirdHolderPanFlag = oReader["THIRD_HOLDER_PAN_FLAG"].ToString();
                    //end

                    //oReader["ADDRESS_PREF_FLAG"].ToString();				
                    this.mFirstGuardian.Name = oReader["NOMINEE_GUARDIAN_NAME"].ToString();
                    this.mFirstNominee.Name = oReader["NOMINEE_GUARDIAN_NAME"].ToString();

                    this.mFirstGuardian.Address1 = oReader["NOMINEE_GUARDIAN_ADDRESS_1"].ToString();
                    this.mFirstNominee.Address1 = oReader["NOMINEE_GUARDIAN_ADDRESS_1"].ToString();

                    this.mFirstGuardian.Address2 = oReader["NOMINEE_GUARDIAN_ADDRESS_2"].ToString();
                    this.mFirstNominee.Address2 = oReader["NOMINEE_GUARDIAN_ADDRESS_2"].ToString();

                    this.mFirstGuardian.Address3 = oReader["NOMINEE_GUARDIAN_ADDRESS_3"].ToString();
                    this.mFirstNominee.Address3 = oReader["NOMINEE_GUARDIAN_ADDRESS_3"].ToString();

                    this.mFirstGuardian.Address4 = oReader["NOMINEE_GUARDIAN_ADDRESS_4"].ToString();
                    this.mFirstNominee.Address4 = oReader["NOMINEE_GUARDIAN_ADDRESS_4"].ToString();

                    this.mFirstGuardian.Country = oReader["NOMINEE_GUARDIAN_COUNTRY"].ToString();
                    this.mFirstNominee.Country = oReader["NOMINEE_GUARDIAN_COUNTRY"].ToString();
                    this.FirstNominee.MinorNomineeGuardianCountry = Convert.ToString(oReader["MINOR_NOMINEE_GUARDIAN_COUNTRY"]);

                    this.mFirstGuardian.ZIP = oReader["NOMINEE_GUARDIAN_PIN"].ToString();
                    this.mFirstNominee.ZIP = oReader["NOMINEE_GUARDIAN_PIN"].ToString();

                    this.mFirstNominee.NegativeNominationFlag = oReader["NEGATIVE_NOMINATION_FLAG"].ToString(); ;
                    this.mFirstNominee.NegativeNominationRemark = oReader["NEGATIVE_NOMINATION_REMARKS"].ToString(); ;

                    this.mDividentBank.AccountNumber = oReader["BANK_ACCT_NO"].ToString();
                    this.mDividentBank.AccountType = oReader["BANK_ACCT_TYPE"].ToString();
                    this.mDividentBank.Name = oReader["BANK_NAME"].ToString();
                    this.mDividentBank.MICR = oReader["BANK_MICR"].ToString();
                    this.mDividentBank.Address1 = oReader["BANK_ADDRESS_1"].ToString();
                    this.mDividentBank.Address2 = oReader["BANK_ADDRESS_2"].ToString();
                    this.mDividentBank.Address3 = oReader["BANK_ADDRESS_3"].ToString();
                    this.mDividentBank.Address4 = oReader["BANK_ADDRESS_4"].ToString();
                    this.mDividentBank.PIN = oReader["BANK_ADDRESS_PIN"].ToString();

                    //ADDED ON 6JUN08 BY RAGHUNATH : TO GET NATURE_OF_BUSINESS AND FINANACIAL STATUS
                    this.mDividentBank.NatureOfBusiness = oReader["NATURE_OF_BUSINESS"].ToString();
                    this.mDividentBank.FinancialStatus = oReader["FINANCIAL_STATUS"].ToString();
                    //END.
                    this.mIPVPerformed = oReader["IPV_PERFORMED"].ToString();
                    this.mOnetimedeclareation = oReader["GSEC_IDT_FLAG"].ToString();
                    this.mIPVType = oReader["IPV_TYPE"].ToString();

                    if (oReader["SI_EXECUTION_DATE"] != System.DBNull.Value)
                    {
                        this.mSIExecDate = DateTime.Parse(oReader["SI_EXECUTION_DATE"].ToString(), format);
                    }
                    else
                    {
                        this.mSIExecDate = DateTime.MinValue;
                    }
                    if (oReader["AUTO_PLEDGE_SI_FLAG"].ToString().CompareTo("Y") == 0)
                    {
                        this.StandingInstructionPledge = true;
                    }
                    else
                    {
                        this.StandingInstructionPledge = false;
                    }
                    this.mRBIReferenceNumber = oReader["RBI_REF_NO"].ToString();
                    if (this.mAccntType.ToString().Trim() == "16")
                    {
                        if (oReader["DATE_OF_FORMATION"] != System.DBNull.Value)
                            this.mRBIApprovalDate = DateTime.Parse(oReader["DATE_OF_FORMATION"].ToString(), format);
                        else this.mRBIApprovalDate = DateTime.MinValue;
            }
                    else
            {
                        if (oReader["RBI_APPROVAL_DATE"] != System.DBNull.Value)
                            this.mRBIApprovalDate = DateTime.Parse(oReader["RBI_APPROVAL_DATE"].ToString(), format);
                        else this.mRBIApprovalDate = DateTime.MinValue;
            }
                    //	oReader["SEBI_REG_NO"].ToString();
                    this.mTaxDeductStatus = oReader["TAX_DEDUCT_STATUS"].ToString();
                    this.mForeignAddress.CState
                        = oReader["FOREIGN_ADDRESS_STATE"].ToString();
                    this.mForeignAddress.Address1
                        = oReader["FOREIGN_ADDRESS_1"].ToString();
                    this.mForeignAddress.Address2 =
                        oReader["FOREIGN_ADDRESS_2"].ToString();
                    this.mForeignAddress.Address3 =
                        oReader["FOREIGN_ADDRESS_3"].ToString();
                    this.mForeignAddress.Address4 =
                        oReader["FOREIGN_ADDRESS_4"].ToString();
                    this.mForeignAddress.State =
                        oReader["FOREIGN_STATE"].ToString();
                    this.mForeignAddress.Country = Convert.ToString(oReader["FOREIGN_COUNTRY"]);
                    this.mForeignAddress.ZIP =
                        oReader["FOREIGN_PIN"].ToString();
                    this.mForeignAddress.Phone =
                        oReader["FOREIGN_PHONE"].ToString();
                    this.mForeignAddress.FAX =
                        oReader["FOREIGN_FAX"].ToString();

                    this.mChargesBank.AccountNumber = oReader["CHARGE_BANK_ACCT_NO"].ToString();
                    this.mChargesBank.AccountType = oReader["CHARGE_BANK_ACCT_TYPE"].ToString();
                    this.mChargesBank.BankCode = oReader["CHARGE_BANK_CODE"].ToString();
                    this.mChargesBank.AccountType = oReader["CHARGE_BANK_ACCT_TYPE"].ToString();
                    this.Poa_flag = oReader["POA_FLAG"].ToString();

                    this.mSecondHolder.Address_Building = oReader["SECOND_HOLDER_BUILDING"].ToString();
                    this.mSecondHolder.Address_Street = oReader["SECOND_HOLDER_STREET"].ToString();
                    this.mSecondHolder.Address_Locality = oReader["SECOND_HOLDER_LOCALITY"].ToString();
                    this.mSecondHolder.Address_City = oReader["SECOND_HOLDER_CITY"].ToString();
                    this.mSecondHolder.Address_Pin = oReader["SECOND_HOLDER_PIN"].ToString();
                    this.mSecondHolder.Address_Phone = oReader["SECOND_HOLDER_PHONE"].ToString();
                    this.mSecondHolder.Address_Country = oReader["SECOND_HOLDER_COUNTRY"].ToString();

                    this.mThirdHolder.Address_Building = oReader["THIRD_HOLDER_BUILDING"].ToString();
                    this.mThirdHolder.Address_Street = oReader["THIRD_HOLDER_STREET"].ToString();
                    this.mThirdHolder.Address_Locality = oReader["THIRD_HOLDER_LOCALITY"].ToString();
                    this.mThirdHolder.Address_City = oReader["THIRD_HOLDER_CITY"].ToString();
                    this.mThirdHolder.Address_Pin = oReader["THIRD_HOLDER_PIN"].ToString();
                    this.mThirdHolder.Address_Phone = oReader["THIRD_HOLDER_PHONE"].ToString();
                    this.mThirdHolder.Address_Country = oReader["THIRD_HOLDER_COUNTRY"].ToString();

                    this.mPMLAStaffAccount = oReader["PMLA_IS_STAFF"].ToString();
                    this.mPMLAHouseAccount = oReader["PMLA_IS_HOUSE_ACCT"].ToString();
                    this.mPMLAAcctWithSuspBackground = oReader["PMLA_IS_SUSP_BACKGROUND"].ToString();
                    this.mPMLACircularTradingAccts = oReader["PMLA_IS_CIRCULAR_TRADING"].ToString();
                    this.mPMLAEstabishedBussEntitiesAccts = oReader["PMLA_IS_SIMILAR_CLOSE_NAME"].ToString();
                    this.mPMLAOtherAccts = oReader["PMLA_IS_OTHER"].ToString();
                    this.mPMLAClientWithSpecialCategory = Convert.ToString(oReader["PMLA_IS_SPECIAL_CATEGORY"]);

                    this.DISIssuanceFlag = Convert.ToString(oReader["DIS_ISSUANCE_FLAG"]);
                    this.FATCADetails = Convert.ToString(oReader["FATCA_DETAILS"]);

                    this.FATCACountry = Convert.ToString(oReader["FATCA_COUNTRY"]);
                    this.FATCAPlace = Convert.ToString(oReader["FATCA_PLACE"]);

                    this.FATCATINCountry = Convert.ToString(oReader["FATCA_TIN_COUNTRY"]);
                    this.FATCATINNO = Convert.ToString(oReader["FATCA_TIN"]);
                    this.FATCATINTYPE = Convert.ToString(oReader["FATCA_TIN_TYPE"]);
                    this.GSTIN = Convert.ToString(oReader["FIRST_HOLDER_GSTIN_NO"]);
                    this.KYCRefNo = Convert.ToString(oReader["FIRST_HOLDER_KYC_REF_NO"]);
                    //shweta
                    // this.ISDCode = oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    //this.mISDCode = oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    //this.mISDCode = oReader["SECOND_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    //this.mISDCode = oReader["THIRD_HOLDER_ISD_CODE_MOBILE_NO"].ToString();

                    //By Sanjay
                    string code = Convert.ToString(oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"]);
                    if (code == "0")
                    {
                        this.mISDCode = "91";//oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }
                    else
                    {
                        this.mISDCode = oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }

                    string code2 = Convert.ToString(oReader["SECOND_HOLDER_ISD_CODE_MOBILE_NO"]);
                    if (code2 == "0")
                    {
                        this.mSecondHolder.ISDCode = "91";//oReader["SECOND_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }
                    else
                    {
                        this.mSecondHolder.ISDCode = oReader["SECOND_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }

                    string code3 = Convert.ToString(oReader["THIRD_HOLDER_ISD_CODE_MOBILE_NO"]);
                    if (code3 == "0")
                    {
                        this.mThirdHolder.ISDCode = "91";//oReader["THIRD_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }
                    else
                    {
                        this.mThirdHolder.ISDCode = oReader["THIRD_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }
                    //End
                    this.mLEINo = Convert.ToString(oReader["LEI_NO"]);
                    this.mNetWorth = oReader["NET_WORTH"].ToString();

                    //By sanjay 11/08/2021
                    if (oReader["NET_WORTH_DATE"] != System.DBNull.Value)
                    {
                        this.mNetWorthDt = DateTime.Parse(oReader["NET_WORTH_DATE"].ToString(), format);
                    }
                    else
                    {
                        this.mNetWorthDt = DateTime.MinValue;
                    }
                    //this.mNetWorthDt = DateTime.Parse(oReader["NET_WORTH_DATE"].ToString(), format);

                    this.mFinancialPANFlag = oReader["PAN_FLAG_FIRST_HOLDER"].ToString();
                    this.mSecondHolderPANFlag = oReader["PAN_FLAG_SECOND_HOLDER"].ToString();
                    this.mThirdHolderPANFlag = oReader["PAN_FLAG_THIRD_HOLDER"].ToString();

                    this.GIncomeRange = oReader["GROSS_ANNUAL_INCOME_RANGE"].ToString();
                    //end

                    this.mPMLARemarks = oReader["PMLA_REMARKS"].ToString();
                    this.mGender = oReader["GENDER"].ToString();
                    this.mRiskCategory = Convert.ToString(oReader["RISK_CATEGORY"]);

                    if (oReader["SPECIAL_ACCT_REMARK"] != System.DBNull.Value)
                        tempSplAcctCode = System.Int32.Parse(oReader["SPECIAL_ACCT_REMARK"].ToString());

                    if (oReader["GROUP_NAME"] != System.DBNull.Value)
                        this.GroupName = oReader["GROUP_NAME"].ToString();
                    if (oReader["IS_COMPRESSED_MAIL"] != System.DBNull.Value)
                        this.mCompressedMail = oReader["IS_COMPRESSED_MAIL"].ToString();
                    if (oReader["REPORT_FORMAT"] != System.DBNull.Value)
                        this.mReportFormat = oReader["REPORT_FORMAT"].ToString();
                    if (oReader["IS_SIGNED_PDF"] != System.DBNull.Value)
                        this.SignedPDF = oReader["IS_SIGNED_PDF"].ToString();
                    if (oReader["IS_ENCRYPTED_PDF"] != System.DBNull.Value)
                        this.EncryptedPDF = oReader["IS_ENCRYPTED_PDF"].ToString();
                    if (oReader["IS_ESTATEMENT"] != System.DBNull.Value)
                        this.Estatment = oReader["IS_ESTATEMENT"].ToString();

                    if (oReader["HUF_NAME"] != System.DBNull.Value)
                        this.HUFName = oReader["HUF_NAME"].ToString();

                    //SBI CAP
                    if (oReader["CARE_OF_ADD_FLAG"] != System.DBNull.Value)
                        this.CareOfAddressFlag = oReader["CARE_OF_ADD_FLAG"].ToString();

                    if (oReader["MINOR_HOLDER_NOMINEE_INDICATOR"] != System.DBNull.Value)
                        this.MinorHolderNomineeFlag = oReader["MINOR_HOLDER_NOMINEE_INDICATOR"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_NAME"] != System.DBNull.Value)
                        this.MinorHolderNomineeName = oReader["MINOR_HOLDER_NOMINEE_NAME"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_ADDR1"] != System.DBNull.Value)
                        this.MinorHolderNomineeAdd1 = oReader["MINOR_HOLDER_NOMINEE_ADDR1"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_ADDR2"] != System.DBNull.Value)
                        this.MinorHolderNomineeAdd2 = oReader["MINOR_HOLDER_NOMINEE_ADDR2"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_ADDR3"] != System.DBNull.Value)
                        this.MinorHolderNomineeAdd3 = oReader["MINOR_HOLDER_NOMINEE_ADDR3"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_ADDR4"] != System.DBNull.Value)
                        this.MinorHolderNomineeAdd4 = oReader["MINOR_HOLDER_NOMINEE_ADDR4"].ToString();
                    //if (oReader["MINOR_HOLDER_NOMINEE_COUNTRY"]!=System.DBNull.Value)
                    //	this.MinorHolderNomineeCountry = oReader["MINOR_HOLDER_NOMINEE_COUNTRY"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_PIN"] != System.DBNull.Value)
                        this.MinorHolderNomineePin = oReader["MINOR_HOLDER_NOMINEE_PIN"].ToString();

                    if (this.DPMVersion == "12.0")
                    {
                        if (oReader["FIRST_HOLDER_AUTH_FLAG"] != System.DBNull.Value)
                            this.FirstHolderAuthFlag = oReader["FIRST_HOLDER_AUTH_FLAG"].ToString();

                        if (oReader["SECOND_HOLDER_AUTH_FLAG"] != System.DBNull.Value)
                            this.SecondHolderAuthFlag = oReader["SECOND_HOLDER_AUTH_FLAG"].ToString();

                        if (oReader["THIRD_HOLDER_AUTH_FLAG"] != System.DBNull.Value)
                            this.ThirdHolderAuthFlag = oReader["THIRD_HOLDER_AUTH_FLAG"].ToString();

                        if (oReader["COMMODITY_FLAG"] != System.DBNull.Value)
                            this.CommodityFlag = oReader["COMMODITY_FLAG"].ToString();

                        if (oReader["IFSC"] != System.DBNull.Value)
                            this.IFSC = oReader["IFSC"].ToString();

                        if (oReader["FRANCHISE_CODE"] != System.DBNull.Value)
                            this.FranchiseCode = oReader["FRANCHISE_CODE"].ToString();

                    }

                    if (oReader["BSDA_FLAG"] != System.DBNull.Value)
                        this.BSDA = (oReader["BSDA_FLAG"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["VOLUNTARY_NON_BSDA_FLAG"] != System.DBNull.Value || oReader["VOLUNTARY_NON_BSDA_FLAG"].ToString().Trim() != "")
                        this.NonVoluntaryBSDA = (oReader["VOLUNTARY_NON_BSDA_FLAG"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["RGESS_FLAG"] != System.DBNull.Value)
                        this.RGESS = (oReader["RGESS_FLAG"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["CUSTODIAL_CLIENT_FLAG"] != System.DBNull.Value)
                        this.CCF = (oReader["CUSTODIAL_CLIENT_FLAG"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["FIRST_NO_DOWNLOAD_EMAIL_TO_RTA"] != System.DBNull.Value)
                        this.FirstEmailRTA = (oReader["FIRST_NO_DOWNLOAD_EMAIL_TO_RTA"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["SECOND_NO_DOWNLOAD_EMAIL_TO_RTA"] != System.DBNull.Value)
                        this.SecondEmailRTA = (oReader["SECOND_NO_DOWNLOAD_EMAIL_TO_RTA"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["THIRD_NO_DOWNLOAD_EMAIL_TO_RTA"] != System.DBNull.Value)
                        this.ThirdEmailRTA = (oReader["THIRD_NO_DOWNLOAD_EMAIL_TO_RTA"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["FIRST_HOLDER_AADHAAR"] != System.DBNull.Value)
                        this.AadharIdFirstHolder = oReader["FIRST_HOLDER_AADHAAR"].ToString();

                    if (oReader["FIRST_HOLDER_NAME_AS_PER_AADHAR"] != System.DBNull.Value)
                        this.NameAsAadhar = oReader["FIRST_HOLDER_NAME_AS_PER_AADHAR"].ToString();

                    if (oReader["SHARE_FIRST_HOLDER_AADHAR"] != System.DBNull.Value)
                        this.ShareAadharDetails = oReader["SHARE_FIRST_HOLDER_AADHAR"].ToString();

                    if (oReader["FIRST_HOLDER_AADHAR_VAULT_NO"] != System.DBNull.Value)
                        this.AadharVaultno = oReader["FIRST_HOLDER_AADHAR_VAULT_NO"].ToString();
                    if (oReader["FIRST_HOLDER_VID"] != System.DBNull.Value)
                        this.VID = oReader["FIRST_HOLDER_VID"].ToString();

                    if (oReader["KARTA_FATHER_HUSB_NAME"] != System.DBNull.Value)
                        this.KartafatherName = oReader["KARTA_FATHER_HUSB_NAME"].ToString();

                    if (oReader["KARTA_GENDER"] != System.DBNull.Value)
                        this.KaratGender = oReader["KARTA_GENDER"].ToString();

                    if (oReader["KARTA_PAN"] != System.DBNull.Value)
                        this.kartaPAN = oReader["KARTA_PAN"].ToString();

                    if (oReader["KARTA_AADHAAR"] != System.DBNull.Value)
                        this.karatAdharId = oReader["KARTA_AADHAAR"].ToString();

                    if (oReader["KARTA_VID"] != System.DBNull.Value)
                        this.karataVID = oReader["KARTA_VID"].ToString();

                    if (oReader["KARTA_AADHAR_VAULT_NO"] != System.DBNull.Value)
                        this.karataAdharvaultno = oReader["KARTA_AADHAR_VAULT_NO"].ToString();

                    if (oReader["KARTA_DOB"] != System.DBNull.Value)
                        this.KartaDateofbirth = DateTime.Parse(oReader["KARTA_DOB"].ToString(), format);
                    else this.KartaDateofbirth = DateTime.MinValue;



                    if (oReader["SECOND_HOLDER_AADHAAR"] != System.DBNull.Value)
                        this.AadharIdSecondHolder = oReader["SECOND_HOLDER_AADHAAR"].ToString();

                    if (oReader["THIRD_HOLDER_AADHAAR"] != System.DBNull.Value)
                        this.AadharIdThirdHolder = oReader["THIRD_HOLDER_AADHAAR"].ToString();

                    /*kajal*/
                    if (oReader["NO_OF_COPARCENERS_MEMBERS"] != System.DBNull.Value)
                        this.NoOfMembers = Convert.ToInt16(oReader["NO_OF_COPARCENERS_MEMBERS"]);
                    if (oReader["ANCESTRAL_FLAG"] != System.DBNull.Value)
                        this.Ancestralflg = Convert.ToInt16(oReader["ANCESTRAL_FLAG"]);
                    if (oReader["UPI_ID"] != System.DBNull.Value)
                        this.UPIID = oReader["UPI_ID"].ToString();
                    if (oReader["IS_FIRST_HOLDER_AADHAAR_VERIFIED"] != System.DBNull.Value)
                        this.FrstHldrAadharAuthUIDAI = Convert.ToChar(oReader["IS_FIRST_HOLDER_AADHAAR_VERIFIED"]);
                    if (oReader["IS_SECOND_HOLDER_AADHAAR_VERIFIED"] != System.DBNull.Value)
                        this.SecHldrAadharAuthUIDAI = Convert.ToChar(oReader["IS_SECOND_HOLDER_AADHAAR_VERIFIED"]);
                    if (oReader["IS_THIRD_HOLDER_AADHAAR_VERIFIED"] != System.DBNull.Value)
                        this.thrdHldrAadharAuthUIDAI = Convert.ToChar(oReader["IS_THIRD_HOLDER_AADHAAR_VERIFIED"]);
                    if (oReader["FIRST_HOLDER_AADHAAR_REASON"] != System.DBNull.Value)
                        this.FrstHldrReasonofAdhrNonupdate = Convert.ToInt16(oReader["FIRST_HOLDER_AADHAAR_REASON"]);
                    if (oReader["SECOND_HOLDER_AADHAAR_REASON"] != System.DBNull.Value)
                        this.SecHldrReasonofAdhrNonupdate = Convert.ToInt16(oReader["SECOND_HOLDER_AADHAAR_REASON"]);
                    if (oReader["THIRD_HOLDER_AADHAAR_REASON"] != System.DBNull.Value)
                        this.ThrdHldrReasonofAdhrNonupdate = Convert.ToInt16(oReader["THIRD_HOLDER_AADHAAR_REASON"]);
                    /*kajal end*/

                    this.AddressProofNotReceived = oReader["PROOF_OF_ADDRESS_NOT_SUBMITTED"].ToString();
                    this.SARALFlag = oReader["SARAL"].ToString();
                    this.PositiveConfirmationFlag = oReader["POSITIVE_CONFIRMATION"].ToString();

                    //this.AlternateEmailId= oReader["ALTERNATE_EMAIL_ID"].ToString();
                    this.FirstHolderRelCodeForEmail = oReader["FIRST_HOLDER_REL_CODE_FOR_EMAIL"].ToString();
                    this.FirstHolderRelCodeForMobileno = oReader["FIRST_HOLDER_REL_CODE_FOR_MOBILE_NO"].ToString();
                    this.FirstHolderRelFlagForEmail = oReader["FIRST_HOLDER_REL_FLAG_FOR_EMAIL"].ToString();
                    this.FirstHolderRelFlagForMobileno = oReader["FIRST_HOLDER_REL_FLAG_FOR_MOBILE_NO"].ToString();
                    this.FirstHolderRelNameforEmail = oReader["FIRST_HOLDER_REL_NAME_FOR_EMAIL"].ToString();
                    this.FirstHolderRelNameforMobileno = oReader["FIRST_HOLDER_REL_NAME_FOR_MOBILE_NO"].ToString();
                    this.FirstHolderRelPanforEmail = oReader["FIRST_HOLDER_REL_PAN_FOR_EMAIL"].ToString();
                    this.FirstHolderRelPanforMobileno = oReader["FIRST_HOLDER_REL_PAN_FOR_MOBILE_NO"].ToString();
                    this.SecondHolderRelCodeForEmail = oReader["SECOND_HOLDER_REL_CODE_FOR_EMAIL"].ToString();
                    this.SecondHolderRelCodeForMobileno = oReader["SECOND_HOLDER_REL_CODE_FOR_MOBILE_NO"].ToString();
                    this.SecondHolderRelFlagForEmail = oReader["SECOND_HOLDER_REL_FLAG_FOR_EMAIL"].ToString();
                    this.SecondHolderRelFlagForMobileno = oReader["SECOND_HOLDER_REL_FLAG_FOR_MOBILE_NO"].ToString();
                    this.SecondHolderRelNameforEmail = oReader["SECOND_HOLDER_REL_NAME_FOR_EMAIL"].ToString();
                    this.SecondHolderRelNameforMobileno = oReader["SECOND_HOLDER_REL_NAME_FOR_MOBILE_NO"].ToString();
                    this.SecondHolderRelPanforEmail = oReader["SECOND_HOLDER_REL_PAN_FOR_EMAIL"].ToString();
                    this.SecondHolderRelPanforMobileno = oReader["SECOND_HOLDER_REL_PAN_FOR_MOBILE_NO"].ToString();
                    this.ThirdHolderRelCodeForEmail = oReader["THIRD_HOLDER_REL_CODE_FOR_EMAIL"].ToString();
                    this.ThirdHolderRelCodeForMobileno = oReader["THIRD_HOLDER_REL_CODE_FOR_MOBILE_NO"].ToString();
                    this.ThirdHolderRelFlagForEmail = oReader["THIRD_HOLDER_REL_FLAG_FOR_EMAIL"].ToString();
                    this.ThirdHolderRelFlagForMobileno = oReader["THIRD_HOLDER_REL_FLAG_FOR_MOBILE_NO"].ToString();
                    this.ThirdHolderRelNameforEmail = oReader["THIRD_HOLDER_REL_NAME_FOR_EMAIL"].ToString();
                    this.ThirdHolderRelNameforMobileno = oReader["THIRD_HOLDER_REL_NAME_FOR_MOBILE_NO"].ToString();
                    this.ThirdHolderRelPanforEmail = oReader["THIRD_HOLDER_REL_PAN_FOR_EMAIL"].ToString();
                    this.ThirdHolderRelPanforMobileno = oReader["THIRD_HOLDER_REL_PAN_FOR_MOBILE_NO"].ToString();


                    //byp
                    //this. = oReader["GROSS_ANNUAL_INCOME_RANGE"].ToString();
                    //this. = oReader["NET_WORTH"].ToString();
                    //this.ThirdHolderRelPanforMobileno = oReader["NET_WORTH_DATE"].ToString();
                    //this.ThirdHolderRelPanforMobileno = oReader["LEI_NO"].ToString();
                    //this.ThirdHolderRelPanforMobileno = oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();

                    //this.ThirdHolderRelPanforMobileno = oReader["SECOND_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    //this.ThirdHolderRelPanforMobileno = oReader["THIRD_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    //this.ThirdHolderRelPanforMobileno = oReader["PAN_FLAG_FIRST_HOLDER"].ToString();
                    //this.ThirdHolderRelPanforMobileno = oReader["PAN_FLAG_SECOND_HOLDER"].ToString();
                    //this.ThirdHolderRelPanforMobileno = oReader["PAN_FLAG_THIRD_HOLDER"].ToString();




                  


                }
                oComm3.Dispose();
                oReader.Close();

                this.mSpecialAccts = this.SpecialAcctsIntToArrayList(tempSplAcctCode);
                oReader = null;
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetails,Loading from BO_CLIENT_MASTER_OTHER_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;

                oComm3.Dispose();
                oReader.Close();
                return (false);
            }
            #endregion

            #region load from CHARGES_BANK_DETAILS 
            /// charges bank details 
            SqlCommand oCommChrgsBnk = new SqlCommand();
            try
            {
                string chrgsBnkQuery = "";
                chrgsBnkQuery = "SELECT "
                    + "A.BANK_CODE,"
                    + "BRANCH_CODE,"
                    + "BANK_NAME,"
                    + "BRANCH_NAME,"
                    + "ADDRESS1,"
                    + "ADDRESS2,"
                    + "ADDRESS3,"
                    + "PIN,"
                    + "MICR FROM BANK_BRANCH_MASTER A "
                    + " JOIN BANK_MASTER B ON A.BANK_CODE = B.BANK_CODE "
                    + " WHERE BRANCH_CODE  = '" + this.mChargesBank.BankCode + "'";
                oCommChrgsBnk.CommandText = chrgsBnkQuery;

                oCommChrgsBnk.Connection = this.mConn;
                oReader = oCommChrgsBnk.ExecuteReader();

                while (oReader.Read())
                {
                    this.mChargesBank.BankCode = oReader["BRANCH_CODE"].ToString();
                    this.mChargesBank.Name = oReader["BANK_NAME"].ToString();
                    this.mChargesBank.Branch = oReader["BRANCH_NAME"].ToString();
                    this.mChargesBank.Address1 = oReader["ADDRESS1"].ToString();
                    this.mChargesBank.Address2 = oReader["ADDRESS2"].ToString();
                    this.mChargesBank.Address3 = oReader["ADDRESS3"].ToString();
                    this.mChargesBank.PIN = oReader["PIN"].ToString();
                    this.mChargesBank.MICR = oReader["MICR"].ToString();
                }

                oReader.Close();
                oCommChrgsBnk.Dispose();
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetails,Loading from CHARGES_BANK_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);
            }
            #endregion

            #region load from SIGNATORY_DETAILS 
            // signatory details 			
            SqlCommand oCommSignatories = new SqlCommand();
            try
            {
                string strSignatoryDetails = "";
                strSignatoryDetails = "SELECT "
                    + "CLIENT_ID,"
                    + "SIGNATORY_NO,"
                    + "SIGNATORY_INDICATOR,"
                    + "SIGNATORY_NAME,"
                    + "REFERENCE,"
                    + "SIGNATORY_ID"
                    + " FROM SIGNATORY_DETAILS WHERE ACCT_ID = '" + this.AcctID + "' AND SIGNATORY_INDICATOR IN(11,12,13)  and SIGNATORY_ACTIVE_INACTIVE_FALG != 'D' ";

                oCommSignatories.CommandText = strSignatoryDetails;
                oCommSignatories.Connection = this.mConnNSDL;
                oReader = oCommSignatories.ExecuteReader();

                while (oReader.Read())
                {
                    Signatory oSignatory = new Signatory();
                    if (oReader["CLIENT_ID"] != System.DBNull.Value)
                    {
                        oSignatory.ClientID = System.Int32.Parse(oReader["CLIENT_ID"].ToString());
                    }
                    if (oReader["SIGNATORY_NO"] != System.DBNull.Value)
                        oSignatory.Number = System.Int32.Parse(oReader["SIGNATORY_NO"].ToString());
                    if (oReader["SIGNATORY_INDICATOR"] != System.DBNull.Value)
                        oSignatory.Indicator = System.Int32.Parse(oReader["SIGNATORY_INDICATOR"].ToString());
                    oSignatory.Name = oReader["SIGNATORY_NAME"].ToString();
                    oSignatory.Reference = oReader["REFERENCE"].ToString();
                    if (oReader["SIGNATORY_ID"] != System.DBNull.Value)
                        oSignatory.SignatoryId = Int64.Parse(oReader["SIGNATORY_ID"].ToString());
                    else
                        oSignatory.SignatoryId = -1;

                    this.mSignatories.Add(oSignatory);
                }
                oCommSignatories.Dispose();
                oReader.Close();
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetails,Loading from SIGNATORY_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);

            }
            #endregion

            #region load from COPARCENER_DETAILS 
            // signatory details 			
            SqlCommand oCommCoparcener = new SqlCommand();
            try
            {
                string strSignatoryDetails = "";
                strSignatoryDetails = "SELECT "
                    + "CLIENT_ID,"
                    + "COPARCENER_MEMBER_NAME,"
                    + "GENDER,"
                    + "DOB,"
                    + "RELATION_WITH_KARTA,"
                    + "IF_COPARCENER_MEMBER"
                    + " FROM COPARCENER_DETAILS WHERE ACCT_ID = '" + this.AcctID + "'";

                oCommCoparcener.CommandText = strSignatoryDetails;
                oCommCoparcener.Connection = this.mConnNSDL;
                oReader = oCommCoparcener.ExecuteReader();

                while (oReader.Read())
                {
                    eDPBOS.NSDL.Components.Coparcener oCoparcener = new eDPBOS.NSDL.Components.Coparcener();
                    if (oReader["CLIENT_ID"] != System.DBNull.Value)
                    {
                        oCoparcener.ClientID = System.Int32.Parse(oReader["CLIENT_ID"].ToString());
                    }
                    oCoparcener.CoparcenerName = oReader["COPARCENER_MEMBER_NAME"].ToString();
                    if (oReader["GENDER"] != System.DBNull.Value)
                        oCoparcener.Gender = System.Int32.Parse(oReader["GENDER"].ToString());
                    if (oReader["DOB"] != System.DBNull.Value)
                        oCoparcener.DOB = DateTime.Parse(oReader["DOB"].ToString(), format);
                    else
                        oCoparcener.DOB = DateTime.MinValue;
                    oCoparcener.RelationWithKarta = oReader["RELATION_WITH_KARTA"].ToString();
                    if (oReader["IF_COPARCENER_MEMBER"] != System.DBNull.Value)
                        oCoparcener.CoparorMember = System.Int32.Parse(oReader["IF_COPARCENER_MEMBER"].ToString());

                    this.mCopercenerDetails.Add(oCoparcener);
                }
                oCommCoparcener.Dispose();
                oReader.Close();
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetailsNew,Loading from COPARCENER_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);

            }
            #endregion

            #region load from NSDL_POA_CLIENT_MAPPING 
            // POA details 			
            if (this.DPMVersion == "12.0")
            {
                SqlCommand oCommPOAs = new SqlCommand();
                try
                {
                    string strPOADetails = "";
                    strPOADetails = "SELECT "
                        + "MAPPING_ID,"
                        + "POA_ID,"
                        + "CLIENT_ID,"
                        + "POA_CREATION_DATE,"
                        + "POA_DEACTIVATION_DATE,"
                        + "HOLDER_INDICATOR,"
                        + "MAPPING_STATUS,"
                        + "POA_TYPE,"
                        + "CREATION_MODIFICATION,"
                        + "REMARKS,"
                        + "BO_STATUS,"
                        + "ENTRY_BY,"
                        + "ENTRY_ON,"
                        + "AUTH_BY,"
                        + "AUTH_ON,"
                        + "LAST_MODIFIED_BY,"
                        + "LAST_MODIFIED_ON,"
                        + "REJECTION_CODE,"
                        + "INSTRUCTION_NO,"
                        + "REJ_REASON_CODE,"
                        + "ACCT_ID"
                        + " FROM NSDL_POA_CLIENT_MAPPING WHERE ACCT_ID = '" + this.AcctID + "'";

                    oCommPOAs.CommandText = strPOADetails;
                    oCommPOAs.Connection = this.mConnNSDL;
                    oReader = oCommPOAs.ExecuteReader();

                    while (oReader.Read())
                    {
                        //Signatory oSignatory = new Signatory();
                        POA oPOA = new POA();
                        if (oReader["CLIENT_ID"] != System.DBNull.Value)
                        {
                            oPOA.ClientID = System.Int32.Parse(oReader["CLIENT_ID"].ToString());
                        }
                        oPOA.AcctId = System.Int32.Parse(oReader["ACCT_ID"].ToString());

                        if (oReader["POA_CREATION_DATE"] != System.DBNull.Value)
                            oPOA.CreationDate = DateTime.Parse(oReader["POA_CREATION_DATE"].ToString(), format);
                        else
                            oPOA.CreationDate = DateTime.MinValue;

                        if (oReader["POA_DEACTIVATION_DATE"] != System.DBNull.Value)
                            oPOA.DeactivationDate = DateTime.Parse(oReader["POA_DEACTIVATION_DATE"].ToString(), format);
                        else
                            oPOA.DeactivationDate = DateTime.MinValue;

                        oPOA.HolderIndicator = System.Int32.Parse(oReader["HOLDER_INDICATOR"].ToString());
                        oPOA.POAID = System.Int32.Parse(oReader["POA_ID"].ToString());
                        oPOA.POAType = oReader["POA_TYPE"].ToString();
                        if (oReader["REMARKS"] != System.DBNull.Value)
                            oPOA.Remarks = oReader["REMARKS"].ToString();
                        else
                            oPOA.Remarks = "";

                        this.mPOADetails.Add(oPOA);
                    }
                    oCommPOAs.Dispose();
                    oReader.Close();
                }
                catch (Exception ex)
                {
                    this.mLastError.Message = "In LoadDetails,Loading from NSDL_POA_CLIENT_MAPPING: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                    this.mLastError.Details = ex;
                    return (false);

                }
            }
            #endregion

            #region load from PAYMENT_DETAILS 

            //payment details 
            SqlCommand oCommPaymentDetails = new SqlCommand();
            string strPaymentDetails = "";
            try
            {
                strPaymentDetails = "SELECT "
                    + " ACCT_ID ,"
                    + "MEMBERSHIP_FEES,"
                    + "MEMBER_RECEIPT_NUMBER,"
                    + "DEPOSIT_AMOUNT,"
                    + "DEPOSIT_RECEIPT_NUMBER,"
                    + "CASH_CHEQUE_FLAG,"
                    + "CASH_VALUE,"
                    + "CHEQUE_NUMBER,"
                    + "CHEQUE_VALUE,"
                    + "BANK_NAME FROM ACCT_PAY_DETAILS "
                    + "WHERE ACCT_ID = '" + this.mAcctID + "'";

                oCommPaymentDetails.CommandText = strPaymentDetails;
                oCommPaymentDetails.Connection = this.mConnNSDL;
                oReader = oCommPaymentDetails.ExecuteReader();
                while (oReader.Read())
                {
                    this.oPaymentDetails.MembershipFees = System.Double.Parse(oReader["MEMBERSHIP_FEES"].ToString());
                    this.oPaymentDetails.ReceiptNumber = oReader["MEMBER_RECEIPT_NUMBER"].ToString();
                    if (oReader["DEPOSIT_AMOUNT"].ToString() == DBNull.Value.ToString())
                        this.oPaymentDetails.DepositAmount = -1;
                    else
                        this.oPaymentDetails.DepositAmount = System.Double.Parse(oReader["DEPOSIT_AMOUNT"].ToString());

                    this.oPaymentDetails.DepositReceiptNumber = oReader["DEPOSIT_RECEIPT_NUMBER"].ToString();
                    if (oReader["CASH_VALUE"].ToString() == DBNull.Value.ToString())
                        this.oPaymentDetails.CashAmount = -1;
                    else
                        this.oPaymentDetails.CashAmount = System.Double.Parse(oReader["CASH_VALUE"].ToString());

                    this.oPaymentDetails.ChequeNumber = oReader["CHEQUE_NUMBER"].ToString();
                    if (oReader["CHEQUE_VALUE"].ToString() == DBNull.Value.ToString())
                        this.oPaymentDetails.ChequeAmount = -1;
                    else
                        this.oPaymentDetails.ChequeAmount = System.Double.Parse(oReader["CHEQUE_VALUE"].ToString());

                    this.oPaymentDetails.BankName = oReader["BANK_NAME"].ToString();
                    this.oPaymentDetails.PaymentMode = oReader["CASH_CHEQUE_FLAG"].ToString().ToCharArray()[0];
                }
                oCommPaymentDetails.Dispose();
                oReader.Close();
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetails,Loading from PAYMENT_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);
            }
            #endregion

            #region load from Nominee register 
            //payment details 
            SqlCommand oCommNomineeDetails = new SqlCommand();
            string strNomineeDetails = "";
            try
            {
                strNomineeDetails = "SELECT "
                    + " CLIENT_ID,"
                    + " NAME,"
                    + " ADDRESS1,"
                    + " ADDRESS2,"
                    + " ADDRESS3,"
                    + "ADDRESS4,"
                    + " PIN,"
                    + " RELATIONSHIP_CODE,"
                    + "IS_MINOR, DOB ,"
                    + "MINOR_NOMINEE_GUARDIAN_NAME,"
                    + "MINOR_NOMINEE_GUARDIAN_ADDR1,"
                    + "MINOR_NOMINEE_GUARDIAN_ADDR2,"
                    + "MINOR_NOMINEE_GUARDIAN_ADDR3,"
                    + "MINOR_NOMINEE_GUARDIAN_ADDR4,"
                    + "MINOR_NOMINEE_GUARDIAN_PIN,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_PHONE,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_FAX,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_PAN,"
                    + "FIRST_NOMINEE_SHARE_PERCENTAGE,"
                    + "FIRST_NOMINEE_MOBILE_NO,"
                    + "FIRST_NOMINEE_PHONE_NO,"
                    + "FIRST_NOMINEE_FAX,"
                    + "FIRST_NOMINEE_EMAIL_ID,"
                    + "FIRST_NOMINEE_AADHAR,"
                    + "FIRST_NOMINEE_PAN,"
                    + "FIRST_NOMINEE_BANK_ACCT_NO,"
                    + "FIRST_NOMINEE_BANK_ACCT_TYPE,"
                    + "FIRST_NOMINEE_BANK_CODE,"
                    + "FIRST_NOMINEE_BANK_NAME,"
                    + "FIRST_NOMINEE_CLIENT_ID,"
                    + "SHARE_PERCENTAGE_EQUALITY_FLAG,"

                    + "SECOND_NOMINEE_NAME,"
                    + "SECOND_NOMINEE_ADDRESS1,"
                    + "SECOND_NOMINEE_ADDRESS2,"
                    + "SECOND_NOMINEE_ADDRESS3,"
                    + "SECOND_NOMINEE_ADDRESS4,"
                    + "SECOND_NOMINEE_PIN,"
                    + "SECOND_NOMINEE_RELATIONSHIP_CODE,"
                    + "SECOND_NOMINEE_IS_MINOR,"
                    + "SECOND_NOMINEE_DOB,"
                    + "SECOND_NOMINEE_SHARE_PERCENTAGE,"
                    + "SECOND_NOMINEE_MOBILE_NO,"
                    + "SECOND_NOMINEE_PHONE_NO,"
                    + "SECOND_NOMINEE_FAX,"
                    + "SECOND_NOMINEE_EMAIL_ID,"
                    + "SECOND_NOMINEE_AADHAR,"
                    + "SECOND_NOMINEE_PAN,"
                    + "SECOND_NOMINEE_BANK_ACCT_NO,"
                    + "SECOND_NOMINEE_BANK_ACCT_TYPE,"
                    + "SECOND_NOMINEE_BANK_CODE,"
                    + "SECOND_NOMINEE_BANK_NAME,"
                    + "SECOND_NOMINEE_CLIENT_ID,"
                    + "FIRST_SECOND_GUARDIAN_SAME_FLAG,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_NAME,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_PIN,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_PHONE,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_FAX,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_PAN,"
                    + "THIRD_NOMINEE_NAME,"
                    + "THIRD_NOMINEE_ADDRESS1,"
                    + "THIRD_NOMINEE_ADDRESS2,"
                    + "THIRD_NOMINEE_ADDRESS3,"
                    + "THIRD_NOMINEE_ADDRESS4,"
                    + "THIRD_NOMINEE_PIN,"
                    + "THIRD_NOMINEE_RELATIONSHIP_CODE,"
                    + "THIRD_NOMINEE_IS_MINOR,"
                    + "THIRD_NOMINEE_DOB,"
                    + "THIRD_NOMINEE_SHARE_PERCENTAGE,"
                    + "THIRD_NOMINEE_MOBILE_NO,"
                    + "THIRD_NOMINEE_PHONE_NO,"
                    + "THIRD_NOMINEE_FAX,"
                    + "THIRD_NOMINEE_EMAIL_ID,"
                    + "THIRD_NOMINEE_AADHAR,"
                    + "THIRD_NOMINEE_PAN,"
                    + "THIRD_NOMINEE_BANK_ACCT_NO,"
                    + "THIRD_NOMINEE_BANK_ACCT_TYPE,"
                    + "THIRD_NOMINEE_BANK_CODE,"
                    + "THIRD_NOMINEE_BANK_NAME,"
                    + "THIRD_NOMINEE_CLIENT_ID,"
                    + "FIRST_THIRD_GUARDIAN_SAME_FLAG,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_NAME,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_PIN,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_PHONE,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_FAX,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_PAN,"
                    + "FIRST_NOMINEE_AADHAR_VAULT_NO,"
                    + "SECOND_NOMINEE_AADHAR_VAULT_NO,"
                    + "THIRD_NOMINEE_AADHAR_VAULT_NO,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO,"
                    + "MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO,"

                    + "FIRST_NOMINEE_VID,"
                    + "SECOND_NOMINEE_VID,"
                    + "THIRD_NOMINEE_VID,"
                    + "MINOR_FIRST_NOMINEE_GUARDIAN_VID,"
                    + "MINOR_SECOND_NOMINEE_GUARDIAN_VID,"
                    + "MINOR_THIRD_NOMINEE_GUARDIAN_VID"



                    + " FROM NOMINEE_REGISTER "
                    + " WHERE ACCT_ID = '" + this.mAcctID + "' AND ( IS_CANCELED = 'N' or IS_CANCELED IS NULL )";


                oCommNomineeDetails.CommandText = strNomineeDetails;
                oCommNomineeDetails.Connection = this.mConnNSDL;
                oReader = oCommNomineeDetails.ExecuteReader();
                while (oReader.Read())
                {
                    // For First Nominee Load Details Select Query
                    if (oReader["ADDRESS1"] != System.DBNull.Value)
                        this.mFirstNominee.Address1 = oReader["ADDRESS1"].ToString();
                    if (oReader["ADDRESS2"] != System.DBNull.Value)
                        this.mFirstNominee.Address2 = oReader["ADDRESS2"].ToString();
                    if (oReader["ADDRESS3"] != System.DBNull.Value)
                        this.mFirstNominee.Address3 = oReader["ADDRESS3"].ToString();
                    if (oReader["ADDRESS4"] != System.DBNull.Value)
                        this.mFirstNominee.Address4 = oReader["ADDRESS4"].ToString();

                    if (oReader["DOB"] != System.DBNull.Value)
                    {
                        this.FirstNominee.Date = DateTime.Parse(oReader["DOB"].ToString(), format);
                    }
                    bool minor;
                    if (oReader["IS_MINOR"].ToString().CompareTo("Y") == 0)
                    {
                        minor = true;
                        if (oReader["MINOR_NOMINEE_GUARDIAN_NAME"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianName = oReader["MINOR_NOMINEE_GUARDIAN_NAME"].ToString();
                        if (oReader["MINOR_NOMINEE_GUARDIAN_ADDR1"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianAddress1 = oReader["MINOR_NOMINEE_GUARDIAN_ADDR1"].ToString();
                        if (oReader["MINOR_NOMINEE_GUARDIAN_ADDR2"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianAddress2 = oReader["MINOR_NOMINEE_GUARDIAN_ADDR2"].ToString();
                        if (oReader["MINOR_NOMINEE_GUARDIAN_ADDR3"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianAddress3 = oReader["MINOR_NOMINEE_GUARDIAN_ADDR3"].ToString();
                        if (oReader["MINOR_NOMINEE_GUARDIAN_ADDR4"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianAddress4 = oReader["MINOR_NOMINEE_GUARDIAN_ADDR4"].ToString();
                        if (oReader["MINOR_NOMINEE_GUARDIAN_PIN"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianPin = oReader["MINOR_NOMINEE_GUARDIAN_PIN"].ToString();
                        //Added By Chandni
                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianMobile = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE"].ToString();
                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_PHONE"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianPhone = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_PHONE"].ToString();
                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianEmail = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL"].ToString();
                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_FAX"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianFax = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_FAX"].ToString();
                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianAadhar = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR"].ToString();
                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_PAN"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianPan = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_PAN"].ToString();
                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"] != System.DBNull.Value)
                            this.FirstNominee.MinorNomineeGuardianAadharVaultRefNo = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"].ToString();

                        if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_VID"] != System.DBNull.Value)
                            this.FirstNominee.NomineeMInorVID = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_VID"].ToString();

                    }
                    else
                    {
                        minor = false;
                    }
                    this.mFirstNominee.IsMinor = minor;
                    if (oReader["NAME"] != System.DBNull.Value)
                        this.mFirstNominee.Name = oReader["NAME"].ToString();
                    if (oReader["PIN"] != System.DBNull.Value)
                        this.mFirstNominee.ZIP = oReader["PIN"].ToString();
                    // Added by Chandni
                    if (oReader["FIRST_NOMINEE_SHARE_PERCENTAGE"] != System.DBNull.Value)
                    {
                        this.mFirstNominee.NomineeSharePercentage = System.Int32.Parse(oReader["FIRST_NOMINEE_SHARE_PERCENTAGE"].ToString());
                    }
                    if (oReader["FIRST_NOMINEE_MOBILE_NO"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeMobileNo = oReader["FIRST_NOMINEE_MOBILE_NO"].ToString();

                    if (oReader["FIRST_NOMINEE_VID"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeVID = oReader["FIRST_NOMINEE_VID"].ToString();
                    if (oReader["FIRST_NOMINEE_PHONE_NO"] != System.DBNull.Value)
                        this.mFirstNominee.NomineePhoneNo = oReader["FIRST_NOMINEE_PHONE_NO"].ToString();
                    if (oReader["FIRST_NOMINEE_FAX"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeFax = oReader["FIRST_NOMINEE_FAX"].ToString();
                    if (oReader["FIRST_NOMINEE_EMAIL_ID"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeEmailId = oReader["FIRST_NOMINEE_EMAIL_ID"].ToString();
                    if (oReader["FIRST_NOMINEE_AADHAR"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeAadhar = oReader["FIRST_NOMINEE_AADHAR"].ToString();
                    if (oReader["FIRST_NOMINEE_PAN"] != System.DBNull.Value)
                        this.mFirstNominee.NomineePan = oReader["FIRST_NOMINEE_PAN"].ToString();
                    if (oReader["FIRST_NOMINEE_BANK_ACCT_NO"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeBankAcctNo = oReader["FIRST_NOMINEE_BANK_ACCT_NO"].ToString();
                    if (oReader["FIRST_NOMINEE_BANK_CODE"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeBankCode = oReader["FIRST_NOMINEE_BANK_CODE"].ToString();
                    if (oReader["FIRST_NOMINEE_BANK_NAME"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeBankAcctName = oReader["FIRST_NOMINEE_BANK_NAME"].ToString();
                    if (oReader["FIRST_NOMINEE_CLIENT_ID"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeClientId = oReader["FIRST_NOMINEE_CLIENT_ID"].ToString();
                    if (oReader["SHARE_PERCENTAGE_EQUALITY_FLAG"] != System.DBNull.Value)
                        this.mFirstNominee.SharePercentageEqualityFlag = oReader["SHARE_PERCENTAGE_EQUALITY_FLAG"].ToString();

                    if (oReader["RELATIONSHIP_CODE"] != System.DBNull.Value)
                        this.mFirstNominee.RelationShip = System.Int32.Parse(oReader["RELATIONSHIP_CODE"].ToString());

                    if (oReader["FIRST_NOMINEE_BANK_ACCT_TYPE"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeBankAcctType = System.Int32.Parse(oReader["FIRST_NOMINEE_BANK_ACCT_TYPE"].ToString());


                    if (oReader["FIRST_NOMINEE_AADHAR_VAULT_NO"] != System.DBNull.Value)
                        this.mFirstNominee.NomineeAadharVaultRefNo = oReader["FIRST_NOMINEE_AADHAR_VAULT_NO"].ToString();


                    // For Second Nominee Load Details Select Query

                    //////////////////////////Second nominee////////////////////////
                    if (oReader["SECOND_NOMINEE_ADDRESS1"] != System.DBNull.Value)
                        this.mSecondNominee.Address1 = oReader["SECOND_NOMINEE_ADDRESS1"].ToString();
                    if (oReader["SECOND_NOMINEE_ADDRESS2"] != System.DBNull.Value)
                        this.mSecondNominee.Address2 = oReader["SECOND_NOMINEE_ADDRESS2"].ToString();
                    if (oReader["SECOND_NOMINEE_ADDRESS3"] != System.DBNull.Value)
                        this.mSecondNominee.Address3 = oReader["SECOND_NOMINEE_ADDRESS3"].ToString();
                    if (oReader["SECOND_NOMINEE_ADDRESS4"] != System.DBNull.Value)
                        this.mSecondNominee.Address4 = oReader["SECOND_NOMINEE_ADDRESS4"].ToString();

                    if (oReader["SECOND_NOMINEE_DOB"] != System.DBNull.Value)
                    {
                        this.SecondNominee.Date = DateTime.Parse(oReader["SECOND_NOMINEE_DOB"].ToString(), format);
                    }
                    bool secminor;
                    if (oReader["SECOND_NOMINEE_IS_MINOR"].ToString().CompareTo("Y") == 0)
                    {
                        secminor = true;
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_NAME"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianName = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_NAME"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianAddress1 = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianAddress2 = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianAddress3 = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianAddress4 = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PIN"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianPin = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PIN"].ToString();
                        //Added By Chandni
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianMobile = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PHONE"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianPhone = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PHONE"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianEmail = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_FAX"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianFax = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_FAX"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianAadhar = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PAN"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianPan = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PAN"].ToString();
                        if (oReader["MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"] != System.DBNull.Value)
                            this.SecondNominee.MinorNomineeGuardianAadharVaultRefNo = oReader["MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"].ToString();
                        if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_VID"] != System.DBNull.Value)
                            this.SecondNominee.NomineeMInorVID = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_VID"].ToString();

                    }
                    else
                    {
                        secminor = false;
                    }
                    this.mSecondNominee.IsMinor = secminor;
                    if (oReader["SECOND_NOMINEE_NAME"] != System.DBNull.Value)
                        this.mSecondNominee.Name = oReader["SECOND_NOMINEE_NAME"].ToString();
                    if (oReader["SECOND_NOMINEE_PIN"] != System.DBNull.Value)
                        this.mSecondNominee.ZIP = oReader["SECOND_NOMINEE_PIN"].ToString();
                    // Added by Chandni
                    if (oReader["SECOND_NOMINEE_SHARE_PERCENTAGE"] != System.DBNull.Value)
                    {
                        this.mSecondNominee.NomineeSharePercentage = System.Int32.Parse(oReader["SECOND_NOMINEE_SHARE_PERCENTAGE"].ToString());
                    }
                    if (oReader["SECOND_NOMINEE_MOBILE_NO"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeMobileNo = oReader["SECOND_NOMINEE_MOBILE_NO"].ToString();
                    if (oReader["SECOND_NOMINEE_PHONE_NO"] != System.DBNull.Value)
                        this.mSecondNominee.NomineePhoneNo = oReader["SECOND_NOMINEE_PHONE_NO"].ToString();
                    if (oReader["SECOND_NOMINEE_FAX"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeFax = oReader["SECOND_NOMINEE_FAX"].ToString();
                    if (oReader["SECOND_NOMINEE_EMAIL_ID"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeEmailId = oReader["SECOND_NOMINEE_EMAIL_ID"].ToString();
                    if (oReader["SECOND_NOMINEE_AADHAR"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeAadhar = oReader["SECOND_NOMINEE_AADHAR"].ToString();
                    if (oReader["SECOND_NOMINEE_PAN"] != System.DBNull.Value)
                        this.mSecondNominee.NomineePan = oReader["SECOND_NOMINEE_PAN"].ToString();
                    if (oReader["SECOND_NOMINEE_BANK_ACCT_NO"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeBankAcctNo = oReader["SECOND_NOMINEE_BANK_ACCT_NO"].ToString();
                    if (oReader["SECOND_NOMINEE_BANK_CODE"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeBankCode = oReader["SECOND_NOMINEE_BANK_CODE"].ToString();
                    if (oReader["SECOND_NOMINEE_BANK_NAME"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeBankAcctName = oReader["SECOND_NOMINEE_BANK_NAME"].ToString();
                    if (oReader["SECOND_NOMINEE_CLIENT_ID"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeClientId = oReader["SECOND_NOMINEE_CLIENT_ID"].ToString();

                    if (oReader["FIRST_SECOND_GUARDIAN_SAME_FLAG"] != System.DBNull.Value)
                        this.mSecondNominee.FirstSecondGuardianSameFlag = oReader["FIRST_SECOND_GUARDIAN_SAME_FLAG"].ToString();



                    if (oReader["SECOND_NOMINEE_RELATIONSHIP_CODE"] != System.DBNull.Value)
                        this.mSecondNominee.RelationShip = System.Int32.Parse(oReader["SECOND_NOMINEE_RELATIONSHIP_CODE"].ToString());

                    if (oReader["SECOND_NOMINEE_BANK_ACCT_TYPE"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeBankAcctType = System.Int32.Parse(oReader["SECOND_NOMINEE_BANK_ACCT_TYPE"].ToString());


                    if (oReader["SECOND_NOMINEE_AADHAR_VAULT_NO"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeAadharVaultRefNo = oReader["SECOND_NOMINEE_AADHAR_VAULT_NO"].ToString();

                    if (oReader["SECOND_NOMINEE_VID"] != System.DBNull.Value)
                        this.mSecondNominee.NomineeVID = oReader["SECOND_NOMINEE_VID"].ToString();

                    //////////////////////////Third nominee////////////////////////
                    if (oReader["THIRD_NOMINEE_ADDRESS1"] != System.DBNull.Value)
                        this.mThirdNominee.Address1 = oReader["THIRD_NOMINEE_ADDRESS1"].ToString();
                    if (oReader["THIRD_NOMINEE_ADDRESS2"] != System.DBNull.Value)
                        this.mThirdNominee.Address2 = oReader["THIRD_NOMINEE_ADDRESS2"].ToString();
                    if (oReader["THIRD_NOMINEE_ADDRESS3"] != System.DBNull.Value)
                        this.mThirdNominee.Address3 = oReader["THIRD_NOMINEE_ADDRESS3"].ToString();
                    if (oReader["THIRD_NOMINEE_ADDRESS4"] != System.DBNull.Value)
                        this.mThirdNominee.Address4 = oReader["THIRD_NOMINEE_ADDRESS4"].ToString();

                    if (oReader["THIRD_NOMINEE_DOB"] != System.DBNull.Value)
                    {
                        this.ThirdNominee.Date = DateTime.Parse(oReader["THIRD_NOMINEE_DOB"].ToString(), format);
                    }
                    bool thrdminor;
                    if (oReader["THIRD_NOMINEE_IS_MINOR"].ToString().CompareTo("Y") == 0)
                    {
                        thrdminor = true;
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_NAME"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianName = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_NAME"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianAddress1 = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianAddress2 = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianAddress3 = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianAddress4 = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PIN"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianPin = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PIN"].ToString();
                        //Added By Chandni
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianMobile = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PHONE"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianPhone = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PHONE"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianEmail = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_FAX"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianFax = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_FAX"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianAadhar = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PAN"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianPan = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PAN"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"] != System.DBNull.Value)
                            this.ThirdNominee.MinorNomineeGuardianAadharVaultRefNo = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"].ToString();
                        if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_VID"] != System.DBNull.Value)
                            this.ThirdNominee.NomineeMInorVID = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_VID"].ToString();

                    }
                    else
                    {
                        thrdminor = false;
                    }
                    this.mThirdNominee.IsMinor = thrdminor;
                    if (oReader["THIRD_NOMINEE_NAME"] != System.DBNull.Value)
                        this.mThirdNominee.Name = oReader["THIRD_NOMINEE_NAME"].ToString();
                    if (oReader["THIRD_NOMINEE_PIN"] != System.DBNull.Value)
                        this.mThirdNominee.ZIP = oReader["THIRD_NOMINEE_PIN"].ToString();
                    // Added by Chandni
                    if (oReader["THIRD_NOMINEE_SHARE_PERCENTAGE"] != System.DBNull.Value)
                    {
                        this.mThirdNominee.NomineeSharePercentage = System.Int32.Parse(oReader["THIRD_NOMINEE_SHARE_PERCENTAGE"].ToString());
                    }
                    if (oReader["THIRD_NOMINEE_MOBILE_NO"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeMobileNo = oReader["THIRD_NOMINEE_MOBILE_NO"].ToString();
                    if (oReader["THIRD_NOMINEE_PHONE_NO"] != System.DBNull.Value)
                        this.mThirdNominee.NomineePhoneNo = oReader["THIRD_NOMINEE_PHONE_NO"].ToString();
                    if (oReader["THIRD_NOMINEE_FAX"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeFax = oReader["THIRD_NOMINEE_FAX"].ToString();
                    if (oReader["THIRD_NOMINEE_EMAIL_ID"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeEmailId = oReader["THIRD_NOMINEE_EMAIL_ID"].ToString();
                    if (oReader["THIRD_NOMINEE_AADHAR"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeAadhar = oReader["THIRD_NOMINEE_AADHAR"].ToString();
                    if (oReader["THIRD_NOMINEE_PAN"] != System.DBNull.Value)
                        this.mThirdNominee.NomineePan = oReader["THIRD_NOMINEE_PAN"].ToString();
                    if (oReader["THIRD_NOMINEE_BANK_ACCT_NO"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeBankAcctNo = oReader["THIRD_NOMINEE_BANK_ACCT_NO"].ToString();
                    if (oReader["THIRD_NOMINEE_BANK_CODE"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeBankCode = oReader["THIRD_NOMINEE_BANK_CODE"].ToString();
                    if (oReader["THIRD_NOMINEE_BANK_NAME"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeBankAcctName = oReader["THIRD_NOMINEE_BANK_NAME"].ToString();
                    if (oReader["THIRD_NOMINEE_CLIENT_ID"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeClientId = oReader["THIRD_NOMINEE_CLIENT_ID"].ToString();

                    if (oReader["FIRST_THIRD_GUARDIAN_SAME_FLAG"] != System.DBNull.Value)
                        this.mThirdNominee.FirstThirdGuardianSameFlag = oReader["FIRST_THIRD_GUARDIAN_SAME_FLAG"].ToString();

                    if (oReader["THIRD_NOMINEE_RELATIONSHIP_CODE"] != System.DBNull.Value)
                        this.mThirdNominee.RelationShip = System.Int32.Parse(oReader["THIRD_NOMINEE_RELATIONSHIP_CODE"].ToString());

                    if (oReader["THIRD_NOMINEE_BANK_ACCT_TYPE"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeBankAcctType = System.Int32.Parse(oReader["THIRD_NOMINEE_BANK_ACCT_TYPE"].ToString());

                    if (oReader["THIRD_NOMINEE_AADHAR_VAULT_NO"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeAadharVaultRefNo = oReader["THIRD_NOMINEE_AADHAR_VAULT_NO"].ToString();

                    if (oReader["THIRD_NOMINEE_VID"] != System.DBNull.Value)
                        this.mThirdNominee.NomineeVID = oReader["THIRD_NOMINEE_VID"].ToString();

                    ///////////////////////////////////end////////////


                }
                oCommNomineeDetails.Dispose();
                oReader.Close();
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetails,Loading from NOMINEE_REGISTER: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                oReader.Close();
                return (false);
            }
            #endregion

            #region load from DPCLIENT_CBSCUSTOMERID_MAP
            SqlCommand oCommMap = new SqlCommand();
            try
            {
                oCommMap.CommandText = "SELECT * FROM DPCLIENT_CBSCUSTOMERID_MAP WHERE ACCT_ID = '" + this.AcctID + "'";
                oCommMap.Connection = this.mConnNSDL;
                oReader = oCommMap.ExecuteReader();

                if (oReader.Read())
                {
                    if (oReader["FIRST_HOLDER_CUSTID"] != System.DBNull.Value)
                        this.CustIdFirstHolder = oReader["FIRST_HOLDER_CUSTID"].ToString();

                    if (oReader["SECOND_HOLDER_CUSTID"] != System.DBNull.Value)
                        this.CustIdSecondHolder = oReader["SECOND_HOLDER_CUSTID"].ToString();

                    if (oReader["THIRD_HOLDER_CUSTID"] != System.DBNull.Value)
                        this.CustIdThirdHolder = oReader["THIRD_HOLDER_CUSTID"].ToString();
                }
                oCommMap.Dispose();
                oReader.Close();
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetailsNew,Loading from TMP_SIGNATORY_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);

            }
            #endregion

            return (true);
        }
        public bool SetStatus(int Status)
        {
            string statusUpdate = "";
            statusUpdate = "UPDATE TMP_BO_CLIENT_MASTER SET STATUS_CODE = " + Status + " WHERE ACCT_ID = '" + this.mAcctID + "'";
            try
            {
                SqlCommand oComm = new SqlCommand();
                oComm.Connection = this.mConnNSDL;
                if (this.Transaction != null)
                    oComm.Transaction = this.oTrans;
                oComm.CommandText = statusUpdate;
                oComm.ExecuteNonQuery();
                return (true);
            }
            catch (Exception ex)
            {
                try
                {
                    this.Transaction.Rollback();
                }
                catch { }
                this.mLastError.Message = "In function SetStatus: " + ex.Message + Global.GetErrorMsg("ERR00050.2");
                this.mLastError.Details = ex;
                return (false);
            }

        }


        // 
        public System.Data.DataSet GetFinancialStatusValues()
        {
            try
            {
                SqlConnection sqlConn = this.mConnNSDL;
                DataSet DSFinancialStatus = new DataSet();
                //SqlCommand oCmd = new SqlCommand();
                string QueryString = "SELECT * FROM FINANCIAL_STATUS_MASTER ";

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(QueryString, sqlConn);
                oDbAdptr.Fill(DSFinancialStatus, "FINANCIAL_STATUS_MASTER");
                return DSFinancialStatus;
            }
            catch (Exception ex)
            {
                this.mLastError.Details = ex;
                return null;
            }
        }
        public string GetXML()
        {

            string responseXML = "";
            responseXML = "<ACCOUNT>";
            responseXML += "<ACCT_TYPE>" + this.mAccntType + "</ACCT_TYPE>";
            responseXML += "<ACCOUNT_GROUP>" + this.mAccountGroup + "</ACCOUNT_GROUP>";
            responseXML += "<ACCT_ID>" + this.mAcctID + "</ACCT_ID>";
            string strDate = "";
            strDate = (this.AcctOpeningDate == DateTime.MinValue) ? "" : strDate = this.AcctOpeningDate.ToString("dd/MM/yyyy");
            responseXML += "<ACCT_OPENING_DATE>" + strDate + "</ACCT_OPENING_DATE>";
            responseXML += "<ACCT_SUBTYPE >" + this.mAcctSubType + "</ACCT_SUBTYPE>";
            responseXML += "<ARN>" + this.mARN + "</ARN>";
            responseXML += "<BILL_SCHEME>" + this.mBillScheme + "</BILL_SCHEME>";
            responseXML += "<BRANCH>" + this.mBranch + "</BRANCH>";
            responseXML += "<CLIENTID>" + this.mClientID + "</CLIENTID>";
            responseXML += "<CONTACT_PERSON>" + this.mContactPerson + "</CONTACT_PERSON>";
            strDate = (this.mDOB == DateTime.MinValue) ? "" : this.mDOB.ToString("dd/MM/yyyy");
            responseXML += "<DOB>" + strDate + "</DOB>";
            responseXML += "<FAX_INDEMNITY>" + this.mFaxIndemnity + "</FAX_INDEMNITY>";
            responseXML += "<FHNAME >" + this.mFHName + "</FHNAME>";
            responseXML += "<INTRODUCER>" + this.mIntroducerRefID + "</INTRODUCER>";
            responseXML += "<ITPA>" + this.mITPANumber + "</ITPA>";
            responseXML += "<NAME>" + SecurityElement.Escape(this.mName) + "</NAME>";
            responseXML += "<NOMINEE_GUARDIAN_INDICATOR>" + this.mNomineeGuardianIndicator + "</NOMINEE_GUARDIAN_INDICATOR>";
            responseXML += "<OCCUPATION>" + this.mOccupation + "</OCCUPATION>";
            strDate = (this.RBIApprovalDate == DateTime.MinValue) ? "" : this.RBIApprovalDate.ToString("dd/MM/yyyy");
            responseXML += "<RBI_APPRVL_DT>" + strDate + "</RBI_APPRVL_DT>";
            responseXML += "<RBI_REF_NUMBER>" + this.mRBIReferenceNumber + "</RBI_REF_NUMBER>";
            responseXML += "<REL_ID>" + this.mRelId + "</REL_ID>";
            responseXML += "<SHORT_NAME>" + SecurityElement.Escape(this.mShortName) + "</SHORT_NAME>";
            responseXML += "<STANDING_INS_INDICATOR >" + this.mStandingInstructionIndicator + "</STANDING_INS_INDICATOR>";
            responseXML += "<STMT_FREQUENCY>" + this.mStatementFrequiency + "</STMT_FREQUENCY>";
            responseXML += "<STATUS_CODE>" + this.mStatusCode + "</STATUS_CODE>";
            responseXML += "<TAX_DEDUCT_STAT>" + this.mTaxDeductStatus + "</TAX_DEDUCT_STAT>";
            responseXML += "<TRANSACTION_STATUS>" + this.mTransactionStatusCode + "</TRANSACTION_STATUS>";
            responseXML += "<SECOND_HOLDER >" + this.mSecondHolder.getXML() + "</SECOND_HOLDER>";
            responseXML += "<THIRD_HOLDER>" + this.mThirdHolder.getXML() + "</THIRD_HOLDER>";
            responseXML += "<CADDRESS>" + this.mCorrespondanceAddress.getXML() + "</CADDRESS>";
            responseXML += "<CBANK>" + this.mChargesBank.getXML() + "</CBANK>";
            responseXML += "<DBANK>" + this.mDividentBank.getXML() + "</DBANK>";
            responseXML += "<PAYMENT_DETAILS>" + this.mPaymentDetails.getXML() + "</PAYMENT_DETAILS>";
            responseXML += "<GUARDIAN>" + this.mFirstGuardian.getXML() + "</GUARDIAN>";
            responseXML += "<NOMINEE>" + this.mFirstNominee.getXML() + "</NOMINEE>";
            responseXML += "<FADDRESS>" + this.mForeignAddress.getXML() + "</FADDRESS>";
            responseXML += "<LADDRESS>" + this.mLocalAddress.getXML() + "</LADDRESS>";


            //byp
            responseXML += "<LEINo>" + this.mLEINo + "</LEINo>";
            responseXML += "<NetWorth>" + this.mNetWorth + "</NetWorth>";
            responseXML += "<NetWorthDt>" + this.mNetWorthDt + "</NetWorthDt>";
            responseXML += "<FinancialPANFlag>" + this.mFinancialPANFlag + "</FinancialPANFlag>";
            responseXML += "<mSecondHolderPANFlag>" + this.mSecondHolderPANFlag + "</mSecondHolderPANFlag>";
            responseXML += "<mThirdHolderPANFlag >" + this.mThirdHolderPANFlag + "</mThirdHolderPANFlag >";
            responseXML += "<mGIncomeRange>" + this.mGIncomeRange + "</mGIncomeRange>";



           
            //responseXML += "<DOC_RCVD>"  + this.mDocumentRecieved +"</DOC_RCVD>" ;
            responseXML += "<SIGNATORIES>";
            foreach (Signatory oSignatory in this.mSignatories)
            {
                responseXML += "<SIGNATORY>" + oSignatory.getXML() + "</SIGNATORY>";
            }
            responseXML += "</SIGNATORIES>";
            responseXML += "</ACCOUNT>";

            return (responseXML);
        }
        #endregion

        #region
        public bool DeleteNominee()
        {

            try
            {
                SqlCommand oSqlCmd = new SqlCommand();

                if (this.Transaction != null)
                    oSqlCmd.Transaction = this.Transaction;

                oSqlCmd.CommandType = CommandType.Text;
                oSqlCmd.Connection = this.mConnNSDL;
                string strDeleteNominee = "DELETE TMP_NOMINEE_REGISTER FROM TMP_NOMINEE_REGISTER NR JOIN TMP_BO_CLIENT_MASTER BCM ON NR.ACCT_ID = BCM.ACCT_ID WHERE  NR.ACCT_ID = '" + this.mAcctID + "'";
                oSqlCmd.CommandText = strDeleteNominee;
                oSqlCmd.ExecuteNonQuery();
                return true;
            }
            catch (Exception Ex)
            {
                this.mLastError.Message = "In function DeleteNominee: " + Ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = Ex;
                return false;
            }
        }
        #endregion


        public bool AccOpenValidateData(string InputXMLBoClientMaster, string InputXMLBoClientMasterOtherDtl, string InputXMLAcctCorrespondanceDetails, string InputXMLAcctPayDetails, string InputXMLNomineeDetails, string InputXMLSignatoryDetails, string InputXMLPOADetails, string InputXMLCopercenerDetails,string InputXMLDpclientCbsCustomerIdMapDetails, string InputXMLDocumentInwardRegister, string InputXMLDocumentInwardStatusChangeHistory,  ref string retMessage, ref string NewAcctId)
        {
           string  retValue = "";
            try
            {
                string defualtXML = "<?xml version='1.0' encoding='UTF-8'?><ACCOPEN><REQUEST></REQUEST></ACCOPEN>";

                if (InputXMLNomineeDetails.Trim() == "") { InputXMLNomineeDetails = defualtXML; }
                if (InputXMLSignatoryDetails.Trim() == "") { InputXMLSignatoryDetails = defualtXML; }
                if (InputXMLPOADetails.Trim() == "") { InputXMLPOADetails = defualtXML; }
                if (InputXMLCopercenerDetails.Trim() == "") { InputXMLCopercenerDetails = defualtXML; }
                if (InputXMLDpclientCbsCustomerIdMapDetails.Trim() == "") { InputXMLDpclientCbsCustomerIdMapDetails = defualtXML; }
                if (InputXMLDocumentInwardRegister.Trim() == "") { InputXMLDocumentInwardRegister = defualtXML; }
                if (InputXMLDocumentInwardStatusChangeHistory.Trim() == "") { InputXMLDocumentInwardStatusChangeHistory = defualtXML; }


                System.Data.SqlClient.SqlCommand oCommandp = new SqlCommand();
                oCommandp.Connection = this.mConnNSDL;
                if (this.Transaction != null)
                    oCommandp.Transaction = this.oTrans;
                //SqlCommand oCommandp = new SqlCommand();

                XmlDocument XMLBoClientMaster = new XmlDocument();
                XMLBoClientMaster.LoadXml(InputXMLBoClientMaster);
                XmlDocument BoClientMasterOtherDtl = new XmlDocument();
                BoClientMasterOtherDtl.LoadXml(InputXMLBoClientMasterOtherDtl);
                XmlDocument AcctCorrespondanceDetails = new XmlDocument();
                AcctCorrespondanceDetails.LoadXml(InputXMLAcctCorrespondanceDetails);
                XmlDocument AcctPayDetails = new XmlDocument();
                AcctPayDetails.LoadXml(InputXMLAcctPayDetails);
                XmlDocument NomineeDetails = new XmlDocument();
                NomineeDetails.LoadXml(InputXMLNomineeDetails);
                XmlDocument SignatoryDetails = new XmlDocument();
                SignatoryDetails.LoadXml(InputXMLSignatoryDetails);
                XmlDocument POADetails = new XmlDocument();
                POADetails.LoadXml(InputXMLPOADetails);
                XmlDocument CopercenerDetails = new XmlDocument();
                CopercenerDetails.LoadXml(InputXMLCopercenerDetails);
                XmlDocument DpclientCbsCustomerIdMapDetails = new XmlDocument();
                DpclientCbsCustomerIdMapDetails.LoadXml(InputXMLDpclientCbsCustomerIdMapDetails);
                XmlDocument DocumentInwardRegister = new XmlDocument();
                DocumentInwardRegister.LoadXml(InputXMLDocumentInwardRegister);
                XmlDocument DocumentInwardStatusChangeHistory = new XmlDocument();
                DocumentInwardStatusChangeHistory.LoadXml(InputXMLDocumentInwardStatusChangeHistory);



                //oCommandp.Connection = new SqlConnection("Data Source=WINSOFT-DC;Initial Catalog=kiran;Integrated Security=True");
                //oCommandp.Connection.Open();
                oCommandp.CommandType = System.Data.CommandType.StoredProcedure;
                oCommandp.CommandText = "PRC_ACOPEN_VALIDATEIMPORTDATA";
                //oCommandp.Parameters.AddWithValue("@XML", xm.InnerXml);

                
                oCommandp.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar)).Value = OP_ID.ToUpper();
          /*      oCommandp.Parameters.Add(new SqlParameter("@Bcmst_XML", SqlDbType.VarChar)).Value = new XmlTextReader(XMLBoClientMaster.InnerXml.ToString(), XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@BCOD_XML",SqlDbType.VarChar)).Value = new XmlTextReader(BoClientMasterOtherDtl.InnerXml.ToString(), XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@ACD_XML",SqlDbType.VarChar)).Value = new XmlTextReader(AcctCorrespondanceDetails.InnerXml.ToString(), XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@ACPD_XML",SqlDbType.VarChar)).Value = new XmlTextReader(AcctPayDetails.InnerXml.ToString(), XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@TNR_xml",SqlDbType.VarChar)).Value = new XmlTextReader(NomineeDetails.InnerXml.ToString(), XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@TSD_XML",SqlDbType.VarChar)).Value = new XmlTextReader(SignatoryDetails.InnerXml.ToString(), XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@TNPCM_XML",SqlDbType.VarChar)).Value = new XmlTextReader(POADetails.InnerXml.ToString(), XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@TCD_XML",SqlDbType.VarChar)).Value = new XmlTextReader(CopercenerDetails.InnerXml.ToString(), XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@DPCMAP_XML",SqlDbType.VarChar)).Value = new  XmlTextReader(DpclientCbsCustomerIdMapDetails.InnerXml.ToString(), XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@DIR_XML",SqlDbType.VarChar)).Value = new XmlTextReader(DocumentInwardRegister.InnerXml.ToString(), XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@DISCH_XML",SqlDbType.VarChar)).Value = new XmlTextReader(DocumentInwardStatusChangeHistory.InnerXml.ToString(), XmlNodeType.Document, null);
*/
				oCommandp.Parameters.Add(new SqlParameter("@Bcmst_XML", InputXMLBoClientMaster));
				oCommandp.Parameters.Add(new SqlParameter("@BCOD_XML", InputXMLBoClientMasterOtherDtl));
				oCommandp.Parameters.Add(new SqlParameter("@ACD_XML", InputXMLAcctCorrespondanceDetails));
				oCommandp.Parameters.Add(new SqlParameter("@ACPD_XML", InputXMLAcctPayDetails));
				oCommandp.Parameters.Add(new SqlParameter("@TNR_xml", InputXMLNomineeDetails));
				oCommandp.Parameters.Add(new SqlParameter("@TSD_XML", InputXMLSignatoryDetails));
				oCommandp.Parameters.Add(new SqlParameter("@TNPCM_XML", InputXMLPOADetails));
				oCommandp.Parameters.Add(new SqlParameter("@TCD_XML", InputXMLCopercenerDetails));
				oCommandp.Parameters.Add(new SqlParameter("@DPCMAP_XML", InputXMLDpclientCbsCustomerIdMapDetails));
				oCommandp.Parameters.Add(new SqlParameter("@DIR_XML", InputXMLDocumentInwardRegister));
				oCommandp.Parameters.Add(new SqlParameter("@DISCH_XML", InputXMLDocumentInwardStatusChangeHistory));

                SqlParameter outParameter = new SqlParameter("@RETVAL", SqlDbType.VarChar, 10);
                outParameter.Direction = ParameterDirection.Output;
                oCommandp.Parameters.Add(outParameter);
                outParameter = new SqlParameter("@RETMSG", SqlDbType.VarChar, 256);
                outParameter.Direction = ParameterDirection.Output;
                oCommandp.Parameters.Add(outParameter);
                outParameter = new SqlParameter("@ACCOUNT_ID", SqlDbType.VarChar, 10);
                outParameter.Value = this.AcctID;
                outParameter.Direction = ParameterDirection.InputOutput;
                oCommandp.Parameters.Add(outParameter);

              
                oCommandp.ExecuteNonQuery();

                retValue = oCommandp.Parameters["@RETVAL"].Value.ToString();
                retMessage = oCommandp.Parameters["@RETMSG"].Value.ToString();
                NewAcctId = oCommandp.Parameters["@ACCOUNT_ID"].Value.ToString();

                if(retValue.Trim().ToUpper().ToString() == "TRUE")
                {
                    return true;
                }
                else
                {
                    return false;
                }
            }
            catch (Exception ex)
            {
                this.Transaction.Rollback();
                string err = ex.Message + ex.StackTrace;
                this.mLastError.Message = "Save Account details throught SP: " + ex.Message;
                return false;
            }

            
        }

        public string ConvertArrayListToXML(ArrayList AR)
        {
            try
            {
                string XMLVar = "<?xml version='1.0' encoding='UTF-8'?><ACCOPEN><REQUEST>";
                //string[] Symbol = new string[] { "'", "[", "]" };
                for (int i = 0; i < AR.Count; i++)
                {
                    string[] Param;
                    /* foreach (string temp in Symbol)
                     {
                         AR[i] = AR[i].ToString().Replace(temp, "");
                     }
                     Param = AR[i].ToString().Replace(@"""", "").Split('=');*/
                    Param = AR[i].ToString().Trim().Replace(@"""", "").Replace("'", "").Replace("[", "").Replace("]", "").Replace(@"\", "").Split('=');
                    
                    if (Param.Length == 2)
                    {
                        if (Param[0].ToString().Trim() != "" && Param[0] != null)
                        {
                            XMLVar += "<" + Param[0].Trim() + " nillable='true' >" + ((Param[1].Trim() == "" || Param[1].Trim().ToUpper() == "NULL") ? null : Param[1].Trim()) + "</" + Param[0].Trim() + ">";
                        }
                    }
                }
                XMLVar += "</REQUEST></ACCOPEN>";
                return XMLVar;
            }
            catch(Exception ex) { return ex.Message; }            
        }

        public string ConvertArrayListToXMLForDynamicControls(ArrayList AR)
        {
            string XMLVar = "<REQUEST>";
            //string[] Symbol = new string[] { "'", "[", "]" };
            for (int i = 0; i < AR.Count; i++)
            {
                string[] Param;
                /* foreach (string temp in Symbol)
                 {
                     AR[i] = AR[i].ToString().Replace(temp, "");
                 }
                 Param = AR[i].ToString().Replace(@"""", "").Split('=');*/
                Param = AR[i].ToString().Replace(@"""", "").Replace("'", "").Replace("[", "").Replace("]", "").Replace(@"\","").Split('=');
                if (Param.Length == 2)
                {
                    if (Param[0].ToString().Trim() != "" && Param[0] != null)
                    {
                        XMLVar += "<" + Param[0].Trim() + ">" + ((Param[1].Trim() == "" || Param[1].Trim().ToUpper() == "NULL") ? null : Param[1].Trim()) + "</" + Param[0].Trim() + ">";
                    }
                }
            }
            XMLVar += "</REQUEST>";

            return XMLVar;
        }

        public bool LoadDetailsSP(string client_mode)
        {


            SqlDataReader oReader = null;
            SqlCommand oComm = new SqlCommand();
            try
            {
                int tempDocRecievedCode = 0;
                oComm.CommandText = "PRC_GETACCTDETAILS";
                oComm.CommandType = CommandType.StoredProcedure;
                oComm.Connection = this.mConnNSDL;
                oComm.Parameters.Add("@MODE", SqlDbType.VarChar, 50).Value = client_mode;
                oComm.Parameters.Add("@ACCT_ID", SqlDbType.VarChar, 50).Value = this.mAcctID.ToString();
                #region load from  BO_CLIENT_MASTER
                oReader = oComm.ExecuteReader();
                if (oReader.Read())
                {

                    this.mClientID = (oReader["CLIENT_ID"] == System.DBNull.Value) ? "" : oReader["CLIENT_ID"].ToString();
                    this.mShortName = oReader["SHORT_NAME"].ToString();
                    this.Name = oReader["FIRST_HOLDER_NAME"].ToString();
                    this.mBranch = oReader["BRANCH_CODE"].ToString();
                    if (oReader["GROUP"] != System.DBNull.Value)
                    {
                        this.mAccountGroup = System.Int32.Parse(oReader["GROUP"].ToString());
                    }
                    if (oReader["BENEFICIARY_TYPE_CODE"] != System.DBNull.Value)
                    {
                        this.mAccntType = System.Int32.Parse(oReader["BENEFICIARY_TYPE_CODE"].ToString());
                    }
                    if (oReader["BENEFICIARY_SUBTYPE_CODE"] != System.DBNull.Value)
                    {
                        this.mAcctSubType = System.Int32.Parse(oReader["BENEFICIARY_SUBTYPE_CODE"].ToString());
                    }
                    //oReader["BENEFICIARY_CATEGORY_CODE"]
                    this.mOccupation = oReader["OCCUPATION_CODE"].ToString();
                    //oReader["BP_ID"]
                    if (oReader["DOB"] != System.DBNull.Value)
                        this.mDOB = DateTime.Parse(oReader["DOB"].ToString(), format);
                    else this.mDOB = DateTime.MinValue;

                    if (oReader["STANDING_INST_INDICATOR"].ToString().CompareTo("Y") == 0)
                    {
                        this.StandingInstructionIndicator = true;
                    }
                    else
                    {
                        this.StandingInstructionIndicator = false;
                    }
                    if (oReader["CLIENT_ACTIVATION_DATE_TIME"] != System.DBNull.Value)
                        this.mAcctOpeningDate = DateTime.Parse(oReader["CLIENT_ACTIVATION_DATE_TIME"].ToString(), format);
                    if (oReader["BENEFICIARY_AC_CLOSURE_DATE"] != System.DBNull.Value)
                        this.mAcctCloseDate = DateTime.Parse(oReader["BENEFICIARY_AC_CLOSURE_DATE"].ToString(), format);
                    //oReader["BENEFICIARY_STATUS_CHANGE_REASON"];
                    //oReader["BENEFICIARY_AC_CLOSURE_DATE"];				
                    if (oReader["STATUS_CODE"] != System.DBNull.Value)
                        this.mStatusCode = System.Int32.Parse(oReader["STATUS_CODE"].ToString());

                    if (oReader["BENEFICIARY_STATUS_CODE"] != System.DBNull.Value)
                        this.mBeneficiaryStatusCode = System.Int32.Parse(oReader["BENEFICIARY_STATUS_CODE"].ToString());
                    this.mBillScheme = oReader["BILL_RATE_CODE"].ToString().Trim(); ;
                    this.mStatementFrequiency = oReader["STATEMENT_FREQ_CODE"].ToString();
                    if (oReader["INTRODUCER_CLIENT_ID"] != System.DBNull.Value)
                        this.mIntroducerRefID = System.Int32.Parse(oReader["INTRODUCER_CLIENT_ID"].ToString());
                    else this.mIntroducerRefID = -1;
                    if (oReader["FAX_INDEMNITY"].ToString().CompareTo("Y") == 0)
                    {
                        this.mFaxIndemnity = true;
                    }
                    else
                    {
                        this.mFaxIndemnity = false;
                    }
                    this.mARN = oReader["APP_REF_NO"].ToString();
                    //oReader["REMARKS"];*/
                    if (oReader["DOC_RCVD"] != System.DBNull.Value)
                        tempDocRecievedCode = System.Int32.Parse(oReader["DOC_RCVD"].ToString());

                    if (oReader["ENTRY_BY"] != System.DBNull.Value)
                        this.mEntryBy = oReader["ENTRY_BY"].ToString();
                    else
                        this.mEntryBy = "";
                    if (oReader["AUTHORISED_BY"] != System.DBNull.Value)
                        this.mAUTHORISED_BY = oReader["AUTHORISED_BY"].ToString();
                    else
                        this.mAUTHORISED_BY = "";
                    if (oReader["AUTHORISED_BY2"] != System.DBNull.Value)
                        this.mAUTHORISED_BY2 = oReader["AUTHORISED_BY2"].ToString();
                    else
                        this.mAUTHORISED_BY2 = "";
                }
                #endregion
                #region load from  ACCTS_GROUPS
                if (oReader.NextResult() && oReader.Read())
                {
                    try
                    {
                        if (oReader[0].ToString() == "0")
                            IsGroupHead = false;
                        else
                            IsGroupHead = true;
                    }
                    catch (Exception ex)
                    {
                        oComm.Dispose();
                        this.mLastError.Message = "n LoadDetails,Loading from ACCTS_GROUPS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                        this.mLastError.Details = ex;
                        return (false);
                    }

                }

                #endregion
                #region load from ACCOUNT_CORRESPONDANCE_DETAILS

                if (oReader.NextResult() && oReader.Read())
                {
                    this.mContactPerson = oReader["CONTACT_PERSON"].ToString();
                    this.mCorrespondanceAddress.Address1 = oReader["ADDRESS_1"].ToString();
                    this.mCorrespondanceAddress.Address2 = oReader["ADDRESS_2"].ToString();
                    this.mCorrespondanceAddress.Address3 = oReader["ADDRESS_3"].ToString();
                    this.mCorrespondanceAddress.Address4 = oReader["ADDRESS_4"].ToString();
                    this.mCorrespondanceAddress.ZIP = oReader["PIN"].ToString();
                    this.mCorrespondanceAddress.Phone = oReader["PHONE"].ToString();
                    this.mCorrespondanceAddress.FAX = oReader["FAX"].ToString();
                    this.mCorrespondanceAddress.Email = oReader["EMAIL_ID"].ToString();
                }
                #endregion

                #region load from BO_CLIENT_MASTER_OTHER_DETAILS
                int tempSplAcctCode = 0;
                if (oReader.NextResult() && oReader.Read())
                {
                    this.mFHName = oReader["FIRST_HOLDER_FATHER_NAME"].ToString();
                    this.mLocalAddress.LState = Convert.ToString(oReader["FIRST_HOLDER_STATE"]);
                    this.mLocalAddress.Address1 = oReader["FIRST_HOLDER_ADDRESS_1"].ToString();
                    this.mLocalAddress.Address2 = oReader["FIRST_HOLDER_ADDRESS_2"].ToString();
                    this.mLocalAddress.Address3 = oReader["FIRST_HOLDER_ADDRESS_3"].ToString();
                    this.mLocalAddress.Address4 = oReader["FIRST_HOLDER_ADDRESS_4"].ToString();
                    this.mLocalAddress.FAX = oReader["FIRST_HOLDER_FAX"].ToString();
                    this.mLocalAddress.Phone = oReader["FIRST_HOLDER_PHONE"].ToString();
                    this.mLocalAddress.ZIP = oReader["FIRST_HOLDER_PIN"].ToString();
                    this.mLocalAddress.AlternateEmail = oReader["ALTERNATE_EMAIL_ID"].ToString();
                    this.mLocalAddress.Country = Convert.ToString(oReader["FIRST_HOLDER_COUNTRY"]);
                    this.mITPANumber = oReader["FIRST_HOLDER_PAN"].ToString();
                    this.MAPINId = oReader["FIRST_HOLDER_MAPIN"].ToString();

                    //Sanju 17/08/2021
                    string code = Convert.ToString(oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"]);
                    if (code == "0")
                    {
                        this.mISDCode = "91";//oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }
                    else
                    {
                        this.mISDCode = oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }

                    string code2 = Convert.ToString(oReader["SECOND_HOLDER_ISD_CODE_MOBILE_NO"]);
                    if (code2 == "0")
                    {
                        this.mSecondHolder.ISDCode = "91";//oReader["SECOND_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }
                    else
                    {
                        this.mSecondHolder.ISDCode = oReader["SECOND_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }

                    string code3 = Convert.ToString(oReader["THIRD_HOLDER_ISD_CODE_MOBILE_NO"]);
                    if (code3 == "0")
                    {
                        this.mThirdHolder.ISDCode = "91";//oReader["THIRD_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }
                    else
                    {
                        this.mThirdHolder.ISDCode = oReader["THIRD_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    }

                    this.mLEINo = Convert.ToString(oReader["LEI_NO"]);
                    this.mNetWorth = oReader["NET_WORTH"].ToString();

                    if (oReader["NET_WORTH_DATE"] != System.DBNull.Value)
                    {
                        this.mNetWorthDt = DateTime.Parse(oReader["NET_WORTH_DATE"].ToString(), format);
                    }
                    else
                    {
                        this.mNetWorthDt = DateTime.MinValue;
                    }

                    this.FinancialPANFlag = oReader["PAN_FLAG_FIRST_HOLDER"].ToString();
                    this.GIncomeRange = oReader["GROSS_ANNUAL_INCOME_RANGE"].ToString();
                    //End

                    this.MobileNo = oReader["FIRST_HOLDER_MOBILENO"].ToString();
                    this.SMSFlag = oReader["FIRST_HOLDER_SMS_FLAG"].ToString();
                    this.mNomineeGuardianIndicator = oReader["NOMINEE_GUARDIAN_INDICATOR"].ToString();
                    this.mSecondHolder.FatherHusbandName = oReader["SECOND_HOLDER_FATHER_NAME"].ToString();
                    this.mSecondHolder.HolderName = oReader["SECOND_HOLDER_NAME"].ToString();
                    this.mSecondHolder.PAN = oReader["SECOND_HOLDER_PAN"].ToString();
                    this.mSecondHolder.Address_Country = Convert.ToString(oReader["SECOND_HOLDER_COUNTRY"]);
                    this.mSecondHolder.MAPINid = oReader["SECOND_HOLDER_MAPIN"].ToString();
                    this.mSecondHolder.MobileNo = oReader["SECOND_HOLDER_MOBILENO"].ToString();
                    this.mSecondHolder.SMSFlag = oReader["SECOND_HOLDER_SMS_FLAG"].ToString();
                    this.mSecondHolder.EMail = oReader["SECOND_HOLDER_EMAIL"].ToString();
                    this.mSecondHolder.AlternateEMail = oReader["ALTERNATE_SECOND_HOLDER_EMAIL"].ToString();
                    if (oReader["SECOND_HOLDER_FINANCIAL_STATUS"] != System.DBNull.Value)
                        this.mSecondHolder.FinancialStatusSecHolder = Convert.ToString(oReader["SECOND_HOLDER_FINANCIAL_STATUS"]);

                    this.mSecondHolder.FatcaTax = oReader["SEC_HOLDER_FATCA_DETAILS"].ToString();
                    this.mSecondHolder.FatcaBirthofCountry = oReader["SEC_HOLDER_FATCA_COUNTRY"].ToString();
                    this.mSecondHolder.FatcaBirthofPlace = oReader["SEC_HOLDER_FATCA_PLACE"].ToString();
                    this.mSecondHolder.FatcaTINNo = oReader["SEC_HOLDER_FATCA_TIN"].ToString();
                    this.mSecondHolder.FatcaTINContry = oReader["SEC_HOLDER_FATCA_TIN_COUNTRY"].ToString();
                    this.mSecondHolder.FatcaTINType = oReader["SEC_HOLDER_FATCA_TIN_TYPE"].ToString();
                    this.mSecondHolder.KYCRefNo = oReader["SECOND_HOLDER_KYC_REF_NO"].ToString();
                    this.mSecondHolder.NameAsAadhar = oReader["SECOND_HOLDER_NAME_AS_PER_AADHAR"].ToString();
                    this.mSecondHolder.ShareAadharDetails = oReader["SHARE_SECOND_HOLDER_AADHAR"].ToString();
                    this.mSecondHolder.AadharVaultno = oReader["SECOND_HOLDER_AADHAR_VAULT_NO"].ToString();
                    this.mSecondHolder.VID = oReader["SECOND_HOLDER_VID"].ToString();
                    //Sanjay 12/08/2021
                    this.mSecondHolder.PANFlag2ndholder = oReader["PAN_FLAG_SECOND_HOLDER"].ToString();

                    if (oReader["SECOND_HOLDER_DOB"] != System.DBNull.Value)
                    {
                        this.mSecondHolder.DOB = DateTime.Parse(oReader["SECOND_HOLDER_DOB"].ToString(), format);
                    }
                    if (oReader["SECOND_HOLDER_GENDER"] != System.DBNull.Value)
                    {
                        this.mSecondHolder.mGender = (oReader["SECOND_HOLDER_GENDER"].ToString());
                    }
                    
                    this.mThirdHolder.HolderName = oReader["THIRD_HOLDER_NAME"].ToString();
                    this.mThirdHolder.FatherHusbandName = oReader["THIRD_HOLDER_FATHER_NAME"].ToString();
                    this.mThirdHolder.PAN = oReader["THIRD_HOLDER_PAN"].ToString();
                    this.mThirdHolder.MAPINid = oReader["THIRD_HOLDER_MAPIN"].ToString();
                    this.mThirdHolder.MobileNo = oReader["THIRD_HOLDER_MOBILENO"].ToString();
                    this.mThirdHolder.SMSFlag = oReader["THIRD_HOLDER_SMS_FLAG"].ToString();
                    this.mThirdHolder.EMail = oReader["THIRD_HOLDER_EMAIL"].ToString();
                    this.mThirdHolder.AlternateEMail = oReader["ALTERNATE_THIRD_HOLDER_EMAIL"].ToString();
                    this.mThirdHolder.FinancialStatusThrdHolder = oReader["THIRD_HOLDER_FINANCIAL_STATUS"].ToString();
                    if (oReader["THIRD_HOLDER_DOB"] != System.DBNull.Value)
                    {
                        this.mThirdHolder.DOB = DateTime.Parse(oReader["THIRD_HOLDER_DOB"].ToString(), format);
                    }

                    this.mThirdHolder.FatcaTax = oReader["THIRD_HOLDER_FATCA_DETAILS"].ToString();
                    this.mThirdHolder.FatcaBirthofCountry = oReader["THIRD_HOLDER_FATCA_COUNTRY"].ToString();
                    this.mThirdHolder.FatcaBirthofPlace = oReader["THIRD_HOLDER_FATCA_PLACE"].ToString();
                    this.mThirdHolder.FatcaTINNo = oReader["THIRD_HOLDER_FATCA_TIN"].ToString();
                    this.mThirdHolder.FatcaTINContry = oReader["THIRD_HOLDER_FATCA_TIN_COUNTRY"].ToString();
                    this.mThirdHolder.FatcaTINType = oReader["THIRD_HOLDER_FATCA_TIN_TYPE"].ToString();
                    this.mThirdHolder.KYCRefNo = oReader["THIRD_HOLDER_KYC_REF_NO"].ToString();
                    this.mThirdHolder.NameAsAadhar = oReader["THIRD_HOLDER_NAME_AS_PER_AADHAR"].ToString();
                    this.mThirdHolder.ShareAadharDetails = oReader["SHARE_THIRD_HOLDER_AADHAR"].ToString();
                    this.mThirdHolder.AadharVaultno = oReader["THIRD_HOLDER_AADHAR_VAULT_NO"].ToString();
                    this.mThirdHolder.VID = oReader["THIRD_HOLDER_VID"].ToString();
                    //Sanjay 18/08/2021
                    this.mThirdHolder.PANFlag3rdholder = oReader["PAN_FLAG_THIRD_HOLDER"].ToString();

                    if (oReader["THIRD_HOLDER_GENDER"] != System.DBNull.Value)
                    {
                        this.mThirdHolder.mGender = (oReader["THIRD_HOLDER_GENDER"].ToString());
                    }
                    // added by jigar on 13-03
                    this.mAddressPrefFlag = oReader["ADDRESS_PREF_FLAG"].ToString();
                    //end
                    // added by jigar on 29-03
                    //start
                    this.mFirstHolderPanFlag = oReader["FIRST_HOLDER_PAN_FLAG"].ToString();
                    this.SecondHolderPanFlag = oReader["SECOND_HOLDER_PAN_FLAG"].ToString();
                    this.ThirdHolderPanFlag = oReader["THIRD_HOLDER_PAN_FLAG"].ToString();
                    //end

                    //oReader["ADDRESS_PREF_FLAG"].ToString();				
                    this.mFirstGuardian.Name = oReader["NOMINEE_GUARDIAN_NAME"].ToString();
                    this.mFirstNominee.Name = oReader["NOMINEE_GUARDIAN_NAME"].ToString();

                    this.mFirstGuardian.Address1 = oReader["NOMINEE_GUARDIAN_ADDRESS_1"].ToString();
                    this.mFirstNominee.Address1 = oReader["NOMINEE_GUARDIAN_ADDRESS_1"].ToString();

                    this.mFirstGuardian.Address2 = oReader["NOMINEE_GUARDIAN_ADDRESS_2"].ToString();
                    this.mFirstNominee.Address2 = oReader["NOMINEE_GUARDIAN_ADDRESS_2"].ToString();

                    this.mFirstGuardian.Address3 = oReader["NOMINEE_GUARDIAN_ADDRESS_3"].ToString();
                    this.mFirstNominee.Address3 = oReader["NOMINEE_GUARDIAN_ADDRESS_3"].ToString();

                    this.mFirstGuardian.Address4 = oReader["NOMINEE_GUARDIAN_ADDRESS_4"].ToString();
                    this.mFirstNominee.Address4 = oReader["NOMINEE_GUARDIAN_ADDRESS_4"].ToString();

                    this.mFirstGuardian.Country = oReader["NOMINEE_GUARDIAN_COUNTRY"].ToString();
                    this.mFirstNominee.Country = oReader["NOMINEE_GUARDIAN_COUNTRY"].ToString();
                    this.FirstNominee.MinorNomineeGuardianCountry = Convert.ToString(oReader["MINOR_NOMINEE_GUARDIAN_COUNTRY"]);

                    this.mFirstGuardian.ZIP = oReader["NOMINEE_GUARDIAN_PIN"].ToString();
                    this.mFirstNominee.ZIP = oReader["NOMINEE_GUARDIAN_PIN"].ToString();

                    this.mFirstNominee.NegativeNominationFlag = oReader["NEGATIVE_NOMINATION_FLAG"].ToString(); ;
                    this.mFirstNominee.NegativeNominationRemark = oReader["NEGATIVE_NOMINATION_REMARKS"].ToString(); ;

                    this.mDividentBank.AccountNumber = oReader["BANK_ACCT_NO"].ToString();
                    this.mDividentBank.AccountType = oReader["BANK_ACCT_TYPE"].ToString();
                    this.mDividentBank.Name = oReader["BANK_NAME"].ToString();
                    this.mDividentBank.MICR = oReader["BANK_MICR"].ToString();
                    this.mDividentBank.Address1 = oReader["BANK_ADDRESS_1"].ToString();
                    this.mDividentBank.Address2 = oReader["BANK_ADDRESS_2"].ToString();
                    this.mDividentBank.Address3 = oReader["BANK_ADDRESS_3"].ToString();
                    this.mDividentBank.Address4 = oReader["BANK_ADDRESS_4"].ToString();
                    this.mDividentBank.PIN = oReader["BANK_ADDRESS_PIN"].ToString();

                    //ADDED ON 6JUN08 BY RAGHUNATH : TO GET NATURE_OF_BUSINESS AND FINANACIAL STATUS
                    this.mDividentBank.NatureOfBusiness = oReader["NATURE_OF_BUSINESS"].ToString();
                    this.mDividentBank.FinancialStatus = oReader["FINANCIAL_STATUS"].ToString();
                    //END.
                    this.mIPVPerformed = oReader["IPV_PERFORMED"].ToString();
                    this.mOnetimedeclareation = oReader["GSEC_IDT_FLAG"].ToString();
                    this.mIPVType = oReader["IPV_TYPE"].ToString();

                    if (oReader["SI_EXECUTION_DATE"] != System.DBNull.Value)
                    {
                        this.mSIExecDate = DateTime.Parse(oReader["SI_EXECUTION_DATE"].ToString(), format);
                    }
                    else
                    {
                        this.mSIExecDate = DateTime.MinValue;
                    }
                    if (oReader["AUTO_PLEDGE_SI_FLAG"].ToString().CompareTo("Y") == 0)
                    {
                        this.StandingInstructionPledge = true;
                    }
                    else
                    {
                        this.StandingInstructionPledge = false;
                    }
                    this.mRBIReferenceNumber = oReader["RBI_REF_NO"].ToString();
                    if (this.mAccntType.ToString().Trim() == "16")
                    {
                        if (oReader["DATE_OF_FORMATION"] != System.DBNull.Value)
                            this.mRBIApprovalDate = DateTime.Parse(oReader["DATE_OF_FORMATION"].ToString(), format);
                        else this.mRBIApprovalDate = DateTime.MinValue;
                    }
                    else
                    {
                        if (oReader["RBI_APPROVAL_DATE"] != System.DBNull.Value)
                            this.mRBIApprovalDate = DateTime.Parse(oReader["RBI_APPROVAL_DATE"].ToString(), format);
                        else this.mRBIApprovalDate = DateTime.MinValue;
                    }
                    //	oReader["SEBI_REG_NO"].ToString();
                    this.mTaxDeductStatus = oReader["TAX_DEDUCT_STATUS"].ToString();
                    this.mForeignAddress.CState
                        = oReader["FOREIGN_ADDRESS_STATE"].ToString();
                    this.mForeignAddress.Address1
                        = oReader["FOREIGN_ADDRESS_1"].ToString();
                    this.mForeignAddress.Address2 =
                        oReader["FOREIGN_ADDRESS_2"].ToString();
                    this.mForeignAddress.Address3 =
                        oReader["FOREIGN_ADDRESS_3"].ToString();
                    this.mForeignAddress.Address4 =
                        oReader["FOREIGN_ADDRESS_4"].ToString();
                    this.mForeignAddress.State =
                        oReader["FOREIGN_STATE"].ToString();
                    this.mForeignAddress.Country = Convert.ToString(oReader["FOREIGN_COUNTRY"]);
                    this.mForeignAddress.ZIP =
                        oReader["FOREIGN_PIN"].ToString();
                    this.mForeignAddress.Phone =
                        oReader["FOREIGN_PHONE"].ToString();
                    this.mForeignAddress.FAX =
                        oReader["FOREIGN_FAX"].ToString();

                    this.mChargesBank.AccountNumber = oReader["CHARGE_BANK_ACCT_NO"].ToString();
                    this.mChargesBank.AccountType = oReader["CHARGE_BANK_ACCT_TYPE"].ToString();
                    this.mChargesBank.BankCode = oReader["CHARGE_BANK_CODE"].ToString();
                    this.mChargesBank.AccountType = oReader["CHARGE_BANK_ACCT_TYPE"].ToString();
                    this.Poa_flag = oReader["POA_FLAG"].ToString();

                    this.mSecondHolder.Address_Building = oReader["SECOND_HOLDER_BUILDING"].ToString();
                    this.mSecondHolder.Address_Street = oReader["SECOND_HOLDER_STREET"].ToString();
                    this.mSecondHolder.Address_Locality = oReader["SECOND_HOLDER_LOCALITY"].ToString();
                    this.mSecondHolder.Address_City = oReader["SECOND_HOLDER_CITY"].ToString();
                    this.mSecondHolder.Address_Pin = oReader["SECOND_HOLDER_PIN"].ToString();
                    this.mSecondHolder.Address_Phone = oReader["SECOND_HOLDER_PHONE"].ToString();
                    this.mSecondHolder.Address_Country = oReader["SECOND_HOLDER_COUNTRY"].ToString();

                    this.mThirdHolder.Address_Building = oReader["THIRD_HOLDER_BUILDING"].ToString();
                    this.mThirdHolder.Address_Street = oReader["THIRD_HOLDER_STREET"].ToString();
                    this.mThirdHolder.Address_Locality = oReader["THIRD_HOLDER_LOCALITY"].ToString();
                    this.mThirdHolder.Address_City = oReader["THIRD_HOLDER_CITY"].ToString();
                    this.mThirdHolder.Address_Pin = oReader["THIRD_HOLDER_PIN"].ToString();
                    this.mThirdHolder.Address_Phone = oReader["THIRD_HOLDER_PHONE"].ToString();
                    this.mThirdHolder.Address_Country = oReader["THIRD_HOLDER_COUNTRY"].ToString();

                    this.mPMLAStaffAccount = oReader["PMLA_IS_STAFF"].ToString();
                    this.mPMLAHouseAccount = oReader["PMLA_IS_HOUSE_ACCT"].ToString();
                    this.mPMLAAcctWithSuspBackground = oReader["PMLA_IS_SUSP_BACKGROUND"].ToString();
                    this.mPMLACircularTradingAccts = oReader["PMLA_IS_CIRCULAR_TRADING"].ToString();
                    this.mPMLAEstabishedBussEntitiesAccts = oReader["PMLA_IS_SIMILAR_CLOSE_NAME"].ToString();
                    this.mPMLAOtherAccts = oReader["PMLA_IS_OTHER"].ToString();
                    this.mPMLAClientWithSpecialCategory = Convert.ToString(oReader["PMLA_IS_SPECIAL_CATEGORY"]);

                    this.DISIssuanceFlag = Convert.ToString(oReader["DIS_ISSUANCE_FLAG"]);
                    this.FATCADetails = Convert.ToString(oReader["FATCA_DETAILS"]);

                    this.FATCACountry = Convert.ToString(oReader["FATCA_COUNTRY"]);
                    this.FATCAPlace = Convert.ToString(oReader["FATCA_PLACE"]);

                    this.FATCATINCountry = Convert.ToString(oReader["FATCA_TIN_COUNTRY"]);
                    this.FATCATINNO = Convert.ToString(oReader["FATCA_TIN"]);
                    this.FATCATINTYPE = Convert.ToString(oReader["FATCA_TIN_TYPE"]);
                    this.GSTIN = Convert.ToString(oReader["FIRST_HOLDER_GSTIN_NO"]);
                    this.KYCRefNo = Convert.ToString(oReader["FIRST_HOLDER_KYC_REF_NO"]);

                    this.mPMLARemarks = oReader["PMLA_REMARKS"].ToString();
                    this.mGender = oReader["GENDER"].ToString();
                    this.mRiskCategory = Convert.ToString(oReader["RISK_CATEGORY"]);

                    if (oReader["SPECIAL_ACCT_REMARK"] != System.DBNull.Value)
                        tempSplAcctCode = System.Int32.Parse(oReader["SPECIAL_ACCT_REMARK"].ToString());

                    if (oReader["GROUP_NAME"] != System.DBNull.Value)
                        this.GroupName = oReader["GROUP_NAME"].ToString();
                    if (oReader["IS_COMPRESSED_MAIL"] != System.DBNull.Value)
                        this.mCompressedMail = oReader["IS_COMPRESSED_MAIL"].ToString();
                    if (oReader["REPORT_FORMAT"] != System.DBNull.Value)
                        this.mReportFormat = oReader["REPORT_FORMAT"].ToString();
                    if (oReader["IS_SIGNED_PDF"] != System.DBNull.Value)
                        this.SignedPDF = oReader["IS_SIGNED_PDF"].ToString();
                    if (oReader["IS_ENCRYPTED_PDF"] != System.DBNull.Value)
                        this.EncryptedPDF = oReader["IS_ENCRYPTED_PDF"].ToString();
                    if (oReader["IS_ESTATEMENT"] != System.DBNull.Value)
                        this.Estatment = oReader["IS_ESTATEMENT"].ToString();

                    if (oReader["HUF_NAME"] != System.DBNull.Value)
                        this.HUFName = oReader["HUF_NAME"].ToString();

                    //SBI CAP
                    if (oReader["CARE_OF_ADD_FLAG"] != System.DBNull.Value)
                        this.CareOfAddressFlag = oReader["CARE_OF_ADD_FLAG"].ToString();

                    if (oReader["MINOR_HOLDER_NOMINEE_INDICATOR"] != System.DBNull.Value)
                        this.MinorHolderNomineeFlag = oReader["MINOR_HOLDER_NOMINEE_INDICATOR"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_NAME"] != System.DBNull.Value)
                        this.MinorHolderNomineeName = oReader["MINOR_HOLDER_NOMINEE_NAME"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_ADDR1"] != System.DBNull.Value)
                        this.MinorHolderNomineeAdd1 = oReader["MINOR_HOLDER_NOMINEE_ADDR1"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_ADDR2"] != System.DBNull.Value)
                        this.MinorHolderNomineeAdd2 = oReader["MINOR_HOLDER_NOMINEE_ADDR2"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_ADDR3"] != System.DBNull.Value)
                        this.MinorHolderNomineeAdd3 = oReader["MINOR_HOLDER_NOMINEE_ADDR3"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_ADDR4"] != System.DBNull.Value)
                        this.MinorHolderNomineeAdd4 = oReader["MINOR_HOLDER_NOMINEE_ADDR4"].ToString();
                    //if (oReader["MINOR_HOLDER_NOMINEE_COUNTRY"]!=System.DBNull.Value)
                    //	this.MinorHolderNomineeCountry = oReader["MINOR_HOLDER_NOMINEE_COUNTRY"].ToString();
                    if (oReader["MINOR_HOLDER_NOMINEE_PIN"] != System.DBNull.Value)
                        this.MinorHolderNomineePin = oReader["MINOR_HOLDER_NOMINEE_PIN"].ToString();

                    if (this.DPMVersion == "12.0")
                    {
                        if (oReader["FIRST_HOLDER_AUTH_FLAG"] != System.DBNull.Value)
                            this.FirstHolderAuthFlag = oReader["FIRST_HOLDER_AUTH_FLAG"].ToString();

                        if (oReader["SECOND_HOLDER_AUTH_FLAG"] != System.DBNull.Value)
                            this.SecondHolderAuthFlag = oReader["SECOND_HOLDER_AUTH_FLAG"].ToString();

                        if (oReader["THIRD_HOLDER_AUTH_FLAG"] != System.DBNull.Value)
                            this.ThirdHolderAuthFlag = oReader["THIRD_HOLDER_AUTH_FLAG"].ToString();

                        if (oReader["COMMODITY_FLAG"] != System.DBNull.Value)
                            this.CommodityFlag = oReader["COMMODITY_FLAG"].ToString();

                        if (oReader["IFSC"] != System.DBNull.Value)
                            this.IFSC = oReader["IFSC"].ToString();

                        if (oReader["FRANCHISE_CODE"] != System.DBNull.Value)
                            this.FranchiseCode = oReader["FRANCHISE_CODE"].ToString();

                    }

                    if (oReader["BSDA_FLAG"] != System.DBNull.Value)
                        this.BSDA = (oReader["BSDA_FLAG"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["VOLUNTARY_NON_BSDA_FLAG"] != System.DBNull.Value || oReader["VOLUNTARY_NON_BSDA_FLAG"].ToString().Trim() != "")
                        this.NonVoluntaryBSDA = (oReader["VOLUNTARY_NON_BSDA_FLAG"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["RGESS_FLAG"] != System.DBNull.Value)
                        this.RGESS = (oReader["RGESS_FLAG"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["CUSTODIAL_CLIENT_FLAG"] != System.DBNull.Value)
                        this.CCF = (oReader["CUSTODIAL_CLIENT_FLAG"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["FIRST_NO_DOWNLOAD_EMAIL_TO_RTA"] != System.DBNull.Value)
                        this.FirstEmailRTA = (oReader["FIRST_NO_DOWNLOAD_EMAIL_TO_RTA"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["SECOND_NO_DOWNLOAD_EMAIL_TO_RTA"] != System.DBNull.Value)
                        this.SecondEmailRTA = (oReader["SECOND_NO_DOWNLOAD_EMAIL_TO_RTA"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["THIRD_NO_DOWNLOAD_EMAIL_TO_RTA"] != System.DBNull.Value)
                        this.ThirdEmailRTA = (oReader["THIRD_NO_DOWNLOAD_EMAIL_TO_RTA"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["FIRST_HOLDER_AADHAAR"] != System.DBNull.Value)
                        this.AadharIdFirstHolder = oReader["FIRST_HOLDER_AADHAAR"].ToString();

                    if (oReader["FIRST_HOLDER_NAME_AS_PER_AADHAR"] != System.DBNull.Value)
                        this.NameAsAadhar = oReader["FIRST_HOLDER_NAME_AS_PER_AADHAR"].ToString();

                    if (oReader["SHARE_FIRST_HOLDER_AADHAR"] != System.DBNull.Value)
                        this.ShareAadharDetails = oReader["SHARE_FIRST_HOLDER_AADHAR"].ToString();

                    if (oReader["FIRST_HOLDER_AADHAR_VAULT_NO"] != System.DBNull.Value)
                        this.AadharVaultno = oReader["FIRST_HOLDER_AADHAR_VAULT_NO"].ToString();
                    if (oReader["FIRST_HOLDER_VID"] != System.DBNull.Value)
                        this.VID = oReader["FIRST_HOLDER_VID"].ToString();

                    if (oReader["KARTA_FATHER_HUSB_NAME"] != System.DBNull.Value)
                        this.KartafatherName = oReader["KARTA_FATHER_HUSB_NAME"].ToString();

                    if (oReader["KARTA_GENDER"] != System.DBNull.Value)
                        this.KaratGender = oReader["KARTA_GENDER"].ToString();

                    if (oReader["KARTA_PAN"] != System.DBNull.Value)
                        this.kartaPAN = oReader["KARTA_PAN"].ToString();

                    if (oReader["KARTA_AADHAAR"] != System.DBNull.Value)
                        this.karatAdharId = oReader["KARTA_AADHAAR"].ToString();

                    if (oReader["KARTA_VID"] != System.DBNull.Value)
                        this.karataVID = oReader["KARTA_VID"].ToString();

                    if (oReader["KARTA_AADHAR_VAULT_NO"] != System.DBNull.Value)
                        this.karataAdharvaultno = oReader["KARTA_AADHAR_VAULT_NO"].ToString();

                    if (oReader["KARTA_DOB"] != System.DBNull.Value)
                        this.KartaDateofbirth = DateTime.Parse(oReader["KARTA_DOB"].ToString(), format);
                    else this.KartaDateofbirth = DateTime.MinValue;



                    if (oReader["SECOND_HOLDER_AADHAAR"] != System.DBNull.Value)
                        this.AadharIdSecondHolder = oReader["SECOND_HOLDER_AADHAAR"].ToString();

                    if (oReader["THIRD_HOLDER_AADHAAR"] != System.DBNull.Value)
                        this.AadharIdThirdHolder = oReader["THIRD_HOLDER_AADHAAR"].ToString();

                    /*kajal*/
                    if (oReader["NO_OF_COPARCENERS_MEMBERS"] != System.DBNull.Value)
                        this.NoOfMembers = Convert.ToInt16(oReader["NO_OF_COPARCENERS_MEMBERS"]);
                    if (oReader["ANCESTRAL_FLAG"] != System.DBNull.Value)
                        this.Ancestralflg = Convert.ToInt16(oReader["ANCESTRAL_FLAG"]);
                    if (oReader["UPI_ID"] != System.DBNull.Value)
                        this.UPIID = oReader["UPI_ID"].ToString();
                    if (oReader["IS_FIRST_HOLDER_AADHAAR_VERIFIED"] != System.DBNull.Value)
                        this.FrstHldrAadharAuthUIDAI = Convert.ToChar(oReader["IS_FIRST_HOLDER_AADHAAR_VERIFIED"]);
                    if (oReader["IS_SECOND_HOLDER_AADHAAR_VERIFIED"] != System.DBNull.Value)
                        this.SecHldrAadharAuthUIDAI = Convert.ToChar(oReader["IS_SECOND_HOLDER_AADHAAR_VERIFIED"]);
                    if (oReader["IS_THIRD_HOLDER_AADHAAR_VERIFIED"] != System.DBNull.Value)
                        this.thrdHldrAadharAuthUIDAI = Convert.ToChar(oReader["IS_THIRD_HOLDER_AADHAAR_VERIFIED"]);
                    if (oReader["FIRST_HOLDER_AADHAAR_REASON"] != System.DBNull.Value)
                        this.FrstHldrReasonofAdhrNonupdate = Convert.ToInt16(oReader["FIRST_HOLDER_AADHAAR_REASON"]);
                    if (oReader["SECOND_HOLDER_AADHAAR_REASON"] != System.DBNull.Value)
                        this.SecHldrReasonofAdhrNonupdate = Convert.ToInt16(oReader["SECOND_HOLDER_AADHAAR_REASON"]);
                    if (oReader["THIRD_HOLDER_AADHAAR_REASON"] != System.DBNull.Value)
                        this.ThrdHldrReasonofAdhrNonupdate = Convert.ToInt16(oReader["THIRD_HOLDER_AADHAAR_REASON"]);
                    /*kajal end*/

                    this.AddressProofNotReceived = oReader["PROOF_OF_ADDRESS_NOT_SUBMITTED"].ToString();
                    this.SARALFlag = oReader["SARAL"].ToString();
                    this.PositiveConfirmationFlag = oReader["POSITIVE_CONFIRMATION"].ToString();

                    //this.AlternateEmailId= oReader["ALTERNATE_EMAIL_ID"].ToString();
                    this.FirstHolderRelCodeForEmail = oReader["FIRST_HOLDER_REL_CODE_FOR_EMAIL"].ToString();
                    this.FirstHolderRelCodeForMobileno = oReader["FIRST_HOLDER_REL_CODE_FOR_MOBILE_NO"].ToString();
                    this.FirstHolderRelFlagForEmail = oReader["FIRST_HOLDER_REL_FLAG_FOR_EMAIL"].ToString();
                    this.FirstHolderRelFlagForMobileno = oReader["FIRST_HOLDER_REL_FLAG_FOR_MOBILE_NO"].ToString();
                    this.FirstHolderRelNameforEmail = oReader["FIRST_HOLDER_REL_NAME_FOR_EMAIL"].ToString();
                    this.FirstHolderRelNameforMobileno = oReader["FIRST_HOLDER_REL_NAME_FOR_MOBILE_NO"].ToString();
                    this.FirstHolderRelPanforEmail = oReader["FIRST_HOLDER_REL_PAN_FOR_EMAIL"].ToString();
                    this.FirstHolderRelPanforMobileno = oReader["FIRST_HOLDER_REL_PAN_FOR_MOBILE_NO"].ToString();
                    this.SecondHolderRelCodeForEmail = oReader["SECOND_HOLDER_REL_CODE_FOR_EMAIL"].ToString();
                    this.SecondHolderRelCodeForMobileno = oReader["SECOND_HOLDER_REL_CODE_FOR_MOBILE_NO"].ToString();
                    this.SecondHolderRelFlagForEmail = oReader["SECOND_HOLDER_REL_FLAG_FOR_EMAIL"].ToString();
                    this.SecondHolderRelFlagForMobileno = oReader["SECOND_HOLDER_REL_FLAG_FOR_MOBILE_NO"].ToString();
                    this.SecondHolderRelNameforEmail = oReader["SECOND_HOLDER_REL_NAME_FOR_EMAIL"].ToString();
                    this.SecondHolderRelNameforMobileno = oReader["SECOND_HOLDER_REL_NAME_FOR_MOBILE_NO"].ToString();
                    this.SecondHolderRelPanforEmail = oReader["SECOND_HOLDER_REL_PAN_FOR_EMAIL"].ToString();
                    this.SecondHolderRelPanforMobileno = oReader["SECOND_HOLDER_REL_PAN_FOR_MOBILE_NO"].ToString();
                    this.ThirdHolderRelCodeForEmail = oReader["THIRD_HOLDER_REL_CODE_FOR_EMAIL"].ToString();
                    this.ThirdHolderRelCodeForMobileno = oReader["THIRD_HOLDER_REL_CODE_FOR_MOBILE_NO"].ToString();
                    this.ThirdHolderRelFlagForEmail = oReader["THIRD_HOLDER_REL_FLAG_FOR_EMAIL"].ToString();
                    this.ThirdHolderRelFlagForMobileno = oReader["THIRD_HOLDER_REL_FLAG_FOR_MOBILE_NO"].ToString();
                    this.ThirdHolderRelNameforEmail = oReader["THIRD_HOLDER_REL_NAME_FOR_EMAIL"].ToString();
                    this.ThirdHolderRelNameforMobileno = oReader["THIRD_HOLDER_REL_NAME_FOR_MOBILE_NO"].ToString();
                    this.ThirdHolderRelPanforEmail = oReader["THIRD_HOLDER_REL_PAN_FOR_EMAIL"].ToString();
                    this.ThirdHolderRelPanforMobileno = oReader["THIRD_HOLDER_REL_PAN_FOR_MOBILE_NO"].ToString();

                }

                #endregion
                #region load from CHARGES_BANK_DETAILS 
                if (oReader.NextResult() && oReader.Read())
                {
                    this.mChargesBank.BankCode = oReader["BRANCH_CODE"].ToString();
                    this.mChargesBank.Name = oReader["BANK_NAME"].ToString();
                    this.mChargesBank.Branch = oReader["BRANCH_NAME"].ToString();
                    this.mChargesBank.Address1 = oReader["ADDRESS1"].ToString();
                    this.mChargesBank.Address2 = oReader["ADDRESS2"].ToString();
                    this.mChargesBank.Address3 = oReader["ADDRESS3"].ToString();
                    this.mChargesBank.PIN = oReader["PIN"].ToString();
                    this.mChargesBank.MICR = oReader["MICR"].ToString();
                }
                #endregion
                #region load from SIGNATORY_DETAILS
                if (oReader.NextResult())
                {                   
                        while (oReader.Read())
                        {
                            Signatory oSignatory = new Signatory();
                            if (oReader["CLIENT_ID"] != System.DBNull.Value)
                            {
                                oSignatory.ClientID = System.Int32.Parse(oReader["CLIENT_ID"].ToString());
                            }
                            if (oReader["SIGNATORY_NO"] != System.DBNull.Value)
                                oSignatory.Number = System.Int32.Parse(oReader["SIGNATORY_NO"].ToString());
                            if (oReader["SIGNATORY_INDICATOR"] != System.DBNull.Value)
                                oSignatory.Indicator = System.Int32.Parse(oReader["SIGNATORY_INDICATOR"].ToString());
                            oSignatory.Name = oReader["SIGNATORY_NAME"].ToString();
                            oSignatory.Reference = oReader["REFERENCE"].ToString();
                            if (oReader["SIGNATORY_ID"] != System.DBNull.Value)
                                oSignatory.SignatoryId = Int64.Parse(oReader["SIGNATORY_ID"].ToString());
                            else
                                oSignatory.SignatoryId = -1;

                            this.mSignatories.Add(oSignatory);
                        }                    
                }
                #endregion
                #region load from COPARCENER_DETAILS
                if (oReader.NextResult())
                {
                    while (oReader.Read())
                    {
                        eDPBOS.NSDL.Components.Coparcener oCoparcener = new eDPBOS.NSDL.Components.Coparcener();
                        if (oReader["CLIENT_ID"] != System.DBNull.Value)
                        {
                            oCoparcener.ClientID = System.Int32.Parse(oReader["CLIENT_ID"].ToString());
                        }
                        oCoparcener.CoparcenerName = oReader["COPARCENER_MEMBER_NAME"].ToString();
                        if (oReader["GENDER"] != System.DBNull.Value)
                            oCoparcener.Gender = System.Int32.Parse(oReader["GENDER"].ToString());
                        if (oReader["DOB"] != System.DBNull.Value)
                            oCoparcener.DOB = DateTime.Parse(oReader["DOB"].ToString(), format);
                        else
                            oCoparcener.DOB = DateTime.MinValue;
                        oCoparcener.RelationWithKarta = oReader["RELATION_WITH_KARTA"].ToString();
                        if (oReader["IF_COPARCENER_MEMBER"] != System.DBNull.Value)
                            oCoparcener.CoparorMember = System.Int32.Parse(oReader["IF_COPARCENER_MEMBER"].ToString());

                        this.mCopercenerDetails.Add(oCoparcener);
                    }
                }
                #endregion
                #region load from NSDL_POA_CLIENT_MAPPING 

                if (oReader.NextResult())
                {
                    if (this.DPMVersion == "12.0")
                    {
                        while (oReader.Read())
                        {
                            POA oPOA = new POA();
                            if (oReader["CLIENT_ID"] != System.DBNull.Value)
                            {
                                oPOA.ClientID = System.Int32.Parse(oReader["CLIENT_ID"].ToString());
                            }
                            oPOA.AcctId = System.Int32.Parse(oReader["ACCT_ID"].ToString());

                            if (oReader["POA_CREATION_DATE"] != System.DBNull.Value)
                                oPOA.CreationDate = DateTime.Parse(oReader["POA_CREATION_DATE"].ToString(), format);
                            else
                                oPOA.CreationDate = DateTime.MinValue;

                            if (oReader["POA_DEACTIVATION_DATE"] != System.DBNull.Value)
                                oPOA.DeactivationDate = DateTime.Parse(oReader["POA_DEACTIVATION_DATE"].ToString(), format);
                            else
                                oPOA.DeactivationDate = DateTime.MinValue;

                            oPOA.HolderIndicator = System.Int32.Parse(oReader["HOLDER_INDICATOR"].ToString());
                            oPOA.POAID = System.Int32.Parse(oReader["POA_ID"].ToString());
                            oPOA.POAType = oReader["POA_TYPE"].ToString();
                            if (oReader["REMARKS"] != System.DBNull.Value)
                                oPOA.Remarks = oReader["REMARKS"].ToString();
                            else
                                oPOA.Remarks = "";

                            this.mPOADetails.Add(oPOA);
                        }
                    }
                }
                #endregion
                #region load from PAYMENT_DETAILS 
                if (oReader.NextResult() && oReader.Read())
                {
                    this.oPaymentDetails.MembershipFees = System.Double.Parse(oReader["MEMBERSHIP_FEES"].ToString());
                    this.oPaymentDetails.ReceiptNumber = oReader["MEMBER_RECEIPT_NUMBER"].ToString();
                    if (oReader["DEPOSIT_AMOUNT"].ToString() == DBNull.Value.ToString())
                        this.oPaymentDetails.DepositAmount = -1;
                    else
                        this.oPaymentDetails.DepositAmount = System.Double.Parse(oReader["DEPOSIT_AMOUNT"].ToString());

                    this.oPaymentDetails.DepositReceiptNumber = oReader["DEPOSIT_RECEIPT_NUMBER"].ToString();
                    if (oReader["CASH_VALUE"].ToString() == DBNull.Value.ToString())
                        this.oPaymentDetails.CashAmount = -1;
                    else
                        this.oPaymentDetails.CashAmount = System.Double.Parse(oReader["CASH_VALUE"].ToString());

                    this.oPaymentDetails.ChequeNumber = oReader["CHEQUE_NUMBER"].ToString();
                    if (oReader["CHEQUE_VALUE"].ToString() == DBNull.Value.ToString())
                        this.oPaymentDetails.ChequeAmount = -1;
                    else
                        this.oPaymentDetails.ChequeAmount = System.Double.Parse(oReader["CHEQUE_VALUE"].ToString());

                    this.oPaymentDetails.BankName = oReader["BANK_NAME"].ToString();
                    this.oPaymentDetails.PaymentMode = oReader["CASH_CHEQUE_FLAG"].ToString().ToCharArray()[0];
                }
                #endregion
                #region load from Nominee register 
                if (oReader.NextResult())
                {
                    while (oReader.Read())
                    {
                        // For First Nominee Load Details Select Query
                        if (oReader["ADDRESS1"] != System.DBNull.Value)
                            this.mFirstNominee.Address1 = oReader["ADDRESS1"].ToString();
                        if (oReader["ADDRESS2"] != System.DBNull.Value)
                            this.mFirstNominee.Address2 = oReader["ADDRESS2"].ToString();
                        if (oReader["ADDRESS3"] != System.DBNull.Value)
                            this.mFirstNominee.Address3 = oReader["ADDRESS3"].ToString();
                        if (oReader["ADDRESS4"] != System.DBNull.Value)
                            this.mFirstNominee.Address4 = oReader["ADDRESS4"].ToString();

                        if (oReader["DOB"] != System.DBNull.Value)
                        {
                            this.FirstNominee.Date = DateTime.Parse(oReader["DOB"].ToString(), format);
                        }
                        bool minor;
                        if (oReader["IS_MINOR"].ToString().CompareTo("Y") == 0)
                        {
                            minor = true;
                            if (oReader["MINOR_NOMINEE_GUARDIAN_NAME"] != System.DBNull.Value)
                                this.FirstNominee.MinorNomineeGuardianName = oReader["MINOR_NOMINEE_GUARDIAN_NAME"].ToString();
                            if (oReader["MINOR_NOMINEE_GUARDIAN_ADDR1"] != System.DBNull.Value)
                                this.FirstNominee.MinorNomineeGuardianAddress1 = oReader["MINOR_NOMINEE_GUARDIAN_ADDR1"].ToString();
                            if (oReader["MINOR_NOMINEE_GUARDIAN_ADDR2"] != System.DBNull.Value)
                                this.FirstNominee.MinorNomineeGuardianAddress2 = oReader["MINOR_NOMINEE_GUARDIAN_ADDR2"].ToString();
                            if (oReader["MINOR_NOMINEE_GUARDIAN_ADDR3"] != System.DBNull.Value)
                                this.FirstNominee.MinorNomineeGuardianAddress3 = oReader["MINOR_NOMINEE_GUARDIAN_ADDR3"].ToString();
                            if (oReader["MINOR_NOMINEE_GUARDIAN_ADDR4"] != System.DBNull.Value)
                                this.FirstNominee.MinorNomineeGuardianAddress4 = oReader["MINOR_NOMINEE_GUARDIAN_ADDR4"].ToString();
                            if (oReader["MINOR_NOMINEE_GUARDIAN_PIN"] != System.DBNull.Value)
                                this.FirstNominee.MinorNomineeGuardianPin = oReader["MINOR_NOMINEE_GUARDIAN_PIN"].ToString();
                            //Added By Chandni
                            if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE"] != System.DBNull.Value)
                                this.FirstNominee.MinorNomineeGuardianMobile = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE"].ToString();
                            if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_PHONE"] != System.DBNull.Value)
                                this.FirstNominee.MinorNomineeGuardianPhone = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_PHONE"].ToString();
                            if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL"] != System.DBNull.Value)
                                this.FirstNominee.MinorNomineeGuardianEmail = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL"].ToString();
                            if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_FAX"] != System.DBNull.Value)
                                this.FirstNominee.MinorNomineeGuardianFax = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_FAX"].ToString();
                            if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR"] != System.DBNull.Value)
                                this.FirstNominee.MinorNomineeGuardianAadhar = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR"].ToString();
                            if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_PAN"] != System.DBNull.Value)
                                this.FirstNominee.MinorNomineeGuardianPan = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_PAN"].ToString();
                            if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"] != System.DBNull.Value)
                                this.FirstNominee.MinorNomineeGuardianAadharVaultRefNo = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"].ToString();

                            if (oReader["MINOR_FIRST_NOMINEE_GUARDIAN_VID"] != System.DBNull.Value)
                                this.FirstNominee.NomineeMInorVID = oReader["MINOR_FIRST_NOMINEE_GUARDIAN_VID"].ToString();

                        }
                        else
                        {
                            minor = false;
                        }
                        this.mFirstNominee.IsMinor = minor;
                        if (oReader["NAME"] != System.DBNull.Value)
                            this.mFirstNominee.Name = oReader["NAME"].ToString();
                        if (oReader["PIN"] != System.DBNull.Value)
                            this.mFirstNominee.ZIP = oReader["PIN"].ToString();
                        // Added by Chandni
                        if (oReader["FIRST_NOMINEE_SHARE_PERCENTAGE"] != System.DBNull.Value)
                        {
                            this.mFirstNominee.NomineeSharePercentage = System.Int32.Parse(oReader["FIRST_NOMINEE_SHARE_PERCENTAGE"].ToString());
                        }
                        if (oReader["FIRST_NOMINEE_MOBILE_NO"] != System.DBNull.Value)
                            this.mFirstNominee.NomineeMobileNo = oReader["FIRST_NOMINEE_MOBILE_NO"].ToString();

                        if (oReader["FIRST_NOMINEE_VID"] != System.DBNull.Value)
                            this.mFirstNominee.NomineeVID = oReader["FIRST_NOMINEE_VID"].ToString();
                        if (oReader["FIRST_NOMINEE_PHONE_NO"] != System.DBNull.Value)
                            this.mFirstNominee.NomineePhoneNo = oReader["FIRST_NOMINEE_PHONE_NO"].ToString();
                        if (oReader["FIRST_NOMINEE_FAX"] != System.DBNull.Value)
                            this.mFirstNominee.NomineeFax = oReader["FIRST_NOMINEE_FAX"].ToString();
                        if (oReader["FIRST_NOMINEE_EMAIL_ID"] != System.DBNull.Value)
                            this.mFirstNominee.NomineeEmailId = oReader["FIRST_NOMINEE_EMAIL_ID"].ToString();
                        if (oReader["FIRST_NOMINEE_AADHAR"] != System.DBNull.Value)
                            this.mFirstNominee.NomineeAadhar = oReader["FIRST_NOMINEE_AADHAR"].ToString();
                        if (oReader["FIRST_NOMINEE_PAN"] != System.DBNull.Value)
                            this.mFirstNominee.NomineePan = oReader["FIRST_NOMINEE_PAN"].ToString();
                        if (oReader["FIRST_NOMINEE_BANK_ACCT_NO"] != System.DBNull.Value)
                            this.mFirstNominee.NomineeBankAcctNo = oReader["FIRST_NOMINEE_BANK_ACCT_NO"].ToString();
                        if (oReader["FIRST_NOMINEE_BANK_CODE"] != System.DBNull.Value)
                            this.mFirstNominee.NomineeBankCode = oReader["FIRST_NOMINEE_BANK_CODE"].ToString();
                        if (oReader["FIRST_NOMINEE_BANK_NAME"] != System.DBNull.Value)
                            this.mFirstNominee.NomineeBankAcctName = oReader["FIRST_NOMINEE_BANK_NAME"].ToString();
                        if (oReader["FIRST_NOMINEE_CLIENT_ID"] != System.DBNull.Value)
                            this.mFirstNominee.NomineeClientId = oReader["FIRST_NOMINEE_CLIENT_ID"].ToString();
                        if (oReader["SHARE_PERCENTAGE_EQUALITY_FLAG"] != System.DBNull.Value)
                            this.mFirstNominee.SharePercentageEqualityFlag = oReader["SHARE_PERCENTAGE_EQUALITY_FLAG"].ToString();

                        if (oReader["RELATIONSHIP_CODE"] != System.DBNull.Value)
                            this.mFirstNominee.RelationShip = System.Int32.Parse(oReader["RELATIONSHIP_CODE"].ToString());

                        if (oReader["FIRST_NOMINEE_BANK_ACCT_TYPE"] != System.DBNull.Value)
                            this.mFirstNominee.NomineeBankAcctType = System.Int32.Parse(oReader["FIRST_NOMINEE_BANK_ACCT_TYPE"].ToString());


                        if (oReader["FIRST_NOMINEE_AADHAR_VAULT_NO"] != System.DBNull.Value)
                            this.mFirstNominee.NomineeAadharVaultRefNo = oReader["FIRST_NOMINEE_AADHAR_VAULT_NO"].ToString();


                        // For Second Nominee Load Details Select Query

                        //////////////////////////Second nominee////////////////////////
                        if (oReader["SECOND_NOMINEE_ADDRESS1"] != System.DBNull.Value)
                            this.mSecondNominee.Address1 = oReader["SECOND_NOMINEE_ADDRESS1"].ToString();
                        if (oReader["SECOND_NOMINEE_ADDRESS2"] != System.DBNull.Value)
                            this.mSecondNominee.Address2 = oReader["SECOND_NOMINEE_ADDRESS2"].ToString();
                        if (oReader["SECOND_NOMINEE_ADDRESS3"] != System.DBNull.Value)
                            this.mSecondNominee.Address3 = oReader["SECOND_NOMINEE_ADDRESS3"].ToString();
                        if (oReader["SECOND_NOMINEE_ADDRESS4"] != System.DBNull.Value)
                            this.mSecondNominee.Address4 = oReader["SECOND_NOMINEE_ADDRESS4"].ToString();

                        if (oReader["SECOND_NOMINEE_DOB"] != System.DBNull.Value)
                        {
                            this.SecondNominee.Date = DateTime.Parse(oReader["SECOND_NOMINEE_DOB"].ToString(), format);
                        }
                        bool secminor;
                        if (oReader["SECOND_NOMINEE_IS_MINOR"].ToString().CompareTo("Y") == 0)
                        {
                            secminor = true;
                            if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_NAME"] != System.DBNull.Value)
                                this.SecondNominee.MinorNomineeGuardianName = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_NAME"].ToString();
                            if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1"] != System.DBNull.Value)
                                this.SecondNominee.MinorNomineeGuardianAddress1 = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1"].ToString();
                            if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2"] != System.DBNull.Value)
                                this.SecondNominee.MinorNomineeGuardianAddress2 = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2"].ToString();
                            if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3"] != System.DBNull.Value)
                                this.SecondNominee.MinorNomineeGuardianAddress3 = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3"].ToString();
                            if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4"] != System.DBNull.Value)
                                this.SecondNominee.MinorNomineeGuardianAddress4 = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4"].ToString();
                            if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PIN"] != System.DBNull.Value)
                                this.SecondNominee.MinorNomineeGuardianPin = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PIN"].ToString();
                            //Added By Chandni
                            if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE"] != System.DBNull.Value)
                                this.SecondNominee.MinorNomineeGuardianMobile = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE"].ToString();
                            if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PHONE"] != System.DBNull.Value)
                                this.SecondNominee.MinorNomineeGuardianPhone = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PHONE"].ToString();
                            if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL"] != System.DBNull.Value)
                                this.SecondNominee.MinorNomineeGuardianEmail = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL"].ToString();
                            if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_FAX"] != System.DBNull.Value)
                                this.SecondNominee.MinorNomineeGuardianFax = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_FAX"].ToString();
                            if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR"] != System.DBNull.Value)
                                this.SecondNominee.MinorNomineeGuardianAadhar = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR"].ToString();
                            if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PAN"] != System.DBNull.Value)
                                this.SecondNominee.MinorNomineeGuardianPan = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_PAN"].ToString();
                            if (oReader["MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"] != System.DBNull.Value)
                                this.SecondNominee.MinorNomineeGuardianAadharVaultRefNo = oReader["MINOR_SEC_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"].ToString();
                            if (oReader["MINOR_SECOND_NOMINEE_GUARDIAN_VID"] != System.DBNull.Value)
                                this.SecondNominee.NomineeMInorVID = oReader["MINOR_SECOND_NOMINEE_GUARDIAN_VID"].ToString();

                        }
                        else
                        {
                            secminor = false;
                        }
                        this.mSecondNominee.IsMinor = secminor;
                        if (oReader["SECOND_NOMINEE_NAME"] != System.DBNull.Value)
                            this.mSecondNominee.Name = oReader["SECOND_NOMINEE_NAME"].ToString();
                        if (oReader["SECOND_NOMINEE_PIN"] != System.DBNull.Value)
                            this.mSecondNominee.ZIP = oReader["SECOND_NOMINEE_PIN"].ToString();
                        // Added by Chandni
                        if (oReader["SECOND_NOMINEE_SHARE_PERCENTAGE"] != System.DBNull.Value)
                        {
                            this.mSecondNominee.NomineeSharePercentage = System.Int32.Parse(oReader["SECOND_NOMINEE_SHARE_PERCENTAGE"].ToString());
                        }
                        if (oReader["SECOND_NOMINEE_MOBILE_NO"] != System.DBNull.Value)
                            this.mSecondNominee.NomineeMobileNo = oReader["SECOND_NOMINEE_MOBILE_NO"].ToString();
                        if (oReader["SECOND_NOMINEE_PHONE_NO"] != System.DBNull.Value)
                            this.mSecondNominee.NomineePhoneNo = oReader["SECOND_NOMINEE_PHONE_NO"].ToString();
                        if (oReader["SECOND_NOMINEE_FAX"] != System.DBNull.Value)
                            this.mSecondNominee.NomineeFax = oReader["SECOND_NOMINEE_FAX"].ToString();
                        if (oReader["SECOND_NOMINEE_EMAIL_ID"] != System.DBNull.Value)
                            this.mSecondNominee.NomineeEmailId = oReader["SECOND_NOMINEE_EMAIL_ID"].ToString();
                        if (oReader["SECOND_NOMINEE_AADHAR"] != System.DBNull.Value)
                            this.mSecondNominee.NomineeAadhar = oReader["SECOND_NOMINEE_AADHAR"].ToString();
                        if (oReader["SECOND_NOMINEE_PAN"] != System.DBNull.Value)
                            this.mSecondNominee.NomineePan = oReader["SECOND_NOMINEE_PAN"].ToString();
                        if (oReader["SECOND_NOMINEE_BANK_ACCT_NO"] != System.DBNull.Value)
                            this.mSecondNominee.NomineeBankAcctNo = oReader["SECOND_NOMINEE_BANK_ACCT_NO"].ToString();
                        if (oReader["SECOND_NOMINEE_BANK_CODE"] != System.DBNull.Value)
                            this.mSecondNominee.NomineeBankCode = oReader["SECOND_NOMINEE_BANK_CODE"].ToString();
                        if (oReader["SECOND_NOMINEE_BANK_NAME"] != System.DBNull.Value)
                            this.mSecondNominee.NomineeBankAcctName = oReader["SECOND_NOMINEE_BANK_NAME"].ToString();
                        if (oReader["SECOND_NOMINEE_CLIENT_ID"] != System.DBNull.Value)
                            this.mSecondNominee.NomineeClientId = oReader["SECOND_NOMINEE_CLIENT_ID"].ToString();

                        if (oReader["FIRST_SECOND_GUARDIAN_SAME_FLAG"] != System.DBNull.Value)
                            this.mSecondNominee.FirstSecondGuardianSameFlag = oReader["FIRST_SECOND_GUARDIAN_SAME_FLAG"].ToString();



                        if (oReader["SECOND_NOMINEE_RELATIONSHIP_CODE"] != System.DBNull.Value)
                            this.mSecondNominee.RelationShip = System.Int32.Parse(oReader["SECOND_NOMINEE_RELATIONSHIP_CODE"].ToString());

                        if (oReader["SECOND_NOMINEE_BANK_ACCT_TYPE"] != System.DBNull.Value)
                            this.mSecondNominee.NomineeBankAcctType = System.Int32.Parse(oReader["SECOND_NOMINEE_BANK_ACCT_TYPE"].ToString());


                        if (oReader["SECOND_NOMINEE_AADHAR_VAULT_NO"] != System.DBNull.Value)
                            this.mSecondNominee.NomineeAadharVaultRefNo = oReader["SECOND_NOMINEE_AADHAR_VAULT_NO"].ToString();

                        if (oReader["SECOND_NOMINEE_VID"] != System.DBNull.Value)
                            this.mSecondNominee.NomineeVID = oReader["SECOND_NOMINEE_VID"].ToString();

                        //////////////////////////Third nominee////////////////////////
                        if (oReader["THIRD_NOMINEE_ADDRESS1"] != System.DBNull.Value)
                            this.mThirdNominee.Address1 = oReader["THIRD_NOMINEE_ADDRESS1"].ToString();
                        if (oReader["THIRD_NOMINEE_ADDRESS2"] != System.DBNull.Value)
                            this.mThirdNominee.Address2 = oReader["THIRD_NOMINEE_ADDRESS2"].ToString();
                        if (oReader["THIRD_NOMINEE_ADDRESS3"] != System.DBNull.Value)
                            this.mThirdNominee.Address3 = oReader["THIRD_NOMINEE_ADDRESS3"].ToString();
                        if (oReader["THIRD_NOMINEE_ADDRESS4"] != System.DBNull.Value)
                            this.mThirdNominee.Address4 = oReader["THIRD_NOMINEE_ADDRESS4"].ToString();

                        if (oReader["THIRD_NOMINEE_DOB"] != System.DBNull.Value)
                        {
                            this.ThirdNominee.Date = DateTime.Parse(oReader["THIRD_NOMINEE_DOB"].ToString(), format);
                        }
                        bool thrdminor;
                        if (oReader["THIRD_NOMINEE_IS_MINOR"].ToString().CompareTo("Y") == 0)
                        {
                            thrdminor = true;
                            if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_NAME"] != System.DBNull.Value)
                                this.ThirdNominee.MinorNomineeGuardianName = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_NAME"].ToString();
                            if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1"] != System.DBNull.Value)
                                this.ThirdNominee.MinorNomineeGuardianAddress1 = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1"].ToString();
                            if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2"] != System.DBNull.Value)
                                this.ThirdNominee.MinorNomineeGuardianAddress2 = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2"].ToString();
                            if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3"] != System.DBNull.Value)
                                this.ThirdNominee.MinorNomineeGuardianAddress3 = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3"].ToString();
                            if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4"] != System.DBNull.Value)
                                this.ThirdNominee.MinorNomineeGuardianAddress4 = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4"].ToString();
                            if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PIN"] != System.DBNull.Value)
                                this.ThirdNominee.MinorNomineeGuardianPin = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PIN"].ToString();
                            //Added By Chandni
                            if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE"] != System.DBNull.Value)
                                this.ThirdNominee.MinorNomineeGuardianMobile = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE"].ToString();
                            if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PHONE"] != System.DBNull.Value)
                                this.ThirdNominee.MinorNomineeGuardianPhone = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PHONE"].ToString();
                            if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL"] != System.DBNull.Value)
                                this.ThirdNominee.MinorNomineeGuardianEmail = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL"].ToString();
                            if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_FAX"] != System.DBNull.Value)
                                this.ThirdNominee.MinorNomineeGuardianFax = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_FAX"].ToString();
                            if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR"] != System.DBNull.Value)
                                this.ThirdNominee.MinorNomineeGuardianAadhar = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR"].ToString();
                            if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PAN"] != System.DBNull.Value)
                                this.ThirdNominee.MinorNomineeGuardianPan = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_PAN"].ToString();
                            if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"] != System.DBNull.Value)
                                this.ThirdNominee.MinorNomineeGuardianAadharVaultRefNo = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"].ToString();
                            if (oReader["MINOR_THIRD_NOMINEE_GUARDIAN_VID"] != System.DBNull.Value)
                                this.ThirdNominee.NomineeMInorVID = oReader["MINOR_THIRD_NOMINEE_GUARDIAN_VID"].ToString();

                        }
                        else
                        {
                            thrdminor = false;
                        }
                        this.mThirdNominee.IsMinor = thrdminor;
                        if (oReader["THIRD_NOMINEE_NAME"] != System.DBNull.Value)
                            this.mThirdNominee.Name = oReader["THIRD_NOMINEE_NAME"].ToString();
                        if (oReader["THIRD_NOMINEE_PIN"] != System.DBNull.Value)
                            this.mThirdNominee.ZIP = oReader["THIRD_NOMINEE_PIN"].ToString();
                        // Added by Chandni
                        if (oReader["THIRD_NOMINEE_SHARE_PERCENTAGE"] != System.DBNull.Value)
                        {
                            this.mThirdNominee.NomineeSharePercentage = System.Int32.Parse(oReader["THIRD_NOMINEE_SHARE_PERCENTAGE"].ToString());
                        }
                        if (oReader["THIRD_NOMINEE_MOBILE_NO"] != System.DBNull.Value)
                            this.mThirdNominee.NomineeMobileNo = oReader["THIRD_NOMINEE_MOBILE_NO"].ToString();
                        if (oReader["THIRD_NOMINEE_PHONE_NO"] != System.DBNull.Value)
                            this.mThirdNominee.NomineePhoneNo = oReader["THIRD_NOMINEE_PHONE_NO"].ToString();
                        if (oReader["THIRD_NOMINEE_FAX"] != System.DBNull.Value)
                            this.mThirdNominee.NomineeFax = oReader["THIRD_NOMINEE_FAX"].ToString();
                        if (oReader["THIRD_NOMINEE_EMAIL_ID"] != System.DBNull.Value)
                            this.mThirdNominee.NomineeEmailId = oReader["THIRD_NOMINEE_EMAIL_ID"].ToString();
                        if (oReader["THIRD_NOMINEE_AADHAR"] != System.DBNull.Value)
                            this.mThirdNominee.NomineeAadhar = oReader["THIRD_NOMINEE_AADHAR"].ToString();
                        if (oReader["THIRD_NOMINEE_PAN"] != System.DBNull.Value)
                            this.mThirdNominee.NomineePan = oReader["THIRD_NOMINEE_PAN"].ToString();
                        if (oReader["THIRD_NOMINEE_BANK_ACCT_NO"] != System.DBNull.Value)
                            this.mThirdNominee.NomineeBankAcctNo = oReader["THIRD_NOMINEE_BANK_ACCT_NO"].ToString();
                        if (oReader["THIRD_NOMINEE_BANK_CODE"] != System.DBNull.Value)
                            this.mThirdNominee.NomineeBankCode = oReader["THIRD_NOMINEE_BANK_CODE"].ToString();
                        if (oReader["THIRD_NOMINEE_BANK_NAME"] != System.DBNull.Value)
                            this.mThirdNominee.NomineeBankAcctName = oReader["THIRD_NOMINEE_BANK_NAME"].ToString();
                        if (oReader["THIRD_NOMINEE_CLIENT_ID"] != System.DBNull.Value)
                            this.mThirdNominee.NomineeClientId = oReader["THIRD_NOMINEE_CLIENT_ID"].ToString();

                        if (oReader["FIRST_THIRD_GUARDIAN_SAME_FLAG"] != System.DBNull.Value)
                            this.mThirdNominee.FirstThirdGuardianSameFlag = oReader["FIRST_THIRD_GUARDIAN_SAME_FLAG"].ToString();

                        if (oReader["THIRD_NOMINEE_RELATIONSHIP_CODE"] != System.DBNull.Value)
                            this.mThirdNominee.RelationShip = System.Int32.Parse(oReader["THIRD_NOMINEE_RELATIONSHIP_CODE"].ToString());

                        if (oReader["THIRD_NOMINEE_BANK_ACCT_TYPE"] != System.DBNull.Value)
                            this.mThirdNominee.NomineeBankAcctType = System.Int32.Parse(oReader["THIRD_NOMINEE_BANK_ACCT_TYPE"].ToString());

                        if (oReader["THIRD_NOMINEE_AADHAR_VAULT_NO"] != System.DBNull.Value)
                            this.mThirdNominee.NomineeAadharVaultRefNo = oReader["THIRD_NOMINEE_AADHAR_VAULT_NO"].ToString();

                        if (oReader["THIRD_NOMINEE_VID"] != System.DBNull.Value)
                            this.mThirdNominee.NomineeVID = oReader["THIRD_NOMINEE_VID"].ToString();

                    }
                }
                #endregion
                #region load from DPCLIENT_CBSCUSTOMERID_MAP
                if (oReader.NextResult() && oReader.Read())
                {
                    if (oReader["FIRST_HOLDER_CUSTID"] != System.DBNull.Value)
                        this.CustIdFirstHolder = oReader["FIRST_HOLDER_CUSTID"].ToString();

                    if (oReader["SECOND_HOLDER_CUSTID"] != System.DBNull.Value)
                        this.CustIdSecondHolder = oReader["SECOND_HOLDER_CUSTID"].ToString();

                    if (oReader["THIRD_HOLDER_CUSTID"] != System.DBNull.Value)
                        this.CustIdThirdHolder = oReader["THIRD_HOLDER_CUSTID"].ToString();
        }
        #endregion
                oReader.Close();
                this.mDocumentRecieved = this.DocsIntToArrayList(tempDocRecievedCode);
                this.mSpecialAccts = this.SpecialAcctsIntToArrayList(tempSplAcctCode);
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetailsNew,Loading from TMP_SIGNATORY_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);
            }

            return (true);
        }

    }

}



