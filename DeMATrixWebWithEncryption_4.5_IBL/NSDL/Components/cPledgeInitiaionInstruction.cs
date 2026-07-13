using System;
using System.ComponentModel;
using System.Data.SqlClient;
using System.Collections;
using System.Diagnostics;

namespace eDPBOS.NSDL
{
	/// <summary>
	/// Summary description for cPledgeInitiaionInstruction.
	/// </summary>
	public class cPledgeInitiaionInstruction :Instruction 
	{
		/// <summary>
		/// Required designer variable.
		/// </summary>
		/// 
		# region  member variable declaration 
		private long mInstrNo;
		private int mPledgeeClientId;
		private int mLockReason;
		private DateTime mLockReleaseDate;
		private string mPledgeeDpId ;
		private string mPledgePosition ;
		private string mAgreementNumber ;
		private string mTransType ;
	
		private DateTime mClosureDate;
		private Decimal mPledgeQtty ;
		private Decimal mClosedQtty ;
		private Decimal mInvokedQtty ;
		//private string mLockReason ;		
		private DateTime mExecutionDate ;
		private string mRemark ; 
		private string mRejectionReasonCode ;

        private Int64 mOriginalOrderRefNo;
        private string mTMID;
        private string mCMID;
        private string mCCID;
        private string mUCCCode;
        private string mCPCode;
        private string mPledgeRepledgeInd;
        private string mExchangeCode;
        private string mSegment;
        private int mChannelInd;
        private string mOriginalOrderDPID;
        #endregion

        #region public properties 

        public  long InstrNo
		{
			get {return mInstrNo;}			
			set {mInstrNo = value;}
		}

		public  int PledgeeClientId
		{
			get {return mPledgeeClientId;}
			set {mPledgeeClientId = value;}
		}
		public  int LockReason
		{
			get {return mLockReason;}
			set {mLockReason = value;}
		}
		public  string PledgeeDpId 
		{
			get {return mPledgeeDpId;}
			set {mPledgeeDpId = value;}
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
			get {return mLockReleaseDate;}
			set {mLockReleaseDate = value;}
		}
		public  DateTime ClosureDate
		{
			get {return mClosureDate;}
			set {mClosureDate = value;}
		}
		public  Decimal PledgeQtty 
		{
			get {return mPledgeQtty;}
			set {mPledgeQtty = value;}
		}
		public  Decimal ClosedQtty 
		{
			get {return mClosedQtty;}
			set {mClosedQtty = value;}
		}
		public  Decimal InvokedQtty 
		{
			get {return mInvokedQtty;}
			set {mInvokedQtty = value;}
		}
		/*
		public  string LockReason 
		{
			get {return mLockReason;}
			set {mLockReason = value;}
		}*/
		
		public  DateTime ExecutionDate 
		{
			get {return mExecutionDate;}
			set {mExecutionDate = value;}
		}		
		public  string RejectionReasonCode  
		{
			get {return mRejectionReasonCode;}
			set {mRejectionReasonCode = value;}
		}
        //Added by kajal
        public Int64 OriginalOrderRefNo
        {
            get { return mOriginalOrderRefNo; }
            set { mOriginalOrderRefNo = value; }
        }
        public string TMID
        {
            get { return mTMID; }
            set { mTMID = value; }
        }
        public string CMID
        {
            get { return mCMID; }
            set { mCMID = value; }
        }
        public string CCID
        {
            get { return mCCID; }
            set { mCCID = value; }
        }
        public string UCCCode
        {
            get { return mUCCCode; }
            set { mUCCCode = value; }
        }
        public string CPCode
        {
            get { return mCPCode; }
            set { mCPCode = value; }
        }
        public string PledgeRepledgeInd
        {
            get { return mPledgeRepledgeInd; }
            set { mPledgeRepledgeInd = value; }
        }
        public string ExchangeCode
        {
            get { return mExchangeCode; }
            set { mExchangeCode = value; }
        }
        public string Segment
        {
            get { return mSegment; }
            set { mSegment = value; }
        }
        public int ChannelInd
        {
            get { return mChannelInd; }
            set { mChannelInd = value; }
        }
        public string OriginalOrderDPID
        {
            get { return mOriginalOrderDPID; }
            set { mOriginalOrderDPID = value; }
        }
        //end
        #endregion


        #region Initialise()
        public override bool Initialise()
		{
			SqlCommand oCommand = new SqlCommand ();
			oCommand.Connection = this.NsdlConn ;
			System.Data.SqlClient.SqlDataReader oReader = null; 
			try 
			{
				oCommand.CommandText  = "SELECT * FROM PLEDGE_INSTRUCTION with(index(PK_PLEDGE_INSTRUCTION),nolock)"
					+ " WHERE INST_ID  = '" + this.mInstId.Trim() +"'" ;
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
						this.InstrNo = System.Int64.Parse (oReader["INSTRUCTION_NO"].ToString());
					else
						this.InstrNo = -1;
					//------------------

					if (oReader["PLEDGEE_CLIENT_ID"]!= System.DBNull.Value) 
						this.mPledgeeClientId = System.Int32.Parse (oReader["PLEDGEE_CLIENT_ID"].ToString());
					else
						this.mPledgeeClientId = -1;							
								
 //---
					if (oReader["LOCK_REASON"]!= System.DBNull.Value) 
						this.mLockReason = System.Int32.Parse (oReader["LOCK_REASON"].ToString());
					else
						this.mLockReason = -1;							
					

					if (oReader["PLEDGEE_DP_ID"]!= System.DBNull.Value) 
						this.mPledgeeDpId  = oReader["PLEDGEE_DP_ID"].ToString();
					else
						this.mPledgeeDpId  = "";

				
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

				
					if (oReader["PLEDGE_QTY"]!= System.DBNull.Value) 
						this.mPledgeQtty  = System.Decimal.Parse(oReader["PLEDGE_QTY"].ToString());
					else
						this.mPledgeQtty = 0;

				
					if (oReader["CLOSED_QTY"]!= System.DBNull.Value) 
						this.mClosedQtty  = System.Decimal.Parse (oReader["CLOSED_QTY"].ToString());
					else
						this.mClosedQtty = 0;

				
					if (oReader["INVOKED_QTY"]!= System.DBNull.Value) 
						this.mInvokedQtty  = System.Decimal.Parse (oReader["INVOKED_QTY"].ToString());
					else
						this.mInvokedQtty  = 0;
				
					/*
					if (oReader["LOCK_REASON"]!= System.DBNull.Value) 
						this.mLockReason  = oReader["LOCK_REASON"].ToString();
					else
						this.mLockReason  = "";
					*/
					if (oReader["REJ_REASON_CODE"]!= System.DBNull.Value) 
						this.mRejectionReasonCode = oReader["REJ_REASON_CODE"].ToString();
					else
						this.mRejectionReasonCode = "";
				
					if (oReader["BO_STATUS"]!= System.DBNull.Value) 
						this.mBoStatus  = System.Int32.Parse (oReader["BO_STATUS"].ToString());
					else
						this.mBoStatus = -1;

	//----------------------------

					if (oReader["STATUS_CHANGE_DATE_TIME"]!= System.DBNull.Value) 
						this.mStatusChangeDateTime  = System.DateTime.Parse(oReader["STATUS_CHANGE_DATE_TIME"].ToString());
					else
						this.mStatusChangeDateTime  = System.DateTime.MinValue;

					if (oReader["LOCK_RELEASE_DATE"]!= System.DBNull.Value) 
						this.mLockReleaseDate = System.DateTime.Parse(oReader["LOCK_RELEASE_DATE"].ToString());
					else
						this.mLockReleaseDate  = System.DateTime.MinValue;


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

//					if (oReader["RELEASE_DATE"]!= System.DBNull.Value) 
//						this.mReleaseDate  = System.DateTime.Parse(oReader["RELEASE_DATE"].ToString());
//					else
//						this.mReleaseDate = System.DateTime.MinValue;
//	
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
					

					if (oReader["ENTRY_BY"]!= System.DBNull.Value) 
						this.EntryBy = oReader["ENTRY_BY"].ToString();
					else
						this.EntryBy = "";

					
					if (oReader["ENTRY_ON"]!= System.DBNull.Value) 
						this.EntryOn = (DateTime)oReader["ENTRY_ON"];
					else
						this.EntryOn = System.DateTime.MinValue;

					if (oReader["AUTHORISED_BY"]!= System.DBNull.Value) 
						this.AuthorisedBy = oReader["AUTHORISED_BY"].ToString();
					else
						this.AuthorisedBy = "";

					if (oReader["AUTHORISED_BY2"]!= System.DBNull.Value) 
						this.AuthorisedBy2 = oReader["AUTHORISED_BY2"].ToString();
					else
						this.AuthorisedBy2= "";

					if (oReader["AUTHORISED_ON"]!= System.DBNull.Value) 
						this.AuthorisedOn = (DateTime)oReader["AUTHORISED_ON"];
					else
						this.AuthorisedOn = System.DateTime.MinValue;

					if (oReader["AUTHORISED_ON2"]!= System.DBNull.Value) 
						this.AuthorisedOn2 = (DateTime)oReader["AUTHORISED_ON2"];
					else
						this.AuthorisedOn2 = System.DateTime.MinValue;


					//-----------
					if (oReader["REJ_REASON_CODE"]!= System.DBNull.Value) 
						this.RejReasonCode = oReader["REJ_REASON_CODE"].ToString();
					else
						this.RejReasonCode = "";
					//-----------
					if (oReader["DPM_REASON_CODE"]!= System.DBNull.Value) 
						this.DpmRejReasonCode = oReader["DPM_REASON_CODE"].ToString();
					else
						this.DpmRejReasonCode = "";
                    //-----------

                    //Added by kajal
                    if (oReader["ORIGINAL_ORDER_REFERENCE"] != System.DBNull.Value)
                        this.OriginalOrderRefNo = System.Int64.Parse(oReader["ORIGINAL_ORDER_REFERENCE"].ToString());
                    else
                        this.OriginalOrderRefNo = 0;

                    if (oReader["MARGIN_PLEDGE_REPLEDGE_INDICATOR"] != System.DBNull.Value)
                        this.PledgeRepledgeInd = oReader["MARGIN_PLEDGE_REPLEDGE_INDICATOR"].ToString();
                    else
                        this.PledgeRepledgeInd = "";

                    if (oReader["TM_ID"] != System.DBNull.Value)
                        this.TMID = oReader["TM_ID"].ToString();
                    else
                        this.TMID = "";

                    if (oReader["CM_ID"] != System.DBNull.Value)
                        this.CMID = oReader["CM_ID"].ToString();
                    else
                        this.CMID = "";

                    if (oReader["CC_ID"] != System.DBNull.Value)
                        this.CCID = oReader["CC_ID"].ToString();
                    else
                        this.CCID = "";

                    if (oReader["UCC_CODE"] != System.DBNull.Value)
                        this.UCCCode = oReader["UCC_CODE"].ToString();
                    else
                        this.UCCCode = "";

                    if (oReader["EXCHANGE_CODE"] != System.DBNull.Value)
                        this.ExchangeCode = oReader["EXCHANGE_CODE"].ToString();
                    else
                        this.ExchangeCode = "";

                    if (oReader["SEGMENT"] != System.DBNull.Value)
                        this.Segment = oReader["SEGMENT"].ToString();
                    else
                        this.Segment = "";

                    if (oReader["CP_CODE"] != System.DBNull.Value)
                        this.CPCode = oReader["CP_CODE"].ToString();
                    else
                        this.CPCode = "";

                    if (oReader["CHANNEL_INDICATOR"] != System.DBNull.Value)
                        this.ChannelInd = System.Int32.Parse(oReader["CHANNEL_INDICATOR"].ToString());
                    else
                        this.ChannelInd = 0;

                    if (oReader["ORIGINAL_ORDER_DPID"] != System.DBNull.Value)
                        this.mOriginalOrderDPID = oReader["ORIGINAL_ORDER_DPID"].ToString();
                    else
                        this.mOriginalOrderDPID = "";
                    //end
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

		public cPledgeInitiaionInstruction(System.ComponentModel.IContainer container)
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

		public cPledgeInitiaionInstruction()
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
