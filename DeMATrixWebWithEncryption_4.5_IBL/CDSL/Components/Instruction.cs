using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Data.SqlClient ; 
using eDPBOS.CDSL;

namespace eDPBOS.CDSL
{
	/// <summary>
	/// Summary description for Instruction.
	/// </summary>
	public abstract class Instruction : System.ComponentModel.Component
	{
		private int mLockCode ;	
		private DateTime mLockReleasedate ;	
		protected string mLockDescrioption ;
		protected string mLastError ;
		protected SqlConnection  mConnCdsl;
		protected SqlConnection  mSysConn;
		protected string mInstId;
		protected string mInstCode;
		protected string mSlipSeries;
		protected string mSlipNo;
		protected int mSlipSrNo;
		protected int mInstNo;
		protected DateTime mBusinessDate;
		protected long mClientId;
		protected string mIsin;
		protected decimal mQuantity;
		protected decimal mQuantityPerCertificate;
		protected string mLockinId;
		protected decimal mPledgeValuation;
		protected string mRemarks;
		protected string mRejReasonCode;
		protected int mCdasRejReasonCode;
		protected string mIsBillable;
		protected int mBoStatus;
		protected string mEntryBy;
		protected DateTime mEntryOn;
		protected string mAuthorisedBy;
		protected DateTime mAuthorisedOn;
		protected string mAuthorisedBy2;
		protected DateTime mAuthorisedOn2;
		protected string mLastModifiedBy;
		protected DateTime mLastModifiedOn;
		protected long mTargetClientId;
		protected string mAllUnits;
		protected string mRBIReferenceNo;
        protected string mDocType;

        //added for pledge
        protected string mPledgeidentifier;
        protected int mExchangeid;
        protected string mUCC_id;
        protected string mSegment_ID;
        protected int mCC_ID;
        protected string mCM_ID;
        protected string mTM_ID;
        protected string mCP_ID;
        protected string mEntity_Identifier;
        protected Int64 mMargin_Pledge_Sequence_Number;
        //public string mPledge_confiscation_amount;

        //


        public class InstructionCodes
		{
			public const string DEMAT = "A";
			public const string REMAT = "B"; 
			/*
						public const string OFF_MARKET = "X"; 
						public const string ON_MARKET = "Y"; 
						public const string PLEDGE_CONFIRMATION = "M";
						public const string	PLEDGE_INVOCATION_CONFIRMATION="N";
			*/
			public const string EARLY_PAYIN = "P"; 
			public const string OFF_MARKET = "M"; 
			public const string ON_MARKET = "N"; 
			public const string PLEDGE_CONFIRMATION = "G";
			public const string	PLEDGE_INVOCATION_CONFIRMATION="Q";

			public const string REPURCHASE = "W"; 			
			public const string INTER_SETTLEMENT = "C";
			public const string INTER_DEPOSITORY = "D";
			public const string ACCOUNT_TRANSFER = "E";
			public const string PLEDGE_INITIATION = "F";
			public const string DELIVERY_OUT = "G";
			public const string PLEDGE_CLOSURE = "K";
			public const string PLEDGE_INVOCATION ="L";
			public const string CM_POOL_TRANSFER ="V";
			
			public const string PLEDGE_CLOSURE_CONFIRMATION="O";

		}
		public class InstructionStatus
		{
			public const string REGISTERED_AT_BO= 	"1000";
			public const string CAPTURED_AT_BO= "1001";
			public const string RELEASED_AT_BO="1002";
			public const string CANCELLED_AT_BO="1003";
			public const string REJECTED_AT_BO="1013";			
			public const string EXPORTED_TO_DPM="1004";
			public const string EXPORTED_TO_HO="1005";
			public const string REJECTED_BY_DPM_IMPORT="1006"; 
			public const string REJECTED_BY_CDS_IMPORT="1006"; 
			public const string CAPTURED_AT_DPM	="1007";
			public const string MODIFIED_AND_RELEASED="1008";
			public const string STATIONARY_IN_USE="1009";
			public const string STATIONARY_OVER	="1010";
			public const string PENDING_FOR_DOUBLE_AUTHORISATION="1011";
			public const string PENDING_FOR_AUTHORISATION_AT_HO	="1012";		

		}
		
		/*public class InstructionCodes
		{
			public const string DEMAT = "A";
			public const string REMAT = "B"; 
			public const string PLEDGE_INITIATION = "F";
			public const string PLEDGE_CLOSURE = "K";
			public const string PLEDGE_INVOCATION ="L";
			public const string INTER_DEPOSITORY="D";
			public const string OFF_MARKET="M";
			public const string ON_MARKET="N";
			public const string PLEDGE_CONFIRMATION = "C";
			public const string	PLEDGE_INVOCATION_CONFIRMATION="I";
			public const string PLEDGE_CLOSURE_CONFIRMATION="O";
			public const string REPURCHASE = "W";
		}
		
		public class InstructionStatus
		{
			public enum InstructionStatusCodes
			{
				REGISTERED_AT_BO=1000,
				CAPTURED_AT_BO= 1001,
				RELEASED_AT_BO=1002,
				CANCELLED_AT_BO=1003,
				EXPORTED_TO_DPM=1004,
				EXPORTED_TO_HO=1005,
				REJECTED_BY_DPM_IMPORT=1006,
				CAPTURED_AT_DPM	=1007,
				MODIFIED_AND_RELEASED=1008,
				STATIONARY_IN_USE=1009,
				STATIONARY_OVER	=1010,
				PENDING_FOR_DOUBLE_AUTHORISATION=1011,
				PENDING_FOR_AUTHORISATION_AT_HO	=1012		
			}
		}*/
		public int LockCode  
		{
			get {return mLockCode;}
			set {mLockCode = value;}
		}
        public string DocType
        {
            get { return mDocType; }
            set { mDocType = value; }
        }
		public  DateTime LockReleasedate 
		{
			get {return mLockReleasedate;}
			set {mLockReleasedate = value;}
		}
		public string LockDescrioption
		{
			get	{return mLockDescrioption;}
			set	{mLockDescrioption = value;}
		}
		public string InstId
		{
			get
			{return mInstId;}
			set
			{mInstId = value;}
		}
		public string InstCode
		{
			get
			{return mInstCode;}
			set
			{mInstCode = value;}
		}
		public long TargetClientId
		{
			get{return mTargetClientId;}
			set{mTargetClientId = value;}
		}
		public int InstNo
		{
			get
			{return mInstNo;}
			set
			{mInstNo = value;}
		}
		public string SlipSeries
		{
			get
			{return mSlipSeries;}
			set
			{mSlipSeries = value;}
		}
		public string SlipNo
		{
			get
			{return mSlipNo;}
			set
			{mSlipNo = value;}
		}
		public int SlipSrNo
		{
			get
			{return mSlipSrNo;}
			set
			{mSlipSrNo = value;}
		}
		public DateTime BusinessDate
		{
			get {return mBusinessDate;}
			set {mBusinessDate = value;}
		}
		public long ClientId
		{
			get
			{return mClientId;}
			set
			{mClientId = value;}
		}
		public string Isin
		{
			get
			{return mIsin;}
			set
			{mIsin = value;}
		}
		public decimal Quantity
		{
			get
			{return mQuantity;}
			set
			{mQuantity = value;}
		}
		public decimal QuantityPerCertificate
		{
			get
			{
				return mQuantityPerCertificate;
			}
			set
			{
				mQuantityPerCertificate=value;
			}
		}
		public string LockinId
		{
			get
			{
				return mLockinId;
			}
			set
			{
				mLockinId=value;
			}
		}
		public decimal PledgeValuation
		{
			get
			{return mPledgeValuation;}
			set
			{mPledgeValuation = value;}
		}

		public string RejReasonCode
		{
			get
			{return mRejReasonCode;}
			set
			{mRejReasonCode = value;}
		}
		public int CdasRejReasonCode
		{
			get
			{return mCdasRejReasonCode;}
			set
			{mCdasRejReasonCode = value;}
		}
		public string EntryBy
		{
			get
			{return mEntryBy;}
			set
			{mEntryBy = value;}
		}
	    
		public SqlConnection ConnCdsl
		{
			get {return this.mConnCdsl ; }
			set {this.mConnCdsl = value ;}
		
		} 

		public SqlConnection SysConn
		{
			get {return this.mSysConn ; }
			set {this.mSysConn = value ;}
		
		} 
		public DateTime EntryOn
		{
			get
			{return mEntryOn;}
			set
			{mEntryOn = value;}
		}
		public string AuthorisedBy
		{
			get
			{return mAuthorisedBy;}
			set
			{mAuthorisedBy = value;}
		}
        //public string Pledge_confiscation_amount
        //{
        //    get
        //    { return mPledge_confiscation_amount; }
        //    set
        //    { mPledge_confiscation_amount = value; }
        //}

		public DateTime AuthorisedOn
		{
			get
			{return mAuthorisedOn;}
			set
			{mAuthorisedOn = value;}
		}
		public string AuthorisedBy2
		{
			get
			{return mAuthorisedBy2;}
			set
			{mAuthorisedBy2 = value;}
		}
		public DateTime AuthorisedOn2
		{
			get
			{return mAuthorisedOn2;}
			set
			{mAuthorisedOn2 = value;}
		}
		public string LastModifiedBy
		{
			get
			{return mLastModifiedBy;}
			set
			{mLastModifiedBy = value;}
		}
		public DateTime LastModifiedOn
		{
			get
			{return mLastModifiedOn;}
			set
			{mLastModifiedOn = value;}
		}
		public string IsBillable
		{
			get
			{return mIsBillable;}
			set
			{mIsBillable = value;}
		}
		public string Remarks
		{
			get
			{return mRemarks;}
			set
			{mRemarks = value;}
		}
		public string AllUnits
		{
			get
			{return mAllUnits;}
			set
			{mAllUnits = value;}
		}
		public int BoStatus
		{
			get
			{return mBoStatus;}
			set
			{mBoStatus = value;}
		}
		
		public string RBIReferenceNo
		{
			get {return mRBIReferenceNo;}
			set {mRBIReferenceNo = value;}
		}
			
		
		/// <summary>
		/// Required designer variable.
		/// </summary>
		private System.ComponentModel.Container components = null;

		public string GetLastError()
		{
			return this.mLastError ; 
		}

		public void  ClearError()
		{
			this.mLastError  =""; 
		}
        //addedby kiran for pledge

        public string Pledgeidentifier
        {
            get { return mPledgeidentifier; }
            set { mPledgeidentifier = value; }
        }

        public int Exchangeid
        {
            get { return mExchangeid; }
            set { mExchangeid = value; }
        }
        public string UCC_id
        {
            get { return mUCC_id; }
            set { mUCC_id = value; }
        }
        public string Segment_ID
        {
            get { return mSegment_ID; }
            set { mSegment_ID = value; }
        }
        public int CC_ID
        {
            get { return mCC_ID; }
            set { mCC_ID = value; }
        }
        public string CM_ID
        {
            get { return mCM_ID; }
            set { mCM_ID = value; }
        }
        public string TM_ID
        {
            get { return mTM_ID; }
            set { mTM_ID = value; }
        }

        public string CP_ID
        {
            get { return mCP_ID; }
            set { mCP_ID = value; }
        }
        
        //public string Entity_Identifier
        //{
        //    get { return mEntity_Identifier; }
        //    set { mEntity_Identifier = value; }
        //}
        public Int64 Margin_Pledge_Sequence_Number
        {
            get { return mMargin_Pledge_Sequence_Number; }
            set { mMargin_Pledge_Sequence_Number = value; }
        }


        //

		public Instruction(System.ComponentModel.IContainer container)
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

		public Instruction()
		{
			/// <summary>
			/// Required for Windows.Forms Class Composition Designer support
			/// </summary>
			InitializeComponent();

			//
			// TODO: Add any constructor code after InitializeComponent call
			//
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
		public abstract  bool Initialise()	;	
		
		#endregion
	}
}
