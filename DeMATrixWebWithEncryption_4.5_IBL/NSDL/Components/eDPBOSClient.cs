using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Collections.Specialized ; 
using System.Data.SqlClient;  
using System.Data ; 
  
namespace eDPBOS.NSDL 
{   
	/// <summary>  
	/// Summary description for eDPBOSClient.
	/// </summary>
	abstract public class eDPBOSClient : System.ComponentModel.Component
	{
#region protected  variables 		
//		protected Nominee mFirstNominee = new Nominee(); 
//		protected Guardian mFirstGuardian = new Guardian() ;
//		protected string mFHName="";
//		protected string mOccupation="";
//		protected System.DateTime  mDOB ;


		protected int mTransactionStatusCode; 		
		protected string mAcctID="";
		protected bool mIsGroupHead = false ;
		protected DateTime mLastModifiedOn = System.DateTime.MinValue ;		
		protected string mClient = "";		
		protected string mFirstHolderName = "";
		protected string mSecondHolderName = "";
		protected string mThirdHolderName = "";
		protected string mAddressPrefFlag = "Y" ;	
		protected string mClientID ="";
		protected string mRelId="";
		protected string mARN="";		
		protected int mAccountGroup = -1 ;
		protected string mShortName="";
		protected DateTime  mAcctOpeningDate;
		protected DateTime  mAcctCloseDate;

		protected string mBranch="";
		protected int mAccntType=-1;
		protected bool  mStandingInstructionIndicator = false ;
		protected DateTime  mSIExecDate;
		protected string mName="";		
		protected int mAcctSubType= -1;
        //byp
        protected System.DateTime mNetWorthDt;

        protected string mContactPerson="";
		protected int mIntroducerRefID = -1;	
		protected string mBillScheme = "" ;
		protected int mStatusCode = -1 ;
		protected int mBeneficiaryStatusCode =-1 ; 
		protected bool  mFaxIndemnity ;

        protected string mOnetimedeclareation = "";
        protected string mStatementFrequiency = "";			
		protected string mITPANumber = ""; 
		protected bool mStandingInstructionPledge = false;
		//Added By jigar on 28-03
		// Reason: to make PAN No compulsory for new account opening after 1st April
		//Start
		protected string mFirstHolderPanFlag = ""; 
		protected string mSecondHolderPanFlag = ""; 
		protected string mThirdHolderPanFlag = ""; 
		protected string mCorpPanFlag = ""; 
		//End
        protected string mFirstNomineePanFlag = "";
        protected string mSecondNomineePanFlag = "";
        protected string mThirdNomineePanFlag = ""; 

        protected string mMAPINId = "";

        //byp
        
        protected string mLEINo = "";
        protected string mNetWorth = "";
       // protected string mddlgincomeRange;


        protected string mMobileNo = "";
        //byp isd
       
        protected string mISDCode = "";

        protected string mSMSFlag = ""; 
		protected string mIPVType = ""; 
		protected string mIPVPerformed = ""; 
		protected string mGender = ""; 
		protected string mNomineeGuardianIndicator ="";
		protected string mTaxDeductStatus = "";
		protected string mRBIReferenceNumber = "";
		protected DateTime mRBIApprovalDate;
		protected Address mLocalAddress = new Address () ; 
		protected Address mForeignAddress = new Address() ;
		protected Address mCorrespondanceAddress = new Address();
		protected Holder mSecondHolder = new Holder();
		protected Holder mThirdHolder = new Holder() ;	
		protected Bank mDividentBank = new Bank() ;
		protected Bank mChargesBank = new Bank () ;
		protected PaymentDetails mPaymentDetails = new PaymentDetails(); 
		protected ArrayList mDocumentRecieved   = new ArrayList() ;
		protected ArrayList mSignatories = new ArrayList();  
		protected ArrayList mPOADetails = new ArrayList();  
		protected ArrayList mSpecialAccts   = new ArrayList() ;
        protected ArrayList mCopercenerDetails = new ArrayList();        

        protected string mPMLAStaffAccount = "";
		protected string mPMLAClientWithSpecialCategory=string.Empty;
		protected string mPMLAHouseAccount = "";
		protected string mPMLAAcctWithSuspBackground = "";
		protected string mPMLACircularTradingAccts = "";
		protected string mPMLAEstabishedBussEntitiesAccts ="";
		protected string mPMLAOtherAccts =  ""; 
		protected string mPMLARemarks = ""; 
		protected string mGroupName = ""; 
		protected string mCompressedMail = ""; 
		protected string mReportFormat = ""; 
		protected string mSignedPDF = ""; 
		protected string mEncryptedPDF = ""; 
		protected string mEstatement="";

		protected string mRiskCategory="";

		string mAddressProofNotReceived="";
		string mSARALFlag="";
		string mPositiveConfirmationFlag="";
		string mFirstHolderRelCodeForMobileno="";
		string mFirstHolderRelFlagForMobileno="";
		string mFirstHolderRelPanforMobileno="";
		string mFirstHolderRelNameforMobileno="";
        //byp

        protected string mFinancialPANFlag = "";
        protected string mSecondHolderPANFlag = "";
        protected string mThirdHolderPANFlag = "";
        protected string mGIncomeRange = "";

        //protected string mGIncomeRangec = "";
        //protected string mGIncomeRangecm = "";

        string mFirstHolderRelCodeForEmail="";
		string mFirstHolderRelFlagForEmail="";
		string mFirstHolderRelPanforEmail="";
		string mFirstHolderRelNameforEmail="";

		string mSecondHolderRelCodeForMobileno="";
		string mSecondHolderRelFlagForMobileno="";
		string mSecondHolderRelPanforMobileno="";
		string mSecondHolderRelNameforMobileno="";

		string mSecondHolderRelCodeForEmail="";
		string mSecondHolderRelFlagForEmail="";
		string mSecondHolderRelPanforEmail="";
		string mSecondHolderRelNameforEmail="";

		string mThirdHolderRelCodeForMobileno="";
		string mThirdHolderRelFlagForMobileno="";
		string mThirdHolderRelPanforMobileno="";
		string mThirdHolderRelNameforMobileno="";

		string mThirdHolderRelCodeForEmail="";
		string mThirdHolderRelFlagForEmail="";
		string mThirdHolderRelPanforEmail="";
		string mThirdHolderRelNameforEmail="";

		string mAlternateEmailId="";

		


		protected string sFirstHolderAuthFlag="";
		protected string sSecondHolderAuthFlag="";
		protected string sThirdHolderAuthFlag="";
		protected string sIFSC = "";
		protected string sCommodityFlag = "";
		protected string mFranchiseCode= "";

		protected string mBSDA = "";
        protected string mNonVoluntaryBSDA = "";
        protected string mRGESS = "";
		protected string mFirstEmailRTA = "";
		protected string mSecondEmailRTA = "";
		protected string mThirdEmailRTA = "";
		protected string mAadharIdFirstHolder = "";
		protected string mAadharIdSecondHolder = "";
		protected string mAadharIdThirdHolder = "";
		protected string mCustIdFirstHolder = "";
		protected string mCustIdSecondHolder = "";
		protected string mCustIdThirdHolder = "";
        protected string mNameAsAadhar = "";
        protected string mShareAadharDetails = "";
        protected string mAadharVaultNo = "";
        protected string mCCF = "";
        protected string mVID= "";
        
       // protected string mKartaName = "";
        protected string mKartafatherName = "";
        protected string mKaratGender = "";
        protected DateTime mKartaDateofbirth;
        protected string mkartaPAN = "";
        protected string mkaratAdharId = "";
        protected string mkarataVID = "";
        protected string mkarataAdharvaultno = "";
        #endregion

        #region Update flags  

        //		protected bool bFHName= false ;
        //		protected bool bOccupation= false ;
        //		protected bool bDOB= false ;	
        //		protected bool bNomineeGuardianIndicator = false ;
        //		protected bool bFirstNominee = false ; 
        //	 protected bool bFirstGuardian = false  ;

#endregion 

#region Update flags  

//		protected bool bFHName= false ;
//		protected bool bOccupation= false ;
//		protected bool bDOB= false ;	
//		protected bool bNomineeGuardianIndicator = false ;
//		protected bool bFirstNominee = false ; 
//	 protected bool bFirstGuardian = false  ;
		
		

		protected bool bRelId= false ; 
		protected bool bContactPerson= false ;
		protected bool bIntroducerRefID = false ;
		protected bool bFaxIndemnity = false;	
		protected bool bIPVPerformed = false;
		protected bool bIPVType = false;
		protected bool bGender = false;
		protected bool bARN= false ;
		protected bool bAccountGroup = false ;	
		protected bool bShortName= false ;
		protected bool bAcctOpeningDate= false ;
		protected bool bAcctCloseDate=false;
		protected bool bBranch= false ;
		protected bool bAccntType= false ;
		protected bool bName= false ;
		protected bool bAcctSubType= false ;			
		protected bool bForeignAddress = false ; 
		protected bool bCorrespondanceAddress = false ; 
		protected bool bLocalAddress = false ; 		
		protected bool bSecondHolder = false ; 
		protected bool bThirdHolder  = false ; 
		protected bool bRiskCategory = false;
		
		protected bool bDividentBank = false ; 
		protected bool bChargesBank = false ;
		protected bool bPaymentDetails = false ;
		protected bool bDocumentRecieved = false ;
		protected bool bSignatories = false ; 
		protected bool bPOADetails = false ;
        protected bool bCopercenerDetails = false;

        protected bool bBillScheme = false ;
		protected bool bStatusCode = false ;
		protected bool bBeneficiaryStatusCode = false ;
		
		protected bool bStatementFrequiency = false;
		protected bool bITPANumber = false ; 		
		protected bool bMAPINId = false ;

        //byp
        protected bool bLEINo = false;
        protected bool bNetWorth = false;
        protected bool bNetWorthDt = false;
        //protected bool bddlgincomeRange = false;

        protected bool bMobileNo = false ;

        protected bool bFinancialPANFlag = false;

        protected bool bSecondHolderPANFlag = false;

        protected bool bThirdHolderPANFlag = false;

        protected bool bGIncomeRange = false;
        //protected bool bGIncomeRangec = false;
        //protected bool bGIncomeRangecm = false;

        //byp isd
        protected bool bISDCode = false;


        protected bool bSMSFlag = false ; 		

		protected bool bTaxDeductStatus  = false ;
		protected bool bRBIReferenceNumber = false;
		protected bool bRBIApprovalDate= false ;
		protected bool bStandingInstructionIndicator = false ;
		protected bool bSIExecDate = false ;
		protected bool bStandingInstructionPledge = false ;

		protected bool bPMLAStaffAccount = false ;
		protected bool bPMLAHouseAccount = false ;
		protected bool bPMLAAcctWithSuspBackground = false ;
		protected bool bPMLAClientWithSpecialCategory = false;
		protected bool bPMLACircularTradingAccts = false ;
		protected bool bPMLAEstabishedBussEntitiesAccts = false ;
		protected bool bPMLAOtherAccts = false ;
		protected bool bPMLARemarks = false ;
		protected bool bSpecialAccts = false ;
		
		protected bool bGroupName = false ;
		protected bool bCompressedMail = false ;
		protected bool bReportFormat = false ;
		protected bool bSignedPDF = false ;
		protected bool bEncryptedPDF = false ;
		protected bool bEstatement = false;

		protected bool bFirstHolderAuthFlag=false;
		protected bool bSecondHolderAuthFlag=false;
		protected bool bThirdHolderAuthFlag=false;
		protected bool bIFSC = false;
		protected bool bCommodityFlag =false;
		protected bool bFranchiseCode =false;
        protected bool bKaratDOB = false;
        #endregion

#region  Lock Info properties


		public bool AccountGroupLocked 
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


		
		public bool RelIdLocked 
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

		public bool EmailLocked 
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

		public bool ARNLocked 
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
		
		public bool ShortNameLocked 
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
		public bool AcctOpeningDateLocked 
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
						return (false);
					case AccountManager.MODIFICATION_RELEASED :
						return (true);
					case AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION :
						return (false);
					default :
						return (true);
				}
				
			}

		}
		public bool BranchLocked 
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
		public bool AccntTypeLocked 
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
		public bool NameLocked 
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
		public bool AcctSubTypeLocked 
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
						
		public bool ContactPersonLocked 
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
		public bool IntroducerRefIDLocked 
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
		public bool ForeignAddressLocked 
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
		public bool CorrespondanceAddressLocked 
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
		public bool LocalAddressLocked 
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
		public bool SecondHolderLocked 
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
		public bool ThirdHolderLocked 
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
		public bool DividentBankLocked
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
						//if(this.mClientID == "")// same as CAPTURED_AT_BO
							return(false);
						//else
						//	return (true);
					case AccountManager.CAPTURED_AT_DPM :
						return (false);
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

		public bool PoaFlagLocked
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
						//if(this.mClientID == "")// same as CAPTURED_AT_BO
						return(false);
						//else
						//	return (true);
					case AccountManager.CAPTURED_AT_DPM :
						return (false);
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

		public bool ChargesBankLocked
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
						return(true);						
					case AccountManager.CAPTURED_AT_DPM :
						return (false);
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
		public bool PaymentDetailsLocked  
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
		public bool DocumentRecievedLocked 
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
		public bool SignatoriesLocked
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
						return (true);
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
						return (false);
					case AccountManager.MODIFICATION_RELEASED :
						return (true);
					default :
						return (true);
				}
				
			}

		}		
		public bool BillSchemeLocked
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
		public bool FaxIndemnityLocked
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
		public bool StatementFrequiencyLocked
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
		public bool ITPANumberLocked 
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
		public bool TaxDeductStatusLocked 		{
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
		
		public bool RBIReferenceNumberLocked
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
		public bool RBIApprovalDateLocked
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
		public bool StandingInstructionIndicatorLocked 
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
		public bool StandingInstructionPledgeLocked 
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
		#endregion 

#region public properties	
		/// <summary>
		/// 
		/// </summary>
 

		public string AcctID
		{
			get {return (this.mAcctID.Trim()   );	}
			set {this.mAcctID = value.Trim() ;  }
		}
		public bool IsGroupHead
		{
			get {return (this.mIsGroupHead  );	}
			set {this.mIsGroupHead = value ;  }
		}
		public DateTime LastModifiedOn
		{
			get {return (this.mLastModifiedOn );	}
			set {this.mLastModifiedOn = value ;  }
		}

		public string ClientId 
		{
			get {return (this.mClientID );	}
			set {this.mClientID = value ;  }
		}
		public string Client
		{
			get {return (this.mClient );	}
			set {this.mClient = value ;  }
		}

		
		
		public string RelId
		{
			get {return (this.mRelId );	}
			set {this.bRelId = true ; this.mRelId = value;  }
			
		}
		
		public  string ARN
		{
			get {return (this.mARN  );}
			set {this.bARN  = true ; this.mARN  = value; }
		}
		public int AccountGroup
		{
			get {return (this.mAccountGroup  );}
			set {this.bAccountGroup  = true ; this.mAccountGroup  = value; }
		}
		
		public  string ShortName
		{
			get {return (this.mShortName  );}
			set {this.bShortName = true ; this.mShortName = value; }
		}
		public  DateTime AcctOpeningDate
		{
			get {return (this.mAcctOpeningDate  ); }
			set {this.bAcctOpeningDate = true ; this.mAcctOpeningDate = value; }
		}
		public  DateTime AcctCloseDate
		{
			get {return (this.mAcctCloseDate  ); }
			set {this.bAcctCloseDate = true ; this.mAcctCloseDate = value; }
		}
		public  string Branch
		{
			get {return (this.mBranch  );}
			set {this.bBranch  = true ; this.mBranch  = value; }
		}
		public  int AccntType 
		{
			get {return (this.mAccntType );}
			set {this.bAccntType = true ; this.mAccntType = value; }
		}
		public  string Name
		{
			get {return (this.mName );}
			set {this.bName  = true ; this.mName = value; }
		}

		public  string FirstHolderName
		{
			get {return (this.mFirstHolderName );}
			set {this.mFirstHolderName = value; }
		}
		public  string SecondHolderName
		{
			get {return (this.mSecondHolderName );}
			set {this.mSecondHolderName = value; }
		}
		public  string ThirdHolderName
		{
			get {return (this.mThirdHolderName );}
			set {this.mThirdHolderName = value; }
		}
		public  string AddressPrefFlag
		{
			get {return (this.mAddressPrefFlag);}
			set {this.mAddressPrefFlag = value; }
		}
		
//		public  string Occupation
//		{
//			get {return (this.mOccupation );}
//			set {this.bOccupation = true ; this.mOccupation = value; }
//		}
//		public  DateTime DOB
//		{
//			get {return (this.mDOB );}
//			set {this.bDOB = true ; this.mDOB = value; }
//		}		
//
//		public Nominee FirstNominee
//		{
//			get{return (this.mFirstNominee);	}
//			set{this.mFirstNominee = value ; this.bFirstNominee  = true ; }
//		}
//
//		public Guardian FirstGuardian
//		{
//			get{return (this.mFirstGuardian );	}
//			set{this.mFirstGuardian = value ; this.bFirstGuardian  = true ; }
//		}
//
		


		public  string ContactPerson
		{
			get {return (this.mContactPerson ); }
			set {this.bContactPerson = true ; this.mContactPerson = value; }
		}
		public  int IntroducerRefID
		{ 
			get {return (this.mIntroducerRefID );}
			set {this.bIntroducerRefID = true ; this.mIntroducerRefID = value; }
		}
		
		
		public  int AcctSubType
		{
			get {return (this.mAcctSubType );}
			set {this.bAcctSubType = true ; this.mAcctSubType = value; }
		}

        //byp
        public DateTime NetWorthDt
        {
            get { return (this.mNetWorthDt); }
            set { this.bNetWorthDt = true; this.mNetWorthDt = value; }
        }

        public Address ForeignAddress
		{
			get{return (this.mForeignAddress);	}
			set{this.mForeignAddress = value ; this.bForeignAddress = true ; }
		
		}

		public Address LocalAddress 
		{
			get{return (this.mLocalAddress);	}
			set{this.mLocalAddress = value ; this.bLocalAddress = true ; }
		}
		public Address CorrespondanceAddress 
		{
			get{return (this.mCorrespondanceAddress );	}
			set{this.mCorrespondanceAddress  = value ; this.bCorrespondanceAddress  = true ; }

		} 
		
		public Holder SecondHolder
		{
			get{return (this.mSecondHolder );	}
			set{this.mSecondHolder = value ; this.bSecondHolder = true ; }
		}
		public Holder ThirdHolder 
		{
			get{return (this.mThirdHolder );	}
			set{this.mThirdHolder = value ; this.bThirdHolder = true ; }
		}
		//p
		public Bank DividentBank
		{
			get{return (this.mDividentBank );	}
			set{this.mDividentBank = value ; this.bDividentBank  = true ; }
		}

		public Bank ChargesBank 
		{
			get{return (this.mChargesBank );	}
			set{this.mChargesBank = value ; this.bChargesBank  = true ; }		
		}

		public PaymentDetails oPaymentDetails
		{
			get{return (this.mPaymentDetails  );	}
			set{this.mPaymentDetails = value ; this.bPaymentDetails = true ; }		
		}
		public ArrayList oDocumentRecieved
		{
			get{return (this.mDocumentRecieved  );	}
			set{this.mDocumentRecieved = value ; this.bDocumentRecieved  = true ; }				
		}
		public ArrayList oSpecialAccts
		{
			get{return (this.mSpecialAccts  );	}
			set{this.mSpecialAccts = value ; this.bSpecialAccts  = true ; }				
		}
		public ArrayList Signatories 
		{
			get{return (this.mSignatories  );	}
			set{this.mSignatories = value ; this.bSignatories = true ; }				
		}
		public ArrayList POADetails
		{
			get{return (this.mPOADetails  );	}
			set{this.mPOADetails = value ; this.bPOADetails = true ; }				
		}

        public ArrayList CopercenerDetails
        {
            get { return (this.mCopercenerDetails); }
            set { this.mCopercenerDetails = value; this.bCopercenerDetails = true; }
        }
        public int StatusCode
		{
			get{return (this.mStatusCode);}
			set{this.mStatusCode = value ; this.bStatusCode = true ; }				
		}
		public int BeneficiaryStatusCode
		{
			get{return (this.mBeneficiaryStatusCode);}
			set{this.mBeneficiaryStatusCode = value ; this.bBeneficiaryStatusCode = true ; }				
		}
		public string  BillScheme 
		{
			get{return (this.mBillScheme );	}
			set{this.mBillScheme = value ; this.bBillScheme  = true ; }				
		}
		public bool  FaxIndemnity
		{
			get{return (this.mFaxIndemnity   );	}
			set{this.mFaxIndemnity = value ; this.bFaxIndemnity  = true ; }				
		}

        public string Onetimedeclareation
        {
            get { return (this.mOnetimedeclareation); }
            set { this.mOnetimedeclareation = value; }

        }
		public string StatementFrequiency 
		{
			get{return (this.mStatementFrequiency  );	}
			set{this.mStatementFrequiency  = value ; this.bStatementFrequiency = true ; }				
		}

		public string ITPANumber
		{
			get{return (this.mITPANumber );	}
			set{this.mITPANumber = value ; this.bITPANumber  = true ; }				
		}
		// Added
		public string FirstHolderPanFlag
		{
			get{return (this.mFirstHolderPanFlag);	}
			set{this.mFirstHolderPanFlag = value ;  }				
		}
		public string SecondHolderPanFlag
		{
			get{return (this.mSecondHolderPanFlag);	}
			set{this.mSecondHolderPanFlag = value ;  }				
		}
		public string ThirdHolderPanFlag
		{
            get { return (this.mThirdHolderPanFlag); }
            set { this.mThirdHolderPanFlag = value; }				
		}
		public string CorpPanFlag
		{
			get{return (this.mCorpPanFlag);	}
			set{this.mCorpPanFlag = value ;  }				
		}
		// End
        //Added By Chandani on 28/10/2016
        public string FirstNomineePanFlag
        {
            get { return (this.mFirstNomineePanFlag); }
            set { this.mFirstNomineePanFlag = value; }
        }
        public string SecondNomineePanFlag
        {
            get { return (this.mSecondNomineePanFlag); }
            set { this.mSecondNomineePanFlag = value; }
        }
        public string ThirdNomineePanFlag
        {
            get { return (this.mThirdNomineePanFlag); }
            set { this.mThirdNomineePanFlag = value; }
        }
        //end

		public string MAPINId
		{
			get{return (this.mMAPINId );	}
			set{this.mMAPINId = value ; this.bMAPINId  = true ; }				
		}

        //byp
        public string LEINo
        {
            get { return (this.mLEINo); }
            set { this.mLEINo = value; this.bLEINo = true; }
        }
        public string NetWorth
        {
            get { return (this.mNetWorth); }
            set { this.mNetWorth = value; this.bNetWorth = true; }
        }


        //public string ddlgincomeRange
        //{
        //    get { return (this.mddlgincomeRange); }
        //    set { this.mNetWorth = value; this.bddlgincomeRange = true; }
        //}

        //public string NetWorthDt
        //{
        //    get { return (this.mNetWorthDt); }
        //    set { this.mNetWorthDt = value; this.bNetWorthDt = true; }
        //}




        public string MobileNo
		{
			get{return (this.mMobileNo );	}
			set{this.mMobileNo = value ; this.bMobileNo  = true ; }				
		}
        
        public string ISDCode
        {
            get { return (this.mISDCode); }
            set { this.mISDCode = value; this.bISDCode = true; }
        }

        public string SMSFlag
		{
			get{return (this.mSMSFlag );	}
			set{this.mSMSFlag = value ; this.bSMSFlag = true ; }				
		}
		public string IPVType
		{
			get{return (this.mIPVType );	}
			set{this.mIPVType = value ; this.bIPVType = true ; }				
		}
		public string IPVPerformed
		{
			get{return (this.mIPVPerformed );	}
			set{this.mIPVPerformed = value ; this.bIPVPerformed = true ; }				
		}
		public string Gender
		{
			get{return (this.mGender );	}
			set{this.mGender = value ; this.bGender = true ; }				
		}

		public string RiskCategory
		{
			get{ return this.mRiskCategory;}
			set{this.mRiskCategory=value; this.bRiskCategory=true; }
		}
		public string Estatment
		{
			get{return this.mEstatement;}
			set{this.mEstatement = value; this.bEstatement=true;}
		}

		public string AddressProofNotReceived
		{
			get{return this.mAddressProofNotReceived;}
			set{this.mAddressProofNotReceived = value;}
		}

		public string SARALFlag
		{
			get{return this.mSARALFlag;}
			set{this.mSARALFlag = value;}
		}

		public string PositiveConfirmationFlag
		{
			get{return this.mPositiveConfirmationFlag;}
			set{this.mPositiveConfirmationFlag = value;}
		}

		public string AlternateEmailId 
		{
			get{return this.mAlternateEmailId ; } set{this.mAlternateEmailId = value;}
		}

		public string FirstHolderRelCodeForEmail 
		{
			   get{return this.mFirstHolderRelCodeForEmail ; } 
			   set{this.mFirstHolderRelCodeForEmail = value;}
		}

        //byp

        public string  FinancialPANFlag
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
        //byp
        public string GIncomeRange
        {
            get { return this.mGIncomeRange; }
            set { this.mGIncomeRange = value; this.bGIncomeRange = true; }
        }
        //public string GIncomeRangec
        //{
        //    get { return this.mGIncomeRangec; }
        //    set { this.mGIncomeRangec = value; this.bGIncomeRangec = true; }
        //}
        //public string GIncomeRangecm
        //{
        //    get { return this.mGIncomeRangecm; }
        //    set { this.mGIncomeRangecm = value; this.bGIncomeRangecm = true; }
        //}


        public string FirstHolderRelCodeForMobileno {get{return this.mFirstHolderRelCodeForMobileno ; } set{this.mFirstHolderRelCodeForMobileno = value;}}
		public string FirstHolderRelFlagForEmail {get{return this.mFirstHolderRelFlagForEmail ; } set{this.mFirstHolderRelFlagForEmail = value;}}
		public string FirstHolderRelFlagForMobileno {get{return this.mFirstHolderRelFlagForMobileno ; } set{this.mFirstHolderRelFlagForMobileno = value;}}
		public string FirstHolderRelNameforEmail {get{return this.mFirstHolderRelNameforEmail ; } set{this.mFirstHolderRelNameforEmail = value;}}
		public string FirstHolderRelNameforMobileno {get{return this.mFirstHolderRelNameforMobileno ; } set{this.mFirstHolderRelNameforMobileno = value;}}
		public string FirstHolderRelPanforEmail {get{return this.mFirstHolderRelPanforEmail ; } set{this.mFirstHolderRelPanforEmail = value;}}
		public string FirstHolderRelPanforMobileno {get{return this.mFirstHolderRelPanforMobileno ; } set{this.mFirstHolderRelPanforMobileno = value;}}
		public string SecondHolderRelCodeForEmail {get{return this.mSecondHolderRelCodeForEmail ; } set{this.mSecondHolderRelCodeForEmail = value;}}
		public string SecondHolderRelCodeForMobileno {get{return this.mSecondHolderRelCodeForMobileno ; } set{this.mSecondHolderRelCodeForMobileno = value;}}
		public string SecondHolderRelFlagForEmail {get{return this.mSecondHolderRelFlagForEmail ; } set{this.mSecondHolderRelFlagForEmail = value;}}
		public string SecondHolderRelFlagForMobileno {get{return this.mSecondHolderRelFlagForMobileno ; } set{this.mSecondHolderRelFlagForMobileno = value;}}
		public string SecondHolderRelNameforEmail {get{return this.mSecondHolderRelNameforEmail ; } set{this.mSecondHolderRelNameforEmail = value;}}
		public string SecondHolderRelNameforMobileno {get{return this.mSecondHolderRelNameforMobileno ; } set{this.mSecondHolderRelNameforMobileno = value;}}
		public string SecondHolderRelPanforEmail {get{return this.mSecondHolderRelPanforEmail ; } set{this.mSecondHolderRelPanforEmail = value;}}
		public string SecondHolderRelPanforMobileno {get{return this.mSecondHolderRelPanforMobileno ; } set{this.mSecondHolderRelPanforMobileno = value;}}
		public string ThirdHolderRelCodeForEmail {get{return this.mThirdHolderRelCodeForEmail ; } set{this.mThirdHolderRelCodeForEmail = value;}}
		public string ThirdHolderRelCodeForMobileno {get{return this.mThirdHolderRelCodeForMobileno ; } set{this.mThirdHolderRelCodeForMobileno = value;}}
		public string ThirdHolderRelFlagForEmail {get{return this.mThirdHolderRelFlagForEmail ; } set{this.mThirdHolderRelFlagForEmail = value;}}
		public string ThirdHolderRelFlagForMobileno {get{return this.mThirdHolderRelFlagForMobileno ; } set{this.mThirdHolderRelFlagForMobileno = value;}}
		public string ThirdHolderRelNameforEmail {get{return this.mThirdHolderRelNameforEmail ; } set{this.mThirdHolderRelNameforEmail = value;}}
		public string ThirdHolderRelNameforMobileno {get{return this.mThirdHolderRelNameforMobileno ; } set{this.mThirdHolderRelNameforMobileno = value;}}
		public string ThirdHolderRelPanforEmail {get{return this.mThirdHolderRelPanforEmail ; } set{this.mThirdHolderRelPanforEmail = value;}}
		public string ThirdHolderRelPanforMobileno {get{return this.mThirdHolderRelPanforMobileno ; } set{this.mThirdHolderRelPanforMobileno = value;}}




//		public string NomineeGuardianIndicator
//		{
//		
//			get{return (this.mNomineeGuardianIndicator );	}
//			set{this.mNomineeGuardianIndicator = value ; this.bNomineeGuardianIndicator  = true ; 		}						
//		}
		
		public bool StandingInstructionIndicator 
		{
			get {return (this.mStandingInstructionIndicator);}
			set {this.bStandingInstructionIndicator = true ; this.mStandingInstructionIndicator = value; }
		
		}
		public DateTime StandingInstructionExecDate 
		{
			get {return (this.mSIExecDate);}
			set {this.bSIExecDate = true ; this.mSIExecDate = value; }
		
		}
		public bool StandingInstructionPledge
		{
			get{return this.mStandingInstructionPledge;}
			set{this.bStandingInstructionPledge = true ; this.mStandingInstructionPledge = value; }
		}
		public string TaxDeductStatus
		{
			get{return (this.mTaxDeductStatus );	}
			set{this.mTaxDeductStatus = value ; this.bTaxDeductStatus = true ; }				
		
		}

		public string RBIReferenceNumber 
		{
			get{return (this.mRBIReferenceNumber );	}
			set{this.mRBIReferenceNumber = value ; this.bRBIReferenceNumber = true ; }				
		}
		public DateTime RBIApprovalDate
		{
			get{return (this.mRBIApprovalDate  );	}
			set{this.mRBIApprovalDate = value ; this.bRBIApprovalDate  = true ; }				
		}

		public string PMLAStaffAccount 
		{
			get {return (this.mPMLAStaffAccount);}
			set { this.mPMLAStaffAccount = value; this.bPMLAStaffAccount = true ; }
		}

		public string PMLAHouseAccount 
		{
			get {return (this.mPMLAHouseAccount);}
			set { this.mPMLAHouseAccount = value; this.bPMLAHouseAccount = true ; }
		}
		
		public string PMLAAcctWithSuspBackground 
		{
			get {return (this.mPMLAAcctWithSuspBackground);}
			set { this.mPMLAAcctWithSuspBackground = value; this.bPMLAAcctWithSuspBackground = true ; }
		}

		public string PMLAClientWithSpecialCategory 
		{
			get 
			{
				return (this.mPMLAClientWithSpecialCategory);
			}
			set 
			{ 
				this.mPMLAClientWithSpecialCategory = value; 
				this.bPMLAClientWithSpecialCategory = true ; 
			} 
		}
		public string PMLACircularTradingAccts 
		{
			get {return (this.mPMLACircularTradingAccts);}
			set {this.mPMLACircularTradingAccts = value; this.bPMLACircularTradingAccts = true ; }
		}

		public string PMLAEstabishedBussEntitiesAccts
		{
			get {return (this.mPMLAEstabishedBussEntitiesAccts);}
			set { this.mPMLAEstabishedBussEntitiesAccts = value; this.bPMLAEstabishedBussEntitiesAccts = true ;}
		}

		public string PMLAOtherAccts
		{
			get {return (this.mPMLAOtherAccts);}
			set {this.mPMLAOtherAccts = value; this.bPMLAOtherAccts = true ; }
		}

		public string PMLARemarks 
		{
			get{return (this.mPMLARemarks );	}
			set{this.mPMLARemarks = value ; this.bPMLARemarks = true ; }				
		}
		
		
		public string GroupName
		{
			get {return (this.mGroupName);}
			set {this.mGroupName = value; this.bGroupName = true ; }
		}		
		public string CompressedMail
		{
			get {return (this.mCompressedMail);}
			set {this.mCompressedMail = value; this.bCompressedMail = true ; }
		}
		public string ReportFormat
		{
			get {return (this.mReportFormat);}
			set {this.mReportFormat = value; this.bReportFormat = true ; }
		}
		public string SignedPDF
		{
			get {return (this.mSignedPDF);}
			set {this.mSignedPDF = value; this.bSignedPDF = true ; }
		}
		public string EncryptedPDF
		{
			get {return (this.mEncryptedPDF);}
			set {this.mEncryptedPDF = value; this.bEncryptedPDF = true ; }
		}

		public string FirstHolderAuthFlag
		{
			get {return (this.sFirstHolderAuthFlag);}
			set {this.sFirstHolderAuthFlag = value; this.bFirstHolderAuthFlag = true ; }
		}
		public string SecondHolderAuthFlag
		{
			get {return (this.sSecondHolderAuthFlag);}
			set {this.sSecondHolderAuthFlag = value; this.bSecondHolderAuthFlag = true ; }
		}
		public string ThirdHolderAuthFlag
		{
			get {return (this.sThirdHolderAuthFlag);}
			set {this.sThirdHolderAuthFlag = value; this.bThirdHolderAuthFlag = true ; }
		}
		public string IFSC
		{
			
			get {return (this.sIFSC);}
			set {this.sIFSC = value; this.bIFSC = true ; }
		}
		public string CommodityFlag
		{
			get {return (this.sCommodityFlag);}
			set {this.sCommodityFlag = value; this.bCommodityFlag = true ; }
		}
		
		public string FranchiseCode 
		{
			get{return (this.mFranchiseCode );	}
			set{this.mFranchiseCode = value ; this.bFranchiseCode = true ; }				
		}

		public string BSDA 
		{
			get{return this.mBSDA;}
			set{this.mBSDA = value;}				
		}

        public string NonVoluntaryBSDA
        {
            get { return mNonVoluntaryBSDA; }
            set { this.mNonVoluntaryBSDA = value; }
        }
        public string CCF
        {
            get { return this.mCCF; }
            set { this.mCCF = value; }
        }

		public string RGESS 
		{
			get{return this.mRGESS;}
			set{this.mRGESS = value;}				
		}

		public string FirstEmailRTA
		{
			get{return this.mFirstEmailRTA;}
			set{this.mFirstEmailRTA = value;}				
		}

		public string SecondEmailRTA
		{
			get{return this.mSecondEmailRTA;}
			set{this.mSecondEmailRTA = value;}				
		}

		public string ThirdEmailRTA
		{
			get{return this.mThirdEmailRTA;}
			set{this.mThirdEmailRTA = value;}				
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

        public string NameAsAadhar
        {
            get { return this.mNameAsAadhar; }
            set { this.mNameAsAadhar = value; }
        }
        public string ShareAadharDetails
        {
            get { return this.mShareAadharDetails; }
            set { this.mShareAadharDetails = value; }
        }
        public string AadharVaultno
        {
            get { return this.mAadharVaultNo; }
            set { this.mAadharVaultNo = value; }
        }
        public string VID
        {
            get { return this.mVID; }
            set { this.mVID = value; }
        }

        //public string KartaName
        //{
        //    get { return this.mKartaName; }
        //    set { this.mKartaName = value; }
        //}
        public string KartafatherName
        {
            get { return this.mKartafatherName; }
            set { this.mKartafatherName = value; }
        }
        public string KaratGender
        {
            get { return this.mKaratGender; }
            set { this.mKaratGender = value; }
        }
        public DateTime KartaDateofbirth
        {
            get { return this.mKartaDateofbirth; }
            set {this.bKaratDOB=true; this.mKartaDateofbirth = value;  }
        }
        public string kartaPAN
        {
            get { return this.mkartaPAN; }
            set { this.mkartaPAN = value; }
        }
        public string karatAdharId
        {
            get { return this.mkaratAdharId; }
            set { this.mkaratAdharId = value; }
        }

        public string karataVID
        {
            get { return this.mkarataVID; }
            set { this.mkarataVID = value; }
        }

        public string karataAdharvaultno
        {
            get { return this.mkarataAdharvaultno; }
            set { this.mkarataAdharvaultno = value; }
        }

		#endregion  

		protected eDPBOS.eBOSException mLastError = new eBOSException();
		protected DateTime  LastModificationTimeStamp;
		public eDPBOS.eBOSException LastError{
			get{return(this.mLastError );}
			set{this.mLastError =  value ; }
		}
				
		protected System.Data.SqlClient.SqlConnection mConn;
		protected System.Data.SqlClient.SqlConnection mConnNSDL;
		protected System.Data.SqlClient.SqlTransaction oTrans = null;
		public  System.Data.SqlClient.SqlConnection dataConnection 
		{
			get {return(this.mConn );}
			set {mConn = value ;}
		}
		public  System.Data.SqlClient.SqlConnection dataConnectionNSDL 
		{
			get {return(this.mConnNSDL  );}
			set {this.mConnNSDL = value ;}
		}
		public  System.Data.SqlClient.SqlTransaction Transaction
		{
			get {return(this.oTrans );}
			set {oTrans = value ;}
		}
		
		private System.ComponentModel.Container components = null;		
		public eDPBOSClient(System.ComponentModel.IContainer container)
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

		public eDPBOSClient()
		{
			/// <summary>
			/// Required for Windows.Forms Class Composition Designer support
			/// </summary>
			InitializeComponent();

			//
			// TODO: Add any constructor code after InitializeComponent call
			//
		}			

		abstract public bool Update();		
		abstract public bool Update(string sUserId);

        abstract public bool Update(string sUserId, ref string Account_Id, ref string ErrMsg);


        abstract public bool Initialise();
		public eDPBOS.eBOSException GetLastError()	
		{
			return(this.mLastError); 
		}


		public bool LoadChargesBankDetails()
		{	
		
			System.Data.SqlClient.SqlCommand  oCommand = new SqlCommand("getClientChargesBnkDetails", this.mConnNSDL);
			oCommand.CommandType  = System.Data.CommandType.StoredProcedure;                            			
			SqlDataReader oRdr = null;    
			try
			{					
				
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.VarChar);					
				outParameter.Direction = ParameterDirection.Output;
				outParameter.Size = 2000; 				
				oCommand.Parameters.Add(outParameter);	
				oCommand.Parameters.Add(new SqlParameter("@clientId",SqlDbType.VarChar));							
				oCommand.Parameters["@clientId"].Value = this.mClient ;												
				oRdr = oCommand.ExecuteReader();
				int countRecords = 0;					
				while(oRdr.Read())
					{		
					
						Bank cBank = new  Bank();
						cBank.BankCode = oRdr["BRANCH_CODE"].ToString();
						cBank.Name	   = oRdr["BRANCH_NAME"].ToString();
						cBank.MICR = oRdr["MICR"].ToString() ;						
						cBank.AccountType = oRdr["CHARGE_BANK_ACCT_TYPE"].ToString() ;
						cBank.AccountNumber= oRdr["CHARGE_BANK_ACCT_NO"].ToString() ;												
						cBank.Address1 = oRdr["ADDRESS1"].ToString() ;				
						cBank.Address2 = oRdr["ADDRESS2"].ToString() ;				
						cBank.Address3 = oRdr["ADDRESS3"].ToString() ;
						cBank.PIN = oRdr["PIN"].ToString();


						this.ChargesBank = cBank;
                        this.AcctID =oRdr["ACCT_ID"].ToString() ;	
						this.FirstHolderName = oRdr["FIRST_HOLDER_NAME"].ToString() ;	
						this.SecondHolderName = oRdr["SECOND_HOLDER_NAME"].ToString() ;	
						this.ThirdHolderName = oRdr["THIRD_HOLDER_NAME"].ToString() ;	
						countRecords ++ ;
					}
				
				if (countRecords==0)
				{
				
					throw new ApplicationException("No records Found");								
				}
				//string ProcRetVal = oCommand.Parameters["@retValue"].Value.ToString();				
				oRdr.Close(); 
				return true ;

			}
			catch (Exception ex)
			{				
				
				this.mLastError.Message = ex.Message ; 														
				this.mLastError.Details = ex ; 				
				return false;
			}			

		}
		
		
		public DateTime GetLastModTimeStamp()
		{
			SqlCommand oCom = new SqlCommand();				
			string otherDetails = "";			
			otherDetails = "SELECT LAST_MODIFIED_ON FROM BO_CLIENT_MASTER WHERE ACCT_ID = '" + this.mAcctID +"'";		
			try 
			{				
				DateTime lastModifiedDate = new DateTime() ;
				oCom.CommandText =  otherDetails ;
				oCom.Connection = this.mConnNSDL ;
				oCom.Transaction = this.oTrans ;
				if (oCom.ExecuteScalar()== System.DBNull.Value)
				lastModifiedDate = System.DateTime.MinValue;
				else 
				lastModifiedDate = (DateTime)oCom.ExecuteScalar();				

				return (lastModifiedDate);
			}
			catch (Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00050.3") ;  
				this.mLastError.Details = ex ; 				
				return(DateTime.MinValue);
			}

		}

		public DateTime GetLastModTimeStampNew()
		{
			SqlCommand oCom = new SqlCommand();				
			string otherDetails = "";			
			otherDetails = "SELECT LAST_MODIFIED_ON FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID = '" + this.mAcctID +"'";		
			try 
			{				
				DateTime lastModifiedDate = new DateTime() ;
				oCom.CommandText =  otherDetails ;
				oCom.Connection = this.mConnNSDL ;
				oCom.Transaction = this.oTrans ;
				if (oCom.ExecuteScalar()== System.DBNull.Value)
					lastModifiedDate = System.DateTime.MinValue;
				else 
					lastModifiedDate = (DateTime)oCom.ExecuteScalar();				

				return (lastModifiedDate);
			}
			catch (Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00050.3") ;  
				this.mLastError.Details = ex ; 				
				return(DateTime.MinValue);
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
	}
}
