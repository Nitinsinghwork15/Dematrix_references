using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Data;
using System.Data.SqlClient; 
using System.Web ; 

namespace eDPBOS.CDSL
{
	/// <summary>
	/// Summary description for CDSLIndAcct.
	/// </summary>
	public class CDSLSimpleAcct : eDPBOS.CDSL.CDSLClient 
	{	
		System.IFormatProvider format = new System.Globalization.CultureInfo("en-US", true);		
		#region Update flags  		
		//protected bool bAccntTypeCode=false;
		protected bool bSecondHolder=false;
		protected bool bThirdHolder=false;  
		public bool skipNomineeEntry = false ;
		protected  bool bNominee=false; 
        //Added by Chandani
        protected bool bSecNominee = false;
        protected bool bThirdNominee = false;
        //End
		protected bool bGuardian=false;		
		protected bool bPOAholder=false;
		# endregion  
		# region private data members 		
		protected Beneficiary mSecondHolder;
		protected Beneficiary mThirdHolder;  		
		protected Beneficiary mGuardian;
		protected Beneficiary mNominee;
        //Added by Chandani
        protected Beneficiary mSecNominee;
        protected Beneficiary mThirdNominee;
        //End
		protected Beneficiary mNomineeGaurdian;
        //Added by Chandani
        protected Beneficiary mSecNomineeGaurdian;
        protected Beneficiary mThirdNomineeGaurdian;
        //End
		protected ArrayList mTrustCmidMappings = new ArrayList(); 
       
		protected Beneficiary mNomineeGaurdianAddress;
        //Added by Chandani
        protected Beneficiary mSecNomineeGaurdianAddress;
        protected Beneficiary mThirdNomineeGaurdianAddress;
        //End
		protected POAHolder mPOAholder;
		protected bool mNFlag;
        //Added by Chandani
        protected bool mNSECFlag;
        protected bool mNThirdFlag;
        //End
		protected bool mNGFlagNone;
		protected bool mGFlag;
		protected bool mNomineeGaurd=false;
        //Added by Chandani
        protected bool mSecNomineeGuard = false;
        protected bool mThirdNomineeGuard = false;
        //End
        
		protected string mClient_Mode; 
		protected bool mHasPOA;
		protected string mPOAModule;
		protected bool mForeignr;
		protected bool mNRIflag;
		protected bool lflag;
		protected string tflag;
		protected string  mNegativeNominationFlag;
		protected string  mNegativeNominationRemark;

		protected string mBSDA = "";
        protected string mNonVoluntaryBSDA = "";
        protected string mRGESS = "";
		protected string mAnnualReportFlag = "";
		protected string mPledgeSIFlag = "";
		protected string mEmailRTA = "";
		protected string mAadharIdFirstHolder = "";
		protected string mAadharIdSecondHolder = "";
		protected string mAadharIdThirdHolder = "";
        protected string mIsAadharVerifiedFirstHolder = "";
        protected string mIsAadharVerifiedSecondHolder = "";
        protected string mIsAadharVerifiedThirdHolder = "";
		protected string mCustIdFirstHolder = "";
		protected string mCustIdSecondHolder = "";
		protected string mCustIdThirdHolder = "";

        protected string mKYCRefNoFirstHolder = "";
        protected string mKYCRefNoSecondHolder = "";
        protected string mKYCRefNoThirdHolder = "";
		protected string mCustomerRemark="";
		protected string sDisIssuanceFlag=string.Empty;
        

		protected string sFatcaDetails="";
        protected string sFATCACountry = "";
        protected string sFATCAPlace = "";
        protected string sFATCATINCountry = "";
        protected string sFATCATINNO = "";
        protected string sFATCATINTYPE = "";
        protected string sGSTIN = "";

		protected string sMentalDisabilityFlag = string.Empty;
		protected string sCASMode = string.Empty;
		protected string sCASFlag = string.Empty;
        protected string mAadharVaultRefFirstHolder = "";
        protected string mAadharVaultRefSecondHolder = "";
        protected string mAadharVaultRefThirdHolder = "";

        //Added on 14-11 
        //Reason: To aviod updating ENTRY_BY field in database in MODIFY Mode
        protected string mOpId;
		//end 14/11
		# endregion 		
		# region Lock Info Properties
		public bool NomineeLocked
		{
			get 
			{  
				switch (this.mStatusCode)
				{
					case  AccountManager.STATE_REGISTERED_AT_BO  :
						return(false);
					case AccountManager.STATE_CAPTURED_AT_BO : 
						return(false);
					case AccountManager.STATE_RELEASED_AT_BO :
						return (true);
					case AccountManager.CANCELLED_AT_BO :
						return (false);
					case AccountManager.EXPORTED_TO_DPM :
						return (true);
					case AccountManager.REJECTED_BY_DPM_IMPORT :						
						if(this.mClientId ==-1)// same as CAPTURED_AT_BO
							return(false);
						else
							return (true);
					case AccountManager.CAPTURED_AT_DPM :
						return (false);
						/// Nominee info is locked but 
						/// a special provision for nominee update is provided                         
					case AccountManager.MODIFIED:
						return (false);
					case AccountManager.MODIFICATION_RELEASED :
						return (true);
					case AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION : 
						return(false);
					default :
						return (true);
				}
			}
		}		
		
		public bool GuardianLocked
		{
			get 
			{  
				switch (this.mStatusCode)
				{
					case  AccountManager.STATE_REGISTERED_AT_BO  :
						return(false);
					case AccountManager.STATE_CAPTURED_AT_BO : 
						return(false);
					case AccountManager.STATE_RELEASED_AT_BO :
						return (true);
					case AccountManager.CANCELLED_AT_BO :
						return (false);
					case AccountManager.EXPORTED_TO_DPM :
						return (true);
					case AccountManager.REJECTED_BY_DPM_IMPORT :						
						if(this.mClientId ==-1)// same as CAPTURED_AT_BO
							return(false);
						else
							return (true);
					case AccountManager.CAPTURED_AT_DPM :
						return (false);
					case AccountManager.MODIFIED:
						return (true);
					case AccountManager.MODIFICATION_RELEASED :
						return (true);
					case AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION : 
						return(false);
					default :
						return (true);
				}
			}
		}		

		#endregion 
		# region public properties 
		private DateTime mDATE_OF_RECEIPT;
		public DateTime DATE_OF_RECEIPT  
		{
			get{return this.mDATE_OF_RECEIPT; }
			set{this.mDATE_OF_RECEIPT=value;}
		}
		private string mCUSTODIAN_EMAIL;
		public string CUSTODIAN_EMAIL  
		{
			get{return this.mCUSTODIAN_EMAIL; }
			set{this.mCUSTODIAN_EMAIL=value;}
		}
		public Beneficiary SecondHolder  
		{
			get{return this.mSecondHolder ; }
			set{this.bSecondHolder=true;this.mSecondHolder = value ;}
		}
		public Beneficiary ThirdHolder 
		{
			get{return this.mThirdHolder;}
			set{this.bThirdHolder=true;this.mThirdHolder = value;}
		}
		public Beneficiary Nominee
		{
			get{return this.mNominee;  }
			set{this.bNominee=true;this.mNominee = value ;}
		}
        //Added By Chandani on 5-12-2016
        public Beneficiary SecNominee
        {
            get { return this.mSecNominee; }
            set { this.bSecNominee = true; this.mSecNominee = value; }
        }

        public Beneficiary ThirdNominee
        {
            get { return this.mThirdNominee; }
            set { this.bThirdNominee = true; this.mThirdNominee = value; }
        }
        //End
	
		public POAHolder POAholder
		{
			get{return this.mPOAholder;}
			set{this.bPOAholder=true;this.mPOAholder=value;}		
		}
		public Beneficiary Guardian
		{
			get{return this.mGuardian ; }
			set{this.bGuardian=true;this.mGuardian = value ;}
		}
		
		public Beneficiary NomineeGaurdian
		{
			get{return this.mNomineeGaurdian ; }
			set{this.mNomineeGaurd=true;this.mNomineeGaurdian = value ;}
		}
        //Added By Chandani on 7-12 -2016
        public Beneficiary SecNomineeGaurdian
        {
            get { return this.mSecNomineeGaurdian; }
            set { this.mSecNomineeGuard = true; this.mSecNomineeGaurdian = value; }
        }
        public Beneficiary ThirdNomineeGaurdian
        {
            get { return this.mThirdNomineeGaurdian; }
            set { this.mThirdNomineeGuard = true; this.mThirdNomineeGaurdian = value; }
        }
        //End

		public bool NomineeGaurdAddress
		{
			get{return this.mNomineeGaurd ; }
			set{this.mNomineeGaurd = value ;}
		}
        //Added By Chandani on 7-12 -2016
        public bool SecNomineeGaurdAddress
        {
            get { return this.mSecNomineeGuard; }
            set { this.mSecNomineeGuard = value; }
        }

        public bool ThrdNomineeGaurdAddress
        {
            get { return this.mThirdNomineeGuard; }
            set { this.mThirdNomineeGuard = value; }
        }
        //End
		public Beneficiary NomineeGaurdianAddress
		{
			get{return this.mNomineeGaurdianAddress ; }
			set{this.mNomineeGaurd=true;this.mNomineeGaurdianAddress = value ;}
		}
        //Added by Chandni on 7-12-2016
        public Beneficiary SecNomineeGaurdianAddress
        {
            get { return this.mSecNomineeGaurdianAddress; }
            set { this.mSecNomineeGuard = true; this.SecNomineeGaurdianAddress = value; }
        }
        public Beneficiary ThirdNomineeGaurdianAddress
        {
            get { return this.mThirdNomineeGaurdianAddress; }
            set { this.mThirdNomineeGuard = true; this.mThirdNomineeGaurdianAddress = value; }
        }
        //End

		public bool HasPOA
		{
			get{return this.mHasPOA ;}
			set{this.mHasPOA=value ;}		
		}
		public string POAModule
		{
			get{return this.mPOAModule ;}
			set{this.mPOAModule=value ;}		
		}
		public bool NFlag
		{
			get{return this.mNFlag ;}
			set{this.mNFlag=value ;}
		}
        public bool NSECFlag
		{
            get { return this.mNSECFlag; }
            set { this.mNSECFlag = value; }
		}
         public bool NThirdFlag
		{
            get { return this.mNThirdFlag; }
            set { this.mNThirdFlag = value; }
		}
        
		public bool NGFlagNone
		{
			get{return this.mNGFlagNone;}
			set{this.mNGFlagNone=value ;}
		}	
		public bool GFlag
		{
			get{return this.mGFlag;}
			set{this.mGFlag=value ;}
		}	
		public bool Foreignr
		{			
			get{return this.mForeignr ;}
			set{this.mForeignr=value ;}		
		}
		public bool NRIflag
		{			
			get{return this.mNRIflag ;}
			set{this.mNRIflag=value ;}		
		}
		public bool LocalFlag
		{			
			get{return this.lflag ;}
			set{this.lflag=value ;}		
		}
		public string TrustFlag
		{			
			get{return this.tflag ;}
			set{this.tflag=value ;}		
		}
		public  string Client_Mode
		{
			get {return (this.mClient_Mode);}
			set {this.mClient_Mode = value; }
		}
		public string NegativeNominationFlag
		{
			get {return (this.mNegativeNominationFlag );}
			set {this.mNegativeNominationFlag = value; }
		}
		public string NegativeNominationRemark
		{
			get {return (this.mNegativeNominationRemark );}
			set {this.mNegativeNominationRemark = value; }
		}
		public ArrayList TrustCMIDMappings 
		{
			get{return (this.mTrustCmidMappings  );	}
			set{this.mTrustCmidMappings = value ;}				
		}

		public string DISIssuanceFlag 
		{
			get{return (this.sDisIssuanceFlag);}
			set{this.sDisIssuanceFlag=value;}
		}
		public string FATCADetails 
		{
			get{return (this.sFatcaDetails);}
			set{this.sFatcaDetails=value;}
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
		public string MentalDisabilityFlag
		{
			get{return (this.sMentalDisabilityFlag);}
			set{this.sMentalDisabilityFlag=value;}
		}
		public string CASMode 
		{
			get{return (this.sCASMode);}
			set{this.sCASMode=value;}
		}
		public string CASFlag 
		{
			get{return (this.sCASFlag);}
			set{this.sCASFlag=value;}
		}
        public string GSTIN
        {
            get { return (this.sGSTIN); }
            set { this.sGSTIN = value; }
        }
		# endregion  
		//Added on 14-11 
		//Reason: To aviod updating ENTRY_BY field in database in MODIFY Mode
		//start	
		public string OpId
		{			
			get{return this.mOpId;}
			set{this.mOpId=value ;}		
		}

		public string BSDA 
		{
			get{return this.mBSDA;}
			set{this.mBSDA = value;}				
		}

        public string NonVoluntaryBSDA
        {
            get { return this.mNonVoluntaryBSDA; }
            set { this.mNonVoluntaryBSDA = value; }
        }

        public string RGESS 
		{
			get{return this.mRGESS;}
			set{this.mRGESS = value;}				
		}

		public string AnnualReportFlag 
		{
			get{return this.mAnnualReportFlag;}
			set{this.mAnnualReportFlag = value;}				
		}

		public string PledgeSIFlag 
		{
			get{return this.mPledgeSIFlag;}
			set{this.mPledgeSIFlag = value;}				
		}

		public string EmailRTA 
		{
			get{return this.mEmailRTA;}
			set{this.mEmailRTA = value;}				
		}

		public string AadharIdFirstHolder 
		{
			get{return this.mAadharIdFirstHolder;}
			set{this.mAadharIdFirstHolder = value;}				
		}

		public string AadharIdSecondHolder 
		{
			get{return this.mAadharIdSecondHolder;}
			set{this.mAadharIdSecondHolder = value;}				
		}

		public string AadharIdThirdHolder 
		{
			get{return this.mAadharIdThirdHolder;}
			set{this.mAadharIdThirdHolder = value;}				
		}

        public string IsAadharVerifiedFirstHolder
        {
            get { return this.mIsAadharVerifiedFirstHolder; }
            set { this.mIsAadharVerifiedFirstHolder = value; }
        }
        public string IsAadharVerifiedSecondHolder
        {
            get { return this.mIsAadharVerifiedSecondHolder; }
            set { this.mIsAadharVerifiedSecondHolder = value; }
        }
        public string IsAadharVerifiedThirdHolder
        {
            get { return this.mIsAadharVerifiedThirdHolder; }
            set { this.mIsAadharVerifiedThirdHolder = value; }
        }

		public string CustIdFirstHolder 
		{
			get{return this.mCustIdFirstHolder;}
			set{this.mCustIdFirstHolder = value;}				
		}

		public string CustIdSecondHolder 
		{
			get{return this.mCustIdSecondHolder;}
			set{this.mCustIdSecondHolder = value;}				
		}

		public string CustIdThirdHolder 
		{
			get{return this.mCustIdThirdHolder;}
			set{this.mCustIdThirdHolder = value;}				
		}

        public string KYCRefNoFirstHolder
        {
            get { return this.mKYCRefNoFirstHolder; }
            set { this.mKYCRefNoFirstHolder = value; }
        }

        public string KYCRefNoSecondHolder
        {
            get { return this.mKYCRefNoSecondHolder; }
            set { this.mKYCRefNoSecondHolder = value; }
        }

        public string KYCRefNoThirdHolder
        {
            get { return this.mKYCRefNoThirdHolder; }
            set { this.mKYCRefNoThirdHolder = value; }
        }

        public string AadharVaultRefFirstHolder
        {
            get { return this.mAadharVaultRefFirstHolder; }
            set { this.mAadharVaultRefFirstHolder = value; }
        }

        public string AadharVaultRefSecondHolder
        {
            get { return this.mAadharVaultRefSecondHolder; }
            set { this.mAadharVaultRefSecondHolder = value; }
        }

        public string AadharVaultRefThirdHolder
        {
            get { return this.mAadharVaultRefThirdHolder; }
            set { this.mAadharVaultRefThirdHolder = value; }
        }
        

        public string CustomerRemark
		{
			get 
			{
				return mCustomerRemark;
			}
			set
			{
				mCustomerRemark=value;
			}
		}

        public string LogPath = "";
        public string Page = "";
        public string LogUser="";
		//end
		# region public methods 
		public bool LoadDetails(string sClientMode)
		{
			this.Holder = new Beneficiary();
			this.SecondHolder = new Beneficiary();
			this.ThirdHolder = new Beneficiary();

			this.Nominee = new Beneficiary();
            this.SecNominee = new Beneficiary();
            this.ThirdNominee = new Beneficiary();

			this.Guardian = new Beneficiary();
			this.POAholder = new POAHolder();

			this.NomineeGaurdian = new Beneficiary();
            this.SecNomineeGaurdian = new Beneficiary();
            this.ThirdNomineeGaurdian = new Beneficiary();

			
			this.Nominee.Address = new ContactInfo();
            this.SecNominee.Address = new ContactInfo();
            this.ThirdNominee.Address = new ContactInfo();

			this.Holder.Address = new ContactInfo();
			this.Holder.ForeignAddress = new ContactInfo();
			this.Holder.LocalAddress = new ContactInfo();
			this.Holder.CrrpAddress = new ContactInfo();
			this.Guardian.Address = new ContactInfo();
			this.SecondHolder.Address = new ContactInfo();
			this.ThirdHolder.Address = new ContactInfo();
			this.POAholder.Address = new ContactInfo();

			this.Holder.ChargeBankAccnt = new BankAccount();
			this.Holder.DividentBankAccnt = new BankAccount();
			this.Holder.Bank = new BankAccount();

			SqlDataReader oReader = null;
			try
			{
				SqlCommand oComm = new SqlCommand("PRC_ACOPEN_GETDATA",this.mConnCdsl);
				oComm.CommandType = CommandType.StoredProcedure;
				oComm.Parameters.Add("@CLIENT_MODE", SqlDbType.VarChar, 4).Value = sClientMode;
				oComm.Parameters.Add("@ACCT_ID", SqlDbType.VarChar, 14).Value = this.AcctID;
				if(this.Transaction!=null)
					oComm.Transaction = this.Transaction;
				oReader = oComm.ExecuteReader();

				#region load from BO_CLIENT_MASTER
				if (oReader.Read())
				{
					this.mAcctID= oReader["ACCT_ID"].ToString().Trim();
					this.mClientId=(oReader["CLIENT_ID"]== System.DBNull.Value)?-1:System.Decimal.Parse(oReader["CLIENT_ID"].ToString());
					this.mBranchCode=oReader["BRANCH_CODE"].ToString().Trim();
					this.mProductCode=(oReader["PRODUCT_CODE"]==System.DBNull.Value)?-1:System.Int32.Parse(oReader["PRODUCT_CODE"].ToString());  					  
					this.mStatementFrequncy= oReader["STATEMENT_CYCLE"].ToString().Trim();
					this.mStatusCode= (oReader["STATUS_CODE"]==System.DBNull.Value)?-1:System.Int32.Parse(oReader["STATUS_CODE"].ToString());					
					
					if (oReader["BENEFICIARY_STATUS_CODE"] != DBNull.Value)
					{
						this.mBeneficaryStatusCode = Int32.Parse(oReader["BENEFICIARY_STATUS_CODE"].ToString());
						if(oReader["AC_OPEN_DATE"] != DBNull.Value)
							this.AcOpenDate = DateTime.Parse(oReader["AC_OPEN_DATE"].ToString(), format);
						else
							this.AcOpenDate = DateTime.MinValue;

                        Util.WriteTrace(LogPath, LogUser, Page, "AC_CLOSE_DATE Actual format : " + oReader["AC_CLOSE_DATE"].ToString());
                        
                        if (oReader["AC_CLOSE_DATE"]!= DBNull.Value)
							this.AcCloseDate = DateTime.Parse(oReader["AC_CLOSE_DATE"].ToString(), format);
						else
							this.AcCloseDate = DateTime.MinValue;
					}

					this.mApplicationNumber = (oReader["APP_REF_NO"]==System.DBNull.Value)?"":oReader["APP_REF_NO"].ToString().Trim();					
					Holder.FirstName=oReader["FIRST_HLDR_FIRSTNAME"].ToString().Trim();
					Holder.MiddleName=oReader["FIRST_HLDR_MIDDLENAME"].ToString().Trim();
					Holder.LastName=oReader["FIRST_HLDR_LASTNAME"].ToString().Trim();
					Holder.Title=oReader["FIRST_HLDR_TITLE"].ToString().Trim();
					Holder.Suffix=oReader["FIRST_HLDR_SUFFIX"].ToString().Trim();				
									
					if(oReader["DOB"]!=System.DBNull.Value ) 
						Holder.DOB=DateTime.Parse(oReader["DOB"].ToString(),format);
					else 
						Holder.DOB=DateTime.MinValue; 									
					this.mCategoryCode=oReader["CATEGORY_CODE"].ToString().Trim();
					///this.mBeneficiaryStatus
					this.mAccntTypeCode=(oReader["ACCT_TYPE_CODE"]==System.DBNull.Value?-1:System.Int32.Parse(oReader["ACCT_TYPE_CODE"].ToString() )); 
					this.mAccntSubTypeCode=(oReader["ACCT_SUBTYPE_CODE"]==System.DBNull.Value?-1:System.Int32.Parse(oReader["ACCT_SUBTYPE_CODE"].ToString() )); 
					this.mCreditWithoutCnfm=(oReader["PURCH_CONFIRM_WAIVER"].ToString()=="Y")?true:false; 
					this.mGroup=(oReader["GROUP_CODE"]!=System.DBNull.Value)?oReader["GROUP_CODE"].ToString():""; 
					this.mBillRateCode=(oReader["BILL_RATE_CODE"]!=System.DBNull.Value)?oReader["BILL_RATE_CODE"].ToString():"";
					this.Holder.TradingID=(oReader["TRADING_ID"]!=System.DBNull.Value)?oReader["TRADING_ID"].ToString():"";
					this.mDocumentRecieved = (oReader["DOC_RCVD"]!=System.DBNull.Value)?System.Int32.Parse(oReader["DOC_RCVD"].ToString()):0;													
					this.mLastModifiedOn=
						(oReader["LAST_MODIFIED_ON"]== System.DBNull.Value)?System.DateTime.MinValue:DateTime.Parse(oReader["LAST_MODIFIED_ON"].ToString(),format);
				}
				#endregion 

				#region load from ACCTS_GROUPS
				if (oReader.NextResult() && oReader.Read() && oReader[0].ToString() == "0")
					IsGroupHead = false;
				else
					IsGroupHead = true;
				#endregion 

				# region load from BO_CLIENT_MASTER_OTHER_DETAILS
				if (oReader.NextResult() && oReader.Read())
				{
					this.mFaxIndemnity= (oReader["FAX_INDEMNITY"].ToString() =="Y")?true:false ;
					Holder.FthrHsbndName=oReader["FIRST_HLDR_FATHER_HUS_NAME"].ToString() ;
					Holder.Address.PhoneInd=oReader["FIRST_HLDR_PHONE_IND"].ToString().Trim();  
					Holder.Address.Phone=oReader["FIRST_HLDR_PHONE_NO"].ToString().Trim();  
					Holder.Address.AltPhoneInd=oReader["FIRST_HLDR_ALTPHONE_IND"].ToString().Trim();  
					Holder.Address.AltPhone=oReader["FIRST_HLDR_ALTPHONE_NO"].ToString().Trim();  
					Holder.Address.AddPhone=oReader["FIRST_HLDR_ADDPHONE_NO"].ToString().Trim();
					Holder.PAN=oReader["FIRST_HLD_PAN"].ToString().Trim();
					Holder.ITCircleWardDistrict=oReader["FIRST_HLDR_IT_CIRCLE"].ToString().Trim(); 
					Holder.Address.email=oReader["FIRST_HLDR_EMAIL_ID"].ToString().Trim();
					//Holder.Address.SecondaryEmail = oReader["SEC_EMAIL_ID"].ToString().Trim();

                    SecondHolder.FirstName=oReader["SEC_HLDR_FIRST_NAME"].ToString().Trim();
					SecondHolder.MiddleName=oReader["SEC_HLDR_MIDDLE_NAME"].ToString() ;
					SecondHolder.LastName=oReader["SEC_HLDR_LAST_NAME"].ToString()  ;
					SecondHolder.Title=oReader["SEC_HLDR_TITLE"].ToString() ;
					SecondHolder.Suffix=oReader["SEC_HLDR_SUFFIX"].ToString() ;
					SecondHolder.FthrHsbndName=oReader["SEC_HLDR_FATHER_HUS_NAME"].ToString() ;
					SecondHolder.PAN=oReader["SEC_HLDR_PAN"].ToString() ;
					SecondHolder.ITCircleWardDistrict=oReader["SEC_HLDR_IT_CIRCLE"].ToString() ;
                  
				
					ThirdHolder.FirstName=oReader["THIRD_HLDR_FIRST_NAME"].ToString()  ;
					ThirdHolder.MiddleName=oReader["THIRD_HLDR_MIDDLE_NAME"].ToString().Trim();
					ThirdHolder.LastName=oReader["THIRD_HLDR_LAST_NAME"].ToString()  ;
					ThirdHolder.Title=oReader["THIRD_HLDR_TITLE"].ToString().Trim();
					ThirdHolder.Suffix=oReader["THIRD_HLDR_SUFFIX"].ToString().Trim();
					ThirdHolder.FthrHsbndName=oReader["THIRD_HLDR_FATHERS_HUS_NAME"].ToString().Trim();
					ThirdHolder.PAN=oReader["THIRD_HLDR_PAN"].ToString().Trim();
					ThirdHolder.ITCircleWardDistrict=oReader["THIRD_HLDR_IT_CIRCLE"].ToString().Trim();


                   
					//divident bank
					
					Holder.DividentBankAccnt.ECS=(oReader["ECS_MANDATE"].ToString()=="Y");				    
					Holder.DividentBankAccnt.AccountType=oReader["DIV_BANK_AC_TYPE"].ToString().Trim();
					Holder.DividentBankAccnt.BankCode=oReader["DIV_BANK_CODE"].ToString().Trim();  
					Holder.DividentBankAccnt.AccountNumber=oReader["DIV_BANK_ACNO"].ToString().Trim();
					Holder.DividentBankAccnt.Currency=oReader["DIV_BANK_CURRENCY"].ToString().Trim(); 
				
					Holder.Gender= (oReader["SEX_CODE"]==System.DBNull.Value)? "": oReader["SEX_CODE"].ToString().Trim(); 
					Holder.Occupation=
						(oReader["OCCUPATION"]==System.DBNull.Value)?"-1":oReader["OCCUPATION"].ToString().Trim();
					Holder.AnnualIncomeCode=
						(oReader["ANNUAL_INCOME_CODE"]==System.DBNull.Value)?-1:System.Int32.Parse(oReader["ANNUAL_INCOME_CODE"].ToString()); 
					///this.Holder 	oReader["LIFE_STYLE"]
					Holder.GeoCode=oReader["GEOGRAPHICAL_CODE"].ToString().Trim();
					if(oReader["EDUCATION_DEGREE"]!=System.DBNull.Value ) 
						Holder.EduCode=oReader["EDUCATION_DEGREE"].ToString().Trim();
					else
						Holder.EduCode="8";
			
					Holder.Nationality=oReader["NATIONALITY_CODE"].ToString().Trim(); 
					// Bank
					Holder.Bank.BankCode=(oReader["BANK_CODE"]!=System.DBNull.Value)?oReader["BANK_CODE"].ToString():""; 
					Holder.Bank.AccountType=(oReader["BANK_AC_TYPE"]!= System.DBNull.Value)?oReader["BANK_AC_TYPE"].ToString():""; 
					Holder.Bank.AccountNumber=(oReader["BANK_ACNO"]!=System.DBNull.Value)?oReader["BANK_ACNO"].ToString():"";  
					Holder.Bank.Currency=(oReader["BANK_CURRENCY"]!=System.DBNull.Value)?oReader["BANK_CURRENCY"].ToString():"";  
				
					Holder.TDS=oReader["TAX_DEDUCT_CODE"].ToString().Trim();
					Holder.PAN=oReader["FIRST_HLD_PAN"].ToString().Trim();
					//added by Raghunath
					Holder.SMS_FLAG = oReader["SMS_FLAG"].ToString().Trim();
                    //Holder.Smart_City_flag = oReader["SMART_REGIS_INDICATOR"].ToString().Trim();
                    Holder.NatureOfBusiness = oReader["NATURE_OF_BUSINESS"].ToString().Trim();

					Holder.ITCircleWardDistrict=
						oReader["FIRST_HLDR_IT_CIRCLE"].ToString() ; 
					Holder.RBIRefNumber=oReader["RBI_REFNO"].ToString().Trim();
                    Util.WriteTrace(LogPath, LogUser, Page, "RBI_APPROV_DATE Actual format : " + oReader["RBI_APPROV_DATE"].ToString());
                    
                    Holder.RBIApprovalDate=
						(oReader["RBI_APPROV_DATE"]== System.DBNull.Value)?System.DateTime.MinValue:System.DateTime.Parse(oReader["RBI_APPROV_DATE"].ToString(), format);
                    Util.WriteTrace(LogPath, LogUser, Page, "RBI_APPROV_DATE Converted format : " + Holder.RBIApprovalDate);

                    Holder.SEBIRegistration=oReader["SEBI_REG_NO"].ToString().Trim();					
					Holder.ChargeBankAccnt.AccountNumber=oReader["CHARGE_BANK_ACCT_NO"].ToString().Trim();
					Holder.ChargeBankAccnt.AccountType=oReader["CHARGE_BANK_ACCT_TYPE_CODE"].ToString().Trim();
					Holder.ChargeBankAccnt.BranchCode=oReader["CHARGE_BANK_BRANCH_CODE"].ToString().Trim(); 										
					Holder.ChargeBankAccnt.MICR=oReader["CHARGE_BANK_MICR"].ToString().Trim();	
					this.NegativeNominationFlag = oReader["NEGATIVE_NOMINATION_FLAG"].ToString().Trim();	
					this.NegativeNominationRemark = oReader["NEGATIVE_NOMINATION_REMARKS"].ToString().Trim();	
					this.mIPVPerformed	= oReader["IPV_PERFORMED"].ToString();
					this.mIPVType		= oReader["IPV_TYPE"].ToString();
					
					if (oReader["GROUP_NAME"]!=System.DBNull.Value)			
						this.mGroupName  = oReader["GROUP_NAME"].ToString();	
					if (oReader["IS_COMPRESSED_MAIL"]!=System.DBNull.Value)			
						this.mCompressedMail = oReader["IS_COMPRESSED_MAIL"].ToString();
					if (oReader["REPORT_FORMAT"]!=System.DBNull.Value)			
						this.mReportFormat = oReader["REPORT_FORMAT"].ToString();
					if (oReader["IS_SIGNED_PDF"]!=System.DBNull.Value)			
						this.SignedPDF = oReader["IS_SIGNED_PDF"].ToString();
					if (oReader["IS_ENCRYPTED_PDF"]!=System.DBNull.Value)			
						this.EncryptedPDF = oReader["IS_ENCRYPTED_PDF"].ToString();
					
					this.mSpecialAccount = (oReader["SPECIAL_ACCT_REMARK"]!=System.DBNull.Value)?System.Int32.Parse(oReader["SPECIAL_ACCT_REMARK"].ToString()):0;													
					
					this.mPMLAStaffAccount			 = oReader["PMLA_IS_STAFF"].ToString();
					this.mPMLAHouseAccount			 = oReader["PMLA_IS_HOUSE_ACCT"].ToString();
					this.mPMLAAcctWithSuspBackground = oReader["PMLA_IS_SUSP_BACKGROUND"].ToString();
					this.mPMLACircularTradingAccts	 = oReader["PMLA_IS_CIRCULAR_TRADING"].ToString();
					this.mPMLAEstabishedBussEntitiesAccts = oReader["PMLA_IS_SIMILAR_CLOSE_NAME"].ToString();
					this.mPMLAOtherAccts			 = oReader["PMLA_IS_OTHER"].ToString();
					this.mPMLARemarks				 = oReader["PMLA_REMARKS"].ToString();
					this.sIFSC				 = oReader["IFSC"].ToString();
					if (oReader["LANGUAGE_CODE"]!=System.DBNull.Value)			
						this.LanguageCode=System.Int32.Parse(oReader["LANGUAGE_CODE"].ToString());

					if (oReader["EDUCATION_DEGREE"]!=System.DBNull.Value && oReader["EDUCATION_DEGREE"].ToString()  !="" && oReader["EDUCATION_DEGREE"].ToString()  !="    ")			
						this.EducationCode= System.Int32.Parse(oReader["EDUCATION_DEGREE"].ToString());

					if (oReader["SETT_PLANNING_FLAG"]!=System.DBNull.Value)			
						this.BoSettlementFlag=oReader["SETT_PLANNING_FLAG"].ToString();

					if (oReader["FRANCHISE_CODE"]!=System.DBNull.Value)			
						this.FranchiseCode=oReader["FRANCHISE_CODE"].ToString();
					this.mCustomerRemark = Convert.ToString(oReader["CUSTOMER_REMARK"]);
					this.BSDA = Convert.ToString(oReader["BSDA_FLAG"]);
                    this.NonVoluntaryBSDA = (oReader["VOLUNTARY_NON_BSDA_FLAG"] == System.DBNull.Value) ? "" : oReader["VOLUNTARY_NON_BSDA_FLAG"].ToString().Trim();
                    this.RGESS = Convert.ToString(oReader["RGESS_FLAG"]);
					this.EStatement = Convert.ToString(oReader["IS_ESTATEMENT"]);
					this.RiskCategory = Convert.ToString(oReader["RISK_CATEGORY"]);
					this.AnnualReportFlag = Convert.ToString(oReader["ANNUAL_REPORT_FLAG"]);
					this.PledgeSIFlag = Convert.ToString(oReader["PLEDGE_SI_FLAG"]);
					this.EmailRTA = Convert.ToString(oReader["EMAIL_DOWNLOAD_TO_RTA"]);
					this.TrustFlag = Convert.ToString(oReader["TRUST_FLAG"]);
					
                


					this.sDisIssuanceFlag = Convert.ToString(oReader["DIS_ISSUANCE_FLAG"]);

					this.sCASFlag = Convert.ToString(oReader["CAS_FLAG"]);
					this.sCASMode = Convert.ToString(oReader["CAS_MODE"]);
					this.sMentalDisabilityFlag = Convert.ToString(oReader["MENTAL_DISABILITY_FLAG"]);

					this.FirstHolderRelCodeForEmail= oReader["FIRST_HOLDER_REL_CODE_FOR_EMAIL"].ToString();
					this.FirstHolderRelCodeForMobileno= oReader["FIRST_HOLDER_REL_CODE_FOR_MOBILE_NO"].ToString();
					this.FirstHolderRelFlagForEmail= oReader["FIRST_HOLDER_REL_FLAG_FOR_EMAIL"].ToString();
					this.FirstHolderRelFlagForMobileno= oReader["FIRST_HOLDER_REL_FLAG_FOR_MOBILE_NO"].ToString();
                    this.BonafideFlag = oReader["BONAFIDE_FLAG"].ToString();
					this.FirstHolderRelNameforEmail= oReader["FIRST_HOLDER_REL_NAME_FOR_EMAIL"].ToString();
					this.FirstHolderRelNameforMobileno= oReader["FIRST_HOLDER_REL_NAME_FOR_MOBILE_NO"].ToString();
					this.FirstHolderRelPanforEmail= oReader["FIRST_HOLDER_REL_PAN_FOR_EMAIL"].ToString();
					this.FirstHolderRelPanforMobileno= oReader["FIRST_HOLDER_REL_PAN_FOR_MOBILE_NO"].ToString();
					if(oReader["DATE_OF_RECEIPT"]!= DBNull.Value)
					{
						this.DATE_OF_RECEIPT=DateTime.Parse(oReader["DATE_OF_RECEIPT"].ToString(),format);			
					}
					else{
						this.DATE_OF_RECEIPT=DateTime.MinValue;
					}
					
						
					this.CUSTODIAN_EMAIL=oReader["CUSTODIAN_EMAIL"].ToString();

               

				}
				# endregion

				#region load from CLIENT_ADDRESS_MASTER ,FOR HOLDER DETAILS 				
				if (oReader.NextResult() && oReader.Read())
				{	 
					Holder.Address.Address1=
						(oReader["ADDRESS_1"]==System.DBNull.Value)?"":oReader["ADDRESS_1"].ToString().Trim();
					Holder.Address.Address2=
						(oReader["ADDRESS_2"]==System.DBNull.Value)?"":oReader["ADDRESS_2"].ToString().Trim();
					Holder.Address.Address3=
						(oReader["ADDRESS_3"]==System.DBNull.Value)?"":oReader["ADDRESS_3"].ToString().Trim();					
					Holder.Address.City=
						(oReader["CITY"]==System.DBNull.Value)?"":oReader["CITY"].ToString().Trim();

                    Holder.Address.CitySeqNo =
                        (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                    Holder.Address.StateISOCode =
                        (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();

                    Holder.Address.State=
						(oReader["STATE"]==System.DBNull.Value)?"":oReader["STATE"].ToString().Trim();            
					Holder.Address.PhoneInd=
						(oReader["PHONE_INDICATOR"]==System.DBNull.Value)?"":oReader["PHONE_INDICATOR"].ToString().Trim(); 
					Holder.Address.AltPhoneInd=
						(oReader["ALT_PHONE_INDICATOR"]==System.DBNull.Value)?"":oReader["ALT_PHONE_INDICATOR"].ToString().Trim();  
					Holder.Address.AltPhone=
						(oReader["ALT_PHONE_NO"]==System.DBNull.Value)?"":oReader["ALT_PHONE_NO"].ToString().Trim();
					Holder.Address.AddPhone=
						(oReader["ADD_PHONE_NO"]==System.DBNull.Value)?"":oReader["ADD_PHONE_NO"].ToString().Trim();
					Holder.Address.Country=
						(oReader["COUNTRY"]==System.DBNull.Value)?"":oReader["COUNTRY"].ToString().Trim(); 		
					Holder.Address.PIN=
						(oReader["ZIP"]==System.DBNull.Value)?"":oReader["ZIP"].ToString().Trim();				
					Holder.Address.Phone=
						(oReader["PHONE"]==System.DBNull.Value)?"":oReader["PHONE"].ToString().Trim();
					Holder.Address.Fax=
						oReader["FAX"]==System.DBNull.Value?"":oReader["FAX"].ToString().Trim();

                    Holder.Address.PriMobileISD =
                        oReader["PRI_MOB_ISDCODE"] == System.DBNull.Value ? "" : oReader["PRI_MOB_ISDCODE"].ToString().Trim();

                    Holder.Address.SecPhoneISD =
                       oReader["SEC_ISDCODE"] == System.DBNull.Value ? "" : oReader["SEC_ISDCODE"].ToString().Trim();

                    Holder.Address.CountryCodeISO =
                       oReader["COUNTRY_CODE"] == System.DBNull.Value ? "" : oReader["COUNTRY_CODE"].ToString().Trim();

                    this.AadharIdFirstHolder = Convert.ToString(oReader["UNIQUE_IDENTIFICATION_NUMBER"]);

                    this.sFatcaDetails = Convert.ToString(oReader["FATCA_DETAILS"]);
                    this.IsAadharVerifiedFirstHolder = (oReader["IS_AADHAR_VERIFIED"] == System.DBNull.Value) ? "" : oReader["IS_AADHAR_VERIFIED"].ToString().Trim();
                    this.AadharVaultRefFirstHolder = (oReader["AADHAR_VAULT_NO"] == System.DBNull.Value) ? "" : oReader["AADHAR_VAULT_NO"].ToString().Trim();
                    this.Holder.Address.SecondaryEmail = oReader["SEC_EMAIL_ID"].ToString().Trim();
                    Holder.Smart_City_flag = oReader["SMART_REGIS_INDICATOR"].ToString().Trim();
                    //Added By Chandani 12-1-2017


                    this.sFATCACountry = Convert.ToString(oReader["FATCA_COUNTRY"]);
                    this.sFATCAPlace = Convert.ToString(oReader["FATCA_PLACE"]);
                     this.sFATCATINCountry = Convert.ToString(oReader["FATCA_TIN_COUNTRY"]);
                      this.sFATCATINNO = Convert.ToString(oReader["FATCA_TIN"]);
                     this.sFATCATINTYPE = Convert.ToString(oReader["FATCA_TIN_TYPE"]);
                     this.KYCRefNoFirstHolder = Convert.ToString(oReader["HOLDER_KYC_REF_NO"]);

                     this.GSTIN = (oReader["GSTIN_NO"] == System.DBNull.Value) ? "" : Convert.ToString(oReader["GSTIN_NO"]);

				}

				// Get Address for Second Holder
				if (oReader.NextResult() && oReader.Read())
				{	 
					SecondHolder.Address.Address1=
						(oReader["ADDRESS_1"]==System.DBNull.Value)?"":oReader["ADDRESS_1"].ToString().Trim();
					SecondHolder.Address.Address2=
						(oReader["ADDRESS_2"]==System.DBNull.Value)?"":oReader["ADDRESS_2"].ToString().Trim();
					SecondHolder.Address.Address3=
						(oReader["ADDRESS_3"]==System.DBNull.Value)?"":oReader["ADDRESS_3"].ToString().Trim();					
					SecondHolder.Address.City=
						(oReader["CITY"]==System.DBNull.Value)?"":oReader["CITY"].ToString().Trim();

                    SecondHolder.Address.CitySeqNo =
                        (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();

                    SecondHolder.Address.PIN=
						(oReader["ZIP"]==System.DBNull.Value)?"":oReader["ZIP"].ToString().Trim();				
					SecondHolder.Address.Phone=
						(oReader["PHONE"]==System.DBNull.Value)?"":oReader["PHONE"].ToString().Trim();
					SecondHolder.Address.email=
						oReader["EMAIL_ID"]==System.DBNull.Value?"":oReader["EMAIL_ID"].ToString().Trim();
					this.AadharIdSecondHolder = Convert.ToString(oReader["UNIQUE_IDENTIFICATION_NUMBER"]);
                    SecondHolder.AnnualIncomeCode = (oReader["ANNUAL_INCOME_CODE"] == System.DBNull.Value) ? -1 : System.Int32.Parse(oReader["ANNUAL_INCOME_CODE"].ToString()); 
                    SecondHolder.Address.MobileNo =
                        oReader["MOBILE_NO"] == System.DBNull.Value ? "" : oReader["MOBILE_NO"].ToString().Trim();

                    SecondHolder.Address.PriMobileISD =
                    oReader["PRI_MOB_ISDCODE"] == System.DBNull.Value ? "" : oReader["PRI_MOB_ISDCODE"].ToString().Trim();

                    SecondHolder.Address.SecPhoneISD =
                    oReader["SEC_ISDCODE"] == System.DBNull.Value ? "" : oReader["SEC_ISDCODE"].ToString().Trim();

                    //Added By Chandani 12-1-2017
                    SecondHolder.FatcaTax = oReader["FATCA_DETAILS"].ToString().Trim();
                    SecondHolder.FatcaBirthofCountry =  oReader["FATCA_COUNTRY"].ToString().Trim();
                    SecondHolder.FatcaBirthofPlace = oReader["FATCA_PLACE"].ToString().Trim();
                    SecondHolder.FatcaTINNo = oReader["FATCA_TIN"].ToString().Trim();
                    SecondHolder.FatcaTINContry = oReader["FATCA_TIN_COUNTRY"].ToString().Trim();
                    SecondHolder.FatcaTINType =  oReader["FATCA_TIN_TYPE"].ToString().Trim();
                    SecondHolder.KYCRefNo = Convert.ToString(oReader["HOLDER_KYC_REF_NO"]);
                    this.IsAadharVerifiedSecondHolder = (oReader["IS_AADHAR_VERIFIED"] == System.DBNull.Value) ? "" : oReader["IS_AADHAR_VERIFIED"].ToString().Trim();
                    this.AadharVaultRefSecondHolder = (oReader["AADHAR_VAULT_NO"] == System.DBNull.Value) ? "" : oReader["AADHAR_VAULT_NO"].ToString().Trim();
                }

				// Get Address for Third Holder
				if (oReader.NextResult() && oReader.Read())
				{	 
					ThirdHolder.Address.Address1=
						(oReader["ADDRESS_1"]==System.DBNull.Value)?"":oReader["ADDRESS_1"].ToString().Trim();
					ThirdHolder.Address.Address2=
						(oReader["ADDRESS_2"]==System.DBNull.Value)?"":oReader["ADDRESS_2"].ToString().Trim();
					ThirdHolder.Address.Address3=
						(oReader["ADDRESS_3"]==System.DBNull.Value)?"":oReader["ADDRESS_3"].ToString().Trim();					
					ThirdHolder.Address.City=
						(oReader["CITY"]==System.DBNull.Value)?"":oReader["CITY"].ToString().Trim();
                    ThirdHolder.Address.CitySeqNo =
                       (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();

                    ThirdHolder.Address.PIN=
						(oReader["ZIP"]==System.DBNull.Value)?"":oReader["ZIP"].ToString().Trim();				
					ThirdHolder.Address.Phone=
						(oReader["PHONE"]==System.DBNull.Value)?"":oReader["PHONE"].ToString().Trim();
					ThirdHolder.Address.email=
						oReader["EMAIL_ID"]==System.DBNull.Value?"":oReader["EMAIL_ID"].ToString().Trim();
					this.AadharIdThirdHolder = Convert.ToString(oReader["UNIQUE_IDENTIFICATION_NUMBER"]);
                    ThirdHolder.AnnualIncomeCode = (oReader["ANNUAL_INCOME_CODE"] == System.DBNull.Value) ? -1 : System.Int32.Parse(oReader["ANNUAL_INCOME_CODE"].ToString()); 
                    ThirdHolder.Address.MobileNo =
                        oReader["MOBILE_NO"] == System.DBNull.Value ? "" : oReader["MOBILE_NO"].ToString().Trim();

                    ThirdHolder.Address.PriMobileISD =
                    oReader["PRI_MOB_ISDCODE"] == System.DBNull.Value ? "" : oReader["PRI_MOB_ISDCODE"].ToString().Trim();

                    ThirdHolder.Address.SecPhoneISD =
                    oReader["SEC_ISDCODE"] == System.DBNull.Value ? "" : oReader["SEC_ISDCODE"].ToString().Trim();

                    ThirdHolder.FatcaTax =
                    (oReader["FATCA_DETAILS"] == System.DBNull.Value) ? "" : oReader["FATCA_DETAILS"].ToString().Trim();
                    ThirdHolder.FatcaBirthofCountry =
                    (oReader["FATCA_COUNTRY"] == System.DBNull.Value) ? "" : oReader["FATCA_COUNTRY"].ToString().Trim();

                    ThirdHolder.FatcaBirthofPlace =
                    (oReader["FATCA_PLACE"] == System.DBNull.Value) ? "" : oReader["FATCA_PLACE"].ToString().Trim();

                    ThirdHolder.FatcaTINNo =
                    (oReader["FATCA_TIN"] == System.DBNull.Value) ? "" : oReader["FATCA_TIN"].ToString().Trim();
                    ThirdHolder.FatcaTINContry =
                    (oReader["FATCA_TIN_COUNTRY"] == System.DBNull.Value) ? "" : oReader["FATCA_TIN_COUNTRY"].ToString().Trim();
                    ThirdHolder.FatcaTINType =
                    (oReader["FATCA_TIN_TYPE"] == System.DBNull.Value) ? "" : oReader["FATCA_TIN_TYPE"].ToString().Trim();

                    this.IsAadharVerifiedThirdHolder = (oReader["IS_AADHAR_VERIFIED"] == System.DBNull.Value) ? "" : oReader["IS_AADHAR_VERIFIED"].ToString().Trim();
                    this.AadharVaultRefThirdHolder = (oReader["AADHAR_VAULT_NO"] == System.DBNull.Value) ? "" : oReader["AADHAR_VAULT_NO"].ToString().Trim();
                    ThirdHolder.KYCRefNo = Convert.ToString(oReader["HOLDER_KYC_REF_NO"]);
				}
				#endregion 				

				#region Client_address_master_perm_addr
				if (oReader.NextResult() && oReader.Read())
				{	 
					Holder.LocalAddress.Address1=
						(oReader["ADDRESS_1"]==System.DBNull.Value)?"":oReader["ADDRESS_1"].ToString().Trim();
					Holder.LocalAddress.Address2=
						(oReader["ADDRESS_2"]==System.DBNull.Value)?"":oReader["ADDRESS_2"].ToString().Trim();
					Holder.LocalAddress.Address3=
						(oReader["ADDRESS_3"]==System.DBNull.Value)?"":oReader["ADDRESS_3"].ToString().Trim();					
					Holder.LocalAddress.City=
						(oReader["CITY"]==System.DBNull.Value)?"":oReader["CITY"].ToString().Trim();

                    Holder.LocalAddress.CitySeqNo =
                       (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                    Holder.LocalAddress.StateISOCode =
                       (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();

                    Holder.LocalAddress.State=
						(oReader["STATE"]==System.DBNull.Value)?"":oReader["STATE"].ToString().Trim();            
					Holder.LocalAddress.PhoneInd=
						(oReader["PHONE_INDICATOR"]==System.DBNull.Value)?"":oReader["PHONE_INDICATOR"].ToString().Trim(); 
					Holder.LocalAddress.AltPhoneInd=
						(oReader["ALT_PHONE_INDICATOR"]==System.DBNull.Value)?"":oReader["ALT_PHONE_INDICATOR"].ToString().Trim();  
					Holder.LocalAddress.AltPhone=
						(oReader["ALT_PHONE_NO"]==System.DBNull.Value)?"":oReader["ALT_PHONE_NO"].ToString().Trim();
					Holder.LocalAddress.Country=
						(oReader["COUNTRY"]==System.DBNull.Value)?"":oReader["COUNTRY"].ToString().Trim(); 		
					Holder.LocalAddress.PIN=
						(oReader["ZIP"]==System.DBNull.Value)?"":oReader["ZIP"].ToString().Trim();				
					Holder.LocalAddress.Phone=
						(oReader["PHONE"]==System.DBNull.Value)?"":oReader["PHONE"].ToString().Trim();
					Holder.LocalAddress.Fax=
						oReader["FAX"]==System.DBNull.Value?"":oReader["FAX"].ToString().Trim();
					//Holder.LocalAddress.email=
						//oReader["EMAIL_ID"]==System.DBNull.Value?"":oReader["EMAIL_ID"].ToString().Trim();
					Holder.LocalAddress.usertext1=
						oReader["USER_TEXT_1"]==System.DBNull.Value?"":oReader["USER_TEXT_1"].ToString().Trim();
					Holder.LocalAddress.usertext2=
						oReader["USER_TEXT_2"]==System.DBNull.Value?"":oReader["USER_TEXT_2"].ToString().Trim();
					Holder.LocalAddress.usertext3=
						oReader["USER_TEXT_3"]==System.DBNull.Value?-1:System.Int32.Parse(oReader["USER_TEXT_3"].ToString());
                    Holder.LocalAddress.CountryCodeISO =
                        oReader["COUNTRY_CODE"] == System.DBNull.Value ? "" : oReader["COUNTRY_CODE"].ToString().Trim();
                }
				#endregion

				#region load from Nominee register 
				this.NFlag = false;
				if (oReader.NextResult() && oReader.Read())
				{
					this.NFlag = true;
					Nominee.Address.Address1=oReader["ADDRESS_1"].ToString().Trim();
					Nominee.Address.Address2=oReader["ADDRESS_2"].ToString().Trim();
					Nominee.Address.Address3=oReader["ADDRESS_3"].ToString().Trim();
					Nominee.Address.PIN=oReader["PIN"].ToString();
					Nominee.Address.City=oReader["CITY"].ToString().Trim();

                   /* Nominee.Address.CitySeqNo =
                       (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                    Nominee.Address.StateISOCode =
                       (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();
					*/
                    Nominee.Address.State=oReader["STATE"].ToString().Trim();
					Nominee.Address.Country=oReader["COUNTRY"].ToString().Trim();
					Nominee.DOB=
						(oReader["DOB"]==System.DBNull.Value)?System.DateTime.MinValue:DateTime.Parse(oReader["DOB"].ToString(),format);
					//Nominee.IsMinor=(oReader["IS_MINOR"].ToString()=="Y");
                    if (oReader["IS_MINOR"].ToString().CompareTo("Y") == 0)
                        Nominee.IsMinor = true;
                    else
                        Nominee.IsMinor = false;
					//Nominee.Title =oReader["NOMINEE_TITLE"].ToString().Trim();
					Nominee.FirstName=oReader["FIRST_NAME"].ToString().Trim();
					Nominee.MiddleName=oReader["MIDDLE_NAME"].ToString().Trim();
					Nominee.LastName=oReader["LAST_NAME"].ToString().Trim();
                    Nominee.Suffix = oReader["SUFFIX"].ToString().Trim();
					Nominee.Relationship=
						(oReader["RELATIONSHIP_CODE"]==System.DBNull.Value)?"":oReader["RELATIONSHIP_CODE"].ToString().Trim();
					Nominee.PAN = (oReader["PAN"]==System.DBNull.Value)?"":oReader["PAN"].ToString().Trim();
					Nominee.AadharId = (oReader["UNIQUE_IDENTIFICATION_NUMBER"]==System.DBNull.Value)?"":oReader["UNIQUE_IDENTIFICATION_NUMBER"].ToString().Trim();
                    Nominee.AadharVaultRefNo = (oReader["AADHAR_VAULT_NO"] == System.DBNull.Value) ? "" : oReader["AADHAR_VAULT_NO"].ToString().Trim();

                    Nominee.Address.PhoneInd = oReader["PHONE_INDICATOR"].ToString().Trim();
					Nominee.Address.Phone = oReader["PHONE"].ToString().Trim();
					Nominee.Address.AltPhoneInd = oReader["ALT_PHONE_INDICATOR"].ToString().Trim();
					Nominee.Address.AltPhone = oReader["ALT_PHONE_NO"].ToString().Trim();
					Nominee.Address.Fax = oReader["FAX"].ToString().Trim();
                  //  Nominee.Address.CountryCodeISO = oReader["COUNTRY_CODE"].ToString().Trim();
                  //  Nominee.Address.PriMobileISD = oReader["PRI_MOB_ISDCODE"].ToString().Trim();
                }
        

				#endregion 						

				#region load from CLIENT_ADDRESS_MASTER , FOREIGN AND LOCAL ADDRESS				
				
				# region foreign address
				
				this.Foreignr = false;
				if (oReader.NextResult() && oReader.Read())
				{	 
					this.Foreignr = true;
					Holder.ForeignAddress.Address1=
						(oReader["ADDRESS_1"]==System.DBNull.Value)?"":oReader["ADDRESS_1"].ToString().Trim();
					Holder.ForeignAddress.Address2=
						(oReader["ADDRESS_2"]==System.DBNull.Value)?"":oReader["ADDRESS_2"].ToString().Trim();
					Holder.ForeignAddress.Address3=
						(oReader["ADDRESS_3"]==System.DBNull.Value)?"":oReader["ADDRESS_3"].ToString().Trim();					
					Holder.ForeignAddress.City=
						(oReader["CITY"]==System.DBNull.Value)?"":oReader["CITY"].ToString().Trim(); 
					Holder.ForeignAddress.State=
						(oReader["STATE"]==System.DBNull.Value)?"":oReader["STATE"].ToString().Trim();            
					Holder.ForeignAddress.PhoneInd=
						(oReader["PHONE_INDICATOR"]==System.DBNull.Value)?"":oReader["PHONE_INDICATOR"].ToString().Trim(); 
					Holder.ForeignAddress.AltPhoneInd=
						(oReader["ALT_PHONE_INDICATOR"]==System.DBNull.Value)?"":oReader["ALT_PHONE_INDICATOR"].ToString().Trim();  
					Holder.ForeignAddress.AltPhone=
						(oReader["ALT_PHONE_NO"]==System.DBNull.Value)?"":oReader["ALT_PHONE_NO"].ToString().Trim();
					Holder.ForeignAddress.Country=
						(oReader["COUNTRY"]==System.DBNull.Value)?"":oReader["COUNTRY"].ToString().Trim(); 											
					Holder.ForeignAddress.PIN=
						(oReader["ZIP"]==System.DBNull.Value)?"":oReader["ZIP"].ToString().Trim();				
					Holder.ForeignAddress.Phone=
						(oReader["PHONE"]==System.DBNull.Value)?"":oReader["PHONE"].ToString().Trim();
					Holder.ForeignAddress.Fax=
						oReader["FAX"]==System.DBNull.Value?"":oReader["FAX"].ToString().Trim();
					Holder.ForeignAddress.email=
						oReader["EMAIL_ID"]==System.DBNull.Value?"":oReader["EMAIL_ID"].ToString().Trim();
					Holder.ForeignAddress.usertext1=
						oReader["USER_TEXT_1"]==System.DBNull.Value?"":oReader["USER_TEXT_1"].ToString().Trim();
					Holder.ForeignAddress.usertext2=
						oReader["USER_TEXT_2"]==System.DBNull.Value?"":oReader["USER_TEXT_2"].ToString().Trim();
					Holder.ForeignAddress.usertext3=
						oReader["USER_TEXT_3"]==System.DBNull.Value?-1:System.Int32.Parse(oReader["USER_TEXT_3"].ToString());
                    Holder.ForeignAddress.CountryCodeISO =
                        oReader["COUNTRY_CODE"] == System.DBNull.Value ? "" : oReader["COUNTRY_CODE"].ToString().Trim();
                }
				#endregion

				#region local address				
				if (oReader.NextResult() && oReader.Read())
				{	
					this.Foreignr = true;
				/*	Holder.LocalAddress.Address1=
						(oReader["ADDRESS_1"]==System.DBNull.Value)?"":oReader["ADDRESS_1"].ToString().Trim();
					Holder.LocalAddress.Address2=
						(oReader["ADDRESS_2"]==System.DBNull.Value)?"":oReader["ADDRESS_2"].ToString().Trim();
					Holder.LocalAddress.Address3=
						(oReader["ADDRESS_3"]==System.DBNull.Value)?"":oReader["ADDRESS_3"].ToString().Trim();					
					Holder.LocalAddress.City=
						(oReader["CITY"]==System.DBNull.Value)?"":oReader["CITY"].ToString().Trim();

                    Holder.LocalAddress.CitySeqNo =
                         (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                    Holder.LocalAddress.StateISOCode =
                        (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();

                    Holder.LocalAddress.State=
						(oReader["STATE"]==System.DBNull.Value)?"":oReader["STATE"].ToString().Trim();            
					Holder.LocalAddress.PhoneInd=
						(oReader["PHONE_INDICATOR"]==System.DBNull.Value)?"":oReader["PHONE_INDICATOR"].ToString().Trim(); 
					Holder.LocalAddress.AltPhoneInd=
						(oReader["ALT_PHONE_INDICATOR"]==System.DBNull.Value)?"":oReader["ALT_PHONE_INDICATOR"].ToString().Trim();  
					Holder.LocalAddress.AltPhone=
						(oReader["ALT_PHONE_NO"]==System.DBNull.Value)?"":oReader["ALT_PHONE_NO"].ToString().Trim();
					Holder.LocalAddress.Country=
						(oReader["COUNTRY"]==System.DBNull.Value)?"":oReader["COUNTRY"].ToString().Trim(); 											
					Holder.LocalAddress.PIN=
						(oReader["ZIP"]==System.DBNull.Value)?"":oReader["ZIP"].ToString().Trim();				
					Holder.LocalAddress.Phone=
						(oReader["PHONE"]==System.DBNull.Value)?"":oReader["PHONE"].ToString().Trim();
					Holder.LocalAddress.Fax=
						oReader["FAX"]==System.DBNull.Value?"":oReader["FAX"].ToString().Trim();
					Holder.LocalAddress.email=
						oReader["EMAIL_ID"]==System.DBNull.Value?"":oReader["EMAIL_ID"].ToString().Trim();
					Holder.LocalAddress.usertext1=
						oReader["USER_TEXT_1"]==System.DBNull.Value?"":oReader["USER_TEXT_1"].ToString().Trim();
					Holder.LocalAddress.usertext2=
						oReader["USER_TEXT_2"]==System.DBNull.Value?"":oReader["USER_TEXT_2"].ToString().Trim();
					Holder.LocalAddress.usertext3=
						oReader["USER_TEXT_3"]==System.DBNull.Value?-1:System.Int32.Parse(oReader["USER_TEXT_3"].ToString()); */

				}
				#endregion

				#endregion                			

				#region Nominee Gaurdian Address
				this.mNomineeGaurd = false;
              
                if (oReader.NextResult() && oReader.Read())
                {
                    this.mNomineeGaurd = true;

                    NomineeGaurdian.Title = (oReader["TITLE"] == System.DBNull.Value) ? "" : oReader["TITLE"].ToString().Trim();
                    NomineeGaurdian.FirstName = (oReader["FIRSTNAME"] == System.DBNull.Value) ? "" : oReader["FIRSTNAME"].ToString().Trim();
                    NomineeGaurdian.MiddleName = (oReader["MIDDLENAME"] == System.DBNull.Value) ? "" : oReader["MIDDLENAME"].ToString().Trim();
                    NomineeGaurdian.LastName = (oReader["LASTNAME"] == System.DBNull.Value) ? "" : oReader["LASTNAME"].ToString().Trim();
                    NomineeGaurdian.Suffix = (oReader["SUFFIX"] == System.DBNull.Value) ? "" : oReader["SUFFIX"].ToString().Trim();
                    NomineeGaurdian.Address.Address1 =
                        (oReader["ADDRESS_1"] == System.DBNull.Value) ? "" : oReader["ADDRESS_1"].ToString().Trim();
                    NomineeGaurdian.Address.Address2 =
                        (oReader["ADDRESS_2"] == System.DBNull.Value) ? "" : oReader["ADDRESS_2"].ToString().Trim();
                    NomineeGaurdian.Address.Address3 =
                        (oReader["ADDRESS_3"] == System.DBNull.Value) ? "" : oReader["ADDRESS_3"].ToString().Trim();
                    NomineeGaurdian.Address.Address4 =
                        (oReader["CITY"] == System.DBNull.Value) ? "" : oReader["CITY"].ToString().Trim();

                    NomineeGaurdian.Address.CitySeqNo =
                       (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                    NomineeGaurdian.Address.StateISOCode =
                       (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();                   

                    NomineeGaurdian.Address.State =
                        (oReader["STATE"] == System.DBNull.Value) ? "" : oReader["STATE"].ToString().Trim();
                    NomineeGaurdian.Address.PhoneInd =
                        (oReader["PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["PHONE_INDICATOR"].ToString().Trim();
                    NomineeGaurdian.Address.AltPhoneInd =
                        (oReader["ALT_PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_INDICATOR"].ToString().Trim();
                    NomineeGaurdian.Address.AltPhone =
                        (oReader["ALT_PHONE_NO"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_NO"].ToString().Trim();
                    NomineeGaurdian.Address.Country =
                        (oReader["COUNTRY"] == System.DBNull.Value) ? "" : oReader["COUNTRY"].ToString().Trim();
                    NomineeGaurdian.Address.PIN =
                        (oReader["ZIP"] == System.DBNull.Value) ? "" : oReader["ZIP"].ToString().Trim();
                    NomineeGaurdian.Address.Phone =
                        (oReader["PHONE"] == System.DBNull.Value) ? "" : oReader["PHONE"].ToString().Trim();
                    NomineeGaurdian.Address.Fax =
                        oReader["FAX"] == System.DBNull.Value ? "" : oReader["FAX"].ToString().Trim();
                    NomineeGaurdian.Address.email =
                        oReader["EMAIL_ID"] == System.DBNull.Value ? "" : oReader["EMAIL_ID"].ToString().Trim();
                    NomineeGaurdian.Address.usertext1 =
                        oReader["USER_TEXT_1"] == System.DBNull.Value ? "" : oReader["USER_TEXT_1"].ToString().Trim();
                    NomineeGaurdian.Address.usertext2 =
                        oReader["USER_TEXT_2"] == System.DBNull.Value ? "" : oReader["USER_TEXT_2"].ToString().Trim();
                    NomineeGaurdian.Address.usertext3 =
                        oReader["USER_TEXT_3"] == System.DBNull.Value ? -1 : System.Int32.Parse(oReader["USER_TEXT_3"].ToString());

                    NomineeGaurdian.Relationship =
                        (oReader["RELATIONSHIP_CODE"] == System.DBNull.Value) ? "" : oReader["RELATIONSHIP_CODE"].ToString().Trim();

                    NomineeGaurdian.Address.CountryCodeISO =
                        (oReader["COUNTRY_CODE"] == System.DBNull.Value) ? "" : oReader["COUNTRY_CODE"].ToString().Trim();

                    NomineeGaurdian.Address.PriMobileISD =
                        (oReader["PRI_MOB_ISDCODE"] == System.DBNull.Value) ? "" : oReader["PRI_MOB_ISDCODE"].ToString().Trim();

                }
				#endregion 

				this.NGFlagNone = true;

				#region load from CLIENT_ADDRESS_MASTER ,FOR NOMOINEE DETAILS 				
                if (oReader.NextResult() && oReader.Read())
                {
                    this.NFlag = true;
                    this.NGFlagNone = false;

                    Nominee.Title =
                        (oReader["TITLE"] == System.DBNull.Value) ? "" : oReader["TITLE"].ToString().Trim();

                    Nominee.FirstName =
                        (oReader["FIRSTNAME"] == System.DBNull.Value) ? "" : oReader["FIRSTNAME"].ToString().Trim();
                    Nominee.MiddleName =
                        (oReader["MIDDLENAME"] == System.DBNull.Value) ? "" : oReader["MIDDLENAME"].ToString().Trim();
                    Nominee.LastName =
                        (oReader["LASTNAME"] == System.DBNull.Value) ? "" : oReader["LASTNAME"].ToString().Trim();
                    Nominee.Suffix =
                        (oReader["SUFFIX"] == System.DBNull.Value) ? "" : oReader["SUFFIX"].ToString().Trim();

                    Nominee.Address.Address1 =
                        (oReader["ADDRESS_1"] == System.DBNull.Value) ? "" : oReader["ADDRESS_1"].ToString().Trim();
                    Nominee.Address.Address2 =
                        (oReader["ADDRESS_2"] == System.DBNull.Value) ? "" : oReader["ADDRESS_2"].ToString().Trim();
                    Nominee.Address.Address3 =
                        (oReader["ADDRESS_3"] == System.DBNull.Value) ? "" : oReader["ADDRESS_3"].ToString().Trim();
                    Nominee.Address.City =
                        (oReader["CITY"] == System.DBNull.Value) ? "" : oReader["CITY"].ToString().Trim();

                    Nominee.Address.CitySeqNo =
                       (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                    Nominee.Address.StateISOCode =
                       (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();

                    Nominee.Address.State =
                        (oReader["STATE"] == System.DBNull.Value) ? "" : oReader["STATE"].ToString().Trim();
                    Nominee.Address.PhoneInd =
                        (oReader["PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["PHONE_INDICATOR"].ToString().Trim();
                    Nominee.Address.AltPhoneInd =
                        (oReader["ALT_PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_INDICATOR"].ToString().Trim();
                    Nominee.Address.AltPhone =
                        (oReader["ALT_PHONE_NO"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_NO"].ToString().Trim();
                    Nominee.Address.Country =
                        (oReader["COUNTRY"] == System.DBNull.Value) ? "" : oReader["COUNTRY"].ToString().Trim();
                    Nominee.Address.PIN =
                        (oReader["ZIP"] == System.DBNull.Value) ? "" : oReader["ZIP"].ToString().Trim();
                    Nominee.Address.Phone =
                        (oReader["PHONE"] == System.DBNull.Value) ? "" : oReader["PHONE"].ToString().Trim();
                    Nominee.Address.Fax =
                        oReader["FAX"] == System.DBNull.Value ? "" : oReader["FAX"].ToString().Trim();
                    Nominee.Address.email =
                        oReader["EMAIL_ID"] == System.DBNull.Value ? "" : oReader["EMAIL_ID"].ToString().Trim();
                    Nominee.Address.CountryCodeISO =
                        oReader["COUNTRY_CODE"] == System.DBNull.Value ? "" : oReader["COUNTRY_CODE"].ToString().Trim();
                    Nominee.Address.PriMobileISD =
                         oReader["PRI_MOB_ISDCODE"] == System.DBNull.Value ? "" : oReader["PRI_MOB_ISDCODE"].ToString().Trim();


                    // Added By Chandani
                    this.Nominee.SharePercentage = (oReader["SHARE_PERCENTAGE"] == System.DBNull.Value) ? 0 : System.Decimal.Parse(oReader["SHARE_PERCENTAGE"].ToString());
                    if (oReader["RESIDUAL_SECURITIES_FLAG"] != System.DBNull.Value)
                        this.Nominee.ResidualSecuritiesFlag = oReader["RESIDUAL_SECURITIES_FLAG"].ToString();

                    if (oReader["OTHER_BANK_ACCT_NO"] != System.DBNull.Value)
                        this.Nominee.OtherBankAcctNo = oReader["OTHER_BANK_ACCT_NO"].ToString();
                    if (oReader["OTHER_BANK_CODE"] != System.DBNull.Value)
                        this.Nominee.OtherBankCode = oReader["OTHER_BANK_CODE"].ToString();
                    if (oReader["OTHER_BANK_NAME"] != System.DBNull.Value)
                        this.Nominee.OtherBankName = oReader["OTHER_BANK_NAME"].ToString();
                    if (oReader["OTHER_CLIENT_ID"] != System.DBNull.Value)
                        this.Nominee.OtherClientId = oReader["OTHER_CLIENT_ID"].ToString();
                    if (oReader["OTHER_BANK_ACCT_TYPE"] != System.DBNull.Value)
                        this.Nominee.OtherBankAcctType = System.Int32.Parse(oReader["OTHER_BANK_ACCT_TYPE"].ToString());
                    // End
                   
                }
              

				#endregion 

				#region load from CLIENT_ADDRESS_MASTER ,FOR GUARDIANS DETAILS 				
				if (oReader.NextResult() && oReader.Read())
				{	 
					this.GFlag = true;
					this.NGFlagNone = false;

					Guardian.ITCircleWardDistrict= 
						(oReader["IT_CIRCLE"]==System.DBNull.Value)?"":oReader["IT_CIRCLE"].ToString().Trim();;							
					Guardian.PAN= 
						(oReader["PAN"]==System.DBNull.Value)?"":oReader["PAN"].ToString().Trim();
					Guardian.Title= 
						(oReader["TITLE"]==System.DBNull.Value)?"":oReader["TITLE"].ToString().Trim();
					Guardian.FirstName =
						(oReader["FIRSTNAME"]==System.DBNull.Value)?"":oReader["FIRSTNAME"].ToString().Trim();;
					Guardian.MiddleName=
						(oReader["MIDDLENAME"]==System.DBNull.Value)?"":oReader["MIDDLENAME"].ToString().Trim();;
					Guardian.LastName=
						(oReader["LASTNAME"]==System.DBNull.Value)?"":oReader["LASTNAME"].ToString().Trim();;
					Guardian.Suffix= 
						(oReader["SUFFIX"]==System.DBNull.Value)?"":oReader["SUFFIX"].ToString().Trim();
					
					Guardian.Address.Address1=
						(oReader["ADDRESS_1"]==System.DBNull.Value)?"":oReader["ADDRESS_1"].ToString().Trim();
					Guardian.Address.Address2=
						(oReader["ADDRESS_2"]==System.DBNull.Value)?"":oReader["ADDRESS_2"].ToString().Trim();
					Guardian.Address.Address3=
						(oReader["ADDRESS_3"]==System.DBNull.Value)?"":oReader["ADDRESS_3"].ToString().Trim();					
					Guardian.Address.City=
						(oReader["CITY"]==System.DBNull.Value)?"":oReader["CITY"].ToString().Trim();

                    Guardian.Address.CitySeqNo =
                       (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                    Guardian.Address.StateISOCode =
                       (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();

                    Guardian.Address.State=
						(oReader["STATE"]==System.DBNull.Value)?"":oReader["STATE"].ToString().Trim();            
					Guardian.Address.PhoneInd=
						(oReader["PHONE_INDICATOR"]==System.DBNull.Value)?"":oReader["PHONE_INDICATOR"].ToString().Trim(); 
					Guardian.Address.AltPhoneInd=
						(oReader["ALT_PHONE_INDICATOR"]==System.DBNull.Value)?"":oReader["ALT_PHONE_INDICATOR"].ToString().Trim();  
					Guardian.Address.AltPhone=
						(oReader["ALT_PHONE_NO"]==System.DBNull.Value)?"":oReader["ALT_PHONE_NO"].ToString().Trim();
					Guardian.Address.Country=
						(oReader["COUNTRY"]==System.DBNull.Value)?"":oReader["COUNTRY"].ToString().Trim(); 		
					Guardian.Address.PIN=
						(oReader["ZIP"]==System.DBNull.Value)?"":oReader["ZIP"].ToString().Trim();				
					Guardian.Address.Phone=
						(oReader["PHONE"]==System.DBNull.Value)?"":oReader["PHONE"].ToString().Trim();
					Guardian.Address.Fax=
						oReader["FAX"]==System.DBNull.Value?"":oReader["FAX"].ToString().Trim();
					Guardian.Address.email=
						oReader["EMAIL_ID"]==System.DBNull.Value?"":oReader["EMAIL_ID"].ToString().Trim();							
					Guardian.Address.usertext1=
						oReader["USER_TEXT_1"]==System.DBNull.Value?"":oReader["USER_TEXT_1"].ToString().Trim();
					Guardian.Address.usertext2=
						oReader["USER_TEXT_2"]==System.DBNull.Value?"":oReader["USER_TEXT_2"].ToString().Trim();
					Guardian.Address.usertext3=
						oReader["USER_TEXT_3"]==System.DBNull.Value?-1:System.Int32.Parse(oReader["USER_TEXT_3"].ToString());

                    Guardian.Relationship =
                      (oReader["RELATIONSHIP_CODE"] == System.DBNull.Value) ? "" : oReader["RELATIONSHIP_CODE"].ToString().Trim();

                    Guardian.Address.CountryCodeISO =
                        (oReader["COUNTRY_CODE"] == System.DBNull.Value) ? "" : oReader["COUNTRY_CODE"].ToString().Trim();

                    Guardian.Address.PriMobileISD =
                        (oReader["PRI_MOB_ISDCODE"] == System.DBNull.Value) ? "" : oReader["PRI_MOB_ISDCODE"].ToString().Trim();

                }
				#endregion

				// Get values for holder POA details from CDSL_POA_CLIENT_MAPPING.
				# region load from CDSL_POA_CLIENT_MAPPING 
				oReader.NextResult();
				while (oReader.Read())
				{
					POAHolderDetails oPOAHolderDtls = new POAHolderDetails();

					if (oReader["ACCT_ID"]!=System.DBNull.Value)	
					{
						oPOAHolderDtls.AcctId = (oReader["ACCT_ID"].ToString() ); 
					}
													
					if (oReader["POA_ID"]!=System.DBNull.Value)	
						oPOAHolderDtls.POAId =  (oReader["POA_ID"].ToString() ); 

					if (oReader["CLIENT_ID"]!=System.DBNull.Value)	
						oPOAHolderDtls.ClientID =  System.Int64.Parse(oReader["CLIENT_ID"].ToString() );

                    Util.WriteTrace(LogPath, LogUser, Page, "EFFECTIVE_FROM_DATE Actual format : " + oReader["EFFECTIVE_FROM_DATE"].ToString());
                    
                    if (oReader["EFFECTIVE_FROM_DATE"]!=System.DBNull.Value)								
						oPOAHolderDtls.EffectiveFrom =  DateTime.Parse(oReader["EFFECTIVE_FROM_DATE"].ToString(), format);
                    Util.WriteTrace(LogPath, LogUser, Page, "EFFECTIVE_FROM_DATE Converted format : " + oPOAHolderDtls.EffectiveFrom);

                    Util.WriteTrace(LogPath, LogUser, Page, "EFFECTIVE_TO_DATE Actual format : " + oReader["EFFECTIVE_TO_DATE"].ToString());
                   
                    if (oReader["EFFECTIVE_TO_DATE"]!=System.DBNull.Value)								
						oPOAHolderDtls.EffectiveTo =  DateTime.Parse(oReader["EFFECTIVE_TO_DATE"].ToString(), format);
                    Util.WriteTrace(LogPath, LogUser, Page, "EFFECTIVE_TO_DATE Converted format : " + oPOAHolderDtls.EffectiveTo);

                    if (oReader["HOLDER_INDICATOR"]!=System.DBNull.Value)	
						oPOAHolderDtls.HolderIndicator = (oReader["HOLDER_INDICATOR"].ToString());
							
					if (oReader["POA_TYPE"]!=System.DBNull.Value)	
						oPOAHolderDtls.GpaBpa  =   (oReader["POA_TYPE"].ToString() );	

					if (oReader["REMARKS"]!=System.DBNull.Value)	
						oPOAHolderDtls.Remarks  =   (oReader["REMARKS"].ToString() );
						
					this.mSignatories.Add(oPOAHolderDtls);							
				}	
				#endregion 

				// Load Client signatories.
				# region load from SIGNATORY_DETAILS 
				oReader.NextResult();
				while (oReader.Read() )
				{
					ClientSignatory oSignatory = new ClientSignatory(); 
					if (oReader["CLIENT_ID"]!=System.DBNull.Value)	
					{
						oSignatory.ClientID =  System.Int64.Parse(oReader["CLIENT_ID"].ToString() ); 
					}												
					if (oReader["SIGNATORY_NO"]!=System.DBNull.Value)	
						oSignatory.Number  =   System.Int32.Parse(oReader["SIGNATORY_NO"].ToString() );						
					if (oReader["SIGNATORY_INDICATOR"]!=System.DBNull.Value)	
						oSignatory.Indicator = System.Int32.Parse(oReader["SIGNATORY_INDICATOR"].ToString() );
					oSignatory.Name =     oReader["SIGNATORY_NAME"].ToString();
					oSignatory.Reference =  oReader["REFERENCE"].ToString();
                    oSignatory.Aadhar = oReader["UNIQUE_IDENTIFICATION_NUMBER"].ToString();
                    oSignatory.IsAadharVerified = oReader["IS_AADHAR_VERIFIED"].ToString();
					this.cSignatories.Add(oSignatory);
				}
				#endregion  

				//Load Trust CMID Mappings
				# region load from BO_TRUST_CMID_MAPPING
				oReader.NextResult();
				while (oReader.Read() )
				{
					TrustCmidMapping CmidMapping = new TrustCmidMapping(); 
					CmidMapping.CMID = Convert.ToString(oReader["CM_ID"]);
					CmidMapping.CMName = Convert.ToString(oReader["CM_NAME"]);
					CmidMapping.ExchangeID = Convert.ToInt32(oReader["EXCHANGE_ID"]);
					CmidMapping.ExchangeName = Convert.ToString(oReader["Exchange_Name"]);
					CmidMapping.IsActive=  Convert.ToString(oReader["IS_ACTIVE"]);
					CmidMapping.LinkedOn=System.DateTime.Parse(Convert.ToString(oReader["LINKED_ON"]));
					if ( oReader["DE_LINKED_ON"]!=System.DBNull.Value)
					CmidMapping.DLinkedOn=System.DateTime.Parse(Convert.ToString(oReader["DE_LINKED_ON"]), format);
                    Util.WriteTrace(LogPath, LogUser, Page, "DE_LINKED_ON Converted format : " + CmidMapping.LinkedOn);

                    this.TrustCMIDMappings.Add(CmidMapping);
				}
				#endregion  
				// Load from DPCLIENT_CBSCUSTOMERID_MAP
				if(oReader.NextResult() && oReader.Read())
				{
					this.CustIdFirstHolder = Convert.ToString(oReader["FIRST_HOLDER_CUSTID"]);
					this.CustIdSecondHolder = Convert.ToString(oReader["SECOND_HOLDER_CUSTID"]);
					this.CustIdThirdHolder = Convert.ToString(oReader["THIRD_HOLDER_CUSTID"]);
				}
                //Added By Chandani on 6-12-2016
                if (oReader.NextResult() && oReader.Read())
                {
                    this.mSecNomineeGuard = true;
                    SecNomineeGaurdian.Title = (oReader["TITLE"] == System.DBNull.Value) ? "" : oReader["TITLE"].ToString().Trim();
                    SecNomineeGaurdian.FirstName = (oReader["FIRSTNAME"] == System.DBNull.Value) ? "" : oReader["FIRSTNAME"].ToString().Trim();
                    SecNomineeGaurdian.MiddleName = (oReader["MIDDLENAME"] == System.DBNull.Value) ? "" : oReader["MIDDLENAME"].ToString().Trim();
                    SecNomineeGaurdian.LastName = (oReader["LASTNAME"] == System.DBNull.Value) ? "" : oReader["LASTNAME"].ToString().Trim();
                    SecNomineeGaurdian.Suffix = (oReader["SUFFIX"] == System.DBNull.Value) ? "" : oReader["SUFFIX"].ToString().Trim();
                    SecNomineeGaurdian.Address.Address1 =
                        (oReader["ADDRESS_1"] == System.DBNull.Value) ? "" : oReader["ADDRESS_1"].ToString().Trim();
                    SecNomineeGaurdian.Address.Address2 =
                        (oReader["ADDRESS_2"] == System.DBNull.Value) ? "" : oReader["ADDRESS_2"].ToString().Trim();
                    SecNomineeGaurdian.Address.Address3 =
                        (oReader["ADDRESS_3"] == System.DBNull.Value) ? "" : oReader["ADDRESS_3"].ToString().Trim();
                    SecNomineeGaurdian.Address.Address4 =
                        (oReader["CITY"] == System.DBNull.Value) ? "" : oReader["CITY"].ToString().Trim();

                    SecNomineeGaurdian.Address.CitySeqNo =
                       (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                    SecNomineeGaurdian.Address.StateISOCode =
                       (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();

                    SecNomineeGaurdian.Address.State =
                        (oReader["STATE"] == System.DBNull.Value) ? "" : oReader["STATE"].ToString().Trim();
                    SecNomineeGaurdian.Address.PhoneInd =
                        (oReader["PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["PHONE_INDICATOR"].ToString().Trim();
                    SecNomineeGaurdian.Address.AltPhoneInd =
                        (oReader["ALT_PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_INDICATOR"].ToString().Trim();
                    SecNomineeGaurdian.Address.AltPhone =
                        (oReader["ALT_PHONE_NO"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_NO"].ToString().Trim();
                    SecNomineeGaurdian.Address.Country =
                        (oReader["COUNTRY"] == System.DBNull.Value) ? "" : oReader["COUNTRY"].ToString().Trim();
                    SecNomineeGaurdian.Address.PIN =
                        (oReader["ZIP"] == System.DBNull.Value) ? "" : oReader["ZIP"].ToString().Trim();
                    SecNomineeGaurdian.Address.Phone =
                        (oReader["PHONE"] == System.DBNull.Value) ? "" : oReader["PHONE"].ToString().Trim();
                    SecNomineeGaurdian.Address.Fax =
                        oReader["FAX"] == System.DBNull.Value ? "" : oReader["FAX"].ToString().Trim();
                    SecNomineeGaurdian.Address.email =
                        oReader["EMAIL_ID"] == System.DBNull.Value ? "" : oReader["EMAIL_ID"].ToString().Trim();
                    SecNomineeGaurdian.Address.usertext1 =
                        oReader["USER_TEXT_1"] == System.DBNull.Value ? "" : oReader["USER_TEXT_1"].ToString().Trim();
                    SecNomineeGaurdian.Address.usertext2 =
                        oReader["USER_TEXT_2"] == System.DBNull.Value ? "" : oReader["USER_TEXT_2"].ToString().Trim();
                    SecNomineeGaurdian.Address.usertext3 =
                        oReader["USER_TEXT_3"] == System.DBNull.Value ? -1 : System.Int32.Parse(oReader["USER_TEXT_3"].ToString());

                    SecNomineeGaurdian.Relationship =
                       (oReader["RELATIONSHIP_CODE"] == System.DBNull.Value) ? "" : oReader["RELATIONSHIP_CODE"].ToString().Trim();

                    SecNomineeGaurdian.Address.CountryCodeISO =
                     (oReader["COUNTRY_CODE"] == System.DBNull.Value) ? "" : oReader["COUNTRY_CODE"].ToString().Trim();

                    SecNomineeGaurdian.Address.PriMobileISD =
                    (oReader["PRI_MOB_ISDCODE"] == System.DBNull.Value) ? "" : oReader["PRI_MOB_ISDCODE"].ToString().Trim();

                    //end 2nd nominee gaurdian
                }
                //3rd nominee Gaurdian
                if (oReader.NextResult() && oReader.Read())
                {
                    this.mThirdNomineeGuard = true;
                    ThirdNomineeGaurdian.Title = (oReader["TITLE"] == System.DBNull.Value) ? "" : oReader["TITLE"].ToString().Trim();
                    ThirdNomineeGaurdian.FirstName = (oReader["FIRSTNAME"] == System.DBNull.Value) ? "" : oReader["FIRSTNAME"].ToString().Trim();
                    ThirdNomineeGaurdian.MiddleName = (oReader["MIDDLENAME"] == System.DBNull.Value) ? "" : oReader["MIDDLENAME"].ToString().Trim();
                    ThirdNomineeGaurdian.LastName = (oReader["LASTNAME"] == System.DBNull.Value) ? "" : oReader["LASTNAME"].ToString().Trim();
                    ThirdNomineeGaurdian.Suffix = (oReader["SUFFIX"] == System.DBNull.Value) ? "" : oReader["SUFFIX"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.Address1 =
                        (oReader["ADDRESS_1"] == System.DBNull.Value) ? "" : oReader["ADDRESS_1"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.Address2 =
                        (oReader["ADDRESS_2"] == System.DBNull.Value) ? "" : oReader["ADDRESS_2"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.Address3 =
                        (oReader["ADDRESS_3"] == System.DBNull.Value) ? "" : oReader["ADDRESS_3"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.Address4 =
                        (oReader["CITY"] == System.DBNull.Value) ? "" : oReader["CITY"].ToString().Trim();

                    ThirdNomineeGaurdian.Address.CitySeqNo =
                       (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.StateISOCode =
                       (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();

                    ThirdNomineeGaurdian.Address.State =
                        (oReader["STATE"] == System.DBNull.Value) ? "" : oReader["STATE"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.PhoneInd =
                        (oReader["PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["PHONE_INDICATOR"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.AltPhoneInd =
                        (oReader["ALT_PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_INDICATOR"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.AltPhone =
                        (oReader["ALT_PHONE_NO"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_NO"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.Country =
                        (oReader["COUNTRY"] == System.DBNull.Value) ? "" : oReader["COUNTRY"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.PIN =
                        (oReader["ZIP"] == System.DBNull.Value) ? "" : oReader["ZIP"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.Phone =
                        (oReader["PHONE"] == System.DBNull.Value) ? "" : oReader["PHONE"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.Fax =
                        oReader["FAX"] == System.DBNull.Value ? "" : oReader["FAX"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.email =
                        oReader["EMAIL_ID"] == System.DBNull.Value ? "" : oReader["EMAIL_ID"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.usertext1 =
                        oReader["USER_TEXT_1"] == System.DBNull.Value ? "" : oReader["USER_TEXT_1"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.usertext2 =
                        oReader["USER_TEXT_2"] == System.DBNull.Value ? "" : oReader["USER_TEXT_2"].ToString().Trim();
                    ThirdNomineeGaurdian.Address.usertext3 =
                        oReader["USER_TEXT_3"] == System.DBNull.Value ? -1 : System.Int32.Parse(oReader["USER_TEXT_3"].ToString());

                    ThirdNomineeGaurdian.Relationship =
                        (oReader["RELATIONSHIP_CODE"] == System.DBNull.Value) ? "" : oReader["RELATIONSHIP_CODE"].ToString().Trim();

                    ThirdNomineeGaurdian.Address.CountryCodeISO =
                        (oReader["COUNTRY_CODE"] == System.DBNull.Value) ? "" : oReader["COUNTRY_CODE"].ToString().Trim();

                    ThirdNomineeGaurdian.Address.PriMobileISD =
                       (oReader["PRI_MOB_ISDCODE"] == System.DBNull.Value) ? "" : oReader["PRI_MOB_ISDCODE"].ToString().Trim();
                }
                //end 3rd nominee Gaurdian

                ///////////////kajal 2nd nominee
                if (oReader.NextResult() && oReader.Read())
                {
                    this.NSECFlag = true;
                    this.NGFlagNone = false;
                    if (oReader["TITLE"] != System.DBNull.Value)
                        this.SecNominee.Title = oReader["TITLE"].ToString().Trim();

                    this.SecNominee.FirstName =
                        (oReader["FIRSTNAME"] == System.DBNull.Value) ? "" : oReader["FIRSTNAME"].ToString().Trim();
                    this.SecNominee.MiddleName =
                        (oReader["MIDDLENAME"] == System.DBNull.Value) ? "" : oReader["MIDDLENAME"].ToString().Trim();
                    this.SecNominee.LastName =
                        (oReader["LASTNAME"] == System.DBNull.Value) ? "" : oReader["LASTNAME"].ToString().Trim();
                    this.SecNominee.Suffix =
                        (oReader["SUFFIX"] == System.DBNull.Value) ? "" : oReader["SUFFIX"].ToString().Trim();

                    SecNominee.Address.Address1 =
                        (oReader["ADDRESS_1"] == System.DBNull.Value) ? "" : oReader["ADDRESS_1"].ToString().Trim();
                    SecNominee.Address.Address2 =
                        (oReader["ADDRESS_2"] == System.DBNull.Value) ? "" : oReader["ADDRESS_2"].ToString().Trim();
                    SecNominee.Address.Address3 =
                        (oReader["ADDRESS_3"] == System.DBNull.Value) ? "" : oReader["ADDRESS_3"].ToString().Trim();
                    SecNominee.Address.City =
                        (oReader["CITY"] == System.DBNull.Value) ? "" : oReader["CITY"].ToString().Trim();

                    SecNominee.Address.CitySeqNo =
                      (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                    SecNominee.Address.StateISOCode =
                       (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();

                    SecNominee.Address.State =
                        (oReader["STATE"] == System.DBNull.Value) ? "" : oReader["STATE"].ToString().Trim();
                    SecNominee.Address.PhoneInd =
                        (oReader["PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["PHONE_INDICATOR"].ToString().Trim();
                    SecNominee.Address.AltPhoneInd =
                        (oReader["ALT_PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_INDICATOR"].ToString().Trim();
                    SecNominee.Address.AltPhone =
                        (oReader["ALT_PHONE_NO"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_NO"].ToString().Trim();
                    SecNominee.Address.Country =
                        (oReader["COUNTRY"] == System.DBNull.Value) ? "" : oReader["COUNTRY"].ToString().Trim();
                    SecNominee.Address.PIN =
                        (oReader["ZIP"] == System.DBNull.Value) ? "" : oReader["ZIP"].ToString().Trim();
                    SecNominee.Address.Phone =
                        (oReader["PHONE"] == System.DBNull.Value) ? "" : oReader["PHONE"].ToString().Trim();
                    SecNominee.Address.Fax =
                        oReader["FAX"] == System.DBNull.Value ? "" : oReader["FAX"].ToString().Trim();
                    SecNominee.Address.email =
                        oReader["EMAIL_ID"] == System.DBNull.Value ? "" : oReader["EMAIL_ID"].ToString().Trim();


                    SecNominee.DOB =
                    (oReader["DATE_OF_BIRTH"] == System.DBNull.Value) ? System.DateTime.MinValue : DateTime.Parse(oReader["DATE_OF_BIRTH"].ToString(), format);
                   
                    SecNominee.PAN = (oReader["PAN"] == System.DBNull.Value) ? "" : oReader["PAN"].ToString().Trim();
                    SecNominee.AadharId = (oReader["UNIQUE_IDENTIFICATION_NUMBER"] == System.DBNull.Value) ? "" : oReader["UNIQUE_IDENTIFICATION_NUMBER"].ToString().Trim();
                    SecNominee.AadharVaultRefNo = (oReader["AADHAR_VAULT_NO"] == System.DBNull.Value) ? "" : oReader["AADHAR_VAULT_NO"].ToString().Trim();
                    this.SecNominee.SharePercentage = (oReader["SHARE_PERCENTAGE"] == System.DBNull.Value) ? 0 : System.Decimal.Parse(oReader["SHARE_PERCENTAGE"].ToString());
                    if (oReader["RESIDUAL_SECURITIES_FLAG"] != System.DBNull.Value)
                        this.SecNominee.ResidualSecuritiesFlag = oReader["RESIDUAL_SECURITIES_FLAG"].ToString();

                    if (oReader["OTHER_BANK_ACCT_NO"] != System.DBNull.Value)
                        this.SecNominee.OtherBankAcctNo = oReader["OTHER_BANK_ACCT_NO"].ToString();
                    if (oReader["OTHER_BANK_CODE"] != System.DBNull.Value)
                        this.SecNominee.OtherBankCode = oReader["OTHER_BANK_CODE"].ToString();
                    if (oReader["OTHER_BANK_NAME"] != System.DBNull.Value)
                        this.SecNominee.OtherBankName = oReader["OTHER_BANK_NAME"].ToString();
                    if (oReader["OTHER_CLIENT_ID"] != System.DBNull.Value)
                        this.SecNominee.OtherClientId = oReader["OTHER_CLIENT_ID"].ToString();
                    if (oReader["OTHER_BANK_ACCT_TYPE"] != System.DBNull.Value)
                        this.SecNominee.OtherBankAcctType = System.Int32.Parse(oReader["OTHER_BANK_ACCT_TYPE"].ToString());
                    //SecNominee.IsMinor = (oReader["IS_MINOR"].ToString() == "Y");
                    if (oReader["IS_MINOR"].ToString().CompareTo("Y") == 0)
                        SecNominee.IsMinor = true;
                    else
                        SecNominee.IsMinor = false;
                    SecNominee.Relationship =
                        (oReader["RELATIONSHIP_CODE"] == System.DBNull.Value) ? "" : oReader["RELATIONSHIP_CODE"].ToString().Trim();

                    SecNominee.Address.CountryCodeISO =
                       oReader["COUNTRY_CODE"] == System.DBNull.Value ? "" : oReader["COUNTRY_CODE"].ToString().Trim();
                    SecNominee.Address.PriMobileISD =
                         oReader["PRI_MOB_ISDCODE"] == System.DBNull.Value ? "" : oReader["PRI_MOB_ISDCODE"].ToString().Trim();
                }
                
                //end of 2nd nominee

                /////////////// 3rd nominee

                if (oReader.NextResult() && oReader.Read())
                {
                    this.NThirdFlag = true;
                    this.NGFlagNone = false;
                    ThirdNominee.Title =
                        (oReader["TITLE"] == System.DBNull.Value) ? "" : oReader["TITLE"].ToString().Trim();

                    ThirdNominee.FirstName =
                        (oReader["FIRSTNAME"] == System.DBNull.Value) ? "" : oReader["FIRSTNAME"].ToString().Trim();
                    ThirdNominee.MiddleName =
                        (oReader["MIDDLENAME"] == System.DBNull.Value) ? "" : oReader["MIDDLENAME"].ToString().Trim();
                    ThirdNominee.LastName =
                        (oReader["LASTNAME"] == System.DBNull.Value) ? "" : oReader["LASTNAME"].ToString().Trim();
                    ThirdNominee.Suffix =
                        (oReader["SUFFIX"] == System.DBNull.Value) ? "" : oReader["SUFFIX"].ToString().Trim();

                    ThirdNominee.Address.Address1 =
                        (oReader["ADDRESS_1"] == System.DBNull.Value) ? "" : oReader["ADDRESS_1"].ToString().Trim();
                    ThirdNominee.Address.Address2 =
                        (oReader["ADDRESS_2"] == System.DBNull.Value) ? "" : oReader["ADDRESS_2"].ToString().Trim();
                    ThirdNominee.Address.Address3 =
                        (oReader["ADDRESS_3"] == System.DBNull.Value) ? "" : oReader["ADDRESS_3"].ToString().Trim();
                    ThirdNominee.Address.City =
                        (oReader["CITY"] == System.DBNull.Value) ? "" : oReader["CITY"].ToString().Trim();

                    ThirdNominee.Address.CitySeqNo =
                    (oReader["CITY_SEQNO"] == System.DBNull.Value) ? "" : oReader["CITY_SEQNO"].ToString().Trim();
                    ThirdNominee.Address.StateISOCode =
                       (oReader["STATE_CODE"] == System.DBNull.Value) ? "" : oReader["STATE_CODE"].ToString().Trim();


                    ThirdNominee.Address.State =
                        (oReader["STATE"] == System.DBNull.Value) ? "" : oReader["STATE"].ToString().Trim();
                    ThirdNominee.Address.PhoneInd =
                        (oReader["PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["PHONE_INDICATOR"].ToString().Trim();
                    ThirdNominee.Address.AltPhoneInd =
                        (oReader["ALT_PHONE_INDICATOR"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_INDICATOR"].ToString().Trim();
                    ThirdNominee.Address.AltPhone =
                        (oReader["ALT_PHONE_NO"] == System.DBNull.Value) ? "" : oReader["ALT_PHONE_NO"].ToString().Trim();
                    ThirdNominee.Address.Country =
                        (oReader["COUNTRY"] == System.DBNull.Value) ? "" : oReader["COUNTRY"].ToString().Trim();
                    ThirdNominee.Address.PIN =
                        (oReader["ZIP"] == System.DBNull.Value) ? "" : oReader["ZIP"].ToString().Trim();
                    ThirdNominee.Address.Phone =
                        (oReader["PHONE"] == System.DBNull.Value) ? "" : oReader["PHONE"].ToString().Trim();
                    ThirdNominee.Address.Fax =
                        oReader["FAX"] == System.DBNull.Value ? "" : oReader["FAX"].ToString().Trim();
                    ThirdNominee.Address.email =
                        oReader["EMAIL_ID"] == System.DBNull.Value ? "" : oReader["EMAIL_ID"].ToString().Trim();

                    ThirdNominee.DOB =
                        (oReader["DATE_OF_BIRTH"] == System.DBNull.Value) ? System.DateTime.MinValue : DateTime.Parse(oReader["DATE_OF_BIRTH"].ToString(), format);
                  

                    ThirdNominee.PAN = (oReader["PAN"] == System.DBNull.Value) ? "" : oReader["PAN"].ToString().Trim();
                    ThirdNominee.AadharId = (oReader["UNIQUE_IDENTIFICATION_NUMBER"] == System.DBNull.Value) ? "" : oReader["UNIQUE_IDENTIFICATION_NUMBER"].ToString().Trim();
                    ThirdNominee.AadharVaultRefNo = (oReader["AADHAR_VAULT_NO"] == System.DBNull.Value) ? "" : oReader["AADHAR_VAULT_NO"].ToString().Trim();
                    this.ThirdNominee.SharePercentage = (oReader["SHARE_PERCENTAGE"] == System.DBNull.Value) ? 0 : System.Decimal.Parse(oReader["SHARE_PERCENTAGE"].ToString());
                    if (oReader["RESIDUAL_SECURITIES_FLAG"] != System.DBNull.Value)
                        this.ThirdNominee.ResidualSecuritiesFlag = oReader["RESIDUAL_SECURITIES_FLAG"].ToString();

                    if (oReader["OTHER_BANK_ACCT_NO"] != System.DBNull.Value)
                        this.ThirdNominee.OtherBankAcctNo = oReader["OTHER_BANK_ACCT_NO"].ToString();
                    if (oReader["OTHER_BANK_CODE"] != System.DBNull.Value)
                        this.ThirdNominee.OtherBankCode = oReader["OTHER_BANK_CODE"].ToString();
                    if (oReader["OTHER_BANK_NAME"] != System.DBNull.Value)
                        this.ThirdNominee.OtherBankName = oReader["OTHER_BANK_NAME"].ToString();
                    if (oReader["OTHER_CLIENT_ID"] != System.DBNull.Value)
                        this.ThirdNominee.OtherClientId = oReader["OTHER_CLIENT_ID"].ToString();
                    if (oReader["OTHER_BANK_ACCT_TYPE"] != System.DBNull.Value)
                        this.ThirdNominee.OtherBankAcctType = System.Int32.Parse(oReader["OTHER_BANK_ACCT_TYPE"].ToString());

                    if (oReader["IS_MINOR"].ToString().CompareTo("Y") == 0)
                        ThirdNominee.IsMinor = true;
                    else
                        ThirdNominee.IsMinor = false;
                    ThirdNominee.Relationship =
                      (oReader["RELATIONSHIP_CODE"] == System.DBNull.Value) ? "" : oReader["RELATIONSHIP_CODE"].ToString().Trim();

                    ThirdNominee.Address.CountryCodeISO =
                      oReader["COUNTRY_CODE"] == System.DBNull.Value ? "" : oReader["COUNTRY_CODE"].ToString().Trim();
                    ThirdNominee.Address.PriMobileISD =
                         oReader["PRI_MOB_ISDCODE"] == System.DBNull.Value ? "" : oReader["PRI_MOB_ISDCODE"].ToString().Trim();

                }
                //end of 3rd nominee
                				
                //End
				string branchName = getChargesBnkBranchName(Holder.ChargeBankAccnt.BranchCode);
				Holder.ChargeBankAccnt.BranchName = branchName;
				string bankName  =  getChargesBnkName(Holder.ChargeBankAccnt.BranchCode);
				Holder.ChargeBankAccnt.BankName = bankName;

				return(true);	
			}
			catch (Exception ex)
			{
				this.mLastError ="[CDSLComponent :"+ ex.Message+ " ]" ;
                Util.WriteTrace(LogPath, LogUser, Page, "LoadDetails Exception: " + ex.Message);
                return (false);
			}
			finally
			{
				oReader.Close();
			}
            Util.WriteTrace(LogPath, LogUser, Page, "LoadDetails End");
        }
		public override bool Initialise()
		{
            Util.WriteTrace(LogPath, LogUser, Page, "Initialise Start");
            try 
			{			
				this.AcctID = this.mAcctID ;
				
				this.StatusCode = this.GetTransactionStatus();
                Util.WriteTrace(LogPath, LogUser, Page, "Initialise End");
                return (true);
			}
			catch (Exception ex)
			{				
				this.mLastError = ex.Message ;
                Util.WriteTrace(LogPath, LogUser, Page, "Initialise Exception: "+ex.Message);
                return (false);
			}
		}

		public bool InitialiseNew()
		{
			try 
			{			
				this.AcctID = this.mAcctID ;				
				this.StatusCode = this.GetTransactionStatusNew();	
				return (true);
			}
			catch (Exception ex)
			{				
				this.mLastError = ex.Message ; 
				return (false);
			}
		}

		public string GetXML()
		{	
			string responseXML = "";
			responseXML  = "<ACCOUNT>";
			responseXML += "<ACCT_TYPE>" + this.AccntTypeCode+"</ACCT_TYPE>" ;
			responseXML += "<ACCOUNT_GROUP>"  + this.mGroup + "</ACCOUNT_GROUP>"  ;
			responseXML += "<ACCT_ID>"  + this.mAcctID +"</ACCT_ID>" ;
			responseXML += "<ACCT_SUBTYPE >"  + this.mAccntSubTypeCode +"</ACCT_SUBTYPE>" ;
			responseXML += "<PRODUCT_CODE>"  + this.mProductCode+"</PRODUCT_CODE>" ;
			responseXML += "<BILL_SCHEME>"  + this.mBillRateCode+"</BILL_SCHEME>" ;
			responseXML += "<BRANCH>"  + this.mBranchCode +"</BRANCH>" ;								
			responseXML += "<FAX_INDEMNITY>"  + this.mFaxIndemnity  +"</FAX_INDEMNITY>" ;
			responseXML += "<FIRST_HOLDER>"  + this.mHolder.getXML() +"</FIRST_HOLDER>" ;
			responseXML += "<SEC_HOLDER>"  + this.mSecondHolder.getXML() +"</SEC_HOLDER>" ;
			responseXML += "<TRD_HOLDER>"  + this.mThirdHolder.getXML() +"</TRD_HOLDER>" ;
			responseXML += "<NOMINEE>" + this.mNominee.getXML() +"</NOMINEE>" ;
			responseXML += "<GUARDIAN>"  + this.mGuardian.getXML() +"</GUARDIAN>" ;	
			responseXML += "<POA>"  + this.POAholder.getHolderXML()+"</POA>" ;	
			
			responseXML += "<NOMINEE_GUARDIAN_INDICATOR>"+ this.mNFlag.ToString().ToLower()+"</NOMINEE_GUARDIAN_INDICATOR>" ;	
			
			responseXML += "</ACCOUNT>";
			return (responseXML); 	
		}
		
		# endregion 	
		private System.ComponentModel.Container components = null;
		public CDSLSimpleAcct()
		{
			InitializeComponent();
		}	
		public CDSLSimpleAcct(string AccountID)
		{
			this.mAcctID = AccountID;		
			
		}				

		public CDSLSimpleAcct(System.ComponentModel.IContainer container)
		{
			container.Add(this);
			InitializeComponent();	
		}	

		private string getChargesBnkName(string chargeBankId)
		{
            Util.WriteTrace(LogPath, LogUser, Page, "getChargesBnkName Start");
            string query = "";			
			string bankName = "";
			query =		"SELECT TOP 1 BANK_NAME FROM  BANK_MASTER BM JOIN BANK_BRANCH_MASTER BBM on BM.BANK_CODE  = BBM.BANK_CODE" 
				+ " AND  BRANCH_CODE  = '"+ chargeBankId+ "'"; 				
			SqlCommand oComm = new SqlCommand();					
			try 
			{					
				oComm.CommandText = query; 					
				oComm.Connection = this.mConnSys ; 
				if (oComm.ExecuteScalar()!= System.DBNull.Value)  
					bankName = oComm.ExecuteScalar().ToString().Trim();
				else 
				{
					bankName = "" ;
					throw new ApplicationException("No Bank Name exists for id " + chargeBankId ) ;
				}
                Util.WriteTrace(LogPath, LogUser, Page, "getChargesBnkName End");
                return bankName ;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
                Util.WriteTrace(LogPath, LogUser, Page, "getChargesBnkName Exception: "+ ex.Message);
                return "" ;
			}		
		}
		private string getChargesBnkBranchName(string chargeBankId)
		{
            Util.WriteTrace(LogPath, LogUser, Page, "getChargesBnkBranchName Start");
            string query = "";			
			string bankName = "";
			query = 	"SELECT TOP 1 BRANCH_NAME FROM  BANK_BRANCH_MASTER  WHERE BRANCH_CODE = '"+ chargeBankId+ "'"; 			
			SqlCommand oComm = new SqlCommand();					
			try 
			{					
				oComm.CommandText = query; 					
				oComm.Connection = this.mConnSys ; 
				if (oComm.ExecuteScalar()!= System.DBNull.Value)  
					bankName = oComm.ExecuteScalar().ToString().Trim();
				else 
				{
					bankName = "" ;
					throw new ApplicationException("No Bank Branch Name exists for id " + chargeBankId ) ;
				}
                Util.WriteTrace(LogPath, LogUser, Page, "getChargesBnkBranchName End");
                return bankName ;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
                Util.WriteTrace(LogPath, LogUser, Page, "getChargesBnkBranchName Exception: " + ex.Message);
                return "" ;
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
		public bool UpdateCancelledAccts()
		{
			try
			{
				SqlCommand oCommand=new SqlCommand ();

				string StrCanQuery="SELECT * FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID  = '"+ this.mAcctID +"' AND STATUS_CODE in(1003,1013)";
				oCommand.CommandText =  StrCanQuery ;	

				oCommand.Connection=this.mConnCdsl;
				SqlDataAdapter dtApt=new SqlDataAdapter (oCommand);
				DataSet ds=new DataSet ();
				dtApt.Fill(ds);
				
				if(ds.Tables[0].Rows.Count > 0)
				{
					oCommand.CommandText = "DELETE NR FROM "
						+ "TMP_BO_CLIENT_MASTER BCM JOIN TMP_NOMINEE_REGISTER NR "
						+ "ON NR.ACCT_ID=BCM.ACCT_ID "
						+ "WHERE BCM.ACCT_ID= '"+ this.mAcctID +"' " ;

					oCommand.Connection = this.mConnCdsl ;	
					oCommand.ExecuteScalar();				
					
					oCommand.CommandText ="DELETE ACD FROM "
						+ "TMP_BO_CLIENT_MASTER BCM JOIN TMP_ACCT_CORRESPONDANCE_DETAILS ACD "
						+ "ON ACD.ACCT_ID=BCM.ACCT_ID "
						+ "WHERE BCM.ACCT_ID= '"+ this.mAcctID +"' ";
					
					oCommand.ExecuteScalar();				
					
					oCommand.CommandText = "DELETE BCOD FROM "
						+ "TMP_BO_CLIENT_MASTER BCM JOIN TMP_BO_CLIENT_MASTER_OTHER_DETAILS BCOD "
						+ "ON BCOD.ACCT_ID=BCM.ACCT_ID "
						+ "WHERE BCM.ACCT_ID= '"+ this.mAcctID +"' ";

					oCommand.ExecuteScalar();				
					
					oCommand.CommandText ="DELETE FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID= '"+ this.mAcctID +"' ";

					oCommand.ExecuteScalar();				
					return true;
				}
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError	= this.mLastError+ ex.Message ; 			
				return false;
			}
		}


		/// Set Status Code.	
		public bool SetStatus(int Status) 
		{
			string statusUpdate  = "" ;
			statusUpdate  =  "UPDATE TMP_BO_CLIENT_MASTER SET STATUS_CODE = "+ Status  +" WHERE ACCT_ID = '" + this.mAcctID + "'" ;
			try 
			{
				SqlCommand oComm = new SqlCommand ();
				oComm.Connection = this.mConnCdsl;
				if(this.Transaction != null) 
					oComm.Transaction = this.Transaction; 
				oComm.CommandText = statusUpdate;
				oComm.ExecuteNonQuery();
				return(true );
			}
			catch (Exception ex)
			{
				try
				{
					this.Transaction.Rollback(); 
					return (true);
				}
				catch(Exception Ex)
				{
					this.mLastError	= this.mLastError+ ex.Message ;
					return (false);
				}
			}
 
		}

		public override bool Update(string sUserId, ref DataSet dsValidatedAcctDetails)
		{
			string RetMsg = "";
			string sSourceAppUniqueId = DateTime.Now.ToString("yyyyMMddhhmmssfff");
			string RegisterOnly ="N";
			if (this.StatusCode == AccountManager.STATE_REGISTERED_AT_BO)
				RegisterOnly="Y";
			// Insert data in temporary tables
			if(ManageAcctOpeningTempData(this, sSourceAppUniqueId, "INDIVIDUAL", sUserId, ref RetMsg))
			{
				// Validate data in temporary tables
				AccountManager oAcctMngr = new AccountManager();
				oAcctMngr.ConnCdsl = this.ConnCdsl;
				oAcctMngr.Transaction = this.Transaction;
				if(oAcctMngr.ValidateAcctOpeningTempData(sUserId,sSourceAppUniqueId,this.AcctID,ref dsValidatedAcctDetails, ref RetMsg,RegisterOnly))
					return true;
			}
			return false;
		}

		public bool ManageAcctOpeningTempData(CDSLSimpleAcct oAcct, string sSourceAppUniqueId, string sAccountType, string sUserId, ref string RetMsg)
		{
			string RetVal = "";
			try
			{
				SqlCommand oCommAcct = new SqlCommand("PRC_ACOPEN_MANAGETEMPDATA",ConnCdsl);
				oCommAcct.CommandType = CommandType.StoredProcedure;
				oCommAcct.Transaction = this.Transaction;

				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Before Main Parameters");
				#region Main Parameters
				oCommAcct.Parameters.Add("@SOURCE_APP_UNIQUE_ID",SqlDbType.VarChar,20).Value = sSourceAppUniqueId;
				oCommAcct.Parameters.Add("@ACCOUNT_TYPE",SqlDbType.VarChar,10).Value = sAccountType;
				
				if(oAcct.ClientId != 0)
					oCommAcct.Parameters.Add("@CLIENT_ID",SqlDbType.Decimal,16).Value = oAcct.ClientId;
				else
					oCommAcct.Parameters.Add("@CLIENT_ID",SqlDbType.Decimal,16).Value = DBNull.Value;
				
				oCommAcct.Parameters.Add("@SOURCE_APP_ID",SqlDbType.Int).Value = 0; // DEMATRIX
				oCommAcct.Parameters.Add("@PROCESS_TOKEN_BATCH_NO",SqlDbType.VarChar,15).Value = DBNull.Value;
				oCommAcct.Parameters.Add("@REQUEST_TYPE",SqlDbType.VarChar,10).Value = "SETUP"; // default value is SETUP
				oCommAcct.Parameters.Add("@MODIFIED_FOR",SqlDbType.Int).Value = DBNull.Value;
				oCommAcct.Parameters.Add("@ENTRY_BY",SqlDbType.VarChar,8).Value = sUserId;
				#endregion
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","After Main Parameters");

				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Before Output Parameters");
				#region Output Parameters
				oCommAcct.Parameters.Add("@RETVAL",SqlDbType.VarChar,5).Direction = ParameterDirection.Output;
				oCommAcct.Parameters.Add("@RETMSG",SqlDbType.VarChar,1000).Direction = ParameterDirection.Output;
				#endregion
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","After Output Parameters");

				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Before First Holder Parameters");
				#region First Holder Details
				if(oAcct.Holder != null)
				{
					oCommAcct.Parameters.Add("@FIRST_HOLDER_TITLE",SqlDbType.VarChar,10).Value = oAcct.Holder.Title;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FIRST_NAME",SqlDbType.VarChar,100).Value = oAcct.Holder.FirstName;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_MIDDLE_NAME",SqlDbType.VarChar,20).Value = oAcct.Holder.MiddleName;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LAST_NAME",SqlDbType.VarChar,20).Value = oAcct.Holder.LastName;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_SUFFIX",SqlDbType.VarChar,10).Value = oAcct.Holder.Suffix;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FATHER_HUSBANDS_NAME",SqlDbType.VarChar,50).Value = oAcct.Holder.FthrHsbndName;
					if(oAcct.Holder.DOB != DateTime.MinValue)
						oCommAcct.Parameters.Add("@FIRST_HOLDER_DOB",SqlDbType.DateTime).Value = oAcct.Holder.DOB;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_IS_MINOR",SqlDbType.VarChar,1).Value = oAcct.Holder.IsMinor ? "Y" : "N";
					oCommAcct.Parameters.Add("@FIRST_HOLDER_SEX_CODE",SqlDbType.VarChar,1).Value = oAcct.Holder.Gender;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_ADDRESS_1",SqlDbType.VarChar,55).Value = oAcct.Holder.Address.Address1;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_ADDRESS_2",SqlDbType.VarChar,55).Value = oAcct.Holder.Address.Address2;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_ADDRESS_3",SqlDbType.VarChar,55).Value = oAcct.Holder.Address.Address3;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CITY",SqlDbType.VarChar,25).Value = oAcct.Holder.Address.City;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_CITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.Holder.Address.CitySeqNo;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_STATE_CODE", SqlDbType.VarChar, 6).Value = oAcct.Holder.Address.StateISOCode;

                    oCommAcct.Parameters.Add("@FIRST_HOLDER_STATE",SqlDbType.VarChar,25).Value = oAcct.Holder.Address.State;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_COUNTRY",SqlDbType.VarChar,25).Value = oAcct.Holder.Address.Country;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_PIN",SqlDbType.VarChar,10).Value = oAcct.Holder.Address.PIN;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.Holder.Address.PhoneInd;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_PHONE",SqlDbType.VarChar,17).Value = oAcct.Holder.Address.Phone;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_ALT_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.Holder.Address.AltPhoneInd;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_ALT_PHONE_NO",SqlDbType.VarChar,17).Value = oAcct.Holder.Address.AltPhone;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_ADD_PHONE_NO",SqlDbType.VarChar,17).Value = oAcct.Holder.Address.AddPhone;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FAX",SqlDbType.VarChar,17).Value = oAcct.Holder.Address.Fax;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_EMAIL_ID",SqlDbType.VarChar,50).Value = oAcct.Holder.Address.email;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_SEC_EMAIL_ID", SqlDbType.VarChar, 50).Value = oAcct.Holder.Address.SecondaryEmail;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_PAN_EXMPT_FLAG",SqlDbType.VarChar,1).Value = (oAcct.Holder.PAN == "EXMPT1234E") ? "Y" : "N";
					oCommAcct.Parameters.Add("@FIRST_HOLDER_PAN",SqlDbType.VarChar,10).Value = oAcct.Holder.PAN;
					//oCommAcct.Parameters.Add("@FIRST_HOLDER_PAN_FLAG",SqlDbType.VarChar,1).Value = DBNull.Value;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_IT_CIRCLE",SqlDbType.VarChar,15).Value = oAcct.Holder.ITCircleWardDistrict;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_USER_TEXT_1",SqlDbType.VarChar,50).Value = oAcct.Holder.Address.usertext1;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_USER_TEXT_2",SqlDbType.VarChar,50).Value = oAcct.Holder.Address.usertext2;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_USER_TEXT_3",SqlDbType.VarChar,50).Value = oAcct.Holder.Address.usertext3;
					oCommAcct.Parameters.Add("@PRODUCT_CODE",SqlDbType.Int).Value = oAcct.ProductCode;
					oCommAcct.Parameters.Add("@CATEGORY_CODE",SqlDbType.Int).Value = oAcct.CategoryCode;
					oCommAcct.Parameters.Add("@ACCT_TYPE_CODE",SqlDbType.Int).Value = oAcct.AccntTypeCode;
					oCommAcct.Parameters.Add("@ACCT_SUBTYPE_CODE",SqlDbType.Int).Value = oAcct.AccntSubTypeCode;
					oCommAcct.Parameters.Add("@OCCUPATION",SqlDbType.VarChar,4).Value = oAcct.Holder.Occupation;
					oCommAcct.Parameters.Add("@ANNUAL_INCOME_CODE",SqlDbType.Int).Value = oAcct.Holder.AnnualIncomeCode;
					oCommAcct.Parameters.Add("@EDUCATION_DEGREE",SqlDbType.VarChar,4).Value = oAcct.Holder.EduCode;
					oCommAcct.Parameters.Add("@GEOGRAPHICAL_CODE",SqlDbType.VarChar,4).Value = oAcct.Holder.GeoCode;
					oCommAcct.Parameters.Add("@LANGUAGE_CODE",SqlDbType.Int).Value = oAcct.LanguageCode;
					oCommAcct.Parameters.Add("@NATIONALITY_CODE",SqlDbType.VarChar,3).Value = oAcct.Holder.Nationality;
					//oCommAcct.Parameters.Add("@STAFF_RELATIVE",SqlDbType.VarChar,1).Value = DBNull.Value;
					//oCommAcct.Parameters.Add("@STAFF_CODE",SqlDbType.VarChar,10).Value = DBNull.Value;
					oCommAcct.Parameters.Add("@CC_ID",SqlDbType.Int).Value = oAcct.Holder.CCCH;
					oCommAcct.Parameters.Add("@CM_ID",SqlDbType.VarChar,8).Value = oAcct.Holder.CMID;
					oCommAcct.Parameters.Add("@STOCK_EXCHANGE",SqlDbType.Int).Value = oAcct.Holder.StockExchange;
					oCommAcct.Parameters.Add("@TRADING_ID",SqlDbType.VarChar,15).Value = oAcct.Holder.TradingID;
					oCommAcct.Parameters.Add("@TAX_DEDUCT_CODE",SqlDbType.Int).Value = oAcct.Holder.TDS;
					oCommAcct.Parameters.Add("@STATEMENT_CYCLE",SqlDbType.VarChar,2).Value = oAcct.StatementFrequncy;
					oCommAcct.Parameters.Add("@SETT_PLANNING_FLAG",SqlDbType.VarChar,1).Value = oAcct.BoSettlementFlag;
					oCommAcct.Parameters.Add("@PURCH_CONFIRM_WAIVER",SqlDbType.VarChar,1).Value = oAcct.CreditWithoutCnfm ? "Y" : "N";
					oCommAcct.Parameters.Add("@ELECTRONIC_CONFIRMATION",SqlDbType.VarChar,1).Value = oAcct.Holder.DividentBankAccnt.ECS ? "Y" : "N";
					oCommAcct.Parameters.Add("@ECS_MANDATE",SqlDbType.VarChar,1).Value = oAcct.Holder.DividentBankAccnt.ECS ? "Y" : "N";
					oCommAcct.Parameters.Add("@DIV_BANK_ACNO",SqlDbType.VarChar,20).Value = oAcct.Holder.DividentBankAccnt.AccountNumber;
					oCommAcct.Parameters.Add("@DIV_BANK_CODE",SqlDbType.VarChar,12).Value = oAcct.Holder.DividentBankAccnt.BankCode;
					oCommAcct.Parameters.Add("@IFSC",SqlDbType.VarChar,11).Value = oAcct.IFSC;
					oCommAcct.Parameters.Add("@DIV_BANK_CURRENCY",SqlDbType.Int).Value = oAcct.Holder.DividentBankAccnt.Currency;
					oCommAcct.Parameters.Add("@DIV_BANK_AC_TYPE",SqlDbType.Int).Value = oAcct.Holder.DividentBankAccnt.AccountType;
					oCommAcct.Parameters.Add("@SECURITY_ACCESS_CODE",SqlDbType.Int).Value = oAcct.Holder.SecurityAccessCode;
					oCommAcct.Parameters.Add("@RBI_REFNO",SqlDbType.VarChar,30).Value = oAcct.Holder.RBIRefNumber;
					if(oAcct.Holder.RBIApprovalDate != DateTime.MinValue)
						oCommAcct.Parameters.Add("@RBI_APPROV_DATE",SqlDbType.DateTime).Value = oAcct.Holder.RBIApprovalDate;
					oCommAcct.Parameters.Add("@SEBI_REG_NO",SqlDbType.VarChar,24).Value = oAcct.Holder.SEBIRegistration;
					oCommAcct.Parameters.Add("@BRANCH_CODE",SqlDbType.VarChar,6).Value = oAcct.BranchCode;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_PRI_MOB_ISDCODE", SqlDbType.VarChar, 6).Value = oAcct.Holder.Address.PriMobileISD;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_COUNTRY_CODE", SqlDbType.VarChar, 2).Value = oAcct.Holder.Address.CountryCodeISO;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_SEC_ISDCODE", SqlDbType.VarChar, 6).Value = oAcct.Holder.Address.SecPhoneISD;
                }
				#endregion
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","After First Holder Parameters");
			
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Before Second Holder Parameters");
				#region Second Holder Details
				if(oAcct.SecondHolder != null && oAcct.SecondHolder.FirstName != "")
				{
					oCommAcct.Parameters.Add("@SECOND_HOLDER_TITLE",SqlDbType.VarChar,10).Value = oAcct.SecondHolder.Title;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_FIRST_NAME",SqlDbType.VarChar,100).Value = oAcct.SecondHolder.FirstName;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_MIDDLE_NAME",SqlDbType.VarChar,20).Value = oAcct.SecondHolder.MiddleName;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_LAST_NAME",SqlDbType.VarChar,20).Value = oAcct.SecondHolder.LastName;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_SUFFIX",SqlDbType.VarChar,10).Value = oAcct.SecondHolder.Suffix;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_FATHER_HUSBANDS_NAME",SqlDbType.VarChar,50).Value = oAcct.SecondHolder.FthrHsbndName;
					if(oAcct.SecondHolder.DOB != DateTime.MinValue)
						oCommAcct.Parameters.Add("@SECOND_HOLDER_DOB",SqlDbType.DateTime).Value = oAcct.SecondHolder.DOB;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_IS_MINOR",SqlDbType.VarChar,1).Value = oAcct.SecondHolder.IsMinor ? "Y" : "N";
					oCommAcct.Parameters.Add("@SECOND_HOLDER_SEX_CODE",SqlDbType.VarChar,1).Value = oAcct.SecondHolder.Gender;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_ADDRESS_1",SqlDbType.VarChar,55).Value = oAcct.SecondHolder.Address.Address1;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_ADDRESS_2",SqlDbType.VarChar,55).Value = oAcct.SecondHolder.Address.Address2;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_ADDRESS_3",SqlDbType.VarChar,55).Value = oAcct.SecondHolder.Address.Address3;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_CITY",SqlDbType.VarChar,25).Value = oAcct.SecondHolder.Address.City;

                    oCommAcct.Parameters.Add("@SECOND_HOLDER_CITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.SecondHolder.Address.CitySeqNo;

                    oCommAcct.Parameters.Add("@SECOND_HOLDER_STATE",SqlDbType.VarChar,25).Value = oAcct.SecondHolder.Address.State;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_COUNTRY",SqlDbType.VarChar,25).Value = oAcct.SecondHolder.Address.Country;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_PIN",SqlDbType.VarChar,10).Value = oAcct.SecondHolder.Address.PIN;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.SecondHolder.Address.PhoneInd;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_PHONE",SqlDbType.VarChar,17).Value = oAcct.SecondHolder.Address.Phone;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_MOBILE", SqlDbType.VarChar, 10).Value = oAcct.SecondHolder.Address.MobileNo;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_ALT_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.SecondHolder.Address.AltPhoneInd;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_ALT_PHONE_NO",SqlDbType.VarChar,17).Value = oAcct.SecondHolder.Address.AltPhone;
					//oCommAcct.Parameters.Add("@SECOND_HOLDER_ADD_PHONE_NO",SqlDbType.VarChar,100).Value = DBNull.Value;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_FAX",SqlDbType.VarChar,17).Value = oAcct.SecondHolder.Address.Fax;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_EMAIL_ID",SqlDbType.VarChar,50).Value = oAcct.SecondHolder.Address.email;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_PAN_EXMPT_FLAG",SqlDbType.VarChar,1).Value = (oAcct.SecondHolder.PAN == "EXMPT1234E") ? "Y" : "N";
					oCommAcct.Parameters.Add("@SECOND_HOLDER_PAN",SqlDbType.VarChar,10).Value = oAcct.SecondHolder.PAN;
					//oCommAcct.Parameters.Add("@SECOND_HOLDER_PAN_FLAG",SqlDbType.VarChar,1).Value = DBNull.Value;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_IT_CIRCLE",SqlDbType.VarChar,15).Value = oAcct.SecondHolder.ITCircleWardDistrict;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_ANNUAL_INCOME_CODE", SqlDbType.Int).Value = oAcct.SecondHolder.AnnualIncomeCode;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_USER_TEXT_1",SqlDbType.VarChar,50).Value = oAcct.SecondHolder.Address.usertext1;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_USER_TEXT_2",SqlDbType.VarChar,50).Value = oAcct.SecondHolder.Address.usertext2;
					oCommAcct.Parameters.Add("@SECOND_HOLDER_USER_TEXT_3",SqlDbType.VarChar,4).Value = oAcct.SecondHolder.Address.usertext3;
                    // 12-1-2017
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_FATCA_DETAILS", SqlDbType.VarChar, 10).Value = oAcct.SecondHolder.FatcaTax;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_FATCA_COUNTRY", SqlDbType.VarChar, 50).Value = oAcct.SecondHolder.FatcaBirthofCountry;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_FATCA_PLACE", SqlDbType.VarChar, 50).Value = oAcct.SecondHolder.FatcaBirthofPlace;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_FATCA_TIN", SqlDbType.VarChar, 30).Value = oAcct.SecondHolder.FatcaTINNo;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_FATCA_TIN_COUNTRY", SqlDbType.VarChar, 50).Value = oAcct.SecondHolder.FatcaTINContry;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_FATCA_TIN_TYPE", SqlDbType.VarChar, 30).Value = oAcct.SecondHolder.FatcaTINType;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_PRI_MOB_ISDCODE", SqlDbType.VarChar, 6).Value = oAcct.SecondHolder.Address.PriMobileISD;
                    oCommAcct.Parameters.Add("@SECOND_HOLDER_SEC_ISDCODE", SqlDbType.VarChar, 6).Value = oAcct.SecondHolder.Address.SecPhoneISD;
                }
              
				#endregion
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","After Second Holder Parameters");

				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Before Third Holder Parameters");
				#region Third Holder Details
				if(oAcct.ThirdHolder != null && oAcct.ThirdHolder.FirstName != "")
				{
					oCommAcct.Parameters.Add("@THIRD_HOLDER_TITLE",SqlDbType.VarChar,10).Value = oAcct.ThirdHolder.Title;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_FIRST_NAME",SqlDbType.VarChar,100).Value = oAcct.ThirdHolder.FirstName;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_MIDDLE_NAME",SqlDbType.VarChar,20).Value = oAcct.ThirdHolder.MiddleName;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_LAST_NAME",SqlDbType.VarChar,20).Value = oAcct.ThirdHolder.LastName;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_SUFFIX",SqlDbType.VarChar,10).Value = oAcct.ThirdHolder.Suffix;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_FATHER_HUSBANDS_NAME",SqlDbType.VarChar,50).Value = oAcct.ThirdHolder.FthrHsbndName;
					if(oAcct.ThirdHolder.DOB != DateTime.MinValue)
						oCommAcct.Parameters.Add("@THIRD_HOLDER_DOB",SqlDbType.DateTime).Value = oAcct.ThirdHolder.DOB;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_IS_MINOR",SqlDbType.VarChar,1).Value = oAcct.ThirdHolder.IsMinor ? "Y" : "N";
					oCommAcct.Parameters.Add("@THIRD_HOLDER_SEX_CODE",SqlDbType.VarChar,1).Value = oAcct.ThirdHolder.Gender;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_ADDRESS_1",SqlDbType.VarChar,55).Value = oAcct.ThirdHolder.Address.Address1;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_ADDRESS_2",SqlDbType.VarChar,55).Value = oAcct.ThirdHolder.Address.Address2;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_ADDRESS_3",SqlDbType.VarChar,55).Value = oAcct.ThirdHolder.Address.Address3;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_CITY",SqlDbType.VarChar,25).Value = oAcct.ThirdHolder.Address.City;

                    oCommAcct.Parameters.Add("@THIRD_HOLDER_CITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.ThirdHolder.Address.CitySeqNo;

                    oCommAcct.Parameters.Add("@THIRD_HOLDER_STATE",SqlDbType.VarChar,25).Value = oAcct.ThirdHolder.Address.State;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_COUNTRY",SqlDbType.VarChar,25).Value = oAcct.ThirdHolder.Address.Country;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_PIN",SqlDbType.VarChar,10).Value = oAcct.ThirdHolder.Address.PIN;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.ThirdHolder.Address.PhoneInd;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_PHONE",SqlDbType.VarChar,17).Value = oAcct.ThirdHolder.Address.Phone;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_MOBILE", SqlDbType.VarChar, 10).Value = oAcct.ThirdHolder.Address.MobileNo;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_ALT_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.ThirdHolder.Address.AltPhoneInd;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_ALT_PHONE_NO",SqlDbType.VarChar,17).Value = oAcct.ThirdHolder.Address.AltPhone;
					//oCommAcct.Parameters.Add("@THIRD_HOLDER_ADD_PHONE_NO",SqlDbType.VarChar,100).Value = DBNull.Value;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_FAX",SqlDbType.VarChar,17).Value = oAcct.ThirdHolder.Address.Fax;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_EMAIL_ID",SqlDbType.VarChar,50).Value = oAcct.ThirdHolder.Address.email;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_PAN_EXMPT_FLAG",SqlDbType.VarChar,1).Value = (oAcct.ThirdHolder.PAN == "EXMPT1234E") ? "Y" : "N";
					oCommAcct.Parameters.Add("@THIRD_HOLDER_PAN",SqlDbType.VarChar,10).Value = oAcct.ThirdHolder.PAN;
					//oCommAcct.Parameters.Add("@THIRD_HOLDER_PAN_FLAG",SqlDbType.VarChar,1).Value = DBNull.Value;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_IT_CIRCLE",SqlDbType.VarChar,15).Value = oAcct.ThirdHolder.ITCircleWardDistrict;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_ANNUAL_INCOME_CODE", SqlDbType.Int).Value = oAcct.ThirdHolder.AnnualIncomeCode;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_USER_TEXT_1",SqlDbType.VarChar,50).Value = oAcct.ThirdHolder.Address.usertext1;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_USER_TEXT_2",SqlDbType.VarChar,50).Value = oAcct.ThirdHolder.Address.usertext2;
					oCommAcct.Parameters.Add("@THIRD_HOLDER_USER_TEXT_3",SqlDbType.VarChar,50).Value = oAcct.ThirdHolder.Address.usertext3;

                    oCommAcct.Parameters.Add("@THIRD_HOLDER_FATCA_DETAILS", SqlDbType.VarChar, 10).Value = oAcct.ThirdHolder.FatcaTax;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_FATCA_COUNTRY", SqlDbType.VarChar, 50).Value = oAcct.ThirdHolder.FatcaBirthofCountry;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_FATCA_PLACE", SqlDbType.VarChar, 50).Value = oAcct.ThirdHolder.FatcaBirthofPlace;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_FATCA_TIN", SqlDbType.VarChar, 30).Value = oAcct.ThirdHolder.FatcaTINNo;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_FATCA_TIN_COUNTRY", SqlDbType.VarChar, 50).Value = oAcct.ThirdHolder.FatcaTINContry;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_FATCA_TIN_TYPE", SqlDbType.VarChar, 30).Value = oAcct.ThirdHolder.FatcaTINType;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_PRI_MOB_ISDCODE", SqlDbType.VarChar, 6).Value = oAcct.ThirdHolder.Address.PriMobileISD;
                    oCommAcct.Parameters.Add("@THIRD_HOLDER_SEC_ISDCODE", SqlDbType.VarChar, 6).Value = oAcct.ThirdHolder.Address.SecPhoneISD;
                }
				#endregion
                oCommAcct.Parameters.Add("@FIRST_HOLDER_KYC_REF_NO", SqlDbType.VarChar, 30).Value = oAcct.KYCRefNoFirstHolder;
                oCommAcct.Parameters.Add("@SECOND_HOLDER_KYC_REF_NO", SqlDbType.VarChar, 50).Value = oAcct.KYCRefNoSecondHolder;
                oCommAcct.Parameters.Add("@THIRD_HOLDER_KYC_REF_NO", SqlDbType.VarChar, 30).Value = oAcct.KYCRefNoThirdHolder;
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","After Third Holder Parameters");

				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Before Nominee Parameters");
				#region Nominee Details
				if (this.bNominee && !this.NGFlagNone && oAcct.Nominee != null)
				{
					oCommAcct.Parameters.Add("@NOMINEE_TITLE",SqlDbType.VarChar,100).Value = oAcct.Nominee.Title ;
					oCommAcct.Parameters.Add("@NOMINEE_FIRST_NAME",SqlDbType.VarChar,100).Value = oAcct.Nominee.FirstName;
					oCommAcct.Parameters.Add("@NOMINEE_MIDDLE_NAME",SqlDbType.VarChar,20).Value = oAcct.Nominee.MiddleName;
					oCommAcct.Parameters.Add("@NOMINEE_LAST_NAME",SqlDbType.VarChar,20).Value = oAcct.Nominee.LastName;
					oCommAcct.Parameters.Add("@NOMINEE_SUFFIX",SqlDbType.VarChar,10).Value = oAcct.Nominee.Suffix ;
					oCommAcct.Parameters.Add("@NOMINEE_FATHER_HUSBANDS_NAME",SqlDbType.VarChar,50).Value = oAcct.Nominee.FthrHsbndName;
					if(oAcct.Nominee.DOB != DateTime.MinValue)
						oCommAcct.Parameters.Add("@NOMINEE_DOB",SqlDbType.DateTime).Value = oAcct.Nominee.DOB;
					oCommAcct.Parameters.Add("@NOMINEE_IS_MINOR",SqlDbType.VarChar,1).Value = oAcct.Nominee.IsMinor ? "Y" : "N";
					oCommAcct.Parameters.Add("@NOMINEE_SEX_CODE",SqlDbType.VarChar,1).Value = oAcct.Nominee.Gender;
					oCommAcct.Parameters.Add("@NOMINEE_ADDRESS_1",SqlDbType.VarChar,55).Value = oAcct.Nominee.Address.Address1;
					oCommAcct.Parameters.Add("@NOMINEE_ADDRESS_2",SqlDbType.VarChar,55).Value = oAcct.Nominee.Address.Address2;
					oCommAcct.Parameters.Add("@NOMINEE_ADDRESS_3",SqlDbType.VarChar,55).Value = oAcct.Nominee.Address.Address3;
					oCommAcct.Parameters.Add("@NOMINEE_CITY",SqlDbType.VarChar,25).Value = oAcct.Nominee.Address.City;

                    oCommAcct.Parameters.Add("@FRST_NOMINEE_CITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.Nominee.Address.CitySeqNo;
                    oCommAcct.Parameters.Add("@FRST_NOMINEE_STATE_CODE", SqlDbType.VarChar, 6).Value = oAcct.Nominee.Address.StateISOCode;

                    oCommAcct.Parameters.Add("@NOMINEE_STATE",SqlDbType.VarChar,25).Value = oAcct.Nominee.Address.State;
					oCommAcct.Parameters.Add("@NOMINEE_COUNTRY",SqlDbType.VarChar,25).Value = oAcct.Nominee.Address.Country;
					oCommAcct.Parameters.Add("@NOMINEE_PIN",SqlDbType.VarChar,10).Value = oAcct.Nominee.Address.PIN;
					oCommAcct.Parameters.Add("@NOMINEE_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.Nominee.Address.PhoneInd;
					oCommAcct.Parameters.Add("@NOMINEE_PHONE",SqlDbType.VarChar,17).Value = oAcct.Nominee.Address.Phone;
					oCommAcct.Parameters.Add("@NOMINEE_ALT_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.Nominee.Address.AltPhoneInd;
					oCommAcct.Parameters.Add("@NOMINEE_ALT_PHONE_NO",SqlDbType.VarChar,17).Value = oAcct.Nominee.Address.AltPhone;
					//oCommAcct.Parameters.Add("@NOMINEE_ADD_PHONE_NO",SqlDbType.VarChar,100).Value = DBNull.Value;
					oCommAcct.Parameters.Add("@NOMINEE_FAX",SqlDbType.VarChar,17).Value = oAcct.Nominee.Address.Fax;
					oCommAcct.Parameters.Add("@NOMINEE_EMAIL_ID",SqlDbType.VarChar,50).Value = oAcct.Nominee.Address.email;
					oCommAcct.Parameters.Add("@NOMINEE_PAN_EXMPT_FLAG",SqlDbType.VarChar,1).Value = (oAcct.Nominee.PAN == "EXMPT1234E") ? "Y" : "N";
					oCommAcct.Parameters.Add("@NOMINEE_PAN",SqlDbType.VarChar,10).Value = oAcct.Nominee.PAN;
					oCommAcct.Parameters.Add("@NOMINEE_UID",SqlDbType.VarChar,15).Value = oAcct.Nominee.AadharId;
                    //Added By Chandani 

                    if (oAcct.Nominee.SharePercentage != 0)
                        oCommAcct.Parameters.Add("@NOMINEE_SHARE_PERCENTAGE", SqlDbType.Decimal, 5).Value = oAcct.Nominee.SharePercentage;
                    else
                        oCommAcct.Parameters.Add("@NOMINEE_SHARE_PERCENTAGE", SqlDbType.Decimal, 5).Value = DBNull.Value;
                    
                    oCommAcct.Parameters.Add("@NOMINEE_RESIDUAL_SECURITIES_FLAG", SqlDbType.VarChar, 1).Value = oAcct.Nominee.ResidualSecuritiesFlag;
                    oCommAcct.Parameters.Add("@NOMINEE_OTHER_BANK_ACCT_NO", SqlDbType.VarChar, 30).Value = oAcct.Nominee.OtherBankAcctNo;
                    oCommAcct.Parameters.Add("@NOMINEE_OTHER_BANK_ACCT_TYPE", SqlDbType.SmallInt).Value = oAcct.Nominee.OtherBankAcctType;
                    oCommAcct.Parameters.Add("@NOMINEE_OTHER_BANK_CODE", SqlDbType.VarChar, 12).Value = oAcct.Nominee.OtherBankCode;
                    oCommAcct.Parameters.Add("@NOMINEE_OTHER_BANK_NAME", SqlDbType.VarChar, 135).Value = oAcct.Nominee.OtherBankName;
                    oCommAcct.Parameters.Add("@NOMINEE_OTHER_CLIENT_ID", SqlDbType.VarChar, 16).Value = oAcct.Nominee.OtherClientId;
                    //End
					//oCommAcct.Parameters.Add("@NOMINEE_PAN_FLAG",SqlDbType.VarChar,1).Value = DBNull.Value;
					oCommAcct.Parameters.Add("@NOMINEE_IT_CIRCLE",SqlDbType.VarChar,15).Value = oAcct.Nominee.ITCircleWardDistrict;
					oCommAcct.Parameters.Add("@NOMINEE_USER_TEXT_1",SqlDbType.VarChar,50).Value = oAcct.Nominee.LocalAddress.usertext1;
					oCommAcct.Parameters.Add("@NOMINEE_USER_TEXT_2",SqlDbType.VarChar,50).Value = oAcct.Nominee.LocalAddress.usertext2;
					oCommAcct.Parameters.Add("@NOMINEE_USER_TEXT_3",SqlDbType.VarChar,4).Value = oAcct.Nominee.LocalAddress.usertext3;
					oCommAcct.Parameters.Add("@NOMINEE_RELATIONSHIP_CODE",SqlDbType.SmallInt).Value = oAcct.Nominee.Relationship;
                    oCommAcct.Parameters.Add("@NOMINEE_AADHAR_VAULT_NO", SqlDbType.VarChar,100).Value = oAcct.Nominee.AadharVaultRefNo;
                    oCommAcct.Parameters.Add("@FRST_NOMINEE_PRI_MOB_ISDCODE", SqlDbType.VarChar, 6).Value = oAcct.Nominee.Address.PriMobileISD;
                    oCommAcct.Parameters.Add("@FRST_NOMINEE_COUNTRY_CODE", SqlDbType.VarChar, 2).Value = oAcct.Nominee.Address.CountryCodeISO;

                }
                if (this.bSecNominee && !this.NGFlagNone && oAcct.SecNominee != null)
                {
                    //kajal 2nd nominee
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_TITLE ", SqlDbType.VarChar, 100).Value = oAcct.SecNominee.Title;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_FIRST_NAME", SqlDbType.VarChar, 100).Value = oAcct.SecNominee.FirstName;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_MIDDLE_NAME", SqlDbType.VarChar, 20).Value = oAcct.SecNominee.MiddleName;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_LAST_NAME", SqlDbType.VarChar, 20).Value = oAcct.SecNominee.LastName;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_SUFFIX", SqlDbType.VarChar, 10).Value = oAcct.SecNominee.Suffix;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_FATHER_HUSBANDS_NAME", SqlDbType.VarChar, 50).Value = oAcct.SecNominee.FthrHsbndName;
                    if (oAcct.SecNominee.DOB != DateTime.MinValue)
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_DOB", SqlDbType.DateTime).Value = oAcct.SecNominee.DOB;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_IS_MINOR", SqlDbType.VarChar, 1).Value = oAcct.SecNominee.IsMinor ? "Y" : "N";
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_SEX_CODE", SqlDbType.VarChar, 1).Value = oAcct.SecNominee.Gender;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_ADDRESS_1", SqlDbType.VarChar, 55).Value = oAcct.SecNominee.Address.Address1;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_ADDRESS_2", SqlDbType.VarChar, 55).Value = oAcct.SecNominee.Address.Address2;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_ADDRESS_3", SqlDbType.VarChar, 55).Value = oAcct.SecNominee.Address.Address3;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_CITY", SqlDbType.VarChar, 25).Value = oAcct.SecNominee.Address.City;

                    oCommAcct.Parameters.Add("@SECOND_NOMINEE_CITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.SecNominee.Address.CitySeqNo;
                    oCommAcct.Parameters.Add("@SECOND_NOMINEE_STATE_CODE", SqlDbType.VarChar, 6).Value = oAcct.SecNominee.Address.StateISOCode;

                    oCommAcct.Parameters.Add("@SEC_NOMINEE_STATE", SqlDbType.VarChar, 25).Value = oAcct.SecNominee.Address.State;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_COUNTRY", SqlDbType.VarChar, 25).Value = oAcct.SecNominee.Address.Country;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_PIN", SqlDbType.VarChar, 10).Value = oAcct.SecNominee.Address.PIN;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.SecNominee.Address.PhoneInd;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_PHONE", SqlDbType.VarChar, 17).Value = oAcct.SecNominee.Address.Phone;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_ALT_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.SecNominee.Address.AltPhoneInd;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_ALT_PHONE_NO", SqlDbType.VarChar, 17).Value = oAcct.SecNominee.Address.AltPhone;
                    //oCommAcct.Parameters.Add("@SEC_NOMINEE_ADD_PHONE_NO",SqlDbType.VarChar,100).Value = DBNull.Value;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_FAX", SqlDbType.VarChar, 17).Value = oAcct.SecNominee.Address.Fax;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_EMAIL_ID", SqlDbType.VarChar, 50).Value = oAcct.SecNominee.Address.email;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_PAN_EXMPT_FLAG", SqlDbType.VarChar, 1).Value = (oAcct.SecNominee.PAN == "EXMPT1234E") ? "Y" : "N";
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_PAN", SqlDbType.VarChar, 10).Value = oAcct.SecNominee.PAN;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_UID", SqlDbType.VarChar, 15).Value = oAcct.SecNominee.AadharId;

                    if (oAcct.SecNominee.SharePercentage != 0)
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_SHARE_PERCENTAGE", SqlDbType.Decimal, 5).Value = oAcct.SecNominee.SharePercentage;
                    else
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_SHARE_PERCENTAGE", SqlDbType.Decimal, 5).Value = DBNull.Value;

                    oCommAcct.Parameters.Add("@SEC_NOMINEE_RESIDUAL_SECURITIES_FLAG", SqlDbType.VarChar, 1).Value = oAcct.SecNominee.ResidualSecuritiesFlag;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_OTHER_BANK_ACCT_NO", SqlDbType.VarChar, 30).Value = oAcct.SecNominee.OtherBankAcctNo;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_OTHER_BANK_ACCT_TYPE", SqlDbType.SmallInt).Value = oAcct.SecNominee.OtherBankAcctType;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_OTHER_BANK_CODE", SqlDbType.VarChar, 12).Value = oAcct.SecNominee.OtherBankCode;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_OTHER_BANK_NAME", SqlDbType.VarChar, 135).Value = oAcct.SecNominee.OtherBankName;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_OTHER_CLIENT_ID", SqlDbType.VarChar, 16).Value = oAcct.SecNominee.OtherClientId;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_RELATIONSHIP_CODE", SqlDbType.SmallInt).Value = oAcct.SecNominee.Relationship;
                    oCommAcct.Parameters.Add("@SEC_NOMINEE_AADHAR_VAULT_NO", SqlDbType.VarChar, 100).Value = oAcct.SecNominee.AadharVaultRefNo;
                    oCommAcct.Parameters.Add("@SECOND_NOMINEE_PRI_MOB_ISDCODE", SqlDbType.VarChar, 6).Value = oAcct.SecNominee.Address.PriMobileISD;
                    oCommAcct.Parameters.Add("@SECOND_NOMINEE_COUNTRY_CODE", SqlDbType.VarChar, 2).Value = oAcct.SecNominee.Address.CountryCodeISO;


                }
                    //end kajal 2nd nominee
                if (this.bThirdNominee && !this.NGFlagNone && oAcct.ThirdNominee != null)
                {

                    //kajal 3rd nominee
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_TITLE ", SqlDbType.VarChar, 100).Value = oAcct.ThirdNominee.Title;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_FIRST_NAME", SqlDbType.VarChar, 100).Value = oAcct.ThirdNominee.FirstName;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_MIDDLE_NAME", SqlDbType.VarChar, 20).Value = oAcct.ThirdNominee.MiddleName;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_LAST_NAME", SqlDbType.VarChar, 20).Value = oAcct.ThirdNominee.LastName;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_SUFFIX", SqlDbType.VarChar, 10).Value = oAcct.ThirdNominee.Suffix;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_FATHER_HUSBANDS_NAME", SqlDbType.VarChar, 50).Value = oAcct.ThirdNominee.FthrHsbndName;
                    if (oAcct.ThirdNominee.DOB != DateTime.MinValue)
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_DOB", SqlDbType.DateTime).Value = oAcct.ThirdNominee.DOB;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_IS_MINOR", SqlDbType.VarChar, 1).Value = oAcct.ThirdNominee.IsMinor ? "Y" : "N";
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_SEX_CODE", SqlDbType.VarChar, 1).Value = oAcct.ThirdNominee.Gender;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_ADDRESS_1", SqlDbType.VarChar, 55).Value = oAcct.ThirdNominee.Address.Address1;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_ADDRESS_2", SqlDbType.VarChar, 55).Value = oAcct.ThirdNominee.Address.Address2;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_ADDRESS_3", SqlDbType.VarChar, 55).Value = oAcct.ThirdNominee.Address.Address3;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_CITY", SqlDbType.VarChar, 25).Value = oAcct.ThirdNominee.Address.City;


                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_CITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.ThirdNominee.Address.CitySeqNo;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_STATE_CODE", SqlDbType.VarChar, 6).Value = oAcct.ThirdNominee.Address.StateISOCode;

                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_STATE", SqlDbType.VarChar, 25).Value = oAcct.ThirdNominee.Address.State;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_COUNTRY", SqlDbType.VarChar, 25).Value = oAcct.ThirdNominee.Address.Country;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_PIN", SqlDbType.VarChar, 10).Value = oAcct.ThirdNominee.Address.PIN;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.ThirdNominee.Address.PhoneInd;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_PHONE", SqlDbType.VarChar, 17).Value = oAcct.ThirdNominee.Address.Phone;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_ALT_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.ThirdNominee.Address.AltPhoneInd;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_ALT_PHONE_NO", SqlDbType.VarChar, 17).Value = oAcct.ThirdNominee.Address.AltPhone;
                    //oCommAcct.Parameters.Add("@THIRD_NOMINEE_ADD_PHONE_NO",SqlDbType.VarChar,100).Value = DBNull.Value;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_FAX", SqlDbType.VarChar, 17).Value = oAcct.ThirdNominee.Address.Fax;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_EMAIL_ID", SqlDbType.VarChar, 50).Value = oAcct.ThirdNominee.Address.email;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_PAN_EXMPT_FLAG", SqlDbType.VarChar, 1).Value = (oAcct.ThirdNominee.PAN == "EXMPT1234E") ? "Y" : "N";
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_PAN", SqlDbType.VarChar, 10).Value = oAcct.ThirdNominee.PAN;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_UID", SqlDbType.VarChar, 15).Value = oAcct.ThirdNominee.AadharId;

                    if (oAcct.ThirdNominee.SharePercentage != 0)
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_SHARE_PERCENTAGE", SqlDbType.Decimal, 5).Value = oAcct.ThirdNominee.SharePercentage;
                    else
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_SHARE_PERCENTAGE", SqlDbType.Decimal, 5).Value = DBNull.Value;

                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_RESIDUAL_SECURITIES_FLAG", SqlDbType.VarChar, 1).Value = oAcct.ThirdNominee.ResidualSecuritiesFlag;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_OTHER_BANK_ACCT_NO", SqlDbType.VarChar, 30).Value = oAcct.ThirdNominee.OtherBankAcctNo;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_OTHER_BANK_ACCT_TYPE", SqlDbType.SmallInt).Value = oAcct.ThirdNominee.OtherBankAcctType;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_OTHER_BANK_CODE", SqlDbType.VarChar, 12).Value = oAcct.ThirdNominee.OtherBankCode;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_OTHER_BANK_NAME", SqlDbType.VarChar, 135).Value = oAcct.ThirdNominee.OtherBankName;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_OTHER_CLIENT_ID", SqlDbType.VarChar, 16).Value = oAcct.ThirdNominee.OtherClientId;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_RELATIONSHIP_CODE", SqlDbType.SmallInt).Value = oAcct.ThirdNominee.Relationship;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_AADHAR_VAULT_NO", SqlDbType.VarChar, 100).Value = oAcct.ThirdNominee.AadharVaultRefNo;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_PRI_MOB_ISDCODE", SqlDbType.VarChar, 6).Value = oAcct.ThirdNominee.Address.PriMobileISD;
                    oCommAcct.Parameters.Add("@THIRD_NOMINEE_COUNTRY_CODE", SqlDbType.VarChar, 2).Value = oAcct.ThirdNominee.Address.CountryCodeISO;
                    //end kajal 3rd nominee
                    #region Nominee Gurdian Details
                    if (oAcct.NomineeGaurdian != null)
					{
                        oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_TITLE", SqlDbType.VarChar, 100).Value = oAcct.NomineeGaurdian.Title;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_FIRST_NAME",SqlDbType.VarChar,100).Value = oAcct.NomineeGaurdian.FirstName;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_MIDDLE_NAME",SqlDbType.VarChar,20).Value = oAcct.NomineeGaurdian.MiddleName;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_LAST_NAME",SqlDbType.VarChar,20).Value = oAcct.NomineeGaurdian.LastName;
                        oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_SUFFIX", SqlDbType.VarChar, 10).Value = oAcct.NomineeGaurdian.Suffix;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_ADDRESS_1",SqlDbType.VarChar,55).Value = oAcct.NomineeGaurdian.Address.Address1;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_ADDRESS_2",SqlDbType.VarChar,55).Value = oAcct.NomineeGaurdian.Address.Address2;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_ADDRESS_3",SqlDbType.VarChar,55).Value = oAcct.NomineeGaurdian.Address.Address3;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_CITY",SqlDbType.VarChar,25).Value = oAcct.NomineeGaurdian.Address.Address4;

                        oCommAcct.Parameters.Add("@FRST_NOMINEE_GUAR_CITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.NomineeGaurdian.Address.CitySeqNo;
                        oCommAcct.Parameters.Add("@FRST_NOMINEE_GUAR_STATE_CODE", SqlDbType.VarChar, 6).Value = oAcct.NomineeGaurdian.Address.StateISOCode;

                        oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_STATE",SqlDbType.VarChar,25).Value = oAcct.NomineeGaurdian.Address.State;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_COUNTRY",SqlDbType.VarChar,25).Value = oAcct.NomineeGaurdian.Address.Country;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_PIN",SqlDbType.VarChar,10).Value = oAcct.NomineeGaurdian.Address.PIN;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.NomineeGaurdian.Address.PhoneInd;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_ALT_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.NomineeGaurdian.Address.AltPhoneInd;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_PHONE",SqlDbType.VarChar,17).Value = oAcct.NomineeGaurdian.Address.Phone;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_ALT_PHONE_NO",SqlDbType.VarChar,100).Value = oAcct.NomineeGaurdian.Address.AltPhone;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_FAX",SqlDbType.VarChar,17).Value = oAcct.NomineeGaurdian.Address.Fax;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_EMAIL_ID",SqlDbType.VarChar,50).Value = oAcct.NomineeGaurdian.Address.email;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_USER_TEXT_1",SqlDbType.VarChar,50).Value = oAcct.NomineeGaurdian.Address.usertext1;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_USER_TEXT_2",SqlDbType.VarChar,50).Value = oAcct.NomineeGaurdian.Address.usertext2;
						oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_USER_TEXT_3",SqlDbType.VarChar,50).Value = oAcct.NomineeGaurdian.Address.usertext3;
                        oCommAcct.Parameters.Add("@NOMINEE_GUARDIAN_RELATIONSHIP_CODE", SqlDbType.SmallInt).Value = oAcct.NomineeGaurdian.Relationship;
                        oCommAcct.Parameters.Add("@FRST_NOMINEE_GUAR_COUNTRY_CODE",SqlDbType.VarChar,2).Value = oAcct.NomineeGaurdian.Address.CountryCodeISO;
                        oCommAcct.Parameters.Add("@FRST_NOMINEE_GUAR_PRI_MOB_ISDCODE", SqlDbType.VarChar, 6).Value = oAcct.NomineeGaurdian.Address.PriMobileISD;

                    }
                    if (oAcct.SecNomineeGaurdian != null)
                    {
                        //kajal 2nd nominee gaurdian
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_TITLE", SqlDbType.VarChar, 100).Value = oAcct.SecNomineeGaurdian.Title;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_FIRST_NAME", SqlDbType.VarChar, 100).Value = oAcct.SecNomineeGaurdian.FirstName;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_MIDDLE_NAME", SqlDbType.VarChar, 20).Value = oAcct.SecNomineeGaurdian.MiddleName;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_LAST_NAME", SqlDbType.VarChar, 20).Value = oAcct.SecNomineeGaurdian.LastName;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_SUFFIX", SqlDbType.VarChar, 20).Value = oAcct.SecNomineeGaurdian.Suffix;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_ADDRESS_1", SqlDbType.VarChar, 55).Value = oAcct.SecNomineeGaurdian.Address.Address1;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_ADDRESS_2", SqlDbType.VarChar, 55).Value = oAcct.SecNomineeGaurdian.Address.Address2;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_ADDRESS_3", SqlDbType.VarChar, 55).Value = oAcct.SecNomineeGaurdian.Address.Address3;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_CITY", SqlDbType.VarChar, 25).Value = oAcct.SecNomineeGaurdian.Address.Address4;

                        oCommAcct.Parameters.Add("@SECOND_NOMINEE_GUAR_CITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.SecNomineeGaurdian.Address.CitySeqNo;
                        oCommAcct.Parameters.Add("@SECOND_NOMINEE_GUAR_STATE_CODE", SqlDbType.VarChar, 6).Value = oAcct.SecNomineeGaurdian.Address.StateISOCode;

                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_STATE", SqlDbType.VarChar, 25).Value = oAcct.SecNomineeGaurdian.Address.State;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_COUNTRY", SqlDbType.VarChar, 25).Value = oAcct.SecNomineeGaurdian.Address.Country;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_PIN", SqlDbType.VarChar, 10).Value = oAcct.SecNomineeGaurdian.Address.PIN;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.SecNomineeGaurdian.Address.PhoneInd;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_ALT_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.SecNomineeGaurdian.Address.AltPhoneInd;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_PHONE", SqlDbType.VarChar, 17).Value = oAcct.SecNomineeGaurdian.Address.Phone;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_ALT_PHONE_NO", SqlDbType.VarChar, 100).Value = oAcct.SecNomineeGaurdian.Address.AltPhone;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_FAX", SqlDbType.VarChar, 17).Value = oAcct.SecNomineeGaurdian.Address.Fax;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_EMAIL_ID", SqlDbType.VarChar, 50).Value = oAcct.SecNomineeGaurdian.Address.email;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_USER_TEXT_1", SqlDbType.VarChar, 50).Value = oAcct.SecNomineeGaurdian.Address.usertext1;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_USER_TEXT_2", SqlDbType.VarChar, 50).Value = oAcct.SecNomineeGaurdian.Address.usertext2;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_USER_TEXT_3", SqlDbType.VarChar, 50).Value = oAcct.SecNomineeGaurdian.Address.usertext3;
                        oCommAcct.Parameters.Add("@SEC_NOMINEE_GUARDIAN_RELATIONSHIP_CODE", SqlDbType.SmallInt).Value = oAcct.SecNomineeGaurdian.Relationship;
                        oCommAcct.Parameters.Add("@SECOND_NOMINEE_GUAR_COUNTRY_CODE", SqlDbType.VarChar, 2).Value = oAcct.SecNomineeGaurdian.Address.CountryCodeISO;
                        oCommAcct.Parameters.Add("@SECOND_NOMINEE_GUAR_PRI_MOB_ISDCODE", SqlDbType.VarChar, 6).Value = oAcct.SecNomineeGaurdian.Address.PriMobileISD;
                    }

                    if (oAcct.ThirdNomineeGaurdian != null)
                    {
                        //kajal 3rd nominee gaurdian
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_TITLE", SqlDbType.VarChar, 100).Value = oAcct.ThirdNomineeGaurdian.Title;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_FIRST_NAME", SqlDbType.VarChar, 100).Value = oAcct.ThirdNomineeGaurdian.FirstName;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_MIDDLE_NAME", SqlDbType.VarChar, 20).Value = oAcct.ThirdNomineeGaurdian.MiddleName;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_LAST_NAME", SqlDbType.VarChar, 20).Value = oAcct.ThirdNomineeGaurdian.LastName;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_SUFFIX", SqlDbType.VarChar, 20).Value = oAcct.ThirdNomineeGaurdian.Suffix;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_ADDRESS_1", SqlDbType.VarChar, 55).Value = oAcct.ThirdNomineeGaurdian.Address.Address1;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_ADDRESS_2", SqlDbType.VarChar, 55).Value = oAcct.ThirdNomineeGaurdian.Address.Address2;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_ADDRESS_3", SqlDbType.VarChar, 55).Value = oAcct.ThirdNomineeGaurdian.Address.Address3;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_CITY", SqlDbType.VarChar, 25).Value = oAcct.ThirdNomineeGaurdian.Address.Address4;

                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUAR_CITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.ThirdNomineeGaurdian.Address.CitySeqNo;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUAR_STATE_CODE", SqlDbType.VarChar, 6).Value = oAcct.ThirdNomineeGaurdian.Address.StateISOCode;

                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_STATE", SqlDbType.VarChar, 25).Value = oAcct.ThirdNomineeGaurdian.Address.State;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_COUNTRY", SqlDbType.VarChar, 25).Value = oAcct.ThirdNomineeGaurdian.Address.Country;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_PIN", SqlDbType.VarChar, 10).Value = oAcct.ThirdNomineeGaurdian.Address.PIN;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.ThirdNomineeGaurdian.Address.PhoneInd;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_ALT_PHONE_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.ThirdNomineeGaurdian.Address.AltPhoneInd;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_PHONE", SqlDbType.VarChar, 17).Value = oAcct.ThirdNomineeGaurdian.Address.Phone;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_ALT_PHONE_NO", SqlDbType.VarChar, 100).Value = oAcct.ThirdNomineeGaurdian.Address.AltPhone;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_FAX", SqlDbType.VarChar, 17).Value = oAcct.ThirdNomineeGaurdian.Address.Fax;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_EMAIL_ID", SqlDbType.VarChar, 50).Value = oAcct.ThirdNomineeGaurdian.Address.email;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_USER_TEXT_1", SqlDbType.VarChar, 50).Value = oAcct.ThirdNomineeGaurdian.Address.usertext1;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_USER_TEXT_2", SqlDbType.VarChar, 50).Value = oAcct.ThirdNomineeGaurdian.Address.usertext2;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_USER_TEXT_3", SqlDbType.VarChar, 50).Value = oAcct.ThirdNomineeGaurdian.Address.usertext3;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUARDIAN_RELATIONSHIP_CODE", SqlDbType.SmallInt).Value = oAcct.ThirdNomineeGaurdian.Relationship;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUAR_COUNTRY_CODE", SqlDbType.VarChar, 2).Value = oAcct.ThirdNomineeGaurdian.Address.CountryCodeISO;
                        oCommAcct.Parameters.Add("@THIRD_NOMINEE_GUAR_PRI_MOB_ISDCODE", SqlDbType.VarChar, 6).Value = oAcct.ThirdNomineeGaurdian.Address.PriMobileISD;
                        //end kajal 3rd nominee gaurdian
                    }
					#endregion
				}
				#endregion
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","After Nominee Parameters");

				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Before Guardian Parameters");
				#region Guardian Details
				if (this.bGuardian && !this.NGFlagNone && oAcct.Guardian != null)
				{
					oCommAcct.Parameters.Add("@GUARDIAN_TITLE",SqlDbType.VarChar,100).Value = oAcct.Guardian.Title ;
					oCommAcct.Parameters.Add("@GUARDIAN_FIRST_NAME",SqlDbType.VarChar,100).Value = oAcct.Guardian.FirstName;
					oCommAcct.Parameters.Add("@GUARDIAN_MIDDLE_NAME",SqlDbType.VarChar,20).Value = oAcct.Guardian.MiddleName;
					oCommAcct.Parameters.Add("@GUARDIAN_LAST_NAME",SqlDbType.VarChar,20).Value = oAcct.Guardian.LastName;
					oCommAcct.Parameters.Add("@GUARDIAN_SUFFIX",SqlDbType.VarChar,20).Value = oAcct.Guardian.Suffix ;
					oCommAcct.Parameters.Add("@GUARDIAN_ADDRESS_1",SqlDbType.VarChar,55).Value = oAcct.Guardian.Address.Address1;
					oCommAcct.Parameters.Add("@GUARDIAN_ADDRESS_2",SqlDbType.VarChar,55).Value = oAcct.Guardian.Address.Address2;
					oCommAcct.Parameters.Add("@GUARDIAN_ADDRESS_3",SqlDbType.VarChar,55).Value = oAcct.Guardian.Address.Address3;
					oCommAcct.Parameters.Add("@GUARDIAN_CITY",SqlDbType.VarChar,25).Value = oAcct.Guardian.Address.City;

                    oCommAcct.Parameters.Add("@GUARDIAN_CITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.Guardian.Address.CitySeqNo;
                    oCommAcct.Parameters.Add("@GUARDIAN_STATE_CODE", SqlDbType.VarChar, 6).Value = oAcct.Guardian.Address.StateISOCode;

                    oCommAcct.Parameters.Add("@GUARDIAN_STATE",SqlDbType.VarChar,25).Value = oAcct.Guardian.Address.State;
					oCommAcct.Parameters.Add("@GUARDIAN_COUNTRY",SqlDbType.VarChar,25).Value = oAcct.Guardian.Address.Country;
					oCommAcct.Parameters.Add("@GUARDIAN_PIN",SqlDbType.VarChar,10).Value = oAcct.Guardian.Address.PIN;
					oCommAcct.Parameters.Add("@GUARDIAN_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.Guardian.Address.PhoneInd;
					oCommAcct.Parameters.Add("@GUARDIAN_ALT_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.Guardian.Address.AltPhoneInd;
					oCommAcct.Parameters.Add("@GUARDIAN_PHONE",SqlDbType.VarChar,17).Value = oAcct.Guardian.Address.Phone;
					oCommAcct.Parameters.Add("@GUARDIAN_ALT_PHONE_NO",SqlDbType.VarChar,100).Value = oAcct.Guardian.Address.AltPhone;
					oCommAcct.Parameters.Add("@GUARDIAN_FAX",SqlDbType.VarChar,17).Value = oAcct.Guardian.Address.Fax;
					oCommAcct.Parameters.Add("@GUARDIAN_EMAIL_ID",SqlDbType.VarChar,50).Value = oAcct.Guardian.Address.email;
					oCommAcct.Parameters.Add("@GUARDIAN_PAN",SqlDbType.VarChar,10).Value = oAcct.Guardian.PAN;
					oCommAcct.Parameters.Add("@GUARDIAN_IT_CIRCLE",SqlDbType.VarChar,15).Value = oAcct.Guardian.ITCircleWardDistrict;
					oCommAcct.Parameters.Add("@GUARDIAN_USER_TEXT_1",SqlDbType.VarChar,50).Value = oAcct.Guardian.Address.usertext1;
					oCommAcct.Parameters.Add("@GUARDIAN_USER_TEXT_2",SqlDbType.VarChar,50).Value = oAcct.Guardian.Address.usertext2;
					oCommAcct.Parameters.Add("@GUARDIAN_USER_TEXT_3",SqlDbType.VarChar,50).Value = oAcct.Guardian.Address.usertext3;
                    oCommAcct.Parameters.Add("@GUARDIAN_RELATIONSHIP_CODE", SqlDbType.SmallInt).Value = oAcct.Guardian.Relationship;
                    oCommAcct.Parameters.Add("@GUARDIAN_COUNTRY_CODE", SqlDbType.VarChar, 2).Value = oAcct.Guardian.Address.CountryCodeISO;
                    oCommAcct.Parameters.Add("@GUARDIAN_PRI_MOB_ISDCODE", SqlDbType.VarChar,6).Value = oAcct.Guardian.Address.PriMobileISD;
                }
				#endregion
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","After Guardian Parameters");

				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Before Client Address Parameters");
				#region Client Address Details
				if(oAcct.Holder != null)
				{
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALADDRESS_1",SqlDbType.VarChar,55).Value = oAcct.Holder.LocalAddress.Address1;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALADDRESS_2",SqlDbType.VarChar,55).Value = oAcct.Holder.LocalAddress.Address2;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALADDRESS_3",SqlDbType.VarChar,55).Value = oAcct.Holder.LocalAddress.Address3;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALCITY",SqlDbType.VarChar,25).Value = oAcct.Holder.LocalAddress.City;

                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALCITY_SEQNO", SqlDbType.VarChar, 2).Value = oAcct.Holder.LocalAddress.CitySeqNo;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALSTATE_CODE", SqlDbType.VarChar, 6).Value = oAcct.Holder.LocalAddress.StateISOCode;

                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALSTATE",SqlDbType.VarChar,25).Value = oAcct.Holder.LocalAddress.State;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALCOUNTRY",SqlDbType.VarChar,25).Value = oAcct.Holder.LocalAddress.Country;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALPIN",SqlDbType.VarChar,10).Value = oAcct.Holder.LocalAddress.PIN;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALPHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.Holder.LocalAddress.PhoneInd;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALALT_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.Holder.LocalAddress.AltPhoneInd;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALPHONE",SqlDbType.VarChar,17).Value = oAcct.Holder.LocalAddress.Phone;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALALT_PHONE_NO",SqlDbType.VarChar,100).Value = oAcct.Holder.LocalAddress.AltPhone;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALFAX",SqlDbType.VarChar,17).Value = oAcct.Holder.LocalAddress.Fax;
					//oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALEMAIL_ID",SqlDbType.VarChar,50).Value = oAcct.Holder.LocalAddress.email;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALUSER_TEXT_1",SqlDbType.VarChar,50).Value = oAcct.Holder.LocalAddress.usertext1;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALUSER_TEXT_2",SqlDbType.VarChar,50).Value = oAcct.Holder.LocalAddress.usertext2;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALUSER_TEXT_3",SqlDbType.VarChar,50).Value = oAcct.Holder.LocalAddress.usertext3;

					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNADDRESS_1",SqlDbType.VarChar,55).Value = oAcct.Holder.ForeignAddress.Address1;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNADDRESS_2",SqlDbType.VarChar,55).Value = oAcct.Holder.ForeignAddress.Address2;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNADDRESS_3",SqlDbType.VarChar,55).Value = oAcct.Holder.ForeignAddress.Address3;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNCITY",SqlDbType.VarChar,25).Value = oAcct.Holder.ForeignAddress.City;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNSTATE",SqlDbType.VarChar,25).Value = oAcct.Holder.ForeignAddress.State;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNCOUNTRY",SqlDbType.VarChar,25).Value = oAcct.Holder.ForeignAddress.Country;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNPIN",SqlDbType.VarChar,10).Value = oAcct.Holder.ForeignAddress.PIN;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNPHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.Holder.ForeignAddress.PhoneInd;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNALT_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.Holder.ForeignAddress.AltPhoneInd;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNPHONE",SqlDbType.VarChar,17).Value = oAcct.Holder.ForeignAddress.Phone;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNALT_PHONE_NO",SqlDbType.VarChar,100).Value = oAcct.Holder.ForeignAddress.AltPhone;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNFAX",SqlDbType.VarChar,17).Value = oAcct.Holder.ForeignAddress.Fax;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNEMAIL_ID",SqlDbType.VarChar,50).Value = oAcct.Holder.ForeignAddress.email;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNUSER_TEXT_1",SqlDbType.VarChar,50).Value = oAcct.Holder.ForeignAddress.usertext1;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNUSER_TEXT_2",SqlDbType.VarChar,50).Value = oAcct.Holder.ForeignAddress.usertext2;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNUSER_TEXT_3",SqlDbType.VarChar,50).Value = oAcct.Holder.ForeignAddress.usertext3;

					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEADDRESS_1",SqlDbType.VarChar,55).Value = oAcct.Holder.CrrpAddress.Address1;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEADDRESS_2",SqlDbType.VarChar,55).Value = oAcct.Holder.CrrpAddress.Address2;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEADDRESS_3",SqlDbType.VarChar,55).Value = oAcct.Holder.CrrpAddress.Address3;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATECITY",SqlDbType.VarChar,25).Value = oAcct.Holder.CrrpAddress.City;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATESTATE",SqlDbType.VarChar,25).Value = oAcct.Holder.CrrpAddress.State;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATECOUNTRY",SqlDbType.VarChar,25).Value = oAcct.Holder.CrrpAddress.Country;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEPIN",SqlDbType.VarChar,10).Value = oAcct.Holder.CrrpAddress.PIN;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEPHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.Holder.CrrpAddress.PhoneInd;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEALT_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.Holder.CrrpAddress.AltPhoneInd;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEPHONE",SqlDbType.VarChar,17).Value = oAcct.Holder.CrrpAddress.Phone;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEALT_PHONE_NO",SqlDbType.VarChar,100).Value = oAcct.Holder.CrrpAddress.AltPhone;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEFAX",SqlDbType.VarChar,17).Value = oAcct.Holder.CrrpAddress.Fax;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEEMAIL_ID",SqlDbType.VarChar,50).Value = oAcct.Holder.CrrpAddress.email;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEUSER_TEXT_1",SqlDbType.VarChar,50).Value = oAcct.Holder.CrrpAddress.usertext1;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEUSER_TEXT_2",SqlDbType.VarChar,50).Value = oAcct.Holder.CrrpAddress.usertext2;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_CORPORATEUSER_TEXT_3",SqlDbType.VarChar,50).Value = oAcct.Holder.CrrpAddress.usertext3;

					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDADDRESS_1",SqlDbType.VarChar,55).Value = oAcct.Holder.RegAdress.Address1;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDADDRESS_2",SqlDbType.VarChar,55).Value = oAcct.Holder.RegAdress.Address2;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDADDRESS_3",SqlDbType.VarChar,55).Value = oAcct.Holder.RegAdress.Address3;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDCITY",SqlDbType.VarChar,25).Value = oAcct.Holder.RegAdress.City;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDSTATE",SqlDbType.VarChar,25).Value = oAcct.Holder.RegAdress.State;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDCOUNTRY",SqlDbType.VarChar,25).Value = oAcct.Holder.RegAdress.Country;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDPIN",SqlDbType.VarChar,10).Value = oAcct.Holder.RegAdress.PIN;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDPHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.Holder.RegAdress.PhoneInd;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDALT_PHONE_INDICATOR",SqlDbType.VarChar,1).Value = oAcct.Holder.RegAdress.AltPhoneInd;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDPHONE",SqlDbType.VarChar,17).Value = oAcct.Holder.RegAdress.Phone;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDALT_PHONE_NO",SqlDbType.VarChar,100).Value = oAcct.Holder.RegAdress.AltPhone;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDFAX",SqlDbType.VarChar,17).Value = oAcct.Holder.RegAdress.Fax;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDEMAIL_ID",SqlDbType.VarChar,50).Value = oAcct.Holder.RegAdress.email;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDUSER_TEXT_1",SqlDbType.VarChar,50).Value = oAcct.Holder.RegAdress.usertext1;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDUSER_TEXT_2",SqlDbType.VarChar,50).Value = oAcct.Holder.RegAdress.usertext2;
					oCommAcct.Parameters.Add("@FIRST_HOLDER_REGISTEREDUSER_TEXT_3",SqlDbType.VarChar,50).Value = oAcct.Holder.RegAdress.usertext3;

                    oCommAcct.Parameters.Add("@FIRST_HOLDER_FOREIGNCOUNTRY_CODE", SqlDbType.VarChar, 2).Value = oAcct.Holder.ForeignAddress.CountryCodeISO;
                    oCommAcct.Parameters.Add("@FIRST_HOLDER_LOCALCOUNTRY_CODE", SqlDbType.VarChar, 2).Value = oAcct.Holder.LocalAddress.CountryCodeISO;
                }
				#endregion
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","After Client Address Parameters");

				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Before POA Parameters");
				#region POA Holder Details
				if(oAcct.Signatories != null && oAcct.Signatories.Count != 0)
				{
					string sPOAId = "", sPOA_REGISTRATION_NO = "", sPOA_SETUP_DATE = "", sGPA_BPA_FLAG = "", sEFFECTIVE_FROM_DATE = "", sEFFECTIVE_TO_DATE = "", sPOA_REMARKS = "", sHOLDER_INDICATOR = "";

					foreach(POAHolderDetails oPOAHolderDtls in oAcct.Signatories)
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

					if(sPOAId != "")
					{
						oCommAcct.Parameters.Add("@POA_ID",SqlDbType.VarChar,8000).Value = sPOAId;
						oCommAcct.Parameters.Add("@POA_REGISTRATION_NO",SqlDbType.VarChar,8000).Value = sPOA_REGISTRATION_NO;
						oCommAcct.Parameters.Add("@POA_SETUP_DATE",SqlDbType.VarChar,8000).Value = sPOA_SETUP_DATE;
						oCommAcct.Parameters.Add("@GPA_BPA_FLAG",SqlDbType.VarChar,8000).Value = sGPA_BPA_FLAG;
						oCommAcct.Parameters.Add("@EFFECTIVE_FROM_DATE",SqlDbType.VarChar,8000).Value = sEFFECTIVE_FROM_DATE;
						oCommAcct.Parameters.Add("@EFFECTIVE_TO_DATE",SqlDbType.VarChar,8000).Value = sEFFECTIVE_TO_DATE;
						oCommAcct.Parameters.Add("@POA_REMARKS",SqlDbType.VarChar,8000).Value = sPOA_REMARKS;
						oCommAcct.Parameters.Add("@HOLDER_INDICATOR",SqlDbType.VarChar,8000).Value = sHOLDER_INDICATOR;
					}
				}
				#endregion
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","After POA Parameters");

				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Before Freeze Parameters");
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
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","After Freeze Parameters");

				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Before Signatory Parameters");
				#region Client Signatories Details
				if(oAcct.ClientSignatories != null && oAcct.ClientSignatories.Count != 0)
				{
					string sSIGNATORY_NO = "", sSIGNATORY_NAME = "", sSIGNATORY_REFERENCE = "", sSIGNATORY_INDICATOR = "", sSIGNATORY_AADHAR= "", sSIGNATORY_AADHAR_VERIFIED="";

					foreach(ClientSignatory oSignatory in oAcct.ClientSignatories)
					{
						sSIGNATORY_NO += oSignatory.Number + "~";
						sSIGNATORY_NAME += oSignatory.Name + "~";
						sSIGNATORY_REFERENCE += oSignatory.Reference + "~";
						sSIGNATORY_INDICATOR += oSignatory.Indicator + "~";
                        sSIGNATORY_AADHAR += oSignatory.Aadhar + "~";
                        sSIGNATORY_AADHAR_VERIFIED += oSignatory.IsAadharVerified + "~";
					}

					if(sSIGNATORY_NO != "")
					{
						oCommAcct.Parameters.Add("@SIGNATORY_NO",SqlDbType.VarChar,8000).Value = sSIGNATORY_NO;
						oCommAcct.Parameters.Add("@SIGNATORY_NAME",SqlDbType.VarChar,8000).Value = sSIGNATORY_NAME;
						oCommAcct.Parameters.Add("@SIGNATORY_REFERENCE",SqlDbType.VarChar,8000).Value = sSIGNATORY_REFERENCE;
						oCommAcct.Parameters.Add("@SIGNATORY_INDICATOR",SqlDbType.VarChar,8000).Value = sSIGNATORY_INDICATOR;
                        oCommAcct.Parameters.Add("@SIGNATORY_UNIQUE_IDENTIFICATION_NUMBER", SqlDbType.VarChar, 8000).Value = sSIGNATORY_AADHAR;
                        oCommAcct.Parameters.Add("@IS_SIGNATORY_AADHAR_VERIFIED", SqlDbType.VarChar, 8000).Value = sSIGNATORY_AADHAR_VERIFIED;
					}
				}
				#endregion
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","After Signatory Parameters");

				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Before Trust CMID Mapping Parameters");
				#region Client Trust CMID Mapping
				if(oAcct.TrustCMIDMappings != null && oAcct.TrustCMIDMappings.Count != 0)
				{
					string sCMID = string.Empty, sExchangeId = string.Empty, sLinkedDate = string.Empty, sDeLinkedDate = string.Empty, sIsActive=string.Empty;

					foreach(TrustCmidMapping CMIDMapping in oAcct.TrustCMIDMappings)
					{
						sCMID += CMIDMapping.CMID + "~";
						sExchangeId += Convert.ToString(CMIDMapping.ExchangeID) + "~";
						sLinkedDate += CMIDMapping.LinkedOn.ToString("yyyy-MM-dd") + "~";
						sDeLinkedDate += ((CMIDMapping.DLinkedOn != DateTime.MinValue) ? CMIDMapping.DLinkedOn.ToString("yyyy-MM-dd") : "NULL") + "~";
						sIsActive += Convert.ToString(CMIDMapping.IsActive) + "~";
					}

					if(sCMID != string.Empty)
					{
						oCommAcct.Parameters.Add("@CMID",SqlDbType.VarChar,8000).Value = sCMID;
						oCommAcct.Parameters.Add("@EXCHANGEID",SqlDbType.VarChar,8000).Value = sExchangeId;
						oCommAcct.Parameters.Add("@LINKED_DATE",SqlDbType.VarChar,8000).Value = sLinkedDate;
						oCommAcct.Parameters.Add("@DELINKED_DATE",SqlDbType.VarChar,8000).Value = sDeLinkedDate;
						oCommAcct.Parameters.Add("@CMID_IS_ACTIVE",SqlDbType.VarChar,8000).Value = sIsActive;
					}
				}
				#endregion
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","After Trust CMID MappingParameters");

				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Before Other Parameters");
				#region Other Details
				oCommAcct.Parameters.Add("@BILL_SCHEME_CODE",SqlDbType.VarChar,2).Value = oAcct.BillRateCode;
				//oCommAcct.Parameters.Add("@OTHER_DETAIL_TRADING_ID",SqlDbType.VarChar,15).Value = DBNull.Value;
				//oCommAcct.Parameters.Add("@OTHER_DETAIL_TRADER_NAME",SqlDbType.VarChar,50).Value = DBNull.Value;
				oCommAcct.Parameters.Add("@FAX_INDEMNITY",SqlDbType.Char,1).Value = oAcct.FaxIndemnity ? 'Y' : 'N';
				oCommAcct.Parameters.Add("@CHARGE_BANK_ACCT_NO",SqlDbType.VarChar,20).Value = Holder.ChargeBankAccnt.AccountNumber;
				oCommAcct.Parameters.Add("@CHARGE_BANK_MICR",SqlDbType.VarChar,9).Value = Holder.ChargeBankAccnt.MICR;
				if (oAcct.Holder.ChargeBankAccnt.BankCode != "") 
					oCommAcct.Parameters.Add("@CHARGE_BANK_ACCT_TYPE_CODE",SqlDbType.Int).Value = Holder.ChargeBankAccnt.AccountType;
				oCommAcct.Parameters.Add("@CHARGE_BANK_BRANCH_CODE",SqlDbType.Char,12).Value = Holder.ChargeBankAccnt.BranchCode;
				oCommAcct.Parameters.Add("@NATURE_OF_BUSINESS",SqlDbType.VarChar,100).Value = oAcct.Holder.NatureOfBusiness;
				//oCommAcct.Parameters.Add("@FINANCIAL_STATUS",SqlDbType.VarChar,150).Value = DBNull.Value;
				oCommAcct.Parameters.Add("@SMS_FLAG",SqlDbType.VarChar,1).Value = oAcct.Holder.SMS_FLAG;
                //oCommAcct.Parameters.Add("@SMART_REGIS_INDICATOR", SqlDbType.VarChar, 1).Value = oAcct.Holder.Smart_City_flag;
                oCommAcct.Parameters.Add("@TRUST_FLAG",SqlDbType.VarChar,1).Value = oAcct.TrustFlag;
				oCommAcct.Parameters.Add("@NEGATIVE_NOMINATION_FLAG",SqlDbType.VarChar,1).Value = oAcct.NegativeNominationFlag;
				oCommAcct.Parameters.Add("@NEGATIVE_NOMINATION_REMARKS",SqlDbType.VarChar,100).Value = oAcct.NegativeNominationRemark;
				oCommAcct.Parameters.Add("@IPV_TYPE",SqlDbType.VarChar,15).Value = oAcct.IPVType;
				oCommAcct.Parameters.Add("@IPV_PERFORMED",SqlDbType.Char,1).Value = oAcct.IPVPerformed;
				oCommAcct.Parameters.Add("@DIS_ISSUANCE_FLAG",SqlDbType.VarChar,5).Value = oAcct.sDisIssuanceFlag;

                oCommAcct.Parameters.Add("@BONAFIDE_FLAG", SqlDbType.VarChar, 1).Value = oAcct.BonafideFlag;
                
                oCommAcct.Parameters.Add("@CAS_FLAG",SqlDbType.VarChar,2).Value = this.sCASFlag ;
				oCommAcct.Parameters.Add("@CAS_MODE",SqlDbType.VarChar,2).Value = this.sCASMode ;
				oCommAcct.Parameters.Add("@MENTAL_DISABILITY_FLAG",SqlDbType.VarChar,1).Value = this.MentalDisabilityFlag ;

				oCommAcct.Parameters.Add("@FIRST_HOLDER_REL_CODE_FOR_EMAIL",SqlDbType.VarChar,2).Value = this.FirstHolderRelCodeForEmail;
				oCommAcct.Parameters.Add("@FIRST_HOLDER_REL_CODE_FOR_MOBILE_NO",SqlDbType.VarChar,2).Value = this.FirstHolderRelCodeForMobileno;
				oCommAcct.Parameters.Add("@FIRST_HOLDER_REL_FLAG_FOR_EMAIL",SqlDbType.VarChar,2).Value = this.FirstHolderRelFlagForEmail;
				oCommAcct.Parameters.Add("@FIRST_HOLDER_REL_FLAG_FOR_MOBILE_NO",SqlDbType.VarChar,2).Value = this.FirstHolderRelFlagForMobileno;
				oCommAcct.Parameters.Add("@FIRST_HOLDER_REL_NAME_FOR_EMAIL",SqlDbType.VarChar,135).Value = this.FirstHolderRelNameforEmail;
				oCommAcct.Parameters.Add("@FIRST_HOLDER_REL_NAME_FOR_MOBILE_NO",SqlDbType.VarChar,135).Value = this.FirstHolderRelNameforMobileno;
				oCommAcct.Parameters.Add("@FIRST_HOLDER_REL_PAN_FOR_EMAIL",SqlDbType.VarChar,10).Value = this.FirstHolderRelPanforEmail;
				oCommAcct.Parameters.Add("@FIRST_HOLDER_REL_PAN_FOR_MOBILE_NO",SqlDbType.VarChar,10).Value = this.FirstHolderRelPanforMobileno;

				if (oAcct.Group != "")
					oCommAcct.Parameters.Add("@GROUP_CODE",SqlDbType.Int).Value = oAcct.Group;
				oCommAcct.Parameters.Add("@GROUP_NAME",SqlDbType.VarChar,50).Value = oAcct.GroupName;
				oCommAcct.Parameters.Add("@IS_COMPRESSED_MAIL",SqlDbType.Char,1).Value = oAcct.CompressedMail;
				oCommAcct.Parameters.Add("@REPORT_FORMAT",SqlDbType.Char,1).Value = oAcct.ReportFormat;
				oCommAcct.Parameters.Add("@IS_SIGNED_PDF",SqlDbType.Char,1).Value = oAcct.SignedPDF;
				oCommAcct.Parameters.Add("@IS_ENCRYPTED_PDF",SqlDbType.Char,1).Value = oAcct.EncryptedPDF;

				oCommAcct.Parameters.Add("@SPECIAL_ACCT_REMARK",SqlDbType.Int).Value = oAcct.SpecialAccount;
				oCommAcct.Parameters.Add("@PMLA_IS_STAFF",SqlDbType.Char,1).Value = oAcct.PMLAStaffAccount;
				oCommAcct.Parameters.Add("@PMLA_IS_HOUSE_ACCT",SqlDbType.Char,1).Value = oAcct.PMLAHouseAccount;
				oCommAcct.Parameters.Add("@PMLA_IS_SUSP_BACKGROUND",SqlDbType.Char,1).Value = oAcct.PMLAAcctWithSuspBackground;
				oCommAcct.Parameters.Add("@PMLA_IS_CIRCULAR_TRADING",SqlDbType.Char,1).Value = oAcct.PMLACircularTradingAccts;
				//oCommAcct.Parameters.Add("@PMLA_IS_SIMILAR_CLOSE_NAME",SqlDbType.Char,1).Value = DBNull.Value;
				oCommAcct.Parameters.Add("@PMLA_IS_OTHER",SqlDbType.Char,1).Value = oAcct.PMLAOtherAccts;
				oCommAcct.Parameters.Add("@PMLA_REMARKS",SqlDbType.VarChar,255).Value = oAcct.PMLARemarks;
				oCommAcct.Parameters.Add("@FRANCHISE_CODE",SqlDbType.VarChar,15).Value = oAcct.FranchiseCode;
				oCommAcct.Parameters.Add("@DOCUMENT_RECEIVED",SqlDbType.VarChar,5).Value = oAcct.DocumentRecieved;
				oCommAcct.Parameters.Add("@APPLICATION_NUMBER",SqlDbType.VarChar,20).Value = oAcct.ApplicationNumber;
				oCommAcct.Parameters.Add("@BSDA_FLAG",SqlDbType.Char,1).Value = oAcct.BSDA;
				oCommAcct.Parameters.Add("@RGESS_FLAG",SqlDbType.Char,1).Value = oAcct.RGESS;
				oCommAcct.Parameters.Add("@IS_ESTATEMENT",SqlDbType.VarChar,3).Value = oAcct.EStatement;
				oCommAcct.Parameters.Add("@RISK_CATEGORY",SqlDbType.VarChar,3).Value = oAcct.RiskCategory;
				oCommAcct.Parameters.Add("@ANNUAL_REPORT_FLAG",SqlDbType.Char,1).Value = oAcct.AnnualReportFlag;
				oCommAcct.Parameters.Add("@PLEDGE_SI_FLAG",SqlDbType.Char,1).Value = oAcct.PledgeSIFlag;
				oCommAcct.Parameters.Add("@EMAIL_DOWNLOAD_TO_RTA",SqlDbType.Char,1).Value = oAcct.EmailRTA;
				oCommAcct.Parameters.Add("@FIRST_HOLDER_AADHAAR",SqlDbType.VarChar,15).Value = oAcct.AadharIdFirstHolder;
				oCommAcct.Parameters.Add("@SECOND_HOLDER_AADHAAR",SqlDbType.VarChar,15).Value = oAcct.AadharIdSecondHolder;
				oCommAcct.Parameters.Add("@THIRD_HOLDER_AADHAAR",SqlDbType.VarChar,15).Value = oAcct.AadharIdThirdHolder;
				oCommAcct.Parameters.Add("@FIRST_HOLDER_CUSTID",SqlDbType.VarChar,15).Value = oAcct.CustIdFirstHolder;
				oCommAcct.Parameters.Add("@SECOND_HOLDER_CUSTID",SqlDbType.VarChar,15).Value = oAcct.CustIdSecondHolder;
				oCommAcct.Parameters.Add("@THIRD_HOLDER_CUSTID",SqlDbType.VarChar,15).Value = oAcct.CustIdThirdHolder;
				oCommAcct.Parameters.Add("@CUSTOMER_REMARK",SqlDbType.VarChar,200).Value = oAcct.CustomerRemark;

                oCommAcct.Parameters.Add("@FIRST_HOLDER_FATCA_DETAILS", SqlDbType.VarChar, 10).Value = oAcct.sFatcaDetails;
                oCommAcct.Parameters.Add("@FIRST_HOLDER_FATCA_COUNTRY", SqlDbType.VarChar, 50).Value = oAcct.sFATCACountry;
                oCommAcct.Parameters.Add("@FIRST_HOLDER_FATCA_PLACE", SqlDbType.VarChar, 50).Value = oAcct.sFATCAPlace;
                oCommAcct.Parameters.Add("@FIRST_HOLDER_FATCA_TIN", SqlDbType.VarChar, 30).Value = oAcct.sFATCATINNO;
                oCommAcct.Parameters.Add("@FIRST_HOLDER_FATCA_TIN_COUNTRY", SqlDbType.VarChar, 50).Value = oAcct.sFATCATINCountry;
                oCommAcct.Parameters.Add("@FIRST_HOLDER_FATCA_TIN_TYPE", SqlDbType.VarChar, 30).Value = oAcct.sFATCATINTYPE;
                oCommAcct.Parameters.Add("@GSTIN_NO", SqlDbType.VarChar, 30).Value = oAcct.GSTIN;
                
				#endregion
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","After Other Parameters");

				string ParamName = "", ParamValue = "";
				foreach(SqlParameter param in oCommAcct.Parameters)
				{
					ParamName = param.ParameterName;
					ParamValue = Convert.ToString(param.Value);
					Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Parameter Name: " + ParamName);
					Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Parameter Value: " + ParamValue);
				}
				
				
				oCommAcct.Parameters.Add("@DATE_OF_RECEIPT",SqlDbType.DateTime).Value = DATE_OF_RECEIPT;
				oCommAcct.Parameters.Add("@CUSTODIAN_EMAIL",SqlDbType.VarChar,50).Value = CUSTODIAN_EMAIL;
                oCommAcct.Parameters.Add("@IS_FIRST_HOLDER_AADHAR_VERIFIED", SqlDbType.VarChar, 1).Value = oAcct.IsAadharVerifiedFirstHolder;
                oCommAcct.Parameters.Add("@IS_SECOND_HOLDER_AADHAR_VERIFIED", SqlDbType.VarChar, 1).Value = oAcct.IsAadharVerifiedSecondHolder;
                oCommAcct.Parameters.Add("@IS_THIRD_HOLDER_AADHAR_VERIFIED", SqlDbType.VarChar, 1).Value = oAcct.IsAadharVerifiedThirdHolder;
                oCommAcct.Parameters.Add("@AADHAR_VAULT_REF_FIRST_HOLDER", SqlDbType.VarChar, 100).Value = oAcct.AadharVaultRefFirstHolder;
                oCommAcct.Parameters.Add("@AADHAR_VAULT_REF_SECOND_HOLDER", SqlDbType.VarChar, 100).Value = oAcct.AadharVaultRefSecondHolder;
                oCommAcct.Parameters.Add("@AADHAR_VAULT_REF_THIRD_HOLDER", SqlDbType.VarChar, 100).Value = oAcct.AadharVaultRefThirdHolder;
                if(oAcct.NonVoluntaryBSDA != "" && oAcct.NonVoluntaryBSDA != null)
                    oCommAcct.Parameters.Add("@VOLUNTARY_NON_BSDA_FLAG", SqlDbType.VarChar, 1).Value = oAcct.NonVoluntaryBSDA;
                
                Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","Before ExecuteNonQuery()");
				oCommAcct.ExecuteNonQuery();
				Util.WriteTrace("","CDSLSimpleAcct","ManageAcctOpeningTempData","After ExecuteNonQuery()");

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
