using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Data.SqlClient ;


namespace eDPBOS.CDSL
{
	/// <summary>
	/// Summary description for cPledgeInvConfirmInstruction.
	/// </summary>
	public class cPledgeInvConfirmInstruction : Instruction 
	{
		private SqlConnection mConn;
		private SqlConnection mConnCdsl;

		private Int64 mPledgeNo;
		private Int64 mInstructionNumber ;
		private int mPledgorClientId; 
		private string mPledgorDpId ;
		private string mPledgePosition ;
		private string mAgreementNumber ;
		private string mTransType ;
		private DateTime mClosureDate;
		private Decimal mPendingQty ;
		private Decimal mInvokedQty ;
		private Decimal mPledgeQty;
		private string mLockReason ;		
		private DateTime mLockReleasedate ;
		private DateTime mExecutionDate ;
		private string mRemark ; 
		private bool mIsAccepted;
		private string mAccept  ; 	
		private int mRejectionReasonCode1 ; 
		private int mRejectionReasonCode2;
		private int mRejectionReasonCode3;
		private int mRejectionReasonCode4;
		
		public DateTime mStatusChangeDateTime;

		# region public properties 
		public Int64 PledgeNo
		{
			get {return mPledgeNo; }
			set {mPledgeNo = value;}
		}
		public Int64 InstructionNumber 
		{
			get {return mInstructionNumber;}			
			set {mInstructionNumber = value;}
		}

		public string Accept
		{
			get {return mAccept;}			
			set {mAccept = value;}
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

		public  int RejectionReasonCode1
		{
			get {return mRejectionReasonCode1 ;}
			set {mRejectionReasonCode1 = value;}
		}
		public  int RejectionReasonCode2  
		{
			get {return mRejectionReasonCode2;}
			set {mRejectionReasonCode2 = value;}
		}
		public  int RejectionReasonCode3
		{
			get {return mRejectionReasonCode3;}
			set {mRejectionReasonCode3 = value;}
		}
		public  int RejectionReasonCode4  
		{
			get {return mRejectionReasonCode4;}
			set {mRejectionReasonCode4 = value;}
		}
		public bool IsAccepted
		{
			get {return mIsAccepted; }
			set {mIsAccepted = value;}
		}
		# endregion 

		# region Initialise()
		public override bool Initialise()
		{
			SqlCommand oCommand = new SqlCommand ();
			oCommand.Connection = this.ConnCdsl ;
			System.Data.SqlClient.SqlDataReader oReader = null; 
			try 
			{
				oCommand.CommandText  = "SELECT * FROM PLEDGE_INVOCATION_CONFIRMATION"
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
						this.mInstructionNumber  = System.Int64.Parse (oReader["INSTRUCTION_NO"].ToString());
					else
						this.mInstructionNumber = -1;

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

				
					if (oReader["LOCK_REASON"]!= System.DBNull.Value) 
						this.mLockReason  = oReader["LOCK_REASON"].ToString();
					else
						this.mLockReason  = "";
				
					if (oReader["REJECT_REASON_CODE_1"]!= System.DBNull.Value) 
						this.mRejectionReasonCode1  = System.Int32.Parse (oReader["REJECT_REASON_CODE_1"].ToString());
					else
						this.mRejectionReasonCode1 = -1;
				
					if (oReader["REJECT_REASON_CODE_2"]!= System.DBNull.Value) 
						this.mRejectionReasonCode2  = System.Int32.Parse (oReader["REJECT_REASON_CODE_2"].ToString());
					else
						this.mRejectionReasonCode2 = -1;

					if (oReader["REJECT_REASON_CODE_3"]!= System.DBNull.Value) 
						this.mRejectionReasonCode3  = System.Int32.Parse (oReader["REJECT_REASON_CODE_3"].ToString());
					else
						this.mRejectionReasonCode3 = -1;

					if (oReader["REJECT_REASON_CODE_4"]!= System.DBNull.Value) 
						this.mRejectionReasonCode4  = System.Int32.Parse (oReader["REJECT_REASON_CODE_4"].ToString());
					else
						this.mRejectionReasonCode4 = -1;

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

					if (oReader["ACCEPT_OR_REJECT"]!= System.DBNull.Value) 
						this.mIsAccepted = (oReader["ACCEPT_OR_REJECT"].ToString()=="A");
					else
						this.mIsAccepted  = false;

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

		public cPledgeInvConfirmInstruction(System.ComponentModel.IContainer container)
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

		public cPledgeInvConfirmInstruction()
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
