using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Data;
using System.Windows.Forms;
using System.Data.SqlClient;

namespace eDPBOS.CDSL
{
    /// <summary>
    /// Summary description for CDSLIndAcct.
    /// </summary>
    public class CDSLCMAcct : eDPBOS.CDSL.CDSLClient
    {
        System.IFormatProvider format = new System.Globalization.CultureInfo("en-US", true);
        #region Update flags  		
        //protected bool bAccntTypeCode=false;
        protected bool bSecondHolder = false;
        protected bool bThirdHolder = false;
        protected bool bPOAholder = false;
        //protected bool bTradingId = false ; 
        #endregion
        #region private data members 		
        protected Beneficiary mSecondHolder;
        protected Beneficiary mThirdHolder;
        //protected mTradingId ;
        protected string mClient_Mode;
        protected POAHolder mPOAholder;
        protected bool mNFlag;
        protected bool mHasPOA;
        protected bool mForeignr;
        //Added on 14-11 
        //Reason: To aviod updating ENTRY_BY field in database in MODIFY Mode
        protected string mOpId;
        //end 14/11

        protected string mBSDA = "";
        protected string mRGESS = "";
        protected string mAnnualReportFlag = "";
        protected string mPledgeSIFlag = "";
        protected string mEmailRTA = "";
        protected string mAadharIdFirstHolder = "";
        protected string mCustIdFirstHolder = "";
        protected string mGSTINNo = "";
        protected string mKYCRefNo = "";

        #endregion
        #region public properties 
        private DateTime mDATE_OF_RECEIPT;
        public DateTime DATE_OF_RECEIPT
        {
            get { return this.mDATE_OF_RECEIPT; }
            set { this.mDATE_OF_RECEIPT = value; }
        }
        private string mCUSTODIAN_EMAIL;
        public string CUSTODIAN_EMAIL
        {
            get { return this.mCUSTODIAN_EMAIL; }
            set { this.mCUSTODIAN_EMAIL = value; }
        }
        public Beneficiary SecondHolder
        {
            get { return this.mSecondHolder; }
            set { this.bSecondHolder = true; this.mSecondHolder = value; }
        }
        public Beneficiary ThirdHolder
        {
            get { return this.mThirdHolder; }
            set { this.bThirdHolder = true; this.mThirdHolder = value; }
        }
        public POAHolder POAholder
        {
            get { return this.mPOAholder; }
            set { this.bPOAholder = true; this.mPOAholder = value; }
        }

        public bool HasPOA
        {
            get { return this.mHasPOA; }
            set { this.mHasPOA = value; }
        }
        public string Client_Mode
        {
            get { return (this.mClient_Mode); }
            set { this.mClient_Mode = value; }
        }

        //		public bool Foreignr
        //		{			
        //			get{return this.mForeignr ;}
        //			set{this.mForeignr=value ;}		
        //		}
        public string OpId
        {
            get { return this.mOpId; }
            set { this.mOpId = value; }
        }

        public string BSDA
        {
            get { return this.mBSDA; }
            set { this.mBSDA = value; }
        }

        public string RGESS
        {
            get { return this.mRGESS; }
            set { this.mRGESS = value; }
        }

        public string AnnualReportFlag
        {
            get { return this.mAnnualReportFlag; }
            set { this.mAnnualReportFlag = value; }
        }

        public string PledgeSIFlag
        {
            get { return this.mPledgeSIFlag; }
            set { this.mPledgeSIFlag = value; }
        }

        public string EmailRTA
        {
            get { return this.mEmailRTA; }
            set { this.mEmailRTA = value; }
        }

        public string AadharIdFirstHolder
        {
            get { return this.mAadharIdFirstHolder; }
            set { this.mAadharIdFirstHolder = value; }
        }

        public string CustIdFirstHolder
        {
            get { return this.mCustIdFirstHolder; }
            set { this.mCustIdFirstHolder = value; }
        }

        public string GSTINNo
        {
            get { return this.mGSTINNo; }
            set { this.mGSTINNo = value; }
        }
        public string KYCRefNo
        {
            get { return this.mKYCRefNo; }
            set { this.mKYCRefNo = value; }
        }

        #endregion
        #region public methods 
        public bool LoadDetails()
        {
            CDSL.Beneficiary Holder = new Beneficiary();
            CDSL.Beneficiary SecondHolder = new Beneficiary();
            CDSL.Beneficiary ThirdHolder = new Beneficiary();
            CDSL.PaymentDetails oPaymentDetails = new PaymentDetails();

            CDSL.BankAccount ChargesBank = new BankAccount();
            CDSL.BankAccount DivBank = new BankAccount();
            CDSL.BankAccount Bank = new BankAccount();
            CDSL.POAHolder oPOAHolder = new POAHolder();

            CDSL.ContactInfo HolderAddress = new ContactInfo();
            CDSL.ContactInfo SecHolderAddress = new ContactInfo();
            CDSL.ContactInfo TrdHolderAddress = new ContactInfo();
            CDSL.ContactInfo GuardianAddress = new ContactInfo();
            CDSL.ContactInfo ForeignAddress = new ContactInfo();
            CDSL.ContactInfo LocalAddress = new ContactInfo();
            CDSL.ContactInfo POAHolderAddress = new ContactInfo();

            //Assign address to component 			
            Holder.Address = HolderAddress;
            Holder.ForeignAddress = ForeignAddress;
            Holder.LocalAddress = LocalAddress;
            SecondHolder.Address = SecHolderAddress;
            ThirdHolder.Address = TrdHolderAddress;
            oPOAHolder.Address = POAHolderAddress;

            // Assign Banks to holder 
            Holder.ChargeBankAccnt = ChargesBank;
            Holder.DividentBankAccnt = DivBank;
            Holder.Bank = Bank;

            // Assign components to class values 
            this.Holder = Holder;
            this.SecondHolder = SecondHolder;
            this.ThirdHolder = ThirdHolder;
            this.POAholder = oPOAHolder;
            try
            {
                #region load from BO_CLIENT_MASTER
                string bo_client_query = "";
                bo_client_query = "SELECT * FROM BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.mAcctID + "'";
                SqlDataReader oReader = null;
                SqlCommand oComm = new SqlCommand();
                try
                {
                    oComm.CommandText = bo_client_query;
                    oComm.Connection = this.mConnCdsl;
                    oReader = oComm.ExecuteReader();
                    if (oReader.Read())
                    {
                        this.mAcctID = oReader["ACCT_ID"].ToString();
                        this.mClientId = (oReader["CLIENT_ID"] == System.DBNull.Value) ? -1 : System.Decimal.Parse(oReader["CLIENT_ID"].ToString());

                        this.mBranchCode = oReader["BRANCH_CODE"].ToString();
                        this.mProductCode = (oReader["PRODUCT_CODE"] == System.DBNull.Value ? -1 : System.Int32.Parse(oReader["PRODUCT_CODE"].ToString()));
                        this.mApplicationNumber = (oReader["APP_REF_NO"] == System.DBNull.Value) ? "" : oReader["APP_REF_NO"].ToString();
                        this.mStatementFrequncy = oReader["STATEMENT_CYCLE"].ToString();
                        Holder.FirstName = oReader["FIRST_HLDR_FIRSTNAME"].ToString();
                        Holder.MiddleName = oReader["FIRST_HLDR_MIDDLENAME"].ToString();

                        if (oReader["BENEFICIARY_STATUS_CODE"] != DBNull.Value)
                        {
                            this.mBeneficaryStatusCode = Int32.Parse(oReader["BENEFICIARY_STATUS_CODE"].ToString());
                            this.AcOpenDate = DateTime.Parse(oReader["AC_OPEN_DATE"].ToString());
                            if (oReader["AC_CLOSE_DATE"] != DBNull.Value)
                                this.AcCloseDate = DateTime.Parse(oReader["AC_CLOSE_DATE"].ToString());
                            else
                                this.AcCloseDate = DateTime.MinValue;
                        }

                        Holder.CCCH = (oReader["CC_ID"] != System.DBNull.Value) ? System.Int32.Parse(oReader["CC_ID"].ToString()) : -1;
                        Holder.CMID = oReader["CM_ID"].ToString();
                        Holder.StockExchange = (oReader["STOCK_EXCHANGE"] != System.DBNull.Value) ? System.Int32.Parse(oReader["STOCK_EXCHANGE"].ToString()) : -1;

                        Holder.LastName = oReader["FIRST_HLDR_LASTNAME"].ToString();
                        Holder.Title = oReader["FIRST_HLDR_TITLE"].ToString();
                        Holder.Suffix = oReader["FIRST_HLDR_SUFFIX"].ToString();

                        /// Statement Cycle 
                        ///GROUP_CODE,LAST_MODIFIED_ON,AUTHORISED_BY,AUTHORISED_ON, 
                        if (oReader["DOB"] != System.DBNull.Value)
                            Holder.DOB = DateTime.Parse(oReader["DOB"].ToString(), format);
                        else
                            Holder.DOB = DateTime.MinValue;
                        this.mCategoryCode = oReader["CATEGORY_CODE"].ToString();
                        ///this.mBeneficiaryStatus 
                        this.mAccntTypeCode = (oReader["ACCT_TYPE_CODE"] == System.DBNull.Value ? -1 : System.Int32.Parse(oReader["ACCT_TYPE_CODE"].ToString()));
                        this.mAccntSubTypeCode = (oReader["ACCT_SUBTYPE_CODE"] == System.DBNull.Value ? -1 : System.Int32.Parse(oReader["ACCT_SUBTYPE_CODE"].ToString()));
                        this.mStatusCode = (oReader["STATUS_CODE"] == System.DBNull.Value) ? -1 : System.Int32.Parse(oReader["STATUS_CODE"].ToString());
                        this.mCreditWithoutCnfm = (oReader["PURCH_CONFIRM_WAIVER"].ToString() == "Y") ? true : false;
                        this.mGroup = (oReader["GROUP_CODE"] != System.DBNull.Value) ? oReader["GROUP_CODE"].ToString() : "";
                        this.mBillRateCode = (oReader["BILL_RATE_CODE"] != System.DBNull.Value) ? oReader["BILL_RATE_CODE"].ToString() : "";
                        this.Holder.TradingID = (oReader["TRADING_ID"] != System.DBNull.Value) ? oReader["TRADING_ID"].ToString() : "";
                        this.mDocumentRecieved = (oReader["DOC_RCVD"] != System.DBNull.Value) ? System.Int32.Parse(oReader["DOC_RCVD"].ToString()) : 0;
                        ///this.mRemark=(oReader["REMARKS"]!=System.DBNull.Value)?oReader["REMARKS"].ToString():""; 					
                        ///this.mStatusCode		
                        this.mLastModifiedOn =
                            (oReader["LAST_MODIFIED_ON"] == System.DBNull.Value) ? System.DateTime.MinValue : DateTime.Parse(oReader["LAST_MODIFIED_ON"].ToString(), format);
                    }
                    oReader.Close();
                    oComm.Dispose();
                }
                catch (Exception ex)
                {
                    oReader.Close();
                    oComm.Dispose();
                    this.mLastError = ex.Message;
                    return (false);
                }
                #endregion
                #region load from  ACCTS_GROUPS
                bo_client_query = "SELECT COUNT(*) FROM ACCTS_GROUPS WHERE GROUP_HEAD  = '" + this.mAcctID + "'";
                oComm = new SqlCommand();
                try
                {
                    oComm.CommandText = bo_client_query;
                    oComm.Connection = this.mConnCdsl;
                    if (oComm.ExecuteScalar().ToString() == "0")
                        IsGroupHead = false;
                    else
                        IsGroupHead = true;

                    oComm.Dispose();
                }
                catch (Exception ex)
                {
                    oComm.Dispose();

                    this.mLastError = ex.Message;
                    return (false);
                }
                #endregion
                #region load from BO_CLIENT_MASTER_OTHER_DETAILS			
                // bo client master other details 
                SqlCommand oComm3 = new SqlCommand();
                string otherDetails = "";
                otherDetails = "SELECT * 	"
                    + " FROM BO_CLIENT_MASTER_OTHER_DETAILS WHERE ACCT_ID = '" + this.mAcctID + "'";
                try
                {

                    oComm3.CommandText = otherDetails;
                    oComm3.Connection = this.mConnCdsl;
                    oReader = oComm3.ExecuteReader();
                    if (oReader.Read())
                    {

                        this.mFaxIndemnity = (oReader["FAX_INDEMNITY"].ToString() == "Y") ? true : false;
                        Holder.FthrHsbndName = oReader["FIRST_HLDR_FATHER_HUS_NAME"].ToString();
                        Holder.Address.PhoneInd = oReader["FIRST_HLDR_PHONE_IND"].ToString();
                        Holder.Address.Phone = oReader["FIRST_HLDR_PHONE_NO"].ToString();
                        Holder.Address.AltPhoneInd = oReader["FIRST_HLDR_ALTPHONE_IND"].ToString();
                        Holder.Address.AltPhone = oReader["FIRST_HLDR_ALTPHONE_NO"].ToString();
                        Holder.Address.AddPhone = oReader["FIRST_HLDR_ADDPHONE_NO"].ToString().Trim();
                        Holder.PAN = oReader["FIRST_HLD_PAN"].ToString();
                        Holder.SEBIRegistration = oReader["SEBI_REG_NO"].ToString();
                        Holder.SecurityAccessCode = (oReader["SECURITY_ACCESS_CODE"] == System.DBNull.Value) ? -1 : System.Int32.Parse(oReader["SECURITY_ACCESS_CODE"].ToString());
                        Holder.ITCircleWardDistrict = oReader["FIRST_HLDR_IT_CIRCLE"].ToString();
                        Holder.Address.email = oReader["FIRST_HLDR_EMAIL_ID"].ToString();
                        Holder.Occupation = oReader["OCCUPATION"].ToString();

                        SecondHolder.FirstName = oReader["SEC_HLDR_FIRST_NAME"].ToString();
                        SecondHolder.MiddleName = oReader["SEC_HLDR_MIDDLE_NAME"].ToString();
                        SecondHolder.LastName = oReader["SEC_HLDR_LAST_NAME"].ToString();
                        SecondHolder.Title = oReader["SEC_HLDR_TITLE"].ToString();
                        SecondHolder.Suffix = oReader["SEC_HLDR_SUFFIX"].ToString();
                        SecondHolder.FthrHsbndName = oReader["SEC_HLDR_FATHER_HUS_NAME"].ToString();
                        SecondHolder.PAN = oReader["SEC_HLDR_PAN"].ToString();
                        SecondHolder.ITCircleWardDistrict = oReader["SEC_HLDR_IT_CIRCLE"].ToString();

                        ThirdHolder.FirstName = oReader["THIRD_HLDR_FIRST_NAME"].ToString();
                        ThirdHolder.MiddleName = oReader["THIRD_HLDR_MIDDLE_NAME"].ToString();
                        ThirdHolder.LastName = oReader["THIRD_HLDR_LAST_NAME"].ToString();
                        ThirdHolder.Title = oReader["THIRD_HLDR_TITLE"].ToString();
                        ThirdHolder.Suffix = oReader["THIRD_HLDR_SUFFIX"].ToString();
                        ThirdHolder.FthrHsbndName = oReader["THIRD_HLDR_FATHERS_HUS_NAME"].ToString();
                        ThirdHolder.PAN = oReader["THIRD_HLDR_PAN"].ToString();
                        ThirdHolder.ITCircleWardDistrict = oReader["THIRD_HLDR_IT_CIRCLE"].ToString();

                        //divident bank
                        Holder.DividentBankAccnt.ECS = (oReader["ECS_MANDATE"].ToString().Trim() == "Y");
                        Holder.DividentBankAccnt.AccountType = oReader["DIV_BANK_AC_TYPE"].ToString().Trim();
                        Holder.DividentBankAccnt.BankCode = oReader["DIV_BANK_CODE"].ToString().Trim();
                        Holder.DividentBankAccnt.AccountNumber = oReader["DIV_BANK_ACNO"].ToString().Trim();
                        Holder.DividentBankAccnt.Currency = oReader["DIV_BANK_CURRENCY"].ToString().Trim();

                        ///Holder.AnnualIncomeCode=
                        ///	(oReader["ANNUAL_INCOME_CODE"]==System.DBNull.Value)?-1:System.Int32.Parse(oReader["ANNUAL_INCOME_CODE"].ToString()); 					
                        ///Holder.Nationality=oReader["NATIONALITY_CODE"].ToString(); 
                        // Bank
                        Holder.Bank.BankCode = (oReader["BANK_CODE"] != System.DBNull.Value) ? oReader["BANK_CODE"].ToString() : "";
                        Holder.Bank.AccountType = (oReader["BANK_AC_TYPE"] != System.DBNull.Value) ? oReader["BANK_AC_TYPE"].ToString() : "";
                        Holder.Bank.AccountNumber = (oReader["BANK_ACNO"] != System.DBNull.Value) ? oReader["BANK_ACNO"].ToString() : "";
                        Holder.Bank.Currency = (oReader["BANK_CURRENCY"] != System.DBNull.Value) ? oReader["BANK_CURRENCY"].ToString() : "";

                        Holder.TDS = oReader["TAX_DEDUCT_CODE"].ToString();
                        Holder.PAN = oReader["FIRST_HLD_PAN"].ToString();
                        Holder.ITCircleWardDistrict =
                            oReader["FIRST_HLDR_IT_CIRCLE"].ToString();
                        Holder.RBIRefNumber = oReader["RBI_REFNO"].ToString();
                        Holder.RBIApprovalDate =
                            (oReader["RBI_APPROV_DATE"] == System.DBNull.Value) ? System.DateTime.MinValue : DateTime.Parse(oReader["RBI_APPROV_DATE"].ToString(), format);
                        Holder.ChargeBankAccnt.AccountNumber = oReader["CHARGE_BANK_ACCT_NO"].ToString();
                        Holder.ChargeBankAccnt.AccountType = oReader["CHARGE_BANK_ACCT_TYPE_CODE"].ToString();
                        Holder.ChargeBankAccnt.BranchCode = oReader["CHARGE_BANK_BRANCH_CODE"].ToString();
                        //Holder.ChargeBankAccnt.BankCode= oReader["CHARGE_BANK_BRANCH_CODE"].ToString(); 
                        Holder.ChargeBankAccnt.MICR = oReader["CHARGE_BANK_MICR"].ToString();
                        //
                        Holder.SMS_FLAG = oReader["SMS_FLAG"].ToString().Trim();
                        this.mIPVPerformed = oReader["IPV_PERFORMED"].ToString();
                        this.mIPVType = oReader["IPV_TYPE"].ToString();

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

                        this.mPMLAStaffAccount = oReader["PMLA_IS_STAFF"].ToString();
                        this.mPMLAHouseAccount = oReader["PMLA_IS_HOUSE_ACCT"].ToString();
                        this.mPMLAAcctWithSuspBackground = oReader["PMLA_IS_SUSP_BACKGROUND"].ToString();
                        this.mPMLACircularTradingAccts = oReader["PMLA_IS_CIRCULAR_TRADING"].ToString();
                        this.mPMLAEstabishedBussEntitiesAccts = oReader["PMLA_IS_SIMILAR_CLOSE_NAME"].ToString();
                        this.mPMLAOtherAccts = oReader["PMLA_IS_OTHER"].ToString();
                        this.mPMLARemarks = oReader["PMLA_REMARKS"].ToString();
                        if (oReader["IFSC"] != System.DBNull.Value)
                            this.sIFSC = oReader["IFSC"].ToString();

                        if (oReader["LANGUAGE_CODE"] != System.DBNull.Value)
                            this.LanguageCode = System.Int32.Parse(oReader["LANGUAGE_CODE"].ToString());


                        if (oReader["EDUCATION_DEGREE"] != System.DBNull.Value && oReader["EDUCATION_DEGREE"].ToString() != "" && oReader["EDUCATION_DEGREE"].ToString() != "    ")
                            this.EducationCode = System.Int32.Parse(oReader["EDUCATION_DEGREE"].ToString());

                        if (oReader["SETT_PLANNING_FLAG"] != System.DBNull.Value)
                            this.BoSettlementFlag = oReader["SETT_PLANNING_FLAG"].ToString();

                        if (oReader["FRANCHISE_CODE"] != System.DBNull.Value)
                            this.FranchiseCode = oReader["FRANCHISE_CODE"].ToString();

                        this.BSDA = Convert.ToString(oReader["BSDA_FLAG"]);
                        this.RGESS = Convert.ToString(oReader["RGESS_FLAG"]);
                        this.AnnualReportFlag = Convert.ToString(oReader["ANNUAL_REPORT_FLAG"]);
                        this.PledgeSIFlag = Convert.ToString(oReader["PLEDGE_SI_FLAG"]);
                        this.EmailRTA = Convert.ToString(oReader["EMAIL_DOWNLOAD_TO_RTA"]);
                        if (oReader["DATE_OF_RECEIPT"] != DBNull.Value)
                        {
                            this.DATE_OF_RECEIPT = DateTime.Parse(oReader["DATE_OF_RECEIPT"].ToString(), format);
                        }
                        else
                        {
                            this.DATE_OF_RECEIPT = DateTime.MinValue;
                        }
                        this.CUSTODIAN_EMAIL = Convert.ToString(oReader["CUSTODIAN_EMAIL"]);
                    }
                    oComm3.Dispose();
                    oReader.Close();
                    oReader = null;
                    //CHARGE BANK DETAILS , NAME 					
                    string branchName = getChargesBnkBranchName(Holder.ChargeBankAccnt.BranchCode);
                    Holder.ChargeBankAccnt.BranchName = branchName;
                    string bankName = getChargesBnkName(Holder.ChargeBankAccnt.BranchCode);
                    //bankName = (bankName.Trim()=="" )?this.mLastError:bankName ;
                    Holder.ChargeBankAccnt.BankName = bankName;

                }
                catch (Exception ex)
                {
                    this.mLastError = ex.Message;
                    oComm3.Dispose();
                    oReader.Close();
                    return (false);
                }
                #endregion
                #region load from CLIENT_ADDRESS_MASTER ,FOR HOLDER DETAILS PURPOSE CODE #1				
                SqlCommand oComm2 = new SqlCommand();
                string crrspndncQuery = "";
                crrspndncQuery = "SELECT * FROM CLIENT_ADDRESS_MASTER "
                    + " WHERE ACCT_ID = '" + this.mAcctID + "' AND PURPOSE_CODE = 1";
                //(int)CDSL.PURPOSE_CODE.PERMANENT_ADDRESS_INFORMATION ;					
                try
                {
                    oComm2.CommandText = crrspndncQuery;
                    oComm2.Connection = this.mConnCdsl;
                    oReader = oComm2.ExecuteReader();
                    while (oReader.Read())
                    {
                        /*CONTACT_PERSON***
						 ADDRESS_1,	ADDRESS_2,ADDRESS_3,ADDRESS_4**
						PIN,EMAIL_ID,PHONE,	FAX*/
                        Holder.Address.Address1 =
                            (oReader["ADDRESS_1"] == System.DBNull.Value) ? "" : oReader["ADDRESS_1"].ToString();
                        Holder.Address.Address2 =
                            (oReader["ADDRESS_2"] == System.DBNull.Value) ? "" : oReader["ADDRESS_2"].ToString();
                        Holder.Address.Address3 =
                            (oReader["ADDRESS_3"] == System.DBNull.Value) ? "" : oReader["ADDRESS_3"].ToString();
                        Holder.Address.City =
                            (oReader["CITY"] == System.DBNull.Value) ? "" : oReader["CITY"].ToString();
                        Holder.Address.State =
                            (oReader["STATE"] == System.DBNull.Value) ? "" : oReader["STATE"].ToString();
                        Holder.Address.PhoneInd =
                            (oReader["PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["PHONE_INDICATOR"].ToString();
                        Holder.Address.AltPhoneInd =
                            (oReader["ALT_PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_INDICATOR"].ToString();
                        Holder.Address.AltPhone =
                            (oReader["ALT_PHONE_NO"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_NO"].ToString();
                        Holder.Address.AddPhone =
                            (oReader["ADD_PHONE_NO"] == System.DBNull.Value) ? "" : oReader["ADD_PHONE_NO"].ToString().Trim();
                        Holder.Address.Country =
                            (oReader["COUNTRY"] == System.DBNull.Value) ? "" : oReader["COUNTRY"].ToString();



                        Holder.Address.PIN =
                            (oReader["ZIP"] == System.DBNull.Value) ? "" : oReader["ZIP"].ToString();
                        Holder.Address.Phone =
                            (oReader["PHONE"] == System.DBNull.Value) ? "" : oReader["PHONE"].ToString();
                        Holder.Address.Fax =
                            oReader["FAX"] == System.DBNull.Value ? "" : oReader["FAX"].ToString();
                        //Holder.Address.email=
                        //	oReader["EMAIL_ID"]==System.DBNull.Value?"":oReader["EMAIL_ID"].ToString();
                        this.AadharIdFirstHolder = Convert.ToString(oReader["UNIQUE_IDENTIFICATION_NUMBER"]);
                        this.GSTINNo = (oReader["GSTIN_NO"] == System.DBNull.Value) ? "" : Convert.ToString(oReader["GSTIN_NO"]);
                        this.KYCRefNo = Convert.ToString(oReader["HOLDER_KYC_REF_NO"]);

                        Holder.Address.PriMobileISD =
                            oReader["PRI_MOB_ISDCODE"] == System.DBNull.Value ? "" : oReader["PRI_MOB_ISDCODE"].ToString().Trim();

                        Holder.Address.SecPhoneISD =
                           oReader["SEC_ISDCODE"] == System.DBNull.Value ? "" : oReader["SEC_ISDCODE"].ToString().Trim();
                        
                        Holder.Address.CitySeqNo =
                        (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                        Holder.Address.StateISOCode =
                        (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();
                        Holder.Address.CountryCodeISO =
                        oReader["COUNTRY_CODE"] == System.DBNull.Value ? "" : oReader["COUNTRY_CODE"].ToString().Trim();
                    }
                    oReader.Close();
                    oComm2.Dispose();
                }
                catch (Exception ex)
                {
                    oReader.Close();
                    oComm2.Dispose();
                    this.mLastError = ex.Message;
                    return (false);
                }
                #endregion
                //Added on 31-10   11111
                //reason: since correspondace details are stored as purpose code 12, adding this block to retrieve data fom database.
                #region load from CLIENT_ADDRESS_MASTER ,FOR HOLDER DETAILS PURPOSE CODE #12				
                SqlCommand oCom = new SqlCommand();
                //string crrspndncQuery = "";
                string strQry = "";
                strQry = "SELECT * FROM CLIENT_ADDRESS_MASTER "
                    + " WHERE ACCT_ID = '" + this.mAcctID + "' AND PURPOSE_CODE = 12";
                //(int)CDSL.PURPOSE_CODE.PERMANENT_ADDRESS_INFORMATION ;					
                try
                {
                    oCom.CommandText = strQry;
                    oCom.Connection = this.mConnCdsl;
                    oReader = oCom.ExecuteReader();
                    while (oReader.Read())
                    {
                        Holder.CrrpAddress.ContactPerson = (oReader["FIRSTNAME"] == System.DBNull.Value) ? "" : oReader["FIRSTNAME"].ToString();
                        Holder.CrrpAddress.Address1 = (oReader["ADDRESS_1"] == System.DBNull.Value) ? "" : oReader["ADDRESS_1"].ToString();
                        Holder.CrrpAddress.Address2 = (oReader["ADDRESS_2"] == System.DBNull.Value) ? "" : oReader["ADDRESS_2"].ToString();
                        Holder.CrrpAddress.Address3 = (oReader["CITY"] == System.DBNull.Value) ? "" : oReader["CITY"].ToString();
                        Holder.CrrpAddress.Address4 = (oReader["STATE"] == System.DBNull.Value) ? "" : oReader["STATE"].ToString();
                        Holder.CrrpAddress.Country = (oReader["COUNTRY"] == System.DBNull.Value) ? "" : oReader["COUNTRY"].ToString();
                        Holder.CrrpAddress.PIN = (oReader["ZIP"] == System.DBNull.Value) ? "" : oReader["ZIP"].ToString();
                        Holder.CrrpAddress.email = (oReader["EMAIL_ID"] == System.DBNull.Value) ? "" : oReader["EMAIL_ID"].ToString();
                        Holder.CrrpAddress.Phone = (oReader["PHONE"] == System.DBNull.Value) ? "" : oReader["PHONE"].ToString();
                        Holder.CrrpAddress.Fax = (oReader["FAX"] == System.DBNull.Value) ? "" : oReader["FAX"].ToString();

                        Holder.CrrpAddress.CitySeqNo =
                        (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                        Holder.CrrpAddress.StateISOCode =
                        (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();
                        Holder.CrrpAddress.CountryCodeISO =
                        oReader["COUNTRY_CODE"] == System.DBNull.Value ? "" : oReader["COUNTRY_CODE"].ToString().Trim();
                        /*
						/*CONTACT_PERSON***
						 ADDRESS_1,	ADDRESS_2,ADDRESS_3,ADDRESS_4**
						//PIN,EMAIL_ID,PHONE,	FAX/					 
						Holder.Address.Address1=
							(oReader["ADDRESS_1"]==System.DBNull.Value)?"":oReader["ADDRESS_1"].ToString();
						Holder.Address.Address2=
							(oReader["ADDRESS_2"]==System.DBNull.Value)?"":oReader["ADDRESS_2"].ToString();
						Holder.Address.Address3=
							(oReader["ADDRESS_3"]==System.DBNull.Value)?"":oReader["ADDRESS_3"].ToString();					
						Holder.Address.City=
							(oReader["CITY"]==System.DBNull.Value)?"":oReader["CITY"].ToString(); 
						Holder.Address.State=
							(oReader["STATE"]==System.DBNull.Value)?"":oReader["STATE"].ToString();            
						Holder.Address.PhoneInd=
							(oReader["PHONE_INDICATOR"]==System.DBNull.Value)?"":oReader["PHONE_INDICATOR"].ToString(); 
						Holder.Address.AltPhoneInd=
							(oReader["ALT_PHONE_INDICATOR"]==System.DBNull.Value)?"":oReader["ALT_PHONE_INDICATOR"].ToString();  
						Holder.Address.AltPhone=
							(oReader["ALT_PHONE_NO"]==System.DBNull.Value)?"":oReader["ALT_PHONE_NO"].ToString();
						Holder.Address.Country=
							(oReader["COUNTRY"]==System.DBNull.Value)?"":oReader["COUNTRY"].ToString(); 		
									


						Holder.Address.PIN=
							(oReader["ZIP"]==System.DBNull.Value)?"":oReader["ZIP"].ToString();				
						Holder.Address.Phone=
							(oReader["PHONE"]==System.DBNull.Value)?"":oReader["PHONE"].ToString();
						Holder.Address.Fax=
							oReader["FAX"]==System.DBNull.Value?"":oReader["FAX"].ToString();
						Holder.Address.email=
							oReader["EMAIL_ID"]==System.DBNull.Value?"":oReader["EMAIL_ID"].ToString();
						*/
                    }
                    oReader.Close();
                    oCom.Dispose();
                }
                catch (Exception ex)
                {
                    oReader.Close();
                    oCom.Dispose();
                    this.mLastError = ex.Message;
                    return (false);
                }
                #endregion
                /*
				#region load from ACCT_CORRESPONDANCE_DETAILS 
				string sQy="";
				SqlCommand oCom = new SqlCommand();								
				sQy = "SELECT * FROM ACCT_CORRESPONDANCE_DETAILS WHERE ACCT_ID = '"+ this.mAcctID +"'";					
				try 
				{
					oCom.CommandText=sQy;
					oCom.Connection=this.mConnCdsl;
					oReader=oCom.ExecuteReader();
					while( oReader.Read())
					{ 						
						Holder.CrrpAddress.ContactPerson =(oReader["CONTACT_PERSON"]==System.DBNull.Value)?"":oReader["CONTACT_PERSON"].ToString();				
						Holder.CrrpAddress.Address1=(oReader["ADDRESS_1"]==System.DBNull.Value)?"":oReader["ADDRESS_1"].ToString();							
						Holder.CrrpAddress.Address2=(oReader["ADDRESS_2"]==System.DBNull.Value)?"":oReader["ADDRESS_2"].ToString();							
						Holder.CrrpAddress.Address3=(oReader["ADDRESS_3"]==System.DBNull.Value)?"":oReader["ADDRESS_3"].ToString();							
						Holder.CrrpAddress.Address4=(oReader["ADDRESS_4"]==System.DBNull.Value)?"":oReader["ADDRESS_4"].ToString();							
						Holder.CrrpAddress.PIN =(oReader["PIN"]==System.DBNull.Value)?"":oReader["PIN"].ToString();							
						Holder.CrrpAddress.email=(oReader["EMAIL_ID"]==System.DBNull.Value)?"":oReader["EMAIL_ID"].ToString();							
						Holder.CrrpAddress.Phone=(oReader["PHONE"]==System.DBNull.Value)?"":oReader["PHONE"].ToString();							
						Holder.CrrpAddress.Fax=(oReader["FAX"]==System.DBNull.Value)?"":oReader["FAX"].ToString();													
					}
					oReader.Close ();
					oCom.Dispose();
				}			
				catch (Exception ex)
				{
					oReader.Close(); 
					oCom.Dispose();
					this.mLastError=ex.Message;
					return(false );
				}					
	#endregion 				
	*/
                #region load from PAYMENT_DETAILS 

                //payment details 
                SqlCommand oCommPaymentDetails = new SqlCommand();
                string strPaymentDetails = "";
                try
                {
                    strPaymentDetails = "SELECT "
                        + " ACCT_ID ,MEMBERSHIP_FEES,MEMBER_RECEIPT_NUMBER,"
                        + "DEPOSIT_AMOUNT,DEPOSIT_RECEIPT_NUMBER,"
                        + "CASH_CHEQUE_FLAG,CASH_VALUE,CHEQUE_NUMBER,CHEQUE_VALUE,"
                        + "BANK_NAME FROM ACCT_PAY_DETAILS "
                        + "WHERE ACCT_ID = '" + this.mAcctID + "'";

                    oCommPaymentDetails.CommandText = strPaymentDetails;
                    oCommPaymentDetails.Connection = this.mConnCdsl;
                    oReader = oCommPaymentDetails.ExecuteReader();
                    while (oReader.Read())
                    {
                        /*MEMBERSHIP_FEES,MEMBER_RECEIPT_NUMBER
						DEPOSIT_AMOUNT,DEPOSIT_RECEIPT_NUMBER
						CASH_CHEQUE_FLAG,CASH_VALUE,CHEQUE_NUMBER
						CHEQUE_VALUE,BANK_NAME	*/
                        oPaymentDetails.MemberShipFees = System.Decimal.Parse(oReader["MEMBERSHIP_FEES"].ToString());
                        oPaymentDetails.ReciptNumber = oReader["MEMBER_RECEIPT_NUMBER"].ToString();
                        oPaymentDetails.DepositAmount = System.Decimal.Parse(oReader["DEPOSIT_AMOUNT"].ToString());
                        oPaymentDetails.DepositRcptNo = oReader["DEPOSIT_RECEIPT_NUMBER"].ToString();
                        oPaymentDetails.CashAmount = System.Decimal.Parse(oReader["CASH_VALUE"].ToString());
                        oPaymentDetails.ChequeNo = oReader["CHEQUE_NUMBER"].ToString();
                        oPaymentDetails.ChequeAmount = System.Decimal.Parse(oReader["CHEQUE_VALUE"].ToString());
                        oPaymentDetails.BankName = oReader["BANK_NAME"].ToString();
                        oPaymentDetails.PaymentMode = oReader["CASH_CHEQUE_FLAG"].ToString();
                    }
                    this.mPaymentDetails = oPaymentDetails;
                    oCommPaymentDetails.Dispose();
                    oReader.Close();
                }
                catch (Exception ex)
                {
                    this.mLastError = ex.Message;
                    return (false);
                }
                #endregion

                #region load from POA_MASTER AND CLIENT_ADDRESS_MASTER
                try
                {
                    string strDetails = "";
                    strDetails = "SELECT * FROM POA_MASTER "
                        + " WHERE ACCT_ID = '" + this.mAcctID + "'";
                    System.Data.SqlClient.SqlCommand oCommPOADetails =
                        new SqlCommand();
                    oCommPOADetails.CommandText = strDetails;
                    oCommPOADetails.Connection = this.mConnCdsl;
                    oReader = oCommPOADetails.ExecuteReader();
                    int count = 0;
                    while (oReader.Read())
                    {
                        count += 1;
                        POAholder.Id = oReader["POA_ID"].ToString();
                        POAholder.SetupDate =
                            (oReader["AC_SETUP_DATE"] != System.DBNull.Value) ? DateTime.Parse(oReader["AC_SETUP_DATE"].ToString(), format) : System.DateTime.MinValue;
                        POAholder.FirstName = oReader["FIRST_HLDR_FIRSTNAME"].ToString();
                        POAholder.MiddleName = oReader["FIRST_HLDR_MIDDLENAME"].ToString();
                        POAholder.LastName = oReader["FIRST_HLDR_LASTNAME"].ToString();
                        POAholder.Title = oReader["FIRST_HLDR_TITLE"].ToString();
                        POAholder.Suffix = oReader["FIRST_HLDR_SUFFIX"].ToString();
                        //POAholder.AccntOperator=(oReader["POA_OPERATE_FLAG"].ToString()=="Y")?true:false;
                        //POAholder.GpaBpa=oReader["POA_GPA_BPA_FLAG"].ToString();
                        POAholder.EffectiveFrom =
                            (oReader["AC_OPEN_DATE"] != System.DBNull.Value) ? DateTime.Parse(oReader["AC_OPEN_DATE"].ToString(), format) : System.DateTime.MinValue;
                        POAholder.EffectiveTo =
                            (oReader["AC_CLOSE_DATE"] != System.DBNull.Value) ? DateTime.Parse(oReader["AC_CLOSE_DATE"].ToString(), format) : System.DateTime.MinValue;
                        POAholder.Remark = oReader["REMARKS"].ToString();
                    }
                    oCommPOADetails.Dispose();
                    oReader.Close();
                    ///flag to check if nominee details exists 
                    this.HasPOA = (count == 0) ? false : true;
                    strDetails = "SELECT * FROM CLIENT_ADDRESS_MASTER WHERE ACCT_ID = '"
                        + this.mAcctID + "' AND PURPOSE_CODE = 5";
                    oCommPOADetails.CommandText = strDetails;
                    oCommPOADetails.Connection = this.mConnCdsl;
                    oReader = oCommPOADetails.ExecuteReader();
                    count = 0;
                    while (oReader.Read())
                    {
                        POAholder.FthrHsbndName = oReader["FATHER_HUSBANDS_NAME"].ToString();
                        POAholder.Address.PhoneInd = oReader["PHONE_INDICATOR"].ToString();
                        POAholder.Address.AltPhoneInd = oReader["ALT_PHONE_INDICATOR"].ToString();
                        POAholder.Address.Phone = oReader["PHONE"].ToString();
                        POAholder.Address.AltPhone = oReader["ALT_PHONE_NO"].ToString();
                        POAholder.ITCircleWardDistrict = oReader["IT_CIRCLE"].ToString();
                        POAholder.Address.email = oReader["EMAIL_ID"].ToString();
                        POAholder.Address.Address1 = oReader["ADDRESS_1"].ToString();
                        POAholder.Address.Address2 = oReader["ADDRESS_2"].ToString();
                        POAholder.Address.Address3 = oReader["ADDRESS_3"].ToString();
                        POAholder.Address.City = oReader["CITY"].ToString();
                        POAholder.Address.State = oReader["STATE"].ToString();
                        POAholder.Address.Country = oReader["COUNTRY"].ToString();
                        POAholder.Address.PIN = oReader["ZIP"].ToString();
                        POAholder.Address.Fax = oReader["FAX"].ToString();
                        POAholder.Address.usertext1 =
                            (oReader["USER_TEXT_1"] == System.DBNull.Value) ? "" : oReader["USER_TEXT_1"].ToString();
                        POAholder.Address.usertext2 =
                            (oReader["USER_TEXT_2"] == System.DBNull.Value) ? "" : oReader["USER_TEXT_2"].ToString();
                        POAholder.PAN = oReader["PAN"].ToString();
                        POAholder.Address.usertext3 =
                            (oReader["USER_TEXT_3"] == System.DBNull.Value) ? -1 : System.Int32.Parse(oReader["USER_TEXT_3"].ToString());
                    }
                    oReader.Close();
                    //return (true);

                }
                catch (Exception ex)
                {
                    this.mLastError = ex.Message;
                    this.HasPOA = false;
                    oReader.Close();
                    return (false);
                }

                #endregion

                // Get values for holder POA details from CDSL_POA_CLIENT_MAPPING.

                #region load from CDSL_POA_CLIENT_MAPPING 

                try
                {

                    SqlCommand oCommSignatories = new SqlCommand();
                    try
                    {
                        string strSignatoryDetails = "";
                        strSignatoryDetails = "SELECT "
                            + "CPM.ACCT_ID,"
                            + "CPM.POA_ID,"
                            + "CLIENT_ID,"
                            + "EFFECTIVE_FROM_DATE,"
                            + "EFFECTIVE_TO_DATE,"
                            + "HOLDER_INDICATOR,"
                            + "POA_TYPE,"
                            + "CPM.REMARKS "
                            + "FROM CDSL_POA_CLIENT_MAPPING CPM JOIN POA_MASTER PM ON CAST(PM.POA_ID AS VARCHAR) = CPM.POA_ID WHERE  PM.BENEFICIARY_STATUS_CODE = 1 AND CPM.ACCT_ID = '" + this.AcctID + "'";

                        oCommSignatories.CommandText = strSignatoryDetails;
                        oCommSignatories.Connection = this.mConnCdsl;
                        oReader = oCommSignatories.ExecuteReader();

                        while (oReader.Read())
                        {

                            POAHolderDetails oPOAHolderDtls = new POAHolderDetails();

                            if (oReader["ACCT_ID"] != System.DBNull.Value)
                            {
                                oPOAHolderDtls.AcctId = (oReader["ACCT_ID"].ToString());
                            }

                            if (oReader["POA_ID"] != System.DBNull.Value)
                                oPOAHolderDtls.POAId = (oReader["POA_ID"].ToString());

                            if (oReader["CLIENT_ID"] != System.DBNull.Value)
                                oPOAHolderDtls.ClientID = System.Int64.Parse(oReader["CLIENT_ID"].ToString());

                            if (oReader["EFFECTIVE_FROM_DATE"] != System.DBNull.Value)

                                oPOAHolderDtls.EffectiveFrom = DateTime.Parse(oReader["EFFECTIVE_FROM_DATE"].ToString());

                            if (oReader["EFFECTIVE_TO_DATE"] != System.DBNull.Value)

                                oPOAHolderDtls.EffectiveTo = DateTime.Parse(oReader["EFFECTIVE_TO_DATE"].ToString());

                            if (oReader["HOLDER_INDICATOR"] != System.DBNull.Value)
                                oPOAHolderDtls.HolderIndicator = (oReader["HOLDER_INDICATOR"].ToString());

                            if (oReader["POA_TYPE"] != System.DBNull.Value)
                                oPOAHolderDtls.GpaBpa = (oReader["POA_TYPE"].ToString());

                            if (oReader["REMARKS"] != System.DBNull.Value)
                                oPOAHolderDtls.Remarks = (oReader["REMARKS"].ToString());

                            this.mSignatories.Add(oPOAHolderDtls);
                        }
                        oCommSignatories.Dispose();
                        oReader.Close();
                    }
                    catch (Exception ex)
                    {
                        this.mLastError = ex.Message;
                        return (false);
                    }
                }
                catch (Exception ex)
                {
                    this.mLastError = ex.Message;
                    this.HasPOA = false;
                    oReader.Close();
                    return (false);
                }

                #endregion

                #region load from SIGNATORY_DETAILS 
                // signatory details 
                SqlCommand oCommClientSign = new SqlCommand();

                try
                {
                    string strSignatoryDetails = "";
                    strSignatoryDetails = "SELECT "
                        + "CLIENT_ID,"
                        + "SIGNATORY_NO,"
                        + "SIGNATORY_INDICATOR,"
                        + "SIGNATORY_NAME,"
                        + "REFERENCE,"
                        + "UNIQUE_IDENTIFICATION_NUMBER,"
                        + "IS_AADHAR_VERIFIED"
                        + " FROM SIGNATORY_DETAILS WHERE ACCT_ID = '" + this.AcctID + "'";

                    oCommClientSign.CommandText = strSignatoryDetails;
                    oCommClientSign.Connection = this.mConnCdsl;
                    oReader = oCommClientSign.ExecuteReader();

                    while (oReader.Read())
                    {
                        ClientSignatory oSignatory = new ClientSignatory();
                        if (oReader["CLIENT_ID"] != System.DBNull.Value)
                        {
                            oSignatory.ClientID = System.Int64.Parse(oReader["CLIENT_ID"].ToString());
                        }
                        if (oReader["SIGNATORY_NO"] != System.DBNull.Value)
                            oSignatory.Number = System.Int32.Parse(oReader["SIGNATORY_NO"].ToString());
                        if (oReader["SIGNATORY_INDICATOR"] != System.DBNull.Value)
                            oSignatory.Indicator = System.Int32.Parse(oReader["SIGNATORY_INDICATOR"].ToString());
                        oSignatory.Name = oReader["SIGNATORY_NAME"].ToString();
                        oSignatory.Reference = oReader["REFERENCE"].ToString();
                        oSignatory.Aadhar = oReader["UNIQUE_IDENTIFICATION_NUMBER"].ToString();
                        oSignatory.IsAadharVerified = oReader["IS_AADHAR_VERIFIED"].ToString();
                        this.cSignatories.Add(oSignatory);
                    }
                    oCommClientSign.Dispose();
                    oReader.Close();
                }
                catch (Exception ex)
                {
                    this.mLastError = ex.Message;
                    return (false);

                }
                #endregion

                #region load from DPCLIENT_CBSCUSTOMERID_MAP 
                SqlCommand oCommMap = new SqlCommand();
                try
                {
                    oCommMap.CommandText = "SELECT * FROM DPCLIENT_CBSCUSTOMERID_MAP WHERE ACCT_ID = '" + this.AcctID + "'";
                    oCommMap.Connection = this.mConnCdsl;
                    oReader = oCommMap.ExecuteReader();

                    if (oReader.Read())
                    {
                        this.CustIdFirstHolder = Convert.ToString(oReader["FIRST_HOLDER_CUSTID"]);
                    }
                    oCommMap.Dispose();
                    oReader.Close();
                }
                catch (Exception ex)
                {
                    this.mLastError = ex.Message;
                    return (false);

                }
                #endregion

                return (true);
            }
            catch (Exception ex)
            {
                this.mLastError = "[CDSLComponent :" + ex.Message + " ]";
                return (false);
            }

            //				#region load from CHARGES_BANK_DETAILS 
            //				/// charges bank details 
            //				SqlCommand oCommChrgsBnk = new SqlCommand();					
            //				try 
            //				{
            //					string chrgsBnkQuery = "";
            //					chrgsBnkQuery = "SELECT "
            //						+"A.BANK_CODE,BRANCH_CODE,"
            //						+"BANK_NAME,BRANCH_NAME,"
            //						+"ADDRESS1,ADDRESS2,"
            //						+"ADDRESS3,PIN,MICR FROM BANK_BRANCH_MASTER A "
            //						+"JOIN BANK_MASTER B ON A.BANK_CODE = B.BANK_CODE "										
            //						+"WHERE BRANCH_CODE='" + this.Holder.ChargeBankAccnt.BankCode+"'";				
            //					oCommChrgsBnk.CommandText=chrgsBnkQuery;				
            //					oCommChrgsBnk.Connection=this.ConnSys;				
            //					oReader=oCommChrgsBnk.ExecuteReader();					
            //					//				CDSL.BankAccount  =new BankAccount(); 
            //					//				while (oReader.Read())
            //					//				{						
            //					//					BankAccount.BankCode=oReader["BRANCH_CODE"].ToString() ;
            //					//					BankAccount.Name=oReader["BANK_NAME"].ToString() ;
            //					//					BankAccount.Branch=oReader["BRANCH_NAME"].ToString() ;
            //					//					BankAccount.Address1=oReader["ADDRESS1"].ToString() ;
            //					//					BankAccount.Address2=oReader["ADDRESS2"].ToString() ;
            //					//					BankAccount.Address3=oReader["ADDRESS3"].ToString() ;					
            //					//					BankAccount.PIN=oReader["PIN"].ToString() ;
            //					//					BankAccount.MICR=oReader["MICR"].ToString() ;
            //					//				}
            //					oReader.Close ();
            //					oCommChrgsBnk.Dispose();
            //				}			
            //				catch (Exception ex)
            //				{
            //					this.mLastError= ex.Message; 
            //					return(false);
            //				}
            //	#endregion 
            // Load Client signatories.		
        }
        public override bool Initialise()
        {
            try
            {
                this.AcctID = this.mAcctID;
                this.StatusCode = this.GetTransactionStatus();
                return (true);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (false);
            }
        }
        public bool InitialiseNew()
        {
            try
            {
                this.AcctID = this.mAcctID;
                this.StatusCode = this.GetTransactionStatusNew();
                return (true);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (false);
            }
        }
        #endregion

        private System.ComponentModel.Container components = null;
        public CDSLCMAcct()
        {
            InitializeComponent();
        }
        public CDSLCMAcct(string AccountID)
        {
            this.mAcctID = AccountID;

        }
        public CDSLCMAcct(System.ComponentModel.IContainer container)
        {
            container.Add(this);
            InitializeComponent();
        }
        public string GetXML()
        {
            string responseXML = "";
            responseXML = "<ACCOUNT>";
            responseXML += "<ACCT_TYPE>" + this.AccntTypeCode + "</ACCT_TYPE>";
            responseXML += "<ACCOUNT_GROUP>" + this.mGroup + "</ACCOUNT_GROUP>";
            responseXML += "<ACCT_ID>" + this.mAcctID + "</ACCT_ID>";
            responseXML += "<ACCT_SUBTYPE >" + this.mAccntSubTypeCode + "</ACCT_SUBTYPE>";
            responseXML += "<PRODUCT_CODE>" + this.mProductCode + "</PRODUCT_CODE>";
            responseXML += "<BILL_SCHEME>" + this.mBillRateCode + "</BILL_SCHEME>";
            responseXML += "<BRANCH>" + this.mBranchCode + "</BRANCH>";
            responseXML += "<FAX_INDEMNITY>" + this.mFaxIndemnity + "</FAX_INDEMNITY>";
            responseXML += "<FIRST_HOLDER>" + this.mHolder.getXML() + "</FIRST_HOLDER>";
            responseXML += "<SEC_HOLDER>" + this.mSecondHolder.getXML() + "</SEC_HOLDER>";
            responseXML += "<TRD_HOLDER>" + this.mThirdHolder.getXML() + "</TRD_HOLDER>";
            responseXML += "<POA>" + this.POAholder.getHolderXML() + "</POA>";
            responseXML += "</ACCOUNT>";
            return (responseXML);
        }
        private string getChargesBnkName(string chargeBankId)
        {
            string query = "";
            string bankName = "";
            query = "SELECT TOP 1 BANK_NAME FROM  BANK_MASTER BM join BANK_BRANCH_MASTER BBM on BM.BANK_CODE  = BBM.BANK_CODE"
                + " AND  BRANCH_CODE  = '" + chargeBankId + "'";
            SqlCommand oComm = new SqlCommand();
            try
            {
                oComm.CommandText = query;
                oComm.Connection = this.mConnSys;
                if (oComm.ExecuteScalar() != System.DBNull.Value)
                    bankName = oComm.ExecuteScalar().ToString();
                else
                {
                    bankName = "";
                    throw new ApplicationException("No Bank Name exists for id " + chargeBankId);
                }
                return bankName;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return "";
            }
        }
        private string getChargesBnkBranchName(string chargeBankId)
        {
            string query = "";
            string bankName = "";
            query = "SELECT TOP 1 BRANCH_NAME FROM  BANK_BRANCH_MASTER  WHERE BRANCH_CODE = '" + chargeBankId + "'";
            SqlCommand oComm = new SqlCommand();
            try
            {
                oComm.CommandText = query;
                oComm.Connection = this.mConnSys;
                if (oComm.ExecuteScalar() != System.DBNull.Value)
                    bankName = oComm.ExecuteScalar().ToString();
                else
                {
                    bankName = "";
                    throw new ApplicationException("No Bank Name exists for id " + chargeBankId);
                }
                return bankName;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return "";
            }
        }

        #region Component Designer generated code
        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            components = new System.ComponentModel.Container();
        }
        #endregion
        public bool LoadDetailsNew()
        {
            CDSL.Beneficiary Holder = new Beneficiary();
            CDSL.Beneficiary SecondHolder = new Beneficiary();
            CDSL.Beneficiary ThirdHolder = new Beneficiary();
            CDSL.PaymentDetails oPaymentDetails = new PaymentDetails();

            CDSL.BankAccount ChargesBank = new BankAccount();
            CDSL.BankAccount DivBank = new BankAccount();
            CDSL.BankAccount Bank = new BankAccount();
            CDSL.POAHolder oPOAHolder = new POAHolder();

            CDSL.ContactInfo HolderAddress = new ContactInfo();
            CDSL.ContactInfo SecHolderAddress = new ContactInfo();
            CDSL.ContactInfo TrdHolderAddress = new ContactInfo();
            CDSL.ContactInfo GuardianAddress = new ContactInfo();
            CDSL.ContactInfo ForeignAddress = new ContactInfo();
            CDSL.ContactInfo LocalAddress = new ContactInfo();
            CDSL.ContactInfo POAHolderAddress = new ContactInfo();

            //Assign address to component 			
            Holder.Address = HolderAddress;
            Holder.ForeignAddress = ForeignAddress;
            Holder.LocalAddress = LocalAddress;
            SecondHolder.Address = SecHolderAddress;
            ThirdHolder.Address = TrdHolderAddress;
            oPOAHolder.Address = POAHolderAddress;

            // Assign Banks to holder 
            Holder.ChargeBankAccnt = ChargesBank;
            Holder.DividentBankAccnt = DivBank;
            Holder.Bank = Bank;

            // Assign components to class values 
            this.Holder = Holder;
            this.SecondHolder = SecondHolder;
            this.ThirdHolder = ThirdHolder;
            this.POAholder = oPOAHolder;
            try
            {
                #region load from TMP_BO_CLIENT_MASTER
                string bo_client_query = "";
                bo_client_query = "SELECT * FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.mAcctID + "'";
                SqlDataReader oReader = null;
                SqlCommand oComm = new SqlCommand();
                try
                {
                    oComm.CommandText = bo_client_query;
                    oComm.Connection = this.mConnCdsl;
                    oReader = oComm.ExecuteReader();
                    if (oReader.Read())
                    {
                        this.mAcctID = oReader["ACCT_ID"].ToString();
                        this.mClientId = (oReader["CLIENT_ID"] == System.DBNull.Value) ? -1 : System.Decimal.Parse(oReader["CLIENT_ID"].ToString());

                        this.mBranchCode = oReader["BRANCH_CODE"].ToString();
                        this.mProductCode = (oReader["PRODUCT_CODE"] == System.DBNull.Value ? -1 : System.Int32.Parse(oReader["PRODUCT_CODE"].ToString()));
                        this.mApplicationNumber = (oReader["APP_REF_NO"] == System.DBNull.Value) ? "" : oReader["APP_REF_NO"].ToString();
                        this.mStatementFrequncy = oReader["STATEMENT_CYCLE"].ToString();
                        Holder.FirstName = oReader["FIRST_HLDR_FIRSTNAME"].ToString();
                        Holder.MiddleName = oReader["FIRST_HLDR_MIDDLENAME"].ToString();

                        if (oReader["BENEFICIARY_STATUS_CODE"] != DBNull.Value)
                        {
                            this.mBeneficaryStatusCode = Int32.Parse(oReader["BENEFICIARY_STATUS_CODE"].ToString());
                            this.AcOpenDate = DateTime.Parse(oReader["AC_OPEN_DATE"].ToString());
                            if (oReader["AC_CLOSE_DATE"] != DBNull.Value)
                                this.AcCloseDate = DateTime.Parse(oReader["AC_CLOSE_DATE"].ToString());
                            else
                                this.AcCloseDate = DateTime.MinValue;
                        }

                        Holder.CCCH = (oReader["CC_ID"] != System.DBNull.Value) ? System.Int32.Parse(oReader["CC_ID"].ToString()) : -1;
                        Holder.CMID = oReader["CM_ID"].ToString();
                        Holder.StockExchange = (oReader["STOCK_EXCHANGE"] != System.DBNull.Value) ? System.Int32.Parse(oReader["STOCK_EXCHANGE"].ToString()) : -1;

                        Holder.LastName = oReader["FIRST_HLDR_LASTNAME"].ToString();
                        Holder.Title = oReader["FIRST_HLDR_TITLE"].ToString();
                        Holder.Suffix = oReader["FIRST_HLDR_SUFFIX"].ToString();

                        if (oReader["DOB"] != System.DBNull.Value)
                            Holder.DOB = DateTime.Parse(oReader["DOB"].ToString(), format);
                        else
                            Holder.DOB = DateTime.MinValue;

                        /// Statement Cycle 
                        ///GROUP_CODE,LAST_MODIFIED_ON,AUTHORISED_BY,AUTHORISED_ON, 
                        if (oReader["DOB"] != System.DBNull.Value)
                            Holder.DOB = DateTime.Parse(oReader["DOB"].ToString(), format);
                        else
                            Holder.DOB = DateTime.MinValue;
                        this.mCategoryCode = oReader["CATEGORY_CODE"].ToString();
                        ///this.mBeneficiaryStatus 
                        this.mAccntTypeCode = (oReader["ACCT_TYPE_CODE"] == System.DBNull.Value ? -1 : System.Int32.Parse(oReader["ACCT_TYPE_CODE"].ToString()));
                        this.mAccntSubTypeCode = (oReader["ACCT_SUBTYPE_CODE"] == System.DBNull.Value ? -1 : System.Int32.Parse(oReader["ACCT_SUBTYPE_CODE"].ToString()));
                        this.mStatusCode = (oReader["STATUS_CODE"] == System.DBNull.Value) ? -1 : System.Int32.Parse(oReader["STATUS_CODE"].ToString());
                        this.mCreditWithoutCnfm = (oReader["PURCH_CONFIRM_WAIVER"].ToString() == "Y") ? true : false;
                        this.mGroup = (oReader["GROUP_CODE"] != System.DBNull.Value) ? oReader["GROUP_CODE"].ToString() : "";
                        this.mBillRateCode = (oReader["BILL_RATE_CODE"] != System.DBNull.Value) ? oReader["BILL_RATE_CODE"].ToString() : "";
                        this.Holder.TradingID = (oReader["TRADING_ID"] != System.DBNull.Value) ? oReader["TRADING_ID"].ToString() : "";
                        this.mDocumentRecieved = (oReader["DOC_RCVD"] != System.DBNull.Value) ? System.Int32.Parse(oReader["DOC_RCVD"].ToString()) : 0;
                        ///this.mRemark=(oReader["REMARKS"]!=System.DBNull.Value)?oReader["REMARKS"].ToString():""; 					
                        ///this.mStatusCode		
                        this.mLastModifiedOn =
                            (oReader["LAST_MODIFIED_ON"] == System.DBNull.Value) ? System.DateTime.MinValue : DateTime.Parse(oReader["LAST_MODIFIED_ON"].ToString(), format);
                    }
                    oReader.Close();
                    oComm.Dispose();
                }
                catch (Exception ex)
                {
                    oReader.Close();
                    oComm.Dispose();
                    this.mLastError = ex.Message;
                    return (false);
                }
                #endregion
                #region load from  ACCTS_GROUPS
                bo_client_query = "SELECT COUNT(*) FROM ACCTS_GROUPS WHERE GROUP_HEAD  = '" + this.mAcctID + "'";
                oComm = new SqlCommand();
                try
                {
                    oComm.CommandText = bo_client_query;
                    oComm.Connection = this.mConnCdsl;
                    if (oComm.ExecuteScalar().ToString() == "0")
                        IsGroupHead = false;
                    else
                        IsGroupHead = true;

                    oComm.Dispose();
                }
                catch (Exception ex)
                {
                    oComm.Dispose();

                    this.mLastError = ex.Message;
                    return (false);
                }
                #endregion
                #region load from TMP_BO_CLIENT_MASTER_OTHER_DETAILS			
                // bo client master other details 
                SqlCommand oComm3 = new SqlCommand();
                string otherDetails = "";
                otherDetails = "SELECT * 	"
                    + " FROM TMP_BO_CLIENT_MASTER_OTHER_DETAILS WHERE ACCT_ID = '" + this.mAcctID + "'";
                try
                {

                    oComm3.CommandText = otherDetails;
                    oComm3.Connection = this.mConnCdsl;
                    oReader = oComm3.ExecuteReader();
                    if (oReader.Read())
                    {

                        this.mFaxIndemnity = (oReader["FAX_INDEMNITY"].ToString() == "Y") ? true : false;
                        Holder.FthrHsbndName = oReader["FIRST_HLDR_FATHER_HUS_NAME"].ToString();
                        Holder.Address.PhoneInd = oReader["FIRST_HLDR_PHONE_IND"].ToString();
                        Holder.Address.Phone = oReader["FIRST_HLDR_PHONE_NO"].ToString();
                        Holder.Address.AltPhoneInd = oReader["FIRST_HLDR_ALTPHONE_IND"].ToString();
                        Holder.Address.AltPhone = oReader["FIRST_HLDR_ALTPHONE_NO"].ToString();
                        Holder.PAN = oReader["FIRST_HLD_PAN"].ToString();
                        Holder.SEBIRegistration = oReader["SEBI_REG_NO"].ToString();
                        Holder.SecurityAccessCode = (oReader["SECURITY_ACCESS_CODE"] == System.DBNull.Value) ? -1 : System.Int32.Parse(oReader["SECURITY_ACCESS_CODE"].ToString());
                        Holder.ITCircleWardDistrict = oReader["FIRST_HLDR_IT_CIRCLE"].ToString();
                        Holder.Address.email = oReader["FIRST_HLDR_EMAIL_ID"].ToString();
                        Holder.Occupation = oReader["OCCUPATION"].ToString();

                        SecondHolder.FirstName = oReader["SEC_HLDR_FIRST_NAME"].ToString();
                        SecondHolder.MiddleName = oReader["SEC_HLDR_MIDDLE_NAME"].ToString();
                        SecondHolder.LastName = oReader["SEC_HLDR_LAST_NAME"].ToString();
                        SecondHolder.Title = oReader["SEC_HLDR_TITLE"].ToString();
                        SecondHolder.Suffix = oReader["SEC_HLDR_SUFFIX"].ToString();
                        SecondHolder.FthrHsbndName = oReader["SEC_HLDR_FATHER_HUS_NAME"].ToString();
                        SecondHolder.PAN = oReader["SEC_HLDR_PAN"].ToString();
                        SecondHolder.ITCircleWardDistrict = oReader["SEC_HLDR_IT_CIRCLE"].ToString();

                        ThirdHolder.FirstName = oReader["THIRD_HLDR_FIRST_NAME"].ToString();
                        ThirdHolder.MiddleName = oReader["THIRD_HLDR_MIDDLE_NAME"].ToString();
                        ThirdHolder.LastName = oReader["THIRD_HLDR_LAST_NAME"].ToString();
                        ThirdHolder.Title = oReader["THIRD_HLDR_TITLE"].ToString();
                        ThirdHolder.Suffix = oReader["THIRD_HLDR_SUFFIX"].ToString();
                        ThirdHolder.FthrHsbndName = oReader["THIRD_HLDR_FATHERS_HUS_NAME"].ToString();
                        ThirdHolder.PAN = oReader["THIRD_HLDR_PAN"].ToString();
                        ThirdHolder.ITCircleWardDistrict = oReader["THIRD_HLDR_IT_CIRCLE"].ToString();

                        //divident bank
                        Holder.DividentBankAccnt.ECS = (oReader["ECS_MANDATE"].ToString().Trim() == "Y");
                        Holder.DividentBankAccnt.AccountType = oReader["DIV_BANK_AC_TYPE"].ToString().Trim();
                        Holder.DividentBankAccnt.BankCode = oReader["DIV_BANK_CODE"].ToString().Trim();
                        Holder.DividentBankAccnt.AccountNumber = oReader["DIV_BANK_ACNO"].ToString().Trim();
                        Holder.DividentBankAccnt.Currency = oReader["DIV_BANK_CURRENCY"].ToString().Trim();

                        ///Holder.AnnualIncomeCode=
                        ///	(oReader["ANNUAL_INCOME_CODE"]==System.DBNull.Value)?-1:System.Int32.Parse(oReader["ANNUAL_INCOME_CODE"].ToString()); 					
                        ///Holder.Nationality=oReader["NATIONALITY_CODE"].ToString(); 
                        // Bank
                        Holder.Bank.BankCode = (oReader["BANK_CODE"] != System.DBNull.Value) ? oReader["BANK_CODE"].ToString() : "";
                        Holder.Bank.AccountType = (oReader["BANK_AC_TYPE"] != System.DBNull.Value) ? oReader["BANK_AC_TYPE"].ToString() : "";
                        Holder.Bank.AccountNumber = (oReader["BANK_ACNO"] != System.DBNull.Value) ? oReader["BANK_ACNO"].ToString() : "";
                        Holder.Bank.Currency = (oReader["BANK_CURRENCY"] != System.DBNull.Value) ? oReader["BANK_CURRENCY"].ToString() : "";

                        Holder.TDS = oReader["TAX_DEDUCT_CODE"].ToString();
                        Holder.PAN = oReader["FIRST_HLD_PAN"].ToString();
                        Holder.ITCircleWardDistrict =
                            oReader["FIRST_HLDR_IT_CIRCLE"].ToString();
                        Holder.RBIRefNumber = oReader["RBI_REFNO"].ToString();
                        Holder.RBIApprovalDate =
                            (oReader["RBI_APPROV_DATE"] == System.DBNull.Value) ? System.DateTime.MinValue : DateTime.Parse(oReader["RBI_APPROV_DATE"].ToString(), format);
                        Holder.ChargeBankAccnt.AccountNumber = oReader["CHARGE_BANK_ACCT_NO"].ToString();
                        Holder.ChargeBankAccnt.AccountType = oReader["CHARGE_BANK_ACCT_TYPE_CODE"].ToString();
                        Holder.ChargeBankAccnt.BranchCode = oReader["CHARGE_BANK_BRANCH_CODE"].ToString();
                        //Holder.ChargeBankAccnt.BankCode= oReader["CHARGE_BANK_BRANCH_CODE"].ToString(); 
                        Holder.ChargeBankAccnt.MICR = oReader["CHARGE_BANK_MICR"].ToString();
                        //
                        Holder.SMS_FLAG = oReader["SMS_FLAG"].ToString().Trim();
                        this.mIPVPerformed = oReader["IPV_PERFORMED"].ToString();
                        this.mIPVType = oReader["IPV_TYPE"].ToString();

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

                        this.mPMLAStaffAccount = oReader["PMLA_IS_STAFF"].ToString();
                        this.mPMLAHouseAccount = oReader["PMLA_IS_HOUSE_ACCT"].ToString();
                        this.mPMLAAcctWithSuspBackground = oReader["PMLA_IS_SUSP_BACKGROUND"].ToString();
                        this.mPMLACircularTradingAccts = oReader["PMLA_IS_CIRCULAR_TRADING"].ToString();
                        this.mPMLAEstabishedBussEntitiesAccts = oReader["PMLA_IS_SIMILAR_CLOSE_NAME"].ToString();
                        this.mPMLAOtherAccts = oReader["PMLA_IS_OTHER"].ToString();
                        this.mPMLARemarks = oReader["PMLA_REMARKS"].ToString();
                        this.sIFSC = oReader["IFSC"].ToString();

                        if (oReader["LANGUAGE_CODE"] != System.DBNull.Value)
                            this.LanguageCode = System.Int32.Parse(oReader["LANGUAGE_CODE"].ToString());

                        if (oReader["EDUCATION_DEGREE"] != System.DBNull.Value && oReader["EDUCATION_DEGREE"].ToString() != "" && oReader["EDUCATION_DEGREE"].ToString() != "    ")
                            this.EducationCode = System.Int32.Parse(oReader["EDUCATION_DEGREE"].ToString());

                        if (oReader["SETT_PLANNING_FLAG"] != System.DBNull.Value)
                            this.BoSettlementFlag = oReader["SETT_PLANNING_FLAG"].ToString();

                        if (oReader["FRANCHISE_CODE"] != System.DBNull.Value)
                            this.FranchiseCode = oReader["FRANCHISE_CODE"].ToString();

                        this.BSDA = Convert.ToString(oReader["BSDA_FLAG"]);
                        this.RGESS = Convert.ToString(oReader["RGESS_FLAG"]);
                        this.AnnualReportFlag = Convert.ToString(oReader["ANNUAL_REPORT_FLAG"]);
                        this.PledgeSIFlag = Convert.ToString(oReader["PLEDGE_SI_FLAG"]);
                        this.EmailRTA = Convert.ToString(oReader["EMAIL_DOWNLOAD_TO_RTA"]);
                        if (oReader["DATE_OF_RECEIPT"] != DBNull.Value)
                        {
                            this.DATE_OF_RECEIPT = DateTime.Parse(oReader["DATE_OF_RECEIPT"].ToString(), format);
                        }
                        else
                        {
                            this.DATE_OF_RECEIPT = DateTime.MinValue;
                        }
                        this.CUSTODIAN_EMAIL = Convert.ToString(oReader["CUSTODIAN_EMAIL"]);
                    }
                    oComm3.Dispose();
                    oReader.Close();
                    oReader = null;
                    //CHARGE BANK DETAILS , NAME 					
                    string branchName = getChargesBnkBranchName(Holder.ChargeBankAccnt.BranchCode);
                    Holder.ChargeBankAccnt.BranchName = branchName;
                    string bankName = getChargesBnkName(Holder.ChargeBankAccnt.BranchCode);
                    //bankName = (bankName.Trim()=="" )?this.mLastError:bankName ;
                    Holder.ChargeBankAccnt.BankName = bankName;

                }
                catch (Exception ex)
                {
                    this.mLastError = ex.Message;
                    oComm3.Dispose();
                    oReader.Close();
                    return (false);
                }
                #endregion
                #region load from TMP_CLIENT_ADDRESS_MASTER ,FOR HOLDER DETAILS PURPOSE CODE #1				
                SqlCommand oComm2 = new SqlCommand();
                string crrspndncQuery = "";
                crrspndncQuery = "SELECT * FROM TMP_CLIENT_ADDRESS_MASTER "
                    + " WHERE ACCT_ID = '" + this.mAcctID + "' AND PURPOSE_CODE = 1";
                //(int)CDSL.PURPOSE_CODE.PERMANENT_ADDRESS_INFORMATION ;					
                try
                {
                    oComm2.CommandText = crrspndncQuery;
                    oComm2.Connection = this.mConnCdsl;
                    oReader = oComm2.ExecuteReader();
                    while (oReader.Read())
                    {
                        /*CONTACT_PERSON***
						 ADDRESS_1,	ADDRESS_2,ADDRESS_3,ADDRESS_4**
						PIN,EMAIL_ID,PHONE,	FAX*/
                        Holder.Address.Address1 =
                            (oReader["ADDRESS_1"] == System.DBNull.Value) ? "" : oReader["ADDRESS_1"].ToString();
                        Holder.Address.Address2 =
                            (oReader["ADDRESS_2"] == System.DBNull.Value) ? "" : oReader["ADDRESS_2"].ToString();
                        Holder.Address.Address3 =
                            (oReader["ADDRESS_3"] == System.DBNull.Value) ? "" : oReader["ADDRESS_3"].ToString();
                        Holder.Address.City =
                            (oReader["CITY"] == System.DBNull.Value) ? "" : oReader["CITY"].ToString();
                        Holder.Address.State =
                            (oReader["STATE"] == System.DBNull.Value) ? "" : oReader["STATE"].ToString();
                        Holder.Address.PhoneInd =
                            (oReader["PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["PHONE_INDICATOR"].ToString();
                        Holder.Address.AltPhoneInd =
                            (oReader["ALT_PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_INDICATOR"].ToString();
                        Holder.Address.AltPhone =
                            (oReader["ALT_PHONE_NO"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_NO"].ToString();
                        Holder.Address.AddPhone =
                            (oReader["ADD_PHONE_NO"] == System.DBNull.Value) ? "" : oReader["ADD_PHONE_NO"].ToString().Trim();
                        Holder.Address.Country =
                            (oReader["COUNTRY"] == System.DBNull.Value) ? "" : oReader["COUNTRY"].ToString();



                        Holder.Address.PIN =
                            (oReader["ZIP"] == System.DBNull.Value) ? "" : oReader["ZIP"].ToString();
                        Holder.Address.Phone =
                            (oReader["PHONE"] == System.DBNull.Value) ? "" : oReader["PHONE"].ToString();
                        Holder.Address.Fax =
                            oReader["FAX"] == System.DBNull.Value ? "" : oReader["FAX"].ToString();
                        //Holder.Address.email=
                        //	oReader["EMAIL_ID"]==System.DBNull.Value?"":oReader["EMAIL_ID"].ToString();
                        this.AadharIdFirstHolder = Convert.ToString(oReader["UNIQUE_IDENTIFICATION_NUMBER"]);
                        this.GSTINNo = Convert.ToString(oReader["GSTIN_NO"]);
                        this.KYCRefNo = Convert.ToString(oReader["HOLDER_KYC_REF_NO"]);

                        Holder.Address.PriMobileISD =
                          oReader["PRI_MOB_ISDCODE"] == System.DBNull.Value ? "" : oReader["PRI_MOB_ISDCODE"].ToString().Trim();

                        Holder.Address.SecPhoneISD =
                           oReader["SEC_ISDCODE"] == System.DBNull.Value ? "" : oReader["SEC_ISDCODE"].ToString().Trim();
                        
                        Holder.Address.CitySeqNo =
                        (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                        Holder.Address.StateISOCode =
                        (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();
                        Holder.Address.CountryCodeISO =
                        oReader["COUNTRY_CODE"] == System.DBNull.Value ? "" : oReader["COUNTRY_CODE"].ToString().Trim();
                    }
                    oReader.Close();
                    oComm2.Dispose();
                }
                catch (Exception ex)
                {
                    oReader.Close();
                    oComm2.Dispose();
                    this.mLastError = ex.Message;
                    return (false);
                }
                #endregion
                //Added on 31-10   11111
                //reason: since correspondace details are stored as purpose code 12, adding this block to retrieve data fom database.
                #region load from TMP_CLIENT_ADDRESS_MASTER ,FOR HOLDER DETAILS PURPOSE CODE #12				
                SqlCommand oCom = new SqlCommand();
                //string crrspndncQuery = "";
                string strQry = "";
                strQry = "SELECT * FROM TMP_CLIENT_ADDRESS_MASTER "
                    + " WHERE ACCT_ID = '" + this.mAcctID + "' AND PURPOSE_CODE = 12";
                //(int)CDSL.PURPOSE_CODE.PERMANENT_ADDRESS_INFORMATION ;					
                try
                {
                    oCom.CommandText = strQry;
                    oCom.Connection = this.mConnCdsl;
                    oReader = oCom.ExecuteReader();
                    while (oReader.Read())
                    {
                        Holder.CrrpAddress.ContactPerson = (oReader["FIRSTNAME"] == System.DBNull.Value) ? "" : oReader["FIRSTNAME"].ToString();
                        Holder.CrrpAddress.Address1 = (oReader["ADDRESS_1"] == System.DBNull.Value) ? "" : oReader["ADDRESS_1"].ToString();
                        Holder.CrrpAddress.Address2 = (oReader["ADDRESS_2"] == System.DBNull.Value) ? "" : oReader["ADDRESS_2"].ToString();
                        Holder.CrrpAddress.Address3 = (oReader["CITY"] == System.DBNull.Value) ? "" : oReader["CITY"].ToString();
                        Holder.CrrpAddress.Address4 = (oReader["STATE"] == System.DBNull.Value) ? "" : oReader["STATE"].ToString();
                        Holder.CrrpAddress.Country = (oReader["COUNTRY"] == System.DBNull.Value) ? "" : oReader["COUNTRY"].ToString();
                        Holder.CrrpAddress.PIN = (oReader["ZIP"] == System.DBNull.Value) ? "" : oReader["ZIP"].ToString();
                        Holder.CrrpAddress.email = (oReader["EMAIL_ID"] == System.DBNull.Value) ? "" : oReader["EMAIL_ID"].ToString();
                        Holder.CrrpAddress.Phone = (oReader["PHONE"] == System.DBNull.Value) ? "" : oReader["PHONE"].ToString();
                        Holder.CrrpAddress.Fax = (oReader["FAX"] == System.DBNull.Value) ? "" : oReader["FAX"].ToString();

                        Holder.CrrpAddress.CitySeqNo =
                       (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                        Holder.CrrpAddress.StateISOCode =
                        (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();
                        Holder.CrrpAddress.CountryCodeISO =
                        oReader["COUNTRY_CODE"] == System.DBNull.Value ? "" : oReader["COUNTRY_CODE"].ToString().Trim();
                        /*
						/*CONTACT_PERSON***
						 ADDRESS_1,	ADDRESS_2,ADDRESS_3,ADDRESS_4**
						//PIN,EMAIL_ID,PHONE,	FAX/					 
						Holder.Address.Address1=
							(oReader["ADDRESS_1"]==System.DBNull.Value)?"":oReader["ADDRESS_1"].ToString();
						Holder.Address.Address2=
							(oReader["ADDRESS_2"]==System.DBNull.Value)?"":oReader["ADDRESS_2"].ToString();
						Holder.Address.Address3=
							(oReader["ADDRESS_3"]==System.DBNull.Value)?"":oReader["ADDRESS_3"].ToString();					
						Holder.Address.City=
							(oReader["CITY"]==System.DBNull.Value)?"":oReader["CITY"].ToString(); 
						Holder.Address.State=
							(oReader["STATE"]==System.DBNull.Value)?"":oReader["STATE"].ToString();            
						Holder.Address.PhoneInd=
							(oReader["PHONE_INDICATOR"]==System.DBNull.Value)?"":oReader["PHONE_INDICATOR"].ToString(); 
						Holder.Address.AltPhoneInd=
							(oReader["ALT_PHONE_INDICATOR"]==System.DBNull.Value)?"":oReader["ALT_PHONE_INDICATOR"].ToString();  
						Holder.Address.AltPhone=
							(oReader["ALT_PHONE_NO"]==System.DBNull.Value)?"":oReader["ALT_PHONE_NO"].ToString();
						Holder.Address.Country=
							(oReader["COUNTRY"]==System.DBNull.Value)?"":oReader["COUNTRY"].ToString(); 		
									


						Holder.Address.PIN=
							(oReader["ZIP"]==System.DBNull.Value)?"":oReader["ZIP"].ToString();				
						Holder.Address.Phone=
							(oReader["PHONE"]==System.DBNull.Value)?"":oReader["PHONE"].ToString();
						Holder.Address.Fax=
							oReader["FAX"]==System.DBNull.Value?"":oReader["FAX"].ToString();
						Holder.Address.email=
							oReader["EMAIL_ID"]==System.DBNull.Value?"":oReader["EMAIL_ID"].ToString();
						*/
                    }
                    oReader.Close();
                    oCom.Dispose();
                }
                catch (Exception ex)
                {
                    oReader.Close();
                    oCom.Dispose();
                    this.mLastError = ex.Message;
                    return (false);
                }
                #endregion
                /*
				#region load from ACCT_CORRESPONDANCE_DETAILS 
				string sQy="";
				SqlCommand oCom = new SqlCommand();								
				sQy = "SELECT * FROM ACCT_CORRESPONDANCE_DETAILS WHERE ACCT_ID = '"+ this.mAcctID +"'";					
				try 
				{
					oCom.CommandText=sQy;
					oCom.Connection=this.mConnCdsl;
					oReader=oCom.ExecuteReader();
					while( oReader.Read())
					{ 						
						Holder.CrrpAddress.ContactPerson =(oReader["CONTACT_PERSON"]==System.DBNull.Value)?"":oReader["CONTACT_PERSON"].ToString();				
						Holder.CrrpAddress.Address1=(oReader["ADDRESS_1"]==System.DBNull.Value)?"":oReader["ADDRESS_1"].ToString();							
						Holder.CrrpAddress.Address2=(oReader["ADDRESS_2"]==System.DBNull.Value)?"":oReader["ADDRESS_2"].ToString();							
						Holder.CrrpAddress.Address3=(oReader["ADDRESS_3"]==System.DBNull.Value)?"":oReader["ADDRESS_3"].ToString();							
						Holder.CrrpAddress.Address4=(oReader["ADDRESS_4"]==System.DBNull.Value)?"":oReader["ADDRESS_4"].ToString();							
						Holder.CrrpAddress.PIN =(oReader["PIN"]==System.DBNull.Value)?"":oReader["PIN"].ToString();							
						Holder.CrrpAddress.email=(oReader["EMAIL_ID"]==System.DBNull.Value)?"":oReader["EMAIL_ID"].ToString();							
						Holder.CrrpAddress.Phone=(oReader["PHONE"]==System.DBNull.Value)?"":oReader["PHONE"].ToString();							
						Holder.CrrpAddress.Fax=(oReader["FAX"]==System.DBNull.Value)?"":oReader["FAX"].ToString();													
					}
					oReader.Close ();
					oCom.Dispose();
				}			
				catch (Exception ex)
				{
					oReader.Close(); 
					oCom.Dispose();
					this.mLastError=ex.Message;
					return(false );
				}					
				#endregion 				
	*/
                #region load from PAYMENT_DETAILS 

                //payment details 
                SqlCommand oCommPaymentDetails = new SqlCommand();
                string strPaymentDetails = "";
                try
                {
                    strPaymentDetails = "SELECT "
                        + " ACCT_ID ,MEMBERSHIP_FEES,MEMBER_RECEIPT_NUMBER,"
                        + "DEPOSIT_AMOUNT,DEPOSIT_RECEIPT_NUMBER,"
                        + "CASH_CHEQUE_FLAG,CASH_VALUE,CHEQUE_NUMBER,CHEQUE_VALUE,"
                        + "BANK_NAME FROM ACCT_PAY_DETAILS "
                        + "WHERE ACCT_ID = '" + this.mAcctID + "'";

                    oCommPaymentDetails.CommandText = strPaymentDetails;
                    oCommPaymentDetails.Connection = this.mConnCdsl;
                    oReader = oCommPaymentDetails.ExecuteReader();
                    while (oReader.Read())
                    {
                        /*MEMBERSHIP_FEES,MEMBER_RECEIPT_NUMBER
						DEPOSIT_AMOUNT,DEPOSIT_RECEIPT_NUMBER
						CASH_CHEQUE_FLAG,CASH_VALUE,CHEQUE_NUMBER
						CHEQUE_VALUE,BANK_NAME	*/
                        oPaymentDetails.MemberShipFees = System.Decimal.Parse(oReader["MEMBERSHIP_FEES"].ToString());
                        oPaymentDetails.ReciptNumber = oReader["MEMBER_RECEIPT_NUMBER"].ToString();
                        oPaymentDetails.DepositAmount = System.Decimal.Parse(oReader["DEPOSIT_AMOUNT"].ToString());
                        oPaymentDetails.DepositRcptNo = oReader["DEPOSIT_RECEIPT_NUMBER"].ToString();
                        oPaymentDetails.CashAmount = System.Decimal.Parse(oReader["CASH_VALUE"].ToString());
                        oPaymentDetails.ChequeNo = oReader["CHEQUE_NUMBER"].ToString();
                        oPaymentDetails.ChequeAmount = System.Decimal.Parse(oReader["CHEQUE_VALUE"].ToString());
                        oPaymentDetails.BankName = oReader["BANK_NAME"].ToString();
                        oPaymentDetails.PaymentMode = oReader["CASH_CHEQUE_FLAG"].ToString();
                    }
                    this.mPaymentDetails = oPaymentDetails;
                    oCommPaymentDetails.Dispose();
                    oReader.Close();
                }
                catch (Exception ex)
                {
                    this.mLastError = ex.Message;
                    return (false);
                }
                #endregion

                #region load from TMP_POA_MASTER AND TMP_CLIENT_ADDRESS_MASTER
                try
                {
                    string strDetails = "";
                    strDetails = "SELECT * FROM TMP_POA_MASTER "
                        + " WHERE ACCT_ID = '" + this.mAcctID + "'";
                    System.Data.SqlClient.SqlCommand oCommPOADetails =
                        new SqlCommand();
                    oCommPOADetails.CommandText = strDetails;
                    oCommPOADetails.Connection = this.mConnCdsl;
                    oReader = oCommPOADetails.ExecuteReader();
                    int count = 0;
                    while (oReader.Read())
                    {
                        count += 1;
                        POAholder.Id = oReader["POA_ID"].ToString();
                        //POAholder.SetupDate =
                        //	(oReader["AC_SETUP_DATE"]!= System.DBNull.Value)?DateTime.Parse(oReader["AC_SETUP_DATE"].ToString(),format): System.DateTime.MinValue;
                        POAholder.FirstName = oReader["FIRST_HLDR_FIRSTNAME"].ToString();
                        POAholder.MiddleName = oReader["FIRST_HLDR_MIDDLENAME"].ToString();
                        POAholder.LastName = oReader["FIRST_HLDR_LASTNAME"].ToString();
                        POAholder.Title = oReader["FIRST_HLDR_TITLE"].ToString();
                        POAholder.Suffix = oReader["FIRST_HLDR_SUFFIX"].ToString();
                        //POAholder.AccntOperator=(oReader["POA_OPERATE_FLAG"].ToString()=="Y")?true:false;
                        //POAholder.GpaBpa=oReader["POA_GPA_BPA_FLAG"].ToString();
                        POAholder.EffectiveFrom =
                            (oReader["AC_OPEN_DATE"] != System.DBNull.Value) ? DateTime.Parse(oReader["AC_OPEN_DATE"].ToString(), format) : System.DateTime.MinValue;
                        POAholder.EffectiveTo =
                            (oReader["AC_CLOSE_DATE"] != System.DBNull.Value) ? DateTime.Parse(oReader["AC_CLOSE_DATE"].ToString(), format) : System.DateTime.MinValue;
                        POAholder.Remark = oReader["REMARKS"].ToString();
                    }
                    oCommPOADetails.Dispose();
                    oReader.Close();
                    ///flag to check if nominee details exists 
                    this.HasPOA = (count == 0) ? false : true;
                    strDetails = "SELECT * FROM TMP_CLIENT_ADDRESS_MASTER WHERE ACCT_ID = '"
                        + this.mAcctID + "' AND PURPOSE_CODE = 5";
                    oCommPOADetails.CommandText = strDetails;
                    oCommPOADetails.Connection = this.mConnCdsl;
                    oReader = oCommPOADetails.ExecuteReader();
                    count = 0;
                    while (oReader.Read())
                    {
                        POAholder.FthrHsbndName = oReader["FATHER_HUSBANDS_NAME"].ToString();
                        POAholder.Address.PhoneInd = oReader["PHONE_INDICATOR"].ToString();
                        POAholder.Address.AltPhoneInd = oReader["ALT_PHONE_INDICATOR"].ToString();
                        POAholder.Address.Phone = oReader["PHONE"].ToString();
                        POAholder.Address.AltPhone = oReader["ALT_PHONE_NO"].ToString();
                        POAholder.ITCircleWardDistrict = oReader["IT_CIRCLE"].ToString();
                        POAholder.Address.email = oReader["EMAIL_ID"].ToString();
                        POAholder.Address.Address1 = oReader["ADDRESS_1"].ToString();
                        POAholder.Address.Address2 = oReader["ADDRESS_2"].ToString();
                        POAholder.Address.Address3 = oReader["ADDRESS_3"].ToString();
                        POAholder.Address.City = oReader["CITY"].ToString();
                        POAholder.Address.State = oReader["STATE"].ToString();
                        POAholder.Address.Country = oReader["COUNTRY"].ToString();
                        POAholder.Address.PIN = oReader["ZIP"].ToString();
                        POAholder.Address.Fax = oReader["FAX"].ToString();
                        POAholder.Address.usertext1 =
                            (oReader["USER_TEXT_1"] == System.DBNull.Value) ? "" : oReader["USER_TEXT_1"].ToString();
                        POAholder.Address.usertext2 =
                            (oReader["USER_TEXT_2"] == System.DBNull.Value) ? "" : oReader["USER_TEXT_2"].ToString();
                        POAholder.PAN = oReader["PAN"].ToString();
                        POAholder.Address.usertext3 =
                            (oReader["USER_TEXT_3"] == System.DBNull.Value) ? -1 : System.Int32.Parse(oReader["USER_TEXT_3"].ToString());
                    }
                    oReader.Close();
                }
                catch (Exception ex)
                {
                    this.mLastError = ex.Message;
                    this.HasPOA = false;
                    oReader.Close();
                    return (false);
                }

                #endregion

                // Get values for holder POA details from CDSL_POA_CLIENT_MAPPING.
                #region load from TMP_CDSL_POA_CLIENT_MAPPING 

                try
                {

                    SqlCommand oCommSignatories = new SqlCommand();
                    try
                    {
                        string strSignatoryDetails = "";
                        strSignatoryDetails = "SELECT "
                            + "CPM.ACCT_ID,"
                            + "CPM.POA_ID,"
                            + "CLIENT_ID,"
                            + "EFFECTIVE_FROM_DATE,"
                            + "EFFECTIVE_TO_DATE,"
                            + "HOLDER_INDICATOR,"
                            + "POA_TYPE,"
                            + "CPM.REMARKS "
                            + "FROM TMP_CDSL_POA_CLIENT_MAPPING CPM JOIN POA_MASTER PM ON CAST(PM.POA_ID AS VARCHAR) = CPM.POA_ID WHERE  PM.BENEFICIARY_STATUS_CODE = 1 AND CPM.ACCT_ID = '" + this.AcctID + "'";

                        oCommSignatories.CommandText = strSignatoryDetails;
                        oCommSignatories.Connection = this.mConnCdsl;
                        oReader = oCommSignatories.ExecuteReader();

                        while (oReader.Read())
                        {

                            POAHolderDetails oPOAHolderDtls = new POAHolderDetails();

                            if (oReader["ACCT_ID"] != System.DBNull.Value)
                            {
                                oPOAHolderDtls.AcctId = (oReader["ACCT_ID"].ToString());
                            }

                            if (oReader["POA_ID"] != System.DBNull.Value)
                                oPOAHolderDtls.POAId = (oReader["POA_ID"].ToString());

                            if (oReader["CLIENT_ID"] != System.DBNull.Value)
                                oPOAHolderDtls.ClientID = System.Int64.Parse(oReader["CLIENT_ID"].ToString());

                            if (oReader["EFFECTIVE_FROM_DATE"] != System.DBNull.Value)

                                oPOAHolderDtls.EffectiveFrom = DateTime.Parse(oReader["EFFECTIVE_FROM_DATE"].ToString());

                            if (oReader["EFFECTIVE_TO_DATE"] != System.DBNull.Value)

                                oPOAHolderDtls.EffectiveTo = DateTime.Parse(oReader["EFFECTIVE_TO_DATE"].ToString());

                            if (oReader["HOLDER_INDICATOR"] != System.DBNull.Value)
                                oPOAHolderDtls.HolderIndicator = (oReader["HOLDER_INDICATOR"].ToString());

                            if (oReader["POA_TYPE"] != System.DBNull.Value)
                                oPOAHolderDtls.GpaBpa = (oReader["POA_TYPE"].ToString());

                            if (oReader["REMARKS"] != System.DBNull.Value)
                                oPOAHolderDtls.Remarks = (oReader["REMARKS"].ToString());

                            this.mSignatories.Add(oPOAHolderDtls);
                        }
                        oCommSignatories.Dispose();
                        oReader.Close();
                    }
                    catch (Exception ex)
                    {
                        this.mLastError = ex.Message;
                        return (false);
                    }
                }
                catch (Exception ex)
                {
                    this.mLastError = ex.Message;
                    this.HasPOA = false;
                    oReader.Close();
                    return (false);
                }

                #endregion

                #region load from TMP_SIGNATORY_DETAILS 
                // signatory details 
                SqlCommand oCommClientSign = new SqlCommand();

                try
                {
                    string strSignatoryDetails = "";
                    strSignatoryDetails = "SELECT "
                        + "CLIENT_ID,"
                        + "SIGNATORY_NO,"
                        + "SIGNATORY_INDICATOR,"
                        + "SIGNATORY_NAME,"
                         + "REFERENCE,"
                        + "UNIQUE_IDENTIFICATION_NUMBER,"
                        + "IS_AADHAR_VERIFIED"
                        + " FROM TMP_SIGNATORY_DETAILS WHERE ACCT_ID = '" + this.AcctID + "'";

                    oCommClientSign.CommandText = strSignatoryDetails;
                    oCommClientSign.Connection = this.mConnCdsl;
                    oReader = oCommClientSign.ExecuteReader();

                    while (oReader.Read())
                    {
                        ClientSignatory oSignatory = new ClientSignatory();
                        if (oReader["CLIENT_ID"] != System.DBNull.Value)
                        {
                            oSignatory.ClientID = System.Int64.Parse(oReader["CLIENT_ID"].ToString());
                        }
                        if (oReader["SIGNATORY_NO"] != System.DBNull.Value)
                            oSignatory.Number = System.Int32.Parse(oReader["SIGNATORY_NO"].ToString());
                        if (oReader["SIGNATORY_INDICATOR"] != System.DBNull.Value)
                            oSignatory.Indicator = System.Int32.Parse(oReader["SIGNATORY_INDICATOR"].ToString());
                        oSignatory.Name = oReader["SIGNATORY_NAME"].ToString();
                        oSignatory.Reference = oReader["REFERENCE"].ToString();
                        oSignatory.Aadhar = oReader["UNIQUE_IDENTIFICATION_NUMBER"].ToString();
                        oSignatory.IsAadharVerified = oReader["IS_AADHAR_VERIFIED"].ToString();
                        this.cSignatories.Add(oSignatory);
                    }
                    oCommClientSign.Dispose();
                    oReader.Close();
                }
                catch (Exception ex)
                {
                    this.mLastError = ex.Message;
                    return (false);

                }
                #endregion

                #region load from DPCLIENT_CBSCUSTOMERID_MAP 
                SqlCommand oCommMap = new SqlCommand();
                try
                {
                    oCommMap.CommandText = "SELECT * FROM DPCLIENT_CBSCUSTOMERID_MAP WHERE ACCT_ID = '" + this.AcctID + "'";
                    oCommMap.Connection = this.mConnCdsl;
                    oReader = oCommMap.ExecuteReader();

                    if (oReader.Read())
                    {
                        this.CustIdFirstHolder = Convert.ToString(oReader["FIRST_HOLDER_CUSTID"]);
                    }
                    oCommMap.Dispose();
                    oReader.Close();
                }
                catch (Exception ex)
                {
                    this.mLastError = ex.Message;
                    return (false);

                }
                #endregion

                return (true);
            }
            catch (Exception ex)
            {
                this.mLastError = "[CDSLComponent :" + ex.Message + " ]";
                return (false);
            }

            //				#region load from CHARGES_BANK_DETAILS 
            //				/// charges bank details 
            //				SqlCommand oCommChrgsBnk = new SqlCommand();					
            //				try 
            //				{
            //					string chrgsBnkQuery = "";
            //					chrgsBnkQuery = "SELECT "
            //						+"A.BANK_CODE,BRANCH_CODE,"
            //						+"BANK_NAME,BRANCH_NAME,"
            //						+"ADDRESS1,ADDRESS2,"
            //						+"ADDRESS3,PIN,MICR FROM BANK_BRANCH_MASTER A "
            //						+"JOIN BANK_MASTER B ON A.BANK_CODE = B.BANK_CODE "										
            //						+"WHERE BRANCH_CODE='" + this.Holder.ChargeBankAccnt.BankCode+"'";				
            //					oCommChrgsBnk.CommandText=chrgsBnkQuery;				
            //					oCommChrgsBnk.Connection=this.ConnSys;				
            //					oReader=oCommChrgsBnk.ExecuteReader();					
            //					//				CDSL.BankAccount  =new BankAccount(); 
            //					//				while (oReader.Read())
            //					//				{						
            //					//					BankAccount.BankCode=oReader["BRANCH_CODE"].ToString() ;
            //					//					BankAccount.Name=oReader["BANK_NAME"].ToString() ;
            //					//					BankAccount.Branch=oReader["BRANCH_NAME"].ToString() ;
            //					//					BankAccount.Address1=oReader["ADDRESS1"].ToString() ;
            //					//					BankAccount.Address2=oReader["ADDRESS2"].ToString() ;
            //					//					BankAccount.Address3=oReader["ADDRESS3"].ToString() ;					
            //					//					BankAccount.PIN=oReader["PIN"].ToString() ;
            //					//					BankAccount.MICR=oReader["MICR"].ToString() ;
            //					//				}
            //					oReader.Close ();
            //					oCommChrgsBnk.Dispose();
            //				}			
            //				catch (Exception ex)
            //				{
            //					this.mLastError= ex.Message; 
            //					return(false);
            //				}
            //	#endregion 
            // Load Client signatories.	

        }
        public bool UpdateCancelledAccts()
        {
            try
            {
                SqlCommand oCommand = new SqlCommand();

                string StrCanQuery = "SELECT * FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.mAcctID + "' AND STATUS_CODE in(1003,1013)";
                oCommand.CommandText = StrCanQuery;

                oCommand.Connection = this.mConnCdsl;
                SqlDataAdapter dtApt = new SqlDataAdapter(oCommand);
                DataSet ds = new DataSet();
                dtApt.Fill(ds);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    oCommand.CommandText = "DELETE NR FROM "
                        + "TMP_BO_CLIENT_MASTER BCM JOIN TMP_NOMINEE_REGISTER NR "
                        + "ON NR.ACCT_ID=BCM.ACCT_ID "
                        + "WHERE BCM.ACCT_ID= '" + this.mAcctID + "' ";

                    oCommand.Connection = this.mConnCdsl;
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
                this.mLastError = this.mLastError + ex.Message;
                return false;
            }
        }


        /// Set Status Code.

        public bool SetStatus(int Status)
        {
            string statusUpdate = "";
            statusUpdate = "UPDATE TMP_BO_CLIENT_MASTER SET STATUS_CODE = " + Status + " WHERE ACCT_ID = '" + this.mAcctID + "'";
            try
            {
                SqlCommand oComm = new SqlCommand();
                oComm.Connection = this.mConnCdsl;
                if (this.Transaction != null)
                    oComm.Transaction = this.Transaction;
                oComm.CommandText = statusUpdate;
                oComm.ExecuteNonQuery();
                return (true);
            }
            catch (Exception ex)
            {
                try
                {
                    this.Transaction.Rollback();
                    return (true);
                }
                catch (Exception Ex)
                {
                    this.mLastError = this.mLastError + ex.Message;
                    return (false);
                }
            }

        }

        public override bool Update(string sUserId, ref DataSet dsValidatedAcctDetails)
        {
            string RetMsg = "";
            string sSourceAppUniqueId = DateTime.Now.ToString("yyyyMMddhhmmssfff");
            string RegisterOnly = "N";
            if (this.StatusCode == AccountManager.STATE_REGISTERED_AT_BO)
                RegisterOnly = "Y";
            // Insert data in temporary tables
            if (ManageAcctOpeningTempData(this, sSourceAppUniqueId, "CM", sUserId, ref RetMsg))
            {
                // Validate data in temporary tables
                AccountManager oAcctMngr = new AccountManager();
                oAcctMngr.ConnCdsl = this.ConnCdsl;
                oAcctMngr.Transaction = this.Transaction;
                if (oAcctMngr.ValidateAcctOpeningTempData(sUserId, sSourceAppUniqueId, this.AcctID, ref dsValidatedAcctDetails, ref RetMsg, RegisterOnly))
                    return true;
            }
            return false;
        }

        public bool ManageAcctOpeningTempData(CDSLCMAcct oAcct, string sSourceAppUniqueId, string sAccountType, string sUserId, ref string RetMsg)
        {
            string RetVal = "";
            try
            {
                SqlCommand oCommAcct = new SqlCommand("PRC_ACOPEN_MANAGETEMPDATA", ConnCdsl);
                oCommAcct.CommandType = CommandType.StoredProcedure;
                oCommAcct.Transaction = this.Transaction;

                #region Main Parameters
                oCommAcct.Parameters.Add("@SOURCE_APP_UNIQUE_ID", SqlDbType.VarChar, 20).Value = sSourceAppUniqueId;
                oCommAcct.Parameters.Add("@ACCOUNT_TYPE", SqlDbType.VarChar, 10).Value = sAccountType;

                if (oAcct.ClientId != 0)
                    oCommAcct.Parameters.Add("@CLIENT_ID", SqlDbType.Decimal, 16).Value = oAcct.ClientId;
                else
                    oCommAcct.Parameters.Add("@CLIENT_ID", SqlDbType.Decimal, 16).Value = DBNull.Value;

                oCommAcct.Parameters.Add("@SOURCE_APP_ID", SqlDbType.Int).Value = 0; // DEMATRIX
                oCommAcct.Parameters.Add("@PROCESS_TOKEN_BATCH_NO", SqlDbType.VarChar, 15).Value = DBNull.Value;
                oCommAcct.Parameters.Add("@REQUEST_TYPE", SqlDbType.VarChar, 10).Value = "SETUP"; // default value is SETUP
                oCommAcct.Parameters.Add("@MODIFIED_FOR", SqlDbType.Int).Value = DBNull.Value;
                oCommAcct.Parameters.Add("@ENTRY_BY", SqlDbType.VarChar, 8).Value = sUserId;
                #endregion

                #region Output Parameters
                oCommAcct.Parameters.Add("@RETVAL", SqlDbType.VarChar, 5).Direction = ParameterDirection.Output;
                oCommAcct.Parameters.Add("@RETMSG", SqlDbType.VarChar, 1000).Direction = ParameterDirection.Output;
                #endregion

                #region First Holder Details
                if (oAcct.Holder != null)
                {
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_TITLE", SqlDbType.VarChar, 10).Value = oAcct.Holder.Title;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FIRST_NAME", SqlDbType.VarChar, 100).Value = oAcct.Holder.FirstName;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_MIDDLE_NAME", SqlDbType.VarChar, 20).Value = oAcct.Holder.MiddleName;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LAST_NAME", SqlDbType.VarChar, 20).Value = oAcct.Holder.LastName;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_SUFFIX", SqlDbType.VarChar, 10).Value = oAcct.Holder.Suffix;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FATHER_HUSBANDS_NAME", SqlDbType.VarChar, 50).Value = oAcct.Holder.FthrHsbndName;
                    if (oAcct.Holder.DOB != DateTime.MinValue)
                        oCommAcct.Parameters.Add("@FIRST_HOLDER_DOB", SqlDbType.DateTime).Value = oAcct.Holder.DOB;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_IS_MINOR", SqlDbType.VarChar, 1).Value = oAcct.Holder.IsMinor ? "Y" : "N";
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_SEX_CODE", SqlDbType.VarChar, 1).Value = oAcct.Holder.Gender;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_ADDRESS_1", SqlDbType.VarChar, 30).Value = oAcct.Holder.Address.Address1;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_ADDRESS_2", SqlDbType.VarChar, 30).Value = oAcct.Holder.Address.Address2;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_ADDRESS_3", SqlDbType.VarChar, 30).Value = oAcct.Holder.Address.Address3;

                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CITY", SqlDbType.VarChar, 25).Value = oAcct.Holder.Address.City;

                    //
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.Holder.Address.CitySeqNo;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_STATE_CODE", SqlDbType.VarChar, 6).Value = oAcct.Holder.Address.StateISOCode;

                    //

                    oCommAcct.Parameters.Add("@FIRST_HOLDER_STATE", SqlDbType.VarChar, 25).Value = oAcct.Holder.Address.State;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_COUNTRY", SqlDbType.VarChar, 25).Value = oAcct.Holder.Address.Country;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_PIN", SqlDbType.VarChar, 10).Value = oAcct.Holder.Address.PIN;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.Holder.Address.PhoneInd;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_PHONE", SqlDbType.VarChar, 17).Value = oAcct.Holder.Address.Phone;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_ALT_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.Holder.Address.AltPhoneInd;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_ALT_PHONE_NO", SqlDbType.VarChar, 17).Value = oAcct.Holder.Address.AltPhone;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_ADD_PHONE_NO", SqlDbType.VarChar, 17).Value = oAcct.Holder.Address.AddPhone;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FAX", SqlDbType.VarChar, 17).Value = oAcct.Holder.Address.Fax;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_EMAIL_ID", SqlDbType.VarChar, 50).Value = oAcct.Holder.Address.email;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_PAN_EXMPT_FLAG", SqlDbType.VarChar, 1).Value = (oAcct.Holder.PAN == "EXMPT1234E") ? "Y" : "N";
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_PAN", SqlDbType.VarChar, 10).Value = oAcct.Holder.PAN;
                    //oCommAcct.Parameters.Add("@FIRST_HOLDER_PAN_FLAG",SqlDbType.VarChar,1).Value = DBNull.Value;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_IT_CIRCLE", SqlDbType.VarChar, 15).Value = oAcct.Holder.ITCircleWardDistrict;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_USER_TEXT_1", SqlDbType.VarChar, 50).Value = oAcct.Holder.Address.usertext1;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_USER_TEXT_2", SqlDbType.VarChar, 50).Value = oAcct.Holder.Address.usertext2;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_USER_TEXT_3", SqlDbType.VarChar, 50).Value = oAcct.Holder.Address.usertext3;
                    oCommAcct.Parameters.Add("@PRODUCT_CODE", SqlDbType.Int).Value = oAcct.ProductCode;
                    oCommAcct.Parameters.Add("@CATEGORY_CODE", SqlDbType.Int).Value = oAcct.CategoryCode;
                    oCommAcct.Parameters.Add("@ACCT_TYPE_CODE", SqlDbType.Int).Value = oAcct.AccntTypeCode;
                    oCommAcct.Parameters.Add("@ACCT_SUBTYPE_CODE", SqlDbType.Int).Value = oAcct.AccntSubTypeCode;
                    oCommAcct.Parameters.Add("@OCCUPATION", SqlDbType.VarChar, 4).Value = oAcct.Holder.Occupation;
                    oCommAcct.Parameters.Add("@ANNUAL_INCOME_CODE", SqlDbType.Int).Value = oAcct.Holder.AnnualIncomeCode;
                    oCommAcct.Parameters.Add("@EDUCATION_DEGREE", SqlDbType.VarChar, 4).Value = oAcct.Holder.EduCode;
                    oCommAcct.Parameters.Add("@GEOGRAPHICAL_CODE", SqlDbType.VarChar, 4).Value = oAcct.Holder.GeoCode;
                    oCommAcct.Parameters.Add("@LANGUAGE_CODE", SqlDbType.Int).Value = oAcct.LanguageCode;
                    oCommAcct.Parameters.Add("@NATIONALITY_CODE", SqlDbType.VarChar, 3).Value = oAcct.Holder.Nationality;
                    //oCommAcct.Parameters.Add("@STAFF_RELATIVE",SqlDbType.VarChar,1).Value = DBNull.Value;
                    //oCommAcct.Parameters.Add("@STAFF_CODE",SqlDbType.VarChar,10).Value = DBNull.Value;
                    oCommAcct.Parameters.Add("@CC_ID", SqlDbType.Int).Value = oAcct.Holder.CCCH;
                    oCommAcct.Parameters.Add("@CM_ID", SqlDbType.VarChar, 8).Value = oAcct.Holder.CMID;
                    oCommAcct.Parameters.Add("@STOCK_EXCHANGE", SqlDbType.Int).Value = oAcct.Holder.StockExchange;
                    oCommAcct.Parameters.Add("@TRADING_ID", SqlDbType.VarChar, 8).Value = oAcct.Holder.TradingID;
                    oCommAcct.Parameters.Add("@TAX_DEDUCT_CODE", SqlDbType.Int).Value = oAcct.Holder.TDS;
                    oCommAcct.Parameters.Add("@STATEMENT_CYCLE", SqlDbType.VarChar, 2).Value = oAcct.StatementFrequncy;
                    oCommAcct.Parameters.Add("@SETT_PLANNING_FLAG", SqlDbType.VarChar, 1).Value = oAcct.BoSettlementFlag;
                    oCommAcct.Parameters.Add("@PURCH_CONFIRM_WAIVER", SqlDbType.VarChar, 1).Value = oAcct.CreditWithoutCnfm ? "Y" : "N";
                    oCommAcct.Parameters.Add("@ELECTRONIC_CONFIRMATION", SqlDbType.VarChar, 1).Value = oAcct.Holder.DividentBankAccnt.ECS ? "Y" : "N";
                    oCommAcct.Parameters.Add("@ECS_MANDATE", SqlDbType.VarChar, 1).Value = oAcct.Holder.DividentBankAccnt.ECS ? "Y" : "N";
                    oCommAcct.Parameters.Add("@DIV_BANK_ACNO", SqlDbType.VarChar, 20).Value = oAcct.Holder.DividentBankAccnt.AccountNumber;
                    oCommAcct.Parameters.Add("@DIV_BANK_CODE", SqlDbType.VarChar, 12).Value = oAcct.Holder.DividentBankAccnt.BankCode;
                    oCommAcct.Parameters.Add("@IFSC", SqlDbType.VarChar, 11).Value = oAcct.IFSC;
                    oCommAcct.Parameters.Add("@DIV_BANK_CURRENCY", SqlDbType.Int).Value = oAcct.Holder.DividentBankAccnt.Currency;
                    oCommAcct.Parameters.Add("@DIV_BANK_AC_TYPE", SqlDbType.Int).Value = oAcct.Holder.DividentBankAccnt.AccountType;
                    oCommAcct.Parameters.Add("@SECURITY_ACCESS_CODE", SqlDbType.Int).Value = oAcct.Holder.SecurityAccessCode;
                    oCommAcct.Parameters.Add("@RBI_REFNO", SqlDbType.VarChar, 30).Value = oAcct.Holder.RBIRefNumber;
                    if (oAcct.Holder.RBIApprovalDate != DateTime.MinValue)
                        oCommAcct.Parameters.Add("@RBI_APPROV_DATE", SqlDbType.DateTime).Value = oAcct.Holder.RBIApprovalDate;
                    oCommAcct.Parameters.Add("@SEBI_REG_NO", SqlDbType.VarChar, 24).Value = oAcct.Holder.SEBIRegistration;
                    oCommAcct.Parameters.Add("@BRANCH_CODE", SqlDbType.VarChar, 6).Value = oAcct.BranchCode;

                    oCommAcct.Parameters.Add("@FIRST_HOLDER_PRI_MOB_ISDCODE", SqlDbType.VarChar, 6).Value = oAcct.Holder.Address.PriMobileISD;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_COUNTRY_CODE", SqlDbType.VarChar, 2).Value = oAcct.Holder.Address.CountryCodeISO;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_SEC_ISDCODE", SqlDbType.VarChar, 6).Value = oAcct.Holder.Address.SecPhoneISD;
                }
                #endregion

                #region Second Holder Details
                if (oAcct.SecondHolder != null && oAcct.SecondHolder.FirstName != "")
                {
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_TITLE", SqlDbType.VarChar, 10).Value = oAcct.SecondHolder.Title;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_FIRST_NAME", SqlDbType.VarChar, 100).Value = oAcct.SecondHolder.FirstName;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_MIDDLE_NAME", SqlDbType.VarChar, 20).Value = oAcct.SecondHolder.MiddleName;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_LAST_NAME", SqlDbType.VarChar, 20).Value = oAcct.SecondHolder.LastName;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_SUFFIX", SqlDbType.VarChar, 10).Value = oAcct.SecondHolder.Suffix;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_FATHER_HUSBANDS_NAME", SqlDbType.VarChar, 50).Value = oAcct.SecondHolder.FthrHsbndName;
                    if (oAcct.SecondHolder.DOB != DateTime.MinValue)
                        oCommAcct.Parameters.Add("@SECOND_HOLDER_DOB", SqlDbType.DateTime).Value = oAcct.SecondHolder.DOB;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_IS_MINOR", SqlDbType.VarChar, 1).Value = oAcct.SecondHolder.IsMinor ? "Y" : "N";
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_SEX_CODE", SqlDbType.VarChar, 1).Value = oAcct.SecondHolder.Gender;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_ADDRESS_1", SqlDbType.VarChar, 30).Value = oAcct.SecondHolder.Address.Address1;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_ADDRESS_2", SqlDbType.VarChar, 30).Value = oAcct.SecondHolder.Address.Address2;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_ADDRESS_3", SqlDbType.VarChar, 30).Value = oAcct.SecondHolder.Address.Address3;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_CITY", SqlDbType.VarChar, 25).Value = oAcct.SecondHolder.Address.City;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_STATE", SqlDbType.VarChar, 25).Value = oAcct.SecondHolder.Address.State;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_COUNTRY", SqlDbType.VarChar, 25).Value = oAcct.SecondHolder.Address.Country;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_PIN", SqlDbType.VarChar, 10).Value = oAcct.SecondHolder.Address.PIN;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.SecondHolder.Address.PhoneInd;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_PHONE", SqlDbType.VarChar, 17).Value = oAcct.SecondHolder.Address.Phone;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_ALT_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.SecondHolder.Address.AltPhoneInd;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_ALT_PHONE_NO", SqlDbType.VarChar, 17).Value = oAcct.SecondHolder.Address.AltPhone;
                    //oCommAcct.Parameters.Add("@SECOND_HOLDER_ADD_PHONE_NO",SqlDbType.VarChar,100).Value = DBNull.Value;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_FAX", SqlDbType.VarChar, 17).Value = oAcct.SecondHolder.Address.Fax;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_EMAIL_ID", SqlDbType.VarChar, 50).Value = oAcct.SecondHolder.Address.email;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_PAN_EXMPT_FLAG", SqlDbType.VarChar, 1).Value = (oAcct.SecondHolder.PAN == "EXMPT1234E") ? "Y" : "N";
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_PAN", SqlDbType.VarChar, 10).Value = oAcct.SecondHolder.PAN;
                    //oCommAcct.Parameters.Add("@SECOND_HOLDER_PAN_FLAG",SqlDbType.VarChar,1).Value = DBNull.Value;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_IT_CIRCLE", SqlDbType.VarChar, 15).Value = oAcct.SecondHolder.ITCircleWardDistrict;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_USER_TEXT_1", SqlDbType.VarChar, 50).Value = oAcct.SecondHolder.Address.usertext1;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_USER_TEXT_2", SqlDbType.VarChar, 50).Value = oAcct.SecondHolder.Address.usertext2;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_USER_TEXT_3", SqlDbType.VarChar, 4).Value = oAcct.SecondHolder.Address.usertext3;
                }
                #endregion

                #region Third Holder Details
                if (oAcct.ThirdHolder != null && oAcct.ThirdHolder.FirstName != "")
                {
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_TITLE", SqlDbType.VarChar, 10).Value = oAcct.ThirdHolder.Title;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_FIRST_NAME", SqlDbType.VarChar, 100).Value = oAcct.ThirdHolder.FirstName;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_MIDDLE_NAME", SqlDbType.VarChar, 20).Value = oAcct.ThirdHolder.MiddleName;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_LAST_NAME", SqlDbType.VarChar, 20).Value = oAcct.ThirdHolder.LastName;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_SUFFIX", SqlDbType.VarChar, 10).Value = oAcct.ThirdHolder.Suffix;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_FATHER_HUSBANDS_NAME", SqlDbType.VarChar, 50).Value = oAcct.ThirdHolder.FthrHsbndName;
                    if (oAcct.ThirdHolder.DOB != DateTime.MinValue)
                        oCommAcct.Parameters.Add("@THIRD_HOLDER_DOB", SqlDbType.DateTime).Value = oAcct.ThirdHolder.DOB;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_IS_MINOR", SqlDbType.VarChar, 1).Value = oAcct.ThirdHolder.IsMinor ? "Y" : "N";
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_SEX_CODE", SqlDbType.VarChar, 1).Value = oAcct.ThirdHolder.Gender;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_ADDRESS_1", SqlDbType.VarChar, 30).Value = oAcct.ThirdHolder.Address.Address1;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_ADDRESS_2", SqlDbType.VarChar, 30).Value = oAcct.ThirdHolder.Address.Address2;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_ADDRESS_3", SqlDbType.VarChar, 30).Value = oAcct.ThirdHolder.Address.Address3;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_CITY", SqlDbType.VarChar, 25).Value = oAcct.ThirdHolder.Address.City;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_STATE", SqlDbType.VarChar, 25).Value = oAcct.ThirdHolder.Address.State;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_COUNTRY", SqlDbType.VarChar, 25).Value = oAcct.ThirdHolder.Address.Country;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_PIN", SqlDbType.VarChar, 10).Value = oAcct.ThirdHolder.Address.PIN;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.ThirdHolder.Address.PhoneInd;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_PHONE", SqlDbType.VarChar, 17).Value = oAcct.ThirdHolder.Address.Phone;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_ALT_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.ThirdHolder.Address.AltPhoneInd;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_ALT_PHONE_NO", SqlDbType.VarChar, 17).Value = oAcct.ThirdHolder.Address.AltPhone;
                    //oCommAcct.Parameters.Add("@THIRD_HOLDER_ADD_PHONE_NO",SqlDbType.VarChar,100).Value = DBNull.Value;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_FAX", SqlDbType.VarChar, 17).Value = oAcct.ThirdHolder.Address.Fax;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_EMAIL_ID", SqlDbType.VarChar, 50).Value = oAcct.ThirdHolder.Address.email;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_PAN_EXMPT_FLAG", SqlDbType.VarChar, 1).Value = (oAcct.ThirdHolder.PAN == "EXMPT1234E") ? "Y" : "N";
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_PAN", SqlDbType.VarChar, 10).Value = oAcct.ThirdHolder.PAN;
                    //oCommAcct.Parameters.Add("@THIRD_HOLDER_PAN_FLAG",SqlDbType.VarChar,1).Value = DBNull.Value;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_IT_CIRCLE", SqlDbType.VarChar, 15).Value = oAcct.ThirdHolder.ITCircleWardDistrict;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_USER_TEXT_1", SqlDbType.VarChar, 50).Value = oAcct.ThirdHolder.Address.usertext1;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_USER_TEXT_2", SqlDbType.VarChar, 50).Value = oAcct.ThirdHolder.Address.usertext2;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_USER_TEXT_3", SqlDbType.VarChar, 50).Value = oAcct.ThirdHolder.Address.usertext3;
                }
                #endregion

                #region Client Address Details
                if (oAcct.Holder != null)
                {
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALADDRESS_1", SqlDbType.VarChar, 30).Value = oAcct.Holder.LocalAddress.Address1;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALADDRESS_2", SqlDbType.VarChar, 30).Value = oAcct.Holder.LocalAddress.Address2;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALADDRESS_3", SqlDbType.VarChar, 30).Value = oAcct.Holder.LocalAddress.Address3;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALCITY", SqlDbType.VarChar, 25).Value = oAcct.Holder.LocalAddress.City;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALSTATE", SqlDbType.VarChar, 25).Value = oAcct.Holder.LocalAddress.State;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALCOUNTRY", SqlDbType.VarChar, 25).Value = oAcct.Holder.LocalAddress.Country;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALPIN", SqlDbType.VarChar, 10).Value = oAcct.Holder.LocalAddress.PIN;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALPHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.Holder.LocalAddress.PhoneInd;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALALT_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.Holder.LocalAddress.AltPhoneInd;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALPHONE", SqlDbType.VarChar, 17).Value = oAcct.Holder.LocalAddress.Phone;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALALT_PHONE_NO", SqlDbType.VarChar, 100).Value = oAcct.Holder.LocalAddress.AltPhone;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALFAX", SqlDbType.VarChar, 17).Value = oAcct.Holder.LocalAddress.Fax;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALEMAIL_ID", SqlDbType.VarChar, 50).Value = oAcct.Holder.LocalAddress.email;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALUSER_TEXT_1", SqlDbType.VarChar, 50).Value = oAcct.Holder.LocalAddress.usertext1;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALUSER_TEXT_2", SqlDbType.VarChar, 50).Value = oAcct.Holder.LocalAddress.usertext2;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALUSER_TEXT_3", SqlDbType.VarChar, 50).Value = oAcct.Holder.LocalAddress.usertext3;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALCITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.Holder.LocalAddress.CitySeqNo;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALSTATE_CODE", SqlDbType.VarChar, 6).Value = oAcct.Holder.LocalAddress.StateISOCode;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALCOUNTRY_CODE", SqlDbType.VarChar, 2).Value = oAcct.Holder.LocalAddress.CountryCodeISO;

                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNADDRESS_1", SqlDbType.VarChar, 30).Value = oAcct.Holder.ForeignAddress.Address1;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNADDRESS_2", SqlDbType.VarChar, 30).Value = oAcct.Holder.ForeignAddress.Address2;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNADDRESS_3", SqlDbType.VarChar, 30).Value = oAcct.Holder.ForeignAddress.Address3;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNCITY", SqlDbType.VarChar, 25).Value = oAcct.Holder.ForeignAddress.City;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNSTATE", SqlDbType.VarChar, 25).Value = oAcct.Holder.ForeignAddress.State;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNCOUNTRY", SqlDbType.VarChar, 25).Value = oAcct.Holder.ForeignAddress.Country;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNPIN", SqlDbType.VarChar, 10).Value = oAcct.Holder.ForeignAddress.PIN;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNPHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.Holder.ForeignAddress.PhoneInd;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNALT_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.Holder.ForeignAddress.AltPhoneInd;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNPHONE", SqlDbType.VarChar, 17).Value = oAcct.Holder.ForeignAddress.Phone;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNALT_PHONE_NO", SqlDbType.VarChar, 100).Value = oAcct.Holder.ForeignAddress.AltPhone;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNFAX", SqlDbType.VarChar, 17).Value = oAcct.Holder.ForeignAddress.Fax;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNEMAIL_ID", SqlDbType.VarChar, 50).Value = oAcct.Holder.ForeignAddress.email;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNUSER_TEXT_1", SqlDbType.VarChar, 50).Value = oAcct.Holder.ForeignAddress.usertext1;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNUSER_TEXT_2", SqlDbType.VarChar, 50).Value = oAcct.Holder.ForeignAddress.usertext2;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNUSER_TEXT_3", SqlDbType.VarChar, 50).Value = oAcct.Holder.ForeignAddress.usertext3;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_RFOREIGNCITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.Holder.ForeignAddress.CitySeqNo;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNSTATE_CODE", SqlDbType.VarChar, 6).Value = oAcct.Holder.ForeignAddress.StateISOCode;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNCOUNTRY_CODE", SqlDbType.VarChar, 2).Value = oAcct.Holder.ForeignAddress.CountryCodeISO;

                    oCommAcct.Parameters.Add("@CONTACT_PERSON", SqlDbType.VarChar, 30).Value = oAcct.Holder.CrrpAddress.ContactPerson;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEADDRESS_1", SqlDbType.VarChar, 30).Value = oAcct.Holder.CrrpAddress.Address1;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEADDRESS_2", SqlDbType.VarChar, 30).Value = oAcct.Holder.CrrpAddress.Address2;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATECITY", SqlDbType.VarChar, 25).Value = Holder.CrrpAddress.Address3;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATESTATE", SqlDbType.VarChar, 25).Value = Holder.CrrpAddress.Address4;                    
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATECITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.Holder.CrrpAddress.CitySeqNo;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATESTATE_CODE", SqlDbType.VarChar, 6).Value = oAcct.Holder.CrrpAddress.StateISOCode;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATECOUNTRY_CODE", SqlDbType.VarChar, 2).Value = oAcct.Holder.CrrpAddress.CountryCodeISO;

                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATECOUNTRY", SqlDbType.VarChar, 25).Value = oAcct.Holder.CrrpAddress.Country;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEPIN", SqlDbType.VarChar, 10).Value = oAcct.Holder.CrrpAddress.PIN;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEPHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.Holder.CrrpAddress.PhoneInd;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEALT_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.Holder.CrrpAddress.AltPhoneInd;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEPHONE", SqlDbType.VarChar, 17).Value = oAcct.Holder.CrrpAddress.Phone;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEALT_PHONE_NO", SqlDbType.VarChar, 100).Value = oAcct.Holder.CrrpAddress.AltPhone;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEFAX", SqlDbType.VarChar, 17).Value = oAcct.Holder.CrrpAddress.Fax;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEEMAIL_ID", SqlDbType.VarChar, 50).Value = oAcct.Holder.CrrpAddress.email;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEUSER_TEXT_1", SqlDbType.VarChar, 50).Value = oAcct.Holder.CrrpAddress.usertext1;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEUSER_TEXT_2", SqlDbType.VarChar, 50).Value = oAcct.Holder.CrrpAddress.usertext2;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEUSER_TEXT_3", SqlDbType.VarChar, 50).Value = oAcct.Holder.CrrpAddress.usertext3;

                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDADDRESS_1", SqlDbType.VarChar, 30).Value = oAcct.Holder.RegAdress.Address1;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDADDRESS_2", SqlDbType.VarChar, 30).Value = oAcct.Holder.RegAdress.Address2;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDADDRESS_3", SqlDbType.VarChar, 30).Value = oAcct.Holder.RegAdress.Address3;

                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDCITY", SqlDbType.VarChar, 25).Value = oAcct.Holder.RegAdress.City;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDSTATE", SqlDbType.VarChar, 25).Value = oAcct.Holder.RegAdress.State;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDCOUNTRY", SqlDbType.VarChar, 25).Value = oAcct.Holder.RegAdress.Country;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDPIN", SqlDbType.VarChar, 10).Value = oAcct.Holder.RegAdress.PIN;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDPHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.Holder.RegAdress.PhoneInd;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDALT_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.Holder.RegAdress.AltPhoneInd;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDPHONE", SqlDbType.VarChar, 17).Value = oAcct.Holder.RegAdress.Phone;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDALT_PHONE_NO", SqlDbType.VarChar, 100).Value = oAcct.Holder.RegAdress.AltPhone;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDFAX", SqlDbType.VarChar, 17).Value = oAcct.Holder.RegAdress.Fax;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDEMAIL_ID", SqlDbType.VarChar, 50).Value = oAcct.Holder.RegAdress.email;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDUSER_TEXT_1", SqlDbType.VarChar, 50).Value = oAcct.Holder.RegAdress.usertext1;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDUSER_TEXT_2", SqlDbType.VarChar, 50).Value = oAcct.Holder.RegAdress.usertext2;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDUSER_TEXT_3", SqlDbType.VarChar, 50).Value = oAcct.Holder.RegAdress.usertext3;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDUSER_CITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.Holder.RegAdress.CitySeqNo;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDUSER_STATE_CODE", SqlDbType.VarChar, 6).Value = oAcct.Holder.RegAdress.StateISOCode;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDUSER_COUNTRY_CODE", SqlDbType.VarChar, 2).Value = oAcct.Holder.RegAdress.CountryCodeISO;                    
                    
                }
                #endregion

                #region POA Holder Details
                if (oAcct.Signatories != null && oAcct.Signatories.Count != 0)
                {
                    string sPOAId = "", sPOA_REGISTRATION_NO = "", sPOA_SETUP_DATE = "", sGPA_BPA_FLAG = "", sEFFECTIVE_FROM_DATE = "", sEFFECTIVE_TO_DATE = "", sPOA_REMARKS = "", sHOLDER_INDICATOR = "";

                    foreach (POAHolderDetails oPOAHolderDtls in oAcct.Signatories)
                    {
                        sPOAId += oPOAHolderDtls.POAId + "~";
                        sPOA_REGISTRATION_NO += Convert.ToString(oPOAHolderDtls.Number) + "~";
                        sPOA_SETUP_DATE += DateTime.Now.ToString("yyyy-MM-dd") + "~";
                        sGPA_BPA_FLAG += oPOAHolderDtls.GpaBpa + "~";
                        sEFFECTIVE_FROM_DATE += oPOAHolderDtls.EffectiveFrom.ToString("yyyy-MM-dd") + "~";
                        sEFFECTIVE_TO_DATE += ((oPOAHolderDtls.EffectiveTo != DateTime.MinValue) ? oPOAHolderDtls.EffectiveTo.ToString("yyyy-MM-dd") : "NULL") + "~";
                        sPOA_REMARKS += oPOAHolderDtls.Remarks + "~";
                        sHOLDER_INDICATOR += oPOAHolderDtls.HolderIndicator + "~";
                    }

                    if (sPOAId != "")
                    {
                        oCommAcct.Parameters.Add("@POA_ID", SqlDbType.VarChar, 8000).Value = sPOAId;
                        oCommAcct.Parameters.Add("@POA_REGISTRATION_NO", SqlDbType.VarChar, 8000).Value = sPOA_REGISTRATION_NO;
                        oCommAcct.Parameters.Add("@POA_SETUP_DATE", SqlDbType.VarChar, 8000).Value = sPOA_SETUP_DATE;
                        oCommAcct.Parameters.Add("@GPA_BPA_FLAG", SqlDbType.VarChar, 8000).Value = sGPA_BPA_FLAG;
                        oCommAcct.Parameters.Add("@EFFECTIVE_FROM_DATE", SqlDbType.VarChar, 8000).Value = sEFFECTIVE_FROM_DATE;
                        oCommAcct.Parameters.Add("@EFFECTIVE_TO_DATE", SqlDbType.VarChar, 8000).Value = sEFFECTIVE_TO_DATE;
                        oCommAcct.Parameters.Add("@POA_REMARKS", SqlDbType.VarChar, 8000).Value = sPOA_REMARKS;
                        oCommAcct.Parameters.Add("@HOLDER_INDICATOR", SqlDbType.VarChar, 8000).Value = sHOLDER_INDICATOR;
                    }
                }
                #endregion

                #region Freeze Details
                //				oCommAcct.Parameters.Add("@FREEZE_INSTRUCTION_NO",SqlDbType.VarChar,14).Value = DBNull.Value;
                //				oCommAcct.Parameters.Add("@FREEZE_EXECUTION_DATE",SqlDbType.DateTime).Value = DBNull.Value;
                //				oCommAcct.Parameters.Add("@FREEZE_ACTIVATION_DATE",SqlDbType.DateTime).Value = DBNull.Value;
                //				oCommAcct.Parameters.Add("@FREEZE_EXPIRY_DATE",SqlDbType.DateTime).Value = DBNull.Value;
                //				oCommAcct.Parameters.Add("@FREEZE_INITIATED_BY",SqlDbType.Int).Value = DBNull.Value;
                //				oCommAcct.Parameters.Add("@FROZEN_FOR",SqlDbType.Int).Value = DBNull.Value;
                //				oCommAcct.Parameters.Add("@FREEZE_REASON_CODE",SqlDbType.Int).Value = DBNull.Value;
                //				oCommAcct.Parameters.Add("@FREEZE_SUB_OPTION",SqlDbType.Int).Value = DBNull.Value;
                //				oCommAcct.Parameters.Add("@FREEZE_USER_REMARK",SqlDbType.VarChar,100).Value = DBNull.Value;
                //
                //				oCommAcct.Parameters.Add("@SMS_MOBILE_NUMBER",SqlDbType.VarChar,13).Value = DBNull.Value;
                //				oCommAcct.Parameters.Add("@SMS_PUSH_PULL_FLAG",SqlDbType.VarChar,1).Value = DBNull.Value;
                //				oCommAcct.Parameters.Add("@SMS_REMARKS",SqlDbType.VarChar,50).Value = DBNull.Value;
                #endregion

                #region Client Signatories Details
                if (oAcct.ClientSignatories != null && oAcct.ClientSignatories.Count != 0)
                {
                    string sSIGNATORY_NO = "", sSIGNATORY_NAME = "", sSIGNATORY_REFERENCE = "", sSIGNATORY_INDICATOR = "", sSIGNATORY_AADHAR = "", sSIGNATORY_AADHAR_VERIFIED = "";

                    foreach (ClientSignatory oSignatory in oAcct.ClientSignatories)
                    {
                        sSIGNATORY_NO += oSignatory.Number + "~";
                        sSIGNATORY_NAME += oSignatory.Name + "~";
                        sSIGNATORY_REFERENCE += oSignatory.Reference + "~";
                        sSIGNATORY_INDICATOR += oSignatory.Indicator + "~";
                        sSIGNATORY_AADHAR += oSignatory.Aadhar + "~";
                        sSIGNATORY_AADHAR_VERIFIED += oSignatory.IsAadharVerified + "~";
                    }

                    if (sSIGNATORY_NO != "")
                    {
                        oCommAcct.Parameters.Add("@SIGNATORY_NO", SqlDbType.VarChar, 8000).Value = sSIGNATORY_NO;
                        oCommAcct.Parameters.Add("@SIGNATORY_NAME", SqlDbType.VarChar, 8000).Value = sSIGNATORY_NAME;
                        oCommAcct.Parameters.Add("@SIGNATORY_REFERENCE", SqlDbType.VarChar, 8000).Value = sSIGNATORY_REFERENCE;
                        oCommAcct.Parameters.Add("@SIGNATORY_INDICATOR", SqlDbType.VarChar, 8000).Value = sSIGNATORY_INDICATOR;
                        oCommAcct.Parameters.Add("@SIGNATORY_UNIQUE_IDENTIFICATION_NUMBER", SqlDbType.VarChar, 8000).Value = sSIGNATORY_AADHAR;
                        oCommAcct.Parameters.Add("@IS_SIGNATORY_AADHAR_VERIFIED", SqlDbType.VarChar, 8000).Value = sSIGNATORY_AADHAR_VERIFIED;
                    }
                }
                #endregion

                #region Other Details
                oCommAcct.Parameters.Add("@BILL_SCHEME_CODE", SqlDbType.VarChar, 2).Value = oAcct.BillRateCode;
                //oCommAcct.Parameters.Add("@OTHER_DETAIL_TRADING_ID",SqlDbType.VarChar,15).Value = DBNull.Value;
                //oCommAcct.Parameters.Add("@OTHER_DETAIL_TRADER_NAME",SqlDbType.VarChar,50).Value = DBNull.Value;
                oCommAcct.Parameters.Add("@FAX_INDEMNITY", SqlDbType.Char, 1).Value = oAcct.FaxIndemnity ? 'Y' : 'N';
                oCommAcct.Parameters.Add("@CHARGE_BANK_ACCT_NO", SqlDbType.VarChar, 20).Value = Holder.ChargeBankAccnt.AccountNumber;
                oCommAcct.Parameters.Add("@CHARGE_BANK_MICR", SqlDbType.VarChar, 9).Value = Holder.ChargeBankAccnt.MICR;
                if (oAcct.Holder.ChargeBankAccnt.BankCode != "")
                    oCommAcct.Parameters.Add("@CHARGE_BANK_ACCT_TYPE_CODE", SqlDbType.Int).Value = Holder.ChargeBankAccnt.AccountType;
                oCommAcct.Parameters.Add("@CHARGE_BANK_BRANCH_CODE", SqlDbType.Char, 12).Value = Holder.ChargeBankAccnt.BranchCode;
                oCommAcct.Parameters.Add("@NATURE_OF_BUSINESS", SqlDbType.VarChar, 100).Value = oAcct.Holder.NatureOfBusiness;
                //oCommAcct.Parameters.Add("@FINANCIAL_STATUS",SqlDbType.VarChar,150).Value = DBNull.Value;
                oCommAcct.Parameters.Add("@SMS_FLAG", SqlDbType.VarChar, 1).Value = oAcct.Holder.SMS_FLAG;
                oCommAcct.Parameters.Add("@IPV_TYPE", SqlDbType.VarChar, 15).Value = oAcct.IPVType;
                oCommAcct.Parameters.Add("@IPV_PERFORMED", SqlDbType.Char, 1).Value = oAcct.IPVPerformed;

                if (oAcct.Group != "")
                    oCommAcct.Parameters.Add("@GROUP_CODE", SqlDbType.Int).Value = oAcct.Group;
                oCommAcct.Parameters.Add("@GROUP_NAME", SqlDbType.VarChar, 50).Value = oAcct.GroupName;
                oCommAcct.Parameters.Add("@IS_COMPRESSED_MAIL", SqlDbType.Char, 1).Value = oAcct.CompressedMail;
                oCommAcct.Parameters.Add("@REPORT_FORMAT", SqlDbType.Char, 1).Value = oAcct.ReportFormat;
                oCommAcct.Parameters.Add("@IS_SIGNED_PDF", SqlDbType.Char, 1).Value = oAcct.SignedPDF;
                oCommAcct.Parameters.Add("@IS_ENCRYPTED_PDF", SqlDbType.Char, 1).Value = oAcct.EncryptedPDF;
                oCommAcct.Parameters.Add("@SPECIAL_ACCT_REMARK", SqlDbType.Int).Value = oAcct.SpecialAccount;
                oCommAcct.Parameters.Add("@PMLA_IS_STAFF", SqlDbType.Char, 1).Value = oAcct.PMLAStaffAccount;
                oCommAcct.Parameters.Add("@PMLA_IS_HOUSE_ACCT", SqlDbType.Char, 1).Value = oAcct.PMLAHouseAccount;
                oCommAcct.Parameters.Add("@PMLA_IS_SUSP_BACKGROUND", SqlDbType.Char, 1).Value = oAcct.PMLAAcctWithSuspBackground;
                oCommAcct.Parameters.Add("@PMLA_IS_CIRCULAR_TRADING", SqlDbType.Char, 1).Value = oAcct.PMLACircularTradingAccts;
                //oCommAcct.Parameters.Add("@PMLA_IS_SIMILAR_CLOSE_NAME",SqlDbType.Char,1).Value = DBNull.Value;
                oCommAcct.Parameters.Add("@PMLA_IS_OTHER", SqlDbType.Char, 1).Value = oAcct.PMLAOtherAccts;
                oCommAcct.Parameters.Add("@PMLA_REMARKS", SqlDbType.VarChar, 255).Value = oAcct.PMLARemarks;
                oCommAcct.Parameters.Add("@FRANCHISE_CODE", SqlDbType.VarChar, 15).Value = oAcct.FranchiseCode;
                oCommAcct.Parameters.Add("@DOCUMENT_RECEIVED", SqlDbType.VarChar, 5).Value = oAcct.DocumentRecieved;
                oCommAcct.Parameters.Add("@APPLICATION_NUMBER", SqlDbType.VarChar, 20).Value = oAcct.ApplicationNumber;
                oCommAcct.Parameters.Add("@BSDA_FLAG", SqlDbType.Char, 1).Value = oAcct.BSDA;
                oCommAcct.Parameters.Add("@RGESS_FLAG", SqlDbType.Char, 1).Value = oAcct.RGESS;
                oCommAcct.Parameters.Add("@ANNUAL_REPORT_FLAG", SqlDbType.Char, 1).Value = oAcct.AnnualReportFlag;
                oCommAcct.Parameters.Add("@PLEDGE_SI_FLAG", SqlDbType.Char, 1).Value = oAcct.PledgeSIFlag;
                oCommAcct.Parameters.Add("@EMAIL_DOWNLOAD_TO_RTA", SqlDbType.Char, 1).Value = oAcct.EmailRTA;
                oCommAcct.Parameters.Add("@FIRST_HOLDER_AADHAAR", SqlDbType.VarChar, 15).Value = oAcct.AadharIdFirstHolder;
                oCommAcct.Parameters.Add("@FIRST_HOLDER_CUSTID", SqlDbType.VarChar, 15).Value = oAcct.CustIdFirstHolder;
                #endregion

                oCommAcct.Parameters.Add("@DATE_OF_RECEIPT", SqlDbType.DateTime).Value = DATE_OF_RECEIPT;
                oCommAcct.Parameters.Add("@CUSTODIAN_EMAIL", SqlDbType.VarChar, 50).Value = CUSTODIAN_EMAIL;
                oCommAcct.Parameters.Add("@GSTIN_NO", SqlDbType.VarChar, 50).Value = GSTINNo;
                oCommAcct.Parameters.Add("@FIRST_HOLDER_KYC_REF_NO", SqlDbType.VarChar, 50).Value = KYCRefNo;

                oCommAcct.ExecuteNonQuery();

                RetVal = oCommAcct.Parameters["@RETVAL"].Value.ToString();
                RetMsg = oCommAcct.Parameters["@RETMSG"].Value.ToString();
            }
            catch (Exception ex)
            {
                RetVal = "FALSE";
                RetMsg = "Error occured while storing the data in new account temporary tables: " + ex.Message;
                mLastError += RetMsg;
            }
            return (RetVal.ToUpper() == "TRUE");
        }
    }
}
