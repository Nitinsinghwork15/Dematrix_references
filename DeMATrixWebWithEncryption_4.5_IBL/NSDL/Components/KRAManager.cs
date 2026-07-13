using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Data.SqlClient;  
using System.Collections.Specialized ;  
using System.Data ;
using System.IO;
using eDPBOS.NSDL;  
using System.Drawing.Imaging;

namespace eDPBOS.NSDL    
{ 

	public class KRAManager : System.ComponentModel.Component
	{ 
		/// <summary>
		/// Required designer variable.
		/// </summary>
		/// 
		#region // Constants 
		public const int STATE_REGISTERED_AT_BO	= 1000; 
		public const int STATE_CAPTURED_AT_BO= 1001; 
		public const int STATE_RELEASED_AT_BO= 1002;				
		public const int CANCELLED_AT_BO= 1003;
		public const int EXPORTED_TO_DPM= 1004;
		public const int EXPORTED_TO_HO	= 1005;
		public const int REJECTED_BY_DPM_IMPORT = 1006;
		public const int CAPTURED_AT_DPM= 1007;
		public const int MODIFIED= 1008;	
		public const int MODIFICATION_RELEASED	= 1009;	
		public const int REJECTED_AT_BO=1013;       
		public const int MODIFIED_EXPORTED_TO_DPM=1010;       
		public const int PENDING_FOR_DOUBLE_AUTHORISATION =1011;
		
		
		public const string TYPE_NOMINEE = "N";
		public const string TYPE_GUARDIAN = "G";
		public const string TYPE_NONE = "";
		#endregion
		private System.ComponentModel.Container components = null;
		private System.Data.SqlClient.SqlConnection mConn;
		public System.Data.SqlClient.SqlConnection mConnNSDL; 
		private System.Data.SqlClient.SqlTransaction oTrans=null;  
		private string mLastError;


		protected ArrayList mDocumentRecieved   = new ArrayList() ;
		
		
		public ArrayList oDocumentRecieved
		{
			get{return (this.mDocumentRecieved  );	}
			set{this.mDocumentRecieved = value ; }				
		}

		
		#region // genereal database fields 
		public string GetLastError()
		{
			return(this.mLastError ); 

		}
		
		public  System.Data.SqlClient.SqlConnection dataConnection 
		{
			get {return(this.mConn );}
			set {mConn = value ;}
		}

		public  System.Data.SqlClient.SqlConnection dataConnectionNSDL 
		{
			get {return(this.mConnNSDL );}
			set {mConnNSDL = value ;}
		}
		public  System.Data.SqlClient.SqlTransaction Transaction
		{
			get {return(this.oTrans );}
			set {oTrans = value ;}
		}
		#endregion

		
		public const string  ACCOUNT_TYPE_INDIVIDUAL = "00";   
		public const string ACCOUNT_TYPE_NONIND  = "01";  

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

		public  System.Data.DataSet GetNewKRAAccounts(string PAN,
			string HolderName, string AcctId, decimal ClientId ,string IntRefNumber,
			string status, System.DateTime fromDate ,System.DateTime  toDate ,
			bool Indv,bool NonIndv,string OpMode,int currentPage, int pageSize,string ModifiedBy,ref int totalRecs)
		
		{			
			System.Data.DataTable  oDTKRAAccounts  =  
				new System.Data.DataTable (); 
			
			try 
			{					
				SqlCommand oCmd = new SqlCommand();
				
				if(OpMode == "VIEW_EXST" || OpMode == "VIEW_REG")
					oCmd.CommandText="PRC_KYC_GetExistingKYCRecords";
				else
					oCmd.CommandText="PRC_KYC_GetNewKYCRecords";

				oCmd.Connection=this.mConnNSDL;
				oCmd.CommandType  = CommandType.StoredProcedure;
				oCmd.CommandTimeout = 600;

				oCmd.Parameters.Add(new SqlParameter("@PAN",SqlDbType.VarChar,20));
				oCmd.Parameters.Add(new SqlParameter("@HOLDER_NAME",SqlDbType.VarChar,105));
				oCmd.Parameters.Add(new SqlParameter("@ACCT_ID",SqlDbType.VarChar,14));
				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Decimal));
				oCmd.Parameters.Add(new SqlParameter("@INT_REF_NO",SqlDbType.VarChar,35));
				oCmd.Parameters.Add(new SqlParameter("@STATUS",SqlDbType.VarChar,8000));
				oCmd.Parameters.Add(new SqlParameter("@ENTRY_DATE_FROM",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@ENTRY_DATE_TO",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@IND",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@NON_IND",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@CURRENTPAGE",SqlDbType.Int));			
				oCmd.Parameters.Add(new SqlParameter("@PAGESIZE",SqlDbType.Int ));
                oCmd.Parameters.Add(new SqlParameter("@Modified_BY", SqlDbType.VarChar,20));

                SqlParameter outParameter = new SqlParameter("@TOTALRECS",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);					

				if(PAN != "")
					oCmd.Parameters["@PAN"].Value = PAN;	
				else
					oCmd.Parameters["@PAN"].Value = System.DBNull.Value;

				if(HolderName != "")
					oCmd.Parameters["@HOLDER_NAME"].Value = HolderName;	
				else
					oCmd.Parameters["@HOLDER_NAME"].Value = System.DBNull.Value;


				if(AcctId != "")
					oCmd.Parameters["@ACCT_ID"].Value = AcctId;	
				else
					oCmd.Parameters["@ACCT_ID"].Value = System.DBNull.Value;

				if(ClientId != 0)
					oCmd.Parameters["@CLIENT_ID"].Value = ClientId;
				else
					oCmd.Parameters["@CLIENT_ID"].Value = System.DBNull.Value;

				if(IntRefNumber != "")
					oCmd.Parameters["@INT_REF_NO"].Value = IntRefNumber;	
				else
					oCmd.Parameters["@INT_REF_NO"].Value = System.DBNull.Value;

				oCmd.Parameters["@STATUS"].Value  = System.DBNull.Value;

				if(status == "0")
					oCmd.Parameters["@STATUS"].Value  = System.DBNull.Value;
				else
					oCmd.Parameters["@STATUS"].Value  =status.ToString();
				
				if (fromDate == DateTime.MinValue)
					oCmd.Parameters["@ENTRY_DATE_FROM"].Value  = System.DBNull.Value;				
				else 
					oCmd.Parameters["@ENTRY_DATE_FROM"].Value  = fromDate;
					
				if (toDate==DateTime.MinValue)
					oCmd.Parameters["@ENTRY_DATE_TO"].Value  = System.DBNull.Value;
				else 
					oCmd.Parameters["@ENTRY_DATE_TO"].Value  = toDate ;

				if (Indv)
					oCmd.Parameters["@IND"].Value =1;	
				else
					oCmd.Parameters["@IND"].Value =0;	

				if (NonIndv)
					oCmd.Parameters["@NON_IND"].Value =1;	
				else 
					oCmd.Parameters["@NON_IND"].Value =0;

                if (ModifiedBy != "")
                    oCmd.Parameters["@Modified_BY"].Value = ModifiedBy;
                else
                    oCmd.Parameters["@Modified_BY"].Value = System.DBNull.Value;


                oCmd.Parameters["@CURRENTPAGE"].Value  = currentPage;
				oCmd.Parameters["@PAGESIZE"].Value  = pageSize;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);				
				DataSet  oDSKRA = new DataSet();				
				oDbAdptr.Fill(oDSKRA,"KRA_ACCTS");
				totalRecs = System.Int32.Parse( oCmd.Parameters["@TotalRecs"].Value.ToString()) ;								
				return (oDSKRA);		
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message;
				return(null);
			}			
		
		
		}
     

		public System.Data.DataSet getMasters()
		{
			DataSet ds = new DataSet();
			SqlConnection oConnection = this.mConnNSDL;
		 			
			try
			{	 
				SqlCommand cmd = new SqlCommand("PRC_KRA_GETMASTERDATA",oConnection);
				cmd.CommandType =CommandType.StoredProcedure;

				cmd.Parameters.Add(new SqlParameter("@KRA_CODE",SqlDbType.Int));
				cmd.Parameters.Add(new SqlParameter("@ApplicantType",SqlDbType.VarChar));

				cmd.Parameters["@KRA_CODE"].Value = DBNull.Value;
				cmd.Parameters["@ApplicantType"].Value = 1;

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(cmd);			
				oDbAdptr.Fill(ds);
				
				return ds;	
			}
			catch (Exception ex)
			{
					
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}
		public bool SaveData(string Token,char OpMode,string UserID,ref string BoKycRefNo,ref string retVal,ref string retMsg,ref char suppressWarning,ref DataTable dt)
		{
			try
			{
				SqlConnection oConnection = this.mConnNSDL;
				SqlCommand cmd = new SqlCommand("PRC_VALIDATE_SAVE_MODIFY_KYC_DATA",oConnection);
				cmd.CommandType =CommandType.StoredProcedure;

				cmd.Parameters.Add(new SqlParameter("@PROCESS_TOKEN_NO",SqlDbType.VarChar,35));
				cmd.Parameters.Add(new SqlParameter("@OPMODE",SqlDbType.Char,1));
				cmd.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));
			 
				cmd.Parameters["@PROCESS_TOKEN_NO"].Value = Token;
				cmd.Parameters["@OPMODE"].Value=OpMode;
				cmd.Parameters["@USER_ID"].Value=UserID;

				SqlParameter outParameter = new SqlParameter("@RETVAL",SqlDbType.VarChar,5);
				outParameter.Direction = ParameterDirection.Output; 
				cmd.Parameters.Add(outParameter);

				SqlParameter outParameter1 = new SqlParameter("@RETMSG",SqlDbType.VarChar,256);					
				outParameter1.Direction = ParameterDirection.Output; 
				cmd.Parameters.Add(outParameter1);	

				SqlParameter outParameter2 = new SqlParameter("@BO_KYC_NO",SqlDbType.VarChar,35);					
				outParameter2.Direction = ParameterDirection.InputOutput; 
				if(BoKycRefNo!="")
					outParameter2.Value=BoKycRefNo;
				cmd.Parameters.Add(outParameter2);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(cmd);	
				cmd =Util.SetTimeOut(cmd);
				oDbAdptr.Fill(dt);

				retVal= outParameter.Value.ToString();
				retMsg=outParameter1.Value.ToString();
				
				if(BoKycRefNo=="")
					BoKycRefNo=outParameter2.Value.ToString();


				if(retVal=="TRUE")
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
	
		public bool GetKRAData(string BoKYCRefNo,string Mode,string Acct_ID,string Holder,ref string retVal,ref string retMsg,ref DataSet ds)
		{
			try
			{
				//Call SP PRC_KRA_GETKRADATA
				SqlConnection oConnection = this.mConnNSDL;
				SqlCommand cmd = new SqlCommand("PRC_KRA_GETKRADATA",oConnection);
				cmd.CommandType =CommandType.StoredProcedure;
				
				cmd.Parameters.Add(new SqlParameter("@BoKYCRefNo",SqlDbType.VarChar));
				cmd.Parameters.Add(new SqlParameter("@Mode",SqlDbType.VarChar));
				cmd.Parameters.Add(new SqlParameter("@Acct_ID",SqlDbType.VarChar));
				cmd.Parameters.Add(new SqlParameter("@Holder",SqlDbType.VarChar));
                //cmd.Parameters.Add(new SqlParameter("@KRA_CODE", SqlDbType.Int));

				cmd.Parameters["@BoKYCRefNo"].Value =BoKYCRefNo;
				if(Mode=="VIEW_EXST" || Mode=="COPPY" || Mode=="VIEW_REG" )
					cmd.Parameters["@Mode"].Value =Mode;
				else
					cmd.Parameters["@Mode"].Value =DBNull.Value;

				if(Acct_ID=="")
					cmd.Parameters["@Acct_ID"].Value =DBNull.Value;
				else
					cmd.Parameters["@Acct_ID"].Value =Acct_ID;

				if(Holder=="")
					cmd.Parameters["@Holder"].Value =DBNull.Value;
				else
					cmd.Parameters["@Holder"].Value =Holder;

				SqlParameter outParameter = new SqlParameter("@RetVal",SqlDbType.VarChar,5);
				outParameter.Direction = ParameterDirection.Output; 
				cmd.Parameters.Add(outParameter);

				outParameter = new SqlParameter("@RetMsg",SqlDbType.VarChar,256);					
				outParameter.Direction = ParameterDirection.Output; 
				cmd.Parameters.Add(outParameter);	
				
				cmd =Util.SetTimeOut(cmd);
				SqlDataAdapter da = new SqlDataAdapter(cmd);			
				da.Fill(ds);

				retVal=cmd.Parameters["@RetVal"].Value.ToString();	
				retMsg=cmd.Parameters["@RetMsg"].Value.ToString();	
 
				if(retVal=="TRUE")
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
		public DataSet GetSignatoryDetails(string TokenNo)
		{
			try
			{
				SqlConnection oConnection = this.mConnNSDL;

				DataSet ds=new DataSet();
				SqlCommand cmd = new SqlCommand("select * from  TMPPROCESS_KYC_SIGNATORY_INFO where PROCESS_TOKEN_NO= '"+TokenNo+"'",oConnection);
				 
				SqlDataAdapter da = new SqlDataAdapter(cmd);			
				da.Fill(ds,"KRADATA1");		
				return ds;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message; 										
				return null;
			}
		}
		public void deleteSignatory(int SrNo)
		{
			try
			{
				SqlConnection oConnection = this.mConnNSDL;

				DataSet ds=new DataSet();
				SqlCommand cmd = new SqlCommand("Delete from TMPPROCESS_KYC_SIGNATORY_INFO where SERIAL_NO= "+SrNo,oConnection);
				 
				cmd.ExecuteNonQuery();
				 
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message; 										
			}
		}

		public  System.Data.DataSet GetRecordsForKYCMapping(string KRAMode,string PAN,string Mode,
			string HolderName, string AcctId, decimal ClientId ,string CSVClientKRA,string UserID,
			int currentPage, int pageSize,ref int totalRecs,ref string retVal,ref string retMsg)
		{			
			System.Data.DataTable  oDTKRAAccounts  =  new System.Data.DataTable (); 
			
			try 
			{					
				SqlCommand oCmd = new SqlCommand();
				
				if(KRAMode == "NDML")
					oCmd.CommandText="PRC_ManageKYCClientMapping_NSDL";
				else
					oCmd.CommandText="PRC_ManageKYCClientMapping_CDSL";

				oCmd.Connection=this.mConnNSDL;
				oCmd.CommandType  = CommandType.StoredProcedure;
				oCmd.CommandTimeout = 600;
				
				oCmd.Parameters.Add(new SqlParameter("@MODE",SqlDbType.VarChar,30));
				oCmd.Parameters.Add(new SqlParameter("@PAN",SqlDbType.VarChar,20));
				oCmd.Parameters.Add(new SqlParameter("@HOLDER_NAME",SqlDbType.VarChar,105));
				oCmd.Parameters.Add(new SqlParameter("@ACCT_ID",SqlDbType.VarChar,14));
				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Decimal));
				oCmd.Parameters.Add(new SqlParameter("@CSV_CLIENTKRAIDS",SqlDbType.VarChar,8000));
				oCmd.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));
				oCmd.Parameters.Add(new SqlParameter("@CURRENTPAGE",SqlDbType.Int));			
				oCmd.Parameters.Add(new SqlParameter("@PAGESIZE",SqlDbType.Int ));
				
				SqlParameter outParameter = new SqlParameter("@TOTALRECS",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);		
			
				if(Mode != "")
					oCmd.Parameters["@MODE"].Value = Mode;	
				else
					oCmd.Parameters["@MODE"].Value = System.DBNull.Value;

				if(PAN != "")
					oCmd.Parameters["@PAN"].Value = PAN;	
				else
					oCmd.Parameters["@PAN"].Value = System.DBNull.Value;

				if(HolderName != "")
					oCmd.Parameters["@HOLDER_NAME"].Value = HolderName;	
				else
					oCmd.Parameters["@HOLDER_NAME"].Value = System.DBNull.Value;

				if(AcctId != "")
					oCmd.Parameters["@ACCT_ID"].Value = AcctId;	
				else
					oCmd.Parameters["@ACCT_ID"].Value = System.DBNull.Value;

				if(ClientId != 0)
					oCmd.Parameters["@CLIENT_ID"].Value = ClientId;
				else
					oCmd.Parameters["@CLIENT_ID"].Value = System.DBNull.Value;

				if(CSVClientKRA != "")
					oCmd.Parameters["@CSV_CLIENTKRAIDS"].Value = CSVClientKRA;
				else
					oCmd.Parameters["@CSV_CLIENTKRAIDS"].Value = System.DBNull.Value;

				oCmd.Parameters["@USER_ID"].Value = UserID;
				
				oCmd.Parameters["@CURRENTPAGE"].Value  = currentPage;
				oCmd.Parameters["@PAGESIZE"].Value  = pageSize;
				
				SqlParameter outParameter2 = new SqlParameter("@RET_VAL",SqlDbType.VarChar,5);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter2);

				SqlParameter outParameter1 = new SqlParameter("@RET_MSG",SqlDbType.VarChar,225);					
				outParameter1.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter1);	

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);				
				DataSet  oDSKRA = new DataSet();				
				oDbAdptr.Fill(oDSKRA,"KYC_MAPPING");
				if(oCmd.Parameters["@TotalRecs"].Value.ToString() != "")
					totalRecs = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString()) ;								
						

				retVal=oCmd.Parameters["@RET_VAL"].Value.ToString();	
				retMsg=oCmd.Parameters["@RET_MSG"].Value.ToString();	
 
				return (oDSKRA);
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message;
				return(null);
			}			
		
		
		}
		public bool ManageKYC(string BoKYCRefNo,string OpMode,string UserID,string RejectionReason,ref string retVal,ref string retMsg,ref DataSet ds)
		{
			try
			{
				SqlConnection oConnection = this.mConnNSDL;
				SqlCommand cmd = new SqlCommand("Prc_Manage_KYCData",oConnection);
				cmd.CommandType =CommandType.StoredProcedure;
				
				cmd.Parameters.Add(new SqlParameter("@BO_KYC_REFERENCE_NO",SqlDbType.VarChar,35));
				cmd.Parameters.Add(new SqlParameter("@OP_MODE",SqlDbType.VarChar,10));
				cmd.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));
				cmd.Parameters.Add(new SqlParameter("@Rejection_Reason",SqlDbType.VarChar,100));
				
				cmd.Parameters["@BO_KYC_REFERENCE_NO"].Value =BoKYCRefNo;
				cmd.Parameters["@OP_MODE"].Value =OpMode;
				cmd.Parameters["@ENTRY_BY"].Value =UserID;
				cmd.Parameters["@Rejection_Reason"].Value =RejectionReason;

				SqlParameter outParameter = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter.Direction = ParameterDirection.Output; 
				cmd.Parameters.Add(outParameter);

				outParameter = new SqlParameter("@RET_MSG",SqlDbType.VarChar,256);					
				outParameter.Direction = ParameterDirection.Output; 
				cmd.Parameters.Add(outParameter);	
				
				SqlDataAdapter da = new SqlDataAdapter(cmd);			
				da.Fill(ds);

				retVal=cmd.Parameters["@RET_VALUE"].Value.ToString();	
				retMsg=cmd.Parameters["@RET_MSG"].Value.ToString();	
 
				if(retVal=="TRUE")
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
		


		public DataSet GetKYCRejectionReceipt(
			string Mode,
			string Status,
			decimal FromKRAAckId,
			decimal ToKRAAckId,
			string FromBoKYCRefNo,
			string ToBoKYCRefNo,
			string CSVBoRefNoDateRemark,
			string UserId,
			DateTime EntryFromDt,
			DateTime EntryToDt,
			DateTime RecvdOnFrom,
			DateTime RecvdOnTo,
			int CurPage,
			int PgSize,
			ref int TotalRec,
			ref string RetVal,
			ref string RetMsg
			)
		{
			try
			{
				SqlConnection sqlCon;
				sqlCon = new SqlConnection();
				DataSet ds_KYC;
				SqlDataAdapter DtAdap;
				SqlCommand sqlCmd = new SqlCommand("PRC_ManageKYCRejectionReceipt",this.mConnNSDL);
				sqlCmd = Util.SetTimeOut(sqlCmd);

				sqlCmd.Parameters.Add(new SqlParameter("@MODE",SqlDbType.VarChar,30));

				sqlCmd.Parameters.Add(new SqlParameter("@BO_REF_NO_FROM",SqlDbType.VarChar,35));
				sqlCmd.Parameters.Add(new SqlParameter("@BO_REF_NO_TO",SqlDbType.VarChar,35));

				sqlCmd.Parameters.Add(new SqlParameter("@KRA_ACK_ID_FROM",SqlDbType.Decimal));
				sqlCmd.Parameters.Add(new SqlParameter("@KRA_ACK_ID_TO",SqlDbType.Decimal));

				sqlCmd.Parameters.Add(new SqlParameter("@ENTRY_DATE_FROM",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@ENTRY_DATE_TO",SqlDbType.DateTime));

				sqlCmd.Parameters.Add(new SqlParameter("@REJ_RECEIPT_DATE_FROM",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@REJ_RECEIPT_DATE_TO",SqlDbType.DateTime));

				sqlCmd.Parameters.Add(new SqlParameter("@CSV_BOREFNO_DATE_REMARKS",SqlDbType.VarChar,8000));
				sqlCmd.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));

				sqlCmd.Parameters.Add(new SqlParameter("@STATUS",SqlDbType.VarChar,10));
				
				sqlCmd.Parameters.Add(new SqlParameter("@CURRENTPAGE",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@PAGESIZE",SqlDbType.Int));

				SqlParameter outParameter = new SqlParameter("@TOTALRECS",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter);

				outParameter = new SqlParameter("@RET_VAL",SqlDbType.VarChar,5);
				outParameter.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter);

				outParameter = new SqlParameter("@RET_MSG",SqlDbType.VarChar,225);
				outParameter.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter);
				
				sqlCmd.Parameters["@MODE"].Value = Mode;

				if(FromBoKYCRefNo!= "")
					sqlCmd.Parameters["@BO_REF_NO_FROM"].Value=FromBoKYCRefNo;
				else
					sqlCmd.Parameters["@BO_REF_NO_FROM"].Value=DBNull.Value;

				if(ToBoKYCRefNo != "")
					sqlCmd.Parameters["@BO_REF_NO_TO"].Value=ToBoKYCRefNo;
				else
					sqlCmd.Parameters["@BO_REF_NO_TO"].Value=DBNull.Value;
				
				if(FromKRAAckId!= 0)
					sqlCmd.Parameters["@KRA_ACK_ID_FROM"].Value=FromKRAAckId;
				else
					sqlCmd.Parameters["@KRA_ACK_ID_FROM"].Value=DBNull.Value;

				if(ToKRAAckId != 0)
					sqlCmd.Parameters["@KRA_ACK_ID_TO"].Value=ToKRAAckId;
				else
					sqlCmd.Parameters["@KRA_ACK_ID_TO"].Value=DBNull.Value;
				
				if(EntryFromDt== System.DateTime.MinValue)
					sqlCmd.Parameters["@ENTRY_DATE_FROM"].Value = System.DBNull.Value;
				else
					sqlCmd.Parameters["@ENTRY_DATE_FROM"].Value = EntryFromDt; 

				if(EntryToDt == System.DateTime.MinValue)
					sqlCmd.Parameters["@ENTRY_DATE_TO"].Value = System.DBNull.Value;
				else
					sqlCmd.Parameters["@ENTRY_DATE_TO"].Value = EntryToDt.ToString("yyyy-MM-dd");


				if(RecvdOnFrom== System.DateTime.MinValue)
					sqlCmd.Parameters["@REJ_RECEIPT_DATE_FROM"].Value = System.DBNull.Value;
				else
					sqlCmd.Parameters["@REJ_RECEIPT_DATE_FROM"].Value = RecvdOnFrom; 

				if(RecvdOnTo == System.DateTime.MinValue)
					sqlCmd.Parameters["@REJ_RECEIPT_DATE_TO"].Value = System.DBNull.Value;
				else
					sqlCmd.Parameters["@REJ_RECEIPT_DATE_TO"].Value = RecvdOnTo;

				if(CSVBoRefNoDateRemark != "")
					sqlCmd.Parameters["@CSV_BOREFNO_DATE_REMARKS"].Value=CSVBoRefNoDateRemark;
				else
					sqlCmd.Parameters["@CSV_BOREFNO_DATE_REMARKS"].Value=DBNull.Value;

				if(UserId != "")
					sqlCmd.Parameters["@USER_ID"].Value=UserId;
				else
					sqlCmd.Parameters["@USER_ID"].Value=DBNull.Value;

				sqlCmd.Parameters["@STATUS"].Value= Status;
			
				
				sqlCmd.Parameters["@PAGESIZE"].Value = PgSize;
				sqlCmd.Parameters["@CURRENTPAGE"].Value = CurPage;

				sqlCmd.CommandType=CommandType.StoredProcedure;
				
				ds_KYC = new DataSet();
				DtAdap = new SqlDataAdapter(sqlCmd);
				DtAdap.Fill(ds_KYC,"KYC_REJECTION");

				if(sqlCmd.Parameters["@TOTALRECS"].Value.ToString() != "")
					TotalRec = System.Int32.Parse(sqlCmd.Parameters["@TOTALRECS"].Value.ToString()) ;								
						

				RetVal=sqlCmd.Parameters["@RET_VAL"].Value.ToString();	
				RetMsg=sqlCmd.Parameters["@RET_MSG"].Value.ToString();	

				if (ds_KYC.Tables[0].Rows.Count == 0)
				{
					mLastError = "No Records Found";
					return null;
				}
				return ds_KYC;
			}
			catch(Exception ex)
			{			
				this.mLastError = ex.Message ;
				return null;
			}
		}

		public string getBoStatus(string BoStatus,string kraCode)
		{
			string status="";
			try
			{
				if(kraCode=="1")//NDML
				{
					switch(BoStatus)
					{
						case "1001":
							status = "Captured At BO";
							break;
						case "1002":
							status = "Released at BO";
							break;
						case "1003":
							status = "Cancelled at BO";
							break;
						case "1004":
							status = "Exported to KRA";
							break;
						case "1006":
							status = "Rejected by KRA Import";
							break;
						case "1007":
							status = "Captured at KRA";
							break;
						case "1008":
							status = "Modified";
							break;
						case "1009":
							status = "Modification Released ";
							break;
						case "1010":
							status = "Pending For Second/HO Authorisation";
							break;
						case "1013":
							status = "Rejected at BO";
							break;

						default :
							status = "New";
							break;
					}
				}
				else//CVL-KRA
				{
					switch(BoStatus)
					{
						case "1001":
							status = "Captured At BO";
							break;
						case "1002":
							status = "Released at BO";
							break;
						case "1003":
							status = "Cancelled at BO";
							break;
						case "1004":
							status = "Exported to KRA";
							break;
						case "1006":
							status = "Rejected by KRA Import";
							break;
						case "1007":
							status = "Captured at KRA";
							break;
						case "1008":
							status = "Modified";
							break;
						case "1009":
							status = "Modification Released ";
							break;
						case "1010":
							status = "Pending For Second/HO Authorisation";
							break;
						case "1013":
							status = "Rejected at BO";
							break;

						default :
							status = "New";
							break;
					}
				}
				return status;
			}
			catch(Exception ex)
			{
			this.mLastError = ex.Message ;
			return status;
			}
		}
		public DataSet GetHolderInfo(string acctID)
		{
			DataSet ds=new DataSet();
			try
			{
				SqlConnection oConnection = this.mConnNSDL;
				SqlCommand cmd = new SqlCommand("PRC_KYC_GET_HOLDER_INFO",oConnection);
				cmd.CommandType =CommandType.StoredProcedure;
				
				cmd.Parameters.Add(new SqlParameter("@ACCT_ID",SqlDbType.VarChar,35));
				cmd.Parameters["@ACCT_ID"].Value =acctID;
				
				SqlDataAdapter da = new SqlDataAdapter(cmd);			
				da.Fill(ds);
				return ds;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message; 
				ds=null;
				return ds;		
			}
		}
		public string getKYC_Status(string kyc_Status,string kra_Code)
		{
			try
			{
				if(kyc_Status=="")
					kyc_Status="-1";//DBNull.Value.ToString();
				SqlConnection oConnection = this.mConnNSDL;
				SqlCommand cmd = new SqlCommand("SELECT [DESCRIPTION] FROM KYC_STATUS_MASTER WHERE KYC_STATUS_CODE ='"+kyc_Status+"' AND KRA_CODE= "+kra_Code,oConnection);
				kyc_Status=Convert.ToString(cmd.ExecuteScalar());
				if(kyc_Status=="")
					return "";
				else
					return kyc_Status;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message; 
				return "";		
			}
		}
        public string GetNextBoRefNo(string BoRefNo)
        {
            try
            {
                int Status = 1001;
                SqlConnection oConnection = this.mConnNSDL;
                SqlCommand cmd = new SqlCommand("select min(cast(BO_KYC_REFERENCE_NO as int)) from tmp_KYC_holder_info where BO_KYC_REFERENCE_NO >" + BoRefNo + " AND BO_STATUS=  "+Status, oConnection);
                string RefNo = Convert.ToString(cmd.ExecuteScalar());
                return RefNo;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return "";		
            }
        }
        public string GetMAXBoRefNo()
        {
            try
            {
                int Status = 1001;
                SqlConnection oConnection = this.mConnNSDL;
                SqlCommand cmd = new SqlCommand("select max(cast(BO_KYC_REFERENCE_NO as int)) from tmp_KYC_holder_info where BO_STATUS=  " + Status, oConnection);
                string RefNo = Convert.ToString(cmd.ExecuteScalar());
                return RefNo;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return "";
            }
        }
        public string GetMINBoRefNo()
        {
            try
            {
                int Status = 1001;
                SqlConnection oConnection = this.mConnNSDL;
                SqlCommand cmd = new SqlCommand("select MIN(cast(BO_KYC_REFERENCE_NO as int)) from tmp_KYC_holder_info where BO_STATUS=  " + Status, oConnection);
                string RefNo = Convert.ToString(cmd.ExecuteScalar());
                return RefNo;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return "";
            }
        }
        public string GetPreviousBoRefNo(string BoRefNo)
        {
            try
            {
                int Status = 1001;
                SqlConnection oConnection = this.mConnNSDL;
                SqlCommand cmd = new SqlCommand("select MAX(cast(BO_KYC_REFERENCE_NO as int)) from tmp_KYC_holder_info where BO_KYC_REFERENCE_NO <" + BoRefNo + " AND BO_STATUS=  " + Status, oConnection);
                string RefNo = Convert.ToString(cmd.ExecuteScalar());
                return RefNo;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return "";
            }

        }
		public void InsertKYCMapping(string AcctID,string HolderIndicator,string BoKycRefNo,string EntryBy)
		{
			try
			{
				SqlConnection oConnection = this.mConnNSDL;
				SqlCommand cmd = new SqlCommand("Delete from KYC_CLIENT_MAPPING where ACCT_ID= "+AcctID+" and BO_KYC_REFERENCE_NO="+BoKycRefNo+" and HOLDER_INDICATOR="+HolderIndicator,oConnection);
				cmd.ExecuteNonQuery();

				SqlCommand cmd1 = new SqlCommand("Insert into KYC_CLIENT_MAPPING values('"+AcctID+"',"+HolderIndicator+",'"+BoKycRefNo+"','"+EntryBy+"','"+DateTime.Now.ToShortDateString()+"')",oConnection);
				int i=cmd1.ExecuteNonQuery();
				 
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message; 										
			}
		}
		public DataTable GetKRATypes()
		{
			try
			{
				DataSet ds=new DataSet();
				SqlConnection oConnection = this.mConnNSDL;
				SqlCommand sqlcomm = new SqlCommand("PRC_KYC_GETALLOWEDAGENCIES",oConnection);
				sqlcomm.CommandType = CommandType.StoredProcedure;
				SqlDataAdapter sqlAdapt=new SqlDataAdapter(sqlcomm);
				sqlAdapt.Fill(ds);  
				return ds.Tables[0];
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message; 		
				return null;
			}
		}

        //Added by Chandni 2-2-2017

        public System.Data.DataSet GetDocDetails()
        {
            try
            {
                DataSet ds = new DataSet();
                SqlConnection sqlcon = this.mConnNSDL;
                SqlCommand oCmd = new SqlCommand("Select DOC_CODE, (DOC_DESCRIPTION+ ' ('+DOC_CODE+')') as DOC_DESCRIPTION  from KYC_DOCUMENT_TYPE_MASTER order by cast(DOC_CODE as int)", sqlcon);
                SqlDataAdapter ad = new SqlDataAdapter(oCmd);
                ad.Fill(ds);
                DataRow dr = ds.Tables[0].NewRow();
                dr["DOC_CODE"] = -1;
                dr["DOC_DESCRIPTION"] = "select";
                ds.Tables[0].Rows.InsertAt(dr, 0);
                return ds;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + "[" + ex.StackTrace + "]";
                throw ex;
            }
        }
        public bool SaveImageDetails(string BoReferNo, string ImageTypes, string ImagePath, string UserId, string DocFileType, string TokenNo, ref string retVal, ref string retMsg)
        {
            FileStream FileReader = null;
            byte[] image = null;
           
            try
            {
                FileReader = new FileStream(ImagePath, FileMode.Open);
                int len = Convert.ToInt32(FileReader.Length);
                image = new byte[len];
                FileReader.Read(image, 0, len - 1);
               
            }
            
            finally
            {
                if (FileReader != null)
                    FileReader.Close();
            }
            FileInfo fInfo = new FileInfo(ImagePath);
            try
            {
                SqlConnection oConnection = this.mConnNSDL;
                SqlCommand sqlcomm = new SqlCommand("PRC_IMAGE_UPLOAD_DETAILS", oConnection);
                sqlcomm.CommandType = CommandType.StoredProcedure;
                DataTable dt = new DataTable();

                SqlParameter Param;

                Param = new SqlParameter("@BoKYCReferNo", SqlDbType.VarChar, 10);
                Param.Value = BoReferNo;
                sqlcomm.Parameters.Add(Param);

                Param = new SqlParameter("@DocType", SqlDbType.Int);
                Param.Value = ImageTypes;
                sqlcomm.Parameters.Add(Param);

                Param = new SqlParameter("@DocImage", SqlDbType.Image);
                Param.Value = image;
                sqlcomm.Parameters.Add(Param);

                Param = new SqlParameter("@LastModifiedBy", SqlDbType.VarChar, 8);
                Param.Value = UserId;
                sqlcomm.Parameters.Add(Param);

                Param = new SqlParameter("@ModifiedDate", SqlDbType.DateTime);
                Param.Value = DateTime.Now;
                sqlcomm.Parameters.Add(Param);


                Param = new SqlParameter("@FileType", SqlDbType.VarChar, 30);
                Param.Value = DocFileType;
                sqlcomm.Parameters.Add(Param);

                Param = new SqlParameter("@PROCESS_TOKEN_NO", SqlDbType.VarChar, 35);
                Param.Value = TokenNo;
                sqlcomm.Parameters.Add(Param);

                SqlParameter outParameter = new SqlParameter("@RETVAL", SqlDbType.VarChar, 5);
                outParameter.Direction = ParameterDirection.Output;
                sqlcomm.Parameters.Add(outParameter);

                SqlParameter outParameter1 = new SqlParameter("@RETMSG", SqlDbType.VarChar, 256);
                outParameter1.Direction = ParameterDirection.Output;
                sqlcomm.Parameters.Add(outParameter1);

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(sqlcomm);
                sqlcomm = Util.SetTimeOut(sqlcomm);
                oDbAdptr.Fill(dt);

                retVal = outParameter.Value.ToString();
                retMsg = outParameter1.Value.ToString();

                if (retVal == "TRUE")
                    return true;
                
                else
                    return false;
              

                //if (sqlcomm.Connection.State == ConnectionState.Broken || sqlcomm.Connection.State == ConnectionState.Closed)
                //    sqlcomm.Connection.Open();
             //   sqlcomm.ExecuteNonQuery();
            }
            catch (Exception ex)
            {
               this.mLastError = ex.Message;
               return false;
            }
            
        }

        public void DeleteImageDetails(string TokenNo, string ImageTypes, string BoReferenceNo)
        {
            try
            {
                SqlConnection oConnection = this.mConnNSDL;
                DataSet ds = new DataSet();
                //SqlCommand cmd = new SqlCommand("Delete from KYC_TMPPROCESS_IMAGE_UPLOAD_DETAILS where DOC_TYPE= " + ImageTypes + " and PROCESS_TOKEN_NO=" + TokenNo , oConnection);
                //cmd.ExecuteNonQuery();

                //SqlCommand cmd1 = new SqlCommand("Delete from KYC_TMP_IMAGE_UPLOAD_DETAILS where DOC_TYPE= " + ImageTypes + " and PROCESS_TOKEN_NO=" + TokenNo, oConnection);
                //cmd1.ExecuteNonQuery();

                SqlCommand sqlcomm = new SqlCommand("PRC_KYC_GET_IMAGE_DETAILS", oConnection);
                sqlcomm.CommandType = CommandType.StoredProcedure;


                SqlParameter Param;
                Param = new SqlParameter("@BoKYCReferNo", SqlDbType.VarChar, 10);
                Param.Value = BoReferenceNo;
                sqlcomm.Parameters.Add(Param);

                Param = new SqlParameter("@DocType", SqlDbType.Int);
                Param.Value = ImageTypes;
                sqlcomm.Parameters.Add(Param);

                Param = new SqlParameter("@PROCESS_TOKEN_NO", SqlDbType.VarChar, 35);
                Param.Value = TokenNo;
                sqlcomm.Parameters.Add(Param);


                Param = new SqlParameter("@ImgRequest", SqlDbType.VarChar, 35);
                Param.Value = "Delete";
                sqlcomm.Parameters.Add(Param);

                sqlcomm.ExecuteNonQuery();
                
               

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                 
            }
        }
        public DataSet GetImageData(string TokenNo, string BoReferNo, ref string retVal, ref string retMsg)//BoReferNo
        {
            try
            {
                SqlConnection oConnection = this.mConnNSDL;
                DataSet ds = new DataSet();

                SqlCommand sqlcomm = new SqlCommand("PRC_KYC_GET_IMAGE_DETAILS", oConnection);
                sqlcomm.CommandType = CommandType.StoredProcedure;


                SqlParameter Param;
                Param = new SqlParameter("@BoKYCReferNo", SqlDbType.VarChar, 10);
                Param.Value = BoReferNo;
                sqlcomm.Parameters.Add(Param);

              
                Param = new SqlParameter("@PROCESS_TOKEN_NO", SqlDbType.VarChar, 35);
                Param.Value = TokenNo;
                sqlcomm.Parameters.Add(Param);


                Param = new SqlParameter("@ImgRequest", SqlDbType.VarChar, 35);
                Param.Value = "GetImageDetails";
                sqlcomm.Parameters.Add(Param);



                SqlParameter outParameter = new SqlParameter("@RetVal", SqlDbType.VarChar, 5);
                outParameter.Direction = ParameterDirection.Output;
                sqlcomm.Parameters.Add(outParameter);

                outParameter = new SqlParameter("@RetMsg", SqlDbType.VarChar, 256);
                outParameter.Direction = ParameterDirection.Output;
                sqlcomm.Parameters.Add(outParameter);


                SqlDataAdapter oDbAdptr = new SqlDataAdapter(sqlcomm);
                oDbAdptr.Fill(ds);

                retVal = sqlcomm.Parameters["@RetVal"].Value.ToString();
                retMsg = sqlcomm.Parameters["@RetMsg"].Value.ToString();
 
                return ds;

 
            }
            catch (Exception ex)
            {
                //this.LastError = ex.Message;
                return null;
            }
        }
        //End
		public bool isKYCAllow()
		{
			try
			{
				SqlConnection oConnection = this.mConn;
				SqlCommand cmd = new SqlCommand("SELECT VALUE FROM KEY_VALUE WHERE [KEY] ='KRA_SUPPORT'",oConnection);
				string strKyc=Convert.ToString(cmd.ExecuteScalar());
				if(strKyc.ToUpper()=="TRUE")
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

        public System.Data.DataSet GetIPVofficerDetails()
        {
            try
            {
                DataSet ds = new DataSet();
                SqlConnection sqlcon = this.mConnNSDL;
                SqlCommand oCmd = new SqlCommand("select * from CKYC_IPV_OFFICER_INFO", sqlcon);
                SqlDataAdapter ad = new SqlDataAdapter(oCmd);
                ad.Fill(ds);
                //DataRow dr = ds.Tables[0].NewRow();
                //dr["DOC_CODE"] = -1;
                //dr["DOC_DESCRIPTION"] = "select";
                //ds.Tables[0].Rows.InsertAt(dr, 0);
                return ds;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + "[" + ex.StackTrace + "]";
                throw ex;
            }
        }
    }
}

