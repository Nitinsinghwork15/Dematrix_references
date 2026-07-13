using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Data.SqlClient ; 

namespace eDPBOS.CDSL
{
	/// <summary>
	/// Summary description for cPledgeConfirmationInstruction.
	/// </summary>
	public class cPledgeConfirmationInstruction : Instruction 
	{
		/// <summary>
		/// Required designer variable.
		/// </summary>
		# region  member variable declaration 		
		private Int64 mPledgeNumber ;			
		private string mPledgorDpId;						
		private DateTime mLockReleaseDate ;		
		private string mAccept  ; 	
		private int mDPMStatusCode ;			
		private Int64 mInstructionNumber ;			
		private long mPledgorClientId;
		public DateTime mStatusChangeDateTime;
 		
		private string mPledgedPosition ;
		private string mAgreementNumber ;

		private string mTransType ;
		private DateTime mLockReleasedate ;
		private DateTime mClosureDate;
		private Decimal mPledgeQtty ;
		private Decimal mClosedQtty ;
		private Decimal mInvokedQtty ;
		private Decimal  mPledgeValue ;
		private string mLockReason ;	
		private DateTime mExecutionDate ;				
		private int mRejectionReasonCode1;		
		private int mRejectionReasonCode2;
		private int mRejectionReasonCode3;		
		private int mRejectionReasonCode4;	
		# endregion 


		# region public properties 

		/// <summary>
		/// pledgee client id  client id 
		/// pledgor client is  pledgor client 
		/// </summary>
		public Int64 PledgeNumber
		{
			get {return mPledgeNumber;}			
			set {mPledgeNumber = value;}
		}
		
		public string PledgorDpId
		{
			get {return mPledgorDpId;}			
			set {mPledgorDpId = value;}
		} 						

		public DateTime LockReleaseDate
		{
			get {return mLockReleaseDate;}			
			set {mLockReleaseDate = value;}
		}  		
		public string Accept
		{
			get {return mAccept;}			
			set {mAccept = value;}
		}   	
		public int DPMStatusCode
		{
			get {return mDPMStatusCode;}			
			set {mDPMStatusCode = value;}
		}  		
		public Int64 InstructionNumber
		{
			get {return mInstructionNumber;}			
			set {mInstructionNumber = value;}
		}  
		public long PledgorClientId 
		{
			get {return this.mPledgorClientId ;}			
			set {this.mPledgorClientId = value;}
		} 		
		public string PledgedPosition
		{
			get {return mPledgedPosition;}			
			set {mPledgedPosition = value;}
		}  
		public string AgreementNumber
		{
			get {return mAgreementNumber;}			
			set {mAgreementNumber = value;}
		} 
		public string TransType
		{
			get {return mTransType;}			
			set {mTransType = value;}
		} 
		public DateTime LockReleasedate
		{
			get {return mLockReleasedate;}			
			set {mLockReleasedate = value;}
		}  
		public DateTime ClosureDate
		{
			get {return mClosureDate;}			
			set {mClosureDate = value;}
		} 
		public Decimal PledgeQtty 
		{
			get {return mPledgeQtty;}			
			set {mPledgeQtty = value;}
		} 
		public Decimal ClosedQtty
		{
			get {return mClosedQtty;}			
			set {mClosedQtty = value;}
		} 
		public Decimal InvokedQtty 
		{
			get {return mInvokedQtty;}			
			set {mInvokedQtty = value;}
		} 
		
		public Decimal PledgeValue
		{
			get {return mPledgeValue;}			
			set {mPledgeValue = value;}
		} 
		public string LockReason
		{
			get {return mLockReason;}			
			set {mLockReason = value;}
		} 
		public DateTime ExecutionDate 
		{
			get {return mExecutionDate;}			
			set {mExecutionDate = value;}
		} 			
		public int RejectionReasonCode1	
		{
			get {return mRejectionReasonCode1;}			
			set {mRejectionReasonCode1 = value;}
		} 
		public int RejectionReasonCode2
		{
			get {return mRejectionReasonCode2;}			
			set {mRejectionReasonCode2 = value;}
		} 
		public int RejectionReasonCode3	
		{
			get {return mRejectionReasonCode3;}			
			set {mRejectionReasonCode3 = value;}
		} 	
		public int RejectionReasonCode4	
		{
			get {return mRejectionReasonCode4;}			
			set {mRejectionReasonCode4 = value;}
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
				/*
				oCommand.CommandText  = "SELECT * FROM PLEDGE_CONFIRMATION"
					+ " WHERE INST_ID  = '" + this.mInstId.Trim() +"'" ;
				*/
				
				oCommand.CommandText  = "SELECT *, I.PLEDGE_VALUATION AS PLEDGE_VALUE FROM PLEDGE_CONFIRMATION C JOIN PLEDGE_INSTRUCTION I "
					+ " ON C.PLEDGE_NO = I.INSTRUCTION_NO "
					+ " WHERE C.INST_ID =  '" + this.mInstId.Trim() +"'" ;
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

					if (oReader["REJ_REASON_CODE"]!= System.DBNull.Value) 
						this.RejReasonCode = oReader["REJ_REASON_CODE"].ToString();
					else
						this.RejReasonCode = "-1";
					
					//------------------
					this.mPledgorDpId = oReader["PLEDGOR_DP_ID"].ToString(); 
					this.mAccept  =	oReader["ACCEPT_OR_REJECT"].ToString(); 					
					
					//if (oReader["PLEDGE_NO"]!= System.DBNull.Value) 
					//	this.mDPMStatusCode  = System.Int32.Parse (oReader["PLEDGE_NO"].ToString());
					//else
					//	this.mDPMStatusCode = -1;							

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

					if (oReader["PLEDGE_NO"]!= System.DBNull.Value) 
						this.mPledgeNumber  = System.Int64.Parse (oReader["PLEDGE_NO"].ToString());
					else
						this.mPledgeNumber = -1;		

					if (oReader["INSTRUCTION_NO"]!= System.DBNull.Value) 
						this.mInstructionNumber   = System.Int64.Parse (oReader["INSTRUCTION_NO"].ToString());
					else
						this.mInstructionNumber = -1;							

					
					if (oReader["PLEDGOR_CLIENT_ID"]!= System.DBNull.Value) 
						this.mPledgorClientId   = System.Int64.Parse (oReader["PLEDGOR_CLIENT_ID"].ToString());
					else
						this.mPledgorClientId  = -1;							
								
					//---
					if (oReader["PLEDGOR_DP_ID"]!= System.DBNull.Value) 
						this.mPledgorDpId  = oReader["PLEDGOR_DP_ID"].ToString();
					else
						this.mPledgorDpId  = "";

				
					if (oReader["PLEDGED_POSITION"]!= System.DBNull.Value) 
						this.mPledgedPosition = oReader["PLEDGED_POSITION"].ToString();
					else
						this.mPledgedPosition = "";

				
					if (oReader["AGREEMENT_NO"]!= System.DBNull.Value) 
						this.mAgreementNumber = oReader["AGREEMENT_NO"].ToString();
					else
						this.mAgreementNumber  = "";

				
					if (oReader["BALANCE_TYPE"]!= System.DBNull.Value) 
						this.mTransType  = oReader["BALANCE_TYPE"].ToString();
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
				
					
					if (oReader["PLEDGE_VALUE"]!= System.DBNull.Value) 
						this.mPledgeValue  = System.Decimal.Parse (oReader["PLEDGE_VALUE"].ToString());
					else
						this.mPledgeValue  = 0;

					if (oReader["LOCK_REASON"]!= System.DBNull.Value) 
						this.mLockReason  = oReader["LOCK_REASON"].ToString();
					else
						this.mLockReason  = "";				
					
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

					if (oReader["PLEDGEE_CLIENT_ID"]!= System.DBNull.Value) 
						this.mClientId = System.Int64.Parse(oReader["PLEDGEE_CLIENT_ID"].ToString());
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
                        this.mCC_ID = 0;

                    if (oReader["CM_ID"] != System.DBNull.Value)
                        this.mCM_ID = oReader["CM_ID"].ToString();
                    else
                        this.mCM_ID = "";

                    if (oReader["MARGIN_PLEDGE_SEQUENCE_NUMBER"] != System.DBNull.Value)
                        this.mMargin_Pledge_Sequence_Number = System.Int64.Parse(oReader["MARGIN_PLEDGE_SEQUENCE_NUMBER"].ToString());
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



				}
				oReader.Close(); 
				return true ;
			}
			catch (Exception ex)	
			{
				if(oReader != null)
					oReader.Close();
				this.mLastError = ex.Message +ex.StackTrace;
				return false;
			
			}

		}
		# endregion 

		private System.ComponentModel.Container components = null;

		public cPledgeConfirmationInstruction(System.ComponentModel.IContainer container)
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

		public cPledgeConfirmationInstruction()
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
