using System;
using System.ComponentModel;
using System.Data.SqlClient;
using System.Collections;
using System.Diagnostics;

namespace eDPBOS.NSDL
{
	/// <summary>
	/// Summary description for cPledgeClosure.
	/// </summary>
	public class cPledgeClosure : Instruction
	{
		/// <summary>
		/// Required designer variable.
		/// </summary>
		# region  member variable declaration 
		private long mInstructionNo ;
		private long mPledgeNo;
		private int mPledgeeClientId; 
		private string mPledgeeDpId ;
		private string mAgreementNo ;
		private Decimal mPendingQty ;
		private Decimal mClosedQty ;
		private DateTime mClosureDate;
		private string mPledgePosition ;
		private string mLockReason ;
		private DateTime mLockReleasedate ;
		private DateTime mExecutionDate ;
		private string mClosureType;
		private int mRejectionReasonCode ;
        private Int64 mOriginalOrderRefNo;
        private string mPledgeRepledgeInd;
        private int mChannelInd;
        #endregion

		# region public properties 

		public long InstructionNo 
		{
			get {return mInstructionNo;}			
			set {mInstructionNo = value;}
		}
		public long PledgeNo 
		{
			get {return mPledgeNo;}			
			set {mPledgeNo = value;}
		}
		public int PledgeeClientId
		{
			get {return mPledgeeClientId;}
			set {mPledgeeClientId = value;}
		}
		public string PledgeeDpId 
		{
			get {return mPledgeeDpId;}
			set {mPledgeeDpId = value;}
		}
		public string AgreementNo 
		{
			get {return mAgreementNo;}
			set {mAgreementNo = value;}
		}
		
		public Decimal PendingQty 
		{
			get {return mPendingQty;}
			set {mPendingQty = value;}
		}
		public Decimal ClosedQty 
		{
			get {return mClosedQty;}
			set {mClosedQty = value;}
		}
		public DateTime ClosureDate
		{
			get {return mClosureDate;}
			set {mClosureDate = value;}
		}
		public string PledgePosition 
		{
			get {return mPledgePosition;}
			set {mPledgePosition = value;}
		}
		public string LockReason 
		{
			get {return mLockReason;}
			set {mLockReason = value;}
		}
		public DateTime LockReleasedate 
		{
			get {return mLockReleasedate;}
			set {mLockReleasedate = value;}
		}
		public DateTime ExecutionDate 
		{
			get {return mExecutionDate;}
			set {mExecutionDate = value;}
		}		
		public string ClosureType 
		{
			get {return mClosureType;}
			set {mClosureType = value;}
		}		
		public  int RejectionReasonCode  
		{
			get {return mRejectionReasonCode;}
			set {mRejectionReasonCode = value;}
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

        #region Initialise
        public override bool Initialise()
		{
			SqlCommand oCommand = new SqlCommand ();
			oCommand.Connection = this.NsdlConn ;
			System.Data.SqlClient.SqlDataReader oReader = null; 
			try 
			{
				oCommand.CommandText  = "SELECT * FROM PLEDGE_CLOSURE with(index(PK_PLEDGE_CLOSURE),nolock) "
					+ " WHERE INST_ID  = '" + this.mInstId.Trim() +"'" ;
				oReader =   oCommand.ExecuteReader();

				while (oReader.Read())
				{	
					//------------------
					if (oReader["INST_ID"]!= System.DBNull.Value)  
						this.InstId = oReader["INST_ID"].ToString();
					else
						this.InstId = "";				

					//------------------
					if (oReader["SLIP_SERIES"]!= System.DBNull.Value) 
						this.SlipSeries = oReader["SLIP_SERIES"].ToString();
					else
						this.SlipSeries = "";
					//------------------
					if (oReader["SLIP_NO"]!= System.DBNull.Value) 
						this.SlipNo = oReader["SLIP_NO"].ToString();
					else
						this.SlipNo = "";

					//------------------
					if (oReader["SLIP_SR_NO"]!= System.DBNull.Value) 
						this.SlipSrNo = System.Int32.Parse (oReader["SLIP_SR_NO"].ToString());
					else
						this.SlipSrNo = -1;

					//------------------
					if (oReader["BUSINESS_DATE"]!= System.DBNull.Value) 
						this.mBusinessDate  = System.DateTime.Parse(oReader["BUSINESS_DATE"].ToString());
					else
						this.mBusinessDate  = System.DateTime.MinValue;

					//------------------
					if (oReader["INSTRUCTION_NO"]!= System.DBNull.Value) 
						this.mInstructionNo = System.Int64.Parse (oReader["INSTRUCTION_NO"].ToString());
					else
						this.mInstructionNo = -1;	

					//------------------
					if (oReader["PLEDGE_NO"]!= System.DBNull.Value) 
						this.mPledgeNo = System.Int64.Parse (oReader["PLEDGE_NO"].ToString());
					else
						this.mPledgeNo = -1;	

					//------------------
					if (oReader["CLIENT_ID"]!= System.DBNull.Value) 
						this.mClientId = System.Int32.Parse(oReader["CLIENT_ID"].ToString());
					else
						this.mClientId = -1;
					
					//------------------
					if (oReader["PLEDGEE_DP_ID"]!= System.DBNull.Value) 
						this.mPledgeeDpId  = oReader["PLEDGEE_DP_ID"].ToString();
					else
						this.mPledgeeDpId  = "";
					//-----------------Added 
					if (oReader["AGREEMENT_NO"]!= System.DBNull.Value) 
						this.mAgreementNo  = oReader["AGREEMENT_NO"].ToString();
					else
						this.mAgreementNo  = "";
					
					//------------------
					if (oReader["PLEDGEE_CLIENT_ID"]!= System.DBNull.Value) 
						this.mPledgeeClientId = System.Int32.Parse (oReader["PLEDGEE_CLIENT_ID"].ToString());
					else
						this.mPledgeeClientId = -1;							
					
					//------------------
					if (oReader["ISIN"]!= System.DBNull.Value) 
						this.mIsin = oReader["ISIN"].ToString();
					else
						this.mIsin = "";				

					//------------------
					if (oReader["CLOSURE_QUANTITY"]!= System.DBNull.Value) 
						this.mClosedQty  = System.Decimal.Parse (oReader["CLOSURE_QUANTITY"].ToString());
					else
						this.mClosedQty = 0;

					//------------------
					if (oReader["PENDING_QUANTITY"]!= System.DBNull.Value) 
						this.mPendingQty  = System.Decimal.Parse(oReader["PENDING_QUANTITY"].ToString());
					else
						this.mPendingQty = 0;

					//------------------
					if (oReader["CLOSURE_DATE"]!= System.DBNull.Value) 
						this.mClosureDate  = System.DateTime.Parse(oReader["CLOSURE_DATE"].ToString());
					else
						this.mClosureDate = System.DateTime.MinValue;

					//------------------
					if (oReader["PLEDGED_POSITION"]!= System.DBNull.Value) 
						this.mPledgePosition  = oReader["PLEDGED_POSITION"].ToString();
					else
						this.mPledgePosition  = "";

					//------------------
					if (oReader["LOCK_REASON"]!= System.DBNull.Value) 
						this.mLockReason  = oReader["LOCK_REASON"].ToString();
					else
						this.mLockReason  = "";

					//------------------
					if (oReader["LOCK_RELEASE_DATE"]!= System.DBNull.Value) 
						this.mLockReleasedate  = System.DateTime.Parse(oReader["LOCK_RELEASE_DATE"].ToString());
					else
						this.mLockReleasedate  = System.DateTime.MinValue;

					//------------------
					if (oReader["EXECUTION_DATE"]!= System.DBNull.Value) 
						this.mExecutionDate  = System.DateTime.Parse(oReader["EXECUTION_DATE"].ToString());
					else
						this.mExecutionDate  = System.DateTime.MinValue;

					//------------------
					if (oReader["CLOSURE_TYPE"]!= System.DBNull.Value) 
						this.mClosureType = oReader["CLOSURE_TYPE"].ToString();
					else
						this.mClosureType  = "";

					//------------------
					if (oReader["REMARKS"]!= System.DBNull.Value) 
						this.mRemarks = oReader["REMARKS"].ToString();
					else
						this.mRemarks = "";

					//------------------
					if (oReader["IS_BILLABLE"]!= System.DBNull.Value) 
						this.mIsBillable  = oReader["IS_BILLABLE"].ToString();
					else
						this.mIsBillable  = "";

					//------------------
					if (oReader["REJ_REASON_CODE"]!= System.DBNull.Value) 
						this.mRejectionReasonCode = System.Int32.Parse (oReader["REJ_REASON_CODE"].ToString());
					else
						this.mRejectionReasonCode = -1;
				
					//------------------
					if (oReader["BO_STATUS"]!= System.DBNull.Value) 
						this.mBoStatus  = System.Int32.Parse (oReader["BO_STATUS"].ToString());
					else
						this.mBoStatus = -1;

					//------------------
					if (oReader["STATUS_CHANGE_DATE_TIME"]!= System.DBNull.Value) 
						this.mStatusChangeDateTime  = System.DateTime.Parse(oReader["STATUS_CHANGE_DATE_TIME"].ToString());
					else
						this.mStatusChangeDateTime  = System.DateTime.MinValue;

					//------------------
					if (oReader["LAST_MODIFIED_BY"]!= System.DBNull.Value) 
						this.mLastModifiedBy = oReader["LAST_MODIFIED_BY"].ToString();
					else
						this.mLastModifiedBy = "";

					//------------------
					if (oReader["LAST_MODIFIED_ON"]!= System.DBNull.Value) 
						this.mLastModifiedOn = (DateTime)oReader["LAST_MODIFIED_ON"];
					else
						this.mLastModifiedOn = System.DateTime.MinValue;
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
                    //Added by Abhilash
                    if (oReader["ORIGINAL_ORDER_REFERENCE"] != System.DBNull.Value)
                        this.OriginalOrderRefNo = System.Int64.Parse(oReader["ORIGINAL_ORDER_REFERENCE"].ToString());
                    else
                        this.OriginalOrderRefNo = 0;
                    //-----------
                    if (oReader["MARGIN_PLEDGE_REPLEDGE_INDICATOR"] != System.DBNull.Value)
                        this.PledgeRepledgeInd = oReader["MARGIN_PLEDGE_REPLEDGE_INDICATOR"].ToString();
                    else
                        this.PledgeRepledgeInd = "";
                    //-----------
                    if (oReader["CHANNEL_INDICATOR"] != System.DBNull.Value)
                        this.ChannelInd = System.Int32.Parse(oReader["CHANNEL_INDICATOR"].ToString());
                    else
                        this.ChannelInd = 0;
                    //-----------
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

		public cPledgeClosure(System.ComponentModel.IContainer container)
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

		public cPledgeClosure()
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
