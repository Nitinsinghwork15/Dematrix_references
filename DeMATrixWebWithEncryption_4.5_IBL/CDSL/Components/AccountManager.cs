using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Data.SqlClient;  
using System.Collections.Specialized ;  
using System.Data ;
using System.IO;
using eDPBOS.CDSL;  
using System.Drawing.Imaging;

namespace eDPBOS.CDSL
{ 	
	public enum PURPOSE_CODE
	{
		FIRST_HOLDERS_POA_INFORMATION= 5,
		FOURTH_HOLDER_INFORMATION= 4,
		NOMINEE_INFORMATION =6,
		NOMINEES_GUARDIAN_INFORMATION= 8,
		GUARDIAN_INFORMATION=7,
		CORPORATE_REGD_OFFICE_INFORMATION=9,
		NRI_INFORMATION_FOREIGN=10,
		NRI_INFORMATION_LOCAL=11,
		PERMANENT_ADDRESS_INFORMATION=12,
		CORPORATE_OFFICE_ADDRESS_INFORMATION=15	
	}

	public class SignatureDetails
	{
				
		string mAcctId;
		string mClientId;
		string mSigType;
		byte[] mSigBytes;
		string mRemarks;
		int mImageSrcNo;
		string mFileExtension;
		System.Drawing.Image img;
		string mLastError;
		string TmpDir;
		public string Temp_Directory
		{
			get	{ return TmpDir; }
			set	{ TmpDir = value;}
		}

		public string AcctId
		{
			get	{ return mAcctId; }
			set	{ mAcctId = value;}
		}
		public string ClientId
		{
			get	{ return mClientId; }
			set	{ mClientId = value;}
		}
		public string SigType
		{
			get	{ return mSigType; }
			set	{ mSigType = value;}
		}
		public byte[] SigBytes
		{
			get	{ return mSigBytes; }
			set	{ mSigBytes = value;}
		}
		public string Remarks
		{
			get	{ return mRemarks; }
			set	{ mRemarks = value;}
		}
		public int ImageSrcNo
		{
			get	{ return mImageSrcNo; }
			set	{ mImageSrcNo = value;}
		}
		public string FileExtension
		{
			get	{ return mFileExtension; }
			set	{ mFileExtension = value;}
		}	
		public System.Drawing.Image SignImage
		{
			get	{ return img; }
			set	{ img = value;}
		}
		public string GetLastError
		{
			get	{ return mLastError; }
			set	{ mLastError = value;}
		}

		public int GetFrameCount()
		{
			try
			{
				Guid objGuid=img.FrameDimensionsList[0];
				FrameDimension objDimension=new FrameDimension(objGuid);
				return img.GetFrameCount(objDimension);
			}
			catch(Exception ex)
			{
				mLastError=ex.Message+ex.StackTrace;
				return 0;
			}
		}
				
		public string GetImgaePage( string fileName,int CurrPage)
		{

			try
			{
				//img.Save(@"c:\ajaytif.tif");
				Guid objGuid=img.FrameDimensionsList[0];
				FrameDimension objDimension=new FrameDimension(objGuid);
				System.Drawing.Imaging.Encoder enc=System.Drawing.Imaging.Encoder.Compression;
				img.SelectActiveFrame(objDimension,CurrPage);
				EncoderParameters ep=new EncoderParameters(1);
				ep.Param[0]=new EncoderParameter(enc,(long)EncoderValue.CompressionNone);
				ImageCodecInfo info=GetEncoderInfo("image/png");
				fileName = TmpDir + @fileName +"_"+CurrPage.ToString()+ ".png";
				img.Save(fileName,info,ep);
				return fileName;
			}
			catch(Exception ex)
			{
				mLastError=ex.Message+ex.StackTrace;
				return null;
			}

		}

		private ImageCodecInfo GetEncoderInfo(string mimeType)
		{
			ImageCodecInfo[] encoders=ImageCodecInfo.GetImageEncoders();
			for (int j=0;j<encoders.Length;j++)
			{
				if (encoders[j].MimeType==mimeType)
					return encoders[j];
			}
			
			throw new Exception( mimeType + " mime type not found in ImageCodecInfo" );
		}
		
	}	

	public class SlipDetails
	{
				
		Decimal mSlipNo;
		string mClientId;
		string mInstCode;
		byte[] mSigBytes;
		string mRemarks;
		string mSlipSeries;
		string mFileExtension;
		DateTime mScanOn;
		DateTime mAuthOn;
		string mScanBy;
		string mAuthBy;
		int mStatus;
		string mOperation;
		int mSlipId;
		string mImageFileName;

		public Decimal SlipNo
		{
			get	{ return mSlipNo; }
			set	{ mSlipNo = value;}
		}
		public string ClientId
		{
			get	{ return mClientId; }
			set	{ mClientId = value;}
		}
		public string InstCode
		{
			get	{ return mInstCode; }
			set	{ mInstCode = value;}
		}
		public byte[] SigBytes
		{
			get	{ return mSigBytes; }
			set	{ mSigBytes = value;}
		}
		public string Remarks
		{
			get	{ return mRemarks; }
			set	{ mRemarks = value;}
		}
		public string SlipSeries
		{
			get	{ return mSlipSeries; }
			set	{ mSlipSeries = value;}
		}
		public string FileExtension
		{
			get	{ return mFileExtension; }
			set	{ mFileExtension = value;}
		}	
	
		public DateTime ScanOn
		{
			get	{ return mScanOn; }
			set	{ mScanOn = value;}
		}
		public DateTime AuthOn
		{
			get	{ return mAuthOn; }
			set	{ mAuthOn = value;}
		}
		public string ScanBy
		{
			get	{ return mScanBy; }
			set	{ mScanBy = value;}
		}
		public string AuthBy
		{
			get	{ return mAuthBy; }
			set	{ mAuthBy = value;}
		}
		public int Status
		{
			get	{ return mStatus; }
			set	{ mStatus = value;}
		}
		public string Operation
		{
			get	{ return mOperation; }
			set	{ mOperation = value;}
		}
		public int SlipId
		{
			get	{ return mSlipId; }
			set	{ mSlipId = value;}
		}
		public string ImageFileName
		{
			get	{ return mImageFileName; }
			set	{ mImageFileName = value;}
		}
		

	}	
	
	public class IPVDetails
	{
		
		string mAcctId;
		string mClientId;		
		string mHolderIndicator;	
		string mHolderName;	
		string mPAN;	
		byte[] mSigBytes;
		string mRemarks;
		string mIPVType;
		string mFileExtension;
		DateTime mEntryOn;
		DateTime mAuthOn;
		string mOpID;
		string mEntryBy;
		string mAuthBy;					
		string mIPVImageFileName;	
		
		public string AcctId
		{
			get	{ return mAcctId; }
			set	{ mAcctId = value;}
		}
		public string ClientId
		{
			get	{ return mClientId; }
			set	{ mClientId = value;}
		}		
		public string HolderIndicator
		{
			get	{ return mHolderIndicator; }
			set	{ mHolderIndicator = value;}
		}		
		public string HolderName
		{
			get	{ return mHolderName; }
			set	{ mHolderName = value;}
		}		
		public string PAN
		{
			get	{ return mPAN; }
			set	{ mPAN = value;}
		}		
		public byte[] SigBytes
		{
			get	{ return mSigBytes; }
			set	{ mSigBytes = value;}
		}
		public string Remarks
		{
			get	{ return mRemarks; }
			set	{ mRemarks = value;}
		}		
		public string IPVType
		{
			get	{ return mIPVType; }
			set	{ mIPVType = value;}
		}		
		public string FileExtension
		{
			get	{ return mFileExtension; }
			set	{ mFileExtension = value;}
		}	
		public string OpID
		{
			get	{ return mOpID; }
			set	{ mOpID = value;}
		}
		public DateTime EntryOn
		{
			get	{ return mEntryOn; }
			set	{ mEntryOn = value;}
		}
		public DateTime AuthOn
		{
			get	{ return mAuthOn; }
			set	{ mAuthOn = value;}
		}
		public string EntryBy
		{
			get	{ return mEntryBy; }
			set	{ mEntryBy = value;}
		}
		public string AuthBy
		{
			get	{ return mAuthBy; }
			set	{ mAuthBy = value;}
		}		
		public string IPVImageFileName
		{
			get	{ return mIPVImageFileName; }
			set	{ mIPVImageFileName = value;}
		}
		

	}	
	/// <summary>
	/// Used for returning response code from release account method
	/// </summary>
	struct  AccountResponse  
	{
		public string clientId ;		 	
		public string retMessage  ;
	}
	/// <summary>
	/// Summary description for AccountManager.
	/// </summary>
	
	public class AccountManager : CDSLComponent 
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
		public const int PENDING_FOR_DOUBLE_AUTHORISATION =1011;
		public const int MODIFIED_EXPORTED_TO_DPM=1010;
		
		
		public const string TYPE_NOMINEE = "N";
		public const string TYPE_GUARDIAN = "G";
		public const string TYPE_NONE = "";
		#endregion
		private System.ComponentModel.Container components = null;		
		#region // genereal database fields 
		#endregion

		public const string  ACCOUNT_TYPE_INDIVIDUAL = "00";   
		public const string ACCOUNT_TYPE_CORPORATE  = "01";  
		public const string ACCOUNT_TYPE_CLEARING_MEMBER  = "02";   

		public const int CATEGORYCODE_HOUSE_BENEFICIARY = 1 ;
		public const int CATEGORYCODE_NONHOUSE_BENEFICIARY = 2 ;		
		
        private System.Data.SqlClient.SqlConnection mConn;
        private System.Data.SqlClient.SqlConnection mConnCDSL;
        private System.Data.SqlClient.SqlConnection mConnNSDL;


        public System.Data.SqlClient.SqlConnection ConnNsdl
        {
            get { return (this.mConnNSDL); }
            set { this.mConnNSDL = value; }
        }
		public  System.Data.SqlClient.SqlConnection dataConnection 
		{
			get {return(this.mConn );}
			set {mConn = value ;}
		}

		protected ArrayList mDocumentRecieved   = new ArrayList() ;
		
		public ArrayList oDocumentRecieved
		{
			get{return (this.mDocumentRecieved  );	}
			set{this.mDocumentRecieved = value ; }				
		}

		public ArrayList ModTypeToArrayList(int tempModCode)
		{
			this.mDocumentRecieved  =   this.ModificationTypeToArrayList(tempModCode);
			return mDocumentRecieved;
		}
 
		public DataSet GetBranchUpdationDetails(string sClientId,string sBranchCode,int currentPage, int pageSize,		
			ref int totalRecs)
		{
			try
			{
				SqlCommand oCmdDetails = new SqlCommand("SearchBranchUpdationDetails",this.mConnCdsl);
				oCmdDetails.CommandType  = CommandType.StoredProcedure;
													
				oCmdDetails.Parameters.Add(new SqlParameter("@CLIENTID",SqlDbType.VarChar,16 ));
				oCmdDetails.Parameters.Add(new SqlParameter("@BRANCHCODE",SqlDbType.VarChar,6));

				oCmdDetails.Parameters.Add(new SqlParameter("@CURRENTPAGE",SqlDbType.Int));			
				oCmdDetails.Parameters.Add(new SqlParameter("@PAGESIZE",SqlDbType.Int ));
				
				SqlParameter outParameter = new SqlParameter("@TOTALRECS",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdDetails.Parameters.Add(outParameter);					
				if(sClientId != "")			
					oCmdDetails.Parameters["@CLIENTID"].Value  = sClientId.Trim();
				else
					oCmdDetails.Parameters["@CLIENTID"].Value = System.DBNull.Value;

				if(sBranchCode != "")
					oCmdDetails.Parameters["@BRANCHCODE"].Value =sBranchCode;
				else
					oCmdDetails.Parameters["@BRANCHCODE"].Value = System.DBNull.Value;
				
				oCmdDetails.Parameters["@CurrentPage"].Value = currentPage;
				oCmdDetails.Parameters["@PageSize"].Value = pageSize;
			
				SqlDataAdapter dtApt=new SqlDataAdapter (oCmdDetails);
				DataSet ds=new DataSet(); 
				dtApt.Fill(ds,"BRANCH");
				if(oCmdDetails.Parameters["@TotalRecs"].Value != System.DBNull.Value)
					totalRecs = System.Int32.Parse(oCmdDetails.Parameters["@TotalRecs"].Value.ToString()) ;								
				return ds;

			}
			catch(Exception ex)
			{
				this.mLastError += ex.Message ; 										
				return null;
			}
		}


		public bool updateBranchCodeForClient(decimal clientId , string oldBranchCode,string newBranchCode,string entryBy, DateTime entryOn, string Remarks,ref string retValue)
		{	
			System.Data.SqlClient.SqlCommand  oCommand = new SqlCommand("updateBranchForClientId", this.mConnCdsl);
			oCommand.CommandType  = System.Data.CommandType.StoredProcedure;                            			
			try
			{	
				SqlParameter outParameter = new SqlParameter("@retVal",SqlDbType.VarChar);					
				outParameter.Direction = ParameterDirection.Output;
				outParameter.Size = 2000;
 				
				oCommand.Parameters.Add(outParameter);	

				SqlParameter outParameter1 = new SqlParameter("@retMsg",SqlDbType.VarChar);					
				outParameter1.Direction = ParameterDirection.Output;
				outParameter1.Size = 100;

				oCommand.Parameters.Add(outParameter1);	

				oCommand.Parameters.Add(new SqlParameter("@clientId",SqlDbType.Decimal));
				oCommand.Parameters.Add(new SqlParameter("@oldBranchCode",SqlDbType.VarChar));
				oCommand.Parameters.Add(new SqlParameter("@newBranchCode",SqlDbType.VarChar));
				oCommand.Parameters.Add(new SqlParameter("@entryBy",SqlDbType.VarChar));								
				oCommand.Parameters.Add(new SqlParameter("@entryOn",SqlDbType.DateTime));
				oCommand.Parameters.Add(new SqlParameter("@Remarks",SqlDbType.VarChar,50));

				oCommand.Parameters["@clientId"].Value = clientId ;
				oCommand.Parameters["@oldBranchCode"].Value  =  oldBranchCode ;
				oCommand.Parameters["@newBranchCode"].Value  =  newBranchCode ;
				oCommand.Parameters["@entryBy"].Value  = entryBy ;
				if (entryOn != DateTime.MinValue)
					oCommand.Parameters["@entryOn"].Value  = entryOn ;								
				else
					oCommand.Parameters["@entryOn"].Value  = System.DBNull.Value;

				if (Remarks != "")
					oCommand.Parameters["@Remarks"].Value  = Remarks ;
				else
					oCommand.Parameters["@Remarks"].Value  = System.DBNull.Value ;

				oCommand.ExecuteNonQuery();				

				string ProcRetVal = oCommand.Parameters["@retVal"].Value.ToString();
				string ProcRetMsg = oCommand.Parameters["@retMsg"].Value.ToString();
				if (ProcRetVal== "True")
					return true;
				else 
				{
					retValue=ProcRetMsg.Trim();
					throw (new Exception("Error :"+ProcRetVal));
				}
			}
			catch (Exception ex)
			{				
				this.mLastError = ex.Message ; 														
				return false;
			}			

		}

		public bool updateFaxIndemnityForClient(decimal clientId , string oldFaxIndemnity,string newFaxIndemnity,string entryBy, DateTime entryOn ,ref string retValue)
		{	
			System.Data.SqlClient.SqlCommand  oCommand = new SqlCommand("updateFaxIndemnityForClientId", this.mConnCdsl);
			oCommand.CommandType  = System.Data.CommandType.StoredProcedure;                            			
			try
			{	
				SqlParameter outParameter = new SqlParameter("@retVal",SqlDbType.VarChar);					
				outParameter.Direction = ParameterDirection.Output;
				outParameter.Size = 2000;
 				
				oCommand.Parameters.Add(outParameter);	

				SqlParameter outParameter1 = new SqlParameter("@retMsg",SqlDbType.VarChar);					
				outParameter1.Direction = ParameterDirection.Output;
				outParameter1.Size = 100;

				oCommand.Parameters.Add(outParameter1);	

				oCommand.Parameters.Add(new SqlParameter("@clientId",SqlDbType.Decimal));
				oCommand.Parameters.Add(new SqlParameter("@oldFaxIndemnityFlag",SqlDbType.VarChar));
				oCommand.Parameters.Add(new SqlParameter("@newFaxIndemnityFlag",SqlDbType.VarChar));
				oCommand.Parameters.Add(new SqlParameter("@entryBy",SqlDbType.VarChar));								
				oCommand.Parameters.Add(new SqlParameter("@entryOn",SqlDbType.DateTime));
				
				oCommand.Parameters["@clientId"].Value = clientId  ;
				oCommand.Parameters["@oldFaxIndemnityFlag"].Value  =  oldFaxIndemnity ;
				oCommand.Parameters["@newFaxIndemnityFlag"].Value  =  newFaxIndemnity ;
				oCommand.Parameters["@entryBy"].Value  = entryBy ;
				if (entryOn != DateTime.MinValue)
					oCommand.Parameters["@entryOn"].Value  = entryOn ;								
				else
					oCommand.Parameters["@entryOn"].Value  = System.DBNull.Value;
				oCommand.ExecuteNonQuery();				

				string ProcRetVal = oCommand.Parameters["@retVal"].Value.ToString();
				string ProcRetMsg = oCommand.Parameters["@retMsg"].Value.ToString();
				if (ProcRetVal.ToUpper() == "TRUE")
				{
					retValue = ProcRetMsg;
					return true;
				}
				else 
				{
					retValue=ProcRetMsg.Trim();
					throw (new Exception("Error :"+ProcRetVal));
				}
			}
			catch (Exception ex)
			{				
				this.mLastError = ex.Message ; 	
				retValue = ex.Message ;							
				return false;
			}			

		}

	

		public bool UpdatePanDetails(
			string CLIENT_ID,string FIRST_HOLDER_PAN,
			string SECOND_HOLDER_PAN,string THIRD_HOLDER_PAN,string User_ID,string OP_ID,
			string PROOF,string Client_List, ref string RetVal

			)
		{
			try
			{
				SqlCommand oCmdClientAccounts = new SqlCommand("PRC_UPDATEPANDETAILS",this.mConnCdsl);
				oCmdClientAccounts.CommandType  = CommandType.StoredProcedure;
													
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.VarChar ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@FIRST_HOLDER_PAN",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@SECOND_HOLDER_PAN",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@THIRD_HOLDER_PAN",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@User_ID",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@PROOF",SqlDbType.VarChar));			
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@OP_ID",SqlDbType.VarChar,2));			
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@PARA_LIST",SqlDbType.VarChar,1000));			

				SqlParameter outParameter = new SqlParameter("@RETVAL",SqlDbType.VarChar,100);

				
				outParameter.Direction = ParameterDirection.Output; 
				oCmdClientAccounts.Parameters.Add(outParameter);	

				oCmdClientAccounts.Parameters["@CLIENT_ID"].Value  = CLIENT_ID;

				if(FIRST_HOLDER_PAN !="")
					oCmdClientAccounts.Parameters["@FIRST_HOLDER_PAN"].Value  = FIRST_HOLDER_PAN;
				else
					oCmdClientAccounts.Parameters["@FIRST_HOLDER_PAN"].Value  = DBNull.Value;

				if(SECOND_HOLDER_PAN !="")
					oCmdClientAccounts.Parameters["@SECOND_HOLDER_PAN"].Value  = SECOND_HOLDER_PAN;
				else
					oCmdClientAccounts.Parameters["@SECOND_HOLDER_PAN"].Value  = DBNull.Value;

				if(THIRD_HOLDER_PAN !="")
					oCmdClientAccounts.Parameters["@THIRD_HOLDER_PAN"].Value  = THIRD_HOLDER_PAN;
				else
					oCmdClientAccounts.Parameters["@THIRD_HOLDER_PAN"].Value  = DBNull.Value;

				oCmdClientAccounts.Parameters["@User_ID"].Value  = User_ID;

				oCmdClientAccounts.Parameters["@PROOF"].Value  = PROOF;
				oCmdClientAccounts.Parameters["@OP_ID"].Value  = OP_ID;
				oCmdClientAccounts.Parameters["@PARA_LIST"].Value  = Client_List;

				DataSet ds=new DataSet ();
				SqlDataAdapter dtApt=new SqlDataAdapter (oCmdClientAccounts);
				dtApt.Fill(ds);
				RetVal = oCmdClientAccounts.Parameters["@RETVAL"].Value.ToString() ;
				return true;

			}
			catch(Exception ex)
			{
				this.mLastError += ex.Message ; 										
				RetVal=ex.Message;
				return false;
			}
		}

		public  System.Data.DataView GetMobileEmailRelationShipMaster()
		{
			System.Data.DataTable  acTbl  =
				new System.Data.DataTable (); 			
			try
			{	
				string query = "SELECT RELATIVE_CODE , RELATIVE_DESCRIPTION FROM HOLDER_RELATIVE_MASTER WHERE CATEGORY='00' ORDER BY RELATIVE_DESCRIPTION";
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(query,this.mConnCdsl );  
				oDataAdap.Fill(acTbl);	
				DataRow dr= acTbl.NewRow();
				dr["RELATIVE_CODE"]="-";
				dr["RELATIVE_DESCRIPTION"] ="Select"; 
				acTbl.Rows.InsertAt(dr,0);
				System.Data.DataView relations = new System.Data.DataView(acTbl)  ; 						
				return(relations);			
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 										
				return(null);
			}
		}

		public DataSet GetPanDetails
			(
			string FROM_CLIENT_ID,string TO_CLIENT_ID,
			string PAN_NO,string STATUS,string BRANCH, DateTime dtFrom, DateTime dtTo,
			int CURRENTPAGE	,int PAGESIZE,ref int TOTALRECS
			)
		{
			try
			{
				SqlCommand oCmdClientAccounts = new SqlCommand("PRC_GETPANPETAILS",this.mConnCdsl);
				oCmdClientAccounts.CommandType  = CommandType.StoredProcedure;
													
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@FROM_CLIENT_ID",SqlDbType.VarChar ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@TO_CLIENT_ID",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@PAN_NO",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@STATUS",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.DateTime));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.DateTime));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@BRANCH",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@CURRENTPAGE",SqlDbType.Int));			
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@PAGESIZE",SqlDbType.Int ));
				SqlParameter outParameter = new SqlParameter("@TOTALRECS",SqlDbType.Int);

				outParameter.Direction = ParameterDirection.Output; 
				oCmdClientAccounts.Parameters.Add(outParameter);	
			
				if(FROM_CLIENT_ID!="")
				{
					oCmdClientAccounts.Parameters["@FROM_CLIENT_ID"].Value  = FROM_CLIENT_ID;
					oCmdClientAccounts.Parameters["@TO_CLIENT_ID"].Value  = TO_CLIENT_ID;
				}
				else
				{
					oCmdClientAccounts.Parameters["@FROM_CLIENT_ID"].Value  = DBNull.Value;
					oCmdClientAccounts.Parameters["@TO_CLIENT_ID"].Value  = DBNull.Value;
				}

				if(PAN_NO!="")
					oCmdClientAccounts.Parameters["@PAN_NO"].Value  = PAN_NO;
				else
					oCmdClientAccounts.Parameters["@PAN_NO"].Value  = DBNull.Value ;


				oCmdClientAccounts.Parameters["@STATUS"].Value = STATUS;

				if(BRANCH!="")
					oCmdClientAccounts.Parameters["@BRANCH"].Value  = BRANCH;
				else
					oCmdClientAccounts.Parameters["@BRANCH"].Value  = DBNull.Value;
				if(dtFrom==DateTime.MinValue)
				{
					oCmdClientAccounts.Parameters["@FromDate"].Value  = DBNull.Value;
				}
				else
				{
					oCmdClientAccounts.Parameters["@FromDate"].Value  = dtFrom;
				}

				if(dtTo==DateTime.MinValue)
				{
					oCmdClientAccounts.Parameters["@ToDate"].Value  = DBNull.Value;
				}
				else
				{
					oCmdClientAccounts.Parameters["@ToDate"].Value  = dtTo;
				}

				oCmdClientAccounts.Parameters["@CURRENTPAGE"].Value  = CURRENTPAGE;
				oCmdClientAccounts.Parameters["@PAGESIZE"].Value  = PAGESIZE;

				DataSet ds=new DataSet ();
				SqlDataAdapter dtApt=new SqlDataAdapter (oCmdClientAccounts);
				dtApt.Fill(ds,"Client_Pan");
				TOTALRECS = System.Int32.Parse(oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString()) ;
				return ds;
			}
			catch(Exception ex)
			{
				this.mLastError += ex.Message ; 										
				return null;
			}
		}

		/// <summary>
		/// this functin return description for the account status code
		/// </summary>
		/// <param name="status_code"></param>
		/// <returns> Descrion for the status code.
		///		"UNKNOWN STATE" if code not found 
		///		</returns>
		public static string getAcctStatusDescription(int status_code)
		{
			string retVal;
			switch (status_code)
			{
				case  AccountManager.STATE_REGISTERED_AT_BO :
					retVal  = "REGISTERED AT BO";
					break ;					
				case AccountManager.STATE_CAPTURED_AT_BO : 
					retVal  = "CAPTURED AT BO";
					break ;					
				case AccountManager.STATE_RELEASED_AT_BO :
					retVal  = "RELEASED AT BO";
					break ;					
				case AccountManager.CANCELLED_AT_BO :
					retVal  = "CANCELED AT BO";
					break ;					
				case AccountManager.EXPORTED_TO_DPM :
					retVal  = "EXPORTED TO CDAS";
					break ;					
				case AccountManager.REJECTED_BY_DPM_IMPORT :
					retVal  = "REJECTED BY CDAS";
					break ;					
				case AccountManager.CAPTURED_AT_DPM :
					retVal  = "CAPTURED AT CDAS";
					break ;					
				case AccountManager.MODIFIED :
					retVal  = "MODIFIED";
					break ;					
				case AccountManager.MODIFICATION_RELEASED :
					retVal  = "MODIFICATION RELEASED";
					break ;		
				case AccountManager.REJECTED_AT_BO  :
					retVal  = "REJECTED AT BO";
					break ;		
				case AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION :
					retVal  = "PENDING FOR DOUBLE AUTHORISATION";
					break ;		
				case AccountManager.MODIFIED_EXPORTED_TO_DPM :
					retVal  = "MODIFICATION EXPORTED";
					break ;	
				default :
					retVal  = "UNKNOWN STATE";
					break ;
			}
			return retVal;
		}

		public string getCCID(string CMID , string stockEx)
		{
			string sResponse ;
			sResponse = "-1" ;		

			CMID = CMID.Trim(); 
			stockEx = stockEx.Trim(); 

			System.Data.SqlClient.SqlCommand  oCommand = new SqlCommand();
			try
			{							
				if (this.Transaction != null)
					oCommand.Transaction = this.Transaction ;
				oCommand.Connection = this.ConnCdsl ;	

				oCommand.CommandText = "SELECT COUNT(CLEARING_HOUSE_CODE) FROM CM_MASTER WHERE CM_ID = '" +CMID
					+ "' AND EXCHANGE_ID = '" + stockEx+ "'" ;  
				if (oCommand.ExecuteScalar().ToString() != "0")
				{
					oCommand.CommandText = 	"SELECT CLEARING_HOUSE_CODE FROM CM_MASTER WHERE CM_ID = '" +CMID
						+ "' AND EXCHANGE_ID = '" + stockEx+ "'" ;  
					
					sResponse = oCommand.ExecuteScalar().ToString();
					oCommand.Dispose();				
				}
				else 
				{
					sResponse = "-1" ;
				}
				return (sResponse) ;
			}
			catch (Exception ex)			
			{	
				if (this.Transaction != null)
					this.Transaction.Rollback();
				this.mLastError = ex.Message ; 														
				oCommand.Dispose();
				return("-1");
			}

		
		}
		


		public bool IsCM(string bpId)
		{
			bool sResponse ;
			sResponse = false ;
			System.Data.SqlClient.SqlDataReader oRdr = null ; 
			System.Data.SqlClient.SqlCommand  oCommand = new SqlCommand();
			try
			{							
				oCommand.CommandText = 	"SELECT COUNT(CM_ID) FROM CM_MASTER WHERE CM_ID = '" +bpId+ "'";  
				oCommand.Connection = this.ConnCdsl ;	
				////if(this.oTrans !=null )
				////	oCommand.Transaction = this.oTrans ;
				oRdr = oCommand.ExecuteReader();
				int count =0 ;		
				oRdr.Read(); 
				if (oRdr[0]!= System.DBNull.Value)				
					count = System.Int32.Parse( oRdr[0].ToString()); 				
				if (count > 0 )				
					sResponse = true ;
				else 
					sResponse = false;
			
				oRdr.Close(); 
				oCommand.Dispose();				
				return (sResponse) ;
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 										
				oRdr.Close();
				oCommand.Dispose();
				return(false);
			}

		
		}
		

		public bool IsValidClient(Decimal ClientId)
		{
			int count;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = "SELECT COUNT(1) FROM BO_CLIENT_MASTER WHERE CLIENT_ID = " + ClientId.ToString() ;  
				oComm.Connection = this.mConnCdsl ;	
				object obj;
				obj = oComm.ExecuteScalar();
				count = System.Int32.Parse(obj.ToString());
				if (count > 0)
					return true;
				else
					return false;
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 														
				return false;
			}
		}

		public bool CMBelongsStockEx(string CMID ,string stockEx)
		{
			
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try 
			{
				oComm.CommandText = "SELECT COUNT(0) FROM CM_MASTER WHERE CM_ID = '"+CMID+"' AND EXCHANGE_ID = '"+stockEx+"'";
				oComm.Connection = this.mConnCdsl ;	
				if(oComm.ExecuteScalar().ToString() == "0"  )				
					return false;
				else
					return true;			
			}
			catch (Exception ex)
			{				
				this.mLastError = ex.Message ;
				return false ;
			}
		}
		//
		public bool IsValidBranch(string branch)
		{
			bool retVal=false;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = "SELECT COUNT(1) FROM BRANCH_MASTER	WHERE BRANCH_CODE = '" + branch + "'";  
				oComm.Connection = this.mConnCdsl ;	
				if (oComm.ExecuteScalar().ToString()=="0")
					retVal = false;
				else
					retVal = true;
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 														
				retVal = false;
				
			}
			oComm.Dispose();
			return retVal;
		}

		public bool IsvalidBankAccNo(string mAccNo,string cAccType,string cBankCode,string AccountId)
		{
			try
			{ 
				bool retVal = false;
				string str = "" ;
				if(AccountId == "0")
					str = "select count(*) from bo_client_master_other_details where CHARGE_BANK_ACCT_NO = '" + mAccNo + "' and CHARGE_BANK_ACCT_TYPE_CODE = '" + cAccType + "' and CHARGE_BANK_BRANCH_CODE = '" + cBankCode + "'"  ;
				else
					str = "select count(*) from bo_client_master_other_details where CHARGE_BANK_ACCT_NO = '" + mAccNo + "' and CHARGE_BANK_ACCT_TYPE_CODE = '" + cAccType + "' and CHARGE_BANK_BRANCH_CODE = '" + cBankCode + "' and acct_id <> '" + AccountId + "'" ;

				System.Data.SqlClient.SqlCommand sqlcmd = new SqlCommand();
				sqlcmd.Connection = this.mConnCdsl ;
				sqlcmd.CommandType = CommandType.Text ;
				sqlcmd.CommandText = str ;
				int obj = System.Int32.Parse(sqlcmd.ExecuteScalar().ToString());
				if(obj == 0)
					retVal = true;
				else
					retVal = false; 

				return retVal;
			}
			catch(Exception Ex)
			{
				this.mLastError = Ex.Message ; 														
				return false;
			}
		}

		public bool IsValidGroup(int iGroup)
		{
			bool retVal=false;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = "SELECT count(*) FROM ACCTS_GROUPS	WHERE GROUP_ID = " + iGroup ;  
				oComm.Connection = this.mConnCdsl ;	
				if (oComm.ExecuteScalar().ToString()=="0")
					retVal = false;
				else
					retVal = true;
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 														
				retVal = false;
				
			}
			oComm.Dispose();
			return retVal;
		}
		
		public bool IsValidScheme(string sScheme)
		{
			bool retVal=false;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = "SELECT Count(*) FROM BILL_SCHEME_HEADER WHERE BO_STATUS = 1002 AND BILL_SCHEME_CODE = '" + sScheme + "'";  
				oComm.Connection = this.mConnCdsl ;	
				if (oComm.ExecuteScalar().ToString()=="0")
					retVal = false;
				else
					retVal = true;
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 														
				retVal = false;
				
			}
			oComm.Dispose();
			return retVal;
		}
		

		public int updateDocumentRequired(string acctType ,int code, 
			string desc,string CliType,string accountSubType,string Mandatory)
		{	
			
			System.Data.SqlClient.SqlCommand  oCommand = new SqlCommand("updateDocumentRequired", this.ConnCdsl);
			oCommand.CommandType  = System.Data.CommandType.StoredProcedure;                            			
			try
			{	
				
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCommand.Parameters.Add(outParameter);	
				oCommand.Parameters.Add(new SqlParameter("@acctType",SqlDbType.VarChar));
				oCommand.Parameters.Add(new SqlParameter("@code",SqlDbType.Int));

				oCommand.Parameters.Add(new SqlParameter("@BENF_ACCT_Type",SqlDbType.Int));
				oCommand.Parameters.Add(new SqlParameter("@BENF_ACCT_SubType",SqlDbType.Int));
				oCommand.Parameters.Add(new SqlParameter("@Mandatory",SqlDbType.Char));


				oCommand.Parameters.Add(new SqlParameter("@desc",SqlDbType.VarChar));				
				if (-1==code)
					oCommand.Parameters["@code"].Value = System.DBNull.Value;
				else
					oCommand.Parameters["@code"].Value  = code ;				  					
				oCommand.Parameters["@desc"].Value  = desc ;
				if(""== acctType.Trim())
					oCommand.Parameters["@acctType"].Value =  System.DBNull.Value;
				else 
					oCommand.Parameters["@acctType"].Value = acctType;

				oCommand.Parameters["@Mandatory"].Value =Mandatory;

				if(""== CliType.Trim())
					oCommand.Parameters["@BENF_ACCT_Type"].Value =  System.DBNull.Value;
				else 
					oCommand.Parameters["@BENF_ACCT_Type"].Value = System.Int32.Parse(CliType);


				if(""== accountSubType.Trim())
					oCommand.Parameters["@BENF_ACCT_SubType"].Value =  System.DBNull.Value;
				else 
					oCommand.Parameters["@BENF_ACCT_SubType"].Value = System.Int32.Parse(accountSubType);


				oCommand.ExecuteNonQuery();				
				int ProcRetVal = System.Int32.Parse(oCommand.Parameters["@retValue"].Value.ToString());
				return ProcRetVal;
			}
			catch (Exception ex)
			{				
				this.mLastError = ex.Message ; 														
				return -1;
			}			
		}
		/*	System.Data.SqlClient.SqlCommand  oCommand = new SqlCommand("updateInstRejectionReason", this.dataConnectionCDSL);
			oCommand.CommandType  = System.Data.CommandType.StoredProcedure;                            			
			try
			{	
				
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.VarChar,240);					
				outParameter.Direction = ParameterDirection.Output; 
				oCommand.Parameters.Add(outParameter);	
				oCommand.Parameters.Add(new SqlParameter("@instCode",SqlDbType.VarChar,1));
				oCommand.Parameters.Add(new SqlParameter("@code",SqlDbType.Int));
				oCommand.Parameters.Add(new SqlParameter("@desc",SqlDbType.VarChar,50));				
				if (code==-1)
					oCommand.Parameters["@code"].Value= System.DBNull.Value;
				else 
					oCommand.Parameters["@code"].Value =code ;
				oCommand.Parameters["@desc"].Value  = desc ;
				oCommand.Parameters["@instCode"].Value  = instCode ;
				oCommand.ExecuteNonQuery();				
				strResponse = oCommand.Parameters["@retValue"].Value.ToString();
				return true;
			}
			catch (Exception ex)
			{				
				this.mLastError = ex.Message ; 														
				return false;
			}	* */
		public bool updateInstRejectionReason(string instCode ,long code, string desc ,ref string  strResponse)
		{				
			System.Data.SqlClient.SqlCommand  oCommand = new SqlCommand("updateInstRejectionReason", this.ConnCdsl);
			oCommand.CommandType  = System.Data.CommandType.StoredProcedure;                            			
			try
			{	
				
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.VarChar,240);					
				outParameter.Direction = ParameterDirection.Output; 
				oCommand.Parameters.Add(outParameter);	
				oCommand.Parameters.Add(new SqlParameter("@instCode",SqlDbType.VarChar));
				oCommand.Parameters.Add(new SqlParameter("@code",SqlDbType.BigInt));
				oCommand.Parameters.Add(new SqlParameter("@desc",SqlDbType.VarChar));				
				if (code==-1)
					oCommand.Parameters["@code"].Value= System.DBNull.Value;
				else 
					oCommand.Parameters["@code"].Value =code ;
				oCommand.Parameters["@desc"].Value  = desc ;
				oCommand.Parameters["@instCode"].Value  = instCode ;
				oCommand.ExecuteNonQuery();				
				strResponse = oCommand.Parameters["@retValue"].Value.ToString();
				return true;
			}
			catch (Exception ex)
			{				
				strResponse = oCommand.Parameters["@retValue"].Value.ToString();
				this.mLastError = ex.Message ; 															
				return false ;
			}			
		}

		public int updateAccountRejectionReason(int code, string desc)
		{	
			
			System.Data.SqlClient.SqlCommand  oCommand = new SqlCommand("updateAccountRejectionReason", this.ConnCdsl);
			oCommand.CommandType  = System.Data.CommandType.StoredProcedure;                            			
			try
			{	
				
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCommand.Parameters.Add(outParameter);	
				oCommand.Parameters.Add(new SqlParameter("@code",SqlDbType.Int));
				oCommand.Parameters.Add(new SqlParameter("@desc",SqlDbType.VarChar));				
				if(code==-1)
					oCommand.Parameters["@code"].Value  = System.DBNull.Value ;
				else 
					oCommand.Parameters["@code"].Value  = code  ;

				oCommand.Parameters["@desc"].Value  = desc ;
				oCommand.ExecuteNonQuery();				
				int ProcRetVal = System.Int32.Parse(oCommand.Parameters["@retValue"].Value.ToString());
				return ProcRetVal;
			}
			catch (Exception ex)
			{				
				this.mLastError = ex.Message ; 														
				return -1;
			}			
		}
		public bool IsClient(string clientId)
		{
			bool sResponse ;
			sResponse = false ;
			System.Data.SqlClient.SqlDataReader oRdr = null ; 
			System.Data.SqlClient.SqlCommand  oCommand = new SqlCommand();
			try
			{				
				oCommand.CommandText = 	"SELECT CLIENT_ID FROM BO_CLIENT_MASTER WHERE CLIENT_ID = " + clientId ;  
				oCommand.Connection = this.ConnCdsl ;	
				////if(this.oTrans !=null )
				////oCommand.Transaction = this.oTrans ;
				oRdr = oCommand.ExecuteReader();
				int count =0 ;				
				if(oRdr.Read()) 			
					sResponse = true;
				else
					sResponse = false;						
			
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 														
				sResponse = false;
			}
			if(oRdr != null)
				oRdr.Close();
			oCommand.Dispose();
			return (sResponse) ;
		}
		//Summary
		//This function will return the status of the client ID
		//<param> sclientId: Client ID </param>
		//0 invalid client
		//1 Active                  
		//2 Inactive
		//<return>
		//</return>
		//End

		// Is Client in Temp Table.
		public bool IsClientInTempTable(string acct_id)
		{	
			try
			{
				SqlCommand cmd=new SqlCommand();
				cmd.CommandText="SELECT * FROM TMP_BO_CLIENT_MASTER where acct_id='" + acct_id + "'";
				cmd.Connection=this.ConnCdsl;

				SqlDataAdapter dtApt=new SqlDataAdapter (cmd);
				DataSet ds=new DataSet ();
				dtApt.Fill(ds);

				if(ds.Tables[0].Rows.Count==0)
					return false;
				else
					return true;
			}
			catch(Exception ex)
			{
				this.mLastError =  ex.Message + ex.StackTrace;
				return false;
			}
		}

		public string getBranchName(string branchCode)
		{
			string name ;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = "SELECT BRANCH_NAME FROM BRANCH_MASTER WHERE BRANCH_CODE = '" + branchCode + "'";
				oComm.Connection = this.ConnCdsl;
				name = oComm.ExecuteScalar().ToString();  
                
			}
			catch (Exception ex)
			{
				oComm.Dispose();
				this.mLastError = ex.Message ; 																		
				name = "" ;
			}
			oComm.Dispose();
			return (name) ;		
		}
		public string getBankName(string bankCode, string IFSCCode)
		{
			string bankName;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = "SELECT NAME FROM CDSL_BANK_MASTER  WHERE BANK_CODE = '"+bankCode+ "' and BANK_BRANCH = '" + IFSCCode + "'";
				oComm.Connection = this.ConnCdsl ;					
				bankName = oComm.ExecuteScalar().ToString();  
                
			}
			catch (Exception ex)
			{
				oComm.Dispose();
				this.mLastError = ex.Message ; 																		
				bankName = "" ;
			}
			oComm.Dispose();
			return (bankName) ;		
		}

		public string getGroupName(string groupCode)
		{
			string gName ;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = "SELECT DESCRIPTION FROM ACCTS_GROUPS WHERE GROUP_ID = '"+groupCode+"'";
				oComm.Connection = this.ConnCdsl ;					
				gName = oComm.ExecuteScalar().ToString();  
                
			}
			catch (Exception ex)
			{
				oComm.Dispose();
				this.mLastError = ex.Message ; 																		
				gName = "" ;
			}
			oComm.Dispose();
			return (gName) ;		
		}

		public string getBillSchemeName(string Code)
		{
			string gName ;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = "SELECT SCHEME_DESC FROM BILL_SCHEME_HEADER WHERE BILL_SCHEME_CODE = '"+Code+"'";
				oComm.Connection = this.ConnCdsl ;					
				gName = oComm.ExecuteScalar().ToString();  
                
			}
			catch (Exception ex)
			{
				oComm.Dispose();
				this.mLastError = ex.Message ; 																		
				gName = "" ;
			}
			oComm.Dispose();
			return (gName) ;		
		}
		
		public DataSet getBillSchemeDetail(string sBillSchemeCode)
		{
			try
			{
				DataSet dsBillScheme= new DataSet();
				SqlCommand oSqlCmd = new SqlCommand();
				oSqlCmd.CommandText  = "Select BILL_SCHEME_CODE,SCHEME_DESC,START_DATE,END_DATE from BILL_SCHEME_HEADER where BILL_SCHEME_CODE = @SchemeCode ";
				oSqlCmd.CommandType = CommandType.Text;  
				oSqlCmd.Parameters.Add(new SqlParameter("@SchemeCode",SqlDbType.VarChar,2));   
				
				oSqlCmd.Parameters["@SchemeCode"].Value = sBillSchemeCode;   
				
				oSqlCmd.Connection = this.mConnCdsl; 
				SqlDataAdapter oDa = new SqlDataAdapter(oSqlCmd); 
				oDa.Fill(dsBillScheme,"SchemeDetail");
				return dsBillScheme;
			}
			catch(Exception Ex)
			{
				this.mLastError = Ex.Message + " : " + Ex.StackTrace;
				return null;
			}
		}
		public int IsActiveAccount(string sAcctID)
		{
			int count;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = "SELECT BENEFICIARY_STATUS_CODE FROM BO_CLIENT_MASTER WHERE ACCT_ID = " + sAcctID ;  
				oComm.Connection = this.ConnCdsl ;	
				object obj;
				obj = oComm.ExecuteScalar();
				if (obj == null)
				{
					count = 0;
				}
				else
				{
					count = System.Int32.Parse(obj.ToString());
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

		public int IsActiveClient(string sClientId)
		{
			int count;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = "SELECT BENEFICIARY_STATUS_CODE FROM BO_CLIENT_MASTER WHERE CLIENT_ID = " + sClientId ;  
				oComm.Connection = this.ConnCdsl ;	
				object obj;
				obj = oComm.ExecuteScalar();
				if (obj == null || obj==System.DBNull.Value)
				{
					count = 0;
				}
				else
				{
					count = System.Int32.Parse(obj.ToString());
					if ((count > 1) && (count != 3))
						count = 2;
					if(count == 3)
						count = 1;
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
		public bool CheckUserClientAccess(string sClientId,string sUserId)
		{
			int count;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{	
			
				oComm.CommandText = "SELECT COUNT(1) FROM VUSER_ACCTS "+
					" WHERE [USER_ID] = '"+sUserId +"' AND CLIENT_ID ="+ sClientId;
		 
				oComm.Connection = this.mConnCdsl ;	
				object obj;
				obj = oComm.ExecuteScalar();
				count = System.Int32.Parse(obj.ToString());
				if(count > 0)
					return true;
				else
					return false;
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 														
				return false;
			}
		}


		public bool AddGroup(string groupName,string groupHead,string sessionUser)
		{
			try
			{
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.mConnCdsl ;								
				// check for Acct id exists
				oComm.CommandText = "SELECT COUNT(*) FROM BO_CLIENT_MASTER WHERE ACCT_ID = " + groupHead ;		
				if (oComm.ExecuteScalar().ToString() == "0")
				{
					this.mLastError = "Account id " + groupHead + " does not exists";
					return false;			  
				}
				//Acct id is not assigned to any Group
				oComm.CommandText = "SELECT COUNT(*) FROM ACCTS_GROUPS WHERE GROUP_HEAD = " + groupHead ;		
				if (oComm.ExecuteScalar().ToString() != "0")
				{
					this.mLastError = "Account id " + groupHead + " is already assigned to other Group as Group Head";
					return false;			  
				}
		
				oComm.CommandText = "SELECT COUNT(*) FROM (SELECT CLIENT_ID FROM BO_CLIENT_MASTER WHERE ACCT_ID =" + groupHead + ") A LEFT JOIN EXEMPTED_CLIENTS B ON A.CLIENT_ID = B.CLIENT_ID WHERE B.CLIENT_ID IS NOT NULL";
				if (oComm.ExecuteScalar().ToString() != "0")
				{
					this.mLastError = "Couldn't create group.Account id " + groupHead + " is Exempted.";
					return false;			  
				}

				System.Data.SqlClient.SqlParameter oParam = null;
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@DESCRIPTION";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 14;
				oParam.Value = groupName.Trim();
				oComm.Parameters.Add(oParam);


				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@CREATED_BY";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 14;
				oParam.Value = sessionUser;
				oComm.Parameters.Add(oParam);
                
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@GROUP_HEAD";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 14;
				if (groupHead.Trim()=="")
					oParam.Value =System.DBNull.Value;
				else 
					oParam.Value= groupHead;
				oComm.Parameters.Add(oParam);
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@CREATED_ON";
				oParam.SqlDbType = System.Data.SqlDbType.DateTime;
				oParam.Size = 14;
				oParam.Value =System.DateTime.Now;
				oComm.Parameters.Add(oParam);
			
				// check for duplicate group 
				oComm.CommandText = "SELECT COUNT(*) FROM ACCTS_GROUPS WHERE DESCRIPTION = @DESCRIPTION";				
				if (oComm.ExecuteScalar().ToString() == "0")
				{												  
					oComm.CommandText = "INSERT INTO ACCTS_GROUPS(DESCRIPTION,GROUP_HEAD,CREATED_BY ,CREATED_ON)"
						+"VALUES (@DESCRIPTION,@GROUP_HEAD,@CREATED_BY ,@CREATED_ON)";				
					oComm.ExecuteNonQuery(); 

					oComm.CommandText = "UPDATE BO_CLIENT_MASTER SET [GROUP_CODE] = ( SELECT MAX(GROUP_ID) FROM ACCTS_GROUPS ) WHERE ACCT_ID = " + groupHead ;
					oComm.ExecuteNonQuery(); 

				}
				else 
				{
					this.mLastError = "Group name already in use ";				
					return (false);
				}
				oComm.CommandText = "SELECT MAX(GROUP_ID) FROM ACCTS_GROUPS";
				string GroupId = "";
				GroupId = oComm.ExecuteScalar().ToString();
				// add group head as member of group 
				oComm.CommandText = "UPDATE BO_CLIENT_MASTER SET [GROUP_CODE] = "+GroupId+" WHERE ACCT_ID = @GROUP_HEAD" ;				
				oComm.ExecuteNonQuery();
				return(true);			
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return(false) ;
			}
		
		}
			
		public bool IsValidPOA(string sPOAId)
		{
			int count=0;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{
				if(sPOAId.Length == 6)
				{
					oComm.CommandText = "select count(1) 'cnt'  from division_master where right(replicate(0,6)+branch_code,6)='" + sPOAId +"'";  
					oComm.Connection = this.mConnCdsl ;	
					count = Int32.Parse(oComm.ExecuteScalar().ToString()) ;
				}
				else
				{
					oComm.CommandText = "select count(1) 'cnt'  from POA_MASTER where POA_ID ='" + sPOAId +"'";  
					oComm.Connection = this.mConnCdsl ;	
					count = Int32.Parse(oComm.ExecuteScalar().ToString()) ;
				}

			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 														
				count = 0;
			}
			oComm.Dispose();
			if(count > 0)
				return true;
			else
				return false;
		}

		public bool IsClientCM(string sClientId)
		{
			int CategoryCode;
			bool retVal=false;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				  
				oComm.CommandText = "SELECT ACCT_TYPE_CODE FROM BO_CLIENT_MASTER WHERE CLIENT_ID = " + sClientId ;  
				oComm.Connection = this.ConnCdsl ;	
				object obj;
				obj = oComm.ExecuteScalar();
				if (obj == null)
				{
					CategoryCode = 0;
				}
				else
				{
					CategoryCode = System.Int32.Parse(obj.ToString());
					if (CategoryCode == 26) 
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
		
		public AccountManager(System.ComponentModel.IContainer container)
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

		public AccountManager()
		{
			/// <summary>
			/// Required for Windows.Forms Class Composition Designer support
			/// </summary>
			InitializeComponent();
			//
			// TODO: Add any constructor code after InitializeComponent call
			//
		}		
		
		////		public  System.Data.DataView  GetBankAccountTypesDataView()
		////		{						
		////			System.Data.DataTable  acTbl  =
		////				new System.Data.DataTable (); 			
		////			try
		////			{	
		////				System.Data.SqlClient.SqlDataAdapter oDataAdap =
		////				new System.Data.SqlClient.SqlDataAdapter("SELECT * "+
		////				" FROM BANK_ACCT_TYPE_MASTER ",this.ConnCdsl );  
		////				oDataAdap.Fill(acTbl);	
		////				System.Data.DataView roles = new System.Data.DataView(acTbl)  ; 						
		////				return(roles);			
		////			}
		////			catch (Exception ex)
		////			{
		////				this.mLastError = ex.Message ; 										
		////				return(null);
		////			}
		////		}
		
		public  System.Data.DataView GetNomineeGuardianRelations()
		{
			System.Data.DataTable  acTbl  =
				new System.Data.DataTable (); 			
			try
			{	
				string query = "SELECT RELATIONSHIP_CODE,DESCRIPTION FROM RELATIONSHIP_MASTER";
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(query,this.ConnCdsl );  
				oDataAdap.Fill(acTbl);	
				System.Data.DataView relations = new System.Data.DataView(acTbl)  ; 						
				return(relations);			
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 										
				return(null);
			}
		}

		public string getAcctIdFromClientId(long ClientId)
		{
			string AcctId  ;			
			try
			{
				System.Data.SqlClient.SqlCommand  oComm 
					= new  System.Data.SqlClient.SqlCommand(); 				
				oComm.CommandText = "SELECT ACCT_ID FROM BO_CLIENT_MASTER WHERE CLIENT_ID = "
					+ ClientId ;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.ConnCdsl ;				
				AcctId = oComm.ExecuteScalar().ToString();  				
				return (AcctId);
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ; 
				return("");

			}
		}
		public string GetClientName(long ClientId)
		{
			string AcctId  ;			
			try
			{
				System.Data.SqlClient.SqlCommand  oComm 
					= new  System.Data.SqlClient.SqlCommand(); 				
				oComm.CommandText = "SELECT ISNULL(RTRIM(LTRIM(FIRST_HLDR_FIRSTNAME)),'') +' '+ ISNULL(RTRIM(LTRIM(FIRST_HLDR_MIDDLENAME)),'') +' '+ ISNULL(RTRIM(LTRIM(FIRST_HLDR_LASTNAME)),'') CLIENT_NAME FROM BO_CLIENT_MASTER WHERE CLIENT_ID = "
					+ ClientId ;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.ConnCdsl ;				
				AcctId = oComm.ExecuteScalar().ToString();  				
				return (AcctId);
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ; 
				return("");

			}
		}
		public string GetProductTypesDetailsXML(string AccntType)
		{
			System.Data.DataSet oDSPrdTypes = new System.Data.DataSet(); 
			try
			{		
				string headerQuery ;
				string detailsQuery ;

				headerQuery = "SELECT * FROM ACCT_TYPE_MASTER WHERE ACCT_CATEGORY LIKE '"+ AccntType.Trim() +"'" ;
				detailsQuery =  "SELECT PRODUCT_CODE,ACCT_TYPE_CODE,PRODUCT_DESC FROM PRODUCT_MASTER"
					+ " WHERE ACCT_TYPE_CODE IN "
					+ "(SELECT ACCT_TYPE_CODE FROM ACCT_TYPE_MASTER WHERE ACCT_CATEGORY LIKE '" 
					+ AccntType.Trim() +"')";
				System.Data.SqlClient.SqlDataAdapter oDAPrdTypes = 
					new System.Data.SqlClient.SqlDataAdapter(headerQuery+";"+detailsQuery,this.ConnCdsl);				
				oDAPrdTypes.Fill(oDSPrdTypes);
				oDSPrdTypes.Tables[0].TableName = "beneficiary_type_master";
				oDSPrdTypes.Tables[1].TableName = "Product_master";
				System.Data.DataRelation  dr  = new System.Data.DataRelation("FK",	
					oDSPrdTypes.Tables[0].Columns["ACCT_TYPE_CODE"], 
					oDSPrdTypes.Tables[1].Columns["ACCT_TYPE_CODE"],
					true);
				dr.Nested = true ;
				oDSPrdTypes.Relations.Add(dr);  
				return (oDSPrdTypes.GetXml());				
			}
			catch(Exception ex)
			{ 
				this.mLastError = ex.Message ;
				return(null);
			}			
		}

		public DataSet GetBoCategory()
		{
			System.Data.DataSet oDSCategory = new System.Data.DataSet(); 
			try
			{		
				string sQuery ;
				sQuery = "select * from CATEGORY_MASTER" ;
				System.Data.SqlClient.SqlDataAdapter oDACategory = 
					new System.Data.SqlClient.SqlDataAdapter(sQuery,this.ConnCdsl);				
				oDACategory.Fill(oDSCategory);
				return (oDSCategory);				
			}
			catch(Exception ex)
			{ 
				this.mLastError = ex.Message ;
				return(null);
			}			
		
		}


		public string GetBeneficiaryAccountTypesDetailsXML(string AccntType)
		{
			System.Data.DataSet oDSBATypes = new System.Data.DataSet(); 
			try
			{		
				string headerQuery ;
				string detailsQuery ; 				
				headerQuery = "SELECT * FROM ACCT_TYPE_MASTER WHERE ACCT_CATEGORY LIKE '"+ AccntType.Trim() +"'" ;
				detailsQuery = "SELECT A.* FROM ACCTSUBTYPE_PRODUCTCODE_MAPPING A JOIN PRODUCT_MASTER B ON A.ACCT_TYPE_CODE = B.ACCT_TYPE_CODE AND A.PRODUCT_CODE=B.PRODUCT_CODE WHERE  A.ACCT_TYPE_CODE IN "
					+"(SELECT ACCT_TYPE_CODE FROM ACCT_TYPE_MASTER WHERE ACCT_CATEGORY LIKE '" + AccntType.Trim() +"')";
				System.Data.SqlClient.SqlDataAdapter oDABATypes = 
					new System.Data.SqlClient.SqlDataAdapter(headerQuery+";"+detailsQuery,this.ConnCdsl);				
				oDABATypes.Fill(oDSBATypes);
				oDSBATypes.Tables[0].TableName = "beneficiary_type_master";
				oDSBATypes.Tables[1].TableName = "beneficiary_subType_master";
				System.Data.DataRelation  dr  = new System.Data.DataRelation("FK",	
					oDSBATypes.Tables[0].Columns["ACCT_TYPE_CODE"], 
					oDSBATypes.Tables[1].Columns["ACCT_TYPE_CODE"],
					true);
				dr.Nested = true ;
				oDSBATypes.Relations.Add(dr);  
				return (oDSBATypes.GetXml());				
			}
			catch(Exception ex)
			{ 
				this.mLastError = ex.Message ;
				return(null);
			}			
		}

		public string GetBeneficiaryAccountTypesDetailsXML()
		{
			System.Data.DataSet oDSBATypes = new System.Data.DataSet(); 
			try
			{		
				string headerQuery ;
				string detailsQuery ; 
				headerQuery = "SELECT -1 ACCT_TYPE_CODE,'--ALL--' 'DESCRIPTION', '00' ACCT_TYPE UNION SELECT ACCT_TYPE_CODE, ACCT_TYPE_DESC, ACCT_CATEGORY FROM ACCT_TYPE_MASTER WITH (NOLOCK) ORDER BY ACCT_TYPE_CODE;";
				detailsQuery = "SELECT -1 ACCT_TYPE_CODE,-1 ACCT_SUBTYPE_CODE,'--ALL--' 'DESCRIPTION' UNION SELECT B.ACCT_TYPE_CODE, B.ACCT_SUBTYPE_CODE, B.ACCT_SUBTYPE_DESC FROM ACCT_SUBTYPE_MASTER B WITH (NOLOCK) JOIN ACCT_TYPE_MASTER A WITH (NOLOCK) ON B.ACCT_TYPE_CODE = A.ACCT_TYPE_CODE ORDER BY ACCT_TYPE_CODE, [DESCRIPTION];";
				System.Data.SqlClient.SqlDataAdapter oDABATypes = 
					new System.Data.SqlClient.SqlDataAdapter(headerQuery + detailsQuery, this.mConnCdsl);
				oDABATypes.Fill(oDSBATypes);
				oDSBATypes.Tables[0].TableName = "beneficiary_type_master";
				oDSBATypes.Tables[1].TableName = "beneficiary_subType_master";
				System.Data.DataRelation  dr  = new System.Data.DataRelation("FK",	
					oDSBATypes.Tables[0].Columns["ACCT_TYPE_CODE"] , 
					oDSBATypes.Tables[1].Columns["ACCT_TYPE_CODE"],
					true);
				dr.Nested = true ;
				oDSBATypes.Relations.Add(dr);  
				return (oDSBATypes.GetXml());				
			}
			catch(Exception ex)
			{ 
				this.mLastError = ex.Message ;
				return(null);
			}			
		}

		public System.Data.DataView  GetRejectionReasons () 
		{
			System.Data.DataTable  Tbl  =
				new System.Data.DataTable(); 			
			try
			{	
				System.Data.SqlClient.SqlDataAdapter oDataAdap = 
					new System.Data.SqlClient.SqlDataAdapter("SELECT REASON_CODE,DESCRIPTION FROM ACCTS_REJ_REASONS"
					,this.ConnCdsl );  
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

		public System.Data.DataView  GetRequiredDocuments (string AccountCode )
		{
			System.Data.DataTable  acTbl  =
				new System.Data.DataTable(); 			
			try
			{	
				System.Data.SqlClient.SqlDataAdapter oDataAdap = 
					new System.Data.SqlClient.SqlDataAdapter("SELECT * FROM ACCTOPENDOCS_MASTER "
					+" WHERE ACCOUNT_TYPE =  '"+ AccountCode +"'" ,this.ConnCdsl);  
				oDataAdap.Fill(acTbl);	
				System.Data.DataView documents  = new System.Data.DataView(acTbl)  ; 						
				return(documents);			
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 										
				return(null);
			}
		}
        public System.Data.DataView GetGSTStateMaster(string AcctId, string Mode)
        {
            if (AcctId == "")
            {
                AcctId = null;
            }
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                if (Mode == "NEW" || Mode == null){
                    string query = "SELECT DISTINCT UPPER(STATE_NAME) STATE_CODE,UPPER(STATE_NAME) AS STATE_NAME FROM GST_STATE_MASTER UNION SELECT isnull(UPPER(STATE),'') AS STATE_CODE, isnull(UPPER(STATE),'') AS STATE_NAME FROM  TMP_CLIENT_ADDRESS_MASTER WHERE ACCT_ID='" + AcctId + "' UNION SELECT UPPER(STATE) AS STATE_CODE, UPPER(STATE) AS STATE_NAME FROM  CLIENT_ADDRESS_MASTER WHERE ACCT_ID='" + AcctId + "'";                                                  
                    System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.ConnCdsl);
                    oDataAdap.Fill(acTbl);
                }
                else if (Mode == "EXST") {
                    string query = "SELECT DISTINCT UPPER(STATE_NAME) STATE_CODE,UPPER(STATE_NAME) AS STATE_NAME FROM GST_STATE_MASTER UNION SELECT isnull(UPPER(STATE),'') AS STATE_CODE, isnull(UPPER(STATE),'') AS STATE_NAME FROM  CLIENT_ADDRESS_MASTER WHERE ACCT_ID='" + AcctId + "' UNION SELECT UPPER(STATE) AS STATE_CODE, UPPER(STATE) AS STATE_NAME FROM  CLIENT_ADDRESS_MASTER WHERE ACCT_ID='" + AcctId + "'";
                    System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.ConnCdsl);
                    oDataAdap.Fill(acTbl);
                }
                DataRow dr = acTbl.NewRow();
                dr["STATE_CODE"] = "";
                dr["STATE_NAME"] = "Select";
                acTbl.Rows.InsertAt(dr, 0);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }
		public NameValueCollection GetTDSTypes()
		{
			NameValueCollection DedTypes = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl;		
				oComm.CommandText = "SELECT * FROM TAX_DEDUCTION_STATUS_MASTER ORDER BY cast(TAX_DEDUCT_CODE as int) DESC";
				 
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{					
					DedTypes.Add(oReader["TAX_DEDUCT_DESC"].ToString(),oReader["TAX_DEDUCT_CODE"].ToString() ) ; 					 
				}						
				oReader.Close();
				return(DedTypes);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 						
				return(null);
			}
		}
		public NameValueCollection GetDivBankCurrencyTypes()
		{
			NameValueCollection CurrTypes = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl;		
				oComm.CommandText = "SELECT CURRENCY_CODE,CURRENCY_DESC FROM CURRENCY_MASTER";				
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{					
					CurrTypes.Add(oReader["CURRENCY_DESC"].ToString(),oReader["CURRENCY_CODE"].ToString() ) ; 					 
				}						
				oReader.Close();
				return(CurrTypes);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message + ":"+this.ConnSys.ConnectionString   ; 						
				return(null);
			}
		}
		
		public NameValueCollection GetBankAccntTypes()
		{
			NameValueCollection BankAccntTypes = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl;		
				oComm.CommandText = "SELECT * FROM BANK_ACCT_TYPE_MASTER";				
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{					
					BankAccntTypes.Add(oReader["DESCRIPTION"].ToString(),oReader["ACCT_TYPE"].ToString() ) ; 					 
				}						
				oReader.Close ();
				return(BankAccntTypes);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message + ":"+this.ConnSys.ConnectionString   ; 						
				return(null);
			}

		
		
		}      
		public  string GetBeneficiaryAccntType(string acctId )
		{
			string AccntType  ;			
			try
			{
				System.Data.SqlClient.SqlCommand  oComm 
					= new  System.Data.SqlClient.SqlCommand(); 				
				oComm.CommandText = "SELECT ACCT_CATEGORY FROM ACCT_TYPE_MASTER WHERE ACCT_TYPE_CODE = (SELECT  ACCT_TYPE_CODE FROM BO_CLIENT_MASTER WHERE ACCT_ID = '"
					+ acctId +"' )";
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.ConnCdsl ;				
				AccntType = oComm.ExecuteScalar().ToString();  				
				return (AccntType);
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ; 
				return("");
			}		
		}
		public  string GetTempBeneficiaryAccntType(string acctId )
		{
			string AccntType  ;			
			try
			{
				System.Data.SqlClient.SqlCommand  oComm 
					= new  System.Data.SqlClient.SqlCommand(); 				
				oComm.CommandText = "SELECT ACCT_CATEGORY FROM ACCT_TYPE_MASTER WHERE ACCT_TYPE_CODE = (SELECT  ACCT_TYPE_CODE FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID = '"
					+ acctId +"' )";
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.ConnCdsl ;				
				AccntType = oComm.ExecuteScalar().ToString();  				
				return (AccntType);
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ; 
				return("");
			}		
		}
		public NameValueCollection GetStkExchanges()
		{
			NameValueCollection Exchng = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl  ;	
				//EXCHANGE_ID,[NAME]
				oComm.CommandText = "SELECT * FROM EXCHANGE_MASTER ";				
				oReader   = oComm.ExecuteReader();								
				while (oReader.Read())
				{						
					Exchng.Add(oReader["NAME"].ToString(),oReader["EXCHANGE_ID"].ToString() ) ; 					 
				}						
				oReader.Close ();
				return(Exchng);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message; 						
				return(null);
			}
		}
		public NameValueCollection GetPhoneTypes()
		{
			NameValueCollection PhoneTypes = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl  ;	
				oComm.CommandText = "SELECT * FROM PHONE_INDICATOR_MASTER";				
				oReader   = oComm.ExecuteReader();								
				while (oReader.Read())
				{						
					PhoneTypes.Add(oReader["INDICATOR_DESCRIPTION"].ToString(),oReader["INDICATOR_CODE"].ToString() ) ; 					 
				}						
				oReader.Close ();
				return(PhoneTypes);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message; 						
				return(null);
			}
		}
		public NameValueCollection GetSexCodes()
		{
			NameValueCollection SexCodes = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl  ;	
				oComm.CommandText = "SELECT * FROM SEX_CODE_MASTER";				
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{						
					SexCodes.Add(oReader["SEX_DESC"].ToString(),oReader["SEX_CODE"].ToString() ) ; 					 
				}						
				oReader.Close ();
				return(SexCodes);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message; 						
				return(null);
			}
		}
		public NameValueCollection GetEducationCodes()
		{
			NameValueCollection EduCodes = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl  ;	
				//oComm.CommandText = "SELECT * FROM EDUCATION_DEGREE_MASTER";				
				oComm.CommandText = "SELECT * FROM EDUCATION_DEGREE_MASTER ORDER BY cast(EDUC_DEGREE_CODE as int) DESC";				
				
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{						
					EduCodes.Add(oReader["EDUC_DESC"].ToString(),oReader["EDUC_DEGREE_CODE"].ToString() ) ; 					 
				}						
				oReader.Close ();
				return(EduCodes);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message; 						
				return(null);
			}
		}
		public NameValueCollection GetGeographicalCodes()
		{
			NameValueCollection GeoCodes = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl  ;		
				oComm.CommandText = "SELECT * FROM GEOGRAPHICAL_CODE_MASTER";				
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{						
					GeoCodes.Add(oReader["GEOGRAPHICAL_DESC"].ToString(),oReader["GEOGRAPHICAL_CODE"].ToString() ) ; 					 
				}						
				oReader.Close ();
				return(GeoCodes);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message; 						
				return(null);
			}
		}
		public NameValueCollection GetNationalities()
		{
			NameValueCollection Nationalities = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl  ;		
				//oComm.CommandText = "SELECT * FROM NATIONALITY_CODE_MASTER";				
				oComm.CommandText = "SELECT * FROM NATIONALITY_CODE_MASTER ORDER BY cast(NATIONALITY_CODE as int) DESC";				
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{						
					
					Nationalities.Add(oReader["NATIONALITY_DESC"].ToString(),oReader["NATIONALITY_CODE"].ToString() ) ; 					 
				}						
				oReader.Close ();
				return(Nationalities);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message + ":"+this.ConnSys.ConnectionString   ; 						
				return(null);
			}
		 
		
		}
		
		public NameValueCollection GetIncomeCodes()
		{
			NameValueCollection IncomeCodes = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl  ;		
				oComm.CommandText = "SELECT * FROM ANNUAL_INCOME_CODE_MASTER";				
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{		
					IncomeCodes.Add(oReader["ANNUAL_INCOME_DESC"].ToString(),oReader["ANNUAL_INCOME_CODE"].ToString() ) ; 					 
				}						
				oReader.Close ();
				return(IncomeCodes);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message + ":"+this.ConnSys.ConnectionString   ; 						
				return(null);
			}
		 
		
		}
		public NameValueCollection GetOccupations()
		{
			NameValueCollection OccupationTypes = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl  ;		
				oComm.CommandText = "select * from occupation_master ";				
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{		
					OccupationTypes.Add(oReader["OCCUPATION_DESC"].ToString(),oReader["OCCUPATION_CODE"].ToString() ) ; 					 
				}						
				oReader.Close ();
				return(OccupationTypes);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message + ":"+this.ConnSys.ConnectionString   ; 						
				return(null);
			}
		 
		
		}

		public NameValueCollection GetGroups()
		{
			NameValueCollection groups = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnSys  ;		
				oComm.CommandText = "select * from accts_groups";				
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{					
																					
					groups.Add(oReader["DESCRIPTION"].ToString(),oReader["GROUP_ID"].ToString() ) ; 					 
				}						
				oReader.Close ();
				return(groups);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message + ":"+this.ConnSys.ConnectionString   ; 						
				return(null);
			}		 
		
		}

		public NameValueCollection GetFrequencies()
		{
			NameValueCollection oFrequencies = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl ;	
				oComm.CommandText = "SELECT  FREQUENCY_CODE ,FREQUENCY_DESC FROM STATEMENT_FREQUENCY_MASTER ORDER BY FREQUENCY_CODE";				
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{					
					oFrequencies.Add(oReader["FREQUENCY_DESC"].ToString(),oReader["FREQUENCY_CODE"].ToString() ) ; 					 
				}						
				oReader.Close ();
				return(oFrequencies);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message + ":"+this.ConnSys.ConnectionString   ; 						
				return(null);
			}
		
		
		}
		public NameValueCollection GetPOAAccountID(string AcctID,string sMode)
		{
			NameValueCollection ClientPOAID = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl  ;	
				
				if(sMode != "EXST")
				{
					
					oComm.CommandText = "SELECT PM.ACCT_ID,PM.POA_ID,CASE WHEN CPM.HOLDER_INDICATOR =1  THEN '1st'WHEN CPM.HOLDER_INDICATOR =2  THEN '2nd'ELSE '3rd'END"
						+ "+' HLDR-' + CASE WHEN PM.POA_ID IS NOT NULL THEN CAST(PM.POA_ID AS VARCHAR) ELSE '' END "
						+ " + '-' + ISNULL(PM.FIRST_HLDR_FIRSTNAME,'') +' '+ ISNULL(PM.FIRST_HLDR_MIDDLENAME,'') +' '+ ISNULL(PM.FIRST_HLDR_LASTNAME,'') + '('+ CASE WHEN CPM.POA_TYPE = 'B' THEN 'BANK POA'ELSE 'GENERAL POA'END + ')' 'HOLDER' FROM POA_MASTER PM JOIN TMP_CDSL_POA_CLIENT_MAPPING CPM ON CAST(PM.POA_ID AS VARCHAR) = CPM.POA_ID "
						+ " WHERE  PM.BENEFICIARY_STATUS_CODE= 1 AND CPM.ACCT_ID =  " + AcctID + " ORDER BY CPM.HOLDER_INDICATOR DESC";
				}
				else
				{
					oComm.CommandText = "SELECT PM.ACCT_ID,PM.POA_ID,CASE WHEN CPM.HOLDER_INDICATOR =1  THEN '1st'WHEN CPM.HOLDER_INDICATOR =2  THEN '2nd'ELSE '3rd'END"
						+ "+' HLDR-' + CASE WHEN PM.POA_ID IS NOT NULL THEN CAST(PM.POA_ID AS VARCHAR) ELSE '' END "
						+ " + '-' + ISNULL(PM.FIRST_HLDR_FIRSTNAME,'') +' '+ ISNULL(PM.FIRST_HLDR_MIDDLENAME,'') +' '+ ISNULL(PM.FIRST_HLDR_LASTNAME,'') + '('+ CASE WHEN CPM.POA_TYPE = 'B' THEN 'BANK POA'ELSE 'GENERAL POA'END + ')' 'HOLDER' FROM POA_MASTER PM JOIN CDSL_POA_CLIENT_MAPPING CPM ON CAST(PM.POA_ID AS VARCHAR) = CPM.POA_ID "
						+ " WHERE PM.BENEFICIARY_STATUS_CODE= 1 AND CPM.ACCT_ID =  " + AcctID + " ORDER BY CPM.HOLDER_INDICATOR DESC";
				}
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{						
					string sHolder = oReader["HOLDER"].ToString();
					ClientPOAID.Add(sHolder,oReader["ACCT_ID"].ToString()) ; 					 
				}						
				oReader.Close ();
				return(ClientPOAID);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message; 						
				return(null);
			}
		}
		
		/// Get Client Account List.
		public  System.Data.DataView GetClientAccountList(
			string clientName, string shortName, string branch , 
			string  clientId , int status, System.DateTime fromDate , 
			System.DateTime  toDate , int currentPage,
			int pageSize, string sessionUser, ref int totalRecs)
		{
			
			System.Data.DataTable  oDTClientAccounts  =
				new System.Data.DataTable (); 
			string query 	= "";
			try
			{					
				SqlCommand oCmdClientAccounts = new SqlCommand("getClientAccts",this.ConnCdsl);
				oCmdClientAccounts.CommandType  = CommandType.StoredProcedure;
				oCmdClientAccounts=Util.SetTimeOut(oCmdClientAccounts);									
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientName",SqlDbType.VarChar ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@shortName",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientId",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@status",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@fromDate",SqlDbType.DateTime));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@toDate",SqlDbType.DateTime));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));			
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser",SqlDbType.VarChar));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdClientAccounts.Parameters.Add(outParameter);	
				oCmdClientAccounts.Parameters["@clientName"].Value  = clientName;
				oCmdClientAccounts.Parameters["@shortName"].Value  = shortName;
				oCmdClientAccounts.Parameters["@clientId"].Value = clientId;
				oCmdClientAccounts.Parameters["@status"].Value  = status;
				oCmdClientAccounts.Parameters["@fromDate"].Value  = fromDate;
				oCmdClientAccounts.Parameters["@toDate"].Value  = toDate ;
				oCmdClientAccounts.Parameters["@currentPage"].Value  = currentPage;
				oCmdClientAccounts.Parameters["@pageSize"].Value  = pageSize;
				oCmdClientAccounts.Parameters["@sessionUser"].Value  = sessionUser;

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);											
				oDbAdptr.Fill(oDTClientAccounts);
				System.Data.DataView oDVClientAccounts = new DataView(oDTClientAccounts);
				totalRecs = System.Int32.Parse(oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString()) ;
				return (oDVClientAccounts);		
			}
			catch (Exception ex)
			{	
				this.mLastError =  this.mLastError + ex.Message + query ;
				return(null);
			}			
		}
		
		/// Get Nearest ClientID.		
		public Decimal getNearestClientId(string ClientID,bool next)
		{
			/// get next big client when next : true 
			///  prev client when next : false 
			System.Data.SqlClient.SqlCommand oComm = 
				new   SqlCommand();  
			Decimal newClintId;			
			oComm.Connection = this.ConnCdsl ;
			try 
			{
				if(next)
					oComm.CommandText = "SELECT TOP 1 CLIENT_ID  FROM BO_CLIENT_MASTER WHERE CLIENT_ID > " + ClientID + " ORDER BY CLIENT_ID";
				else 
					oComm.CommandText = "SELECT TOP 1 CLIENT_ID  FROM BO_CLIENT_MASTER  WHERE CLIENT_ID < "+ ClientID +" ORDER BY CLIENT_ID DESC" ;
				newClintId = (Decimal)oComm.ExecuteScalar(); 		
				return newClintId;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return -1; 
			}
		}
		

        //Added by kajal 17/01/2017
        public System.Data.DataSet DSGetFatcaDetails(
          string clientName, string shortName, string branch, string AccountId,
          string clientId, int status, System.DateTime fromDate,
          System.DateTime toDate, bool ind, bool corp, bool cm, int currentPage, int pageSize,
          string sessionUser, ref int totalRecs)
        {
            System.Data.DataTable oDTClientAccounts =
                new System.Data.DataTable();
            string query = "";
            try
            {
                SqlCommand oCmdClientAccounts = new SqlCommand("PRC_GetFATCADetails", this.mConn);
                oCmdClientAccounts.CommandType = CommandType.StoredProcedure;

                /*@clientName ,	@shortName ,@clientId ,	@status ,@fromDate,
                *@toDate ,@currentPage ,@pageSize ,@sessionUser,@TotalRecs 
                */
                if (branch.Trim() == "") { branch = "%"; }
                if (clientName.Trim() == "") { clientName = "%"; }
                if (shortName.Trim() == "") { shortName = "%"; }
                if (clientId.Trim() == "") { clientId = "%"; }
                if (AccountId.Trim() == "") { AccountId = "%"; }

                clientName = clientName.Replace("*", "%");
                shortName = shortName.Replace("*", "%");
                clientId = clientId.Replace("*", "%");
                AccountId = AccountId.Replace("*", "%");


                clientName = clientName.Replace("?", "_");
                shortName = shortName.Replace("?", "_");
                clientId = clientId.Replace("?", "_");
                AccountId = AccountId.Replace("?", "_");

                //				clientName = clientName.Replace("'","");
                //				shortName = shortName.Replace("'","") ; 
                //				clientId = clientId.Replace("'","") ; 	
                //				AccountId = AccountId.Replace("'",""); 


                oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientName", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@shortName", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientId", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@acctId", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@branchCode", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@status", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@fromDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@toDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@ind", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@corp", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@cm", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser", SqlDbType.VarChar));
                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdClientAccounts.Parameters.Add(outParameter);

                oCmdClientAccounts.Parameters["@clientName"].Value = clientName;
                oCmdClientAccounts.Parameters["@shortName"].Value = shortName;
                oCmdClientAccounts.Parameters["@clientId"].Value = clientId;
                oCmdClientAccounts.Parameters["@acctId"].Value = AccountId;
                oCmdClientAccounts.Parameters["@branchCode"].Value = branch;
                if (status == -1)
                    oCmdClientAccounts.Parameters["@status"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@status"].Value = status;

                if (fromDate == DateTime.MinValue)
                    oCmdClientAccounts.Parameters["@fromDate"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@fromDate"].Value = fromDate;
                if (toDate == DateTime.MinValue)
                    oCmdClientAccounts.Parameters["@toDate"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@toDate"].Value = toDate;

                if (ind)
                    oCmdClientAccounts.Parameters["@ind"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@ind"].Value = 0;

                if (corp)
                    oCmdClientAccounts.Parameters["@corp"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@corp"].Value = 0;

                if (cm)
                    oCmdClientAccounts.Parameters["@cm"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@cm"].Value = 0;

                oCmdClientAccounts.Parameters["@currentPage"].Value = currentPage;
                oCmdClientAccounts.Parameters["@pageSize"].Value = pageSize;
                oCmdClientAccounts.Parameters["@sessionUser"].Value = sessionUser;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);
                DataSet oDSClientAccounts = new DataSet();
                oDbAdptr.Fill(oDSClientAccounts, "CLIENT_ACCTS");
                totalRecs = System.Int32.Parse(oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString());
                return (oDSClientAccounts);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + query;
                return (null);
            }


        }
        //end

        //Added by kajal 17/01/2017
        public bool updateFatcaDetails(string strAcctId, string countryofbirth, string countryoftin, string placeofbirth, string TinNo, string TinType, bool FatcaDetails, bool SecHoldFatcaDetails, string SecHoldCountryofBirth, string SecHoldPlaceofBirth, string SecondHoldTinNo,
                  string SecHoldTinCountry, string SecHoldTinType, bool ThrdHoldFatcaDetails, string ThrdHoldCountryofBirth, string ThrdHoldPlaceofBirth, string ThrdHoldTinNo, string ThrdHoldTinCountry, string ThrdHoldTinType,string FirstHoldKYCRefNo,string SecHoldKYCRefNo,
                string ThrdHoldKYCRefNo, string user, DateTime lstModDate, ref string retValue, ref string retMsg)
        {
            System.Data.SqlClient.SqlCommand oCommand = new SqlCommand("PRC_UpdateFATCADetails", this.mConn);
            oCommand.CommandType = System.Data.CommandType.StoredProcedure;
            try
            {
                oCommand.Parameters.Add(new SqlParameter("@ACCTID", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@FIRST_HOLDER_FATCA_DETAILS", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@FIRST_HOLDER_FATCA_COUNTRY", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@FIRST_HOLDER_FATCA_PLACE", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@FIRST_HOLDER_FATCA_TIN", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@FIRST_HOLDER_FATCA_TIN_COUNTRY", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@FIRST_HOLDER_FATCA_TIN_TYPE", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@SECOND_HOLDER_FATCA_DETAILS", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@SECOND_HOLDER_FATCA_COUNTRY", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@SECOND_HOLDER_FATCA_PLACE", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@SECOND_HOLDER_FATCA_TIN", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@SECOND_HOLDER_FATCA_TIN_COUNTRY", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@SECOND_HOLDER_FATCA_TIN_TYPE", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@THIRD_HOLDER_FATCA_DETAILS", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@THIRD_HOLDER_FATCA_COUNTRY", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@THIRD_HOLDER_FATCA_PLACE", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@THIRD_HOLDER_FATCA_TIN", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@THIRD_HOLDER_FATCA_TIN_COUNTRY", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@THIRD_HOLDER_FATCA_TIN_TYPE", SqlDbType.VarChar));

                oCommand.Parameters.Add(new SqlParameter("@FIRST_HOLDER_KYC_REF_NO", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@SECOND_HOLDER_KYC_REF_NO", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@THIRD_HOLDER_KYC_REF_NO", SqlDbType.VarChar));


                oCommand.Parameters.Add(new SqlParameter("@USER_ID", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@LAST_MODIFIED_ON", SqlDbType.DateTime));


                SqlParameter outParameter = new SqlParameter("@RET_VAL", SqlDbType.VarChar);
                outParameter.Direction = ParameterDirection.Output;
                outParameter.Size = 5;
                SqlParameter outParameter1 = new SqlParameter("@RET_MSG", SqlDbType.VarChar);
                outParameter1.Direction = ParameterDirection.Output;
                outParameter1.Size = 1000;

                oCommand.Parameters.Add(outParameter);
                oCommand.Parameters.Add(outParameter1);

                oCommand.Parameters["@ACCTID"].Value = strAcctId;
                oCommand.Parameters["@FIRST_HOLDER_FATCA_DETAILS"].Value = FatcaDetails;
                oCommand.Parameters["@FIRST_HOLDER_FATCA_COUNTRY"].Value = countryofbirth;
                oCommand.Parameters["@FIRST_HOLDER_FATCA_PLACE"].Value = placeofbirth;
                oCommand.Parameters["@FIRST_HOLDER_FATCA_TIN"].Value = TinNo;
                oCommand.Parameters["@FIRST_HOLDER_FATCA_TIN_COUNTRY"].Value = countryoftin;
                oCommand.Parameters["@FIRST_HOLDER_FATCA_TIN_TYPE"].Value = TinType;
                oCommand.Parameters["@SECOND_HOLDER_FATCA_DETAILS"].Value = SecHoldFatcaDetails;
                oCommand.Parameters["@SECOND_HOLDER_FATCA_COUNTRY"].Value = SecHoldCountryofBirth;
                oCommand.Parameters["@SECOND_HOLDER_FATCA_PLACE"].Value = SecHoldPlaceofBirth;
                oCommand.Parameters["@SECOND_HOLDER_FATCA_TIN"].Value = SecHoldPlaceofBirth;
                oCommand.Parameters["@SECOND_HOLDER_FATCA_TIN_COUNTRY"].Value = SecHoldPlaceofBirth;
                oCommand.Parameters["@SECOND_HOLDER_FATCA_TIN_TYPE"].Value = SecHoldTinType;
                oCommand.Parameters["@THIRD_HOLDER_FATCA_DETAILS"].Value = ThrdHoldFatcaDetails;
                oCommand.Parameters["@THIRD_HOLDER_FATCA_COUNTRY"].Value = ThrdHoldCountryofBirth;
                oCommand.Parameters["@THIRD_HOLDER_FATCA_PLACE"].Value = ThrdHoldPlaceofBirth;
                oCommand.Parameters["@THIRD_HOLDER_FATCA_TIN"].Value = ThrdHoldTinNo;
                oCommand.Parameters["@THIRD_HOLDER_FATCA_TIN_COUNTRY"].Value = ThrdHoldTinCountry;
                oCommand.Parameters["@THIRD_HOLDER_FATCA_TIN_TYPE"].Value = ThrdHoldTinType;


                oCommand.Parameters["@FIRST_HOLDER_KYC_REF_NO"].Value = FirstHoldKYCRefNo;
                oCommand.Parameters["@SECOND_HOLDER_KYC_REF_NO"].Value = SecHoldKYCRefNo;
                oCommand.Parameters["@THIRD_HOLDER_KYC_REF_NO"].Value = ThrdHoldKYCRefNo;
                oCommand.Parameters["@USER_ID"].Value = user;
                oCommand.Parameters["@LAST_MODIFIED_ON"].Value = lstModDate;

                oCommand.ExecuteNonQuery();

                string ProcRetVal = oCommand.Parameters["@RET_VAL"].Value.ToString();
                if (ProcRetVal == "TRUE")
                    return true;
                else
                    throw (new Exception("Error :" + ProcRetVal));

                string ProcRetMsg = oCommand.Parameters["@RET_MSG"].Value.ToString();
                if (ProcRetMsg == "FATCA Details updated successfully.")
                    return true;
                else
                    throw (new Exception("Error :" + ProcRetMsg));

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                this.mLastError += lstModDate.ToString("dd-MM-yyyy");
                return false;
            }

        }
        //end

		///  Get Charge Bank Client Account List.
		public  System.Data.DataSet DSGetChrgsBnkClientAcctList(
			string clientName, string shortName, string branch , string AccountId,
			string  clientId , string status, System.DateTime fromDate , 
			System.DateTime  toDate ,bool ind,bool corp ,bool cm,int currentPage, int pageSize,		
			string sessionUser, ref int totalRecs)
		
		{			
			System.Data.DataTable  oDTClientAccounts  =  
				new System.Data.DataTable (); 
			string query 	= "";
			try 
			{
				SqlCommand oCmdClientAccounts = new SqlCommand("getChrgsBnkClientAccts",this.ConnCdsl);
				oCmdClientAccounts.CommandType  = CommandType.StoredProcedure;

				/*@clientName ,	@shortName ,@clientId ,	@status ,@fromDate,
				*@toDate ,@currentPage ,@pageSize ,@sessionUser,@TotalRecs 
				*/	
				if(branch.Trim() =="") {branch = "%";}
				if(clientName.Trim() =="") { clientName="%";}
				if(shortName.Trim()=="") { shortName="%";}
				if(clientId.Trim()=="") { clientId="%";}
				if(AccountId.Trim()=="") {AccountId = "%";} 

				clientName = clientName.Replace("*","%");
				shortName = shortName.Replace("*","%") ; 
				clientId = clientId.Replace("*","%") ; 
				AccountId  = AccountId.Replace("*","%"); 


				clientName = clientName.Replace("?","_");
				shortName = shortName.Replace("?","_") ; 
				clientId = clientId.Replace("?","_") ; 
				AccountId  =  AccountId.Replace("?", "_") ; 

				//				clientName = clientName.Replace("'","");
				//				shortName = shortName.Replace("'","") ; 
				//				clientId = clientId.Replace("'","") ; 	
				//				AccountId = AccountId.Replace("'",""); 


				oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientName",SqlDbType.VarChar ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@shortName",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientId",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@acctId",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@branchCode",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@status",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@fromDate",SqlDbType.DateTime));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@toDate",SqlDbType.DateTime));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@ind",SqlDbType.Int));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@corp",SqlDbType.Int));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@cm",SqlDbType.Int));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));			
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser",SqlDbType.VarChar));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdClientAccounts.Parameters.Add(outParameter);					

				oCmdClientAccounts.Parameters["@clientName"].Value  = clientName;
				oCmdClientAccounts.Parameters["@shortName"].Value  = shortName;
				oCmdClientAccounts.Parameters["@clientId"].Value = clientId;				
				oCmdClientAccounts.Parameters["@acctId"].Value = AccountId;				
				oCmdClientAccounts.Parameters["@branchCode"].Value = branch;
				oCmdClientAccounts.Parameters["@status"].Value  = status.ToString();
				oCmdClientAccounts.Parameters["@status"].Size =8000;
				if (fromDate == DateTime.MinValue)
					oCmdClientAccounts.Parameters["@fromDate"].Value  = System.DBNull.Value;				
				else 
					oCmdClientAccounts.Parameters["@fromDate"].Value  = fromDate;					
				if (toDate==DateTime.MinValue)
					oCmdClientAccounts.Parameters["@toDate"].Value  = System.DBNull.Value;
				else 
					oCmdClientAccounts.Parameters["@toDate"].Value  = toDate ;

				if (ind)
					oCmdClientAccounts.Parameters["@ind"].Value =1;	
				else
					oCmdClientAccounts.Parameters["@ind"].Value =0;	

				if (corp)
					oCmdClientAccounts.Parameters["@corp"].Value =1;	
				else 
					oCmdClientAccounts.Parameters["@corp"].Value =0;	

				if(cm)
					oCmdClientAccounts.Parameters["@cm"].Value =1;	
				else 
					oCmdClientAccounts.Parameters["@cm"].Value =0;	

				oCmdClientAccounts.Parameters["@currentPage"].Value  = currentPage;
				oCmdClientAccounts.Parameters["@pageSize"].Value  = pageSize;
				oCmdClientAccounts.Parameters["@sessionUser"].Value  = sessionUser;
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);				
				DataSet  oDSClientAccounts = new DataSet();				
				oDbAdptr.Fill(oDSClientAccounts,"CLIENT_ACCTS");
				totalRecs = System.Int32.Parse( oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString()) ;								
				return (oDSClientAccounts);		
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message + query ;
				return(null);
			}			
		
		
		}

		
		/// Get Client Account List.
		public  System.Data.DataSet DSGetClientAccountList(
			string clientName, string shortName, string branch , string AccountId,
			string  clientId , string status, System.DateTime fromDate , 
			System.DateTime  toDate ,bool ind,bool corp ,bool cm, int currentPage, int pageSize,		
			string sessionUser, ref int totalRecs)
		
		{			
			System.Data.DataTable  oDTClientAccounts  =  
				new System.Data.DataTable (); 
			string query 	= "";
			try 
			{					
				SqlCommand oCmdClientAccounts = new SqlCommand("getClientAccts",this.ConnCdsl);
				oCmdClientAccounts.CommandType  = CommandType.StoredProcedure;
				oCmdClientAccounts=Util.SetTimeOut(oCmdClientAccounts);
				/*@clientName ,	@shortName ,@clientId ,	@status ,@fromDate,
				*@toDate ,@currentPage ,@pageSize ,@sessionUser,@TotalRecs 
				*/	
				if(branch.Trim() =="") {branch = "%";}
				if(clientName.Trim() =="") { clientName="%";}
				if(shortName.Trim()=="") { shortName="%";}
				if(clientId.Trim()=="") { clientId="%";}
				if(AccountId.Trim()=="") {AccountId = "%";} 
				
				clientName = clientName.Replace("*","%");
				shortName = shortName.Replace("*","%") ; 
				clientId = clientId.Replace("*","%") ; 
				AccountId  = AccountId.Replace("*","%"); 


				clientName = clientName.Replace("?","_");
				shortName = shortName.Replace("?","_") ; 
				clientId = clientId.Replace("?","_") ; 
				AccountId  =  AccountId.Replace("?", "_") ; 

				//				clientName = clientName.Replace("'","");
				//				shortName = shortName.Replace("'","") ; 
				//				clientId = clientId.Replace("'","") ; 	
				//				AccountId = AccountId.Replace("'",""); 


				oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientName",SqlDbType.VarChar ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@shortName",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientId",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@acctId",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@branchCode",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@status",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@fromDate",SqlDbType.DateTime));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@toDate",SqlDbType.DateTime));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@ind",SqlDbType.Int));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@corp",SqlDbType.Int));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@cm",SqlDbType.Int));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));			
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser",SqlDbType.VarChar));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdClientAccounts.Parameters.Add(outParameter);					

				oCmdClientAccounts.Parameters["@clientName"].Value  = clientName;
				oCmdClientAccounts.Parameters["@shortName"].Value  = shortName;
				oCmdClientAccounts.Parameters["@clientId"].Value = clientId;				
				oCmdClientAccounts.Parameters["@acctId"].Value = AccountId;				
				oCmdClientAccounts.Parameters["@branchCode"].Value = branch;
				oCmdClientAccounts.Parameters["@status"].Value  = status.ToString();
				oCmdClientAccounts.Parameters["@status"].Size =8000;
				if (fromDate == DateTime.MinValue)
					oCmdClientAccounts.Parameters["@fromDate"].Value  = System.DBNull.Value;				
				else 
					oCmdClientAccounts.Parameters["@fromDate"].Value  = fromDate;					
				if ((toDate==DateTime.MinValue)|| (toDate==DateTime.MaxValue))
					oCmdClientAccounts.Parameters["@toDate"].Value  = System.DBNull.Value;
				else 
					oCmdClientAccounts.Parameters["@toDate"].Value  = toDate ;

				if (ind)
					oCmdClientAccounts.Parameters["@ind"].Value =1;	
				else
					oCmdClientAccounts.Parameters["@ind"].Value =0;	

				if (corp)
					oCmdClientAccounts.Parameters["@corp"].Value =1;	
				else 
					oCmdClientAccounts.Parameters["@corp"].Value =0;	

				if(cm)
					oCmdClientAccounts.Parameters["@cm"].Value =1;	
				else 
					oCmdClientAccounts.Parameters["@cm"].Value =0;	

				oCmdClientAccounts.Parameters["@currentPage"].Value  = currentPage;
				oCmdClientAccounts.Parameters["@pageSize"].Value  = pageSize;
				oCmdClientAccounts.Parameters["@sessionUser"].Value  = sessionUser;
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);				
				DataSet  oDSClientAccounts = new DataSet();				
				oDbAdptr.Fill(oDSClientAccounts,"CLIENT_ACCTS");
				totalRecs = System.Int32.Parse( oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString()) ;								
				return (oDSClientAccounts);		
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message + query ;
				return(null);
			}			
		
		
		}
		
		
//NEW OVERLOAD
		public  System.Data.DataSet DSGetClientAccountList(
			string clientName, string shortName, string branch , string AccountId,
			string  clientId , string LocId, string status,string bstatus,System.DateTime fromDate , 
			System.DateTime  toDate ,bool ind,bool corp ,bool cm,string BankAcctNo,int currentPage, int pageSize,		
			string sessionUser, ref int totalRecs, string PanNo,string OP_ID,string TradingID,
            string BSDAFlag, string RGESSFlag, string PhoneNo, string EmailId, string ModifiedBy)
		
		{			
			System.Data.DataTable  oDTClientAccounts  = new System.Data.DataTable (); 
			string query 	= "";
			try 
			{		
				SqlCommand oCmdClientAccounts = null;
				if(OP_ID == "RELEASE_ACCTS" || OP_ID == "CANCEL_ACCTS" ||OP_ID =="REJECT_ACCTS" || OP_ID == "RELEASE_PENDING_ACCTS" || OP_ID == "VIEW_NEW" || OP_ID == "MODIFY_NEW" ||OP_ID =="UN_RELEASE")
				{
					oCmdClientAccounts = new SqlCommand("getClientNewAccts",this.ConnCdsl);
				}
				else
				{
					oCmdClientAccounts = new SqlCommand("getClientAccts",this.ConnCdsl);
				}
				oCmdClientAccounts=Util.SetTimeOut(oCmdClientAccounts);
				
				oCmdClientAccounts.CommandType  = CommandType.StoredProcedure;

				/*@clientName ,	@shortName ,@clientId ,	@status ,@fromDate,
				*@toDate ,@currentPage ,@pageSize ,@sessionUser,@TotalRecs 
				*/	
				if(branch.Trim() =="") {branch = "%";}
				if(clientName.Trim() =="") { clientName="%";}
				if(shortName.Trim()=="") { shortName="%";}
				if(clientId.Trim()=="") { clientId="%";}
				if(AccountId.Trim()=="") {AccountId = "%";} 
				if(BankAcctNo.Trim()=="") {BankAcctNo = "%";} 
				if(TradingID.Trim()=="") {TradingID = "%";}
                if (PhoneNo.Trim() == "") {PhoneNo = "%";}
                if (EmailId.Trim() == "") {EmailId = "%";}
                if (ModifiedBy.Trim() == "") { ModifiedBy = "%"; }                

                clientName = clientName.Replace("*","%");
				shortName = shortName.Replace("*","%") ; 
				clientId = clientId.Replace("*","%") ; 
				AccountId  = AccountId.Replace("*","%"); 
				BankAcctNo  = BankAcctNo.Replace("*","%"); 
				TradingID  = TradingID.Replace("*","%"); 


				clientName = clientName.Replace("?","_");
				shortName = shortName.Replace("?","_") ; 
				clientId = clientId.Replace("?","_") ; 
				AccountId  =  AccountId.Replace("?", "_") ; 
				BankAcctNo  =  BankAcctNo.Replace("?", "_") ; 
				TradingID  =  TradingID.Replace("?", "_") ; 


				//				clientName = clientName.Replace("'","");
				//				shortName = shortName.Replace("'","") ; 
				//				clientId = clientId.Replace("'","") ; 	
				//				AccountId = AccountId.Replace("'",""); 


				oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientName",SqlDbType.VarChar ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@shortName",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientId",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@acctId",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@branchCode",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@status",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,50));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@benefstatus",SqlDbType.VarChar,24));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@fromDate",SqlDbType.DateTime));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@toDate",SqlDbType.DateTime));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@ind",SqlDbType.Int));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@corp",SqlDbType.Int));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@cm",SqlDbType.Int));
				//added
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@BankAcctNo",SqlDbType.VarChar,30));
				//end
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));			
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@Pan_No",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser",SqlDbType.VarChar));
				//oCmdClientAccounts.Parameters.Add(new SqlParameter("@BankAcctNo",SqlDbType.VarChar,16));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@TradingID",SqlDbType.VarChar,15));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@BSDAFlag",SqlDbType.VarChar,3));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@RGESSFlag",SqlDbType.VarChar,3));				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@PhoneNo", SqlDbType.VarChar, 25));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@EmailId", SqlDbType.VarChar, 50));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@Modified_BY", SqlDbType.VarChar, 20));
                
                outParameter.Direction = ParameterDirection.Output; 
				oCmdClientAccounts.Parameters.Add(outParameter);					

				oCmdClientAccounts.Parameters["@clientName"].Value  = clientName;
				oCmdClientAccounts.Parameters["@shortName"].Value  = shortName;
				oCmdClientAccounts.Parameters["@clientId"].Value = clientId;				
				oCmdClientAccounts.Parameters["@acctId"].Value = AccountId;				
				oCmdClientAccounts.Parameters["@branchCode"].Value = branch;

				if(bstatus.Equals("0"))
					oCmdClientAccounts.Parameters["@benefstatus"].Value  = System.DBNull.Value; 
				else
					oCmdClientAccounts.Parameters["@benefstatus"].Value  = bstatus.ToString();

				if(LocId.Trim().Length !=0) 
					oCmdClientAccounts.Parameters["@LocId"].Value  = LocId;				
				else
					oCmdClientAccounts.Parameters["@LocId"].Value  = System.DBNull.Value; 
					

				oCmdClientAccounts.Parameters["@status"].Value  = status.ToString();
				oCmdClientAccounts.Parameters["@status"].Size =8000;
				if (fromDate == DateTime.MinValue)
					oCmdClientAccounts.Parameters["@fromDate"].Value  = System.DBNull.Value;				
				else 
					oCmdClientAccounts.Parameters["@fromDate"].Value  = fromDate;					
				if (toDate==DateTime.MinValue)
					oCmdClientAccounts.Parameters["@toDate"].Value  = System.DBNull.Value;
				else 
					oCmdClientAccounts.Parameters["@toDate"].Value  = toDate ;

				if (ind)
					oCmdClientAccounts.Parameters["@ind"].Value =1;	
				else
					oCmdClientAccounts.Parameters["@ind"].Value =0;	

				if (corp)
					oCmdClientAccounts.Parameters["@corp"].Value =1;	
				else 
					oCmdClientAccounts.Parameters["@corp"].Value =0;	

				if(cm)
					oCmdClientAccounts.Parameters["@cm"].Value =1;	
				else 
					oCmdClientAccounts.Parameters["@cm"].Value =0;	
				//Added
				oCmdClientAccounts.Parameters["@BankAcctNo"].Value  = BankAcctNo;
				//End
				oCmdClientAccounts.Parameters["@currentPage"].Value  = currentPage;
				oCmdClientAccounts.Parameters["@pageSize"].Value  = pageSize;
				if(PanNo != "")
					oCmdClientAccounts.Parameters["@Pan_No"].Value  = PanNo;
				else
					oCmdClientAccounts.Parameters["@Pan_No"].Value  = System.DBNull.Value;

				oCmdClientAccounts.Parameters["@sessionUser"].Value  = sessionUser;
				//oCmdClientAccounts.Parameters["@BankAcctNo"].Value  = BankAcctNo;
				oCmdClientAccounts.Parameters["@TradingID"].Value  = TradingID;
				oCmdClientAccounts.Parameters["@BSDAFlag"].Value  = BSDAFlag;
				oCmdClientAccounts.Parameters["@RGESSFlag"].Value  = RGESSFlag;
                if (PhoneNo != "")
                    oCmdClientAccounts.Parameters["@PhoneNo"].Value = PhoneNo;
                else
                    oCmdClientAccounts.Parameters["@PhoneNo"].Value = System.DBNull.Value;
                if (EmailId != "")
                    oCmdClientAccounts.Parameters["@EmailId"].Value = EmailId;
                else
                    oCmdClientAccounts.Parameters["@EmailId"].Value = System.DBNull.Value;

                if (ModifiedBy != "")
                    oCmdClientAccounts.Parameters["@Modified_BY"].Value = ModifiedBy;
                else
                    oCmdClientAccounts.Parameters["@Modified_BY"].Value = System.DBNull.Value;
                
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);				
				DataSet  oDSClientAccounts = new DataSet();				
				oDbAdptr.Fill(oDSClientAccounts,"CLIENT_ACCTS");
				totalRecs = System.Int32.Parse( oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString()) ;								
				return (oDSClientAccounts);		
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message + query ;
				return(null);
			}			
		
		
		}




		public  System.Data.DataSet DSGetClientAccountList(
			string clientName, string shortName, string branch , string AccountId,
			string  clientId , string LocId, string status,string bstatus,System.DateTime fromDate , 
			System.DateTime  toDate ,bool ind,bool corp ,bool cm,string BankAcctNo,int currentPage, int pageSize,		
			string sessionUser, ref int totalRecs)
		
		{			
			System.Data.DataTable  oDTClientAccounts  =  
				new System.Data.DataTable (); 
			string query 	= "";
			try 
			{					
				SqlCommand oCmdClientAccounts = new SqlCommand("getClientAccts",this.ConnCdsl);
				oCmdClientAccounts.CommandType  = CommandType.StoredProcedure;
				oCmdClientAccounts=Util.SetTimeOut(oCmdClientAccounts);
				/*@clientName ,	@shortName ,@clientId ,	@status ,@fromDate,
				*@toDate ,@currentPage ,@pageSize ,@sessionUser,@TotalRecs 
				*/	
				if(branch.Trim() =="") {branch = "%";}
				if(clientName.Trim() =="") { clientName="%";}
				if(shortName.Trim()=="") { shortName="%";}
				if(clientId.Trim()=="") { clientId="%";}
				if(AccountId.Trim()=="") {AccountId = "%";} 
				if(BankAcctNo.Trim()=="") {BankAcctNo = "%";} 

				clientName = clientName.Replace("*","%");
				shortName = shortName.Replace("*","%") ; 
				clientId = clientId.Replace("*","%") ; 
				AccountId  = AccountId.Replace("*","%"); 
				BankAcctNo  = BankAcctNo.Replace("*","%"); 


				clientName = clientName.Replace("?","_");
				shortName = shortName.Replace("?","_") ; 
				clientId = clientId.Replace("?","_") ; 
				AccountId  =  AccountId.Replace("?", "_") ; 
				BankAcctNo  =  BankAcctNo.Replace("?", "_") ; 


				//				clientName = clientName.Replace("'","");
				//				shortName = shortName.Replace("'","") ; 
				//				clientId = clientId.Replace("'","") ; 	
				//				AccountId = AccountId.Replace("'",""); 


				oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientName",SqlDbType.VarChar ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@shortName",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientId",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@acctId",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@branchCode",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@status",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,50));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@benefstatus",SqlDbType.VarChar,24));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@fromDate",SqlDbType.DateTime));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@toDate",SqlDbType.DateTime));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@ind",SqlDbType.Int));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@corp",SqlDbType.Int));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@cm",SqlDbType.Int));
				//added
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@BankAcctNo",SqlDbType.VarChar,30));
				//end
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));			
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser",SqlDbType.VarChar));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdClientAccounts.Parameters.Add(outParameter);					

				oCmdClientAccounts.Parameters["@clientName"].Value  = clientName;
				oCmdClientAccounts.Parameters["@shortName"].Value  = shortName;
				oCmdClientAccounts.Parameters["@clientId"].Value = clientId;				
				oCmdClientAccounts.Parameters["@acctId"].Value = AccountId;				
				oCmdClientAccounts.Parameters["@branchCode"].Value = branch;

				if(bstatus.Equals("0"))
					oCmdClientAccounts.Parameters["@benefstatus"].Value  = System.DBNull.Value; 
				else
					oCmdClientAccounts.Parameters["@benefstatus"].Value  = bstatus.ToString();

				if(LocId.Trim().Length !=0) 
					oCmdClientAccounts.Parameters["@LocId"].Value  = LocId;				
				else
					oCmdClientAccounts.Parameters["@LocId"].Value  = System.DBNull.Value; 
					

				oCmdClientAccounts.Parameters["@status"].Value  = status.ToString();
				oCmdClientAccounts.Parameters["@status"].Size =8000;
				if (fromDate == DateTime.MinValue)
					oCmdClientAccounts.Parameters["@fromDate"].Value  = System.DBNull.Value;				
				else 
					oCmdClientAccounts.Parameters["@fromDate"].Value  = fromDate;					
				if (toDate==DateTime.MinValue)
					oCmdClientAccounts.Parameters["@toDate"].Value  = System.DBNull.Value;
				else 
					oCmdClientAccounts.Parameters["@toDate"].Value  = toDate ;

				if (ind)
					oCmdClientAccounts.Parameters["@ind"].Value =1;	
				else
					oCmdClientAccounts.Parameters["@ind"].Value =0;	

				if (corp)
					oCmdClientAccounts.Parameters["@corp"].Value =1;	
				else 
					oCmdClientAccounts.Parameters["@corp"].Value =0;	

				if(cm)
					oCmdClientAccounts.Parameters["@cm"].Value =1;	
				else 
					oCmdClientAccounts.Parameters["@cm"].Value =0;	
				//Added
				oCmdClientAccounts.Parameters["@BankAcctNo"].Value  = BankAcctNo;
				//End
				oCmdClientAccounts.Parameters["@currentPage"].Value  = currentPage;
				oCmdClientAccounts.Parameters["@pageSize"].Value  = pageSize;
				oCmdClientAccounts.Parameters["@sessionUser"].Value  = sessionUser;
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);				
				DataSet  oDSClientAccounts = new DataSet();				
				oDbAdptr.Fill(oDSClientAccounts,"CLIENT_ACCTS");
				totalRecs = System.Int32.Parse( oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString()) ;								
				return (oDSClientAccounts);		
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message + query ;
				return(null);
			}			
		
		
		}

		/// <summary>
		/// Takes in account id and rejection reason code 
		/// rejects the client account  
		/// </summary>
		/// <param name="sAccountId"></param>
		/// <param name="RejectionReasons"></param>
		/// <param name="clientTimeStamp"></param>
		/// <returns></returns>
		public bool RejectClient(string sAccountId, string RejectionReasons ,DateTime clientTimeStamp)
		{	
			bool retVal = false;
			this.mLastError = "";
			AccountResponse response = new AccountResponse();
			try 
			{							
				SqlCommand oCmd = new SqlCommand("RejectAccount",this.ConnCdsl);
				oCmd.Connection = this.ConnCdsl;						
				if(this.Transaction != null)
					oCmd.Transaction = this.Transaction ;												
				oCmd.CommandType  = CommandType.StoredProcedure;																
				oCmd.Parameters.Add(new SqlParameter("@clientId",SqlDbType.VarChar ));
				oCmd.Parameters.Add(new SqlParameter("@rejectionReason",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@clientTimeStamp",SqlDbType.DateTime));										
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);	
				oCmd.Parameters["@clientId"].Value  = sAccountId ;
				oCmd.Parameters["@rejectionReason"].Value  = RejectionReasons ;
				oCmd.Parameters["@clientTimeStamp"].Value = clientTimeStamp  ;					
				oCmd.ExecuteNonQuery(); 				
				int ProcRetVal = System.Int32.Parse(oCmd.Parameters["@retValue"].Value.ToString());
				switch(ProcRetVal)
				{
					case 0 :
						retVal = true;								
						break;
					case 1 :
						this.mLastError = "Unspecified error 1" ;	
						break;	
					case 2 :							 
						this.mLastError = "Unspecified error 2" ;	
						break;	
					case 3 :
						this.mLastError = "Records updated by some other user" ;
						break;	
					case 4 :
						this.mLastError= "Unspecified error 4" ;	;	
						break;	
					case 9 :
						this.mLastError ="Unspecified error 9";	
						break;	
					default:				
						this.mLastError = "Unspecified error "; 				
						break;
				}				
			}
			catch (Exception ex)
			{
				this.mLastError = "AccountManager : "+ex.Message ; 
				retVal = false;
			}
			return (retVal);
		}


        //Sidhhesg|28-08-2025| CDSL Add Beneficiary
        public bool RejectBenfClient(string sBenfAccountId, string RejectionReasons, DateTime clientTimeStamp)
        {
            bool retVal = false;
            this.mLastError = "";
            AccountResponse response = new AccountResponse();
            try
            {
                SqlCommand oCmd = new SqlCommand("RejectBenfAccount", this.mConnCDSL);
                oCmd.Connection = this.mConnCdsl;  //dataConnectionNSDL; siddheshGundal  use the connection from CDSLComponents getting error for 'dataConnectionCDSL' as commented above
                if (this.Transaction != null)
                    oCmd.Transaction = this.Transaction;
                oCmd.CommandType = CommandType.StoredProcedure;
                oCmd.Parameters.Add(new SqlParameter("@benfRequestId", SqlDbType.VarChar));
                oCmd.Parameters.Add(new SqlParameter("@rejectionReason", SqlDbType.VarChar));
                oCmd.Parameters.Add(new SqlParameter("@clientTimeStamp", SqlDbType.DateTime));
                SqlParameter outParameter = new SqlParameter("@retValue", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmd.Parameters.Add(outParameter);
                oCmd.Parameters["@benfRequestId"].Value = sBenfAccountId;
                oCmd.Parameters["@rejectionReason"].Value = RejectionReasons;
                oCmd.Parameters["@clientTimeStamp"].Value = clientTimeStamp;
                oCmd.ExecuteNonQuery();
                int ProcRetVal = System.Int32.Parse(oCmd.Parameters["@retValue"].Value.ToString());
                switch (ProcRetVal)
                {
                    case 0:
                        retVal = true;
                        break;
                    case 1:
                        this.mLastError = "Unspecified error 1";
                        break;
                    case 2:
                        this.mLastError = "Unspecified error 2";
                        break;
                    case 3:
                        this.mLastError = "Records updated by some other user";
                        break;
                    case 4:
                        this.mLastError = "Unspecified error 4"; ;
                        break;
                    case 9:
                        this.mLastError = "Unspecified error 9";
                        break;
                    default:
                        this.mLastError = "Unspecified error ";
                        break;
                }
            }
            catch (Exception ex)
            {
                this.mLastError = "AccountManager : " + ex.Message;
                retVal = false;
            }
            return (retVal);
        }
        public bool CancelClient(string sAccountId, DateTime clientTimeStamp)
		{	
			bool retVal = false;
			this.mLastError = "";
			AccountResponse response = new AccountResponse();
			try 
			{							
				SqlCommand oCmdRelease = new SqlCommand("CancelAccount",this.ConnCdsl);
				oCmdRelease.Connection = this.ConnCdsl;						
				if(this.Transaction != null)
					oCmdRelease.Transaction = this.Transaction ;												
				oCmdRelease.CommandType  = CommandType.StoredProcedure;																
				oCmdRelease.Parameters.Add(new SqlParameter("@clientId",SqlDbType.VarChar ));
				oCmdRelease.Parameters.Add(new SqlParameter("@statusCode",SqlDbType.Int));
				oCmdRelease.Parameters.Add(new SqlParameter("@clientTimeStamp",SqlDbType.DateTime));										
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRelease.Parameters.Add(outParameter);	
				oCmdRelease.Parameters["@clientId"].Value  = sAccountId ;
				oCmdRelease.Parameters["@statusCode"].Value  = AccountManager.CANCELLED_AT_BO ;
				oCmdRelease.Parameters["@clientTimeStamp"].Value = clientTimeStamp  ;					
				oCmdRelease.ExecuteNonQuery(); 				
				int ProcRetVal = System.Int32.Parse(oCmdRelease.Parameters["@retValue"].Value.ToString());
				switch(ProcRetVal)
				{
					case 0 :
						retVal = true;								
						break;
					case 1 :
						this.mLastError = "Unspecified error 1" ;	
						break;	
					case 2 :							 
						this.mLastError = "Unspecified error 2" ;	
						break;	
					case 3 :
						this.mLastError = "Records updated by some other user" ;
						break;	
					case 4 :
						this.mLastError= "Unspecified error 4" ;	;	
						break;	
					case 9 :
						this.mLastError ="Unspecified error 9";	
						break;	
					default:				
						this.mLastError = "Unspecified error "; 				
						break;
				}
				
			}
			catch (Exception ex)
			{
				this.mLastError = "AccountManager : "+ex.Message ; 
				retVal = false;
			}
			return (retVal);
		}
				
		/// <summary>
		/// 
		/// </summary>
		/// <param name="accountIdList"></param>
		/// <param name="clientTimeStamp"></param>
		/// <returns></returns>
		public ArrayList  CancelClients(System.Collections.ArrayList accountIdList,DateTime clientTimeStamp )
		{
			ArrayList  responseList = new ArrayList(); 			
			
			try 
			{
				foreach (string accountId in accountIdList )			
				{							
					//SqlCommand oCmdRelease = new SqlCommand("ReleaseAccount",this.ConnCdsl);
					SqlCommand oCmdRelease = new SqlCommand("CancelAccount",this.ConnCdsl);
					oCmdRelease.Connection = this.ConnCdsl;						
					if(this.Transaction != null)
						oCmdRelease.Transaction = this.Transaction ;												
					oCmdRelease.CommandType  = CommandType.StoredProcedure;																
					oCmdRelease.Parameters.Add(new SqlParameter("@clientId",SqlDbType.VarChar ));
					oCmdRelease.Parameters.Add(new SqlParameter("@statusCode",SqlDbType.Int));
					oCmdRelease.Parameters.Add(new SqlParameter("@clientTimeStamp",SqlDbType.DateTime));										
					SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
					outParameter.Direction = ParameterDirection.Output; 
					oCmdRelease.Parameters.Add(outParameter);	
					oCmdRelease.Parameters["@clientId"].Value  = accountId ;
					oCmdRelease.Parameters["@statusCode"].Value  = AccountManager.CANCELLED_AT_BO ;
					oCmdRelease.Parameters["@clientTimeStamp"].Value = clientTimeStamp  ;					
					oCmdRelease.ExecuteNonQuery(); 
					AccountResponse response = new  AccountResponse();					                     
					response.clientId = accountId;
					int retVal = System.Int32.Parse(oCmdRelease.Parameters["@retValue"].Value.ToString());
					switch(retVal)
					{
						case 1 :
							response.retMessage = "";	
							break;	
						case 2 :							 
							response.retMessage = "" ;	
							break;	
						case 3 :
							response.retMessage = "Records updated by some other user" ;
							break;	
						case 4 :
							response.retMessage="";	
							break;	
						case 9 :
							response.retMessage ="Unknown error";	
							break;	
						default:				
							response.retMessage= ""; 				
							break ;	
					}					 
					responseList.Add (response);					
				}

				return (responseList);
			}
			catch (Exception ex)
			{
				this.mLastError = "AccountManager : "+ex.Message ; 
				return(null) ;
			}	

		}

		public bool AuthoriseClientAcct(string sAccountId, DateTime clientTimeStamp, bool forceRelease,string UserId,int ActiveClientCount, ref int BoStatus)
		{	
			bool retVal = false;
			this.mLastError = "";
			AccountResponse response = new AccountResponse();
			try 
			{							
				SqlCommand oCmdRelease = new SqlCommand("ReleaseAccount",this.ConnCdsl);
				oCmdRelease.Connection = this.ConnCdsl;						
				if(this.Transaction != null)
					oCmdRelease.Transaction = this.Transaction ;												
				oCmdRelease.CommandType  = CommandType.StoredProcedure;																
				oCmdRelease.Parameters.Add(new SqlParameter("@clientId",SqlDbType.VarChar ));
				oCmdRelease.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8 ));
				oCmdRelease.Parameters.Add(new SqlParameter("@statusCode",SqlDbType.Int));
				oCmdRelease.Parameters.Add(new SqlParameter("@clientTimeStamp",SqlDbType.DateTime));					
				oCmdRelease.Parameters.Add(new SqlParameter("@forceRelease",SqlDbType.Bit));	
				oCmdRelease.Parameters.Add(new SqlParameter("@DpDeliteCall",SqlDbType.Char,1));
				oCmdRelease.Parameters.Add(new SqlParameter("@ActiveCliCnt",SqlDbType.Int));										
				
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRelease.Parameters.Add(outParameter);	

				outParameter = new SqlParameter("@BO_STATUS",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRelease.Parameters.Add(outParameter);	

				oCmdRelease.Parameters["@clientId"].Value  = sAccountId ;
				oCmdRelease.Parameters["@UserId"].Value  = UserId ;
				oCmdRelease.Parameters["@statusCode"].Value  = AccountManager.STATE_RELEASED_AT_BO ;
				oCmdRelease.Parameters["@clientTimeStamp"].Value = clientTimeStamp  ;
				if(forceRelease)
					oCmdRelease.Parameters["@forceRelease"].Value  = 1;										
				else 
					oCmdRelease.Parameters["@forceRelease"].Value  = 0;		

				oCmdRelease.Parameters["@DpDeliteCall"].Value  = "Y";
				oCmdRelease.Parameters["@ActiveCliCnt"].Value  = ActiveClientCount;

				oCmdRelease.ExecuteNonQuery(); 
					
				int ProcRetVal = System.Int32.Parse(oCmdRelease.Parameters["@retValue"].Value.ToString());
				int Bo_Status = 0;
				try
				{
					Bo_Status  = System.Int32.Parse(oCmdRelease.Parameters["@BO_STATUS"].Value.ToString());
				}
				catch (Exception ex)
				{}

				switch(ProcRetVal)
				{
					case 0 :
					{
						BoStatus = Bo_Status ;
						retVal = true;								
						break;
					}
					case 1 :
						this.mLastError = "Document not sumitted";	
						break;	
					case 2 :							 
						this.mLastError = "Unspecified error 2" ;	
						break;	
					case 3 :
						this.mLastError = "Records updated by some other user" ;
						break;	
					case 4 :
						this.mLastError="Unexpected error. Record not found";	
						break;	
					case 5 :
						this.mLastError="Failed to release. No of active client is exceeded";
						break;
					case 9 :
						this.mLastError ="Unspecified error 9";	
						break;	
					default:				
						this.mLastError = "Unspecified error "; 				
						break;
				}
				
			}
			catch (Exception ex)
			{
				this.mLastError = "AccountManager : "+ex.Message ; 
				retVal = false;
			}
			return (retVal);
		}
		
		public bool SaveScannedSlipDetails(eDPBOS.CDSL.SlipDetails oSlip)
		{
			try
			{
				SqlCommand oCmdScanedSlip = new SqlCommand("prcAddModifyScanSlips",this.ConnCdsl);
				oCmdScanedSlip.Connection = this.ConnCdsl;						
														
				oCmdScanedSlip.CommandType  = CommandType.StoredProcedure;																
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@instruction_code",SqlDbType.VarChar,2 ));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@slip_series",SqlDbType.VarChar,8 ));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@slip_no",SqlDbType.Decimal));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@slip_image",SqlDbType.Image));					
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@scan_by",SqlDbType.VarChar,8));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@scan_on",SqlDbType.DateTime));	

				oCmdScanedSlip.Parameters.Add(new SqlParameter("@AUTHORIZED_BY",SqlDbType.VarChar,8));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@AUTHORIZED_ON",SqlDbType.DateTime));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.DateTime));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@STATUS",SqlDbType.SmallInt));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@operation",SqlDbType.Char));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@slip_id",SqlDbType.Int));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@ImageFileName",SqlDbType.VarChar,50));
				
				SqlParameter outParameter = new SqlParameter("@RetVal",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdScanedSlip.Parameters.Add(outParameter);	

				outParameter = new SqlParameter("@RetMsg",SqlDbType.VarChar,255);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdScanedSlip.Parameters.Add(outParameter);
				if(oSlip.InstCode !="")
				{
					oCmdScanedSlip.Parameters["@instruction_code"].Value = oSlip.InstCode;
				}
				else
				{
					oCmdScanedSlip.Parameters["@instruction_code"].Value  = System.DBNull.Value;
				}
				if(oSlip.SlipSeries != "")
				{
					oCmdScanedSlip.Parameters["@slip_series"].Value = oSlip.SlipSeries;
				}
				else
				{
					oCmdScanedSlip.Parameters["@slip_series"].Value = System.DBNull.Value;
				}
				if(oSlip.SlipNo!= 0)
				{
					oCmdScanedSlip.Parameters["@slip_no"].Value = oSlip.SlipNo;
				}
				else
				{
					oCmdScanedSlip.Parameters["@slip_no"].Value = System.DBNull.Value;
				}
				if(oSlip.SigBytes != null)
					oCmdScanedSlip.Parameters["@slip_image"].Value = oSlip.SigBytes;
				else
					oCmdScanedSlip.Parameters["@slip_image"].Value = System.DBNull.Value;
				if(oSlip.ScanBy!="")
				{
					oCmdScanedSlip.Parameters["@scan_by"].Value = oSlip.ScanBy;
				}
				else
				{
					oCmdScanedSlip.Parameters["@scan_by"].Value = System.DBNull.Value;
				}
				if(oSlip.ScanOn !=System.DateTime.MinValue)
				{
					oCmdScanedSlip.Parameters["@scan_on"].Value = oSlip.ScanOn;
				}
				else
				{
					oCmdScanedSlip.Parameters["@scan_on"].Value = System.DBNull.Value;
				}
				if(oSlip.AuthBy != "")
				{
					oCmdScanedSlip.Parameters["@AUTHORIZED_BY"].Value = oSlip.AuthBy;
				}
				else
				{
					oCmdScanedSlip.Parameters["@AUTHORIZED_BY"].Value = System.DBNull.Value;
				}
				if(oSlip.AuthOn !=System.DateTime.MinValue)
				{
					oCmdScanedSlip.Parameters["@AUTHORIZED_ON"].Value = oSlip.AuthOn;
				}
				else
				{
					oCmdScanedSlip.Parameters["@AUTHORIZED_ON"].Value =System.DBNull.Value;
				}
				if(oSlip.Remarks !="")
				{
					oCmdScanedSlip.Parameters["@REMARKS"].Value =oSlip.Remarks;
				}
				else
				{
					oCmdScanedSlip.Parameters["@REMARKS"].Value =System.DBNull.Value;
				}
				if(oSlip.Status != 0)
				{
					oCmdScanedSlip.Parameters["@STATUS"].Value =oSlip.Status;
				}
				else
				{
					oCmdScanedSlip.Parameters["@STATUS"].Value =System.DBNull.Value;
				}
				if(oSlip.Operation != "")
				{
					oCmdScanedSlip.Parameters["@operation"].Value = oSlip.Operation;
				}
				else
				{
					oCmdScanedSlip.Parameters["@operation"].Value = System.DBNull.Value;
				}
				if(oSlip.SlipId != 0)
				{
					oCmdScanedSlip.Parameters["@slip_id"].Value = oSlip.SlipId;
				}
				else
				{
					oCmdScanedSlip.Parameters["@slip_id"].Value =System.DBNull.Value;
				}
				if(oSlip.ImageFileName!= "")
				{
					oCmdScanedSlip.Parameters["@ImageFileName"].Value =oSlip.ImageFileName;
				}
				else
				{
					oCmdScanedSlip.Parameters["@ImageFileName"].Value =System.DBNull.Value;
				}
					
				oCmdScanedSlip.ExecuteNonQuery(); 
					
				int RetVal = System.Int32.Parse(oCmdScanedSlip.Parameters["@RetVal"].Value.ToString());
				string RetMsg = oCmdScanedSlip.Parameters["@RetMsg"].Value.ToString();
				this.mLastError = RetMsg;
				if(RetVal == 0)
				{
					return true;
				}
				else
				{
					return false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "AccountManager : "+ex.Message ; 
				return false;
			}
		}


		public System.Data.DataSet SearchScannedSlipDetails(string Instcode,string Slipseries,Decimal Slipnofrom,
			Decimal Slipnoto,DateTime Scanonfrom,DateTime Scanonto,string Scannedby,DateTime ExecutionDateFrom,DateTime ExecutionDateTo, int Status,int currentPage, int pageSize,		
			ref int totalRecs)
		{
			try
			{
				SqlCommand oCmdScanedSlip = new SqlCommand("Get_scannedslips_Deatails",this.ConnCdsl);
				oCmdScanedSlip.Connection = this.ConnCdsl;						
														
				oCmdScanedSlip.CommandType  = CommandType.StoredProcedure;																
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@instcode",SqlDbType.VarChar,3 ));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@slipseries",SqlDbType.VarChar,8 ));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@slipnofrom",SqlDbType.Decimal));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@slipnoto",SqlDbType.Decimal));					
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@scanonfrom",SqlDbType.DateTime));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@scannedby",SqlDbType.VarChar));				
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@scanonto",SqlDbType.DateTime));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@ExecDateFrom",SqlDbType.DateTime));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@ExecDateTo",SqlDbType.DateTime));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@Status",SqlDbType.Int));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdScanedSlip.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int));
				 
				if(Instcode !="")
				{
					oCmdScanedSlip.Parameters["@instcode"].Value = Instcode;
				}
				else
				{
					oCmdScanedSlip.Parameters["@instcode"].Value =System.DBNull.Value;
				}
				if(Slipseries != "")
				{
					oCmdScanedSlip.Parameters["@slipseries"].Value = Slipseries;
				}
				else
				{
					oCmdScanedSlip.Parameters["@slipseries"].Value = System.DBNull.Value;
				}
				if(Slipnofrom != 0)
				{
					oCmdScanedSlip.Parameters["@slipnofrom"].Value = Slipnofrom;
				}
				else
				{
					oCmdScanedSlip.Parameters["@slipnofrom"].Value = System.DBNull.Value;
				}
				if(Slipnoto != 0)
				{
					oCmdScanedSlip.Parameters["@slipnoto"].Value = Slipnoto;
				}
				else
				{
					oCmdScanedSlip.Parameters["@slipnoto"].Value =System.DBNull.Value;
				}
				if(Scanonfrom != System.DateTime.MinValue)
				{
					oCmdScanedSlip.Parameters["@scanonfrom"].Value =Scanonfrom;
				}
				else
				{
					oCmdScanedSlip.Parameters["@scanonfrom"].Value=System.DBNull.Value;
				}
				if(Scanonto != System.DateTime.MinValue)
				{
					oCmdScanedSlip.Parameters["@scanonto"].Value  =Scanonto;
				}
				else
				{
					oCmdScanedSlip.Parameters["@scanonto"].Value=System.DBNull.Value;
				}				
				if(Scannedby != "")
				{
					oCmdScanedSlip.Parameters["@scannedby"].Value =Scannedby;
				}
				else
				{
					oCmdScanedSlip.Parameters["@scannedby"].Value =System.DBNull.Value;
				}
			/// Execution Date From and To		
				if(ExecutionDateFrom != System.DateTime.MinValue)
					oCmdScanedSlip.Parameters["@ExecDateFrom"].Value	= ExecutionDateFrom;
				else
					oCmdScanedSlip.Parameters["@ExecDateFrom"].Value	= System.DBNull.Value;
				if(ExecutionDateTo != System.DateTime.MinValue)
					oCmdScanedSlip.Parameters["@ExecDateTo"].Value		= ExecutionDateTo;
				else
					oCmdScanedSlip.Parameters["@ExecDateTo"].Value		= System.DBNull.Value;
				
				///
				if(Status != 0)
				{
					oCmdScanedSlip.Parameters["@Status"].Value = Status;
				}
				else
				{
					oCmdScanedSlip.Parameters["@Status"].Value =System.DBNull.Value;
				}

				oCmdScanedSlip.Parameters["@CurrentPage"].Value = currentPage;
				oCmdScanedSlip.Parameters["@pageSize"].Value = pageSize;
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);				
				outParameter.Direction = ParameterDirection.Output; 
				oCmdScanedSlip.Parameters.Add(outParameter);
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdScanedSlip);				
				DataSet  oDSScanedSlip = new DataSet();				
				oDbAdptr.Fill(oDSScanedSlip);
				totalRecs = System.Int32.Parse( oCmdScanedSlip.Parameters["@TotalRecs"].Value.ToString()) ;
				return (oDSScanedSlip);
			}
			catch(Exception ex)
			{
				this.mLastError = "AccountManager : "+ex.Message ; 
				return null;
			}
		}

		public bool SaveClientSignature(eDPBOS.CDSL.SignatureDetails oSig)
		{
			bool bRetVal;
			try
			{
				SqlConnection oConn = this.ConnCdsl;
				SqlCommand oCommand = new SqlCommand();
				oCommand.Connection = oConn;

				oCommand.CommandText = "SELECT COUNT(*) FROM TMP_CLIENT_SIGNATURE WHERE ACCT_ID= '"+ oSig.AcctId + "' AND SERIAL_NO = '" + oSig.ImageSrcNo + "'" ;;				
				int iCnt = Int32.Parse(oCommand.ExecuteScalar().ToString());
				
				if(iCnt ==1)
				{
					oCommand.CommandText = "SELECT SIGNATURE FROM TMP_CLIENT_SIGNATURE WHERE ACCT_ID= '"+ oSig.AcctId + "' AND SERIAL_NO = '" + oSig.ImageSrcNo + "'" ;;				
					string  sImage = (oCommand.ExecuteScalar().ToString());
					string sTxnType = "";

					oCommand.CommandText = "SELECT TXN_TYPE FROM TMP_CLIENT_SIGNATURE WHERE ACCT_ID= '"+ oSig.AcctId + "' AND SERIAL_NO = '" + oSig.ImageSrcNo + "'" ;;				
					string  sLastTxnType = (oCommand.ExecuteScalar().ToString());

					if(sLastTxnType =="R")
						sTxnType = "R";
					else if(sLastTxnType == "S")
						sTxnType = "S";
					else if(sLastTxnType == "D")
						sTxnType = "R";

					if(sImage == System.DBNull.Value.ToString() || sImage.Length==0 || sImage =="")
						sTxnType = "R";
					
					oCommand.CommandText ="UPDATE TMP_CLIENT_SIGNATURE SET TXN_TYPE = '" + sTxnType +  "'"
								+ " ,SIGNATURE = @SIGNATURE "
								+ " ,REMARKS =  @REMARKS "
								+ " ,FILE_EXTENTION = @FILE_EXTN "								
								+ " WHERE ACCT_ID='" + oSig.AcctId + "' AND SERIAL_NO = '" + oSig.ImageSrcNo + "'" ;
					
					System.Data.SqlClient.SqlParameter oParam;

					oParam = new SqlParameter();
					oParam.ParameterName = "@SIGNATURE";
					oParam.SqlDbType = System.Data.SqlDbType.Image;
					oParam.Value = oSig.SigBytes;
					oCommand.Parameters.Add(oParam);  

					oParam = new SqlParameter();
					oParam.ParameterName = "@REMARKS";
					oParam.SqlDbType = System.Data.SqlDbType.VarChar;  
					oParam.Size = 50;
					oParam.Value = oSig.Remarks;
					oCommand.Parameters.Add(oParam);

					oParam = new SqlParameter();
					oParam.ParameterName = "@FILE_EXTN";
					oParam.SqlDbType = System.Data.SqlDbType.VarChar; 			
					oParam.Value = oSig.FileExtension;
					oCommand.Parameters.Add(oParam);
					
					oCommand.ExecuteNonQuery(); 
					bRetVal = true ;
				}
				else
				{
					
					oCommand.CommandText = "INSERT INTO TMP_CLIENT_SIGNATURE "
						+"(ACCT_ID, CLIENT_ID, SIGNATURE,"
						+" REMARKS,SERIAL_NO,TXN_TYPE,FILE_EXTENTION)"
						+"VALUES ( @ACCT_ID, @CLIENT_ID, @SIGNATURE,"
						+" @REMARKS,@IMAGE_SRC_NO,'S',@FILE_EXTN)";						
					System.Data.SqlClient.SqlParameter oParam;

					oParam = new SqlParameter();
					oParam.ParameterName = "@ACCT_ID";
					oParam.SqlDbType = System.Data.SqlDbType.VarChar;
					oParam.Size = 14;
					oParam.Value = oSig.AcctId;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@CLIENT_ID";
					oParam.SqlDbType = System.Data.SqlDbType.Int;
					oParam.Value = System.DBNull.Value;
					oCommand.Parameters.Add(oParam);  

					oParam = new SqlParameter();
					oParam.ParameterName = "@SIGNATURE";
					oParam.SqlDbType = System.Data.SqlDbType.Image;
					oParam.Value = oSig.SigBytes;
					oCommand.Parameters.Add(oParam);  

					oParam = new SqlParameter();
					oParam.ParameterName = "@REMARKS";
					oParam.SqlDbType = System.Data.SqlDbType.VarChar;  
					oParam.Size = 50;
					oParam.Value = oSig.Remarks;
					oCommand.Parameters.Add(oParam);


					oParam = new SqlParameter();
					oParam.ParameterName = "@IMAGE_SRC_NO";
					oParam.SqlDbType = System.Data.SqlDbType.Int; 			
					oParam.Value = oSig.ImageSrcNo;
					oCommand.Parameters.Add(oParam);

					oParam = new SqlParameter();
					oParam.ParameterName = "@FILE_EXTN";
					oParam.SqlDbType = System.Data.SqlDbType.VarChar; 			
					oParam.Value = oSig.FileExtension;
					oCommand.Parameters.Add(oParam);

					oCommand.ExecuteNonQuery(); 
					this.mLastError="Signature Saved Successfully";
					bRetVal = true ;
				}				
			}
			catch(Exception ex)
			{
				this.mLastError="Failed to Save Signature";
				bRetVal=false;
			}
			return bRetVal;
		}
		public bool SavePOASignature(eDPBOS.CDSL.SignatureDetails oSig)
		{
			bool bRetVal;
			try
			{
				SqlConnection oConn = this.ConnCdsl;
				SqlCommand oCommand = new SqlCommand();
				oCommand.Connection = oConn;

				oCommand.CommandText = "SELECT COUNT(*) FROM TMP_POA_SIGNATURE WHERE ACCT_ID= '"+ oSig.AcctId + "' AND SERIAL_NO = '" + oSig.ImageSrcNo + "'" ;;				
				int iCnt = Int32.Parse(oCommand.ExecuteScalar().ToString());			
				
				if(iCnt ==1)
				{
					oCommand.CommandText = "SELECT SIGNATURE FROM TMP_POA_SIGNATURE WHERE ACCT_ID= '"+ oSig.AcctId + "' AND SERIAL_NO = '" + oSig.ImageSrcNo + "'" ;;				
					string  sImage = (oCommand.ExecuteScalar().ToString());
					string sTxnType = "";

					oCommand.CommandText = "SELECT TXN_TYPE FROM TMP_POA_SIGNATURE WHERE ACCT_ID= '"+ oSig.AcctId + "' AND SERIAL_NO = '" + oSig.ImageSrcNo + "'" ;;				
					string  sLastTxnType = (oCommand.ExecuteScalar().ToString());
												
					if(sLastTxnType =="O")
						sTxnType = "O";
					else if(sLastTxnType == "P")
						sTxnType = "P";
					else if(sLastTxnType == "A")
						sTxnType = "O";

					if(sImage == System.DBNull.Value.ToString() || sImage.Length ==0 || sImage =="")
						sTxnType = "O";

					oCommand.CommandText ="UPDATE TMP_POA_SIGNATURE SET TXN_TYPE = '" + sTxnType + "' "
						+ " ,SIGNATURE =  @SIGNATURE "
						+ " ,REMARKS =  @REMARKS "
						+ " ,FILE_EXTENTION = @FILE_EXTN "	
						+ " WHERE ACCT_ID='" + oSig.AcctId + "' AND SERIAL_NO = '" + oSig.ImageSrcNo + "'" ;

					System.Data.SqlClient.SqlParameter oParam;

					oParam = new SqlParameter();
					oParam.ParameterName = "@SIGNATURE";
					oParam.SqlDbType = System.Data.SqlDbType.Image;
					oParam.Value = oSig.SigBytes;
					oCommand.Parameters.Add(oParam);  

					oParam = new SqlParameter();
					oParam.ParameterName = "@REMARKS";
					oParam.SqlDbType = System.Data.SqlDbType.VarChar;  
					oParam.Size = 50;
					oParam.Value = oSig.Remarks;
					oCommand.Parameters.Add(oParam);

					oParam = new SqlParameter();
					oParam.ParameterName = "@FILE_EXTN";
					oParam.SqlDbType = System.Data.SqlDbType.VarChar; 			
					oParam.Value = oSig.FileExtension;
					oCommand.Parameters.Add(oParam);

					oCommand.ExecuteNonQuery(); 
					bRetVal = true ;
				}
				else
				{		
					oCommand.CommandText = "INSERT INTO TMP_POA_SIGNATURE "
						+"(ACCT_ID, POA_ID,SIGNATURE,"
						+" REMARKS,SERIAL_NO,TXN_TYPE,FILE_EXTENTION)"
						+"VALUES ( @ACCT_ID, @POA_ID,@SIGNATURE,"
						+" @REMARKS,@IMAGE_SRC_NO,'P',@FILE_EXTN)";
					System.Data.SqlClient.SqlParameter oParam;

					oParam = new SqlParameter();
					oParam.ParameterName = "@ACCT_ID";
					oParam.SqlDbType = System.Data.SqlDbType.VarChar;
					oParam.Size = 14;
					oParam.Value = oSig.AcctId;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@POA_ID";
					oParam.SqlDbType = System.Data.SqlDbType.Int;
					oParam.Value = System.DBNull.Value;
					oCommand.Parameters.Add(oParam); 
 
					oParam = new SqlParameter();
					oParam.ParameterName = "@SIGNATURE";
					oParam.SqlDbType = System.Data.SqlDbType.Image;
					oParam.Value = oSig.SigBytes;
					oCommand.Parameters.Add(oParam);  

					oParam = new SqlParameter();
					oParam.ParameterName = "@REMARKS";
					oParam.SqlDbType = System.Data.SqlDbType.VarChar;  
					oParam.Size = 50;
					oParam.Value = oSig.Remarks;
					oCommand.Parameters.Add(oParam);

					oParam = new SqlParameter();
					oParam.ParameterName = "@IMAGE_SRC_NO";
					oParam.SqlDbType = System.Data.SqlDbType.Int; 			
					oParam.Value = oSig.ImageSrcNo;
					oCommand.Parameters.Add(oParam);
					
					oParam = new SqlParameter();
					oParam.ParameterName = "@FILE_EXTN";
					oParam.SqlDbType = System.Data.SqlDbType.VarChar; 			
					oParam.Value = oSig.FileExtension;
					oCommand.Parameters.Add(oParam);

					oCommand.ExecuteNonQuery(); 
					this.mLastError="Signature Saved Successfully";
					bRetVal = true ;
				}
			}
			catch(Exception ex)
			{
				this.mLastError="Failed to Save Signature";
				bRetVal=false;
			}
			return bRetVal;
		}

		public  System.Data.DataSet DSGetGroupClientListByPage(int groupId ,int currentPage, int pageSize,		
			string sessionUser, ref int totalRecs)		
		{			
			System.Data.DataTable  oDTGroupClientAccounts  =  
				new System.Data.DataTable (); 
			string query 	= "";
			try 
			{					
				SqlCommand oCmdClientAccounts = new SqlCommand("getGroupClientsListByPage",this.ConnCdsl);
				oCmdClientAccounts.CommandType  = CommandType.StoredProcedure;
				
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@groupId",SqlDbType.Int));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));			
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser",SqlDbType.VarChar));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdClientAccounts.Parameters.Add(outParameter);	
				
				oCmdClientAccounts.Parameters["@groupId"].Value  = groupId;
				oCmdClientAccounts.Parameters["@currentPage"].Value  = currentPage;
				oCmdClientAccounts.Parameters["@pageSize"].Value  = pageSize;
				oCmdClientAccounts.Parameters["@sessionUser"].Value  = sessionUser;
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);				
				DataSet  oDSGroupClientAccounts = new DataSet();				
				oDbAdptr.Fill(oDSGroupClientAccounts,"BO_CLIENT_MASTER");
				totalRecs = System.Int32.Parse( oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString()) ;								
				return (oDSGroupClientAccounts);		
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message + query ;
				return(null);
			}			
		
		
		}

        public bool MaskedFieldsView(string UserId)
        {
            bool retVal = false;
            System.Data.SqlClient.SqlDataReader oReader = null;
            System.Data.SqlClient.SqlCommand oComm;
            oComm = new System.Data.SqlClient.SqlCommand();
            try
            {
                oComm.CommandText = "getMaskedFields";
                oComm.CommandType = CommandType.StoredProcedure;
                oComm.Connection = this.mConn;

                SqlParameter oParam;

                oParam = new SqlParameter();
                oParam.ParameterName = "@USERID";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 8;
                oParam.Value = UserId;
                oComm.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@FINYEAR";
                oParam.SqlDbType = SqlDbType.Char;
                oParam.Size = 20;
                oParam.Value = UserId;
                oComm.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@RET_VALUE";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 10;
                oParam.Direction = ParameterDirection.Output;
                oComm.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@RET_MSG";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 10;
                oParam.Direction = ParameterDirection.Output;
                oComm.Parameters.Add(oParam);

                oReader = oComm.ExecuteReader();
                oReader.Close();
                if (oComm.Parameters["@RET_VALUE"].Value.ToString().ToUpper() == "TRUE")
                    return true;
                else
                    return false;

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                retVal = false;

            }
            oComm.Dispose();
            return retVal;
        }

		public eDPBOS.CDSL.SignatureDetails GetClientSignature(string AcctId,int SignImageNo)
		{
			
			System.Data.SqlClient.SqlDataReader oReader = null ;
			try
			{
				SignatureDetails oSig = new SignatureDetails(); 
				SqlConnection oConn = this.ConnCdsl;
				SqlCommand oCommand = new SqlCommand();
				oCommand.Connection = oConn;

				oCommand.CommandText = "SELECT ACCT_ID,CLIENT_ID,SIGNATURE,REMARKS,FILE_EXTENTION FROM TMP_CLIENT_SIGNATURE WHERE ACCT_ID=@ACCT_ID AND TXN_TYPE != 'D' AND SERIAL_NO = " + SignImageNo;
				System.Data.SqlClient.SqlParameter oParam = null;
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@ACCT_ID";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 14;
				oParam.Value = AcctId;
				oCommand.Parameters.Add(oParam);
				
				oReader = oCommand.ExecuteReader(); 
				if(oReader.Read())
				{
					
					oSig.AcctId = oReader["ACCT_ID"].ToString();
					oSig.ClientId =oReader["CLIENT_ID"].ToString() ;
					oSig.SigBytes =(byte[])oReader["SIGNATURE"];
					oSig.Remarks =oReader["REMARKS"].ToString() ;
					oSig.FileExtension = oReader["FILE_EXTENTION"].ToString();
				}
				else
				{
					oSig=null;
				}
				
				oReader.Close();
				return oSig;
			}
			catch(Exception ex)
			{
				if(oReader != null)
					oReader.Close();
				this.mLastError = "Failed to retrieve Signature details";
				return null;
			}
		
		}
		
		
		public eDPBOS.CDSL.SignatureDetails GetClientSignatureExst(string AcctId,int SignImageNo)
		{
			
			System.Data.SqlClient.SqlDataReader oReader = null ;
			try
			{
				SignatureDetails oSig = new SignatureDetails(); 
				SqlConnection oConn = this.ConnCdsl;
				SqlCommand oCommand = new SqlCommand();
				oCommand.Connection = oConn;

				oCommand.CommandText = "SELECT ACCT_ID,CLIENT_ID,SIGNATURE,REMARKS FROM CLIENT_SIGNATURE WHERE ACCT_ID=@ACCT_ID AND SERIAL_NO = " + SignImageNo;
				System.Data.SqlClient.SqlParameter oParam = null;
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@ACCT_ID";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 14;
				oParam.Value = AcctId;
				oCommand.Parameters.Add(oParam);
				
				oReader = oCommand.ExecuteReader(); 
				if(oReader.Read())
				{
					
					oSig.AcctId = oReader["ACCT_ID"].ToString();
					oSig.ClientId =oReader["CLIENT_ID"].ToString() ;
					oSig.SigBytes =(byte[])oReader["SIGNATURE"];
					oSig.Remarks =oReader["REMARKS"].ToString() ;
					oSig.FileExtension = ".GIF";
				}
				else
				{
					oSig=null;
				}
				
				oReader.Close();
				return oSig;
			}
			catch(Exception ex)
			{
				if(oReader != null)
					oReader.Close();
				this.mLastError = "Failed to retrieve Signature details";
				return null;
			}
		
		}
		
		
		//RemoveGroup

		public bool RemoveGroup(int groupId)
		{	
			try
			{
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.mConnCdsl  ;								
				oComm.CommandText = "SELECT COUNT(*) FROM BO_CLIENT_MASTER WHERE [GROUP_CODE] = " + groupId ;
				int iCnt = Int32.Parse(oComm.ExecuteScalar().ToString());
				if (iCnt <= 1)
				{
					oComm.CommandText = "DELETE from ACCTS_GROUPS WHERE GROUP_ID = " + groupId ;				
					oComm.ExecuteNonQuery(); 				

					oComm.CommandText = "UPDATE BO_CLIENT_MASTER SET [GROUP_CODE] = NULL where [GROUP_CODE] = " + groupId ;				
					oComm.ExecuteNonQuery(); 				


					return(true);			
				}
				else
				{
					this.mLastError = iCnt.ToString() + " account exists with this group \\n Unable to delete";
					return (false);
				}
					
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return(false) ;
			}
		
		}

		//RemoveClientsFromGroup
		public bool RemoveClientsFromGroup(System.Collections.ArrayList ClientList)
		{
			try
			{	int AcctStatus;
				foreach(string client in ClientList)
				{
					AcctStatus = IsActiveAccount(client);
					if (AcctStatus == 3)
					{
						this.mLastError = "Account id " + client + " is Inactive";
						return false;			  
					}
				}

				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.mConnCdsl ;	
				this.Transaction  = this.ConnCdsl.BeginTransaction();  	
				oComm.Transaction = this.mTransaction; 
				foreach(string client in ClientList)
				{
					oComm.CommandText = "UPDATE BO_CLIENT_MASTER SET [GROUP_CODE] = NULL WHERE ACCT_ID = '"+ client +"'" ;				
					oComm.ExecuteNonQuery(); 				
				}
				this.Transaction.Commit(); 
				return(true);			
			}
			catch(Exception ex)
			{
				this.Transaction.Rollback(); 
				this.mLastError = ex.Message ;
				return(false) ;
			}		
		}

		//AddClientsToGroup
		public bool AddClientsToGroup(int GroupId ,System.Collections.ArrayList ClientList)
		{
			try
			{
				int AcctStatus;
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl ;	
				//Acct id is not assigned to any Group AS Group Heade
				foreach(string client in ClientList)
				{
					oComm.CommandText = "SELECT COUNT(*) FROM ACCTS_GROUPS WHERE GROUP_HEAD = " + client ;		
					if (oComm.ExecuteScalar().ToString() != "0")
					{
						this.mLastError = "Account id " + client + " is Group Head for other group";
						return false;			  
					}
				}

				foreach(string client in ClientList)
				{
					AcctStatus = IsActiveAccount(client);
					if (AcctStatus == 3)
					{
						this.mLastError = "Account id " + client + " is Inactive";
						return false;			  
					}
				}

				foreach(string client in ClientList)
				{
					oComm.CommandText = "SELECT COUNT(B.CLIENT_ID) FROM (SELECT CLIENT_ID FROM BO_CLIENT_MASTER WHERE ACCT_ID IN(" + client + ")) A LEFT JOIN EXEMPTED_CLIENTS B ON A.CLIENT_ID = B.CLIENT_ID WHERE B.CLIENT_ID IS NOT NULL";		
					if (oComm.ExecuteScalar().ToString() != "0")
					{
						this.mLastError = "Account id " + client + " is Exempted";
						return false;			  
					}
				}
				this.Transaction= this.ConnCdsl.BeginTransaction();  	
				oComm.Transaction = this.Transaction; 

				foreach(string client in ClientList)
				{
					oComm.CommandText = "UPDATE BO_CLIENT_MASTER SET [GROUP_CODE] = "+GroupId+" WHERE ACCT_ID = '"+ client +"'" ;				
					oComm.ExecuteNonQuery(); 				
				}
				this.Transaction.Commit(); 
				return(true);			
			}
			catch(Exception ex)
			{
				this.Transaction.Rollback(); 
				this.mLastError = ex.Message ;
				return(false) ;
			}		
		}

		//ChageGroupHeads
		public bool ChageGroupHeads(int GroupId ,string accountId)
		{
			try
			{
				if(accountId.Trim()=="")
					throw(new Exception("No Client Account Id") );

				int AcctStatus = IsActiveAccount(accountId);
				if (AcctStatus == 3)
				{
					this.mLastError = "Account id " + accountId + " is Inactive";
					return false;			  
				}

				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.ConnCdsl ;					
				oComm.Transaction = this.Transaction; 									
				oComm.CommandText = "UPDATE ACCTS_GROUPS SET GROUP_HEAD = '"+ accountId + "' where GROUP_ID = " + GroupId ;	
				oComm.ExecuteNonQuery(); 												
				return(true);			
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message ;
				return(false) ;
			}		
		}

		public eDPBOS.CDSL.SignatureDetails GetPOASignature(string AcctId,int ImageNo)
		{
			
			System.Data.SqlClient.SqlDataReader oReader = null ;
			try
			{
				SignatureDetails oSig = new SignatureDetails(); 
				SqlConnection oConn = this.ConnCdsl;
				SqlCommand oCommand = new SqlCommand();
				oCommand.Connection = oConn;

				oCommand.CommandText = "SELECT ACCT_ID,POA_ID,SIGNATURE,REMARKS,SERIAL_NO,FILE_EXTENTION FROM TMP_POA_SIGNATURE WHERE ACCT_ID=@ACCT_ID AND TXN_TYPE != 'A'AND SERIAL_NO = " + ImageNo;
				System.Data.SqlClient.SqlParameter oParam = null;
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@ACCT_ID";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 14;
				oParam.Value = AcctId;
				oCommand.Parameters.Add(oParam);

				oReader = oCommand.ExecuteReader(); 
				if(oReader.Read())
				{
					
					oSig.AcctId = oReader["ACCT_ID"].ToString();
					oSig.ClientId =oReader["POA_ID"].ToString() ;
					oSig.SigBytes =(byte[])oReader["SIGNATURE"];
					oSig.Remarks =oReader["REMARKS"].ToString() ;
					oSig.ImageSrcNo = int.Parse(oReader["SERIAL_NO"].ToString());
					oSig.FileExtension = oReader["FILE_EXTENTION"].ToString();
				}
				else
				{
					oSig=null;
				}
			
				oReader.Close();
				return oSig;
			}
			catch(Exception ex)
			{
				if(oReader != null)
					oReader.Close();
				this.mLastError = "Failed to retrieve Signature details";
				return null;
			}
		
		}
		
		public eDPBOS.CDSL.SignatureDetails GetPOASignatureExst(string AcctId,int ImageNo)
		{
			
			System.Data.SqlClient.SqlDataReader oReader = null ;
			try
			{
				SignatureDetails oSig = new SignatureDetails(); 
				SqlConnection oConn = this.ConnCdsl;
				SqlCommand oCommand = new SqlCommand();
				oCommand.Connection = oConn;

				oCommand.CommandText = "SELECT ACCT_ID,POA_ID,SIGNATURE,REMARKS,SERIAL_NO FROM POA_SIGNATURE WHERE ACCT_ID=@ACCT_ID AND SERIAL_NO = " + ImageNo;
				System.Data.SqlClient.SqlParameter oParam = null;
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@ACCT_ID";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 14;
				oParam.Value = AcctId;
				oCommand.Parameters.Add(oParam);

				oReader = oCommand.ExecuteReader(); 
				if(oReader.Read())
				{
					
					oSig.AcctId = oReader["ACCT_ID"].ToString();
					oSig.ClientId =oReader["POA_ID"].ToString() ;
					oSig.SigBytes =(byte[])oReader["SIGNATURE"];
					oSig.Remarks =oReader["REMARKS"].ToString() ;
					oSig.ImageSrcNo = int.Parse(oReader["SERIAL_NO"].ToString());
					oSig.FileExtension = ".GIF";
				}
				else
				{
					oSig=null;
				}
			
				oReader.Close();
				return oSig;
			}
			catch(Exception ex)
			{
				if(oReader != null)
					oReader.Close();
				this.mLastError = "Failed to retrieve Signature details";
				return null;
			}
		
		}
		
		public bool updateClientChargesBnk(string acctId , string bnkAcctNumber,int bnkAcctType,string branchCode,string user,DateTime lstModDate ,ref string retValue,string ChargeBankMirc)
		{	
			System.Data.SqlClient.SqlCommand  oCommand = new SqlCommand("updateClientChargesBnk", this.ConnCdsl);
			oCommand.CommandType  = System.Data.CommandType.StoredProcedure;                            			
			try
			{	
				
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.VarChar);					
				outParameter.Direction = ParameterDirection.Output;
				outParameter.Size = 2000;
 				
				oCommand.Parameters.Add(outParameter);

				oCommand.Parameters.Add(new SqlParameter("@acctId",SqlDbType.VarChar));
				oCommand.Parameters.Add(new SqlParameter("@bnkAcctNum",SqlDbType.VarChar));
				oCommand.Parameters.Add(new SqlParameter("@bnkAcctType",SqlDbType.Int));
				oCommand.Parameters.Add(new SqlParameter("@branchCode",SqlDbType.VarChar));								
				oCommand.Parameters.Add(new SqlParameter("@user",SqlDbType.VarChar));
				oCommand.Parameters.Add(new SqlParameter("@lstModDate",SqlDbType.DateTime ));
                oCommand.Parameters.Add(new SqlParameter("@ChargeBankMirc", SqlDbType.VarChar));
               
                oCommand.Parameters["@ChargeBankMirc"].Value = ChargeBankMirc;
                oCommand.Parameters["@acctId"].Value = acctId  ;
				oCommand.Parameters["@bnkAcctNum"].Value  = bnkAcctNumber ;
				if (bnkAcctType==-1)
					oCommand.Parameters["@bnkAcctType"].Value= System.DBNull.Value;
				else 
					oCommand.Parameters["@bnkAcctType"].Value =bnkAcctType ;								
				oCommand.Parameters["@branchCode"].Value  =  branchCode ;
				oCommand.Parameters["@user"].Value  = user ;				
				if (lstModDate != DateTime.MinValue)
					oCommand.Parameters["@lstModDate"].Value  = lstModDate ;								
				else
					oCommand.Parameters["@lstModDate"].Value  = DateTime.Now ;		
				oCommand.ExecuteNonQuery();				
				string ProcRetVal = oCommand.Parameters["@retValue"].Value.ToString();
				if (ProcRetVal== "SUCCESS")
					return true;
				else 
					throw (new Exception(ProcRetVal));
			}
			catch (Exception ex)
			{				
				this.mLastError = ex.Message ; 														
				return false;
			}			
		}
		
		public string getBPStatus(string ClientID)
		{
			System.Data.SqlClient.SqlCommand oComm = 
				new   SqlCommand();  			 
			string newStatus = ""; 
			oComm.Connection = this.mConnCdsl ;
			try 
			{				
				oComm.CommandText = "SELECT BSM.[DESCRIPTION]  from BO_CLIENT_MASTER BCM JOIN " 
					+ "BENEFICIARY_STATUS_MASTER BSM "
					+ " on BSM.BENEFICIARY_STATUS_CODE =  BCM.BENEFICIARY_STATUS_CODE "
					+" WHERE CLIENT_ID  = " + ClientID;								
				if (oComm.ExecuteScalar()== System.DBNull.Value )
					newStatus = "" ;  
				else
					newStatus = oComm.ExecuteScalar().ToString() ; 		
				return newStatus;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return newStatus ;
			}

		
		}

		public DateTime getAcctClosingDate(string ClientID)
		{
			System.Data.SqlClient.SqlCommand oComm = 
				new   SqlCommand();  			 
			DateTime newDate = new DateTime(); 
			oComm.Connection = this.mConnCdsl ;
			try 
			{				
				oComm.CommandText = "SELECT BENEFICIARY_AC_CLOSURE_DATE "+
					" FROM BO_CLIENT_MASTER WHERE CLIENT_ID = " + ClientID;								
				if (oComm.ExecuteScalar()== System.DBNull.Value )
					newDate = System.DateTime.MinValue ;  
				else
					newDate = (DateTime)oComm.ExecuteScalar(); 		
				return newDate;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return System.DateTime.MinValue ;
			}
		}

		public DateTime getAcctopeningDate(string ClientID) 
		{		
			System.Data.SqlClient.SqlCommand oComm = 
				new   SqlCommand();  			 
			DateTime newDate = new DateTime(); 
			oComm.Connection = this.mConnCdsl ;
			try 
			{				
				oComm.CommandText = "SELECT CLIENT_ACTIVATION_DATE_TIME "+
					"FROM BO_CLIENT_MASTER WHERE CLIENT_ID = " + ClientID ;				
				if (oComm.ExecuteScalar()== System.DBNull.Value )
					newDate = System.DateTime.MinValue ;  
				else
					newDate = (DateTime)oComm.ExecuteScalar(); 		
				return newDate;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return System.DateTime.MinValue ; 
			}
			
		}
		
		public DateTime GetLastModificationTimeStamp(string AcctId)
		{
			SqlCommand oComm = new SqlCommand(); 
			DateTime TimeStamp ;
			try
			{
                oComm.Connection = this.mConn;
				oComm.CommandText = "SELECT LAST_MODIFIED_ON FROM BO_CLIENT_MASTER WHERE ACCT_ID = '" +AcctId+"'" ;
				TimeStamp = (DateTime)oComm.ExecuteScalar();				                			
				return TimeStamp ;
			}
			catch(Exception Ex)
			{                
				return System.DateTime.MinValue;  	
				this.mLastError = Ex.Message ;
			}		
		}

		// SACH
		public string getClientIdFromAcctId(long AcctId)
		{
			string ClientId  ;			
			try
			{
				System.Data.SqlClient.SqlCommand  oComm 
					= new  System.Data.SqlClient.SqlCommand(); 				
				oComm.CommandText = "SELECT CLIENT_ID FROM BO_CLIENT_MASTER WHERE ACCT_ID = "
					+ AcctId ;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.ConnCdsl;				
				ClientId = oComm.ExecuteScalar().ToString();  				
				return (ClientId);
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ; 
				return("");

			}
		}
		// sach
		public bool SaveClientSignature(eDPBOS.CDSL.SignatureDetails oSig,string FileName)
		{
			try
			{
				FileStream fs = new FileStream(FileName,FileMode.Create);
				BinaryWriter bw = new BinaryWriter(fs);
				bw.Write(oSig.SigBytes);
				fs.Close();
				bw.Close();
				return true;
			}
			catch(Exception ex)
			{
				return false;
			}
		}
		// sach
		public bool SavePOASignature(eDPBOS.CDSL.SignatureDetails oSig,string FileName)
		{
			try
			{
				FileStream fs = new FileStream(FileName,FileMode.Create);
				BinaryWriter bw = new BinaryWriter(fs);
				bw.Write(oSig.SigBytes);
				fs.Close();
				bw.Close();
				return true;
			}
			catch(Exception ex)
			{
				return false;
			}
		}

		// sach
		public eDPBOS.CDSL.SignatureDetails GetClientSignature(string AcctId,string FileName)
		{
			try
			{				
				SignatureDetails oSig = new SignatureDetails(); 
				byte[] sigBytes = null;

				//FileStream fs = new FileStream(FileName,FileMode.Open);
				FileStream fs = new FileStream(FileName,FileMode.Open);
				
				BinaryReader br = new BinaryReader(fs);    
				sigBytes = br.ReadBytes(Convert.ToInt32(fs.Length));
				
				fs.Close();
				br.Close();

				oSig.AcctId = "";
				oSig.ClientId = "";
				oSig.SigBytes =(byte[])sigBytes;
				oSig.Remarks = "";
				this.mLastError = "GetClientSignature returns ok";
				return oSig;
			}
			catch(Exception ex)
			{
				this.mLastError = "exception in GetClientSignature " + ex.Message + "[" + ex.StackTrace + "]";
				return null;
			}
		}
		// sach
		public eDPBOS.CDSL.SignatureDetails GetPOASignature(string AcctId,string FileName)
		{
			try
			{				
				SignatureDetails oSig = new SignatureDetails(); 
				byte[] sigBytes = null;

				//FileStream fs = new FileStream(FileName,FileMode.Open);
				FileStream fs = new FileStream(FileName,FileMode.Open);
				
				BinaryReader br = new BinaryReader(fs);    
				sigBytes = br.ReadBytes(Convert.ToInt32(fs.Length));
				
				fs.Close();
				br.Close();

				oSig.AcctId = "";
				oSig.ClientId = "";
				oSig.SigBytes =(byte[])sigBytes;
				oSig.Remarks = "";
				this.mLastError = "GetPOASignature returns ok";
				return oSig;
			}
			catch(Exception ex)
			{
				this.mLastError = "exception in GetPOASignature " + ex.Message + "[" + ex.StackTrace + "]";
				return null;
			}
		}

		// sach
		public class SigFileDetails
		{
			#region declare variables
			string strDPID;
			string strAccountID;
			string strClientID;
			string strFilePath;
			string strClientPath;
			string strPOAPath;
			#endregion

			#region declare properties
			public string DPID
			{
				get 
				{
					return strDPID;
				}
				set
				{
					strDPID = value;
				}
			}
		
			public string AccountID
			{
				get 
				{
					return strAccountID;
				}
				set
				{
					strAccountID = value;
				}
			}
			public string ClientID
			{
				get 
				{
					return strClientID;
				}
				set
				{
					strClientID = value;
				}
			}
			public string FilePath
			{
				get 
				{
					return strFilePath;
				}
				set
				{
					strFilePath = value;
				}
			}
			public string ClientPath
			{
				get 
				{
					return strClientPath;
				}
				set
				{
					strClientPath = value;
				}
			}
			public string POAPath
			{
				get 
				{
					return strPOAPath;
				}
				set
				{
					strPOAPath = value;
				}
			}
			#endregion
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
		public System.Data.DataSet getNonBillableClientMappingDetails(string BranchCode,string ClientIdForm, string ClientIdTo,System.DateTime  ModificationFromDate, System.DateTime ModificationToDate,string ModiStatus,string Status, int CurrentPage, int PageSize, ref int TotalRecs)	
		{		
			try
			{
				DataSet DSGetDetail = new DataSet();
				SqlConnection nwconnect = this.mConnCdsl;
				SqlCommand oCmdGetDetail = new SqlCommand("PRC_CLI_GetClientModificationDetails",nwconnect);
				oCmdGetDetail.CommandType =CommandType.StoredProcedure;
				oCmdGetDetail = Util.SetTimeOut(oCmdGetDetail);	
				oCmdGetDetail.Parameters.Add(new SqlParameter("@MODIFICATION_TYPE",SqlDbType.Int));
				oCmdGetDetail.Parameters.Add(new SqlParameter("@MODIFIED_DATE_FROM",SqlDbType.DateTime));					
				oCmdGetDetail.Parameters.Add(new SqlParameter("@MODIFIED_DATE_TO",SqlDbType.DateTime));
				//oCmdGetDetail.Parameters.Add(new SqlParameter("@SHORT_NAME",SqlDbType.VarChar,16));
				oCmdGetDetail.Parameters.Add(new SqlParameter("@BRANCH_CODE_FROM",SqlDbType.VarChar,6));
				oCmdGetDetail.Parameters.Add(new SqlParameter("@BRANCH_CODE_TO",SqlDbType.VarChar,6));
				oCmdGetDetail.Parameters.Add(new SqlParameter("@CLIENT_ID_FROM",SqlDbType.Decimal));
				oCmdGetDetail.Parameters.Add(new SqlParameter("@CLIENT_ID_TO",SqlDbType.Decimal));
				oCmdGetDetail.Parameters.Add(new SqlParameter("@STATUS",SqlDbType.VarChar,1));
				oCmdGetDetail.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdGetDetail.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));					
				
				if(ClientIdForm.Length == 0)
					oCmdGetDetail.Parameters["@CLIENT_ID_FROM"].Value = System.DBNull.Value;
				else
					oCmdGetDetail.Parameters["@CLIENT_ID_FROM"].Value = Decimal.Parse(ClientIdForm);	
				if(BranchCode.Length == 0)
					oCmdGetDetail.Parameters["@BRANCH_CODE_FROM"].Value = System.DBNull.Value;
				else
					oCmdGetDetail.Parameters["@BRANCH_CODE_FROM"].Value = BranchCode;
				
				oCmdGetDetail.Parameters["@BRANCH_CODE_TO"].Value = System.DBNull.Value;	
//				if(ShortName.Length == 0)
//					oCmdGetDetail.Parameters["@SHORT_NAME"].Value = System.DBNull.Value;
//				else
//					oCmdGetDetail.Parameters["@SHORT_NAME"].Value = ShortName;
				
				if(ClientIdTo.Length==0)
					oCmdGetDetail.Parameters["@CLIENT_ID_TO"].Value = System.DBNull.Value;
				else					
					oCmdGetDetail.Parameters["@CLIENT_ID_TO"].Value = Decimal.Parse(ClientIdTo);

				if(ModificationFromDate == DateTime.MinValue)
					oCmdGetDetail.Parameters["@MODIFIED_DATE_FROM"].Value = System.DBNull.Value;
				else					
					oCmdGetDetail.Parameters["@MODIFIED_DATE_FROM"].Value = ModificationFromDate;

				if(ModificationToDate == DateTime.MinValue)
					oCmdGetDetail.Parameters["@MODIFIED_DATE_TO"].Value = System.DBNull.Value;
				else					
					oCmdGetDetail.Parameters["@MODIFIED_DATE_TO"].Value = ModificationToDate;		

				if (ModiStatus =="ALL")
					oCmdGetDetail.Parameters["@MODIFICATION_TYPE"].Value = System.DBNull.Value;
				else
					oCmdGetDetail.Parameters["@MODIFICATION_TYPE"].Value =ModiStatus;
				
				if (Status =="ALL")
					oCmdGetDetail.Parameters["@STATUS"].Value = System.DBNull.Value;
				else
					oCmdGetDetail.Parameters["@STATUS"].Value = Status;

				oCmdGetDetail.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdGetDetail.Parameters["@PageSize"].Value = PageSize;

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdGetDetail.Parameters.Add(outParameter);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGetDetail);			
				oDbAdptr.Fill(DSGetDetail,"NonBillableClientMapping");				
				TotalRecs = (int) oCmdGetDetail.Parameters["@TotalRecs"].Value;
				return DSGetDetail;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message + "[" + ex.StackTrace + "]";
				return null;
			}
		}

		public string SaveNonBillableMapping(string UserId,string strCSV)
		{
			string strOut="";
			try
			{
				SqlConnection nwconnect = this.mConnCdsl;
				SqlCommand oCmdNonBillableMapping = new SqlCommand("PRC_CLI_MarkNonBillableClientModifications",nwconnect);
				oCmdNonBillableMapping.CommandType =CommandType.StoredProcedure;
				oCmdNonBillableMapping = Util.SetTimeOut(oCmdNonBillableMapping);	
				oCmdNonBillableMapping.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,20));
				oCmdNonBillableMapping.Parameters.Add(new SqlParameter("@CSVMODSRBILLFLAG",SqlDbType.VarChar,8000));
				oCmdNonBillableMapping.Parameters["@USER_ID"].Value = UserId;
				oCmdNonBillableMapping.Parameters["@CSVMODSRBILLFLAG"].Value = strCSV;	
				
				SqlParameter outParameter1 = new SqlParameter("@RETVAL",SqlDbType.Int);
				outParameter1.Direction = ParameterDirection.Output; 
				oCmdNonBillableMapping.Parameters.Add(outParameter1);

				SqlParameter outParameter2 = new SqlParameter("@RETMSG",SqlDbType.VarChar,200);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdNonBillableMapping.Parameters.Add(outParameter2);
				oCmdNonBillableMapping.ExecuteNonQuery();
	
				strOut=(string)oCmdNonBillableMapping.Parameters["@RETMSG"].Value;
				return strOut;
			}
			catch(Exception ex)
			{
				return ex.Message ;
			}
		}

		public System.Data.DataTable GetModificationType()
		{
			SqlConnection oConnection = this.mConnCdsl;
			System.Data.DataTable  ModificationType  = new System.Data.DataTable (); 			
			try
			{	
				string strCom = "SELECT * FROM CLIENT_MODIFICATION_TYPE_MASTER ORDER BY MODIFICATION_TYPE_CODE ";

				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(strCom,oConnection );  							
				oDataAdap.Fill(ModificationType);	
				return(ModificationType);			
			}
			catch (Exception ex)
			{
					
				this.mLastError = ex.Message; 										
				return(null);
			}
		}
		// Delete Cleint / POA signatures.
		public bool DeleteSignature(string AcctId,int SignImageNo,string sSigType)
		{			
			try
			{				
				SqlConnection oConn = this.ConnCdsl;
				SqlCommand oCommand = new SqlCommand();
				oCommand.Connection = oConn;
				// Client Signature Deletion.
				if(sSigType == "CLIENT")
				{
					oCommand.CommandText = "SELECT COUNT(*) FROM TMP_CLIENT_SIGNATURE WHERE ACCT_ID= '"+ AcctId + "' AND SERIAL_NO = '" + SignImageNo + "'" ;;				
					int iCnt = Int32.Parse(oCommand.ExecuteScalar().ToString());

					if(iCnt ==1)
					{
						// Get signature.
						oCommand.CommandText = "SELECT SIGNATURE FROM TMP_CLIENT_SIGNATURE WHERE ACCT_ID= '"+ AcctId + "' AND SERIAL_NO = '" + SignImageNo + "'" ;;				
						string  sImage = (oCommand.ExecuteScalar().ToString());
						string sTxnType = "";
						// Get last Last Transaction Type.
						oCommand.CommandText = "SELECT TXN_TYPE FROM TMP_CLIENT_SIGNATURE WHERE ACCT_ID= '"+ AcctId + "' AND SERIAL_NO = '" + SignImageNo + "'" ;;				
						string  sLastTxnType = (oCommand.ExecuteScalar().ToString());

						if(sLastTxnType =="R")
						{
							sTxnType = "D";										
								// Update TMP_CLIENT_SIGNATURE
								oCommand.CommandText = "UPDATE TMP_CLIENT_SIGNATURE SET TXN_TYPE = '" + sTxnType + "' WHERE ACCT_ID=@ACCT_ID AND SERIAL_NO = " + SignImageNo;

								System.Data.SqlClient.SqlParameter oParam = null;
								oParam = new System.Data.SqlClient.SqlParameter();
								oParam.ParameterName = "@ACCT_ID";
								oParam.SqlDbType = System.Data.SqlDbType.VarChar;
								oParam.Size = 14;
								oParam.Value = AcctId;
								oCommand.Parameters.Add(oParam);				
								oCommand.ExecuteNonQuery(); 				
								return true;							
						}
						else if(sLastTxnType =="S")
						{
							if(sImage != System.DBNull.Value.ToString() || sImage.Length!=0 || sImage !="")
							{
								// Delete from TMP_CLIENT_SIGNATURE
								oCommand.CommandText = "DELETE FROM  TMP_CLIENT_SIGNATURE  WHERE ACCT_ID=@ACCT_ID AND SERIAL_NO = " + SignImageNo;

								System.Data.SqlClient.SqlParameter oParam = null;
								oParam = new System.Data.SqlClient.SqlParameter();
								oParam.ParameterName = "@ACCT_ID";
								oParam.SqlDbType = System.Data.SqlDbType.VarChar;
								oParam.Size = 14;
								oParam.Value = AcctId;
								oCommand.Parameters.Add(oParam);				
								oCommand.ExecuteNonQuery(); 				
								return true;
							}
							else
							{
								sTxnType = "D";
								oCommand.CommandText = "UPDATE TMP_CLIENT_SIGNATURE SET TXN_TYPE = '" + sTxnType + "' WHERE ACCT_ID=@ACCT_ID AND SERIAL_NO = " + SignImageNo;

								System.Data.SqlClient.SqlParameter oParam = null;
								oParam = new System.Data.SqlClient.SqlParameter();
								oParam.ParameterName = "@ACCT_ID";
								oParam.SqlDbType = System.Data.SqlDbType.VarChar;
								oParam.Size = 14;
								oParam.Value = AcctId;
								oCommand.Parameters.Add(oParam);				
								oCommand.ExecuteNonQuery(); 				
								return true;
							}
						}
						else if(sLastTxnType =="D")
						{
							sTxnType = "R";					
								if(sImage != System.DBNull.Value.ToString() || sImage.Length!=0 || sImage !="")
									sTxnType = "R";
								else
									sTxnType = "D";								
								// Update TMP_CLIENT_SIGNATURE
								oCommand.CommandText = "UPDATE TMP_CLIENT_SIGNATURE SET TXN_TYPE = '" + sTxnType + "' WHERE ACCT_ID=@ACCT_ID AND SERIAL_NO = " + SignImageNo;

								System.Data.SqlClient.SqlParameter oParam = null;
								oParam = new System.Data.SqlClient.SqlParameter();
								oParam.ParameterName = "@ACCT_ID";
								oParam.SqlDbType = System.Data.SqlDbType.VarChar;
								oParam.Size = 14;
								oParam.Value = AcctId;
								oCommand.Parameters.Add(oParam);				
								oCommand.ExecuteNonQuery(); 				
								return true;
           				}
					}
					return true;
				}
				else
				{ // POA Signature deletion.
					oCommand.CommandText = "SELECT COUNT(*) FROM TMP_POA_SIGNATURE WHERE ACCT_ID= '"+ AcctId + "' AND SERIAL_NO = '" + SignImageNo + "'" ;;				
					int iCnt = Int32.Parse(oCommand.ExecuteScalar().ToString());

					if(iCnt ==1)
					{
						// Get Signature from TMP_POA_SIGNATURE.
						oCommand.CommandText = "SELECT SIGNATURE FROM TMP_POA_SIGNATURE WHERE ACCT_ID= '"+ AcctId + "' AND SERIAL_NO = '" + SignImageNo + "'" ;;				
						string  sImage = (oCommand.ExecuteScalar().ToString());
						string sTxnType = "";
						// Get Last Transaction type.
						oCommand.CommandText="";
						oCommand.CommandText = "SELECT TXN_TYPE FROM TMP_POA_SIGNATURE WHERE ACCT_ID= '"+ AcctId + "' AND SERIAL_NO = '" + SignImageNo + "'" ;;				
						string  sLastTxnType = (oCommand.ExecuteScalar().ToString());

						if(sLastTxnType =="O")
						{
							sTxnType = "A";		
								
								// Update  TMP_POA_SIGNATURE.
								oCommand.CommandText = "UPDATE TMP_POA_SIGNATURE SET TXN_TYPE = '" + sTxnType + "' WHERE ACCT_ID=@ACCT_ID AND SERIAL_NO = " + SignImageNo;

								System.Data.SqlClient.SqlParameter oParam = null;
								oParam = new System.Data.SqlClient.SqlParameter();
								oParam.ParameterName = "@ACCT_ID";
								oParam.SqlDbType = System.Data.SqlDbType.VarChar;
								oParam.Size = 14;
								oParam.Value = AcctId;
								oCommand.Parameters.Add(oParam);				
								oCommand.ExecuteNonQuery(); 				
								return true;							
						}
						else if(sLastTxnType =="P")
						{
							if(sImage != System.DBNull.Value.ToString() || sImage.Length!=0 || sImage !="")
							{
							
								// Delete Signature from  TMP_POA_SIGNATURE
								oCommand.CommandText = "DELETE FROM  TMP_POA_SIGNATURE  WHERE ACCT_ID=@ACCT_ID AND SERIAL_NO = " + SignImageNo;

								System.Data.SqlClient.SqlParameter oParam = null;
								oParam = new System.Data.SqlClient.SqlParameter();
								oParam.ParameterName = "@ACCT_ID";
								oParam.SqlDbType = System.Data.SqlDbType.VarChar;
								oParam.Size = 14;
								oParam.Value = AcctId;
								oCommand.Parameters.Add(oParam);				
								oCommand.ExecuteNonQuery(); 				
								return true;								
							}
							else
							{
								sTxnType = "A";
								oCommand.CommandText = "UPDATE TMP_POA_SIGNATURE SET TXN_TYPE = '" + sTxnType + "' WHERE ACCT_ID=@ACCT_ID AND SERIAL_NO = " + SignImageNo;

								System.Data.SqlClient.SqlParameter oParam = null;
								oParam = new System.Data.SqlClient.SqlParameter();
								oParam.ParameterName = "@ACCT_ID";
								oParam.SqlDbType = System.Data.SqlDbType.VarChar;
								oParam.Size = 14;
								oParam.Value = AcctId;
								oCommand.Parameters.Add(oParam);				
								oCommand.ExecuteNonQuery(); 				
								return true;
							}
						}
						else if(sLastTxnType =="A")
						{
							sTxnType = "O";					
								if(sImage != System.DBNull.Value.ToString() || sImage.Length!=0 || sImage !="")
									sTxnType = "O";								
								else							
									sTxnType = "A";
								// Update TMP_POA_SIGNATURE
								oCommand.CommandText = "UPDATE TMP_POA_SIGNATURE SET TXN_TYPE = '" + sTxnType + "' WHERE ACCT_ID=@ACCT_ID AND SERIAL_NO = " + SignImageNo;

								System.Data.SqlClient.SqlParameter oParam = null;
								oParam = new System.Data.SqlClient.SqlParameter();
								oParam.ParameterName = "@ACCT_ID";
								oParam.SqlDbType = System.Data.SqlDbType.VarChar;
								oParam.Size = 14;
								oParam.Value = AcctId;
								oCommand.Parameters.Add(oParam);				
								oCommand.ExecuteNonQuery(); 				
								return true;							
						}
					}					
					return true;
				}
			}
			catch(Exception ex)
			{			
				this.mLastError = "Failed to delete Signature details";
				return false;
			}
		
		}
		
		// Get Total number of signatures for Client/ POA.
		public int GetTotalNoOfImages(string AcctId,string sSigType)
		{	
			try
			{
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.mConnCdsl  ;
								
				if(sSigType == "CLIENT")
					oComm.CommandText = "SELECT COUNT(*) FROM CLIENT_SIGNATURE WHERE ACCT_ID= " + AcctId+ " ";
				else
					oComm.CommandText = "SELECT COUNT(*) FROM POA_SIGNATURE WHERE ACCT_ID= " + AcctId + " ";
				
				int iCnt = Int32.Parse(oComm.ExecuteScalar().ToString());
				if (iCnt == 0)
				{		
					return 0;
				}
				else
				{					
					return iCnt;
				}
					
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return 0 ;
			}
		
		}
		
		// Get Total number of signatures for Client/ POA.
		public int GetTotalNoOfImagesTmp(string AcctId,string sSigType)
		{	
			try
			{
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.mConnCdsl  ;
								
				if(sSigType == "CLIENT")
					oComm.CommandText = "SELECT COUNT(*) FROM TMP_CLIENT_SIGNATURE WHERE ACCT_ID= " + AcctId+ " AND TXN_TYPE != 'D' ";
				else
					oComm.CommandText = "SELECT COUNT(*) FROM TMP_POA_SIGNATURE WHERE ACCT_ID= " + AcctId + " AND TXN_TYPE != 'A'";
				
				int iCnt = Int32.Parse(oComm.ExecuteScalar().ToString());
				if (iCnt == 0)
				{		
					return 0;
				}
				else
				{					
					return iCnt;
				}
					
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return 0 ;
			}
		
		}
		
		/// Changes for POA Account Opening
		#region				
		/// Create Individual POA Account.		
		public eDPBOS.CDSL.CDSLIndivNonIndivPOA  CreatePOAAccount(string firstName,string lastName,int AccountType,
			int AcctSubType,int productCode,string dpmBranchCode)
		{			
			SqlCommand oCommand = new SqlCommand ();			
			try 
			{
				string sAcctId =""; 				
				oCommand.CommandText = "SELECT CONVERT(NUMERIC,VALUE) + 1 FROM KEY_VALUE where [KEY] = 'ACCT_ID'";			
				oCommand.Connection = this.ConnCdsl  ;			
				if (this.Transaction != null) 
					oCommand.Transaction = this.Transaction ; 
				sAcctId = oCommand.ExecuteScalar().ToString();								
				oCommand.CommandText = "INSERT INTO TMP_POA_MASTER "
					+"(ACCT_ID,FIRST_HLDR_FIRSTNAME,FIRST_HLDR_LASTNAME,"
					+"ACCT_TYPE_CODE,ACCT_SUBTYPE_CODE,BRANCH_CODE,"
					+"PRODUCT_CODE,STATUS_CODE)VALUES ('"
					+ sAcctId + "',' "+firstName+"','"+lastName+"',"
					+AccountType+ "," +AcctSubType+ ",'" + dpmBranchCode + "',"
					+ productCode + ","+ AccountManager.STATE_REGISTERED_AT_BO + ")"; 
				oCommand.ExecuteNonQuery();
				oCommand.CommandText = "INSERT INTO TMP_POA_MASTER_OTHER_DETAILS (ACCT_ID) VALUES ('" + sAcctId + "')"; 
				oCommand.ExecuteNonQuery();				
				oCommand.CommandText = "UPDATE KEY_VALUE SET [VALUE] ='"+(System.Int32.Parse( sAcctId )  )+"' WHERE [KEY] = 'ACCT_ID'"; 
				oCommand.ExecuteNonQuery(); 										
				CDSLIndivNonIndivPOA	oAccount = new CDSLIndivNonIndivPOA(sAcctId) ;
				oAccount.ConnCdsl = this.ConnCdsl ;				
				oAccount.Initialise(); 			
				return(oAccount);				
			}
			catch (Exception ex)
			{
				//this.Transaction.Rollback(); 
				this.mLastError = "POA Account creation failed " + ex.Message ;
				return (null);
			}
		}		
		/// To Check POA account is active or not.		
		public int IsActivePOAAccount(string sAcctID)
		{
			int count;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = "SELECT BENEFICIARY_STATUS_CODE FROM POA_MASTER WHERE ACCT_ID = " + sAcctID ;  
				oComm.Connection = this.ConnCdsl ;	
				object obj;
				obj = oComm.ExecuteScalar();
				if (obj == null)
				{
					count = 0;
				}
				else
				{
					count = System.Int32.Parse(obj.ToString());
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
		
		/// To Check POA is active or not.
		public int IsActivePOA(string sPOAId)
		{
			int count;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = "SELECT BENEFICIARY_STATUS_CODE FROM POA_MASTER WHERE CLIENT_ID = " + sPOAId ;  
				oComm.Connection = this.ConnCdsl ;	
				object obj;
				obj = oComm.ExecuteScalar();
				if (obj == null)
				{
					count = 0;
				}
				else
				{
					count = System.Int32.Parse(obj.ToString());
					if ((count > 1) && (count != 3))
						count = 2;
					if(count == 3)
						count = 1;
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
		
		/// Get Last Modified time Stamp.
		public DateTime GetLastModificationTimeStampPOA(string AcctId)
		{
			SqlCommand oComm = new SqlCommand(); 
			DateTime TimeStamp ;
			try
			{
				oComm.Connection = this.ConnCdsl ;
				oComm.CommandText = "SELECT LAST_MODIFIED_ON FROM POA_MASTER WHERE ACCT_ID = '" +AcctId+"'" ;
				TimeStamp = (DateTime)oComm.ExecuteScalar();				                			
				return TimeStamp ;
			}
			catch(Exception Ex)
			{                
				return System.DateTime.MinValue;  	
				this.mLastError = Ex.Message ;
			}		
		}
		
		/// To Check POA is in TEMP table.		
		public bool IsPOAInTempTable(string acct_id)
		{	
			try
			{
				SqlCommand cmd=new SqlCommand();
				cmd.CommandText="SELECT * FROM TMP_POA_MASTER where acct_id='" + acct_id + "'";
				cmd.Connection=this.ConnCdsl;

				SqlDataAdapter dtApt=new SqlDataAdapter (cmd);
				DataSet ds=new DataSet ();
				dtApt.Fill(ds);

				if(ds.Tables[0].Rows.Count==0)
					return false;
				else
					return true;
			}
			catch(Exception ex)
			{
				this.mLastError =  ex.Message + ex.StackTrace;
				return false;
			}
		}


        //Dinesh P | 28082025 | beneficiary changes

        public bool IsBenfInTempTable(string benfrequestId)
        {
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandText = "SELECT * FROM TMP_CLIENT_DEMAT_BENEFICIARY_MAPPING where BENEFICIARY_REQUEST_ID='" + benfrequestId + "'";
                cmd.Connection = this.ConnCdsl;

                SqlDataAdapter dtApt = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                dtApt.Fill(ds);

                if (ds.Tables[0].Rows.Count == 0)
                    return false;
                else
                    return true;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + ex.StackTrace;
                return false;
            }
        }




        /// Get Beneficiary account type for POA.
        public  string GetBeneficiaryAccntTypePOA(string acctId )
		{
			string AccntType  ;			
			try
			{
				System.Data.SqlClient.SqlCommand  oComm 
					= new  System.Data.SqlClient.SqlCommand(); 				
				oComm.CommandText = "SELECT ACCT_CATEGORY FROM ACCT_TYPE_MASTER WHERE ACCT_TYPE_CODE = (SELECT  ACCT_TYPE_CODE FROM TMP_POA_MASTER WHERE ACCT_ID = '"
					+ acctId +"' )";
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.ConnCdsl ;				
				AccntType = oComm.ExecuteScalar().ToString();  				
				return (AccntType);
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ; 
				return("");
			}		
		}

		/// Get Account Id from POA ID.
		public string GetAcctIdFromPOAId(long POAId)
		{
			string AcctId  ;			
			try
			{
				System.Data.SqlClient.SqlCommand  oComm 
					= new  System.Data.SqlClient.SqlCommand(); 				
				oComm.CommandText = "SELECT ACCT_ID FROM POA_MASTER WHERE POA_ID = "
					+ POAId ;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.ConnCdsl ;				
				AcctId = oComm.ExecuteScalar().ToString();  				
				return (AcctId);
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ; 
				return("");

			}
		}
		/// Get POA Id from Acct ID.
		public string getPOAIdFromAcctId(long AcctId)
		{
			string ClientId  ;			
			try
			{
				System.Data.SqlClient.SqlCommand  oComm 
					= new  System.Data.SqlClient.SqlCommand(); 				
				oComm.CommandText = "SELECT POA_ID FROM POA_MASTER WHERE ACCT_ID = "
					+ AcctId ;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.ConnCdsl;				
				ClientId = oComm.ExecuteScalar().ToString();  				
				return (ClientId);
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ; 
				return("");

			}
		}
		
		/// Get POA Account Details.
		public  System.Data.DataSet DSGetPOAAccountList(string clientName, string shortName, string branch , string AccountId,
			string  POAId , string LocId, string status,string bstatus,System.DateTime fromDate , 
			System.DateTime  toDate ,bool ind,bool corp ,bool cm,int currentPage, int pageSize,		
			string sessionUser, ref int totalRecs, string PanNo,string OP_ID)
		
		{			
			System.Data.DataTable  oDTClientAccounts  = new System.Data.DataTable (); 
			string query 	= "";
			try 
			{		
				SqlCommand oCmdClientAccounts = null;
				if(OP_ID == "RELEASE_ACCTS" || OP_ID == "CANCEL_ACCTS" ||OP_ID =="REJECT_ACCTS" || OP_ID == "RELEASE_PENDING_ACCTS" || OP_ID == "VIEW_NEW" || OP_ID == "MODIFY_NEW")
				{
					oCmdClientAccounts = new SqlCommand("getPOANewAccts",this.ConnCdsl);
				}
				else
				{
					oCmdClientAccounts = new SqlCommand("getPOAAccts",this.ConnCdsl);
				}
				
				oCmdClientAccounts.CommandType  = CommandType.StoredProcedure;

				
				if(branch.Trim() =="") {branch = "%";}
				if(clientName.Trim() =="") { clientName="%";}
				if(shortName.Trim()=="") { shortName="%";}
				if(POAId.Trim()=="") { POAId="%";}
				if(AccountId.Trim()=="") {AccountId = "%";} 
				//if(BankAcctNo.Trim()=="") {BankAcctNo = "%";} 

				clientName = clientName.Replace("*","%");
				shortName = shortName.Replace("*","%") ; 
				POAId = POAId.Replace("*","%") ; 
				AccountId  = AccountId.Replace("*","%"); 
				//BankAcctNo  = BankAcctNo.Replace("*","%"); 


				clientName = clientName.Replace("?","_");
				shortName = shortName.Replace("?","_") ; 
				POAId = POAId.Replace("?","_") ; 
				AccountId  =  AccountId.Replace("?", "_") ; 
				//BankAcctNo  =  BankAcctNo.Replace("?", "_") ; 

				oCmdClientAccounts.Parameters.Add(new SqlParameter("@POAName",SqlDbType.VarChar ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@shortName",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@PoaID",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@acctId",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@branchCode",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@status",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,50));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@benefstatus",SqlDbType.VarChar,24));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@fromDate",SqlDbType.DateTime));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@toDate",SqlDbType.DateTime));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@ind",SqlDbType.Int));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@corp",SqlDbType.Int));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@cm",SqlDbType.Int));
				//added
				//oCmdClientAccounts.Parameters.Add(new SqlParameter("@BankAcctNo",SqlDbType.VarChar,30));
				//end
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));			
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int ));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser",SqlDbType.VarChar));
				oCmdClientAccounts.Parameters.Add(new SqlParameter("@Pan_No",SqlDbType.VarChar));

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdClientAccounts.Parameters.Add(outParameter);					

				oCmdClientAccounts.Parameters["@POAName"].Value  = clientName;
				oCmdClientAccounts.Parameters["@shortName"].Value  = shortName;
				oCmdClientAccounts.Parameters["@PoaID"].Value = POAId;				
				oCmdClientAccounts.Parameters["@acctId"].Value = AccountId;				
				oCmdClientAccounts.Parameters["@branchCode"].Value = branch;

				if(bstatus.Equals("0"))
					oCmdClientAccounts.Parameters["@benefstatus"].Value  = System.DBNull.Value; 
				else
					oCmdClientAccounts.Parameters["@benefstatus"].Value  = bstatus.ToString();

				if(LocId.Trim().Length !=0) 
					oCmdClientAccounts.Parameters["@LocId"].Value  = LocId;				
				else
					oCmdClientAccounts.Parameters["@LocId"].Value  = System.DBNull.Value; 
					

				oCmdClientAccounts.Parameters["@status"].Value  = status.ToString();
				oCmdClientAccounts.Parameters["@status"].Size =8000;
				if (fromDate == DateTime.MinValue)
					oCmdClientAccounts.Parameters["@fromDate"].Value  = System.DBNull.Value;				
				else 
					oCmdClientAccounts.Parameters["@fromDate"].Value  = fromDate;					
				if (toDate==DateTime.MinValue)
					oCmdClientAccounts.Parameters["@toDate"].Value  = System.DBNull.Value;
				else 
					oCmdClientAccounts.Parameters["@toDate"].Value  = toDate ;

				if (ind)
					oCmdClientAccounts.Parameters["@ind"].Value =1;	
				else
					oCmdClientAccounts.Parameters["@ind"].Value =0;	

				if (corp)
					oCmdClientAccounts.Parameters["@corp"].Value =1;	
				else 
					oCmdClientAccounts.Parameters["@corp"].Value =0;	

				if(cm)
					oCmdClientAccounts.Parameters["@cm"].Value =1;	
				else 
					oCmdClientAccounts.Parameters["@cm"].Value =0;	
				//Added
				//oCmdClientAccounts.Parameters["@BankAcctNo"].Value  = BankAcctNo;
				//End
				oCmdClientAccounts.Parameters["@currentPage"].Value  = currentPage;
				oCmdClientAccounts.Parameters["@pageSize"].Value  = pageSize;
				if(PanNo != "")
					oCmdClientAccounts.Parameters["@Pan_No"].Value  = PanNo;
				else
					oCmdClientAccounts.Parameters["@Pan_No"].Value  = System.DBNull.Value;

				oCmdClientAccounts.Parameters["@sessionUser"].Value  = sessionUser;
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);				
				DataSet  oDSClientAccounts = new DataSet();				
				oDbAdptr.Fill(oDSClientAccounts,"POA_ACCTS");
				totalRecs = System.Int32.Parse( oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString()) ;								
				return (oDSClientAccounts);		
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message + query ;
				return(null);
			}			
		
		
		}

		// Authorise POA Accounts.
		public bool AuthorisePOAAcct(string sAccountId, DateTime PoaTimeStamp, bool forceRelease,string UserId, ref int BoStatus)
		{	
			bool retVal = false;
			this.mLastError = "";
			AccountResponse response = new AccountResponse();
			try 
			{							
				SqlCommand oCmdRelease = new SqlCommand("ReleasePOAAccount",this.ConnCdsl);
				oCmdRelease.Connection = this.ConnCdsl;						
				if(this.Transaction != null)
					oCmdRelease.Transaction = this.Transaction ;												
				oCmdRelease.CommandType  = CommandType.StoredProcedure;																
				oCmdRelease.Parameters.Add(new SqlParameter("@PoaId",SqlDbType.VarChar ));
				oCmdRelease.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8 ));
				oCmdRelease.Parameters.Add(new SqlParameter("@statusCode",SqlDbType.Int));
				oCmdRelease.Parameters.Add(new SqlParameter("@POATimeStamp",SqlDbType.DateTime));					
				oCmdRelease.Parameters.Add(new SqlParameter("@forceRelease",SqlDbType.Bit));															
				
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRelease.Parameters.Add(outParameter);	

				outParameter = new SqlParameter("@BO_STATUS",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRelease.Parameters.Add(outParameter);	

				oCmdRelease.Parameters["@PoaId"].Value  = sAccountId ;
				oCmdRelease.Parameters["@UserId"].Value  = UserId ;
				oCmdRelease.Parameters["@statusCode"].Value  = AccountManager.STATE_RELEASED_AT_BO ;
				oCmdRelease.Parameters["@POATimeStamp"].Value = PoaTimeStamp  ;
				if(forceRelease)
					oCmdRelease.Parameters["@forceRelease"].Value  = 1;										
				else 
					oCmdRelease.Parameters["@forceRelease"].Value  = 0;		
				oCmdRelease.ExecuteNonQuery(); 
					
				int ProcRetVal = System.Int32.Parse(oCmdRelease.Parameters["@retValue"].Value.ToString());
				int Bo_Status = 0;
				Bo_Status  = System.Int32.Parse(oCmdRelease.Parameters["@BO_STATUS"].Value.ToString());
				switch(ProcRetVal)
				{
					case 0 :
					{
						BoStatus = Bo_Status ;
						retVal = true;								
						break;
					}
					case 1 :
						this.mLastError = "Document not sumitted";	
						break;	
					case 2 :							 
						this.mLastError = "Unspecified error 2" ;	
						break;	
					case 3 :
						this.mLastError = "Records updated by some other user" ;
						break;	
					case 4 :
						this.mLastError="Unexpected error. Record not found";	
						break;	
					case 9 :
						this.mLastError ="Unspecified error 9";	
						break;	
					default:				
						this.mLastError = "Unspecified error "; 				
						break;
				}
				
			}
			catch (Exception ex)
			{
				this.mLastError = "AccountManager : "+ex.Message ; 
				retVal = false;
			}
			return (retVal);
		}
		// Reject POA.
		public bool RejectPOA(string sAccountId, int RejectionReasons ,DateTime PoaTimeStamp)
		{	
			bool retVal = false;
			this.mLastError = "";
			AccountResponse response = new AccountResponse();
			try 
			{							
				SqlCommand oCmd = new SqlCommand("RejectPOAAccount",this.ConnCdsl);
				oCmd.Connection = this.ConnCdsl;						
				if(this.Transaction != null)
					oCmd.Transaction = this.Transaction ;												
				oCmd.CommandType  = CommandType.StoredProcedure;																
				oCmd.Parameters.Add(new SqlParameter("@PoaId",SqlDbType.VarChar ));
				oCmd.Parameters.Add(new SqlParameter("@rejectionReason",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@PoaTimeStamp",SqlDbType.DateTime));										
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);	
				oCmd.Parameters["@PoaId"].Value  = sAccountId ;
				oCmd.Parameters["@rejectionReason"].Value  = RejectionReasons ;
				oCmd.Parameters["@PoaTimeStamp"].Value = PoaTimeStamp  ;					
				oCmd.ExecuteNonQuery(); 				
				int ProcRetVal = System.Int32.Parse(oCmd.Parameters["@retValue"].Value.ToString());
				switch(ProcRetVal)
				{
					case 0 :
						retVal = true;								
						break;
					case 1 :
						this.mLastError = "Unspecified error 1" ;	
						break;	
					case 2 :							 
						this.mLastError = "Unspecified error 2" ;	
						break;	
					case 3 :
						this.mLastError = "Records updated by some other user" ;
						break;	
					case 4 :
						this.mLastError= "Unspecified error 4" ;	;	
						break;	
					case 9 :
						this.mLastError ="Unspecified error 9";	
						break;	
					default:				
						this.mLastError = "Unspecified error "; 				
						break;
				}				
			}
			catch (Exception ex)
			{
				this.mLastError = "AccountManager : "+ex.Message ; 
				retVal = false;
			}
			return (retVal);
		}
		
		// Cancel POA.
		public bool CancelPOA(string sAccountId, DateTime PoaTimeStamp)
		{	
			bool retVal = false;
			this.mLastError = "";
			AccountResponse response = new AccountResponse();
			try 
			{							
				SqlCommand oCmdRelease = new SqlCommand("CancelPOAAccount",this.ConnCdsl);
				oCmdRelease.Connection = this.ConnCdsl;						
				if(this.Transaction != null)
					oCmdRelease.Transaction = this.Transaction ;												
				oCmdRelease.CommandType  = CommandType.StoredProcedure;																
				oCmdRelease.Parameters.Add(new SqlParameter("@PoaId",SqlDbType.VarChar ));
				oCmdRelease.Parameters.Add(new SqlParameter("@statusCode",SqlDbType.Int));
				oCmdRelease.Parameters.Add(new SqlParameter("@POATimeStamp",SqlDbType.DateTime));										
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRelease.Parameters.Add(outParameter);	
				oCmdRelease.Parameters["@PoaId"].Value  = sAccountId ;
				oCmdRelease.Parameters["@statusCode"].Value  = AccountManager.CANCELLED_AT_BO ;
				oCmdRelease.Parameters["@POATimeStamp"].Value = PoaTimeStamp  ;					
				oCmdRelease.ExecuteNonQuery(); 				
				int ProcRetVal = System.Int32.Parse(oCmdRelease.Parameters["@retValue"].Value.ToString());
				switch(ProcRetVal)
				{
					case 0 :
						retVal = true;								
						break;
					case 1 :
						this.mLastError = "Unspecified error 1" ;	
						break;	
					case 2 :							 
						this.mLastError = "Unspecified error 2" ;	
						break;	
					case 3 :
						this.mLastError = "Records updated by some other user" ;
						break;	
					case 4 :
						this.mLastError= "Unspecified error 4" ;	;	
						break;	
					case 9 :
						this.mLastError ="Unspecified error 9";	
						break;	
					default:				
						this.mLastError = "Unspecified error "; 				
						break;
				}
				
			}
			catch (Exception ex)
			{
				this.mLastError = "AccountManager : "+ex.Message ; 
				retVal = false;
			}
			return (retVal);
		}
				
		#endregion
		/// POA End.
		
		/// Changes for In_Person Verification 
		# region
		/// Save IPV Details
		public bool SaveIPVDetails(eDPBOS.CDSL.IPVDetails oIPV)
		{
			try
			{
				SqlCommand oCmdIPV = new SqlCommand("PRC_MANAGE_IPV_DETAILS",this.mConn);
				oCmdIPV.Connection = this.mConn;						
														
				oCmdIPV.CommandType  = CommandType.StoredProcedure;																
				oCmdIPV.Parameters.Add(new SqlParameter("@AcctId",SqlDbType.VarChar,14));
				oCmdIPV.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Decimal));				
				oCmdIPV.Parameters.Add(new SqlParameter("@HolderIndicator",SqlDbType.VarChar,1 ));
				oCmdIPV.Parameters.Add(new SqlParameter("@HolderName",SqlDbType.VarChar,135 ));
				oCmdIPV.Parameters.Add(new SqlParameter("@IpvType",SqlDbType.VarChar,3 ));
				oCmdIPV.Parameters.Add(new SqlParameter("@Pan",SqlDbType.VarChar,10 ));
				oCmdIPV.Parameters.Add(new SqlParameter("@IpvImage",SqlDbType.Image));					
				oCmdIPV.Parameters.Add(new SqlParameter("@EntryBy",SqlDbType.VarChar,8));
				oCmdIPV.Parameters.Add(new SqlParameter("@EntryOn",SqlDbType.DateTime));	
				oCmdIPV.Parameters.Add(new SqlParameter("@Remarks",SqlDbType.VarChar,100));	
				oCmdIPV.Parameters.Add(new SqlParameter("@OpId",SqlDbType.Char));				
				//oCmdIPV.Parameters.Add(new SqlParameter("@IPV_IMAGE_FILE_NAME",SqlDbType.VarChar,50));
				
				SqlParameter outParameter = new SqlParameter("@RetVal",SqlDbType.Int);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdIPV.Parameters.Add(outParameter);	

				outParameter = new SqlParameter("@RetMsg",SqlDbType.VarChar,255);					
				outParameter.Direction = ParameterDirection.Output; 
				oCmdIPV.Parameters.Add(outParameter);
				if(oIPV.AcctId !="")
				{
					oCmdIPV.Parameters["@AcctId"].Value = oIPV.AcctId;
				}
				else
				{
					oCmdIPV.Parameters["@AcctId"].Value  = System.DBNull.Value;
				}
				if(oIPV.ClientId != "")
				{
					oCmdIPV.Parameters["@ClientId"].Value = Decimal.Parse(oIPV.ClientId);
				}
				else
				{
					oCmdIPV.Parameters["@ClientId"].Value = System.DBNull.Value;
				}
				if(oIPV.HolderIndicator != "")
				{
					oCmdIPV.Parameters["@HolderIndicator"].Value = oIPV.HolderIndicator;
				}
				else
				{
					oCmdIPV.Parameters["@HolderIndicator"].Value = System.DBNull.Value;
				}
				if(oIPV.HolderName != "")
				{
					oCmdIPV.Parameters["@HolderName"].Value = oIPV.HolderName;
				}
				else
				{
					oCmdIPV.Parameters["@HolderName"].Value = System.DBNull.Value;
				}
				if(oIPV.IPVType != "")
				{
					oCmdIPV.Parameters["@IPVType"].Value = oIPV.IPVType;
				}
				else
				{
					oCmdIPV.Parameters["@IPVType"].Value = System.DBNull.Value;
				}
				if(oIPV.PAN != "")
				{
					oCmdIPV.Parameters["@Pan"].Value = oIPV.PAN;
				}
				else
				{
					oCmdIPV.Parameters["@Pan"].Value = System.DBNull.Value;
				}
				if(oIPV.SigBytes != null)
					oCmdIPV.Parameters["@IpvImage"].Value = oIPV.SigBytes;
				else
					oCmdIPV.Parameters["@IpvImage"].Value = System.DBNull.Value;
				if(oIPV.EntryBy!="")
				{
					oCmdIPV.Parameters["@EntryBy"].Value = oIPV.EntryBy;
				}
				else
				{
					oCmdIPV.Parameters["@EntryBy"].Value = System.DBNull.Value;
				}
				if(oIPV.EntryOn !=System.DateTime.MinValue)
				{
					oCmdIPV.Parameters["@EntryOn"].Value = oIPV.EntryOn;
				}
				else
				{
					oCmdIPV.Parameters["@EntryOn"].Value = System.DBNull.Value;
				}
				
				if(oIPV.Remarks !="")
				{
					oCmdIPV.Parameters["@Remarks"].Value =oIPV.Remarks;
				}
				else
				{
					oCmdIPV.Parameters["@Remarks"].Value =System.DBNull.Value;
				}
			
				if(oIPV.OpID != "")
				{
					oCmdIPV.Parameters["@OpId"].Value = oIPV.OpID;
				}
				else
				{
					oCmdIPV.Parameters["@OpId"].Value = System.DBNull.Value;
				}				
				/*if(oIPV.IPVImageFileName!= "")
				{
					oCmdIPV.Parameters["@IPV_IMAGE_FILE_NAME"].Value =oIPV.IPVImageFileName;
				}
				else
				{
					oCmdIPV.Parameters["@IPV_IMAGE_FILE_NAME"].Value =System.DBNull.Value;
				}
				*/	
				oCmdIPV.ExecuteNonQuery(); 
					
				int RetVal = System.Int32.Parse(oCmdIPV.Parameters["@RetVal"].Value.ToString());
				string RetMsg = oCmdIPV.Parameters["@RetMsg"].Value.ToString();
				this.mLastError = RetMsg;
				if(RetVal == 0)
				{
					return true;
				}
				else
				{
					return false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "AccountManager : "+ex.Message ; 
				return false;
			}
		}

		/// Get IPV Image	
		public DataSet GetIPVPhotoImage(string sAcctId,string sHolderIndicator,string sPAN)
		{			
			try
			{				
				SqlConnection oConn = this.mConn;
				SqlCommand oCommand = new SqlCommand();
				oCommand.Connection = oConn;

				if(sHolderIndicator != "-1")
				{					
					oCommand.CommandText = "SELECT ACCT_ID,CLIENT_ID,PAN,HOLDER_INDICATOR,HOLDER_NAME,HOLDER_IPV_IMAGE,IPV_TYPE,REMARK,ENTRY_BY,ENTRY_ON FROM IPV_MASTER WHERE  (ACCT_ID =  @ACCT_ID OR @ACCT_ID IS NULL ) AND (PAN= @PAN OR @PAN IS NULL) AND (HOLDER_INDICATOR = @HolderIndicator )";					
				}
				else
				{
					oCommand.CommandText = "SELECT ACCT_ID,CLIENT_ID,PAN,HOLDER_INDICATOR,HOLDER_NAME,HOLDER_IPV_IMAGE,IPV_TYPE,REMARK,ENTRY_BY,ENTRY_ON FROM IPV_MASTER WHERE  (ACCT_ID =  @ACCT_ID OR @ACCT_ID IS NULL ) AND (PAN= @PAN OR @PAN IS NULL) ";					
				}
				System.Data.SqlClient.SqlParameter oParam = null;
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@ACCT_ID";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 14;
				oParam.Value = sAcctId;
				oCommand.Parameters.Add(oParam);
								
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@HolderIndicator";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 1;
				oParam.Value = sHolderIndicator;
				oCommand.Parameters.Add(oParam);
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@PAN";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 14;
				oParam.Value = sPAN;
				oCommand.Parameters.Add(oParam);
							
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCommand);				
				DataSet  oDSIPVDtls = new DataSet();				
				oDbAdptr.Fill(oDSIPVDtls);			
				return (oDSIPVDtls);				
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to retrieve In_Person Verification details";
				return null;
			}
		}
		
		public DataSet GetIPVImage(string sAcctId,string sPAN)
		{			
			try
			{				

				SqlCommand oCmdIPV = new SqlCommand("PRC_VIEW_IPV_DETAILS",this.mConn);
				oCmdIPV.Connection = this.mConn;						
														
				oCmdIPV.CommandType  = CommandType.StoredProcedure;																
				oCmdIPV.Parameters.Add(new SqlParameter("@AcctId",SqlDbType.VarChar,14 ));
				oCmdIPV.Parameters.Add(new SqlParameter("@PAN",SqlDbType.VarChar,14 ));
				 
				if(sAcctId !="")
				{
					oCmdIPV.Parameters["@AcctId"].Value = sAcctId;
				}
				else
					oCmdIPV.Parameters["@AcctId"].Value = System.DBNull.Value;
			
				if(sPAN !="")
				{
					oCmdIPV.Parameters["@PAN"].Value = sPAN;
				}
				else
					oCmdIPV.Parameters["@PAN"].Value = System.DBNull.Value;
						
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdIPV);				
				DataSet  oDSIPVDtls = new DataSet();				
				oDbAdptr.Fill(oDSIPVDtls);			
				return (oDSIPVDtls);				
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to retrieve In_Person Verification details";
				return null;
			}
		}
		
		/// Search IPV Details
		public System.Data.DataSet SearchIPVDetails(string sAcctId, string sClientId, string sPAN, string sIpvType,
			string sIpvPerformed,DateTime dFromDate, DateTime dToDate, int currentPage, int pageSize,ref int totalRecs)
		{
			try
			{
				SqlCommand oCmdIPV = new SqlCommand("PRC_GET_IPV_DETAILS",this.mConn);
				oCmdIPV.Connection = this.mConn;						
														
				oCmdIPV.CommandType  = CommandType.StoredProcedure;																
				oCmdIPV.Parameters.Add(new SqlParameter("@AcctId",SqlDbType.VarChar,14 ));
				oCmdIPV.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Decimal));
				oCmdIPV.Parameters.Add(new SqlParameter("@Pan",SqlDbType.VarChar,30));
				oCmdIPV.Parameters.Add(new SqlParameter("@IpvType",SqlDbType.VarChar,3));					
				oCmdIPV.Parameters.Add(new SqlParameter("@IpvPerformed",SqlDbType.VarChar,1));
				oCmdIPV.Parameters.Add(new SqlParameter("@CapturedOnFromDate",SqlDbType.DateTime));				
				oCmdIPV.Parameters.Add(new SqlParameter("@CapturedOnToDate",SqlDbType.DateTime));
				oCmdIPV.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdIPV.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int));
				 
				if(sAcctId !="")
				{
					oCmdIPV.Parameters["@AcctId"].Value = sAcctId;
				}
				else
				{
					oCmdIPV.Parameters["@AcctId"].Value =System.DBNull.Value;
				}
				if(sClientId != "")
				{
					oCmdIPV.Parameters["@ClientId"].Value = Decimal.Parse(sClientId);
				}
				else
				{
					oCmdIPV.Parameters["@ClientId"].Value = System.DBNull.Value;
				}
				if(sPAN != "")
				{
					oCmdIPV.Parameters["@Pan"].Value = sPAN;
				}
				else
				{
					oCmdIPV.Parameters["@Pan"].Value = System.DBNull.Value;
				}
				if(sIpvType != "")
				{
					oCmdIPV.Parameters["@IpvType"].Value = sIpvType;
				}
				else
				{
					oCmdIPV.Parameters["@IpvType"].Value =System.DBNull.Value;
				}
				if(sIpvPerformed != "")
				{
					oCmdIPV.Parameters["@IpvPerformed"].Value = sIpvPerformed;
				}
				else
				{
					oCmdIPV.Parameters["@IpvPerformed"].Value =System.DBNull.Value;
				}
				
				if(dFromDate != System.DateTime.MinValue)
				{
					oCmdIPV.Parameters["@CapturedOnFromDate"].Value = dFromDate;
				}
				else
				{
					oCmdIPV.Parameters["@CapturedOnFromDate"].Value=System.DBNull.Value;
				}
				if(dToDate != System.DateTime.MinValue)
				{
					oCmdIPV.Parameters["@CapturedOnToDate"].Value  = dToDate;
				}
				else
				{
					oCmdIPV.Parameters["@CapturedOnToDate"].Value=System.DBNull.Value;
				}				
				
				oCmdIPV.Parameters["@CurrentPage"].Value = currentPage;
				oCmdIPV.Parameters["@pageSize"].Value = pageSize;
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);				
				outParameter.Direction = ParameterDirection.Output; 
				oCmdIPV.Parameters.Add(outParameter);
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdIPV);				
				DataSet  oDSIPVDtls = new DataSet();				
				oDbAdptr.Fill(oDSIPVDtls);
				totalRecs = System.Int32.Parse( oCmdIPV.Parameters["@TotalRecs"].Value.ToString()) ;
				return (oDSIPVDtls);
			}
			catch(Exception ex)
			{
				this.mLastError = "AccountManager : "+ex.Message ; 
				return null;
			}
		}	
		# endregion
		#region Group Email Details
		
		public DataSet GetGroupDtls()
		{			
			try
			{			
				SqlCommand oCmdGroup = new SqlCommand("PRC_GET_GROUPDETAILS",this.mConn);				
				oCmdGroup.CommandType  = CommandType.StoredProcedure;																
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);				
				DataSet  oDSGroup = new DataSet();				
				oDbAdptr.Fill(oDSGroup);			
				return (oDSGroup);				
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to retrieve group name details from DeMATrix Email DB, "+ ex.Message;
				return null;
			}
		}
		
		#endregion

		public System.Data.DataSet getAccountStatistics
			(string LocationID,string UserID,string BranchCode,
			DateTime EntryDateFrom,DateTime EntryDateTo,string CurrentUserId,string AcctCategory)
		{
			try
			{
				SqlConnection nwconnect = this.mConnCdsl;
				SqlCommand oCmd = new SqlCommand("GETACCOUNTSTATASTICS",nwconnect);
				oCmd.CommandType = CommandType.StoredProcedure;
				
				LocationID = LocationID.Replace("?","_") ; 
				LocationID = LocationID.Replace("*","%") ; 
				UserID = UserID.Replace("?","_") ; 
				UserID = UserID.Replace("*","%") ; 
				
				oCmd.Parameters.Add(new SqlParameter("@LocationID",SqlDbType.VarChar,15));
				oCmd.Parameters.Add(new SqlParameter("@UserID",SqlDbType.VarChar,8));
				oCmd.Parameters.Add(new SqlParameter("@BranchCode",SqlDbType.VarChar,6));
				oCmd.Parameters.Add(new SqlParameter("@FROMENTRYDATE",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@TOENTRYDATE",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@CurrUserID",SqlDbType.VarChar,8));
				oCmd.Parameters.Add(new SqlParameter("@ACCTCATEGORY",SqlDbType.VarChar,3));
				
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

				if(EntryDateFrom == System.DateTime.MinValue)
				{
					oCmd.Parameters["@FROMENTRYDATE"].Value=System.DBNull.Value;
				}
				else
				{
					oCmd.Parameters["@FROMENTRYDATE"].Value=EntryDateFrom;
				}
				if(EntryDateTo == System.DateTime.MinValue)
				{
					oCmd.Parameters["@TOENTRYDATE"].Value=System.DBNull.Value;
				}
				else
				{
					oCmd.Parameters["@TOENTRYDATE"].Value=EntryDateTo;
				}
			
				oCmd.Parameters["@CurrUserID"].Value=CurrentUserId.Trim();
				oCmd.Parameters["@ACCTCATEGORY"].Value=AcctCategory.Trim();

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);				
				DataSet  oDSAcct = new DataSet();			
				oDbAdptr.Fill(oDSAcct,"INSTRUCTIONS");

				return (oDSAcct);
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message+ex.StackTrace;
				return null;
			}

		}

		public bool ValidateAcctOpeningTempData(string sUserId,string sSourceAppUniqueId,string sAcctId,ref DataSet dsValidatedAcctDetails, ref string RetMsg,string RegisterOnly)
		{
			string RetVal = "";
			try
			{
				DateTime dtCurrent = DateTime.Now;

				SqlCommand oCommAcct = new SqlCommand("PRC_ACOPEN_VALIDATEIMPORTDATA",mConnCdsl);
				oCommAcct.CommandType = CommandType.StoredProcedure;
				oCommAcct.Transaction = this.Transaction;

				oCommAcct.Parameters.Add("@THIRD_PARTY_UNIQUE_NO",SqlDbType.VarChar,20).Value = sSourceAppUniqueId;
				oCommAcct.Parameters.Add("@THIRDPARTY_APP_ID",SqlDbType.Int).Value = 0;
				oCommAcct.Parameters.Add("@DOCUMENT_TYPE_CODE",SqlDbType.Int).Value = 1;
				
				if(sAcctId == null)
					oCommAcct.Parameters.Add("@DEMATRIX_UNIQUE_NO",SqlDbType.VarChar,14).Value = DBNull.Value;
				else
					oCommAcct.Parameters.Add("@DEMATRIX_UNIQUE_NO",SqlDbType.VarChar,14).Value = sAcctId;

				oCommAcct.Parameters.Add("@IS_CLIENT_ACCOUNT_MODIFICATION",SqlDbType.Char,1).Value = 'N';
				oCommAcct.Parameters.Add("@PROCESS_MODE",SqlDbType.Char,1).Value = 'N';
				oCommAcct.Parameters.Add("@REGISTER_ONLY",SqlDbType.Char,1).Value = RegisterOnly;
				
				oCommAcct.Parameters.Add("@RETVAL",SqlDbType.VarChar,5).Direction = ParameterDirection.Output;
				oCommAcct.Parameters.Add("@RETMSG",SqlDbType.VarChar,256).Direction = ParameterDirection.Output;
				oCommAcct.Parameters.Add("@BATCHNO",SqlDbType.Int).Direction = ParameterDirection.Output;
				oCommAcct.Parameters.Add("@PROCESS_TOKEN_NO",SqlDbType.VarChar,32).Value = DBNull.Value;
				oCommAcct.Parameters.Add("@TOTAL_RECORD",SqlDbType.Int).Direction = ParameterDirection.Output;
				oCommAcct.Parameters.Add("@SUCCESS_RECORD",SqlDbType.Int).Direction = ParameterDirection.Output;
				oCommAcct.Parameters.Add("@FAILURE_RECORD",SqlDbType.Int).Direction = ParameterDirection.Output;
				
				dsValidatedAcctDetails = new DataSet();
				SqlDataAdapter daValidatedAcctDetails = new SqlDataAdapter(oCommAcct);
				daValidatedAcctDetails.Fill(dsValidatedAcctDetails);

				RetVal = oCommAcct.Parameters["@RETVAL"].Value.ToString();
				RetMsg = oCommAcct.Parameters["@RETMSG"].Value.ToString();
			}
			catch (Exception ex)
			{
				RetVal = "FALSE";
				RetMsg = "Error occured while validating the data stored in new account temporary tables: " + ex.Message;
				this.mLastError += RetMsg;
			}
			return (RetVal.ToUpper() == "TRUE");
		}

		public  System.Data.DataSet DSGetClientModificationAccountList(
			string clientName, string branch ,string FclientId, string TclientId,
			string status, System.DateTime fromDate ,System.DateTime  toDate , string ModificationFor,
			string ModificationForFlag,bool ind,bool corp ,bool cm,string AppType,int AcctType,
			int AcctSubType,string ModifiedBy ,int currentPage, int pageSize,ref int totalRecs)
		
		{			
			System.Data.DataTable  oDTClientAccounts  =  
				new System.Data.DataTable (); 
			string query 	= "";
			try 
			{					
				SqlCommand oCmd = new SqlCommand();
				oCmd.CommandText="PRC_CLI_MOD_SearchModifiedRecords";
				oCmd.Connection=this.mConnCdsl;
				oCmd.CommandType  = CommandType.StoredProcedure;
				
				oCmd.Parameters.Add(new SqlParameter("@FromClientId",SqlDbType.Decimal));
				oCmd.Parameters.Add(new SqlParameter("@ToClientId",SqlDbType.Decimal));
				oCmd.Parameters.Add(new SqlParameter("@BranchCode",SqlDbType.VarChar,6));
				oCmd.Parameters.Add(new SqlParameter("@clientName",SqlDbType.VarChar,135 ));
				oCmd.Parameters.Add(new SqlParameter("@status",SqlDbType.VarChar,8000));
				oCmd.Parameters.Add(new SqlParameter("@AccountType",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@AccountSubtype",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@FromModificationDate",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@ToModificationDate",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@ModificationFor",SqlDbType.VarChar,135));
				oCmd.Parameters.Add(new SqlParameter("@ModificationForFlag",SqlDbType.VarChar,1));
				oCmd.Parameters.Add(new SqlParameter("@ind",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@corp",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@cm",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));			
				oCmd.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int ));
				oCmd.Parameters.Add(new SqlParameter("@ApplicationId",SqlDbType.VarChar,20));
                oCmd.Parameters.Add(new SqlParameter("@ModifiedBy", SqlDbType.VarChar, 8));                
                SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);					

				if(FclientId != "")
					oCmd.Parameters["@FromClientId"].Value = FclientId;	
				else
					oCmd.Parameters["@FromClientId"].Value = System.DBNull.Value;

				if(TclientId != "")
					oCmd.Parameters["@ToClientId"].Value = TclientId;	
				else
					oCmd.Parameters["@ToClientId"].Value = System.DBNull.Value;

				if(branch != "")
					oCmd.Parameters["@BranchCode"].Value = branch;
				else
					oCmd.Parameters["@BranchCode"].Value = System.DBNull.Value;

				if(clientName != "")
					oCmd.Parameters["@clientName"].Value = clientName;
				else
					oCmd.Parameters["@clientName"].Value = System.DBNull.Value;

				oCmd.Parameters["@status"].Value  = System.DBNull.Value;

				if(status == "0")
					oCmd.Parameters["@status"].Value  = System.DBNull.Value;
				else
					oCmd.Parameters["@status"].Value  =status.ToString();
				
				if (fromDate == DateTime.MinValue)
					oCmd.Parameters["@FromModificationDate"].Value  = System.DBNull.Value;				
				else 
					oCmd.Parameters["@FromModificationDate"].Value  = fromDate;					
				if (toDate==DateTime.MinValue)
					oCmd.Parameters["@ToModificationDate"].Value  = System.DBNull.Value;
				else 
					oCmd.Parameters["@ToModificationDate"].Value  = toDate ;

				if(ModificationFor != "")
					oCmd.Parameters["@ModificationFor"].Value = ModificationFor;
				else
					oCmd.Parameters["@ModificationFor"].Value = System.DBNull.Value;

				if(ModificationForFlag != "")
					oCmd.Parameters["@ModificationForFlag"].Value = ModificationForFlag;
				else
					oCmd.Parameters["@ModificationForFlag"].Value = System.DBNull.Value;

				if(AppType != "ALL")
					oCmd.Parameters["@ApplicationId"].Value = AppType;
				else
					oCmd.Parameters["@ApplicationId"].Value = System.DBNull.Value;

				if (ind)
					oCmd.Parameters["@ind"].Value =1;	
				else
					oCmd.Parameters["@ind"].Value =0;	

				if (corp)
					oCmd.Parameters["@corp"].Value =1;	
				else 
					oCmd.Parameters["@corp"].Value =0;	

				if(cm)
					oCmd.Parameters["@cm"].Value =1;	
				else 
					oCmd.Parameters["@cm"].Value =0;

                if (ModifiedBy != "")
                    oCmd.Parameters["@ModifiedBy"].Value = ModifiedBy;
                else
                    oCmd.Parameters["@ModifiedBy"].Value = System.DBNull.Value;

                oCmd.Parameters["@currentPage"].Value  = currentPage;
				oCmd.Parameters["@pageSize"].Value  = pageSize;
				
				if(AcctType == -1)
				{
					oCmd.Parameters["@AccountType"].Value  = System.DBNull.Value;
				}
				else
				{
					oCmd.Parameters["@AccountType"].Value  = AcctType;
				}

				if(AcctSubType == -1)
				{
					oCmd.Parameters["@AccountSubtype"].Value  = System.DBNull.Value;
				}
				else
				{
					oCmd.Parameters["@AccountSubtype"].Value  = AcctSubType;
				}

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);				
				DataSet  oDSClientAccounts = new DataSet();				
				oDbAdptr.Fill(oDSClientAccounts,"CLIENT_MOD");
				totalRecs = System.Int32.Parse( oCmd.Parameters["@TotalRecs"].Value.ToString()) ;								
				return (oDSClientAccounts);		
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message + query ;
				return(null);
			}			
		}

        //Added by kajal
        public System.Data.DataSet DSGetAadharSignatoryModificationList(
    string clientName, string branch, string FclientId, string TclientId,
    string status, System.DateTime fromDate, System.DateTime toDate, int currentPage, int pageSize, ref int totalRecs)

        {
            System.Data.DataTable oDTClientAccounts =
                new System.Data.DataTable();
            string query = "";
            try
            {
                SqlCommand oCmd = new SqlCommand();
                oCmd.CommandText = "PRC_CLIMOD_SIGNATORY_AADHAR_GETDATA";
                oCmd.Connection = this.mConnCdsl;
                oCmd.CommandType = CommandType.StoredProcedure;

                oCmd.Parameters.Add(new SqlParameter("@FromClientId", SqlDbType.Decimal));
                oCmd.Parameters.Add(new SqlParameter("@ToClientId", SqlDbType.Decimal));
                oCmd.Parameters.Add(new SqlParameter("@BranchCode", SqlDbType.VarChar, 6));
                oCmd.Parameters.Add(new SqlParameter("@clientName", SqlDbType.VarChar, 135));
                oCmd.Parameters.Add(new SqlParameter("@status", SqlDbType.VarChar, 8000));
                oCmd.Parameters.Add(new SqlParameter("@FromModificationDate", SqlDbType.DateTime));
                oCmd.Parameters.Add(new SqlParameter("@ToModificationDate", SqlDbType.DateTime));
                oCmd.Parameters.Add(new SqlParameter("@currentPage", SqlDbType.Int));
                oCmd.Parameters.Add(new SqlParameter("@pageSize", SqlDbType.Int));

                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmd.Parameters.Add(outParameter);

                if (FclientId != "")
                    oCmd.Parameters["@FromClientId"].Value = FclientId;
                else
                    oCmd.Parameters["@FromClientId"].Value = System.DBNull.Value;

                if (TclientId != "")
                    oCmd.Parameters["@ToClientId"].Value = TclientId;
                else
                    oCmd.Parameters["@ToClientId"].Value = System.DBNull.Value;

                if (branch != "")
                    oCmd.Parameters["@BranchCode"].Value = branch;
                else
                    oCmd.Parameters["@BranchCode"].Value = System.DBNull.Value;

                if (clientName != "")
                    oCmd.Parameters["@clientName"].Value = clientName;
                else
                    oCmd.Parameters["@clientName"].Value = System.DBNull.Value;

                oCmd.Parameters["@status"].Value = System.DBNull.Value;

                if (status == "0")
                    oCmd.Parameters["@status"].Value = System.DBNull.Value;
                else
                    oCmd.Parameters["@status"].Value = status.ToString();

                if (fromDate == DateTime.MinValue)
                    oCmd.Parameters["@FromModificationDate"].Value = System.DBNull.Value;
                else
                    oCmd.Parameters["@FromModificationDate"].Value = fromDate;
                if (toDate == DateTime.MinValue)
                    oCmd.Parameters["@ToModificationDate"].Value = System.DBNull.Value;
                else
                    oCmd.Parameters["@ToModificationDate"].Value = toDate;

             
                oCmd.Parameters["@currentPage"].Value = currentPage;
                oCmd.Parameters["@pageSize"].Value = pageSize;

               SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);
                DataSet oDSClientAccounts = new DataSet();
                oDbAdptr.Fill(oDSClientAccounts, "CLIENT_MOD");
                totalRecs = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString());
                return (oDSClientAccounts);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + query;
                return (null);
            }
        }
        //end

        private ArrayList ModificationTypeToArrayList(int ModCode)
		{
			SqlCommand oCommand = new SqlCommand ();
			ArrayList   SelectedDocuments  = new ArrayList(); 
			SqlDataReader oReader = null ;  
			string strAllDocuments = "";		
			int currentDocCode = 0 ;
			
			strAllDocuments  = "SELECT MODIFICATION_TYPE_CODE,MODIFICATION_DESCRIPTION FROM CLIENT_MODIFICATION_TYPE_MASTER ";
				
			oCommand.CommandText = strAllDocuments;
			oCommand.Connection = this.mConnCdsl ;
			oReader = oCommand.ExecuteReader() ;	
				
			while(oReader.Read()) 
			{
				currentDocCode = System.Int32.Parse( oReader["MODIFICATION_TYPE_CODE"].ToString()) ;
				if ((ModCode & currentDocCode) != 0 )/*CHECK IF DOC IS SELECTED ONE */       
				{
					SelectedDocuments.Add (currentDocCode.ToString() );		
				}
			}
			oReader.Close(); 
			return (SelectedDocuments);
		}
//-------------31/12
		public System.Data.DataSet getClientWithoutStmDetails(Int64 ClientId,string Status,string HolderName,string Address, int CurrentPage, int PageSize, ref int TotalRecs)	
		{
			try
			{
				//ShortName = ShortName.Replace("*","%");
				HolderName =HolderName.Replace("*","%");
				Address =Address.Replace("*","%");
				DataSet DSGetDetail = new DataSet();
				SqlConnection nwconnect = this.mConnCdsl ;
				SqlCommand oCmdGetDetail = new SqlCommand("PRC_TRN_GETSKIPPEDSTATEMENTCLIENTS",nwconnect);
				oCmdGetDetail.CommandType =CommandType.StoredProcedure;
				oCmdGetDetail = Util.SetTimeOut(oCmdGetDetail);	
				oCmdGetDetail.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Decimal));
				oCmdGetDetail.Parameters.Add(new SqlParameter("@HolderName",SqlDbType.VarChar,100));					
				//oCmdGetDetail.Parameters.Add(new SqlParameter("@ShortName",SqlDbType.VarChar,16));
				oCmdGetDetail.Parameters.Add(new SqlParameter("@Address",SqlDbType.VarChar,50));
				oCmdGetDetail.Parameters.Add(new SqlParameter("@Status",SqlDbType.VarChar,1));
				oCmdGetDetail.Parameters.Add(new SqlParameter("@CURRENTPAGE",SqlDbType.Int));
				oCmdGetDetail.Parameters.Add(new SqlParameter("@PAGESIZE",SqlDbType.Int));					
				
				
				if(ClientId== 0)
					oCmdGetDetail.Parameters["@ClientId"].Value = System.DBNull.Value;
				else
					oCmdGetDetail.Parameters["@ClientId"].Value = ClientId;	

				if(HolderName.Length == 0)
					oCmdGetDetail.Parameters["@HolderName"].Value = System.DBNull.Value;
				else
					oCmdGetDetail.Parameters["@HolderName"].Value = HolderName;
//					
//				if(ShortName.Length == 0)
//					oCmdGetDetail.Parameters["@ShortName"].Value = System.DBNull.Value;
//				else
//					oCmdGetDetail.Parameters["@ShortName"].Value = ShortName;
				
				if(Address.Length==0)
					oCmdGetDetail.Parameters["@Address"].Value = System.DBNull.Value;
				else					
					oCmdGetDetail.Parameters["@Address"].Value = Address;

				if (Status =="ALL")
					oCmdGetDetail.Parameters["@Status"].Value = System.DBNull.Value;
				else
					oCmdGetDetail.Parameters["@Status"].Value =Status;

				oCmdGetDetail.Parameters["@CURRENTPAGE"].Value = CurrentPage;
				oCmdGetDetail.Parameters["@PAGESIZE"].Value = PageSize;
					
				SqlParameter outParameter = new SqlParameter("@TOTALRECS",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdGetDetail.Parameters.Add(outParameter);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGetDetail);			
				oDbAdptr.Fill(DSGetDetail,"ClientWithoutStm");				
				TotalRecs = (int) oCmdGetDetail.Parameters["@TotalRecs"].Value;

				return DSGetDetail;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message + "[" + ex.StackTrace + "]";
				return null;
			}
		}
		

		public string MarkSkippedStatementClients(string UserId,string strCSV,string Reason)
		{
			string strOut="";
			try
			{
				SqlConnection nwconnect = this.ConnCdsl;
				SqlCommand oCmdSkipClient = new SqlCommand("PRC_TRN_MARKSKIPPEDSTATEMENTCLIENTS",nwconnect);
				oCmdSkipClient.CommandType =CommandType.StoredProcedure;
				oCmdSkipClient = Util.SetTimeOut(oCmdSkipClient);	
				oCmdSkipClient.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,20));
				oCmdSkipClient.Parameters.Add(new SqlParameter("@CSV_SKIPCLIENTIDFLAG",SqlDbType.VarChar,8000));
				oCmdSkipClient.Parameters.Add(new SqlParameter("@REASON",SqlDbType.VarChar,256));
				
				oCmdSkipClient.Parameters["@USER_ID"].Value = UserId;
				oCmdSkipClient.Parameters["@CSV_SKIPCLIENTIDFLAG"].Value = strCSV;	
				oCmdSkipClient.Parameters["@REASON"].Value = Reason;

				SqlParameter outParameter1 = new SqlParameter("@RETVAL",SqlDbType.Int);
				outParameter1.Direction = ParameterDirection.Output; 
				oCmdSkipClient.Parameters.Add(outParameter1);

				SqlParameter outParameter2 = new SqlParameter("@RETMSG",SqlDbType.VarChar,200);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdSkipClient.Parameters.Add(outParameter2);
				oCmdSkipClient.ExecuteNonQuery();
	
				strOut=(string)oCmdSkipClient.Parameters["@RETMSG"].Value;
				return strOut;
			}
			catch(Exception ex)
			{
				return ex.Message ;
			}
		}
		public bool UnReleaseAccount( string AccountId, ref string RetMsg)
		{
			try
			{
				SqlCommand cmd = new SqlCommand("UnReleaseAccount",this.dataConnection);
				cmd.CommandType=CommandType.StoredProcedure;
				
				cmd.Parameters.Add(new SqlParameter("@clientId",SqlDbType.NVarChar,135));
				SqlParameter param = new SqlParameter("@retValue",SqlDbType.NVarChar,135);
				param.Direction=ParameterDirection.Output;
				cmd.Parameters.Add(param);
				cmd.Parameters["@clientId"].Value = AccountId;
					
				cmd.ExecuteNonQuery();
				RetMsg=cmd.Parameters["@retValue"].Value.ToString();
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError =  ex.Message;
				return false;
			}
		}
        public string EncryptAdhar(string AdharNo)
        {
            try
            {
                string FirstHldAadhar = AdharNo;
                string retString = FirstHldAadhar.Substring(0, 8);
                string lastFour = FirstHldAadhar.Substring(8, 4);
                string NewStr = retString.Replace(retString, "XXXXXXXX");
                string EncAdhar = NewStr + lastFour;
                return EncAdhar;
            }
            catch (Exception ex)
            {
                return ex.Message;
            }
        }
    }
}
