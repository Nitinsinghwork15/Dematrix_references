using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Collections.Specialized ; 
using System.Data.SqlClient ;
using System.Data ;
using System.Web.UI.HtmlControls ; 
using System.Web.UI.WebControls ; 
using System.Xml;
   
namespace eDPBOS.NSDL   
{
	/// <summary>
	/// Summary description for CMAccount.
	/// </summary>
	public class CMAccount :  eDPBOS.NSDL.eDPBOSClient 
	{ 	
		private System.ComponentModel.Container components = null;				
		System.IFormatProvider format = new System.Globalization.CultureInfo("en-US", true);

		public enum AddressType
		{
			FOREIGN = 01,
			CORRESPONDANCE = 02,
			LOCAL = 03
		}	
		public CMAccount(System.ComponentModel.IContainer container)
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

		public CMAccount()
		{
			/// <summary>
			/// Required for Windows.Forms Class Composition Designer support
			/// </summary>
			InitializeComponent();

			//
			// TODO: Add any constructor code after InitializeComponent call
			//
		}
        public override bool Update(string sUserId)
        {
            throw new NotImplementedException();
        }

		public CMAccount(string AccountID)
		{
			this.mAcctID = AccountID;		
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
		private char mCategory ;
		protected string mCMBPId="";
		protected string mClient_Mode;
		protected string mEntryBy; 	
		protected string mAUTHORISED_BY;
		protected string mAUTHORISED_BY2;
		protected string mDPMVersion;
        protected string mKYCRefNo;
		protected string mIsInwardMandetory;
        public string OP_ID = "";
        protected string mAcctOpenInsertModeSP = "";
        #endregion

		# region update flag
		private  bool bSebiRegNumber;
		private  bool  bCategory ;
		protected bool bCMBPId = false ;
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
						return (true);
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
		public bool CMBPIdLocked 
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

		public char Category 
		{
			get {return this.mCategory ;}
			set {this.bCategory = true ; this.mCategory = value ; }
		}
		public  string CMBPId
		{
			get {return (this.mCMBPId);}
			set {this.bCMBPId = true ; this.mCMBPId = value; }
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
		
		public  string DPMVersion
		{
			get {return (this.mDPMVersion);}
			set {this.mDPMVersion = value; }
		}

        public string KYCRefNo
        {
            get { return (this.mKYCRefNo); }
            set { this.mKYCRefNo = value; }
        }

        public string AcctOpenInsertModeSP
        {
            get { return (this.mAcctOpenInsertModeSP); }
            set { this.mAcctOpenInsertModeSP = value; }
        }
		#endregion 
		
        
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
			int statusCode ; 
			SqlCommand oCommand = new SqlCommand ();
			if (this.Transaction != null)			
				oCommand.Transaction = this.Transaction ;
			
			oCommand.CommandText = "SELECT STATUS_CODE FROM BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.AcctID + "'"  ; 
			try
			{
				oCommand.Connection = this.mConnNSDL ;
				statusCode = System.Int32.Parse(oCommand.ExecuteScalar().ToString() ) ;
				if (this.oTrans!=null)
					oCommand.Transaction = this.oTrans ; 
				oCommand.Dispose(); 
				return (statusCode); 
			}
			catch (Exception ex)
			{
				oCommand.Dispose(); 
				this.mLastError.Message = "Failure geting status code";
				this.mLastError.Details = ex; 
				return(-1);			
			}
		
		}
		
		private ArrayList DocsIntToArrayList(int docsRevieved)
		{      
			SqlCommand oCommand = new SqlCommand ();
			ArrayList   SelectedDocuments  = new ArrayList(); 
			SqlDataReader oReader = null ;  
			string strAllDocuments = "";		
			int currentDocCode = 0 ;
			strAllDocuments  = "SELECT DOC_CODE,DOC_DESCRIPTION FROM  ACCTOPENDOCS_MASTER WHERE ACCOUNT_TYPE = '" 
				+ AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER + "'" ;
			oCommand.CommandText = strAllDocuments;
			oCommand.Connection = this.mConnNSDL ;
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

					/*oCommand.CommandText =" INSERT INTO TMP_BO_CLIENT_MASTER_OTHER_DETAILS "
						+ " SELECT BCOD.* FROM BO_CLIENT_MASTER BCM JOIN BO_CLIENT_MASTER_OTHER_DETAILS BCOD "
						+ " ON BCOD.ACCT_ID=BCM.ACCT_ID "
						+ " WHERE BCM.ACCT_ID= '"+ this.mAcctID +"' ";*/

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
                        + " TAX_DEDUCT_STATUS,FOREIGN_ADDRESS_1,FOREIGN_ADDRESS_2,FOREIGN_ADDRESS_3,FOREIGN_ADDRESS_4,FOREIGN_STATE,FOREIGN_PIN,"
						+ " FOREIGN_PHONE,FOREIGN_FAX,CHARGE_BANK_ACCT_NO,CHARGE_BANK_ACCT_TYPE,CHARGE_BANK_CODE,FIRST_HOLDER_MAPIN,"
						+ " FIRST_HOLDER_MOBILENO,FIRST_HOLDER_SMS_FLAG,SECOND_HOLDER_EMAIL,SECOND_HOLDER_MAPIN,SECOND_HOLDER_MOBILENO,"
						+ " SECOND_HOLDER_SMS_FLAG,THIRD_HOLDER_EMAIL,THIRD_HOLDER_MAPIN,THIRD_HOLDER_MOBILENO,THIRD_HOLDER_SMS_FLAG,"
						+ " Minor_Nominee_Guardian_Name,Minor_Nominee_Guardian_Addr1,Minor_Nominee_Guardian_Addr2,Minor_Nominee_Guardian_Addr3,"
						+ " Minor_Nominee_Guardian_Addr4,Minor_Nominee_Guardian_Pin,NOMINEE_MINOR_INDICATOR,MINOR_NOMINEE_DOB,FIRST_HOLDER_PAN_FLAG,"
						+ " SECOND_HOLDER_PAN_FLAG,THIRD_HOLDER_PAN_FLAG,POA_FLAG,NATURE_OF_BUSINESS,FINANCIAL_STATUS,IPV_TYPE,IPV_PERFORMED,SI_EXECUTION_DATE,"
						+ " PMLA_IS_STAFF,PMLA_IS_HOUSE_ACCT,PMLA_IS_CIRCULAR_TRADING,"
						+ " PMLA_IS_SIMILAR_CLOSE_NAME,PMLA_IS_OTHER,PMLA_REMARKS,"
						+ " GROUP_NAME,IS_COMPRESSED_MAIL,REPORT_FORMAT,IS_SIGNED_PDF,IS_ENCRYPTED_PDF,FIRST_HOLDER_AUTH_FLAG,SECOND_HOLDER_AUTH_FLAG,"
                        + " THIRD_HOLDER_AUTH_FLAG,COMMODITY_FLAG,IFSC,FRANCHISE_CODE,BSDA_FLAG,RGESS_FLAG,CUSTODIAL_CLIENT_FLAG,FIRST_HOLDER_AADHAAR,FIRST_NO_DOWNLOAD_EMAIL_TO_RTA,FIRST_HOLDER_STATE,FOREIGN_ADDRESS_STATE)"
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
                        + "	,BCOD.TAX_DEDUCT_STATUS,BCOD.FOREIGN_ADDRESS_1,BCOD.FOREIGN_ADDRESS_2,BCOD.FOREIGN_ADDRESS_3,BCOD.FOREIGN_ADDRESS_4,BCOD.FOREIGN_STATE,BCOD.FOREIGN_PIN"
						+ "	,BCOD.FOREIGN_PHONE,BCOD.FOREIGN_FAX,BCOD.CHARGE_BANK_ACCT_NO,BCOD.CHARGE_BANK_ACCT_TYPE,BCOD.CHARGE_BANK_CODE,BCOD.FIRST_HOLDER_MAPIN"
						+ "	,BCOD.FIRST_HOLDER_MOBILENO,BCOD.FIRST_HOLDER_SMS_FLAG,BCOD.SECOND_HOLDER_EMAIL,BCOD.SECOND_HOLDER_MAPIN,BCOD.SECOND_HOLDER_MOBILENO"
						+ "	,BCOD.SECOND_HOLDER_SMS_FLAG,BCOD.THIRD_HOLDER_EMAIL,BCOD.THIRD_HOLDER_MAPIN,BCOD.THIRD_HOLDER_MOBILENO,BCOD.THIRD_HOLDER_SMS_FLAG"
						+ "	,BCOD.Minor_Nominee_Guardian_Name,BCOD.Minor_Nominee_Guardian_Addr1,BCOD.Minor_Nominee_Guardian_Addr2,BCOD.Minor_Nominee_Guardian_Addr3"
						+ "	,BCOD.Minor_Nominee_Guardian_Addr4,BCOD.Minor_Nominee_Guardian_Pin,BCOD.NOMINEE_MINOR_INDICATOR,BCOD.MINOR_NOMINEE_DOB,BCOD.FIRST_HOLDER_PAN_FLAG"
						+ "	,BCOD.SECOND_HOLDER_PAN_FLAG,BCOD.THIRD_HOLDER_PAN_FLAG,BCOD.POA_FLAG,BCOD.NATURE_OF_BUSINESS,BCOD.FINANCIAL_STATUS"
						+ " ,BCOD.IPV_TYPE,BCOD.IPV_PERFORMED,BCOD.SI_EXECUTION_DATE,BCOD.PMLA_IS_STAFF,BCOD.PMLA_IS_HOUSE_ACCT,BCOD.PMLA_IS_CIRCULAR_TRADING,BCOD.PMLA_IS_SIMILAR_CLOSE_NAME,BCOD.PMLA_IS_OTHER,BCOD.PMLA_REMARKS" 
						+ " ,BCOD.GROUP_NAME,BCOD.IS_COMPRESSED_MAIL,BCOD.REPORT_FORMAT,BCOD.IS_SIGNED_PDF,BCOD.IS_ENCRYPTED_PDF,BCOD.FIRST_HOLDER_AUTH_FLAG,BCOD.SECOND_HOLDER_AUTH_FLAG,BCOD.THIRD_HOLDER_AUTH_FLAG,BCOD.COMMODITY_FLAG,BCOD.IFSC,BCOD.FRANCHISE_CODE"
                        + " ,BCOD.BSDA_FLAG,BCOD.RGESS_FLAG,BCOD.CUSTODIAL_CLIENT_FLAG,BCOD.FIRST_HOLDER_AADHAAR,BCOD.FIRST_NO_DOWNLOAD_EMAIL_TO_RTA,BCOD.FIRST_HOLDER_STATE,BCOD.FOREIGN_ADDRESS_STATE "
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

        public override bool Update(string sUserId, ref string Account_Id, ref string ErrMsg)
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
					alstUpdateBoClientMaster.Add ( "APP_REF_NO = '" + this.mARN + "'" );
				}				
				if (this.bCMBPId){alstUpdateBoClientMaster.Add ( "BP_ID = '" + this.CMBPId + "'" );}				
				//if(this.bCategory){alstUpdateBoClientMaster.Add ( "ACCT_CATEGORY = '" + this.Category + "'" );}
				if (this.bAcctSubType){alstUpdateBoClientMaster.Add(" BENEFICIARY_SUBTYPE_CODE = " + this.mAcctSubType) ;}								
				if (this.bAccountGroup)
				{
					if (this.mAccountGroup != -1 )
						alstUpdateBoClientMaster.Add(" [GROUP]  = " + this.mAccountGroup ) ;
					else
						alstUpdateBoClientMaster.Add(" [GROUP]  = null ") ;
				}
				if (this.bAccntType){ alstUpdateBoClientMaster.Add( "BENEFICIARY_TYPE_CODE = " + this.mAccntType ); }
				if (this.bBillScheme){  alstUpdateBoClientMaster.Add(  "BILL_RATE_CODE= '" + this.mBillScheme + "'" ); }
				if (this.bBranch){ alstUpdateBoClientMaster.Add( "BRANCH_CODE= '" + this.mBranch + "'" );}		
				if (this.bName ){ alstUpdateBoClientMaster.Add  ( "FIRST_HOLDER_NAME= '" + this.mName .Replace("'","''")+ "'" );}				
				if(this.bShortName){ alstUpdateBoClientMaster.Add ("SHORT_NAME= '" + this.mShortName .Replace("'","''")+ "'" );}
				if(this.bStatementFrequiency){alstUpdateBoClientMaster.Add("STATEMENT_FREQ_CODE	= '" + this.mStatementFrequiency + "'" );}				
				if(this.bBeneficiaryStatusCode){alstUpdateBoClientMaster.Add(" BENEFICIARY_STATUS_CODE	= " + this.mBeneficiaryStatusCode);}
				alstUpdateBoClientMaster.Add(" BENEFICIARY_CATEGORY_CODE	= 3 " );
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

					alstUpdateBoClientMaster.Add ( "INTRODUCER_CLIENT_ID	= " + sRefClientId) ;
				}																
				if (this.bDocumentRecieved )
				{
					int documentRecieved = 0 ;
					foreach (ListItem document in this.mDocumentRecieved)
					{
						documentRecieved = documentRecieved + System.Int32.Parse( document.Value.ToString()) ;
					}
					alstUpdateBoClientMaster.Add ( "DOC_RCVD = " + documentRecieved ) ;				
		
				}		
                /*int TransStatus;
				
				if(this.mClient_Mode=="EXST")
					TransStatus = this.GetTransactionStatus();
				else
					TransStatus = this.GetTransactionStatusNew();


				if (TransStatus == AccountManager.CAPTURED_AT_DPM ||TransStatus == AccountManager.MODIFIED)
				{
					alstUpdateBoClientMaster.Add ( "STATUS_CODE = " + AccountManager.MODIFIED ) ;		
                }*/
		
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

                //By Shweta
                if (this.bISDCode) alstUpdateBoClientMasterOtherDetail.Add(" FIRST_HOLDER_ISD_CODE_MOBILE_NO = '" + this.mISDCode + "'");

                if (this.bSMSFlag)alstUpdateBoClientMasterOtherDetail.Add (" FIRST_HOLDER_SMS_FLAG = '" + this.mSMSFlag +  "'");
				if (this.bTaxDeductStatus)alstUpdateBoClientMasterOtherDetail.Add ("TAX_DEDUCT_STATUS  = '" + this.mTaxDeductStatus  +  "'");
                alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_KYC_REF_NO='" + this.KYCRefNo + "'");
				if (this.bSIExecDate )
				{
					string sSIExecDate;
					if(this.mSIExecDate==DateTime.MinValue)
						sSIExecDate = "null";
					else 
						sSIExecDate= "'" + this.StandingInstructionExecDate.ToString("yyyy-MM-dd") + "'";
					alstUpdateBoClientMasterOtherDetail.Add ("SI_EXECUTION_DATE = " + sSIExecDate);
				}

                //By Sanjay for new circular
                if (this.bLEINo) alstUpdateBoClientMasterOtherDetail.Add("LEI_NO  = '" + this.mLEINo + "'");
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
                if (this.bGIncomeRange) alstUpdateBoClientMasterOtherDetail.Add("GROSS_ANNUAL_INCOME_RANGE ='" + this.mGIncomeRange + "'");

                //PMLA Details
                if (this.bPMLAStaffAccount)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_IS_STAFF = '" + this.mPMLAStaffAccount +  "'");
				if (this.bPMLAHouseAccount)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_IS_HOUSE_ACCT = '" + this.mPMLAHouseAccount +  "'");
				if (this.bPMLAAcctWithSuspBackground)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_IS_SUSP_BACKGROUND = '" + this.mPMLAAcctWithSuspBackground +  "'");
				if (this.bPMLACircularTradingAccts)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_IS_CIRCULAR_TRADING = '" + this.mPMLACircularTradingAccts +  "'");
				if (this.bPMLAEstabishedBussEntitiesAccts)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_IS_SIMILAR_CLOSE_NAME = '" + this.mPMLAEstabishedBussEntitiesAccts +  "'");
				if (this.bPMLAClientWithSpecialCategory)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_IS_SPECIAL_CATEGORY = '" + this.mPMLAClientWithSpecialCategory +  "'");
				if (this.bPMLAOtherAccts)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_IS_OTHER = '" + this.mPMLAOtherAccts +  "'");
				if (this.bPMLARemarks)alstUpdateBoClientMasterOtherDetail.Add (" PMLA_REMARKS = '" + this.mPMLARemarks+  "'");
				
				if(this.bRiskCategory) alstUpdateBoClientMasterOtherDetail.Add(" RISK_CATEGORY = '" + this.RiskCategory+"'");
				#endregion 

				#region dividentBank

				if (this.bDividentBank)
				{
					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ACCT_NO = '" + this.mDividentBank.AccountNumber + "'"); 
					if (this.mDividentBank.AccountType != "-1")
						alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ACCT_TYPE = " + System.Int32.Parse( this.mDividentBank.AccountType) ); 
					else
						alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ACCT_TYPE = NULL"); 

					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ADDRESS_1 = '" + this.mDividentBank.Address1.Replace("'","''") + "'"); 
					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ADDRESS_2 = '" + this.mDividentBank.Address2.Replace("'","''") + "'"); 
					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ADDRESS_3 = '" + this.mDividentBank.Address3.Replace("'","''")  + "'"); 
					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ADDRESS_4 = '" + this.mDividentBank.Address4.Replace("'","''")  + "'"); 
					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_MICR = '" + this.mDividentBank.MICR  + "'"); 
					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_NAME = '" + this.mDividentBank.Name.Replace("'","''")  + "'"); 
					alstUpdateBoClientMasterOtherDetail.Add ( "BANK_ADDRESS_PIN = '" + this.mDividentBank.PIN  + "'");
                    alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_GSTIN_NO = '" + this.mDividentBank.GSTIN + "'"); 						        

                    //By Sanjay for new circular
                    alstUpdateBoClientMasterOtherDetail.Add("PAN_FLAG_FIRST_HOLDER ='" + this.mDividentBank.panflag + "'");

                   
                }
				#endregion 				

				# region Charges Bank
				if (this.bChargesBank)
				{
					alstUpdateBoClientMasterOtherDetail.Add ( "CHARGE_BANK_ACCT_NO = '" + this.mChargesBank.AccountNumber + "'");
					alstUpdateBoClientMasterOtherDetail.Add ( "CHARGE_BANK_CODE = '" + this.mChargesBank.BankCode  + "'"); 									
					if (this.ChargesBank.AccountType == "-1")
						alstUpdateBoClientMasterOtherDetail.Add("CHARGE_BANK_ACCT_TYPE = NULL" );
					else
						alstUpdateBoClientMasterOtherDetail.Add("CHARGE_BANK_ACCT_TYPE = " + System.Int32.Parse(this.ChargesBank.AccountType ));
				}	
				# endregion 

				# region Local address	
				if (this.bLocalAddress)
				{
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_ADDRESS_1 = '" + this.mLocalAddress.Address1.Replace("'","''")   + "'"); 						
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_ADDRESS_2 = '" + this.mLocalAddress.Address2.Replace("'","''")    + "'"); 						
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_ADDRESS_3 = '" + this.mLocalAddress.Address3.Replace("'","''")    + "'"); 						
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_ADDRESS_4 = '" + this.mLocalAddress.Address4.Replace("'","''")    + "'"); 						
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_COUNTRY = '" + this.mLocalAddress.Country.Replace("'","''")    + "'"); 						
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_FAX = '" + this.mLocalAddress.FAX   + "'"); 						
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_PHONE = '" + this.mLocalAddress.Phone   + "'"); 						
					alstUpdateBoClientMasterOtherDetail.Add ( "FIRST_HOLDER_PIN = '" + this.mLocalAddress.ZIP   + "'");
                    //alstUpdateBoClientMasterOtherDetail.Add("FIRST_HOLDER_STATE = '" + this.mLocalAddress.LState.Replace("'", "''") + "'");
                }
				#endregion 

				# region foreignAddress

				if(this.bForeignAddress)
				{
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_ADDRESS_1= '" + this.mForeignAddress.Address1.Replace("'","''")    + "'"); 												
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_ADDRESS_2 = '" + this.mForeignAddress.Address2.Replace("'","''")    + "'"); 												
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_ADDRESS_3 = '" + this.mForeignAddress.Address3.Replace("'","''")   + "'"); 												
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_ADDRESS_4= '" + this.mForeignAddress.Address4 .Replace("'","''")   + "'");
                    alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_STATE= '" + this.mForeignAddress.State.Replace("'", "''") + "'");	
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_COUNTRY= '" + this.mForeignAddress.Country.Replace("'","''")   + "'");
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_FAX= '" + this.mForeignAddress.FAX    + "'"); 												
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_PHONE = '" + this.mForeignAddress.Phone    + "'"); 												
					alstUpdateBoClientMasterOtherDetail.Add ( " FOREIGN_PIN = '" + this.mForeignAddress.ZIP  + "'");
                    //alstUpdateBoClientMasterOtherDetail.Add(" FOREIGN_ADDRESS_STATE= '" + this.mForeignAddress.CState.Replace("'", "''") + "'");

                }
				# endregion 

				#region Second Holder
				if (this.bSecondHolder)
				{
					alstUpdateBoClientMasterOtherDetail.Add ( "SECOND_HOLDER_NAME = '" + this.SecondHolder.HolderName.Replace("'","''") + "'"); 												
					alstUpdateBoClientMasterOtherDetail.Add ( "SECOND_HOLDER_FATHER_NAME = '" + this.SecondHolder.FatherHusbandName.Replace("'","''") + "'"); 															
					if (this.bSecondHolder)alstUpdateBoClientMasterOtherDetail.Add ("SECOND_HOLDER_PAN  = '" + this.SecondHolder.PAN +  "'");
			
				}
				# endregion 

				# region third holder 
				if (this.bThirdHolder)
				{
					alstUpdateBoClientMasterOtherDetail.Add ( "THIRD_HOLDER_NAME = '" + this.ThirdHolder.HolderName.Replace("'","''") + "'"); 												
					alstUpdateBoClientMasterOtherDetail.Add ( "THIRD_HOLDER_FATHER_NAME = '" + this.ThirdHolder.FatherHusbandName.Replace("'","''") + "'"); 																														
					if (this.bThirdHolder)alstUpdateBoClientMasterOtherDetail.Add ("THIRD_HOLDER_PAN  = '" + this.ThirdHolder.PAN +  "'");
				}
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

				#region Update TMP_BO_CLIENT_MASTER

				// UPDATE TMP_BO_CLIENT_MASTER ; 
				System.Data.SqlClient.SqlCommand oCommandp = new  SqlCommand();  				
				oCommandp.Connection = this.mConnNSDL ;
				if(this.Transaction != null) 
					oCommandp.Transaction = this.Transaction; 
				string strUpdateBoClientMaster = ""; 
		
				strUpdateBoClientMaster = "UPDATE TMP_BO_CLIENT_MASTER SET " ;

				int count = alstUpdateBoClientMaster.Count ;
                string InputXMLBoClientMaster = "";
				if (count!=0)
				{
                    if (this.mStatusCode != AccountManager.STATE_CAPTURED_AT_BO && this.mStatusCode != AccountManager.STATE_REGISTERED_AT_BO && this.mStatusCode != AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION)
                    {
                        alstUpdateBoClientMaster.Add("ENTRY_ON = getdate()");
                        alstUpdateBoClientMaster.Add("ENTRY_BY =   '" + sUserId + "'");
                        alstUpdateBoClientMaster.Add("AUTHORISED_BY =  null");
                        alstUpdateBoClientMaster.Add("AUTHORISED_ON = null ");
                    }
                  //  if (OP_ID.ToUpper().Trim() == "MODIFY")
                  //  {
                        alstUpdateBoClientMaster.Add("LAST_MODIFIED_ON = getdate()");
                        alstUpdateBoClientMaster.Add("LAST_MODIFIED_BY =   '" + sUserId + "'");
                  //  }
                    count = alstUpdateBoClientMaster.Count;

                    if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                    {
                        InputXMLBoClientMaster = this.ConvertArrayListToXML(alstUpdateBoClientMaster);
                    }
                    else
                    {
					for ( int i=0 ; i< count; ++i  )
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
                string InputXMLBoClientMasterOtherDtl = "";
                if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                {
                    InputXMLBoClientMasterOtherDtl = this.ConvertArrayListToXML(alstUpdateBoClientMasterOtherDetail);
                }
                else
                {
				string strUpdateBoClientMasterOtherDetail = ""; 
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

				//REMOVE OLD CORRESPONDANCE DETAILS 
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
					System.Data.SqlClient.SqlCommand oCommand = new  SqlCommand(); 
					if(this.Transaction != null)
						oCommand.Transaction = this.Transaction; 
					oCommand.Connection = this.mConnNSDL ;
					strUpdateAcctCorrespondanceDetails = "DELETE FROM TMP_ACCT_CORRESPONDANCE_DETAILS WHERE ACCT_ID = '" + this.AcctID +"'" ;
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
					catch(Exception Ex)
					{
                            this.mLastError.Message = "Inserting into TMP_ACCT_CORRESPONDANCE_DETAILS: " + Ex.Message;
						return false;
					}
				} 
                }
				# endregion 		

				# region Update ACCT_PAY_DETAILS
				// REMOVE OLD  PAYMENT DETAILS 
                string InputXMLAcctPayDetails = "";
				if (this.bPaymentDetails)
				{				
					string strUpdateAcctPayDetails = "";
                    string strInsertAcctPayDetails = "";

					// INSERT NEW PAYMENT DETAILS 		
					ArrayList alstUpdateAcctPayDetails =  new ArrayList (); 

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
					oCommand.CommandText = strUpdateAcctPayDetails ;	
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
					catch(Exception Ex)
					{
                            this.mLastError.Message = "Inserting into ACCT_PAY_DETAILS: " + Ex.Message;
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

				# region Insert TMP_SIGNATORY_DETAILS 	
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
				
				if(this.CustIdFirstHolder != "" || this.CustIdSecondHolder != "" || this.CustIdThirdHolder != "")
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
				catch(Exception ex)
				{
					this.mLastError.Message="Inserting into DPCLIENT_CBSCUSTOMERID_MAP: " + ex.Message;
					return false;
				}
                        }
                    }
                }
				#endregion

                #region Update DOCUMENT_INWARD_REGISTER
                string InputXMLDocumentInwardStatusChangeHistory = "";
                string InputXMLDocumentInwardRegister = "";
				if(IsInwardMandetory == "Y")
				{
                    ArrayList alstUpdateDocumentInwardRegister = new ArrayList();

                    if (this.mStatusCode == -1)
                    {
                        alstUpdateDocumentInwardRegister.Add("OPERATIONAL_STATUS = 1001");
                    }
                    else
                    {
                        alstUpdateDocumentInwardRegister.Add("OPERATIONAL_STATUS = " + this.mStatusCode);
                    }
                    alstUpdateDocumentInwardRegister.Add("INWARD_SR_NO = '" + this.mARN + "'");
				
					string statusUpdate  = "" ;
                    count = alstUpdateDocumentInwardRegister.Count;
                    statusUpdate = "UPDATE DOCUMENT_INWARD_REGISTER SET STATUS = 1002";

                    if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                    {
                        InputXMLDocumentInwardRegister = this.ConvertArrayListToXML(alstUpdateDocumentInwardRegister);
                    }
                    else
					{
						SqlCommand oComm = new SqlCommand ();
						oComm.Connection = this.mConnNSDL ;
						if(this.Transaction != null) 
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
						catch{}
                            this.mLastError.Message = "Updating DOCUMENT_INWARD_REGISTER: " + Global.GetErrorMsg("ERR00050.2");
						this.mLastError.Details =  ex ;
                            retVal = false;
                        }

					}

				
                    // Insert into DOCUMENT_INWARD_REGISTER History
					string strInward  = "" ;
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
						SqlCommand oComm = new SqlCommand ();
						oComm.Connection = this.mConnNSDL ;

                        if (this.AcctOpenInsertModeSP.ToString().Trim() == "Y")
                        {
                            InputXMLDocumentInwardStatusChangeHistory = this.ConvertArrayListToXML(alstUpdateDocumentInwardStatusChangeHst);
                        }
                        else
                        {
						if(this.Transaction != null) 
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
						catch{}
                        this.mLastError.Message = "Inserting into DOCUMENT_INWARD_REGISTER: " + Global.GetErrorMsg("ERR00050.2");
						this.mLastError.Details =  ex ;
                        retVal = false;
                    }

					}
                string InputXMLNomineeDetails = "";
                string InputXMLCopercenerDetails = "";
                if (this.AcctOpenInsertModeSP.ToUpper() == "Y")
                {
                    if (!this.AccOpenValidateData(InputXMLBoClientMaster, InputXMLBoClientMasterOtherDtl, InputXMLAcctCorrespondanceDetails, InputXMLAcctPayDetails, InputXMLNomineeDetails, InputXMLSignatoryDetails, InputXMLPOADetails, InputXMLCopercenerDetails, InputXMLDpclientCbsCustomerIdMapDetails, InputXMLDocumentInwardRegister, InputXMLDocumentInwardStatusChangeHistory, ref ErrMsg, ref Account_Id))
                    {
                        retVal = false;
				}
                    else
                    {

                        retVal = true;
                    }
                }
			}
            #endregion
			catch(Exception ex)
			{
		
				this.mLastError.Message = ex.Message + Global.GetErrorMsg("ERR00050.2") ;  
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
				this.mLastError.Message = "In AddPOaDetails: " +ex.Message;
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
				try
				{
					oCommand.ExecuteNonQuery(); 
				}
				catch(Exception Ex)
				{
					this.mLastError.Message ="In AddSignatory:"+ Ex.Message;  
					this.mLastError.Details = Ex; 
					return false;
				}
			}			
		
			return (true);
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

		/*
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
//				if (this.bFirstNominee)
//				{			
//					if(this.mFirstNominee.Date ==DateTime.MinValue)
//						minorDOB = "null";
//					else 
//						minorDOB = "'" + this.mFirstNominee.Date.ToString("yyyy-MM-dd") + "'";				
//				}	
					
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
				this.mLastError.Message = Global.GetErrorMsg("ERR00050.3") ;  
				this.mLastError.Details = ex ; 
				return (false);
			}
		}
		
		public bool LoadDetailsNew()
		{		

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
				+"BP_ID,"				
				//+"ACCT_CATEGORY,"
				+"REMARKS,"
				+"ENTRY_BY,"
				+"AUTHORISED_BY,"
				+"AUTHORISED_BY2"
				+" FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.mAcctID + "'" ; 
			SqlDataReader oReader; 
			SqlCommand oComm = new SqlCommand();					
			try 
			{
				int tempDocRecievedCode = 0;				
				oComm.CommandText = bo_client_query; 
				oComm.Connection = this.mConnNSDL ;
				oReader = oComm.ExecuteReader();
				if(oReader.Read())
				{
					this.mClientID  =	(oReader["CLIENT_ID"]== System.DBNull.Value)? "" : oReader["CLIENT_ID"].ToString() ;
					this.mShortName =	oReader["SHORT_NAME"].ToString();
					this.Name       =	oReader["FIRST_HOLDER_NAME"].ToString();
					this.mBranch    = 	oReader["BRANCH_CODE"].ToString();
					if (oReader["GROUP"] != System.DBNull.Value)
					{
						this.mAccountGroup = System.Int32.Parse(oReader["GROUP"].ToString());
					}
					else
					{
						this.mAccountGroup = - 1 ;
					
					}

					this.mAccntType = 	System.Int32.Parse(oReader["BENEFICIARY_TYPE_CODE"].ToString());
					this.mAcctSubType = System.Int32.Parse(oReader["BENEFICIARY_SUBTYPE_CODE"].ToString());
				
					//this.mCategory = oReader["BENEFICIARY_CATEGORY_CODE"]
					//				this.mOccupation = 	oReader["OCCUPATION_CODE"].ToString();
					this.mCMBPId = oReader["BP_ID"].ToString() ;

				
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
						this.mStatusCode = System.Int32.Parse(oReader["STATUS_CODE"].ToString()) ;
				
					if (oReader["BENEFICIARY_STATUS_CODE"]!= System.DBNull.Value )
						this.mBeneficiaryStatusCode  = System.Int32.Parse(oReader["BENEFICIARY_STATUS_CODE"].ToString()) ;				

					this.mBillScheme  =	oReader["BILL_RATE_CODE"].ToString().Trim() ;				
					this.mStatementFrequiency = oReader["STATEMENT_FREQ_CODE"].ToString();
					if(oReader["INTRODUCER_CLIENT_ID"] != System.DBNull.Value) 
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
					//oReader["REMARKS"];*/
					if (oReader["DOC_RCVD"]!=System.DBNull.Value)	
					{
						tempDocRecievedCode  = System.Int32.Parse(oReader["DOC_RCVD"].ToString() );
					}
				}
				oReader.Close();	
				this.mDocumentRecieved  =   this.DocsIntToArrayList(tempDocRecievedCode);										
				 
				oComm.Dispose();
			}
			catch (Exception ex)
			{
				oComm.Dispose();					 
				this.mLastError.Message = "In LoadDetailsNew,Loading TMP_BO_CLIENT_MASTER:" + ex.Message + Global.GetErrorMsg("ERR00050.3") ;  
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
				this.mLastError.Message = "In LoadDetailsNew,Loading ACCTS_GROUPS:" + ex.Message + Global.GetErrorMsg("ERR00050.3"); 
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
				this.mLastError.Message = "In LoadDetailsNew,Loading TMP_ACCT_CORRESPONDANCE_DETAILS:" + ex.Message + Global.GetErrorMsg("ERR00050.3") ;  
				this.mLastError.Details = ex ;  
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
					 this.mLocalAddress.Country = Convert.ToString(oReader["FIRST_HOLDER_COUNTRY"]);
					this.mLocalAddress.FAX      = oReader["FIRST_HOLDER_FAX"].ToString();
					this.mLocalAddress.Phone  = oReader["FIRST_HOLDER_PHONE"].ToString();
					this.mLocalAddress.ZIP =  oReader["FIRST_HOLDER_PIN"].ToString();
					this.mITPANumber = oReader["FIRST_HOLDER_PAN"].ToString();
					this.MAPINId = oReader["FIRST_HOLDER_MAPIN"].ToString();
                    //Sanjay 14/08/2021
                    if (oReader["FIRST_HOLDER_MOBILENO"] == System.DBNull.Value)
                    {
                        this.MobileNo = "";
                    }
                    else
                    {
                        this.MobileNo = oReader["FIRST_HOLDER_MOBILENO"].ToString();
                    }
                    this.SMSFlag = oReader["FIRST_HOLDER_SMS_FLAG"].ToString();
					this.mNomineeGuardianIndicator = oReader["NOMINEE_GUARDIAN_INDICATOR"].ToString();
					this.mSecondHolder.FatherHusbandName =oReader["SECOND_HOLDER_FATHER_NAME"].ToString() ;
					this.mSecondHolder.HolderName  = oReader["SECOND_HOLDER_NAME"].ToString() ;
					this.mSecondHolder.PAN = oReader["SECOND_HOLDER_PAN"].ToString();						
					this.mThirdHolder.HolderName = 	oReader["THIRD_HOLDER_NAME"].ToString();
					this.mThirdHolder.FatherHusbandName = oReader["THIRD_HOLDER_FATHER_NAME"].ToString();
					this.mThirdHolder.PAN  = 	oReader["THIRD_HOLDER_PAN"].ToString();					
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
					this.mRBIReferenceNumber =  	oReader["RBI_REF_NO"].ToString();
					this.mSebiRegNumber  = 			oReader["SEBI_REG_NO"].ToString();
					if (oReader["RBI_APPROVAL_DATE"] != System.DBNull.Value)  
						this.mRBIApprovalDate = DateTime.Parse(oReader["RBI_APPROVAL_DATE"].ToString(),format);
					else this.mRBIApprovalDate = DateTime.MinValue;    
					this.mTaxDeductStatus =	oReader["TAX_DEDUCT_STATUS"].ToString();
                    this.KYCRefNo = oReader["FIRST_HOLDER_KYC_REF_NO"].ToString();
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
                    this.mForeignAddress.State = 
						oReader["FOREIGN_STATE"].ToString();
					this.mForeignAddress.Country = 
						Convert.ToString(oReader["FOREIGN_COUNTRY"]);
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
					this.mIPVPerformed	= oReader["IPV_PERFORMED"].ToString();
					this.mIPVType		= oReader["IPV_TYPE"].ToString();
					//SI Indicator Execution date
					if (oReader["SI_EXECUTION_DATE"] != System.DBNull.Value)
					{
						this.mSIExecDate=DateTime.Parse(oReader["SI_EXECUTION_DATE"].ToString(),format);
					}
					else
					{
						this.mSIExecDate=DateTime.MinValue;
					}
					//PMLA Details
					this.mPMLAStaffAccount = oReader["PMLA_IS_STAFF"].ToString();
					this.mPMLAHouseAccount = oReader["PMLA_IS_HOUSE_ACCT"].ToString();
					this.mPMLAAcctWithSuspBackground = oReader["PMLA_IS_SUSP_BACKGROUND"].ToString();
					this.mPMLACircularTradingAccts = oReader["PMLA_IS_CIRCULAR_TRADING"].ToString();
					this.mPMLAEstabishedBussEntitiesAccts = oReader["PMLA_IS_SIMILAR_CLOSE_NAME"].ToString();
					this.mPMLAClientWithSpecialCategory = Convert.ToString(oReader["PMLA_IS_SPECIAL_CATEGORY"]);
					this.mPMLAOtherAccts = oReader["PMLA_IS_OTHER"].ToString();
					this.mPMLARemarks = oReader["PMLA_REMARKS"].ToString();
					
					this.RiskCategory = Convert.ToString(oReader["RISK_CATEGORY"]);
                    //shweta
                    // this.ISDCode = oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    this.mISDCode = oReader["FIRST_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    //this.mISDCode = oReader["SECOND_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
                    //this.mISDCode = oReader["THIRD_HOLDER_ISD_CODE_MOBILE_NO"].ToString();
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
                    this.GIncomeRange = oReader["GROSS_ANNUAL_INCOME_RANGE"].ToString();

                    this.mFinancialPANFlag = oReader["PAN_FLAG_FIRST_HOLDER"].ToString();
                    this.mSecondHolderPANFlag = oReader["PAN_FLAG_SECOND_HOLDER"].ToString();
                    this.mThirdHolderPANFlag = oReader["PAN_FLAG_THIRD_HOLDER"].ToString();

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
				}
				oComm3.Dispose();
				oReader.Close();
				oReader = null;
			}
			catch (Exception ex)
			{
				this.mLastError.Message =  "In LoadDetailsNew,Loading TMP_BO_CLIENT_MASTER_OTHER_DETAILS:" + ex.Message + Global.GetErrorMsg("ERR00050.3") ;  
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
				this.mLastError.Message = "In LoadDetailsNew,Loading CHARGES_BANK_DETAILS:" + ex.Message + Global.GetErrorMsg("ERR00050.3") ;  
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

				while (oReader.Read())
				{
					Signatory oSignatory = new Signatory(); 
					if ( oReader["CLIENT_ID"].ToString().CompareTo("")!=0 )
					{
						oSignatory.ClientID =  System.Int32.Parse(oReader["CLIENT_ID"].ToString() ); 
					}												
					oSignatory.Number  =   System.Int32.Parse(oReader["SIGNATORY_NO"].ToString() );						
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
				this.mLastError.Message = "In LoadDetailsNew,Loading TMP_SIGNATORY_DETAILS:" + ex.Message + Global.GetErrorMsg("ERR00050.3") ;  
				this.mLastError.Details = ex ; 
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
					this.mLastError.Message  ="In LoadDetailsNew,Loading TMP_NSDL_POA_CLIENT_MAPPING:" + ex.Message + Global.GetErrorMsg("ERR00050.3"); 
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
				this.mLastError.Message = "In LoadDetailsNew,Loading PAYMENT_DETAILS:" + ex.Message + Global.GetErrorMsg("ERR00050.3") ;  
				this.mLastError.Details = ex ; 						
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
				+"BP_ID,"				
				//+"ACCT_CATEGORY,"
				+"REMARKS,"
				+"ENTRY_BY,"
				+"AUTHORISED_BY,"
				+"AUTHORISED_BY2"
				+" FROM BO_CLIENT_MASTER WHERE ACCT_ID  = '" + this.mAcctID + "'" ; 
			SqlDataReader oReader; 
			SqlCommand oComm = new SqlCommand();					
			try 
			{
				int tempDocRecievedCode = 0;				
				oComm.CommandText = bo_client_query; 
				oComm.Connection = this.mConnNSDL ;
				oReader = oComm.ExecuteReader();
				if(oReader.Read())
				{
					this.mClientID  =	(oReader["CLIENT_ID"]== System.DBNull.Value)? "" : oReader["CLIENT_ID"].ToString() ;
					this.mShortName =	oReader["SHORT_NAME"].ToString();
					this.Name       =	oReader["FIRST_HOLDER_NAME"].ToString();
					this.mBranch    = 	oReader["BRANCH_CODE"].ToString();
					if (oReader["GROUP"] != System.DBNull.Value)
					{
						this.mAccountGroup = System.Int32.Parse(oReader["GROUP"].ToString());
					}
					else
					{
						this.mAccountGroup = - 1 ;
					
					}

					this.mAccntType = 	System.Int32.Parse(oReader["BENEFICIARY_TYPE_CODE"].ToString());
					this.mAcctSubType = System.Int32.Parse(oReader["BENEFICIARY_SUBTYPE_CODE"].ToString());
				
					//this.mCategory = oReader["BENEFICIARY_CATEGORY_CODE"]
					//				this.mOccupation = 	oReader["OCCUPATION_CODE"].ToString();
					this.mCMBPId = oReader["BP_ID"].ToString() ;

				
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
						this.mStatusCode = System.Int32.Parse(oReader["STATUS_CODE"].ToString()) ;
				
					if (oReader["BENEFICIARY_STATUS_CODE"]!= System.DBNull.Value )
						this.mBeneficiaryStatusCode  = System.Int32.Parse(oReader["BENEFICIARY_STATUS_CODE"].ToString()) ;				

					this.mBillScheme  =	oReader["BILL_RATE_CODE"].ToString().Trim() ;				
					this.mStatementFrequiency = oReader["STATEMENT_FREQ_CODE"].ToString();
					if(oReader["INTRODUCER_CLIENT_ID"] != System.DBNull.Value) 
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
					//oReader["REMARKS"];*/
					if (oReader["DOC_RCVD"]!=System.DBNull.Value)	
					{
						tempDocRecievedCode  = System.Int32.Parse(oReader["DOC_RCVD"].ToString() );
					}
				}
				oReader.Close();	
				this.mDocumentRecieved  =   this.DocsIntToArrayList(tempDocRecievedCode);										
				 
				oComm.Dispose();
			}
			catch (Exception ex)
			{
				oComm.Dispose();					 
				this.mLastError.Message = "In LoadDetails,Loading BO_CLIENT_MASTER:" + ex.Message + Global.GetErrorMsg("ERR00050.3") ;  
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
				this.mLastError.Message = "In LoadDetails,Loading ACCTS_GROUPS:" + ex.Message + Global.GetErrorMsg("ERR00050.3"); 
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
				this.mLastError.Message = "In LoadDetails,Loading ACCT_CORRESPONDANCE_DETAILS:" + ex.Message + Global.GetErrorMsg("ERR00050.3") ;  
				this.mLastError.Details = ex ;  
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
					this.mLocalAddress.Country = Convert.ToString(oReader["FIRST_HOLDER_COUNTRY"]);
					this.mLocalAddress.FAX      = oReader["FIRST_HOLDER_FAX"].ToString();
					this.mLocalAddress.Phone  = oReader["FIRST_HOLDER_PHONE"].ToString();
					this.mLocalAddress.ZIP =  oReader["FIRST_HOLDER_PIN"].ToString();
					this.mITPANumber = oReader["FIRST_HOLDER_PAN"].ToString();
					this.MAPINId = oReader["FIRST_HOLDER_MAPIN"].ToString();
                    //Sanjay 14/08/2021
                    if (oReader["FIRST_HOLDER_MOBILENO"] == System.DBNull.Value)
                    {
                        this.MobileNo = "";
                    }
                    else
                    {
                        this.MobileNo = oReader["FIRST_HOLDER_MOBILENO"].ToString();
                    }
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
                    this.SMSFlag = oReader["FIRST_HOLDER_SMS_FLAG"].ToString();
					this.mNomineeGuardianIndicator = oReader["NOMINEE_GUARDIAN_INDICATOR"].ToString();
					this.mSecondHolder.FatherHusbandName =oReader["SECOND_HOLDER_FATHER_NAME"].ToString() ;
					this.mSecondHolder.HolderName  = oReader["SECOND_HOLDER_NAME"].ToString() ;
					this.mSecondHolder.PAN = oReader["SECOND_HOLDER_PAN"].ToString();						
					this.mThirdHolder.HolderName = 	oReader["THIRD_HOLDER_NAME"].ToString();
					this.mThirdHolder.FatherHusbandName = oReader["THIRD_HOLDER_FATHER_NAME"].ToString();
					this.mThirdHolder.PAN  = 	oReader["THIRD_HOLDER_PAN"].ToString();					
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
					this.mRBIReferenceNumber =  	oReader["RBI_REF_NO"].ToString();
					this.mSebiRegNumber  = 			oReader["SEBI_REG_NO"].ToString();
					if (oReader["RBI_APPROVAL_DATE"] != System.DBNull.Value)  
						this.mRBIApprovalDate = DateTime.Parse(oReader["RBI_APPROVAL_DATE"].ToString(),format);
					else this.mRBIApprovalDate = DateTime.MinValue;    
					this.mTaxDeductStatus =	oReader["TAX_DEDUCT_STATUS"].ToString();
                    this.KYCRefNo = oReader["FIRST_HOLDER_KYC_REF_NO"].ToString();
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
                    this.mForeignAddress.State =
                        oReader["FOREIGN_STATE"].ToString();
					this.mForeignAddress.Country = 
						Convert.ToString(oReader["FOREIGN_COUNTRY"]);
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
					this.mIPVPerformed	= oReader["IPV_PERFORMED"].ToString();
					this.mIPVType		= oReader["IPV_TYPE"].ToString();
					//SI Indicator Execution date
					if (oReader["SI_EXECUTION_DATE"] != System.DBNull.Value)
					{
						this.mSIExecDate=DateTime.Parse(oReader["SI_EXECUTION_DATE"].ToString(),format);
					}
					else
					{
						this.mSIExecDate=DateTime.MinValue;
					}
					//PMLA Details
					this.mPMLAStaffAccount = oReader["PMLA_IS_STAFF"].ToString();
					this.mPMLAHouseAccount = oReader["PMLA_IS_HOUSE_ACCT"].ToString();
					this.mPMLAAcctWithSuspBackground = oReader["PMLA_IS_SUSP_BACKGROUND"].ToString();
					this.mPMLACircularTradingAccts = oReader["PMLA_IS_CIRCULAR_TRADING"].ToString();
					this.mPMLAEstabishedBussEntitiesAccts = oReader["PMLA_IS_SIMILAR_CLOSE_NAME"].ToString();
					this.mPMLAClientWithSpecialCategory = Convert.ToString(oReader["PMLA_IS_SPECIAL_CATEGORY"]);
					this.mPMLAOtherAccts = oReader["PMLA_IS_OTHER"].ToString();
					this.mPMLARemarks = oReader["PMLA_REMARKS"].ToString();

					this.RiskCategory = Convert.ToString(oReader["RISK_CATEGORY"]);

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
				}
				oComm3.Dispose();
				oReader.Close();
				oReader = null;
			}
			catch (Exception ex)
			{
				this.mLastError.Message = "In LoadDetails,Loading BO_CLIENT_MASTER_OTHER_DETAILS:" + ex.Message + Global.GetErrorMsg("ERR00050.3") ;  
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
				this.mLastError.Message = "In LoadDetails,Loading CHARGES_BANK_DETAILS:" + ex.Message +Global.GetErrorMsg("ERR00050.3") ;  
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
					+" FROM SIGNATORY_DETAILS WHERE ACCT_ID = '" + this.AcctID + "' AND SIGNATORY_INDICATOR IN(11,12,13) and SIGNATORY_ACTIVE_INACTIVE_FALG != 'D' ";
					
				oCommSignatories.CommandText = strSignatoryDetails ;
				oCommSignatories.Connection = this.mConnNSDL ;
				oReader = oCommSignatories.ExecuteReader();			

				while (oReader.Read())
				{
					Signatory oSignatory = new Signatory(); 
					if ( oReader["CLIENT_ID"].ToString().CompareTo("")!=0 )
					{
						oSignatory.ClientID =  System.Int32.Parse(oReader["CLIENT_ID"].ToString() ); 
					}												
					oSignatory.Number  =   System.Int32.Parse(oReader["SIGNATORY_NO"].ToString() );						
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
				this.mLastError.Message = "In LoadDetails,Loading SIGNATORY_DETAILS:" + ex.Message + Global.GetErrorMsg("ERR00050.3") ;  
				this.mLastError.Details = ex ; 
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
					this.mLastError.Message  = "In LoadDetails,Loading NSDL_POA_CLIENT_MAPPING:" + ex.Message + Global.GetErrorMsg("ERR00050.3"); 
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
				this.mLastError.Message = "In LoadDetails,Loading ACCT_PAY_DETAILS:" + ex.Message + Global.GetErrorMsg("ERR00050.3") ;  
				this.mLastError.Details = ex ; 						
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
			responseXML += "<NAME>"  + this.mName +"</NAME>" ;			
			responseXML += "<RBI_APPRVL_DT>"  + this.mRBIApprovalDate +"</RBI_APPRVL_DT>" ;
			responseXML += "<RBI_REF_NUMBER>"  + this.mRBIReferenceNumber +"</RBI_REF_NUMBER>" ;
			responseXML += "<REL_ID>"  + this.mRelId +"</REL_ID>" ;	
			responseXML += "<SHORT_NAME>"  + this.mShortName +"</SHORT_NAME>" ;	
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
			//responseXML += "<DOC_RCVD>"  + this.mDocumentRecieved +"</DOC_RCVD>" ;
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
				this.mLastError.Message = "In SetStatus:" + ex.Message +Global.GetErrorMsg("ERR00050.2") ;  
				this.mLastError.Details = ex ; 
				return (false);
			}
 
		}

        public string ConvertArrayListToXML(ArrayList AR)
        {
            try
            {
                string XMLVar = "<?xml version='1.0' encoding='UTF-8'?><ACCOPEN><REQUEST>";
                for (int i = 0; i < AR.Count; i++)
                {
                    string[] Param;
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
            catch (Exception ex) { return ex.Message; }
        }

        public string ConvertArrayListToXMLForDynamicControls(ArrayList AR)
        {
            string XMLVar = "<REQUEST>";
            for (int i = 0; i < AR.Count; i++)
            {
                string[] Param;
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
                oCommandp.Parameters.Add(new SqlParameter("@DISCH_XML", SqlDbType.VarChar)).Value = new XmlTextReader(DocumentInwardStatusChangeHistory.InnerXml, XmlNodeType.Document, null);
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
                    else
                    {
                        this.mAccountGroup = -1;

                    }

                    this.mAccntType = System.Int32.Parse(oReader["BENEFICIARY_TYPE_CODE"].ToString());
                    this.mAcctSubType = System.Int32.Parse(oReader["BENEFICIARY_SUBTYPE_CODE"].ToString());

                    //this.mCategory = oReader["BENEFICIARY_CATEGORY_CODE"]
                    //				this.mOccupation = 	oReader["OCCUPATION_CODE"].ToString();
                    this.mCMBPId = oReader["BP_ID"].ToString();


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
                    //oReader["REMARKS"];*/
                    if (oReader["DOC_RCVD"] != System.DBNull.Value)
                    {
                        tempDocRecievedCode = System.Int32.Parse(oReader["DOC_RCVD"].ToString());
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

                    this.MobileNo = oReader["FIRST_HOLDER_MOBILENO"].ToString();
                    this.SMSFlag = oReader["FIRST_HOLDER_SMS_FLAG"].ToString();
                    this.mNomineeGuardianIndicator = oReader["NOMINEE_GUARDIAN_INDICATOR"].ToString();
                    this.mSecondHolder.FatherHusbandName = oReader["SECOND_HOLDER_FATHER_NAME"].ToString();
                    this.mSecondHolder.HolderName = oReader["SECOND_HOLDER_NAME"].ToString();
                    this.mSecondHolder.PAN = oReader["SECOND_HOLDER_PAN"].ToString();
                    this.mThirdHolder.HolderName = oReader["THIRD_HOLDER_NAME"].ToString();
                    this.mThirdHolder.FatherHusbandName = oReader["THIRD_HOLDER_FATHER_NAME"].ToString();
                    this.mThirdHolder.PAN = oReader["THIRD_HOLDER_PAN"].ToString();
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
                    this.mRBIReferenceNumber = oReader["RBI_REF_NO"].ToString();
                    this.mSebiRegNumber = oReader["SEBI_REG_NO"].ToString();
                    if (oReader["RBI_APPROVAL_DATE"] != System.DBNull.Value)
                        this.mRBIApprovalDate = DateTime.Parse(oReader["RBI_APPROVAL_DATE"].ToString(), format);
                    else this.mRBIApprovalDate = DateTime.MinValue;
                    this.mTaxDeductStatus = oReader["TAX_DEDUCT_STATUS"].ToString();
                    this.KYCRefNo = oReader["FIRST_HOLDER_KYC_REF_NO"].ToString();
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
                    this.mForeignAddress.Country =
                        Convert.ToString(oReader["FOREIGN_COUNTRY"]);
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
                    this.mIPVPerformed = oReader["IPV_PERFORMED"].ToString();
                    this.mIPVType = oReader["IPV_TYPE"].ToString();
                    //SI Indicator Execution date
                    if (oReader["SI_EXECUTION_DATE"] != System.DBNull.Value)
                    {
                        this.mSIExecDate = DateTime.Parse(oReader["SI_EXECUTION_DATE"].ToString(), format);
                    }
                    else
                    {
                        this.mSIExecDate = DateTime.MinValue;
                    }
                    //PMLA Details
                    this.mPMLAStaffAccount = oReader["PMLA_IS_STAFF"].ToString();
                    this.mPMLAHouseAccount = oReader["PMLA_IS_HOUSE_ACCT"].ToString();
                    this.mPMLAAcctWithSuspBackground = oReader["PMLA_IS_SUSP_BACKGROUND"].ToString();
                    this.mPMLACircularTradingAccts = oReader["PMLA_IS_CIRCULAR_TRADING"].ToString();
                    this.mPMLAEstabishedBussEntitiesAccts = oReader["PMLA_IS_SIMILAR_CLOSE_NAME"].ToString();
                    this.mPMLAClientWithSpecialCategory = Convert.ToString(oReader["PMLA_IS_SPECIAL_CATEGORY"]);
                    this.mPMLAOtherAccts = oReader["PMLA_IS_OTHER"].ToString();
                    this.mPMLARemarks = oReader["PMLA_REMARKS"].ToString();

                    this.RiskCategory = Convert.ToString(oReader["RISK_CATEGORY"]);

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
                        oSignatory.Number = System.Int32.Parse(oReader["SIGNATORY_NO"].ToString());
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

	}
}

