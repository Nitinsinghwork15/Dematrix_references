
using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Collections.Specialized ; 
using System.Data.SqlClient ;
using System.Data ;
using System.Web.UI.HtmlControls ;
using System.Web.UI.WebControls ;  
using System.Security ;
using System.Xml;
  
namespace eDPBOS.NSDL
{
	/// <summary>
	/// Summary description for CorpAccount.
	/// </summary>
	public class CorpAccount : eDPBOSClient 
	{ 	
		private System.ComponentModel.Container components = null;
		System.IFormatProvider format = new System.Globalization.CultureInfo("en-US", true);
		//private eDPBOS.eBOSException mLastError = new eBOSException()  ;
		
		public enum AddressType
		{
			FOREIGN = 01,
			CORRESPONDANCE = 02,
			LOCAL = 03
		}	
		public CorpAccount(System.ComponentModel.IContainer container)
		{
			/// <summary>
			/// Required for Windows.Forms Class Composition Designer support
			/// </summary>
			container.Add(this);
			InitializeComponent();

			//
			// TODO: Add any constructor code after InitializeComponent call
			//
		}

		public CorpAccount()
		{
			/// <summary>
			/// Required for Windows.Forms Class Composition Designer support
			/// </summary>
			InitializeComponent();

			//
			// TODO: Add any constructor code after InitializeComponent call
			//
		}

		public CorpAccount(string AccountID)
		{
			this.mAcctID = AccountID;		
		}
        public override bool Update(string sUserId)
        {
            throw new NotImplementedException();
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
		# region private variables 
		private string  mSebiRegNumber ;
		private int mCategory = -1 ;
		protected string mClient_Mode;
		protected string mPoa_Flag;
		protected string mEntryBy; 	
		protected string mAUTHORISED_BY;
		protected string mAUTHORISED_BY2;
		protected string mDPMVersion;
		protected string mIsInwardMandetory;
		protected string sFATCADetails;
		protected string sDisIssuanceFlag;
		//protected string sFATCACountry;
		//protected string sFATCAPlace;
        protected string sFATCATINCountry;
        protected string sFATCATINNO;
        protected string sFATCATINTYPE;
        protected string sKYCRefNo;
        protected string mAcctOpenInsertModeSP = "";
        public string OP_ID = "";
		#endregion 		
		# region update flag
		private  bool bSebiRegNumber;
		private  bool  bCategory ;		
		#endregion 

		#region lock check 
		public bool SebiRegNumberLocked 
		{
			get 
			{
				switch (this.mTransactionStatusCode)
				{
					case  AccountManager.STATE_REGISTERED_AT_BO :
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
						if(this.mClientID == "")// same as CAPTURED_AT_BO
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

		public bool	CategoryLocked 
		{
			get 
			{
				switch (this.mTransactionStatusCode)
				{
					case  AccountManager.STATE_REGISTERED_AT_BO :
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
						if(this.mClientID == "")// same as CAPTURED_AT_BO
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
		# endregion 

		# region public protperties 

		public  string IsInwardMandetory
		{
			get {return (this.mIsInwardMandetory);}
			set {this.mIsInwardMandetory = value; }
		}

		public  string AUTHORISED_BY
		{
			get {return (this.mAUTHORISED_BY);}
			set {this.mAUTHORISED_BY = value; }
		}

		public  string AUTHORISED_BY2
		{
			get {return (this.mAUTHORISED_BY2);}
			set {this.mAUTHORISED_BY2 = value; }
		}
		public  string EntryBy
		{
			get {return (this.mEntryBy);}
			set {this.mEntryBy = value; }
		}
		public  string Client_Mode
		{
			get {return (this.mClient_Mode);}
			set {this.mClient_Mode = value; }
		}

		public string SebiRegNumber
		{
			get {return this.mSebiRegNumber ;}
			set {this.bSebiRegNumber= true ; this.mSebiRegNumber = value ; }
		}

		public int Category 
		{
			get {return this.mCategory ;}
			set {this.bCategory = true ; this.mCategory = value ; }
		}

		public string Poa_flag
		{
		
			get{return (this.mPoa_Flag );	}
			set{this.mPoa_Flag = value ;	}						
		}

		public  string DPMVersion
		{
			get {return (this.mDPMVersion);}
			set {this.mDPMVersion = value; }
		}

		public string DISIssuanceFlag 
		{
			get{return (this.sDisIssuanceFlag);}
			set{this.sDisIssuanceFlag=value;}
		}
		public string FATCADetails 
		{
			get{return (this.sFATCADetails);}
			set{this.sFATCADetails=value;}
		}

        //public string FATCACountry 
        //{
        //    get{return (this.sFATCACountry);}
        //    set{this.sFATCACountry=value;}
        //}
        //public string FATCAPlace 
        //{
        //    get{return (this.sFATCAPlace);}
        //    set{this.sFATCAPlace=value;}
        //}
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

        public string AcctOpenInsertModeSP
        {
            get { return (this.mAcctOpenInsertModeSP); }
            set { this.mAcctOpenInsertModeSP = value; }
        }

		#endregion 
		
		#region public methods

		public int GetTransactionStatusNew()
		{
			int statusCode= 0;						
			SqlCommand oCommand = new SqlCommand ();
			try
			{	
				if (this.Transaction != null)			
					oCommand.Transaction = this.oTrans ;			
				oCommand.CommandText = "SELECT STATUS_CODE FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.AcctID + "'"  ; 
				oCommand.Connection = this.mConnNSDL;		
				if (oCommand.ExecuteScalar()!=System.DBNull.Value)			
					statusCode = System.Int32.Parse(oCommand.ExecuteScalar().ToString()) ;
				oCommand.Dispose(); 			
				return (statusCode);
			}
			catch(Exception ex)
			{	
				oCommand.Dispose(); 
				try
				{
					this.Transaction.Rollback(); 
				}
				catch{}
				this.mLastError.Message = ex.Message ;
				this.mLastError.Details = ex ;
				return (-1);
			}
		}


		public int GetTransactionStatus()
		{
			int statusCode = 0 ; 				
			try 
			{
				SqlCommand oCommand = new SqlCommand ();
				oCommand.CommandText = "SELECT STATUS_CODE FROM BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.AcctID + "'"  ; 
				oCommand.Connection = this.mConnNSDL ;
				if (this.Transaction!= null)
					oCommand.Transaction = this.Transaction ;
				
				if (oCommand.ExecuteScalar()!=System.DBNull.Value)	
					statusCode = System.Int32.Parse(oCommand.ExecuteScalar().ToString()) ;
				return (statusCode); 
			}
			catch(Exception ex)
			{			
				try
				{
					this.Transaction.Rollback(); 
				}
				catch{}
				this.mLastError.Message = Global.GetErrorMsg("ERR00050.") ;  
				this.mLastError.Details = ex ; 
				return(-1);
			}
		}
		
		private ArrayList DocsIntToArrayList(int docsRevieved)
		{			
			SqlCommand oCommand = new SqlCommand ();
			ArrayList   SelectedDocuments  = new ArrayList(); 
			SqlDataReader oReader = null ;  
			try
			{
				string strAllDocuments = "";		
				int currentDocCode = 0 ;
				strAllDocuments  = "SELECT DOC_CODE,DOC_DESCRIPTION FROM ACCTOPENDOCS_MASTER WHERE ACCOUNT_TYPE = '"+ AccountManager.ACCOUNT_TYPE_CORPORATE + "'" ;
				oCommand.CommandText = strAllDocuments;				
				oCommand.Connection = this.mConnNSDL;
				oReader = oCommand.ExecuteReader() ;						
				while(oReader.Read()) 
				{
					
					currentDocCode = System.Int32.Parse( oReader["DOC_CODE"].ToString()) ;
					if ((docsRevieved & currentDocCode) != 0 )/*CHECK IF DOC IS SELECTED ONE */       
					{
						SelectedDocuments.Add (currentDocCode.ToString() );		
					}
				}
				oReader.Close(); 
				return (SelectedDocuments);
			}
			catch (Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00050.2") ;  
				this.mLastError.Details = ex ; 
				return (null);
			}
		
		}		
	
		public bool UpdateCancelledAccts()
		{
			try
			{
				SqlCommand oCommand=new SqlCommand ();

				string StrCanQuery="SELECT * FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID  = '"+ this.mAcctID +"' AND STATUS_CODE=1003 ";
				oCommand.CommandText =  StrCanQuery ;	

				if (this.oTrans != null) 
					oCommand.Transaction = this.oTrans; 

				oCommand.Connection=this.mConnNSDL;
				SqlDataAdapter dtApt=new SqlDataAdapter (oCommand);
				DataSet ds=new DataSet ();
				dtApt.Fill(ds);
				
				if(ds.Tables[0].Rows.Count > 0)
				{
					oCommand.CommandText = "DELETE NR FROM "
						+ "TMP_BO_CLIENT_MASTER BCM JOIN TMP_NOMINEE_REGISTER NR "
						+ "ON NR.ACCT_ID=BCM.ACCT_ID "
						+ "WHERE BCM.ACCT_ID= '"+ this.mAcctID +"' " ;

					oCommand.Connection = this.mConnNSDL ;	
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
				this.mLastError.Message = ex.Message ;
				this.mLastError.Details = ex ;
				return false;
			}
		}
		public override bool Update()		
		{
			throw(new Exception("UNEXPECTED ERROR"));			
		}
		
		public bool UpdateTempTable()
		{
			try
			{
				string makeHistory = "";
				SqlCommand oCommand=new SqlCommand ();
				string StrQuery="SELECT * FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID  = '"+ this.mAcctID +"' ";
				oCommand.CommandText =  StrQuery ;	
				if (this.oTrans != null) 
					oCommand.Transaction = this.oTrans; 
				oCommand.Connection=this.mConnNSDL;
				if(oCommand.ExecuteNonQuery()==-1)
				{

					oCommand.CommandText ="INSERT INTO TMP_BO_CLIENT_MASTER"
						+ " SELECT *,NULL 'SIGNATURE_MOD',NULL 'SI_MOD', NULL 'PRI_MOD' FROM BO_CLIENT_MASTER "
						+ " WHERE ACCT_ID= '"+ this.mAcctID +"' ";

					oCommand.Connection = this.mConnNSDL ;	
					//this.mLastError = this.mLastError + "UPDATE TMP_BO_CLIENT_MASTER" ;
					oCommand.ExecuteScalar();				
					//this.mLastError = this.mLastError + "UPDATE TMP_BO_CLIENT_MASTER 2A" ;

					oCommand.CommandText ="	INSERT INTO TMP_ACCT_CORRESPONDANCE_DETAILS "
						+ " SELECT ACD.* FROM BO_CLIENT_MASTER BCM JOIN ACCT_CORRESPONDANCE_DETAILS ACD "
						+ " ON ACD.ACCT_ID=BCM.ACCT_ID "
						+ " WHERE BCM.ACCT_ID= '"+ this.mAcctID +"' ";

					//this.mLastError = this.mLastError + "UPDATE TMP_ACCT_CORRESPONDANCE_DETAILS" ;
					oCommand.ExecuteScalar();				
					//this.mLastError = this.mLastError + "UPDATE TMP_ACCT_CORRESPONDANCE_DETAILS 2A" ;

					oCommand.CommandText =" INSERT INTO TMP_NOMINEE_REGISTER "
						+ " SELECT NR.* FROM BO_CLIENT_MASTER BCM JOIN NOMINEE_REGISTER NR "
						+ " ON NR.ACCT_ID=BCM.ACCT_ID "
						+ " WHERE BCM.ACCT_ID= '"+ this.mAcctID +"' AND IS_CANCELED='N' ";

					//this.mLastError = this.mLastError + "UPDATE TMP_NOMINEE_REGISTER" ;
					oCommand.ExecuteScalar();				
					//this.mLastError = this.mLastError + "UPDATE TMP_NOMINEE_REGISTER 2A" ;

					oCommand.CommandText =" INSERT INTO TMP_BO_CLIENT_MASTER_OTHER_DETAILS "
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
						+ " SECOND_HOLDER_PAN_FLAG,THIRD_HOLDER_PAN_FLAG,POA_FLAG,NATURE_OF_BUSINESS,FINANCIAL_STATUS,IPV_TYPE,IPV_PERFORMED,SI_EXECUTION_DATE,"
						+ " PMLA_IS_STAFF,PMLA_IS_HOUSE_ACCT,PMLA_IS_CIRCULAR_TRADING,"
						+ " PMLA_IS_SIMILAR_CLOSE_NAME,PMLA_IS_OTHER,PMLA_REMARKS,"
						+ " GROUP_NAME,IS_COMPRESSED_MAIL,REPORT_FORMAT,IS_SIGNED_PDF,IS_ENCRYPTED_PDF,FIRST_HOLDER_AUTH_FLAG,SECOND_HOLDER_AUTH_FLAG,THIRD_HOLDER_AUTH_FLAG,"
                        + " COMMODITY_FLAG,IFSC,FRANCHISE_CODE,BSDA_FLAG,RGESS_FLAG,CUSTODIAL_CLIENT_FLAG,FIRST_HOLDER_AADHAAR,FIRST_NO_DOWNLOAD_EMAIL_TO_RTA,RISK_CATEGORY,IS_ESTATEMENT,"
						+ " CARE_OF_ADD_FLAG,MINOR_HOLDER_NOMINEE_NAME,MINOR_HOLDER_NOMINEE_ADDR1,MINOR_HOLDER_NOMINEE_ADDR2,MINOR_HOLDER_NOMINEE_ADDR3,"
						+ " MINOR_HOLDER_NOMINEE_ADDR4,MINOR_HOLDER_NOMINEE_PIN,MINOR_HOLDER_NOMINEE_INDICATOR,PMLA_IS_SPECIAL_CATEGORY,"
						+ " Minor_Nominee_Guardian_Country,FOREIGN_COUNTRY,FIRST_HOLDER_COUNTRY,NOMINEE_GUARDIAN_COUNTRY,"
						+ " SECOND_HOLDER_COUNTRY,THIRD_HOLDER_COUNTRY,MINOR_HOLDER_NOMINEE_COUNTRY,SECOND_HOLDER_DOB,THIRD_HOLDER_DOB,FIRST_HOLDER_STATE,FOREIGN_ADDRESS_STATE,GROSS_ANNUAL_INCOME_RANGE,NET_WORTH,NET_WORTH_DATE,LEI_NO,FIRST_HOLDER_ISD_CODE_MOBILE_NO,SECOND_HOLDER_ISD_CODE_MOBILE_NO,THIRD_HOLDER_ISD_CODE_MOBILE_NO, PAN_FLAG_FIRST_HOLDER,PAN_FLAG_SECOND_HOLDER,PAN_FLAG_THIRD_HOLDER)"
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
						+ "	,BCOD.SECOND_HOLDER_PAN_FLAG,BCOD.THIRD_HOLDER_PAN_FLAG,BCOD.POA_FLAG,BCOD.NATURE_OF_BUSINESS,BCOD.FINANCIAL_STATUS"
						+ " ,BCOD.IPV_TYPE,BCOD.IPV_PERFORMED,BCOD.SI_EXECUTION_DATE,BCOD.PMLA_IS_STAFF,BCOD.PMLA_IS_HOUSE_ACCT,BCOD.PMLA_IS_CIRCULAR_TRADING,BCOD.PMLA_IS_SIMILAR_CLOSE_NAME,BCOD.PMLA_IS_OTHER,BCOD.PMLA_REMARKS" 
						+ " ,BCOD.GROUP_NAME,BCOD.IS_COMPRESSED_MAIL,BCOD.REPORT_FORMAT,BCOD.IS_SIGNED_PDF,BCOD.IS_ENCRYPTED_PDF,BCOD.FIRST_HOLDER_AUTH_FLAG,BCOD.SECOND_HOLDER_AUTH_FLAG,BCOD.THIRD_HOLDER_AUTH_FLAG,BCOD.COMMODITY_FLAG,BCOD.IFSC,BCOD.FRANCHISE_CODE"
                        + " ,BCOD.BSDA_FLAG,BCOD.RGESS_FLAG,BCOD.CUSTODIAL_CLIENT_FLAG,BCOD.FIRST_HOLDER_AADHAAR,BCOD.FIRST_NO_DOWNLOAD_EMAIL_TO_RTA,BCOD.RISK_CATEGORY,BCOD.IS_ESTATEMENT,BCOD.CARE_OF_ADD_FLAG,BCOD.MINOR_HOLDER_NOMINEE_NAME,BCOD.MINOR_HOLDER_NOMINEE_ADDR1,"
						+ " BCOD.MINOR_HOLDER_NOMINEE_ADDR2,BCOD.MINOR_HOLDER_NOMINEE_ADDR3,BCOD.MINOR_HOLDER_NOMINEE_ADDR4,BCOD.MINOR_HOLDER_NOMINEE_PIN,BCOD.MINOR_HOLDER_NOMINEE_INDICATOR,BCOD.PMLA_IS_SPECIAL_CATEGORY,BCOD.Minor_Nominee_Guardian_Country,"
						+ " BCOD.FOREIGN_COUNTRY,BCOD.FIRST_HOLDER_COUNTRY,BCOD.NOMINEE_GUARDIAN_COUNTRY,BCOD.SECOND_HOLDER_COUNTRY,BCOD.THIRD_HOLDER_COUNTRY,BCOD.MINOR_HOLDER_NOMINEE_COUNTRY,BCOD.SECOND_HOLDER_DOB,BCOD.THIRD_HOLDER_DOB,BCOD.FIRST_HOLDER_STATE,BCOD.FOREIGN_ADDRESS_STATE,BCOD.GROSS_ANNUAL_INCOME_RANGE,BCOD.NET_WORTH,BCOD.NET_WORTH_DATE,BCOD.LEI_NO,BCOD.FIRST_HOLDER_ISD_CODE_MOBILE_NO,BCOD.SECOND_HOLDER_ISD_CODE_MOBILE_NO,BCOD.THIRD_HOLDER_ISD_CODE_MOBILE_NO, BCOD.PAN_FLAG_FIRST_HOLDER,BCOD.PAN_FLAG_SECOND_HOLDER,BCOD.PAN_FLAG_THIRD_HOLDER"
                        + "	FROM BO_CLIENT_MASTER BCM JOIN BO_CLIENT_MASTER_OTHER_DETAILS BCOD "
						+ " ON BCOD.ACCT_ID=BCM.ACCT_ID "
						+ " WHERE BCM.ACCT_ID= '"+ this.mAcctID +"' ";

					//this.mLastError = this.mLastError + "UPDATE TMP_BO_CLIENT_MASTER_OTHER_DETAILS" ;
					oCommand.ExecuteScalar();				
					//this.mLastError = this.mLastError + "UPDATE TMP_BO_CLIENT_MASTER_OTHER_DETAILS 2A" ;

					return true;
				}
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError.Message = "In UpdateTempTable:" + ex.Message ;
				this.mLastError.Details = ex ;
				return false;
			}
		}


		public override bool Update(string sUserId, ref string Acct_Id, ref string retMsg)
		{
			bool retVal = false;
			SqlConnection   oConn = new SqlConnection(); 				
			ArrayList alstUpdateBoClientMaster =  new ArrayList (); 
			ArrayList alstUpdateBoClientMasterOtherDetail =  new ArrayList (); 	
			if(this.mClient_Mode=="EXST")
			{
				UpdateTempTable();
			}

			try
			{
        
				#region single fields - I 
                if (this.AcctOpenInsertModeSP.Trim().ToUpper() == "Y")
                {
                    if (this.OP_ID.ToString().Trim().ToUpper() == "ADD")
                    {
                        alstUpdateBoClientMaster.Add("STATUS_CODE = '" + AccountManager.STATE_REGISTERED_AT_BO + "'");
                    }
                    else
                    {
                        alstUpdateBoClientMaster.Add("STATUS_CODE = '" + this.StatusCode + "'");
                    }
                    alstUpdateBoClientMaster.Add("LAST_MODIFIED_ON = '" + DateTime.Now.ToString("yyyy-MM-dd") + "'");
                }
				if (this.bARN ) 
				{		
					alstUpdateBoClientMaster.Add ( "APP_REF_NO = '" + this.mARN + "'" );				}				  

				//if (this.bAccountGroup){alstUpdateBoClientMaster.Add ( "[GROUP] = '" + this.mAccountGroup + "'" );}
				if (this.bAccountGroup)
				{
					if (this.mAccountGroup != -1 )
						alstUpdateBoClientMaster.Add(" [GROUP]  = " + this.mAccountGroup ) ;
					else
						alstUpdateBoClientMaster.Add(" [GROUP]  = null ") ;
				}

				if (this.bCategory){alstUpdateBoClientMaster.Add ( "BENEFICIARY_CATEGORY_CODE = " + this.mCategory   );}
				if (this.bAcctSubType){alstUpdateBoClientMaster.Add(" BENEFICIARY_SUBTYPE_CODE = " + this.mAcctSubType) ;}				
				if (this.bAccntType){ alstUpdateBoClientMaster.Add( "BENEFICIARY_TYPE_CODE = " + this.mAccntType ); }
				if (this.bBillScheme){  alstUpdateBoClientMaster.Add(  "BILL_RATE_CODE= '" + this.mBillScheme + "'" ); }
				if (this.bBranch){ alstUpdateBoClientMaster.Add( "BRANCH_CODE	= '" + this.mBranch + "'" );}		
				//				if (this.bDOB )
				//				{
				//					string sDOB;
				//					if(this.mDOB==DateTime.MinValue)
				//						sDOB = "null";
				//					else 
				//						sDOB= "'" + this.DOB.ToString("yyyy-MM-dd") + "'";
				//					alstUpdateBoClientMaster.Add (  "DOB = " + sDOB);
				//				}	
				if (this.bName ){ alstUpdateBoClientMaster.Add  ( "FIRST_HOLDER_NAME= '" + this.mName.Replace("'","''")  + "'" );}				
				//				if(this.bOccupation){ alstUpdateBoClientMaster.Add ("OCCUPATION_CODE= '" + this.mOccupation  + "'") ;}
				if(this.bShortName){ alstUpdateBoClientMaster.Add ("SHORT_NAME	= '" + this.mShortName.Replace("'","''") + "'" );}
				if(this.bStatementFrequiency){alstUpdateBoClientMaster.Add("STATEMENT_FREQ_CODE	= '" + this.mStatementFrequiency + "'" );}
				char Value = 'N';
				if (this.mStandingInstructionIndicator)
				{
					Value = 'Y';
				}
				else 
				{
					Value = 'N';
				}
				if(this.bStandingInstructionIndicator){alstUpdateBoClientMaster.Add ( "STANDING_INST_INDICATOR	= '" + Value + "'") ;}								

				if(this.bRiskCategory) alstUpdateBoClientMasterOtherDetail.Add(" RISK_CATEGORY = '" + this.RiskCategory+"'");
				Value = 'N';
				if (this.mFaxIndemnity)
				{
					Value = 'Y';
				}
				else 
				{
					Value = 'N';
				}
				if(this.bFaxIndemnity){alstUpdateBoClientMaster.Add ( "FAX_INDEMNITY	= '" + Value + "'") ;}								
				if(this.bIntroducerRefID)
				{
					string sRefClientId;
					int iRefClientId = this.mIntroducerRefID;
					if (this.mIntroducerRefID != -1)
						sRefClientId = iRefClientId.ToString() ;
					else
						sRefClientId = "null";

					alstUpdateBoClientMaster.Add ( "INTRODUCER_CLIENT_ID = " + sRefClientId) ;
				}
				/*int TransStatus ;

				if(this.mClient_Mode=="EXST")
					TransStatus = this.GetTransactionStatus();
				else
					TransStatus = this.GetTransactionStatusNew();

				if (TransStatus == AccountManager.CAPTURED_AT_DPM ||TransStatus == AccountManager.MODIFIED)
				{
					alstUpdateBoClientMaster.Add ( "STATUS_CODE = " + AccountManager.MODIFIED ) ;		
				}*/								
				if (this.bDocumentRecieved )
				{
					int documentRecieved = 0 ;
					foreach (ListItem document in this.mDocumentRecieved )
					{
						documentRecieved = documentRecieved + System.Int32.Parse( document.Value.ToString()) ;
					}
					alstUpdateBoClientMaster.Add ( "DOC_RCVD = " + documentRecieved ) ;				
		
				}
		
				#endregion

				#region single fields -II 

				if (this.bRBIApprovalDate )
				{
					string sRBIDate;
					if(this.RBIApprovalDate ==DateTime.MinValue)
						sRBIDate = "null";
					else 
						sRBIDate = "'" + this.RBIApprovalDate.ToString("yyyy-MM-dd") + "'";				
					if (this.bRBIApprovalDate ){alstUpdateBoClientMasterOtherDetail.Add ("RBI_APPROVAL_DATE = " + sRBIDate );}
				}			
				if (this.bRBIReferenceNumber){alstUpdateBoClientMasterOtherDetail.Add ("RBI_REF_NO = '" + this.mRBIReferenceNumber + "'");}		
				if (this.bSebiRegNumber ){alstUpdateBoClientMasterOtherDetail.Add ("SEBI_REG_NO = '" + this.SebiRegNumber + "'");}		
				if (this.bITPANumber)alstUpdateBoClientMasterOtherDetail.Add (" FIRST_HOLDER_PAN = '" + this.mITPANumber +  "'");
				if (this.bMAPINId)alstUpdateBoClientMasterOtherDetail.Add (" FIRST_HOLDER_MAPIN = '" + this.mMAPINId +  "'");
				if (this.bMobileNo)alstUpdateBoClientMasterOtherDetail.Add (" FIRST_HOLDER_MOBILENO = '" + this.mMobileNo +  "'");
                //shweta
                if (this.bISDCode) alstUpdateBoClientMasterOtherDetail.Add(" FIRST_HOLDER_ISD_CODE_MOBILE_NO = '" + this.mISDCode + "'");
                //byp
                if (this.bLEINo) alstUpdateBoClientMasterOtherDetail.Add("LEI_NO ='" + this.mLEINo + "'");
                //if (this.bNetWorth) alstUpdateBoClientMasterOtherDetail.Add("NET_WORTH ='" + this.mNetWorth + "'");
                if (this.bNetWorth)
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


                if (this.bSMSFlag)alstUpdateBoClientMasterOtherDetail.Add (" FIRST_HOLDER_SMS_FLAG = '" + this.mSMSFlag +  "'");
				if (this.bTaxDeductStatus)alstUpdateBoClientMasterOtherDetail.Add ("TAX_DEDUCT_STATUS  = '" + this.mTaxDeductStatus  +  "'");
				//				if (this.bFHName)alstUpdateBoClientMasterOtherDetail.Add ("FIRST_HOLDER_FATHER_NAME  = '" + this.mFHName+  "'");
		

				alstUpdateBoClientMasterOtherDetail.Add ("POA_FLAG  = '" + this.Poa_flag  +  "'");

				if (this.bSIExecDate )
				{
					string sSIExecDate;
					if(this.mSIExecDate==DateTime.MinValue)
						sSIExecDate = "null";
					else 
						sSIExecDate= "'" + this.StandingInstructionExecDate.ToString("yyyy-MM-dd") + "'";
					alstUpdateBoClientMasterOtherDetail.Add ("SI_EXECUTION_DATE = " + sSIExecDate);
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
					alstUpdateBoClientMasterOtherDetail.Add ("AUTO_PLEDGE_SI_FLAG = '" + Value + "'");
				}

				//PMLA Details
				if (this.bPMLAStaffAccount)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_IS_STAFF = '" + this.mPMLAStaffAccount +  "'");
				if (this.bPMLAHouseAccount)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_IS_HOUSE_ACCT = '" + this.mPMLAHouseAccount +  "'");
				if (this.bPMLAAcctWithSuspBackground)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_IS_SUSP_BACKGROUND = '" + this.mPMLAAcctWithSuspBackground +  "'");
				if (this.bPMLACircularTradingAccts)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_IS_CIRCULAR_TRADING = '" + this.mPMLACircularTradingAccts +  "'");
				if (this.bPMLAClientWithSpecialCategory)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_IS_SPECIAL_CATEGORY = '" + this.mPMLAClientWithSpecialCategory +  "'");
				if (this.bPMLAEstabishedBussEntitiesAccts)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_IS_SIMILAR_CLOSE_NAME = '" + this.mPMLAEstabishedBussEntitiesAccts +  "'");
				if (this.bPMLAOtherAccts)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_IS_OTHER = '" + this.mPMLAOtherAccts +  "'");
				if (this.bPMLARemarks)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_REMARKS = '" + this.mPMLARemarks+  "'");

				alstUpdateBoClientMasterOtherDetail.Add("DIS_ISSUANCE_FLAG = '" + sDisIssuanceFlag + "'");
				alstUpdateBoClientMasterOtherDetail.Add("FATCA_DETAILS = '" + sFATCADetails + "'");
				//alstUpdateBoClientMasterOtherDetail.Add("FATCA_COUNTRY = '" + FATCACountry + "'");
				//alstUpdateBoClientMasterOtherDetail.Add("FATCA_PLACE = '" + FATCAPlace + "'");

                alstUpdateBoClientMasterOtherDetail.Add("FATCA_TIN = '" + sFATCATINNO + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FATCA_TIN_COUNTRY = '" + sFATCATINCountry + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FATCA_TIN_TYPE = '" + sFATCATINTYPE + "'");
                alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_KYC_REF_NO='" + KYCRefNo + "'");
				#endregion 

				#region dividentBank

				if (this.bDividentBank)
				{
					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ACCT_NO = '" + this.mDividentBank.AccountNumber + "'"); 
					if (this.mDividentBank.AccountType != "-1")
						alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ACCT_TYPE = " + System.Int32.Parse( this.mDividentBank.AccountType) ); 
					else
						alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ACCT_TYPE = NULL " ); 

					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ADDRESS_1 = '" + this.mDividentBank.Address1.Replace("'","''") + "'"); 
					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ADDRESS_2 = '" + this.mDividentBank.Address2.Replace("'","''") + "'"); 
					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ADDRESS_3 = '" + this.mDividentBank.Address3.Replace("'","''")+ "'"); 
					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ADDRESS_4 = '" + this.mDividentBank.Address4.Replace("'","''") + "'"); 
					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_MICR = '" + this.mDividentBank.MICR  + "'"); 
					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_NAME = '" + this.mDividentBank.Name.Replace("'","''") + "'"); 
					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ADDRESS_PIN = '" + this.mDividentBank.PIN  + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_GSTIN_NO = '" + this.mDividentBank.GSTIN + "'"); 						
					// ADDED BY RAGHUNATH : TO SAVE NATURE_OF_BUSINESS AND FINANCIAL STATUS.
					alstUpdateBoClientMasterOtherDetail.Add ( "NATURE_OF_BUSINESS = '" + this.mDividentBank.NatureOfBusiness + "'");
                    if (this.mDividentBank.FinancialStatus != "")
                    {
                        this.mDividentBank.FinancialStatus = this.mDividentBank.FinancialStatus.Replace("<=", "lte").Replace(">", "gt").Replace("&", "and");
                    }
					alstUpdateBoClientMasterOtherDetail.Add ( "FINANCIAL_STATUS = '" + this.mDividentBank.FinancialStatus + "'");
					// END.

				}
				#endregion 				

				# region Charges Bank
				if (this.bChargesBank)
				{
					alstUpdateBoClientMasterOtherDetail.Add ( "CHARGE_BANK_ACCT_NO = '" + this.mChargesBank.AccountNumber + "'");
					alstUpdateBoClientMasterOtherDetail.Add ( "CHARGE_BANK_CODE = '" + this.mChargesBank.BankCode  + "'"); 									

					if (ChargesBank.AccountType == "-1" )
						alstUpdateBoClientMasterOtherDetail.Add ("CHARGE_BANK_ACCT_TYPE = NULL ");
					else
						alstUpdateBoClientMasterOtherDetail.Add ("CHARGE_BANK_ACCT_TYPE = " + System.Int32.Parse(this.ChargesBank.AccountType ));
					
				}	
				# endregion 

				# region Local address	
				if (this.bLocalAddress)
				{
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_ADDRESS_1 = '" + this.mLocalAddress.Address1.Replace("'","''")   + "'"); 						
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_ADDRESS_2 = '" + this.mLocalAddress.Address2.Replace("'","''")     + "'"); 						
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_ADDRESS_3 = '" + this.mLocalAddress.Address3.Replace("'","''")     + "'"); 						
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_ADDRESS_4 = '" + this.mLocalAddress.Address4.Replace("'","''")    + "'"); 
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_COUNTRY = '" + this.mLocalAddress.Country.Replace("'","''")    + "'"); 	
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_FAX = '" + this.mLocalAddress.FAX   + "'"); 						
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_PHONE = '" + this.mLocalAddress.Phone   + "'"); 						
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_PIN = '" + this.mLocalAddress.ZIP   + "'"); 	
					alstUpdateBoClientMasterOtherDetail.Add ( "ADDRESS_PREF_FLAG = '" + this.mAddressPrefFlag + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_STATE = '" + this.mLocalAddress.LState.Replace("'", "''") + "'");
                }
				#endregion 

				# region foreignAddress


				if(this.bForeignAddress)
				{
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_ADDRESS_1= '" + this.mForeignAddress.Address1.Replace("'","''")     + "'"); 												
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_ADDRESS_2 = '" + this.mForeignAddress.Address2.Replace("'","''")     + "'"); 												
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_ADDRESS_3 = '" + this.mForeignAddress.Address3.Replace("'","''")    + "'"); 												
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_ADDRESS_4= '" + this.mForeignAddress.Address4.Replace("'","''")     + "'");
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_COUNTRY= '" + this.mForeignAddress.Country.Replace("'","''")     + "'");
                    alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_STATE= '" + this.mForeignAddress.State.Replace("'", "''") + "'");
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_FAX= '" + this.mForeignAddress.FAX    + "'"); 												
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_PHONE = '" + this.mForeignAddress.Phone    + "'"); 												
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_PIN = '" + this.mForeignAddress.ZIP  + "'");
                    alstUpdateBoClientMasterOtherDetail.Add(" FOREIGN_ADDRESS_STATE= '" + this.mForeignAddress.CState.Replace("'", "''") + "'");

                }
				# endregion 

				#region Second Holder
				if (this.bSecondHolder)
				{
					alstUpdateBoClientMasterOtherDetail.Add ( "SECOND_HOLDER_NAME = '" + this.SecondHolder.HolderName  + "'"); 												
					alstUpdateBoClientMasterOtherDetail.Add ( "SECOND_HOLDER_FATHER_NAME = '" + this.SecondHolder.FatherHusbandName  + "'"); 
					//added 29-03
					alstUpdateBoClientMasterOtherDetail.Add ("SECOND_HOLDER_MAPIN  = '" + this.SecondHolder.MAPINid +  "'");
                    //end

                    //byp                  
                    //alstUpdateBoClientMasterOtherDetail.Add("PAN_FLAG_SECOND_HOLDER ='" + this.SecondHolder.PANFlag2ndholder + "'");
                    
                    if (this.bSecondHolder)alstUpdateBoClientMasterOtherDetail.Add ("SECOND_HOLDER_PAN  = '" + this.SecondHolder.PAN +  "'");
										   	
			
				}
				# endregion 

				# region third holder 
				if (this.bThirdHolder)
				{
					alstUpdateBoClientMasterOtherDetail.Add ( "THIRD_HOLDER_NAME = '" + this.ThirdHolder.HolderName  + "'"); 												
					alstUpdateBoClientMasterOtherDetail.Add ( "THIRD_HOLDER_FATHER_NAME = '" + this.ThirdHolder.FatherHusbandName  + "'"); 																														
					alstUpdateBoClientMasterOtherDetail.Add ("THIRD_HOLDER_MAPIN  = '" + this.ThirdHolder.MAPINid +  "'");
					if (this.bThirdHolder)alstUpdateBoClientMasterOtherDetail.Add ("THIRD_HOLDER_PAN  = '" + this.ThirdHolder.PAN +  "'");


                    //byp
                    //alstUpdateBoClientMasterOtherDetail.Add("PAN_FLAG_THIRD_HOLDER ='" + this.ThirdHolder.PANFlag3rdholder + "'");
                }
				# endregion 
				# region PanNoFlag
				// Added by jigar on 28-03
				// Reason: to add PAN No flag. to make it compulsory.
				alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_PAN_FLAG = '" + this.FirstHolderPanFlag+ "'");
				alstUpdateBoClientMasterOtherDetail.Add ( "SECOND_HOLDER_PAN_FLAG = '" + this.SecondHolderPanFlag+ "'");
				alstUpdateBoClientMasterOtherDetail.Add ( "THIRD_HOLDER_PAN_FLAG = '" + this.ThirdHolderPanFlag+ "'");
				# endregion
				
				# region IPV
				Value = 'N';
				if(this.mIPVPerformed == "Y")
				{
					Value = 'Y';
				}
				else
				{
					Value = 'N';
				}
				if(this.bIPVPerformed)
				{
					alstUpdateBoClientMasterOtherDetail.Add ( "IPV_PERFORMED	= '" + Value + "'") ;
				}								
				if(this.bIPVType)
				{
					alstUpdateBoClientMasterOtherDetail.Add ( "IPV_TYPE	= '" + mIPVType + "'") ;
				}
				# endregion
				
				# region EMAIL Details
			
				if (this.bGroupName)	 alstUpdateBoClientMasterOtherDetail.Add (" GROUP_NAME			= '" + this.GroupName +  "'");	
				if (this.bCompressedMail)alstUpdateBoClientMasterOtherDetail.Add (" IS_COMPRESSED_MAIL  = '" + this.CompressedMail +  "'");	
				if (this.bReportFormat)	 alstUpdateBoClientMasterOtherDetail.Add (" REPORT_FORMAT		= '" + this.ReportFormat +  "'");	
				if (this.bSignedPDF)	 alstUpdateBoClientMasterOtherDetail.Add (" IS_SIGNED_PDF		= '" + this.SignedPDF +  "'");	
				if (this.bEncryptedPDF)  alstUpdateBoClientMasterOtherDetail.Add (" IS_ENCRYPTED_PDF	= '" + this.EncryptedPDF +  "'");	
				if (this.bEstatement)    alstUpdateBoClientMasterOtherDetail.Add (" IS_ESTATEMENT       = '"+ this.mEstatement+"'");
				# endregion

				# region DPM Version 12.0
				if(this.DPMVersion == "12.0")
				{
					if (this.bFirstHolderAuthFlag)	 alstUpdateBoClientMasterOtherDetail.Add (" FIRST_HOLDER_AUTH_FLAG			= '" + this.FirstHolderAuthFlag +  "'");	
					if (this.bSecondHolderAuthFlag)	 alstUpdateBoClientMasterOtherDetail.Add (" SECOND_HOLDER_AUTH_FLAG			= '" + this.SecondHolderAuthFlag +  "'");	
					if (this.bThirdHolderAuthFlag)	 alstUpdateBoClientMasterOtherDetail.Add (" THIRD_HOLDER_AUTH_FLAG			= '" + this.ThirdHolderAuthFlag +  "'");	
					if (this.bIFSC)	 alstUpdateBoClientMasterOtherDetail.Add (" IFSC			= '" + this.IFSC +  "'");	
					if (this.bCommodityFlag)	 alstUpdateBoClientMasterOtherDetail.Add (" COMMODITY_FLAG			= '" + this.CommodityFlag +  "'");	
					if (this.bFranchiseCode)	 alstUpdateBoClientMasterOtherDetail.Add (" FRANCHISE_CODE			= '" + this.FranchiseCode +  "'");	
				}
				# endregion
				
				#region guardian 
				//				if (this.bFirstGuardian)
				//				{
				//					alstUpdateBoClientMasterOtherDetail.Add ( "NOMINEE_GUARDIAN_ADDRESS_1 = '" + this.FirstGuardian.Address1 + "'"); 												
				//					alstUpdateBoClientMasterOtherDetail.Add ( "NOMINEE_GUARDIAN_ADDRESS_2 = '" + this.FirstGuardian.Address2 + "'"); 												
				//					alstUpdateBoClientMasterOtherDetail.Add ( "NOMINEE_GUARDIAN_ADDRESS_3 = '" + this.FirstGuardian.Address3 + "'"); 												
				//					alstUpdateBoClientMasterOtherDetail.Add ( "NOMINEE_GUARDIAN_ADDRESS_4 = '" + this.FirstGuardian.Address4 + "'"); 												
				//					alstUpdateBoClientMasterOtherDetail.Add ( "NOMINEE_GUARDIAN_NAME  = '" + this.FirstGuardian.Name  + "'"); 												
				//					alstUpdateBoClientMasterOtherDetail.Add ( "NOMINEE_GUARDIAN_PIN = '" + this.FirstGuardian.ZIP + "'"); 												
				//				}
				# endregion 	

				#region BSDA
				alstUpdateBoClientMasterOtherDetail.Add ("BSDA_FLAG  = '" + this.BSDA +  "'");
				alstUpdateBoClientMasterOtherDetail.Add ("RGESS_FLAG  = '" + this.RGESS +  "'");
                //17-10-16
                alstUpdateBoClientMasterOtherDetail.Add("CUSTODIAL_CLIENT_FLAG  = '" + this.CCF + "'");
				alstUpdateBoClientMasterOtherDetail.Add ("FIRST_NO_DOWNLOAD_EMAIL_TO_RTA  = '" + this.FirstEmailRTA +  "'");

				if(this.AadharIdFirstHolder != "")
					alstUpdateBoClientMasterOtherDetail.Add ("FIRST_HOLDER_AADHAAR  = '" + this.AadharIdFirstHolder +  "'");
				else
					alstUpdateBoClientMasterOtherDetail.Add ("FIRST_HOLDER_AADHAAR  = NULL");
				#endregion
		
				alstUpdateBoClientMasterOtherDetail.Add ("ALTERNATE_EMAIL_ID  = '" + this.AlternateEmailId +  "'");
				alstUpdateBoClientMasterOtherDetail.Add ("FIRST_HOLDER_REL_CODE_FOR_EMAIL = '" + this.FirstHolderRelCodeForEmail+  "'");
				alstUpdateBoClientMasterOtherDetail.Add ("FIRST_HOLDER_REL_CODE_FOR_MOBILE_NO = '" + this.FirstHolderRelCodeForMobileno+  "'");
				alstUpdateBoClientMasterOtherDetail.Add ("FIRST_HOLDER_REL_FLAG_FOR_EMAIL = '" + this.FirstHolderRelFlagForEmail+  "'");
				alstUpdateBoClientMasterOtherDetail.Add ("FIRST_HOLDER_REL_FLAG_FOR_MOBILE_NO = '" + this.FirstHolderRelFlagForMobileno+  "'");
				alstUpdateBoClientMasterOtherDetail.Add ("FIRST_HOLDER_REL_NAME_FOR_EMAIL = '" + this.FirstHolderRelNameforEmail+  "'");
				alstUpdateBoClientMasterOtherDetail.Add ("FIRST_HOLDER_REL_NAME_FOR_MOBILE_NO = '" + this.FirstHolderRelNameforMobileno+  "'");
				alstUpdateBoClientMasterOtherDetail.Add ("FIRST_HOLDER_REL_PAN_FOR_EMAIL = '" + this.FirstHolderRelPanforEmail+  "'");
				alstUpdateBoClientMasterOtherDetail.Add ("FIRST_HOLDER_REL_PAN_FOR_MOBILE_NO = '" + this.FirstHolderRelPanforMobileno+  "'");

				
				#region Update TMP_BO_CLIENT_MASTER

				// UPDATE TMP_BO_CLIENT_MASTER ; 
				System.Data.SqlClient.SqlCommand oCommandp = new  SqlCommand();  				
				oCommandp.Connection = this.mConnNSDL ;
				if(this.Transaction != null) 
					oCommandp.Transaction = this.Transaction; 
				string strUpdateBoClientMaster = ""; 
                string InputXMLBoClientMaster = "";
		
				strUpdateBoClientMaster = "UPDATE TMP_BO_CLIENT_MASTER SET " ;

				int count = alstUpdateBoClientMaster.Count ;
				if (count!=0)
				{
					//strUpdateBoClientMaster += alstUpdateBoClientMaster[count-1]; 
					if(this.mStatusCode != AccountManager.STATE_CAPTURED_AT_BO && this.mStatusCode != AccountManager.STATE_REGISTERED_AT_BO && this.mStatusCode != AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION) 
					{
                        /*strUpdateBoClientMaster += "ENTRY_ON = getdate()" + ",";
						strUpdateBoClientMaster += "ENTRY_BY = '" + sUserId + "',";
						strUpdateBoClientMaster += "AUTHORISED_BY = null,";
						strUpdateBoClientMaster += "AUTHORISED_ON = null,";*/
                        alstUpdateBoClientMaster.Add("ENTRY_ON = getdate()");
                        alstUpdateBoClientMaster.Add("ENTRY_BY =   '" + sUserId + "'");
                        alstUpdateBoClientMaster.Add("AUTHORISED_BY =  null");
                        alstUpdateBoClientMaster.Add("AUTHORISED_ON = null ");
					}
				
                  //  if (mClient_Mode.ToUpper().Trim() == "MODIFY")
                  //  {
                        alstUpdateBoClientMaster.Add("LAST_MODIFIED_ON = getdate()");
                        alstUpdateBoClientMaster.Add("LAST_MODIFIED_BY =   '" + sUserId + "'");
                   // }
                    count = alstUpdateBoClientMaster.Count;

                    if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                    {
                        InputXMLBoClientMaster = this.ConvertArrayListToXML(alstUpdateBoClientMaster);
                    }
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
					//makeHistory = "INSERT INTO BO_CLIENT_MASTER_HIST  SELECT ACCT_ID,CLIENT_ID,SHORT_NAME,FIRST_HOLDER_NAME,BRANCH_CODE,BENEFICIARY_TYPE_CODE,BENEFICIARY_SUBTYPE_CODE,BENEFICIARY_CATEGORY_CODE,OCCUPATION_CODE,BP_ID,DOB,CLIENT_ACTIVATION_DATE_TIME,STANDING_INST_INDICATOR,BENEFICIARY_STATUS_CHANGE_REASON,BENEFICIARY_AC_CLOSURE_DATE,BENEFICIARY_STATUS_CODE,STATUS_CODE,BILL_RATE_CODE,STATEMENT_FREQ_CODE,INTRODUCER_CLIENT_ID,FAX_INDEMNITY,DOC_RCVD,APP_REF_NO,REMARKS,ENTRY_BY,ENTRY_ON,LAST_MODIFIED_BY,[GROUP],LAST_MODIFIED_ON,AUTHORISED_BY,AUTHORISED_ON FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID = '"+ this.mAcctID +"' ";
					//oCommandp.CommandText =  makeHistory ;									
					//oCommandp.ExecuteNonQuery(); 
				} 
                if (this.AcctOpenInsertModeSP.ToString().Trim() != "Y")
                {
				oCommandp.CommandText = strUpdateBoClientMaster ;
				try
				{
					oCommandp.ExecuteNonQuery(); 
				}
				catch(Exception Ex)
				{
					this.mLastError.Message ="Updating TMP_BO_CLIENT_MASTER:"+ Ex.Message;  
					this.mLastError.Details = Ex; 
					return false;
				}
                }
				#endregion 

				# region update TMP_BO_CLIENT_MASTER_OTHER_DETAILS 
				// UPDATE TMP_BO_CLIENT_MASTER_OTHER_DETAILS  
	
				string strUpdateBoClientMasterOtherDetail = ""; 
                string InputXMLBoClientMasterOtherDtl = "";
                if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                {
                    InputXMLBoClientMasterOtherDtl = this.ConvertArrayListToXML(alstUpdateBoClientMasterOtherDetail);
                }
                else
                {
				strUpdateBoClientMasterOtherDetail = "UPDATE TMP_BO_CLIENT_MASTER_OTHER_DETAILS  SET " ;
				count = alstUpdateBoClientMasterOtherDetail.Count ;
				if (count!=0)
				{
					for ( int i=0 ; i < count -1  ; ++i )
					{
						strUpdateBoClientMasterOtherDetail += alstUpdateBoClientMasterOtherDetail[i] + ",";			
					}
					strUpdateBoClientMasterOtherDetail += alstUpdateBoClientMasterOtherDetail[count-1];
					strUpdateBoClientMasterOtherDetail += " WHERE ACCT_ID = '" + this.mAcctID + "'";						
				}
				
				if (this.mStatusCode == AccountManager.CAPTURED_AT_DPM)
				{
					string makeHistory = "";
					//oCommandp.CommandText =  "INSERT INTO BO_CLIENT_MASTER_OTHER_DETAILS_HIST SELECT * FROM TMP_BO_CLIENT_MASTER_OTHER_DETAILS WHERE ACCT_ID = '"+ this.AcctID+"'" ;
					//oCommandp.ExecuteNonQuery(); 
				}
		
				oCommandp.CommandText = strUpdateBoClientMasterOtherDetail ;
				try
				{
					oCommandp.ExecuteNonQuery();	
				}
				catch(Exception Ex)
				{
					this.mLastError.Message ="Updating TMP_BO_CLIENT_MASTER_OTHER_DETAILS:"+ Ex.Message;  
					this.mLastError.Details = Ex; 
					return false;
				}
                }
				# endregion 

				# region Update TMP_ACCT_CORRESPONDANCE_DETAILS

                string InputXMLAcctCorrespondanceDetails = "";

                if (this.bCorrespondanceAddress)
                {
                    string strInsertAcctCorrespondanceDetails = "";
                    string strUpdateAcctCorrespondanceDetails = "";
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
                        // INSERT NEW CORRESPONDANCE DETAILS 		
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
                        catch (Exception Ex)
                        {
                            this.mLastError.Message = "Updating TMP_ACCT_CORRESPONDANCE_DETAILS:" + Ex.Message;
                            this.mLastError.Details = Ex;
                            return false;
                        }
                    }
                }

				//REMOVE OLD CORRESPONDANCE DETAILS 
                /*if (this.bCorrespondanceAddress)
				{				
					string strUpdateAcctCorrespondanceDetails = "";
					System.Data.SqlClient.SqlCommand oCommand = new  SqlCommand(); 
					if(this.Transaction != null)
						oCommand.Transaction = this.Transaction; 
					oCommand.Connection = this.mConnNSDL ;
					strUpdateAcctCorrespondanceDetails = "DELETE FROM TMP_ACCT_CORRESPONDANCE_DETAILS WHERE ACCT_ID = '" + this.AcctID +"'" ;
					oCommand.CommandText = strUpdateAcctCorrespondanceDetails;
					oCommand.ExecuteNonQuery(); 		
					// INSERT NEW CORRESPONDANCE DETAILS 		
					ArrayList alstUpdateAcctCorrespondanceDetails =  new ArrayList (); 		
		
					strUpdateAcctCorrespondanceDetails = "INSERT INTO TMP_ACCT_CORRESPONDANCE_DETAILS "
						+"(ACCT_ID,"
						+"CONTACT_PERSON,"
						+"ADDRESS_1,"
						+"ADDRESS_2,"
						+"ADDRESS_3,"
						+"ADDRESS_4,"
						+"PIN,"
						+"EMAIL_ID,"
						+"PHONE,"
						+"FAX)"
						+"VALUES('"			
						+ this.AcctID  + "','" 
						+ this.ContactPerson.Replace("'","''")   + "','" 
						+ this.CorrespondanceAddress.Address1.Replace("'","''")  + "','" 
						+ this.CorrespondanceAddress.Address2.Replace("'","''")   + "','" 
						+ this.CorrespondanceAddress.Address3.Replace("'","''")    + "','" 
						+ this.CorrespondanceAddress.Address4.Replace("'","''")    + "','" 
						+ this.CorrespondanceAddress.ZIP    + "','"  
						+ this.CorrespondanceAddress.Email    + "','"  
						+ this.CorrespondanceAddress.Phone + "','"
						+ this.CorrespondanceAddress.FAX +"' )" ;		
			
					oCommand.CommandText = strUpdateAcctCorrespondanceDetails ;	
					try
					{
						oCommand.ExecuteNonQuery();
					}
					catch(Exception Ex)
					{
						this.mLastError.Message ="Updating TMP_ACCT_CORRESPONDANCE_DETAILS:"+ Ex.Message;  
						this.mLastError.Details = Ex; 
						return false;
					}
				}*/
				# endregion 

				# region Update ACCT_PAY_DETAILS
				// REMOVE OLD  PAYMENT DETAILS 
                /*if (this.bPaymentDetails)
				{				
					string strUpdateAcctPayDetails = "";
					System.Data.SqlClient.SqlCommand oCommand = new  SqlCommand();  				
					oCommand.Connection = this.mConnNSDL ;
					if(this.Transaction != null) 
						oCommand.Transaction = this.Transaction; 

					strUpdateAcctPayDetails = "DELETE FROM  ACCT_PAY_DETAILS WHERE ACCT_ID = '" + this.AcctID +"'";
					oCommand.CommandText = strUpdateAcctPayDetails;
					oCommand.ExecuteNonQuery(); 
					// INSERT NEW PAYMENT DETAILS 		
					///ArrayList alstUpdateAcctPayDetails =  new ArrayList (); 
					///strUpdateAcctPayDetails = "INSERT INTO ACCT_PAY_DETAILS ("
					///	+ "ACCT_ID, MEMBERSHIP_FEES, MEMBER_RECEIPT_NUMBER,"
					///+"DEPOSIT_AMOUNT, DEPOSIT_RECEIPT_NUMBER, "
					///+"CASH_CHEQUE_FLAG, CASH_VALUE, "
					///+"CHEQUE_NUMBER, CHEQUE_VALUE,"
					///+"BANK_NAME)VALUES('"			
					///+ this.AcctID + "'," 
					///+ this.oPaymentDetails.MembershipFees    + ",'" 
					///+ this.oPaymentDetails.ReceiptNumber   + "'," 
					///+ this.oPaymentDetails.DepositAmount    + ",'" 
					///+ this.oPaymentDetails.DepositReceiptNumber   + "','" 
					///+ this.oPaymentDetails.PaymentMode   + "'," 
					///+ this.oPaymentDetails.CashAmount    + ",'" 
					///+ this.oPaymentDetails.ChequeNumber    + "'," 
					///+ this.oPaymentDetails.ChequeAmount   + ",'" 
					///+ this.oPaymentDetails.BankName  +"' )" ;	
					/*************/
                /*strUpdateAcctPayDetails = "INSERT INTO ACCT_PAY_DETAILS ("
						+ "ACCT_ID, MEMBERSHIP_FEES, MEMBER_RECEIPT_NUMBER,"
						+"DEPOSIT_AMOUNT, DEPOSIT_RECEIPT_NUMBER, "
						+"CASH_CHEQUE_FLAG, CASH_VALUE, "
						+"CHEQUE_NUMBER, CHEQUE_VALUE,"
						+"BANK_NAME)VALUES('"			
						+ this.AcctID + "'," 
						+ this.oPaymentDetails.MembershipFees  + ",'" 
						+ this.oPaymentDetails.ReceiptNumber + "'," ;
					if (oPaymentDetails.DepositAmount == 0)
						strUpdateAcctPayDetails += "NULL";
					else
						strUpdateAcctPayDetails += this.oPaymentDetails.DepositAmount ;
			  
					strUpdateAcctPayDetails += ",'" + this.oPaymentDetails.DepositReceiptNumber +"','" 
						+ this.oPaymentDetails.PaymentMode   + "'," ;

					if (this.oPaymentDetails.CashAmount == -1)
						strUpdateAcctPayDetails += "NULL";
					else
						strUpdateAcctPayDetails += this.oPaymentDetails.CashAmount ;

					strUpdateAcctPayDetails +=  ",'" 
						+ this.oPaymentDetails.ChequeNumber    + "'," ;

					if (this.oPaymentDetails.ChequeAmount == 0)
						strUpdateAcctPayDetails += "NULL";
					else
						strUpdateAcctPayDetails += this.oPaymentDetails.ChequeAmount ;

					strUpdateAcctPayDetails += ",'" 
						+ this.oPaymentDetails.BankName   +"' )" ;					
					/*****************/

                /*oCommand.CommandText = strUpdateAcctPayDetails ;	
					try
					{
						oCommand.ExecuteNonQuery();
					}
					catch(Exception Ex)
					{
						this.mLastError.Message ="Updating ACCT_PAY_DETAILS:"+ Ex.Message;  
						this.mLastError.Details = Ex; 
						return false;
					}
            }	 */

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
		
				# endregion 

				#region Insert NOMINE_REGISTER
				// NOMINEEE 
				//				if (this.bFirstNominee )
				//				{
				//					if(!AddNominee(sUserId))
				//					{
				//						throw(new Exception());  
				//					}
				//				}
				# endregion 

				# region Insert SIGNATORY_DETAILS 	
				// SIGNATORY 
                string InputXMLSignatoryDetails = "";
				if (this.bSignatories )
				{
					AddSignatory(ref InputXMLSignatoryDetails);				
				}	
				retVal = true;
				# endregion 

				# region Insert TMP_NSDL_POA_CLIENT_MAPPING 	
				// POA Details
                string InputXMLPOADetails = "";
				if(this.DPMVersion == "12.0" )
				{
					if (this.bPOADetails)
					{
						AddPOADetails(sUserId, ref InputXMLPOADetails);				
					}
					retVal = true;
				}
				# endregion

				#region DPCLIENT_CBSCUSTOMERID_MAP
				
                /*	string strCBS = "DELETE FROM DPCLIENT_CBSCUSTOMERID_MAP WHERE ACCT_ID = " + this.AcctID + ";";
				
				if(this.CustIdFirstHolder != "" || this.CustIdSecondHolder != "" || this.CustIdThirdHolder != "")
				{
					strCBS += "INSERT INTO DPCLIENT_CBSCUSTOMERID_MAP VALUES (NULL,'" + this.AcctID + "','" +
						this.CustIdFirstHolder + "','" + this.CustIdSecondHolder + "','" + this.CustIdThirdHolder + "');";
				}

				System.Data.SqlClient.SqlCommand oCommandCBS = new SqlCommand();
				oCommandCBS.Connection = this.mConnNSDL;
				if(this.Transaction != null)
					oCommandCBS.Transaction = this.Transaction;
				oCommandCBS.CommandText = strCBS ;
				try
				{
					oCommandCBS.ExecuteNonQuery();
				}
				catch(Exception ex)
				{
					this.mLastError.Message="Inserting into DPCLIENT_CBSCUSTOMERID_MAP: " + ex.Message;
					return false;
                    }*/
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
				if(IsInwardMandetory == "Y")
				{
					# region Update DOCUMENT_INWARD_REGISTER
				
                    /*string statusUpdate  = "" ;
					statusUpdate  =  "UPDATE DOCUMENT_INWARD_REGISTER SET STATUS = 1002,OPERATIONAL_STATUS=@OP_STATUS WHERE cast(INWARD_SR_NO as varchar(20)) = '" + this.mARN + "'" ;
					try 
					{
						SqlCommand oComm = new SqlCommand ();
						oComm.Connection = this.mConnNSDL ;
						if(this.Transaction != null) 
							oComm.Transaction = this.Transaction; 
						System.Data.SqlClient.SqlParameter oParam;
						oParam = new System.Data.SqlClient.SqlParameter();
						oParam.ParameterName = "@OP_STATUS";
						oParam.SqlDbType = SqlDbType.Int;
						if(this.mStatusCode == -1)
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
						catch{}
						this.mLastError.Message = "Updating DOCUMENT_INWARD_REGISTER:" +ex.Message;
						this.mLastError.Details =  ex ;

					}*/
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
                    alstUpdateDocumentInwardRegister.Add("INWARD_SR_NO = '" + this.mARN + "'");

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
					# endregion 

					# region Insert into DOCUMENT_INWARD_REGISTER History
				
					string strInward  = "" ;
                   // string strInwardId = "";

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

                    
                    /*string strInward  = "" ;
				
					strInward  =  "INSERT INTO DOCUMENT_INWARD_STATUS_CHANGE_HISTORY(LOCATION_ID,INWARD_SR_NO,STATUS_FROM,STATUS_TO,MODIFIED_BY,MODIFIED_ON,REMARKS)SELECT DIR.LOCATION_ID,cast(@INWARD_ID as varchar(20)),1001,1002,DIR.ENTRY_BY,getdate(),DIR.REMARK FROM DOCUMENT_INWARD_REGISTER DIR WHERE cast(INWARD_SR_NO as varchar(20)) = '" + this.mARN + "'" ;
					try 
					{
						SqlCommand oComm = new SqlCommand ();
						oComm.Connection = this.mConnNSDL ;

						if(this.Transaction != null) 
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
						catch{}
						this.mLastError.Message = "Inserting into DOCUMENT_INWARD_STATUS_CHANGE_HISTORY:" + ex.Message;;
						this.mLastError.Details =  ex ;

					}*/
                    #endregion
                }
                string InputXMLNomineeDetails = "";
                string InputXMLCopercenerDetails = "";
                if (this.AcctOpenInsertModeSP.ToUpper() == "Y")
                {
                    if (!this.AccOpenValidateData(InputXMLBoClientMaster, InputXMLBoClientMasterOtherDtl, InputXMLAcctCorrespondanceDetails, InputXMLAcctPayDetails, InputXMLNomineeDetails, InputXMLSignatoryDetails, InputXMLPOADetails, InputXMLCopercenerDetails, InputXMLDpclientCbsCustomerIdMapDetails, InputXMLDocumentInwardRegister, InputXMLDocumentInwardStatusChangeHistory, ref retMsg, ref Acct_Id))
                    {
                        retVal = false;
                    }
                    else
                    {

                        retVal = true;
					}
				}
			}
			catch(Exception ex)
			{
				try
				{
					this.Transaction.Rollback(); 
				}
				catch{}
				this.mLastError.Message = Global.GetErrorMsg("ERR00050.2") ;  
				this.mLastError.Details = ex ; 
				retVal = false;
			}
			return (retVal);		
			
		}

		public bool AddPOADetails(string sUserId)
		{
			try
			{

				System.Data.SqlClient.SqlCommand oCommand = new  SqlCommand();
				if(this.Transaction != null) 
					oCommand.Transaction = this.Transaction; 
			
				// Remove old signatory  infornmation 
				oCommand.Connection = this.mConnNSDL ;
				string strRemovePOADetails = "";		
				strRemovePOADetails = "DELETE FROM TMP_NSDL_POA_CLIENT_MAPPING WHERE ACCT_ID  = '"+ this.mAcctID +"'";
				oCommand.CommandText = strRemovePOADetails ;
				oCommand.ExecuteNonQuery();
		 
				oCommand.CommandText = "UPDATE KEY_VALUE WITH(ROWLOCK) SET VALUE = value WHERE [KEY] = 'POA_MAPPING_ID'" ;
				oCommand.Connection = this.mConnNSDL;
				oCommand.ExecuteNonQuery();
		 
				int iMappingId ; 
				oCommand.CommandText = "SELECT VALUE FROM KEY_VALUE WHERE [KEY] = 'POA_MAPPING_ID'";		 
		 
				iMappingId = System.Int32.Parse(oCommand.ExecuteScalar().ToString() ) + 1; 

				string strUpdatePOADetails = "";		
				ArrayList alstUpdatePOADetails =  new ArrayList (); 			
				foreach (POA p in this.POADetails)
				{
				
					oCommand.Parameters.Clear();
					strUpdatePOADetails = "INSERT INTO TMP_NSDL_POA_CLIENT_MAPPING "
						+"( MAPPING_ID,"						
						+"POA_ID,"
						+"CLIENT_ID,"
						+"POA_CREATION_DATE,"
						+"POA_DEACTIVATION_DATE,"
						+"HOLDER_INDICATOR,"
						+"MAPPING_STATUS,"
						+"POA_TYPE,"
						+"CREATION_MODIFICATION,"
						+"REMARKS,"
						+"BO_STATUS,"
						+"ENTRY_BY,"
						+"ENTRY_ON,"
						+"AUTH_BY,"
						+"AUTH_ON,"
						+"LAST_MODIFIED_BY,"
						+"LAST_MODIFIED_ON,"
						+"REJECTION_CODE,"
						+"INSTRUCTION_NO,"
						+"REJ_REASON_CODE,"
						+"ACCT_ID"
						+")"
						+"VALUES (" 
						+"@MAPPING_ID,"						
						+"@POA_ID,"
						+"@CLIENT_ID,"
						+"@POA_CREATION_DATE,"
						+"@POA_DEACTIVATION_DATE,"
						+"@HOLDER_INDICATOR,"
						+"@MAPPING_STATUS,"
						+"@POA_TYPE,"
						+"@CREATION_MODIFICATION,"
						+"@REMARKS,"
						+"@BO_STATUS,"
						+"@ENTRY_BY,"
						+"@ENTRY_ON,"
						+"@AUTH_BY,"
						+"@AUTH_ON,"
						+"@LAST_MODIFIED_BY,"
						+"@LAST_MODIFIED_ON,"
						+"@REJECTION_CODE,"
						+"@INSTRUCTION_NO,"
						+"@REJ_REASON_CODE,"
						+"@ACCT_ID"
						+")";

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
					if(p.CreationDate != DateTime.MinValue) 
						oParam.Value = p.CreationDate;
					else
						oParam.Value = System.DBNull.Value;

					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@POA_DEACTIVATION_DATE";
					oParam.SqlDbType = SqlDbType.DateTime;
					if(p.DeactivationDate != DateTime.MinValue) 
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
					oParam.Value = System.DBNull.Value ;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@AUTH_ON";
					oParam.SqlDbType = SqlDbType.DateTime;
					oParam.Value = System.DBNull.Value ;
					oCommand.Parameters.Add(oParam);
	
					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@LAST_MODIFIED_BY";
					oParam.SqlDbType = SqlDbType.VarChar;
					oParam.Value = System.DBNull.Value ;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@LAST_MODIFIED_ON";
					oParam.SqlDbType = SqlDbType.DateTime;
					oParam.Value = System.DBNull.Value ;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@REJECTION_CODE";
					oParam.SqlDbType = SqlDbType.VarChar;
					oParam.Value = System.DBNull.Value ;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@INSTRUCTION_NO";
					oParam.SqlDbType = SqlDbType.VarChar;
					oParam.Value = System.DBNull.Value ;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@REJ_REASON_CODE";
					oParam.SqlDbType = SqlDbType.VarChar;
					oParam.Value = System.DBNull.Value ;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@ACCT_ID";
					oParam.SqlDbType = SqlDbType.Int;
					oParam.Value = this.mAcctID ;
					oCommand.Parameters.Add(oParam);

				
					oCommand.CommandText = strUpdatePOADetails;
				
					//inserts  signatory 
					oCommand.ExecuteNonQuery(); 
				
					iMappingId = iMappingId + 1;
				}
			
				oCommand.CommandText = "UPDATE KEY_VALUE SET  VALUE = "+ (iMappingId)+" WHERE [KEY] LIKE 'POA_MAPPING_ID'" ;			
				oCommand.ExecuteNonQuery(); 	
			

				return (true);
			}
			catch(Exception ex)
			{
				this.mLastError.Message ="In AddPOADetails: " +ex.Message;
				this.mLastError.Details = ex ; 
				try
				{
					this.Transaction.Rollback(); 
				}
				catch{}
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

		public bool AddSignatory()
		{
			try
			{
				System.Data.SqlClient.SqlCommand oCommand = new  SqlCommand();  					
				if(this.Transaction != null) 
					oCommand.Transaction = this.Transaction; 
			
				// Remove old signatory  infornmation 
				oCommand.Connection = this.mConnNSDL ;
				string strRemoveSignatories = "";		
				strRemoveSignatories = "DELETE FROM TMP_SIGNATORY_DETAILS WHERE ACCT_ID  = '"+ this.mAcctID +"'";
				oCommand.CommandText = strRemoveSignatories ;
				oCommand.ExecuteNonQuery();

				string strUpdateSignatoryDetails = "";		
				ArrayList alstUpdateSignatoryDetails =  new ArrayList (); 			
				foreach (Signatory s in this.mSignatories)
				{
					strUpdateSignatoryDetails = "INSERT INTO TMP_SIGNATORY_DETAILS "
						+"( ACCT_ID,"						
						+"SIGNATORY_NO,"
						+"SIGNATORY_INDICATOR,"
						+"SIGNATORY_NAME,"
						+"REFERENCE,"
						+"SIGNATORY_ID"
						+")"
						+"VALUES ('" 	
						+ s.AcctId + "'," 							
						+ s.Number  + "," 
						+ s.Indicator  + ",'" 
						+ s.Name  + "','" 
						+ s.Reference + "',"
						+ (s.SignatoryId != -1 ? s.SignatoryId.ToString() : "null")
						+ "  )" ;	
				
					oCommand.CommandText = strUpdateSignatoryDetails;
				
					//inserts  signatory 
					oCommand.ExecuteNonQuery(); 
				}			
		
				return (true);
			}
			catch(Exception ex)
			{
				this.mLastError.Message = "In AddSignatory: " + ex.Message;
				this.mLastError.Details = ex ; 
				try
				{
					this.Transaction.Rollback(); 
				}
				catch{}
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
		/* not required
		public bool AddNominee(string sUserId)
		{
			bool retVal=false;
			this.mLastError = null; 
			try
			{	
				System.Data.SqlClient.SqlCommand oCommand = new  SqlCommand();  			
				if(this.Transaction != null) 
					oCommand.Transaction = this.Transaction; 
				// remove all nominees 
				string strRemovAllNominees ;
				strRemovAllNominees = "DELETE  FROM NOMINEE_REGISTER WHERE ACCT_ID = '"+ this.mAcctID +"'";
				oCommand.CommandText = strRemovAllNominees;
				oCommand.Connection = this.mConnNSDL ;		
				oCommand.ExecuteNonQuery(); 
				// add new nominees 
				ArrayList alstUpdateNomineeRegister =  new ArrayList (); 
				string strUpdateNomineeRegister = "";						
				char Minor ;
				if (this.FirstNominee.IsMinor)
					Minor='Y';
				else 
					Minor='N';
				// get Nominee Registration number 
				int nomineeRegNumber ; 
				oCommand.CommandText = "SELECT VALUE FROM KEY_VALUE WHERE [KEY] = 'NOMINEE_REG_NO'";
				oCommand.Connection = this.mConnNSDL ;
				nomineeRegNumber = System.Int32.Parse(oCommand.ExecuteScalar().ToString() ) + 1; 
				string minorDOB ="";		
				if (this.bFirstNominee)
				{			
					if(this.mFirstNominee.Date ==DateTime.MinValue)
						minorDOB = "null";
					else 
						minorDOB = "'" + this.mFirstNominee.Date.ToString("yyyy-MM-dd") + "'";				
				}	
					
				strUpdateNomineeRegister = "INSERT INTO NOMINEE_REGISTER "
					+ "("
					+	" NOMINEE_REG_NO ,ACCT_ID, "
					+	"CLIENT_ID,NAME,"					 
					+	"ADDRESS1,	ADDRESS2,"
					+"	ADDRESS3,ADDRESS4,"
					+"	PIN,RELATIONSHIP_CODE,"
					+"	IS_MINOR,	DOB,"
					+"	REGISTRATION_DT,"
					+"	ENTRY_BY,ENTRY_ON"
					+"	)"				 
					+" VALUES ("
					+  nomineeRegNumber + ",'" + this.AcctID  + "'," 
					+ "null"  + ",'" + this.FirstNominee.Name   + "','" 
					+ this.FirstNominee.Address1   + "','" 	+ this.FirstNominee.Address2  + "','" 
					+ this.FirstNominee.Address3  + "','" + this.FirstNominee.Address4  + "'," 
					+ ((this.FirstNominee.ZIP.Trim()=="")?"null":this.FirstNominee.ZIP)  + "," + this.FirstNominee.RelationShip  + ",'" 
					+ Minor + "',"
					+ minorDOB  +" ," 
					+ "getdate()," 
					+ "'"+sUserId+"'," 
					+ "getdate()"  + ")" ; 			
				//updates Nominee register 			
				oCommand.CommandText = strUpdateNomineeRegister;			
				oCommand.ExecuteNonQuery(); 
				//update key_value 
				oCommand.CommandText = "UPDATE KEY_VALUE SET  VALUE = "+ (nomineeRegNumber + 1 )+" WHERE [KEY] LIKE 'NOMINEE_REG_NO'" ;			
				oCommand.ExecuteNonQuery(); 
				retVal = true;
			}
			catch(Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00050.2.2") ;  
				this.mLastError.Details = ex ; 
				retVal = false;
			}
			return(retVal);
		}

		*/

		public bool InitialiseNew()
		{
			try 
			{			
				this.AcctID = this.mAcctID ;				
				this.mTransactionStatusCode = this.GetTransactionStatusNew();	
				return (true);
			}
			catch (Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00050.4") ;  
				this.mLastError.Details = ex ; 
				return (false);
			}
		}

		public override bool Initialise()
		{
			try 
			{			
				this.AcctID = this.mAcctID ;	
				this.mTransactionStatusCode = this.GetTransactionStatus();	
				return (true);
			}
			catch (Exception ex)
			{
				LastError.Message = Global.GetErrorMsg("ERR00050.4");
				LastError.Details =  ex   ;  
				return (false);
			}
		}
		
		public bool LoadDetailsNew()
		{		
			string dbg = "";

			#region load from  TMP_BO_CLIENT_MASTER
			string bo_client_query = "";
			bo_client_query = 	"SELECT  ACCT_ID,"
				+" CLIENT_ID ,"
				+"SHORT_NAME,"
				+"FIRST_HOLDER_NAME,"
				+"BRANCH_CODE,"
				+"BENEFICIARY_TYPE_CODE,"
				+"BENEFICIARY_SUBTYPE_CODE,"
				+"BENEFICIARY_CATEGORY_CODE,"
				+"OCCUPATION_CODE,"
				+"BP_ID,"
				+"DOB,"
				+"CLIENT_ACTIVATION_DATE_TIME,"
				+"STANDING_INST_INDICATOR,"
				+"BENEFICIARY_STATUS_CHANGE_REASON,"
				+"BENEFICIARY_AC_CLOSURE_DATE,"
				+"BENEFICIARY_STATUS_CODE,"
				+"STATUS_CODE,"
				+"BILL_RATE_CODE,"
				+"STATEMENT_FREQ_CODE,"
				+"INTRODUCER_CLIENT_ID,"
				+"FAX_INDEMNITY,"
				+"ENTRY_ON,"
				+"DOC_RCVD,"
				+"[GROUP],"
				+"APP_REF_NO,"				
				+"REMARKS,"
				+"ENTRY_BY,"
				+"AUTHORISED_BY,"
				+"AUTHORISED_BY2"
				+" FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.mAcctID + "'" ; 
			SqlDataReader oReader; 			
			SqlCommand oComm = new SqlCommand();					
			try 
			{				
				int tempDocRecievedCode=0;
				oComm.CommandText = bo_client_query; 
				oComm.Connection = this.mConnNSDL ;				
				oReader = oComm.ExecuteReader();
				if (oReader.Read())
				{
					this.mClientID  =	(oReader["CLIENT_ID"] == System.DBNull.Value)? "" : oReader["CLIENT_ID"].ToString() ;				
					this.mShortName =	oReader["SHORT_NAME"].ToString();				
					this.Name       =	oReader["FIRST_HOLDER_NAME"].ToString();				
					this.mBranch    = 	oReader["BRANCH_CODE"].ToString();				
					if (oReader["GROUP"] != System.DBNull.Value)
					{
						this.mAccountGroup = System.Int32.Parse(oReader["GROUP"].ToString());
					}
					if (oReader["BENEFICIARY_TYPE_CODE"] != System.DBNull.Value)
						this.mAccntType = 	System.Int32.Parse(oReader["BENEFICIARY_TYPE_CODE"].ToString());				
					if (oReader["BENEFICIARY_SUBTYPE_CODE"] != System.DBNull.Value)
						this.mAcctSubType = System.Int32.Parse(oReader["BENEFICIARY_SUBTYPE_CODE"].ToString());												
				
					if (oReader["BENEFICIARY_CATEGORY_CODE"]!= System.DBNull.Value)
						this.mCategory =	System.Int32.Parse(oReader["BENEFICIARY_CATEGORY_CODE"].ToString()); 
				
					//				this.mOccupation = 	oReader["OCCUPATION_CODE"].ToString();
					//oReader["BP_ID"]
					//				if(oReader["DOB"] != System.DBNull.Value )   
					//					this.mDOB  = (DateTime)oReader["DOB"];
					//				else this.mDOB = DateTime.MinValue; 
					if (oReader["STANDING_INST_INDICATOR"].ToString().CompareTo("Y")==0)
					{
						this.StandingInstructionIndicator =	true ;
					}
					else  
					{
						this.StandingInstructionIndicator =	false ;
					}
					if(oReader["CLIENT_ACTIVATION_DATE_TIME"]!= System.DBNull.Value)
						this.mAcctOpeningDate = DateTime.Parse(oReader["CLIENT_ACTIVATION_DATE_TIME"].ToString(),format);
					if(oReader["BENEFICIARY_AC_CLOSURE_DATE"]!= System.DBNull.Value)
						this.mAcctCloseDate = DateTime.Parse(oReader["BENEFICIARY_AC_CLOSURE_DATE"].ToString(),format);

					//oReader["BENEFICIARY_STATUS_CHANGE_REASON"];
					//oReader["BENEFICIARY_AC_CLOSURE_DATE"];				
					if (oReader["STATUS_CODE"]!= System.DBNull.Value )
						this.mStatusCode =  System.Int32.Parse(oReader["STATUS_CODE"].ToString()); 				
					if (oReader["BENEFICIARY_STATUS_CODE"]!= System.DBNull.Value )
						this.mBeneficiaryStatusCode  =  System.Int32.Parse(oReader["BENEFICIARY_STATUS_CODE"].ToString()); 								
					this.mBillScheme  =		oReader["BILL_RATE_CODE"].ToString().Trim();				
					this.mStatementFrequiency = oReader["STATEMENT_FREQ_CODE"].ToString();
					if (oReader["INTRODUCER_CLIENT_ID"]!=System.DBNull.Value)	
						this.mIntroducerRefID = System.Int32.Parse(oReader["INTRODUCER_CLIENT_ID"].ToString() );									
					else 
						this.mIntroducerRefID = -1;
				
					if (oReader["FAX_INDEMNITY"].ToString().CompareTo("Y")==0)
					{
						this.mFaxIndemnity = true ;
					}
					else 
					{
						this.mFaxIndemnity = false ;
					}		
					this.mARN  = oReader["APP_REF_NO"].ToString();								
					
					this.mEntryBy			= oReader["ENTRY_BY"].ToString();
					this.mAUTHORISED_BY		= oReader["AUTHORISED_BY"].ToString();
					this.mAUTHORISED_BY2	= oReader["AUTHORISED_BY2"].ToString();
					
					int documentRecieved = 0 ;
					foreach (ListItem document in this.mDocumentRecieved)
					{
						documentRecieved = documentRecieved + System.Int32.Parse( document.Value.ToString()) ;
					}
					if (oReader["DOC_RCVD"]!=System.DBNull.Value)	
					{
						tempDocRecievedCode  = System.Int32.Parse(oReader["DOC_RCVD"].ToString() );
					}
					else 
					{
						tempDocRecievedCode = 0 ; 
					}					
				}
				oReader.Close();	
				this.mDocumentRecieved  =   this.DocsIntToArrayList(tempDocRecievedCode);						
				oComm.Dispose();
			}
			catch (Exception ex)
			{
				oComm.Dispose();					 
				this.mLastError.Message = "In LoadDetailsNew,Loading from TMP_BO_CLIENT_MASTER:" + ex.Message +","+ Global.GetErrorMsg("ERR00050.3");  
				this.mLastError.Details = ex ; 
				return(false );

			}
			#endregion 
			#region load from  ACCTS_GROUPS
			bo_client_query = 	"SELECT COUNT(*) FROM ACCTS_GROUPS WHERE GROUP_HEAD  = '" + this.mAcctID + "'" ; 
			oComm = new SqlCommand();					
			try 
			{
				oComm.CommandText = bo_client_query; 
				oComm.Connection = this.mConnNSDL ;
				if (oComm.ExecuteScalar().ToString() == "0" )
					IsGroupHead = false;
				else
					IsGroupHead = true;

				oComm.Dispose();
			}
			catch (Exception ex)
			{
				oComm.Dispose();					
				this.mLastError.Message = "In LoadDetailsNew,Loading from ACCTS_GROUPS:" + ex.Message +","+ Global.GetErrorMsg("ERR00050.3"); 
				this.mLastError.Details = ex ;
				return(false );
			}
			#endregion 
			#region load from ACCOUNT_CORRESPONDANCE_DETAILS
				
			SqlCommand oComm2 = new SqlCommand();				
			string crrspndncQuery = "";
			crrspndncQuery = "SELECT "		
				+" CONTACT_PERSON ,"
				+"ADDRESS_1,"
				+"ADDRESS_2,"
				+"ADDRESS_3,"
				+"ADDRESS_4,"
				+"PIN,"
				+"EMAIL_ID,"
				+"PHONE,"
				+"FAX" 
				+" FROM TMP_ACCT_CORRESPONDANCE_DETAILS WHERE ACCT_ID = '" + this.mAcctID +"'";
					
			try 
			{
				oComm2.CommandText =  crrspndncQuery ;
				oComm2.Connection = this.mConnNSDL ;
				oReader = oComm2.ExecuteReader();
				
				if (oReader.Read())
				{
				
					this.mContactPerson = oReader["CONTACT_PERSON"].ToString() ;
					this.mCorrespondanceAddress.Address1  =		oReader["ADDRESS_1"].ToString();
					this.mCorrespondanceAddress.Address2  =		oReader["ADDRESS_2"].ToString();
					this.mCorrespondanceAddress.Address3  =		oReader["ADDRESS_3"].ToString();
					this.mCorrespondanceAddress.Address4  = 	oReader["ADDRESS_4"].ToString();
					this.mCorrespondanceAddress.ZIP		  =		oReader["PIN"].ToString();				
					this.mCorrespondanceAddress.Phone     =		oReader["PHONE"].ToString();
					this.mCorrespondanceAddress.FAX		  =		oReader["FAX" ].ToString();
					this.mCorrespondanceAddress.Email     =		oReader["EMAIL_ID"].ToString();
				}
				oReader.Close ();
				oComm2.Dispose();
			}
			
			catch (Exception ex)
			{
				oReader.Close(); 
				oComm2.Dispose();
				this.mLastError.Message ="In LoadDetailsNew,Loading from TMP_ACCT_CORRESPONDANCE_DETAILS:" + ex.Message +"," + Global.GetErrorMsg("ERR00050.3"); 
				this.mLastError.Details   = ex ;
				return(false );
			}
					
			#endregion 

			# region load from TMP_BO_CLIENT_MASTER_OTHER_DETAILS
			
			// bo client master other details 
			SqlCommand oComm3 = new SqlCommand();				
			string otherDetails = "";
			
			otherDetails = "SELECT * 	"						
				+" FROM TMP_BO_CLIENT_MASTER_OTHER_DETAILS WHERE ACCT_ID = '" + this.mAcctID +"'";
			try 
			{
				oComm3.CommandText =  otherDetails ;
				oComm3.Connection = this.mConnNSDL ;
				oReader = oComm3.ExecuteReader();
				if (oReader.Read())
				{
                    //				this.mFHName =   oReader["FIRST_HOLDER_FATHER_NAME"].ToString() ;
                    this.mLocalAddress.LState = oReader["FIRST_HOLDER_STATE"].ToString();
                    this.mLocalAddress.Address1 = 		oReader["FIRST_HOLDER_ADDRESS_1"].ToString();
					this.mLocalAddress.Address2 = oReader["FIRST_HOLDER_ADDRESS_2"].ToString();
					this.mLocalAddress.Address3 = oReader["FIRST_HOLDER_ADDRESS_3"].ToString();
					this.mLocalAddress.Address4 = oReader["FIRST_HOLDER_ADDRESS_4"].ToString();
					this.mLocalAddress.Country  = Convert.ToString(oReader["FIRST_HOLDER_COUNTRY"]);
					this.mLocalAddress.FAX      = oReader["FIRST_HOLDER_FAX"].ToString();
					this.mLocalAddress.Phone  = oReader["FIRST_HOLDER_PHONE"].ToString();
					this.mLocalAddress.ZIP =  oReader["FIRST_HOLDER_PIN"].ToString();
					this.mITPANumber = oReader["FIRST_HOLDER_PAN"].ToString();
					this.MAPINId = oReader["FIRST_HOLDER_MAPIN"].ToString();
					this.MobileNo = oReader["FIRST_HOLDER_MOBILENO"].ToString();
					this.SMSFlag = oReader["FIRST_HOLDER_SMS_FLAG"].ToString();
					this.mNomineeGuardianIndicator = oReader["NOMINEE_GUARDIAN_INDICATOR"].ToString();
					this.mSecondHolder.FatherHusbandName =oReader["SECOND_HOLDER_FATHER_NAME"].ToString() ;
					this.mSecondHolder.HolderName  = oReader["SECOND_HOLDER_NAME"].ToString() ;
					this.mSecondHolder.PAN = oReader["SECOND_HOLDER_PAN"].ToString();						
					this.mThirdHolder.HolderName = 	oReader["THIRD_HOLDER_NAME"].ToString();
					this.mThirdHolder.FatherHusbandName = oReader["THIRD_HOLDER_FATHER_NAME"].ToString();
					this.mThirdHolder.PAN  = 	oReader["THIRD_HOLDER_PAN"].ToString();					
					this.mSecondHolder.MAPINid= oReader["SECOND_HOLDER_MAPIN"].ToString();
					this.mThirdHolder.MAPINid= oReader["THIRD_HOLDER_MAPIN"].ToString();
					this.mAddressPrefFlag = oReader["ADDRESS_PREF_FLAG"].ToString();
					//this.MAPINId = oReader["FIRST_HOLDER_MAPIN"].ToString();
					//oReader["ADDRESS_PREF_FLAG"].ToString();				
					//				this.mFirstGuardian.Name = 	oReader["NOMINEE_GUARDIAN_NAME"].ToString();
					//				this.mFirstNominee.Name  =   	oReader["NOMINEE_GUARDIAN_NAME"].ToString();

					//				this.mFirstGuardian.Address1  =	oReader["NOMINEE_GUARDIAN_ADDRESS_1"].ToString();
					//				this.mFirstNominee.Address1 =	oReader["NOMINEE_GUARDIAN_ADDRESS_1"].ToString();

					//				this.mFirstGuardian.Address2 = 	oReader["NOMINEE_GUARDIAN_ADDRESS_2"].ToString();
					//				this.mFirstNominee.Address2 =	oReader["NOMINEE_GUARDIAN_ADDRESS_2"].ToString();

					//				this.mFirstGuardian.Address3 =	oReader["NOMINEE_GUARDIAN_ADDRESS_3"].ToString();
					//				this.mFirstNominee.Address4 =	oReader["NOMINEE_GUARDIAN_ADDRESS_3"].ToString();

					//				this.mFirstGuardian.Address4 = 	oReader["NOMINEE_GUARDIAN_ADDRESS_4"].ToString();
					//				this.mFirstNominee.Address4 =		oReader["NOMINEE_GUARDIAN_ADDRESS_4"].ToString();

					//				this.mFirstGuardian.ZIP =  	oReader["NOMINEE_GUARDIAN_PIN"].ToString();
					//				this.mFirstNominee.ZIP =	oReader["NOMINEE_GUARDIAN_PIN"].ToString();

					this.mDividentBank.AccountNumber  = 	oReader["BANK_ACCT_NO"].ToString();
					this.mDividentBank.AccountType =  	oReader["BANK_ACCT_TYPE"].ToString();
					this.mDividentBank.Name =		oReader["BANK_NAME"].ToString();
					this.mDividentBank.MICR =		oReader["BANK_MICR"].ToString();
					this.mDividentBank.Address1 =	oReader["BANK_ADDRESS_1"].ToString();
					this.mDividentBank.Address2 =	oReader["BANK_ADDRESS_2"].ToString();
					this.mDividentBank.Address3 = 	oReader["BANK_ADDRESS_3"].ToString();
					this.mDividentBank.Address4 = 	oReader["BANK_ADDRESS_4"].ToString();
					this.mDividentBank.PIN = 		oReader["BANK_ADDRESS_PIN"].ToString();
                    this.mDividentBank.GSTIN = oReader["FIRST_HOLDER_GSTIN_NO"].ToString();
					//ADDED BY RAGHUNATH : TO GET NATURE_OF_BUSINESS AND FINANACIAL STATUS
					this.mDividentBank.NatureOfBusiness = oReader["NATURE_OF_BUSINESS"].ToString();
					this.mDividentBank.FinancialStatus   = oReader["FINANCIAL_STATUS"].ToString();
					//END.
					this.mIPVPerformed				= oReader["IPV_PERFORMED"].ToString();
					this.IPVType					= oReader["IPV_TYPE"].ToString();
					//SI Indicator Exec date
					if (oReader["SI_EXECUTION_DATE"] != System.DBNull.Value)
					{
						this.mSIExecDate=DateTime.Parse(oReader["SI_EXECUTION_DATE"].ToString(),format);
					}
					else
					{
						this.mSIExecDate=DateTime.MinValue;
					}
					if (oReader["AUTO_PLEDGE_SI_FLAG"].ToString().CompareTo("Y")==0)
					{
						this.StandingInstructionPledge =	true ;
					}
					else  
					{
						this.StandingInstructionPledge =	false ;
					}
					this.mRBIReferenceNumber =  	oReader["RBI_REF_NO"].ToString();
					this.mSebiRegNumber  = 			oReader["SEBI_REG_NO"].ToString();
					if (oReader["RBI_APPROVAL_DATE"] != System.DBNull.Value)  
						this.mRBIApprovalDate = DateTime.Parse(oReader["RBI_APPROVAL_DATE"].ToString(),format);
					else this.mRBIApprovalDate = DateTime.MinValue;    
					//	oReader["SEBI_REG_NO"].ToString();
					this.mTaxDeductStatus =	oReader["TAX_DEDUCT_STATUS"].ToString();
                    this.mForeignAddress.CState
                        = oReader["FOREIGN_ADDRESS_STATE"].ToString();
                    this.mForeignAddress.Address1 
						=  oReader["FOREIGN_ADDRESS_1"].ToString();
					this.mForeignAddress.Address2 =	
						oReader["FOREIGN_ADDRESS_2"].ToString();
					this.mForeignAddress.Address3 =  
						oReader["FOREIGN_ADDRESS_3"].ToString();
					this.mForeignAddress.Address4 = 
						oReader["FOREIGN_ADDRESS_4"].ToString();
					this.mForeignAddress.Country = Convert.ToString(oReader["FOREIGN_COUNTRY"]);
                    this.mForeignAddress.State = Convert.ToString(oReader["FOREIGN_STATE"]);
					this.mForeignAddress.ZIP =
						oReader["FOREIGN_PIN"].ToString();
					this.mForeignAddress.Phone =
						oReader["FOREIGN_PHONE"].ToString();
					this.mForeignAddress.FAX =
						oReader["FOREIGN_FAX"].ToString();

					this.mChargesBank.AccountNumber =  	oReader["CHARGE_BANK_ACCT_NO"].ToString();
					this.mChargesBank.AccountType = 	oReader["CHARGE_BANK_ACCT_TYPE"].ToString();
					this.mChargesBank.BankCode = 	oReader["CHARGE_BANK_CODE"].ToString();					
					this.mChargesBank.AccountType = oReader["CHARGE_BANK_ACCT_TYPE"].ToString() ;

					//start
					this.mFirstHolderPanFlag = oReader["FIRST_HOLDER_PAN_FLAG"].ToString();
					this.mSecondHolderPanFlag= oReader["SECOND_HOLDER_PAN_FLAG"].ToString();
					this.mThirdNomineePanFlag= oReader["THIRD_HOLDER_PAN_FLAG"].ToString();
					//end
					this.Poa_flag=oReader["POA_FLAG"].ToString() ;
                    //shweta
                    // this.ISDCode = oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    this.mISDCode = oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    //this.mISDCode = oReader["SECOND_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    //this.mISDCode = oReader["THIRD_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    this.mLEINo = Convert.ToString(oReader["LEI_NO"]);
                    this.mNetWorth = oReader["NET_WORTH"].ToString();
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

                    this.mFinancialPANFlag = oReader["PAN_FLAG_FIRST_HOLDER"].ToString();
                    this.mSecondHolderPANFlag = oReader["PAN_FLAG_SECOND_HOLDER"].ToString();
                    this.mThirdHolderPANFlag = oReader["PAN_FLAG_THIRD_HOLDER"].ToString();

					//PMLA Details
					this.mPMLAStaffAccount = oReader["PMLA_IS_STAFF"].ToString();
					this.mPMLAHouseAccount = oReader["PMLA_IS_HOUSE_ACCT"].ToString();
					this.mPMLAAcctWithSuspBackground = oReader["PMLA_IS_SUSP_BACKGROUND"].ToString();
					this.mPMLACircularTradingAccts = oReader["PMLA_IS_CIRCULAR_TRADING"].ToString();
					this.mPMLAClientWithSpecialCategory	 =Convert.ToString(oReader["PMLA_IS_SPECIAL_CATEGORY"]);
					this.mPMLAEstabishedBussEntitiesAccts = oReader["PMLA_IS_SIMILAR_CLOSE_NAME"].ToString();
					this.mPMLAOtherAccts = oReader["PMLA_IS_OTHER"].ToString();
					this.mPMLARemarks = oReader["PMLA_REMARKS"].ToString();
					
					this.RiskCategory = Convert.ToString(oReader["RISK_CATEGORY"]);

					this.DISIssuanceFlag = Convert.ToString(oReader["DIS_ISSUANCE_FLAG"]);
					this.FATCADetails = Convert.ToString(oReader["FATCA_DETAILS"]);
					//this.FATCACountry = Convert.ToString(oReader["FATCA_COUNTRY"]);
					//this.FATCAPlace = Convert.ToString(oReader["FATCA_PLACE"]);

                    this.FATCATINNO = Convert.ToString(oReader["FATCA_TIN"]);
                    this.FATCATINCountry = Convert.ToString(oReader["FATCA_TIN_COUNTRY"]);
                    this.FATCATINTYPE = Convert.ToString(oReader["FATCA_TIN_TYPE"]);
                    this.KYCRefNo = Convert.ToString(oReader["FIRST_HOLDER_KYC_REF_NO"]);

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
					if (oReader["IS_ESTATEMENT"]!=System.DBNull.Value)
						this.Estatment = oReader["IS_ESTATEMENT"].ToString();

					if(this.DPMVersion == "12.0" )
					{
						if (oReader["FIRST_HOLDER_AUTH_FLAG"]!=System.DBNull.Value)			
							this.FirstHolderAuthFlag = oReader["FIRST_HOLDER_AUTH_FLAG"].ToString();

						if (oReader["SECOND_HOLDER_AUTH_FLAG"]!=System.DBNull.Value)			
							this.SecondHolderAuthFlag = oReader["SECOND_HOLDER_AUTH_FLAG"].ToString();

						if (oReader["THIRD_HOLDER_AUTH_FLAG"]!=System.DBNull.Value)			
							this.ThirdHolderAuthFlag = oReader["THIRD_HOLDER_AUTH_FLAG"].ToString();

						if (oReader["COMMODITY_FLAG"]!=System.DBNull.Value)			
							this.CommodityFlag = oReader["COMMODITY_FLAG"].ToString();

						if (oReader["IFSC"]!=System.DBNull.Value)			
							this.IFSC = oReader["IFSC"].ToString();

						if (oReader["FRANCHISE_CODE"]!=System.DBNull.Value)			
							this.FranchiseCode = oReader["FRANCHISE_CODE"].ToString();
					
					}

					if (oReader["BSDA_FLAG"]!=System.DBNull.Value)
						this.BSDA = (oReader["BSDA_FLAG"].ToString() == "Y") ? "Y" : "N";
					
					if (oReader["RGESS_FLAG"]!=System.DBNull.Value)
						this.RGESS = (oReader["RGESS_FLAG"].ToString() == "Y") ? "Y" : "N";
                    //17-10-16
                    if (oReader["CUSTODIAL_CLIENT_FLAG"] != System.DBNull.Value)
                        this.CCF = (oReader["CUSTODIAL_CLIENT_FLAG"].ToString() == "Y") ? "Y" : "N";
					
					if (oReader["FIRST_NO_DOWNLOAD_EMAIL_TO_RTA"]!=System.DBNull.Value)
						this.FirstEmailRTA = (oReader["FIRST_NO_DOWNLOAD_EMAIL_TO_RTA"].ToString() == "Y") ? "Y" : "N";
					
					if (oReader["FIRST_HOLDER_AADHAAR"]!=System.DBNull.Value)
						this.AadharIdFirstHolder = oReader["FIRST_HOLDER_AADHAAR"].ToString();
					
					this.AlternateEmailId = oReader["ALTERNATE_EMAIL_ID"].ToString();
					this.FirstHolderRelCodeForEmail= oReader["FIRST_HOLDER_REL_CODE_FOR_EMAIL"].ToString();
					this.FirstHolderRelCodeForMobileno= oReader["FIRST_HOLDER_REL_CODE_FOR_MOBILE_NO"].ToString();
					this.FirstHolderRelFlagForEmail= oReader["FIRST_HOLDER_REL_FLAG_FOR_EMAIL"].ToString();
					this.FirstHolderRelFlagForMobileno= oReader["FIRST_HOLDER_REL_FLAG_FOR_MOBILE_NO"].ToString();
					this.FirstHolderRelNameforEmail= oReader["FIRST_HOLDER_REL_NAME_FOR_EMAIL"].ToString();
					this.FirstHolderRelNameforMobileno= oReader["FIRST_HOLDER_REL_NAME_FOR_MOBILE_NO"].ToString();
					this.FirstHolderRelPanforEmail= oReader["FIRST_HOLDER_REL_PAN_FOR_EMAIL"].ToString();
					this.FirstHolderRelPanforMobileno= oReader["FIRST_HOLDER_REL_PAN_FOR_MOBILE_NO"].ToString();
				}
				oComm3.Dispose();
				oReader.Close();
				oReader = null;
			}
			catch (Exception ex)
			{
				this.mLastError.Message = "In LoadDetailsNew,Loading from TMP_BO_CLIENT_MASTER_OTHER_DETAILS:" + ex.Message +"," + Global.GetErrorMsg("ERR00050.3");  
				this.mLastError.Details = ex ;  
				oComm3.Dispose();
				oReader.Close();
				return(false );
			}
			# endregion 

			#region load from CHARGES_BANK_DETAILS 
			/// charges bank details 
			SqlCommand oCommChrgsBnk = new SqlCommand();					
			try 
			{
				string chrgsBnkQuery = "";
				chrgsBnkQuery = "SELECT "
					+"A.BANK_CODE,"
					+"BRANCH_CODE,"
					+"BANK_NAME,"
					+"BRANCH_NAME,"
					+"ADDRESS1,"
					+"ADDRESS2,"
					+"ADDRESS3,"
					+"PIN,"
					+"MICR FROM BANK_BRANCH_MASTER A "
					+" JOIN BANK_MASTER B ON A.BANK_CODE = B.BANK_CODE "										
					+" WHERE BRANCH_CODE  = '" + this.mChargesBank.BankCode  +"'";				
				oCommChrgsBnk.CommandText =  chrgsBnkQuery;
				
				oCommChrgsBnk.Connection = this.mConn ;				
				oReader = oCommChrgsBnk.ExecuteReader();					

				while (oReader.Read())
				{						
					this.mChargesBank.BankCode = oReader["BRANCH_CODE"].ToString() ;
					this.mChargesBank.Name  = oReader["BANK_NAME"].ToString() ;
					this.mChargesBank.Branch = oReader["BRANCH_NAME"].ToString() ;
					this.mChargesBank.Address1 = oReader["ADDRESS1"].ToString() ;
					this.mChargesBank.Address2 = oReader["ADDRESS2"].ToString() ;
					this.mChargesBank.Address3 = oReader["ADDRESS3"].ToString() ;					
					this.mChargesBank.PIN =	oReader["PIN"].ToString() ;
					this.mChargesBank.MICR = oReader["MICR"].ToString() ;
				}

				oReader.Close ();
				oCommChrgsBnk.Dispose();
			}			
			catch (Exception ex)
			{
				this.mLastError.Message = "In LoadDetailsNew,Loading from CHARGES_BANK_DETAILS:" + ex.Message +"," + Global.GetErrorMsg("ERR00050.3");
				this.mLastError.Details = ex ; 
				return(false );
			}
			#endregion 

			# region load from TMP_SIGNATORY_DETAILS 
			// signatory details 			
			SqlCommand oCommSignatories  = new SqlCommand();				
			try 
			{
				string strSignatoryDetails = "";
				strSignatoryDetails = "SELECT "							
					+"CLIENT_ID,"
					+"SIGNATORY_NO,"
					+"SIGNATORY_INDICATOR,"								
					+"SIGNATORY_NAME,"
					+"REFERENCE,"	
					+"SIGNATORY_ID"
					+" FROM TMP_SIGNATORY_DETAILS WHERE ACCT_ID = '" + this.AcctID + "' AND SIGNATORY_INDICATOR IN(11,12,13)";
					
				oCommSignatories.CommandText = strSignatoryDetails ;
				oCommSignatories.Connection = this.mConnNSDL ;
				oReader = oCommSignatories.ExecuteReader();			

				while (oReader.Read() )
				{
					Signatory oSignatory = new Signatory(); 
					if ( oReader["CLIENT_ID"].ToString().CompareTo("")!=0 )
					{
						oSignatory.ClientID =  System.Int32.Parse(oReader["CLIENT_ID"].ToString() ); 
					}		
					if (oReader["SIGNATORY_NO"]!=System.DBNull.Value)						
						oSignatory.Number  =   System.Int32.Parse(oReader["SIGNATORY_NO"].ToString() );						
					if (oReader["SIGNATORY_INDICATOR"]!=System.DBNull.Value)	
						oSignatory.Indicator = System.Int32.Parse(oReader["SIGNATORY_INDICATOR"].ToString() );
					oSignatory.Name =     oReader["SIGNATORY_NAME"].ToString();
					oSignatory.Reference =  oReader["REFERENCE"].ToString();
					if(oReader["SIGNATORY_ID"] != System.DBNull.Value)  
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
				this.mLastError.Message ="In LoadDetailsNew,Loading from TMP_SIGNATORY_DETAILS:" + ex.Message +"," + Global.GetErrorMsg("ERR00050.3"); 
				this.mLastError.Details  = ex ;
				return(false );

			}
			#endregion 

			# region load from TMP_NSDL_POA_CLIENT_MAPPING 
			// POA details 
			if(this.DPMVersion == "12.0" )
			{
				SqlCommand oCommPOAs  = new SqlCommand();				
				try 
				{
					string strPOADetails = "";
					strPOADetails = "SELECT "							
						+"MAPPING_ID,"						
						+"POA_ID,"
						+"CLIENT_ID,"
						+"POA_CREATION_DATE,"
						+"POA_DEACTIVATION_DATE,"
						+"HOLDER_INDICATOR,"
						+"MAPPING_STATUS,"
						+"POA_TYPE,"
						+"CREATION_MODIFICATION,"
						+"REMARKS,"
						+"BO_STATUS,"
						+"ENTRY_BY,"
						+"ENTRY_ON,"
						+"AUTH_BY,"
						+"AUTH_ON,"
						+"LAST_MODIFIED_BY,"
						+"LAST_MODIFIED_ON,"
						+"REJECTION_CODE,"
						+"INSTRUCTION_NO,"
						+"REJ_REASON_CODE,"
						+"ACCT_ID"
						+" FROM TMP_NSDL_POA_CLIENT_MAPPING WHERE ACCT_ID = '" + this.AcctID + "'";
					
					oCommPOAs.CommandText = strPOADetails ;
					oCommPOAs.Connection = this.mConnNSDL ;
					oReader = oCommPOAs.ExecuteReader();			

					while (oReader.Read())
					{
						//Signatory oSignatory = new Signatory();
						POA oPOA = new POA();
						if (oReader["CLIENT_ID"]!=System.DBNull.Value)	
						{
							oPOA.ClientID =  System.Int32.Parse(oReader["CLIENT_ID"].ToString() ); 
						}
						oPOA.AcctId = System.Int32.Parse(oReader["ACCT_ID"].ToString() ); 
					
						if(oReader["POA_CREATION_DATE"] != System.DBNull.Value)
							oPOA.CreationDate = DateTime.Parse(oReader["POA_CREATION_DATE"].ToString(),format);
						else
							oPOA.CreationDate = DateTime.MinValue;

						if(oReader["POA_DEACTIVATION_DATE"] != System.DBNull.Value)
							oPOA.DeactivationDate = DateTime.Parse(oReader["POA_DEACTIVATION_DATE"].ToString(),format);
						else
							oPOA.DeactivationDate = DateTime.MinValue;

						oPOA.HolderIndicator = System.Int32.Parse(oReader["HOLDER_INDICATOR"].ToString());
						oPOA.POAID = System.Int32.Parse(oReader["POA_ID"].ToString());
						oPOA.POAType = oReader["POA_TYPE"].ToString();
						if(oReader["REMARKS"] != System.DBNull.Value) 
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
					this.mLastError.Message  = "In LoadDetailsNew,Loading from TMP_NSDL_POA_CLIENT_MAPPING:" + ex.Message +"," +Global.GetErrorMsg("ERR00050.3"); 
					this.mLastError.Details =  ex;
					return(false );

				}
			}
			#endregion  

			#region load from PAYMENT_DETAILS 

			//payment details 
			SqlCommand oCommPaymentDetails  = new SqlCommand();				
			string strPaymentDetails = "";
			try 
			{
				strPaymentDetails = "SELECT "
					+" ACCT_ID ,"
					+"MEMBERSHIP_FEES,"
					+"MEMBER_RECEIPT_NUMBER,"
					+"DEPOSIT_AMOUNT,"
					+"DEPOSIT_RECEIPT_NUMBER,"
					+"CASH_CHEQUE_FLAG,"
					+"CASH_VALUE,"
					+"CHEQUE_NUMBER,"
					+"CHEQUE_VALUE,"
					+"BANK_NAME FROM ACCT_PAY_DETAILS "
					+"WHERE ACCT_ID = '"+ this.mAcctID +"'";
					
				oCommPaymentDetails.CommandText =  strPaymentDetails;
				oCommPaymentDetails.Connection = this.mConnNSDL ;
				oReader = oCommPaymentDetails.ExecuteReader();				
				while(oReader.Read())
				{
					///this.oPaymentDetails.MembershipFees = 	System.Double.Parse(oReader["MEMBERSHIP_FEES"].ToString());
					///this.oPaymentDetails.ReceiptNumber = 	oReader["MEMBER_RECEIPT_NUMBER"].ToString();
					///this.oPaymentDetails.DepositAmount = 	System.Double.Parse(oReader["DEPOSIT_AMOUNT"].ToString());
					///this.oPaymentDetails.DepositReceiptNumber = 	oReader["DEPOSIT_RECEIPT_NUMBER"].ToString();										
					///this.oPaymentDetails.CashAmount =	System.Double.Parse(oReader["CASH_VALUE"].ToString());
					///this.oPaymentDetails.ChequeNumber =	oReader["CHEQUE_NUMBER"].ToString ();
					///this.oPaymentDetails.ChequeAmount  =	System.Double.Parse(oReader["CHEQUE_VALUE"].ToString());
					///this.oPaymentDetails.BankName = 	oReader["BANK_NAME"].ToString ();					
					///this.oPaymentDetails.PaymentMode = 	oReader["CASH_CHEQUE_FLAG"].ToString().ToCharArray()[0];
					this.oPaymentDetails.MembershipFees = 	System.Double.Parse(oReader["MEMBERSHIP_FEES"].ToString());
					this.oPaymentDetails.ReceiptNumber = 	oReader["MEMBER_RECEIPT_NUMBER"].ToString();

					if(oReader["DEPOSIT_AMOUNT"].ToString()== DBNull.Value.ToString())
						this.oPaymentDetails.DepositAmount = -1;
					else
						this.oPaymentDetails.DepositAmount = 	System.Double.Parse(oReader["DEPOSIT_AMOUNT"].ToString());

					this.oPaymentDetails.DepositReceiptNumber = 	oReader["DEPOSIT_RECEIPT_NUMBER"].ToString();										
					if (oReader["CASH_VALUE"].ToString()== DBNull.Value.ToString())
						this.oPaymentDetails.CashAmount = -1;
					else
						this.oPaymentDetails.CashAmount =	System.Double.Parse(oReader["CASH_VALUE"].ToString());

					this.oPaymentDetails.ChequeNumber =	oReader["CHEQUE_NUMBER"].ToString ();
					if (oReader["CHEQUE_VALUE"].ToString()== DBNull.Value.ToString())
						this.oPaymentDetails.ChequeAmount  =	-1 ;
					else
						this.oPaymentDetails.ChequeAmount = System.Double.Parse(oReader["CHEQUE_VALUE"].ToString());

					this.oPaymentDetails.ChequeNumber =	oReader["CHEQUE_NUMBER"].ToString ();
					this.oPaymentDetails.BankName = 	oReader["BANK_NAME"].ToString ();					
					this.oPaymentDetails.PaymentMode = 	oReader["CASH_CHEQUE_FLAG"].ToString().ToCharArray()[0];
				}
				oCommPaymentDetails.Dispose(); 
				oReader.Close(); 
			}
			catch (Exception ex)
			{			
				this.mLastError.Message = "In LoadDetailsNew,Loading from PAYMENT_DETAILS:" + ex.Message +"," + Global.GetErrorMsg("ERR00050.3") ; 
				this.mLastError.Details = ex ; 
				return(false );							
			}				
			#endregion     

			#region load from DPCLIENT_CBSCUSTOMERID_MAP
			SqlCommand oCommMap  = new SqlCommand();				
			try 
			{
				oCommMap.CommandText = "SELECT * FROM DPCLIENT_CBSCUSTOMERID_MAP WHERE ACCT_ID = '" + this.AcctID + "'";
				oCommMap.Connection = this.mConnNSDL ;
				oReader = oCommMap.ExecuteReader();			

				if(oReader.Read())
				{
					if (oReader["FIRST_HOLDER_CUSTID"]!=System.DBNull.Value)
						this.CustIdFirstHolder = oReader["FIRST_HOLDER_CUSTID"].ToString();

					if (oReader["SECOND_HOLDER_CUSTID"]!=System.DBNull.Value)
						this.CustIdSecondHolder = oReader["SECOND_HOLDER_CUSTID"].ToString();

					if (oReader["THIRD_HOLDER_CUSTID"]!=System.DBNull.Value)
						this.CustIdThirdHolder = oReader["THIRD_HOLDER_CUSTID"].ToString();	
				}	
				oCommMap.Dispose();
				oReader.Close(); 
			}
			catch (Exception ex)
			{
				this.mLastError.Message  = "In LoadDetailsNew,Loading from TMP_SIGNATORY_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3"); 
				this.mLastError.Details =  ex;
				return(false );

			}
			#endregion

			return (true);
		}

		public bool LoadDetails()
		{		
			string dbg = "";
			string error ="";
			
			#region load from  BO_CLIENT_MASTER
			string bo_client_query = "";
			bo_client_query = 	"SELECT  ACCT_ID,"
				+" CLIENT_ID ,"
				+"SHORT_NAME,"
				+"FIRST_HOLDER_NAME,"
				+"BRANCH_CODE,"
				+"BENEFICIARY_TYPE_CODE,"
				+"BENEFICIARY_SUBTYPE_CODE,"
				+"BENEFICIARY_CATEGORY_CODE,"
				+"OCCUPATION_CODE,"
				+"BP_ID,"
				+"DOB,"
				+"CLIENT_ACTIVATION_DATE_TIME,"
				+"STANDING_INST_INDICATOR,"
				+"BENEFICIARY_STATUS_CHANGE_REASON,"
				+"BENEFICIARY_AC_CLOSURE_DATE,"
				+"BENEFICIARY_STATUS_CODE,"
				+"STATUS_CODE,"
				+"BILL_RATE_CODE,"
				+"STATEMENT_FREQ_CODE,"
				+"INTRODUCER_CLIENT_ID,"
				+"FAX_INDEMNITY,"
				+"ENTRY_ON,"
				+"DOC_RCVD,"
				+"[GROUP],"
				+"APP_REF_NO,"				
				+"REMARKS,"
				+"ENTRY_BY,"
				+"AUTHORISED_BY,"
				+"AUTHORISED_BY2"
				+" FROM BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.mAcctID + "'" ; 
			SqlDataReader oReader; 			
			SqlCommand oComm = new SqlCommand();					
			try 
			{				
				int tempDocRecievedCode=0;
				oComm.CommandText = bo_client_query; 
				oComm.Connection = this.mConnNSDL ;				
				oReader = oComm.ExecuteReader();
				if (oReader.Read())
				{
					this.mClientID  =	(oReader["CLIENT_ID"] == System.DBNull.Value)? "" : oReader["CLIENT_ID"].ToString() ;				
					this.mShortName =	oReader["SHORT_NAME"].ToString();				
					this.Name       =	oReader["FIRST_HOLDER_NAME"].ToString();				
					this.mBranch    = 	oReader["BRANCH_CODE"].ToString();				
					if (oReader["GROUP"] != System.DBNull.Value)
					{
						this.mAccountGroup = System.Int32.Parse(oReader["GROUP"].ToString());
					}
					
					if (oReader["BENEFICIARY_TYPE_CODE"] != System.DBNull.Value)
						this.mAccntType = 	System.Int32.Parse(oReader["BENEFICIARY_TYPE_CODE"].ToString());				
					if (oReader["BENEFICIARY_SUBTYPE_CODE"] != System.DBNull.Value)
						this.mAcctSubType = System.Int32.Parse(oReader["BENEFICIARY_SUBTYPE_CODE"].ToString());												
					
					if (oReader["BENEFICIARY_CATEGORY_CODE"]!= System.DBNull.Value)
						this.mCategory =	System.Int32.Parse(oReader["BENEFICIARY_CATEGORY_CODE"].ToString()); 
					
					//				this.mOccupation = 	oReader["OCCUPATION_CODE"].ToString();
					//oReader["BP_ID"]
					//				if(oReader["DOB"] != System.DBNull.Value )   
					//					this.mDOB  = (DateTime)oReader["DOB"];
					//				else this.mDOB = DateTime.MinValue; 
					if (oReader["STANDING_INST_INDICATOR"].ToString().CompareTo("Y")==0)
					{
						this.StandingInstructionIndicator =	true ;
					}
					else  
					{
						this.StandingInstructionIndicator =	false ;
					}
					error += "10 " + oReader["CLIENT_ACTIVATION_DATE_TIME"].ToString();
					if(oReader["CLIENT_ACTIVATION_DATE_TIME"]!= System.DBNull.Value)
						this.mAcctOpeningDate = DateTime.Parse(oReader["CLIENT_ACTIVATION_DATE_TIME"].ToString(),format);
					if(oReader["BENEFICIARY_AC_CLOSURE_DATE"]!= System.DBNull.Value)
						this.mAcctCloseDate = DateTime.Parse(oReader["BENEFICIARY_AC_CLOSURE_DATE"].ToString(),format);

					//oReader["BENEFICIARY_STATUS_CHANGE_REASON"];
					//oReader["BENEFICIARY_AC_CLOSURE_DATE"];				
					if (oReader["STATUS_CODE"]!= System.DBNull.Value )
						this.mStatusCode =  System.Int32.Parse(oReader["STATUS_CODE"].ToString()); 				
					if (oReader["BENEFICIARY_STATUS_CODE"]!= System.DBNull.Value )
						this.mBeneficiaryStatusCode  =  System.Int32.Parse(oReader["BENEFICIARY_STATUS_CODE"].ToString()); 								
					if (oReader["BILL_RATE_CODE"]!=System.DBNull.Value)
                        this.mBillScheme  =	oReader["BILL_RATE_CODE"].ToString().Trim();				
					else
						this.mBillScheme  =	"";
					
					this.mStatementFrequiency = oReader["STATEMENT_FREQ_CODE"].ToString();
					if (oReader["INTRODUCER_CLIENT_ID"]!=System.DBNull.Value)	
						this.mIntroducerRefID = System.Int32.Parse(oReader["INTRODUCER_CLIENT_ID"].ToString() );									
					else 
						this.mIntroducerRefID = -1;
					if (oReader["FAX_INDEMNITY"].ToString().CompareTo("Y")==0)
					{
						this.mFaxIndemnity = true ;
					}
					else 
					{
						this.mFaxIndemnity = false ;
					}
					this.mARN  = oReader["APP_REF_NO"].ToString();		
					
					if(oReader["ENTRY_BY"]!= System.DBNull.Value) 
						this.mEntryBy = oReader["ENTRY_BY"].ToString();
					else
						this.mEntryBy = "";
					if(oReader["AUTHORISED_BY"]!= System.DBNull.Value) 
						this.mAUTHORISED_BY  = oReader["AUTHORISED_BY"].ToString();
					else
						this.mAUTHORISED_BY  = "";
					if(oReader["AUTHORISED_BY2"]!= System.DBNull.Value) 
						this.mAUTHORISED_BY2  = oReader["AUTHORISED_BY2"].ToString();
					else
						this.mAUTHORISED_BY2  = "";
												
					int documentRecieved = 0 ;
					foreach (ListItem document in this.mDocumentRecieved)
					{
						documentRecieved = documentRecieved + System.Int32.Parse( document.Value.ToString()) ;
					}
					if (oReader["DOC_RCVD"]!=System.DBNull.Value)	
					{
						tempDocRecievedCode  = System.Int32.Parse(oReader["DOC_RCVD"].ToString() );
					}
					else 
					{
						tempDocRecievedCode = 0 ; 
					}
				}
				oReader.Close();	
				this.mDocumentRecieved  =   this.DocsIntToArrayList(tempDocRecievedCode);						
				oComm.Dispose();
			}
			catch (Exception ex)
			{
				oComm.Dispose();					 
				this.mLastError.Message = "In LoadDetails,Loading from BO_CLIENT_MASTER:" + ex.Message +"," + Global.GetErrorMsg("ERR00050.3");  
				this.mLastError.Details = ex ; 
				return(false );

			}
			#endregion 
			#region load from  ACCTS_GROUPS
			bo_client_query = 	"SELECT COUNT(*) FROM ACCTS_GROUPS WHERE GROUP_HEAD  = '" + this.mAcctID + "'" ; 
			oComm = new SqlCommand();					
			try 
			{
				oComm.CommandText = bo_client_query; 
				oComm.Connection = this.mConnNSDL ;
				if (oComm.ExecuteScalar().ToString() == "0" )
					IsGroupHead = false;
				else
					IsGroupHead = true;

				oComm.Dispose();
			}
			catch (Exception ex)
			{
				oComm.Dispose();					
				this.mLastError.Message ="In LoadDetails,Loading from ACCTS_GROUPS:" + ex.Message +","+ Global.GetErrorMsg("ERR00050.3"); 
				this.mLastError.Details = ex ;
				return(false );
			}
			#endregion 
			#region load from ACCOUNT_CORRESPONDANCE_DETAILS
				
			SqlCommand oComm2 = new SqlCommand();				
			string crrspndncQuery = "";
			crrspndncQuery = "SELECT "		
				+" CONTACT_PERSON ,"
				+"ADDRESS_1,"
				+"ADDRESS_2,"
				+"ADDRESS_3,"
				+"ADDRESS_4,"
				+"PIN,"
				+"EMAIL_ID,"
				+"PHONE,"
				+"FAX" 
				+" FROM ACCT_CORRESPONDANCE_DETAILS WHERE ACCT_ID = '" + this.mAcctID +"'";
					
			try 
			{
				oComm2.CommandText =  crrspndncQuery ;
				oComm2.Connection = this.mConnNSDL ;
				oReader = oComm2.ExecuteReader();
				
				if (oReader.Read())
				{
				
					this.mContactPerson = oReader["CONTACT_PERSON"].ToString() ;
					this.mCorrespondanceAddress.Address1  =		oReader["ADDRESS_1"].ToString();
					this.mCorrespondanceAddress.Address2  =		oReader["ADDRESS_2"].ToString();
					this.mCorrespondanceAddress.Address3  =		oReader["ADDRESS_3"].ToString();
					this.mCorrespondanceAddress.Address4  = 	oReader["ADDRESS_4"].ToString();
					this.mCorrespondanceAddress.ZIP		  =		oReader["PIN"].ToString();				
					this.mCorrespondanceAddress.Phone     =		oReader["PHONE"].ToString();
					this.mCorrespondanceAddress.FAX		  =		oReader["FAX" ].ToString();
					this.mCorrespondanceAddress.Email     =		oReader["EMAIL_ID"].ToString();
				}
				oReader.Close ();
				oComm2.Dispose();
			}
			
			catch (Exception ex)
			{
				oReader.Close(); 
				oComm2.Dispose();
				this.mLastError.Message = "In LoadDetails,Loading from ACCT_CORRESPONDANCE_DETAILS:" + ex.Message +"," + Global.GetErrorMsg("ERR00050.3");
				this.mLastError.Details   = ex ;
				return(false );
			}
					
			#endregion 

			# region load from BO_CLIENT_MASTER_OTHER_DETAILS
			
			// bo client master other details 
			SqlCommand oComm3 = new SqlCommand();				
			string otherDetails = "";
			
			otherDetails = "SELECT * 	"						
				+" FROM BO_CLIENT_MASTER_OTHER_DETAILS WHERE ACCT_ID = '" + this.mAcctID +"'";
			try 
			{
				oComm3.CommandText =  otherDetails ;
				oComm3.Connection = this.mConnNSDL ;
				oReader = oComm3.ExecuteReader();
				if (oReader.Read())
				{
                    //				this.mFHName =   oReader["FIRST_HOLDER_FATHER_NAME"].ToString() ;
                    this.mLocalAddress.LState = oReader["FIRST_HOLDER_STATE"].ToString();
                    this.mLocalAddress.Address1 = 		oReader["FIRST_HOLDER_ADDRESS_1"].ToString();
					this.mLocalAddress.Address2 = oReader["FIRST_HOLDER_ADDRESS_2"].ToString();
					this.mLocalAddress.Address3 = oReader["FIRST_HOLDER_ADDRESS_3"].ToString();
					this.mLocalAddress.Address4 = oReader["FIRST_HOLDER_ADDRESS_4"].ToString();
					this.mLocalAddress.Country  = Convert.ToString(oReader["FIRST_HOLDER_COUNTRY"]);
					this.mLocalAddress.FAX      = oReader["FIRST_HOLDER_FAX"].ToString();
					this.mLocalAddress.Phone  = oReader["FIRST_HOLDER_PHONE"].ToString();
					this.mLocalAddress.ZIP =  oReader["FIRST_HOLDER_PIN"].ToString();
					this.mITPANumber = oReader["FIRST_HOLDER_PAN"].ToString();
					this.MAPINId = oReader["FIRST_HOLDER_MAPIN"].ToString();
					this.MobileNo = oReader["FIRST_HOLDER_MOBILENO"].ToString();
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
                    this.SMSFlag = oReader["FIRST_HOLDER_SMS_FLAG"].ToString();
					this.mNomineeGuardianIndicator = oReader["NOMINEE_GUARDIAN_INDICATOR"].ToString();
					this.mSecondHolder.FatherHusbandName =oReader["SECOND_HOLDER_FATHER_NAME"].ToString() ;
					this.mSecondHolder.HolderName  = oReader["SECOND_HOLDER_NAME"].ToString() ;
					this.mSecondHolder.PAN = oReader["SECOND_HOLDER_PAN"].ToString();						
					this.mThirdHolder.HolderName = 	oReader["THIRD_HOLDER_NAME"].ToString();
					this.mThirdHolder.FatherHusbandName = oReader["THIRD_HOLDER_FATHER_NAME"].ToString();
					this.mThirdHolder.PAN  = 	oReader["THIRD_HOLDER_PAN"].ToString();					
					this.mSecondHolder.MAPINid= oReader["SECOND_HOLDER_MAPIN"].ToString();
					this.mThirdHolder.MAPINid= oReader["THIRD_HOLDER_MAPIN"].ToString();
					this.mAddressPrefFlag = oReader["ADDRESS_PREF_FLAG"].ToString();
					//this.MAPINId = oReader["FIRST_HOLDER_MAPIN"].ToString();
					//oReader["ADDRESS_PREF_FLAG"].ToString();				
					//				this.mFirstGuardian.Name = 	oReader["NOMINEE_GUARDIAN_NAME"].ToString();
					//				this.mFirstNominee.Name  =   	oReader["NOMINEE_GUARDIAN_NAME"].ToString();

					//				this.mFirstGuardian.Address1  =	oReader["NOMINEE_GUARDIAN_ADDRESS_1"].ToString();
					//				this.mFirstNominee.Address1 =	oReader["NOMINEE_GUARDIAN_ADDRESS_1"].ToString();

					//				this.mFirstGuardian.Address2 = 	oReader["NOMINEE_GUARDIAN_ADDRESS_2"].ToString();
					//				this.mFirstNominee.Address2 =	oReader["NOMINEE_GUARDIAN_ADDRESS_2"].ToString();

					//				this.mFirstGuardian.Address3 =	oReader["NOMINEE_GUARDIAN_ADDRESS_3"].ToString();
					//				this.mFirstNominee.Address4 =	oReader["NOMINEE_GUARDIAN_ADDRESS_3"].ToString();

					//				this.mFirstGuardian.Address4 = 	oReader["NOMINEE_GUARDIAN_ADDRESS_4"].ToString();
					//				this.mFirstNominee.Address4 =		oReader["NOMINEE_GUARDIAN_ADDRESS_4"].ToString();

					//				this.mFirstGuardian.ZIP =  	oReader["NOMINEE_GUARDIAN_PIN"].ToString();
					//				this.mFirstNominee.ZIP =	oReader["NOMINEE_GUARDIAN_PIN"].ToString();

					this.mDividentBank.AccountNumber  = 	oReader["BANK_ACCT_NO"].ToString();
					this.mDividentBank.AccountType =  	oReader["BANK_ACCT_TYPE"].ToString();
					this.mDividentBank.Name =		oReader["BANK_NAME"].ToString();
					this.mDividentBank.MICR =		oReader["BANK_MICR"].ToString();
					this.mDividentBank.Address1 =	oReader["BANK_ADDRESS_1"].ToString();
					this.mDividentBank.Address2 =	oReader["BANK_ADDRESS_2"].ToString();
					this.mDividentBank.Address3 = 	oReader["BANK_ADDRESS_3"].ToString();
					this.mDividentBank.Address4 = 	oReader["BANK_ADDRESS_4"].ToString();
					this.mDividentBank.PIN = 		oReader["BANK_ADDRESS_PIN"].ToString();
                    this.mDividentBank.GSTIN = oReader["FIRST_HOLDER_GSTIN_NO"].ToString();
					//ADDED BY RAGHUNATH : TO GET NATURE_OF_BUSINESS AND FINANACIAL STATUS
					this.mDividentBank.NatureOfBusiness = oReader["NATURE_OF_BUSINESS"].ToString();
					this.mDividentBank.FinancialStatus  = oReader["FINANCIAL_STATUS"].ToString();
					//END.
					this.mIPVPerformed				= oReader["IPV_PERFORMED"].ToString();
					this.IPVType					= oReader["IPV_TYPE"].ToString();
					//SI Indicator Exec date
					if (oReader["SI_EXECUTION_DATE"] != System.DBNull.Value)
					{
						this.mSIExecDate=DateTime.Parse(oReader["SI_EXECUTION_DATE"].ToString(),format);
					}
					else
					{
						this.mSIExecDate=DateTime.MinValue;
					}
					if (oReader["AUTO_PLEDGE_SI_FLAG"].ToString().CompareTo("Y")==0)
					{
						this.StandingInstructionPledge =	true ;
					}
					else  
					{
						this.StandingInstructionPledge =	false ;
					}
					
					this.mRBIReferenceNumber =  	oReader["RBI_REF_NO"].ToString();
					this.mSebiRegNumber  = 			oReader["SEBI_REG_NO"].ToString();
					if (oReader["RBI_APPROVAL_DATE"] != System.DBNull.Value)  
						this.mRBIApprovalDate = DateTime.Parse(oReader["RBI_APPROVAL_DATE"].ToString(),format);
					else this.mRBIApprovalDate = DateTime.MinValue;    
					//	oReader["SEBI_REG_NO"].ToString();
					this.mTaxDeductStatus =	oReader["TAX_DEDUCT_STATUS"].ToString();
                    this.mForeignAddress.CState
                        = oReader["FOREIGN_ADDRESS_STATE"].ToString();
                    this.mForeignAddress.Address1 
						=  oReader["FOREIGN_ADDRESS_1"].ToString();
					this.mForeignAddress.Address2 =	
						oReader["FOREIGN_ADDRESS_2"].ToString();
					this.mForeignAddress.Address3 =  
						oReader["FOREIGN_ADDRESS_3"].ToString();
					this.mForeignAddress.Address4 = 
						oReader["FOREIGN_ADDRESS_4"].ToString();
					this.mForeignAddress.Country = Convert.ToString(oReader["FOREIGN_COUNTRY"]);
                    this.mForeignAddress.State = Convert.ToString(oReader["FOREIGN_STATE"]);
					this.mForeignAddress.ZIP =
						oReader["FOREIGN_PIN"].ToString();
					this.mForeignAddress.Phone =
						oReader["FOREIGN_PHONE"].ToString();
					this.mForeignAddress.FAX =
						oReader["FOREIGN_FAX"].ToString();

					this.mChargesBank.AccountNumber =  	oReader["CHARGE_BANK_ACCT_NO"].ToString();
					this.mChargesBank.AccountType = 	oReader["CHARGE_BANK_ACCT_TYPE"].ToString();
					this.mChargesBank.BankCode = 	oReader["CHARGE_BANK_CODE"].ToString();					
					this.mChargesBank.AccountType = oReader["CHARGE_BANK_ACCT_TYPE"].ToString() ;

					//start
					this.mFirstHolderPanFlag = oReader["FIRST_HOLDER_PAN_FLAG"].ToString();
					this.mSecondHolderPanFlag= oReader["SECOND_HOLDER_PAN_FLAG"].ToString();
					this.mThirdNomineePanFlag= oReader["THIRD_HOLDER_PAN_FLAG"].ToString();
					//end
					this.Poa_flag=oReader["POA_FLAG"].ToString() ;

					//PMLA Details
					this.mPMLAStaffAccount = oReader["PMLA_IS_STAFF"].ToString();
					this.mPMLAHouseAccount = oReader["PMLA_IS_HOUSE_ACCT"].ToString();
					this.mPMLAAcctWithSuspBackground = oReader["PMLA_IS_SUSP_BACKGROUND"].ToString();
					this.mPMLACircularTradingAccts = oReader["PMLA_IS_CIRCULAR_TRADING"].ToString();
					this.mPMLAEstabishedBussEntitiesAccts = oReader["PMLA_IS_SIMILAR_CLOSE_NAME"].ToString();
					this.mPMLAClientWithSpecialCategory	 =Convert.ToString(oReader["PMLA_IS_SPECIAL_CATEGORY"]);
					this.mPMLAOtherAccts = oReader["PMLA_IS_OTHER"].ToString();
					this.mPMLARemarks = oReader["PMLA_REMARKS"].ToString();

					this.RiskCategory = Convert.ToString(oReader["RISK_CATEGORY"]);
					
					this.DISIssuanceFlag = Convert.ToString(oReader["DIS_ISSUANCE_FLAG"]);
					this.FATCADetails = Convert.ToString(oReader["FATCA_DETAILS"]);
					//this.FATCACountry = Convert.ToString(oReader["FATCA_COUNTRY"]);
					//this.FATCAPlace = Convert.ToString(oReader["FATCA_PLACE"]);

                    this.FATCATINNO = Convert.ToString(oReader["FATCA_TIN"]);
                    this.FATCATINCountry = Convert.ToString(oReader["FATCA_TIN_COUNTRY"]);
                    this.FATCATINTYPE = Convert.ToString(oReader["FATCA_TIN_TYPE"]);
                    this.KYCRefNo = Convert.ToString(oReader["FIRST_HOLDER_KYC_REF_NO"]);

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
					if (oReader["IS_ESTATEMENT"]!=System.DBNull.Value)
						this.Estatment = oReader["IS_ESTATEMENT"].ToString();

					if(this.DPMVersion == "12.0" )
					{
						if (oReader["FIRST_HOLDER_AUTH_FLAG"]!=System.DBNull.Value)			
							this.FirstHolderAuthFlag = oReader["FIRST_HOLDER_AUTH_FLAG"].ToString();

						if (oReader["SECOND_HOLDER_AUTH_FLAG"]!=System.DBNull.Value)			
							this.SecondHolderAuthFlag = oReader["SECOND_HOLDER_AUTH_FLAG"].ToString();

						if (oReader["THIRD_HOLDER_AUTH_FLAG"]!=System.DBNull.Value)			
							this.ThirdHolderAuthFlag = oReader["THIRD_HOLDER_AUTH_FLAG"].ToString();

						if (oReader["COMMODITY_FLAG"]!=System.DBNull.Value)			
							this.CommodityFlag = oReader["COMMODITY_FLAG"].ToString();

						if (oReader["IFSC"]!=System.DBNull.Value)			
							this.IFSC = oReader["IFSC"].ToString();
					
						if (oReader["FRANCHISE_CODE"]!=System.DBNull.Value)			
							this.FranchiseCode = oReader["FRANCHISE_CODE"].ToString();
					}

					if (oReader["BSDA_FLAG"]!=System.DBNull.Value)
						this.BSDA = (oReader["BSDA_FLAG"].ToString() == "Y") ? "Y" : "N";
					
					if (oReader["RGESS_FLAG"]!=System.DBNull.Value)
						this.RGESS = (oReader["RGESS_FLAG"].ToString() == "Y") ? "Y" : "N";
                    //17-10-16
                    if (oReader["CUSTODIAL_CLIENT_FLAG"] != System.DBNull.Value)
                        this.CCF = (oReader["CUSTODIAL_CLIENT_FLAG"].ToString() == "Y") ? "Y" : "N";
					
					if (oReader["FIRST_NO_DOWNLOAD_EMAIL_TO_RTA"]!=System.DBNull.Value)
						this.FirstEmailRTA = (oReader["FIRST_NO_DOWNLOAD_EMAIL_TO_RTA"].ToString() == "Y") ? "Y" : "N";
					
					if (oReader["FIRST_HOLDER_AADHAAR"]!=System.DBNull.Value)
						this.AadharIdFirstHolder = oReader["FIRST_HOLDER_AADHAAR"].ToString();

						this.AlternateEmailId = oReader["ALTERNATE_EMAIL_ID"].ToString();
						this.FirstHolderRelCodeForEmail= oReader["FIRST_HOLDER_REL_CODE_FOR_EMAIL"].ToString();
						this.FirstHolderRelCodeForMobileno= oReader["FIRST_HOLDER_REL_CODE_FOR_MOBILE_NO"].ToString();
						this.FirstHolderRelFlagForEmail= oReader["FIRST_HOLDER_REL_FLAG_FOR_EMAIL"].ToString();
						this.FirstHolderRelFlagForMobileno= oReader["FIRST_HOLDER_REL_FLAG_FOR_MOBILE_NO"].ToString();
						this.FirstHolderRelNameforEmail= oReader["FIRST_HOLDER_REL_NAME_FOR_EMAIL"].ToString();
						this.FirstHolderRelNameforMobileno= oReader["FIRST_HOLDER_REL_NAME_FOR_MOBILE_NO"].ToString();
						this.FirstHolderRelPanforEmail= oReader["FIRST_HOLDER_REL_PAN_FOR_EMAIL"].ToString();
						this.FirstHolderRelPanforMobileno= oReader["FIRST_HOLDER_REL_PAN_FOR_MOBILE_NO"].ToString();
				}
				oComm3.Dispose();
				oReader.Close();
				oReader = null;
			}
			catch (Exception ex)
			{
				this.mLastError.Message = "In LoadDetails,Loading from BO_CLIENT_MASTER_OTHER_DETAILS:" + ex.Message +","+ Global.GetErrorMsg("ERR00050.3"); 
				this.mLastError.Details = ex ;  
				oComm3.Dispose();
				oReader.Close();
				return(false );
			}
			# endregion 

			#region load from CHARGES_BANK_DETAILS 
			/// charges bank details 
			SqlCommand oCommChrgsBnk = new SqlCommand();					
			try 
			{
				string chrgsBnkQuery = "";
				chrgsBnkQuery = "SELECT "
					+"A.BANK_CODE,"
					+"BRANCH_CODE,"
					+"BANK_NAME,"
					+"BRANCH_NAME,"
					+"ADDRESS1,"
					+"ADDRESS2,"
					+"ADDRESS3,"
					+"PIN,"
					+"MICR FROM BANK_BRANCH_MASTER A "
					+" JOIN BANK_MASTER B ON A.BANK_CODE = B.BANK_CODE "										
					+" WHERE BRANCH_CODE  = '" + this.mChargesBank.BankCode  +"'";				
				oCommChrgsBnk.CommandText =  chrgsBnkQuery;
				
				oCommChrgsBnk.Connection = this.mConn ;				
				oReader = oCommChrgsBnk.ExecuteReader();					

				while (oReader.Read())
				{						
					this.mChargesBank.BankCode = oReader["BRANCH_CODE"].ToString() ;
					this.mChargesBank.Name  = oReader["BANK_NAME"].ToString() ;
					this.mChargesBank.Branch = oReader["BRANCH_NAME"].ToString() ;
					this.mChargesBank.Address1 = oReader["ADDRESS1"].ToString() ;
					this.mChargesBank.Address2 = oReader["ADDRESS2"].ToString() ;
					this.mChargesBank.Address3 = oReader["ADDRESS3"].ToString() ;					
					this.mChargesBank.PIN =	oReader["PIN"].ToString() ;
					this.mChargesBank.MICR = oReader["MICR"].ToString() ;
				}

				oReader.Close ();
				oCommChrgsBnk.Dispose();
			}			
			catch (Exception ex)
			{
				this.mLastError.Message = "In LoadDetails,Loading from CHARGES_BANK_DETAILS:" + ex.Message +"," + Global.GetErrorMsg("ERR00050.3");
				this.mLastError.Details = ex ; 
				return(false );
			}
			#endregion 

			# region load from SIGNATORY_DETAILS 
			// signatory details 			
			SqlCommand oCommSignatories  = new SqlCommand();				
			try 
			{
				string strSignatoryDetails = "";
				strSignatoryDetails = "SELECT "							
					+"CLIENT_ID,"
					+"SIGNATORY_NO,"
					+"SIGNATORY_INDICATOR,"								
					+"SIGNATORY_NAME,"
					+"REFERENCE,"
					+"SIGNATORY_ID"
					+" FROM SIGNATORY_DETAILS WHERE ACCT_ID = '" + this.AcctID + "' AND SIGNATORY_INDICATOR IN(11,12,13)  and SIGNATORY_ACTIVE_INACTIVE_FALG != 'D' ";
					
				oCommSignatories.CommandText = strSignatoryDetails ;
				oCommSignatories.Connection = this.mConnNSDL ;
				oReader = oCommSignatories.ExecuteReader();			

				while (oReader.Read() )
				{
					Signatory oSignatory = new Signatory(); 
					if ( oReader["CLIENT_ID"].ToString().CompareTo("")!=0 )
					{
						oSignatory.ClientID =  System.Int32.Parse(oReader["CLIENT_ID"].ToString() ); 
					}		
					if (oReader["SIGNATORY_NO"]!=System.DBNull.Value)						
						oSignatory.Number  =   System.Int32.Parse(oReader["SIGNATORY_NO"].ToString() );						
					if (oReader["SIGNATORY_INDICATOR"]!=System.DBNull.Value)	
						oSignatory.Indicator = System.Int32.Parse(oReader["SIGNATORY_INDICATOR"].ToString() );
					oSignatory.Name =     oReader["SIGNATORY_NAME"].ToString();
					oSignatory.Reference =  oReader["REFERENCE"].ToString();

					if(oReader["SIGNATORY_ID"] != System.DBNull.Value)  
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
				this.mLastError.Message = "In LoadDetails,Loading from SIGNATORY_DETAILS:" + ex.Message +"," + Global.GetErrorMsg("ERR00050.3"); 
				this.mLastError.Details  = ex ;
				return(false );

			}
			#endregion 

			# region load from NSDL_POA_CLIENT_MAPPING 
			// POA details 			
			if(this.DPMVersion == "12.0" )
			{
				SqlCommand oCommPOAs  = new SqlCommand();				
				try 
				{
					string strPOADetails = "";
					strPOADetails = "SELECT "							
						+"MAPPING_ID,"						
						+"POA_ID,"
						+"CLIENT_ID,"
						+"POA_CREATION_DATE,"
						+"POA_DEACTIVATION_DATE,"
						+"HOLDER_INDICATOR,"
						+"MAPPING_STATUS,"
						+"POA_TYPE,"
						+"CREATION_MODIFICATION,"
						+"REMARKS,"
						+"BO_STATUS,"
						+"ENTRY_BY,"
						+"ENTRY_ON,"
						+"AUTH_BY,"
						+"AUTH_ON,"
						+"LAST_MODIFIED_BY,"
						+"LAST_MODIFIED_ON,"
						+"REJECTION_CODE,"
						+"INSTRUCTION_NO,"
						+"REJ_REASON_CODE,"
						+"ACCT_ID"
						+" FROM NSDL_POA_CLIENT_MAPPING WHERE ACCT_ID = '" + this.AcctID + "'";
					
					oCommPOAs.CommandText = strPOADetails ;
					oCommPOAs.Connection = this.mConnNSDL ;
					oReader = oCommPOAs.ExecuteReader();			

					while (oReader.Read())
					{
						//Signatory oSignatory = new Signatory();
						POA oPOA = new POA();
						if (oReader["CLIENT_ID"]!=System.DBNull.Value)	
						{
							oPOA.ClientID =  System.Int32.Parse(oReader["CLIENT_ID"].ToString() ); 
						}
						oPOA.AcctId = System.Int32.Parse(oReader["ACCT_ID"].ToString() ); 
					
						if(oReader["POA_CREATION_DATE"] != System.DBNull.Value)
							oPOA.CreationDate = DateTime.Parse(oReader["POA_CREATION_DATE"].ToString(),format);
						else
							oPOA.CreationDate = DateTime.MinValue;

						if(oReader["POA_DEACTIVATION_DATE"] != System.DBNull.Value)
							oPOA.DeactivationDate = DateTime.Parse(oReader["POA_DEACTIVATION_DATE"].ToString(),format);
						else
							oPOA.DeactivationDate = DateTime.MinValue;

						oPOA.HolderIndicator = System.Int32.Parse(oReader["HOLDER_INDICATOR"].ToString());
						oPOA.POAID = System.Int32.Parse(oReader["POA_ID"].ToString());
						oPOA.POAType = oReader["POA_TYPE"].ToString();
						if(oReader["REMARKS"] != System.DBNull.Value) 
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
					this.mLastError.Message  = "In LoadDetails,Loading from NSDL_POA_CLIENT_MAPPING:" + ex.Message +","+ Global.GetErrorMsg("ERR00050.3"); 
					this.mLastError.Details =  ex;
					return(false );

				}
			}
			#endregion

			#region load from PAYMENT_DETAILS 

			//payment details 
			SqlCommand oCommPaymentDetails  = new SqlCommand();				
			string strPaymentDetails = "";
			try 
			{
				strPaymentDetails = "SELECT "
					+" ACCT_ID ,"
					+"MEMBERSHIP_FEES,"
					+"MEMBER_RECEIPT_NUMBER,"
					+"DEPOSIT_AMOUNT,"
					+"DEPOSIT_RECEIPT_NUMBER,"
					+"CASH_CHEQUE_FLAG,"
					+"CASH_VALUE,"
					+"CHEQUE_NUMBER,"
					+"CHEQUE_VALUE,"
					+"BANK_NAME FROM ACCT_PAY_DETAILS "
					+"WHERE ACCT_ID = '"+ this.mAcctID +"'";
					
				oCommPaymentDetails.CommandText =  strPaymentDetails;
				oCommPaymentDetails.Connection = this.mConnNSDL ;
				oReader = oCommPaymentDetails.ExecuteReader();				
				while(oReader.Read())
				{
					///this.oPaymentDetails.MembershipFees = 	System.Double.Parse(oReader["MEMBERSHIP_FEES"].ToString());
					///this.oPaymentDetails.ReceiptNumber = 	oReader["MEMBER_RECEIPT_NUMBER"].ToString();
					///this.oPaymentDetails.DepositAmount = 	System.Double.Parse(oReader["DEPOSIT_AMOUNT"].ToString());
					///this.oPaymentDetails.DepositReceiptNumber = 	oReader["DEPOSIT_RECEIPT_NUMBER"].ToString();										
					///this.oPaymentDetails.CashAmount =	System.Double.Parse(oReader["CASH_VALUE"].ToString());
					///this.oPaymentDetails.ChequeNumber =	oReader["CHEQUE_NUMBER"].ToString ();
					///this.oPaymentDetails.ChequeAmount  =	System.Double.Parse(oReader["CHEQUE_VALUE"].ToString());
					///this.oPaymentDetails.BankName = 	oReader["BANK_NAME"].ToString ();					
					///this.oPaymentDetails.PaymentMode = 	oReader["CASH_CHEQUE_FLAG"].ToString().ToCharArray()[0];
					this.oPaymentDetails.MembershipFees = 	System.Double.Parse(oReader["MEMBERSHIP_FEES"].ToString());
					this.oPaymentDetails.ReceiptNumber = 	oReader["MEMBER_RECEIPT_NUMBER"].ToString();

					if(oReader["DEPOSIT_AMOUNT"].ToString()== DBNull.Value.ToString())
						this.oPaymentDetails.DepositAmount = -1;
					else
						this.oPaymentDetails.DepositAmount = 	System.Double.Parse(oReader["DEPOSIT_AMOUNT"].ToString());

					this.oPaymentDetails.DepositReceiptNumber = 	oReader["DEPOSIT_RECEIPT_NUMBER"].ToString();										
					if (oReader["CASH_VALUE"].ToString()== DBNull.Value.ToString())
						this.oPaymentDetails.CashAmount = -1;
					else
						this.oPaymentDetails.CashAmount =	System.Double.Parse(oReader["CASH_VALUE"].ToString());

					this.oPaymentDetails.ChequeNumber =	oReader["CHEQUE_NUMBER"].ToString ();
					if (oReader["CHEQUE_VALUE"].ToString()== DBNull.Value.ToString())
						this.oPaymentDetails.ChequeAmount  =	-1 ;
					else
						this.oPaymentDetails.ChequeAmount = System.Double.Parse(oReader["CHEQUE_VALUE"].ToString());

					this.oPaymentDetails.ChequeNumber =	oReader["CHEQUE_NUMBER"].ToString ();
					this.oPaymentDetails.BankName = 	oReader["BANK_NAME"].ToString ();					
					this.oPaymentDetails.PaymentMode = 	oReader["CASH_CHEQUE_FLAG"].ToString().ToCharArray()[0];
				}
				oCommPaymentDetails.Dispose(); 
				oReader.Close(); 
			}
			catch (Exception ex)
			{			
				this.mLastError.Message = "In LoadDetails,Loading from ACCT_PAY_DETAILS:" + ex.Message +","+ Global.GetErrorMsg("ERR00050.3") ; 
				this.mLastError.Details = ex ; 
				return(false );							
			}				
			#endregion     

			#region load from DPCLIENT_CBSCUSTOMERID_MAP
			SqlCommand oCommMap  = new SqlCommand();				
			try 
			{
				oCommMap.CommandText = "SELECT * FROM DPCLIENT_CBSCUSTOMERID_MAP WHERE ACCT_ID = '" + this.AcctID + "'";
				oCommMap.Connection = this.mConnNSDL ;
				oReader = oCommMap.ExecuteReader();			

				if(oReader.Read())
				{
					if (oReader["FIRST_HOLDER_CUSTID"]!=System.DBNull.Value)
						this.CustIdFirstHolder = oReader["FIRST_HOLDER_CUSTID"].ToString();

					if (oReader["SECOND_HOLDER_CUSTID"]!=System.DBNull.Value)
						this.CustIdSecondHolder = oReader["SECOND_HOLDER_CUSTID"].ToString();

					if (oReader["THIRD_HOLDER_CUSTID"]!=System.DBNull.Value)
						this.CustIdThirdHolder = oReader["THIRD_HOLDER_CUSTID"].ToString();	
				}	
				oCommMap.Dispose();
				oReader.Close(); 
			}
			catch (Exception ex)
			{
				this.mLastError.Message  = "In LoadDetailsNew,Loading from TMP_SIGNATORY_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3"); 
				this.mLastError.Details =  ex;
				return(false );

			}
			#endregion

			return (true);
		}

		public string GetXML()
		{
	
			string responseXML = "";
			responseXML  = "<ACCOUNT>";
			responseXML += "<ACCT_TYPE>" + this.mAccntType +"</ACCT_TYPE>" ;
			responseXML += "<ACCOUNT_GROUP>"  + this.mAccountGroup + "</ACCOUNT_GROUP>"  ;
			responseXML += "<ACCT_ID>"  + this.mAcctID +"</ACCT_ID>" ;
			responseXML += "<ACCT_OPENING_DATE>"  + this.mAcctOpeningDate +"</ACCT_OPENING_DATE>" ;
			responseXML += "<ACCT_SUBTYPE >"  + this.mAcctSubType +"</ACCT_SUBTYPE>" ;
			responseXML += "<ARN>"  + this.mARN +"</ARN>" ;
			responseXML += "<BILL_SCHEME>"  + this.mBillScheme +"</BILL_SCHEME>" ;
			responseXML += "<BRANCH>"  + this.mBranch +"</BRANCH>" ;
	
			responseXML += "<CLIENTID>"  + this.mClientID +"</CLIENTID>" ;
			responseXML += "<CONTACT_PERSON>"  + this.mContactPerson +"</CONTACT_PERSON>" ;				
			responseXML += "<FAX_INDEMNITY>"  + this.mFaxIndemnity +"</FAX_INDEMNITY>" ;			
			responseXML += "<INTRODUCER>"  + this.mIntroducerRefID +"</INTRODUCER>" ;
			responseXML += "<ITPA>"  + this.mITPANumber +"</ITPA>" ;	
			responseXML += "<NAME>"  + SecurityElement.Escape(this.mName)  +"</NAME>" ;
			responseXML += "<NOMINEE_GUARDIAN_INDICATOR>"  + this.mNomineeGuardianIndicator +"</NOMINEE_GUARDIAN_INDICATOR>" ;			
			responseXML += "<RBI_APPRVL_DT>"  + this.mRBIApprovalDate +"</RBI_APPRVL_DT>" ;
			responseXML += "<RBI_REF_NUMBER>"  + this.mRBIReferenceNumber +"</RBI_REF_NUMBER>" ;
			responseXML += "<REL_ID>"  + this.mRelId +"</REL_ID>" ;	
			responseXML += "<SHORT_NAME>"  + SecurityElement.Escape(this.mShortName)  +"</SHORT_NAME>" ;	
			responseXML += "<STANDING_INS_INDICATOR >"  + this.mStandingInstructionIndicator +"</STANDING_INS_INDICATOR>" ;
			responseXML += "<STMT_FREQUENCY>"  + this.mStatementFrequiency +"</STMT_FREQUENCY>" ;
			responseXML += "<STATUS_CODE>"  + this.mStatusCode +"</STATUS_CODE>" ;
			responseXML += "<TAX_DEDUCT_STAT>"  + this.mTaxDeductStatus +"</TAX_DEDUCT_STAT>" ;	
			responseXML += "<TRANSACTION_STATUS>"  + this.mTransactionStatusCode +"</TRANSACTION_STATUS>" ; 
			responseXML += "<SECOND_HOLDER >"  + this.mSecondHolder.getXML()  +"</SECOND_HOLDER>" ;
			responseXML += "<THIRD_HOLDER>"  + this.mThirdHolder.getXML()  +"</THIRD_HOLDER>" ;
			responseXML += "<CADDRESS>"  + this.mCorrespondanceAddress.getXML() +"</CADDRESS>" ;
			responseXML += "<CBANK>"  + this.mChargesBank.getXML()  +"</CBANK>" ;
			responseXML += "<DBANK>"  + this.mDividentBank.getXML()  +"</DBANK>" ;
			responseXML += "<PAYMENT_DETAILS>"  + this.mPaymentDetails.getXML()  +"</PAYMENT_DETAILS>" ;				
			responseXML += "<FADDRESS>"  + this.mForeignAddress.getXML()  +"</FADDRESS>" ;
			responseXML += "<LADDRESS>"  + this.mLocalAddress.getXML()  +"</LADDRESS>" ;		
			responseXML += "<SIGNATORIES>" ; 
			foreach(Signatory oSignatory in this.mSignatories) 
			{
				responseXML += "<SIGNATORY>"  + oSignatory.getXML() +"</SIGNATORY>" ;	
			}
			responseXML += "</SIGNATORIES>" ;
			responseXML += "</ACCOUNT>";	
			return (responseXML); 	
		}

		public bool SetStatus(int Status) 
		{
			string statusUpdate  = "" ;
			statusUpdate  =  "UPDATE TMP_BO_CLIENT_MASTER SET STATUS_CODE = "+ Status  +" WHERE ACCT_ID = '" + this.mAcctID + "'" ;
			try 
			{
				SqlCommand oComm = new SqlCommand ();
				oComm.Connection = this.mConnNSDL ;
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
				}
				catch{}
				this.mLastError.Message = "In SetStatus: "+ Global.GetErrorMsg("ERR00050.2") ;  
				this.mLastError.Details = ex ; 
				return (false);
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
                            XMLVar += "<" + Param[0].Trim() + " nillable='true' >" + ((Param[1].Trim() == "" || Param[1].Trim().ToUpper() == "NULL" ) ? null : Param[1].Trim()) + "</" + Param[0].Trim() + ">";
                        }
                    }
                }
                XMLVar += "</REQUEST></ACCOPEN>";
                return XMLVar;
            }
            catch (Exception ex) { return ex.Message; }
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
                Param = AR[i].ToString().Replace(@"""", "").Replace("'", "").Replace("[", "").Replace("]", "").Replace(@"\", "").Split('=');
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

        public bool AccOpenValidateData(string InputXMLBoClientMaster, string InputXMLBoClientMasterOtherDtl, string InputXMLAcctCorrespondanceDetails, string InputXMLAcctPayDetails, string InputXMLNomineeDetails, string InputXMLSignatoryDetails, string InputXMLPOADetails, string InputXMLCopercenerDetails, string InputXMLDpclientCbsCustomerIdMapDetails, string InputXMLDocumentInwardRegister, string InputXMLDocumentInwardStatusChangeHistory, ref string retMessage, ref string NewAcctId)
        {
            string retValue = "";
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
                    oCommandp.Transaction = this.Transaction;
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

                /*
                oCommandp.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar) { Value = OP_ID.ToUpper() });
                oCommandp.Parameters.Add(new SqlParameter("@Bcmst_XML", SqlDbType.Xml) { Value = new SqlXml(new XmlTextReader(XMLBoClientMaster.InnerXml, XmlNodeType.Document, null)) });
                oCommandp.Parameters.Add(new SqlParameter("@BCOD_XML", SqlDbType.Xml) { Value = new SqlXml(new XmlTextReader(BoClientMasterOtherDtl.InnerXml, XmlNodeType.Document, null)) });
                oCommandp.Parameters.Add(new SqlParameter("@ACD_XML", SqlDbType.Xml) { Value = new SqlXml(new XmlTextReader(AcctCorrespondanceDetails.InnerXml, XmlNodeType.Document, null)) });
                oCommandp.Parameters.Add(new SqlParameter("@ACPD_XML", SqlDbType.Xml) { Value = new SqlXml(new XmlTextReader(AcctPayDetails.InnerXml, XmlNodeType.Document, null)) });
                oCommandp.Parameters.Add(new SqlParameter("@TNR_xml", SqlDbType.Xml) { Value = new SqlXml(new XmlTextReader(NomineeDetails.InnerXml, XmlNodeType.Document, null)) });
                oCommandp.Parameters.Add(new SqlParameter("@TSD_XML", SqlDbType.Xml) { Value = new SqlXml(new XmlTextReader(SignatoryDetails.InnerXml, XmlNodeType.Document, null)) });
                oCommandp.Parameters.Add(new SqlParameter("@TNPCM_XML", SqlDbType.Xml) { Value = new SqlXml(new XmlTextReader(POADetails.InnerXml, XmlNodeType.Document, null)) });
                oCommandp.Parameters.Add(new SqlParameter("@TCD_XML", SqlDbType.Xml) { Value = new SqlXml(new XmlTextReader(CopercenerDetails.InnerXml, XmlNodeType.Document, null)) });
                oCommandp.Parameters.Add(new SqlParameter("@DPCMAP_XML", SqlDbType.Xml) { Value = new SqlXml(new XmlTextReader(DpclientCbsCustomerIdMapDetails.InnerXml, XmlNodeType.Document, null)) });
                oCommandp.Parameters.Add(new SqlParameter("@DIR_XML", SqlDbType.Xml) { Value = new SqlXml(new XmlTextReader(DocumentInwardRegister.InnerXml, XmlNodeType.Document, null)) });
                oCommandp.Parameters.Add(new SqlParameter("@DISCH_XML", SqlDbType.Xml) { Value = new SqlXml(new XmlTextReader(DocumentInwardStatusChangeHistory.InnerXml, XmlNodeType.Document, null)) });
                */


                oCommandp.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar)).Value = OP_ID.ToUpper();
                /*oCommandp.Parameters.Add(new SqlParameter("@Bcmst_XML", SqlDbType.VarChar)).Value = new XmlTextReader(XMLBoClientMaster.InnerXml, XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@BCOD_XML", SqlDbType.VarChar)).Value = new XmlTextReader(BoClientMasterOtherDtl.InnerXml, XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@ACD_XML", SqlDbType.VarChar)).Value = new XmlTextReader(AcctCorrespondanceDetails.InnerXml, XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@ACPD_XML", SqlDbType.VarChar)).Value = new XmlTextReader(AcctPayDetails.InnerXml, XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@TNR_xml", SqlDbType.VarChar)).Value = new XmlTextReader(NomineeDetails.InnerXml, XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@TSD_XML", SqlDbType.VarChar)).Value = new XmlTextReader(SignatoryDetails.InnerXml, XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@TNPCM_XML", SqlDbType.VarChar)).Value = new XmlTextReader(POADetails.InnerXml, XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@TCD_XML", SqlDbType.VarChar)).Value = new XmlTextReader(CopercenerDetails.InnerXml, XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@DPCMAP_XML", SqlDbType.VarChar)).Value = new XmlTextReader(DpclientCbsCustomerIdMapDetails.InnerXml, XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@DIR_XML", SqlDbType.VarChar)).Value = new XmlTextReader(DocumentInwardRegister.InnerXml, XmlNodeType.Document, null);
                oCommandp.Parameters.Add(new SqlParameter("@DISCH_XML", SqlDbType.VarChar)).Value = new XmlTextReader(DocumentInwardStatusChangeHistory.InnerXml, XmlNodeType.Document, null);*/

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

                if (retValue.Trim().ToUpper().ToString() == "TRUE")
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
                        this.mAccntType = System.Int32.Parse(oReader["BENEFICIARY_TYPE_CODE"].ToString());
                    if (oReader["BENEFICIARY_SUBTYPE_CODE"] != System.DBNull.Value)
                        this.mAcctSubType = System.Int32.Parse(oReader["BENEFICIARY_SUBTYPE_CODE"].ToString());

                    if (oReader["BENEFICIARY_CATEGORY_CODE"] != System.DBNull.Value)
                        this.mCategory = System.Int32.Parse(oReader["BENEFICIARY_CATEGORY_CODE"].ToString());

                    //				this.mOccupation = 	oReader["OCCUPATION_CODE"].ToString();
                    //oReader["BP_ID"]
                    //				if(oReader["DOB"] != System.DBNull.Value )   
                    //					this.mDOB  = (DateTime)oReader["DOB"];
                    //				else this.mDOB = DateTime.MinValue; 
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
                    this.mBillScheme = oReader["BILL_RATE_CODE"].ToString().Trim();
                    this.mStatementFrequiency = oReader["STATEMENT_FREQ_CODE"].ToString();
                    if (oReader["INTRODUCER_CLIENT_ID"] != System.DBNull.Value)
                        this.mIntroducerRefID = System.Int32.Parse(oReader["INTRODUCER_CLIENT_ID"].ToString());
                    else
                        this.mIntroducerRefID = -1;

                    if (oReader["FAX_INDEMNITY"].ToString().CompareTo("Y") == 0)
                    {
                        this.mFaxIndemnity = true;
                    }
                    else
                    {
                        this.mFaxIndemnity = false;
                    }
                    this.mARN = oReader["APP_REF_NO"].ToString();

                    this.mEntryBy = oReader["ENTRY_BY"].ToString();
                    this.mAUTHORISED_BY = oReader["AUTHORISED_BY"].ToString();
                    this.mAUTHORISED_BY2 = oReader["AUTHORISED_BY2"].ToString();

                    int documentRecieved = 0;
                    foreach (ListItem document in this.mDocumentRecieved)
                    {
                        documentRecieved = documentRecieved + System.Int32.Parse(document.Value.ToString());
                    }
                    if (oReader["DOC_RCVD"] != System.DBNull.Value)
                    {
                        tempDocRecievedCode = System.Int32.Parse(oReader["DOC_RCVD"].ToString());
                    }
                    else
                    {
                        tempDocRecievedCode = 0;
                    }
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
                    //				this.mFHName =   oReader["FIRST_HOLDER_FATHER_NAME"].ToString() ;
                    this.mLocalAddress.LState = oReader["FIRST_HOLDER_STATE"].ToString();
                    this.mLocalAddress.Address1 = oReader["FIRST_HOLDER_ADDRESS_1"].ToString();
                    this.mLocalAddress.Address2 = oReader["FIRST_HOLDER_ADDRESS_2"].ToString();
                    this.mLocalAddress.Address3 = oReader["FIRST_HOLDER_ADDRESS_3"].ToString();
                    this.mLocalAddress.Address4 = oReader["FIRST_HOLDER_ADDRESS_4"].ToString();
                    this.mLocalAddress.Country = Convert.ToString(oReader["FIRST_HOLDER_COUNTRY"]);
                    this.mLocalAddress.FAX = oReader["FIRST_HOLDER_FAX"].ToString();
                    this.mLocalAddress.Phone = oReader["FIRST_HOLDER_PHONE"].ToString();
                    this.mLocalAddress.ZIP = oReader["FIRST_HOLDER_PIN"].ToString();
                    this.mITPANumber = oReader["FIRST_HOLDER_PAN"].ToString();
                    this.MAPINId = oReader["FIRST_HOLDER_MAPIN"].ToString();
                    this.MobileNo = oReader["FIRST_HOLDER_MOBILENO"].ToString();
                    this.SMSFlag = oReader["FIRST_HOLDER_SMS_FLAG"].ToString();
                    this.mNomineeGuardianIndicator = oReader["NOMINEE_GUARDIAN_INDICATOR"].ToString();
                    this.mSecondHolder.FatherHusbandName = oReader["SECOND_HOLDER_FATHER_NAME"].ToString();
                    this.mSecondHolder.HolderName = oReader["SECOND_HOLDER_NAME"].ToString();
                    this.mSecondHolder.PAN = oReader["SECOND_HOLDER_PAN"].ToString();
                    this.mThirdHolder.HolderName = oReader["THIRD_HOLDER_NAME"].ToString();
                    this.mThirdHolder.FatherHusbandName = oReader["THIRD_HOLDER_FATHER_NAME"].ToString();
                    this.mThirdHolder.PAN = oReader["THIRD_HOLDER_PAN"].ToString();
                    this.mSecondHolder.MAPINid = oReader["SECOND_HOLDER_MAPIN"].ToString();
                    this.mThirdHolder.MAPINid = oReader["THIRD_HOLDER_MAPIN"].ToString();
                    this.mAddressPrefFlag = oReader["ADDRESS_PREF_FLAG"].ToString();
                    //this.MAPINId = oReader["FIRST_HOLDER_MAPIN"].ToString();
                    //oReader["ADDRESS_PREF_FLAG"].ToString();				
                    //				this.mFirstGuardian.Name = 	oReader["NOMINEE_GUARDIAN_NAME"].ToString();
                    //				this.mFirstNominee.Name  =   	oReader["NOMINEE_GUARDIAN_NAME"].ToString();

                    //				this.mFirstGuardian.Address1  =	oReader["NOMINEE_GUARDIAN_ADDRESS_1"].ToString();
                    //				this.mFirstNominee.Address1 =	oReader["NOMINEE_GUARDIAN_ADDRESS_1"].ToString();

                    //				this.mFirstGuardian.Address2 = 	oReader["NOMINEE_GUARDIAN_ADDRESS_2"].ToString();
                    //				this.mFirstNominee.Address2 =	oReader["NOMINEE_GUARDIAN_ADDRESS_2"].ToString();

                    //				this.mFirstGuardian.Address3 =	oReader["NOMINEE_GUARDIAN_ADDRESS_3"].ToString();
                    //				this.mFirstNominee.Address4 =	oReader["NOMINEE_GUARDIAN_ADDRESS_3"].ToString();

                    //				this.mFirstGuardian.Address4 = 	oReader["NOMINEE_GUARDIAN_ADDRESS_4"].ToString();
                    //				this.mFirstNominee.Address4 =		oReader["NOMINEE_GUARDIAN_ADDRESS_4"].ToString();

                    //				this.mFirstGuardian.ZIP =  	oReader["NOMINEE_GUARDIAN_PIN"].ToString();
                    //				this.mFirstNominee.ZIP =	oReader["NOMINEE_GUARDIAN_PIN"].ToString();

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

                    this.mDividentBank.AccountNumber = oReader["BANK_ACCT_NO"].ToString();
                    this.mDividentBank.AccountType = oReader["BANK_ACCT_TYPE"].ToString();
                    this.mDividentBank.Name = oReader["BANK_NAME"].ToString();
                    this.mDividentBank.MICR = oReader["BANK_MICR"].ToString();
                    this.mDividentBank.Address1 = oReader["BANK_ADDRESS_1"].ToString();
                    this.mDividentBank.Address2 = oReader["BANK_ADDRESS_2"].ToString();
                    this.mDividentBank.Address3 = oReader["BANK_ADDRESS_3"].ToString();
                    this.mDividentBank.Address4 = oReader["BANK_ADDRESS_4"].ToString();
                    this.mDividentBank.PIN = oReader["BANK_ADDRESS_PIN"].ToString();
                    this.mDividentBank.GSTIN = oReader["FIRST_HOLDER_GSTIN_NO"].ToString();
                    //ADDED BY RAGHUNATH : TO GET NATURE_OF_BUSINESS AND FINANACIAL STATUS
                    this.mDividentBank.NatureOfBusiness = oReader["NATURE_OF_BUSINESS"].ToString();
                    this.mDividentBank.FinancialStatus = oReader["FINANCIAL_STATUS"].ToString();
                    //END.
                    this.mIPVPerformed = oReader["IPV_PERFORMED"].ToString();
                    this.IPVType = oReader["IPV_TYPE"].ToString();
                    //SI Indicator Exec date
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
                    this.mSebiRegNumber = oReader["SEBI_REG_NO"].ToString();
                    if (oReader["RBI_APPROVAL_DATE"] != System.DBNull.Value)
                        this.mRBIApprovalDate = DateTime.Parse(oReader["RBI_APPROVAL_DATE"].ToString(), format);
                    else this.mRBIApprovalDate = DateTime.MinValue;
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
                    this.mForeignAddress.Country = Convert.ToString(oReader["FOREIGN_COUNTRY"]);
                    this.mForeignAddress.State = Convert.ToString(oReader["FOREIGN_STATE"]);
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

                    //start
                    this.mFirstHolderPanFlag = oReader["FIRST_HOLDER_PAN_FLAG"].ToString();
                    this.mSecondHolderPanFlag = oReader["SECOND_HOLDER_PAN_FLAG"].ToString();
                    this.mThirdNomineePanFlag = oReader["THIRD_HOLDER_PAN_FLAG"].ToString();
                    //end
                    this.Poa_flag = oReader["POA_FLAG"].ToString();

                    //PMLA Details
                    this.mPMLAStaffAccount = oReader["PMLA_IS_STAFF"].ToString();
                    this.mPMLAHouseAccount = oReader["PMLA_IS_HOUSE_ACCT"].ToString();
                    this.mPMLAAcctWithSuspBackground = oReader["PMLA_IS_SUSP_BACKGROUND"].ToString();
                    this.mPMLACircularTradingAccts = oReader["PMLA_IS_CIRCULAR_TRADING"].ToString();
                    this.mPMLAClientWithSpecialCategory = Convert.ToString(oReader["PMLA_IS_SPECIAL_CATEGORY"]);
                    this.mPMLAEstabishedBussEntitiesAccts = oReader["PMLA_IS_SIMILAR_CLOSE_NAME"].ToString();
                    this.mPMLAOtherAccts = oReader["PMLA_IS_OTHER"].ToString();
                    this.mPMLARemarks = oReader["PMLA_REMARKS"].ToString();

                    this.RiskCategory = Convert.ToString(oReader["RISK_CATEGORY"]);

                    this.DISIssuanceFlag = Convert.ToString(oReader["DIS_ISSUANCE_FLAG"]);
                    this.FATCADetails = Convert.ToString(oReader["FATCA_DETAILS"]);
                    //this.FATCACountry = Convert.ToString(oReader["FATCA_COUNTRY"]);
                    //this.FATCAPlace = Convert.ToString(oReader["FATCA_PLACE"]);

                    this.FATCATINNO = Convert.ToString(oReader["FATCA_TIN"]);
                    this.FATCATINCountry = Convert.ToString(oReader["FATCA_TIN_COUNTRY"]);
                    this.FATCATINTYPE = Convert.ToString(oReader["FATCA_TIN_TYPE"]);
                    this.KYCRefNo = Convert.ToString(oReader["FIRST_HOLDER_KYC_REF_NO"]);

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

                    if (oReader["RGESS_FLAG"] != System.DBNull.Value)
                        this.RGESS = (oReader["RGESS_FLAG"].ToString() == "Y") ? "Y" : "N";
                    //17-10-16
                    if (oReader["CUSTODIAL_CLIENT_FLAG"] != System.DBNull.Value)
                        this.CCF = (oReader["CUSTODIAL_CLIENT_FLAG"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["FIRST_NO_DOWNLOAD_EMAIL_TO_RTA"] != System.DBNull.Value)
                        this.FirstEmailRTA = (oReader["FIRST_NO_DOWNLOAD_EMAIL_TO_RTA"].ToString() == "Y") ? "Y" : "N";

                    if (oReader["FIRST_HOLDER_AADHAAR"] != System.DBNull.Value)
                        this.AadharIdFirstHolder = oReader["FIRST_HOLDER_AADHAAR"].ToString();

                    this.AlternateEmailId = oReader["ALTERNATE_EMAIL_ID"].ToString();
                    this.FirstHolderRelCodeForEmail = oReader["FIRST_HOLDER_REL_CODE_FOR_EMAIL"].ToString();
                    this.FirstHolderRelCodeForMobileno = oReader["FIRST_HOLDER_REL_CODE_FOR_MOBILE_NO"].ToString();
                    this.FirstHolderRelFlagForEmail = oReader["FIRST_HOLDER_REL_FLAG_FOR_EMAIL"].ToString();
                    this.FirstHolderRelFlagForMobileno = oReader["FIRST_HOLDER_REL_FLAG_FOR_MOBILE_NO"].ToString();
                    this.FirstHolderRelNameforEmail = oReader["FIRST_HOLDER_REL_NAME_FOR_EMAIL"].ToString();
                    this.FirstHolderRelNameforMobileno = oReader["FIRST_HOLDER_REL_NAME_FOR_MOBILE_NO"].ToString();
                    this.FirstHolderRelPanforEmail = oReader["FIRST_HOLDER_REL_PAN_FOR_EMAIL"].ToString();
                    this.FirstHolderRelPanforMobileno = oReader["FIRST_HOLDER_REL_PAN_FOR_MOBILE_NO"].ToString();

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

                        if (oReader["CLIENT_ID"].ToString().CompareTo("") != 0)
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
                    ///this.oPaymentDetails.MembershipFees = 	System.Double.Parse(oReader["MEMBERSHIP_FEES"].ToString());
                    ///this.oPaymentDetails.ReceiptNumber = 	oReader["MEMBER_RECEIPT_NUMBER"].ToString();
                    ///this.oPaymentDetails.DepositAmount = 	System.Double.Parse(oReader["DEPOSIT_AMOUNT"].ToString());
                    ///this.oPaymentDetails.DepositReceiptNumber = 	oReader["DEPOSIT_RECEIPT_NUMBER"].ToString();										
                    ///this.oPaymentDetails.CashAmount =	System.Double.Parse(oReader["CASH_VALUE"].ToString());
                    ///this.oPaymentDetails.ChequeNumber =	oReader["CHEQUE_NUMBER"].ToString ();
                    ///this.oPaymentDetails.ChequeAmount  =	System.Double.Parse(oReader["CHEQUE_VALUE"].ToString());
                    ///this.oPaymentDetails.BankName = 	oReader["BANK_NAME"].ToString ();					
                    ///this.oPaymentDetails.PaymentMode = 	oReader["CASH_CHEQUE_FLAG"].ToString().ToCharArray()[0];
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

                    this.oPaymentDetails.ChequeNumber = oReader["CHEQUE_NUMBER"].ToString();
                    this.oPaymentDetails.BankName = oReader["BANK_NAME"].ToString();
                    this.oPaymentDetails.PaymentMode = oReader["CASH_CHEQUE_FLAG"].ToString().ToCharArray()[0];
                }
                #endregion
                #region load from Nominee register 
                if (oReader.NextResult())
                {
                    while (oReader.Read())
                    {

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
                //this.mDocumentRecieved = this.DocsIntToArrayList(tempDocRecievedCode);
                //this.mSpecialAccts = this.SpecialAcctsIntToArrayList(tempSplAcctCode);
            }
            catch (Exception ex)
            {
                this.mLastError.Message = "In LoadDetailsNew,Loading from TMP_SIGNATORY_DETAILS: " + ex.Message + Global.GetErrorMsg("ERR00050.3");
                this.mLastError.Details = ex;
                return (false);
            }

            return (true);
        }
        #endregion
		#endregion 
	}
}

