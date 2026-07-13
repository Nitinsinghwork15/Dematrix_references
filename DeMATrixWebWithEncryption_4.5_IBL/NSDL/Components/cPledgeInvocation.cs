using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Data.SqlClient;

namespace eDPBOS.NSDL
{
	/// <summary>
	/// Summary description for cPledgeInvocation.
	/// </summary>
	public class cPledgeInvocation : Instruction 
	{
		private SqlConnection mConn;
		private SqlConnection mConnNsdl;

		private long mPledgeNo;
		private long mInstrNo ;
		private int mPledgorClientId; 
		private string mPledgorDpId ;
		private string mPledgePosition ;
		private string mAgreementNumber ;
		private string mTransType ;
		private DateTime mLockReleasedate ;
		private DateTime mClosureDate;
		private Decimal mPendingQty ;
		private Decimal mInvokedQty ;
		private Decimal mPledgeQty;
		private string mLockReason ;		
		private DateTime mExecutionDate ;
		private string mRemark ; 
		private string mRejectionReasonCode ;
        private string mConsideration;
        private string mStampDutyPaymentIndicator;
        private Int64 mOriginalOrderRefNo;
        private string mPledgeRepledgeInd;
        private int mChannelInd;

		# region public properties 
		public long PledgeNo
		{
			get {return mPledgeNo; }
			set {mPledgeNo = value;}
		}
		public  long InstrNo 
		{
			get {return mInstrNo;}			
			set {mInstrNo = value;}
		}

		public  int PledgorClientId
		{
			get {return mPledgorClientId ;}
			set {mPledgorClientId = value;}
		}
		public  string PledgorDpId 
		{
			get {return mPledgorDpId ;}
			set {mPledgorDpId = value;}
		}
		public  string PledgePosition 
		{
			get {return mPledgePosition;}
			set {mPledgePosition = value;}
		}
		public  string AgreementNumber 
		{
			get {return mAgreementNumber;}
			set {mAgreementNumber = value;}
		}
		public  string TransType 
		{
			get {return mTransType;}
			set {mTransType = value;}
		}
		public  DateTime LockReleasedate 
		{
			get {return mLockReleasedate;}
			set {mLockReleasedate = value;}
		}
		public  DateTime ClosureDate
		{
			get {return mClosureDate;}
			set {mClosureDate = value;}
		}
		public  Decimal InvokeQty
		{
			get {return mInvokedQty ;}
			set {mInvokedQty = value;}
		}
		public  Decimal PendingQty
		{
			get {return mPendingQty;}
			set {mPendingQty = value;}
		}
		public  Decimal PledgeQty
		{
			get {return mPledgeQty ;}
			set {mPledgeQty = value;}
		}

		public  string LockReason 
		{
			get {return mLockReason;}
			set {mLockReason = value;}
		}
		
		public  DateTime ExecutionDate 
		{
			get {return mExecutionDate;}
			set {mExecutionDate = value;}
		}
		public  string Remark  
		{
			get {return mRemark;}
			set {mRemark = value;}
		}
		public  string RejectionReasonCode  
		{
			get {return mRejectionReasonCode;}
			set {mRejectionReasonCode = value;}
		}
        public string InstConsideration {
            get { return mConsideration; }
            set { mConsideration = value; }
        }
        public string StampDutyPaymentIndicator
        {
            get { return mStampDutyPaymentIndicator; }
            set { mStampDutyPaymentIndicator = value; }
        }       
        //Added by Abhilash
        public Int64 OriginalOrderRefNo
        {
            get { return mOriginalOrderRefNo; }
            set { mOriginalOrderRefNo = value; }
        }
        public string PledgeRepledgeInd
        {
            get { return mPledgeRepledgeInd; }
            set { mPledgeRepledgeInd = value; }
        }
        public int ChannelInd
        {
            get { return mChannelInd; }
            set { mChannelInd = value; }
        }

        #endregion
        #region Initialise()
        public override bool Initialise()
		{
			SqlCommand oCommand = new SqlCommand ();
			oCommand.Connection = this.NsdlConn ;
			System.Data.SqlClient.SqlDataReader oReader = null; 
			try 
			{
				oCommand.CommandText  = "SELECT * FROM PLEDGE_INVOCATION with(index(PK_PLEDGE_INVOCATION),nolock) "
					+ " WHERE INST_ID  = '" + this.mInstId+"'" ;
				oReader =   oCommand.ExecuteReader();

				while (oReader.Read())
				{	
					if (oReader["INST_ID"]!= System.DBNull.Value)  
						this.InstId = oReader["INST_ID"].ToString();
					else
						this.InstId = "";				

					//------------------
					if (oReader["SLIP_SERIES"]!= System.DBNull.Value) 
						this.SlipSeries = oReader["SLIP_SERIES"].ToString();
					else
						this.SlipSeries = "";
					if (oReader["SLIP_NO"]!= System.DBNull.Value) 
						this.SlipNo = oReader["SLIP_NO"].ToString();
					else
						this.SlipNo = "";

					if (oReader["SLIP_SR_NO"]!= System.DBNull.Value) 
						this.SlipSrNo = System.Int32.Parse (oReader["SLIP_SR_NO"].ToString());
					else
						this.SlipSrNo = -1;

					if (oReader["INSTRUCTION_NO"]!= System.DBNull.Value) 
						this.mInstrNo  = System.Int64.Parse (oReader["INSTRUCTION_NO"].ToString());
					else
						this.mInstrNo = -1;

					if (oReader["PLEDGE_NO"]!= System.DBNull.Value) 
						this.mPledgeNo  = System.Int64.Parse (oReader["PLEDGE_NO"].ToString());
					else
						this.mPledgeNo= -1;

					//------------------

					if (oReader["PLEDGOR_CLIENT_ID"]!= System.DBNull.Value) 
						this.mPledgorClientId = System.Int32.Parse (oReader["PLEDGOR_CLIENT_ID"].ToString());
					else
						this.mPledgorClientId= -1;							
								
					if (oReader["PLEDGOR_DP_ID"]!= System.DBNull.Value) 
						this.mPledgorDpId   = oReader["PLEDGOR_DP_ID"].ToString();
					else
						this.mPledgorDpId = "";
//--
				
					if (oReader["PLEDGED_POSITION"]!= System.DBNull.Value) 
						this.mPledgePosition  = oReader["PLEDGED_POSITION"].ToString();
					else
						this.mPledgePosition  = "";

				
					if (oReader["AGREEMENT_NO"]!= System.DBNull.Value) 
						this.mAgreementNumber = oReader["AGREEMENT_NO"].ToString();
					else
						this.mAgreementNumber  = "";

				
					if (oReader["TRANS_TYPE"]!= System.DBNull.Value) 
						this.mTransType  = oReader["TRANS_TYPE"].ToString();
					else
						this.mTransType  = "";

					if (oReader["PLEDGE_QUANTITY"]!= System.DBNull.Value) 
						this.mPledgeQty  = System.Decimal.Parse(oReader["PLEDGE_QUANTITY"].ToString());
					else
						this.mPledgeQty = 0;

				
					if (oReader["INVOKE_QUANTITY"]!= System.DBNull.Value) 
						this.mInvokedQty  = System.Decimal.Parse(oReader["INVOKE_QUANTITY"].ToString());
					else
						this.mInvokedQty = 0;

				
					if (oReader["PENDING_QUANTITY"]!= System.DBNull.Value) 
						this.mPendingQty  = System.Decimal.Parse (oReader["PENDING_QUANTITY"].ToString());
					else
						this.mPendingQty = 0;

				
					if (oReader["LOCK_REASON"]!= System.DBNull.Value) 
						this.mLockReason  = oReader["LOCK_REASON"].ToString();
					else
						this.mLockReason  = "";
				
					if (oReader["REJ_REASON_CODE"]!= System.DBNull.Value) 
						this.mRejectionReasonCode = oReader["REJ_REASON_CODE"].ToString();
					else
						this.mRejectionReasonCode = "";
				
					if (oReader["BO_STATUS"]!= System.DBNull.Value) 
						this.mBoStatus  = System.Int32.Parse (oReader["BO_STATUS"].ToString());
					else
						this.mBoStatus = -1;
					//-----------
					if (oReader["DPM_REASON_CODE"]!= System.DBNull.Value) 
						this.DpmRejReasonCode = oReader["DPM_REASON_CODE"].ToString();
					else
						this.DpmRejReasonCode = "";
					//-----------

					//----------------------------

					if (oReader["STATUS_CHANGE_DATE_TIME"]!= System.DBNull.Value) 
						this.mStatusChangeDateTime  = System.DateTime.Parse(oReader["STATUS_CHANGE_DATE_TIME"].ToString());
					else
						this.mStatusChangeDateTime  = System.DateTime.MinValue;

					if (oReader["LOCK_RELEASE_DATE"]!= System.DBNull.Value) 
						this.mLockReleasedate  = System.DateTime.Parse(oReader["LOCK_RELEASE_DATE"].ToString());
					else
						this.mLockReleasedate  = System.DateTime.MinValue;


					if (oReader["CLOSURE_DATE"]!= System.DBNull.Value) 
						this.mClosureDate  = System.DateTime.Parse(oReader["CLOSURE_DATE"].ToString());
					else
						this.mClosureDate = System.DateTime.MinValue;


					if (oReader["EXECUTION_DATE"]!= System.DBNull.Value) 
						this.mExecutionDate  = System.DateTime.Parse(oReader["EXECUTION_DATE"].ToString());
					else
						this.mExecutionDate  = System.DateTime.MinValue;

					if (oReader["CLIENT_ID"]!= System.DBNull.Value) 
						this.mClientId = System.Int32.Parse(oReader["CLIENT_ID"].ToString());
					else
						this.mClientId = -1;

					if (oReader["ISIN"]!= System.DBNull.Value) 
						this.mIsin = oReader["ISIN"].ToString();
					else
						this.mIsin = "";				

					if (oReader["BUSINESS_DATE"]!= System.DBNull.Value) 
						this.mBusinessDate  = System.DateTime.Parse(oReader["BUSINESS_DATE"].ToString());
					else
						this.mBusinessDate  = System.DateTime.MinValue;
					
					
					if (oReader["REMARKS"]!= System.DBNull.Value) 
						this.mRemarks = oReader["REMARKS"].ToString();
					else
						this.mRemarks = "";

					if (oReader["IS_BILLABLE"]!= System.DBNull.Value) 
						this.mIsBillable  = oReader["IS_BILLABLE"].ToString();
					else
						this.mIsBillable  = "";

					if (oReader["LAST_MODIFIED_BY"]!= System.DBNull.Value) 
						this.mLastModifiedBy = oReader["LAST_MODIFIED_BY"].ToString();
					else
						this.mLastModifiedBy = "";

					if (oReader["LAST_MODIFIED_ON"]!= System.DBNull.Value) 
						this.mLastModifiedOn = (DateTime)oReader["LAST_MODIFIED_ON"];
					else
						this.mLastModifiedOn = System.DateTime.MinValue;

                    if (oReader["INST_CONSIDERATION"] != System.DBNull.Value)
                        this.mConsideration = oReader["INST_CONSIDERATION"].ToString();
                    else
                        this.mConsideration = "";

                    this.mStampDutyPaymentIndicator = oReader["STAMP_DUTY_PAYMENT_INDICATOR"].ToString();

                    //Added by Abhilash
                    if (oReader["ORIGINAL_ORDER_REFERENCE"] != System.DBNull.Value)
                        this.OriginalOrderRefNo = System.Int64.Parse(oReader["ORIGINAL_ORDER_REFERENCE"].ToString());
                    else
                        this.OriginalOrderRefNo = 0;

                    if (oReader["MARGIN_PLEDGE_REPLEDGE_INDICATOR"] != System.DBNull.Value)
                        this.PledgeRepledgeInd = oReader["MARGIN_PLEDGE_REPLEDGE_INDICATOR"].ToString();
                    else
                        this.PledgeRepledgeInd = "";
                    if (oReader["CHANNEL_INDICATOR"] != System.DBNull.Value)
                        this.ChannelInd = System.Int32.Parse(oReader["CHANNEL_INDICATOR"].ToString());
                    else
                        this.ChannelInd = 0;

                }
				oReader.Close(); 
				return true ;
			}
			catch (Exception ex)	
			{
				if(oReader != null)
					oReader.Close();
				this.mLastError = ex.Message ;
				return false;
			
			}

		}
		# endregion 
		private System.ComponentModel.Container components = null;

		public cPledgeInvocation(System.ComponentModel.IContainer container)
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

		public cPledgeInvocation()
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
		#endregion
	}
}
