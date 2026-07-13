using System;
using System.ComponentModel;
using System.Data.SqlClient;
using System.Collections;
using System.Diagnostics;

namespace eDPBOS.CDSL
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
		private Int64 mInstrNo;
		private long mPledgeeClientId; 
		private string mPledgeeDpId ;
		private string mPledgePosition ;
		private string mAgreementNumber ;
		private string mBalanceType ;
		private DateTime mLockReleasedate ;
		private DateTime mExpiryDate;
		private Decimal mPledgeQtty ;
		private Decimal mClosedQtty ;
		private Decimal mInvokedQtty ;
		private int mLockReason ;		
		private DateTime mExecutionDate ;
		private string mRemark ; 
		private string mRejectionReasonCode ; 
		private int mDpmRejReasonCode;
		public DateTime mStatusChangeDateTime;
		# endregion 

		# region public properties 

		public int DpmRejReasonCode
		{
			get{return mDpmRejReasonCode;}
			set{mDpmRejReasonCode = value;}
		}

		public  Int64 InstrNo
		{
			get {return mInstrNo;}			
			set {mInstrNo = value;}
		}

		public  long PledgeeClientId
		{
			get {return mPledgeeClientId;}
			set {mPledgeeClientId = value;}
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
		public  string BalanceType 
		{
			get {return mBalanceType;}
			set {mBalanceType = value;}
		}
		public  DateTime LockReleasedate 
		{
			get {return mLockReleasedate;}
			set {mLockReleasedate = value;}
		}
		public  DateTime ExpiryDate
		{
			get {return mExpiryDate;}
			set {mExpiryDate = value;}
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
		public  int LockReason 
		{
			get {return mLockReason;}
			set {mLockReason = value;}
		}
		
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

		# endregion 


		# region Initialise()
		public override bool Initialise()
		{
			SqlCommand oCommand = new SqlCommand ();
			oCommand.Connection = this.ConnCdsl ;
			System.Data.SqlClient.SqlDataReader oReader = null; 
			try 
			{
				oCommand.CommandText  = "SELECT * FROM PLEDGE_INSTRUCTION"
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
						this.InstrNo = System.Int32.Parse (oReader["INSTRUCTION_NO"].ToString());
					else
						this.InstrNo = -1;
					//------------------

					if (oReader["PLEDGEE_CLIENT_ID"]!= System.DBNull.Value) 
						this.mPledgeeClientId = System.Int64.Parse (oReader["PLEDGEE_CLIENT_ID"].ToString());
					else
						this.mPledgeeClientId = -1;							
								
					//---
					if (oReader["PLEDGEE_DP_ID"]!= System.DBNull.Value) 
						this.mPledgeeDpId  = oReader["PLEDGEE_DP_ID"].ToString();
					else
						this.mPledgeeDpId  = "";

				
					if (oReader["AGREEMENT_NO"]!= System.DBNull.Value) 
						this.mAgreementNumber = oReader["AGREEMENT_NO"].ToString();
					else
						this.mAgreementNumber  = "";

				
					if (oReader["BALANCE_TYPE"]!= System.DBNull.Value) 
						this.mBalanceType  = oReader["BALANCE_TYPE"].ToString();
					else
						this.mBalanceType  = "";

				
					if (oReader["PLEDGE_QTY"]!= System.DBNull.Value) 
						this.mPledgeQtty  = System.Decimal.Parse(oReader["PLEDGE_QTY"].ToString());
					else
						this.mPledgeQtty = 0;

					if (oReader["PLEDGE_VALUATION"]!= System.DBNull.Value) 
						this.mPledgeValuation  = System.Decimal.Parse(oReader["PLEDGE_VALUATION"].ToString());
					else 
						this.mPledgeValuation = 0;

				
					if (oReader["CLOSED_QTY"]!= System.DBNull.Value) 
						this.mClosedQtty  = System.Decimal.Parse (oReader["CLOSED_QTY"].ToString());
					else
						this.mClosedQtty = 0;

				
					if (oReader["INVOKED_QTY"]!= System.DBNull.Value) 
						this.mInvokedQtty  = System.Decimal.Parse (oReader["INVOKED_QTY"].ToString());
					else
						this.mInvokedQtty  = 0;

					if (oReader["LOCK_REASON"]!= System.DBNull.Value) 
						this.mLockReason  = System.Int32.Parse (oReader["LOCK_REASON"].ToString());
					else
						this.mLockReason  = -1;

					if (oReader["LOCKIN_ID"]!= System.DBNull.Value) 
						this.mLockinId  = oReader["LOCKIN_ID"].ToString();
					else
						this.mLockinId  = "";
				
					if (oReader["REJ_REASON_CODE"]!= System.DBNull.Value) 
						this.mRejectionReasonCode = oReader["REJ_REASON_CODE"].ToString();
					else																 
						this.mRejectionReasonCode = "-1";
				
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


					if (oReader["EXPIRY_DATE"]!= System.DBNull.Value) 
						this.mExpiryDate  = System.DateTime.Parse(oReader["EXPIRY_DATE"].ToString());
					else
						this.mExpiryDate = System.DateTime.MinValue;


					if (oReader["EXECUTION_DATE"]!= System.DBNull.Value) 
						this.mExecutionDate  = System.DateTime.Parse(oReader["EXECUTION_DATE"].ToString());
					else
						this.mExecutionDate  = System.DateTime.MinValue;

					if (oReader["CLIENT_ID"]!= System.DBNull.Value) 
						this.mClientId = System.Int64.Parse(oReader["CLIENT_ID"].ToString());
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
					
					//-----------
					if (oReader["REJ_REASON_CODE"]!= System.DBNull.Value) 
						this.RejReasonCode = oReader["REJ_REASON_CODE"].ToString();
					else
						this.RejReasonCode = "-1";
					
                    if (oReader["PLEDGE_IDENTIFIER"] != System.DBNull.Value)
                        this.mPledgeidentifier = oReader["PLEDGE_IDENTIFIER"].ToString();
                    else
                        this.mPledgeidentifier = "";


                    if (oReader["EXCHANGEID"] != System.DBNull.Value)
                        this.mExchangeid = System.Int32.Parse(oReader["EXCHANGEID"].ToString());
                    else
                        this.mExchangeid = 0;


                    if (oReader["UCC_ID"] != System.DBNull.Value)
                        this.mUCC_id = oReader["UCC_ID"].ToString();
                    else
                        this.mUCC_id = "";



                    if (oReader["SEGMENT_ID"] != System.DBNull.Value)
                        this.mSegment_ID = oReader["SEGMENT_ID"].ToString();
                    else
                        this.mSegment_ID = "";


                    if (oReader["CC_ID"] != System.DBNull.Value)
                        this.mCC_ID = System.Int32.Parse(oReader["CC_ID"].ToString());
                    else
                        this.mCC_ID =0;

                    if (oReader["CM_ID"] != System.DBNull.Value)
                        this.mCM_ID = oReader["CM_ID"].ToString();
                    else
                        this.mCM_ID = "";

                    if (oReader["MARGIN_PLEDGE_SEQUENCE_NUMBER"] != System.DBNull.Value)
                        this.mMargin_Pledge_Sequence_Number= System.Int64.Parse(oReader["MARGIN_PLEDGE_SEQUENCE_NUMBER"].ToString());
                    else
                        this.mMargin_Pledge_Sequence_Number = 0;

                    if (oReader["TM_ID"] != System.DBNull.Value)
                        this.mTM_ID = oReader["TM_ID"].ToString();
                    else
                        this.mTM_ID = "";

                    if (oReader["CP_ID"] != System.DBNull.Value)
                        this.mCP_ID = oReader["CP_ID"].ToString();
                    else
                        this.mCP_ID = "";

					//-----------
					if (oReader["DPM_REASON_CODE"]!= System.DBNull.Value) 
						this.DpmRejReasonCode = System.Int32.Parse(oReader["DPM_REASON_CODE"].ToString());
					else
						this.DpmRejReasonCode = -1;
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
