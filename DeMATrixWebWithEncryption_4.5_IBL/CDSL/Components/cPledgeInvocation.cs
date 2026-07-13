using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Data.SqlClient;

namespace eDPBOS.CDSL
{
	/// <summary>
	/// Summary description for cPledgeInvocation.
	/// </summary>
	public class cPledgeInvocation : Instruction 
	{
		private SqlConnection mConn;
		private SqlConnection mConnCdsl;

		private Int64 mPledgeNo;
		private Int64 mInstrNo ;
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
		private int mDpmRejReasonCode;
        public DateTime mStatusChangeDateTime;
		private int mCounterNo;

		# region public properties 
		public Int64 PledgeNo
		{
			get {return mPledgeNo; }
			set {mPledgeNo = value;}
		}
		public int DpmRejReasonCode
		{
			get{return mDpmRejReasonCode;}
			set{mDpmRejReasonCode = value;}
		}
		public Int64 InstrNo 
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
		public  int CounterNo
		{
			get {return mCounterNo ;}
			set {mCounterNo = value;}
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
				oCommand.CommandText  = "SELECT * FROM UNPLEDGE_INSTRUCTION"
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

					if (oReader["QUANTITY"]!= System.DBNull.Value) 
						this.mPledgeQty  = System.Decimal.Parse(oReader["QUANTITY"].ToString());
					else
						this.mPledgeQty = 0;

					if (oReader["REJ_REASON_CODE"]!= System.DBNull.Value) 
						this.mRejectionReasonCode = (oReader["REJ_REASON_CODE"].ToString());
					else
						this.mRejectionReasonCode = "-1";
				
					if (oReader["BO_STATUS"]!= System.DBNull.Value) 
						this.mBoStatus  = System.Int32.Parse (oReader["BO_STATUS"].ToString());
					else
						this.mBoStatus = -1;

					if (oReader["CDAS_REJ_REASON_CODE"]!= System.DBNull.Value) 
						this.DpmRejReasonCode = System.Int32.Parse(oReader["CDAS_REJ_REASON_CODE"].ToString());
					else
						this.DpmRejReasonCode = -1;

					if (oReader["STATUS_CHANGE_DATE_TIME"]!= System.DBNull.Value) 
						this.mStatusChangeDateTime  = System.DateTime.Parse(oReader["STATUS_CHANGE_DATE_TIME"].ToString());
					else
						this.mStatusChangeDateTime  = System.DateTime.MinValue;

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

					if (oReader["COUNTER_NO"]!= System.DBNull.Value) 
						this.CounterNo = System.Int32.Parse (oReader["COUNTER_NO"].ToString());
					else
						this.CounterNo = -1;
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
