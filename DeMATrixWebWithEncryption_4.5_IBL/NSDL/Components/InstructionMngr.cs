using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Data;
using System.Xml;
using System.Data.SqlClient;
using eDPBOS;


namespace eDPBOS.NSDL
{
	public enum INST_STATUS_CODES
	{
		CAPTURED_AT_BO = 1001,
		RELEASED_AT_BO = 1002  
	}
	 
	/// <summary>
	/// Summary description for InstructionMngr.
	/// </summary>
	/// 
	struct  InstructionResponse  
	{
		public string InstructionId ;		 	
		public string retMessage  ;
	}
	//Added By Jigar on 20-02-2006
	//Reason: to display Scanned Slip long with other details
	public class ScannedSlipDetails
	{
				
		string mInstCode;
		string mSlipSeries;
		string mSlipNo;
		byte[] mSlipBytes;
		string mScannedBy;
		DateTime mScannedOn;
		string mRemarks;

		

		public string InstCode
		{
			get	{ return mInstCode; }
			set	{ mInstCode = value;}
		}


		public string SlipSeries
		{
			get	{ return mSlipSeries; }
			set	{ mSlipSeries = value;}
		}
		public string SlipNo
		{
			get	{ return mSlipNo; }
			set	{ mSlipNo = value;}
		}
		public byte[] SlipBytes
		{
			get	{ return mSlipBytes; }
			set	{ mSlipBytes = value;}
		}
		public string Remarks
		{
			get	{ return mRemarks; }
			set	{ mRemarks = value;}
		}
		public string ScannedBy
		{
			get	{ return mScannedBy; }
			set	{ mScannedBy = value;}
		}
		public DateTime ScannedOn
		{
			get	{ return mScannedOn; }
			set	{ mScannedOn = value;}
		}
				
	}
	//end
	public class InstructionMngr : System.ComponentModel.Component
	{
		/// <summary>
		/// Required designer variable.
		/// </summary>
		/// 
		
		#region Constants
		public  const string INST_RECEIPT_MODE_HAND = "0";
		public  const string INST_RECEIPT_MODE_FAX  = "1";
		#endregion

		#region Private/Protected Members		
		
		private System.ComponentModel.Container components = null;
		private SqlConnection mConn = null;  
		private SqlConnection mConnNsdl = null;  
		private eDPBOS.eBOSException mException = null; 
		protected System.Data.SqlClient.SqlTransaction mTrans = null;
		private string mLastError="";
		private string mCSVInstCode;
		private DateTime mFROM_BIZ_DATE;
		private DateTime mTO_BIZ_DATE;
		private DateTime mFROM_EXEC_DATE;
		private DateTime mTO_EXEC_DATE;
		private string mLOCATION_CODE;
		private string mBRANCH_CODE;
		private string mENTRY_BY;
		private string mISIN;
		private string mINSTRUCTION_CODE;
		private string mRECEIPT_MODE;
		private string mGROUP_CRITERIA;
		private int mGROUP_ID;
		private string mACT_TYPES;
		private string mIS_STAFF;
		private int mSPECIAL_ACCT;
		private int mFROM_CLIENT_ID;
		private int mTO_CLIENT_ID;
		private string mSCAN_STATUS;
		private string mREC_AT_HO_STATUS;
		private string mCSV_CLIENTID;
		private string mCSV_SELECTIONS;
		private string mCSV_WARNINGS;
		private string mCSV_BOSTATUS;
		private string mCSV_DPMSTATUS;
		private string mCSV_DPMSTATUS_DESC;
		private string mCSV_OUTPUTCOLUMNS;
		private string mCSVFolderPath;
		private string mCSV_BOSTATUS_DESC;
		


		#endregion 
		#region Constructors
		public InstructionMngr(System.ComponentModel.IContainer container)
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

		public InstructionMngr()
		{
			/// <summary>
			/// Required for Windows.Forms Class Composition Designer support
			/// </summary>
			InitializeComponent();
			
			//
			// TODO: Add any constructor code after InitializeComponent call
			//
		}

		#endregion
		#region Properties
		public  System.Data.SqlClient.SqlConnection DataConnection 
		{
			get {return(this.mConn );}
			set {mConn = value ;}
		}
		public  System.Data.SqlClient.SqlConnection DataConnectionNSDL 
		{
			get {return(this.mConnNsdl );}
			set {mConnNsdl = value ;}
		}
		public  System.Data.SqlClient.SqlTransaction Transaction
		{
			get {return(this.mTrans );}
			set {mTrans = value ;}
		}
		public eBOSException BOSException
		{
			get {return mException;}
		}
		public string CSVInstCode
		{
			get	{ return mCSVInstCode; }
			set	{ mCSVInstCode = value;}
		}

		public string CSVFolderPath
		{
			get {return mCSVFolderPath;}
			set {mCSVFolderPath = value;}
		}

		public DateTime FROM_BIZ_DATE
		{
			get	{ return mFROM_BIZ_DATE; }
			set	{ mFROM_BIZ_DATE = value;}
		}

		public DateTime TO_BIZ_DATE
		{
			get	{ return mTO_BIZ_DATE; }
			set	{ mTO_BIZ_DATE = value;}
		}
		public DateTime FROM_EXEC_DATE
		{
			get	{ return mFROM_EXEC_DATE; }
			set	{ mFROM_EXEC_DATE = value;}
		}
		public DateTime TO_EXEC_DATE
		{
			get	{ return mTO_EXEC_DATE; }
			set	{ mTO_EXEC_DATE = value;}
		}
		public string LOCATION_CODE
		{
			get	{ return mLOCATION_CODE; }
			set	{ mLOCATION_CODE = value;}
		}
		public string BRANCH_CODE
		{
			get	{ return mBRANCH_CODE; }
			set	{ mBRANCH_CODE = value;}
		}
		public string ENTRY_BY
		{
			get	{ return mENTRY_BY; }
			set	{ mENTRY_BY = value;}
		}
		public string ISIN
		{
			get	{ return mISIN; }
			set	{ mISIN = value;}
		}
		public string INSTRUCTION_TYPE
		{
			get	{ return mINSTRUCTION_CODE; }
			set	{ mINSTRUCTION_CODE = value;}
		}
		public string RECEIPT_MODE
		{
			get	{ return mRECEIPT_MODE; }
			set	{ mRECEIPT_MODE = value;}
		}
		public string GROUP_CRITERIA
		{
			get	{ return mGROUP_CRITERIA; }
			set	{ mGROUP_CRITERIA = value;}
		}
		public int GROUP_ID
		{
			get	{ return mGROUP_ID; }
			set	{ mGROUP_ID = value;}
		}
		public string ACT_TYPES
		{
			get	{ return mACT_TYPES; }
			set	{ mACT_TYPES = value;}
		}
		public string IS_STAFF
		{
			get	{ return mIS_STAFF; }
			set	{ mIS_STAFF = value;}
		}
		public int SPECIAL_ACCT
		{
			get	{ return mSPECIAL_ACCT; }
			set	{ mSPECIAL_ACCT = value;}
		}
		public string CSV_CLIENTID
		{
			get	{ return mCSV_CLIENTID; }
			set	{ mCSV_CLIENTID = value;}
		}
		public int FROM_CLIENT_ID
		{
			get	{ return mFROM_CLIENT_ID; }
			set	{ mFROM_CLIENT_ID = value;}
		}
		public int TO_CLIENT_ID
		{
			get	{ return mTO_CLIENT_ID; }
			set	{ mTO_CLIENT_ID = value;}
		}
		public string SCAN_STATUS
		{
			get	{ return mSCAN_STATUS; }
			set	{ mSCAN_STATUS = value;}
		}
		public string REC_AT_HO_STATUS
		{
			get	{ return mREC_AT_HO_STATUS; }
			set	{ mREC_AT_HO_STATUS = value;}
		}
		
		public string CSV_SELECTIONS
		{
			get	{ return mCSV_SELECTIONS; }
			set	{ mCSV_SELECTIONS = value;}
		}
		public string CSV_WARNINGS
		{
			get	{ return mCSV_WARNINGS; }
			set	{ mCSV_WARNINGS = value;}
		}
		public string CSV_BOSTATUS
		{
			get	{ return mCSV_BOSTATUS; }
			set	{ mCSV_BOSTATUS = value;}
		}
		public string CSV_BOSTATUS_DESC
		{
			get	{ return mCSV_BOSTATUS_DESC; }
			set	{ mCSV_BOSTATUS_DESC = value;}
		}
		public string CSV_DPMSTATUS
		{
			get	{ return mCSV_DPMSTATUS; }
			set	{ mCSV_DPMSTATUS = value;}
		}
		public string CSV_DPMSTATUS_DESC
		{
			get	{ return mCSV_DPMSTATUS_DESC; }
			set	{ mCSV_DPMSTATUS_DESC = value;}
		}
		public string CSV_OUTPUTCOLUMNS
		{
			get	{ return mCSV_OUTPUTCOLUMNS; }
			set	{ mCSV_OUTPUTCOLUMNS = value;}
		}
		public string LastError
		{
			get{return this.mLastError;}
		}
		#endregion
		#region Public Methods	
 

		public bool SaveDematRejectionReceipt(string DRN,string User)
		{
		
			try
			{
				SqlConnection sqlCon;
				sqlCon = new SqlConnection();
				DataSet ds_Hold;
				SqlDataAdapter DtAdap;
				SqlCommand sqlCmd = new SqlCommand("SAVEDEMATREJECTIONRECEIPTDETAILS",this.mConnNsdl);
				sqlCmd = Util.SetTimeOut(sqlCmd);
				sqlCmd.CommandType=CommandType.StoredProcedure;

				sqlCmd.Parameters.Add(new SqlParameter("@DRN",SqlDbType.VarChar,300));
				sqlCmd.Parameters.Add(new SqlParameter("@REJECTED_BY",SqlDbType.VarChar,8));

				sqlCmd.Parameters["@DRN"].Value = DRN;
				sqlCmd.Parameters["@REJECTED_BY"].Value = User;

				ds_Hold = new DataSet();
				DtAdap = new SqlDataAdapter(sqlCmd);
				DtAdap.Fill(ds_Hold);
				return true;
		
			}
			catch(Exception ex)
			{			
				this.mLastError = ex.Message ;
				return false;
			}
		}
		public DataSet GetDematRejectionReceipt(
			string Status,
			string FromClientId,
			string ToClientId,
			string SlipSeries,
			string FromSlip,
			string ToSlip,
			string FromDrn,
			string ToDrn,
			DateTime EntryFromDt,
			DateTime EntryToDt,
			DateTime RecvdOnFrom,
			DateTime RecvdOnTo,
			int CurPage,
			int PgSize,
			ref int TotalRec
			)
		{
			try
			{
				SqlConnection sqlCon;
				sqlCon = new SqlConnection();
				DataSet ds_Hold;
				SqlDataAdapter DtAdap;
				SqlCommand sqlCmd = new SqlCommand("GetDematRejectionReceiptDetails",this.mConnNsdl);
				sqlCmd = Util.SetTimeOut(sqlCmd);

				sqlCmd.Parameters.Add(new SqlParameter("@FROM_DATE",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@TO_DATE",SqlDbType.DateTime));

				sqlCmd.Parameters.Add(new SqlParameter("@REJRCVDFROM",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@REJRCVDTO",SqlDbType.DateTime));

				sqlCmd.Parameters.Add(new SqlParameter("@FROM_CLIENT_ID",SqlDbType.VarChar,8));
				sqlCmd.Parameters.Add(new SqlParameter("@TO_CLIENT_ID",SqlDbType.VarChar,8));

				sqlCmd.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				sqlCmd.Parameters.Add(new SqlParameter("@FROM_SLIP_NO",SqlDbType.Decimal,9));
				sqlCmd.Parameters.Add(new SqlParameter("@TO_SLIP_NO",SqlDbType.Decimal,9));

				sqlCmd.Parameters.Add(new SqlParameter("@FROM_DRN",SqlDbType.BigInt));
				sqlCmd.Parameters.Add(new SqlParameter("@TO_DRN",SqlDbType.BigInt));

				sqlCmd.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));

				sqlCmd.Parameters.Add(new SqlParameter("@STATUS",SqlDbType.VarChar,10));
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter);
				
				//sqlCmd.Parameters["@ReportType"].Value=this.ReportType;

				if(EntryFromDt== System.DateTime.MinValue)
					sqlCmd.Parameters["@FROM_DATE"].Value = System.DBNull.Value;
				else
					sqlCmd.Parameters["@FROM_DATE"].Value = EntryFromDt.ToString("yyyy-MM-dd") ; 

				if(EntryToDt == System.DateTime.MinValue)
					sqlCmd.Parameters["@TO_DATE"].Value = System.DBNull.Value;
				else
					sqlCmd.Parameters["@TO_DATE"].Value = EntryToDt.ToString("yyyy-MM-dd");


				if(RecvdOnFrom== System.DateTime.MinValue)
					sqlCmd.Parameters["@REJRCVDFROM"].Value = System.DBNull.Value;
				else
					sqlCmd.Parameters["@REJRCVDFROM"].Value = RecvdOnFrom; 

				if(RecvdOnTo == System.DateTime.MinValue)
					sqlCmd.Parameters["@REJRCVDTO"].Value = System.DBNull.Value;
				else
					sqlCmd.Parameters["@REJRCVDTO"].Value = RecvdOnTo;



				if(FromClientId!= "")
					sqlCmd.Parameters["@FROM_CLIENT_ID"].Value=FromClientId;
				else
					sqlCmd.Parameters["@FROM_CLIENT_ID"].Value=DBNull.Value;

				if(ToClientId != "")
					sqlCmd.Parameters["@TO_CLIENT_ID"].Value=ToClientId;
				else
					sqlCmd.Parameters["@TO_CLIENT_ID"].Value=DBNull.Value;
			

				if(SlipSeries != "")
					sqlCmd.Parameters["@SLIP_SERIES"].Value=SlipSeries;
				else
					sqlCmd.Parameters["@SLIP_SERIES"].Value=DBNull.Value;

								if(SlipSeries != "")
					sqlCmd.Parameters["@SLIP_SERIES"].Value=SlipSeries;
				else
					sqlCmd.Parameters["@SLIP_SERIES"].Value=DBNull.Value;


				if(FromSlip!="")
				{
					sqlCmd.Parameters["@FROM_SLIP_NO"].Value =Decimal.Parse(FromSlip.Trim());
					sqlCmd.Parameters["@TO_SLIP_NO"].Value = Decimal.Parse(ToSlip.Trim());
				}
				else
				{
					sqlCmd.Parameters["@FROM_SLIP_NO"].Value =DBNull.Value;
					sqlCmd.Parameters["@TO_SLIP_NO"].Value =DBNull.Value;
				}

				if(FromDrn!="")
				{
					sqlCmd.Parameters["@FROM_DRN"].Value =Int64.Parse(FromDrn.Trim());
					sqlCmd.Parameters["@TO_DRN"].Value = Int64.Parse(ToDrn.Trim());
				}
				else
				{
					sqlCmd.Parameters["@FROM_DRN"].Value =DBNull.Value;
					sqlCmd.Parameters["@TO_DRN"].Value =DBNull.Value;
				}

				sqlCmd.Parameters["@Status"].Value= Status;
			
				
				sqlCmd.Parameters["@PageSize"].Value = PgSize;
				sqlCmd.Parameters["@CurrentPage"].Value = CurPage;

				sqlCmd.CommandType=CommandType.StoredProcedure;
				
				ds_Hold = new DataSet();
				DtAdap = new SqlDataAdapter(sqlCmd);
				DtAdap.Fill(ds_Hold,"DEMATREC");
				TotalRec = (int) sqlCmd.Parameters["@TotalRecs"].Value;
				if (ds_Hold.Tables[0].Rows.Count == 0)
				{
					mLastError = "No Records Found";
					return null;
				}
				//ds_Hold.Tables[0].Namespace="DEMATREC";
				return ds_Hold;
			}
			catch(Exception ex)
			{			
				this.mLastError = ex.Message ;
				return null;
			}
		}

		public DataSet getCounterRejectionSlips(string InstCode,int ClientId,string SlipNo,
				string SlipSeries,DateTime FromDate,DateTime ToDate,string ISIN,string Status,
				int CurrentPage,int PageSize,ref int totalRecords,string userID)
		{
			try
			{
				
				SqlConnection oConnect = this.mConnNsdl; 
				SqlCommand oCmd = new SqlCommand("getRejectedSlips",oConnect);								
				oCmd.CommandType = CommandType.StoredProcedure;   

				SqlParameter outParameter1 = new SqlParameter("@TotalRecs",SqlDbType.VarChar,50);
				outParameter1.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter1);	

				oCmd.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int ));
				if(ClientId!=-1)
				   oCmd.Parameters["@ClientId"].Value = ClientId;
				else
				   oCmd.Parameters["@ClientId"].Value = DBNull.Value; 


				oCmd.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				if(SlipSeries!="")
				   oCmd.Parameters["@SlipSeries"].Value = SlipSeries;
				else
					oCmd.Parameters["@SlipSeries"].Value = DBNull.Value;

				
				oCmd.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar,12));
				if(ISIN!="")
					oCmd.Parameters["@ISIN"].Value = ISIN;
				else
					oCmd.Parameters["@ISIN"].Value = DBNull.Value;

				oCmd.Parameters.Add(new SqlParameter("@User_ID",SqlDbType.VarChar,8));
				oCmd.Parameters["@User_ID"].Value = userID.Trim();
				

				oCmd.Parameters.Add(new SqlParameter("@STATUS",SqlDbType.VarChar,3));
				oCmd.Parameters["@STATUS"].Value = Status;

                oCmd.Parameters.Add(new SqlParameter("@SlipNo",SqlDbType.Decimal));
				if(SlipNo!="") 
				    oCmd.Parameters["@SlipNo"].Value = System.Decimal.Parse(SlipNo);
				else
					oCmd.Parameters["@SlipNo"].Value = DBNull.Value;

				oCmd.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.Char,2));
				if (InstCode.Trim()!="ALL")
					oCmd.Parameters["@InstCode"].Value = InstCode;
				else
					oCmd.Parameters["@InstCode"].Value ="%";

				oCmd.Parameters.Add(new SqlParameter("@FromBusinessDate",SqlDbType.DateTime));
				if(FromDate !=DateTime.MinValue)   
					oCmd.Parameters["@FromBusinessDate"].Value = FromDate;
				else
					oCmd.Parameters["@FromBusinessDate"].Value = DBNull.Value;

				oCmd.Parameters.Add(new SqlParameter("@ToBusinessDate",SqlDbType.DateTime));
				if(ToDate !=DateTime.MinValue)   
					oCmd.Parameters["@ToBusinessDate"].Value = ToDate;
				else
					oCmd.Parameters["@ToBusinessDate"].Value = DBNull.Value;


				oCmd.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int ));
				oCmd.Parameters["@CurrentPage"].Value = CurrentPage;

				oCmd.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int ));
				oCmd.Parameters["@PageSize"].Value = PageSize;

				DataSet dsError=new DataSet ();
				SqlDataAdapter sqlDtApt=new SqlDataAdapter (oCmd);
				sqlDtApt.Fill(dsError,"Counter_Rejection"); 
				
				totalRecords=System.Int32.Parse( oCmd.Parameters["@TotalRecs"].Value.ToString());
				return dsError;
			}
			catch(Exception ex)
			{
				this.mLastError=ex.Message;  
				return null;
			}
		}

		public bool SaveRejectedSlips(eDPBOS.NSDL.cCounterRejection oInstruction,ref string Rej_ID,ref DataSet dsErr,string mode) 
		{
			try
			{
			
				SqlConnection oConnect = this.mConnNsdl; 
				SqlCommand oCmd = new SqlCommand("ProcessCounterRejection",oConnect);								
				oCmd.CommandType = CommandType.StoredProcedure;   

				SqlParameter outParameter1 = new SqlParameter("@RetValue",SqlDbType.VarChar,50);
				outParameter1.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter1);	

				SqlParameter outParameter = new SqlParameter("@ID",SqlDbType.VarChar,500);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);	

				
				oCmd.Parameters.Add(new SqlParameter("@CounterRejectionID",SqlDbType.Int ));
				if(oInstruction.InstId!="") 
					oCmd.Parameters["@CounterRejectionID"].Value =oInstruction.InstId;
				else
					oCmd.Parameters["@CounterRejectionID"].Value =System.DBNull.Value ;



				oCmd.Parameters.Add(new SqlParameter("@NOOFCERT",SqlDbType.Int ));
				if(oInstruction.NumberOfCert!="") 
					oCmd.Parameters["@NOOFCERT"].Value =oInstruction.NumberOfCert;
				else
					oCmd.Parameters["@NOOFCERT"].Value =System.DBNull.Value ;


				oCmd.Parameters.Add(new SqlParameter("@NOOFSCRIPT",SqlDbType.Int ));
				if(oInstruction.NumberOfScript!="") 
					oCmd.Parameters["@NOOFSCRIPT"].Value =oInstruction.NumberOfScript;
				else
					oCmd.Parameters["@NOOFSCRIPT"].Value =System.DBNull.Value ;


				oCmd.Parameters.Add(new SqlParameter("@EXECUTIONDATE",SqlDbType.DateTime ));
				if(oInstruction.ExecutionDate!=DateTime.MinValue) 
					oCmd.Parameters["@EXECUTIONDATE"].Value =oInstruction.ExecutionDate;
				else
					oCmd.Parameters["@EXECUTIONDATE"].Value =System.DBNull.Value ;


				oCmd.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int ));
				oCmd.Parameters["@ClientId"].Value = oInstruction.ClientId;

				oCmd.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				oCmd.Parameters["@SlipSeries"].Value = oInstruction.SlipSeries;
				

				oCmd.Parameters.Add(new SqlParameter("@SlipNo",SqlDbType.Decimal));
				oCmd.Parameters["@SlipNo"].Value = System.Decimal.Parse(oInstruction.SlipNo);

				oCmd.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.Char,2));
				if (oInstruction.InstCode.Trim()==null)
					oCmd.Parameters["@InstCode"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@InstCode"].Value = oInstruction.InstCode;
				
				oCmd.Parameters.Add(new SqlParameter("@RejReasonCode",SqlDbType.VarChar,32));
				if(oInstruction.RejReasonCode=="") 
				   oCmd.Parameters["@RejReasonCode"].Value = System.DBNull.Value;
				else
				   oCmd.Parameters["@RejReasonCode"].Value = oInstruction.RejReasonCode;	

				
				oCmd.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar,12 ));
				if(oInstruction.Isin.Trim() =="") 
					oCmd.Parameters["@ISIN"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@ISIN"].Value = oInstruction.Isin;	

				oCmd.Parameters.Add(new SqlParameter("@ID_CSV",SqlDbType.VarChar,500 ));
				if(oInstruction.CSV.Trim() =="") 
					oCmd.Parameters["@ID_CSV"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@ID_CSV"].Value = oInstruction.CSV;	

				oCmd.Parameters.Add(new SqlParameter("@QUANTITY",SqlDbType.Decimal));
				if(oInstruction.Quantity==-1) 
					oCmd.Parameters["@QUANTITY"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@QUANTITY"].Value = oInstruction.Quantity;	

				oCmd.Parameters.Add(new SqlParameter("@Remarks",SqlDbType.VarChar,255  ));
				if(oInstruction.Remarks=="") 
				   oCmd.Parameters["@Remarks"].Value = System.DBNull.Value;
				else
				   oCmd.Parameters["@Remarks"].Value = oInstruction.Remarks;

				oCmd.Parameters.Add(new SqlParameter("@SessionUser",SqlDbType.VarChar,8  ));
				    oCmd.Parameters["@SessionUser"].Value = oInstruction.EntryBy;

				oCmd.Parameters.Add(new SqlParameter("@OpMode",SqlDbType.VarChar,2 ));
				oCmd.Parameters["@OpMode"].Value = mode;

				oCmd.Parameters.Add(new SqlParameter("@BusinessDate",SqlDbType.DateTime));
				if(oInstruction.BusinessDate!=DateTime.MinValue)   
                    oCmd.Parameters["@BusinessDate"].Value = oInstruction.BusinessDate;
				else
					oCmd.Parameters["@BusinessDate"].Value = DBNull.Value;

				oCmd.Parameters.Add(new SqlParameter("@IsBillable",SqlDbType.VarChar,1 ));
				oCmd.Parameters["@IsBillable"].Value = oInstruction.IsBillable;

				DataSet dsError=new DataSet ();
				SqlDataAdapter sqlDtApt=new SqlDataAdapter (oCmd);
				sqlDtApt.Fill(dsError); 
				
				string RetVal=oCmd.Parameters["@RetValue"].Value.ToString();

				if(RetVal.ToUpper() =="TRUE")
				{
					
					Rej_ID=oCmd.Parameters["@ID"].Value.ToString();
					dsErr= dsError;
					return true;
				}
				else
				{
					Rej_ID="";
					dsErr= dsError;
					return false;
				}

			}
			catch(Exception ex)
			{
				this.mLastError=ex.Message;  
			    return false;
			}
		}

		public bool addPldgCloseConfInst( cPldgCloseConfInst  oInstruction,ref string InstId,ref System.Data.DataTable ErrTable)
		{		
	
			string	prcRetVal = "";	
			string mInstId ="";
			DataTable ErrTbl =new DataTable();
			try				
			{										
				SqlConnection oConnect = this.mConnNsdl; 
				SqlCommand oCmd = new SqlCommand("addPldgCloseConfInst",oConnect);								
				oCmd.CommandType = CommandType.StoredProcedure;   
				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput ; 
				oCmd.Parameters.Add(outParameter1);	

				if (oInstruction.InstId.Trim()=="")
					oCmd.Parameters["@INST_ID"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@INST_ID"].Value = oInstruction.InstId ;

				oCmd.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCmd.Parameters["@SLIP_SERIES"].Value = oInstruction.SlipSeries;

				oCmd.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.Decimal));
				oCmd.Parameters["@SLIP_NO"].Value = System.Decimal.Parse(oInstruction.SlipNo);

				oCmd.Parameters.Add(new SqlParameter("@SLIP_SR_NO",SqlDbType.Int));
				oCmd.Parameters["@SLIP_SR_NO"].Value = oInstruction.SlipSrNo;				

				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int ));
				oCmd.Parameters["@CLIENT_ID"].Value = oInstruction.ClientId;
			
				oCmd.Parameters.Add(new SqlParameter("@PLEDGE_NO",SqlDbType.BigInt ));		
				oCmd.Parameters["@PLEDGE_NO"].Value = oInstruction.PledgeNumber ;																					

				//@ Varchar(8) , do it 														
				oCmd.Parameters.Add(new SqlParameter("@PLEDGOR_DP_ID",SqlDbType.VarChar  ));		
				oCmd.Parameters["@PLEDGOR_DP_ID"].Value = oInstruction.PledgorDpId ;																		
			
				oCmd.Parameters.Add(new SqlParameter("@ACCEPT_OR_REJECT",SqlDbType.Char ));		
				oCmd.Parameters["@ACCEPT_OR_REJECT"].Value =System.Char.Parse(oInstruction.Accept);																		

				oCmd.Parameters.Add(new SqlParameter("@PLEDGOR_CLIENT_ID",SqlDbType.Int ));
				if(oInstruction.PledgorClientId  == -1 )
					oCmd.Parameters["@PLEDGOR_CLIENT_ID"].Value = System.DBNull.Value ;				
				else 
					oCmd.Parameters["@PLEDGOR_CLIENT_ID"].Value = oInstruction.PledgorClientId ;				
				
				oCmd.Parameters.Add(new SqlParameter("@INSTRUCTION_NO",SqlDbType.BigInt ));
				if(oInstruction.InstructionNumber  == -1 )
					oCmd.Parameters["@INSTRUCTION_NO"].Value = System.DBNull.Value ;				
				else 
					oCmd.Parameters["@INSTRUCTION_NO"].Value = oInstruction.InstructionNumber ;				

				oCmd.Parameters.Add(new SqlParameter("@INITIATION_INSTRUCTION_NO",SqlDbType.BigInt ));
				if(oInstruction.InitiationInstructionNumber  == -1 )
					oCmd.Parameters["@INITIATION_INSTRUCTION_NO"].Value = System.DBNull.Value ;				
				else 
					oCmd.Parameters["@INITIATION_INSTRUCTION_NO"].Value = oInstruction.InitiationInstructionNumber ;				

				oCmd.Parameters.Add(new SqlParameter("@IS_BILLABLE",SqlDbType.Char));
				oCmd.Parameters["@IS_BILLABLE"].Value = System.Char.Parse(oInstruction.IsBillable) ; 						
				
				oCmd.Parameters.Add(new SqlParameter("@REJECT_REASON_CODE_1",SqlDbType.VarChar,16));
				
				if ( oInstruction.RejectionReasonCode1 == "" )
					oCmd.Parameters["@REJECT_REASON_CODE_1"].Value = System.DBNull.Value ;
				else
					oCmd.Parameters["@REJECT_REASON_CODE_1"].Value = oInstruction.RejectionReasonCode1 ; 						

				
				oCmd.Parameters.Add(new SqlParameter("@REJECT_REASON_CODE_2",SqlDbType.VarChar,16));
				if ( oInstruction.RejectionReasonCode2 == "" )
					oCmd.Parameters["@REJECT_REASON_CODE_2"].Value = System.DBNull.Value ;
				else
					oCmd.Parameters["@REJECT_REASON_CODE_2"].Value = oInstruction.RejectionReasonCode2 ; 						

				oCmd.Parameters.Add(new SqlParameter("@REJECT_REASON_CODE_3",SqlDbType.VarChar,16));
				if ( oInstruction.RejectionReasonCode3 == "" )
					oCmd.Parameters["@REJECT_REASON_CODE_3"].Value = System.DBNull.Value ;
				else
					oCmd.Parameters["@REJECT_REASON_CODE_3"].Value = oInstruction.RejectionReasonCode3 ; 						


				oCmd.Parameters.Add(new SqlParameter("@REJECT_REASON_CODE_4",SqlDbType.VarChar,16));
				if ( oInstruction.RejectionReasonCode4 == "" )
					oCmd.Parameters["@REJECT_REASON_CODE_4"].Value = System.DBNull.Value ;
				else
					oCmd.Parameters["@REJECT_REASON_CODE_4"].Value = oInstruction.RejectionReasonCode4 ; 						


				oCmd.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar));
				oCmd.Parameters["@REMARKS"].Value = oInstruction.Remarks ; 

				oCmd.Parameters.Add(new SqlParameter("@BO_STATUS",SqlDbType.Int ));
				if(oInstruction.BoStatus == -1 )
					oCmd.Parameters["@BO_STATUS"].Value = System.DBNull.Value ;				
				else 
					oCmd.Parameters["@BO_STATUS"].Value = oInstruction.BoStatus ;				

				oCmd.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));
				oCmd.Parameters["@ENTRY_BY"].Value = oInstruction.EntryBy;
						
				oCmd.Parameters.Add(new SqlParameter("@LAST_MODIFIED_BY",SqlDbType.VarChar));
				oCmd.Parameters["@LAST_MODIFIED_BY"].Value =  oInstruction.LastModifiedBy; 							
				    
				oCmd.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				if(oInstruction.BusinessDate == System.DateTime.MinValue )
					oCmd.Parameters["@BUSINESS_DATE"].Value = System.DBNull.Value ;
				else 
					oCmd.Parameters["@BUSINESS_DATE"].Value = oInstruction.BusinessDate ;

				oCmd.Parameters.Add(new SqlParameter("@EXECUTION_DATE",SqlDbType.DateTime));
				if(oInstruction.ExecutionDate == System.DateTime.MinValue )
					oCmd.Parameters["@EXECUTION_DATE"].Value = System.DBNull.Value ;
				else 
					oCmd.Parameters["@EXECUTION_DATE"].Value = oInstruction.ExecutionDate;

				oCmd.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));
				if(oInstruction.LastModifiedOn == DateTime.MinValue)
					oCmd.Parameters["@TIMESTAMP"].Value = System.DBNull.Value; 
				else 
					oCmd.Parameters["@TIMESTAMP"].Value = oInstruction.LastModifiedOn ; 								

					
				SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter2);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmd.Parameters["@RET_VALUE"].Value.ToString();				
						
				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmd.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					return true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					return false;
				}
			}	
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Details " +ex.Message ;
				return false;
			}
		}

		public string[] RejectInstruction(string instCode, string instId,string  RejectionCode,DateTime clientTimeStamp)
		{
			try 
			{
				
				SqlCommand oCmdRelease    = new SqlCommand("RejectInstruction",this.DataConnectionNSDL);
				oCmdRelease.Connection = this.mConnNsdl ;																						
				oCmdRelease.CommandType  = CommandType.StoredProcedure;						
				oCmdRelease.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar ));
				oCmdRelease.Parameters.Add(new SqlParameter("@instructionId",SqlDbType.VarChar ));					
				oCmdRelease.Parameters.Add(new SqlParameter("@rejectionCode",SqlDbType.VarChar));					
				oCmdRelease.Parameters.Add(new SqlParameter("@clientTimeStamp",SqlDbType.DateTime));					
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRelease.Parameters.Add(outParameter);	
				oCmdRelease.Parameters["@InstCode"].Value  = instCode ;
				oCmdRelease.Parameters["@instructionId"].Value  = instId ;					
				oCmdRelease.Parameters["@rejectionCode"].Value  = RejectionCode;					
				oCmdRelease.Parameters["@clientTimeStamp"].Value = clientTimeStamp  ;
				//oCmdRelease.ExecuteNonQuery(); 
				//modified by Jigar On: 03-12-2005
				// Instead of cmd.ExecuteNonQuery using Dataset, coz it ll be passed to XML 
				//and inturn it ll be sent as HTTP Resposnse from INST_SEARCH (View)

				DataSet oDSReject = new DataSet();
				SqlDataAdapter oDaReject = new SqlDataAdapter(oCmdRelease);  
				oDaReject.Fill(oDSReject,"REJECT_INST"); 
				XmlDataDocument docRelease = new XmlDataDocument(oDSReject);

				string sResponseMessage = "";								
				int retVal = System.Int32.Parse(oCmdRelease.Parameters["@retValue"].Value.ToString());
				switch(retVal)
				{
					case 0 :
						sResponseMessage = "Instruction Rejected Successfully";	
						break;	
					case 1 :
						sResponseMessage = "Instruction Rejected Successfully";	
						break;	
					case 2 :							 
						sResponseMessage = "Unknown error 2" ;	
						break;	
					case 3 :
						sResponseMessage = "Records updated by some other user" ;
						break;	
					case 4 :
						sResponseMessage="Unknown error 4";	
						break;	

					case 9 :
						sResponseMessage ="Unknown error";	
						break;	
					default:				
						sResponseMessage= "Unknown error "; 				
						break ;	
				}
				string[] response = {"","","",""};
				response[0] = instId;
				response[1] = sResponseMessage;		
				response[2]=retVal.ToString();		
				response[3] = docRelease.InnerXml; 
				return (response);	
			}			
			catch (Exception ex)
			{
				string[] response = {"","",""};
				response[0]= instId;
				response[1]	= ex.Message;
				response[2] =  "";
				//responseList.Add(response);					
				this.mLastError = "IM : "+ex.Message ; 
				return (response);
			}	

		}


		public string[] CancelReenterInstruction(string instCode, string instId,string RejectionCode,DateTime clientTimeStamp, ref string NewInstId)
		{
			///<HISTORY>
			///TRANSACTION REMOVED - PUSHPI
			///</HISTORY>
			try 
			{
				
				SqlCommand oCmdRelease    = new SqlCommand("CancelReenterInstruction",this.DataConnectionNSDL);
				oCmdRelease.Connection = this.mConnNsdl ;						
				if(this.Transaction != null)
					oCmdRelease.Transaction = this.Transaction ;												
				oCmdRelease.CommandType  = CommandType.StoredProcedure;												
				oCmdRelease.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar ));
				oCmdRelease.Parameters.Add(new SqlParameter("@instructionId",SqlDbType.VarChar ));					
				oCmdRelease.Parameters.Add(new SqlParameter("@rejectionCode",SqlDbType.VarChar));					
				oCmdRelease.Parameters.Add(new SqlParameter("@clientTimeStamp",SqlDbType.DateTime));					
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRelease.Parameters.Add(outParameter);	
				
				outParameter = new SqlParameter("@INST_ID",SqlDbType.VarChar,16);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRelease.Parameters.Add(outParameter);

				oCmdRelease.Parameters["@InstCode"].Value  = instCode;
				oCmdRelease.Parameters["@instructionId"].Value  = instId ;					
				oCmdRelease.Parameters["@clientTimeStamp"].Value = clientTimeStamp  ;
				oCmdRelease.Parameters["@rejectionCode"].Value  = RejectionCode;					
				oCmdRelease.ExecuteNonQuery(); 
				//InstructionResponse response = new InstructionResponse();					          
				string sResponseMessage = "";								
				int retVal = System.Int32.Parse(oCmdRelease.Parameters["@retValue"].Value.ToString());
				NewInstId=oCmdRelease.Parameters["@INST_ID"].Value.ToString();
				switch(retVal)
				{
					case 0 :
						sResponseMessage = "Instruction Cancelled Successfully.";	
						break;	
					case 1 :
						sResponseMessage = "Instruction Cancelled Successfully.";	
						break;	
					case 2 :							 
						sResponseMessage = "Cancellation failed." ;	
						break;	
					case 3 :
						sResponseMessage = "Records updated by some other user" ;
						break;	
					case 4 :
						sResponseMessage="Unknown error 4";	
						break;	

					case 9 :
						sResponseMessage ="Unknown error";	
						break;	
					default:				
						sResponseMessage= "Unknown error "; 				
						break ;	
				}
				string[] response = {"",""};
				response[0] = instId;
				response[1] = sResponseMessage;
				//responseList.Add(response);					
				return (response);
			}			
			catch (Exception ex)
			{
				string[] response = {"",""};
				response[0]= instId;
				response[1]	= ex.Message;
				//responseList.Add(response);					
				this.mLastError = "AccountManager : "+ex.Message ; 
				return (response);
			}	

		}
		
		public string[] CancelInstruction(string instCode, string instId,string RejectionCode,DateTime clientTimeStamp)
		{
			///<HISTORY>
			///TRANSACTION REMOVED - PUSHPI
			///</HISTORY>
			try 
			{
				
				SqlCommand oCmdRelease    = new SqlCommand("CancelInstruction",this.DataConnectionNSDL);
				oCmdRelease.Connection = this.mConnNsdl ;						
				if(this.Transaction != null)
					oCmdRelease.Transaction = this.Transaction ;												
				oCmdRelease.CommandType  = CommandType.StoredProcedure;												
				oCmdRelease.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar ));
				oCmdRelease.Parameters.Add(new SqlParameter("@instructionId",SqlDbType.VarChar ));					
				oCmdRelease.Parameters.Add(new SqlParameter("@rejectionCode",SqlDbType.VarChar));					
				oCmdRelease.Parameters["@rejectionCode"].Value  = RejectionCode;					
				oCmdRelease.Parameters.Add(new SqlParameter("@clientTimeStamp",SqlDbType.DateTime));					
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRelease.Parameters.Add(outParameter);	
				oCmdRelease.Parameters["@InstCode"].Value  = instCode;
				oCmdRelease.Parameters["@instructionId"].Value  = instId ;					
				oCmdRelease.Parameters["@rejectionCode"].Value  = RejectionCode ;					
				oCmdRelease.Parameters["@clientTimeStamp"].Value = clientTimeStamp  ;
				//	oCmdRelease.ExecuteNonQuery(); 
				//modified by Jigar On: 03-12-2005
				// Instead of cmd.ExecuteNonQuery using Dataset, coz it ll be passed to XML 
				//and inturn it ll be sent as HTTP Resposnse

				DataSet oDSCancel = new DataSet();
				SqlDataAdapter oDaCancel = new SqlDataAdapter(oCmdRelease);  
				oDaCancel.Fill(oDSCancel,"CANCEL_INST"); 
				XmlDataDocument docRelease = new XmlDataDocument(oDSCancel);

				//InstructionResponse response = new InstructionResponse();					          
				string sResponseMessage = "";								
				int retVal = System.Int32.Parse(oCmdRelease.Parameters["@retValue"].Value.ToString());
				switch(retVal)
				{
					case 0 :
						sResponseMessage = "Instruction Cancelled Successfully.";	
						break;	
					case 1 :
						sResponseMessage = "Instruction Cancelled Successfully.";	
						break;	
					case 2 :							 
						sResponseMessage = "Cancellation failed. " ;	
						break;	
					case 3 :
						sResponseMessage = "Records updated by some other user" ;
						break;	
					case 4 :
						sResponseMessage="Unknown error 4";	
						break;	
					case 9 :
						sResponseMessage ="Unknown error";	
						break;	
					default:				
						sResponseMessage= "Unknown error "; 				
						break ;	
				}
				string[] response = {"","","",""};
				response[0] = instId;
				response[1] = sResponseMessage;
				response[2]= retVal.ToString();
				response[3]= docRelease.InnerXml;
				//responseList.Add(response);					
				return (response);
			}			
			catch (Exception ex)
			{
				string[] response = {"","",""};
				response[0]= instId;
				response[1]	= ex.Message;
				response[2] =  "";
				//responseList.Add(response);					
				this.mLastError = "AccountManager : "+ex.Message ; 
				return (response);
			}	

		}
		
		public string[] ReleaseInstruction(string instCode, string instId,string userId,DateTime clientTimeStamp)
		{	
			/// <HISTORY>
			/// REMOVED TRANSACTION  PUSHPENFDRA 
			/// </HISTORY>
	
			try 
			{				
				
				SqlCommand oCmdRelease    = new SqlCommand("ReleaseInstruction",this.DataConnectionNSDL);
				oCmdRelease.Connection = this.mConnNsdl ;											
				oCmdRelease.CommandType  = CommandType.StoredProcedure;												
				oCmdRelease.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,2 ));					
				oCmdRelease.Parameters.Add(new SqlParameter("@instructionId",SqlDbType.VarChar,15 ));					
				oCmdRelease.Parameters.Add(new SqlParameter("@clientTimeStamp",SqlDbType.DateTime));					
				oCmdRelease.Parameters.Add(new SqlParameter("@sessionUser",SqlDbType.VarChar,8)); 

				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRelease.Parameters.Add(outParameter);	
				
				//added by jigar on 31-01-2006
				// Reason: instead of displaying message based upon RetValue,
				//         Retrieve Messge from Stored Procedure and then display it.

				SqlParameter outParameter1 = new SqlParameter("@retWarning",SqlDbType.VarChar,300);					
				outParameter1.Direction = ParameterDirection.Output; 
				oCmdRelease.Parameters.Add(outParameter1);	
				//end
				
				oCmdRelease.Parameters["@InstCode"].Value  = instCode ;					
				oCmdRelease.Parameters["@instructionId"].Value  = instId ;					
				if(clientTimeStamp != DateTime.MinValue )
					oCmdRelease.Parameters["@clientTimeStamp"].Value = clientTimeStamp  ;
				else
					oCmdRelease.Parameters["@clientTimeStamp"].Value = System.DBNull.Value;
				oCmdRelease.Parameters["@sessionUser"].Value =  userId.Trim() ;

				DataSet oDSRelease = new DataSet();
				SqlDataAdapter oDaRelease = new SqlDataAdapter(oCmdRelease);  
				oDaRelease.Fill(oDSRelease,"RELEASE_INST"); 
				
				XmlDataDocument docRelease = new XmlDataDocument(oDSRelease);
				
				//oCmdRelease.ExecuteNonQuery(); 
				//InstructionResponse response = new InstructionResponse();					          
				string sResponseMessage = "";								
				
				int retVal = System.Int32.Parse(oCmdRelease.Parameters["@retValue"].Value.ToString());
				sResponseMessage = oCmdRelease.Parameters["@retWarning"].Value.ToString();
				string retMessage  ="";
				
				
				/*switch(retVal)
				{
					case 0 :
						sResponseMessage = "Successfully Released Instruction Id : " + instId ;	
						break;	 
					case 1 :
						sResponseMessage = "Pending For Double Authorization";	
						break;	 
					case 2 :							 
						sResponseMessage = "ISIN Valuation not found" ;	
						break;	
					case 3 :
						sResponseMessage = "Records updated by some other user" ;
						break;	
					case 4 :
						sResponseMessage="Unexpected Error ; Instruction Id not found";	
						break;	
					case 5 :
						sResponseMessage= "Unable to release instruction. Valuation is above the users authorization limit.";	
						break;	
					case 9 :
						sResponseMessage ="Unknown error";	
						break;	
					case 10 :
						sResponseMessage ="Error : User not allowed to release instruction" ;	
						break;
					case 11 :
						sResponseMessage ="Error : Current user cannot process Double Authorization" ;	
						break;
					case 12 :
						sResponseMessage ="Error : Instruction cannot be released, Invalid status. " ;	
						break;
					case 13 :
						sResponseMessage ="Error : Execution Date elapsed, Instruction cannot be released." ;	
						break;
							
							

					default:				
						sResponseMessage= "Unknown error "; 				
						break ;	
				}
				*/

				string[] response = {"","","",""};
				response[0] = instId;
				response[1] = sResponseMessage;
				response[2] = retVal.ToString();
				response[3] = docRelease.InnerXml; 
				//responseList.Add(response);					
				return (response);
			}			
			catch (Exception ex)
			{
				string[] response = {"","",""};
				response[0]= instId;
				response[1]	= ex.Message;
				response[2] =  "";
				//responseList.Add(response);					
				this.mLastError = "AccountManager : "+ex.Message ; 
				return (response);
			}	

		}
		public string GetNextInstruction(string instCode,string instId)
		{
			try
			{
				SqlCommand oCmdRelease    = new SqlCommand("GetNextInstruction",this.DataConnectionNSDL);
				oCmdRelease.Connection = this.mConnNsdl ;											
				oCmdRelease.CommandType  = CommandType.StoredProcedure;												
				oCmdRelease.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar ));					
				oCmdRelease.Parameters.Add(new SqlParameter("@InstId",SqlDbType.VarChar ));					
			
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRelease.Parameters.Add(outParameter);	
				oCmdRelease.Parameters["@InstCode"].Value  = instCode ;					
				oCmdRelease.Parameters["@InstId"].Value  = instId ;					
			
				oCmdRelease.ExecuteNonQuery(); 
				//InstructionResponse response = new InstructionResponse();					          
				int retVal = System.Int32.Parse(oCmdRelease.Parameters["@retValue"].Value.ToString());			
				return retVal.ToString();		
			}
			catch(Exception ex)
			{
				return null;
			}
		}

		public string ValidateNextInstruction(string instCode,string instId)
		{
			try
			{
				SqlCommand oCmdRelease    = new SqlCommand("ValidateNextInstruction",this.DataConnectionNSDL);
				oCmdRelease.Connection = this.mConnNsdl ;											
				oCmdRelease.CommandType  = CommandType.StoredProcedure;												
				oCmdRelease.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,3));					
				oCmdRelease.Parameters.Add(new SqlParameter("@InstId",SqlDbType.VarChar,20));					
			
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRelease.Parameters.Add(outParameter);	
				oCmdRelease.Parameters["@InstCode"].Value  = instCode ;					
				oCmdRelease.Parameters["@InstId"].Value  = instId ;					
			
				oCmdRelease.ExecuteNonQuery(); 
				//InstructionResponse response = new InstructionResponse();					          
				int retVal = System.Int32.Parse(oCmdRelease.Parameters["@retValue"].Value.ToString());			
				return retVal.ToString();		
			}
			catch(Exception ex)
			{
				return null;
			}
		}

		public bool Initialize()
		{
			return(true );
		}
		/*public object getNewInstructionID()
		{			
			object InstId;
			SqlConnection oConnection = this.mConnNsdl; 
			SqlCommand 	UpdateCom =new SqlCommand("update KEY_VALUE set [VALUE] = [VALUE] + 1 where [KEY]='INST_ID'");//+ KeyValue.Trim().ToUpper() + "
			SqlCommand 	SelectCom = new SqlCommand("select [VALUE] from KEY_VALUE where [KEY]='INST_ID'");//" + KeyValue.Trim().ToUpper() + "
			try
			{
				UpdateCom.Connection = oConnection;
				if (this.Transaction != null)
					UpdateCom.Transaction = this.Transaction;
				UpdateCom.ExecuteNonQuery();
				SelectCom.Connection = oConnection;
					SelectCom.Transaction = this.Transaction;
				InstId= SelectCom.ExecuteScalar();
				return(InstId);
             					
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
				
		}
		*/
		public System.Data.DataView getInstructionCodes()
		{
			//string sConnect="Data Source=winsoft2003;Initial Catalog=eDPBOS_NSDL;user id=sa;password=;";     
			SqlConnection oConnection = this.mConnNsdl;
			System.Data.DataTable  InstructionTbl  = new System.Data.DataTable (); 			
			try
			{	
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter("SELECT * from inst_code_mst order by description",oConnection );  							
				oDataAdap.Fill(InstructionTbl);	
				System.Data.DataView Instructions = new System.Data.DataView(InstructionTbl)  ; 						
				return(Instructions);			
			}
			catch (Exception ex)
			{
					
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}

		public System.Data.DataView getTrasferReasonCodes( int TRANSACTION_TYPE,string operationId)
		{
			SqlConnection oConnection = this.mConnNsdl;
			System.Data.DataTable  InstructionTbl  = new System.Data.DataTable (); 			
			try
			{	
				string QueryString = string.Empty;
				switch(operationId)
				{
					case "VIEW" :
					case "REFRESH_VIEW" :
					case "DefVal":
					default :
					{
						QueryString ="SELECT * from TRANSFER_REASON_CODE_MASTER where TRANSACTION_TYPE="+TRANSACTION_TYPE+"";
						break ;
					}
					case "MODIFY" :
					case "REFRESH_MODIFY" :
					case "ADD" :					
					case "" :					
					{
						QueryString ="SELECT * from TRANSFER_REASON_CODE_MASTER WHERE ACTIVE_FLAG='Y' AND TRANSACTION_TYPE="+TRANSACTION_TYPE+"";
						break;
					}
				}
				
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(QueryString,oConnection );  							
				oDataAdap.Fill(InstructionTbl);	
				System.Data.DataView Instructions = new System.Data.DataView(InstructionTbl)  ; 						
				return(Instructions);			
			}
			catch (Exception ex)
			{
					
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}
		public System.Data.DataView getBOStatusCodes()
		{
			SqlConnection oConnection = this.mConnNsdl;
			System.Data.DataTable  InstructionTbl  = new System.Data.DataTable (); 			
			try
			{	
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter("SELECT * FROM TRANSACTION_STATUS WHERE TRANSACTION_TYPE=0",oConnection );  							
				oDataAdap.Fill(InstructionTbl);	
				System.Data.DataView Instructions = new System.Data.DataView(InstructionTbl)  ; 						
				return(Instructions);			
			}
			catch (Exception ex)
			{
					
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}


		public System.Data.DataView getDPMStatusCodes()
		{
			SqlConnection oConnection = this.mConnNsdl;
			System.Data.DataTable  InstructionTbl  = new System.Data.DataTable (); 			
			try
			{	
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
				new System.Data.SqlClient.SqlDataAdapter("SELECT DISTINCT STATUS_CODE,DESCRIPTION FROM TRANSACTION_STATUS",oConnection );  							
				oDataAdap.Fill(InstructionTbl);	
				System.Data.DataView Instructions = new System.Data.DataView(InstructionTbl)  ; 						
				return(Instructions);			
			}
			catch (Exception ex)
			{
					
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}


		public System.Data.DataView getWarnings()
		{
			SqlConnection oConnection = this.mConnNsdl;
			System.Data.DataTable  InstructionTbl  = new System.Data.DataTable (); 			
			try
			{	
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter("SELECT * from inst_ret_errors where errno in(79,77,74)",oConnection );  							
				oDataAdap.Fill(InstructionTbl);	
				System.Data.DataView Instructions = new System.Data.DataView(InstructionTbl)  ; 						
				return(Instructions);			
			}
			catch (Exception ex)
			{
					
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}


		public System.Data.DataView getInstructionCodesForViewInstruction(string UserId)
		{
			//string sConnect="Data Source=winsoft2003;Initial Catalog=eDPBOS_NSDL;user id=sa;password=;";     
			SqlConnection oConnection = this.mConnNsdl;
			System.Data.DataTable  InstructionTbl  = new System.Data.DataTable (); 			
			try
			{	
				
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter("SELECT A.* from INST_CODE_MST A JOIN USER_INST_AUTH_VALUE B on A.INST_CODE = B.INST_CODE where [USER_ID] = '"+ UserId + "' ORDER BY DESCRIPTION",oConnection );  							
				oDataAdap.Fill(InstructionTbl);	
				System.Data.DataView Instructions = new System.Data.DataView(InstructionTbl)  ; 						
				return(Instructions);			
			}
			catch (Exception ex)
			{
					
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}

		public DataTable getDematCertificateDetails(string sInstId)
		{			
			DataTable dtCert = new DataTable();

			string QueryString = 
				" SELECT * FROM DEMAT_REQUEST_DETAIL WHERE INST_ID ='" + sInstId + "'";
			try
			{
				SqlConnection oConnection = this.mConnNsdl; 
				SqlCommand oCmdCert = new SqlCommand(QueryString,oConnection);
				SqlDataAdapter oDaCert = new SqlDataAdapter(oCmdCert);
				oDaCert.Fill(dtCert);
				return dtCert;
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}
		
		public DataTable getBORejectionReasonDescription(string sInstCode,string iRejReasonCode)
		{
			DataTable dtRej = new DataTable();

			string QueryString = 
				"SELECT DESCRIPTION as REJ_REASON FROM INST_REJ_REASONS " +
				"WHERE INST_CODE = '" + sInstCode + "' AND (patindex('%,'+cast(REASON_CODE as varchar)+',%','," + iRejReasonCode + ",')<> 0)"; 
			try
			{
				SqlConnection oConnection = this.mConnNsdl; 
				SqlCommand oCmdRej = new SqlCommand(QueryString,oConnection);
				SqlDataAdapter oDaRej = new SqlDataAdapter(oCmdRej);
				oDaRej.Fill(dtRej);
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
			}
			return (dtRej) ;
		}
		public string getDPMRejectionReasonDescription(string sInstCode,string iRejReasonCode)
		{			
			string sRejReason="";

			string QueryString = 
				"SELECT DESCRIPTION as REJ_REASON FROM REJECTION_REASON_MASTER " +
				"WHERE INST_CODE = '" + sInstCode + "' AND  (patindex('%,' + cast(REJECTION_REASON_SUBTYPE as varchar) + ',%', '," + iRejReasonCode + ",') <> 0) ";
			try  
            {
				DataTable dtRej = new DataTable();
				SqlConnection oConnection = this.mConnNsdl; 
				SqlCommand oCmdRej = new SqlCommand(QueryString,oConnection);
				SqlDataAdapter oDaRej = new SqlDataAdapter(oCmdRej);
				oDaRej.Fill(dtRej);
				if (dtRej.Rows.Count!=0)
				{
					sRejReason=dtRej.Rows[0]["REJ_REASON"].ToString();
				}
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
			}
			return (sRejReason) ;
		}
		
		public DataTable GetMarketTypes()
		{			
			DataTable dtCCMarket = new DataTable();

			string QueryString = 
				"SELECT DISTINCT ltrim(rtrim(DESCRIPTION)) 'DESCRIPTION' FROM MARKET_TYPE_MASTER "+
				"ORDER BY [DESCRIPTION]";
			try
			{
				SqlConnection oConnection = this.mConnNsdl; 
				SqlCommand oCmdCCMkt = new SqlCommand(QueryString,oConnection);
				SqlDataAdapter oDACCMkt = new SqlDataAdapter(oCmdCCMkt);
				oDACCMkt.Fill(dtCCMarket);
				return dtCCMarket;
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}

		public DataSet GetCCMarketTypes()
		{	
			SqlConnection oConnection = this.mConnNsdl;
			DataSet dsCCMarket = new DataSet();
			
			try
			{	
				SqlCommand sqlcom = new SqlCommand("PRC_GetExchangeMarketTypes",oConnection);
				sqlcom.CommandType = CommandType.StoredProcedure;
				
				SqlDataAdapter oDataAdap =	new SqlDataAdapter(sqlcom);  							
				oDataAdap.Fill(dsCCMarket);	
				
				return(dsCCMarket);			
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message; 										
				return(null);
			}
		}
//		public DataTable GetCCMarketTypes()
//		{			
//			DataTable dtCCMarket = new DataTable();
//
//			string QueryString = 
//				" SELECT distinct CC_CALENDAR.CC_ID,BP_MASTER.BP_NAME 'CC_NAME', "+
//				" CC_CALENDAR.CC_MARKET_TYPE,[Description] "+
//				" FROM CC_CALENDAR , Market_type_master ,BP_MASTER "+
//				" where CC_CALENDAR.CC_MARKET_TYPE =  Market_type_master.MARKET_TYPE "+
//				" and CC_CALENDAR.CC_ID =  Market_type_master.CC_ID "+
//				" and BP_MASTER.BP_ID  = CC_CALENDAR.CC_ID "+
//				" AND MARKET_TYPE_MASTER.STATUS = 'A' "+
//				" order by  [Description]";
//
//			try
//			{
//				SqlConnection oConnection = this.mConnNsdl; 
//				SqlCommand oCmdCCMkt = new SqlCommand(QueryString,oConnection);
//				SqlDataAdapter oDACCMkt = new SqlDataAdapter(oCmdCCMkt);
//				oDACCMkt.Fill(dtCCMarket);
//				return dtCCMarket;
//			}
//			catch (Exception ex)
//			{	
//				this.mLastError = ex.Message   ; 										
//				return(null);
//			}
//		}

		public DataTable GetCCMarketTypes(string CC_id,string MktType)
		{			
			DataTable dtCCMarket = new DataTable();
			string QueryString ="";
			if(MktType == "A")
			{
				QueryString = 
					"SELECT distinct CC_ID,ltrim(rtrim(DESCRIPTION)) 'Description' ,market_type as CC_MARKET_TYPE,STATUS FROM MARKET_TYPE_MASTER "+
					"Where MARKET_TYPE_MASTER.CC_ID='" + CC_id + "' ORDER BY [DESCRIPTION]";
			}
			else
			{
				QueryString = 
					"SELECT distinct A.CC_ID, CC_MARKET_TYPE FROM CC_CALENDAR A LEFT JOIN MARKET_TYPE_MASTER B"+
					" ON A.CC_ID=B.CC_ID AND A.CC_MARKET_TYPE=B.MARKET_TYPE WHERE B.CC_ID IS NULL";
			}

			try
			{
				SqlConnection oConnection = this.mConnNsdl; 
				SqlCommand oCmdCCMkt = new SqlCommand(QueryString,oConnection);
				SqlDataAdapter oDACCMkt = new SqlDataAdapter(oCmdCCMkt);
				oDACCMkt.Fill(dtCCMarket);
				return dtCCMarket;
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}

		public DataTable GetCCDetails()
		{			
			DataTable dtCCDtls = new DataTable();

			string QueryString = 
				" SELECT distinct CC_CALENDAR.CC_ID,BP_MASTER.BP_NAME 'CC_NAME' "+
				" FROM CC_CALENDAR,BP_MASTER "+
				" where BP_MASTER.BP_ID  = CC_CALENDAR.CC_ID "+
				" AND BP_ROLE_CODE = '2' " +
				" Order by BP_MASTER.BP_NAME";


			try
			{
				SqlConnection oConnection = this.mConnNsdl; 
				SqlCommand oCmdCCDtls = new SqlCommand(QueryString,oConnection);
				SqlDataAdapter oDACCDtls = new SqlDataAdapter(oCmdCCDtls);
				oDACCDtls.Fill(dtCCDtls);
				return dtCCDtls;
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}

		public bool AddMarketType(string cc_id,int mk_type,string desc,string status)
		{			
			string QueryString = 
				"Insert into Market_Type_Master values('" + cc_id + "'," + mk_type + ",'" + desc + "','" + status + "')";
			try
			{
				SqlConnection oConnection = this.mConnNsdl; 
				string str ="Select count(*) from market_type_master where cc_id='" + cc_id + "' and market_type=" + mk_type; 
				SqlCommand oCmdCCDtls1 = new SqlCommand(str,oConnection);
				int num = Int32.Parse(oCmdCCDtls1.ExecuteScalar().ToString());
				if(num <= 0)
				{	
					SqlCommand oCmdCCDtls = new SqlCommand(QueryString,oConnection);
					oCmdCCDtls.ExecuteNonQuery();
					return true;
				}
				else
				{
					this.mLastError = "Current CC_ID and Market_type combination already exists.";	
					return false;
				}
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return false;
			}
		}

		public bool UpdateMarketType(string cc_id,int mk_type,string desc)
		{			
			string QueryString="";
			try
			{
				SqlConnection oConnection = this.mConnNsdl; 
				
				QueryString = 
					"Update Market_Type_master  set Description='" + desc + "'" +
					" where cc_id='" + cc_id + "' and market_type=" + mk_type;

				SqlCommand oCmdCCDtls = new SqlCommand(QueryString,oConnection);
				oCmdCCDtls.ExecuteNonQuery();
				return true;
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message + QueryString; 										
				return false;
			}
		}

		
		public string GetXmlDpmStatus()
		{
			DataTable dtDpmStatus = new DataTable();

			string QueryString = 
				"select b.INST_CODE, a.* from transaction_status a join trans_type_master b "+
				" on a.TRANSACTION_TYPE = b.TRANSACTION_TYPE where b.inst_code is not null "+
				" order by  b.INST_CODE ";		

			try
			{
				SqlConnection oConnection = this.mConnNsdl; 
				SqlCommand oCmdDpmStatus = new SqlCommand(QueryString,oConnection);
				SqlDataAdapter oDADpmStatus = new SqlDataAdapter(oCmdDpmStatus);
				oDADpmStatus.Fill(dtDpmStatus);
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}

			string xmlstring="<DPM_STATUS>";
			int i =0;
			if(dtDpmStatus!=null)
			{
				while(i < dtDpmStatus.Rows.Count)
				{
					xmlstring +="<STATUS InstCode='"+dtDpmStatus.Rows[i]["INST_CODE"].ToString();
					xmlstring +="' TransType='"+dtDpmStatus.Rows[i]["TRANSACTION_TYPE"].ToString();
					xmlstring +="' StatusCode='"+dtDpmStatus.Rows[i]["STATUS_CODE"].ToString();
					xmlstring +="'>";
					xmlstring += dtDpmStatus.Rows[i]["DESCRIPTION"].ToString();
					xmlstring += "</STATUS>";
					i++;
				}
				xmlstring +="</DPM_STATUS>";
			}
			
			return xmlstring;
		} 
		

		public string GetXmlIslandCCMkt()
		{
			DataSet dsExchangeMktType = new DataSet();
			dsExchangeMktType = this.GetCCMarketTypes();
			
			DataTable dtCCdtls = new DataTable();
			DataTable dtCCMkts = new DataTable();

			//dtCCdtls = this.GetCCDetails();
			//dtCCMkts = this.GetCCMarketTypes();

			if(dsExchangeMktType != null)
			{
				dtCCdtls = dsExchangeMktType.Tables[0];
				dtCCMkts = dsExchangeMktType.Tables[1];
			}
			
			string xmlstring="<CC_MKT>";
			int i =0;
			if(dtCCdtls!=null)
			{
				while(i < dtCCdtls.Rows.Count)
				{
					string CCID = dtCCdtls.Rows[i]["CC_ID"].ToString().Trim();
					string CcName = dtCCdtls.Rows[i]["CC_NAME"].ToString().Trim();
					xmlstring += "<CC id='";
					xmlstring += CCID;
					xmlstring += "' ";
					xmlstring += "CcName ='";
					xmlstring += CcName ;
					xmlstring +="'>";
					int j =0; 
					while(j < dtCCMkts.Rows.Count)
					{
						string MktCcId = dtCCMkts.Rows[j]["CC_ID"].ToString().Trim();
						string CcMktType = dtCCMkts.Rows[j]["CC_MARKET_TYPE"].ToString().Trim();
						string CcMktDesc = dtCCMkts.Rows[j]["Description"].ToString().ToString().Trim();
						if(CCID.ToUpper() == MktCcId.ToUpper())
						{
							xmlstring += "<MKT_TYPE code='";
							xmlstring += CcMktType ;
							xmlstring += "' ";
							xmlstring += "description ='";
							xmlstring += CcMktDesc ;
							xmlstring += "'/>";
						}
						j++;
					}
					xmlstring += "</CC>";
					i++;
				}
			}
			xmlstring += "</CC_MKT>";
			return xmlstring;

		}
 
		
		public bool addPledgeConfirmInstruction(cPledgeConfirmationInstruction oInstruction,ref string InstId,ref System.Data.DataTable ErrTable)
		{		
			string	prcRetVal = "";	
			string mInstId ="";
			DataTable ErrTbl =new DataTable();
			try				
			{		
								
				SqlConnection oConnect = this.mConnNsdl; 
				SqlCommand oCmd = new SqlCommand("addPledgeConfInst",oConnect);								
				oCmd.CommandType = CommandType.StoredProcedure;   
				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput ; 
				oCmd.Parameters.Add(outParameter1);	

				if (oInstruction.InstId.Trim()=="")
					oCmd.Parameters["@INST_ID"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@INST_ID"].Value = oInstruction.InstId ;

				oCmd.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCmd.Parameters["@SLIP_SERIES"].Value = oInstruction.SlipSeries;

				oCmd.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.Decimal));
				oCmd.Parameters["@SLIP_NO"].Value = System.Decimal.Parse(oInstruction.SlipNo);

				oCmd.Parameters.Add(new SqlParameter("@SLIP_SR_NO",SqlDbType.Int));
				oCmd.Parameters["@SLIP_SR_NO"].Value = oInstruction.SlipSrNo;				

				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int ));
				oCmd.Parameters["@CLIENT_ID"].Value = oInstruction.ClientId;
			
				oCmd.Parameters.Add(new SqlParameter("@PLEDGE_NO",SqlDbType.BigInt ));		
				oCmd.Parameters["@PLEDGE_NO"].Value = oInstruction.PledgeNumber ;																					

				//@ Varchar(8) , do it 														
				oCmd.Parameters.Add(new SqlParameter("@PLEDGOR_DP_ID",SqlDbType.VarChar,8  ));		
				oCmd.Parameters["@PLEDGOR_DP_ID"].Value = oInstruction.PledgorDpId ;																		
			
				oCmd.Parameters.Add(new SqlParameter("@ACCEPT_OR_REJECT",SqlDbType.Char,1 ));		
				oCmd.Parameters["@ACCEPT_OR_REJECT"].Value =System.Char.Parse(oInstruction.Accept);
				
				oCmd.Parameters.Add(new SqlParameter("@TRANS_TYPE",SqlDbType.Char,1 ));		
				oCmd.Parameters["@TRANS_TYPE"].Value =System.Char.Parse(oInstruction.TransType);										

				oCmd.Parameters.Add(new SqlParameter("@PLEDGOR_CLIENT_ID",SqlDbType.Int ));
				if(oInstruction.PledgorClientId  == -1 )
					oCmd.Parameters["@PLEDGOR_CLIENT_ID"].Value = System.DBNull.Value ;				
				else 
					oCmd.Parameters["@PLEDGOR_CLIENT_ID"].Value = oInstruction.PledgorClientId ;				
				
				oCmd.Parameters.Add(new SqlParameter("@INSTRUCTION_NO",SqlDbType.BigInt ));
				if(oInstruction.InstructionNumber  == -1 )
					oCmd.Parameters["@INSTRUCTION_NO"].Value = System.DBNull.Value ;				
				else 
					oCmd.Parameters["@INSTRUCTION_NO"].Value = oInstruction.InstructionNumber ;				

				oCmd.Parameters.Add(new SqlParameter("@IS_BILLABLE",SqlDbType.Char));
				oCmd.Parameters["@IS_BILLABLE"].Value = System.Char.Parse(oInstruction.IsBillable) ; 						
				
				oCmd.Parameters.Add(new SqlParameter("@REJECT_REASON_CODE_1",SqlDbType.VarChar,16));
				
				if ( oInstruction.RejectionReasonCode1 == "" )
					oCmd.Parameters["@REJECT_REASON_CODE_1"].Value = System.DBNull.Value ;
				else
					oCmd.Parameters["@REJECT_REASON_CODE_1"].Value = oInstruction.RejectionReasonCode1 ; 						

				
				oCmd.Parameters.Add(new SqlParameter("@REJECT_REASON_CODE_2",SqlDbType.VarChar,16));
				if ( oInstruction.RejectionReasonCode2 == "" )
					oCmd.Parameters["@REJECT_REASON_CODE_2"].Value = System.DBNull.Value ;
				else
					oCmd.Parameters["@REJECT_REASON_CODE_2"].Value = oInstruction.RejectionReasonCode2 ; 						



				oCmd.Parameters.Add(new SqlParameter("@REJECT_REASON_CODE_3",SqlDbType.VarChar,16));
				if ( oInstruction.RejectionReasonCode3 == "" )
					oCmd.Parameters["@REJECT_REASON_CODE_3"].Value = System.DBNull.Value ;
				else
					oCmd.Parameters["@REJECT_REASON_CODE_3"].Value = oInstruction.RejectionReasonCode3 ; 						


				oCmd.Parameters.Add(new SqlParameter("@REJECT_REASON_CODE_4",SqlDbType.VarChar,16));
				if ( oInstruction.RejectionReasonCode4 == "" )
					oCmd.Parameters["@REJECT_REASON_CODE_4"].Value = System.DBNull.Value ;
				else
					oCmd.Parameters["@REJECT_REASON_CODE_4"].Value = oInstruction.RejectionReasonCode4 ; 						


				oCmd.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar,40));
				oCmd.Parameters["@REMARKS"].Value = oInstruction.Remarks ; 

				oCmd.Parameters.Add(new SqlParameter("@BO_STATUS",SqlDbType.Int ));
				if(oInstruction.BoStatus == -1 )
					oCmd.Parameters["@BO_STATUS"].Value = System.DBNull.Value ;				
				else 
					oCmd.Parameters["@BO_STATUS"].Value = oInstruction.BoStatus ;				

				oCmd.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));
				oCmd.Parameters["@ENTRY_BY"].Value = oInstruction.EntryBy;
				
				oCmd.Parameters.Add(new SqlParameter("@LAST_MODIFIED_BY",SqlDbType.VarChar));
				oCmd.Parameters["@LAST_MODIFIED_BY"].Value =  oInstruction.LastModifiedBy; 							
		    
				oCmd.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				if(oInstruction.BusinessDate == System.DateTime.MinValue )
					oCmd.Parameters["@BUSINESS_DATE"].Value = System.DBNull.Value ;
				else 
					oCmd.Parameters["@BUSINESS_DATE"].Value = oInstruction.BusinessDate ;

				oCmd.Parameters.Add(new SqlParameter("@EXECUTION_DATE",SqlDbType.DateTime));
				if(oInstruction.ExecutionDate== System.DateTime.MinValue )
					oCmd.Parameters["@EXECUTION_DATE"].Value = System.DBNull.Value ;
				else 
					oCmd.Parameters["@EXECUTION_DATE"].Value = oInstruction.ExecutionDate;


				oCmd.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));
				if(oInstruction.LastModifiedOn == DateTime.MinValue)
					oCmd.Parameters["@TIMESTAMP"].Value = System.DBNull.Value; 
				else 
					oCmd.Parameters["@TIMESTAMP"].Value = oInstruction.LastModifiedOn ;

                oCmd.Parameters.Add(new SqlParameter("@MARGIN_PLEDGE_REPLEDGE_INDICATOR", SqlDbType.VarChar));
                    oCmd.Parameters["@MARGIN_PLEDGE_REPLEDGE_INDICATOR"].Value = oInstruction.PledgeRepledgeInd;

                oCmd.Parameters.Add(new SqlParameter("@CHANNEL_INDICATOR", SqlDbType.Int));
                if (oInstruction.ChannelInd != 0)
                    oCmd.Parameters["@CHANNEL_INDICATOR"].Value = oInstruction.ChannelInd;
                else
                    oCmd.Parameters["@CHANNEL_INDICATOR"].Value = DBNull.Value;

                oCmd.Parameters.Add(new SqlParameter("@TRANSACTION_ID", SqlDbType.BigInt));
                if (oInstruction.TransactionID != 0)
                    oCmd.Parameters["@TRANSACTION_ID"].Value = oInstruction.TransactionID;
                else
                    oCmd.Parameters["@TRANSACTION_ID"].Value = DBNull.Value;
			
				SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter2);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmd.Parameters["@RET_VALUE"].Value.ToString();				
				
				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmd.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					return true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					return false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Details " +ex.Message +ex.StackTrace ;
				return false;
			}
		}

		/// <summary>
		/// addPledgeInitiationInstruction adds new plegde initiation 
		/// instruction 
		/// </summary>
		/// <param name="oInstruction"></param>
		/// <param name="InstId"></param>
		/// <param name="ErrTable"></param>
		/// <returns></returns>
		public bool addPledgeInitiationInstruction(cPledgeInitiaionInstruction  oInstruction,ref string InstId,ref System.Data.DataTable ErrTable)
		{		
			string	prcRetVal = "";	
			string mInstId ="";
			DataTable ErrTbl =new DataTable();
			try
				
			{		
				SqlConnection oConnect = this.mConnNsdl; 
				
				SqlCommand oCmd = new SqlCommand("addPledgeInitInst",oConnect);								
				oCmd.CommandType = CommandType.StoredProcedure;   

				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput ; 
				oCmd.Parameters.Add(outParameter1);	
				

				if (oInstruction.InstId.Trim()=="")
					oCmd.Parameters["@INST_ID"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@INST_ID"].Value = oInstruction.InstId ;

				oCmd.Parameters.Add(new SqlParameter("@PLEDGEE_CLIENT_ID",SqlDbType.Int));
				oCmd.Parameters["@PLEDGEE_CLIENT_ID"].Value = oInstruction.PledgeeClientId; 
				
				oCmd.Parameters.Add(new SqlParameter("@PLEDGEE_DP_ID",SqlDbType.VarChar));
				oCmd.Parameters["@PLEDGEE_DP_ID"].Value = oInstruction.PledgeeDpId ;

				oCmd.Parameters.Add(new SqlParameter("@AGREEMENT_NO",SqlDbType.VarChar ));
				oCmd.Parameters["@AGREEMENT_NO"].Value = oInstruction.AgreementNumber ;

				oCmd.Parameters.Add(new SqlParameter("@TRANS_TYPE",SqlDbType.VarChar));
				oCmd.Parameters["@TRANS_TYPE"].Value = oInstruction.TransType ;		
		
				oCmd.Parameters.Add(new SqlParameter("@LAST_MODIFIED_BY",SqlDbType.VarChar));
				oCmd.Parameters["@LAST_MODIFIED_BY"].Value =  oInstruction.LastModifiedBy; 

				oCmd.Parameters.Add(new SqlParameter("@CLOSURE_DATE",SqlDbType.DateTime));
				if(oInstruction.ClosureDate != System.DateTime.MinValue )
					oCmd.Parameters["@CLOSURE_DATE"].Value = oInstruction.ClosureDate;
				else 
					oCmd.Parameters["@CLOSURE_DATE"].Value = System.DBNull.Value;

				oCmd.Parameters.Add(new SqlParameter("@PLEDGE_QTY",SqlDbType.Decimal));
				oCmd.Parameters["@PLEDGE_QTY"].Value = oInstruction.PledgeQtty ;

				oCmd.Parameters.Add(new SqlParameter("@CLOSED_QTY",SqlDbType.Decimal));
				oCmd.Parameters["@CLOSED_QTY"].Value = oInstruction.ClosedQtty ;

				oCmd.Parameters.Add(new SqlParameter("@INVOKED_QTY",SqlDbType.Decimal));
				oCmd.Parameters["@INVOKED_QTY"].Value = oInstruction.InvokedQtty ;

				
				oCmd.Parameters.Add(new SqlParameter("@EXECUTION_DATE",SqlDbType.DateTime));
				if(oInstruction.ExecutionDate == System.DateTime.MinValue)
					oCmd.Parameters["@EXECUTION_DATE"].Value = System.DBNull.Value;
				else 
					oCmd.Parameters["@EXECUTION_DATE"].Value = oInstruction.ExecutionDate ;
                
				oCmd.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar));
				oCmd.Parameters["@REMARKS"].Value = oInstruction.Remarks ; 

				oCmd.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCmd.Parameters["@SLIP_SERIES"].Value = oInstruction.SlipSeries;

				oCmd.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.Decimal));
				oCmd.Parameters["@SLIP_NO"].Value = System.Decimal.Parse(oInstruction.SlipNo);

				oCmd.Parameters.Add(new SqlParameter("@SLIP_SR_NO",SqlDbType.Int));
				oCmd.Parameters["@SLIP_SR_NO"].Value = oInstruction.SlipSrNo;

				oCmd.Parameters.Add(new SqlParameter("@IS_BILLABLE",SqlDbType.Char,1));
				oCmd.Parameters["@IS_BILLABLE"].Value = oInstruction.IsBillable;
				
				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int ));
				oCmd.Parameters["@CLIENT_ID"].Value = oInstruction.ClientId;

				oCmd.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar,12));				
				oCmd.Parameters["@ISIN"].Value = oInstruction.Isin;																					
				

				oCmd.Parameters.Add(new SqlParameter("@BO_STATUS",SqlDbType.Int ));
				oCmd.Parameters["@BO_STATUS"].Value = oInstruction.BoStatus ;

				oCmd.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));
				if(oInstruction.LastModifiedOn == DateTime.MinValue)
					oCmd.Parameters["@TIMESTAMP"].Value = System.DBNull.Value; 
				else 
					oCmd.Parameters["@TIMESTAMP"].Value = oInstruction.LastModifiedOn ; 								

				
				oCmd.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				if(oInstruction.BusinessDate == System.DateTime.MinValue )
					oCmd.Parameters["@BUSINESS_DATE"].Value = System.DBNull.Value ;
				else 
					oCmd.Parameters["@BUSINESS_DATE"].Value = oInstruction.BusinessDate ;


				oCmd.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));
				oCmd.Parameters["@ENTRY_BY"].Value = oInstruction.EntryBy;
				
				//Added on 03-08
				oCmd.Parameters.Add(new SqlParameter("@LOCK_RELEASE_DATE",SqlDbType.DateTime));
				if(oInstruction.LockReleasedate == System.DateTime.MinValue)
					oCmd.Parameters["@LOCK_RELEASE_DATE"].Value = System.DBNull.Value;
				else 
					oCmd.Parameters["@LOCK_RELEASE_DATE"].Value = oInstruction.LockReleasedate ;

				oCmd.Parameters.Add(new SqlParameter("@LOCK_REASON",SqlDbType.Int));
				if(oInstruction.LockReason != -1)
				{
					oCmd.Parameters["@LOCK_REASON"].Value = oInstruction.LockReason; 
				}
				else
				{
					oCmd.Parameters["@LOCK_REASON"].Value = System.DBNull.Value;
				}
                //end

                //added by kajal 

                oCmd.Parameters.Add(new SqlParameter("@ORIGINAL_ORDER_REFERENCE", SqlDbType.BigInt));
                if (oInstruction.OriginalOrderRefNo != 0)
                    oCmd.Parameters["@ORIGINAL_ORDER_REFERENCE"].Value = oInstruction.OriginalOrderRefNo;
                else
                    oCmd.Parameters["@ORIGINAL_ORDER_REFERENCE"].Value = DBNull.Value;

                oCmd.Parameters.Add(new SqlParameter("@MARGIN_PLEDGE_REPLEDGE_INDICATOR", SqlDbType.VarChar, 2));
                oCmd.Parameters["@MARGIN_PLEDGE_REPLEDGE_INDICATOR"].Value = oInstruction.PledgeRepledgeInd;

                oCmd.Parameters.Add(new SqlParameter("@TM_ID", SqlDbType.VarChar, 8));
                oCmd.Parameters["@TM_ID"].Value = oInstruction.TMID;

                oCmd.Parameters.Add(new SqlParameter("@CM_ID", SqlDbType.VarChar, 8));
                oCmd.Parameters["@CM_ID"].Value = oInstruction.CMID;

                oCmd.Parameters.Add(new SqlParameter("@CC_ID", SqlDbType.VarChar, 8));
                oCmd.Parameters["@CC_ID"].Value = oInstruction.CCID;

                oCmd.Parameters.Add(new SqlParameter("@UCC_CODE", SqlDbType.VarChar, 10));
                oCmd.Parameters["@UCC_CODE"].Value = oInstruction.UCCCode;

                oCmd.Parameters.Add(new SqlParameter("@EXCHANGE_CODE", SqlDbType.VarChar, 2));
                if (oInstruction.ExchangeCode == "")
                    oCmd.Parameters["@EXCHANGE_CODE"].Value = DBNull.Value;
                else
                    oCmd.Parameters["@EXCHANGE_CODE"].Value = oInstruction.ExchangeCode;

                oCmd.Parameters.Add(new SqlParameter("@SEGMENT", SqlDbType.VarChar, 2));
                oCmd.Parameters["@SEGMENT"].Value = oInstruction.Segment;

                oCmd.Parameters.Add(new SqlParameter("@CP_CODE", SqlDbType.VarChar, 12));
                oCmd.Parameters["@CP_CODE"].Value = oInstruction.CPCode;

                oCmd.Parameters.Add(new SqlParameter("@CHANNEL_INDICATOR", SqlDbType.Int));
                if (oInstruction.ChannelInd != 0)
                    oCmd.Parameters["@CHANNEL_INDICATOR"].Value = oInstruction.ChannelInd;
                else
                    oCmd.Parameters["@CHANNEL_INDICATOR"].Value = DBNull.Value;

                oCmd.Parameters.Add(new SqlParameter("@ORIGINAL_ORDER_DPID", SqlDbType.VarChar, 8));
                oCmd.Parameters["@ORIGINAL_ORDER_DPID"].Value = oInstruction.OriginalOrderDPID;
                //End


                    //oCmd.Parameters.Add(new SqlParameter("@ENTRY_ON",SqlDbType.DateTime));			
                    //oCmd.Parameters["@ENTRY_ON"].Value = oInstruction.EntryOn;

                SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter2);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmd.Parameters["@RET_VALUE"].Value.ToString();				
				
				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmd.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					return true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					return false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Details " +ex.Message ;
				return false;
			}
		}
		public bool addPledgeInvocationInstruction(cPledgeInvocation oInstruction,ref string InstId,ref System.Data.DataTable ErrTable)
		{		
			string	prcRetVal = "";	
			string mInstId ="";
			DataTable ErrTbl =new DataTable();
			try
			{		
				SqlConnection oConnect = this.mConnNsdl; 
				SqlCommand oCmd = new SqlCommand("addPledgeInvocationInst",oConnect);								
				oCmd.CommandType = CommandType.StoredProcedure;   

				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput ; 
				oCmd.Parameters.Add(outParameter1);	
				

				if (oInstruction.InstId.Trim()=="")
					oCmd.Parameters["@INST_ID"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@INST_ID"].Value = oInstruction.InstId ;

				oCmd.Parameters.Add(new SqlParameter("@PLEDGOR_CLIENT_ID",SqlDbType.Int));
				oCmd.Parameters["@PLEDGOR_CLIENT_ID"].Value = oInstruction.PledgorClientId; 
				oCmd.Parameters.Add(new SqlParameter("@PLEDGOR_DP_ID",SqlDbType.VarChar,8));
				oCmd.Parameters["@PLEDGOR_DP_ID"].Value = oInstruction.PledgorDpId ;
				oCmd.Parameters.Add(new SqlParameter("@AGREEMENT_NO",SqlDbType.VarChar ,20));
				oCmd.Parameters["@AGREEMENT_NO"].Value = oInstruction.AgreementNumber ;

				oCmd.Parameters.Add(new SqlParameter("@PLEGDE_NO",SqlDbType.BigInt));
				oCmd.Parameters["@PLEGDE_NO"].Value = oInstruction.PledgeNo ; 

				oCmd.Parameters.Add(new SqlParameter("@TRANS_TYPE",SqlDbType.VarChar,1));
				oCmd.Parameters["@TRANS_TYPE"].Value = oInstruction.TransType ;		
		
				oCmd.Parameters.Add(new SqlParameter("@LAST_MODIFIED_BY",SqlDbType.VarChar));
				oCmd.Parameters["@LAST_MODIFIED_BY"].Value =  oInstruction.LastModifiedBy; 

				oCmd.Parameters.Add(new SqlParameter("@CLOSURE_DATE",SqlDbType.DateTime));
				if(oInstruction.ClosureDate != System.DateTime.MinValue )
					oCmd.Parameters["@CLOSURE_DATE"].Value = oInstruction.ClosureDate;
				else 
					oCmd.Parameters["@CLOSURE_DATE"].Value = System.DBNull.Value;

				oCmd.Parameters.Add(new SqlParameter("@PLEDGE_QTY",SqlDbType.Decimal));
				oCmd.Parameters["@PLEDGE_QTY"].Value = oInstruction.PledgeQty  ;

				oCmd.Parameters.Add(new SqlParameter("@INVOKE_QTY",SqlDbType.Decimal));
				oCmd.Parameters["@INVOKE_QTY"].Value = oInstruction.InvokeQty ;


				oCmd.Parameters.Add(new SqlParameter("@EXECUTION_DATE",SqlDbType.DateTime));
				if(oInstruction.ExecutionDate == System.DateTime.MinValue)
					oCmd.Parameters["@EXECUTION_DATE"].Value = System.DBNull.Value;
				else 
					oCmd.Parameters["@EXECUTION_DATE"].Value = oInstruction.ExecutionDate ;
                
				oCmd.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar,40));
				oCmd.Parameters["@REMARKS"].Value = oInstruction.Remarks ; 

				oCmd.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCmd.Parameters["@SLIP_SERIES"].Value = oInstruction.SlipSeries;

				oCmd.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.Decimal));
				oCmd.Parameters["@SLIP_NO"].Value = System.Decimal.Parse(oInstruction.SlipNo);

				oCmd.Parameters.Add(new SqlParameter("@SLIP_SR_NO",SqlDbType.Int));
				oCmd.Parameters["@SLIP_SR_NO"].Value = oInstruction.SlipSrNo;

				oCmd.Parameters.Add(new SqlParameter("@IS_BILLABLE",SqlDbType.Char,1));
				oCmd.Parameters["@IS_BILLABLE"].Value = oInstruction.IsBillable;
				
				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int ));
				oCmd.Parameters["@CLIENT_ID"].Value = oInstruction.ClientId;

				oCmd.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar,12));				
				oCmd.Parameters["@ISIN"].Value = oInstruction.Isin;																					
				

				oCmd.Parameters.Add(new SqlParameter("@BO_STATUS",SqlDbType.Int ));
				oCmd.Parameters["@BO_STATUS"].Value = oInstruction.BoStatus ;

				oCmd.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));
				if(oInstruction.LastModifiedOn == DateTime.MinValue)
					oCmd.Parameters["@TIMESTAMP"].Value = System.DBNull.Value; 
				else 
					oCmd.Parameters["@TIMESTAMP"].Value = oInstruction.LastModifiedOn ; 								

				
				oCmd.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				if(oInstruction.BusinessDate == System.DateTime.MinValue )
					oCmd.Parameters["@BUSINESS_DATE"].Value = System.DBNull.Value ;
				else 
					oCmd.Parameters["@BUSINESS_DATE"].Value = oInstruction.BusinessDate ;


				oCmd.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));
				oCmd.Parameters["@ENTRY_BY"].Value = oInstruction.EntryBy;
				
				//oCmd.Parameters.Add(new SqlParameter("@ENTRY_ON",SqlDbType.DateTime));			
				//oCmd.Parameters["@ENTRY_ON"].Value = oInstruction.EntryOn;

                //oCmd.Parameters.Add(new SqlParameter("@ENTRY_ON",SqlDbType.DateTime));			
                //oCmd.Parameters["@ENTRY_ON"].Value = oInstruction.EntryOn;

                oCmd.Parameters.Add(new SqlParameter("@INST_CONSIDERATION", SqlDbType.VarChar, 255));
                oCmd.Parameters["@INST_CONSIDERATION"].Value = oInstruction.InstConsideration;

                oCmd.Parameters.Add(new SqlParameter("@STAMP_DUTY_PAYMENT_INDICATOR", SqlDbType.Int, 1));
                oCmd.Parameters["@STAMP_DUTY_PAYMENT_INDICATOR"].Value = oInstruction.StampDutyPaymentIndicator;

                //Added by Abhilash
                oCmd.Parameters.Add(new SqlParameter("@ORIGINAL_ORDER_REFERENCE", SqlDbType.BigInt));
                if (oInstruction.OriginalOrderRefNo != 0)
                    oCmd.Parameters["@ORIGINAL_ORDER_REFERENCE"].Value = oInstruction.OriginalOrderRefNo;
                else
                    oCmd.Parameters["@ORIGINAL_ORDER_REFERENCE"].Value = DBNull.Value;

                oCmd.Parameters.Add(new SqlParameter("@MARGIN_PLEDGE_REPLEDGE_INDICATOR", SqlDbType.VarChar, 2));
                oCmd.Parameters["@MARGIN_PLEDGE_REPLEDGE_INDICATOR"].Value = oInstruction.PledgeRepledgeInd;

                oCmd.Parameters.Add(new SqlParameter("@CHANNEL_INDICATOR", SqlDbType.Int));
                if (oInstruction.ChannelInd != 0)
                    oCmd.Parameters["@CHANNEL_INDICATOR"].Value = oInstruction.ChannelInd;
                else
                    oCmd.Parameters["@CHANNEL_INDICATOR"].Value = DBNull.Value;

                SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter2);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmd.Parameters["@RET_VALUE"].Value.ToString();				
				
				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmd.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					return true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					return false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Details for Pledge Invocation " +ex.Message + ex.StackTrace ;
				return false;
			}
		}
		public bool addPledgeInvConfirmInstruction(cPledgeInvConfirmInstruction oInstruction,ref string InstId,ref System.Data.DataTable ErrTable)
		{		
			string	prcRetVal = "";	
			string mInstId ="";
			DataTable ErrTbl =new DataTable();
			try
			{		
				SqlConnection oConnect = this.mConnNsdl; 
				SqlCommand oCmd = new SqlCommand("addPledgeInvConfirmation",oConnect);								
				oCmd.CommandType = CommandType.StoredProcedure;   

				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput ; 
				oCmd.Parameters.Add(outParameter1);	

				

				if (oInstruction.InstId.Trim()=="")
					oCmd.Parameters["@INST_ID"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@INST_ID"].Value = oInstruction.InstId ;

				oCmd.Parameters.Add(new SqlParameter("@PLEDGOR_CLIENT_ID",SqlDbType.Int));
				oCmd.Parameters["@PLEDGOR_CLIENT_ID"].Value = oInstruction.PledgorClientId; 

				oCmd.Parameters.Add(new SqlParameter("@PLEDGOR_DP_ID",SqlDbType.VarChar));
				oCmd.Parameters["@PLEDGOR_DP_ID"].Value = oInstruction.PledgorDpId ;

				oCmd.Parameters.Add(new SqlParameter("@PLEDGE_NO",SqlDbType.BigInt));
				oCmd.Parameters["@PLEDGE_NO"].Value = oInstruction.PledgeNo ; 

				oCmd.Parameters.Add(new SqlParameter("@INSTRUCTION_NO",SqlDbType.BigInt));
				oCmd.Parameters["@INSTRUCTION_NO"].Value = oInstruction.InstructionNumber ; 

				oCmd.Parameters.Add(new SqlParameter("@INITIATION_INSTRUCTION_NO",SqlDbType.Int));
				oCmd.Parameters["@INITIATION_INSTRUCTION_NO"].Value = oInstruction.InitiationInstructionNumber ; 
		
				oCmd.Parameters.Add(new SqlParameter("@LAST_MODIFIED_BY",SqlDbType.VarChar));
				oCmd.Parameters["@LAST_MODIFIED_BY"].Value =  oInstruction.LastModifiedBy; 

                
				oCmd.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar));
				oCmd.Parameters["@REMARKS"].Value = oInstruction.Remarks ; 

				oCmd.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCmd.Parameters["@SLIP_SERIES"].Value = oInstruction.SlipSeries;

				oCmd.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.Decimal));
				oCmd.Parameters["@SLIP_NO"].Value = System.Decimal.Parse(oInstruction.SlipNo);

				oCmd.Parameters.Add(new SqlParameter("@SLIP_SR_NO",SqlDbType.Int));
				oCmd.Parameters["@SLIP_SR_NO"].Value = oInstruction.SlipSrNo;

				oCmd.Parameters.Add(new SqlParameter("@IS_BILLABLE",SqlDbType.Char,1));
				oCmd.Parameters["@IS_BILLABLE"].Value = oInstruction.IsBillable;

				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int ));
				oCmd.Parameters["@CLIENT_ID"].Value = oInstruction.ClientId ;

				oCmd.Parameters.Add(new SqlParameter("@ACCEPT_OR_REJECT",SqlDbType.Char,1 ));
				oCmd.Parameters["@ACCEPT_OR_REJECT"].Value = oInstruction.IsAccepted ? "A" : "R" ;

				oCmd.Parameters.Add(new SqlParameter("@TRANS_TYPE",SqlDbType.Char,1 ));		
				oCmd.Parameters["@TRANS_TYPE"].Value =System.Char.Parse(oInstruction.TransType);										


				oCmd.Parameters.Add(new SqlParameter("@REJECT_REASON_CODE_1",SqlDbType.Int ));
				if(oInstruction.RejectionReasonCode1 == "" )
					oCmd.Parameters["@REJECT_REASON_CODE_1"].Value = System.DBNull.Value; 
				else
					oCmd.Parameters["@REJECT_REASON_CODE_1"].Value = oInstruction.RejectionReasonCode1;

				oCmd.Parameters.Add(new SqlParameter("@REJECT_REASON_CODE_2",SqlDbType.Int ));
				if(oInstruction.RejectionReasonCode2 == "" )
					oCmd.Parameters["@REJECT_REASON_CODE_2"].Value = System.DBNull.Value; 
				else
					oCmd.Parameters["@REJECT_REASON_CODE_2"].Value = oInstruction.RejectionReasonCode2;

				oCmd.Parameters.Add(new SqlParameter("@REJECT_REASON_CODE_3",SqlDbType.Int ));
				if(oInstruction.RejectionReasonCode3 == "" )
					oCmd.Parameters["@REJECT_REASON_CODE_3"].Value = System.DBNull.Value; 
				else
					oCmd.Parameters["@REJECT_REASON_CODE_3"].Value = oInstruction.RejectionReasonCode3;


				oCmd.Parameters.Add(new SqlParameter("@REJECT_REASON_CODE_4",SqlDbType.Int ));
				if(oInstruction.RejectionReasonCode4 == "" )
					oCmd.Parameters["@REJECT_REASON_CODE_4"].Value = System.DBNull.Value; 
				else
					oCmd.Parameters["@REJECT_REASON_CODE_4"].Value = oInstruction.RejectionReasonCode4;

				oCmd.Parameters.Add(new SqlParameter("@BO_STATUS",SqlDbType.Int ));
				oCmd.Parameters["@BO_STATUS"].Value = oInstruction.BoStatus ;

				oCmd.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));
				if(oInstruction.LastModifiedOn == DateTime.MinValue)
					oCmd.Parameters["@TIMESTAMP"].Value = System.DBNull.Value; 
				else 
					oCmd.Parameters["@TIMESTAMP"].Value = oInstruction.LastModifiedOn ; 								

				
				oCmd.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				if(oInstruction.BusinessDate == System.DateTime.MinValue )
					oCmd.Parameters["@BUSINESS_DATE"].Value = System.DBNull.Value ;
				else 
					oCmd.Parameters["@BUSINESS_DATE"].Value = oInstruction.BusinessDate ;

				oCmd.Parameters.Add(new SqlParameter("@EXECUTION_DATE",SqlDbType.DateTime));
				if(oInstruction.BusinessDate == System.DateTime.MinValue )
					oCmd.Parameters["@EXECUTION_DATE"].Value = System.DBNull.Value ;
				else 
					oCmd.Parameters["@EXECUTION_DATE"].Value = oInstruction.ExecutionDate;
	

				oCmd.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));
				oCmd.Parameters["@ENTRY_BY"].Value = oInstruction.EntryBy;

                //oCmd.Parameters.Add(new SqlParameter("@ENTRY_ON",SqlDbType.DateTime));			
                //oCmd.Parameters["@ENTRY_ON"].Value = oInstruction.EntryOn;

                oCmd.Parameters.Add(new SqlParameter("@INST_CONSIDERATION", SqlDbType.VarChar, 255));
                if (oInstruction.InstConsideration == "")
                    oCmd.Parameters["@INST_CONSIDERATION"].Value = System.DBNull.Value;
                else
                    oCmd.Parameters["@INST_CONSIDERATION"].Value = oInstruction.InstConsideration;

                oCmd.Parameters.Add(new SqlParameter("@STAMP_DUTY_PAYMENT_INDICATOR", SqlDbType.Int, 1));
                oCmd.Parameters["@STAMP_DUTY_PAYMENT_INDICATOR"].Value = oInstruction.StampDutyPaymentIndicator;

                SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter2);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmd.Parameters["@RET_VALUE"].Value.ToString();				
				
				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmd.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					return true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					return false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Details for Pledge Invocation " +ex.Message ;
				return false;
			}
		}
		/// <summary>
		///  
		/// </summary>
		/// <param name="oInstruction"></param>
		/// <param name="InstId"></param>
		/// <param name="ErrTable"></param>
		/// <returns></returns>

		public bool addInterSettlementInstruction(cInterSettlementTransfer oInstruction,ref string InstId,ref System.Data.DataTable ErrTable)
		{		
			string	prcRetVal = "";	
			string mInstId ="";
			DataTable ErrTbl =new DataTable();
			try
			{		
				SqlConnection oConnect = this.mConnNsdl; 

				SqlCommand oCmd = new SqlCommand("addInterSettlementTransferInstruction",oConnect);								
				oCmd.CommandType  = CommandType.StoredProcedure;   

				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput ; 
				oCmd.Parameters.Add(outParameter1);	
				

				if (oInstruction.InstId.Trim()=="")
					oCmd.Parameters["@INST_ID"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@INST_ID"].Value = oInstruction.InstId ;

				oCmd.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCmd.Parameters["@SLIP_SERIES"].Value = oInstruction.SlipSeries;
				oCmd.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.Decimal));
				oCmd.Parameters["@SLIP_NO"].Value = System.Decimal.Parse(oInstruction.SlipNo);
				oCmd.Parameters.Add(new SqlParameter("@SLIP_SR_NO",SqlDbType.Int));
				oCmd.Parameters["@SLIP_SR_NO"].Value = oInstruction.SlipSrNo;
				oCmd.Parameters.Add(new SqlParameter("@IS_BILLABLE",SqlDbType.Char,1));
				oCmd.Parameters["@IS_BILLABLE"].Value = oInstruction.IsBillable;
				oCmd.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar,40));

				
				oCmd.Parameters["@REMARKS"].Value = oInstruction.Remarks;
				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int ));
				oCmd.Parameters["@CLIENT_ID"].Value = oInstruction.ClientId;
				oCmd.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar,12));				
				oCmd.Parameters["@ISIN"].Value = oInstruction.Isin;				
				oCmd.Parameters.Add(new SqlParameter("@CC_ID",SqlDbType.VarChar,8));
				oCmd.Parameters["@CC_ID"].Value = oInstruction.CCId ;

				oCmd.Parameters.Add(new SqlParameter("@MARKET_TYPE_FROM",SqlDbType.Int));
				if (oInstruction.MarketType == -1 )
					oCmd.Parameters["@MARKET_TYPE_FROM"].Value = System.DBNull.Value;
				else 
					oCmd.Parameters["@MARKET_TYPE_FROM"].Value = oInstruction.MarketType;

				oCmd.Parameters.Add(new SqlParameter("@MARKET_TYPE_TO",SqlDbType.Int));
				if (oInstruction.MarketType == -1 )
					oCmd.Parameters["@MARKET_TYPE_TO"].Value = System.DBNull.Value;
				else 
					oCmd.Parameters["@MARKET_TYPE_TO"].Value = oInstruction.ToMarketType ;

				oCmd.Parameters.Add(new SqlParameter("@SETTLEMENT_NO_FROM",SqlDbType.VarChar,7));
				oCmd.Parameters["@SETTLEMENT_NO_FROM"].Value = oInstruction.SettlementNumber;

				oCmd.Parameters.Add(new SqlParameter("@SETTLEMENT_NO_TO",SqlDbType.VarChar,7));
				oCmd.Parameters["@SETTLEMENT_NO_TO"].Value = oInstruction.ToSettlementNumber;

				oCmd.Parameters.Add(new SqlParameter("@INST_TYPE",SqlDbType.Char ,1 ));
				oCmd.Parameters["@INST_TYPE"].Value = oInstruction.InstructionType ;

				oCmd.Parameters.Add(new SqlParameter("@QUANTITY",SqlDbType.Decimal ));
				oCmd.Parameters["@QUANTITY"].Value = oInstruction.Quantity ;								

				oCmd.Parameters.Add(new SqlParameter("@BO_STATUS",SqlDbType.Int ));
				oCmd.Parameters["@BO_STATUS"].Value = oInstruction.BoStatus ;

				oCmd.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));
				if(oInstruction.LastModifiedOn == DateTime.MinValue)
					oCmd.Parameters["@TIMESTAMP"].Value = System.DBNull.Value ; 
				else 
					oCmd.Parameters["@TIMESTAMP"].Value = oInstruction.LastModifiedOn ; 								

				oCmd.Parameters.Add(new SqlParameter("@EXECUTION_DATE",SqlDbType.DateTime));
				oCmd.Parameters["@EXECUTION_DATE"].Value = oInstruction.ExecutionDate;

				oCmd.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				oCmd.Parameters["@BUSINESS_DATE"].Value = oInstruction.BusinessDate ;				

				oCmd.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));
				oCmd.Parameters["@ENTRY_BY"].Value = oInstruction.EntryBy;
				
				//oCmd.Parameters.Add(new SqlParameter("@ENTRY_ON",SqlDbType.DateTime));			
				//oCmd.Parameters["@ENTRY_ON"].Value = oInstruction.EntryOn;

				SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter2);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmd.Parameters["@RET_VALUE"].Value.ToString();				
				
				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmd.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					return true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					return false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Details " +ex.Message ;
				return false;
			}
		}
		
		public bool addInterDPTransferInstruction(cInterDPTransferInstruction oInstruction,string sFlagSuppressWarnings,ref string sWarnings,ref string InstId,ref System.Data.DataTable ErrTable)
		{		
			string	prcRetVal = "";	
			string mInstId ="";
			DataTable ErrTbl =new DataTable();
			try
			{		
				SqlConnection oConnect = this.mConnNsdl; 

				SqlCommand oCmd = new SqlCommand("addInterDPTransferInstruction",oConnect);								
				oCmd.CommandType  = CommandType.StoredProcedure;   
				oCmd = Util.SetTimeOut(oCmd); 
				
				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput ; 
				oCmd.Parameters.Add(outParameter1);				
				if (oInstruction.InstId.Trim()=="")
					oCmd.Parameters["@INST_ID"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@INST_ID"].Value = oInstruction.InstId ;

				oCmd.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCmd.Parameters["@SLIP_SERIES"].Value = oInstruction.SlipSeries;
				oCmd.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.Decimal));
				oCmd.Parameters["@SLIP_NO"].Value = System.Decimal.Parse(oInstruction.SlipNo);
				oCmd.Parameters.Add(new SqlParameter("@SLIP_SR_NO",SqlDbType.Int));
				oCmd.Parameters["@SLIP_SR_NO"].Value = oInstruction.SlipSrNo;
				oCmd.Parameters.Add(new SqlParameter("@IS_BILLABLE",SqlDbType.Char,1));
				oCmd.Parameters["@IS_BILLABLE"].Value = oInstruction.IsBillable;
				oCmd.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar,40));
				oCmd.Parameters["@REMARKS"].Value = oInstruction.Remarks;
				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int ));
				oCmd.Parameters["@CLIENT_ID"].Value = oInstruction.ClientId;
				oCmd.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar,12));				
				oCmd.Parameters["@ISIN"].Value = oInstruction.Isin;				
				oCmd.Parameters.Add(new SqlParameter("@CC_ID",SqlDbType.VarChar,8));				
				if (oInstruction.CCId.Trim()=="" ||oInstruction.CCId.Trim()=="0" )
					oCmd.Parameters["@CC_ID"].Value = System.DBNull.Value ;
				else 						
					oCmd.Parameters["@CC_ID"].Value = oInstruction.CCId ;
				oCmd.Parameters.Add(new SqlParameter("@MARKET_TYPE",SqlDbType.Int));

				if (oInstruction.MarketType == -1 ||oInstruction.MarketType == 0 )
					oCmd.Parameters["@MARKET_TYPE"].Value = System.DBNull.Value;
				else 
					oCmd.Parameters["@MARKET_TYPE"].Value = oInstruction.MarketType;				

				oCmd.Parameters.Add(new SqlParameter("@SETTLEMENT_NO",SqlDbType.VarChar,7));
				if (oInstruction.SettlementNumber.Trim()== "")
					oCmd.Parameters["@SETTLEMENT_NO"].Value = System.DBNull.Value ; 
				else 
					oCmd.Parameters["@SETTLEMENT_NO"].Value = oInstruction.SettlementNumber;


				oCmd.Parameters.Add(new SqlParameter("@SETTLEMENT_DETAIL",SqlDbType.VarChar,13));
				oCmd.Parameters["@SETTLEMENT_DETAIL"].Value = oInstruction.SettlementDetail ;

				oCmd.Parameters.Add(new SqlParameter("@INST_TYPE",SqlDbType.Char ,1 ));
				oCmd.Parameters["@INST_TYPE"].Value = oInstruction.InstructionType ;

				oCmd.Parameters.Add(new SqlParameter("@QUANTITY",SqlDbType.Decimal ));
				oCmd.Parameters["@QUANTITY"].Value = oInstruction.Quantity ;

				oCmd.Parameters.Add(new SqlParameter("@TO_CLIENT_ID",SqlDbType.Decimal,17));
				oCmd.Parameters["@TO_CLIENT_ID"].Value = System.Decimal.Parse(oInstruction.ToClientId.ToString());
				oCmd.Parameters.Add(new SqlParameter("@TO_DEPOSITORY_ID",SqlDbType.VarChar));
				oCmd.Parameters["@TO_DEPOSITORY_ID"].Value =oInstruction.ToDepositoryId;
				oCmd.Parameters.Add(new SqlParameter("@BO_STATUS",SqlDbType.Int ));
				oCmd.Parameters["@BO_STATUS"].Value = oInstruction.BoStatus ;
				oCmd.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));
				if(oInstruction.LastModifiedOn == DateTime.MinValue)
					oCmd.Parameters["@TIMESTAMP"].Value = System.DBNull.Value ; 
				else 
					oCmd.Parameters["@TIMESTAMP"].Value = oInstruction.LastModifiedOn ; 								

				oCmd.Parameters.Add(new SqlParameter("@EXECUTION_DATE",SqlDbType.DateTime));
				oCmd.Parameters["@EXECUTION_DATE"].Value = oInstruction.ExecutionDate;

				oCmd.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				oCmd.Parameters["@BUSINESS_DATE"].Value = oInstruction.BusinessDate ;

				oCmd.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));
				oCmd.Parameters["@ENTRY_BY"].Value = oInstruction.EntryBy;

				oCmd.Parameters.Add(new SqlParameter("@SUPPRESSWARNINGS",SqlDbType.VarChar,1));
				oCmd.Parameters["@SUPPRESSWARNINGS"].Value = sFlagSuppressWarnings;

				oCmd.Parameters.Add(new SqlParameter("@INST_REASON",SqlDbType.VarChar,255));
				oCmd.Parameters["@INST_REASON"].Value = oInstruction.InstPurpose;

				oCmd.Parameters.Add(new	SqlParameter("@INST_CONSIDERATION",SqlDbType.VarChar,255));
				oCmd.Parameters["@INST_CONSIDERATION"].Value = oInstruction.InstConsideration;
				oCmd.Parameters.Add(new	SqlParameter("@TRANSFER_REASON_CODE",SqlDbType.Int));
				oCmd.Parameters["@TRANSFER_REASON_CODE"].Value = oInstruction.TransferReasonCode;

                oCmd.Parameters.Add(new SqlParameter("@STAMP_DUTY_PAYMENT_INDICATOR", SqlDbType.Int));
                oCmd.Parameters["@STAMP_DUTY_PAYMENT_INDICATOR"].Value = oInstruction.StampDutyPaymentIndicator;


                //Added by Abhilash
                oCmd.Parameters.Add(new SqlParameter("@PAYMENT_MODE", SqlDbType.Int));
                oCmd.Parameters.Add(new SqlParameter("@BANK_ACCOUNT_NO", SqlDbType.VarChar, 30));
                oCmd.Parameters.Add(new SqlParameter("@BANK_NAME", SqlDbType.VarChar, 135));
                oCmd.Parameters.Add(new SqlParameter("@BUYERS_NAME", SqlDbType.VarChar, 35));
                oCmd.Parameters.Add(new SqlParameter("@PAYMENT_DATE", SqlDbType.DateTime));
                oCmd.Parameters.Add(new SqlParameter("@TRXN_REFERENCE_NO", SqlDbType.VarChar, 25));

                oCmd.Parameters["@PAYMENT_MODE"].Value = oInstruction.PaymentMode;
                oCmd.Parameters["@BANK_ACCOUNT_NO"].Value = oInstruction.BuyersBankAccountNo;
                oCmd.Parameters["@BANK_NAME"].Value = oInstruction.BuyersBankName;
                
                oCmd.Parameters["@BUYERS_NAME"].Value = oInstruction.BuyersName;


                if (oInstruction.PaymentDate == System.DateTime.MinValue)
                    oCmd.Parameters["@PAYMENT_DATE"].Value = System.DBNull.Value;
                else
                    oCmd.Parameters["@PAYMENT_DATE"].Value = oInstruction.PaymentDate;

                // oCmdInsertInterDPDtls.Parameters["@DATE_OF_ISSUE"].Value = oOnMarket.DateOfIssue;
                oCmd.Parameters["@TRXN_REFERENCE_NO"].Value = oInstruction.TrxnReferenceNo;
                //End
        

                SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter2);

				SqlParameter outParameter3 = new SqlParameter("@RET_WARNINGS",SqlDbType.VarChar,10);
				outParameter3.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter3);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmd.Parameters["@RET_VALUE"].Value.ToString();				
				sWarnings = oCmd.Parameters["@RET_WARNINGS"].Value.ToString();

				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmd.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					return true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					return false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Details " + ex.Message ;
				return false;
			}
		}
		
		public bool addFreezeInstruction(cFreezeInstruction oInstruction,ref string InstId,ref System.Data.DataTable ErrTable)
		{		
			string	prcRetVal = "";	
			string mInstId ="";
			DataTable ErrTbl =new DataTable();
			try
			{		
				SqlConnection oConnect = this.mConnNsdl; 

				SqlCommand oCmd = new SqlCommand("addFreezeInstruction",oConnect);								
				oCmd.CommandType  = CommandType.StoredProcedure;   


				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput ; 
				oCmd.Parameters.Add(outParameter1);				
				if (InstId=="")
					oCmd.Parameters["@INST_ID"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@INST_ID"].Value = InstId ;
				//oCmd.Parameters["@INST_ID"].Value =System.DBNull.Value;

				oCmd.Parameters.Add(new SqlParameter("@INST_TYPE",SqlDbType.Char ));
				oCmd.Parameters["@INST_TYPE"].Value = oInstruction.InstructionType;
				
				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int ));
				oCmd.Parameters["@CLIENT_ID"].Value = oInstruction.ClientId;
				//oCmd.Parameters["@CLIENT_ID"].Value = 10000012;
				
				
				oCmd.Parameters.Add(new SqlParameter("@FREEZE_LEVEL",SqlDbType.Int ));
				oCmd.Parameters["@FREEZE_LEVEL"].Value = oInstruction.FreezeLevel;
				//oCmd.Parameters["@FREEZE_LEVEL"].Value = 1;

				oCmd.Parameters.Add(new SqlParameter("@ISIN ",SqlDbType.VarChar,12));
				oCmd.Parameters["@ISIN "].Value = oInstruction.Isin;
				//oCmd.Parameters["@ISIN "].Value ="IN0019850059";
				
				
				oCmd.Parameters.Add(new SqlParameter("@QUANTITY",SqlDbType.Decimal ));
				oCmd.Parameters["@QUANTITY"].Value = System.Decimal.Parse(oInstruction.Quantity.ToString());
				//oCmd.Parameters["@QUANTITY"].Value = 110.00;
				

				oCmd.Parameters.Add(new SqlParameter("@EXECUTION_DATE",SqlDbType.DateTime ));
				if(oInstruction.ExecutionDate == DateTime.MinValue)
					oCmd.Parameters["@EXECUTION_DATE"].Value = System.DBNull.Value ; 
				else 
					oCmd.Parameters["@EXECUTION_DATE"].Value = oInstruction.ExecutionDate;
				//oCmd.Parameters["@EXECUTION_DATE"].Value = "2005/10/25";				
				
				oCmd.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				if(oInstruction.BusinessDate == DateTime.MinValue)
					oCmd.Parameters["@BUSINESS_DATE"].Value = System.DBNull.Value ; 
				else 
					oCmd.Parameters["@BUSINESS_DATE"].Value = oInstruction.BusinessDate; 	
				//oCmd.Parameters["@BUSINESS_DATE"].Value = "2005/10/25";		
				
				oCmd.Parameters.Add(new SqlParameter("@FREEZE_REASON",SqlDbType.Int ));
				oCmd.Parameters["@FREEZE_REASON"].Value = oInstruction.FreezeReason;
				//oCmd.Parameters["@FREEZE_REASON"].Value = 2;

				oCmd.Parameters.Add(new SqlParameter("@FREEZE_DESC",SqlDbType.VarChar,50 ));
				oCmd.Parameters["@FREEZE_DESC"].Value = oInstruction.FreezeDesc;
				//oCmd.Parameters["@FREEZE_DESC"].Value = "JIGZZZZZ";

				oCmd.Parameters.Add(new SqlParameter("@USER_REMARK",SqlDbType.VarChar,50));
				oCmd.Parameters["@USER_REMARK"].Value = oInstruction.Remarks;
				//oCmd.Parameters["@USER_REMARK"].Value ="Entered from FORM";
								
				oCmd.Parameters.Add(new SqlParameter("@STATUS",SqlDbType.Int ));				
				oCmd.Parameters["@STATUS"].Value = oInstruction.BoStatus;	
				//oCmd.Parameters["@STATUS"].Value =1001;	
				
				oCmd.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));				
				oCmd.Parameters["@ENTRY_BY"].Value = oInstruction.EntryBy;			
				//oCmd.Parameters["@ENTRY_BY"].Value = "demo";	

				oCmd.Parameters.Add(new SqlParameter("@INSTRUCTION_NO",SqlDbType.BigInt));
				if(oInstruction.OtherInstNo != 0)
					oCmd.Parameters["@INSTRUCTION_NO"].Value = oInstruction.OtherInstNo;	
				else
					oCmd.Parameters["@INSTRUCTION_NO"].Value = DBNull.Value;	


				oCmd.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));			
				if(oInstruction.LastModifiedOn == DateTime.MinValue)
					oCmd.Parameters["@TIMESTAMP"].Value = System.DBNull.Value ; 
				else 
					oCmd.Parameters["@TIMESTAMP"].Value = oInstruction.LastModifiedOn ; 								
				//oCmd.Parameters["@TIMESTAMP"].Value ="2005/10/25";	

				SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Value=System.DBNull.Value;
				outParameter2.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter2);

				//				SqlParameter outParameter3 = new SqlParameter("@RET_WARNINGS",SqlDbType.VarChar,10);
				//				outParameter3.Direction = ParameterDirection.Output; 
				//				oCmd.Parameters.Add(outParameter3);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);	
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmd.Parameters["@RET_VALUE"].Value.ToString();				
				//	sWarnings = oCmd.Parameters["@RET_WARNINGS"].Value.ToString();

				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmd.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					return true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					return false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Details " + ex.Message+" :: "+ex.StackTrace ;
				return false;
			}
		}

		public bool addFreezeAccount(cFreezeAccount oInstruction,ref string InstId,ref System.Data.DataTable ErrTable)
		{		
			string	prcRetVal = "";	
			string mInstId ="";
			DataTable ErrTbl =new DataTable();
			try
			{		
				SqlConnection oConnect = this.mConnNsdl; 

				SqlCommand oCmd = new SqlCommand("addFreezeAccount",oConnect);								
				oCmd.CommandType  = CommandType.StoredProcedure;   


				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput ; 
				oCmd.Parameters.Add(outParameter1);				
				if (InstId=="")
					oCmd.Parameters["@INST_ID"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@INST_ID"].Value = InstId ;
				//oCmd.Parameters["@INST_ID"].Value =System.DBNull.Value;

				oCmd.Parameters.Add(new SqlParameter("@INST_TYPE",SqlDbType.Char ));
				oCmd.Parameters["@INST_TYPE"].Value = oInstruction.InstructionType;
				
				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int ));
				oCmd.Parameters["@CLIENT_ID"].Value = oInstruction.ClientId;
				//oCmd.Parameters["@CLIENT_ID"].Value = 10000012;
				
				
				oCmd.Parameters.Add(new SqlParameter("@FREEZE_LEVEL",SqlDbType.Int ));
				oCmd.Parameters["@FREEZE_LEVEL"].Value = oInstruction.FreezeLevel;
				//oCmd.Parameters["@FREEZE_LEVEL"].Value = 1;

				oCmd.Parameters.Add(new SqlParameter("@QUANTITY",SqlDbType.Decimal ));
				oCmd.Parameters["@QUANTITY"].Value = System.Decimal.Parse(oInstruction.Quantity.ToString());
				//oCmd.Parameters["@QUANTITY"].Value = 110.00;
				

				oCmd.Parameters.Add(new SqlParameter("@EXECUTION_DATE",SqlDbType.DateTime ));
				if(oInstruction.ExecutionDate == DateTime.MinValue)
					oCmd.Parameters["@EXECUTION_DATE"].Value = System.DBNull.Value ; 
				else 
					oCmd.Parameters["@EXECUTION_DATE"].Value = oInstruction.ExecutionDate;
				//oCmd.Parameters["@EXECUTION_DATE"].Value = "2005/10/25";				
				
				oCmd.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				if(oInstruction.BusinessDate == DateTime.MinValue)
					oCmd.Parameters["@BUSINESS_DATE"].Value = System.DBNull.Value ; 
				else 
					oCmd.Parameters["@BUSINESS_DATE"].Value = oInstruction.BusinessDate; 	
				//oCmd.Parameters["@BUSINESS_DATE"].Value = "2005/10/25";		
				
				oCmd.Parameters.Add(new SqlParameter("@FREEZE_REASON",SqlDbType.Int ));
				oCmd.Parameters["@FREEZE_REASON"].Value = oInstruction.FreezeReason;
				//oCmd.Parameters["@FREEZE_REASON"].Value = 2;

				oCmd.Parameters.Add(new SqlParameter("@FREEZE_DESC",SqlDbType.VarChar,50 ));
				oCmd.Parameters["@FREEZE_DESC"].Value = oInstruction.FreezeDesc;
				//oCmd.Parameters["@FREEZE_DESC"].Value = "JIGZZZZZ";

				oCmd.Parameters.Add(new SqlParameter("@USER_REMARK",SqlDbType.VarChar,50));
				oCmd.Parameters["@USER_REMARK"].Value = oInstruction.Remarks;
				//oCmd.Parameters["@USER_REMARK"].Value ="Entered from FORM";
								
				oCmd.Parameters.Add(new SqlParameter("@STATUS",SqlDbType.Int ));				
				oCmd.Parameters["@STATUS"].Value = oInstruction.BoStatus;	
				//oCmd.Parameters["@STATUS"].Value =1001;	
				
				oCmd.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));				
				oCmd.Parameters["@ENTRY_BY"].Value = oInstruction.EntryBy;			
				//oCmd.Parameters["@ENTRY_BY"].Value = "demo";	

				oCmd.Parameters.Add(new SqlParameter("@INSTRUCTION_NO",SqlDbType.Int));				
				oCmd.Parameters["@INSTRUCTION_NO"].Value = System.DBNull.Value;	

				oCmd.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));			
				if(oInstruction.LastModifiedOn == DateTime.MinValue)
					oCmd.Parameters["@TIMESTAMP"].Value = System.DBNull.Value ; 
				else 
					oCmd.Parameters["@TIMESTAMP"].Value = oInstruction.LastModifiedOn ; 								
				//oCmd.Parameters["@TIMESTAMP"].Value ="2005/10/25";	

				SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Value=System.DBNull.Value;
				outParameter2.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter2);

				//				SqlParameter outParameter3 = new SqlParameter("@RET_WARNINGS",SqlDbType.VarChar,10);
				//				outParameter3.Direction = ParameterDirection.Output; 
				//				oCmd.Parameters.Add(outParameter3);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);	
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmd.Parameters["@RET_VALUE"].Value.ToString();				
				//	sWarnings = oCmd.Parameters["@RET_WARNINGS"].Value.ToString();

				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmd.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					return true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					return false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Details " + ex.Message+" :: "+ex.StackTrace ;
				return false;
			}
		}

		

		public bool addAcctClosureInstruction(cAcctClosureInstruction oInstruction,ref string InstId,ref System.Data.DataTable ErrTable)
		{		
			string	prcRetVal = "";	
			string mInstId ="";
			DataTable ErrTbl =new DataTable();
			try
			{		
				SqlConnection oConnect = this.mConnNsdl; 

				SqlCommand oCmd = new SqlCommand("addAcctClosureInstruction",oConnect);								
				oCmd.CommandType  = CommandType.StoredProcedure;   


				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput ; 
				oCmd.Parameters.Add(outParameter1);				
				if (InstId=="")
					oCmd.Parameters["@INST_ID"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@INST_ID"].Value = InstId ;
			
				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int ));
				oCmd.Parameters["@CLIENT_ID"].Value = oInstruction.ClientId;
				
				oCmd.Parameters.Add(new SqlParameter("@SEL_TYPE",SqlDbType.VarChar,1));
				oCmd.Parameters["@SEL_TYPE"].Value = oInstruction.SelType;

				oCmd.Parameters.Add(new SqlParameter("@BENEFICIARY_STATUS",SqlDbType.Int ));
				oCmd.Parameters["@BENEFICIARY_STATUS"].Value = oInstruction.BeneficiaryStatus;
				
				oCmd.Parameters.Add(new SqlParameter("@ACCT_CLOSURE_REASON",SqlDbType.VarChar,50));			
				//if(oInstruction.AcctClosureReason = "")
				//	oCmd.Parameters["@ACCT_CLOSURE_REASON"].Value = System.DBNull.Value ; 
				//else 
				oCmd.Parameters["@ACCT_CLOSURE_REASON"].Value = oInstruction.AcctClosureReason; 								
				
				oCmd.Parameters.Add(new SqlParameter("@USER_REMARK",SqlDbType.VarChar,50));
				oCmd.Parameters["@USER_REMARK"].Value = oInstruction.UserRemark;

				oCmd.Parameters.Add(new SqlParameter("@BO_STATUS",SqlDbType.Int));
				oCmd.Parameters["@BO_STATUS"].Value = oInstruction.BOStatus;

				oCmd.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				if(oInstruction.BusinessDate == DateTime.MinValue)
					oCmd.Parameters["@BUSINESS_DATE"].Value = System.DBNull.Value ; 
				else 
					oCmd.Parameters["@BUSINESS_DATE"].Value = oInstruction.BusinessDate; 	
												
				oCmd.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));				
				oCmd.Parameters["@ENTRY_BY"].Value = oInstruction.EntryBy;			
						
				oCmd.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));			
				if(oInstruction.LastModifiedOn == DateTime.MinValue)
					oCmd.Parameters["@TIMESTAMP"].Value = System.DBNull.Value ; 
				else 
					oCmd.Parameters["@TIMESTAMP"].Value = oInstruction.LastModifiedOn ; 								
					
				SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Value=System.DBNull.Value;
				outParameter2.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter2);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);	
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmd.Parameters["@RET_VALUE"].Value.ToString();				
				//	sWarnings = oCmd.Parameters["@RET_WARNINGS"].Value.ToString();

				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmd.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					return true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					return false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Details " + ex.Message+" :: " + ex.StackTrace ;
				return false;
			}
		}

		public System.Data.DataSet getAcctClosureInstruction
			(string sFromInstId, string sToInstId,
			string sFromClientId,string sToClientId,
			string sBOStatus,string sBenefStatus,
			DateTime EntryOnFrom,DateTime EntryOnTo,
			int CurrentPage,int PageSize,ref int totalRecords)
		{
			
			try 
			{
				sFromClientId = sFromClientId.Replace("*","%");
				sFromClientId = sFromClientId.Replace("?","_");
				sFromClientId = sFromClientId.Replace("'","");

				sToClientId = sToClientId.Replace("*","%");
				sToClientId = sToClientId.Replace("?","_");
				sToClientId = sToClientId.Replace("'","");

				sFromInstId  = sFromInstId .Replace("*","%");
				sFromInstId  = sFromInstId .Replace("?","_");
				sFromInstId  = sFromInstId .Replace("'","");

				sToInstId  = sToInstId .Replace("*","%");
				sToInstId  = sToInstId .Replace("?","_");
				sToInstId  = sToInstId .Replace("'","");

				sBOStatus = sBOStatus.Replace("*","%");
				sBOStatus = sBOStatus.Replace("?","_");
				sBOStatus = sBOStatus.Replace("'","");

				sBenefStatus = sBenefStatus.Replace("*","%");
				sBenefStatus = sBenefStatus.Replace("?","_");
				sBenefStatus = sBenefStatus.Replace("'","");
                		
				DataSet DSAcctClosureInst = new DataSet();
				SqlConnection nwconnect = this.DataConnectionNSDL ;
				SqlCommand oCmdAcctClosureInst = new SqlCommand("SearchAcctClosureRequestByPage",nwconnect);
				oCmdAcctClosureInst.CommandType =CommandType.StoredProcedure;

				oCmdAcctClosureInst.Parameters.Add(new SqlParameter("@FromInstId",SqlDbType.Int));
				oCmdAcctClosureInst.Parameters.Add(new SqlParameter("@ToInstId",SqlDbType.Int));

				oCmdAcctClosureInst.Parameters.Add(new SqlParameter("@FromClientId",SqlDbType.Int));
				oCmdAcctClosureInst.Parameters.Add(new SqlParameter("@ToClientId",SqlDbType.Int));

				oCmdAcctClosureInst.Parameters.Add(new SqlParameter("@FromEntryOnDate",SqlDbType.DateTime));
				oCmdAcctClosureInst.Parameters.Add(new SqlParameter("@ToEntryOnDate",SqlDbType.DateTime));

				
				oCmdAcctClosureInst.Parameters.Add(new SqlParameter("@BenefStatus",SqlDbType.VarChar,12));
				oCmdAcctClosureInst.Parameters.Add(new SqlParameter("@Status",SqlDbType.Int));
					
				oCmdAcctClosureInst.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdAcctClosureInst.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				oCmdAcctClosureInst.Parameters.Add(outParameter);
			
						
				if (EntryOnFrom == DateTime.MinValue)
					oCmdAcctClosureInst.Parameters["@FromEntryOnDate"].Value  = System.DBNull.Value;				
				else 
					oCmdAcctClosureInst.Parameters["@FromEntryOnDate"].Value  = EntryOnFrom;					

				if (EntryOnTo==DateTime.MinValue)
					oCmdAcctClosureInst.Parameters["@ToEntryOnDate"].Value  = System.DBNull.Value;
				else 
					oCmdAcctClosureInst.Parameters["@ToEntryOnDate"].Value  = EntryOnTo ;

				//				if (ExecDateFrom == DateTime.MinValue)
				//					oCmdAcctClosureInst.Parameters["@FromExecDate"].Value  = System.DBNull.Value;				
				//				else 
				//					oCmdAcctClosureInst.Parameters["@FromExecDate"].Value  = ExecDateFrom;					
				//
				//				if (ExecDateTo==DateTime.MinValue)
				//					oCmdAcctClosureInst.Parameters["@ToExecDate"].Value  = System.DBNull.Value;
				//				else 
				//					oCmdAcctClosureInst.Parameters["@ToExecDate"].Value  = ExecDateTo ;

				if(sFromClientId.ToUpper() =="ALL")
					oCmdAcctClosureInst.Parameters["@FromClientId"].Value = System.DBNull.Value;
				else
					oCmdAcctClosureInst.Parameters["@FromClientId"].Value = System.Int32.Parse(sFromClientId.ToString());
				
				if(sToClientId.ToUpper() =="ALL")
					oCmdAcctClosureInst.Parameters["@ToClientId"].Value = System.DBNull.Value;
				else
					oCmdAcctClosureInst.Parameters["@ToClientId"].Value = System.Int32.Parse(sToClientId.ToString());
				
				if(sFromInstId.ToUpper() =="ALL")
					oCmdAcctClosureInst.Parameters["@FromInstId"].Value = System.DBNull.Value;
				else
					oCmdAcctClosureInst.Parameters["@FromInstId"].Value = sFromInstId.ToString();
				
				if(sToInstId.ToUpper() =="ALL")
					oCmdAcctClosureInst.Parameters["@ToInstId"].Value = System.DBNull.Value;
				else
					oCmdAcctClosureInst.Parameters["@ToInstId"].Value = sToInstId.ToString();
				
				if(sBenefStatus.ToUpper() =="ALL")
					oCmdAcctClosureInst.Parameters["@BenefStatus"].Value = System.DBNull.Value;
				else
					oCmdAcctClosureInst.Parameters["@BenefStatus"].Value = System.Int32.Parse(sBenefStatus.ToString());

				if(sBOStatus.ToUpper() =="ALL")
					oCmdAcctClosureInst.Parameters["@Status"].Value = System.DBNull.Value;
				else
					oCmdAcctClosureInst.Parameters["@Status"].Value = System.Int32.Parse(sBOStatus.ToString());

				
				oCmdAcctClosureInst.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdAcctClosureInst.Parameters["@PageSize"].Value = PageSize;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdAcctClosureInst);			
				oDbAdptr.Fill(DSAcctClosureInst,"ACCT_CLOSURE_INSTRUCTION");
				
				totalRecords = System.Int32.Parse(oCmdAcctClosureInst.Parameters["@TotalRecs"].Value.ToString());				
				
				return DSAcctClosureInst;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public bool ValidateCCDetails(string CCId,int MarketType,string SettlementNo)
		{
			bool retVal=false;
			int Count;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				
				oComm.CommandText = " SELECT COUNT(*) FROM CC_CALENDAR "+
					" WHERE CC_MARKET_TYPE=@MarketType "+
					" AND CC_ID= @CCId "+
					" AND CC_SETTLEMENT_NO= @SettlementNo" ; 
 
				oComm.Parameters.Add("@MarketType",SqlDbType.Int);
				oComm.Parameters.Add("@CCId",SqlDbType.VarChar,12);
				oComm.Parameters.Add("@SettlementNo",SqlDbType.VarChar,12);

				oComm.Parameters["@MarketType"].Value=MarketType;
				oComm.Parameters["@CCId"].Value=CCId;
				oComm.Parameters["@SettlementNo"].Value=SettlementNo;

				oComm.Connection = this.mConnNsdl ;	
				object obj;
				obj = oComm.ExecuteScalar();
				if (obj == null)
				{
					Count = 0;
				}
				else
				{
					Count = System.Int32.Parse(obj.ToString());
					if (Count > 0) 
						retVal = true;
					else
						retVal = false;

				}
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 														
				retVal = false;
				
			}
			oComm.Dispose();
			return retVal;
		}

		public bool ValidateCCDetails(string CCId,string CMBpId)
		{
			bool retVal=false;
			int Count;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = " SELECT COUNT(*) FROM BP_MASTER "+
					" WHERE BP_ID = @CMBpId AND CC_ID=@CCId ";
				
				oComm.Parameters.Add("@CMBpId",SqlDbType.VarChar,12);
				oComm.Parameters.Add("@CCId",SqlDbType.VarChar,12);
				
				oComm.Parameters["@CMBpId"].Value=CMBpId;
				oComm.Parameters["@CCId"].Value=CCId;
				

				oComm.Connection = this.mConnNsdl;	
				object obj;
				obj = oComm.ExecuteScalar();
				if (obj == null)
				{
					Count = 0;
				}
				else
				{
					Count = System.Int32.Parse(obj.ToString());
					if (Count > 0) 
						retVal = true;
					else
						retVal = false;

				}
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 														
				retVal = false;
				
			}
			oComm.Dispose();
			return retVal;
		}


		public bool ValidateExecutionDate(string CCId,int MarketType,string SettlementNo,System.DateTime BusinessDate,System.DateTime Excutiondate)
		{
			bool retVal=false;
			int Count;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new SqlCommand("ValidateExecutionDate",this.mConnNsdl);
			try
			{		
				oComm.Parameters.Add("@CCId",SqlDbType.VarChar,20);
				oComm.Parameters.Add("@MarketType",SqlDbType.Int);
				oComm.Parameters.Add("@SettlementNo",SqlDbType.VarChar,20);
				oComm.Parameters.Add("@BusinessDate",SqlDbType.DateTime);
				oComm.Parameters.Add("@ExecutionDate",SqlDbType.DateTime);

				SqlParameter ReturnParameter = new SqlParameter("@retVal",SqlDbType.Int);
				ReturnParameter.Direction = ParameterDirection.ReturnValue; 
				oComm.Parameters.Add(ReturnParameter);

				oComm.Parameters["@CCId"].Value=CCId;
				oComm.Parameters["@MarketType"].Value=MarketType;				
				oComm.Parameters["@SettlementNo"].Value=SettlementNo;
				oComm.Parameters["@BusinessDate"].Value=BusinessDate;
				oComm.Parameters["@ExecutionDate"].Value=Excutiondate;
			
				oComm.ExecuteNonQuery();	
				string RtVal= oComm.Parameters["@retVal"].Value.ToString();

				if (RtVal == "1" ) 
					retVal = true;
				else
					retVal = false;
			
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 														
				retVal = false;
				
			}
			oComm.Dispose();
			return retVal;
		}


		
		public bool addAccountTransferInstruction(cAcctTransferInstruction oAccountTransfer,string sFlagSuppressWarnings,ref string sWarnings, ref string InstId,ref System.Data.DataTable ErrTable)
		{
			string prcRetVal;
			bool RetVal=false;
			try
			{
				string mInstId ="";
				DataTable ErrTbl =new DataTable();
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmdInsertAcTransferDtls = new SqlCommand("addAcctTransferInstruction",nwconnect);
				oCmdInsertAcTransferDtls = Util.SetTimeOut(oCmdInsertAcTransferDtls); 
				oCmdInsertAcTransferDtls.CommandType = CommandType.StoredProcedure;
				oCmdInsertAcTransferDtls.CommandTimeout = 600;
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.VarChar,20));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@SLIP_SR_NO",SqlDbType.Int));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar,40));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int ));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar,12));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@TO_DP_ID",SqlDbType.VarChar,8));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@TO_CM_BP_ID",SqlDbType.VarChar,8));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@TO_CLIENT_ID",SqlDbType.VarChar,8));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@CC_ID",SqlDbType.VarChar,8));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@MARKET_TYPE",SqlDbType.Int));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@SETTLEMENT_NO",SqlDbType.VarChar,7));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@INST_TYPE",SqlDbType.Char ,1 ));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@QUANTITY_FLAG",SqlDbType.Char,1));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@QUANTITY",SqlDbType.Decimal));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@EXECUTION_DATE",SqlDbType.DateTime));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@LAST_MODIFIED_BY",SqlDbType.VarChar,8));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@OFF_MARKET",SqlDbType.VarChar,1));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@IS_BILLABLE",SqlDbType.VarChar,1));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@SUPPRESSWARNINGS",SqlDbType.VarChar,1));
				oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@INST_REASON",SqlDbType.VarChar,255));
				oCmdInsertAcTransferDtls.Parameters.Add(new	SqlParameter("@INST_CONSIDERATION",SqlDbType.VarChar,255));	
				oCmdInsertAcTransferDtls.Parameters.Add(new	SqlParameter("@TRANSFER_REASON_CODE",SqlDbType.Int));
                //oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@WITHOUT_CONSIDERATION_FLAG", SqlDbType.VarChar,1));
                oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@STAMP_DUTY_PAYMENT_INDICATOR", SqlDbType.Int));

                //Added by Abhilash
                oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@PAYMENT_MODE", SqlDbType.Int));
                oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@BANK_ACCOUNT_NO", SqlDbType.VarChar, 30));
                oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@BANK_NAME", SqlDbType.VarChar, 135));
                oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@BUYERS_NAME", SqlDbType.VarChar, 35));
                oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@PAYMENT_DATE", SqlDbType.DateTime));
                oCmdInsertAcTransferDtls.Parameters.Add(new SqlParameter("@TRXN_REFERENCE_NO", SqlDbType.VarChar, 25));
                //End

                SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput; 
				oCmdInsertAcTransferDtls.Parameters.Add(outParameter1);

				SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdInsertAcTransferDtls.Parameters.Add(outParameter2);

				SqlParameter outParameter3 = new SqlParameter("@RET_WARNINGS",SqlDbType.VarChar,10);
				outParameter3.Direction = ParameterDirection.Output; 
				oCmdInsertAcTransferDtls.Parameters.Add(outParameter3);
				
				oCmdInsertAcTransferDtls.Parameters["@SLIP_NO"].Value = oAccountTransfer.SlipNo;
				oCmdInsertAcTransferDtls.Parameters["@SLIP_SERIES"].Value = oAccountTransfer.SlipSeries;				
				oCmdInsertAcTransferDtls.Parameters["@SLIP_SR_NO"].Value = oAccountTransfer.SlipSrNo;
				oCmdInsertAcTransferDtls.Parameters["@IS_BILLABLE"].Value = oAccountTransfer.IsBillable;
				oCmdInsertAcTransferDtls.Parameters["@REMARKS"].Value = oAccountTransfer.Remarks;
				oCmdInsertAcTransferDtls.Parameters["@CLIENT_ID"].Value = oAccountTransfer.ClientId;
				oCmdInsertAcTransferDtls.Parameters["@ISIN"].Value = oAccountTransfer.Isin;
				oCmdInsertAcTransferDtls.Parameters["@TO_DP_ID"].Value =oAccountTransfer.ToDPId ;
				oCmdInsertAcTransferDtls.Parameters["@TO_CM_BP_ID"].Value = oAccountTransfer.ToCMBPId ;
				oCmdInsertAcTransferDtls.Parameters["@TO_CLIENT_ID"].Value = oAccountTransfer.ToClientId;
				oCmdInsertAcTransferDtls.Parameters["@CC_ID"].Value = oAccountTransfer.CCId ;
				oCmdInsertAcTransferDtls.Parameters["@MARKET_TYPE"].Value = oAccountTransfer.MarketType;
				oCmdInsertAcTransferDtls.Parameters["@SETTLEMENT_NO"].Value = oAccountTransfer.SettlementNo;
				oCmdInsertAcTransferDtls.Parameters["@INST_TYPE"].Value = oAccountTransfer.InstType ;
				oCmdInsertAcTransferDtls.Parameters["@QUANTITY_FLAG"].Value = oAccountTransfer.QuantityFlag;
				oCmdInsertAcTransferDtls.Parameters["@QUANTITY"].Value = oAccountTransfer.Quantity;
				oCmdInsertAcTransferDtls.Parameters["@EXECUTION_DATE"].Value = oAccountTransfer.ExecutionDate;
				oCmdInsertAcTransferDtls.Parameters["@ENTRY_BY"].Value = oAccountTransfer.EntryBy;
				oCmdInsertAcTransferDtls.Parameters["@LAST_MODIFIED_BY"].Value = oAccountTransfer.LastModifiedBy;
				oCmdInsertAcTransferDtls.Parameters["@IS_BILLABLE"].Value = oAccountTransfer.IsBillable;
				oCmdInsertAcTransferDtls.Parameters["@BUSINESS_DATE"].Value = oAccountTransfer.BusinessDate ;		
				oCmdInsertAcTransferDtls.Parameters["@OFF_MARKET"].Value = oAccountTransfer.OffMarket;

				oCmdInsertAcTransferDtls.Parameters["@SUPPRESSWARNINGS"].Value = sFlagSuppressWarnings;
				
				oCmdInsertAcTransferDtls.Parameters["@INST_REASON"].Value = oAccountTransfer.InstPurpose;
				oCmdInsertAcTransferDtls.Parameters["@INST_CONSIDERATION"].Value = oAccountTransfer.InstConsideration;
				oCmdInsertAcTransferDtls.Parameters["@TRANSFER_REASON_CODE"].Value = oAccountTransfer.TransferReasonCode;

                //oCmdInsertAcTransferDtls.Parameters["@WITHOUT_CONSIDERATION_FLAG"].Value = oAccountTransfer.WithoutConsiderationFlag;
                oCmdInsertAcTransferDtls.Parameters["@STAMP_DUTY_PAYMENT_INDICATOR"].Value = oAccountTransfer.StampDutyPaymentIndicator;

                //Added by Abhilash
                oCmdInsertAcTransferDtls.Parameters["@PAYMENT_MODE"].Value = oAccountTransfer.PaymentMode;
                oCmdInsertAcTransferDtls.Parameters["@BANK_ACCOUNT_NO"].Value = oAccountTransfer.BuyersBankAccountNo;
                oCmdInsertAcTransferDtls.Parameters["@BANK_NAME"].Value = oAccountTransfer.BuyersBankName;
                oCmdInsertAcTransferDtls.Parameters["@BUYERS_NAME"].Value = oAccountTransfer.BuyersName;
                if (oAccountTransfer.PaymentDate == System.DateTime.MinValue)
                    oCmdInsertAcTransferDtls.Parameters["@PAYMENT_DATE"].Value = DBNull.Value;
                else
                    oCmdInsertAcTransferDtls.Parameters["@PAYMENT_DATE"].Value = oAccountTransfer.PaymentDate;
                oCmdInsertAcTransferDtls.Parameters["@TRXN_REFERENCE_NO"].Value = oAccountTransfer.TrxnReferenceNo;
                //End

                if (oAccountTransfer.LastModifiedOn == System.DateTime.MinValue)
					oCmdInsertAcTransferDtls.Parameters["@TIMESTAMP"].Value = System.DBNull.Value;
				else
					oCmdInsertAcTransferDtls.Parameters["@TIMESTAMP"].Value = oAccountTransfer.LastModifiedOn;
				if(oAccountTransfer.InstId == "")
					oCmdInsertAcTransferDtls.Parameters["@INST_ID"].Value = System.DBNull.Value ;
				else
					oCmdInsertAcTransferDtls.Parameters["@INST_ID"].Value = oAccountTransfer.InstId ;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdInsertAcTransferDtls);			
				string TimeString;
				TimeString = "Before Proc call : " + DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss.fff") + "  After component call : ";
				oDbAdptr.Fill(ErrTbl);
				TimeString += DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss.fff") ;
				this.mLastError = TimeString;
				ErrTable=ErrTbl;

				prcRetVal = oCmdInsertAcTransferDtls.Parameters["@RET_VALUE"].Value.ToString();
				sWarnings = oCmdInsertAcTransferDtls.Parameters["@RET_WARNINGS"].Value.ToString();
				
				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmdInsertAcTransferDtls.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					RetVal = true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					RetVal = false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Account Transfer Details " +ex.Message;
				RetVal = false;
			}
			return RetVal;
		}

		public bool addDematInstruction(cDematInstruction oDematInst,string sFlagSuppressWarnings,ref string sWarnings,ref string InstId,ref System.Data.DataTable ErrTable)
		{
			string prcRetVal;
			bool RetVal=false;
			try
			{
				string mInstId ="";
				DataTable ErrTbl =new DataTable();
				SqlConnection nwconnect = this.DataConnectionNSDL;
				SqlCommand oCmdInsertDematDtls = new SqlCommand("addDematInstruction",nwconnect);
				oCmdInsertDematDtls.CommandType = CommandType.StoredProcedure;
				oCmdInsertDematDtls = Util.SetTimeOut(oCmdInsertDematDtls); 
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.VarChar,20));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@SLIP_SR_NO",SqlDbType.Int));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int ));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar,12));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@NO_OF_CERTIFICATES",SqlDbType.Int));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@REQUEST_QTY",SqlDbType.Decimal));				
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@LETTER_OR_CERTIFICATE",SqlDbType.Char,1));				
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar,40));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@IS_BILLABLE",SqlDbType.VarChar,1));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@LAST_MODIFIED_BY",SqlDbType.VarChar,8));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@RELODGE_INST_ID",SqlDbType.VarChar));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@REJ_RCV_DATE",SqlDbType.DateTime ));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@TRANSPOSITION",SqlDbType.VarChar,1 ));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@FOLIO_NUMBER",SqlDbType.VarChar,20 ));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@ALL_UNITS",SqlDbType.VarChar,1));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@DocumentReceivedDate",SqlDbType.DateTime ));
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@RBI_REFERENCE_NO",SqlDbType.VarChar,30 ));
                oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@CRN_NUMBER", SqlDbType.VarChar, 50));

				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput; 
				oCmdInsertDematDtls.Parameters.Add(outParameter1);

				if (oDematInst.InstId.Trim()=="")
					oCmdInsertDematDtls.Parameters["@INST_ID"].Value = System.DBNull.Value;
				else
					oCmdInsertDematDtls.Parameters["@INST_ID"].Value = oDematInst.InstId ;

				SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdInsertDematDtls.Parameters.Add(outParameter2);	
				oCmdInsertDematDtls.Parameters["@SLIP_SERIES"].Value = oDematInst.SlipSeries;
				oCmdInsertDematDtls.Parameters["@SLIP_NO"].Value = oDematInst.SlipNo;
				oCmdInsertDematDtls.Parameters["@SLIP_SR_NO"].Value = oDematInst.SlipSrNo;
				oCmdInsertDematDtls.Parameters["@BUSINESS_DATE"].Value = oDematInst.BusinessDate.ToString("yyyy-MM-dd");
				oCmdInsertDematDtls.Parameters["@CLIENT_ID"].Value = oDematInst.ClientId;
				oCmdInsertDematDtls.Parameters["@ISIN"].Value = oDematInst.Isin;
				oCmdInsertDematDtls.Parameters["@NO_OF_CERTIFICATES"].Value =oDematInst.NoOfCertificates;
				oCmdInsertDematDtls.Parameters["@REQUEST_QTY"].Value = oDematInst.Quantity;
				oCmdInsertDematDtls.Parameters["@LETTER_OR_CERTIFICATE"].Value = oDematInst.LetterOrCertificate;
				oCmdInsertDematDtls.Parameters["@REMARKS"].Value = oDematInst.Remarks;
				oCmdInsertDematDtls.Parameters["@IS_BILLABLE"].Value =  oDematInst.IsBillable;
				oCmdInsertDematDtls.Parameters["@TRANSPOSITION"].Value =  oDematInst.Transposition; 
				oCmdInsertDematDtls.Parameters["@FOLIO_NUMBER"].Value =  oDematInst.FolioNumber;
				oCmdInsertDematDtls.Parameters["@ALL_UNITS"].Value =  oDematInst.AllUnits;
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@LOCK_RELEASE_DATE",SqlDbType.DateTime));
				if(oDematInst.LockReleasedate == System.DateTime.MinValue)
					oCmdInsertDematDtls.Parameters["@LOCK_RELEASE_DATE"].Value = System.DBNull.Value;
				else 
					oCmdInsertDematDtls.Parameters["@LOCK_RELEASE_DATE"].Value = oDematInst.LockReleasedate ;

				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@LOCK_REASON",SqlDbType.Int));
				if(oDematInst.LockReason != -1)
				{
					oCmdInsertDematDtls.Parameters["@LOCK_REASON"].Value = oDematInst.LockReason; 
				}
				else
				{
					oCmdInsertDematDtls.Parameters["@LOCK_REASON"].Value = System.DBNull.Value;
				}

				oCmdInsertDematDtls.Parameters["@ENTRY_BY"].Value = oDematInst.EntryBy;
				oCmdInsertDematDtls.Parameters["@LAST_MODIFIED_BY"].Value = oDematInst.LastModifiedBy;
				if (oDematInst.LastModifiedOn == DateTime.MinValue)
					oCmdInsertDematDtls.Parameters["@TIMESTAMP"].Value = System.DBNull.Value ; 
				else 
					oCmdInsertDematDtls.Parameters["@TIMESTAMP"].Value = oDematInst.LastModifiedOn; 
				if (oDematInst.RejReceivedDate == System.DateTime.MinValue)
					oCmdInsertDematDtls.Parameters["@REJ_RCV_DATE"].Value = System.DBNull.Value; 
				else
					oCmdInsertDematDtls.Parameters["@REJ_RCV_DATE"].Value = oDematInst.RejReceivedDate;
				
				if(oDematInst.RelodgeInstId.ToString().Trim().Length==0)
					oCmdInsertDematDtls.Parameters["@RELODGE_INST_ID"].Value = System.DBNull.Value;
				else
					oCmdInsertDematDtls.Parameters["@RELODGE_INST_ID"].Value = oDematInst.RelodgeInstId.ToString().Trim();
				oCmdInsertDematDtls.Parameters["@DocumentReceivedDate"].Value = oDematInst.DocumentReceivedDate;
				oCmdInsertDematDtls.Parameters.Add(new SqlParameter("@SUPPRESSWARNINGS",SqlDbType.VarChar,1));
				oCmdInsertDematDtls.Parameters["@SUPPRESSWARNINGS"].Value = sFlagSuppressWarnings;
				oCmdInsertDematDtls.Parameters["@RBI_REFERENCE_NO"].Value = oDematInst.RBIReferenceNo;
              
                oCmdInsertDematDtls.Parameters["@CRN_NUMBER"].Value = oDematInst.CRNNo;

				SqlParameter outParameter3 = new SqlParameter("@RET_WARNINGS",SqlDbType.VarChar,10);
				outParameter3.Direction = ParameterDirection.Output; 
				oCmdInsertDematDtls.Parameters.Add(outParameter3);


				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdInsertDematDtls);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmdInsertDematDtls.Parameters["@RET_VALUE"].Value.ToString();
				sWarnings = oCmdInsertDematDtls.Parameters["@RET_WARNINGS"].Value.ToString();

				
				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmdInsertDematDtls.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					RetVal = true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					RetVal = false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Demat Details " +ex.Message;
				RetVal = false;
			}
			return RetVal;
		}
		public bool addPledgeClosureInstruction(cPledgeClosure oPledgeClosure,ref string InstId,ref System.Data.DataTable ErrTable)
		{
			string prcRetVal;
			bool RetVal=false;
			SqlCommand oCmdInsertPldClosure=null;
			try
			{
				string mInstId ="";
				DataTable ErrTbl =new DataTable();
				SqlConnection nwconnect = this.mConnNsdl;
				oCmdInsertPldClosure = new SqlCommand("addPledgeClosureInst",nwconnect);
				oCmdInsertPldClosure.CommandType = CommandType.StoredProcedure;
				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput; 
				oCmdInsertPldClosure.Parameters.Add(outParameter1);
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.Decimal));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@SLIP_SR_NO",SqlDbType.Int));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@INSTRUCTION_NO",SqlDbType.BigInt));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@PLEDGE_NO",SqlDbType.BigInt));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@PLEDGEE_DP_ID",SqlDbType.VarChar,8));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@PLEDGEE_CLIENT_ID",SqlDbType.Int));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.Char,12));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@CLOSURE_QTY",SqlDbType.Decimal));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@PENDING_QTY",SqlDbType.Decimal));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@CLOSURE_DATE",SqlDbType.DateTime));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@PLEDGED_POSITION",SqlDbType.Char,1));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@LOCK_REASON",SqlDbType.VarChar,2));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@LOCK_RELEASE_DATE",SqlDbType.DateTime));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@EXECUTION_DATE",SqlDbType.DateTime));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@CLOSURE_TYPE",SqlDbType.Char,1));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar,40));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@IS_BILLABLE",SqlDbType.Char,1));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@REJ_REASON_CODE",SqlDbType.Int));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@BO_STATUS",SqlDbType.Int));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.Char,8));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@LAST_MODIFIED_BY",SqlDbType.VarChar,8));
				oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));
				SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdInsertPldClosure.Parameters.Add(outParameter2);

				if(oPledgeClosure.InstId == "")
					oCmdInsertPldClosure.Parameters["@INST_ID"].Value = System.DBNull.Value ;
				else
					oCmdInsertPldClosure.Parameters["@INST_ID"].Value = oPledgeClosure.InstId ;
				oCmdInsertPldClosure.Parameters["@SLIP_SERIES"].Value = oPledgeClosure.SlipSeries;
				oCmdInsertPldClosure.Parameters["@SLIP_NO"].Value = System.Decimal.Parse(oPledgeClosure.SlipNo);
				oCmdInsertPldClosure.Parameters["@SLIP_SR_NO"].Value=oPledgeClosure.SlipSrNo;
				oCmdInsertPldClosure.Parameters["@BUSINESS_DATE"].Value=oPledgeClosure.BusinessDate;
				
				oCmdInsertPldClosure.Parameters["@INSTRUCTION_NO"].Value=oPledgeClosure.InstructionNo;
				oCmdInsertPldClosure.Parameters["@PLEDGE_NO"].Value=oPledgeClosure.PledgeNo;
				oCmdInsertPldClosure.Parameters["@CLIENT_ID"].Value=oPledgeClosure.ClientId;
				oCmdInsertPldClosure.Parameters["@PLEDGEE_DP_ID"].Value=oPledgeClosure.PledgeeDpId;
				oCmdInsertPldClosure.Parameters["@PLEDGEE_CLIENT_ID"].Value=oPledgeClosure.PledgeeClientId;
				oCmdInsertPldClosure.Parameters["@ISIN"].Value=oPledgeClosure.Isin;
				oCmdInsertPldClosure.Parameters["@CLOSURE_QTY"].Value=oPledgeClosure.ClosedQty;
				oCmdInsertPldClosure.Parameters["@PENDING_QTY"].Value=oPledgeClosure.PendingQty;
                if (oPledgeClosure.ClosureDate == System.DateTime.MinValue)
                    oCmdInsertPldClosure.Parameters["@CLOSURE_DATE"].Value= System.DBNull.Value;
                else
                    oCmdInsertPldClosure.Parameters["@CLOSURE_DATE"].Value = oPledgeClosure.ClosureDate;
              
                oCmdInsertPldClosure.Parameters["@PLEDGED_POSITION"].Value=System.DBNull.Value;  //oPledgeClosure.PledgePosition;
				oCmdInsertPldClosure.Parameters["@LOCK_REASON"].Value=System.DBNull.Value;//oPledgeClosure.LockReason;
				if(oPledgeClosure.LockReleasedate == System.DateTime.MinValue)
					oCmdInsertPldClosure.Parameters["@LOCK_RELEASE_DATE"].Value = System.DBNull.Value;
				else
					oCmdInsertPldClosure.Parameters["@LOCK_RELEASE_DATE"].Value = System.DBNull.Value;//oPledgeClosure.LockReleasedate;
				oCmdInsertPldClosure.Parameters["@EXECUTION_DATE"].Value=oPledgeClosure.ExecutionDate;
				oCmdInsertPldClosure.Parameters["@CLOSURE_TYPE"].Value=oPledgeClosure.ClosureType;
				oCmdInsertPldClosure.Parameters["@REMARKS"].Value=oPledgeClosure.Remarks;
				oCmdInsertPldClosure.Parameters["@IS_BILLABLE"].Value=oPledgeClosure.IsBillable;
				oCmdInsertPldClosure.Parameters["@REJ_REASON_CODE"].Value=System.DBNull.Value;  //oPledgeClosure.RejectionReasonCode;
				oCmdInsertPldClosure.Parameters["@BO_STATUS"].Value=INST_STATUS_CODES.CAPTURED_AT_BO;
				oCmdInsertPldClosure.Parameters["@ENTRY_BY"].Value=oPledgeClosure.EntryBy;
				oCmdInsertPldClosure.Parameters["@LAST_MODIFIED_BY"].Value=oPledgeClosure.LastModifiedBy;
				if(oPledgeClosure.LastModifiedOn == System.DateTime.MinValue)
					oCmdInsertPldClosure.Parameters["@TIMESTAMP"].Value = System.DBNull.Value;
				else
					oCmdInsertPldClosure.Parameters["@TIMESTAMP"].Value = oPledgeClosure.LastModifiedOn;

                //Added by Abhilash
                oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@ORIGINAL_ORDER_REFERENCE", SqlDbType.BigInt));
                if (oPledgeClosure.OriginalOrderRefNo != 0)
                    oCmdInsertPldClosure.Parameters["@ORIGINAL_ORDER_REFERENCE"].Value = oPledgeClosure.OriginalOrderRefNo;
                else
                    oCmdInsertPldClosure.Parameters["@ORIGINAL_ORDER_REFERENCE"].Value = DBNull.Value;

                oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@MARGIN_PLEDGE_REPLEDGE_INDICATOR", SqlDbType.VarChar, 2));
                oCmdInsertPldClosure.Parameters["@MARGIN_PLEDGE_REPLEDGE_INDICATOR"].Value = oPledgeClosure.PledgeRepledgeInd;

                oCmdInsertPldClosure.Parameters.Add(new SqlParameter("@CHANNEL_INDICATOR", SqlDbType.Int));
                if (oPledgeClosure.ChannelInd != 0)
                    oCmdInsertPldClosure.Parameters["@CHANNEL_INDICATOR"].Value = oPledgeClosure.ChannelInd;
                else
                    oCmdInsertPldClosure.Parameters["@CHANNEL_INDICATOR"].Value = DBNull.Value;

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdInsertPldClosure);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmdInsertPldClosure.Parameters["@RET_VALUE"].Value.ToString();
				
				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmdInsertPldClosure.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					RetVal = true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					RetVal = false;
				}
			}
			catch(Exception ex)
			{				
				this.mLastError = "Failed to Insert Pledge Closure Details " +ex.Message;
				RetVal = false;
			}
			return RetVal;
		}
		public bool addDeliveryOutInstruction(cDeliveryOut oDeliveryOut,ref string InstId,ref System.Data.DataTable ErrTable)
		{
			string prcRetVal;
			bool RetVal=false;
			try
			{
				string mInstId ="";
				DataTable ErrTbl =new DataTable();
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmdInsertDODtls = new SqlCommand("addDOInstruction",nwconnect);
				oCmdInsertDODtls = Util.SetTimeOut(oCmdInsertDODtls); 
				oCmdInsertDODtls.CommandType = CommandType.StoredProcedure;
				//					oComm.CommandText = "INSERT INTO DELIVERY_OUT " 
				//					+ "(INST_ID,SLIP_NO,SLIP_SR_NO,BUSINESS_DATE,CLIENT_ID,CC_ID,"
				//					+ "MARKET_TYPE,SETTLEMENT_NO,ISIN,QUANTITY,IRREVERSIBLE,AUTO_DO,"					
				//					+ "EXECUTION_DATE,IS_BILLABLE,REMARKS,BO_STATUS,ENTRY_BY,ENTRY_ON)"
				//					+ " VALUES (@INST_ID,@SLIP_NO,@SLIP_SR_NO,@BUSINESS_DATE,@CLIENT_ID,@CC_ID,"
				//					+ "@MARKET_TYPE,@SETTLEMENT_NO,@ISIN,@QUANTITY,@IRREVERSIBLE,@AUTO_DO,"					
				//					+ "@EXECUTION_DATE,@IS_BILLABLE,@REMARKS,@BO_STATUS,@ENTRY_BY,@ENTRY_ON)";

				//				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@INST_ID",SqlDbType.Char,14));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.Decimal));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@SLIP_SR_NO",SqlDbType.Int));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@CC_ID",SqlDbType.Char,8));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@MARKET_TYPE",SqlDbType.Int));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@SETTLEMENT_NO",SqlDbType.Char,7));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.Char,12));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@QUANTITY",SqlDbType.Decimal));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@IRREVERSIBLE",SqlDbType.Char,1));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@AUTO_DO",SqlDbType.Char,1));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@EXECUTION_DATE",SqlDbType.DateTime));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@IS_BILLABLE",SqlDbType.Char,1));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar,40));
				//				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@BO_STATUS",SqlDbType.SmallInt));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.Char,8));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));
				oCmdInsertDODtls.Parameters.Add(new SqlParameter("@LAST_MODIFIED_BY",SqlDbType.VarChar,8));

				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput; 
				oCmdInsertDODtls.Parameters.Add(outParameter1);

				SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdInsertDODtls.Parameters.Add(outParameter2);


				oCmdInsertDODtls.Parameters["@INST_ID"].Value=oDeliveryOut.InstId;
				oCmdInsertDODtls.Parameters["@SLIP_SERIES"].Value = oDeliveryOut.SlipSeries;
				oCmdInsertDODtls.Parameters["@SLIP_NO"].Value=System.Decimal.Parse(oDeliveryOut.SlipNo);
				oCmdInsertDODtls.Parameters["@SLIP_SR_NO"].Value=oDeliveryOut.SlipSrNo;
				oCmdInsertDODtls.Parameters["@BUSINESS_DATE"].Value=oDeliveryOut.BusinessDate;
				oCmdInsertDODtls.Parameters["@CLIENT_ID"].Value=oDeliveryOut.ClientId;
				oCmdInsertDODtls.Parameters["@CC_ID"].Value=oDeliveryOut.CCId;
				oCmdInsertDODtls.Parameters["@MARKET_TYPE"].Value=oDeliveryOut.MarketId;
				oCmdInsertDODtls.Parameters["@SETTLEMENT_NO"].Value=oDeliveryOut.SettlementNo;
				oCmdInsertDODtls.Parameters["@ISIN"].Value=oDeliveryOut.Isin;
				oCmdInsertDODtls.Parameters["@QUANTITY"].Value=oDeliveryOut.Quantity;
				oCmdInsertDODtls.Parameters["@IRREVERSIBLE"].Value=oDeliveryOut.Irreversible;
				oCmdInsertDODtls.Parameters["@AUTO_DO"].Value=oDeliveryOut.AutoDo;
				oCmdInsertDODtls.Parameters["@EXECUTION_DATE"].Value=oDeliveryOut.ExecutionDate;
				oCmdInsertDODtls.Parameters["@IS_BILLABLE"].Value=oDeliveryOut.IsBillable;
				oCmdInsertDODtls.Parameters["@REMARKS"].Value=oDeliveryOut.Remarks;
				oCmdInsertDODtls.Parameters["@ENTRY_BY"].Value=oDeliveryOut.EntryBy;
				oCmdInsertDODtls.Parameters["@LAST_MODIFIED_BY"].Value = oDeliveryOut.LastModifiedBy;


				if(oDeliveryOut.LastModifiedOn == System.DateTime.MinValue)
					oCmdInsertDODtls.Parameters["@TIMESTAMP"].Value = System.DBNull.Value;
				else
					oCmdInsertDODtls.Parameters["@TIMESTAMP"].Value = oDeliveryOut.LastModifiedOn;
				if(oDeliveryOut.InstId == "")
					oCmdInsertDODtls.Parameters["@INST_ID"].Value = System.DBNull.Value ;
				else
					oCmdInsertDODtls.Parameters["@INST_ID"].Value = oDeliveryOut.InstId ;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdInsertDODtls);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmdInsertDODtls.Parameters["@RET_VALUE"].Value.ToString();
				
				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmdInsertDODtls.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					RetVal = true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					RetVal = false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Delivery Out Details " +ex.Message;
				RetVal = false;
			}
			return RetVal;
		}
		public bool addCMPoolTransferInstruction(cCMPoolTransferInstruction oCMPoolTransfer,ref string InstId,ref System.Data.DataTable ErrTable)
		{
		 
			string prcRetVal;
			bool RetVal=false;
			try
			{
				string mInstId ="";
				DataTable ErrTbl =new DataTable();
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmdInsertCMPoolTransferDtls = new SqlCommand("addCmPoolTransferInstruction",nwconnect);
				oCmdInsertCMPoolTransferDtls.CommandType = CommandType.StoredProcedure;
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.Decimal));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@SLIP_SR_NO",SqlDbType.Int));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@INSTRUCTION_TYPE",SqlDbType.Char ,1 ));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int ));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@CC_ID",SqlDbType.VarChar,8));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@MARKET_TYPE",SqlDbType.Int));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@SETTLEMENT_NO",SqlDbType.VarChar,7));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@TO_CM_BP_ID",SqlDbType.VarChar,8));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@TO_CC_ID",SqlDbType.VarChar,8));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@TO_MARKET_TYPE",SqlDbType.Int));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@TO_SETTLEMENT_NO",SqlDbType.VarChar,7));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar,12));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@QUANTITY",SqlDbType.Decimal));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@EXECUTION_DATE",SqlDbType.DateTime));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@IS_BILLABLE",SqlDbType.VarChar,1));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar,40));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@LAST_MODIFIED_BY",SqlDbType.VarChar,8));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));
				oCmdInsertCMPoolTransferDtls.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));

				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput; 
				oCmdInsertCMPoolTransferDtls.Parameters.Add(outParameter1);

				SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdInsertCMPoolTransferDtls.Parameters.Add(outParameter2);

				oCmdInsertCMPoolTransferDtls.Parameters["@SLIP_SERIES"].Value = oCMPoolTransfer.SlipSeries;
				oCmdInsertCMPoolTransferDtls.Parameters["@SLIP_NO"].Value = System.Decimal.Parse(oCMPoolTransfer.SlipNo);
				oCmdInsertCMPoolTransferDtls.Parameters["@SLIP_SR_NO"].Value = oCMPoolTransfer.SlipSrNo;
				oCmdInsertCMPoolTransferDtls.Parameters["@INSTRUCTION_TYPE"].Value = oCMPoolTransfer.InstType ;
				oCmdInsertCMPoolTransferDtls.Parameters["@CLIENT_ID"].Value = oCMPoolTransfer.ClientId;
				oCmdInsertCMPoolTransferDtls.Parameters["@CC_ID"].Value = oCMPoolTransfer.FromCCId ;
				oCmdInsertCMPoolTransferDtls.Parameters["@MARKET_TYPE"].Value = oCMPoolTransfer.FromMarketType;
				oCmdInsertCMPoolTransferDtls.Parameters["@SETTLEMENT_NO"].Value = oCMPoolTransfer.FromSettlementNo;
				oCmdInsertCMPoolTransferDtls.Parameters["@TO_CM_BP_ID"].Value = oCMPoolTransfer.ToCMBPId;
				oCmdInsertCMPoolTransferDtls.Parameters["@TO_CC_ID"].Value = oCMPoolTransfer.ToCCId;
				oCmdInsertCMPoolTransferDtls.Parameters["@TO_MARKET_TYPE"].Value = oCMPoolTransfer.ToMarketType;
				oCmdInsertCMPoolTransferDtls.Parameters["@TO_SETTLEMENT_NO"].Value = oCMPoolTransfer.ToSettlementNo;
				oCmdInsertCMPoolTransferDtls.Parameters["@ISIN"].Value = oCMPoolTransfer.Isin;
				oCmdInsertCMPoolTransferDtls.Parameters["@QUANTITY"].Value = oCMPoolTransfer.Quantity;
				oCmdInsertCMPoolTransferDtls.Parameters["@EXECUTION_DATE"].Value = oCMPoolTransfer.ExecutionDate;
				oCmdInsertCMPoolTransferDtls.Parameters["@BUSINESS_DATE"].Value = oCMPoolTransfer.BusinessDate ;
				oCmdInsertCMPoolTransferDtls.Parameters["@IS_BILLABLE"].Value = oCMPoolTransfer.IsBillable;
				oCmdInsertCMPoolTransferDtls.Parameters["@REMARKS"].Value = oCMPoolTransfer.Remarks;
				oCmdInsertCMPoolTransferDtls.Parameters["@ENTRY_BY"].Value = oCMPoolTransfer.EntryBy;
				oCmdInsertCMPoolTransferDtls.Parameters["@ENTRY_BY"].Value = oCMPoolTransfer.EntryBy;
				oCmdInsertCMPoolTransferDtls.Parameters["@LAST_MODIFIED_BY"].Value = oCMPoolTransfer.LastModifiedBy;
					
		
				
				if(oCMPoolTransfer.LastModifiedOn == System.DateTime.MinValue)
					oCmdInsertCMPoolTransferDtls.Parameters["@TIMESTAMP"].Value = System.DBNull.Value;
				else
					oCmdInsertCMPoolTransferDtls.Parameters["@TIMESTAMP"].Value = oCMPoolTransfer.LastModifiedOn;
				if(oCMPoolTransfer.InstId == "")
					oCmdInsertCMPoolTransferDtls.Parameters["@INST_ID"].Value = System.DBNull.Value ;
				else
					oCmdInsertCMPoolTransferDtls.Parameters["@INST_ID"].Value = oCMPoolTransfer.InstId ;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdInsertCMPoolTransferDtls);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmdInsertCMPoolTransferDtls.Parameters["@RET_VALUE"].Value.ToString();
				
				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmdInsertCMPoolTransferDtls.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					RetVal = true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					RetVal = false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert CM Pool Transfer Details " +ex.Message;
				RetVal = false;
			}
			return RetVal;
		}

		public bool addRematInstruction(cRematInstruction oRemat,ref string InstId,ref System.Data.DataTable ErrTable,string sFlagSuppressWarnings,ref string sWarnings)
		{	
			string prcRetVal;
			this.mLastError ="";
			bool RetVal=false;
			try
			{
				string mInstId ="";
				DataTable ErrTbl =new DataTable();
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmdInsertRematDtls = new SqlCommand("addRematInstruction",nwconnect);
				oCmdInsertRematDtls.CommandType = CommandType.StoredProcedure;
				
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.Decimal));
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@SLIP_SR_NO",SqlDbType.Int));
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar,40));
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int ));
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar,12));
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@INST_TYPE",SqlDbType.Char ,1 ));
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@QUANTITY",SqlDbType.Decimal));
				//oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@NO_OF_CERTIFICATE",SqlDbType.Decimal));//
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@CERT_QTY",SqlDbType.Int ));
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@LAST_MODIFIED_BY",SqlDbType.VarChar,8));
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@IS_BILLABLE",SqlDbType.VarChar,1));
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@BUSINESS_DATE",SqlDbType.DateTime));
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@ALL_UNITS",SqlDbType.VarChar,1));														  
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@SUPPRESSWARNINGS",SqlDbType.VarChar,1));

				SqlParameter outParameter1 = new SqlParameter("@INST_ID",SqlDbType.VarChar,14);
				outParameter1.Direction = ParameterDirection.InputOutput; 
				oCmdInsertRematDtls.Parameters.Add(outParameter1);

				SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdInsertRematDtls.Parameters.Add(outParameter2);
				
				SqlParameter outParameter3 = new SqlParameter("@RET_WARNINGS",SqlDbType.VarChar,10);
				outParameter3.Direction = ParameterDirection.Output; 
				oCmdInsertRematDtls.Parameters.Add(outParameter3);
				
				oCmdInsertRematDtls.Parameters["@SLIP_SERIES"].Value = oRemat.SlipSeries;			

				if(oRemat.SlipNo.Length == 0)
					oCmdInsertRematDtls.Parameters["@SLIP_NO"].Value = DBNull.Value;
				else
					oCmdInsertRematDtls.Parameters["@SLIP_NO"].Value = System.Decimal.Parse(oRemat.SlipNo);

				oCmdInsertRematDtls.Parameters["@SLIP_SR_NO"].Value = oRemat.SlipSrNo;
				oCmdInsertRematDtls.Parameters["@REMARKS"].Value = oRemat.Remarks;
				oCmdInsertRematDtls.Parameters["@IS_BILLABLE"].Value = oRemat.IsBillable;
				oCmdInsertRematDtls.Parameters["@ALL_UNITS"].Value = oRemat.AllUnits;
				oCmdInsertRematDtls.Parameters["@CLIENT_ID"].Value = oRemat.ClientId;
				oCmdInsertRematDtls.Parameters["@ISIN"].Value = oRemat.Isin;
				oCmdInsertRematDtls.Parameters["@INST_TYPE"].Value = oRemat.InstType ;
				oCmdInsertRematDtls.Parameters["@QUANTITY"].Value = oRemat.Quantity;
				//oCmdInsertRematDtls.Parameters["@NO_OF_CERTIFICATE"].Value = oRemat.NOOfCertificate;
				oCmdInsertRematDtls.Parameters["@CERT_QTY"].Value = oRemat.NOOfCertificate;
				oCmdInsertRematDtls.Parameters["@ENTRY_BY"].Value = oRemat.EntryBy;
				oCmdInsertRematDtls.Parameters["@LAST_MODIFIED_BY"].Value = oRemat.LastModifiedBy;
				oCmdInsertRematDtls.Parameters["@IS_BILLABLE"].Value = oRemat.IsBillable;
				oCmdInsertRematDtls.Parameters["@SUPPRESSWARNINGS"].Value = sFlagSuppressWarnings;
		
				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@LOCK_RELEASE_DATE",SqlDbType.DateTime));
				if(oRemat.LockReleasedate == System.DateTime.MinValue)
					oCmdInsertRematDtls.Parameters["@LOCK_RELEASE_DATE"].Value = System.DBNull.Value;
				else 
					oCmdInsertRematDtls.Parameters["@LOCK_RELEASE_DATE"].Value = oRemat.LockReleasedate ;

				oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@LOCK_REASON",SqlDbType.Int));
				if(oRemat.LockReason != -1)
				{
					oCmdInsertRematDtls.Parameters["@LOCK_REASON"].Value = oRemat.LockReason; 
				}
				else
				{
					oCmdInsertRematDtls.Parameters["@LOCK_REASON"].Value = System.DBNull.Value;
				}
                oCmdInsertRematDtls.Parameters.Add(new SqlParameter("@DocumentReceivedDate", SqlDbType.DateTime));
                if (oRemat.DocumentReceiveDate == System.DateTime.MinValue){
                    oCmdInsertRematDtls.Parameters["@DocumentReceivedDate"].Value = System.DBNull.Value;
                }
                else {
                    oCmdInsertRematDtls.Parameters["@DocumentReceivedDate"].Value = oRemat.DocumentReceiveDate;
                }
                
				if(oRemat.LastModifiedOn == System.DateTime.MinValue)
					oCmdInsertRematDtls.Parameters["@TIMESTAMP"].Value = System.DBNull.Value;
				else
					oCmdInsertRematDtls.Parameters["@TIMESTAMP"].Value = oRemat.LastModifiedOn;

				if(oRemat.BusinessDate == System.DateTime.MinValue)
					oCmdInsertRematDtls.Parameters["@BUSINESS_DATE"].Value = System.DBNull.Value;
				else
					oCmdInsertRematDtls.Parameters["@BUSINESS_DATE"].Value = oRemat.BusinessDate;
				

				if(oRemat.InstId == "")
					oCmdInsertRematDtls.Parameters["@INST_ID"].Value = System.DBNull.Value ;
				else
					oCmdInsertRematDtls.Parameters["@INST_ID"].Value = oRemat.InstId ;
				
				oCmdInsertRematDtls.Parameters.Add("@MF_INDICATOR",SqlDbType.Char,1).Value = oRemat.MFIndicator;

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdInsertRematDtls);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmdInsertRematDtls.Parameters["@RET_VALUE"].Value.ToString();
				sWarnings = oCmdInsertRematDtls.Parameters["@RET_WARNINGS"].Value.ToString();

				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInstId = oCmdInsertRematDtls.Parameters["@INST_ID"].Value.ToString();
					InstId = mInstId;
					RetVal = true;
				}
				else
				{
					InstId = null;
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					RetVal = false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Remat Details " +ex.Message;
				RetVal = false;
			}
			return RetVal;

		}

		
		//Summary
		//<param1>sSlipNo: Slip no for which the instruction hase been punched </param1>
		//<param2>sInstrCode: The instruction for which the slip has been punched </param2>
		//<return>
		//true: for successfull update
		//false: for failure due to some reason
		//</return>
		//End
		public bool updateInstructionCountInSlipInward(string sSlipNo,string sInstrCode)
		{
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm = null;  
			try 
			{
				oComm = new System.Data.SqlClient.SqlCommand();
				if (this.Transaction != null)
					oComm.Transaction = this.Transaction;
				oComm.CommandText = "UPDATE INWARD_SLIPS " 
					+ "SET ACTUAL_INST_PUNCHED = ACTUAL_INST_PUNCHED + 1 "					
					+ "WHERE SLIP_NO = '" + sSlipNo.Trim() + "' "  
					+ "AND INST_CODE = '" + sInstrCode.Trim() + "'";
				oComm.Connection = this.mConnNsdl; 
				oComm.ExecuteNonQuery(); 	
				retVal = true;
				return retVal;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				retVal = false;
				return retVal;
			}
				
		}

		public bool SaveCertificateDetails(cDematInstruction.CertificateDetails oCd)
		{
			bool retVal = false;
			try
			{
				string insertCertDtl = "";		
				SqlCommand oCommand = new  SqlCommand();  					
				oCommand.Connection = this.mConnNsdl;
				string sInstId="";
				foreach(cDematInstruction.CertificateDetails oCert in oCd.mCertificates)
				{
					sInstId=oCert.InstId;
					break;
				}
				if (this.Transaction != null)
					oCommand.Transaction = this.Transaction;
				string QueryString = "DELETE DEMAT_REQUEST_DETAIL WHERE INST_ID ='" + sInstId + "'";
				oCommand.CommandType = CommandType.Text;	
				oCommand.CommandText = QueryString;				
				oCommand.ExecuteNonQuery();					  
				
				ArrayList LstinsertCertDtl =  new ArrayList (); 			
				foreach (cDematInstruction.CertificateDetails c in oCd.mCertificates)
				{
					insertCertDtl = "INSERT INTO DEMAT_REQUEST_DETAIL "
						+"( INST_ID,"						
						+"CERTIFICATE_NO,"
						+"CERTIFICATE_NO_TO,"
						+"FOLIO_NO,"
						+"QUANTITY,"
						+"DNR_FROM,"
						+"DNR_TO"
						+")"
						+"VALUES ('" 	
						+ c.InstId + "','" 							
						+ c.CertificateNo  + "','" 
						+ c.CertificateNoTo  + "','" 
						+ c.FolioNo  + "'," 
						+ c.Quantity + ",'" 
						+ c.DrnFrom + "','"
						+ c.DrnTo + "'"
						+ "  )" ;	
				
					oCommand.CommandText = insertCertDtl;
					oCommand.ExecuteNonQuery(); 
				}			
				retVal = true;
			}
			catch (Exception ex)
			{
				retVal = false;
				this.mLastError = ex.Message;
			}
			return retVal;

		}
		
		public bool UpdateInstInwardEntry(eDPBOS.NSDL.cInwardSlip oSlip,string sSlipSeries,string sSlipNo,
			DateTime dtTimeStamp, ref DataTable oTblForError,ref string sOutWarning,ref string sRetMsg)
		{
			/// <HISTORY>
			/// <DATE>30-aug-2003</DATE><BY>Arun Rajput</BY>
			/// <DESCRIPTION>
			/// 1. Business check login implemented in stored proc.
			/// 2. issue mode auto/manual implemented.
			/// 3. Return DataTable containing errors
			/// <DESCRIPTION>
			///  </HISTORY> 
			///  <FLOW>
			///  1. Create spl command initilize command object
			///  2. Populate sql parameters from oSlip
			///  3. Execute command for stored procedure "AddModifyInwardSlip"
			///  3. Check output parameter of stored proc
			///  4. Fill oTblForError table if retVal (out param) is FALSE
			///  5. return false if error otherwise return true.
			///  </FLOW>
			
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm = null;  
			try
			{
				oComm = new System.Data.SqlClient.SqlCommand();
				oComm.CommandText = "AddModifyInwardSlip";
				oComm.CommandType = System.Data.CommandType.StoredProcedure;    
				System.Data.SqlClient.SqlParameter oParam;
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pSLIP_SERIES";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				oParam.Value = sSlipSeries; 				
				oComm.Parameters.Add(oParam); 
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pSLIP_NO";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 20;
				oParam.Value = sSlipNo; 				
				oComm.Parameters.Add(oParam); 
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pNEW_SLIP_SERIES";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				oParam.Value = oSlip.SlipSeries;
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pNEW_SLIP_NO";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 20;
				oParam.Value = oSlip.SlipNo; 				
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pClientId";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar  ;
				oParam.Size = 20;
				oParam.Value = oSlip.ClientId; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pIssueType";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar  ;
				oParam.Size = 2;
				oParam.Value = oSlip.IssueType; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pINST_CODE";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 10;
				oParam.Value = oSlip.InstCode; 
				oComm.Parameters.Add(oParam); 
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pINST_COUNT";
				oParam.SqlDbType = System.Data.SqlDbType.Int ;
				oParam.Value = oSlip.InstCount; 
				oComm.Parameters.Add(oParam); 
			
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pHard_Copy_Rcvd";
				oParam.SqlDbType = System.Data.SqlDbType.Char;
				oParam.Value = oSlip.HardCopyRcvd? 'Y' : 'N' ; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRcvd_At_Ho";
				oParam.SqlDbType = System.Data.SqlDbType.Char;
				oParam.Value = oSlip.RcvdAtHo? 'Y' : 'N' ; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pIS_LATE_RCVD";
				oParam.SqlDbType = System.Data.SqlDbType.Char;
				oParam.Value = oSlip.IsLate? 'Y' : 'N' ; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.SqlDbType = System.Data.SqlDbType.DateTime;
				oParam.ParameterName = "@pRECEIVED_ON";
				oParam.Value = oSlip.ReceivedOn; 
				oComm.Parameters.Add(oParam); 
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pEXECUTION_DATE";
				oParam.SqlDbType = System.Data.SqlDbType.DateTime;
				if(oSlip.ExecutionDate == System.DateTime.MinValue)
					oParam.Value = System.DBNull.Value;
				else
					oParam.Value = oSlip.ExecutionDate; 
				oComm.Parameters.Add(oParam); 	

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRECEIVE_MODE";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 5;
				oParam.Value = oSlip.ReceiptMode; 
				oComm.Parameters.Add(oParam);
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pENTRY_BY";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				oParam.Value = oSlip.EntryBy; 
				oComm.Parameters.Add(oParam); 								
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pTIMESTAMP";
				oParam.SqlDbType = System.Data.SqlDbType.DateTime;				
				oParam.Value = dtTimeStamp; 
				oComm.Parameters.Add(oParam);
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pCOMMAND";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 10;
				oParam.Value = "MODIFY"; 
				oComm.Parameters.Add(oParam);

				//@pTargetClientId
				// 18-10
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pTargetClientId";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				if(oSlip.TargetClientId.Trim() == "")
				{
					oParam.Value = System.DBNull.Value;
				}
				else
				{
					oParam.Value = oSlip.TargetClientId; 
				}
				oComm.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pSettlementNo";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				if(oSlip.SettlementNo.Trim() == "")
				{
					oParam.Value = System.DBNull.Value;
				}
				else
				{
					oParam.Value = oSlip.SettlementNo; 
				}
				oComm.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@SUPPRESSWARNINGS";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 1;
				if(oSlip.SuppressWarnings.Trim() == "")
				{
					oParam.Value = System.DBNull.Value;
				}
				else
				{
					oParam.Value = oSlip.SuppressWarnings; 
				}
				oComm.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@No_Of_Annexure";
				oParam.SqlDbType = System.Data.SqlDbType.Int ;
				oParam.Value = oSlip.NoOfAnnexure; 
				oComm.Parameters.Add(oParam); 
				// End
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRETVAL";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 5;
				oParam.Direction = System.Data.ParameterDirection.Output;  
				oComm.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@RET_WARNINGS";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 5;
				oParam.Direction = System.Data.ParameterDirection.Output;  
				oComm.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@RETMSG";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 225;
				oParam.Direction = System.Data.ParameterDirection.Output;  
				oComm.Parameters.Add(oParam);

				oComm.Connection = this.mConnNsdl; 
				System.Data.SqlClient.SqlDataAdapter oDa = new System.Data.SqlClient.SqlDataAdapter();  
				oDa.SelectCommand = oComm;
				oDa.Fill(oTblForError);	
				string sOutParam = (string)oComm.Parameters["@pRETVAL"].Value; 
				sOutWarning = (string)oComm.Parameters["@RET_WARNINGS"].Value; 
				sRetMsg=(string)oComm.Parameters["@RETMSG"].Value; 
				if(sOutParam == "FALSE")
				{
					retVal = false;
				}
				else 
				{			
					retVal = true;
					if(sOutWarning.Trim().ToUpper() == "FALSE")
					{
						oTblForError = null;
					}
				}
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				oTblForError = null;	
				retVal = false;
			}
			return retVal;
		}
		/// <summary>
		/// 
		/// </summary>
		/// <param name="oSlip"></param>
		/// <param name="oTblForError"></param>
		/// <returns></returns>
		public bool MakeInstInwardEntry(eDPBOS.NSDL.cInwardSlip oSlip, ref DataTable oTblForError,ref string sOutWarning,ref string sRetMsg)
		{
			/// <HISTORY>
			/// <DATE>30-aug-2003</DATE><BY>Arun Rajput</BY>
			/// <DESCRIPTION>
			/// 1. Business check login implemented in stored proc.
			/// 2. issue mode auto/manual implemented.
			/// 3. Return DataTable containing errors
			/// <DESCRIPTION>
			///  </HISTORY> 
			///  <FLOW>
			///  1. Create spl command initilize command object
			///  2. Populate sql parameters from oSlip
			///  			///  3. Execute command for stored procedure "AddModifyInwardSlip"
			///  3. Check output parameter of stored proc
			///  4. Fill oTblForError table if retVal (out param) is FALSE
			///  5. return false if error otherwise return true.
			///  </FLOW>
			
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm = null;  
			try
			{
				oComm = new System.Data.SqlClient.SqlCommand();
				oComm.CommandText = "AddModifyInwardSlip";
				oComm.CommandType = System.Data.CommandType.StoredProcedure;    
				System.Data.SqlClient.SqlParameter oParam;
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pSLIP_SERIES";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				oParam.Value = oSlip.SlipSeries; 				
				oComm.Parameters.Add(oParam); 
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pSLIP_NO";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 20;
				oParam.Value = oSlip.SlipNo; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pClientId";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar ;
				oParam.Size = 20;
				oParam.Value = oSlip.ClientId; 
				oComm.Parameters.Add(oParam); 
				

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pIssueType";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar  ;
				oParam.Size = 2;
				oParam.Value = oSlip.IssueType; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pINST_CODE";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 10;
				oParam.Value = oSlip.InstCode; 
				oComm.Parameters.Add(oParam); 
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pINST_COUNT";
				oParam.SqlDbType = System.Data.SqlDbType.Int ;
				oParam.Value = oSlip.InstCount; 
				oComm.Parameters.Add(oParam); 
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pHard_Copy_Rcvd";
				oParam.SqlDbType = System.Data.SqlDbType.Char;
				oParam.Value = oSlip.HardCopyRcvd? 'Y' : 'N' ; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRcvd_At_Ho";
				oParam.SqlDbType = System.Data.SqlDbType.Char;
				oParam.Value = oSlip.RcvdAtHo? 'Y' : 'N' ; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pIS_LATE_RCVD";
				oParam.SqlDbType = System.Data.SqlDbType.Char;
				oParam.Value = oSlip.IsLate? 'Y' : 'N' ; 
				oComm.Parameters.Add(oParam); 
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRECEIVED_ON";
				oParam.SqlDbType = System.Data.SqlDbType.DateTime;
				oParam.Value = oSlip.ReceivedOn; 
				oComm.Parameters.Add(oParam); 				
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pEXECUTION_DATE";
				oParam.SqlDbType = System.Data.SqlDbType.DateTime;
				if(oSlip.ExecutionDate == System.DateTime.MinValue)
					oParam.Value = System.DBNull.Value;
				else
					oParam.Value = oSlip.ExecutionDate; 
				oComm.Parameters.Add(oParam); 	

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRECEIVE_MODE";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 5;
				oParam.Value = oSlip.ReceiptMode; 
				oComm.Parameters.Add(oParam);
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pENTRY_BY";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				oParam.Value = oSlip.EntryBy; 
				oComm.Parameters.Add(oParam); 								
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pTIMESTAMP";
				oParam.SqlDbType = System.Data.SqlDbType.DateTime;				
				oParam.Value = System.DBNull.Value; 
				oComm.Parameters.Add(oParam);
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pCOMMAND";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 10;
				oParam.Value = "NEW"; 
				oComm.Parameters.Add(oParam);

				//@pTargetClientId
				// 28-08
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pTargetClientId";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				if(oSlip.TargetClientId.Trim() == "")
				{
					oParam.Value = System.DBNull.Value;
				}
				else
				{
					oParam.Value = oSlip.TargetClientId; 
				}
				oComm.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pSettlementNo";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				if(oSlip.SettlementNo.Trim() == "")
				{
					oParam.Value = System.DBNull.Value;
				}
				else
				{
					oParam.Value = oSlip.SettlementNo; 
				}
				oComm.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@SUPPRESSWARNINGS";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 1;
				if(oSlip.SuppressWarnings.Trim() == "")
				{
					oParam.Value = System.DBNull.Value;
				}
				else
				{
					oParam.Value = oSlip.SuppressWarnings; 
				}
				oComm.Parameters.Add(oParam);
				// End

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@No_Of_Annexure";
				oParam.SqlDbType = System.Data.SqlDbType.Int ;
				oParam.Value = oSlip.NoOfAnnexure; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRETVAL";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 5;
				oParam.Direction = System.Data.ParameterDirection.Output;  
				oComm.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@RET_WARNINGS";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 5;
				oParam.Direction = System.Data.ParameterDirection.Output;  
				oComm.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@RETMSG";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 225;
				oParam.Direction = System.Data.ParameterDirection.Output;  
				oComm.Parameters.Add(oParam);
				
//				oParam = new System.Data.SqlClient.SqlParameter();
//				oParam.ParameterName = "@No_Of_Annexure";
//				oParam.SqlDbType = System.Data.SqlDbType.Int ;
//				oParam.Value = oSlip.NoOfAnnexure; 
//				oComm.Parameters.Add(oParam); 

				oComm.Connection = this.mConnNsdl; 
				System.Data.SqlClient.SqlDataAdapter oDa = new System.Data.SqlClient.SqlDataAdapter();  
				oDa.SelectCommand = oComm;
				oDa.Fill(oTblForError);	
				string sOutParam = (string)oComm.Parameters["@pRETVAL"].Value; 
				sOutWarning = (string)oComm.Parameters["@RET_WARNINGS"].Value;
				if(oComm.Parameters["@RETMSG"].Value !=System.DBNull.Value)
				{
					sRetMsg = (string)oComm.Parameters["@RETMSG"].Value;
				}
				if(sOutParam == "FALSE")
				{
					retVal = false;
				}
				else 
				{			
					retVal = true;
					if(sOutWarning.Trim().ToUpper() == "FALSE")
					{
						oTblForError = null;
					}
				}
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				oTblForError = null;	
				retVal = false;
			}
			return retVal;
		}

		public bool MakeInstInwardEntry(eDPBOS.NSDL.cInwardSlip oSlip)
		{	
			/// <HISTORY>
			/// <DATE>30-aug-2003</DATE><BY>Arun Rajput</BY>
			/// <DESCRIPTION>
			/// 1. Method is override for handling errors returned from stored proc
			/// <DESCRIPTION>
			///  </HISTORY> 
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm = null;  
			try
			{
				oComm = new System.Data.SqlClient.SqlCommand();
				oComm.CommandText = "INSERT INTO INWARD_SLIPS " 
					+ "(SLIP_NO,INST_CODE,INST_COUNT,"					
					+ "IS_LATE_RCVD,RECEIVED_ON,RECEIVE_MODE,"
					+" ENTRY_BY)"
					+" VALUES (@SLIP_NO,@INST_CODE,@INST_COUNT,"					
					+ "@IS_LATE_RCVD,@RECEIVED_ON,@RECEIVE_MODE,"
					+" @ENTRY_BY)";
				System.Data.SqlClient.SqlParameter oParam;
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@SLIP_NO";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 20;
				oParam.Value = oSlip.SlipNo; 				
				oComm.Parameters.Add(oParam); 
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@INST_CODE";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 10;
				oParam.Value = oSlip.InstCode; 
				oComm.Parameters.Add(oParam); 
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@INST_COUNT";
				oParam.SqlDbType = System.Data.SqlDbType.Int ;
				oParam.Value = oSlip.InstCount; 
				oComm.Parameters.Add(oParam); 
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@IS_LATE_RCVD";
				oParam.SqlDbType = System.Data.SqlDbType.Char;
				oParam.Value = oSlip.IsLate? 'Y' : 'N' ; 
				oComm.Parameters.Add(oParam); 
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@RECEIVED_ON";
				oParam.SqlDbType = System.Data.SqlDbType.DateTime;
				oParam.Value = oSlip.ReceivedOn; 
				oComm.Parameters.Add(oParam); 				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@RECEIVE_MODE";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 5;
				oParam.Value = oSlip.ReceiptMode; 
				oComm.Parameters.Add(oParam);
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@ENTRY_BY";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				oParam.Value = oSlip.EntryBy; 
				oComm.Parameters.Add(oParam); 				
				oComm.Connection = this.mConnNsdl; 
				oComm.ExecuteNonQuery(); 	
				retVal = true;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				retVal = false;
			}
			return retVal;
		}
		
		public System.Data.DataView getLocInstDeadLineDetails(string LocationId)
		{
			//string sConnect="Data Source=winsoft2003;Initial Catalog=eDPBOS_NSDL;user id=sa;password=;";     
			SqlConnection oConnection = this.mConnNsdl;
			System.Data.DataTable  LocInstDeadLineTbl  = new System.Data.DataTable (); 			
			
			try
			{	
				SqlCommand sqlcom = new SqlCommand("getLocInstDeadLineDetails",oConnection);
				sqlcom.CommandType = CommandType.StoredProcedure;
				sqlcom.Parameters.Add(new SqlParameter("@Location_id",SqlDbType.VarChar,50));
				sqlcom.Parameters["@Location_id"].Value = LocationId ;
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(sqlcom);  							
				oDataAdap.Fill(LocInstDeadLineTbl);	
				System.Data.DataView DVLocInstDeadLineDetails = new System.Data.DataView(LocInstDeadLineTbl)  ; 						
				return(DVLocInstDeadLineDetails);			
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message; 										
				return(null);
			}
		}
		// Added by Jigar on 08-dec-05
		// Reason: to fetch data for INST_BlockCfg Form.
		
		public System.Data.DataSet getBlockInstDetails(string InstCode, string LocId, string BlockStatus, DateTime FromDate, DateTime ToDate,
			int CurrentPage,int PageSize,ref int TotalRecs)
		{
			try
			{	
				LocId = LocId.Replace("*","%");
				LocId = LocId.Replace("?","_"); 
				LocId = LocId.Replace("'","");  

				InstCode = InstCode.Replace("*","%");
				InstCode = InstCode.Replace("?","_"); 
				InstCode = InstCode.Replace("'","");  
				
				DataSet DSBlockInst= new DataSet();
				SqlConnection oConnect = this.mConnNsdl; 
				SqlCommand oCmdBlockInst = new SqlCommand("getBlockedInstruction",oConnect);								
				oCmdBlockInst.CommandType  = CommandType.StoredProcedure;   
			
				SqlConnection oConnection = this.DataConnectionNSDL ;
				//	SqlConnection oConnection = this.mConnNsdl; 
				oCmdBlockInst.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,10));
				oCmdBlockInst.Parameters["@InstCode"].Value = InstCode ;
				oCmdBlockInst.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,15));
				oCmdBlockInst.Parameters["@LocId"].Value = LocId ;
				oCmdBlockInst.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.DateTime));
				oCmdBlockInst.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.DateTime));
				oCmdBlockInst.Parameters.Add(new SqlParameter("@BlockStatus",SqlDbType.Char));
				oCmdBlockInst.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdBlockInst.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdBlockInst.Parameters.Add(outParameter);

				if (FromDate == System.DateTime.MinValue)
					oCmdBlockInst.Parameters["@FromDate"].Value = System.DBNull.Value; 
				else
					oCmdBlockInst.Parameters["@FromDate"].Value = FromDate;

				if (ToDate == System.DateTime.MinValue)
					oCmdBlockInst.Parameters["@ToDate"].Value = System.DBNull.Value; 
				else
					oCmdBlockInst.Parameters["@ToDate"].Value = ToDate;
				
				oCmdBlockInst.Parameters["@BlockStatus"].Value = BlockStatus;

				oCmdBlockInst.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdBlockInst.Parameters["@PageSize"].Value = PageSize;

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdBlockInst);			
				oDbAdptr.Fill(DSBlockInst,"INST_BLOCK_CFG");
				TotalRecs = (int) oCmdBlockInst.Parameters["@TotalRecs"].Value;
				return DSBlockInst;
			}
			catch(Exception ex)
			{
				this.mLastError= ex.Message;
				
				return null;
			}


		}
	
		public string blockInstruction(int BlockId,string LocationId,string InstCode,DateTime DateFrom,DateTime DateTo,string EntryBy,char OpMode,char AplAllDays,DateTime AutDateFrom,DateTime AutDateTo)
		{
			string	prcRetVal = "";
			string sWarnings="";
			DataTable ErrTbl =new DataTable();
			try
			{		
				SqlConnection oConnect = this.mConnNsdl; 

				SqlCommand oCmd = new SqlCommand("blockInstruction",oConnect);								
				oCmd.CommandType  = CommandType.StoredProcedure;   
				oCmd = Util.SetTimeOut(oCmd); 
				
				

				oCmd.Parameters.Add(new SqlParameter("@BlockId",SqlDbType.Int));
				
				oCmd.Parameters["@BlockId"].Value = BlockId ;
				
				oCmd.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,15));
				oCmd.Parameters["@LocId"].Value = LocationId ;
				oCmd.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,10));
				oCmd.Parameters["@InstCode"].Value = InstCode ;
				
				oCmd.Parameters.Add(new SqlParameter("@DateTimeFrom",SqlDbType.DateTime));
				oCmd.Parameters["@DateTimeFrom"].Value = DateFrom ;
				oCmd.Parameters.Add(new SqlParameter("@DateTimeTo",SqlDbType.DateTime));
				oCmd.Parameters["@DateTimeTo"].Value = DateTo ;

				oCmd.Parameters.Add(new SqlParameter("@AutDateTimeFrom",SqlDbType.DateTime));
				if(AutDateFrom!=DateTime.MinValue)
                    oCmd.Parameters["@AutDateTimeFrom"].Value = AutDateFrom ;
				else
					oCmd.Parameters["@AutDateTimeFrom"].Value = DBNull.Value ;

				oCmd.Parameters.Add(new SqlParameter("@AutDateTimeTo",SqlDbType.DateTime));
				if(AutDateTo!=DateTime.MinValue)
                    oCmd.Parameters["@AutDateTimeTo"].Value = AutDateTo ;
				else
					oCmd.Parameters["@AutDateTimeTo"].Value = DBNull.Value ;

				oCmd.Parameters.Add(new SqlParameter("@EntryBy",SqlDbType.VarChar,8));
				oCmd.Parameters["@EntryBy"].Value = EntryBy ;
				oCmd.Parameters.Add(new SqlParameter("@OpMode",SqlDbType.Char,1));
				oCmd.Parameters["@OpMode"].Value = OpMode ;
				oCmd.Parameters.Add(new SqlParameter("@ApplyAllDays",SqlDbType.Char,1));
				oCmd.Parameters["@ApplyAllDays"].Value = AplAllDays ;

				SqlParameter outParameter1 = new SqlParameter("@RetVal",SqlDbType.VarChar,10);
				outParameter1.Direction = ParameterDirection.Output ; 
				oCmd.Parameters.Add(outParameter1);

				SqlParameter outParameter2 = new SqlParameter("@RetWarning",SqlDbType.VarChar,100);
				outParameter2.Direction = ParameterDirection.Output ; 
				oCmd.Parameters.Add(outParameter2);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(ErrTbl);
				
				prcRetVal = oCmd.Parameters["@RetVal"].Value.ToString();				
				sWarnings = oCmd.Parameters["@RetWarning"].Value.ToString();

				if(prcRetVal.ToUpper() == "TRUE")
				{
					//return true;
					return sWarnings;
				}
				else
				{
					this.mLastError = "Unable to Save Record, Please Check Message Details ";
					//return false;
					return sWarnings;
				}			
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message; 										
				return sWarnings;
			}
		}

		//end
		public System.DateTime getLastLocInstDeadLineModifiedDate(string InstCode,string LocationId)
		{
			string dateQuery ="SELECT LAST_MODIFIED_ON FROM LOC_INST_CFG "+
				" WHERE INST_CODE= '"+ InstCode +"'" +
				" AND LOCATION_ID = '" + LocationId +"'";
			
			SqlCommand dateCommand = new SqlCommand();
			dateCommand.Connection = this.mConnNsdl;	
			dateCommand.CommandType = CommandType.Text;	
			dateCommand.CommandText = dateQuery;				
			DateTime retDate=(System.DateTime)dateCommand.ExecuteScalar();
			return retDate;
		
		}
		public bool isLocInstDeadLineExists(string InstCode,string LocationId)
		{
			string Query ="SELECT count(*) FROM LOC_INST_CFG "+
				" WHERE INST_CODE= '"+ InstCode +"'" +
				" AND LOCATION_ID = '" + LocationId +"'";
		
			try
			{
				SqlCommand dateCommand = new SqlCommand();
				dateCommand.Connection = this.mConnNsdl;	
				dateCommand.CommandType = CommandType.Text;	
				dateCommand.CommandText = Query;				
				int retval = (System.Int32)dateCommand.ExecuteScalar();
				if(retval > 0)
					return true;
				else
					return false;
			}
			catch(Exception Ex)
			{
				this.mLastError = Ex.Message;
				return false;
			}
		}
		
		public string getXmlDeadLineDetails(string LocationId)
		{
			string strXml="<DEADLINES>";
			SqlConnection oConnection = this.mConnNsdl;
			System.Data.DataTable  tblDeadLineDetails  = new System.Data.DataTable (); 			
			try
			{
				SqlCommand com = new SqlCommand("getLocInstDeadLineDetails",oConnection );
				com.CommandType = CommandType.StoredProcedure;
				com.Parameters.Add(new SqlParameter("@Location_id",SqlDbType.VarChar,20));
				com.Parameters["@Location_id"].Value = LocationId;
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(com);  							
				oDataAdap.Fill(tblDeadLineDetails);	
				for(int i = 0 ; i< tblDeadLineDetails.Rows.Count;i++)
				{
					DataRow oRow  = tblDeadLineDetails.Rows[i];
					string InstCode = oRow["INST_CODE"].ToString();
					string DeadLineDays =oRow["DEADLINE_DAYS"].ToString();
					string MinDeadLineDate = oRow["MinDeadLineDate"].ToString();
					string MaxDeadLineDate = oRow["MaxDeadLineDate"].ToString();
					strXml+="<DEADLINE InstCode='"+InstCode +"' DeadLineDays='"+DeadLineDays ;
					strXml+= "' MinDeadLineDate='"+ MinDeadLineDate;
					strXml+= "' MaxDeadLineDate='"+ MaxDeadLineDate +"' />";
				}
				strXml+="</DEADLINES>";
				return(strXml);			
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}
		
		public bool UpdateLeadTimeDetails(string InstCode,DateTime LeadHrs,DateTime LeadMins,DateTime LateTime,string UserId)
		{		
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();

				string QueryStr =	"UPDATE INST_CODE_MST SET" + 
					" LATE_INST_TIME='"+LateTime+"',"+
					" NORMAL_DEADLINE_TIME='"+LeadHrs+"',"+
					" SPECIAL_DEADLINE_TIME='"+LeadMins +"' "+
					" WHERE INST_CODE= '"+ InstCode +"'" ;
				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				
				try	
				{		
					myCommand.ExecuteNonQuery();	
					this.mLastError="Records Updated Successfully";
					return true;
				}
				catch(Exception err)
				{
					this.mLastError = err.Message ;		
					return false;
				}
				
									
			}
			catch(Exception err)
			{
				this.mLastError = err.Message ;		
				return false;
			}
			
			return true;
		}

		public bool ChangeAllLeadTimeDetails(
			string LateTime,string DeadLineTime,string SpecialTime,
			string ExcludeInterDP,string opID,string ChangedValue)
		{		
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();

				
				string QueryStr ="";
				QueryStr="UPDATE INST_CODE_MST SET "
						+ " LATE_INST_TIME=  "
						+ " case when @LateTime='Y' "
						+ " THEN  "
						+ " DATEADD(mi,@ChangedValue,LATE_INST_TIME) "
						+ " ELSE "
						+ " LATE_INST_TIME "
						+ " END, "
						+ " NORMAL_DEADLINE_TIME= "
						+ " case when @DeadLineTime='Y' "
						+ " THEN "
						+ " DATEADD(mi,@ChangedValue,NORMAL_DEADLINE_TIME) "
						+ " ELSE "
						+ " NORMAL_DEADLINE_TIME "
						+ " END, "
						+ " SPECIAL_DEADLINE_TIME= "
						+ " case when @SpecialTime='Y' "
						+ " THEN "
						+ " DATEADD(mi,@ChangedValue,SPECIAL_DEADLINE_TIME) "
						+ " ELSE "
						+ " SPECIAL_DEADLINE_TIME "
						+ " END ";

				if(ExcludeInterDP.ToUpper()=="Y")
				{
						QueryStr += " where inst_code not in('D','I','Q')";
				}
				
				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				

				myCommand.Parameters.Add(new SqlParameter("@ChangedValue",SqlDbType.Int));
				myCommand.Parameters.Add(new SqlParameter("@LateTime",SqlDbType.VarChar));
				myCommand.Parameters.Add(new SqlParameter("@DeadLineTime",SqlDbType.VarChar));
				myCommand.Parameters.Add(new SqlParameter("@SpecialTime",SqlDbType.VarChar));

				myCommand.Parameters["@LateTime"].Value = LateTime;
				myCommand.Parameters["@DeadLineTime"].Value = DeadLineTime;
				myCommand.Parameters["@SpecialTime"].Value = SpecialTime;
				int ChangeTimeByMinutes = 0;
				ChangeTimeByMinutes = System.Int32.Parse(ChangedValue);
				if(opID.ToUpper() !="I") //decrement
				{ 
					ChangeTimeByMinutes = ChangeTimeByMinutes * -1;
				}
                 myCommand.Parameters["@ChangedValue"].Value = ChangeTimeByMinutes;


				try	
				{		
					myCommand.ExecuteNonQuery();	
					this.mLastError="Records Updated Successfully";
					return true;
				}
				catch(Exception err)
				{
					this.mLastError = err.Message ;		
					return false;
				}
				
									
			}
			catch(Exception err)
			{
				this.mLastError = err.Message ;		
				return false;
			}
			
			return true;
		}

		public bool UpdateLocInstDeadLineDaysDetails(string InstCode,int DeadLineDays,string LastModBy,string LocationId)
		{		
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();

				string QueryStr =	"UPDATE LOC_INST_CFG SET" + 
					" DEADLINE_DAYS=" +DeadLineDays +","+				
					" LAST_MODIFIED_BY='"+LastModBy+"',"+
					" LAST_MODIFIED_ON=GETDATE()"+


					" WHERE INST_CODE= '"+ InstCode +"'" +
					" AND LOCATION_ID = '" + LocationId +"'";
				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				
				try	
				{		
					myCommand.ExecuteNonQuery();	
					this.mLastError="Records Updated Successfully";
					return true;
				}
				catch(Exception err)
				{
					this.mLastError = err.Message ;		
					return false;
				}
				
									
			}
			catch(Exception err)
			{
				this.mLastError = err.Message ;		
				return false;
			}
			
			return true;
			
		}

		public bool UpdateLocInstConfigDetails(string InstCode,int DeadLineDays,int MaxDays,int LeadTimeHrs,int LeadTimeMins,string LastModBy,string LocationId)
		{		
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();

				string QueryStr =	"UPDATE LOC_INST_CFG SET" + 
					" DEADLINE_DAYS=" +DeadLineDays +","+				
					" MAX_EXE_DAYS =" + MaxDays +","+				
					" LEAD_TIME_ENTRY =" + LeadTimeHrs +","+				
					" LEAD_TIME_AUTHO ="+ LeadTimeMins +","+				
					" LAST_MODIFIED_BY='"+LastModBy+"',"+
					" LAST_MODIFIED_ON=GETDATE()"+
					" WHERE INST_CODE= '"+ InstCode +"'" +
					" AND LOCATION_ID = '" + LocationId +"'";
				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				
				try	
				{		
					myCommand.ExecuteNonQuery();	
					this.mLastError="Records Updated Successfully";
					return true;
				}
				catch(Exception err)
				{
					this.mLastError = err.Message ;		
					return false;
				}
				
									
			}
			catch(Exception err)
			{
				this.mLastError = err.Message ;		
				return false;
			}
			
			return true;
		}

		public bool SaveLocInstConfigDetails(string InstCode,int DeadLineDays,int MaxDays,int LeadTimeHrs,int LeadTimeMins,string LastModBy,string LocationId)
		{		
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();

				string QueryStr ="insert into LOC_INST_CFG(INST_CODE,DEADLINE_DAYS,MAX_EXE_DAYS,LEAD_TIME_ENTRY,LEAD_TIME_AUTHO,LAST_MODIFIED_BY,LAST_MODIFIED_ON,LOCATION_ID) "+
					" values(@InstCode,@DeadLineDays,@MaxDays,@LeadTimeHrs,@LeadTimeMins,@LastModBy,@LastModOn,@LocationId) ";
				 
				myCommand.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,20));
				myCommand.Parameters.Add(new SqlParameter("@DeadLineDays",SqlDbType.Int));
				myCommand.Parameters.Add(new SqlParameter("@MaxDays",SqlDbType.Int));
				myCommand.Parameters.Add(new SqlParameter("@LeadTimeHrs",SqlDbType.Int));
				myCommand.Parameters.Add(new SqlParameter("@LeadTimeMins",SqlDbType.Int));
				myCommand.Parameters.Add(new SqlParameter("@LastModBy",SqlDbType.VarChar,8));
				myCommand.Parameters.Add(new SqlParameter("@LastModOn",SqlDbType.DateTime));
				myCommand.Parameters.Add(new SqlParameter("@LocationId",SqlDbType.VarChar,50));

		
				myCommand.Parameters["@InstCode"].Value = InstCode;
				myCommand.Parameters["@DeadLineDays"].Value = DeadLineDays;
				myCommand.Parameters["@MaxDays"].Value = MaxDays;
				myCommand.Parameters["@LeadTimeHrs"].Value = LeadTimeHrs;
				myCommand.Parameters["@LeadTimeMins"].Value = LeadTimeMins;
				myCommand.Parameters["@LastModBy"].Value = LastModBy;
				myCommand.Parameters["@LastModOn"].Value = System.DateTime.Now;
				myCommand.Parameters["@LocationId"].Value = LocationId;

				

				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				
				try	
				{		
					myCommand.ExecuteNonQuery();	
					this.mLastError="Records Saved Successfully";
					return true;
				}
				catch(Exception err)
				{
					
					this.mLastError = err.Message ;		
					return false;
				}
				
									
			}
			catch(Exception err)
			{
				this.mLastError = err.Message ;		
				return false;
			}
			
			return true;
		}
		//added by jigar on 20-02-2005
		
		//Reason: to get Scanned Slip image along with other details from database.

		public eDPBOS.NSDL.ScannedSlipDetails GetScannedSlip(string sInstCode, string sSlipSeries, string sSlipNo)
		{
			
			System.Data.SqlClient.SqlDataReader oReader = null ;
			try
			{
				ScannedSlipDetails oScanSlip = new ScannedSlipDetails(); 
				SqlConnection oConn = this.mConnNsdl; //.ConnCdsl
				SqlCommand oCommand = new SqlCommand();
				oCommand.Connection = oConn;
				long SlipNo=0;
				SlipNo = System.Int64.Parse(sSlipNo.ToString());
				
				oCommand.CommandText = "SELECT INST_CODE,SLIP_SERIES,SLIP_NO,SLIP_IMAGE FROM NSDL_SCANNED_SLIPS WHERE INST_CODE=@INST_CODE AND SLIP_SERIES=@SLIP_SERIES AND SLIP_NO=@SLIP_NO";
						
				oCommand.Parameters.Add(new SqlParameter("@INST_CODE",SqlDbType.VarChar,2));
				oCommand.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCommand.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.Decimal));
				//below line was commented
				//oCommand.Parameters.Add(new SqlParameter("@SLIP_IMAGE",SqlDbType.Image));
				
				oCommand.Parameters["@INST_CODE"].Value = sInstCode;
				oCommand.Parameters["@SLIP_SERIES"].Value = sSlipSeries;
				oCommand.Parameters["@SLIP_NO"].Value = SlipNo;
				//oCommand.Parameters["@INST_CODE"].Value = sInstCode;

				oReader = oCommand.ExecuteReader(); 

				if(oReader.Read())
				{
					
					oScanSlip.InstCode= oReader["INST_CODE"].ToString();
					oScanSlip.SlipSeries=oReader["SLIP_SERIES"].ToString() ;
					oScanSlip.SlipNo =oReader["SLIP_NO"].ToString() ;
					oScanSlip.SlipBytes=(byte[])oReader["SLIP_IMAGE"];
					//oScanSlip.Remarks = oReader["REMARKS"].ToString();
				}
				else
				{
					oScanSlip=null;
				}
				
				oReader.Close();
				return oScanSlip;
			}
			catch(Exception ex)
			{
				if(oReader != null)
					oReader.Close();
				Trace.Write(ex.StackTrace);
				this.mLastError = "Failed to retrieve Signature details";
				return null;
			}
		
		}
		public bool SaveLocInstDeadLineDaysDetails(string InstCode,int DeadLineDays,string LastModBy,string LocationId)
		{		
			
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();

				string QueryStr ="insert into LOC_INST_CFG(INST_CODE,DEADLINE_DAYS,LAST_MODIFIED_BY,LAST_MODIFIED_ON,LOCATION_ID) "+
					" values(@InstCode,@DeadLineDays,@LastModBy,@LastModOn,@LocationId) ";
				 
				myCommand.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,20));
				myCommand.Parameters.Add(new SqlParameter("@DeadLineDays",SqlDbType.Int));
				myCommand.Parameters.Add(new SqlParameter("@LastModBy",SqlDbType.VarChar,8));
				myCommand.Parameters.Add(new SqlParameter("@LastModOn",SqlDbType.DateTime));
				myCommand.Parameters.Add(new SqlParameter("@LocationId",SqlDbType.VarChar,50));



		
				myCommand.Parameters["@InstCode"].Value = InstCode;
				myCommand.Parameters["@DeadLineDays"].Value = DeadLineDays;
				myCommand.Parameters["@LastModBy"].Value = LastModBy;
				myCommand.Parameters["@LastModOn"].Value = System.DateTime.Now;
				myCommand.Parameters["@LocationId"].Value = LocationId;
				

				

				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				
				try	
				{		
					myCommand.ExecuteNonQuery();	
					this.mLastError="Records Saved Successfully";
					return true;
				}
				catch(Exception err)
				{
					
					this.mLastError = err.Message ;		
					return false;
				}
				
									
			}
			catch(Exception err)
			{
				this.mLastError = err.Message ;		
				return false;
			}
			
			return true;
			
		}


		//		public bool UpdateLocInstDeadLineDaysDetails(string InstCode,int DeadLineDays,string LastModBy,string LocationId,string LeadTimeHrs, int LeadTimeMins)
		//		{		
		//			try
		//			{	
		//				SqlConnection oConnection = this.mConnNsdl;
		//				SqlCommand myCommand = new SqlCommand();
		//
		//				string QueryStr =	"UPDATE LOC_INST_CFG SET" + 
		//					" DEADLINE_DAYS=" +DeadLineDays +","+				
		//					" LAST_MODIFIED_BY='"+LastModBy+"',"+
		//					" LAST_MODIFIED_ON=GETDATE()"+","+
		//					" LEAD_TIME_ENTRY="+LeadTimeHrs +","+
		//					" LEAD_TIME_AUTHO="+LeadTimeMins+" "+  
		//					" WHERE INST_CODE= '"+ InstCode +"'" +
		//					" AND LOCATION_ID = '" + LocationId +"'";
		//				myCommand.Connection = oConnection;	
		//				myCommand.CommandType = CommandType.Text;	
		//				myCommand.CommandText = QueryStr;				
		//				try	
		//				{		
		//					myCommand.ExecuteNonQuery();	
		//					this.mLastError="Records Updated Successfully";
		//					return true;
		//				}
		//				catch(Exception err)
		//				{
		//					this.mLastError = err.Message ;		
		//					return false;
		//				}
		//				
		//									
		//			}
		//			catch(Exception err)
		//			{
		//				this.mLastError = err.Message ;		
		//				return false;
		//			}
		//			
		//			return true;
		//			
		//		}
		//
		//		public bool SaveLocInstDeadLineDaysDetails(string InstCode,int DeadLineDays,string LastModBy,string LocationId,string LeadTimeHrs, int LeadTimeMins )
		//		{		
		//			
		//			try
		//			{	
		//				SqlConnection oConnection = this.mConnNsdl;
		//				SqlCommand myCommand = new SqlCommand();
		//
		//				string QueryStr ="insert into LOC_INST_CFG(INST_CODE,DEADLINE_DAYS,LAST_MODIFIED_BY,LAST_MODIFIED_ON,LOCATION_ID,LEAD_TIME_ENTRY,LEAD_TIME_AUTHO) "+
		//					" values(@InstCode,@DeadLineDays,@LastModBy,@LastModOn,@LocationId,@LeadTimeHrs,@LeadTimeMins) ";
		//				 
		//				myCommand.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,20));
		//				myCommand.Parameters.Add(new SqlParameter("@DeadLineDays",SqlDbType.Int));
		//				myCommand.Parameters.Add(new SqlParameter("@LastModBy",SqlDbType.VarChar,8));
		//				myCommand.Parameters.Add(new SqlParameter("@LastModOn",SqlDbType.DateTime));
		//				myCommand.Parameters.Add(new SqlParameter("@LocationId",SqlDbType.VarChar,50));
		//				myCommand.Parameters.Add(new SqlParameter("@LeadTimeHrs",SqlDbType.Int));
		//				myCommand.Parameters.Add(new SqlParameter("@LeadTimeMins",SqlDbType.Int));
		//
		//		
		//				myCommand.Parameters["@InstCode"].Value = InstCode;
		//				myCommand.Parameters["@DeadLineDays"].Value = DeadLineDays;
		//				myCommand.Parameters["@LastModBy"].Value = LastModBy;
		//				myCommand.Parameters["@LastModOn"].Value = System.DateTime.Now;
		//				myCommand.Parameters["@LocationId"].Value = LocationId;
		//				myCommand.Parameters["@LeadTimeHrs"].Value = LeadTimeHrs;
		//				myCommand.Parameters["@LeadTimeMins"].Value = LeadTimeMins;
		//				
		//
		//				myCommand.Connection = oConnection;	
		//				myCommand.CommandType = CommandType.Text;	
		//				myCommand.CommandText = QueryStr;				
		//				try	
		//				{		
		//					myCommand.ExecuteNonQuery();	
		//					this.mLastError="Records Saved Successfully";
		//					return true;
		//				}
		//				catch(Exception err)
		//				{
		//					
		//					this.mLastError = err.Message ;		
		//					return false;
		//				}
		//				
		//									
		//			}
		//			catch(Exception err)
		//			{
		//				this.mLastError = err.Message ;		
		//				return false;
		//			}
		//			
		//			return true;
		//			
		//		}
		//
		
		public System.Data.DataSet getLostSlipDetails(string InstCode,string SlipSeries,string FromSlip,string ToSlip,
			 string ClientId,string Remarks,string MarkedBy, 
			 DateTime MarkedOnFrom,DateTime MarkedOnTo,int Status, 
			 int CurrentPage,int PageSize,ref int TotalRecs)
		 {
			 try
			 {
				 SlipSeries = SlipSeries.Replace("*","%");
				 SlipSeries = SlipSeries.Replace("?","_");

				 if(SlipSeries.Length == 0) 
					 SlipSeries = "%";

				 ClientId = ClientId.Replace("*","%");
				 ClientId = ClientId.Replace("?","_");

				 Remarks = Remarks.Replace("*","%");
				 Remarks = Remarks.Replace("?","_");

				 MarkedBy = MarkedBy.Replace("*","%");
				 MarkedBy = MarkedBy.Replace("?","_");

				 DataSet DSLostSlips = new DataSet();
				 SqlConnection nwconnect = this.mConnNsdl;
				 SqlCommand oCmdLostSlips = new SqlCommand("getLostSlipsByPage",nwconnect);
				 oCmdLostSlips.CommandType =CommandType.StoredProcedure;

				 oCmdLostSlips.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,8));
				 oCmdLostSlips.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				 oCmdLostSlips.Parameters.Add(new SqlParameter("@FromSlip",SqlDbType.VarChar,20));
				 oCmdLostSlips.Parameters.Add(new SqlParameter("@ToSlip",SqlDbType.VarChar,20));
				
				

				 oCmdLostSlips.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.VarChar,8));
				 oCmdLostSlips.Parameters.Add(new SqlParameter("@MarkedBy",SqlDbType.VarChar,8));
				 oCmdLostSlips.Parameters.Add(new SqlParameter("@Remarks",SqlDbType.VarChar,40));
				 oCmdLostSlips.Parameters.Add(new SqlParameter("@MarkedOnFrom",SqlDbType.DateTime));
				 oCmdLostSlips.Parameters.Add(new SqlParameter("@MarkedOnTo",SqlDbType.DateTime));
		
				 oCmdLostSlips.Parameters.Add(new SqlParameter("@Status",SqlDbType.Int));
		
				 oCmdLostSlips.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				 oCmdLostSlips.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				 SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				 outParameter.Direction = ParameterDirection.Output; 
				 oCmdLostSlips.Parameters.Add(outParameter);
				
				 oCmdLostSlips.Parameters["@InstCode"].Value = InstCode;
				
				 oCmdLostSlips.Parameters["@SlipSeries"].Value = SlipSeries;

				 if(FromSlip.Length == 0)
					 oCmdLostSlips.Parameters["@FromSlip"].Value = System.DBNull.Value;
				 else
					 oCmdLostSlips.Parameters["@FromSlip"].Value = FromSlip;
				
				 if(ToSlip.Length == 0)
					 oCmdLostSlips.Parameters["@ToSlip"].Value = System.DBNull.Value;
				 else
					 oCmdLostSlips.Parameters["@ToSlip"].Value = ToSlip;
				
				 if(ClientId.Length == 0)
					 oCmdLostSlips.Parameters["@ClientId"].Value = System.DBNull.Value;
				 else
					 oCmdLostSlips.Parameters["@ClientId"].Value = ClientId;
				
				 if(MarkedBy.Length == 0)
					 oCmdLostSlips.Parameters["@MarkedBy"].Value = System.DBNull.Value;
				 else
					 oCmdLostSlips.Parameters["@MarkedBy"].Value = MarkedBy;
				
				 if(Remarks.Length == 0)
					 oCmdLostSlips.Parameters["@Remarks"].Value = System.DBNull.Value;
				 else
					 oCmdLostSlips.Parameters["@Remarks"].Value = Remarks;
			
				 if(MarkedOnFrom != System.DateTime.MinValue)
					 oCmdLostSlips.Parameters["@MarkedOnFrom"].Value = MarkedOnFrom;
				 else
					 oCmdLostSlips.Parameters["@MarkedOnFrom"].Value = System.DBNull.Value;

				 if(MarkedOnTo != System.DateTime.MinValue)
					 oCmdLostSlips.Parameters["@MarkedOnTo"].Value = MarkedOnTo;
				 else
					 oCmdLostSlips.Parameters["@MarkedOnTo"].Value = System.DBNull.Value;

				 oCmdLostSlips.Parameters["@Status"].Value = Status;

				 oCmdLostSlips.Parameters["@CurrentPage"].Value = CurrentPage;
				 oCmdLostSlips.Parameters["@PageSize"].Value = PageSize;
			
				 SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdLostSlips);			
				 oDbAdptr.Fill(DSLostSlips,"LOST_SLIPS");
				 TotalRecs = (int) oCmdLostSlips.Parameters["@TotalRecs"].Value;
				 return DSLostSlips;
			 }
			 catch(Exception ex)
			 {
				 this.mLastError = ex.Message;
				 return null;
			 }
		 }
		#region getFreezeLevel()
		//  getFreezeLevel() Retrieves Freeze Level Details from 
		//		Freeze_Level_Master table and return the fetched details as Dataset DSFreezeLevel

		public System.Data.DataSet getFreezeLevel()
		{
			DataSet DSFreezeLevel= new DataSet();
			String QueryString="";
			QueryString="select * from FREEZE_LEVEL_MASTER";
			try
			{	
				SqlConnection oConnection = this.DataConnectionNSDL ;
				//	SqlConnection oConnection = this.mConnNsdl; 
	
				SqlCommand oCmdFreezeLevel = new SqlCommand(QueryString,oConnection);
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdFreezeLevel);			
				oDbAdptr.Fill(DSFreezeLevel,"FREEZE_LEVEL_MASTER");
				return DSFreezeLevel;
			}
			catch(Exception ex)
			{
				this.mLastError= ex.Message;
				
				return null;
			}


		}
		#endregion

		#region getFreezeReason()
		//  getFreezeReason() Retrieves Freeze Reason Details from 
		//		Freeze_Reason_Master table and return the fetched details Dataset DSFreezeReason

		public System.Data.DataSet getFreezeReason()
		{
			DataSet DSFreezeReason= new DataSet();
			String QueryString="";
			QueryString="select * from Freeze_Reason_Master";
			try
			{	
				SqlConnection oConnection = this.DataConnectionNSDL ;
				//SqlConnection oConnection = this.mConnNsdl; 
	
				SqlCommand oCmdFreezeReason = new SqlCommand(QueryString,oConnection);
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdFreezeReason);			
				oDbAdptr.Fill(DSFreezeReason,"FREEZE_REASON_MASTER");
				return DSFreezeReason;
			}
			catch(Exception ex)
			{
				this.mLastError= ex.Message;
				return null;
			}


		}
		#endregion
		
		#region getFreezeInstruction
		public System.Data.DataSet getFreezeInstruction
			(string InstType,string FreezeLevel,string FreezeReason,
			string FromClientId,string ToClientId,string Isin,string Status,
			DateTime ExecDateFrom,DateTime ExecDateTo,DateTime EntryOnFrom,DateTime EntryOnTo,
			string sFromInstId, string sToInstId,string sFromInstructionNo,string sToInstructionNo,
			int CurrentPage,int PageSize,ref int totalRecords)
			//		public System.Data.DataSet getFreezeInstruction
			//			(char InstType,string FreezeLevel,string FreezeReason,
			//			string FromClientId,string ToClientId,string Isin,string Status,
			//			
			//			int CurrentPage,int PageSize,ref int totalRecords)
		{
			
			try 
			{
				FromClientId = FromClientId.Replace("*","%");
				FromClientId = FromClientId.Replace("?","_");
				FromClientId = FromClientId.Replace("'","");

				ToClientId = ToClientId.Replace("*","%");
				ToClientId = ToClientId.Replace("?","_");
				ToClientId = ToClientId.Replace("'","");

				Isin = Isin.Replace("*","%");
				Isin = Isin.Replace("?","_");
				Isin = Isin.Replace("'","");
				//added on 23-12		
				sFromInstId  = sFromInstId .Replace("*","%");
				sFromInstId  = sFromInstId .Replace("?","_");
				sFromInstId  = sFromInstId .Replace("'","");

				sToInstId  = sToInstId .Replace("*","%");
				sToInstId  = sToInstId .Replace("?","_");
				sToInstId  = sToInstId .Replace("'","");

				sFromInstructionNo  = sFromInstructionNo .Replace("*","%");
				sFromInstructionNo  = sFromInstructionNo .Replace("?","_");
				sFromInstructionNo  = sFromInstructionNo .Replace("'","");

				sToInstructionNo  = sToInstructionNo .Replace("*","%");
				sToInstructionNo  = sToInstructionNo .Replace("?","_");
				sToInstructionNo  = sToInstructionNo .Replace("'","");
				//end
				Status = Status.Replace("*","%");
				Status = Status.Replace("?","_");
				Status = Status.Replace("'","");
                

							
				DataSet DSFreezeInst = new DataSet();
				SqlConnection nwconnect = this.DataConnectionNSDL ;
				SqlCommand oCmdFreezeInst = new SqlCommand("SearchFreezeInstByPage",nwconnect);
				oCmdFreezeInst.CommandType =CommandType.StoredProcedure;

				oCmdFreezeInst.Parameters.Add(new SqlParameter("@InstType",SqlDbType.VarChar,3));
				oCmdFreezeInst.Parameters.Add(new SqlParameter("@FreezeLevel",SqlDbType.Int));
				oCmdFreezeInst.Parameters.Add(new SqlParameter("@FreezeReason",SqlDbType.Int));
				oCmdFreezeInst.Parameters.Add(new SqlParameter("@FromClientId",SqlDbType.Int));
				oCmdFreezeInst.Parameters.Add(new SqlParameter("@ToClientId",SqlDbType.Int));
				oCmdFreezeInst.Parameters.Add(new SqlParameter("@Isin",SqlDbType.VarChar,12));
				oCmdFreezeInst.Parameters.Add(new SqlParameter("@Status",SqlDbType.Int));
		
				oCmdFreezeInst.Parameters.Add(new SqlParameter("@FromEntryOnDate",SqlDbType.DateTime));
				oCmdFreezeInst.Parameters.Add(new SqlParameter("@ToEntryOnDate",SqlDbType.DateTime));

				oCmdFreezeInst.Parameters.Add(new SqlParameter("@FromExecDate",SqlDbType.DateTime));
				oCmdFreezeInst.Parameters.Add(new SqlParameter("@ToExecDate",SqlDbType.DateTime));
		
				
				//added on 23-12	
				oCmdFreezeInst.Parameters.Add(new SqlParameter("@FromInstId",SqlDbType.VarChar,14));
				oCmdFreezeInst.Parameters.Add(new SqlParameter("@ToInstId",SqlDbType.VarChar,14));
				oCmdFreezeInst.Parameters.Add(new SqlParameter("@FromInstructionNo",SqlDbType.BigInt));
				oCmdFreezeInst.Parameters.Add(new SqlParameter("@ToInstructionNo",SqlDbType.BigInt));
				//end

				oCmdFreezeInst.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdFreezeInst.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				oCmdFreezeInst.Parameters.Add(outParameter);
			
				oCmdFreezeInst.Parameters["@InstType"].Value = InstType;
				if(FreezeLevel.Trim()=="ALL")
				{
					oCmdFreezeInst.Parameters["@FreezeLevel"].Value = System.DBNull.Value;
				}
				else
				{
					oCmdFreezeInst.Parameters["@FreezeLevel"].Value = System.Int32.Parse(FreezeLevel);
				}
				if(FreezeReason=="ALL")
				{
					oCmdFreezeInst.Parameters["@FreezeReason"].Value = System.DBNull.Value;
				}
				else
				{
					oCmdFreezeInst.Parameters["@FreezeReason"].Value = System.Int32.Parse(FreezeReason);
				}
			
				if (EntryOnFrom == DateTime.MinValue)
					oCmdFreezeInst.Parameters["@FromEntryOnDate"].Value  = System.DBNull.Value;				
				else 
					oCmdFreezeInst.Parameters["@FromEntryOnDate"].Value  = EntryOnFrom;					

				if (EntryOnTo==DateTime.MinValue)
					oCmdFreezeInst.Parameters["@ToEntryOnDate"].Value  = System.DBNull.Value;
				else 
					oCmdFreezeInst.Parameters["@ToEntryOnDate"].Value  = EntryOnTo ;

				if (ExecDateFrom == DateTime.MinValue)
					oCmdFreezeInst.Parameters["@FromExecDate"].Value  = System.DBNull.Value;				
				else 
					oCmdFreezeInst.Parameters["@FromExecDate"].Value  = ExecDateFrom;					

				if (ExecDateTo==DateTime.MinValue)
					oCmdFreezeInst.Parameters["@ToExecDate"].Value  = System.DBNull.Value;
				else 
					oCmdFreezeInst.Parameters["@ToExecDate"].Value  = ExecDateTo ;

				if(Isin.ToUpper() =="ALL")
					oCmdFreezeInst.Parameters["@Isin"].Value = System.DBNull.Value;
				else
					oCmdFreezeInst.Parameters["@Isin"].Value = Isin;
				
				if(FromClientId.ToUpper() =="ALL")
					oCmdFreezeInst.Parameters["@FromClientId"].Value = System.DBNull.Value;
				else
					oCmdFreezeInst.Parameters["@FromClientId"].Value = System.Int32.Parse(FromClientId.ToString());
				
				if(ToClientId.ToUpper() =="ALL")
					oCmdFreezeInst.Parameters["@ToClientId"].Value = System.DBNull.Value;
				else
					oCmdFreezeInst.Parameters["@ToClientId"].Value = System.Int32.Parse(ToClientId.ToString());

				// added on 23/12
				if(sFromInstId.ToUpper() =="ALL")
					oCmdFreezeInst.Parameters["@FromInstId"].Value = System.DBNull.Value;
				else
					oCmdFreezeInst.Parameters["@FromInstId"].Value = sFromInstId.ToString();
				
				if(sToInstId.ToUpper() =="ALL")
					oCmdFreezeInst.Parameters["@ToInstId"].Value = System.DBNull.Value;
				else
					oCmdFreezeInst.Parameters["@ToInstId"].Value = sToInstId.ToString();

				if(sFromInstructionNo.ToUpper() =="ALL")
					oCmdFreezeInst.Parameters["@FromInstructionNo"].Value = System.DBNull.Value;
				else
					oCmdFreezeInst.Parameters["@FromInstructionNo"].Value = System.Int64.Parse(sFromInstructionNo.ToString());
				
				if(sToInstructionNo.ToUpper() =="ALL")
					oCmdFreezeInst.Parameters["@ToInstructionNo"].Value = System.DBNull.Value;
				else
					oCmdFreezeInst.Parameters["@ToInstructionNo"].Value = System.Int64.Parse(sToInstructionNo.ToString());
				//end
				if(Status.ToUpper() =="")
					oCmdFreezeInst.Parameters["@Status"].Value = System.DBNull.Value;
				else
					oCmdFreezeInst.Parameters["@Status"].Value = System.Int32.Parse(Status.ToString());

				
				oCmdFreezeInst.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdFreezeInst.Parameters["@PageSize"].Value = PageSize;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdFreezeInst);			
				oDbAdptr.Fill(DSFreezeInst,"FREEZE_INSTRUCTION");
				
				totalRecords = System.Int32.Parse(oCmdFreezeInst.Parameters["@TotalRecs"].Value.ToString());				
				
				return DSFreezeInst;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		#endregion
		public System.Data.DataSet getFreezeAccount
			(string InstType,string FreezeLevel,string FreezeReason,
			string FromClientId,string ToClientId,string Status,
			DateTime ExecDateFrom,DateTime ExecDateTo,DateTime EntryOnFrom,DateTime EntryOnTo,
			string sFromInstId, string sToInstId,string sFromInstructionNo,string sToInstructionNo,
			int CurrentPage,int PageSize,ref int totalRecords)
		
		{
			
			try 
			{
				FromClientId = FromClientId.Replace("*","%");
				FromClientId = FromClientId.Replace("?","_");
				FromClientId = FromClientId.Replace("'","");

				ToClientId = ToClientId.Replace("*","%");
				ToClientId = ToClientId.Replace("?","_");
				ToClientId = ToClientId.Replace("'","");

				//added on 23-12		
				sFromInstId  = sFromInstId .Replace("*","%");
				sFromInstId  = sFromInstId .Replace("?","_");
				sFromInstId  = sFromInstId .Replace("'","");

				sToInstId  = sToInstId .Replace("*","%");
				sToInstId  = sToInstId .Replace("?","_");
				sToInstId  = sToInstId .Replace("'","");

				sFromInstructionNo  = sFromInstructionNo .Replace("*","%");
				sFromInstructionNo  = sFromInstructionNo .Replace("?","_");
				sFromInstructionNo  = sFromInstructionNo .Replace("'","");

				sToInstructionNo  = sToInstructionNo .Replace("*","%");
				sToInstructionNo  = sToInstructionNo .Replace("?","_");
				sToInstructionNo  = sToInstructionNo .Replace("'","");
				//end
				Status = Status.Replace("*","%");
				Status = Status.Replace("?","_");
				Status = Status.Replace("'","");
                

							
				DataSet DSFreezeAcct = new DataSet();
				SqlConnection nwconnect = this.DataConnectionNSDL ;
				SqlCommand oCmdFreezeAcct = new SqlCommand("SearchFreezeAcctByPage",nwconnect);
				oCmdFreezeAcct.CommandType =CommandType.StoredProcedure;

				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@InstType",SqlDbType.VarChar,3));
				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@FreezeLevel",SqlDbType.Int));
				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@FreezeReason",SqlDbType.Int));
				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@FromClientId",SqlDbType.Int));
				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@ToClientId",SqlDbType.Int));
				
				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@Status",SqlDbType.Int));
		
				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@FromEntryOnDate",SqlDbType.DateTime));
				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@ToEntryOnDate",SqlDbType.DateTime));

				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@FromExecDate",SqlDbType.DateTime));
				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@ToExecDate",SqlDbType.DateTime));
		
				
				//added on 23-12	
				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@FromInstId",SqlDbType.VarChar,14));
				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@ToInstId",SqlDbType.VarChar,14));
				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@FromInstructionNo",SqlDbType.Int));
				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@ToInstructionNo",SqlDbType.Int));
				//end

				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdFreezeAcct.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				oCmdFreezeAcct.Parameters.Add(outParameter);
			
				oCmdFreezeAcct.Parameters["@InstType"].Value = InstType;
				if(FreezeLevel.Trim()=="ALL")
				{
					oCmdFreezeAcct.Parameters["@FreezeLevel"].Value = System.DBNull.Value;
				}
				else
				{
					oCmdFreezeAcct.Parameters["@FreezeLevel"].Value = System.Int32.Parse(FreezeLevel);
				}
				if(FreezeReason=="ALL")
				{
					oCmdFreezeAcct.Parameters["@FreezeReason"].Value = System.DBNull.Value;
				}
				else
				{
					oCmdFreezeAcct.Parameters["@FreezeReason"].Value = System.Int32.Parse(FreezeReason);
				}
			
				if (EntryOnFrom == DateTime.MinValue)
					oCmdFreezeAcct.Parameters["@FromEntryOnDate"].Value  = System.DBNull.Value;				
				else 
					oCmdFreezeAcct.Parameters["@FromEntryOnDate"].Value  = EntryOnFrom;					

				if (EntryOnTo==DateTime.MinValue)
					oCmdFreezeAcct.Parameters["@ToEntryOnDate"].Value  = System.DBNull.Value;
				else 
					oCmdFreezeAcct.Parameters["@ToEntryOnDate"].Value  = EntryOnTo ;

				if (ExecDateFrom == DateTime.MinValue)
					oCmdFreezeAcct.Parameters["@FromExecDate"].Value  = System.DBNull.Value;				
				else 
					oCmdFreezeAcct.Parameters["@FromExecDate"].Value  = ExecDateFrom;					

				if (ExecDateTo==DateTime.MinValue)
					oCmdFreezeAcct.Parameters["@ToExecDate"].Value  = System.DBNull.Value;
				else 
					oCmdFreezeAcct.Parameters["@ToExecDate"].Value  = ExecDateTo ;

				if(FromClientId.ToUpper() =="ALL")
					oCmdFreezeAcct.Parameters["@FromClientId"].Value = System.DBNull.Value;
				else
					oCmdFreezeAcct.Parameters["@FromClientId"].Value = System.Int32.Parse(FromClientId.ToString());
				
				if(ToClientId.ToUpper() =="ALL")
					oCmdFreezeAcct.Parameters["@ToClientId"].Value = System.DBNull.Value;
				else
					oCmdFreezeAcct.Parameters["@ToClientId"].Value = System.Int32.Parse(ToClientId.ToString());

				// added on 23/12
				if(sFromInstId.ToUpper() =="ALL")
					oCmdFreezeAcct.Parameters["@FromInstId"].Value = System.DBNull.Value;
				else
					oCmdFreezeAcct.Parameters["@FromInstId"].Value = sFromInstId.ToString();
				
				if(sToInstId.ToUpper() =="ALL")
					oCmdFreezeAcct.Parameters["@ToInstId"].Value = System.DBNull.Value;
				else
					oCmdFreezeAcct.Parameters["@ToInstId"].Value = sToInstId.ToString();

				if(sFromInstructionNo.ToUpper() =="ALL")
					oCmdFreezeAcct.Parameters["@FromInstructionNo"].Value = System.DBNull.Value;
				else
					oCmdFreezeAcct.Parameters["@FromInstructionNo"].Value = System.Int32.Parse(sFromInstructionNo.ToString());
				
				if(sToInstructionNo.ToUpper() =="ALL")
					oCmdFreezeAcct.Parameters["@ToInstructionNo"].Value = System.DBNull.Value;
				else
					oCmdFreezeAcct.Parameters["@ToInstructionNo"].Value = System.Int32.Parse(sToInstructionNo.ToString());
				//end
				if(Status.ToUpper() =="")
					oCmdFreezeAcct.Parameters["@Status"].Value = System.DBNull.Value;
				else
					oCmdFreezeAcct.Parameters["@Status"].Value = System.Int32.Parse(Status.ToString());

				
				oCmdFreezeAcct.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdFreezeAcct.Parameters["@PageSize"].Value = PageSize;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdFreezeAcct);			
				oDbAdptr.Fill(DSFreezeAcct,"FREEZE_INSTRUCTION");
				
				totalRecords = System.Int32.Parse(oCmdFreezeAcct.Parameters["@TotalRecs"].Value.ToString());				
				
				return DSFreezeAcct;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public System.Data.DataSet getInwardSlipDetails(string SlipSeries,string SlipNo,string InstCode,
			string ClientId,System.DateTime FromDate,System.DateTime ToDate,System.DateTime fromExeDate,
			System.DateTime toExeDate, string ViewMode,string ViewRcvdAtHo,string IsLate,string sLocId,int CurrentPage,ref int totalInstructions,
			ref int instructionPunched ,int PageSize,ref int totalRecords,string RecieveMode)
		{
			try
			{
				SlipSeries = SlipSeries.Replace("*","%");
				SlipSeries = SlipSeries.Replace("?","_");
				SlipSeries = SlipSeries.Replace("'","");
				
				SlipNo = SlipNo.Replace("*","%");
				SlipNo = SlipNo.Replace("?","_");
				SlipNo = SlipNo.Replace("'","");

				ClientId = ClientId.Replace("*","%");
				ClientId = ClientId.Replace("?","_");
				ClientId = ClientId.Replace("'","");				

				sLocId = sLocId.Replace("*","%");
				sLocId = sLocId.Replace("?","_");
				sLocId = sLocId.Replace("'","");
				
				DataSet DSInwardSlips = new DataSet();
				SqlConnection nwconnect = this.DataConnectionNSDL ;
				SqlCommand oCmdInwardSlips = new SqlCommand("getInwardSlipsByPage",nwconnect);
				oCmdInwardSlips.CommandType =CommandType.StoredProcedure;
                oCmdInwardSlips = Util.SetTimeOut(oCmdInwardSlips);

				oCmdInwardSlips.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@SlipNo",SqlDbType.VarChar,20));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,8));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.VarChar,8));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.DateTime));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.DateTime));
				
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@FromExeDate",SqlDbType.DateTime));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ToExeDate",SqlDbType.DateTime));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ViewMode",SqlDbType.VarChar,10));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ViewRcvdAtHo",SqlDbType.VarChar,15));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@IsLate",SqlDbType.VarChar,10));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,50));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@RecieveMode",SqlDbType.VarChar,5));
				//oCmdInwardSlips.Parameters.Add(new SqlParameter("@pRcvd_At_Ho",SqlDbType.VarChar,1));
				

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdInwardSlips.Parameters.Add(outParameter);
				

				//totalInstructions
				SqlParameter outParameter2 = new SqlParameter("@totalInstructions",SqlDbType.Int);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdInwardSlips.Parameters.Add(outParameter2);
				//instructionPunched
				SqlParameter outParameter3 = new SqlParameter("@instructionPunched",SqlDbType.Int);
				outParameter3.Direction = ParameterDirection.Output; 
				oCmdInwardSlips.Parameters.Add(outParameter3);			
				
				oCmdInwardSlips.Parameters["@SlipSeries"].Value = SlipSeries;
				oCmdInwardSlips.Parameters["@SlipNo"].Value = SlipNo;
				oCmdInwardSlips.Parameters["@InstCode"].Value = InstCode;
				if(ClientId.ToUpper() =="ALL")
					oCmdInwardSlips.Parameters["@ClientId"].Value = System.DBNull.Value;
				else
					oCmdInwardSlips.Parameters["@ClientId"].Value = ClientId.ToString();
				oCmdInwardSlips.Parameters["@FromDate"].Value = FromDate;
				oCmdInwardSlips.Parameters["@ToDate"].Value = ToDate;				
				
				if (fromExeDate == System.DateTime.MinValue)
					oCmdInwardSlips.Parameters["@FromExeDate"].Value = System.DBNull.Value ;  
				else 
					oCmdInwardSlips.Parameters["@FromExeDate"].Value = fromExeDate;

				if (toExeDate == System.DateTime.MinValue)
					oCmdInwardSlips.Parameters["@ToExeDate"].Value = System.DBNull.Value; 
				else
					oCmdInwardSlips.Parameters["@ToExeDate"].Value = toExeDate;

				oCmdInwardSlips.Parameters["@ViewMode"].Value = ViewMode;
				oCmdInwardSlips.Parameters["@ViewRcvdAtHo"].Value = ViewRcvdAtHo;
				
				oCmdInwardSlips.Parameters["@IsLate"].Value = IsLate;
				//				if(RcvdAtHo == "All")
				//					oCmdInwardSlips.Parameters["@pRcvd_At_Ho"].Value = DBNull.Value;
				//				else
				//					oCmdInwardSlips.Parameters["@pRcvd_At_Ho"].Value = RcvdAtHo;

				if(sLocId.Trim().Length==0)
					oCmdInwardSlips.Parameters["@LocId"].Value = System.DBNull.Value; 
				else
					oCmdInwardSlips.Parameters["@LocId"].Value = sLocId;

				oCmdInwardSlips.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdInwardSlips.Parameters["@PageSize"].Value = PageSize;
				if(RecieveMode.ToUpper() =="ALL" )
					oCmdInwardSlips.Parameters["@RecieveMode"].Value = System.DBNull.Value;
				else
					oCmdInwardSlips.Parameters["@RecieveMode"].Value = RecieveMode;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdInwardSlips);			
				oDbAdptr.Fill(DSInwardSlips,"INWARD_SLIPS");
				
				totalRecords = System.Int32.Parse(oCmdInwardSlips.Parameters["@TotalRecs"].Value.ToString());				
				totalInstructions = System.Int32.Parse(oCmdInwardSlips.Parameters["@totalInstructions"].Value.ToString());				
				instructionPunched= System.Int32.Parse(oCmdInwardSlips.Parameters["@instructionPunched"].Value.ToString());				
				return DSInwardSlips;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		public System.Data.DataSet getInstructionWarnings
			(string InstId,int CurrentPage,int PageSize,ref int totalRecords)

		{
			try
			{
				DataSet DSInstWarning = new DataSet();

				SqlConnection nwconnect = this.DataConnectionNSDL ;
				SqlCommand oCmdInstWarning = new SqlCommand("getInstructionWarningsByPage",nwconnect);
				oCmdInstWarning.CommandType =CommandType.StoredProcedure;

				oCmdInstWarning.Parameters.Add(new SqlParameter("@InstId",SqlDbType.VarChar,14));
				oCmdInstWarning.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdInstWarning.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdInstWarning.Parameters.Add(outParameter);
				
				
				oCmdInstWarning.Parameters["@InstId"].Value = InstId;
				
				oCmdInstWarning.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdInstWarning.Parameters["@PageSize"].Value = PageSize;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdInstWarning);			
				oDbAdptr.Fill(DSInstWarning,"INST_WARNINGS");
				
				totalRecords = System.Int32.Parse(oCmdInstWarning.Parameters["@TotalRecs"].Value.ToString());				
				return DSInstWarning;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		public System.Data.DataSet getInwardSlipDetails(string SlipSeries,string SlipNo,string InstCode,string ClientId,System.DateTime FromDate,System.DateTime ToDate,string sLocId,string ViewMode,string ViewRcvdAtHo,int CurrentPage,int PageSize,ref int totalRecords,string RecieveMode)
		{
			try
			{
				SlipSeries = SlipSeries.Replace("*","%");
				SlipSeries = SlipSeries.Replace("?","_");
				SlipSeries = SlipSeries.Replace("'","");
				
				SlipNo = SlipNo.Replace("*","%");
				SlipNo = SlipNo.Replace("?","_");
				SlipNo = SlipNo.Replace("'","");

				ClientId = ClientId.Replace("*","%");
				ClientId = ClientId.Replace("?","_");
				ClientId = ClientId.Replace("'","");
				
				sLocId = sLocId.Replace("*","%");
				sLocId = sLocId.Replace("?","_");
				sLocId = sLocId.Replace("'","");
				
				
				
				DataSet DSInwardSlips = new DataSet();
				SqlConnection nwconnect = this.mConnNsdl;//mConnNsdl;//this.mConnNsdlNsdl;
				SqlCommand oCmdInwardSlips = new SqlCommand("getInwardSlipsByPage",nwconnect);
				oCmdInwardSlips.CommandType =CommandType.StoredProcedure;
                oCmdInwardSlips = Util.SetTimeOut(oCmdInwardSlips);

				oCmdInwardSlips.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@SlipNo",SqlDbType.VarChar,20));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,8));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.VarChar,8));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.DateTime));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.DateTime));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,50));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ViewMode",SqlDbType.VarChar,10));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ViewRcvdAtHo",SqlDbType.VarChar,15));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@RecieveMode",SqlDbType.VarChar,5));

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdInwardSlips.Parameters.Add(outParameter);
				oCmdInwardSlips.Parameters["@SlipSeries"].Value = SlipSeries;
				oCmdInwardSlips.Parameters["@SlipNo"].Value = SlipNo;
				oCmdInwardSlips.Parameters["@InstCode"].Value = InstCode;
				if(ClientId.ToUpper() =="ALL")
					oCmdInwardSlips.Parameters["@ClientId"].Value = System.DBNull.Value;
				else
					oCmdInwardSlips.Parameters["@ClientId"].Value = ClientId.ToString();
				oCmdInwardSlips.Parameters["@FromDate"].Value = FromDate;
				oCmdInwardSlips.Parameters["@ToDate"].Value = ToDate;

				if(sLocId.Trim().Length != 0 )
					oCmdInwardSlips.Parameters["@LocId"].Value = sLocId;
				else
					oCmdInwardSlips.Parameters["@LocId"].Value = System.DBNull.Value; 

				oCmdInwardSlips.Parameters["@ViewMode"].Value = ViewMode;
				oCmdInwardSlips.Parameters["@ViewRcvdAtHo"].Value = ViewRcvdAtHo;
				oCmdInwardSlips.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdInwardSlips.Parameters["@PageSize"].Value = PageSize;

				if(RecieveMode.ToUpper() =="ALL" )
					oCmdInwardSlips.Parameters["@RecieveMode"].Value = System.DBNull.Value;
				else
					oCmdInwardSlips.Parameters["@RecieveMode"].Value = RecieveMode;
				

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdInwardSlips);			
				oDbAdptr.Fill(DSInwardSlips,"INWARD_SLIPS");
				
				totalRecords = System.Int32.Parse(oCmdInwardSlips.Parameters["@TotalRecs"].Value.ToString());
				return DSInwardSlips;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		public System.Data.DataSet getInwardSlipDetails(string SlipSeries,string SlipNo,string InstCode,string ClientId,System.DateTime FromDate,System.DateTime ToDate,string ViewMode,int CurrentPage,int PageSize,ref int totalRecords)
		{
			try
			{
				SlipSeries = SlipSeries.Replace("*","%");
				SlipSeries = SlipSeries.Replace("?","_");
				SlipSeries = SlipSeries.Replace("'","");
				
				SlipNo = SlipNo.Replace("*","%");
				SlipNo = SlipNo.Replace("?","_");
				SlipNo = SlipNo.Replace("'","");

				ClientId = ClientId.Replace("*","%");
				ClientId = ClientId.Replace("?","_");
				ClientId = ClientId.Replace("'","");

				
				
				
				DataSet DSInwardSlips = new DataSet();
				SqlConnection nwconnect = this.mConnNsdl;//mConnNsdl;//this.mConnNsdlNsdl;
				SqlCommand oCmdInwardSlips = new SqlCommand("getInwardSlipsByPage",nwconnect);
				oCmdInwardSlips.CommandType =CommandType.StoredProcedure;

				oCmdInwardSlips.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@SlipNo",SqlDbType.VarChar,20));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,8));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.VarChar,8));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.DateTime));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.DateTime));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,50));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ViewMode",SqlDbType.VarChar,10));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ViewRcvdAtHo",SqlDbType.VarChar,15));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdInwardSlips.Parameters.Add(outParameter);
				oCmdInwardSlips.Parameters["@SlipSeries"].Value = SlipSeries;
				oCmdInwardSlips.Parameters["@SlipNo"].Value = SlipNo;
				oCmdInwardSlips.Parameters["@InstCode"].Value = InstCode;
				if(ClientId.ToUpper() =="ALL")
					oCmdInwardSlips.Parameters["@ClientId"].Value = System.DBNull.Value;
				else
					oCmdInwardSlips.Parameters["@ClientId"].Value = ClientId.ToString();
				oCmdInwardSlips.Parameters["@FromDate"].Value = FromDate;
				oCmdInwardSlips.Parameters["@ToDate"].Value = ToDate;

				oCmdInwardSlips.Parameters["@LocId"].Value = System.DBNull.Value; 

				oCmdInwardSlips.Parameters["@ViewMode"].Value = ViewMode;
				oCmdInwardSlips.Parameters["@ViewRcvdAtHo"].Value = "All";

				oCmdInwardSlips.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdInwardSlips.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdInwardSlips);			
				oDbAdptr.Fill(DSInwardSlips,"INWARD_SLIPS");
				
				totalRecords = System.Int32.Parse(oCmdInwardSlips.Parameters["@TotalRecs"].Value.ToString());
				return DSInwardSlips;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		public System.Data.DataSet getInwardSlipDetails(string SlipSeries,string SlipNo,string InstCode,string ClientId,System.DateTime FromDate,System.DateTime ToDate,string sLocId,string ViewMode,string ViewRcvdAtHo,int CurrentPage,int PageSize,ref int totalRecords,string RecieveMode,string ScanStatus)
		{
			try
			{
				SlipSeries = SlipSeries.Replace("*","%");
				SlipSeries = SlipSeries.Replace("?","_");
				SlipSeries = SlipSeries.Replace("'","");
				
				SlipNo = SlipNo.Replace("*","%");
				SlipNo = SlipNo.Replace("?","_");
				SlipNo = SlipNo.Replace("'","");

				ClientId = ClientId.Replace("*","%");
				ClientId = ClientId.Replace("?","_");
				ClientId = ClientId.Replace("'","");
				
				sLocId = sLocId.Replace("*","%");
				sLocId = sLocId.Replace("?","_");
				sLocId = sLocId.Replace("'","");
				
				
				
				DataSet DSInwardSlips = new DataSet();
				SqlConnection nwconnect = this.mConnNsdl;//mConnNsdl;//this.mConnNsdlNsdl;
				SqlCommand oCmdInwardSlips = new SqlCommand("getInwardSlipsByPage",nwconnect);
				oCmdInwardSlips.CommandType =CommandType.StoredProcedure;

				oCmdInwardSlips.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@SlipNo",SqlDbType.VarChar,20));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,8));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.VarChar,8));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.DateTime));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.DateTime));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,50));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ViewMode",SqlDbType.VarChar,10));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@ViewRcvdAtHo",SqlDbType.VarChar,15));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				oCmdInwardSlips.Parameters.Add(new SqlParameter("@RecieveMode",SqlDbType.VarChar,5));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdInwardSlips.Parameters.Add(outParameter);
				oCmdInwardSlips.Parameters["@SlipSeries"].Value = SlipSeries;
				oCmdInwardSlips.Parameters["@SlipNo"].Value = SlipNo;
				oCmdInwardSlips.Parameters["@InstCode"].Value = InstCode;
				if(ClientId.ToUpper() =="ALL")
					oCmdInwardSlips.Parameters["@ClientId"].Value = System.DBNull.Value;
				else
					oCmdInwardSlips.Parameters["@ClientId"].Value = ClientId.ToString();
				oCmdInwardSlips.Parameters["@FromDate"].Value = FromDate;
				oCmdInwardSlips.Parameters["@ToDate"].Value = ToDate;

				if(sLocId.Trim().Length != 0 )
					oCmdInwardSlips.Parameters["@LocId"].Value = sLocId;
				else
					oCmdInwardSlips.Parameters["@LocId"].Value = System.DBNull.Value; 

				oCmdInwardSlips.Parameters["@ViewMode"].Value = ViewMode;
				oCmdInwardSlips.Parameters["@ViewRcvdAtHo"].Value = ViewRcvdAtHo;
				oCmdInwardSlips.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdInwardSlips.Parameters["@PageSize"].Value = PageSize;

				if(RecieveMode.ToUpper() =="ALL" )
					oCmdInwardSlips.Parameters["@RecieveMode"].Value = System.DBNull.Value;
				else
					oCmdInwardSlips.Parameters["@RecieveMode"].Value = RecieveMode;
				

				oCmdInwardSlips.Parameters.Add("@ScanStatus",SqlDbType.VarChar,3).Value = ScanStatus;

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdInwardSlips);			
				oDbAdptr.Fill(DSInwardSlips,"INWARD_SLIPS");
				
				totalRecords = System.Int32.Parse(oCmdInwardSlips.Parameters["@TotalRecs"].Value.ToString());
				return DSInwardSlips;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		public bool IsIsinPending(string pend_isin)
		{
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				
				oComm.CommandText = " SELECT COUNT(*) FROM MOST_PENDING_ISIN "+
					" WHERE ISIN=@isin ";
					
 
				oComm.Parameters.Add("@isin",SqlDbType.VarChar,12);
				oComm.Parameters["@isin"].Value=pend_isin;
				

				oComm.Connection = this.mConnNsdl ;	
				int i = Int32.Parse(oComm.ExecuteScalar().ToString());
				if(i>0)
					return true;
				else
					return false;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;   
				return false;
			}
		}
		public bool SetHardCopyRcvd(string InstCode,string SlipSeries,string SlipNo)
		{		
			bool HardCopyRcvd = false;
			this.mLastError = "";
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();
				string QueryStr =	"UPDATE INWARD_SLIPS SET" + 
					" HARD_COPY_RCVD='Y'," +				
					" HARD_COPY_RCVD_ON=getdate()" + 
					" WHERE SLIP_NO= '"+ SlipNo +"'" + 
					" and INST_CODE= '"+ InstCode +"'" +
					" and SLIP_SERIES= '"+ SlipSeries+"'"; 

				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				
				try	
				{		
					myCommand.ExecuteNonQuery();	
					HardCopyRcvd  = true;
					return true;
				}
				catch(Exception err)
				{
					
					this.mLastError = err.Message ;		
					HardCopyRcvd = false;
					return false;
				}
			}
			catch(Exception Ex)
			{
				this.mLastError = Ex.Message ;		
				HardCopyRcvd    = false;
				return false;
			}

		}
		//	public bool RcvdAtHo(string SlipNo,string InstCode,string SlipSeries)
		
		public bool SetRcvdAtHo(string InstCode,string SlipSeries,string SlipNo,string ReceivedMode)
		{		
			bool RcvdAtHo = false;
			this.mLastError = "";
			string QueryStr = "";
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();
				if(ReceivedMode == "2")
				{
					QueryStr =	" UPDATE INWARD_SLIPS SET  " + 
						" RCVD_AT_HO		 = 'Y',		   " +				
						" RCVD_AT_HO_ON		 = getdate(),  " + 
						" HARD_COPY_RCVD	 = 'Y',		   " +				
						" HARD_COPY_RCVD_ON  = getdate()   " + 
						" WHERE SLIP_NO		 = '"+ SlipNo +"'" + 
						" and INST_CODE		 = '"+ InstCode +"'" +
						" and SLIP_SERIES	 = '"+ SlipSeries+"'";
				}
				else
				{
					QueryStr =	" UPDATE INWARD_SLIPS SET" + 
						" RCVD_AT_HO='Y', " +				
						" RCVD_AT_HO_ON=getdate()" + 
						" WHERE SLIP_NO= '"+ SlipNo +"'" + 
						" and INST_CODE= '"+ InstCode +"'" +
						" and SLIP_SERIES= '"+ SlipSeries+"'"; 
				}
				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				
				try	
				{	
					
					myCommand.ExecuteNonQuery();	
					RcvdAtHo  = true;
					return true;
				
				}
				catch(Exception err)
				{
					this.mLastError = err.Message ;		
					RcvdAtHo = false;
					return false;
				
				}
			}
			catch(Exception Ex)
			{
				this.mLastError = Ex.Message ;		
				RcvdAtHo = false;
				return false;
			}

		}

		public System.Data.DataSet getDematDispatchRequests(
			int DRN,	string ISIN,int FromInstId,int ToInstId,
			int ClientId,string RegistrarCode,string LocationId,
			int BatchNo,
			DateTime FromDate, DateTime ToDate, 
			int CurrentPage,int PageSize,ref int TotalRecs)
		{
			try
			{
				DataSet DSDematDispatch = new DataSet();
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmdDematDispatch = new SqlCommand("getDematDispatchDetails",nwconnect);
				oCmdDematDispatch.CommandType =CommandType.StoredProcedure;

				oCmdDematDispatch.Parameters.Add(new SqlParameter("@DRN",SqlDbType.BigInt));
				oCmdDematDispatch.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar,12));
				oCmdDematDispatch.Parameters.Add(new SqlParameter("@RegistrarCode",SqlDbType.VarChar,8));
				oCmdDematDispatch.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int));
				oCmdDematDispatch.Parameters.Add(new SqlParameter("@FromInstId",SqlDbType.Int));
				oCmdDematDispatch.Parameters.Add(new SqlParameter("@ToInstId",SqlDbType.Int));
				oCmdDematDispatch.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.DateTime));
				oCmdDematDispatch.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.DateTime));
				oCmdDematDispatch.Parameters.Add(new SqlParameter("@LocationId",SqlDbType.VarChar,50));
				oCmdDematDispatch.Parameters.Add(new SqlParameter("@BatchNo",SqlDbType.Int));
				oCmdDematDispatch.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdDematDispatch.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdDematDispatch.Parameters.Add(outParameter);

				if(DRN != 0)
					oCmdDematDispatch.Parameters["@DRN"].Value = DRN;
				else
					oCmdDematDispatch.Parameters["@DRN"].Value = System.DBNull.Value;

				if(ISIN.Length != 0)
					oCmdDematDispatch.Parameters["@ISIN"].Value = ISIN ;
				else
					oCmdDematDispatch.Parameters["@ISIN"].Value = System.DBNull.Value;

				if(RegistrarCode.Length != 0)
					oCmdDematDispatch.Parameters["@RegistrarCode"].Value = RegistrarCode;
				else
					oCmdDematDispatch.Parameters["@RegistrarCode"].Value = System.DBNull.Value;

				if(ClientId != 0)
					oCmdDematDispatch.Parameters["@ClientId"].Value = ClientId ;
				else
					oCmdDematDispatch.Parameters["@ClientId"].Value = System.DBNull.Value;
	
				if(FromInstId != 0)
					oCmdDematDispatch.Parameters["@FromInstId"].Value = FromInstId;
				else
					oCmdDematDispatch.Parameters["@FromInstId"].Value = System.DBNull.Value;

				if(ToInstId != 0)
					oCmdDematDispatch.Parameters["@ToInstId"].Value = ToInstId;
				else
					oCmdDematDispatch.Parameters["@ToInstId"].Value = System.DBNull.Value;
				
				if(FromDate != System.DateTime.MinValue)
					oCmdDematDispatch.Parameters["@FromDate"].Value = FromDate;
				else
					oCmdDematDispatch.Parameters["@FromDate"].Value = System.DBNull.Value;

				if(ToDate != System.DateTime.MinValue)
					oCmdDematDispatch.Parameters["@ToDate"].Value = ToDate;
				else
					oCmdDematDispatch.Parameters["@ToDate"].Value = System.DBNull.Value;

				if(LocationId.Length != 0)
					oCmdDematDispatch.Parameters["@LocationId"].Value = LocationId;
				else
					oCmdDematDispatch.Parameters["@LocationId"].Value = System.DBNull.Value;
				if(BatchNo != 0)
					oCmdDematDispatch.Parameters["@BatchNo"].Value = BatchNo;
				else
					oCmdDematDispatch.Parameters["@BatchNo"].Value =  System.DBNull.Value;

				oCmdDematDispatch.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdDematDispatch.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdDematDispatch);			
				oDbAdptr.Fill(DSDematDispatch,"DEMAT_DISPATCH");
				TotalRecs = (int) oCmdDematDispatch.Parameters["@TotalRecs"].Value;
				return DSDematDispatch;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}


		public System.Data.DataSet getDematDispRequestAddress(string DRNValues)
		{
			try
			{
				DataSet DSDematDispatch = new DataSet();
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmdDematDispatch = new SqlCommand("getDematDispRequestAddress",nwconnect);
				oCmdDematDispatch.CommandType =CommandType.StoredProcedure;
				oCmdDematDispatch.Parameters.Add(new SqlParameter("@DrnValues",SqlDbType.VarChar,255));
				oCmdDematDispatch.Parameters["@DrnValues"].Value = DRNValues;
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdDematDispatch);			
				oDbAdptr.Fill(DSDematDispatch,"DEMAT_DISPATCH_REQ_ADDR");
				return DSDematDispatch;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public bool Dispatch_DematRequest(string IsinConsignmentValues)
		{
			try
			{
				DataSet DSDematDispatch = new DataSet();
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmdDematDispatch = new SqlCommand("Dispatch_DematRequest",nwconnect);
				oCmdDematDispatch.CommandType =CommandType.StoredProcedure;
				oCmdDematDispatch.Parameters.Add(new SqlParameter("@IsinConsignDrnValues",SqlDbType.VarChar,8000));
				oCmdDematDispatch.Parameters["@IsinConsignDrnValues"].Value = IsinConsignmentValues;
				oCmdDematDispatch.ExecuteNonQuery();
				
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return false;
			}
		}
		

		public bool UpdateInstInwardEntry(eDPBOS.NSDL.cInwardSlip oSlip,string oldSlipNo)
		{
			   
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm = null;  
			try
			{
				oComm = new System.Data.SqlClient.SqlCommand();
				oComm.CommandText = "UPDATE INWARD_SLIPS " 
					+ " SET INST_COUNT =@INST_COUNT,"
					+ " SLIP_NO = @SLIP_NO ,"
					+ " IS_LATE_RCVD = @IS_LATE_RCVD,"					
					+ " RECEIVED_ON = @RECEIVED_ON,"					
					+ " RECEIVE_MODE = @RECEIVE_MODE,"
					+ " LAST_MODIFIED_ON = getdate()" 
					+ " WHERE SLIP_NO = @oldSlipNo ";
					
				System.Data.SqlClient.SqlParameter oParam;
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@SLIP_NO";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 20;
				oParam.Value = oSlip.SlipNo; 				
				oComm.Parameters.Add(oParam); 
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@oldSlipNo";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 20;
				oParam.Value = oldSlipNo; 				
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@INST_COUNT";
				oParam.SqlDbType = System.Data.SqlDbType.Int ;
				oParam.Value = oSlip.InstCount; 
				oComm.Parameters.Add(oParam); 
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@IS_LATE_RCVD";
				oParam.SqlDbType = System.Data.SqlDbType.Char;
				oParam.Value = oSlip.IsLate? 'Y' : 'N' ; 
				oComm.Parameters.Add(oParam); 
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@RECEIVED_ON";
				oParam.SqlDbType = System.Data.SqlDbType.DateTime;
				oParam.Value = oSlip.ReceivedOn; 
				oComm.Parameters.Add(oParam); 				
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@RECEIVE_MODE";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 5;
				oParam.Value = oSlip.ReceiptMode; 
				oComm.Parameters.Add(oParam);
				
				oComm.Connection = this.mConnNsdl; 
				oComm.ExecuteNonQuery(); 	
				retVal = true;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				retVal = false;
			}
			return retVal;
		}
		public bool DeleteInwardSlipEntry(string InstCode, string SlipSeries,string SlipNo)
		{
			SqlCommand oComm = new SqlCommand(); 
			string QueryString = "DELETE INWARD_SLIPS WHERE INST_CODE = '" + InstCode +"' and SLIP_SERIES = '" + SlipSeries +"' and  SLIP_NO =" + SlipNo ;
			try
			{
				oComm.Connection = this.mConnNsdl;
				oComm.CommandType = CommandType.Text;	
				oComm.CommandText = QueryString;				
				oComm.ExecuteNonQuery();					  
				return (true);
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Delete Record " + ex.Message ;
				return(false) ;
			}
		}


		public System.Data.DataSet DSGetInstructionList(
			string entryBy,string instructionCode,string Status,
			string slipSeries,string slipNoFrm,string slipNoTo ,
			string instIdFrm,	string instIdTo, 
			string instNoFrm,	string instNoTo, 
			int FromClientId,int ToClientId,
			DateTime entryOnFrm ,DateTime entryOnTo,
			DateTime fromExecDate,DateTime toExecDate,
			int iDPMStatus,
			int currentPage , int pageSize, string sessionUser,
			ref int totalRecords,string sLocId,
			string sBranchCode,string sCCID, string sMarketType, string sSettlementNo,
			string InstSource,string Reason)		
		{			
			System.Data.DataTable  oDTClientAccounts  =  
				new System.Data.DataTable (); 
			string query 	= "";
			try  
			{					
				SqlCommand oCmd = new SqlCommand("getInstructions",this.mConnNsdl);
				oCmd.CommandType  = CommandType.StoredProcedure;            
				oCmd = Util.SetTimeOut(oCmd);

				if(entryBy.Trim() =="") {entryBy = "%";}
				if(instructionCode.Trim() =="") { instructionCode="%";}
				if(sLocId.Length == 0){sLocId="%"; }
				if(slipNoFrm.Trim()=="") { slipNoFrm="";}
				if(slipNoTo.Trim()=="") { slipNoTo="";}
				
				entryBy = entryBy.Replace("*","%");
				slipSeries = slipSeries.Replace("*","%");
				instructionCode = instructionCode.Replace("*","%") ; 

				sLocId = sLocId.Replace("?","_") ; 
				sLocId = sLocId.Replace("*","%") ; 

				entryBy = entryBy.Replace("?","_") ; 
				slipSeries = slipSeries.Replace("?","_");
				instructionCode = instructionCode.Replace("?","_") ; 

				 
				entryBy = entryBy.Replace("'","");
				slipSeries = slipSeries.Replace("'","");
				instructionCode = instructionCode.Replace("'","") ; 				


				oCmd.Parameters.Add(new SqlParameter("@entryBy",SqlDbType.VarChar ));
				oCmd.Parameters.Add(new SqlParameter("@instructionCode",SqlDbType.VarChar));	
				oCmd.Parameters.Add(new SqlParameter("@status",SqlDbType.VarChar));	
				oCmd.Parameters.Add(new SqlParameter("@slipSeries",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@slipNoFrm",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@slipNoTo",SqlDbType.VarChar));		
				oCmd.Parameters.Add(new SqlParameter("@instIdFrm",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@instIdTo",SqlDbType.VarChar));		
				oCmd.Parameters.Add(new SqlParameter("@instNoFrm",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@instNoTo",SqlDbType.VarChar));		
				oCmd.Parameters.Add(new SqlParameter("@clientIdFrom",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@clientIdTo",SqlDbType.Int));		
				oCmd.Parameters.Add(new SqlParameter("@entryOnFrm",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@entryOnTo",SqlDbType.DateTime));

				oCmd.Parameters.Add(new SqlParameter("@ExecDtFrm",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@ExecDtTo",SqlDbType.DateTime));

				oCmd.Parameters.Add(new SqlParameter("@DpmStatus",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));			
				oCmd.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int ));
				oCmd.Parameters.Add(new SqlParameter("@sessionUser",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,50));
				oCmd.Parameters.Add(new SqlParameter("@BranchCode",SqlDbType.VarChar,6));

				oCmd.Parameters.Add(new SqlParameter("@InstSource",SqlDbType.VarChar,15));
				oCmd.Parameters.Add(new SqlParameter("@Reason",SqlDbType.VarChar,10));

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);	
				
				oCmd.Parameters.Add(new SqlParameter("@cc_id",SqlDbType.VarChar,8));
				if(sCCID.Trim()=="0")
					oCmd.Parameters["@cc_id"].Value =System.DBNull.Value;
				else
					oCmd.Parameters["@cc_id"].Value  = sCCID.Trim();

				oCmd.Parameters.Add(new SqlParameter("@market_type",SqlDbType.VarChar,8));
				if(sMarketType.Trim()=="0")
					oCmd.Parameters["@market_type"].Value =System.DBNull.Value;
				else
					oCmd.Parameters["@market_type"].Value  = sMarketType.Trim();
				
				oCmd.Parameters.Add(new SqlParameter("@settlement_no",SqlDbType.VarChar,8));
				if(sSettlementNo.Trim().Length==0)
					oCmd.Parameters["@settlement_no"].Value =System.DBNull.Value;
				else
					oCmd.Parameters["@settlement_no"].Value  = sSettlementNo.Trim();


				oCmd.Parameters["@entryBy"].Value  = entryBy;
				oCmd.Parameters["@instructionCode"].Value  = instructionCode;
				oCmd.Parameters["@status"].Value =  Status ;	 
				oCmd.Parameters["@slipSeries"].Value = slipSeries;								
				oCmd.Parameters["@slipNoFrm"].Value = slipNoFrm;								
				oCmd.Parameters["@slipNoTo"].Value = slipNoTo;				
				oCmd.Parameters["@instIdFrm"].Value = instIdFrm;				
				oCmd.Parameters["@instIdTo"].Value = instIdTo;
				oCmd.Parameters["@instNoFrm"].Value = instNoFrm;				
				oCmd.Parameters["@instNoTo"].Value = instNoTo;
				oCmd.Parameters["@clientIdFrom"].Value = FromClientId;
				oCmd.Parameters["@clientIdTo"].Value = ToClientId;
				oCmd.Parameters["@status"].Value  = Status.ToString();
				oCmd.Parameters["@InstSource"].Value  = InstSource;
				oCmd.Parameters["@Reason"].Value  = Reason;
				
				if (entryOnFrm == DateTime.MinValue)
					oCmd.Parameters["@entryOnFrm"].Value  = System.DBNull.Value;				
				else 
					oCmd.Parameters["@entryOnFrm"].Value  = entryOnFrm;					

				if (entryOnTo==DateTime.MinValue)
					oCmd.Parameters["@entryOnTo"].Value  = System.DBNull.Value;
				else 
					oCmd.Parameters["@entryOnTo"].Value  = entryOnTo ;

				if (fromExecDate == DateTime.MinValue)
					oCmd.Parameters["@ExecDtFrm"].Value  = System.DBNull.Value;				
				else 
					oCmd.Parameters["@ExecDtFrm"].Value  = fromExecDate;					

				if (toExecDate==DateTime.MinValue)
					oCmd.Parameters["@ExecDtTo"].Value  = System.DBNull.Value;
				else 
					oCmd.Parameters["@ExecDtTo"].Value  = toExecDate ;

				if(iDPMStatus==-1)
					oCmd.Parameters["@DpmStatus"].Value  = System.DBNull.Value;
				else
					oCmd.Parameters["@DpmStatus"].Value  = iDPMStatus ;
				oCmd.Parameters["@currentPage"].Value  = currentPage;
				oCmd.Parameters["@pageSize"].Value  = pageSize;
				oCmd.Parameters["@sessionUser"].Value  = sessionUser;
				
				if(sLocId.Trim().Length > 0)
					oCmd.Parameters["@LocId"].Value  = sLocId;
				else
					oCmd.Parameters["@LocId"].Value  = System.DBNull.Value;

				if(sBranchCode.Trim().Length > 0)
					oCmd.Parameters["@BranchCode"].Value  = sBranchCode;
				else
					oCmd.Parameters["@BranchCode"].Value  = System.DBNull.Value;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);				
				DataSet  oDSInst = new DataSet();			
				string TimeString;
				TimeString = "Before Proc call : " + DateTime.Now.ToString() + "  After component call : ";
				oDbAdptr.Fill(oDSInst,"INSTRUCTIONS");
				totalRecords = System.Int32.Parse( oCmd.Parameters["@TotalRecs"].Value.ToString()) ;												
				TimeString += DateTime.Now.ToString() ;
				this.mLastError = TimeString; 
				return (oDSInst);		
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message + query ;
				return(null);
			}			
		
		
		
		}
		//added by jigar on 04-05-06
		//start
		public System.Data.DataSet ReleaseAllInstructions(
			string entryBy,string instructionCode,string Status,
			string slipSeries,string slipNoFrm,string slipNoTo ,
			string instIdFrm,	string instIdTo, 
			string instNoFrm,	string instNoTo, 
			int FromClientId,int ToClientId,
			DateTime entryOnFrm ,DateTime entryOnTo,
			DateTime fromExecDate,DateTime toExecDate,
			int iDPMStatus,
			int currentPage , int pageSize, string sessionUser,
			ref int totalRecords,string sLocId,string sBranchCode,
			string sCCID, string sMarketType, string sSettlementNo,
			string ReleaseAllFlag, string sInstructions ,ref string retWarning, ref string retMessage)		
		{			 
			DataTable ErrTbl =new DataTable();
			System.Data.DataSet dsReleaseInst = new DataSet();

	
			try  
			{					
				SqlCommand oCmd = new SqlCommand("ReleaseAllInstructions",this.mConnNsdl);
				oCmd.CommandType  = CommandType.StoredProcedure;            
				oCmd = Util.SetTimeOut(oCmd);

				if(entryBy.Trim() =="") {entryBy = "%";}
				if(instructionCode.Trim() =="") { instructionCode="%";}
				if(sLocId.Length == 0){sLocId="%"; }
				if(slipNoFrm.Trim()=="") { slipNoFrm="";}
				if(slipNoTo.Trim()=="") { slipNoTo="";}
				
				entryBy = entryBy.Replace("*","%");
				slipSeries = slipSeries.Replace("*","%");
				instructionCode = instructionCode.Replace("*","%") ; 

				sLocId = sLocId.Replace("?","_") ; 
				sLocId = sLocId.Replace("*","%") ; 

				entryBy = entryBy.Replace("?","_") ; 
				slipSeries = slipSeries.Replace("?","_");
				instructionCode = instructionCode.Replace("?","_") ; 

				 
				entryBy = entryBy.Replace("'","");
				slipSeries = slipSeries.Replace("'","");
				instructionCode = instructionCode.Replace("'","") ; 				


				oCmd.Parameters.Add(new SqlParameter("@entryBy",SqlDbType.VarChar ));
				oCmd.Parameters.Add(new SqlParameter("@instructionCode",SqlDbType.VarChar));	
				oCmd.Parameters.Add(new SqlParameter("@status",SqlDbType.VarChar));	
				oCmd.Parameters.Add(new SqlParameter("@slipSeries",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@slipNoFrm",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@slipNoTo",SqlDbType.VarChar));		
				oCmd.Parameters.Add(new SqlParameter("@instIdFrm",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@instIdTo",SqlDbType.VarChar));		
				oCmd.Parameters.Add(new SqlParameter("@instNoFrm",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@instNoTo",SqlDbType.VarChar));		
				oCmd.Parameters.Add(new SqlParameter("@clientIdFrom",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@clientIdTo",SqlDbType.Int));		
				oCmd.Parameters.Add(new SqlParameter("@entryOnFrm",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@entryOnTo",SqlDbType.DateTime));

				oCmd.Parameters.Add(new SqlParameter("@ExecDtFrm",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@ExecDtTo",SqlDbType.DateTime));

				oCmd.Parameters.Add(new SqlParameter("@DpmStatus",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));			
				oCmd.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int ));
				oCmd.Parameters.Add(new SqlParameter("@sessionUser",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,50));
				oCmd.Parameters.Add(new SqlParameter("@BranchCode",SqlDbType.VarChar,6));
//added by jigar
				oCmd.Parameters.Add(new SqlParameter("@ReleaseAllFlag",SqlDbType.VarChar,2));
				oCmd.Parameters["@ReleaseAllFlag"].Value  = ReleaseAllFlag.Trim();

				oCmd.Parameters.Add(new SqlParameter("@instructionId",SqlDbType.VarChar,8000));
				oCmd.Parameters["@instructionId"].Value  = sInstructions.Trim();

				SqlParameter outParameter1 = new SqlParameter("@RetWarning",SqlDbType.VarChar,6);					
				outParameter1.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter1);	
	
//end 
				//Added on 06-10
				SqlParameter outParameter2 = new SqlParameter("@RetMessage",SqlDbType.VarChar,50);					
				outParameter2.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter2);	
				//end 06-10
				

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);	
				
				oCmd.Parameters.Add(new SqlParameter("@cc_id",SqlDbType.VarChar,8));
				if(sCCID.Trim()=="0")
					oCmd.Parameters["@cc_id"].Value =System.DBNull.Value;
				else
					oCmd.Parameters["@cc_id"].Value  = sCCID.Trim();

				oCmd.Parameters.Add(new SqlParameter("@market_type",SqlDbType.VarChar,8));
				if(sMarketType.Trim()=="0")
					oCmd.Parameters["@market_type"].Value =System.DBNull.Value;
				else
					oCmd.Parameters["@market_type"].Value  = sMarketType.Trim();
				
				oCmd.Parameters.Add(new SqlParameter("@settlement_no",SqlDbType.VarChar,8));
				if(sSettlementNo.Trim().Length==0)
					oCmd.Parameters["@settlement_no"].Value =System.DBNull.Value;
				else
					oCmd.Parameters["@settlement_no"].Value  = sSettlementNo.Trim();


				oCmd.Parameters["@entryBy"].Value  = entryBy;
				oCmd.Parameters["@instructionCode"].Value  = instructionCode;
				oCmd.Parameters["@status"].Value =  Status ;	 
				oCmd.Parameters["@slipSeries"].Value = slipSeries;								
				oCmd.Parameters["@slipNoFrm"].Value = slipNoFrm;								
				oCmd.Parameters["@slipNoTo"].Value = slipNoTo;				
				oCmd.Parameters["@instIdFrm"].Value = instIdFrm;				
				oCmd.Parameters["@instIdTo"].Value = instIdTo;
				oCmd.Parameters["@instNoFrm"].Value = instNoFrm;				
				oCmd.Parameters["@instNoTo"].Value = instNoTo;
				oCmd.Parameters["@clientIdFrom"].Value = FromClientId;
				oCmd.Parameters["@clientIdTo"].Value = ToClientId;
				oCmd.Parameters["@status"].Value  = Status.ToString();
				
				if (entryOnFrm == DateTime.MinValue)
					oCmd.Parameters["@entryOnFrm"].Value  = System.DBNull.Value;				
				else 
					oCmd.Parameters["@entryOnFrm"].Value  = entryOnFrm;					

				if (entryOnTo==DateTime.MinValue)
					oCmd.Parameters["@entryOnTo"].Value  = System.DBNull.Value;
				else 
					oCmd.Parameters["@entryOnTo"].Value  = entryOnTo ;

				if (fromExecDate == DateTime.MinValue)
					oCmd.Parameters["@ExecDtFrm"].Value  = System.DBNull.Value;				
				else 
					oCmd.Parameters["@ExecDtFrm"].Value  = fromExecDate;					

				if (toExecDate==DateTime.MinValue)
					oCmd.Parameters["@ExecDtTo"].Value  = System.DBNull.Value;
				else 
					oCmd.Parameters["@ExecDtTo"].Value  = toExecDate ;

				if(iDPMStatus==-1)
					oCmd.Parameters["@DpmStatus"].Value  = System.DBNull.Value;
				else
					oCmd.Parameters["@DpmStatus"].Value  = iDPMStatus ;
				oCmd.Parameters["@currentPage"].Value  = currentPage;
				oCmd.Parameters["@pageSize"].Value  = pageSize;
				oCmd.Parameters["@sessionUser"].Value  = sessionUser;
				
				if(sLocId.Trim().Length > 0)
					oCmd.Parameters["@LocId"].Value  = sLocId;
				else
					oCmd.Parameters["@LocId"].Value  = System.DBNull.Value;

				if(sBranchCode.Trim().Length > 0)
					oCmd.Parameters["@BranchCode"].Value  = sBranchCode;
				else
					oCmd.Parameters["@BranchCode"].Value  = System.DBNull.Value;
				
				
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				//oDbAdptr.Fill(ErrTbl);
				oDbAdptr.Fill(dsReleaseInst,"RELEASE_ALL_INST");
				//ErrTable=ErrTbl;
				
				//06-10
				//string retMessage = "";
				retMessage =oCmd.Parameters["@RetMessage"].Value.ToString().Trim();
				//end
				retWarning =oCmd.Parameters["@RetWarning"].Value.ToString().Trim();
				int cnt=0;
				cnt = dsReleaseInst.Tables[0].Rows.Count;
				return dsReleaseInst;
				/*
				if(retWarning.ToUpper() == "TRUE")
				{
					//return true;
					return dsReleaseInst;
				}
				
				else
				{
					return null;
					//return false;
				}*/
						
				
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message + ex.StackTrace  ;
				
				//return false;
				return null;
			}			
		
		
		
		}
		//end
		public System.Data.DataSet ReleaseInst(
			string instructionCode,string sessionUser,			
			string ReleaseAllFlag, string sInstructions ,ref string retWarning, ref string retMessage)		
		{			 
			DataTable ErrTbl =new DataTable();
			System.Data.DataSet dsReleaseInst = new DataSet();

	
			try  
			{					
				SqlCommand oCmd = new SqlCommand("ReleaseAllInstructions",this.mConnNsdl);
				oCmd.CommandType  = CommandType.StoredProcedure;            
				oCmd = Util.SetTimeOut(oCmd);

				
				
				oCmd.Parameters.Add(new SqlParameter("@entryBy",SqlDbType.VarChar ));
				oCmd.Parameters.Add(new SqlParameter("@instructionCode",SqlDbType.VarChar));	
				oCmd.Parameters.Add(new SqlParameter("@status",SqlDbType.VarChar));	
				oCmd.Parameters.Add(new SqlParameter("@slipSeries",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@slipNoFrm",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@slipNoTo",SqlDbType.VarChar));		
				oCmd.Parameters.Add(new SqlParameter("@instIdFrm",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@instIdTo",SqlDbType.VarChar));		
				oCmd.Parameters.Add(new SqlParameter("@instNoFrm",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@instNoTo",SqlDbType.VarChar));		
				oCmd.Parameters.Add(new SqlParameter("@clientIdFrom",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@clientIdTo",SqlDbType.Int));		
				oCmd.Parameters.Add(new SqlParameter("@entryOnFrm",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@entryOnTo",SqlDbType.DateTime));

				oCmd.Parameters.Add(new SqlParameter("@ExecDtFrm",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@ExecDtTo",SqlDbType.DateTime));

				oCmd.Parameters.Add(new SqlParameter("@DpmStatus",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));			
				oCmd.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int ));
				oCmd.Parameters.Add(new SqlParameter("@sessionUser",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,50));
				oCmd.Parameters.Add(new SqlParameter("@BranchCode",SqlDbType.VarChar,6));
				//added by jigar
				oCmd.Parameters.Add(new SqlParameter("@ReleaseAllFlag",SqlDbType.VarChar,2));
				oCmd.Parameters["@ReleaseAllFlag"].Value  = ReleaseAllFlag.Trim();

				oCmd.Parameters.Add(new SqlParameter("@instructionId",SqlDbType.VarChar,8000));
				oCmd.Parameters["@instructionId"].Value  = sInstructions.Trim();

				SqlParameter outParameter1 = new SqlParameter("@RetWarning",SqlDbType.VarChar,6);					
				outParameter1.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter1);	
	
				//Added on 19-09
				SqlParameter outParameter2 = new SqlParameter("@RetMessage",SqlDbType.VarChar,50);					
				outParameter2.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter2);	
				//end 19-09
				
				//end 
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);	
				
				oCmd.Parameters.Add(new SqlParameter("@cc_id",SqlDbType.VarChar,8));
				oCmd.Parameters["@cc_id"].Value =System.DBNull.Value;
				
				oCmd.Parameters.Add(new SqlParameter("@market_type",SqlDbType.VarChar,8));
				oCmd.Parameters["@market_type"].Value =System.DBNull.Value;
				
				oCmd.Parameters.Add(new SqlParameter("@settlement_no",SqlDbType.VarChar,8));
				oCmd.Parameters["@settlement_no"].Value =System.DBNull.Value;
				
				oCmd.Parameters["@entryBy"].Value  = System.DBNull.Value;
				oCmd.Parameters["@instructionCode"].Value  = instructionCode;
				oCmd.Parameters["@status"].Value =  System.DBNull.Value;	 
				oCmd.Parameters["@slipSeries"].Value = System.DBNull.Value;								
				oCmd.Parameters["@slipNoFrm"].Value = System.DBNull.Value;								
				oCmd.Parameters["@slipNoTo"].Value = System.DBNull.Value;				
				oCmd.Parameters["@instIdFrm"].Value = System.DBNull.Value;				
				oCmd.Parameters["@instIdTo"].Value = System.DBNull.Value;
				oCmd.Parameters["@instNoFrm"].Value = System.DBNull.Value;				
				oCmd.Parameters["@instNoTo"].Value = System.DBNull.Value;
				oCmd.Parameters["@clientIdFrom"].Value = System.DBNull.Value;
				oCmd.Parameters["@clientIdTo"].Value = System.DBNull.Value;
				oCmd.Parameters["@status"].Value  = System.DBNull.Value;
				
				oCmd.Parameters["@entryOnFrm"].Value  = System.DBNull.Value;				
				
				oCmd.Parameters["@entryOnTo"].Value  = System.DBNull.Value;
				oCmd.Parameters["@ExecDtFrm"].Value  = System.DBNull.Value;				
				
				oCmd.Parameters["@ExecDtTo"].Value  = System.DBNull.Value;
				oCmd.Parameters["@DpmStatus"].Value  = System.DBNull.Value;
				oCmd.Parameters["@currentPage"].Value  = System.DBNull.Value;
				oCmd.Parameters["@pageSize"].Value  = System.DBNull.Value;
				oCmd.Parameters["@sessionUser"].Value  = sessionUser.Trim();
				
				oCmd.Parameters["@LocId"].Value  = System.DBNull.Value;
				oCmd.Parameters["@BranchCode"].Value  = System.DBNull.Value;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				//oDbAdptr.Fill(ErrTbl);
				oDbAdptr.Fill(dsReleaseInst,"RELEASE_ALL_INST");
				//ErrTable=ErrTbl;
				
				//string  retWarning =oCmd.Parameters["@RetWarning"].Value.ToString().Trim();
				retWarning =oCmd.Parameters["@RetWarning"].Value.ToString().Trim();
				//added on 19-09
				retMessage =oCmd.Parameters["@RetMessage"].Value.ToString().Trim();
				//end 19-09

				int cnt=0;
				cnt = dsReleaseInst.Tables[0].Rows.Count;
				return dsReleaseInst;
				/*
				if(retWarning.ToUpper() == "TRUE")
				{
					//return true;
					return dsReleaseInst;
				}
				
				else
				{
					return null;
					//return false;
				}*/
						
				
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message + ex.StackTrace  ;
				//return false;
				return null;
			}			
		
		
		
		}
		//end
		public string GetLastError()
		{
			return(this.mLastError );
		}
		public void ClearError()
		{
			this.mLastError  = "";		
		}
		//Summary
		//This function will return the status of the ISIN
		//<param> sISIN: ISINNo </param>
		//<return>
		//0 invalid ISIN
		//1 Active                  
		//2 Inactive
		//</return>
		//End
		public int IsActiveISIN(string sISIN)
		{
			int count;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = "SELECT ISIN_STATUS_CODE FROM ISIN_MASTER WHERE ISIN = '" + sISIN + "'";  
				oComm.Connection = this.mConnNsdl;	
				object obj;
				obj = oComm.ExecuteScalar();
				if (obj == null)
				{
					count = 0;
				}
				else
				{
					count = System.Int32.Parse(obj.ToString());
					if (count > 1) 
						count = 2;
				}
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 														
				count = 0;
			}
			oComm.Dispose();
			return (count) ;
		}
		public DataTable GetInstructionList()
		{			
			DataTable dtInst = new DataTable();
			string QueryString = " SELECT * FROM inst_code_mst Order by DESCRIPTION";
			try
			{
				SqlConnection oConnection = this.mConnNsdl; 
				SqlCommand oCmdInst = new SqlCommand(QueryString,oConnection);
				SqlDataAdapter daCmdInst = new SqlDataAdapter(oCmdInst);
				daCmdInst.Fill(dtInst);
				return dtInst;
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}
		public DataTable GetInstructionStatus(int iTranType)
		{			
			DataTable dtInst = new DataTable();
			string QueryString = " SELECT * FROM transaction_status where transaction_type = " + iTranType+
				" Order by DESCRIPTION";
			try
			{
				SqlConnection oConnection = this.mConnNsdl; 
				SqlCommand oCmdInst = new SqlCommand(QueryString,oConnection);
				SqlDataAdapter daCmdInst = new SqlDataAdapter(oCmdInst);
				daCmdInst.Fill(dtInst);
				return dtInst;
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}
		public string getStatusDescription(string sInstCode, int sStatusCode)
		{			
			string sStatusDescription="";
			DataSet dsStatus = new DataSet();
			string QueryString = 
				" SELECT S.DESCRIPTION FROM TRANSACTION_STATUS S,TRANS_TYPE_MASTER M" +
				" WHERE S.TRANSACTION_TYPE = M.TRANSACTION_TYPE " + 
				" AND (M.TRANSACTION_TYPE = 0 OR M.INST_CODE = '" + sInstCode + "')" + 
				" AND STATUS_CODE = " + sStatusCode;
			try
			{
				SqlConnection oConnection = this.mConnNsdl; 
				SqlCommand oCmdStatus = new SqlCommand(QueryString,oConnection);
				oCmdStatus.CommandTimeout = 120; 
				SqlDataAdapter oDaDp = new SqlDataAdapter(oCmdStatus);
				oDaDp.Fill(dsStatus);
				if (dsStatus.Tables[0].Rows.Count!=0)
				{
					foreach(DataRow oRow in dsStatus.Tables[0].Rows)
					{
						sStatusDescription=oRow["DESCRIPTION"].ToString();
					}
				}
				dsStatus.Dispose();
				return sStatusDescription;
				
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return null;
			}
		}
		public int getBlankSlipSerialNo(string sInstCode,string sSlipSeries,string sSlipNo)
		{
			int prcRetVal=0;
			try
			{
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmd = new SqlCommand("getBlankSlipSerialNo",nwconnect);
				oCmd.CommandType = CommandType.StoredProcedure;
				oCmd.CommandTimeout = 300;
				oCmd.Parameters.Add(new SqlParameter("@INST_CODE",SqlDbType.Char,1));
				oCmd.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,8));
				oCmd.Parameters.Add(new SqlParameter("@SLIP_NO",SqlDbType.Decimal));
				
				SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.Int);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter2);
				
				oCmd.Parameters["@INST_CODE"].Value=sInstCode;
				oCmd.Parameters["@SLIP_SERIES"].Value = sSlipSeries;
				oCmd.Parameters["@SLIP_NO"].Value=System.Decimal.Parse(sSlipNo);
				oCmd.Parameters["@RET_VALUE"].Value=0;
				oCmd.ExecuteScalar();
				prcRetVal = System.Int32.Parse(oCmd.Parameters["@RET_VALUE"].Value.ToString());
				return prcRetVal;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message + "["+ ex.StackTrace + "]";
				return prcRetVal;
			}

		}
		// added by jigar on 10-04-2006
		//Reason for getting Instruction Statistics.
		// New buttton STATISTICS is added on INST_SEARCH form.

		/*public System.Data.DataSet getInstructionStatistics
			(string LocationID,string UserID,string BranchCode,
			DateTime ExecDateFrom,DateTime ExecDateTo,string CurrentUserId,string IsBranchwise ,int CurrentPage,int PageSize,ref int totalRecords)*/
		public System.Data.DataSet getInstructionStatistics
			(string LocationID,string UserID,string BranchCode,
			DateTime ExecDateFrom,DateTime ExecDateTo,string CurrentUserId,string IsBranchwise)
		{
			try
			{
				SqlConnection nwconnect = this.mConnNsdl;
                SqlCommand oCmd = new SqlCommand("GetInstructionStatastics",nwconnect);
				oCmd.CommandType = CommandType.StoredProcedure;
				
				LocationID = LocationID.Replace("?","_") ; 
				LocationID = LocationID.Replace("*","%") ; 
				UserID = UserID.Replace("?","_") ; 
				UserID = UserID.Replace("*","%") ; 
				
				oCmd.Parameters.Add(new SqlParameter("@LocationID",SqlDbType.VarChar,15));
				oCmd.Parameters.Add(new SqlParameter("@UserID",SqlDbType.VarChar,8));
				oCmd.Parameters.Add(new SqlParameter("@BranchCode",SqlDbType.VarChar,6));
				oCmd.Parameters.Add(new SqlParameter("@FromExecDate",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@ToExecDate",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@CurrUserID",SqlDbType.VarChar,8));
				oCmd.Parameters.Add(new SqlParameter("@IsBranchwise",SqlDbType.VarChar,2));
				//oCmd.Parameters.Add(new SqlParameter("@InstCategory",SqlDbType.VarChar,3));

				/*oCmd.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);
				*/
				
				oCmd.Parameters["@LocationID"].Value=LocationID.Trim();
				oCmd.Parameters["@UserID"].Value = UserID.Trim();
				if(BranchCode.ToUpper() == "ALL")
				{
					oCmd.Parameters["@BranchCode"].Value = System.DBNull.Value;
				}
				else
				{
					oCmd.Parameters["@BranchCode"].Value=BranchCode.Trim();
				}
				if(ExecDateFrom == System.DateTime.MinValue)
				{
					oCmd.Parameters["@FromExecDate"].Value=System.DBNull.Value;
				}
				else
				{
					oCmd.Parameters["@FromExecDate"].Value=ExecDateFrom;
				}
				if(ExecDateTo == System.DateTime.MinValue)
				{
					oCmd.Parameters["@ToExecDate"].Value=System.DBNull.Value;
				}
				else
				{
					oCmd.Parameters["@ToExecDate"].Value=ExecDateTo;
				}
			
				oCmd.Parameters["@CurrUserID"].Value=CurrentUserId.Trim();
				oCmd.Parameters["@IsBranchwise"].Value=IsBranchwise.Trim();
				//oCmd.Parameters["@InstCategory"].Value="A";
				
				//oCmd.Parameters["@CurrentPage"].Value = CurrentPage;
				//oCmd.Parameters["@PageSize"].Value = PageSize;

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);				
				DataSet  oDSInst = new DataSet();			
				oDbAdptr.Fill(oDSInst,"INSTRUCTIONS");

				//totalRecords = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString());				
				

				return (oDSInst);
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}

		}
		public bool RemoveCertificateDetails(string sInstId)
		{
			bool retVal = false;
			try
			{
				SqlCommand oCommand = new  SqlCommand();  					
				oCommand.Connection = this.mConnNsdl;
				
				if (this.Transaction != null)
					oCommand.Transaction = this.Transaction;
				string QueryString = "DELETE DEMAT_REQUEST_DETAIL WHERE INST_ID ='" + sInstId + "'";
				oCommand.CommandType = CommandType.Text;	
				oCommand.CommandText = QueryString;				
				oCommand.ExecuteNonQuery();	
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError= ex.Message+ex.StackTrace;
				return false;
			}
		}

		public System.Data.DataSet getInstPurposeDetails()
		{
						
			try
			{
				SqlConnection sqlConn = this.mConnNsdl;
				DataSet DSInstPurposeDetails = new DataSet();
				//SqlCommand oCmd = new SqlCommand();
				string QueryString = "SELECT * FROM INST_PURPOSE_MASTER ";
									
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(QueryString,sqlConn);			
				oDbAdptr.Fill(DSInstPurposeDetails,"INST_PURPOSE_MASTER");
				return DSInstPurposeDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		public bool InsertInstructionReasonDetails(string InstReason,string sMandetory)
		{				
			string sReason="";	
			string QueryString;
			SqlCommand oCommand = new SqlCommand();
			SqlConnection oConn = this.mConnNsdl; //.ConnCdsl
			oCommand.Connection = oConn;
			try
			{
				System.Data.SqlClient.SqlDataReader oReader = null ;
				try
				{
									
					oCommand.CommandText = "SELECT INST_REASON FROM INST_PURPOSE_MASTER ORDER BY INST_REASON";
					oReader = oCommand.ExecuteReader(); 

					while(oReader.Read())
					{					
						sReason= oReader["INST_REASON"].ToString();
						if(sReason == InstReason)
						{
							oReader.Close();
							oConn.Close();
							return false;
							
						}
					}		
					oConn.Close();			
				}	
				catch(Exception ex)
				{
					if(oReader != null)
						oReader.Close();
					Trace.Write(ex.StackTrace);
					this.mLastError = "Failed to retrieve Instruction Purpose details";
					return false;
				}
							oConn.Open();				
							QueryString = "INSERT INTO INST_PURPOSE_MASTER VALUES(@INST_REASON,@MANDETORY) ";
							oCommand = new  SqlCommand(QueryString,oConn); 
					
							oCommand.Parameters.Add(new SqlParameter("@INST_REASON",SqlDbType.VarChar,255));
							oCommand.Parameters["@INST_REASON"].Value =InstReason ;
							
							oCommand.Parameters.Add(new SqlParameter("@MANDETORY",SqlDbType.Char,1));
							oCommand.Parameters["@MANDETORY"].Value =sMandetory ;
							
							oCommand.CommandType = CommandType.Text;	
							oCommand.ExecuteNonQuery();	
							return true;
									
			}
			catch(Exception ex)
			{
				this.mLastError= ex.Message+ex.StackTrace;
				return false;
			}
		}
		public bool UpdateInstructionReasonDetails(int id,string InstReason,string sMandetory)
		{				
								
			try
			{
				string QueryString = "UPDATE INST_PURPOSE_MASTER SET INST_REASON = @INST_REASON,MANDETORY_CONSIDERATION =@IS_MANDETORY where ID=@ID";
				
				SqlCommand oCommand = new  SqlCommand(QueryString,this.mConnNsdl); 
					
				oCommand.Parameters.Add(new SqlParameter("@INST_REASON",SqlDbType.VarChar,255));
				oCommand.Parameters["@INST_REASON"].Value =InstReason;

				oCommand.Parameters.Add(new SqlParameter("@ID",SqlDbType.Int,4));
				oCommand.Parameters["@ID"].Value =id;

				oCommand.Parameters.Add(new SqlParameter("@IS_MANDETORY",SqlDbType.Char,1));
				oCommand.Parameters["@IS_MANDETORY"].Value = sMandetory;

				oCommand.CommandType = CommandType.Text;	
				oCommand.ExecuteNonQuery();	
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError= ex.Message+ex.StackTrace;
				return false;
			}
								
				
				
		}
		public bool DeleteInstructionReasonDetails(int id)
		{				
			try
			{
				string QueryString = "DELETE FROM INST_PURPOSE_MASTER where ID=@ID";
				
				SqlCommand oCommand = new  SqlCommand(QueryString,this.mConnNsdl); 
		
				
				oCommand.Parameters.Add(new SqlParameter("@ID",SqlDbType.Int,4));
				oCommand.Parameters["@ID"].Value =id ;
				
				oCommand.CommandType = CommandType.Text;	
				oCommand.ExecuteNonQuery();	
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError= ex.Message+ex.StackTrace;
				return false;
			}				
			
				
		}

		public System.Data.DataSet getDematCheckListDetails(string SlipSeries,Decimal SlipNo,
			int CheckSum,string OpMode,ref string RetMsg)
		{
			try
			{
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmd = new SqlCommand("PRC_INST_ManageDematCheckList",nwconnect);
				oCmd.CommandType = CommandType.StoredProcedure;
				
				
				
				oCmd.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				oCmd.Parameters.Add(new SqlParameter("@SlipNo",SqlDbType.Decimal,16));
				oCmd.Parameters.Add(new SqlParameter("@CheckSum",SqlDbType.BigInt,4));
				oCmd.Parameters.Add(new SqlParameter("@OpMode",SqlDbType.VarChar,1));

				SqlParameter outParameter1 = new SqlParameter("@RetVal",SqlDbType.VarChar,10);
				outParameter1.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter1);	

				outParameter1 = new SqlParameter("@RetMsg",SqlDbType.VarChar,255);
				outParameter1.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter1);
				
				if(SlipSeries != "")
				{
					oCmd.Parameters["@SlipSeries"].Value=SlipSeries.Trim();
				}
				else
				{
					oCmd.Parameters["@SlipSeries"].Value="";
				}

				if(SlipNo != 0)
				{
					oCmd.Parameters["@SlipNo"].Value=SlipNo;
				}
				else
				{
					oCmd.Parameters["@SlipNo"].Value=System.DBNull.Value;
				}

				if(CheckSum != 0)
				{
					oCmd.Parameters["@CheckSum"].Value=CheckSum;
				}
				else
				{
					oCmd.Parameters["@CheckSum"].Value=System.DBNull.Value;
				}
					oCmd.Parameters["@OpMode"].Value = OpMode.Trim();
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);				
				DataSet  oDSInst = new DataSet();			
				oDbAdptr.Fill(oDSInst,"DEMAT_CHECKLIST");

				RetMsg = oCmd.Parameters["@RetMsg"].Value.ToString();				
				

				return (oDSInst);
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}

		}


		public System.Data.DataView getDematCheckList()
		{
			System.Data.DataTable  Tbl  =
				new System.Data.DataTable(); 			
			try
			{	
				System.Data.SqlClient.SqlDataAdapter oDataAdap = 
					new System.Data.SqlClient.SqlDataAdapter("SELECT * FROM DEMAT_CHECKLIST_MASTER",this.mConnNsdl );  
				oDataAdap.Fill(Tbl);	
				System.Data.DataView reasons  = new System.Data.DataView(Tbl)  ; 						
				return(reasons);			
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 										
				return(null);
			}

		}


		public System.Data.DataSet DSGetTransmissionInsts(
			string Type,string InstType,string sLocId,string sBranchCode,string slipSeries,long slipNoFrm,long					slipNoTo ,int FromClientId,int ToClientId,string EntryBy,
			DateTime EntryOnFrm ,DateTime EntryOnTo,DateTime FromExecDate,DateTime ToExecDate,
			int currentPage , int pageSize,ref int totalRecords)		
		{			
			System.Data.DataTable  oDTClientAccounts  =  
				new System.Data.DataTable (); 
			string query 	= "";
			try  
			{					
				SqlCommand oCmd = new SqlCommand("PRC_INST_GetAcctTransmissionDetails",this.mConnNsdl);
				oCmd.CommandType  = CommandType.StoredProcedure;            
				oCmd = Util.SetTimeOut(oCmd);

				/*if(entryBy.Trim() =="") {entryBy = "%";}
				if(instructionCode.Trim() =="") { instructionCode="%";}
				if(sLocId.Length == 0){sLocId="%"; }
				if(slipNoFrm.Trim()=="") { slipNoFrm="";}
				if(slipNoTo.Trim()=="") { slipNoTo="";}
				
				entryBy = entryBy.Replace("*","%");
				slipSeries = slipSeries.Replace("*","%");
				instructionCode = instructionCode.Replace("*","%") ; 

				sLocId = sLocId.Replace("?","_") ; 
				sLocId = sLocId.Replace("*","%") ; 

				entryBy = entryBy.Replace("?","_") ; 
				slipSeries = slipSeries.Replace("?","_");
				instructionCode = instructionCode.Replace("?","_") ; 

				 
				entryBy = entryBy.Replace("'","");
				slipSeries = slipSeries.Replace("'","");
				instructionCode = instructionCode.Replace("'","") ; */				


				oCmd.Parameters.Add(new SqlParameter("@Type",SqlDbType.Char,3 ));
				oCmd.Parameters.Add(new SqlParameter("@InstType",SqlDbType.Char,3));	
				oCmd.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,50));	
				oCmd.Parameters.Add(new SqlParameter("@BranchCode",SqlDbType.VarChar,6));
				oCmd.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				oCmd.Parameters.Add(new SqlParameter("@SlipNoFrm",SqlDbType.BigInt));		
				oCmd.Parameters.Add(new SqlParameter("@SlipNoTo",SqlDbType.BigInt));
				oCmd.Parameters.Add(new SqlParameter("@ClientIdFrom",SqlDbType.Int));		
				oCmd.Parameters.Add(new SqlParameter("@ClientIdTo",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@EntryBy",SqlDbType.VarChar));		
				oCmd.Parameters.Add(new SqlParameter("@EntryOnFrm",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@EntryOnTo",SqlDbType.DateTime));		
				oCmd.Parameters.Add(new SqlParameter("@ExecDtFrm",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@ExecDtTo",SqlDbType.DateTime));

				oCmd.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));			
				oCmd.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int ));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);	
				
				if(Type !="ALL")
				{
					oCmd.Parameters["@Type"].Value  = Type;
				}
				else
				{
					oCmd.Parameters["@Type"].Value  = System.DBNull.Value;
				}

				if(InstType !="ALL")
				{
					oCmd.Parameters["@InstType"].Value  = InstType;
				}
				else
				{
					oCmd.Parameters["@InstType"].Value  = System.DBNull.Value;
				}
				
				if(sLocId !="")
				{
					oCmd.Parameters["@LocId"].Value  = sLocId;
				}
				else
				{
					oCmd.Parameters["@LocId"].Value  = System.DBNull.Value;
				}
				
				if(sBranchCode !="")
				{
					oCmd.Parameters["@BranchCode"].Value  = sBranchCode;
				}
				else
				{
					oCmd.Parameters["@BranchCode"].Value  = System.DBNull.Value;
				}
				
				if(slipSeries !="")
				{
					oCmd.Parameters["@SlipSeries"].Value  = slipSeries;
				}
				else
				{
					oCmd.Parameters["@SlipSeries"].Value  = System.DBNull.Value;
				}
				
				if(slipNoFrm !=0)
				{
					oCmd.Parameters["@SlipNoFrm"].Value  = slipNoFrm;
				}
				else
				{
					oCmd.Parameters["@SlipNoFrm"].Value  = System.DBNull.Value;
				}
				
				if(slipNoTo !=0)
				{
					oCmd.Parameters["@SlipNoTo"].Value  = slipNoTo;
				}
				else
				{
					oCmd.Parameters["@SlipNoTo"].Value  = System.DBNull.Value;
				}

				if(FromClientId !=0)
				{
					oCmd.Parameters["@ClientIdFrom"].Value  = FromClientId;
				}
				else
				{
					oCmd.Parameters["@ClientIdFrom"].Value  = System.DBNull.Value;
				}

				if(ToClientId !=0)
				{
					oCmd.Parameters["@ClientIdTo"].Value  = ToClientId;
				}
				else
				{
					oCmd.Parameters["@ClientIdTo"].Value  = System.DBNull.Value;
				}
				
				if(EntryBy !="")
				{
					oCmd.Parameters["@EntryBy"].Value  = EntryBy;
				}
				else
				{
					oCmd.Parameters["@EntryBy"].Value  = System.DBNull.Value;
				}
				
				
				if (EntryOnFrm == DateTime.MinValue)
					oCmd.Parameters["@EntryOnFrm"].Value  = System.DBNull.Value;				
				else 
					oCmd.Parameters["@EntryOnFrm"].Value  = EntryOnFrm;					

				if (EntryOnTo==DateTime.MinValue)
					oCmd.Parameters["@EntryOnTo"].Value  = System.DBNull.Value;
				else 
					oCmd.Parameters["@EntryOnTo"].Value  = EntryOnTo ;

				if (FromExecDate == DateTime.MinValue)
					oCmd.Parameters["@ExecDtFrm"].Value  = System.DBNull.Value;				
				else 
					oCmd.Parameters["@ExecDtFrm"].Value  = FromExecDate;					

				if (ToExecDate==DateTime.MinValue)
					oCmd.Parameters["@ExecDtTo"].Value  = System.DBNull.Value;
				else 
					oCmd.Parameters["@ExecDtTo"].Value  = ToExecDate ;

				
				oCmd.Parameters["@currentPage"].Value  = currentPage;
				oCmd.Parameters["@pageSize"].Value  = pageSize;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);				
				DataSet  oDSInst = new DataSet();			
				string TimeString;
				TimeString = "Before Proc call : " + DateTime.Now.ToString() + "  After component call : ";
				oDbAdptr.Fill(oDSInst,"TRANS_INSTRUCTIONS");
				totalRecords = System.Int32.Parse( oCmd.Parameters["@TotalRecs"].Value.ToString()) ;												
				TimeString += DateTime.Now.ToString() ;
				this.mLastError = TimeString; 
				return (oDSInst);		
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message + query ;
				return(null);
			}			
		

		
		
		}

		public System.Data.DataSet getdsHoldingDetails(int ClientId,int CurrentPage,int PageSize,ref int totalRecords)
		{
			try
			{
				DataSet dsHoldingDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmdHoldingDetails = new SqlCommand("GetHoldingDetailsByPage",nwconnect);
				oCmdHoldingDetails.CommandType =CommandType.StoredProcedure;

				oCmdHoldingDetails.Parameters.Add(new SqlParameter("@FromClientId",SqlDbType.Int));
				oCmdHoldingDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdHoldingDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdHoldingDetails.Parameters.Add(outParameter);
				oCmdHoldingDetails.Parameters["@FromClientId"].Value = ClientId ; 
				oCmdHoldingDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdHoldingDetails.Parameters["@PageSize"].Value = PageSize;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdHoldingDetails);			
				oDbAdptr.Fill(dsHoldingDetails,"HoldingDetails");
				
				totalRecords = System.Int32.Parse(oCmdHoldingDetails.Parameters["@TotalRecs"].Value.ToString());	
				return dsHoldingDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}

		}
		public bool ManageAcctTransmissionInstructions(
			string sTransNo,string opMode,string RejCode,string entryBy,ref string retMessage)		
		{			 
			
			System.Data.DataSet dsReleaseInst = new DataSet();

	
			try  
			{					
				SqlCommand oCmd = new SqlCommand("ManageAccountTransmissionInst",this.mConnNsdl);
				oCmd.CommandType  = CommandType.StoredProcedure;            
				oCmd = Util.SetTimeOut(oCmd);

				oCmd.Parameters.Add(new SqlParameter("@TRANS_SR_NO",SqlDbType.Int ));
				oCmd.Parameters.Add(new SqlParameter("@OP_MODE",SqlDbType.VarChar,10));	
				oCmd.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));	
				oCmd.Parameters.Add(new SqlParameter("@REJECTION_CODE",SqlDbType.VarChar));
				
				SqlParameter outParameter = new SqlParameter("@RET_VALUE",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);	
				
				SqlParameter outParameter1 = new SqlParameter("@RET_MSG",SqlDbType.VarChar,255);
				outParameter1.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter1);	
				
				oCmd.Parameters["@TRANS_SR_NO"].Value  = int.Parse(sTransNo);
				oCmd.Parameters["@OP_MODE"].Value  = opMode;
				oCmd.Parameters["@ENTRY_BY"].Value  = entryBy;
				oCmd.Parameters["@REJECTION_CODE"].Value  = RejCode;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(dsReleaseInst,"ACCT_TRANS_DETAILS");
				

				if(oCmd.Parameters["@RET_VALUE"].Value.ToString() == "0")
				{
					retMessage =oCmd.Parameters["@RET_MSG"].Value.ToString().Trim();
					return true;
				}
				else
				{
					retMessage =oCmd.Parameters["@RET_MSG"].Value.ToString().Trim();
					return false;
				}
				
				
				
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message + ex.StackTrace  ;
				retMessage=ex.Message;
				return false;
			}			
		
		
		
		}


		public bool CSVAuditInstReport()
		{
			try
			{
				SqlConnection sqlCon;
				sqlCon = new SqlConnection();
				DataSet ds_DTS;
				SqlDataAdapter DtAdap;
				SqlCommand sqlCmd = new SqlCommand("RPT_Audit_InstructionDetails",this.mConnNsdl);
				sqlCmd.CommandType=CommandType.StoredProcedure;
				sqlCmd = Util.SetTimeOut(sqlCmd);
				
				sqlCmd.Parameters.Add(new SqlParameter("@INST_CODE_CSV",SqlDbType.VarChar,8000));
				sqlCmd.Parameters.Add(new SqlParameter("@FROM_BIZ_DATE",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@TO_BIZ_DATE",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@FROM_EXEC_DATE",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@TO_EXEC_DATE",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@LOCATION_CODE",SqlDbType.VarChar,6));
				sqlCmd.Parameters.Add(new SqlParameter("@BRANCH_CODE",SqlDbType.VarChar,6));
				sqlCmd.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));
				sqlCmd.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar,12));
				sqlCmd.Parameters.Add(new SqlParameter("@INSTRUCTION_TYPE",SqlDbType.VarChar,1));
				sqlCmd.Parameters.Add(new SqlParameter("@RECEIPT_MODE",SqlDbType.VarChar,10));
		
				sqlCmd.Parameters.Add(new SqlParameter("@GROUP_CRITERIA",SqlDbType.VarChar,3));
				sqlCmd.Parameters.Add(new SqlParameter("@GROUP_ID",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@ACT_TYPES",SqlDbType.VarChar,100));
				sqlCmd.Parameters.Add(new SqlParameter("@IS_STAFF",SqlDbType.VarChar,1));
				sqlCmd.Parameters.Add(new SqlParameter("@SPECIAL_ACCT",SqlDbType.Int));
			
				sqlCmd.Parameters.Add(new SqlParameter("@CSV_CLIENTID",SqlDbType.VarChar,8000));
				sqlCmd.Parameters.Add(new SqlParameter("@FROM_CLIENT_ID",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@TO_CLIENT_ID",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@SCAN_STATUS",SqlDbType.VarChar,3));
				sqlCmd.Parameters.Add(new SqlParameter("@REC_AT_HO_STATUS",SqlDbType.VarChar,3));
				sqlCmd.Parameters.Add(new SqlParameter("@CSV_SELECTIONS",SqlDbType.VarChar,800));
				sqlCmd.Parameters.Add(new SqlParameter("@CSV_WARNINGS",SqlDbType.VarChar,800));
				sqlCmd.Parameters.Add(new SqlParameter("@CSV_BOSTATUS",SqlDbType.VarChar,800));
				sqlCmd.Parameters.Add(new SqlParameter("@CSV_DPMSTATUS",SqlDbType.VarChar,800));
				sqlCmd.Parameters.Add(new SqlParameter("@CSV_OUTPUTCOLUMNS",SqlDbType.Text));

				if(this.CSVInstCode.Length != 0)
					sqlCmd.Parameters["@INST_CODE_CSV"].Value=this.CSVInstCode;
				else
					sqlCmd.Parameters["@INST_CODE_CSV"].Value=System.DBNull.Value;	

				if(this.FROM_BIZ_DATE != DateTime.MinValue)
					sqlCmd.Parameters["@FROM_BIZ_DATE"].Value=this.FROM_BIZ_DATE;
				else
					sqlCmd.Parameters["@FROM_BIZ_DATE"].Value=System.DBNull.Value;	

				if(this.TO_BIZ_DATE != DateTime.MinValue)
					sqlCmd.Parameters["@TO_BIZ_DATE"].Value=this.TO_BIZ_DATE;
				else
					sqlCmd.Parameters["@TO_BIZ_DATE"].Value=System.DBNull.Value;	

				
				if(this.FROM_EXEC_DATE  != DateTime.MinValue)
					sqlCmd.Parameters["@FROM_EXEC_DATE"].Value=this.FROM_EXEC_DATE;
				else
					sqlCmd.Parameters["@FROM_EXEC_DATE"].Value=System.DBNull.Value;	

				if(this.TO_EXEC_DATE  != DateTime.MinValue)
					sqlCmd.Parameters["@TO_EXEC_DATE"].Value=this.TO_EXEC_DATE;
				else
					sqlCmd.Parameters["@TO_EXEC_DATE"].Value=System.DBNull.Value;

				if(this.LOCATION_CODE.Trim().Length != 0)
					sqlCmd.Parameters["@LOCATION_CODE"].Value=this.LOCATION_CODE;
				else
					sqlCmd.Parameters["@LOCATION_CODE"].Value=System.DBNull.Value;	

				
				if(this.BRANCH_CODE.Trim().Length != 0)
					sqlCmd.Parameters["@BRANCH_CODE"].Value=this.BRANCH_CODE;
				else
					sqlCmd.Parameters["@BRANCH_CODE"].Value=System.DBNull.Value;

				

				if(this.ENTRY_BY.Trim().Length  != 0)
					sqlCmd.Parameters["@ENTRY_BY"].Value=this.ENTRY_BY;
				else
					sqlCmd.Parameters["@ENTRY_BY"].Value=System.DBNull.Value;

				if(this.ISIN != "")
					sqlCmd.Parameters["@ISIN"].Value=this.ISIN;
				else
					sqlCmd.Parameters["@ISIN"].Value=System.DBNull.Value;

				if(this.INSTRUCTION_TYPE != "")
					sqlCmd.Parameters["@INSTRUCTION_TYPE"].Value=this.INSTRUCTION_TYPE;
				else
					sqlCmd.Parameters["@INSTRUCTION_TYPE"].Value=System.DBNull.Value;


				if(this.RECEIPT_MODE != "")
					sqlCmd.Parameters["@RECEIPT_MODE"].Value=this.RECEIPT_MODE;
				else
					sqlCmd.Parameters["@RECEIPT_MODE"].Value=System.DBNull.Value;

				if(this.GROUP_CRITERIA !="")
					sqlCmd.Parameters["@GROUP_CRITERIA"].Value=this.GROUP_CRITERIA;
				else
					sqlCmd.Parameters["@GROUP_CRITERIA"].Value=System.DBNull.Value;

				if(this.GROUP_ID  != 0)
					sqlCmd.Parameters["@GROUP_ID"].Value=this.GROUP_ID;
				else
					sqlCmd.Parameters["@GROUP_ID"].Value=System.DBNull.Value;
				
				if(this.ACT_TYPES != "")
					sqlCmd.Parameters["@ACT_TYPES"].Value=this.ACT_TYPES;
				else
					sqlCmd.Parameters["@ACT_TYPES"].Value=System.DBNull.Value;

				if(this.IS_STAFF.Trim().Length != 0)
					sqlCmd.Parameters["@IS_STAFF"].Value=this.IS_STAFF;
				else
					sqlCmd.Parameters["@IS_STAFF"].Value=System.DBNull.Value;

				if(this.SPECIAL_ACCT != 0)
					sqlCmd.Parameters["@SPECIAL_ACCT"].Value=this.SPECIAL_ACCT;
				else
					sqlCmd.Parameters["@SPECIAL_ACCT"].Value=System.DBNull.Value;
				
				if(this.CSV_CLIENTID.Trim().Length != 0)
					sqlCmd.Parameters["@CSV_CLIENTID"].Value=this.CSV_CLIENTID;
				else
					sqlCmd.Parameters["@CSV_CLIENTID"].Value=System.DBNull.Value;

				if(this.FROM_CLIENT_ID != 0)
					sqlCmd.Parameters["@FROM_CLIENT_ID"].Value=this.FROM_CLIENT_ID;
				else
					sqlCmd.Parameters["@FROM_CLIENT_ID"].Value=System.DBNull.Value;

				if(this.TO_CLIENT_ID  != 0)
					sqlCmd.Parameters["@TO_CLIENT_ID"].Value=this.TO_CLIENT_ID;
				else
					sqlCmd.Parameters["@TO_CLIENT_ID"].Value=System.DBNull.Value;

				if(this.SCAN_STATUS != "")
					sqlCmd.Parameters["@SCAN_STATUS"].Value=this.SCAN_STATUS;
				else
					sqlCmd.Parameters["@SCAN_STATUS"].Value=System.DBNull.Value;

				if(this.REC_AT_HO_STATUS != "")
					sqlCmd.Parameters["@REC_AT_HO_STATUS"].Value=this.REC_AT_HO_STATUS;
				else
					sqlCmd.Parameters["@REC_AT_HO_STATUS"].Value=System.DBNull.Value;

				if(this.CSV_SELECTIONS.Trim().Length != 0)
					sqlCmd.Parameters["@CSV_SELECTIONS"].Value=this.CSV_SELECTIONS;
				else
					sqlCmd.Parameters["@CSV_SELECTIONS"].Value=System.DBNull.Value;

				if(this.CSV_WARNINGS.Trim().Length != 0)
					sqlCmd.Parameters["@CSV_WARNINGS"].Value=this.CSV_WARNINGS;
				else
					sqlCmd.Parameters["@CSV_WARNINGS"].Value=System.DBNull.Value;

				if(this.CSV_BOSTATUS.Trim().Length != 0)
					sqlCmd.Parameters["@CSV_BOSTATUS"].Value=this.CSV_BOSTATUS;
				else
					sqlCmd.Parameters["@CSV_BOSTATUS"].Value=System.DBNull.Value;

				if(this.CSV_DPMSTATUS.Trim().Length != 0)
					sqlCmd.Parameters["@CSV_DPMSTATUS"].Value= this.CSV_DPMSTATUS;
				else
					sqlCmd.Parameters["@CSV_DPMSTATUS"].Value=System.DBNull.Value;
					
				if(this.CSV_OUTPUTCOLUMNS.Trim().Length != 0)
					sqlCmd.Parameters["@CSV_OUTPUTCOLUMNS"].Value=this.CSV_OUTPUTCOLUMNS;
				else
					sqlCmd.Parameters["@CSV_OUTPUTCOLUMNS"].Value=System.DBNull.Value;


				ds_DTS = new DataSet();
				DtAdap = new SqlDataAdapter(sqlCmd);
				DtAdap.Fill(ds_DTS,"BulkClient");
				if (ds_DTS.Tables[0].Rows.Count == 0)
				{
					mLastError = "No Records Found";
					return false;
				}
				else
				{
					RPT_CSVFileAPI CSVApi;
					CSVApi = new RPT_CSVFileAPI();
					CSVApi.CSVFilePath=this.CSVFolderPath;
					CSVApi.LeftMargin=0;
					CSVApi.RptTitle="INSTRUCTION DETAILS AUDIT REPORT";
					CSVApi.SelectionInfo[0]="Selection Criteria:" ;
					int CriteriaCnt=1; 
					if(this.CSVInstCode.Length > 0)
					{
						CSVInstCode=CSVInstCode.Replace(",","; ");
						CSVApi.SelectionInfo[CriteriaCnt]="Instruction Codes: "+ this.CSVInstCode;
						CriteriaCnt++;
					}
					if(this.FROM_BIZ_DATE != DateTime.MinValue)
					{
						CSVApi.SelectionInfo[CriteriaCnt]="Bussiness Date From : "+ this.FROM_BIZ_DATE.ToString("yyyy-MM-dd")  + " To " + this.TO_BIZ_DATE.ToString("yyyy-MM-dd") ;
						CriteriaCnt++;
					}
					if(this.FROM_EXEC_DATE != DateTime.MinValue)
					{
						CSVApi.SelectionInfo[CriteriaCnt]="Execution Date From : "+ this.FROM_EXEC_DATE.ToString("yyyy-MM-dd")  + " To " + this.TO_EXEC_DATE.ToString("yyyy-MM-dd") ;
						CriteriaCnt++;
					}
					if(this.LOCATION_CODE.Length  > 0)
					{
						CSVApi.SelectionInfo[CriteriaCnt]="Location Code: "+ this.LOCATION_CODE;
						CriteriaCnt++;
					}
					if(this.ENTRY_BY.Length  > 0)
					{
						CSVApi.SelectionInfo[CriteriaCnt]="Entry By: "+ this.ENTRY_BY;
						CriteriaCnt++;
					}
					if(this.BRANCH_CODE.Length  > 0)
					{
						CSVApi.SelectionInfo[CriteriaCnt]="Branch Code: "+ this.BRANCH_CODE;
						CriteriaCnt++;
					}
					if(this.ISIN.Length  > 0)
					{
						CSVApi.SelectionInfo[CriteriaCnt]="ISIN: "+ this.ISIN;
						CriteriaCnt++;
					}
					if(this.INSTRUCTION_TYPE.Length  > 0)
					{
						if(this.INSTRUCTION_TYPE == "D")
						{
							CSVApi.SelectionInfo[CriteriaCnt]="Insruction Type: Digi ";
						}
						else if(this.INSTRUCTION_TYPE == "N")
						{
							CSVApi.SelectionInfo[CriteriaCnt]="Insruction Type: Non Digi ";
						}
						else if(this.INSTRUCTION_TYPE == "B")
						{
							CSVApi.SelectionInfo[CriteriaCnt]="Insruction Type: Digi,Non Digi ";
						}
						CriteriaCnt++;
					}
					if(this.RECEIPT_MODE.Length  > 0)
					{
						if(this.RECEIPT_MODE == "1")
							CSVApi.SelectionInfo[CriteriaCnt]="Receipt Mode: By Hand ";
						else
							CSVApi.SelectionInfo[CriteriaCnt]="Receipt Mode: By Fax ";
						CriteriaCnt++;
					}

					if(this.REC_AT_HO_STATUS.Length  > 0)
					{
						if(this.REC_AT_HO_STATUS == "Y")
							CSVApi.SelectionInfo[CriteriaCnt]="Received At HO Status: Recieved At HO ";
						else
							CSVApi.SelectionInfo[CriteriaCnt]="Received At HO Status: Not Recieved At HO ";
						CriteriaCnt++;
					}

					if(this.SCAN_STATUS.Length  > 0)
					{
						if(this.REC_AT_HO_STATUS == "NS")
							CSVApi.SelectionInfo[CriteriaCnt]="Scan Status: Not Scanned ";
						else if(this.REC_AT_HO_STATUS == "SN")
							CSVApi.SelectionInfo[CriteriaCnt]="Scan Status: Scanned and Not Authorised ";
						else
							CSVApi.SelectionInfo[CriteriaCnt]="Scan Status: Scanned and Authorised ";
						
						CriteriaCnt++;
					}

					if(this.GROUP_CRITERIA.Length  > 0)
					{
						if(this.GROUP_CRITERIA == "A")
							CSVApi.SelectionInfo[CriteriaCnt]="Group Criteria: ALL Groups";
						else if(this.GROUP_CRITERIA == "G")
							CSVApi.SelectionInfo[CriteriaCnt]="Group Criteria: Grouped Clients";
						else
							CSVApi.SelectionInfo[CriteriaCnt]="Group Criteria: ALL Non Grouped Clients";
						CriteriaCnt++;
					}
					if(this.GROUP_ID != 0)
					{
						CSVApi.SelectionInfo[CriteriaCnt]="Group Code: "+ this.GROUP_ID;
						CriteriaCnt++;
					}
					if(this.FROM_CLIENT_ID != 0)
					{
						CSVApi.SelectionInfo[CriteriaCnt]="Client Id From: "+ this.FROM_CLIENT_ID + " To " + this.TO_CLIENT_ID ;
						CriteriaCnt++;
					}
					if(this.CSV_CLIENTID.Length  > 0)
					{
						CSV_CLIENTID=CSV_CLIENTID.Replace(",","; ");
						CSVApi.SelectionInfo[CriteriaCnt]="Client Ids: "+ this.CSV_CLIENTID ;
						CriteriaCnt++;
					}
					if(this.CSV_SELECTIONS.Length  > 0)
					{
						CSV_SELECTIONS=CSV_SELECTIONS.Replace(",","; ");
						CSVApi.SelectionInfo[CriteriaCnt]="Selections: "+ this.CSV_SELECTIONS ;
						CriteriaCnt++;
					}
					if(this.CSV_BOSTATUS_DESC.Length  > 0)
					{
						CSV_BOSTATUS_DESC=CSV_BOSTATUS_DESC.Replace(",","; ");
						CSVApi.SelectionInfo[CriteriaCnt]="BO Status: "+ this.CSV_BOSTATUS_DESC ;
						CriteriaCnt++;
					}
					if(this.CSV_DPMSTATUS_DESC.Length  > 0)
					{
						CSV_DPMSTATUS_DESC=CSV_DPMSTATUS_DESC.Replace(",","; ");
						CSVApi.SelectionInfo[CriteriaCnt]="DPM Status: "+ this.CSV_DPMSTATUS_DESC ;
						CriteriaCnt++;
					}
					if(this.CSV_WARNINGS.Length  > 0)
					{
						CSV_WARNINGS=CSV_WARNINGS.Replace(",",";");
						CSVApi.SelectionInfo[CriteriaCnt]="Warnings: "+ this.CSV_WARNINGS ;
						CriteriaCnt++;
					}

					CSVApi.WriteCSVFileForExceptionalReport(ds_DTS,CSVApi);
					return true;
				}
			}
			catch(Exception ex)
			{			
				this.mLastError = ex.Message ;
				return false;
			}
		}

		#endregion
		#region Private Methods

		#endregion
		#region Component Designer generated code
		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()
		{
			components = new System.ComponentModel.Container();
			mException = new eBOSException(); 
		}
		#endregion


	}
}
