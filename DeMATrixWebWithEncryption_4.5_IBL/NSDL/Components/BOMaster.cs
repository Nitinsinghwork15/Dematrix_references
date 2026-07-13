using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Collections.Specialized; 
using System.Data;
using System.Data.SqlClient;  
using System.IO;


namespace eDPBOS.NSDL  
{ 
	/// <summary>
	/// Summary description for NSDLBOMaster.
	/// </summary>
	/// 
	  

	public class InstAuthCfg
	{
		public const int  INT_NULL = -1 ;
		public string Code ;
		public string Descripotion ;
		public string Inst_SubType;
		public bool FirstAuthRequired ;	
		public double FirstAuthValue ;
		public bool SeconAuthRequired ;
		public double SeconAuthValue ;
		public string ConfiguredBy ;
		public DateTime ConfiguredOn ;
		public DateTime ModifiedOn ;
		public double INST_HIGH_VALUE;
	}
	
//	public class Instruction 
//	{
//		public string  instCode ;
//		public string instText ;
//	}
	public class UserInstructionDetail
	{
		public const int  INT_NULL = -1;
		public string userId ;
		public string InstCode;
		public string Description ;
		public double Value ;
	}
	public class NSDLBusinessDay
	{
		public DateTime BusinessDate;
		public string BodProcessed;
		public string EodProcessed;
		public DateTime ServerDate;
	}

	public class DPInfo
	{
		public string Id ;		
		public string Name ;
		public string Address1;
		public string Address2;
		public string Address3;
		public string Address4;
		public string Address5;
        public string GSTINNo;
		public System.DateTime NSDLBusinessDate;		

	}

	public class BOSBusinessDates
	{
		public  DateTime BusinessDate;
		public  bool BOD_Processed;
		public  bool EOD_Processed;
		public  string Remarks ;
		public  DateTime BOD_ProcessedDateTime;		
		public  int BODEODDiff_InMinutes;
	}

	public class BoClient
	{
		public int ClientId;
		public string BranchCode;
		public int BeneficiaryTypeCode;
		public int BeneficiarySubtypeCode;
		public int BeneficiaryCategoryCode;
		public int OccupationCode;	
		public string BP_ID;
	}
	
	public class Valuation
	{
		public string ISIN;
		public DateTime Value_Date;
		public float Value_Rate;
	}

	public class BusinessPartner 
	{
		public BusinessPartner()
		{		
		}		
		public string  BP_ID ;
		public  int BP_ROLE_CODE;
		public  string  BP_NAME	;
		public  string  ADDRESS1;
		public  string	ADDRESS2;
		public  string ADDRESS3;
		public  string ADDRESS4;
		public  string PIN	;
		public  string  PHONE;
		public  string FAX	;
		public  string CC_ID;
		public  string DP_ID;
		public  string CC_CM_ID;
		public  int BP_CATEGORY_CODE ;
		public  int BP_STATUS_CODE;
	}

	public class NSDLBOMaster : System.ComponentModel.Component
	{
		/// <summary>
		/// Required designer variable.
		/// </summary>
		/// 

		public const int BENEFICIARY_CATEGORY_NOT_APPLICABLE	=  0;
		public const int BENEFICIARY_CATEGORY_HOUSE				=  1;
		public const int BENEFICIARY_CATEGORY_NONHOUSE			=  2;
		public const int BENEFICIARY_CATEGORY_CLRGMEMBER		=  3;
		public const int BENEFICIARY_CATEGORY_CLRGCORPORATION	=  4;
		public const int BENEFICIARY_CATEGORY_INTERMEDIARY		= 91;
		public const int BENEFICIARY_CATEGORY_INTERNALSUSPENSE	= 98;
		public const int BENEFICIARY_CATEGORY_CONTROL			= 99;
		
		public const string BP_ROLE_CM					= "1";
		public const string BP_ROLE_CC					= "2";
		public const string BP_ROLE_DEPOSITORY			= "3";
		public const string BP_ROLE_DP	  			    = "4";
		public const string BP_ROLE_SR					= "5";
		public const string BP_ROLE_C					= "6";
		public const string BP_ROLE_OD					= "7";
		//gets collection of userInstruction details 


		public bool UploadDataInTemporaryTable_KYC(string DTSPackageName ,string FilePath,string TempTableName, ref string ErrorMsg, string UserId)
		{
			try
			{
				//clear the temp table for ay previous records
				  ClearTable(TempTableName);
				
				DTSActions exdts ;
				//Initial Checks
				
				//FilePath=PrepareFile(FilePath.Trim());
				
				exdts = new DTSActions(DTSPackageName,FilePath,TempTableName,this.mConnNSDL.DataSource.ToString(),this.mConnNSDL.Database.ToString(),UserId);
				//pBar.Value=30;
				exdts.fname=FilePath;
				exdts.index=5;
				exdts.packagename = DTSPackageName;					
				exdts.abortstatus=false;
				//if(WriteLog)
				//	sendLog("Initiated DTS package: " +DTSPackageName.Trim());
				exdts.start();

				//File Upload To DTS
				while(exdts.jobstatus.Equals("In Progress"))
				{
					//Thread.Sleep(10);
					//if(pBar.Value < 90 )	
					//pBar.Value = pBar.Value + 5; 
					//Application.DoEvents();
				}
				if(exdts.abortstatus==false && exdts.JobStatus ==  DTSActions.JOBSTATUS.Finished)
				{		
					//if(WriteLog)
					//	sendLog("DTS Processing Completed");
					//pBar.Value = 0;
					return true;				
				}
				else
				{
					
					//if(WriteLog)
					//	sendLog("File processing failed because of invalid file format");
					//DigiManager.WriteToLogFile("In else part of if(exdts.abortstatus==false && exdts.JobStatus ==  DTSActions.JOBSTATUS.Finished)");
					mLastError="DTS Failed. Failed to process the file.Please Check the File Format [" + exdts.LastError + "]";
					return false;
				}
			}
			catch(Exception Ex)
			{
				mLastError=Ex.Message; 
				//DigiManager.WriteToLogFile("Exception : " + Ex.Message + "["+ Ex.StackTrace + "]") ;  
				return false;
			}
		}

		public DataSet GET_Bill_Period_Details(string Bill_Type)
		{
			try
			{

				SqlCommand sqlCmd=new SqlCommand ("PRC_GET_BILLGENERATIONPERIODS",this.NSDLDataConnection);
				sqlCmd.CommandType=CommandType.StoredProcedure;

				sqlCmd.Parameters.Add(new SqlParameter("@BillType",SqlDbType.VarChar,2));

				sqlCmd.Parameters["@BillType"].Value=Bill_Type;
				SqlDataAdapter dtApt=new SqlDataAdapter (sqlCmd);
				DataSet ds=new DataSet ();
				dtApt.Fill(ds);
				ds.Tables[0].TableName="BillPeriodDetails";
				if(ds!=null)
					return ds;
				return null;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return null;
			}
		}

		public string GET_DECRIPTION_FOR_CODE(string Code,string Code_Value)
		{
			try
			{

				SqlCommand sqlCmd=new SqlCommand ("PRC_GET_DECRIPTION_FOR_CODE",this.NSDLDataConnection);
				sqlCmd.CommandType=CommandType.StoredProcedure;

				sqlCmd.Parameters.Add(new SqlParameter("@SEARCHTYPE",SqlDbType.VarChar,50));
				sqlCmd.Parameters.Add(new SqlParameter("@SEARCHITEM",SqlDbType.VarChar,255));

				sqlCmd.Parameters["@SEARCHTYPE"].Value=Code;
				sqlCmd.Parameters["@SEARCHITEM"].Value=Code_Value;

				SqlDataAdapter dtApt=new SqlDataAdapter (sqlCmd);
				DataSet ds=new DataSet ();
				dtApt.Fill(ds);
				string OutpurString=String.Empty;


				foreach(DataRow dr in ds.Tables[0].Rows)
				{
					OutpurString=OutpurString+dr[0].ToString();
				}
				if(ds.Tables[0].Rows.Count==0)
				{
					OutpurString="<RESPONSE> "+
									" <REQUEST TYPE="+'"'+"ALL"+'"'+" ID="+'"'+" "+'"'+">"+
										" <INFO TYPE="+'"'+"ERROR"+'"'+" VALUE ="+'"'+" No Record Found "+'"'+"/>"+
									" </REQUEST> " + 
								" </RESPONSE>";	
				}
				return OutpurString;

			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return null;
			}
		}
		public string LogEmailRequest(string strClientId, string strStatementType, string strStatementParameter)
		{
			try 
			{					
				SqlCommand oCommand = new SqlCommand("PRC_LOGEMAILREQUEST_FROM_WEB",this.mConnNSDL);
				oCommand.CommandType  = CommandType.StoredProcedure;
				
				oCommand.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int));
				oCommand.Parameters["@CLIENT_ID"].Value = strClientId;

				oCommand.Parameters.Add(new SqlParameter("@STATEMENT_TYPE",SqlDbType.Char,3 ));
				oCommand.Parameters["@STATEMENT_TYPE"].Value = strStatementType;

				oCommand.Parameters.Add(new SqlParameter("@STATEMENT_PARAMETER",SqlDbType.VarChar,255 ));
				oCommand.Parameters["@STATEMENT_PARAMETER"].Value = strStatementParameter;

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCommand);				
				DataSet  oDSEmailRequest = new DataSet();				
				oDbAdptr.Fill(oDSEmailRequest);
				
				string sXML="";
				if(oDSEmailRequest.Tables[0].Rows.Count > 0)
				{
					if(oDSEmailRequest.Tables[0].Rows[0][0] != null)
						sXML = oDSEmailRequest.Tables[0].Rows[0][0].ToString();
					else
						sXML = "<RESULT>Unable to log email request.</RESULT>";
				}
				else
					sXML = "<RESULT>Unable to log email request.</RESULT>";
				return sXML;
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message ;
				return "<RESULT>Error while logging email request : " +  ex.Message.Trim()  +  "</RESULT>";
				
			}

		}
        //shweta
        public System.Data.DataSet getCountryDetails(string CountryName, ref int TotalRecords, int CurrentPage, int PageSize, SqlConnection connection)
        {

            if (CountryName == "") { CountryName = "%"; }
            CountryName = CountryName.Replace('?', '_');
            CountryName = CountryName.Replace('*', '%');

            CountryName = CountryName.Replace("'", "");

            try

            {
                eDPBOS.NSDL.NSDLBOMaster sqlcon = new NSDLBOMaster();

                DataSet DSBoCountryDetails = new DataSet();

                SqlConnection nwconnect = connection;
                SqlCommand oCmdCountryDetails = new SqlCommand("SearchCountryISDCodeDetailsByPage", nwconnect);
                oCmdCountryDetails.CommandType = CommandType.StoredProcedure;

                oCmdCountryDetails.Parameters.Add(new SqlParameter("@COUNTRY_NAME", SqlDbType.VarChar));
                // oCmdCountryDetails.Parameters.Add(new SqlParameter("@CountryId", SqlDbType.VarChar));
                oCmdCountryDetails.Parameters.Add(new SqlParameter("@CurrentPage", SqlDbType.Int));
                oCmdCountryDetails.Parameters.Add(new SqlParameter("@PageSize", SqlDbType.Int));
                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdCountryDetails.Parameters.Add(outParameter);

                oCmdCountryDetails.Parameters["@COUNTRY_NAME"].Value = CountryName;
                oCmdCountryDetails.Parameters["@CurrentPage"].Value = CurrentPage;
                oCmdCountryDetails.Parameters["@PageSize"].Value = PageSize;

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdCountryDetails);
                oDbAdptr.Fill(DSBoCountryDetails, "ISD_COUNTRY_CODE_MASTER");
                TotalRecords = System.Int32.Parse(oCmdCountryDetails.Parameters["@TotalRecs"].Value.ToString());
                return DSBoCountryDetails;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return null;
            }
        }
        //end
        public string GetControlDetailForClientModifications(string ClientId)
		{	
			try 
			{					
				SqlCommand oCommand = new SqlCommand("PRC_CLI_GetModifiedDetails",this.mConnNSDL);
				oCommand.CommandType  = CommandType.StoredProcedure;
				
				oCommand.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int));
				
				oCommand.Parameters["@CLIENT_ID"].Value = ClientId;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCommand);				
				DataSet  oDSChangedControls = new DataSet();				
				oDbAdptr.Fill(oDSChangedControls);
				
				string sControls="";
				string sXml="";
				
				sXml += "<CONTROLS>";
				foreach(DataRow dr in oDSChangedControls.Tables[0].Rows)
				{
					sXml +="<CTL>";
					sXml +=dr["UI_CONTROL_NAME"].ToString();
					sXml +="</CTL>";
				}
				sXml += "</CONTROLS>";
				return (sXml);		
			}
			catch (Exception ex)
			{	
				this.mLastError =  ex.Message ;
				return(null);
			}
		}
		public bool UpdateProgarm(string ProgList)
		{
			try
			{

				SqlCommand sqlCmd=new SqlCommand ("PROCESS_PROGRAM_LOCK",this.NSDLDataConnection);
				sqlCmd.CommandType=CommandType.StoredProcedure;

				sqlCmd.Parameters.Add(new SqlParameter("@PROG_NAME",SqlDbType.VarChar,8000));
				sqlCmd.Parameters["@PROG_NAME"].Value=ProgList;

				SqlDataAdapter dtApt=new SqlDataAdapter (sqlCmd);
				DataSet ds=new DataSet ();
				dtApt.Fill(ds);
				return true;

			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return false;
			}
		}
	
		public DataSet getProgramInfo(
			string USER_ID,DateTime FROM_DATE,DateTime TO_DATE,
			string IS_ACTIVE,int CURRENTPAGE,int PAGESIZE  ,ref int TotalRecs)
		{
			try
			{
				SqlCommand sqlCmd=new SqlCommand ("GET_RELEASE_PROGRAM_LOCK",this.NSDLDataConnection);
				sqlCmd.CommandType=CommandType.StoredProcedure;

				sqlCmd.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar));
				sqlCmd.Parameters.Add(new SqlParameter("@FROM_DATE",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@TO_DATE",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@IS_ACTIVE",SqlDbType.VarChar));
				sqlCmd.Parameters.Add(new SqlParameter("@CURRENTPAGE",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@PAGESIZE",SqlDbType.Int));

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter);


				if(USER_ID!="")
					sqlCmd.Parameters["@USER_ID"].Value=USER_ID;
				else
					sqlCmd.Parameters["@USER_ID"].Value=DBNull.Value;

				if(FROM_DATE!=DateTime.MinValue)
					sqlCmd.Parameters["@FROM_DATE"].Value= FROM_DATE.ToString("yyyy-MM-dd");
				else
					sqlCmd.Parameters["@FROM_DATE"].Value= DBNull.Value;

				if(TO_DATE!=DateTime.MinValue)
					sqlCmd.Parameters["@TO_DATE"].Value=TO_DATE.ToString("yyyy-MM-dd");
				else
					sqlCmd.Parameters["@TO_DATE"].Value=DBNull.Value;

				sqlCmd.Parameters["@IS_ACTIVE"].Value=IS_ACTIVE;
				sqlCmd.Parameters["@CURRENTPAGE"].Value=CURRENTPAGE;
				sqlCmd.Parameters["@PAGESIZE"].Value=PAGESIZE;

				SqlDataAdapter dtApt=new SqlDataAdapter (sqlCmd);
				DataSet ds=new DataSet ();
				dtApt.Fill(ds,"Program");
				TotalRecs = System.Int32.Parse(sqlCmd.Parameters["@TOTALRECS"].Value.ToString());
				return ds;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return (null);
			}

		}
	
		public System.Collections.ArrayList GetUserInstructionDetail(string userId,string InstructionCode)
		{

			if(userId=="") { userId="%";}
			if(InstructionCode=="") { InstructionCode="%";}
			if(InstructionCode.ToUpper()=="ALL") { InstructionCode="%";}

			userId=userId.Replace('?','_');
			InstructionCode=InstructionCode.Replace('?','_');

			
			userId=userId.Replace('*','%');
			InstructionCode=InstructionCode.Replace('*','%');	

			

			SqlCommand  oCommand = new SqlCommand();
			oCommand.Connection = this.NSDLDataConnection ;			
			System.Data.SqlClient.SqlDataReader   oReader = null;
			try 
			{
				oCommand.CommandText = "SELECT A.USER_ID, B.*,A.VALUE FROM USER_INST_AUTH_VALUE A ,INST_CODE_MST B "
					+"WHERE A.INST_CODE = B.INST_CODE "
					+"AND B.INST_CODE like '"+InstructionCode+ "'"
					+"AND A.user_id like   '"+userId+"'";						
				oReader = oCommand.ExecuteReader();
				System.Collections.ArrayList   UserInstructionDetails 
					= new ArrayList(); 
				UserInstructionDetail oDetail = null ; 
				while(oReader.Read())
				{				
				
					oDetail = new UserInstructionDetail() ;					
					oDetail.userId = oReader["USER_ID"].ToString()  ;
					oDetail.Description = oReader["DESCRIPTION"].ToString() ;
					oDetail.InstCode  = oReader["INST_CODE"].ToString() ;										
					if(oReader["VALUE"] != System.DBNull.Value)
						oDetail.Value = System.Double.Parse(oReader["VALUE"].ToString()) ;
					UserInstructionDetails.Add(oDetail);
				}			
				oReader.Close();
				oCommand.Dispose(); 
				return (UserInstructionDetails);
			}
			catch(Exception ex)
			{
				oReader.Close();
				oCommand.Dispose(); 
				this.mLastError = ex.Message ;
				return (null);
			}

		}

		// get nsdl instruction 
		//		public System.coll.ArrayList GetInstructions()
		//		{
		//			System.Collections.ArrayList  Instructions = new ArrayList();   
		//			Instruction oIns = new Instruction(); 
		//			SqlCommand   oCommand = new SqlCommand();  
		//			try
		//			{
		//
		//
		//			}
		//			catch (Exception ex)
		//			{
		//			this.mLastError = ex.Message ; 	
		//			}
		//
		//
		//
		//		}

		public string getDematSecondAuthType()
		{
			try
			{
				string result="";
				string str="";
				str="SELECT isnull(VALUE,'NO') FROM KEY_VALUE WHERE [KEY]='DEMAT_SECOND_AUTH_TYPE'";
				System.Data.SqlClient.SqlCommand  oComm 
					= new SqlCommand();
				oComm.Connection = this.mConnNSDL ;	
				oComm.CommandText=str;

				DataSet ds=new DataSet ();
				SqlDataAdapter dtApt=new SqlDataAdapter (oComm) ;
				dtApt.Fill(ds);

				foreach(DataRow dr in ds.Tables[0].Rows)
				{
					result=dr[0].ToString().Trim();
				}
				if(result!=null)
					return result;
				else
					return null;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return null;
			}
		}

		// gets collection of object InstAuthCfg
		public bool UpdateInstructionsConfig(System.Collections.ArrayList instructionList)
		{
			System.Data.SqlClient.SqlCommand  oComm 
				= new SqlCommand();
			try
			{
				oComm.Connection = this.mConnNSDL ;						
				
				foreach(InstAuthCfg oInstConfig in instructionList)
				{
					System.Data.SqlClient.SqlParameter oParam ;					
					
					//INST_CODE				varchar
					oParam = new System.Data.SqlClient.SqlParameter();				
					oParam.SqlDbType = System.Data.SqlDbType.VarChar;
					oParam.Size = 50;
					oParam.Value = oInstConfig.Descripotion;				
					oParam.ParameterName = "@Description";
					oComm.Parameters.Add(oParam); 

					//FIRST_AUTH_REQUIRED	char				
					oParam = new System.Data.SqlClient.SqlParameter();				
					oParam.SqlDbType = System.Data.SqlDbType.Char;
					oParam.Size = 1;
					if (oInstConfig.FirstAuthRequired)
						oParam.Value = "Y";				
					else 
						oParam.Value = "N";	
					oParam.ParameterName = "@FIRST_AUTH_REQUIRED";
					oComm.Parameters.Add(oParam); 
				
					
					//FIRST_AUTH_VALUE		numeric				
					oParam = new System.Data.SqlClient.SqlParameter();				
					oParam.SqlDbType = System.Data.SqlDbType.Float;
					oParam.Size = 13;
					if(oInstConfig.FirstAuthValue == InstAuthCfg.INT_NULL )
						oParam.Value = System.DBNull.Value ;
					else 
						oParam.Value = oInstConfig.FirstAuthValue ;				
					oParam.ParameterName = "@FIRST_AUTH_VALUE";
					oComm.Parameters.Add(oParam); 

					//SECOND_AUTH_REQUIRED	char				
					oParam = new System.Data.SqlClient.SqlParameter();				
					oParam.SqlDbType = System.Data.SqlDbType.Char;
					oParam.Size = 1;
					if (oInstConfig.SeconAuthRequired)
						oParam.Value = "Y";				
					else 
						oParam.Value = "N";	
					oParam.ParameterName = "@SECOND_AUTH_REQUIRED";
					oComm.Parameters.Add(oParam); 

					//SECOND_AUTH_VALUE	numeric				
					oParam = new System.Data.SqlClient.SqlParameter();				
					oParam.SqlDbType = System.Data.SqlDbType.Float  ;
					oParam.Size = 13;
					if(oInstConfig.SeconAuthValue == InstAuthCfg.INT_NULL )
						oParam.Value = System.DBNull.Value ;
					else 
						oParam.Value = oInstConfig.SeconAuthValue;									
					oParam.ParameterName = "@SECOND_AUTH_VALUE";
					oComm.Parameters.Add(oParam); 

					//CFG_BY					varchar
				
					//					oParam = new System.Data.SqlClient.SqlParameter();				
					//					oParam.SqlDbType = System.Data.SqlDbType.VarChar ;
					//					oParam.Size = 8;
					//					oParam.Value = oInstConfig.ConfiguredBy ;				
					//					oParam.ParameterName = "@CFG_BY";
					//					oComm.Parameters.Add(oParam); 
				
					//CFG_ON					datetime
				
					oParam = new System.Data.SqlClient.SqlParameter();				
					oParam.SqlDbType = System.Data.SqlDbType.DateTime ;				
					oParam.Value = DateTime.Now ;				
					oParam.ParameterName = "@CFG_ON";
					oComm.Parameters.Add(oParam); 

					//LAST_MODIFIED_ON		datetime
				
					oParam = new System.Data.SqlClient.SqlParameter();				
					oParam.SqlDbType = System.Data.SqlDbType.DateTime ;				
					oParam.Value = DateTime.Now ;				
					oParam.ParameterName = "@LAST_MODIFIED_ON";
					oComm.Parameters.Add(oParam); 

					//INST_HIGH_VALUE		numeric				
					oParam = new System.Data.SqlClient.SqlParameter();				
					oParam.SqlDbType = System.Data.SqlDbType.Float;
					oParam.Size = 9;
					if(oInstConfig.INST_HIGH_VALUE == InstAuthCfg.INT_NULL )
						oParam.Value = System.DBNull.Value ;
					else 
						oParam.Value = oInstConfig.INST_HIGH_VALUE ;				
					oParam.ParameterName = "@INST_HIGH_VALUE";
					oComm.Parameters.Add(oParam); 


					//SELECT * FROM INST_AUTH_VALUE_CFG
					string strQuery = "UPDATE INST_AUTH_VALUE_CFG_HIST SET"
						+" CFG_TO = GETDATE() "
						+ "WHERE [Description] = @Description AND CFG_TO IS NULL; ";

					strQuery += "INSERT INTO INST_AUTH_VALUE_CFG_HIST (INST_CODE, FIRST_AUTH_REQUIRED, "
						+ "FIRST_AUTH_VALUE, SECOND_AUTH_REQUIRED, SECOND_AUTH_VALUE, CFG_BY, CFG_ON, "
						+ "LAST_MODIFIED_ON, [Description], Inst_SubType, INST_HIGH_VALUE, CFG_TO) "
						+ "(SELECT INST_CODE, FIRST_AUTH_REQUIRED, FIRST_AUTH_VALUE, SECOND_AUTH_REQUIRED, "
						+ "SECOND_AUTH_VALUE, CFG_BY, CFG_ON, LAST_MODIFIED_ON, [Description], Inst_SubType, "
						+ "INST_HIGH_VALUE, NULL FROM INST_AUTH_VALUE_CFG "
						+ "WHERE [Description] = @Description); ";

					strQuery +=  "UPDATE INST_AUTH_VALUE_CFG SET "
						+" FIRST_AUTH_REQUIRED = @FIRST_AUTH_REQUIRED, "
						+" FIRST_AUTH_VALUE = @FIRST_AUTH_VALUE ,"
						+" SECOND_AUTH_REQUIRED = @SECOND_AUTH_REQUIRED ,"
						+" SECOND_AUTH_VALUE =  @SECOND_AUTH_VALUE ,"						
						+" CFG_ON = @CFG_ON ,"
						+" INST_HIGH_VALUE = @INST_HIGH_VALUE ,"
						+" LAST_MODIFIED_ON = @LAST_MODIFIED_ON WHERE Description = @Description" ;			

					oComm.CommandText  = strQuery; 
					oComm.ExecuteNonQuery(); 
					oComm.Dispose(); 
					oComm.Parameters.Clear();  
				}
				
				return(true);

			}
			catch (Exception ex)
			{
				oComm.Dispose(); 
				this.mLastError = ex.Message ;
				return(false);
			}



		}
		
		// working  om pushpi 23/08/2003 
		public System.Data.DataView  GetBeneficiaryStatusDesc()
		{		
			System.Data.DataTable oDTBeneficiaryStatus
				= new System.Data.DataTable();           			
			string query ;
			try
			{		
				query = "SELECT BENEFICIARY_STATUS_CODE , DESCRIPTION  FROM BENEFICIARY_STATUS_MASTER"; 				
				System.Data.SqlClient.SqlDataAdapter oDAStatus = 
					new System.Data.SqlClient.SqlDataAdapter(query ,this.mConnNSDL ) ;
				oDAStatus.Fill(oDTBeneficiaryStatus);
				System.Data.DataView oDVBeneficiaryStatus =
					new System.Data.DataView(oDTBeneficiaryStatus);
				return (oDVBeneficiaryStatus);
			}
			catch(Exception ex)
			{ 
				this.mLastError = ex.Message ;
				return(null);
			}
		}
		
		public DataSet GetClientServices(string CLIENT_ID,string SERVICE_TYPE,DateTime START_DATE,
			DateTime TOSTART_DATE,int STATUS,int CurrentPage,int PageSize,ref int TotalRecs)
		{
			try
			{
				SqlCommand oCmd=new SqlCommand ("PRC_GET_CLEINT_SERVICE");
				oCmd.Connection=this.mConnNSDL;
				oCmd.CommandType=CommandType.StoredProcedure;

				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@SERVICE_TYPE",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@START_DATE",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@TOSTART_DATE",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@STATUS",SqlDbType.SmallInt));
				oCmd.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);

					
				if(CLIENT_ID.Trim()!="")
					oCmd.Parameters["@CLIENT_ID"].Value = CLIENT_ID;
				else
					oCmd.Parameters["@CLIENT_ID"].Value = DBNull.Value;

				if(SERVICE_TYPE.Trim()!="")
					oCmd.Parameters["@SERVICE_TYPE"].Value = SERVICE_TYPE;
				else
					oCmd.Parameters["@SERVICE_TYPE"].Value = DBNull.Value;

				if(START_DATE!=DateTime.MinValue)
					oCmd.Parameters["@START_DATE"].Value = START_DATE;
				else
					oCmd.Parameters["@START_DATE"].Value = DBNull.Value;

				if(TOSTART_DATE!=DateTime.MinValue)
					oCmd.Parameters["@TOSTART_DATE"].Value = TOSTART_DATE;
				else
					oCmd.Parameters["@TOSTART_DATE"].Value = DBNull.Value;

				if(STATUS!=0)
					oCmd.Parameters["@STATUS"].Value =STATUS;
				else
					oCmd.Parameters["@STATUS"].Value = DBNull.Value;

				oCmd.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmd.Parameters["@PageSize"].Value = PageSize;

				DataSet ds=new DataSet ();
				SqlDataAdapter dtAPT=new SqlDataAdapter(oCmd);
				dtAPT.Fill(ds);

				TotalRecs = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString());
				if(ds.Tables[0].Rows.Count==0)
					return null;
				else
					return ds;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return null;
			}

		}

		public bool ProcessClientServices(string csvValues ,string CLIENT_ID,string SERVICE_TYPE,
			DateTime START_DATE,DateTime END_DATE ,string USER_ID,string OP_ID ,
			string REGISTRATION_NO,string REMARKS,string NUSER_ID,
			ref string RETVAL )
		{
		
			try
			{
				System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );

				SqlCommand oCmd=new SqlCommand ("PRC_CLEINT_SERVICE");
				oCmd.Connection=this.mConnNSDL;
				oCmd.CommandType=CommandType.StoredProcedure;

				oCmd.Parameters.Add(new SqlParameter("@csvRECORD_ID",SqlDbType.VarChar,800 ));
				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.VarChar,8));
				oCmd.Parameters.Add(new SqlParameter("@SERVICE_TYPE",SqlDbType.VarChar,4));
				oCmd.Parameters.Add(new SqlParameter("@START_DATE",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@END_DATE",SqlDbType.DateTime));
				
				oCmd.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));
				oCmd.Parameters.Add(new SqlParameter("@OP_ID",SqlDbType.VarChar,1));

				oCmd.Parameters.Add(new SqlParameter("@REGISTRATION_NO",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar,100));
				oCmd.Parameters.Add(new SqlParameter("@NUSER_ID",SqlDbType.VarChar,50));
				
				
				SqlParameter outParameter = new SqlParameter("@RETVAL",SqlDbType.VarChar,50);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);

				if(REGISTRATION_NO!="")
					oCmd.Parameters["@REGISTRATION_NO"].Value = Int64.Parse(REGISTRATION_NO);
				else
					oCmd.Parameters["@REGISTRATION_NO"].Value = DBNull.Value;

				if(REMARKS!="")
					oCmd.Parameters["@REMARKS"].Value = REMARKS;
				else
					oCmd.Parameters["@REMARKS"].Value = DBNull.Value;

				if(NUSER_ID!="")
					oCmd.Parameters["@NUSER_ID"].Value = NUSER_ID;
				else
					oCmd.Parameters["@NUSER_ID"].Value = DBNull.Value;


				if(csvValues!="")
					oCmd.Parameters["@csvRECORD_ID"].Value = csvValues;
				else
					oCmd.Parameters["@csvRECORD_ID"].Value = DBNull.Value;

				if(CLIENT_ID.Trim()!="")
					oCmd.Parameters["@CLIENT_ID"].Value = CLIENT_ID;
				else
					oCmd.Parameters["@CLIENT_ID"].Value = DBNull.Value;

				if(SERVICE_TYPE.Trim()!="")
					oCmd.Parameters["@SERVICE_TYPE"].Value = SERVICE_TYPE;
				else
					oCmd.Parameters["@SERVICE_TYPE"].Value = DBNull.Value;

				if(START_DATE!=DateTime.MinValue)
					oCmd.Parameters["@START_DATE"].Value = START_DATE.ToString("yyyy/MM/dd",format);
				else
					oCmd.Parameters["@START_DATE"].Value = DBNull.Value;

				if(END_DATE!=DateTime.MinValue)
					oCmd.Parameters["@END_DATE"].Value = END_DATE.ToString("yyyy/MM/dd",format);
				else
					oCmd.Parameters["@END_DATE"].Value = DBNull.Value;


				if(USER_ID.Trim()!="")
					oCmd.Parameters["@USER_ID"].Value = USER_ID;
				else
					oCmd.Parameters["@USER_ID"].Value = DBNull.Value;

				if(OP_ID.Trim()!="")
					oCmd.Parameters["@OP_ID"].Value = OP_ID;
				else
					oCmd.Parameters["@OP_ID"].Value = DBNull.Value;

				DataSet ds =new DataSet ();
				SqlDataAdapter dtAPT=new SqlDataAdapter (oCmd);
				dtAPT.Fill(ds);
				RETVAL=oCmd.Parameters["@RETVAL"].Value.ToString().Trim();
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return false;
			}
		}

		public DataSet GetServiceType()
		{
			try
			{
				SqlCommand sqlCmd=new SqlCommand ("Select * from SERVICE_MASTER",this.mConnNSDL);
				sqlCmd.CommandType=CommandType.Text;

				DataSet ds=new DataSet ();
				SqlDataAdapter dtAPT=new SqlDataAdapter (sqlCmd);
				dtAPT.Fill(ds);

				if(ds.Tables[0].Rows.Count==0)
					return null;
				return ds;
			}
			catch(Exception ex )
			{
				this.mLastError = ex.Message ;
				return null ;
			}
		}

		public System.Data.DataView  GetInstBOTransactionStatus()
		{
			
			System.Data.DataTable oDTBOSTransStatus 
				= new System.Data.DataTable();           			
			string query  ;
			try
			{		
				query = "SELECT STATUS_CODE,DESCRIPTION FROM TRANSACTION_STATUS WHERE TRANSACTION_TYPE =0 AND STATUS_CODE NOT IN (1000,1009,1010)"; 
				
				System.Data.SqlClient.SqlDataAdapter oDAOSTransStatus = 
					new System.Data.SqlClient.SqlDataAdapter(query ,this.mConnNSDL ) ;
				oDAOSTransStatus.Fill(oDTBOSTransStatus);
				System.Data.DataView oDVOSTransStatus =
					new System.Data.DataView(oDTBOSTransStatus);
				return (oDVOSTransStatus);
			}
			catch(Exception ex)
			{ 
				this.mLastError = ex.Message ;
				return(null);
			}
		}
		//start 
		public System.Data.DataSet getClientBranchDetails
			(string FromClientId,string ToClientId,
			string FromBranch, string ToBranch,
			int CurrentPage,int PageSize,ref int totalRecords)
		
		{
			
			try
			{
				

				FromBranch = FromBranch.Replace("*","%");
				FromBranch = FromBranch.Replace("?","_");
				FromBranch = FromBranch.Replace("'","");

				ToBranch = ToBranch.Replace("*","%");
				ToBranch = ToBranch.Replace("?","_");
				ToBranch = ToBranch.Replace("'","");
				
									
				DataSet DSBranchCodeUpdate = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmd = new SqlCommand("getBranchClientDetails",nwconnect);
				oCmd.CommandType =CommandType.StoredProcedure;

				oCmd.Parameters.Add(new SqlParameter("@FromClient",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@ToClient",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@FromBranch",SqlDbType.VarChar,6));
				oCmd.Parameters.Add(new SqlParameter("@ToBranch",SqlDbType.VarChar,6));
				
				oCmd.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);
				
				if(FromClientId.ToUpper() =="ALL")
					oCmd.Parameters["@FromClient"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@FromClient"].Value = System.Int32.Parse(FromClientId.ToString());
				
				if(ToClientId.ToUpper() =="ALL")
					oCmd.Parameters["@ToClient"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@ToClient"].Value = System.Int32.Parse(ToClientId.ToString());

				if(FromBranch.ToUpper() =="ALL")
					oCmd.Parameters["@FromBranch"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@FromBranch"].Value = FromBranch.ToString();
				
				if(ToBranch.ToUpper() =="ALL")
					oCmd.Parameters["@ToBranch"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@ToBranch"].Value = ToBranch.ToString();

				oCmd.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmd.Parameters["@PageSize"].Value = PageSize;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(DSBranchCodeUpdate,"CLIENT_DETAILS");
				
				totalRecords = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString());				
				
				return DSBranchCodeUpdate;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		// end function
		//added by : Jigz
		public System.Data.DataView  GetInstBOTransactionStatus(string xyz)
		{
			
			System.Data.DataTable oDTBOSTransStatus 
				= new System.Data.DataTable();           			
			string query  ;
			try
			{		
				query = "SELECT STATUS_CODE,DESCRIPTION FROM TRANSACTION_STATUS WHERE TRANSACTION_TYPE =0 AND STATUS_CODE IN (1001,1002,1006,1007,1008,1011)"; 
				
				System.Data.SqlClient.SqlDataAdapter oDAOSTransStatus = 
					new System.Data.SqlClient.SqlDataAdapter(query ,this.mConnNSDL ) ;
				oDAOSTransStatus.Fill(oDTBOSTransStatus);
				System.Data.DataView oDVOSTransStatus =
					new System.Data.DataView(oDTBOSTransStatus);
				return (oDVOSTransStatus);
			}
			catch(Exception ex)
			{ 
				this.mLastError = ex.Message ;
				return(null);
			}
		}
		//end
		public bool IsValidIsin(string Isin)
		{
			int count;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{				
				oComm.CommandText = "SELECT COUNT(1) FROM ISIN_MASTER WHERE ISIN = '" + Isin +"'";  
				oComm.Connection = this.mConnNSDL ;	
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

		public System.Data.DataView  GetInstDPMTransactionStatus(string sInstCode)
		{
			System.Data.DataTable oDTBOSTransStatus = new System.Data.DataTable();           			
			string query="";
			try
			{		
				query = "SELECT STATUS_CODE,DESCRIPTION " + 
					" FROM TRANSACTION_STATUS S, TRANS_TYPE_MASTER M " +
					" WHERE S.TRANSACTION_TYPE = M.TRANSACTION_TYPE " + 
					" AND M.INST_CODE = '" + sInstCode + "'";   
				System.Data.SqlClient.SqlDataAdapter oDAOSTransStatus = 
					new System.Data.SqlClient.SqlDataAdapter(query ,this.mConnNSDL ) ;
				oDAOSTransStatus.Fill(oDTBOSTransStatus);
				System.Data.DataView oDVOSTransStatus =
					new System.Data.DataView(oDTBOSTransStatus);
				return (oDVOSTransStatus);
			}
			catch(Exception ex)
			{ 
				this.mLastError = ex.Message ;
				return(null);
			}
		}
		public DataSet GetTransactions(int ClientId,string Isin,DateTime HoldingDate,DateTime FromDate,
			DateTime ToDate,string UserId)
		{
			try
			{
				SqlConnection sqlCon;
				sqlCon = new SqlConnection();
				DataSet ds_Hold = new DataSet();
				SqlDataAdapter DtAdap;
				SqlCommand sqlCmd = new SqlCommand("RPT_TRN_StatementTransactionSC",this.mConnNSDL);
				sqlCmd.CommandText = "RPT_TRN_StatementTransactionSC";
				sqlCmd.CommandType=CommandType.StoredProcedure;
				sqlCmd = Util.SetTimeOut(sqlCmd);	

				sqlCmd.Parameters.Add(new SqlParameter("@Branch",SqlDbType.VarChar));
				sqlCmd.Parameters["@Branch"].Value="ALL";//this.Branch.ToString();
				sqlCmd.Parameters.Add(new SqlParameter("@FromClientID",SqlDbType.Int));
				sqlCmd.Parameters["@FromClientID"].Value=ClientId;
				sqlCmd.Parameters.Add(new SqlParameter("@ToClientID",SqlDbType.Int));
				sqlCmd.Parameters["@ToClientID"].Value= ClientId;
				sqlCmd.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.VarChar));
				sqlCmd.Parameters["@FromDate"].Value= FromDate.ToString("yyyy-MM-dd");
				sqlCmd.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.VarChar));
				sqlCmd.Parameters["@ToDate"].Value=ToDate.ToString("yyyy-MM-dd");
				sqlCmd.Parameters.Add(new SqlParameter("@Scheme",SqlDbType.VarChar));
				sqlCmd.Parameters["@Scheme"].Value= "all";//this.Scheme;
				sqlCmd.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar));
				sqlCmd.Parameters["@ISIN"].Value= Isin;
				sqlCmd.Parameters.Add(new SqlParameter("@GroupClient",SqlDbType.Char));
				sqlCmd.Parameters["@GroupClient"].Value= "A";//this.GroupClient;
				sqlCmd.Parameters.Add(new SqlParameter("@GroupID",SqlDbType.Int));
				sqlCmd.Parameters["@GroupID"].Value= -1;//this.GroupId;
				sqlCmd.Parameters.Add(new SqlParameter("@HoldDate",SqlDbType.VarChar));
				sqlCmd.Parameters["@HoldDate"].Value=HoldingDate.ToString("yyyy-MM-dd");
				sqlCmd.Parameters.Add(new SqlParameter("@ChkFrequency",SqlDbType.VarChar));
				sqlCmd.Parameters["@ChkFrequency"].Value="N";//this.ChkFrequency;
				sqlCmd.Parameters.Add(new SqlParameter("@Print_TransHold",SqlDbType.VarChar));
				sqlCmd.Parameters["@Print_TransHold"].Value= "OT";//this.ReportType;
				sqlCmd.Parameters.Add(new SqlParameter("@PrintNoDataClients",SqlDbType.Char));
				sqlCmd.Parameters["@PrintNoDataClients"].Value= "all";//this.PrintNoData;
				sqlCmd.Parameters.Add(new SqlParameter("@SortOrder",SqlDbType.VarChar));
				sqlCmd.Parameters["@SortOrder"].Value= "N";//this.SortOrder;
				sqlCmd.Parameters.Add(new SqlParameter("@User",SqlDbType.VarChar));
				sqlCmd.Parameters["@User"].Value= UserId;
				ds_Hold = new DataSet();
				DtAdap = new SqlDataAdapter(sqlCmd);
				DtAdap.Fill(ds_Hold,"Trans");
				return ds_Hold;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
				
		}

		public DataSet GetTransactions(int ClientId,string Isin,DateTime HoldingDate,DateTime FromDate,
			DateTime ToDate,string UserId,string SetNo,int MarketType)
		{
			try
			{
				AccountManager oAccount = new AccountManager();
				oAccount.dataConnectionNSDL = mConnNSDL;
				bool IsCM = oAccount.IsClientCM(ClientId.ToString());

				SqlConnection sqlCon;
				sqlCon = new SqlConnection();
				DataSet ds_Hold = new DataSet();
				SqlDataAdapter DtAdap;
				SqlCommand sqlCmd = new SqlCommand("RPT_TRN_StatementTransactionSC",this.mConnNSDL);
				sqlCmd.CommandText = "RPT_TRN_StatementTransactionSC";
				sqlCmd.CommandType=CommandType.StoredProcedure;
				sqlCmd.Parameters.Add(new SqlParameter("@Branch",SqlDbType.VarChar));
				sqlCmd.Parameters["@Branch"].Value="ALL";//this.Branch.ToString();
				sqlCmd.Parameters.Add(new SqlParameter("@FromClientID",SqlDbType.Int));
				sqlCmd.Parameters["@FromClientID"].Value=ClientId;
				sqlCmd.Parameters.Add(new SqlParameter("@ToClientID",SqlDbType.Int));
				sqlCmd.Parameters["@ToClientID"].Value= ClientId;
				sqlCmd.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.VarChar));
				sqlCmd.Parameters["@FromDate"].Value= FromDate.ToString("yyyy-MM-dd");
				sqlCmd.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.VarChar));
				sqlCmd.Parameters["@ToDate"].Value=ToDate.ToString("yyyy-MM-dd");
				sqlCmd.Parameters.Add(new SqlParameter("@Scheme",SqlDbType.VarChar));
				sqlCmd.Parameters["@Scheme"].Value= "all";//this.Scheme;
				sqlCmd.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar));
				sqlCmd.Parameters["@ISIN"].Value= Isin;
				sqlCmd.Parameters.Add(new SqlParameter("@GroupClient",SqlDbType.Char));
				sqlCmd.Parameters["@GroupClient"].Value= "A";//this.GroupClient;
				sqlCmd.Parameters.Add(new SqlParameter("@GroupID",SqlDbType.Int));
				sqlCmd.Parameters["@GroupID"].Value= -1;//this.GroupId;
				sqlCmd.Parameters.Add(new SqlParameter("@HoldDate",SqlDbType.VarChar));
				sqlCmd.Parameters["@HoldDate"].Value=HoldingDate.ToString("yyyy-MM-dd");
				sqlCmd.Parameters.Add(new SqlParameter("@ChkFrequency",SqlDbType.VarChar));
				sqlCmd.Parameters["@ChkFrequency"].Value="N";//this.ChkFrequency;
				sqlCmd.Parameters.Add(new SqlParameter("@Print_TransHold",SqlDbType.VarChar));
				sqlCmd.Parameters["@Print_TransHold"].Value= "OT";//this.ReportType;
				sqlCmd.Parameters.Add(new SqlParameter("@PrintNoDataClients",SqlDbType.Char));
				sqlCmd.Parameters["@PrintNoDataClients"].Value= "all";//this.PrintNoData;
				sqlCmd.Parameters.Add(new SqlParameter("@SortOrder",SqlDbType.VarChar));
				sqlCmd.Parameters["@SortOrder"].Value= "N";//this.SortOrder;
				sqlCmd.Parameters.Add(new SqlParameter("@User",SqlDbType.VarChar));
				sqlCmd.Parameters["@User"].Value= UserId;

				sqlCmd.Parameters.Add(new SqlParameter("@CLIENT_TYPE",SqlDbType.VarChar,2));
				sqlCmd.Parameters.Add(new SqlParameter("@SETTLEMENT_NO",SqlDbType.VarChar,7));
				sqlCmd.Parameters.Add(new SqlParameter("@Market_Type",SqlDbType.Int));
				if(IsCM)
				{
					sqlCmd.Parameters["@CLIENT_TYPE"].Value= "CM";
					sqlCmd.Parameters["@SETTLEMENT_NO"].Value= SetNo;
					sqlCmd.Parameters["@Market_Type"].Value= MarketType;
				}
				else
					sqlCmd.Parameters["@CLIENT_TYPE"].Value= "SC";

				ds_Hold = new DataSet();
				DtAdap = new SqlDataAdapter(sqlCmd);
				DtAdap.Fill(ds_Hold,"Trans");
				return ds_Hold;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
				
		}

		public DataSet getClient_PledgeDetails(int ClientId,string Isin)
		{
			try
			{
				SqlConnection sqlCon;
				sqlCon = new SqlConnection();
				DataSet ds_Pledge = new DataSet();
				SqlDataAdapter DtAdap;
				SqlCommand sqlCmd = new SqlCommand("getClient_PledgeDetails",this.mConnNSDL);
				sqlCmd.CommandType = CommandType.StoredProcedure;
				sqlCmd.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@Isin",SqlDbType.VarChar,12));
				sqlCmd.Parameters["@ClientId"].Value = ClientId;
				if(Isin.Length != 0)
					sqlCmd.Parameters["@Isin"].Value = Isin;
				else
					sqlCmd.Parameters["@Isin"].Value = System.DBNull.Value;
				ds_Pledge = new DataSet();
				DtAdap = new SqlDataAdapter(sqlCmd);
				DtAdap.Fill(ds_Pledge,"Pledge");
				return ds_Pledge;
			}
			catch(Exception ex)
			{
				this.mLastError=ex.Message;
				return null;
			}
		}
		public DataSet getPledgeAcceptanceDetails(int ClientId,string Isin)
		{
			try
			{
				SqlConnection sqlCon;
				sqlCon = new SqlConnection();
				DataSet ds_Pledge = new DataSet();
				SqlDataAdapter DtAdap;
				SqlCommand sqlCmd = new SqlCommand("getPledgeAcceptanceDetails",this.mConnNSDL);
				sqlCmd.CommandType = CommandType.StoredProcedure;
				sqlCmd.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@Isin",SqlDbType.VarChar,12));
				sqlCmd.Parameters["@ClientId"].Value = ClientId;
				if(Isin.Length != 0)
					sqlCmd.Parameters["@Isin"].Value = Isin;
				else
					sqlCmd.Parameters["@Isin"].Value = System.DBNull.Value;
				ds_Pledge = new DataSet();
				DtAdap = new SqlDataAdapter(sqlCmd);
				DtAdap.Fill(ds_Pledge,"Pledge");
				return ds_Pledge;
			}
			catch(Exception ex)
			{
				this.mLastError=ex.Message;
				return null;
			}
		}


		public DataTable GetClient_Holding(int ClientId,
			string Isin,DateTime HoldingDate,string UserId,int Mark_type,string Settlment_No)
		{ 
			try 
			{
				
				AccountManager oAccount = new AccountManager();
				oAccount.dataConnectionNSDL = mConnNSDL;
				bool IsCM = oAccount.IsClientCM(ClientId.ToString());	

				SqlConnection sqlCon;
				sqlCon = new SqlConnection();
				DataTable  dt_Hold = new DataTable();
				SqlDataAdapter DtAdap;
				SqlCommand sqlCmd = new SqlCommand("RPT_TRN_StatementHolding",this.mConnNSDL);
				sqlCmd.CommandType=CommandType.StoredProcedure;
				sqlCmd.Parameters.Add(new SqlParameter("@ClientType",SqlDbType.Char));
				sqlCmd.Parameters["@ClientType"].Value= IsCM ? "CM":"SC";
				sqlCmd.Parameters.Add(new SqlParameter("@Branch",SqlDbType.VarChar));
				sqlCmd.Parameters["@Branch"].Value="ALL";//this.Branch;
				sqlCmd.Parameters.Add(new SqlParameter("@HoldDate",SqlDbType.VarChar));
				sqlCmd.Parameters["@HoldDate"].Value= HoldingDate.ToString("yyyy-MM-dd");
				sqlCmd.Parameters.Add(new SqlParameter("@FClient",SqlDbType.Int));
				sqlCmd.Parameters["@FClient"].Value=ClientId;//10000004;
				sqlCmd.Parameters.Add(new SqlParameter("@TClient",SqlDbType.Int));
				sqlCmd.Parameters["@TClient"].Value= ClientId;//10000004;
				
				sqlCmd.Parameters.Add(new SqlParameter("@SETTLEMENT_NO",SqlDbType.VarChar,7));
				sqlCmd.Parameters["@SETTLEMENT_NO"].Value= Settlment_No;
				
				sqlCmd.Parameters.Add(new SqlParameter("@Market_Type",SqlDbType.Int));
				sqlCmd.Parameters["@Market_Type"].Value=Mark_type;

				sqlCmd.Parameters.Add(new SqlParameter("@Isin",SqlDbType.VarChar,12));
				if(Isin.Length != 0)
					sqlCmd.Parameters["@Isin"].Value= Isin;
				else
					sqlCmd.Parameters["@Isin"].Value= "ALL";
				

				sqlCmd.Parameters.Add(new SqlParameter("@GroupClient",SqlDbType.Char));
				sqlCmd.Parameters["@GroupClient"].Value= "A";//this.GroupClient;
				sqlCmd.Parameters.Add(new SqlParameter("@GroupID",SqlDbType.Int));
				sqlCmd.Parameters["@GroupID"].Value= -1;//this.GroupId;
				sqlCmd.Parameters.Add(new SqlParameter("@Scheme",SqlDbType.VarChar));
				sqlCmd.Parameters["@Scheme"].Value= "all";//this.Scheme;
				sqlCmd.Parameters.Add(new SqlParameter("@SortOrder",SqlDbType.VarChar));
				sqlCmd.Parameters["@SortOrder"].Value= "N";//this.SortOrder;
				sqlCmd.Parameters.Add(new SqlParameter("@UserID",SqlDbType.VarChar));
				sqlCmd.Parameters["@UserID"].Value= UserId;
				dt_Hold = new DataTable();
				DtAdap = new SqlDataAdapter(sqlCmd);
				DtAdap.Fill(dt_Hold);
				return dt_Hold;
			}
			catch(Exception ex)
			{
				mLastError =  ex.Message;
				//mLastError = ex.StackTrace.ToString();  
				//throw ex;
				return null;
			}
		}

		public string GenrateXml_Client_Holding(DataTable dtHolding)
		{ 
			try
			{
				AccountManager oAccount = new AccountManager();
				oAccount.dataConnectionNSDL = mConnNSDL;
				bool IsCM = oAccount.IsClientCM(dtHolding.Rows[0]["CLIENT_ID"].ToString());

				string PrevClientId = dtHolding.Rows[0]["CLIENT_ID"].ToString();
				string PrevIsin = dtHolding.Rows[0]["ISIN"].ToString();
				string xml ="<Holdings><CLIENT_HOLDING><CLIENT ID='"+PrevClientId+"'>";
				xml+="<CLIENT_NAME>"+dtHolding.Rows[0]["FIRST_HOLDER_NAME"]+"</CLIENT_NAME>";
				xml+="<ISIN code='"+	dtHolding.Rows[0]["ISIN"]+"'>";
				xml+="<ISIN_SHORT_NAME>"+dtHolding.Rows[0]["ISIN_SHORT_NAME"]+"</ISIN_SHORT_NAME>";
				//xml+="<COMPANY_NAME>"+dtHolding.Rows[0]["COMPANY_NAME"]+"</COMPANY_NAME>";						
				xml+="<COMPANY_NAME>"+dtHolding.Rows[0]["COMPANY_NAME"].ToString().Replace("'","`")+"</COMPANY_NAME>";					
				for(int i = 0; i < dtHolding.Rows.Count; i++)
				{
					if((dtHolding.Rows[i]["CLIENT_ID"].ToString()==PrevClientId))
					{	
						if(dtHolding.Rows[i]["ISIN"].ToString()==PrevIsin)
						{
							string LockinReleaseDt = dtHolding.Rows[i]["LOCKIN_RELEASE_DATE"].ToString();
							string LRDate="";
							if(LockinReleaseDt  == "")
							{
								LRDate ="";
							}
							else
							{
								//DateTime LockinReleaseDate =System.DateTime.Parse(dtHolding.Rows[i]["LOCKIN_RELEASE_DATE"].ToString())
								LRDate = (System.DateTime.Parse(dtHolding.Rows[i]["LOCKIN_RELEASE_DATE"].ToString()).ToString("dd/MM/yyyy"));
							}
							xml+="<ACCOUNT code='"+ dtHolding.Rows[i]["BENEFICIARY_ACCOUNT_TYPE_CODE"].ToString()+ "' Pos='" + dtHolding.Rows[i]["ACCOUNT_POSITION"].ToString()+"'><ACCT_TYPE_DESC>"+  dtHolding.Rows[i]["ACCOUNT_TYPE"]+"</ACCT_TYPE_DESC>";
							if(IsCM)
							{
								xml+="<SETTLEMENT_NO>"+dtHolding.Rows[i]["SETTLEMENT_NO"].ToString().Trim()+"</SETTLEMENT_NO>";
								xml+="<MARKET_TYPE>"+ dtHolding.Rows[i]["MARKET_TYPE"].ToString().Trim()+"</MARKET_TYPE>";
								xml+="<CC_ID>"+ dtHolding.Rows[i]["CC_ID"].ToString().Trim()+"</CC_ID>";
								xml+="<MARKET_TYPE_CODE>"+ dtHolding.Rows[i]["MARKET_TYPE_CODE"].ToString().Trim()+"</MARKET_TYPE_CODE>";
								//xml+="<MARKET_TYPE>"+" /" + dtHolding.Rows[i]["MARKET_TYPE"].ToString().Trim()+"</MARKET_TYPE>";
							}
							//xml+="<LOCKIN_RELEASE_DATE>"+ (System.DateTime.Parse(dtHolding.Rows[i]["LOCKIN_RELEASE_DATE"].ToString()).ToString("dd/MM/yyyy"))+"</LOCKIN_RELEASE_DATE>";
							xml+="<LOCKIN_RELEASE_DATE>"+ LRDate+"</LOCKIN_RELEASE_DATE>";
							xml+="<LOCKIN_REASON_CODE>"+ dtHolding.Rows[i]["LOCKIN_REASON_CODE"].ToString()+"</LOCKIN_REASON_CODE>";
							xml+="<LOCKIN_REASON>"+ dtHolding.Rows[i]["LOCKIN_REASON"].ToString()+"</LOCKIN_REASON>";
							xml+="</ACCOUNT>";
						}
						else
						{
							xml+="</ISIN><ISIN code='"+	dtHolding.Rows[i]["ISIN"]+"'>";
							xml+="<ISIN_SHORT_NAME>"+dtHolding.Rows[i]["ISIN_SHORT_NAME"]+"</ISIN_SHORT_NAME>";					
							xml+="<COMPANY_NAME>"+dtHolding.Rows[i]["COMPANY_NAME"].ToString().Replace("'","`")+"</COMPANY_NAME>";					
							PrevIsin = dtHolding.Rows[i]["ISIN"].ToString();
							i--;
						}
					}
					else
					{
						xml+="</ISIN></CLIENT><CLIENT ID='"+dtHolding.Rows[i]["CLIENT_ID"]+"'>";
						xml+="<CLIENT_NAME>"+dtHolding.Rows[i]["FIRST_HOLDER_NAME"]+"</CLIENT_NAME>";
						xml+="<ISIN code='"+	dtHolding.Rows[i]["ISIN"]+"'>";
						xml+="<ISIN_SHORT_NAME>"+dtHolding.Rows[i]["ISIN_SHORT_NAME"]+"</ISIN_SHORT_NAME>";					
						xml+="<COMPANY_NAME>"+dtHolding.Rows[i]["COMPANY_NAME"].ToString().Replace("'","`")+"</COMPANY_NAME>";					
						PrevClientId = dtHolding.Rows[i]["CLIENT_ID"].ToString();
						PrevIsin = dtHolding.Rows[i]["ISIN"].ToString();
						i--;
					}
				}
				xml +="</ISIN></CLIENT></CLIENT_HOLDING></Holdings>";
				xml = xml.Replace("&","&amp;"); 
				return xml;
			}
			catch(Exception ex)
			{
				mLastError = ex.Message+ex.StackTrace;
				return null;
 
			}
		}
		public System.Collections.ArrayList  getInstructionConfigList()
		{   
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			System.Collections.ArrayList insConfigLst = new ArrayList(); 

			try
			{
				InstAuthCfg oInstConfig ;		
				SqlCommand  oComm = new SqlCommand();				
				oComm.Connection = this.mConnNSDL ; 
				oComm.CommandText
					= "SELECT * FROM INST_AUTH_VALUE_CFG order by DESCRIPTION";
				oReader = oComm.ExecuteReader(); 
				while (oReader.Read())
				{
					oInstConfig = new InstAuthCfg(); 

					oInstConfig.Descripotion = oReader["DESCRIPTION"].ToString();				
					oInstConfig.Code		  = oReader["INST_CODE"].ToString();
					oInstConfig.Inst_SubType =oReader["Inst_SubType"].ToString();

					if(oReader["FIRST_AUTH_REQUIRED"].ToString()=="Y")
						oInstConfig.FirstAuthRequired  =	true ;
					else 
						oInstConfig.FirstAuthRequired  =	false ;
				
					if(oReader["FIRST_AUTH_VALUE"] != System.DBNull.Value )
						oInstConfig.FirstAuthValue  = 	System.Double.Parse(oReader["FIRST_AUTH_VALUE"].ToString());			
					else 
						oInstConfig.FirstAuthValue = InstAuthCfg.INT_NULL ;
                  //commented on 20-09-2013 by dinesh 
//					if (oReader["SECOND_AUTH_REQUIRED"].ToString() == "Y")				
//						oInstConfig.SeconAuthRequired  =	true ;				
//					else
//						oInstConfig.SeconAuthRequired =	false ;

					if (oReader["SECOND_AUTH_VALUE"]!=System.DBNull.Value  )
						oInstConfig.SeconAuthValue = 	System.Double.Parse(oReader["SECOND_AUTH_VALUE"].ToString());
					else 
						oInstConfig.SeconAuthValue = InstAuthCfg.INT_NULL ;

					oInstConfig.ConfiguredBy =	oReader["CFG_BY"].ToString();

					if (oReader["CFG_ON"] != System.DBNull.Value )
						oInstConfig.ConfiguredOn = System.DateTime.Parse( oReader["CFG_ON"].ToString());					

					if(oReader["INST_HIGH_VALUE"] != System.DBNull.Value )
							oInstConfig.INST_HIGH_VALUE=System.Double.Parse(oReader["INST_HIGH_VALUE"].ToString());
					else
						oInstConfig.INST_HIGH_VALUE=-1;

					if(oReader["inst_subtype"] != System.DBNull.Value )
                        oInstConfig.Inst_SubType=oReader["inst_subtype"].ToString();
					else
						oInstConfig.Inst_SubType="";
					
					if (oReader["LAST_MODIFIED_ON"] != System.DBNull.Value )
						oInstConfig.ModifiedOn  =	System.DateTime.Parse(oReader["LAST_MODIFIED_ON"].ToString());
					insConfigLst.Add( oInstConfig);
				}
				oReader.Close ();
				return (insConfigLst);
			}
			catch(Exception ex)
			{
				this.mLastError  = ex.Message ;
				oReader.Close ();
				return (null);
			}
		}
		


		// new function for finding key 17-09-2013
		//public DataTable Findkeyvalue() // Commented by Abhay 18/Sep/2013

		public string Findkeyvalue()
		{

			string returnvalue="";
			string query = "select [value] from key_value where [key] = 'DBLAUTHVALCRITERIA'";
			try 
			{
				
				//dakeyvalue.Fill(dtkeyvalue);
				SqlCommand  cmd = new SqlCommand(query,this.mConnNSDL);
				returnvalue = Convert.ToString(cmd.ExecuteScalar());
				//return (dtkeyvalue);
				return returnvalue;
			}
			catch (Exception ex)			
			{
				this.mLastError = ex.Message ;
				return "" ;
			}
		}
		public System.Data.DataSet  GetcmBPDetails(string BP_ID)
		{
			DataSet dtBPDetails = new DataSet();
			string query = "SELECT * FROM BP_MASTER WHERE BP_ID = '"+ BP_ID +"'";
			try 
			{
				SqlDataAdapter daBPDetails 	= new SqlDataAdapter(query,this.mConnNSDL);
				daBPDetails.Fill(dtBPDetails);
				return (dtBPDetails);
			}
			catch (Exception ex)			
			{
				this.mLastError = ex.Message ;
				return null ;
			}
	
		}
		public DataTable getMaxBillingDates(string sBillType)
		{ 
			try
			{
				string QueryString="";
				SqlConnection sqlCon;
				sqlCon = new SqlConnection();
				DataTable  dt_Bill = new DataTable();
				SqlDataAdapter DtAdap;
				switch (QueryString)
				{
					case "GN":
						QueryString="";
						break;
					case "PS":
						QueryString="PSEUDO_";
						break;
					case "AY":
						QueryString="ANALYTICAL_";
						break;
					case "TM":
						QueryString="TEMPORARY_";
						break;
					case "NS":
						QueryString="NSDL_";
						break;
					case "CL":
						QueryString="CLOSED_";
						break;
				}
				QueryString="SELECT MAX(FROM_DATE) as FROM_DATE,max(TO_DATE) as TO_DATE , dateadd(dd,20,max(BILL_DATE)) as BILL_DATE FROM " + QueryString + "BILL_GENERATION_HEADER" ;
				DtAdap = new SqlDataAdapter(QueryString,this.DataConnection);
				DtAdap.Fill(dt_Bill);
				return dt_Bill;
			}
			catch(Exception ex)
			{
				mLastError =  ex.Message;
				return null;
			}
		}

                
		public  System.Data.SqlClient.SqlConnection dataConnection 
		{
			get {return(this.mConnNSDL);}
			set {mConnNSDL = value ;}
		}
		public  System.Data.SqlClient.SqlTransaction Transaction 
		{
			get {return(this.mTransaction);}
			set {mTransaction = value ;}
		}

		public bool Initialize()
		{
			return(true );
		}
		//private System.Data.SqlClient.SqlConnection mConn;
		private System.Data.SqlClient.SqlConnection mConnSys;
		private System.Data.SqlClient.SqlConnection mConnNSDL;		
		private System.Data.SqlClient.SqlTransaction mTransaction;

		public  System.Data.SqlClient.SqlConnection NSDLDataConnection 
		{
			get {return(this.mConnNSDL);}
			set {this.mConnNSDL = value ;}
		}  

		public  System.Data.SqlClient.SqlConnection SYSDataConnection 
		{
			get {return(this.mConnSys);}
			set {this.mConnSys = value ;}
		}
		
		public  System.Data.SqlClient.SqlConnection DataConnection 
		{
			get {return(this.mConnNSDL );}
			set {mConnNSDL = value ;}
		}
		

		private System.ComponentModel.Container components = null;
		private string mLastError;
		private string mLastMessage;
		public NSDLBOMaster(System.ComponentModel.IContainer container)
		{
			/// <summary>
			/// 			/// Required for Windows.Forms Class Composition Designer support
			/// </summary>
			container.Add(this);
			InitializeComponent();

			//
			// TODO: Add any constructor code after InitializeComponent call
			//
		}		
		public NSDLBOMaster()
		{
			/// <summary>
			/// Required for Windows.Forms Class Composition Designer support
			/// </summary>
			InitializeComponent();

			//
			// TODO: Add any constructor code after InitializeComponent call
			//
		}

		public string getLastError()	
		{
			return(this.mLastError ); 

		}		
		public void clearError()
		{
			this.mLastError  = "";		
		}
		public string getLastMessage()	
		{
			return(this.mLastMessage ); 
		}

		public void ClearMessage()
		{
			this.mLastMessage  = "";		
		}
		public bool UpdateISINMaster(string ISIN ,bool bookClosure,bool closed,bool demat, bool custody,DateTime startDate, DateTime endDate,string prevName,string chkDemat,DateTime CommencementDate , ref string strReturn ,DateTime lastModifiedOn )
		{			
			try
			{
				DataSet dClientHold = new DataSet();
				SqlConnection sConn = this.mConnNSDL;
				SqlCommand oCmmd = new SqlCommand("UpdateISINMaster",sConn);
				oCmmd.CommandType =CommandType.StoredProcedure;
				oCmmd.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.Char,12));								
				oCmmd.Parameters.Add(new SqlParameter("@closed",SqlDbType.Char));
				oCmmd.Parameters.Add(new SqlParameter("@demat",SqlDbType.Char));
				oCmmd.Parameters.Add(new SqlParameter("@custody",SqlDbType.Char));				
				oCmmd.Parameters.Add(new SqlParameter("@startDate",SqlDbType.DateTime));
				oCmmd.Parameters.Add(new SqlParameter("@endDate",SqlDbType.DateTime));
				oCmmd.Parameters.Add(new SqlParameter("@prevName",SqlDbType.VarChar,120));
				oCmmd.Parameters.Add(new SqlParameter("@IsMostPendingISIN",SqlDbType.VarChar,1));
				oCmmd.Parameters.Add(new SqlParameter("@lastModifiedOn",SqlDbType.DateTime));
				oCmmd.Parameters.Add(new SqlParameter("@CommencementDate",SqlDbType.DateTime));
								
				SqlParameter outParameter = new SqlParameter("@Return",SqlDbType.VarChar,120);
				outParameter.Direction = ParameterDirection.Output; 
				oCmmd.Parameters.Add(outParameter);
	
				///string ISIN ,bool bookClosure,bool closed,bool demat,
				/// bool custody,DateTime startDate, DateTime endDate,
				/// string prevName				
				oCmmd.Parameters["@ISIN"].Value = ISIN;							
				oCmmd.Parameters["@closed"].Value = (closed)?"Y":"N"  ;	
				oCmmd.Parameters["@demat"].Value = (demat)?"Y":"N"    ;	
				oCmmd.Parameters["@custody"].Value = (custody)?"Y":"N";	
				//oCmmd.Parameters["@bookClosure"].Value  =(bookClosure)?"Y":"N";
				if(startDate==System.DateTime.MinValue)
					oCmmd.Parameters["@startDate"].Value =System.DBNull.Value;
				else 
					oCmmd.Parameters["@startDate"].Value =startDate ;								
				if(endDate==System.DateTime.MinValue)	
					oCmmd.Parameters["@endDate"].Value = System.DBNull.Value;
				else
					oCmmd.Parameters["@endDate"].Value = endDate;	
						
				
				oCmmd.Parameters["@IsMostPendingISIN"].Value = chkDemat;

				oCmmd.Parameters["@prevName"].Value = prevName;					
				if (lastModifiedOn == System.DateTime.MinValue )
					oCmmd.Parameters["@lastModifiedOn"].Value = System.DBNull.Value ;	
				else 
					oCmmd.Parameters["@lastModifiedOn"].Value = lastModifiedOn ;	

				if(CommencementDate == System.DateTime.MinValue)
					oCmmd.Parameters["@CommencementDate"].Value = System.DBNull.Value ;	
				else 
					oCmmd.Parameters["@CommencementDate"].Value = CommencementDate ; 

				oCmmd.ExecuteNonQuery();
				strReturn  =   oCmmd.Parameters["@Return"].Value.ToString() ;
				return true;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return false;
			}
		}

		public NameValueCollection GetISINStatus()
		{
			NameValueCollection OISINStatus = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.DataConnection;		
				oComm.CommandText = "SELECT * FROM ISIN_STATUS_MASTER";				
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{		
					OISINStatus.Add(oReader["DESCRIPTION"].ToString(),oReader["ISIN_STATUS_CODE"].ToString() ) ; 					 
				}						
				oReader.Close ();
				return(OISINStatus);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 						
				return(null);
			}
		}

		public NameValueCollection GetBpStatus()
		{
			NameValueCollection OBPStatus = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.DataConnection;		
				oComm.CommandText = "SELECT * FROM BP_STATUS_MASTER";				
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{		
					OBPStatus.Add(oReader["DESCRIPTION"].ToString(),oReader["BP_STATUS_CODE"].ToString() ) ; 					 
				}						
				oReader.Close ();
				return(OBPStatus);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 						
				return(null);
			}
		}
		public NameValueCollection GetACAStatus()
		{
			NameValueCollection ACAStatus = new NameValueCollection();						
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			try
			{						
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.DataConnection  ;		
				oComm.CommandText = "SELECT * FROM ACA_STATUS_MASTER";				
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{		
					ACAStatus.Add(oReader["DESCRIPTION"].ToString(),oReader["ACA_STATUS_CODE"].ToString() ) ; 					 
				}						
				oReader.Close ();
				return(ACAStatus);		
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 						
				return(null);
			}
		
		}
		public void RemoveAllBranchLocationMapping(string branchCode)
		{
		
			SqlCommand  oComm = new SqlCommand();				
			try 
			{
				oComm.Connection = this.mConnNSDL ; 
				oComm.Transaction = this.mTransaction ;

				oComm.Parameters.Add(new SqlParameter("@BRANCH_CODE",SqlDbType.VarChar));				
				oComm.Parameters["@BRANCH_CODE"].Value = branchCode;
				oComm.CommandText
					= "DELETE FROM BRANCH_LOCATIONS WHERE BRANCH_CODE = @BRANCH_CODE";
				oComm.ExecuteNonQuery(); 
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return ;
			}
		}

		public void AddNewBranchLocationMappings(string branchCode,ArrayList oLocations)
		{
			SqlCommand  oComm = new SqlCommand();				
			try 
			{
				oComm.Connection = this.mConnNSDL ; 
				oComm.Transaction = this.mTransaction ;
				foreach(string oLocation in oLocations)
				{
					oComm.Parameters.Add(new SqlParameter("@BRANCH_CODE",SqlDbType.VarChar));				
					oComm.Parameters["@BRANCH_CODE"].Value = branchCode;

					oComm.Parameters.Add(new SqlParameter("@LOCATION",SqlDbType.VarChar));				
					oComm.Parameters["@LOCATION"].Value = oLocation;
					oComm.CommandText
						= "INSERT INTO TMP_BRANCH_LOCATIONS VALUES (@BRANCH_CODE,@LOCATION)";
					oComm.ExecuteNonQuery(); 								
					oComm.Parameters.Clear(); 
				}
				
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return ;
			}

		}
				
		public bool ManageBranchLocationDeleteInsert(string BranchCode)
		{					
			SqlCommand oCmd = new SqlCommand("Manage_BRANCH_LOCATION_AuditLog");
			try 
			{ 
				oCmd.Connection = this.mConnNSDL ; 
				if(this.mTransaction != null)
					oCmd.Transaction = this.mTransaction; 
				oCmd.CommandType =CommandType.StoredProcedure;
				oCmd.Parameters.Add(new SqlParameter("@BranchCode",SqlDbType.VarChar));
				
				if(BranchCode != "")
				{
					oCmd.Parameters["@BranchCode"].Value = BranchCode ;
				}
				else
				{
					oCmd.Parameters["@BranchCode"].Value = System.DBNull.Value;
				}
				oCmd.ExecuteNonQuery();
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return (false) ;			
			}			
		}

		public System.Data.DataSet getClientHoldingDetails(int sClientId, string sIsin,DateTime sDate,string sAllCompISIN)
		{
			try
			{	
				sIsin = sIsin.Replace("*","%");
				sIsin = sIsin.Replace("?","_");

				DataSet dClientHold = new DataSet();
				SqlConnection sConn = this.mConnNSDL;
				SqlCommand oCmmdHold = new SqlCommand("getClientHolding",sConn);
				oCmmdHold.CommandType =CommandType.StoredProcedure;
				oCmmdHold.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int));
				oCmmdHold.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.Char,12));
				oCmmdHold.Parameters.Add(new SqlParameter("@BDate",SqlDbType.DateTime));
				oCmmdHold.Parameters.Add(new SqlParameter("@ShowAllCompanyISIN",SqlDbType.Char,1));
				
				oCmmdHold.Parameters["@ClientId"].Value = sClientId;
				
				if((sIsin.Length != 0) && (sIsin != "IN"))
					oCmmdHold.Parameters["@ISIN"].Value = sIsin;			
				else
					oCmmdHold.Parameters["@ISIN"].Value = System.DBNull.Value;			

				oCmmdHold.Parameters["@BDate"].Value = sDate.ToString("yyyy-MM-dd") ;	
				oCmmdHold.Parameters["@ShowAllCompanyISIN"].Value = sAllCompISIN;	
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmmdHold);			
				oDbAdptr.Fill(dClientHold,"CLIENT_HOLDING");
				return dClientHold;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		#region getSecurityTypeCode()
		//  getSecurityTypeCode() Retrieves SECURITY_TYPE Details from 
		//		SECURITY_TYPE_MASTERtable and return the fetched details as Dataset DsSecTypeCode= 

		public System.Data.DataSet getSecurityTypeCode()
		{
			DataSet DsSecTypeCode= new DataSet();
			String QueryString="";
			QueryString="select * from SECURITY_TYPE_MASTER";
			try
			{	
				SqlConnection oConnection = this.mConnNSDL;
				//	SqlConnection oConnection = this.mConnNsdl; 
	
				SqlCommand oCmdSecTypeCode = new SqlCommand(QueryString,oConnection);
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdSecTypeCode);			
				oDbAdptr.Fill(DsSecTypeCode,"SECURITY_TYPE_MASTER");
				return DsSecTypeCode;
			}
			catch(Exception ex)
			{
				this.mLastError= ex.Message;
				
				return null;
			}
		}
		#endregion

		public System.Data.DataSet getISINDetails(string Isin,string IsinShortName,string CompanyCode,string CompanyName,string oldCompanyName,string IspendingIsIn,int OnlyActiveIsin, string SecurityTypeCode,int CurrentPage,int PageSize,ref int totalRecords)
		{
			if(Isin=="") { Isin="%";}
			if(IsinShortName=="") { IsinShortName="%";}
			if(CompanyCode=="") { CompanyCode="%";}
			if(CompanyName=="") {CompanyName ="%";}
			if(oldCompanyName=="") {oldCompanyName ="%";}
			
			Isin=Isin.Replace('?','_');
			IsinShortName=IsinShortName.Replace('?','_');
			CompanyCode=CompanyCode.Replace('?','_');
			CompanyName=CompanyName.Replace('?','_');
			oldCompanyName = oldCompanyName.Replace('?','_');
			
			SecurityTypeCode=SecurityTypeCode.Replace('?','_');
			Isin=Isin.Replace('*','%');
			IsinShortName=IsinShortName.Replace('*','%');
			CompanyCode=CompanyCode.Replace('*','%');
			CompanyName=CompanyName.Replace('*','%');
			oldCompanyName = oldCompanyName.Replace('*','%');
			
			SecurityTypeCode=SecurityTypeCode.Replace('*','%');
			Isin=Isin.Replace("'","");
			IsinShortName=IsinShortName.Replace("'","");
			CompanyCode=CompanyCode.Replace("'","");
			CompanyName=CompanyName.Replace("'","");
			oldCompanyName = oldCompanyName.Replace("'","");
			
			SecurityTypeCode=SecurityTypeCode.Replace("'","");
			try
			{
				DataSet DSISINDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdISINDetails = new SqlCommand("SearchISINDetailsByPage",nwconnect);
				oCmdISINDetails.CommandType =CommandType.StoredProcedure;

				oCmdISINDetails.Parameters.Add(new SqlParameter("@Isin",SqlDbType.NChar,12));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@IsinShortName",SqlDbType.NChar,140));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@CompanyCode",SqlDbType.NChar,8));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@CompanyName",SqlDbType.NChar,140));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@oldCompanyName",SqlDbType.NChar,140));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@IspendingIsIn",SqlDbType.NChar,1));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@OnlyActiveIsin",SqlDbType.Int));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@SecurityTypeCode",SqlDbType.Int));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdISINDetails.Parameters.Add(outParameter);


				oCmdISINDetails.Parameters["@Isin"].Value = Isin;
				oCmdISINDetails.Parameters["@IsinShortName"].Value =IsinShortName;			
				oCmdISINDetails.Parameters["@CompanyCode"].Value =CompanyCode;	
				oCmdISINDetails.Parameters["@CompanyName"].Value =CompanyName;
				oCmdISINDetails.Parameters["@oldCompanyName"].Value = oldCompanyName;
				oCmdISINDetails.Parameters["@IspendingIsIn"].Value = IspendingIsIn ;
				oCmdISINDetails.Parameters["@OnlyActiveIsin"].Value =OnlyActiveIsin;
				if(SecurityTypeCode.ToUpper() == "ALL")
					oCmdISINDetails.Parameters["@SecurityTypeCode"].Value=DBNull.Value;
				else
					oCmdISINDetails.Parameters["@SecurityTypeCode"].Value=System.Int32.Parse(SecurityTypeCode);

				oCmdISINDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdISINDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdISINDetails);			
				oDbAdptr.Fill(DSISINDetails,"ISIN_MASTER");
				totalRecords = (int) oCmdISINDetails.Parameters["@TotalRecs"].Value;
				
				return DSISINDetails;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public System.Data.DataSet getDiscountISINDetails(string Isin,string IsinShortName,string CompanyCode,string CompanyName,string CsvIsinList,int CurrentPage,int PageSize)
		{
			if(Isin=="") { Isin="%";}
			if(IsinShortName=="") { IsinShortName="%";}
			if(CompanyCode=="") { CompanyCode="%";}
			if(CompanyName=="") {CompanyName ="%";}

			Isin=Isin.Replace('?','_');
			IsinShortName=IsinShortName.Replace('?','_');
			CompanyCode=CompanyCode.Replace('?','_');
			CompanyName=CompanyName.Replace('?','_');
			Isin=Isin.Replace('*','%');
			IsinShortName=IsinShortName.Replace('*','%');
			CompanyCode=CompanyCode.Replace('*','%');
			CompanyName=CompanyName.Replace('*','%');
			Isin=Isin.Replace("'","");
			IsinShortName=IsinShortName.Replace("'","");
			CompanyCode=CompanyCode.Replace("'","");
			CompanyName=CompanyName.Replace("'","");
			try
			{
				DataSet DSISINDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdISINDetails = new SqlCommand("SearchDiscountISINDetailsByPage",nwconnect);
				oCmdISINDetails.CommandType =CommandType.StoredProcedure;

				oCmdISINDetails.Parameters.Add(new SqlParameter("@Isin",SqlDbType.NChar,12));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@IsinShortName",SqlDbType.NChar,140));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@CompanyCode",SqlDbType.NChar,8));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@CompanyName",SqlDbType.NChar,140));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@CsvIsinList",SqlDbType.VarChar,8000));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdISINDetails.Parameters.Add(outParameter);


				oCmdISINDetails.Parameters["@Isin"].Value = Isin;
				oCmdISINDetails.Parameters["@IsinShortName"].Value =IsinShortName;			
				oCmdISINDetails.Parameters["@CompanyCode"].Value =CompanyCode;	
				oCmdISINDetails.Parameters["@CompanyName"].Value =CompanyName;	
				oCmdISINDetails.Parameters["@CsvIsinList"].Value =CsvIsinList;	
				oCmdISINDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdISINDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdISINDetails);			
				oDbAdptr.Fill(DSISINDetails,"ISIN_MASTER");
				return DSISINDetails;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		
		public System.Data.DataSet getIsinRegistrarDetails(string Isin,string CompanyName,string RegCode,string RegName,string  PinCode,string CsvRegistrarList,int CurrentPage,int PageSize)
		{
			if(Isin=="") { Isin="%";}
			if(CompanyName=="") {CompanyName ="%";}
			if(RegCode=="") { RegCode="%";}
			if(RegName=="") { RegName="%";}
			if(PinCode=="") { PinCode="%";}
			

			Isin=Isin.Replace("?","_");
			RegCode=RegCode.Replace("?","_");
			RegName=RegName.Replace("?","_");
			CompanyName=CompanyName.Replace("?","_");
			PinCode=PinCode.Replace("?","_");

			Isin=Isin.Replace("*","%");
			RegCode=RegCode.Replace("*","%");
			RegName=RegName.Replace("*","%");
			CompanyName=CompanyName.Replace("*","%");
			PinCode=PinCode.Replace("*","%");

			Isin=Isin.Replace("'","");
			RegCode=RegCode.Replace("'","");
			RegName=RegName.Replace("'","");
			CompanyName=CompanyName.Replace("'","");
			PinCode=PinCode.Replace("'","_");

			try
			{
				DataSet DSIsinRegistrarDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdRegistrarDetails = new SqlCommand("getIsinRegistrarDetailsBypage",nwconnect);
				oCmdRegistrarDetails.CommandType =CommandType.StoredProcedure;

				oCmdRegistrarDetails.Parameters.Add(new SqlParameter("@Isin",SqlDbType.VarChar,12));
				oCmdRegistrarDetails.Parameters.Add(new SqlParameter("@RegistrarCode",SqlDbType.VarChar,8));
				oCmdRegistrarDetails.Parameters.Add(new SqlParameter("@RegistrarName",SqlDbType.VarChar,100));
				oCmdRegistrarDetails.Parameters.Add(new SqlParameter("@CompanyName",SqlDbType.VarChar,100));
				oCmdRegistrarDetails.Parameters.Add(new SqlParameter("@PinCode",SqlDbType.VarChar,8));
				oCmdRegistrarDetails.Parameters.Add(new SqlParameter("@CsvRegistrarList",SqlDbType.VarChar,800));
				oCmdRegistrarDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdRegistrarDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRegistrarDetails.Parameters.Add(outParameter);


				oCmdRegistrarDetails.Parameters["@Isin"].Value = Isin;
				oCmdRegistrarDetails.Parameters["@RegistrarCode"].Value =RegCode;			
				oCmdRegistrarDetails.Parameters["@RegistrarName"].Value =RegName;	
				oCmdRegistrarDetails.Parameters["@CompanyName"].Value =CompanyName;	
				oCmdRegistrarDetails.Parameters["@CsvRegistrarList"].Value =CsvRegistrarList;	
				oCmdRegistrarDetails.Parameters["@PinCode"].Value =PinCode;	
				oCmdRegistrarDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdRegistrarDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdRegistrarDetails);			
				oDbAdptr.Fill(DSIsinRegistrarDetails,"REGISTRAR_MASTER");
				return DSIsinRegistrarDetails;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		
		public System.Data.DataSet ViewISINDetails(string Isin,string IsinShortName,string CompanyCode,string CompanyName , string oldCompanyName, int isinStatusCode,string SecurityTypeCode,int CurrentPage,int PageSize,ref int TotalRecs)
		{
			if(Isin=="") { Isin="%";}
			if(IsinShortName=="") { IsinShortName="%";}
			if(CompanyCode=="") { CompanyCode="%";}
			if(CompanyName=="") {CompanyName ="%";}
			if(oldCompanyName == "") {oldCompanyName = "%";}
			Isin=Isin.Replace('?','_');
			IsinShortName=IsinShortName.Replace('?','_');
			CompanyCode=CompanyCode.Replace('?','_');
			CompanyName=CompanyName.Replace('?','_');
			SecurityTypeCode=SecurityTypeCode.Replace('?','_');
			oldCompanyName = oldCompanyName.Replace('?','_');
			Isin=Isin.Replace('*','%');
			IsinShortName=IsinShortName.Replace('*','%');
			CompanyCode=CompanyCode.Replace('*','%');
			CompanyName=CompanyName.Replace('*','%');
			oldCompanyName = oldCompanyName.Replace('*','%');
			SecurityTypeCode=SecurityTypeCode.Replace('*','%');
			Isin=Isin.Replace("'","");
			IsinShortName=IsinShortName.Replace("'","");
			CompanyCode=CompanyCode.Replace("'","");
			CompanyName=CompanyName.Replace("'","");
			oldCompanyName = oldCompanyName.Replace("'","");
			SecurityTypeCode=SecurityTypeCode.Replace("'","");
			try
			{
				DataSet DSISINDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdISINDetails = new SqlCommand("View_ISINDetailsByPage",nwconnect);
				oCmdISINDetails.CommandType =CommandType.StoredProcedure;

				oCmdISINDetails.Parameters.Add(new SqlParameter("@Isin",SqlDbType.NChar,12));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@IsinShortName",SqlDbType.NChar,140));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@CompanyCode",SqlDbType.NChar,8));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@CompanyName",SqlDbType.NChar,140));		
				oCmdISINDetails.Parameters.Add(new SqlParameter("@oldCompanyName",SqlDbType.VarChar,140));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@IsinStatusCode",SqlDbType.Int));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@SecurityTypeCode",SqlDbType.Int));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdISINDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdISINDetails.Parameters.Add(outParameter);


				oCmdISINDetails.Parameters["@Isin"].Value = Isin;
				oCmdISINDetails.Parameters["@IsinShortName"].Value =IsinShortName;			
				oCmdISINDetails.Parameters["@CompanyCode"].Value =CompanyCode;	
				oCmdISINDetails.Parameters["@CompanyName"].Value =CompanyName;		
				oCmdISINDetails.Parameters["@oldCompanyName"].Value = oldCompanyName ;
				oCmdISINDetails.Parameters["@IsinStatusCode"].Value = isinStatusCode;
				if(SecurityTypeCode.ToUpper() == "ALL")
					oCmdISINDetails.Parameters["@SecurityTypeCode"].Value=DBNull.Value;
				else
					oCmdISINDetails.Parameters["@SecurityTypeCode"].Value=System.Int32.Parse(SecurityTypeCode);
				oCmdISINDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdISINDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdISINDetails);			
				oDbAdptr.Fill(DSISINDetails,"ISIN_MASTER");
				TotalRecs = (int) oCmdISINDetails.Parameters["@TotalRecs"].Value;
				return DSISINDetails;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public System.Data.DataSet GetCcCalendarDetails(string CcId,int MarketType,DateTime SettlementFromDate, DateTime SettlementToDate,DateTime DeadLineFromDate,DateTime DeadLineToDate, int CurrentPage,int PageSize,ref int TotalRecs)
		{
			try
			{
				DataSet DSCcDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdCcDetails = new SqlCommand("View_CC_CALENDAR",nwconnect);
				oCmdCcDetails.CommandType =CommandType.StoredProcedure;

				oCmdCcDetails.Parameters.Add(new SqlParameter("@CcId",SqlDbType.NChar,12));
				oCmdCcDetails.Parameters.Add(new SqlParameter("@MarketType",SqlDbType.NChar,140));
				oCmdCcDetails.Parameters.Add(new SqlParameter("@SettlementFromDate",SqlDbType.DateTime));
				oCmdCcDetails.Parameters.Add(new SqlParameter("@SettlementToDate",SqlDbType.DateTime));
				oCmdCcDetails.Parameters.Add(new SqlParameter("@DeadLineFromDate",SqlDbType.DateTime));
				oCmdCcDetails.Parameters.Add(new SqlParameter("@DeadLineToDate",SqlDbType.DateTime));
				oCmdCcDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdCcDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdCcDetails.Parameters.Add(outParameter);
				
				oCmdCcDetails.Parameters["@CcId"].Value = CcId;
				if(MarketType != 0)
					oCmdCcDetails.Parameters["@MarketType"].Value =MarketType;			
				else
					oCmdCcDetails.Parameters["@MarketType"].Value = System.DBNull.Value;			

				
				if( SettlementFromDate != System.DateTime.MinValue)
				{
					oCmdCcDetails.Parameters["@SettlementFromDate"].Value = SettlementFromDate ;
					oCmdCcDetails.Parameters["@SettlementToDate"].Value = SettlementToDate;
				}
				else
				{
					oCmdCcDetails.Parameters["@SettlementFromDate"].Value = System.DBNull.Value ;
					oCmdCcDetails.Parameters["@SettlementToDate"].Value = System.DBNull.Value ;
				}

				if( DeadLineFromDate != System.DateTime.MinValue)
				{
					oCmdCcDetails.Parameters["@DeadLineFromDate"].Value = DeadLineFromDate ;
					oCmdCcDetails.Parameters["@DeadLineToDate"].Value = DeadLineToDate;
				}
				else
				{
					oCmdCcDetails.Parameters["@DeadLineFromDate"].Value = System.DBNull.Value ;
					oCmdCcDetails.Parameters["@DeadLineToDate"].Value = System.DBNull.Value ;
				}

				oCmdCcDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdCcDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdCcDetails);			
				oDbAdptr.Fill(DSCcDetails,"CC_CALENDAR");
				TotalRecs = (int) oCmdCcDetails.Parameters["@TotalRecs"].Value;
				return DSCcDetails;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

															
		public System.Data.DataSet ViewReceiptInDetails(string CmId,string CcId,int MarketType,string SettlementNo, string Isin, int CurrentPage,int PageSize,ref int TotalRecs)
		{
			try
			{
				DataSet dsRecptInDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdRecptInDetails = new SqlCommand("View_Receipt_In",nwconnect);
				oCmdRecptInDetails.CommandType =CommandType.StoredProcedure;
				Util.SetTimeOut(oCmdRecptInDetails);
				oCmdRecptInDetails.Parameters.Add(new SqlParameter("@CMId",SqlDbType.VarChar,8));
				oCmdRecptInDetails.Parameters.Add(new SqlParameter("@CcId",SqlDbType.VarChar,8));
				oCmdRecptInDetails.Parameters.Add(new SqlParameter("@MarketType",SqlDbType.Int));
				oCmdRecptInDetails.Parameters.Add(new SqlParameter("@SettlementNo",SqlDbType.VarChar,7));
				oCmdRecptInDetails.Parameters.Add(new SqlParameter("@Isin",SqlDbType.VarChar,12));
				oCmdRecptInDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdRecptInDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdRecptInDetails.Parameters.Add(outParameter);
				
				oCmdRecptInDetails.Parameters["@CMId"].Value = CmId;

				if(CcId != "0")
					oCmdRecptInDetails.Parameters["@CcId"].Value = CcId;
				else
					oCmdRecptInDetails.Parameters["@CcId"].Value = System.DBNull.Value;

				if(MarketType != 0)
					oCmdRecptInDetails.Parameters["@MarketType"].Value =MarketType;			
				else
					oCmdRecptInDetails.Parameters["@MarketType"].Value = System.DBNull.Value;			

				
				if( SettlementNo.Length != 0)
					oCmdRecptInDetails.Parameters["@SettlementNo"].Value = SettlementNo ;
				else
					oCmdRecptInDetails.Parameters["@SettlementNo"].Value = System.DBNull.Value ;

				if( Isin.Length != 0)
					oCmdRecptInDetails.Parameters["@Isin"].Value = Isin ;
				else
					oCmdRecptInDetails.Parameters["@Isin"].Value = System.DBNull.Value ;
				
				
				oCmdRecptInDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdRecptInDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdRecptInDetails);			
				oDbAdptr.Fill(dsRecptInDetails,"STATEMENT_TRANSACTION");
				TotalRecs = (int) oCmdRecptInDetails.Parameters["@TotalRecs"].Value;
				return dsRecptInDetails;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public System.Data.DataSet ViewCorporateAction(string DebitIsin, string CreditIsin,int AcaType,DateTime ExecutionDate, int CurrentPage,int PageSize,ref int TotalRecs)
		{
			try
			{
				DataSet dsCorpAction = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdCorpAction = new SqlCommand("View_CORPORATE_ACTION",nwconnect);
				oCmdCorpAction.CommandType =CommandType.StoredProcedure;

				oCmdCorpAction.Parameters.Add(new SqlParameter("@DEBIT_ISIN",SqlDbType.VarChar,12));
				oCmdCorpAction.Parameters.Add(new SqlParameter("@CREDIT_ISIN",SqlDbType.VarChar,12));

				oCmdCorpAction.Parameters.Add(new SqlParameter("@AcaType",SqlDbType.Int));
				oCmdCorpAction.Parameters.Add(new SqlParameter("@ExecutionDate",SqlDbType.DateTime));
				
				oCmdCorpAction.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdCorpAction.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdCorpAction.Parameters.Add(outParameter);

				if( DebitIsin.Length != 0)
					oCmdCorpAction.Parameters["@DEBIT_ISIN"].Value = DebitIsin ;
				else
					oCmdCorpAction.Parameters["@DEBIT_ISIN"].Value = System.DBNull.Value ;

				if( CreditIsin.Length != 0)
					oCmdCorpAction.Parameters["@CREDIT_ISIN"].Value = CreditIsin ;
				else
					oCmdCorpAction.Parameters["@CREDIT_ISIN"].Value = System.DBNull.Value ;


				if( AcaType != 0)
					oCmdCorpAction.Parameters["@AcaType"].Value = AcaType ;
				else
					oCmdCorpAction.Parameters["@AcaType"].Value = System.DBNull.Value ;

				
				if( ExecutionDate != System.DateTime.MinValue)
				{
					oCmdCorpAction.Parameters["@ExecutionDate"].Value = ExecutionDate ;
				}
				else
				{
					oCmdCorpAction.Parameters["@ExecutionDate"].Value = System.DBNull.Value ;
				}
				
				oCmdCorpAction.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdCorpAction.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdCorpAction);			
				oDbAdptr.Fill(dsCorpAction,"CORPORATE_ACTION");
				TotalRecs = (int) oCmdCorpAction.Parameters["@TotalRecs"].Value;
				return dsCorpAction;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public System.Data.DataSet ViewBpDetails(string BpId,string sBPName, int BpRoleCode,int bpStatus, int CurrentPage,int PageSize,ref int TotalRecs)
		{
			if(BpId=="") { BpId="%";}
			
			BpId=BpId.Replace('?','_');
			BpId=BpId.Replace('*','%');
			BpId=BpId.Replace("'","");

			if(sBPName =="") {sBPName="%";}
			
			sBPName = sBPName.Replace('?','_');
			sBPName = sBPName.Replace('*','%');
			sBPName = sBPName.Replace("'","");

			try
			{
				DataSet DSBPDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdBpDetails = new SqlCommand("View_BP_MASTER",nwconnect);
				oCmdBpDetails.CommandType =CommandType.StoredProcedure;

				oCmdBpDetails.Parameters.Add(new SqlParameter("@BpId",SqlDbType.VarChar,8));
				oCmdBpDetails.Parameters.Add(new SqlParameter("@BpName",SqlDbType.VarChar));
				oCmdBpDetails.Parameters.Add(new SqlParameter("@BpRoleCode",SqlDbType.Int));
				oCmdBpDetails.Parameters.Add(new SqlParameter("@BpStatusCode",SqlDbType.Int));

				oCmdBpDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdBpDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				
				


				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdBpDetails.Parameters.Add(outParameter);

				oCmdBpDetails.Parameters["@BpId"].Value = BpId;
				oCmdBpDetails.Parameters["@BpName"].Value = sBPName;
				
				if(BpRoleCode != 0)
					oCmdBpDetails.Parameters["@BpRoleCode"].Value =BpRoleCode;			
				else
					oCmdBpDetails.Parameters["@BpRoleCode"].Value = System.DBNull.Value;			
				oCmdBpDetails.Parameters["@BpStatusCode"].Value = bpStatus;							   

				oCmdBpDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdBpDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdBpDetails);			
				oDbAdptr.Fill(DSBPDetails,"BP_MASTER");
				TotalRecs = (int) oCmdBpDetails.Parameters["@TotalRecs"].Value;
				return DSBPDetails;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public bool UpdateBPDetails(eDPBOS.NSDL.DPInfo oDPInfo)
		{		
			
			SqlCommand oCommand = new SqlCommand();			
			try 
			{			
				System.Data.SqlClient.SqlParameter oParam ;
	
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@NAME";
				oParam.SqlDbType = SqlDbType.VarChar ;
				oParam.Value = oDPInfo.Name ;
				oCommand.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@ADDRESS1";
				oParam.SqlDbType = SqlDbType.VarChar ;
				oParam.Value = oDPInfo.Address1 ;
				oCommand.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@ADDRESS2";
				oParam.SqlDbType = SqlDbType.VarChar ;
				oParam.Value = oDPInfo.Address2 ;
				oCommand.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@ADDRESS3";
				oParam.SqlDbType = SqlDbType.VarChar ;
				oParam.Value = oDPInfo.Address3 ;
				oCommand.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@ADDRESS4";
				oParam.SqlDbType = SqlDbType.VarChar ;
				oParam.Value = oDPInfo.Address4;
				oCommand.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@ADDRESS5";
				oParam.SqlDbType = SqlDbType.VarChar ;
				oParam.Value = oDPInfo.Address5 ;
				oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@GSTINNo";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Value = oDPInfo.GSTINNo;
                oCommand.Parameters.Add(oParam);

				oCommand.Connection = this.mConnNSDL;													
				oCommand.CommandText = "UPDATE DP_INFO "+
                    "SET DP_NAME = @Name ,DP_ADDRESS1 =@Address1 ,DP_ADDRESS2= @Address2,DP_ADDRESS3=@Address3 ,DP_ADDRESS4 = @Address4 ,DP_ADDRESS5 = @Address5 , DP_GSTIN= @GSTINNo " +
					"WHERE DP_ID = '"+ oDPInfo.Id + "'"; 
				oCommand.ExecuteNonQuery();
				oCommand.Dispose(); 
				return (true );				
			}
			catch (Exception ex)
			{				
				oCommand.Dispose();
				this.mLastError = Global.GetErrorMsg("ERR00019")+ ex.Message ;								
				return(false );
			}
		}
		
		public bool CancelSpeedeEServices(int RECORD_ID,DateTime dtTo_DATE)
		{		
			
			SqlCommand oCommand = new SqlCommand();			
			try 
			{			
				System.Data.SqlClient.SqlParameter oParam ;
	
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@RECORD_ID";
				oParam.SqlDbType = SqlDbType.VarChar ;
				oParam.Value = RECORD_ID ;
				oCommand.Parameters.Add(oParam);
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@To_DATE";
				oParam.SqlDbType = SqlDbType.DateTime;
				oParam.Value = dtTo_DATE ;
				oCommand.Parameters.Add(oParam);

				oCommand.Connection = this.mConnNSDL;													
				oCommand.CommandText = " UPDATE Clients_Services "+
					" SET STATUS = '1003', END_DATE= @To_DATE "+
					" WHERE RECORD_ID = @RECORD_ID "; 
				oCommand.ExecuteNonQuery();
				oCommand.Dispose(); 
				return (true );				
			}
			catch (Exception ex)
			{				
				oCommand.Dispose();
				this.mLastError = Global.GetErrorMsg("ERR00019")+ ex.Message ;								
				return(false );
			}
		}
		public eDPBOS.NSDL.BOSBusinessDates GetBODProcessedTime()
		{
			eDPBOS.NSDL.BOSBusinessDates oBusinessDateInfo = new BOSBusinessDates() ;
			SqlDataReader oReader= null;
			String sSql = "";
			
			try 
			{
				SqlCommand oComm = new SqlCommand();
				oComm.Connection = this.mConnNSDL;		
				
				oComm.CommandText = "SELECT BUSINESS_DATE FROM DP_INFO";
				oReader = oComm.ExecuteReader();					
				while(oReader.Read())
				{					
					oBusinessDateInfo.BusinessDate =  System.DateTime.Parse(oReader["BUSINESS_DATE"].ToString()) ;
				}
				oReader.Close(); 			
								
				sSql = "SELECT BOD_ON,DATEDIFF(MI,BOD_ON,GETDATE()) 'BODEODDIFF_IN_MINUTES' FROM BOS_BUSINESS_DATES WHERE BUSINESS_DATE = @pBUSINESS_DATE";
				oComm.CommandText = sSql;
				System.Data.SqlClient.SqlParameter oParam;
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pBUSINESS_DATE";
				oParam.SqlDbType = SqlDbType.DateTime;
				oParam.Value = oBusinessDateInfo.BusinessDate ;
				oComm.Parameters.Add(oParam);

				oReader = oComm.ExecuteReader();					
				while(oReader.Read())
				{				
					if(int.Parse(oReader["BODEODDIFF_IN_MINUTES"].ToString()) > 0)
						oBusinessDateInfo.BODEODDiff_InMinutes = int.Parse(oReader["BODEODDIFF_IN_MINUTES"].ToString());
					else
						oBusinessDateInfo.BODEODDiff_InMinutes = -1;
						
					if (oReader["BOD_ON"].ToString() != "" )
						oBusinessDateInfo.BOD_ProcessedDateTime =DateTime.Parse(oReader["BOD_ON"].ToString());										
				}				
				oReader.Close(); 
				return oBusinessDateInfo ;		
			}
			catch (Exception ex)
			{
				if(oReader != null)					
					oReader.Close();
				this.mLastError = ex.Message;				
				return null;
			}
			
		
			
		}
		

		public eDPBOS.NSDL.BOSBusinessDates GetBusinessDates()
		{
			eDPBOS.NSDL.BOSBusinessDates oBusinessDateInfo = new BOSBusinessDates() ;
			SqlDataReader oReader= null;
			String sSql = "";					
			#region Comments
			
			  			 
			try 
			{
				SqlCommand oComm = new SqlCommand();
				oComm.Connection = this.mConnNSDL;		
				// get business date 		 
				
				oComm.CommandText = "SELECT BUSINESS_DATE FROM DP_INFO";
				oReader = oComm.ExecuteReader();					
				while(oReader.Read())
				{					
					oBusinessDateInfo.BusinessDate =  System.DateTime.Parse(oReader["BUSINESS_DATE"].ToString()) ;
				}
				oReader.Close(); 				
				//sSql = "SELECT * FROM BOS_BUSINESS_DATES WHERE  BUSINESS_DATE =  '" 
				//	+ oBusinessDateInfo.BusinessDate.ToString("yyyy-MM-dd")+"'";
				sSql = "SELECT * FROM BOS_BUSINESS_DATES WHERE BUSINESS_DATE = @pBUSINESS_DATE";
				oComm.CommandText = sSql;
				System.Data.SqlClient.SqlParameter oParam;
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pBUSINESS_DATE";
				oParam.SqlDbType = SqlDbType.DateTime;
				oParam.Value = oBusinessDateInfo.BusinessDate ;
				oComm.Parameters.Add(oParam);

				oReader = oComm.ExecuteReader();					
				while(oReader.Read())
				{
					if (oReader["BOD_PROCESSED"].ToString() == "Y" )
						oBusinessDateInfo.BOD_Processed = true;
					else 
						oBusinessDateInfo.BOD_Processed = false ;
					if (oReader["EOD_PROCESSED"].ToString() == "Y")					
						oBusinessDateInfo.EOD_Processed = true  ;
					else 
						oBusinessDateInfo.EOD_Processed = false;
					oBusinessDateInfo.Remarks  =oReader["REMARKS"].ToString() ;					
				}				
				oReader.Close(); 
				return oBusinessDateInfo ;		
			}
			catch (Exception ex)
			{
				if(oReader != null)					
					oReader.Close();
				this.mLastError = ex.Message;//sSql;//Global.GetErrorMsg("ERR00019");				
				return null;
			}
			
			#endregion

			/*
			DataTable dtBusinessDate = new DataTable(); 
			SqlCommand oComm = new SqlCommand();
			oComm.Connection = this.mConnNSDL;	
			SqlDataAdapter oDbAdptr = new SqlDataAdapter(oComm);
			System.Data.SqlClient.SqlParameter oParam;
			try
			{
				sSql = "SELECT * FROM BOS_BUSINESS_DATES WHERE BUSINESS_DATE = @pBUSINESS_DATE";
				oComm.CommandText = sSql;

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pBUSINESS_DATE";
				oParam.SqlDbType = SqlDbType.DateTime;
				oParam.Value = new DateTime(2003,11,29) ;
				oComm.Parameters.Add(oParam);

				oDbAdptr.Fill(dtBusinessDate);
				if (dtBusinessDate != null)
				{
					oBusinessDateInfo.BusinessDate = (DateTime)dtBusinessDate.Rows[0]["BUSINESS_DATE"]; 
					
					oBusinessDateInfo.BOD_Processed  = true;
					oBusinessDateInfo.EOD_Processed  = false; 

				}
				dtBusinessDate.Dispose(); 
				return oBusinessDateInfo;
			}
			catch(Exception ex)
			{
				if(oReader != null)					
					oReader.Close();
				this.mLastError = ex.Message;
				return null;

			}
			*/		
		}
		

		public eDPBOS.NSDL.BOSBusinessDates GetRollbackBusinessDates()
		{
			eDPBOS.NSDL.BOSBusinessDates oBusinessDateInfo = new BOSBusinessDates() ;
			SqlDataReader oReader= null;
			try 
			{
				SqlCommand oComm = new SqlCommand();
				oComm.Connection = this.mConnNSDL;		
				oComm.CommandText = "SELECT * FROM BOS_BUSINESS_DATES WHERE BUSINESS_DATE = " + 
					"(SELECT MAX(BUSINESS_DATE) FROM BOS_BUSINESS_DATES WHERE BOD_PROCESSED = 'Y' OR EOD_PROCESSED = 'Y')";
				oReader = oComm.ExecuteReader();					
				while(oReader.Read())
				{
					oBusinessDateInfo.BusinessDate =  System.DateTime.Parse(oReader["BUSINESS_DATE"].ToString());
					if (oReader["BOD_PROCESSED"].ToString() == "Y" )
						oBusinessDateInfo.BOD_Processed = true;
					else 
						oBusinessDateInfo.BOD_Processed = false ;
					if (oReader["EOD_PROCESSED"].ToString() == "Y")					
						oBusinessDateInfo.EOD_Processed = true  ;
					else 
						oBusinessDateInfo.EOD_Processed = false;
					oBusinessDateInfo.Remarks  =oReader["REMARKS"].ToString() ;					
				}				
				oReader.Close(); 
				return oBusinessDateInfo ;		
			}
			catch (Exception ex)
			{
				if(oReader != null)
					oReader.Close();
				this.mLastError = ex.Message;
				return null;
			}
		}
		
		public bool BusinessDateStatus(string flag,string userId)
		{
			SqlCommand oComm = new SqlCommand();
			try
			{
				oComm.Connection = this.mConnNSDL;		
				oComm.CommandText = "PRC_BOS_BusinessDateCorrection";
				oComm.CommandType = CommandType.StoredProcedure;
				oComm.Parameters.Add("@Flag",flag);
				oComm.Parameters.Add("@userId",userId);
				oComm.ExecuteNonQuery();
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return false;
			}
			finally
			{
				oComm.Dispose();
			}
		}

		public bool UpdateUserInstDetails(System.Collections.ArrayList userInstructionDetails )
		{
			
			SqlCommand oCommand   = new SqlCommand();
			oCommand.Connection = this.mConnNSDL ;
			try
			{	
				System.Data.SqlClient.SqlParameter oParam ;
				foreach(NSDL.UserInstructionDetail oDetails in userInstructionDetails) 
				{
					oCommand.Connection = this.mConnNSDL ;	

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@USER_ID";
					oParam.SqlDbType = SqlDbType.VarChar ;
					oParam.Value = oDetails.userId ;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@INST_CODE";
					oParam.SqlDbType = SqlDbType.VarChar ;
					oParam.Value = oDetails.InstCode ;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@VALUE";
					oParam.SqlDbType = SqlDbType.Float  ;
					oParam.Value = oDetails.Value ;
					oCommand.Parameters.Add(oParam);

					oCommand.CommandText = "UPDATE USER_INST_AUTH_VALUE SET VALUE = @VALUE "
						+"WHERE  INST_CODE = @INST_CODE AND USER_ID = @USER_ID";						
					oCommand.ExecuteNonQuery(); 
					oCommand.Parameters.Clear();
				
				}
				oCommand.Dispose(); 			
				return(true) ;					
			}
			catch (Exception ex)
			{
				oCommand.Dispose(); 
				this.mLastError = ex.Message ;
				return(false) ;
			}		
		}

		public DataTable getBulkReportCriteria(string Category)
		{
			try
			{
				DataTable dtBulkData= new DataTable();
				SqlCommand sqlCmd = new SqlCommand();
				sqlCmd.Connection = this.mConnNSDL;
				sqlCmd.CommandText = "select * from BULK_REPORT_CRITERIA where CATEGORY =@Category order by SR_NO";
				sqlCmd.Parameters.Add(new SqlParameter("@Category",SqlDbType.VarChar,20));
				sqlCmd.Parameters["@Category"].Value = Category;
			
				SqlDataAdapter da = new SqlDataAdapter(sqlCmd);
				da.Fill(dtBulkData);
				return dtBulkData;
			}
			catch(Exception ex)
			{
				this.mLastError=ex.Message;
				return null;
			}
		}

		public DataTable getModificationForTypes()
		{
			try
			{
				DataTable dt= new DataTable();
				SqlCommand sqlCmd = new SqlCommand();
				sqlCmd.Connection = this.mConnNSDL;
				sqlCmd.CommandText = "select * from CLIENT_MODIFICATION_TYPE_MASTER order by MODIFICATION_TYPE_CODE";
				
				SqlDataAdapter da = new SqlDataAdapter(sqlCmd);
				da.Fill(dt);
				return dt;
			}
			catch(Exception ex)
			{
				this.mLastError=ex.Message;
				return null;
			}
		}

		public DataTable getBulkReportOutputColumns(string Category,string ReportName)
		{
			try
			{
				DataTable dtBulkData= new DataTable();
				SqlCommand sqlCmd = new SqlCommand();
				sqlCmd.Connection = this.mConnNSDL;
				sqlCmd.CommandType=CommandType.StoredProcedure;
				sqlCmd.CommandText = "RPT_BULKDATA_GetOutputColumnNames";
				sqlCmd.Parameters.Add(new SqlParameter("@Category",SqlDbType.VarChar,20));
				if(Category!= "")
				sqlCmd.Parameters["@Category"].Value = Category;
				else
				sqlCmd.Parameters["@Category"].Value = System.DBNull.Value;
				
				sqlCmd.Parameters.Add(new SqlParameter("@ReportName",SqlDbType.VarChar,50));
				if(ReportName!= "")
				sqlCmd.Parameters["@ReportName"].Value = ReportName;
				else
				sqlCmd.Parameters["@ReportName"].Value = System.DBNull.Value;
			
				SqlDataAdapter da = new SqlDataAdapter(sqlCmd);
				da.Fill(dtBulkData);
				return dtBulkData;
			}
			catch(Exception ex)
			{
				this.mLastError=ex.Message;
				return null;
			}
		}

		public bool AddClientInst(string userId , string instCode ,double valueLimit)
		{
			bool retVal = false ;
			SqlCommand oCommand = new SqlCommand();			
			System.Data.SqlClient.SqlParameter oParam ;
			System.Data.SqlClient.SqlDataReader  oReader = null ; 
			try 
			{
				oCommand.CommandText  ="SELECT COUNT(*) NUM FROM USER_MASTER "
					+" WHERE USER_ID = '" + userId + "'";				
				oCommand.Connection = this.mConnSys;
				oReader = oCommand.ExecuteReader(); 	
				oReader.Read();	
				if (System.Int32.Parse(oReader["NUM"].ToString())== 0)				
				{
					this.mLastError = "User does not exists " ;
					oReader.Close(); 
					return (false) ;
				}
				oReader.Close();

				oCommand.Connection = this.mConnNSDL ;			
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@USER_ID";
				oParam.SqlDbType = SqlDbType.VarChar ;
				oParam.Value = userId ;
				oCommand.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@INST_CODE";
				oParam.SqlDbType = SqlDbType.VarChar ;
				oParam.Size = 3; 
				oParam.Value = instCode ;
				oCommand.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@VALUE";
				oParam.SqlDbType = SqlDbType.Float  ;
				oParam.Value = valueLimit ;
				oCommand.Parameters.Add(oParam);
				
				if(instCode.ToUpper() == "ALL")
				{
					oCommand.CommandText  ="SELECT COUNT(USER_ID) NUM FROM USER_INST_AUTH_VALUE "
						+" WHERE USER_ID = @USER_ID ";
				}
				else
				{
					oCommand.CommandText  ="SELECT COUNT(USER_ID) NUM FROM USER_INST_AUTH_VALUE "
						+" WHERE USER_ID = @USER_ID AND "
						+ " INST_CODE = @INST_CODE";
				}
				
				oReader = oCommand.ExecuteReader(); 	
				oReader.Read(); 							
				if (System.Int32.Parse(oReader["NUM"].ToString())!= 0)				
				{
					this.mLastError = "User and Instruction pair already exists " ;
					oReader.Close(); 
					return (false) ;
				}
				else 
				{	
					oReader.Close();
					oCommand.CommandType = CommandType.StoredProcedure;		
					oCommand.CommandText = "prcUserInstAuatValueCfg";
					//oCommand.CommandText = "INSERT INTO USER_INST_AUTH_VALUE VALUES "
					//	+"(@USER_ID,@INST_CODE,@VALUE)";			
					oCommand.ExecuteNonQuery(); 
					oCommand.Parameters.Clear();
					oCommand.Dispose(); 
					return(true );
				}
				
			}
			catch (Exception ex)
			{
				if (oReader!=null)
					oReader.Close(); 
				oCommand.Dispose(); 
				this.mLastError = ex.Message ;
				return (false) ;
			}
			
		
		}

		public eDPBOS.NSDL.DPInfo GetDPDetails()
		{
			eDPBOS.NSDL.DPInfo oDPInfo= new DPInfo() ;
			SqlDataReader oReader= null;								
			try 
			{
				SqlCommand oComm = new SqlCommand();
				oComm.Connection = this.mConnNSDL;								 
				oComm.CommandText = "SELECT * FROM DP_INFO" ; 
				oReader = oComm.ExecuteReader();	
				
				while(oReader.Read())
				{
					oDPInfo.Id =oReader["DP_ID"].ToString() ;
					oDPInfo.NSDLBusinessDate=System.DateTime.Parse(oReader["BUSINESS_DATE"].ToString());
					oDPInfo.Name      =oReader["DP_NAME"].ToString() ;
					oDPInfo.Address1  =oReader["DP_ADDRESS1"].ToString() ;
					oDPInfo.Address2  =oReader["DP_ADDRESS2"].ToString() ;
					oDPInfo.Address3  =oReader["DP_ADDRESS3"].ToString() ;
					oDPInfo.Address4  =oReader["DP_ADDRESS4"].ToString() ;
					oDPInfo.Address5  =oReader["DP_ADDRESS5"].ToString() ;
                    oDPInfo.GSTINNo = oReader["DP_GSTIN"].ToString();
				}
				oReader.Close(); 
				
			}
			catch (Exception ex)
			{
				if(oReader != null)
					oReader.Close();
				this.mLastError = Global.GetErrorMsg("ERR00019");				
				return null;
			}
			return oDPInfo;		
		}
		
		private int EODResponse=1;
		public int EODChkResponse
		{
			get
			{
				return(EODResponse); 
			}
			set
			{
				EODResponse = value;
			}
		}
		
		public System.Data.DataSet getBodEodDetails(DateTime FromDate,DateTime ToDate,int CurrentPage,int PageSize,ref int TotalRecs)
		{
			try
			{
				DataSet dsBizDateDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdBizDateDetails = new SqlCommand("getBodEodDetails",nwconnect);
				oCmdBizDateDetails.CommandType =CommandType.StoredProcedure; 
			
				oCmdBizDateDetails.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.DateTime ));																
				oCmdBizDateDetails.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.DateTime ));
				oCmdBizDateDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdBizDateDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdBizDateDetails.Parameters.Add(outParameter);	
				
				if(FromDate != System.DateTime.MinValue)
					oCmdBizDateDetails.Parameters["@FromDate"].Value =FromDate;	
				else
					oCmdBizDateDetails.Parameters["@FromDate"].Value =System.DBNull.Value ;	
				if(FromDate != System.DateTime.MinValue)
					oCmdBizDateDetails.Parameters["@ToDate"].Value = ToDate; 								
				else
					oCmdBizDateDetails.Parameters["@ToDate"].Value = System.DBNull.Value; 								

				oCmdBizDateDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdBizDateDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdBizDateDetails);			
				oDbAdptr.Fill(dsBizDateDetails,"BizDateDetails");
				TotalRecs = System.Int32.Parse(oCmdBizDateDetails.Parameters["@TotalRecs"].Value.ToString()); 
				return dsBizDateDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}



		public System.Data.DataSet AutoBODEODForHolidayNSDL(ref int iReturnType,string UserID)
		{
			DataSet dsResult= new DataSet();
			SqlCommand sqlCmd = new SqlCommand(); 
			System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );  					 				

			try
			{
				string strqry="";
		
				DateTime currentDate = new DateTime();		
				currentDate = System.DateTime.Parse(DateTime.Today.ToString(),format);			
				Guid Guid1 = Guid.NewGuid();
				String ProcessId = Guid1.ToString();
				

				sqlCmd.CommandText="PRC_BOS_AUTOEODFORDPHOLIDAY";
				sqlCmd.CommandType=CommandType.StoredProcedure;
				sqlCmd.Connection=this.mConnNSDL;
				SqlDataAdapter dtApt=new SqlDataAdapter (sqlCmd);
				
				sqlCmd.Parameters.Add(new SqlParameter("@ProcessId",SqlDbType.VarChar,40));												
				sqlCmd.Parameters["@ProcessId"].Value = ProcessId;	
				sqlCmd.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));												
				sqlCmd.Parameters["@UserId"].Value = UserID;
				
				sqlCmd.Parameters.Add(new SqlParameter("@date",SqlDbType.DateTime));				
				sqlCmd.Parameters["@date"].Value = currentDate;			
			
				SqlParameter RetVal = new SqlParameter("@RETVAL",SqlDbType.Int);
				RetVal.Direction  = ParameterDirection.Output ; 
				sqlCmd.Parameters.Add(RetVal);
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(sqlCmd);			
				oDbAdptr.Fill(dsResult,"RESPONSE");
				iReturnType = (int)sqlCmd.Parameters["@RetVal"].Value;
				sqlCmd.Dispose();
				return dsResult;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message+ex.StackTrace ;
				sqlCmd.Dispose();
				return (null);
			}
		}

		public System.Data.DataSet BODProcess(string ProcessId,System.DateTime ocurrentDate,string sContinueFlag,string UserId,ref int iReturnType)
		{            
			DataSet Response = new DataSet();
			SqlCommand oCmd = new SqlCommand(); 
			try
			{	
				SqlConnection nwconnect = this.NSDLDataConnection;
				oCmd = new SqlCommand("BODProcess",nwconnect);
				oCmd.CommandType =CommandType.StoredProcedure;
				oCmd.CommandTimeout = 0;


				oCmd.Parameters.Add(new SqlParameter("@ProcessId",SqlDbType.VarChar,40));												
				oCmd.Parameters["@ProcessId"].Value = ProcessId;	
				oCmd.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));												
				oCmd.Parameters["@UserId"].Value = UserId;
				
				oCmd.Parameters.Add(new SqlParameter("@date",SqlDbType.DateTime));				
				oCmd.Parameters["@date"].Value = ocurrentDate;			
				oCmd.Parameters.Add(new SqlParameter("@flgContinue",SqlDbType.Char));												
				oCmd.Parameters["@flgContinue"].Value = sContinueFlag;
				SqlParameter RetVal = new SqlParameter("@RetVal",SqlDbType.Int);
				RetVal.Direction  = ParameterDirection.ReturnValue ; 
				oCmd.Parameters.Add(RetVal);
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(Response,"RESPONSE");
				iReturnType = (int)oCmd.Parameters["@RetVal"].Value;
				oCmd.Dispose();
				return (Response);
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				oCmd.Dispose();
				return (null);
			}
			
		}
		public System.Data.DataSet EODProcess(string ProcessId,System.DateTime ocurrentDate,string sContinueFlag,string UserId,ref int iReturnType)
		{	
	
			DataSet Response = new DataSet();
			SqlCommand oCmd = new SqlCommand(); 
			try
			{	
				SqlConnection nwconnect = this.NSDLDataConnection;
				oCmd = new SqlCommand("EODProcess",nwconnect);
				oCmd.CommandType =CommandType.StoredProcedure;
				oCmd.CommandTimeout = 0;
				/*
							//	oCmd.Parameters.Add(new SqlParameter("@date",SqlDbType.DateTime));												
							//	oCmd.Parameters["@date"].Value = ocurrentDate;
								ocurrentDate = new DateTime(2003,11,03); 
								oCmd.Parameters.Add(new SqlParameter("@date",SqlDbType.VarChar ));												
								oCmd.Parameters["@date"].Value = ocurrentDate.ToString("yyyy-MM-dd") ;	
		
								oCmd.Parameters.Add(new SqlParameter("@skip",SqlDbType.Char));												
								oCmd.Parameters["@skip"].Value = 'N';	
		
								oCmd.Parameters.Add(new SqlParameter("@flgContinue",SqlDbType.Char));
								oCmd.Parameters["@flgContinue"].Value = sContinueFlag;
				
								SqlParameter RetVal = new SqlParameter("@RetVal",SqlDbType.Int);
								RetVal.Direction  = ParameterDirection.ReturnValue ; 				
								oCmd.Parameters.Add(RetVal);
							*/	
				System.Data.SqlClient.SqlParameter oParam; 
				
				oParam = new System.Data.SqlClient.SqlParameter();				
				oParam.SqlDbType = System.Data.SqlDbType.DateTime;
				oParam.Size = 10;
				oParam.ParameterName = "@date";
				oParam.Value = ocurrentDate;//ocurrentDate.ToString("yyyy-MM-dd");				
				oCmd.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();				
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 1;
				oParam.ParameterName = "@skip";
				oParam.Value = 'N';				
				//oCmd.Parameters.Add(oParam);
 
				oParam = new System.Data.SqlClient.SqlParameter();				
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 1;
				oParam.ParameterName = "@flgContinue";
				oParam.Value = sContinueFlag;				
				oCmd.Parameters.Add(oParam);

				SqlParameter RetVal = new SqlParameter("@RetVal",SqlDbType.Int);
				RetVal.Direction  = ParameterDirection.ReturnValue ; 				
				oCmd.Parameters.Add(RetVal);

				oCmd.Parameters.Add(new SqlParameter("@ProcessId",SqlDbType.VarChar,40));												
				oCmd.Parameters["@ProcessId"].Value = ProcessId;	
				oCmd.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));												
				oCmd.Parameters["@UserId"].Value = UserId;


				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(Response,"RESPONSE");
				iReturnType = (int)oCmd.Parameters["@RetVal"].Value;
				this.EODChkResponse = iReturnType;
				oCmd.Dispose(); 
				return (Response);
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				this.EODChkResponse = 0;
				oCmd.Dispose(); 
				return (null);
			}
		}
		public System.Data.DataSet EODSkip(System.DateTime ocurrentDate,string sContinueFlag,ref int iReturnType)
		{

			DataSet Response = new DataSet();
			try
			{	
				SqlConnection nwconnect = this.NSDLDataConnection;
				SqlCommand oCmd = new SqlCommand("EODProcess",nwconnect);
				oCmd.CommandType =CommandType.StoredProcedure;
				oCmd.CommandTimeout = 0;
				
				oCmd.Parameters.Add(new SqlParameter("@date",SqlDbType.DateTime));				
				oCmd.Parameters["@date"].Value = ocurrentDate;		
				
				oCmd.Parameters.Add(new SqlParameter("@skip",SqlDbType.Char));												
				oCmd.Parameters["@skip"].Value = 'Y';			
				oCmd.Parameters.Add(new SqlParameter("@flgContinue",SqlDbType.Char));
				oCmd.Parameters["@flgContinue"].Value = sContinueFlag;
				SqlParameter RetVal = new SqlParameter("@RetVal",SqlDbType.Int);
				RetVal.Direction  = ParameterDirection.ReturnValue ; 
				oCmd.Parameters.Add(RetVal);
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(Response,"RESPONSE");
				iReturnType = (int)oCmd.Parameters["@RetVal"].Value;
				return (Response);
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return (null);
			}
		}
		
		public System.Data.DataSet getBranchDetails(string BranchCode,string BranchName ,string UserId,ref int TotalRec,int CurrentPage,int PageSize)
		{
			if(BranchCode.Trim()=="") { BranchCode="%";}
			if(BranchName.Trim()=="") { BranchName="%";}
			
			BranchCode=BranchCode.Replace('?','_');
			BranchName =BranchName.Replace('?','_');
			BranchCode=BranchCode.Replace('*','%');
			BranchName=BranchName.Replace('*','%');
			BranchCode=BranchCode.Replace("'","");
			BranchName=BranchName.Replace("'","");
			try
			{
				DataSet DSBranchDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdBranchDetails = new SqlCommand("SearchBranchByPAge",nwconnect);
				oCmdBranchDetails.CommandType =CommandType.StoredProcedure;

							
				oCmdBranchDetails.Parameters.Add(new SqlParameter("@BranchCode",SqlDbType.VarChar,6));
				oCmdBranchDetails.Parameters.Add(new SqlParameter("@BranchName",SqlDbType.VarChar ,35));
				oCmdBranchDetails.Parameters.Add(new SqlParameter("@UserId",SqlDbType.Char  ,8));
				oCmdBranchDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdBranchDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdBranchDetails.Parameters.Add(outParameter);
							
				
				oCmdBranchDetails.Parameters["@BranchCode"].Value =BranchCode;	
				oCmdBranchDetails.Parameters["@BranchName"].Value =BranchName;	
				oCmdBranchDetails.Parameters["@UserId"].Value = UserId ;
				oCmdBranchDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdBranchDetails.Parameters["@PageSize"].Value = PageSize;			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdBranchDetails);			
				oDbAdptr.Fill(DSBranchDetails,"BRANCH_MASTER");
				TotalRec = System.Int32.Parse( oCmdBranchDetails.Parameters["@TotalRecs"].Value.ToString() )  ;			
				return DSBranchDetails;}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		} 	
		public string getBranchName(string sBranchCode)
		{
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			string retVal = "";
			try
			{
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.mConnNSDL ;		
				oComm.CommandText = "SELECT BRANCH_NAME FROM "
					+" BRANCH_MASTER WHERE BRANCH_CODE = @BRANCH_CODE";
				System.Data.SqlClient.SqlParameter oParam 
					= new System.Data.SqlClient.SqlParameter();				
				oParam.SqlDbType = System.Data.SqlDbType.Char;
				oParam.Size = 6;
				oParam.Value = sBranchCode;				
				oParam.ParameterName = "@BRANCH_CODE";
				oComm.Parameters.Add(oParam); 
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{	
					retVal = oReader["BRANCH_NAME"].ToString();					
				}
				
			}
			catch(Exception ex)
			{
				if(oReader != null)
					oReader.Close(); 
				return retVal;
				retVal = "";
				this.mLastError = ex.Message;
			}
			if(oReader != null)
				oReader.Close(); 
			return retVal;
		}

		/// <summary>
		/// 
		/// </summary>
		/// <param name="sBranchCode"></param>
		/// <returns></returns>
		public string getBranchDefaultBankBranchCode(string sBranchCode)
		{
			System.Data.SqlClient.SqlDataReader oReader = null ;				
			string retVal = "";
			try
			{
				SqlCommand oComm = new SqlCommand();     							 	
				oComm.Connection = this.mConnNSDL;		
				oComm.CommandText = "SELECT right(replicate('0',6)+rtrim(BANK_BRANCH_CODE),6) 'BANK_BRANCH_CODE' FROM "
					+" BRANCH_MASTER WHERE BRANCH_CODE = @BRANCH_CODE";
				System.Data.SqlClient.SqlParameter oParam 
					= new System.Data.SqlClient.SqlParameter();				
				oParam.SqlDbType = System.Data.SqlDbType.Char;
				oParam.Size = 6;
				oParam.Value = sBranchCode;				
				oParam.ParameterName = "@BRANCH_CODE";
				oComm.Parameters.Add(oParam); 
				oReader   = oComm.ExecuteReader();
				while (oReader.Read())
				{				
					retVal = oReader["BANK_BRANCH_CODE"].ToString();
				}
			}
			catch(Exception ex)
			{
				retVal = "";
				this.mLastError = ex.Message;
			}
			if(oReader != null)
				oReader.Close(); 
			return retVal;
			 
		} 
		public bool SaveBulkClientGroupDetails(string strCSVClient,string strOpMode,string strUserId)
		{
			try
			{
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdGroupDetails = new SqlCommand("PRC_MapClientsToGroups",nwconnect);
				oCmdGroupDetails.CommandType =CommandType.StoredProcedure; 
				
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@CSVClients",SqlDbType.VarChar,8000 ));
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@OpMode",SqlDbType.VarChar,2 ));
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@UserID",SqlDbType.VarChar,8 ));																		
				
				if(strCSVClient != "")
					oCmdGroupDetails.Parameters["@CSVClients"].Value = strCSVClient;	
				else
					oCmdGroupDetails.Parameters["@CSVClients"].Value = System.DBNull.Value;	
				
				if(strOpMode != "")
					oCmdGroupDetails.Parameters["@OpMode"].Value = strOpMode;
					
				if(strUserId != "")
					oCmdGroupDetails.Parameters["@UserID"].Value = strUserId;	
				
				SqlParameter outParameter = new SqlParameter("@RetValue",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdGroupDetails.Parameters.Add(outParameter);	
				
				SqlParameter outParamMsg = new SqlParameter("@RetMsg",SqlDbType.VarChar,255);
				outParamMsg.Direction = ParameterDirection.Output; 
				oCmdGroupDetails.Parameters.Add(outParamMsg);
				
				oCmdGroupDetails.ExecuteNonQuery();
				int iRetVal = System.Int32.Parse(oCmdGroupDetails.Parameters["@RetValue"].Value.ToString()); 
				if(iRetVal == 1)
				{
					this.mLastError = oCmdGroupDetails.Parameters["@RetMsg"].Value.ToString();
					return false;
				}
				else
				{
					this.mLastMessage = oCmdGroupDetails.Parameters["@RetMsg"].Value.ToString();
					return true;
				}			
			}
			catch(Exception ex)
			{
			  this.mLastError = ex.Message;
			  return false;
			}
		} 
		public System.Data.DataSet ManageInterestCalculationConfig(string sAllowIntCharging,decimal dInterestRate, string sFreq,
				int iGracePeriod,decimal dMinAmtForIntCharging, string sExcludeIntOnInt,string sUserId, string sOpMode)
		{			
						
			try
			{
				DataSet dsInterestConfigDtls = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdInterestConfig = new SqlCommand("PRC_Manage_InterestConfig",nwconnect);
				oCmdInterestConfig.CommandType =CommandType.StoredProcedure; 
				oCmdInterestConfig.CommandTimeout = 0;
				
				oCmdInterestConfig.Parameters.Add(new SqlParameter("@AllowIntCharging",SqlDbType.VarChar,1 ));
				oCmdInterestConfig.Parameters.Add(new SqlParameter("@InterestRate",SqlDbType.Decimal));																		
				oCmdInterestConfig.Parameters.Add(new SqlParameter("@Frequency",SqlDbType.VarChar,10));
				oCmdInterestConfig.Parameters.Add(new SqlParameter("@GracePeriod",SqlDbType.Int));																
				oCmdInterestConfig.Parameters.Add(new SqlParameter("@MinAmtForIntCharging",SqlDbType.Decimal));
				oCmdInterestConfig.Parameters.Add(new SqlParameter("@ExcludeIntOnInt",SqlDbType.VarChar,1));
				oCmdInterestConfig.Parameters.Add(new SqlParameter("@OpMode",SqlDbType.VarChar,1 ));				
				oCmdInterestConfig.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
							
				SqlParameter outParameter = new SqlParameter("@RetVal",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdInterestConfig.Parameters.Add(outParameter);				
				
				SqlParameter outParameter1 = new SqlParameter("@RetMsg",SqlDbType.VarChar,255);
				outParameter1.Direction = ParameterDirection.Output; 
				oCmdInterestConfig.Parameters.Add(outParameter1);		
				
				
				oCmdInterestConfig.Parameters["@AllowIntCharging"].Value = sAllowIntCharging;
				oCmdInterestConfig.Parameters["@ExcludeIntOnInt"].Value  = sExcludeIntOnInt;
				oCmdInterestConfig.Parameters["@InterestRate"].Value	 = dInterestRate;
				
				oCmdInterestConfig.Parameters["@Frequency"].Value		 = sFreq;
				oCmdInterestConfig.Parameters["@GracePeriod"].Value		 = iGracePeriod;
				oCmdInterestConfig.Parameters["@MinAmtForIntCharging"].Value= dMinAmtForIntCharging;
				
				if(sOpMode != "")
					oCmdInterestConfig.Parameters["@OpMode"].Value			 = sOpMode;
				else
					oCmdInterestConfig.Parameters["@OpMode"].Value			 = System.DBNull.Value;
					
				oCmdInterestConfig.Parameters["@UserId"].Value			 = sUserId;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdInterestConfig);			
				oDbAdptr.Fill(dsInterestConfigDtls,"INTCALCONFIG");
				int iRetVal = 0;
				string sRetMsg = "";
				
				if(oCmdInterestConfig.Parameters["@RetVal"].Value != System.DBNull.Value)
				 iRetVal    = System.Int32.Parse(oCmdInterestConfig.Parameters["@RetVal"].Value.ToString()); 
				 
				if(oCmdInterestConfig.Parameters["@RetMsg"].Value != System.DBNull.Value) 
				 sRetMsg = oCmdInterestConfig.Parameters["@RetMsg"].Value.ToString(); 
				 
				if(iRetVal == 1)
				{
					this.mLastError = sRetMsg;					
					this.mLastMessage = "";
				}
				else
				{
					this.mLastMessage = sRetMsg;					
					this.mLastError   =  "";
				}
				return dsInterestConfigDtls;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
	/// Method to get Bulk Group Details.
		public System.Data.DataSet getBulkGroupDetails(string sGroupId,string sGroupName,string sClientID,
			string sClientName,string sStatus, DateTime dActivationFromDate, DateTime dActivationToDate,
			string sIncludePAN,ref int TotalRecords ,int CurrentPage,int PageSize)
		{					
			if(sGroupId =="") { sGroupId ="%";}
			sGroupId = sGroupId.Replace('?','_');			
			sGroupId = sGroupId.Replace('*','%');            
			sGroupId = sGroupId.Replace("'","");
			
			if(sGroupName =="") { sGroupName ="%";}
			sGroupName = sGroupName.Replace('?','_');			
			sGroupName = sGroupName.Replace('*','%');            
			sGroupName = sGroupName.Replace("'","");			

			if(sClientID =="") { sClientID="%";}
			sClientID = sClientID.Replace('?','_');			
			sClientID = sClientID.Replace('*','%');            
			sClientID = sClientID.Replace("'","");

			if(sClientName == "") { sClientName = "%";}
			sClientName = sClientName.Replace('?','_');			
			sClientName = sClientName.Replace('*','%');            
			sClientName = sClientName.Replace("'","");
			
			
			try
			{
				DataSet dsBulkGroupDtls = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdGroupDetails = new SqlCommand("PRC_SearchMatchingAddressDetails",nwconnect);
				oCmdGroupDetails.CommandType =CommandType.StoredProcedure; 
				oCmdGroupDetails.CommandTimeout = 0;
				
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@ActivationDateFrom",SqlDbType.DateTime ));
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@ActivationDateTo",SqlDbType.DateTime ));																		
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@GroupId",SqlDbType.Int ));
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@GroupName",SqlDbType.VarChar,135 ));																
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int));
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@ClientName",SqlDbType.VarChar,135));
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@Status",SqlDbType.VarChar ));
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@IncludePANInGrouping",SqlDbType.Char,1));

				oCmdGroupDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdGroupDetails.Parameters.Add(outParameter);	
				
				if(dActivationFromDate != System.DateTime.MinValue)
					oCmdGroupDetails.Parameters["@ActivationDateFrom"].Value = dActivationFromDate;	
				else
					oCmdGroupDetails.Parameters["@ActivationDateFrom"].Value = System.DBNull.Value;
				if(dActivationToDate != System.DateTime.MinValue)
					oCmdGroupDetails.Parameters["@ActivationDateTo"].Value   = dActivationToDate; 
				else
					oCmdGroupDetails.Parameters["@ActivationDateTo"].Value   = System.DBNull.Value;
				if(sGroupId != "%")
					oCmdGroupDetails.Parameters["@GroupId"].Value		     = int.Parse(sGroupId);
				else
					oCmdGroupDetails.Parameters["@GroupId"].Value		     = System.DBNull.Value;
				if(sGroupName != "%")
					oCmdGroupDetails.Parameters["@GroupName"].Value			 = sGroupName;											
				else
					oCmdGroupDetails.Parameters["@GroupName"].Value			 = System.DBNull.Value;
				if(sClientID != "%")
					oCmdGroupDetails.Parameters["@ClientId"].Value			 = int.Parse(sClientID);
				else
					oCmdGroupDetails.Parameters["@ClientId"].Value			 = System.DBNull.Value;
				if(sClientName != "%")
					oCmdGroupDetails.Parameters["@ClientName"].Value		 = sClientName; 								
				else
					oCmdGroupDetails.Parameters["@ClientName"].Value		 = System.DBNull.Value;
					
				oCmdGroupDetails.Parameters["@Status"].Value				 = sStatus; 
	
				oCmdGroupDetails.Parameters["@IncludePANInGrouping"].Value	 = sIncludePAN; 
				
				oCmdGroupDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdGroupDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroupDetails);			
				oDbAdptr.Fill(dsBulkGroupDtls,"GROUPS");
				TotalRecords = System.Int32.Parse(oCmdGroupDetails.Parameters["@TotalRecs"].Value.ToString()); 
				return dsBulkGroupDtls;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		public System.Data.DataSet getGroupDetails(string GroupName,string GroupId,string GroupHead,
			string ClientID,string ClientName,ref int TotalRecords ,int CurrentPage,int PageSize)
		{
			
			if(GroupName=="") { GroupName="%";}
			GroupName=GroupName.Replace('?','_');			
			GroupName=GroupName.Replace('*','%');            
			GroupName=GroupName.Replace("'","");			

			if(GroupHead=="") { GroupHead="%";}
			GroupHead=GroupHead.Replace('?','_');			
			GroupHead=GroupHead.Replace('*','%');            
			GroupHead=GroupHead.Replace("'","");
			
			if(GroupId=="") { GroupId="%";}
			GroupId=GroupId.Replace('?','_');			
			GroupId=GroupId.Replace('*','%');            
			GroupId=GroupId.Replace("'","");

			if(ClientID=="") { ClientID="%";}
			ClientID=ClientID.Replace('?','_');			
			ClientID=ClientID.Replace('*','%');            
			ClientID=ClientID.Replace("'","");

			if(ClientName=="") { ClientName="%";}
			ClientName=ClientName.Replace('?','_');			
			ClientName=ClientName.Replace('*','%');            
			ClientName=ClientName.Replace("'","");
			
			
			try
			{
				DataSet DSBoGroupDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdGroupDetails = new SqlCommand("SearchGroupDetailsByPage",nwconnect);
				oCmdGroupDetails.CommandType =CommandType.StoredProcedure; 
			
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@Description",SqlDbType.VarChar ));																
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@GroupHead",SqlDbType.VarChar ));
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@GroupId",SqlDbType.VarChar ));

				oCmdGroupDetails.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.VarChar,8 ));
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@ClientName",SqlDbType.VarChar,135));

				oCmdGroupDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdGroupDetails.Parameters.Add(outParameter);	
				
				oCmdGroupDetails.Parameters["@Description"].Value =GroupName;	
				oCmdGroupDetails.Parameters["@GroupHead"].Value = GroupHead; 								
				oCmdGroupDetails.Parameters["@ClientId"].Value = ClientID;
				oCmdGroupDetails.Parameters["@ClientName"].Value = ClientName; 								
				oCmdGroupDetails.Parameters["@GroupId"].Value = GroupId;
				oCmdGroupDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdGroupDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroupDetails);			
				oDbAdptr.Fill(DSBoGroupDetails,"GROUP_MASTER");
				TotalRecords = System.Int32.Parse(oCmdGroupDetails.Parameters["@TotalRecs"].Value.ToString()); 
				return DSBoGroupDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		public System.Data.DataSet getGroupDetails(string GroupName,ref int TotalRecords ,int CurrentPage,int PageSize)
		{
			
			if(GroupName=="") { GroupName="%";}
			GroupName=GroupName.Replace('?','_');			
			GroupName=GroupName.Replace('*','%');

			GroupName=GroupName.Replace("'","");			
			
			try
			{
				DataSet DSBoGroupDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdGroupDetails = new SqlCommand("SearchGroupDetailsByPage",nwconnect);
				oCmdGroupDetails.CommandType =CommandType.StoredProcedure; 
			
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@Description",SqlDbType.VarChar ));												
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdGroupDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdGroupDetails.Parameters.Add(outParameter);		
				
							
				
				

				oCmdGroupDetails.Parameters["@Description"].Value =GroupName;	
				oCmdGroupDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdGroupDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroupDetails);			
				oDbAdptr.Fill(DSBoGroupDetails,"GROUP_MASTER");
				TotalRecords = System.Int32.Parse(oCmdGroupDetails.Parameters["@TotalRecs"].Value.ToString()); 
				return DSBoGroupDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		public System.Data.DataSet getBoClientDetails(string AcctId,string ClientId,string ShortName,string FirstHolderName,int BnfcryStatusCode,bool ind,bool corp ,bool cm ,string User,string TradingId,string BankAcctNo,string MobileNo,string EmailId,ref int TotalRecords ,int CurrentPage,int PageSize)
		{
			if(AcctId=="") { AcctId="%";}
			if(ClientId=="") { ClientId="%";}
			if(ShortName=="") { ShortName="%";}
			if(FirstHolderName=="") {FirstHolderName ="%";}

			AcctId=AcctId.Replace('?','_');
			ClientId=ClientId.Replace('?','_');
			ShortName=ShortName.Replace('?','_');
			FirstHolderName=FirstHolderName.Replace('?','_');

			AcctId=AcctId.Replace('*','%');
			ClientId=ClientId.Replace('*','%'); 
			ShortName=ShortName.Replace('*','%');
			FirstHolderName=FirstHolderName.Replace('*','%');

			AcctId=AcctId.Replace("'","");
			ClientId=ClientId.Replace("'","");
			ShortName=ShortName.Replace("'","");
			FirstHolderName=FirstHolderName.Replace("'","");
			try
			{
				DataSet DSBoCleintDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdBoCleintDetails = new SqlCommand("SearchBoClientDetailsByPage",nwconnect);
				oCmdBoCleintDetails.CommandType =CommandType.StoredProcedure;
				oCmdBoCleintDetails.CommandTimeout = 10000;

				//BnfcryStatusCode
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@AcctId",SqlDbType.VarChar, 14));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.VarChar, 14));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@ShortName",SqlDbType.VarChar, 16));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@FirstHolderName",SqlDbType.VarChar,140));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@Status",SqlDbType.Int));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@ind",SqlDbType.Int));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@corp",SqlDbType.Int));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@cm",SqlDbType.Int));

				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@User",SqlDbType.VarChar, 8));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@BankAcctNo",SqlDbType.VarChar, 16));
                oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@MobileNo", SqlDbType.VarChar, 13));
                oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@EmailId", SqlDbType.VarChar, 50));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@TradingId",SqlDbType.VarChar, 10));

				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdBoCleintDetails.Parameters.Add(outParameter);

				


				oCmdBoCleintDetails.Parameters["@AcctId"].Value = AcctId;
				oCmdBoCleintDetails.Parameters["@ClientId"].Value =ClientId;			
				oCmdBoCleintDetails.Parameters["@ShortName"].Value =ShortName;	
				oCmdBoCleintDetails.Parameters["@FirstHolderName"].Value =FirstHolderName;	
				oCmdBoCleintDetails.Parameters["@Status"].Value = BnfcryStatusCode;
				

				if (ind)
					oCmdBoCleintDetails.Parameters["@ind"].Value =1;	
				else
					oCmdBoCleintDetails.Parameters["@ind"].Value =0;	

				if (corp)
					oCmdBoCleintDetails.Parameters["@corp"].Value =1;	
				else 
					oCmdBoCleintDetails.Parameters["@corp"].Value =0;	

				if(cm)
					oCmdBoCleintDetails.Parameters["@cm"].Value =1;	
				else 
					oCmdBoCleintDetails.Parameters["@cm"].Value =0;	

				
				oCmdBoCleintDetails.Parameters["@User"].Value =User;
				if(BankAcctNo != "")
				{
					oCmdBoCleintDetails.Parameters["@BankAcctNo"].Value = BankAcctNo;
				}
				else
				{
					oCmdBoCleintDetails.Parameters["@BankAcctNo"].Value = System.DBNull.Value;
				}
                if(MobileNo !="")
                {
                    oCmdBoCleintDetails.Parameters["@MobileNo"].Value = MobileNo;
                }
                else
                {
                    oCmdBoCleintDetails.Parameters["@MobileNo"].Value = System.DBNull.Value;
                }
                if(EmailId !="")
                {
                    oCmdBoCleintDetails.Parameters["@EmailId"].Value = EmailId;
                }
                else
                {
                    oCmdBoCleintDetails.Parameters["@EmailId"].Value = System.DBNull.Value;
                }
				if(TradingId != "")
				{
					oCmdBoCleintDetails.Parameters["@TradingId"].Value = TradingId;
				}
				else
				{
					oCmdBoCleintDetails.Parameters["@TradingId"].Value = System.DBNull.Value;
				}

				oCmdBoCleintDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdBoCleintDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdBoCleintDetails);			
				oDbAdptr.Fill(DSBoCleintDetails,"BO_CLIENT_MASTER");
				TotalRecords = System.Int32.Parse(oCmdBoCleintDetails.Parameters["@TotalRecs"].Value.ToString()); 
				return DSBoCleintDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		  
		public System.Data.DataSet getPledgeClosureConfInsts(string pledgeNum,
			string dpId,int BoStatus,int DpmStatus,
			string User,ref int TotalRecords ,int CurrentPage,int PageSize)
		{

			pledgeNum = pledgeNum.Replace('?','_');		
			dpId  = dpId.Replace('?','_');	

			pledgeNum = pledgeNum.Replace('*','%') ;
			dpId = dpId.Replace('*','%') ;

			pledgeNum = pledgeNum.Replace("'",""); 			
			dpId = dpId.Replace("'",""); 
            
			//if(pledgeNum.Trim() == "")
			//pledgeNum = "%" ; 			
			if (dpId.Trim() == "" )
				dpId =  "%" ; 
			try
			{
				DataSet DSPledgeDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmd = new SqlCommand("getPledgeClosureConfInst",nwconnect);
				oCmd.CommandType =CommandType.StoredProcedure;						

				oCmd.Parameters.Add(new SqlParameter("@PLEDGE_NO",SqlDbType.BigInt));
				oCmd.Parameters.Add(new SqlParameter("@DP_ID",SqlDbType.VarChar,8));	
				oCmd.Parameters.Add(new SqlParameter("@BO_STATUS",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@DPM_STATUS",SqlDbType.Int));								
				oCmd.Parameters.Add(new SqlParameter("@SESSIONUSER",SqlDbType.NChar,8));
				oCmd.Parameters.Add(new SqlParameter("@CURRENTPAGE",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@PAGESIZE",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TOTALRECS",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);	
				if (BoStatus == -1 || BoStatus == 0 )		
					oCmd.Parameters["@BO_STATUS"].Value = System.DBNull.Value;
				else 
					oCmd.Parameters["@BO_STATUS"].Value = BoStatus ;

				if(DpmStatus == -1 || DpmStatus == 0)
					oCmd.Parameters["@DPM_STATUS"].Value = System.DBNull.Value ;			
				else 
					oCmd.Parameters["@DPM_STATUS"].Value = DpmStatus  ;			

				if(pledgeNum.Trim().Length <= 0)
				{
					oCmd.Parameters["@PLEDGE_NO"].Value = System.DBNull.Value;	
				}
				else
				{
					oCmd.Parameters["@PLEDGE_NO"].Value = pledgeNum;	
				}
				if(dpId.Trim().Length <= 0)
				{
					oCmd.Parameters["@DP_ID"].Value = System.DBNull.Value;	
				}
				else
				{
					oCmd.Parameters["@DP_ID"].Value = dpId;	
				}

				oCmd.Parameters["@SESSIONUSER"].Value = User;	
				//oCmd.Parameters["@CURRENTPAGE"].Value = CurrentPage;	
				//oCmd.Parameters["@PAGESIZE"].Value = PageSize ;				
				oCmd.Parameters["@CURRENTPAGE"].Value = CurrentPage ;
				oCmd.Parameters["@PAGESIZE"].Value = PageSize ;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(DSPledgeDetails,"INST_PLEDGE_MASTER");
				TotalRecords = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString()); 
				return DSPledgeDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public System.Data.DataSet getPledgeInsts(string pledgeNum,
			string dpId, string InstType, int BoStatus,int DpmStatus,string Closure_Type,
			string User,ref int TotalRecords ,int CurrentPage,int PageSize)
		{
			

			pledgeNum = pledgeNum.Replace('?','_');		
			dpId  = dpId.Replace('?','_');	

			pledgeNum = pledgeNum.Replace('*','%') ;
			dpId = dpId.Replace('*','%') ;

			pledgeNum = pledgeNum.Replace("'",""); 			
			dpId = dpId.Replace("'",""); 
            
			//if(pledgeNum.Trim() == "")
			// pledgeNum = "%" ; 			
			if (dpId.Trim() == "" )
				dpId =  "%" ; 
			try
			{
				DataSet DSPledgeDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmd = new SqlCommand("getPledgeInstruction",nwconnect);
				oCmd.CommandType =CommandType.StoredProcedure;						

				oCmd.Parameters.Add(new SqlParameter("@PLEDGE_NO",SqlDbType.BigInt));
				oCmd.Parameters.Add(new SqlParameter("@DP_ID",SqlDbType.VarChar,8));	
				oCmd.Parameters.Add(new SqlParameter("@INST_TYPE",SqlDbType.VarChar,2));	

				oCmd.Parameters.Add(new SqlParameter("@BO_STATUS",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@DPM_STATUS",SqlDbType.Int));								
				oCmd.Parameters.Add(new SqlParameter("@CLOSURE_TYPE",SqlDbType.VarChar,1));
				oCmd.Parameters.Add(new SqlParameter("@SESSIONUSER",SqlDbType.NChar,8));
				oCmd.Parameters.Add(new SqlParameter("@CURRENTPAGE",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@PAGESIZE",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TOTALRECS",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);	
				if (BoStatus == -1 || BoStatus == 0 )		
					oCmd.Parameters["@BO_STATUS"].Value = System.DBNull.Value;
				else 
					oCmd.Parameters["@BO_STATUS"].Value = BoStatus ;

				if(DpmStatus == -1 || DpmStatus == 0)
					oCmd.Parameters["@DPM_STATUS"].Value = System.DBNull.Value ;			
				else 
					oCmd.Parameters["@DPM_STATUS"].Value = DpmStatus  ;	
		
				oCmd.Parameters["@CLOSURE_TYPE"].Value = Closure_Type  ;	
				

				if(pledgeNum.Trim().Length <= 0)
				{
					oCmd.Parameters["@PLEDGE_NO"].Value = System.DBNull.Value;	
				}
				else
				{
					oCmd.Parameters["@PLEDGE_NO"].Value = System.Int64.Parse(pledgeNum);	
				}
				if(dpId.Trim().Length <= 0)
				{
					oCmd.Parameters["@DP_ID"].Value = System.DBNull.Value;	
				}
				else
				{
					oCmd.Parameters["@DP_ID"].Value = dpId;	
				}
				
				oCmd.Parameters["@INST_TYPE"].Value = InstType;

				oCmd.Parameters["@SESSIONUSER"].Value = User;	
				//oCmd.Parameters["@CURRENTPAGE"].Value = CurrentPage;	
				//oCmd.Parameters["@PAGESIZE"].Value = PageSize ;				
				oCmd.Parameters["@CURRENTPAGE"].Value = CurrentPage ;
				oCmd.Parameters["@PAGESIZE"].Value = PageSize ;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(DSPledgeDetails,"INST_PLEDGE_MASTER");
				TotalRecords = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString()); 
				return DSPledgeDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public System.Data.DataSet getPledgeInvConf(string pledgeNum,
			string dpId,int BoStatus,int DpmStatus,
			string User,ref int TotalRecords ,int CurrentPage,int PageSize)
		{

			pledgeNum = pledgeNum.Replace('?','_');		
			dpId  = dpId.Replace('?','_');	

			pledgeNum = pledgeNum.Replace('*','%') ;
			dpId = dpId.Replace('*','%') ;

			pledgeNum = pledgeNum.Replace("'",""); 			
			dpId = dpId.Replace("'",""); 
            
			//if(pledgeNum.Trim() == "")
			//	pledgeNum = "%" ; 			
			if (dpId.Trim() == "" )
				dpId =  "%" ; 
			try
			{
				DataSet DSPledgeDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmd = new SqlCommand("getPledgeInvConfirmation",nwconnect);
				oCmd.CommandType =CommandType.StoredProcedure;						

				oCmd.Parameters.Add(new SqlParameter("@PLEDGE_NO",SqlDbType.BigInt));
				oCmd.Parameters.Add(new SqlParameter("@DP_ID",SqlDbType.VarChar,8));	
				
				oCmd.Parameters.Add(new SqlParameter("@BO_STATUS",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@DPM_STATUS",SqlDbType.Int));								
				oCmd.Parameters.Add(new SqlParameter("@SESSIONUSER",SqlDbType.NChar,8));
				oCmd.Parameters.Add(new SqlParameter("@CURRENTPAGE",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@PAGESIZE",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TOTALRECS",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);	
				if (BoStatus == -1 || BoStatus == 0 )		
					oCmd.Parameters["@BO_STATUS"].Value = System.DBNull.Value;
				else 
					oCmd.Parameters["@BO_STATUS"].Value = BoStatus ;

				if(DpmStatus == -1 || DpmStatus == 0)
					oCmd.Parameters["@DPM_STATUS"].Value = System.DBNull.Value ;			
				else 
					oCmd.Parameters["@DPM_STATUS"].Value = DpmStatus  ;			

				if(pledgeNum.Trim() == "")
				{
					oCmd.Parameters["@PLEDGE_NO"].Value = System.DBNull.Value;	
				}
				else
				{
					oCmd.Parameters["@PLEDGE_NO"].Value = pledgeNum;	
				}
				if(dpId.Trim().Length <= 0)
				{
					oCmd.Parameters["@DP_ID"].Value = System.DBNull.Value;	
				}
				else
				{
					oCmd.Parameters["@DP_ID"].Value = dpId;	
				}

				oCmd.Parameters["@SESSIONUSER"].Value = User;	
				//oCmd.Parameters["@CURRENTPAGE"].Value = CurrentPage;	
				//oCmd.Parameters["@PAGESIZE"].Value = PageSize ;				
				oCmd.Parameters["@CURRENTPAGE"].Value = CurrentPage ;
				oCmd.Parameters["@PAGESIZE"].Value = PageSize ;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(DSPledgeDetails,"INST_PLEDGE_MASTER");
				TotalRecords = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString()); 
				return DSPledgeDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		
		

		public System.Data.DataSet getPledgeInitiateInsts(string pledgeNum,string Client_id,string User,ref int TotalRecords ,int CurrentPage,int PageSize)
		{
			pledgeNum = pledgeNum.Replace('?','_');		
			pledgeNum = pledgeNum.Replace('*','%') ;
			pledgeNum = pledgeNum.Replace("'",""); 			
			if(pledgeNum.Trim() == "") pledgeNum = "%" ;
			try
			{
				DataSet DSPledgeDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmd = new SqlCommand("getPledgeInitiateInstruction",nwconnect);
				oCmd.CommandType =CommandType.StoredProcedure;						
				oCmd.Parameters.Add(new SqlParameter("@PLEDGE_NO",SqlDbType.VarChar,15));
				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@CURRENTPAGE",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@PAGESIZE",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@SESSIONUSER",SqlDbType.NChar,8));
				SqlParameter outParameter = new SqlParameter("@TOTALRECS",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);	
				oCmd.Parameters["@PLEDGE_NO"].Value = pledgeNum;
	
				if(Client_id=="")
					oCmd.Parameters["@CLIENT_ID"].Value = DBNull.Value;
				else
					oCmd.Parameters["@CLIENT_ID"].Value = Client_id.ToString().ToString();

				oCmd.Parameters["@CURRENTPAGE"].Value = CurrentPage;	
				oCmd.Parameters["@PAGESIZE"].Value = PageSize ;
				oCmd.Parameters["@SESSIONUSER"].Value = User;	
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(DSPledgeDetails,"INST_PLEDGE_CLOSURE");
				TotalRecords = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString()); 
				return DSPledgeDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		public System.Data.DataSet getDocReqByPage(string acctType,string accountType,string accountSubType,int curentPage ,int pageSize , ref int TotRecs)
		{	
			try
			{
				DataSet dsDocReq = new DataSet();
				SqlConnection sConn = this.dataConnection ;
				SqlCommand oCmd = new SqlCommand("getDocReqByPage",sConn);
				oCmd.CommandType =CommandType.StoredProcedure;
				oCmd.Parameters.Add(new SqlParameter("@acctType",SqlDbType.VarChar));
				
				oCmd.Parameters.Add(new SqlParameter("@Acct_Sub_Type",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@BENF_Type",SqlDbType.Int));

				oCmd.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int));				
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);									

				if(""== accountType.Trim())
					oCmd.Parameters["@BENF_Type"].Value =  System.DBNull.Value;
				else 
					oCmd.Parameters["@BENF_Type"].Value = System.Int32.Parse(accountType);


				if(""== accountSubType.Trim())
					oCmd.Parameters["@Acct_Sub_Type"].Value =  System.DBNull.Value;
				else 
					oCmd.Parameters["@Acct_Sub_Type"].Value = System.Int32.Parse(accountSubType);


				oCmd.Parameters["@currentPage"].Value = curentPage;
				if(acctType.ToUpper().Equals("ALL"))
					oCmd.Parameters["@acctType"].Value = System.DBNull.Value;
				else
					oCmd.Parameters["@acctType"].Value = acctType;


				oCmd.Parameters["@pageSize"].Value = pageSize;							
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(dsDocReq,"ACCTOPENDOCS_MASTER");
				TotRecs = System.Int32.Parse( oCmd.Parameters["@TotalRecs"].Value .ToString())  ;	
				return dsDocReq;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		public System.Data.DataSet getInstRejectionByPage(string instType,int curentPage ,int pageSize , ref int TotRecs)
		{	
			try
			{
				DataSet dsRejRea  = new DataSet();
				SqlConnection sConn = this.dataConnection;
				SqlCommand oCmd = new SqlCommand("getInstRejectionByPage",sConn);
				oCmd.CommandType =CommandType.StoredProcedure;
				oCmd.Parameters.Add(new SqlParameter("@instType",SqlDbType.VarChar,2));
				oCmd.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int));				

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);							
				
				oCmd.Parameters["@InstType"].Value = instType;
				oCmd.Parameters["@currentPage"].Value = curentPage;
				oCmd.Parameters["@pageSize"].Value = pageSize;							
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(dsRejRea,"INST_REJ_REASONS");
				TotRecs = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString());	
				return dsRejRea;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public System.Data.DataSet getAcctRejectionByPage(int curentPage ,int pageSize , ref int TotRecs)
		{	
			try
			{
				DataSet dClientHold = new DataSet();
				SqlConnection sConn = this.dataConnection;
				SqlCommand oCmmdHold = new SqlCommand("getAcctRejectionByPage",sConn);
				oCmmdHold.CommandType =CommandType.StoredProcedure;
				oCmmdHold.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));
				oCmmdHold.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int));				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmmdHold.Parameters.Add(outParameter);									
				oCmmdHold.Parameters["@currentPage"].Value = curentPage;
				oCmmdHold.Parameters["@pageSize"].Value = pageSize;			
				oCmmdHold.Parameters["@TotalRecs"].Value = TotRecs;	
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmmdHold);										
				oDbAdptr.Fill(dClientHold,"ACCTS_REJ_REASONS");
				TotRecs  = System.Int32.Parse(oCmmdHold.Parameters["@TotalRecs"].Value.ToString());					
				return dClientHold;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
				
		
		public System.Data.DataSet getRejectionReasonMaster(int iInstType,	string User,ref int TotalRecords ,int CurrentPage,int PageSize)
		{
			#region Commented
			/*			pledgeNum = pledgeNum.Replace('?','_');		
						dpId  = dpId.Replace('?','_');	

						pledgeNum = pledgeNum.Replace('*','%') ;
						dpId = dpId.Replace('*','%') ;

						pledgeNum = pledgeNum.Replace("'",""); 			
						dpId = dpId.Replace("'",""); 
            
						if(pledgeNum.Trim() == "")
							pledgeNum = "%" ; 			
						if (dpId.Trim() == "" )
							dpId =  "%" ; */
			#endregion
			try
			{
				DataSet dsRejMst = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmd = new SqlCommand("getRejectionMasterDetailsByPage",nwconnect);
				oCmd.CommandType =CommandType.StoredProcedure;						

				oCmd.Parameters.Add(new SqlParameter("@INST_TYPE",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@CURRENTPAGE",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@PAGESIZE",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TOTALRECS",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);	
				oCmd.Parameters["@INST_TYPE"].Value = iInstType ;
				oCmd.Parameters["@CURRENTPAGE"].Value = CurrentPage;	
				oCmd.Parameters["@PAGESIZE"].Value = PageSize ;				
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(dsRejMst,"INST_PLEDGE_MASTER");
				TotalRecords = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString()); 
				return dsRejMst;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public bool UpdateCmBpCCIdDtlsCache(string XmlCache)
		{
			try
			{
				string strCom =	"Update CMBP_CCID_CACHE set CMBPCCCACHE = @CACHE where Cache_Type='CCBPCCMKT'";
				string strXml="";
				SqlCommand sqlCom = new SqlCommand(strCom,this.NSDLDataConnection);
				sqlCom.Parameters.Add(new SqlParameter("@CACHE",SqlDbType.Text));
				sqlCom.Parameters["@CACHE"].Value = XmlCache; 
				sqlCom.ExecuteNonQuery(); 
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return false;
			}
		}

		public bool UpdateCCMktDtlsCache(string XmlCache)
		{
			try
			{
				string strCom =	"Update CMBP_CCID_CACHE set CMBPCCCACHE = @CACHE where Cache_Type='CCMKT'";
				string strXml="";
				SqlCommand sqlCom = new SqlCommand(strCom,this.NSDLDataConnection);
				sqlCom.Parameters.Add(new SqlParameter("@CACHE",SqlDbType.Text));
				sqlCom.Parameters["@CACHE"].Value = XmlCache; 
				sqlCom.ExecuteNonQuery(); 
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return false;
			}
		}
		//28-08
		public string getKeyValue(string strKey)
		{
			try
			{
				string strCommand =	"SELECT VALUE FROM KEY_VALUE WHERE [KEY] = '" + strKey.Trim() + "'";
				string strValue="";
				SqlCommand sqlCom = new SqlCommand(strCommand,this.NSDLDataConnection);
				strValue = sqlCom.ExecuteScalar().ToString(); 
				return strValue;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		//end
		public string getCmBpCCIdDtlsCacheFromTable()
		{
			try
			{
				string strCom =	"SELECT CMBPCCCACHE FROM CMBP_CCID_CACHE  A JOIN KEY_VALUE B ON A.CACHE_TYPE = B.VALUE";
				string strXml="";
				SqlCommand sqlCom = new SqlCommand(strCom,this.NSDLDataConnection);
				strXml = sqlCom.ExecuteScalar().ToString(); 
				return strXml;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		public string getXmlCmBpCCIdDtls()
		{
			string strCom =	
				" select BP_ID, BP_NAME, CC_ID, DP_ID from BP_MASTER "+ 
				" where  BP_MASTER.bp_role_code = 1 and  BP_MASTER.bp_status_code = 1 "+
				" order by BP_MASTER.CC_ID ";
			string strXml="<CmBpCc>";
			SqlCommand sqlCom;
			SqlDataAdapter da;
			DataTable dtCmBp = new DataTable();
			try
			{
				sqlCom = new SqlCommand(strCom,this.NSDLDataConnection);
				da = new SqlDataAdapter(sqlCom);
				da.Fill(dtCmBp);
				
				string PrevCC = "";
				string CurrCc = "";
				for(int i = 0; i< dtCmBp.Rows.Count;i++)
				{
					CurrCc = dtCmBp.Rows[i]["CC_ID"].ToString();
					if(PrevCC != CurrCc)
					{
						if(PrevCC != "")
							strXml +="</Cc>";
						strXml +="<Cc Id=\""+dtCmBp.Rows[i]["CC_ID"]+"\">";
						CurrCc = dtCmBp.Rows[i]["CC_ID"].ToString();
						PrevCC = CurrCc;
					}
					strXml +="<Cmbp Id=\""+dtCmBp.Rows[i]["BP_ID"]+"\" />";
				}
				if(dtCmBp.Rows.Count <= 0)
				{
					strXml +="</CmBpCc>";
				}
				else
				{
					strXml +="</Cc></CmBpCc>";
				}
				
				return strXml;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		
		public string getXmlCmCcDtls()
		{
			string strCom =	
				" select CLIENT_ID,CC_ID from bo_client_master c join bp_master b on b.bp_id = c.bp_id "+
				" where c.beneficiary_category_code = 3 "+
				" and  c.beneficiary_status_code = 1 and  b.bp_role_code = 1 order by CC_ID ";
			string strXml="<CmCc>";
			SqlCommand sqlCom;
			SqlDataAdapter da;
			DataTable dtCmCc = new DataTable();
			try
			{
				sqlCom = new SqlCommand(strCom,this.NSDLDataConnection);
				da = new SqlDataAdapter(sqlCom);
				da.Fill(dtCmCc);
				
				string PrevCC ="";
				string CurrCc = "";
				//PrevCC = dtCmCc.Rows[0]["CC_ID"].ToString();
				for(int i = 0; i< dtCmCc.Rows.Count;i++)
				{
					CurrCc = dtCmCc.Rows[i]["CC_ID"].ToString();

					if(PrevCC != CurrCc)
					{
						if(PrevCC != "")
							strXml +="</Cc>";
						strXml +="<Cc Id=\""+dtCmCc.Rows[i]["CC_ID"]+"\">";
						//CurrCc = dtCmCc.Rows[i]["CC_ID"].ToString();
						PrevCC = dtCmCc.Rows[i]["CC_ID"].ToString();
						//PrevCC = CurrCc;
						//strXml +="<Cm Id=\""+dtCmCc.Rows[i]["CLIENT_ID"]+"\" />";
					}
					//CurrCc = dtCmCc.Rows[i]["CC_ID"].ToString();
					strXml +="<Cm Id=\""+dtCmCc.Rows[i]["CLIENT_ID"]+"\" />";
					
				}
				if(dtCmCc.Rows.Count <= 0)
				{
					strXml +="</CmCc>";
				}
				else
				{
					strXml +="</Cc></CmCc>";
				}
				return strXml;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public System.Data.DataSet getCMBPDetails(string BPId,string CMName,string DPId,int CurrentPage,int PageSize,ref int TotRecs)
		{
			if(BPId=="") { BPId="%";}
			if(CMName=="") { CMName="%";}
			if(DPId=="") { DPId="%";}
			

			BPId=BPId.Replace('?','_');
			CMName=CMName.Replace('?','_');
			DPId=DPId.Replace('?','_');
			
			
			BPId=BPId.Replace('*','%');
			CMName=CMName.Replace('*','%');
			DPId=DPId.Replace('*','%');
			
			BPId=BPId.Replace("'","");
			CMName=CMName.Replace("'","");
			DPId=DPId.Replace("'","");

			try
			{
				DataSet DSCMBP = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL ;
				SqlCommand oCmdCMBPDetails = new SqlCommand("SearchCMBPIdsByPage",nwconnect);
				oCmdCMBPDetails.CommandType =CommandType.StoredProcedure;

				oCmdCMBPDetails.Parameters.Add(new SqlParameter("@BPId",SqlDbType.NChar,12));
				oCmdCMBPDetails.Parameters.Add(new SqlParameter("@BPName",SqlDbType.NChar,140));				
				oCmdCMBPDetails.Parameters.Add(new SqlParameter("@DPId",SqlDbType.NChar,130));
				oCmdCMBPDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdCMBPDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdCMBPDetails.Parameters.Add(outParameter);


				oCmdCMBPDetails.Parameters["@BPId"].Value = BPId;
				oCmdCMBPDetails.Parameters["@BPName"].Value =CMName;		
				oCmdCMBPDetails.Parameters["@DPId"].Value = DPId;
				oCmdCMBPDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdCMBPDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdCMBPDetails);			
				oDbAdptr.Fill(DSCMBP,"CMBP_DETAILS");
				TotRecs = System.Int32.Parse( oCmdCMBPDetails.Parameters["@TotalRecs"].Value.ToString()) ;
				return DSCMBP;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		public System.Data.DataSet getDPDetails(string DPId,string DPName,int CurrentPage,int PageSize,ref int TotalRecs)
		{
			if(DPId=="") { DPId="%";}
			if(DPName=="") { DPName="%";}

			DPId=DPId.Replace('?','_');
			DPName=DPName.Replace('?','_');
			
			DPId=DPId.Replace('*','%');
			DPName=DPName.Replace('*','%');
			
			DPId=DPId.Replace("'","");
			DPName=DPName.Replace("'","");
			try
			{
				DataSet DSDP = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdDPDetails = new SqlCommand("SearchDPsByPage",nwconnect);
				oCmdDPDetails.CommandType =CommandType.StoredProcedure;
				oCmdDPDetails.Parameters.Add(new SqlParameter("@DPId",SqlDbType.NChar,12));
				oCmdDPDetails.Parameters.Add(new SqlParameter("@DPName",SqlDbType.NChar,140));
				oCmdDPDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdDPDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdDPDetails.Parameters.Add(outParameter);


				oCmdDPDetails.Parameters["@DPId"].Value = DPId;
				oCmdDPDetails.Parameters["@DPName"].Value =DPName;			
				oCmdDPDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdDPDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdDPDetails);			
				oDbAdptr.Fill(DSDP,"DP_DETAILS");
				TotalRecs=System.Int32.Parse(oCmdDPDetails.Parameters["@TotalRecs"].Value.ToString()) ;

				return DSDP;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public System.Data.DataTable getBPRoleCodes()
		{
			try
			{
				DataTable DtBP = new DataTable();
				SqlConnection nwconnect = this.mConnNSDL ;
				SqlCommand oCmdBPRole = new SqlCommand("SELECT * FROM BP_ROLE_MASTER",nwconnect);
								
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdBPRole);			
				oDbAdptr.Fill(DtBP);
				return DtBP;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public Valuation getValuationDetails(string ISIN)
		{
			SqlConnection oConnection = this.mConnNSDL; 
			System.Data.DataTable  ValuationTbl  = new System.Data.DataTable (); 			
			try
			{
				string QueryString = "select ISIN,VALUATION_DATE,VALUATION_RATE FROM LATEST_ISIN_RATES "+
					" where isin='"+ISIN+"'";
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(QueryString,oConnection );  							
				oDataAdap.Fill(ValuationTbl);	
				eDPBOS.NSDL.Valuation   oValuation = new Valuation();
				if(ValuationTbl.Rows.Count>0)
				{
					oValuation.ISIN=ValuationTbl.Rows[0]["ISIN"].ToString();
					oValuation.Value_Date=System.DateTime.Parse(ValuationTbl.Rows[0]["VALUATION_DATE"].ToString());
					oValuation.Value_Rate =System.Single.Parse(ValuationTbl.Rows[0]["VALUATION_RATE"].ToString());
				}
				return(oValuation);			
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}
		public DateTime getMaxHeaderDate(string sTableName,DateTime MaxDate)
		{
			DateTime MaxHeaderDate;
			MaxHeaderDate = System.DateTime.MinValue;
			try
			{
				System.Data.SqlClient.SqlCommand oComm = null;  
				
				oComm = new System.Data.SqlClient.SqlCommand();
				oComm.CommandText = "SELECT MAX(STATEMENT_FROM_DATE) as MAX_DATE FROM HEADER_RECORDS " +
					" WHERE TABLE_NAME = @TABLE_NAME AND STATEMENT_FROM_DATE <= @MAXDATE" + 
					" AND Full_Incremental_Flag <> 'D' ";
				oComm.Parameters.Add(new SqlParameter("@TABLE_NAME",SqlDbType.VarChar,32));
				oComm.Parameters.Add(new SqlParameter("@MAXDATE",SqlDbType.DateTime));
				oComm.Parameters["@TABLE_NAME"].Value=sTableName;
				oComm.Parameters["@MAXDATE"].Value=MaxDate;
				oComm.Connection = this.mConnNSDL; 
				string dt = oComm.ExecuteScalar().ToString();
				MaxHeaderDate = System.DateTime.Parse(dt);
				
				return MaxHeaderDate;
				
			}
			catch(Exception ex)
			{
				mLastError = ex.Message;
				MaxHeaderDate = System.DateTime.MinValue;
				return MaxHeaderDate;
			}
		}
		public DateTime getMaxHeaderDateToDateWise(string sTableName,DateTime MaxDate)
		{
			DateTime MaxHeaderDate;
			MaxHeaderDate = System.DateTime.MinValue;
			try
			{
				System.Data.SqlClient.SqlCommand oComm = null;  
				
				oComm = new System.Data.SqlClient.SqlCommand();
				oComm.CommandText = "SELECT MAX(STATEMENT_TO_DATE) as MAX_DATE FROM HEADER_RECORDS " +
					" WHERE TABLE_NAME = @TABLE_NAME AND STATEMENT_TO_DATE <= @MAXDATE" +
					" AND Full_Incremental_Flag <> 'D' ";
				oComm.Parameters.Add(new SqlParameter("@TABLE_NAME",SqlDbType.VarChar,32));
				oComm.Parameters.Add(new SqlParameter("@MAXDATE",SqlDbType.DateTime));
				oComm.Parameters["@TABLE_NAME"].Value=sTableName;
				oComm.Parameters["@MAXDATE"].Value=MaxDate;
				oComm.Connection = this.mConnNSDL; 
				string dt = oComm.ExecuteScalar().ToString();
				MaxHeaderDate = System.DateTime.Parse(dt);
				
				return MaxHeaderDate;
				
			}
			catch(Exception ex)
			{
				mLastError = ex.Message;
				MaxHeaderDate = System.DateTime.MinValue;
				return MaxHeaderDate;
			}
		}
		public string[]  getCCDetails(string ClientId)
		{
			string[] CCDetails=new string[2];
			SqlConnection oConnection = this.mConnNSDL; 
			System.Data.DataTable  CCTbl  = new System.Data.DataTable (); 			
			try
			{
				string QueryString = "select BP_ID,BP_NAME from Bp_master "+
					" where BP_ID=(select CC_ID from Bp_master "+
					" where BP_ID=(select BP_ID from bo_client_master "+
					" where Client_id = '"+ClientId+"')) "+
					" and BP_ROLE_CODE=4 ";

				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(QueryString,oConnection );  							
				oDataAdap.Fill(CCTbl);	
				CCDetails[0]=CCTbl.Rows[0]["BP_ID"].ToString();
				CCDetails[1]=CCTbl.Rows[0]["BP_NAME"].ToString();
				return(CCDetails);			
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}

		public string GetBPName(string BPid ) 
		{
			System.Data.SqlClient.SqlDataReader oRdr = null  ; 
			string sRetVal;
			
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			try
			{
				oComm.CommandText = "SELECT * FROM  BP_MASTER WHERE  BP_ID  = '" + BPid + "'" ;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				oRdr = oComm.ExecuteReader(); 
				if(oRdr.Read()) 
					sRetVal = (string)oRdr["BP_NAME"];
				else
				{
					sRetVal = "";
					this.mLastError = "No record found";
				}
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message + "["+ oComm.CommandText + "]" ;
				sRetVal = "";				 
			}
			finally
			{
				if(!oRdr.IsClosed) 
					oRdr.Close();
			}
			return sRetVal;
		}

		public System.Data.DataSet getBillSchemes()
		{
			System.Data.DataSet dsBillSchemes = null;
			try
			{
				System.Data.SqlClient.SqlCommand  oComm 
					= new  System.Data.SqlClient.SqlCommand(); 
				string stcCom = "SELECT BILL_SCHEME_CODE,SCHEME_DESC, "+
					" CONVERT(varchar,START_DATE,103) 'START_DATE', convert(varchar,END_DATE,103) 'END_DATE', "+
					" SCHEME_TYPE,SCHEME_CHANGE,STANDBY_SCHEME " +
					" FROM BILL_SCHEME_HEADER WHERE ISNUMERIC(BILL_SCHEME_CODE) = 0";
				oComm.CommandText = stcCom;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				System.Data.SqlClient.SqlDataAdapter oAdptr 
					= new System.Data.SqlClient.SqlDataAdapter(oComm);
				dsBillSchemes = new DataSet("BILL_SCHEMES");
				oAdptr.Fill(dsBillSchemes, "BILL_SCHEME");
			}
			catch(Exception ex)
			{
				dsBillSchemes = null;
			}
			return (dsBillSchemes);
		}
		/// <summary>
		/// 
		/// </summary>
		/// <param name="bp_id"></param>
		/// <param name="role"></param>
		/// <returns>Returns businees partner details </returns>
		public BusinessPartner GetBPDetails(string bp_id ,string role ) 
		{
			BusinessPartner oBp = new BusinessPartner() ;			
			System.Data.SqlClient.SqlDataReader oRdr = null  ; 
			try
			{
				System.Data.SqlClient.SqlCommand  oComm 
					= new  System.Data.SqlClient.SqlCommand(); 
				oComm.CommandText = "SELECT * FROM  BP_MASTER  WHERE  BP_ID  = '" + bp_id + "' AND BP_ROLE_CODE = '"+ role + "'" ;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL ;
				oRdr = oComm.ExecuteReader(); 
				if(oRdr.Read())
				{

					oBp.BP_ID			=	oRdr["BP_ID"].ToString() ;
					oBp.BP_ROLE_CODE	=	System.Int32.Parse(oRdr["BP_ROLE_CODE"].ToString());
					oBp.BP_NAME			=	oRdr["BP_NAME"].ToString();
					oBp.ADDRESS1 		=   oRdr["ADDRESS1"].ToString();
					oBp.ADDRESS2 		=	oRdr["ADDRESS2"].ToString();
					oBp.ADDRESS3 		=	oRdr["ADDRESS3"].ToString();
					oBp.ADDRESS4 		=	oRdr["ADDRESS4"].ToString();
					oBp.PIN 			=	oRdr["PIN"].ToString();
					oBp.PHONE 			=	oRdr["PHONE"].ToString();
					oBp.FAX 			=	oRdr["FAX"].ToString();
					oBp.CC_ID 			=	oRdr["CC_ID"].ToString();
					oBp.DP_ID 			=	oRdr["DP_ID"].ToString();
					oBp.CC_CM_ID 		=	oRdr["CC_CM_ID"].ToString();
					oBp.BP_CATEGORY_CODE=	System.Int32.Parse(oRdr["BP_CATEGORY_CODE"].ToString());
					oBp.BP_STATUS_CODE 	=	System.Int32.Parse(oRdr["BP_STATUS_CODE"].ToString());
				}
				else
				{
					this.mLastError = "No Record found.";
				}
				oRdr.Close();
				return (oBp);
			}
			catch(Exception ex)
			{
				if(oRdr !=null && !oRdr.IsClosed)
					oRdr.Close();
				this.mLastError = ex.Message ;
				return(null);
			}
		}

		public string GetMarketTyepDescription(string cc_id ,int market_type ) 
		{
			System.Data.SqlClient.SqlDataReader oRdr = null  ; 
			string sRetVal;
			
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			try
			{
				oComm.CommandText = "SELECT * FROM  MARKET_TYPE_MASTER WHERE  CC_ID  = '" + cc_id + "' AND MARKET_TYPE = "+ market_type  ;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				oRdr = oComm.ExecuteReader(); 
				if(oRdr.Read()) 
					sRetVal = (string)oRdr["DESCRIPTION"];
				else
				{
					sRetVal = "";
					this.mLastError = "No record found";
				}
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message + "["+ oComm.CommandText + "]" ;
				sRetVal = "";				 
			}
			finally
			{
				if(!oRdr.IsClosed) 
					oRdr.Close();
			}
			return sRetVal;
		}

		public string GetClientName(int ClientID) 
		{
			string sRetVal;
			
			System.Data.SqlClient.SqlCommand  oComm = new  System.Data.SqlClient.SqlCommand(); 
			try
			{
				oComm.CommandText = "SELECT FIRST_HOLDER_NAME FROM  BO_CLIENT_MASTER WHERE  CLIENT_ID  = " + ClientID;
				oComm.CommandType = CommandType.Text;
				oComm.CommandTimeout = 180;
				oComm.Connection = this.mConnNSDL;
				sRetVal = oComm.ExecuteScalar().ToString();
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message ;
				sRetVal = "";				 
			}
			return sRetVal;
		}

		public string GetDpName(string DpId) 
		{
			string sRetVal;
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			try
			{
				oComm.CommandText = "SELECT BP_NAME FROM  BP_MASTER WHERE  BP_ROLE_CODE = 4 AND BP_ID = '"+DpId+"'";
				oComm.CommandType = CommandType.Text;
				oComm.CommandTimeout = 180;
				oComm.Connection = this.mConnNSDL;
				sRetVal = oComm.ExecuteScalar().ToString(); 
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message ;
				sRetVal = "";				 
			}
			
			return sRetVal;
		}

		public string GetPledgeQtyFromPlgConf(string PledgeNo) 
		{
			string sRetVal;
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			try
			{
				oComm.CommandText = "SELECT PLEDGE_QTY from PLEDGE_INSTRUCTION WHERE INSTRUCTION_NO = "+ PledgeNo;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				oComm.CommandTimeout = 180;
				sRetVal = oComm.ExecuteScalar().ToString(); 
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message ;
				sRetVal = "";				 
			}
			return sRetVal;
		}
		public string GetPendingQtyFromPlgInst(string PledgeNo) 
		{
			string sRetVal;
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			try
			{
				oComm.CommandText = "select (isnull(PLEDGE_QTY,0))- ( (isnull(CLOSED_QTY,0)*1 ) - (isnull(INVOKED_QTY,0)*1) )as 'PENDING_QTY' from PLEDGE_INSTRUCTION where INSTRUCTION_NO ="+ PledgeNo ;

				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				oComm.CommandTimeout = 180;
				sRetVal = oComm.ExecuteScalar().ToString(); 
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message ;
				sRetVal = "";				 
			}
			return sRetVal;
		}
		public string GetRejectionDescription(string RejCode, string InstCode) 
		{
			string sRetVal;
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			try
			{
				oComm.CommandText = "SELECT DESCRIPTION FROM REJECTION_REASON_MASTER WHERE INST_CODE = '"+InstCode + "' AND cast(REJECTION_REASON_SUBTYPE as varchar)= '" + RejCode +"' ";
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				oComm.CommandTimeout = 180;
				sRetVal = oComm.ExecuteScalar().ToString(); 
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message ;
				sRetVal = "";				 
			}
			return sRetVal;
		}
		public string GetRegistrarName(int RegCode) 
		{
			string sRetVal;
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			try
			{
				oComm.CommandText = "SELECT REGISTRAR FROM  ISIN_REGISTRAR_MASTER WHERE  CODE " + RegCode;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				oComm.CommandTimeout = 180;
				sRetVal = oComm.ExecuteScalar().ToString(); 
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message ;
				sRetVal = "";				 
			}
			return sRetVal;
		}

		public string GetCmBpName(string CmBpId) 
		{
			string sRetVal;
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			try
			{
				oComm.CommandText = "SELECT BP_NAME FROM  BP_MASTER WHERE  BP_ROLE_CODE = 1 AND BP_ID = '"+CmBpId+"'";
				oComm.CommandType = CommandType.Text;
				oComm.CommandTimeout = 180;
				oComm.Connection = this.mConnNSDL;
				sRetVal = oComm.ExecuteScalar().ToString(); 
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message ;
				sRetVal = "";				 
			}
			
			return sRetVal;
		}
		public string getClientFaxIndemnityStatus(int ClientID) 
		{
			System.Data.SqlClient.SqlDataReader oRdr = null  ; 
			string sRetVal;
			
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			try
			{
				oComm.CommandText = "SELECT FAX_INDEMNITY FROM  BO_CLIENT_MASTER (nolock) WHERE  CLIENT_ID  = " + ClientID;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				oComm.CommandTimeout = 180;
				oRdr = oComm.ExecuteReader(); 
				if(oRdr.Read()) 
					sRetVal = (string)oRdr["FAX_INDEMNITY"];
				else
				{
					sRetVal = "";
					this.mLastError = "No record found";
				}
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message ;
				sRetVal = "";				 
			}
			finally
			{
				if(!oRdr.IsClosed) 
					oRdr.Close();
			}
			return sRetVal;
		}

		public string GetDPMRejectionDesc(int iInstType,int iRejNo) 
		{
			System.Data.SqlClient.SqlDataReader oRdr = null  ; 
			string sRetVal;
			
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			try
			{
				oComm.CommandText = "SELECT * FROM  REJECTION_REASON_MASTER  WHERE  REJECTION_REASON_TYPE = " + iInstType + " And REJECTION_REASON_SUBTYPE = " + iRejNo;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				oComm.CommandTimeout = 180;
				oRdr = oComm.ExecuteReader(); 
				if(oRdr.Read()) 
					sRetVal = (string)oRdr["DESCRIPTION"];
				else
				{
					sRetVal = "";
					this.mLastError = "No record found";
				}
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message ;
				sRetVal = "";				 
			}
			finally
			{
				if(!oRdr.IsClosed) 
					oRdr.Close();
			}
			return sRetVal;
		}

		public string GetSecondHolderName(int ClientID) 
		{
			System.Data.SqlClient.SqlDataReader oRdr = null  ; 
			string sRetVal;
			
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			try
			{
				oComm.CommandText = "SELECT * FROM  BO_CLIENT_MASTER_OTHER_DETAILS DM, BO_CLIENT_MASTER CM " +
					" WHERE CM.ACCT_ID = DM.ACCT_ID AND CM.CLIENT_ID  = " + ClientID;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				oComm.CommandTimeout = 180;
				oRdr = oComm.ExecuteReader(); 
				if(oRdr.Read()) 
					sRetVal = (string)oRdr["SECOND_HOLDER_NAME"];
				else
				{
					sRetVal = "";
					this.mLastError = "No record found";
				}
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message ;
				sRetVal = "";				 
			}
			finally
			{
				if(!oRdr.IsClosed) 
					oRdr.Close();
			}
			return sRetVal;
		}
		public string GetRGESSFLAG(int ClientID) 
		{
			System.Data.SqlClient.SqlDataReader oRdr = null  ; 
			string sRetVal;
			
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			try
			{
				oComm.CommandText = "SELECT * FROM  BO_CLIENT_MASTER_OTHER_DETAILS DM, BO_CLIENT_MASTER CM " +
					" WHERE CM.ACCT_ID = DM.ACCT_ID AND CM.CLIENT_ID  = " + ClientID;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				oComm.CommandTimeout = 180;
				oRdr = oComm.ExecuteReader(); 
				if(oRdr.Read()) 
					sRetVal = (string)oRdr["RGESS_FLAG"];
				else
				{
					sRetVal = "";
					this.mLastError = "No record found";
				}
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message ;
				sRetVal = "";				 
			}
			finally
			{
				if(!oRdr.IsClosed) 
					oRdr.Close();
			}
			return sRetVal;
		}
		public string GetThirdHolderName(int ClientID) 
		{
			System.Data.SqlClient.SqlDataReader oRdr = null  ; 
			string sRetVal;
			
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			try
			{
				oComm.CommandText = "SELECT * FROM  BO_CLIENT_MASTER_OTHER_DETAILS DM, BO_CLIENT_MASTER CM " +
					" WHERE CM.ACCT_ID = DM.ACCT_ID AND CM.CLIENT_ID  = " + ClientID;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				oComm.CommandTimeout = 180;
				oRdr = oComm.ExecuteReader(); 
				if(oRdr.Read()) 
					sRetVal = (string)oRdr["THIRD_HOLDER_NAME"];
				else
				{
					sRetVal = "";
					this.mLastError = "No record found";
				}
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message ;
				sRetVal = "";				 
			}
			finally
			{
				if(!oRdr.IsClosed) 
					oRdr.Close();
			}
			return sRetVal;
		}

		public BusinessPartner GetOtherDepositoryDetails() 
		{
			BusinessPartner oBp = new BusinessPartner() ;			
			System.Data.SqlClient.SqlDataReader oRdr = null  ; 
			try
			{
				System.Data.SqlClient.SqlCommand  oComm 
					= new  System.Data.SqlClient.SqlCommand(); 
				oComm.CommandText = "SELECT * FROM BP_MASTER WHERE BP_ROLE_CODE = " + NSDLBOMaster.BP_ROLE_OD; 
				oComm.CommandType = CommandType.Text;
				oComm.CommandTimeout = 180;
				oComm.Connection = this.mConnNSDL;
				oRdr = oComm.ExecuteReader(); 
				while (oRdr.Read() )
				{

					oBp.BP_ID			=	oRdr["BP_ID"].ToString() ;
					oBp.BP_ROLE_CODE	=	System.Int32.Parse(oRdr["BP_ROLE_CODE"].ToString());
					oBp.BP_NAME			=	oRdr["BP_NAME"].ToString();

					oBp.ADDRESS1 		=   oRdr["ADDRESS1"].ToString();
					oBp.ADDRESS2 		=	oRdr["ADDRESS2"].ToString();
					oBp.ADDRESS3 		=	oRdr["ADDRESS3"].ToString();
					oBp.ADDRESS4 		=	oRdr["ADDRESS4"].ToString();
					oBp.PIN 			=	oRdr["PIN"].ToString();
					oBp.PHONE 			=	oRdr["PHONE"].ToString();
					oBp.FAX 			=	oRdr["FAX"].ToString();
					oBp.CC_ID 			=	oRdr["CC_ID"].ToString();
					oBp.DP_ID 			=	oRdr["DP_ID"].ToString();
					oBp.CC_CM_ID 		=	oRdr["CC_CM_ID"].ToString();
					oBp.BP_CATEGORY_CODE=	System.Int32.Parse(oRdr["BP_CATEGORY_CODE"].ToString());
					oBp.BP_STATUS_CODE 	=	System.Int32.Parse(oRdr["BP_STATUS_CODE"].ToString());
				}				
				oRdr.Close();
				return (oBp);
			}
			catch(Exception ex)
			{
				oRdr.Close();
				this.mLastError = ex.Message ;
				return(null);
			}
		}



		public string  GetGroup(int groupId)
		{
			string GroupDetails =  "";
			int count = 0;
			SqlCommand oCommand = new SqlCommand ();
			oCommand.CommandText = "SELECT count(*) FROM ACCTS_GROUPS WHERE GROUP_ID = "+ groupId ;			
			oCommand.Connection = this.mConnNSDL;						
			oCommand.CommandTimeout = 180;
			count =	(int)oCommand.ExecuteScalar();		
			if (count==0)
				GroupDetails="";
			else 
			{
				oCommand.CommandText = "SELECT DESCRIPTION FROM ACCTS_GROUPS WHERE GROUP_ID = "+ groupId ;						
				GroupDetails =	oCommand.ExecuteScalar().ToString();		
			}

			return(GroupDetails) ;
		}

		public string GetSettlementDeadLineDateTime(string CCId,string MarketType,string SettlementNo) 
		{
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			string sRetVal="";
			try
			{
				oComm.CommandText = 
					" select cast(CC_NSDL_DEADLINE_TIME as varchar) 'CC_NSDL_DEADLINE_TIME'  " +
					" from cc_calendar where cc_id = '"+CCId+"' " + 
					" and CC_MARKET_TYPE = '"+MarketType+"' and CC_SETTLEMENT_NO = '"+SettlementNo+"' ";

				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				sRetVal = oComm.ExecuteScalar().ToString(); 
				sRetVal = "[" + sRetVal + "]";
			}
			catch(Exception ex)
			{				
				this.mLastError = ex.Message ;
				sRetVal = "";				 
			}
			return sRetVal;
		}

		public string GetNSDLDPId ()
		{			
			string id ;			
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			try
			{
			
				oComm.CommandText = "SELECT DP_ID FROM DP_INFO";
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;				
				id = oComm.ExecuteScalar().ToString();  				
				oComm.Dispose(); 
				return (id);
			}
			catch(Exception ex)
			{
				oComm.Dispose(); 
				this.mLastError = ex.Message ; 
				return("");
			}
		}

		public System.Data.DataView  GetDVBOSTransactionStatus()
		{ 
		
			System.Data.DataTable oDTBOSTransStatus 
				= new System.Data.DataTable();           			
			string query  ;
			try
			{		
				query = "SELECT STATUS_CODE,DESCRIPTION FROM ACCT_STATUS_MASTER "	;
				System.Data.SqlClient.SqlDataAdapter oDAOSTransStatus = 
					new System.Data.SqlClient.SqlDataAdapter(query ,this.mConnNSDL) ;
				oDAOSTransStatus.Fill(oDTBOSTransStatus);
				System.Data.DataView oDVOSTransStatus =
					new System.Data.DataView(oDTBOSTransStatus);
				return (oDVOSTransStatus);
			}
			catch(Exception ex)
			{ 
				this.mLastError = ex.Message ;
				return(null);
			}
		}

		public System.Data.DataView  GetDVBOSBeneficiaryStatus()
		{ 
		
			System.Data.DataTable oDTBOSTransStatus 
				= new System.Data.DataTable();           			
			string query  ;
			try
			{
                query = "SELECT beneficiary_status_code,DESCRIPTION FROM beneficiary_status_master union all SELECT '-1' as beneficiary_status_code, 'Live Accounts' as DESCRIPTION order by DESCRIPTION";
				System.Data.SqlClient.SqlDataAdapter oDAOSTransStatus = 
					new System.Data.SqlClient.SqlDataAdapter(query ,this.mConnNSDL) ;
				oDAOSTransStatus.Fill(oDTBOSTransStatus);
				System.Data.DataView oDVOSTransStatus =
					new System.Data.DataView(oDTBOSTransStatus);
				return (oDVOSTransStatus);
			}
			catch(Exception ex)
			{ 
				this.mLastError = ex.Message ;
				return(null);
			}
		}


		public System.Data.DataView GetLocationDetailsByBranch(string branchCode) 
		{ 
			
			System.Data.DataSet oDs = new DataSet();
			try
			{				
				SqlCommand oComm = new SqlCommand("getBranchLocationDetails",this.mConnNSDL);
				oComm.CommandType  = CommandType.StoredProcedure ;
				oComm.Parameters.Add(new SqlParameter("@BRANCHCODE",SqlDbType.VarChar));												
				oComm.Parameters["@BRANCHCODE"].Value = branchCode ;	
				System.Data.SqlClient.SqlDataAdapter oAdp 
					= new System.Data.SqlClient.SqlDataAdapter(oComm);    				 				
				oAdp.Fill(oDs);								 
				System.Data.DataView oDv = new DataView(oDs.Tables[0]);   						        
				return(oDv);
			}
			catch(Exception ex)
			{ 
				this.mLastError = ex.Message ;				
				return(null);
			}		 
		}

		public bool IsStingInRemarkRequired(string instrCode)
		{
			string strRequired ;			
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 			
			try
			{				
				oComm.CommandText = "SELECT SLIP_NO_IN_REMARKS FROM INST_CODE_MST WHERE INST_CODE = '"+ instrCode + "'" ;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;				
				strRequired = oComm.ExecuteScalar().ToString();  				
				oComm.Dispose(); 
				switch (strRequired)
				{
					case "Y" : 
						return true ;						
					case  "N" :
						return false ;
					default :
						return false ;						
				}
			}
			catch(Exception ex)
			{
				oComm.Dispose(); 
				this.mLastError = ex.Message ; 
				return false ;
			}			
		}
		//Added on 10-01-2007

		public string GetXMLKeyValue()
		{
			System.Data.DataSet oDSKeyValue = new System.Data.DataSet(); 
			try
			{		
				string strQuery ;
				
				strQuery  = "SELECT * FROM KEY_VALUE";
				
				System.Data.SqlClient.SqlDataAdapter oDAKeyValue = 
					new System.Data.SqlClient.SqlDataAdapter(strQuery ,this.mConnNSDL);				
				oDAKeyValue.Fill(oDSKeyValue);
				oDSKeyValue.Tables[0].TableName = "KEY_VALUE";
				return (oDSKeyValue.GetXml());				
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message + ex.StackTrace;
				return (null);
			}
		}		
		public NSDLBusinessDay getBusinessDayInfo()
		{
			string sSQLQry;
			sSQLQry="";
			try
			{
				DataSet dtBOD = new DataSet();
				sSQLQry="SELECT B.*,cast(convert(char(10),getDate(),121) as datetime) as SERVER_DATE FROM BOS_BUSINESS_DATES B,DP_INFO D " +
					" WHERE B.Business_Date = D.Business_Date ";
				System.Data.SqlClient.SqlCommand oCmd = null;  
				oCmd = new System.Data.SqlClient.SqlCommand();
				oCmd.CommandText = sSQLQry;
				oCmd.Connection = this.mConnNSDL; 
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);
				oDbAdptr.Fill(dtBOD,"RESPONSE");
				if (dtBOD.Tables[0].Rows.Count == 0)
					return null;
				else
				{
					NSDLBusinessDay oBOD;
					oBOD = new NSDLBusinessDay();
					oBOD.BusinessDate=System.DateTime.Parse(dtBOD.Tables[0].Rows[0]["BUSINESS_DATE"].ToString());
					oBOD.ServerDate=System.DateTime.Parse(dtBOD.Tables[0].Rows[0]["SERVER_DATE"].ToString());
					oBOD.BodProcessed=dtBOD.Tables[0].Rows[0]["BOD_PROCESSED"].ToString();
					oBOD.EodProcessed=dtBOD.Tables[0].Rows[0]["EOD_PROCESSED"].ToString();
					return oBOD;
				}
				oCmd.Dispose(); 
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ;
				return null;
			}		
		}

		public System.Data.DataView  GetInstRejectionReasons(string instructionCode,string REASON_CODE,string REJECTION_REASON_SUBTYPE ) 
		{
			System.Data.DataTable  Tbl  =
				new System.Data.DataTable(); 			
			try
			{	
				SqlCommand sqlCmd = new SqlCommand("GetInstRejDetails");
				sqlCmd.CommandType= CommandType.StoredProcedure;
				sqlCmd.Connection = mConnNSDL;
			
				sqlCmd.Parameters.Add(new SqlParameter("@INST_CODE",SqlDbType.VarChar));
				sqlCmd.Parameters.Add(new SqlParameter("@REASON_CODE",SqlDbType.VarChar,100));
				sqlCmd.Parameters.Add(new SqlParameter("@REJECTION_REASON_SUBTYPE",SqlDbType.VarChar,300));
				
				sqlCmd.Parameters["@INST_CODE"].Value = instructionCode;
				sqlCmd.Parameters["@REASON_CODE"].Value = REASON_CODE;
				sqlCmd.Parameters["@REJECTION_REASON_SUBTYPE"].Value = REJECTION_REASON_SUBTYPE;
				
				SqlDataAdapter oDataAdap=new  SqlDataAdapter(sqlCmd);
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

		public System.Data.DataView  GetInstRejectionReasons(string instructionCode ) 
		{
			System.Data.DataTable  Tbl  =
				new System.Data.DataTable(); 			
			try
			{	
				System.Data.SqlClient.SqlDataAdapter oDataAdap = 
					new System.Data.SqlClient.SqlDataAdapter("SELECT REASON_CODE,DESCRIPTION FROM INST_REJ_REASONS WHERE INST_CODE = '" + instructionCode +"'"
					,this.mConnNSDL );  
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
		public string GetBeneficiaryStatusDescription(int code)
		{
			//			1	Active                  
			//			2	Suspend for All         
			//			3	Suspend for Debit       
			//			4	To be Closed            
			//			5	Closed                  
			//			6	Registered              
			//			7	In Transist To NSDL     
			//			8	On Hold By NSDL         
			//			9	Rejected By NSDL        
			//			1020	CLOSED AT BO

			string beneficiaryStatus;			
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 
			
			try
			{				
				oComm.CommandText = "select  DESCRIPTION from  beneficiary_status_master WHERE BENEFICIARY_STATUS_CODE = " + code;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;				
				beneficiaryStatus = oComm.ExecuteScalar().ToString();  				
				oComm.Dispose(); 
				return (beneficiaryStatus);
			}
			catch(Exception ex)
			{
				oComm.Dispose(); 
				this.mLastError = ex.Message +ex.StackTrace ; 
				return("");

			}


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


		public bool addAssignPOA(string sBranchCode,int iFromClient,int iToClient,string sAcTypes,string sSourcePOA,
			string sTargetPOA,int iFromAcAct,DateTime dtApplyDate,string sEntryBy,string csvClientIds,
			int iIsNew,int iConfirm,int SuccessPageNo,int ErrorPageNo,ref int SuccessCount,ref int ErrorsCount, ref System.Data.DataSet dsSuccessErrors)
		{
			string prcRetVal;
			bool RetVal=false;
			try
			{
				DataSet dsSuccessErrs =new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdInsertPOAClientMapping = new SqlCommand("POAClientMapping",nwconnect);
				oCmdInsertPOAClientMapping.CommandType = CommandType.StoredProcedure;
				oCmdInsertPOAClientMapping.Parameters.Add(new SqlParameter("@BRANCH_CODE",SqlDbType.VarChar,6));
				oCmdInsertPOAClientMapping.Parameters.Add(new SqlParameter("@FROM_CLIENT",SqlDbType.Int));
				oCmdInsertPOAClientMapping.Parameters.Add(new SqlParameter("@TO_CLIENT",SqlDbType.Int));
				oCmdInsertPOAClientMapping.Parameters.Add(new SqlParameter("@ACTYPES",SqlDbType.VarChar));
				oCmdInsertPOAClientMapping.Parameters.Add(new SqlParameter("@SOURCE_POA",SqlDbType.VarChar));
				oCmdInsertPOAClientMapping.Parameters.Add(new SqlParameter("@TARGET_POA",SqlDbType.VarChar));
				oCmdInsertPOAClientMapping.Parameters.Add(new SqlParameter("@APPLY_FROM_AC_ACT",SqlDbType.Int));
				oCmdInsertPOAClientMapping.Parameters.Add(new SqlParameter("@APPLY_DATE",SqlDbType.DateTime));
				oCmdInsertPOAClientMapping.Parameters.Add(new SqlParameter("@ENTRY_BY",SqlDbType.VarChar,8));
				oCmdInsertPOAClientMapping.Parameters.Add(new SqlParameter("@IsNew",SqlDbType.Int));
				oCmdInsertPOAClientMapping.Parameters.Add(new SqlParameter("@CONFIRM",SqlDbType.Int));
				oCmdInsertPOAClientMapping.Parameters.Add(new SqlParameter("@SuccessPageNo",SqlDbType.Int));
				oCmdInsertPOAClientMapping.Parameters.Add(new SqlParameter("@ErrorPageNo",SqlDbType.Int));
				oCmdInsertPOAClientMapping.Parameters.Add(new SqlParameter("@csvClientIds",SqlDbType.VarChar));
				
				SqlParameter outParameter1 = new SqlParameter("@SuccessCount",SqlDbType.VarChar,5);
				outParameter1.Direction = ParameterDirection.Output; 
				oCmdInsertPOAClientMapping.Parameters.Add(outParameter1);

				SqlParameter outParameter2 = new SqlParameter("@ErrorsCount",SqlDbType.VarChar,5);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdInsertPOAClientMapping.Parameters.Add(outParameter2);

				SqlParameter outParameter3 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,5);
				outParameter3.Direction = ParameterDirection.Output; 
				oCmdInsertPOAClientMapping.Parameters.Add(outParameter3);


				if (sBranchCode.Trim()!="")
					oCmdInsertPOAClientMapping.Parameters["@BRANCH_CODE"].Value = sBranchCode;
				else
					oCmdInsertPOAClientMapping.Parameters["@BRANCH_CODE"].Value = DBNull.Value ;

				oCmdInsertPOAClientMapping.Parameters["@FROM_CLIENT"].Value = iFromClient  ;
				oCmdInsertPOAClientMapping.Parameters["@TO_CLIENT"].Value = iToClient;
				if (sAcTypes == "" )
					oCmdInsertPOAClientMapping.Parameters["@ACTYPES"].Value = System.DBNull.Value ;
				else
					oCmdInsertPOAClientMapping.Parameters["@ACTYPES"].Value = sAcTypes;

				if (sSourcePOA=="")
					oCmdInsertPOAClientMapping.Parameters["@SOURCE_POA"].Value = System.DBNull.Value;
				else
					oCmdInsertPOAClientMapping.Parameters["@SOURCE_POA"].Value = sSourcePOA;

				oCmdInsertPOAClientMapping.Parameters["@TARGET_POA"].Value = sTargetPOA;
				oCmdInsertPOAClientMapping.Parameters["@APPLY_FROM_AC_ACT"].Value = iFromAcAct; 
				oCmdInsertPOAClientMapping.Parameters["@APPLY_DATE"].Value = dtApplyDate;
				oCmdInsertPOAClientMapping.Parameters["@ENTRY_BY"].Value = sEntryBy;
				oCmdInsertPOAClientMapping.Parameters["@IsNew"].Value = iIsNew;
				oCmdInsertPOAClientMapping.Parameters["@CONFIRM"].Value = iConfirm;

				oCmdInsertPOAClientMapping.Parameters["@SuccessPageNo"].Value = SuccessPageNo;
				oCmdInsertPOAClientMapping.Parameters["@ErrorPageNo"].Value = ErrorPageNo;

				if(csvClientIds.Trim().Length < 8)
					oCmdInsertPOAClientMapping.Parameters["@csvClientIds"].Value = DBNull.Value;
				else
					oCmdInsertPOAClientMapping.Parameters["@csvClientIds"].Value = csvClientIds.Substring(0,csvClientIds.Length - 1);
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdInsertPOAClientMapping);			
				oDbAdptr.Fill(dsSuccessErrs);
				dsSuccessErrors=dsSuccessErrs;
				prcRetVal = oCmdInsertPOAClientMapping.Parameters["@RET_VALUE"].Value.ToString();

				SuccessCount = System.Int32.Parse(oCmdInsertPOAClientMapping.Parameters["@SuccessCount"].Value.ToString());
				ErrorsCount = System.Int32.Parse(oCmdInsertPOAClientMapping.Parameters["@ErrorsCount"].Value.ToString());

				if(prcRetVal.ToUpper() == "TRUE")
				{
					RetVal = true;
				}
				else
				{
					this.mLastError = "Failed to Save Record Invalid Inputs ";
					RetVal = false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Details " +ex.Message;
				RetVal = false;
			}
			return RetVal;
		}


		public DataSet getPOAClientMappingDetails(int FromClientId,int ToClientId,string AcctTypeCodes,string POACode,DateTime FromDate,DateTime ToDate,string Status,int CurrentPage,int PageSize,ref int TotalRecs)
		{
			try
			{
				DataSet ds= new DataSet();
				SqlCommand sqlCmd = new SqlCommand("getPOADetails");
				sqlCmd.CommandType= CommandType.StoredProcedure;
				sqlCmd.Connection = mConnNSDL;
			
				sqlCmd.Parameters.Add(new SqlParameter("@FromClientId",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@ToClientId",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@AcctTypeCodes",SqlDbType.VarChar,100));
				sqlCmd.Parameters.Add(new SqlParameter("@POACode",SqlDbType.VarChar,6));
				
				sqlCmd.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@Status",SqlDbType.VarChar,10));
				
				sqlCmd.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter);
				if(FromClientId!=0)
				{
					sqlCmd.Parameters["@FromClientId"].Value = FromClientId;
					sqlCmd.Parameters["@ToClientId"].Value = ToClientId;
				}
				else
				{
					sqlCmd.Parameters["@FromClientId"].Value = System.DBNull.Value;
					sqlCmd.Parameters["@ToClientId"].Value = System.DBNull.Value;
				}
				if(AcctTypeCodes.Length != 0)
				{
					sqlCmd.Parameters["@AcctTypeCodes"].Value = AcctTypeCodes;
				}
				else
				{
					sqlCmd.Parameters["@AcctTypeCodes"].Value = System.DBNull.Value;
				}
				
				if( POACode.Length != 0)
					sqlCmd.Parameters["@POACode"].Value = POACode;
				else
					sqlCmd.Parameters["@POACode"].Value = System.DBNull.Value;

				sqlCmd.Parameters["@Status"].Value = Status;

				
				if(FromDate != System.DateTime.MinValue)
				{
					sqlCmd.Parameters["@FromDate"].Value = FromDate;
					sqlCmd.Parameters["@ToDate"].Value = ToDate;
				}
				else
				{
					sqlCmd.Parameters["@FromDate"].Value = System.DBNull.Value;
					sqlCmd.Parameters["@ToDate"].Value = System.DBNull.Value;
				}
				sqlCmd.Parameters["@CurrentPage"].Value = CurrentPage;
				sqlCmd.Parameters["@PageSize"].Value = PageSize;

				
				SqlDataAdapter da = new SqlDataAdapter(sqlCmd);
				da.Fill(ds,"Client_Schemes");
				TotalRecs = (int) sqlCmd.Parameters["@TotalRecs"].Value;
				return ds;
			}
			catch(Exception ex)
			{
				this.mLastError=ex.Message;
				return null;
			}

		}

		public bool AuthorizePOAClientMappings(int ClientId,string UserId)
		{
			try
			{
				
				string strCom1 = "update POA_Client_Mapping " +
					" set POA_EFFECTIVE_TO_DATE =  DATEADD(day, -1, A.POA_EFFECTIVE_FROM_DATE) " +
					" from POA_Client_Mapping join POA_Client_Mapping A " +
					" on POA_Client_Mapping.client_id = a.client_id " +
					" where A.client_id = @ClientId " +
					" and A.BO_STATUS = 1001 " +
					" and POA_Client_Mapping.BO_STATUS = 1002 " +
					" and POA_Client_Mapping.POA_EFFECTIVE_TO_DATE is null " ;

				string strCom2="Update POA_Client_Mapping SET BO_STATUS=1002 , AUTH_BY=@UserId,  AUTH_ON=getdate() "+
					" where CLIENT_ID=@ClientId and BO_STATUS=1001";

				SqlCommand sqlCmd = new SqlCommand();
				sqlCmd.Connection = mConnNSDL;
				sqlCmd.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
				sqlCmd.Parameters["@ClientId"].Value = ClientId;
				sqlCmd.Parameters["@UserId"].Value = UserId;

				sqlCmd.CommandText = strCom1;
				try
				{
					sqlCmd.ExecuteNonQuery();
				}
				catch(Exception ex)
				{
					this.mLastError = ex.Message;
					return false;
				}

				sqlCmd.CommandText = strCom2;
				try
				{
					sqlCmd.ExecuteNonQuery();
				}
				catch(Exception ex)
				{
					this.mLastError = ex.Message;
					return false;
				}

				return true;
			}
			catch(Exception ex)
			{
				this.mLastError=ex.Message;
				return false;
			}

		}

		public bool DeletePOAClientMappings(int ClientId,string UserId)
		{
			try
			{
				SqlCommand sqlCmd = new SqlCommand("DeletePOAClientMappings");
				sqlCmd.CommandType = CommandType.StoredProcedure;
				sqlCmd.Connection = mConnNSDL;
				sqlCmd.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
				sqlCmd.Parameters["@ClientId"].Value = ClientId;
				sqlCmd.Parameters["@UserId"].Value = UserId;
				sqlCmd.ExecuteNonQuery();
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError=ex.Message;
				return false;
			}
		}


		public bool UpdatePOAClientMappings(string @CsvClientPOAs,ref System.Data.DataTable ErrTable)
		{
			try
			{
				string prcRetVal;
				
				DataTable ErrTbl =new DataTable();
				SqlCommand sqlCmd = new SqlCommand("UpdatePOAClientMappings");
				sqlCmd.CommandType = CommandType.StoredProcedure;
				sqlCmd.Connection = mConnNSDL;
				sqlCmd.Parameters.Add(new SqlParameter("@CsvClientPOAs",SqlDbType.VarChar,8000));
				sqlCmd.Parameters["@CsvClientPOAs"].Value = CsvClientPOAs;
				
				SqlParameter outParameter1 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter1.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter1);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(sqlCmd);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = sqlCmd.Parameters["@RET_VALUE"].Value.ToString();
				
				if(prcRetVal.ToUpper() == "TRUE")
				{
					return true;
				}
				else
				{
					this.mLastError = "Failed to Save Record Invalid Inputs ";
					ErrTable = ErrTbl;
					return false;
				}
				
			}
			catch(Exception ex)
			{
				this.mLastError=ex.Message;
				return false;
			}

		}

		public bool ReleaseAllPOAClientMappings(int FromClientId,int ToClientId,string AcctTypeCodes,string POACode,DateTime FromDate,DateTime ToDate,string UserId)
		{
			try
			{
				DataTable dt= new DataTable();
				SqlCommand sqlCmd = new SqlCommand("ReleaseAllPOAClientMapping");
				sqlCmd.CommandType= CommandType.StoredProcedure;
				sqlCmd.Connection = mConnNSDL;
			
				sqlCmd.Parameters.Add(new SqlParameter("@FromClientId",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@ToClientId",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@AcctTypeCodes",SqlDbType.VarChar,100));
				sqlCmd.Parameters.Add(new SqlParameter("@POACode",SqlDbType.VarChar,6));
				sqlCmd.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
				
				sqlCmd.Parameters["@UserId"].Value = UserId;
				
				if(FromClientId!=0)
				{
					sqlCmd.Parameters["@FromClientId"].Value = FromClientId;
					sqlCmd.Parameters["@ToClientId"].Value = ToClientId;
				}
				else
				{
					sqlCmd.Parameters["@FromClientId"].Value = System.DBNull.Value;
					sqlCmd.Parameters["@ToClientId"].Value = System.DBNull.Value;
				}
				if(AcctTypeCodes.Length != 0)
				{
					sqlCmd.Parameters["@AcctTypeCodes"].Value = AcctTypeCodes;
				}
				else
				{
					sqlCmd.Parameters["@AcctTypeCodes"].Value = System.DBNull.Value;
				}
				
				if( POACode.Length != 0)
					sqlCmd.Parameters["@POACode"].Value = POACode;
				else
					sqlCmd.Parameters["@POACode"].Value = System.DBNull.Value;

				if(FromDate != System.DateTime.MinValue)
				{
					sqlCmd.Parameters["@FromDate"].Value = FromDate;
					sqlCmd.Parameters["@ToDate"].Value = ToDate;
				}
				else
				{
					sqlCmd.Parameters["@FromDate"].Value = System.DBNull.Value;
					sqlCmd.Parameters["@ToDate"].Value = System.DBNull.Value;
				}
				sqlCmd.ExecuteNonQuery();
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError=ex.Message;
				return false;
			}

		}
		public System.Data.DataSet SearchDormantClients(string FromClientId,string ToClientId,string BranchCode,DateTime FromDate,DateTime ToDate,string status,decimal AccBillAmt,int CurrentPage,int PageSize,ref int TotalRecs)
		{
			System.Data.DataSet oDs = new DataSet();
			try
			{				
				SqlCommand oComm = new SqlCommand("GetDormancyDetails",this.mConnNSDL);
				oComm.CommandType  = CommandType.StoredProcedure ;
				
				SqlParameter oParam = new SqlParameter();
				oParam.ParameterName = "@FromClientId";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Int;

				if(FromClientId=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = FromClientId;   
				oComm.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@ToClientId";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Int;
				if(ToClientId=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = ToClientId;   
				oComm.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@BranchCode";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =6; 
				if(BranchCode=="")
					oParam.Value=DBNull.Value;
				else
				{
					oParam.Value =BranchCode;  
				}
				oComm.Parameters.Add(oParam);
			

				oParam = new SqlParameter();
				oParam.ParameterName = "@FromDate";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.DateTime;
				if(FromDate==System.DateTime.MinValue)
					oParam.Value=DBNull.Value;
				else
					oParam.Value = FromDate.ToString("yyyy-MM-dd");  
				oComm.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@ToDate";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.DateTime;
				if(ToDate == System.DateTime.MinValue)
					oParam.Value=DBNull.Value;
				else
					oParam.Value = ToDate.ToString("yyyy-MM-dd");  
				oComm.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@Status";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =15; 
				oParam.Value=status; 
				oComm.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@AccBillAmt";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Decimal;
				oParam.Size =17; 
				oParam.Value =AccBillAmt;  
				oComm.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@CurrentPage";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Decimal;
				oParam.Size =17; 
				oParam.Value =CurrentPage;  
				oComm.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@PageSize";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Decimal;
				oParam.Size =17; 
				oParam.Value =PageSize;  
				oComm.Parameters.Add(oParam);

				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oComm.Parameters.Add(outParameter);

				SqlDataAdapter DtAdap;
				DtAdap = new SqlDataAdapter(oComm);
				DtAdap.Fill(oDs);
				TotalRecs = (int) oComm.Parameters["@TotalRecs"].Value;

				
				return oDs;
			}
			catch(Exception ex)
			{
				mLastError =  ex.Message;
				return null;
			}
		}

		public string SaveDormantClients(string ActivatedClients, string DeActivatedClients,string UserId)
		{
			
			System.Data.SqlClient.SqlDataReader dr;
			
			try
			{
				
				SqlCommand cmd = new SqlCommand("UpdateStatusForDormantClients",this.mConnNSDL);
				cmd.CommandType  = CommandType.StoredProcedure ;
				
						
				
				SqlParameter oParam = new SqlParameter();
				oParam.ParameterName = "@ActivatedClients";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =8000; 
				if(ActivatedClients=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = ActivatedClients;   
				cmd.Parameters.Add(oParam);


				oParam =new SqlParameter();
				oParam.ParameterName = "@DeActivatedClients";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =8000; 
				if(DeActivatedClients=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = DeActivatedClients;   
				cmd.Parameters.Add(oParam);
			
				
				
				oParam =new SqlParameter();
				oParam.ParameterName = "@UserId";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =20;
				oParam.Value =UserId;
				cmd.Parameters.Add(oParam);


				oParam =new SqlParameter();
				oParam.ParameterName = "@errordata";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =8000; 
				oParam.Direction=ParameterDirection.Output;    
				cmd.Parameters.Add(oParam);

				dr=cmd.ExecuteReader(); 
				dr.Read(); 
				if(dr["ErrorCode"].ToString()=="000")
				{
					//MessageBox.Show("Record Updated Successfully");  
					return "true";
				}
				else
				{			     
					return (cmd.Parameters["@errordata"].Value.ToString());
				}
					
			}
			catch(Exception ex)
			{
				//MessageBox.Show(ex.Message);  
				mLastError =  ex.Message;
				return "false";
			}
			
		}


		public System.Data.DataSet SearchNonBillableClients(string ClientID,DateTime FromDate,DateTime ToDate,string status,
			ref int TotalRecords ,int CurrentPage,int PageSize)
		{

			System.Data.DataSet oDs = new DataSet();
			try
			{				
				SqlCommand cmd = new SqlCommand("View_Non_Billable_Clients",this.mConnNSDL);
				cmd.CommandType  = CommandType.StoredProcedure ;

				SqlParameter oParam = new SqlParameter();
				oParam.ParameterName = "@ClientId";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Int;
				if(ClientID=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = ClientID;   
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@FromDate";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.DateTime;
				if(FromDate==System.DateTime.MinValue)
					oParam.Value=DBNull.Value;
				else
					oParam.Value = FromDate.ToString("yyyy-MM-dd");  
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@ToDate";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.DateTime;
				if(ToDate== System.DateTime.MinValue)
					oParam.Value=DBNull.Value;
				else
					oParam.Value = ToDate.ToString("yyyy-MM-dd");  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@Status";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Int;
				if(status.Trim().ToUpper().Equals("0"))
					oParam.Value = System.DBNull.Value;
				else
					oParam.Value =status;  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@CurrentPage";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Int;
				oParam.Value =CurrentPage;  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@PageSize";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Int;
				oParam.Value =PageSize;  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@TotalRecs";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.Int;
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@errorcode";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.Int;
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@errordata";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =80; 
				cmd.Parameters.Add(oParam);

				SqlDataAdapter adap = new SqlDataAdapter(cmd);
				adap.Fill(oDs); 
				if(oDs.Tables[0].Rows.Count ==0 )
				{
					return null;
				}
				else
				{
					TotalRecords = System.Int32.Parse(cmd.Parameters["@TotalRecs"].Value.ToString());
					return oDs; 
				}
			}
			catch(Exception ex)
			{
				mLastError =  ex.Message;
				return null;
			}
		}

		public string UpdateNonBillableClients(string NonBillableType,string SrNo,string ClientID,DateTime FromDate,DateTime ToDate,string strRemarks,string status,char flag,string UserId)
		{

			
			try
			{		
				SqlCommand cmd = new SqlCommand("Update_Non_Billable_Clients",this.mConnNSDL);
				cmd.CommandType  = CommandType.StoredProcedure ;
				SqlParameter oParam = new SqlParameter();
				oParam.ParameterName = "@NonBillableType";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				if(NonBillableType=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = NonBillableType;   
				cmd.Parameters.Add(oParam);
				
				
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@SrNo";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				if(SrNo=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = SrNo.Trim();   
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@NonBillableValue";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				if(ClientID=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = ClientID.Trim();   
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@FromDate";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.DateTime;
				if(FromDate==System.DateTime.MinValue)
					oParam.Value=DBNull.Value;
				else
					oParam.Value = FromDate.ToString("yyyy-MM-dd");  
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@ToDate";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.DateTime;
				if(ToDate==System.DateTime.MinValue)
					oParam.Value=DBNull.Value;
				else
					oParam.Value = ToDate.ToString("yyyy-MM-dd");  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@Status";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Int;
				oParam.Value =status;  
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@flag";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Char;
				oParam.Size =1; 
				oParam.Value =flag;  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@EntryBy";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =8; 
				oParam.Value = UserId;  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@Remarks";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =255; 
				oParam.Value = strRemarks;  
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@errorcode";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.Int;
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@errordata";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =80; 
				cmd.Parameters.Add(oParam);

				cmd.ExecuteReader(); 
  
				return Convert.ToString(cmd.Parameters["@errordata"].Value);
				
			}
			catch(Exception ex)
			{
				mLastError =  ex.Message;
				//return null;
				return "Record Cannot be inserted";

			}
		}
        //Added by kajal 29/05/2018

        public System.Data.DataSet SearchNonBillableCASClients(string ClientID, DateTime FromDate, DateTime ToDate, string status,
        ref int TotalRecords, int CurrentPage, int PageSize)
        {

            System.Data.DataSet oDs = new DataSet();
            try
            {
                SqlCommand cmd = new SqlCommand("View_Non_Billable_CAS_Clients", this.mConnNSDL);
                cmd.CommandType = CommandType.StoredProcedure;

                SqlParameter oParam = new SqlParameter();
                oParam.ParameterName = "@ClientId";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.Int;
                if (ClientID == "")
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = ClientID;
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@FromDate";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.DateTime;
                if (FromDate == System.DateTime.MinValue)
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = FromDate.ToString("yyyy-MM-dd");
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@ToDate";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.DateTime;
                if (ToDate == System.DateTime.MinValue)
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = ToDate.ToString("yyyy-MM-dd");
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@Status";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.Int;
                if (status.Trim().ToUpper().Equals("0"))
                    oParam.Value = System.DBNull.Value;
                else
                    oParam.Value = status;
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@CurrentPage";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.Int;
                oParam.Value = CurrentPage;
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@PageSize";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.Int;
                oParam.Value = PageSize;
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@TotalRecs";
                oParam.Direction = ParameterDirection.Output;
                oParam.SqlDbType = SqlDbType.Int;
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@errorcode";
                oParam.Direction = ParameterDirection.Output;
                oParam.SqlDbType = SqlDbType.Int;
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@errordata";
                oParam.Direction = ParameterDirection.Output;
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 80;
                cmd.Parameters.Add(oParam);

                SqlDataAdapter adap = new SqlDataAdapter(cmd);
                adap.Fill(oDs);
                if (oDs.Tables[0].Rows.Count == 0)
                {
                    return null;
                }
                else
                {
                    TotalRecords = System.Int32.Parse(cmd.Parameters["@TotalRecs"].Value.ToString());
                    return oDs;
                }
            }
            catch (Exception ex)
            {
                mLastError = ex.Message;
                return null;
            }
        }
        public string UpdateNonBillableCASClients(string NonBillableType, string SrNo, string ClientID, DateTime FromDate, DateTime ToDate, string strRemarks, string status, char flag, string UserId)
        {
            try
            {
                SqlCommand cmd = new SqlCommand("Update_Non_Billable_CAS_Clients", this.mConnNSDL);
                cmd.CommandType = CommandType.StoredProcedure;
                SqlParameter oParam = new SqlParameter();
                oParam.ParameterName = "@NonBillableType";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.VarChar;
                if (NonBillableType == "")
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = NonBillableType;
                cmd.Parameters.Add(oParam);
                
                oParam = new SqlParameter();
                oParam.ParameterName = "@SrNo";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.VarChar;
                if (SrNo == "")
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = SrNo.Trim();
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@NonBillableValue";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.VarChar;
                if (ClientID == "")
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = ClientID.Trim();
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@FromDate";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.DateTime;
                if (FromDate == System.DateTime.MinValue)
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = FromDate.ToString("yyyy-MM-dd");
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@ToDate";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.DateTime;
                if (ToDate == System.DateTime.MinValue)
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = ToDate.ToString("yyyy-MM-dd");
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@Status";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.Int;
                oParam.Value = status;
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@flag";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.Char;
                oParam.Size = 1;
                oParam.Value = flag;
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@EntryBy";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 8;
                oParam.Value = UserId;
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@Remarks";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 255;
                oParam.Value = strRemarks;
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@errorcode";
                oParam.Direction = ParameterDirection.Output;
                oParam.SqlDbType = SqlDbType.Int;
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@errordata";
                oParam.Direction = ParameterDirection.Output;
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 80;
                cmd.Parameters.Add(oParam);

                cmd.ExecuteReader();

                return Convert.ToString(cmd.Parameters["@errordata"].Value);

            }
            catch (Exception ex)
            {
                mLastError = ex.Message;
                //return null;
                return "Record Cannot be inserted";

            }
        }

        public string ChangeNonBillableCASClientStatus(string ReleasedClients, char flag, string UserId)
        {
            try
            {
                SqlCommand cmd = new SqlCommand("UpdateNonBillableCASClients", this.mConnNSDL);
                cmd.CommandType = CommandType.StoredProcedure;

                SqlParameter oParam = new SqlParameter();
                oParam.ParameterName = "@ReleasedClients";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 8000;
                if (ReleasedClients == "")
                    oParam.Value = DBNull.Value;
                else
                    oParam.Value = ReleasedClients;
                cmd.Parameters.Add(oParam);



                oParam = new SqlParameter();
                oParam.ParameterName = "@UserId";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 20;
                oParam.Value = UserId;
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@flag";
                oParam.Direction = ParameterDirection.Input;
                oParam.SqlDbType = SqlDbType.Char;
                oParam.Size = 1;
                oParam.Value = flag;
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@errorcode";
                oParam.Direction = ParameterDirection.Output;
                oParam.SqlDbType = SqlDbType.Int;
                cmd.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@errordata";
                oParam.Direction = ParameterDirection.Output;
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 80;
                cmd.Parameters.Add(oParam);

                cmd.ExecuteNonQuery();

                return Convert.ToString(cmd.Parameters["@errordata"].Value);

                //				cmd.ExecuteNonQuery(); 
                //				return true;
            }
            catch (Exception ex)
            {
                mLastError = ex.Message;
                return "";
            }

        }
        //end

        public string ChangeNonBillableClientStatus(string ReleasedClients,char flag,string UserId)
		{
			try
			{
				SqlCommand cmd = new SqlCommand("UpdateNonBillableClients",this.mConnNSDL);
				cmd.CommandType  = CommandType.StoredProcedure ;

				SqlParameter oParam = new SqlParameter();
				oParam.ParameterName = "@ReleasedClients";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size=8000;  
				if(ReleasedClients=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value=  ReleasedClients;
				cmd.Parameters.Add(oParam);

				

				oParam =new SqlParameter();
				oParam.ParameterName = "@UserId";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =20;
				oParam.Value =UserId;
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@flag";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Char;
				oParam.Size=1;  
				oParam.Value =flag;  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@errorcode";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.Int;
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@errordata";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =80; 
				cmd.Parameters.Add(oParam);

				cmd.ExecuteNonQuery(); 
  
				return Convert.ToString(cmd.Parameters["@errordata"].Value);

//				cmd.ExecuteNonQuery(); 
//				return true;
			}
			catch(Exception ex)
			{
				mLastError =  ex.Message;
				return "";
			}

		}
		public System.Data.DataSet SearchNonBillableISIN(string ISINNo,string CompanyName ,DateTime FromDate,DateTime ToDate,string status)
		{

			System.Data.DataSet oDs = new DataSet();
			try
			{				
				SqlCommand cmd = new SqlCommand("View_Non_Billable_ISINs",this.mConnNSDL);
				cmd.CommandType  = CommandType.StoredProcedure ;

				SqlParameter oParam = new SqlParameter();
				oParam.ParameterName = "@ISINNo";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				if(ISINNo=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = ISINNo;   
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@CompanyName";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				if(ISINNo=="")
				{
						oParam.Value=DBNull.Value;
				}
				else
				{
					if(CompanyName=="")
					{
						oParam.Value=DBNull.Value;
					}
					else
					{
						oParam.Value = CompanyName;   
					}
				}
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@FromDate";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.DateTime;
				if(FromDate==System.DateTime.MinValue)
					oParam.Value=DBNull.Value;
				else
					oParam.Value = FromDate.ToString("yyyy-MM-dd");  
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@ToDate";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.DateTime;
				if(ToDate== System.DateTime.MinValue)
					oParam.Value=DBNull.Value;
				else
					oParam.Value = ToDate.ToString("yyyy-MM-dd");  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@Status";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Int;
				oParam.Value =status;  
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@errorcode";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.Int;
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@errordata";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =80; 
				cmd.Parameters.Add(oParam);

				SqlDataAdapter adap = new SqlDataAdapter(cmd);
				adap.Fill(oDs); 
				if(oDs.Tables[0].Rows.Count ==0 )
				{
					return null;
				}
				else
					return oDs; 
			}
			catch(Exception ex)
			{
				mLastError =  ex.Message;
				return null;
			}
		}

		public string UpdateNonBillableISIN(string ISINNo,DateTime FromDate,DateTime ToDate,string status,char flag ,string UserId)
		{
			try
			{		
				SqlCommand cmd = new SqlCommand("Update_Non_Billable_ISINS",this.mConnNSDL);
				cmd.CommandType  = CommandType.StoredProcedure ;
				SqlParameter oParam = new SqlParameter();
				oParam.ParameterName = "@ISINNo";
				oParam.Direction = ParameterDirection.Input ;
				oParam.SqlDbType = SqlDbType.VarChar;
				if(ISINNo=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = ISINNo;   
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@FromDate";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.DateTime;
				if(FromDate==System.DateTime.MinValue)
					oParam.Value=DBNull.Value;
				else
					oParam.Value = FromDate.ToString("yyyy-MM-dd");  
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@ToDate";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.DateTime;
				if(ToDate==System.DateTime.MinValue)
					oParam.Value=DBNull.Value;
				else
					oParam.Value = ToDate.ToString("yyyy-MM-dd");  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@Status";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Int;
				oParam.Value =status;  
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@flag";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Char;
				oParam.Size =1; 
				oParam.Value =flag;  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@EntryBy";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =8; 
				oParam.Value = UserId;  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@errorcode";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.Int;
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@errordata";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =80; 
				cmd.Parameters.Add(oParam);

				cmd.ExecuteReader(); 
  
				return Convert.ToString(cmd.Parameters["@errordata"].Value);
				
			}
			catch(Exception ex)
			{
				mLastError =  ex.Message;
				//return null;
				return "Record Cannot be inserted";
			}
		}

		public string ChangeNonBillableIsinStatus(string ReleasedIsins,string flag,string UserId)
		{
			try
			{
				SqlCommand cmd = new SqlCommand("UpdateNonBillableIsins",this.mConnNSDL);
				cmd.CommandType  = CommandType.StoredProcedure ;

				SqlParameter oParam = new SqlParameter();
				oParam.ParameterName = "@ReleasedIsins";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size=8000;  
				if(ReleasedIsins=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value=  ReleasedIsins;
				cmd.Parameters.Add(oParam);

				oParam =new SqlParameter();
				oParam.ParameterName = "@UserId";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =20;
				oParam.Value =UserId;
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@flag";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Char;
				oParam.Size=1;  
				oParam.Value =flag;  
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@errorcode";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.Int;
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@errordata";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =80; 
				cmd.Parameters.Add(oParam);

				cmd.ExecuteNonQuery(); 
  
				return Convert.ToString(cmd.Parameters["@errordata"].Value);
				
			}
			catch(Exception ex)
			{
				mLastError =  ex.Message;
				return "";
			}

		}
		public bool UpdatePOABlockTimeDetails(string strPoaId,string strAllowHoldings, DateTime dtStartTime,DateTime dtEndTime,string UserId)
		{		
			try
			{	
				SqlConnection oConnection = this.mConnNSDL; 
				SqlCommand myCommand = new SqlCommand();

				string QueryStr =	"UPDATE POA_MASTER SET" + 
					" BLOCK_HOLDINGS='"+strAllowHoldings+"',"+
					" BLOCK_START_TIME='"+dtStartTime+"',"+
					" BLOCK_END_TIME='"+dtEndTime+"',"+
					" LAST_MODIFIED_BY='"+UserId +"' "+
					" WHERE POA_ID= '"+ strPoaId +"'" ;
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

		public System.Data.DataView getPOADetails()
		{
			//string sConnect="Data Source=winsoft2003;Initial Catalog=eDPBOS_NSDL;user id=sa;password=;";     
			SqlConnection oConnection = this.mConnNSDL;
			System.Data.DataTable  POA_Details  = new System.Data.DataTable (); 			
			try
			{	
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter("SELECT * from POA_MASTER",this.mConnNSDL);// where INST_CODE <> 'PAN' order by [DESCRIPTION]",oConnection );  							
				oDataAdap.Fill(POA_Details);	
				System.Data.DataView dvPOA = new System.Data.DataView(POA_Details)  ; 						
				return(dvPOA);			
			}
			catch (Exception ex)
			{
					
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}
		public bool ChangeAllPOABlockTimeDetails(
			string strStartTime,string strEndTime,
			string opID,string ChangedValue)
		{		
			try
			{	
				SqlConnection oConnection = this.mConnNSDL;
				SqlCommand myCommand = new SqlCommand();

				
				string QueryStr ="";
				QueryStr="UPDATE POA_MASTER SET "
					+ " BLOCK_START_TIME=  "
					+ " case when @StartTime='Y' and DATEADD(mi,@ChangedValue,BLOCK_START_TIME) <= BLOCK_END_TIME"
					+ " THEN  "
					+ " DATEADD(mi,@ChangedValue,BLOCK_START_TIME) "
					+ " ELSE "
					+ " BLOCK_START_TIME "
					+ " END, "
					+ " BLOCK_END_TIME= "
					+ " case when @EndTime='Y' and (DATEADD(mi,@ChangedValue,BLOCK_END_TIME) >= BLOCK_START_TIME or @ChangedValue > 0)"
					+ " THEN "
					+ " DATEADD(mi,@ChangedValue,BLOCK_END_TIME) "
					+ " ELSE "
					+ " BLOCK_END_TIME "
					+ " END ";
/*
				if(ExcludeInterDP.ToUpper()=="Y")
				{
					QueryStr += " where inst_code not in('D','I','Q')";
				}
*/				
				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				

				myCommand.Parameters.Add(new SqlParameter("@ChangedValue",SqlDbType.Int));
				myCommand.Parameters.Add(new SqlParameter("@StartTime",SqlDbType.VarChar));
				myCommand.Parameters.Add(new SqlParameter("@EndTime",SqlDbType.VarChar));
				//myCommand.Parameters.Add(new SqlParameter("@SpecialTime",SqlDbType.VarChar));

				myCommand.Parameters["@StartTime"].Value = strStartTime;
				myCommand.Parameters["@EndTime"].Value = strEndTime;
				//myCommand.Parameters["@SpecialTime"].Value = SpecialTime;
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


		public DataSet GetBillInvoices()
		{
			try
			{


				//SqlCommand sqlCmd=new SqlCommand ("select  distinct left(datename(m,TO_DATE),3) + '-' + cast(YEAR(TO_DATE) as varchar) 'InvoiceMonth' ,cast(year(To_DATE) as varchar) +  right('00' + cast(month(TO_DATE) as varchar),2) 'Invoice_No',TO_DATE  from printed_bill_info order by TO_DATE",this.NSDLDataConnection);
				SqlCommand sqlCmd=new SqlCommand ("SELECT InvoiceMonth,Invoice_No,TO_DATE FROM vBillInvoices ORDER BY TO_DATE",this.NSDLDataConnection);
				sqlCmd.CommandType=CommandType.Text;

				DataSet ds=new DataSet ();
				SqlDataAdapter dtAPT=new SqlDataAdapter (sqlCmd);
				dtAPT.Fill(ds);

				if(ds.Tables[0].Rows.Count==0)
					return null;
				return ds;
			}
			catch(Exception ex )
			{
				this.mLastError = ex.Message ;
				return null ;
			}
		}

		public DataSet GetBillInvoicePeriod(string sInvoice)
		{
			try
			{
				SqlCommand sqlCmd=new SqlCommand ("select convert(varchar(10),min(FROM_DATE),103) 'FROM_DATE',convert(varchar(10),max(TO_DATE),103) 'TO_DATE' from printed_bill_info where invoice_no like '" + sInvoice +"%'",this.NSDLDataConnection);
				sqlCmd.CommandType=CommandType.Text;

				DataSet ds=new DataSet ();
				SqlDataAdapter dtAPT=new SqlDataAdapter (sqlCmd);
				dtAPT.Fill(ds);

				if(ds.Tables[0].Rows.Count==0)
					return null;
				return ds;
			}
			catch(Exception ex )
			{
				this.mLastError = ex.Message ;
				return null ;
			}
		}

		public bool ValidateBillDateRange(string strBillType, DateTime dtFromDate, DateTime dtToDate, string CheckForSingleOrMultipleFlag, ref string strReturnMsg)
		{
			/*
			 * This function is used to find out whether there are any records existing for the date range
			 * passed as parameter to the function and further to the SP. If records exist for the given
			 * date range then function will return true otherwise false with the strReturnMsg variable filled 
			 * with reason for the same.
			 */
			try
			{
				string tmpRetVal="";
				string tmpRetMsg="";	
				
				// Call to SP
				SqlCommand sqlCmd = new SqlCommand("ValidateBillDateRange",this.NSDLDataConnection);
				sqlCmd.CommandType=CommandType.StoredProcedure;

				// Mentioning the datatypes for the input and output parameters passed to SP.
				sqlCmd.Parameters.Add(new SqlParameter("@BillType",SqlDbType.VarChar,2));
				sqlCmd.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.DateTime));
				sqlCmd.Parameters.Add(new SqlParameter("@CheckForSingleOrMultipleBill",SqlDbType.VarChar,1));
				SqlParameter outParameter1 = new SqlParameter("@Retval",SqlDbType.VarChar, 10);
				outParameter1.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter1);	
				SqlParameter outParameter2 = new SqlParameter("@RetMsg",SqlDbType.VarChar, 255);
				outParameter2.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter2);	

				// Initialising the parameters
				sqlCmd.Parameters["@BillType"].Value = strBillType;
				sqlCmd.Parameters["@FromDate"].Value = dtFromDate;
				sqlCmd.Parameters["@ToDate"].Value = dtToDate;
				sqlCmd.Parameters["@CheckForSingleOrMultipleBill"].Value = CheckForSingleOrMultipleFlag;
				sqlCmd.Parameters["@Retval"].Value = System.DBNull.Value;
				sqlCmd.Parameters["@RetMsg"].Value = System.DBNull.Value;
				
				// Filling the Dataset
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(sqlCmd);			
				DataSet  oDSValidateDtRange = new DataSet();			
				oDbAdptr.Fill(oDSValidateDtRange,"ValidateDateRange");

				// Retreiving values of the output parameters
				tmpRetVal = sqlCmd.Parameters["@Retval"].Value.ToString(); 
				tmpRetMsg = sqlCmd.Parameters["@RetMsg"].Value.ToString();

				// Checking the values of output parameters and accordingly taking necessary action
				if(tmpRetVal.ToUpper() == "FALSE")
				{
					strReturnMsg = tmpRetMsg;
					return false;
				}
				else 
					return true;
			}
			catch(Exception ex )
			{
				this.mLastError = ex.Message ;
				return false ;
			}
	
		}
		public DataSet getKYCCompliance(string strBranch, DateTime dtActivationDateFrom, DateTime dtActivationDateTo,
			string strStatus, string strKYCCompliance, string strNonComplianceReason, string strClientName,
			int iClientIdFrom, int iClientIdTo, string strSelectiveClientIds, string strSelectionMode,
			int CurrentPage,int PageSize,ref int totalRecords)
		{
			
			try
			{
				DataSet dsKYCCompliance = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdKYCCompliance = new SqlCommand("PRC_CLI_GETBOKYCCOMPLIANCE",nwconnect);
				oCmdKYCCompliance.CommandType =CommandType.StoredProcedure;

				oCmdKYCCompliance.Parameters.Add(new SqlParameter("@branch",SqlDbType.VarChar,6));
				oCmdKYCCompliance.Parameters.Add(new SqlParameter("@ClientIdFrom",SqlDbType.Int));
				oCmdKYCCompliance.Parameters.Add(new SqlParameter("@ClientIdTo",SqlDbType.Int));
				oCmdKYCCompliance.Parameters.Add(new SqlParameter("@ActivationDateFrom",SqlDbType.DateTime));
				oCmdKYCCompliance.Parameters.Add(new SqlParameter("@ActivationDateTo",SqlDbType.DateTime));
				oCmdKYCCompliance.Parameters.Add(new SqlParameter("@ClientName",SqlDbType.VarChar,50));
				oCmdKYCCompliance.Parameters.Add(new SqlParameter("@Status",SqlDbType.VarChar,24));
				oCmdKYCCompliance.Parameters.Add(new SqlParameter("@KYCCompliance",SqlDbType.VarChar,3));
				oCmdKYCCompliance.Parameters.Add(new SqlParameter("@NonComplianceReason",SqlDbType.VarChar,255));
				oCmdKYCCompliance.Parameters.Add(new SqlParameter("@SelectiveClientIds",SqlDbType.VarChar,180));
				oCmdKYCCompliance.Parameters.Add(new SqlParameter("@SelectionMode",SqlDbType.VarChar,2));
				oCmdKYCCompliance.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdKYCCompliance.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdKYCCompliance.Parameters.Add(outParameter);
	
				if(strBranch.ToString().Trim() != "" )
					oCmdKYCCompliance.Parameters["@branch"].Value = strBranch.Trim();
				else
					oCmdKYCCompliance.Parameters["@branch"].Value = System.DBNull.Value;
					
				if(iClientIdFrom != 0)
					oCmdKYCCompliance.Parameters["@ClientIdFrom"].Value = iClientIdFrom;
				else
					oCmdKYCCompliance.Parameters["@ClientIdFrom"].Value = System.DBNull.Value;

				if(iClientIdTo != 0 )
					oCmdKYCCompliance.Parameters["@ClientIdTo"].Value = iClientIdTo ;
				else
					oCmdKYCCompliance.Parameters["@ClientIdTo"].Value = System.DBNull.Value;

				if(dtActivationDateFrom != DateTime.MinValue) 
					oCmdKYCCompliance.Parameters["@ActivationDateFrom"].Value = dtActivationDateFrom ;
				else
					oCmdKYCCompliance.Parameters["@ActivationDateFrom"].Value = System.DBNull.Value;

				if(dtActivationDateTo != DateTime.MinValue)
					oCmdKYCCompliance.Parameters["@ActivationDateTo"].Value = dtActivationDateTo;
				else
					oCmdKYCCompliance.Parameters["@ActivationDateTo"].Value = System.DBNull.Value;
			
				if(strClientName.Trim() != "")
					oCmdKYCCompliance.Parameters["@ClientName"].Value = strClientName;
				else
					oCmdKYCCompliance.Parameters["@ClientName"].Value = System.DBNull.Value;	

				if(strStatus.Trim() != "" && strStatus.Trim() != "0")
					oCmdKYCCompliance.Parameters["@Status"].Value = strStatus;
				else
					oCmdKYCCompliance.Parameters["@Status"].Value = System.DBNull.Value;	
				
				if(strKYCCompliance.Trim() != "" )
					oCmdKYCCompliance.Parameters["@KYCCompliance"].Value = strKYCCompliance;
				else
					oCmdKYCCompliance.Parameters["@KYCCompliance"].Value = System.DBNull.Value;
			
				if(strNonComplianceReason.Trim() != "")
					oCmdKYCCompliance.Parameters["@NonComplianceReason"].Value = strNonComplianceReason;
				else
					oCmdKYCCompliance.Parameters["@NonComplianceReason"].Value = System.DBNull.Value;


				if(strSelectiveClientIds.Trim() != "")
					oCmdKYCCompliance.Parameters["@SelectiveClientIds"].Value = strSelectiveClientIds;
				else
					oCmdKYCCompliance.Parameters["@SelectiveClientIds"].Value = System.DBNull.Value;

				if(strSelectionMode.Trim() != "")
					oCmdKYCCompliance.Parameters["@SelectionMode"].Value = strSelectionMode;	
				else
					oCmdKYCCompliance.Parameters["@SelectionMode"].Value = System.DBNull.Value;	
				oCmdKYCCompliance.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdKYCCompliance.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdKYCCompliance);			
				oDbAdptr.Fill(dsKYCCompliance,"KYC_Compliance");
				
				totalRecords = (int) oCmdKYCCompliance.Parameters["@TotalRecs"].Value;
				
				return dsKYCCompliance;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}

		}
		public DataSet getKYCCompliantClientDetails(int iClientId,int iAcctId)
		{
			try
			{
				DataSet dsKYCCompliance = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdKYCCompliance;
			    //oCmdKYCCompliance = new SqlCommand("select * from bo_kyc_compliance where (client_id = " + iClientId +") or ("+ iClientId +" = 0  and acct_id = " + iAcctId + " )" ,nwconnect);
				oCmdKYCCompliance = new SqlCommand("select * from bo_kyc_compliance where acct_id = " + iAcctId ,nwconnect);
				oCmdKYCCompliance.CommandType =CommandType.Text;
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdKYCCompliance);			
				oDbAdptr.Fill(dsKYCCompliance,"KYC_Compliance");
				return dsKYCCompliance;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}

		}
		public DataSet getKYCProofDetails(string sType)
		{
			try
			{
				DataSet dsKYCProof = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdKYCProof;
				
				oCmdKYCProof = new SqlCommand("select * from kyc_proof where type = '" + sType +"'" ,nwconnect);
				
				oCmdKYCProof.CommandType =CommandType.Text;
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdKYCProof);			
				oDbAdptr.Fill(dsKYCProof,"KYC_Proof");
				return dsKYCProof;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}

		}
		public string getKYCProofDesc(int Code )
		{
			try
			{
				DataSet dsKYCProof = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdKYCProof;
				string sDesc="";
				oCmdKYCProof = new SqlCommand("select description from kyc_proof where code = " + Code +"" ,nwconnect);
				
				oCmdKYCProof.CommandType =CommandType.Text;
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdKYCProof);			
				oDbAdptr.Fill(dsKYCProof,"KYC_Proof");
				
				if(dsKYCProof.Tables[0].Rows.Count> 0)
					sDesc=dsKYCProof.Tables[0].Rows[0]["description"].ToString();
				
				return sDesc;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}

		}
		public void UpdateKYCCompliantClients(int iClientId,int iAcctId, string strIsCompliant, string strReason , string strProofId1, string strProofId2, string strProofIdOthr, string strProofAddr1, string strProofAddr2, string strProofAddrOthr,
			string strSHldrProofId1,string strSHldrProofId2,string strSHldrProofIdOthr,string strSHldrProofAddr1,string strSHldrProofAddr2,string strSHldrProofAddrOthr,
			string strTHldrProofId1,string strTHldrProofId2,string strTHldrProofIdOthr,string strTHldrProofAddr1,string strTHldrProofAddr2,string strTHldrProofAddrOthr,string strUserId, string strQueryType)
		{
			try
			{
				System.IFormatProvider format = new System.Globalization.CultureInfo("en-US",true );  
				string strQuery = "";

				if(strQueryType == "I")
				{
					strQuery = "insert into bo_kyc_compliance(CLIENT_ID,ACCT_ID,KYC_COMPLIANCE,NON_COMPLIANCE_REASON,PROOF_ID1,PROOF_ID2,PROOF_ID_OTHER,PROOF_ADDR1,PROOF_ADDR2,PROOF_ADDR_OTHER,"
						+ "SECOND_HOLDER_PROOF_ID1,SECOND_HOLDER_PROOF_ID2,SECOND_HOLDER_PROOF_ID_OTHER,SECOND_HOLDER_PROOF_ADDR1,"
						+ "SECOND_HOLDER_PROOF_ADDR2,SECOND_HOLDER_PROOF_ADDR_OTHER,"
						+ "THIRD_HOLDER_PROOF_ID1,THIRD_HOLDER_PROOF_ID2,THIRD_HOLDER_PROOF_ID_OTHER,THIRD_HOLDER_PROOF_ADDR1,"
						+ "THIRD_HOLDER_PROOF_ADDR2,THIRD_HOLDER_PROOF_ADDR_OTHER,ENTRY_BY,ENTRY_ON)" 
						+ "values(" + iClientId + ","+ iAcctId + ",'" + strIsCompliant + "','" + strReason + "','" + strProofId1 + "','" + strProofId2 + "','" + strProofIdOthr + "','" + strProofAddr1 + "','" + strProofAddr2 + "','" + strProofAddrOthr + "',"
						+ "'" + strSHldrProofId1+ "','" + strSHldrProofId2+ "','" + strSHldrProofIdOthr+ "','" + strSHldrProofAddr1 + "','" + strSHldrProofAddr2 + "','" + strSHldrProofAddrOthr+ "' ,"
						+ "'" + strTHldrProofId1+ "','" + strTHldrProofId2+ "','" + strTHldrProofIdOthr+ "','" + strTHldrProofAddr1 + "','" + strTHldrProofAddr2 + "','" + strTHldrProofAddrOthr+ "'" 
						+ ", '" + strUserId + "','" + DateTime.Now.ToString(format) + "')";
				}
				else
				{
					strQuery = "update bo_kyc_compliance set client_id= "+ iClientId  +", KYC_COMPLIANCE = '" + strIsCompliant + "',"
						+ "NON_COMPLIANCE_REASON = '" + strReason + "',"
						+ "ENTRY_BY = '" + strUserId + "',"
						+ "ENTRY_ON = '" + DateTime.Now + "',"
						+ "PROOF_ID1= '" + strProofId1 + "'," 
						+ "PROOF_ID2= '" + strProofId2 + "',"
						+ "PROOF_ID_OTHER= '" + strProofIdOthr + "',"
						+ "PROOF_ADDR1= '" + strProofAddr1 + "',"
						+ "PROOF_ADDR2= '" + strProofAddr2 + "',"
						+ "PROOF_ADDR_OTHER= '" + strProofAddrOthr  + "'"


						+ ", SECOND_HOLDER_PROOF_ID1= '" + strSHldrProofId1 + "'," 
						+ "SECOND_HOLDER_PROOF_ID2= '" + strSHldrProofId2 + "',"
						+ "SECOND_HOLDER_PROOF_ID_OTHER= '" + strSHldrProofIdOthr + "',"
						+ "SECOND_HOLDER_PROOF_ADDR1= '" + strSHldrProofAddr1 + "',"
						+ "SECOND_HOLDER_PROOF_ADDR2= '" + strSHldrProofAddr2 + "',"
						+ "SECOND_HOLDER_PROOF_ADDR_OTHER= '" + strSHldrProofAddrOthr  + "'"

						+ ",THIRD_HOLDER_PROOF_ID1= '" + strTHldrProofId1 + "'," 
						+ "THIRD_HOLDER_PROOF_ID2= '" + strTHldrProofId2 + "',"
						+ "THIRD_HOLDER_PROOF_ID_OTHER= '" + strTHldrProofIdOthr + "',"
						+ "THIRD_HOLDER_PROOF_ADDR1= '" + strTHldrProofAddr1 + "',"
						+ "THIRD_HOLDER_PROOF_ADDR2= '" + strTHldrProofAddr2 + "',"
						+ "THIRD_HOLDER_PROOF_ADDR_OTHER= '" + strTHldrProofAddrOthr  + "'"


						+ " where (client_id = " + iClientId +") or ("+ iClientId +" = 0  and acct_id = " + iAcctId + " )" ; 	

				}
				SqlCommand oCmdKYCCompliance  = new SqlCommand(); 
				oCmdKYCCompliance.Connection = this.mConnNSDL ;						
				oCmdKYCCompliance.CommandText  = strQuery; 
				oCmdKYCCompliance.ExecuteNonQuery(); 
				oCmdKYCCompliance.Dispose(); 
			}
			catch(Exception Ex)
			{
				this.mLastError = Ex.Message;
				
			}
		
		}


		public DataSet getClientDetails (int ClientId,string UserId)
		{
			try
			{
				DataSet dsClientDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdClientDetails;
				
				oCmdClientDetails = new SqlCommand("PRC_MIS_CLIENTDETAILS",nwconnect);
				oCmdClientDetails.CommandType =CommandType.StoredProcedure;
				oCmdClientDetails.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int));    
				oCmdClientDetails.Parameters["@ClientId"].Value = ClientId;
				
				oCmdClientDetails.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,6));    
				oCmdClientDetails.Parameters["@UserId"].Value = UserId;

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientDetails);			
				oDbAdptr.Fill(dsClientDetails,"CLIENTDETAILS");
				
				return dsClientDetails;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public System.Data.DataSet getTempBoClientDetails(string AcctId,string ClientId,string ShortName,string FirstHolderName,int BnfcryStatusCode,bool ind,bool corp ,bool cm ,string User,ref int TotalRecords ,int CurrentPage,int PageSize)
		{
			if(AcctId=="") { AcctId="%";}
			if(ClientId=="") { ClientId="%";}
			if(ShortName=="") { ShortName="%";}
			if(FirstHolderName=="") {FirstHolderName ="%";}

			AcctId=AcctId.Replace('?','_');
			ClientId=ClientId.Replace('?','_');
			ShortName=ShortName.Replace('?','_');
			FirstHolderName=FirstHolderName.Replace('?','_');

			AcctId=AcctId.Replace('*','%');
			ClientId=ClientId.Replace('*','%'); 
			ShortName=ShortName.Replace('*','%');
			FirstHolderName=FirstHolderName.Replace('*','%');

			AcctId=AcctId.Replace("'","");
			ClientId=ClientId.Replace("'","");
			ShortName=ShortName.Replace("'","");
			FirstHolderName=FirstHolderName.Replace("'","");
			try
			{
				DataSet DSBoCleintDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdBoCleintDetails = new SqlCommand("SearchTempBoClientDetailsByPage",nwconnect);
				oCmdBoCleintDetails.CommandType =CommandType.StoredProcedure;
				oCmdBoCleintDetails.CommandTimeout = 120;

				//BnfcryStatusCode
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@AcctId",SqlDbType.VarChar, 14));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.VarChar, 14));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@ShortName",SqlDbType.VarChar, 16));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@FirstHolderName",SqlDbType.VarChar,140));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@Status",SqlDbType.Int));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@ind",SqlDbType.Int));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@corp",SqlDbType.Int));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@cm",SqlDbType.Int));

				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@User",SqlDbType.VarChar, 8));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdBoCleintDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdBoCleintDetails.Parameters.Add(outParameter);

				


				oCmdBoCleintDetails.Parameters["@AcctId"].Value = AcctId;
				oCmdBoCleintDetails.Parameters["@ClientId"].Value =ClientId;			
				oCmdBoCleintDetails.Parameters["@ShortName"].Value =ShortName;	
				oCmdBoCleintDetails.Parameters["@FirstHolderName"].Value =FirstHolderName;	
				oCmdBoCleintDetails.Parameters["@Status"].Value = BnfcryStatusCode;

				if (ind)
					oCmdBoCleintDetails.Parameters["@ind"].Value =1;	
				else
					oCmdBoCleintDetails.Parameters["@ind"].Value =0;	

				if (corp)
					oCmdBoCleintDetails.Parameters["@corp"].Value =1;	
				else 
					oCmdBoCleintDetails.Parameters["@corp"].Value =0;	

				if(cm)
					oCmdBoCleintDetails.Parameters["@cm"].Value =1;	
				else 
					oCmdBoCleintDetails.Parameters["@cm"].Value =0;	

				
				oCmdBoCleintDetails.Parameters["@User"].Value =User;	
				oCmdBoCleintDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdBoCleintDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdBoCleintDetails);			
				oDbAdptr.Fill(DSBoCleintDetails,"BO_CLIENT_MASTER");
				TotalRecords = System.Int32.Parse(oCmdBoCleintDetails.Parameters["@TotalRecs"].Value.ToString()); 
				return DSBoCleintDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public DateTime getMaxIncrRefDate(string sTableName)
		{
			System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB", true);
			DateTime MaxIncrRefDate;
			MaxIncrRefDate = System.DateTime.MinValue;
			System.Data.SqlClient.SqlDataReader oRdr = null; 
			try
			{
				System.Data.SqlClient.SqlCommand oComm = null;  
				oComm = new System.Data.SqlClient.SqlCommand();
				oComm.CommandText = "SELECT MAX(Incremental_Ref_Date_Time) FROM HEADER_RECORDS " +
					" WHERE TABLE_NAME = @TABLE_NAME AND full_incremental_flag <> 'D' ";
				oComm.Parameters.Add(new SqlParameter("@TABLE_NAME",SqlDbType.VarChar,32));
				oComm.Parameters["@TABLE_NAME"].Value=sTableName;
				oComm.Connection = this.mConnNSDL; 
				string dt =oComm.ExecuteScalar().ToString();
				MaxIncrRefDate = System.DateTime.Parse(dt);
				return MaxIncrRefDate;
				
			}
			catch(Exception ex)
			{
				if(oRdr != null)
					oRdr.Close();
				mLastError = ex.Message;
				return MaxIncrRefDate;
			}
		}

		public System.Data.DataSet getNonBillableTxnDetails(DateTime BillPeriodFrom,DateTime BillPeriodTo,string strInstType,string strClientId,string strTargetClientId,string strMarkStatus,long iTransNo,int iPledgeNo,string strISIN,string strStatus,int CurrentPage,int PageSize,ref int TotalRecords,string IsSameHolder)
		{
			
			try
			{
				DataSet DSNonBillableDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdNonBillable = new SqlCommand("PRC_BILL_GetTransactionsForBillableFlag",nwconnect);
				oCmdNonBillable.CommandType =CommandType.StoredProcedure;
				oCmdNonBillable.CommandTimeout = 120;

				//BnfcryStatusCode
				oCmdNonBillable.Parameters.Add(new SqlParameter("@BillPeriodFrom",SqlDbType.DateTime));
				oCmdNonBillable.Parameters.Add(new SqlParameter("@BillPeriodTo",SqlDbType.DateTime));
				oCmdNonBillable.Parameters.Add(new SqlParameter("@InstructionType",SqlDbType.VarChar,3));
				oCmdNonBillable.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.VarChar,8));
				oCmdNonBillable.Parameters.Add(new SqlParameter("@TargetClientId",SqlDbType.VarChar,16));
				oCmdNonBillable.Parameters.Add(new SqlParameter("@MarkStatus",SqlDbType.VarChar,3));
				oCmdNonBillable.Parameters.Add(new SqlParameter("@TransactionNo",SqlDbType.BigInt));
				oCmdNonBillable.Parameters.Add(new SqlParameter("@PledgeNo",SqlDbType.Int));
				oCmdNonBillable.Parameters.Add(new SqlParameter("@ISIN",SqlDbType.VarChar,12));
				oCmdNonBillable.Parameters.Add(new SqlParameter("@Status",SqlDbType.VarChar,3));
				oCmdNonBillable.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdNonBillable.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				oCmdNonBillable.Parameters.Add(new SqlParameter("@IsSameHolderTxn",SqlDbType.Char));

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdNonBillable.Parameters.Add(outParameter);

				if(BillPeriodFrom != DateTime.MinValue)
				{
					oCmdNonBillable.Parameters["@BillPeriodFrom"].Value = BillPeriodFrom;
				}
				else
				{
					oCmdNonBillable.Parameters["@BillPeriodFrom"].Value = System.DBNull.Value;
				}
				
				if(BillPeriodTo != DateTime.MinValue)
				{
					oCmdNonBillable.Parameters["@BillPeriodTo"].Value = BillPeriodTo;
				}
				else
				{
					oCmdNonBillable.Parameters["@BillPeriodTo"].Value = System.DBNull.Value;
				}
	
				if(strInstType != "")
				{
					oCmdNonBillable.Parameters["@InstructionType"].Value =strInstType;
				}
				else
				{
					oCmdNonBillable.Parameters["@InstructionType"].Value =System.DBNull.Value;
				}
				if(strClientId !="")
				{
					oCmdNonBillable.Parameters["@ClientId"].Value =strClientId;
				}
				else
				{
					oCmdNonBillable.Parameters["@ClientId"].Value =System.DBNull.Value;
				}
					
				if(strTargetClientId !="")
				{
					oCmdNonBillable.Parameters["@TargetClientId"].Value =strTargetClientId;
				}
				else
				{
					oCmdNonBillable.Parameters["@TargetClientId"].Value =System.DBNull.Value;
				}
				
				if(strMarkStatus !="")
				{
					oCmdNonBillable.Parameters["@MarkStatus"].Value =strMarkStatus;
				}
				else
				{
					oCmdNonBillable.Parameters["@MarkStatus"].Value =System.DBNull.Value;
				}

				if(iTransNo !=0)
				{
					oCmdNonBillable.Parameters["@TransactionNo"].Value =iTransNo;
				}
				else
				{
					oCmdNonBillable.Parameters["@TransactionNo"].Value =System.DBNull.Value;
				}
				if(iPledgeNo !=0)
				{
					oCmdNonBillable.Parameters["@PledgeNo"].Value =iPledgeNo;
				}
				else
				{
					oCmdNonBillable.Parameters["@PledgeNo"].Value =System.DBNull.Value;
				}

				if(strISIN !="")
				{
					oCmdNonBillable.Parameters["@ISIN"].Value =strISIN;
				}
				else
				{
					oCmdNonBillable.Parameters["@ISIN"].Value =System.DBNull.Value;
				}

				if(IsSameHolder!=String.Empty)
				{
					oCmdNonBillable.Parameters["@IsSameHolderTxn"].Value =IsSameHolder;
				}
				else
				{
					oCmdNonBillable.Parameters["@IsSameHolderTxn"].Value =System.DBNull.Value;
				}

				oCmdNonBillable.Parameters["@Status"].Value =System.DBNull.Value;

				
				
				oCmdNonBillable.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdNonBillable.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdNonBillable);			
				oDbAdptr.Fill(DSNonBillableDetails,"NON_BILLABLE_TXNS");
				TotalRecords = System.Int32.Parse(oCmdNonBillable.Parameters["@TotalRecs"].Value.ToString()); 
				return DSNonBillableDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				throw ex;
				
			}
		}
			
		public bool ProcessNonBillableTxns(string strReleaseCSV,string strMarkCSV,string strUnmarkCSV,string strNSDL_WAIVERCSV,string strCLIENT_WAIVERCSV,string strUserId,ref string strRetMsg ,string strIsSameHolder)
		{
			try
			{
				SqlConnection nwconnect = this.mConnNSDL;

				SqlCommand sqlCmd=new SqlCommand ("PRC_BILL_MarkTransactionsForBillableFlag",nwconnect);
				sqlCmd.CommandType=CommandType.StoredProcedure;

				sqlCmd.Parameters.Add(new SqlParameter("@MarkCSV",SqlDbType.VarChar,8000));
				sqlCmd.Parameters["@MarkCSV"].Value=strMarkCSV;

				sqlCmd.Parameters.Add(new SqlParameter("@UnMarkCSV",SqlDbType.VarChar,8000));
				sqlCmd.Parameters["@UnMarkCSV"].Value=strUnmarkCSV;

				sqlCmd.Parameters.Add(new SqlParameter("@NSDL_WAIVERCSV",SqlDbType.VarChar,8000));
				sqlCmd.Parameters["@NSDL_WAIVERCSV"].Value=strNSDL_WAIVERCSV;

				sqlCmd.Parameters.Add(new SqlParameter("@CLIENT_WAIVERCSV",SqlDbType.VarChar,8000));
				sqlCmd.Parameters["@CLIENT_WAIVERCSV"].Value=strCLIENT_WAIVERCSV;

				sqlCmd.Parameters.Add(new SqlParameter("@ReleaseCSV",SqlDbType.VarChar,8000));
				sqlCmd.Parameters["@ReleaseCSV"].Value=strReleaseCSV;

				sqlCmd.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8000));
				sqlCmd.Parameters["@UserId"].Value=strUserId;
				
				sqlCmd.Parameters.Add(new SqlParameter("@IsSameHolderTxnCSV",SqlDbType.VarChar,8000));
				if(strIsSameHolder!= String.Empty) 
				{
					sqlCmd.Parameters["@IsSameHolderTxnCSV"].Value=strIsSameHolder;
				}
				else{
					sqlCmd.Parameters["@IsSameHolderTxnCSV"].Value=DBNull.Value;
				}	

				SqlParameter outParameter = new SqlParameter("@RetVal",SqlDbType.Int);
				outParameter.Value=System.DBNull.Value;

				outParameter.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter);
				
				outParameter = new SqlParameter("@RetMsg",SqlDbType.VarChar,255);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter);
				
				sqlCmd.ExecuteNonQuery();
				int iRetVal = System.Int32.Parse(sqlCmd.Parameters["@RetVal"].Value.ToString()); 
				if(iRetVal == 1)
				{
					strRetMsg = sqlCmd.Parameters["@RetMsg"].Value.ToString();
					return false;
				}
				else
				{
					strRetMsg = sqlCmd.Parameters["@RetMsg"].Value.ToString();
					return true;
				}		


//				SqlDataAdapter dtApt=new SqlDataAdapter (sqlCmd);
//				DataSet ds=new DataSet ();
//				dtApt.Fill(ds);
//				return true;

			}
			catch(Exception ex)
			{
				strRetMsg = ex.Message ;
				throw ex;
				
			}
		}

		public System.Data.DataSet getKeyValueDetails(string sKeyValueCSV,string sOpMode,int CurrentPage,int PageSize,ref int TotalRecords,ref string RetMsg )
		{
			
			try
			{
				DataSet DSNonBillableDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdKeyValue = new SqlCommand("PRC_MANAGE_KeyValue",nwconnect);
				oCmdKeyValue.CommandType =CommandType.StoredProcedure;
				oCmdKeyValue.CommandTimeout = 120;

				oCmdKeyValue.Parameters.Add(new SqlParameter("@KeyValueCSVs",SqlDbType.VarChar,8000));
				//oCmdKeyValue.Parameters.Add(new SqlParameter("@Option",SqlDbType.VarChar,500));
				oCmdKeyValue.Parameters.Add(new SqlParameter("@OpMode",SqlDbType.Char,1));
				oCmdKeyValue.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdKeyValue.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));

				SqlParameter outParameter1 = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter1.Direction = ParameterDirection.Output; 
				oCmdKeyValue.Parameters.Add(outParameter1);

				SqlParameter outParameter2 = new SqlParameter("@RetVal",SqlDbType.Int);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdKeyValue.Parameters.Add(outParameter2);

				SqlParameter outParameter3 = new SqlParameter("@RetMsg",SqlDbType.VarChar,255);
				outParameter3.Direction = ParameterDirection.Output; 
				oCmdKeyValue.Parameters.Add(outParameter3);

				if(sKeyValueCSV != "")
				{
					oCmdKeyValue.Parameters["@KeyValueCSVs"].Value = sKeyValueCSV;
				}
				else
				{
					oCmdKeyValue.Parameters["@KeyValueCSVs"].Value = System.DBNull.Value;
				}
				
				if(sOpMode != "")
				{
					oCmdKeyValue.Parameters["@OpMode"].Value =sOpMode;
				}
				else
				{
					oCmdKeyValue.Parameters["@OpMode"].Value =System.DBNull.Value;
				}
				
				oCmdKeyValue.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdKeyValue.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdKeyValue);			
				oDbAdptr.Fill(DSNonBillableDetails,"KEY_VALUE");
				if(oCmdKeyValue.Parameters["@TotalRecs"].Value !=System.DBNull.Value)
				TotalRecords = System.Int32.Parse(oCmdKeyValue.Parameters["@TotalRecs"].Value.ToString()); 
				if(oCmdKeyValue.Parameters["@RetMsg"].Value !=System.DBNull.Value)
				{
					RetMsg = oCmdKeyValue.Parameters["@RetMsg"].Value.ToString();
				}
				return DSNonBillableDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				throw ex;				
			}
		}
			
		public bool GetECSSearchDetails
			(
			int iFromClientid,int iToClientId,string sBankName,
			string sBankAcctNo,int iMICR,string strStatus, 
			int iCurrentPage,int iPageSize,string mUserId,ref int iTotRecords ,ref DataSet dsDetails
			)
		{
			try
			{
				System.IFormatProvider format =
					new System.Globalization.CultureInfo("en-GB", true);
			

				//POA_Name = POA_Name.Replace("?","_") ; 
				//POA_Name = POA_Name.Replace("*","%") ; 
				
				SqlCommand oCmdECSDetails = new SqlCommand("PRC_ECS_ViewMandateDetails ",this.mConnNSDL);
				oCmdECSDetails.CommandType  = CommandType.StoredProcedure;
													
				oCmdECSDetails.Parameters.Add(new SqlParameter("@ClientIdFrom",SqlDbType.Int ));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@ClientIdTo",SqlDbType.Int));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@BankName",SqlDbType.VarChar,135));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@BankAcctNo",SqlDbType.VarChar,18));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@MICR",SqlDbType.Decimal));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@Status",SqlDbType.VarChar,50));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));		
				oCmdECSDetails.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdECSDetails.Parameters.Add(outParameter);	
			
				if(iFromClientid != 0)
				{
					
					oCmdECSDetails.Parameters["@ClientIdFrom"].Value  = iFromClientid;
				}
				else
				{
					
					oCmdECSDetails.Parameters["@ClientIdFrom"].Value  = DBNull.Value;
				}

				if(iToClientId != 0)
				{
					
					oCmdECSDetails.Parameters["@ClientIdTo"].Value  = iToClientId;
				}
				else
				{
					
					oCmdECSDetails.Parameters["@ClientIdTo"].Value  = DBNull.Value;
				}

				if(sBankName!="")
					oCmdECSDetails.Parameters["@BankName"].Value  = sBankName.Trim();
				else
					oCmdECSDetails.Parameters["@BankName"].Value  = DBNull.Value ;

				if(sBankAcctNo.Trim()!="")
				{
					oCmdECSDetails.Parameters["@BankAcctNo"].Value  = sBankAcctNo;
				}
				else
				{
					oCmdECSDetails.Parameters["@BankAcctNo"].Value  = DBNull.Value;
				}

				if(iMICR != 0)
				{
					
					oCmdECSDetails.Parameters["@MICR"].Value  = iMICR;
				}
				else
				{
					
					oCmdECSDetails.Parameters["@MICR"].Value  = DBNull.Value;
				}

				if(strStatus != "")
				{
					
					oCmdECSDetails.Parameters["@Status"].Value  = strStatus;
				}
				else
				{
					
					oCmdECSDetails.Parameters["@Status"].Value  = DBNull.Value;
				}
				oCmdECSDetails.Parameters["@CurrentPage"].Value  = iCurrentPage;
				oCmdECSDetails.Parameters["@PageSize"].Value  = iPageSize;
				
				oCmdECSDetails.Parameters["@UserId"].Value  = mUserId ;

				//getparameterlistfromsqlcmd(oCmdClientAccounts);
				SqlDataAdapter dtApt=new SqlDataAdapter (oCmdECSDetails);
				dtApt.Fill(dsDetails,"ECSDetails");
				iTotRecords = System.Int32.Parse(oCmdECSDetails.Parameters["@TotalRecs"].Value.ToString()) ;
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError += ex.Message ; 										
				return false;
			}
		}

	

		public bool ManageECSRegiDetails
			(
			int iClientid,string sBankAcctHolderName,string sBankName,
			string sBankBranchName,string sBankAcctNo,int iMICR,Decimal dBankAcctType,string sLedgerFolioNo,
			string sDateOfEffect,Decimal dDebitUpperLimit,string sRemarks,string sCSVsForRelease,
			string sOpmode,string sUserId,ref string sRetMsg
			)
		{
			try
			{
				System.IFormatProvider format =
					new System.Globalization.CultureInfo("en-GB", true);
			
				SqlCommand oCmdECSDetails = new SqlCommand("PRC_ECS_ManageMandateDetails ",this.mConnNSDL);
				oCmdECSDetails.CommandType  = CommandType.StoredProcedure;
													
				oCmdECSDetails.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int ));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@BankAcctHolderName",SqlDbType.VarChar,40));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@BankName",SqlDbType.VarChar,135));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@BankBranchName",SqlDbType.VarChar,135));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@MICR",SqlDbType.Decimal));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@BankAcctNo",SqlDbType.VarChar,18));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@BankAcctType",SqlDbType.Decimal));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@LedgerFolioNo",SqlDbType.VarChar,20));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@DateOfEffect",SqlDbType.DateTime));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@DebitUpperLimit",SqlDbType.Decimal));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@Remarks",SqlDbType.VarChar,255));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@CSVsForRelease",SqlDbType.VarChar,8000));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@Opmode",SqlDbType.Char,1));
				oCmdECSDetails.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));

				
				
				if(iClientid != 0)
				{
					oCmdECSDetails.Parameters["@ClientId"].Value  = iClientid;
				}
				else
				{
					oCmdECSDetails.Parameters["@ClientId"].Value  = DBNull.Value;
				}

				if(sBankAcctHolderName != "")
				{
					oCmdECSDetails.Parameters["@BankAcctHolderName"].Value  = sBankAcctHolderName;
				}
				else
				{
					oCmdECSDetails.Parameters["@BankAcctHolderName"].Value  = DBNull.Value;
				}

				if(sBankName!="")
					oCmdECSDetails.Parameters["@BankName"].Value  = sBankName.Trim();
				else
					oCmdECSDetails.Parameters["@BankName"].Value  = DBNull.Value ;

				if(sBankBranchName!="")
				{
					oCmdECSDetails.Parameters["@BankBranchName"].Value  = sBankBranchName;
				}
				else
				{
					oCmdECSDetails.Parameters["@BankBranchName"].Value  = DBNull.Value;
				}

				if(iMICR != 0)
				{
					oCmdECSDetails.Parameters["@MICR"].Value  = iMICR;
				}
				else
				{
					oCmdECSDetails.Parameters["@MICR"].Value  = DBNull.Value;
				}

				if(sBankAcctNo != "")
				{
					oCmdECSDetails.Parameters["@BankAcctNo"].Value  = sBankAcctNo;
				}
				else
				{
					oCmdECSDetails.Parameters["@BankAcctNo"].Value  = DBNull.Value;
				}

				if(dBankAcctType != 0)
				{
					oCmdECSDetails.Parameters["@BankAcctType"].Value  = dBankAcctType;
				}
				else
				{
					oCmdECSDetails.Parameters["@BankAcctType"].Value  = DBNull.Value;
				}
				
				if(sLedgerFolioNo != "")
				{
					oCmdECSDetails.Parameters["@LedgerFolioNo"].Value  = sLedgerFolioNo;
				}
				else
				{
					oCmdECSDetails.Parameters["@LedgerFolioNo"].Value  = DBNull.Value;
				}

				if(sDateOfEffect != "")
				{
					DateTime dDateOfEffect = System.DateTime.Parse(sDateOfEffect,format);
					oCmdECSDetails.Parameters["@DateOfEffect"].Value  = dDateOfEffect;
				}
				else
				{
					oCmdECSDetails.Parameters["@DateOfEffect"].Value  = DBNull.Value;
				}
				
				if(dDebitUpperLimit != 0)
				{
					oCmdECSDetails.Parameters["@DebitUpperLimit"].Value  = dDebitUpperLimit;
				}
				else
				{
					oCmdECSDetails.Parameters["@DebitUpperLimit"].Value  = DBNull.Value;
				}
				
				if(sRemarks != "")
				{
					oCmdECSDetails.Parameters["@Remarks"].Value  = sRemarks;
				}
				else
				{
					oCmdECSDetails.Parameters["@Remarks"].Value  = DBNull.Value;
				}

				if(sCSVsForRelease != "")
				{
					oCmdECSDetails.Parameters["@CSVsForRelease"].Value  = sCSVsForRelease;
				}
				else
				{
					oCmdECSDetails.Parameters["@CSVsForRelease"].Value  = DBNull.Value;
				}
				
				oCmdECSDetails.Parameters["@Opmode"].Value  = sOpmode;

				oCmdECSDetails.Parameters["@UserId"].Value  = sUserId;
				
				SqlParameter outParameter = new SqlParameter("@RetVal",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output;
				outParameter.Value=System.DBNull.Value;
				oCmdECSDetails.Parameters.Add(outParameter);
				
				outParameter = new SqlParameter("@RetMsg",SqlDbType.VarChar,255);
				outParameter.Direction = ParameterDirection.Output;
				outParameter.Value=System.DBNull.Value;
				oCmdECSDetails.Parameters.Add(outParameter);

				oCmdECSDetails.ExecuteNonQuery();
				int iRetVal = System.Int32.Parse(oCmdECSDetails.Parameters["@RetVal"].Value.ToString()); 
				if(iRetVal == 1)
				{
					sRetMsg = oCmdECSDetails.Parameters["@RetMsg"].Value.ToString();
					return false;
				}
				else
				{
					sRetMsg = oCmdECSDetails.Parameters["@RetMsg"].Value.ToString();
					return true;
				}		
			}
			catch(Exception ex)
			{
				this.mLastError += ex.Message ; 
				sRetMsg=ex.Message; 						
				return false;
			}
		}


		public bool ManagePMLAMasterDetails
			(
			string sIntermediaryName,string sCategory,string sSEBIRegNo,string sPrincipalOfficerName,string sPrincipalOfficerDesg,
			string sFIU_ID,string sAddress1,string sAddress2,string sAddress3,string sAddress4,string sAddress5,
			string sPinCode,string sPhone,string sFax,string sEmail,string sOpmode,string sUserId,string sID,int iCurrentPage,int iPageSize,
			ref int iTotRecords ,ref DataSet dsDetails,ref string sRetMsg
			)
		{
			try
			{
				System.IFormatProvider format =
					new System.Globalization.CultureInfo("en-GB", true);
			
				SqlCommand oCmdPMLADetails = new SqlCommand("PRC_PMLA_MANAGE_IntermediaryDetails ",this.mConnNSDL);
				oCmdPMLADetails.CommandType  = CommandType.StoredProcedure;
				
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@ID",SqlDbType.VarChar,10 ));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@IntermediaryName",SqlDbType.VarChar,80 ));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@Category",SqlDbType.Char,1));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@SEBIRegNo",SqlDbType.VarChar,12));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@PrincipalOfficerName",SqlDbType.VarChar,80));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@PrincipalOfficerDesg",SqlDbType.VarChar,80));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@FIU_ID",SqlDbType.VarChar,10));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@Address1",SqlDbType.VarChar,45));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@Address2",SqlDbType.VarChar,45));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@Address3",SqlDbType.VarChar,45));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@Address4",SqlDbType.VarChar,45));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@Address5",SqlDbType.VarChar,45));

				oCmdPMLADetails.Parameters.Add(new SqlParameter("@PinCode",SqlDbType.Char,6));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@Phone",SqlDbType.VarChar,30));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@Fax",SqlDbType.VarChar,30));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@Email",SqlDbType.VarChar,30));
		
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@Opmode",SqlDbType.Char,1));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
				
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdPMLADetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));			
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdPMLADetails.Parameters.Add(outParameter);	
				
				if(sOpmode == "U")
				{
					if(sID != "")
					{
						oCmdPMLADetails.Parameters["@ID"].Value  = sID;
					}
					else
					{
						oCmdPMLADetails.Parameters["@ID"].Value  = DBNull.Value;
					}
				}
				else
				{
					oCmdPMLADetails.Parameters["@ID"].Value  = DBNull.Value;
				}
				
				if(sIntermediaryName != "")
				{
					oCmdPMLADetails.Parameters["@IntermediaryName"].Value  = sIntermediaryName;
				}
				else
				{
					oCmdPMLADetails.Parameters["@IntermediaryName"].Value  = DBNull.Value;
				}

				if(sCategory != "")
				{
					oCmdPMLADetails.Parameters["@Category"].Value  = sCategory;
				}
				else
				{
					oCmdPMLADetails.Parameters["@Category"].Value  = DBNull.Value;
				}

				if(sSEBIRegNo!="")
					oCmdPMLADetails.Parameters["@SEBIRegNo"].Value  = sSEBIRegNo.Trim();
				else
					oCmdPMLADetails.Parameters["@SEBIRegNo"].Value  = DBNull.Value ;

				if(sPrincipalOfficerName!="")
				{
					oCmdPMLADetails.Parameters["@PrincipalOfficerName"].Value  = sPrincipalOfficerName;
				}
				else
				{
					oCmdPMLADetails.Parameters["@PrincipalOfficerName"].Value  = DBNull.Value;
				}

				if(sPrincipalOfficerDesg != "")
				{
					oCmdPMLADetails.Parameters["@PrincipalOfficerDesg"].Value  = sPrincipalOfficerDesg;
				}
				else
				{
					oCmdPMLADetails.Parameters["@PrincipalOfficerDesg"].Value  = DBNull.Value;
				}

				if(sFIU_ID != "")
				{
					oCmdPMLADetails.Parameters["@FIU_ID"].Value  = sFIU_ID;
				}
				else
				{
					oCmdPMLADetails.Parameters["@FIU_ID"].Value  = DBNull.Value;
				}

				if(sAddress1 != "")
				{
					oCmdPMLADetails.Parameters["@Address1"].Value  = sAddress1;
				}
				else
				{
					oCmdPMLADetails.Parameters["@Address1"].Value  = DBNull.Value;
				}
				
				if(sAddress2 != "")
				{
					oCmdPMLADetails.Parameters["@Address2"].Value  = sAddress2;
				}
				else
				{
					oCmdPMLADetails.Parameters["@Address2"].Value  = DBNull.Value;
				}
				if(sAddress3 != "")
				{
					oCmdPMLADetails.Parameters["@Address3"].Value  = sAddress3;
				}
				else
				{
					oCmdPMLADetails.Parameters["@Address3"].Value  = DBNull.Value;
				}
				if(sAddress4 != "")
				{
					oCmdPMLADetails.Parameters["@Address4"].Value  = sAddress4;
				}
				else
				{
					oCmdPMLADetails.Parameters["@Address4"].Value  = DBNull.Value;
				}
				if(sAddress5 != "")
				{
					oCmdPMLADetails.Parameters["@Address5"].Value  = sAddress5;
				}
				else
				{
					oCmdPMLADetails.Parameters["@Address5"].Value  = DBNull.Value;
				}
				if(sPinCode != "")
				{
					oCmdPMLADetails.Parameters["@PinCode"].Value  = sPinCode;
				}
				else
				{
					oCmdPMLADetails.Parameters["@PinCode"].Value  = DBNull.Value;
				}

				if(sPhone != "")
				{
					oCmdPMLADetails.Parameters["@Phone"].Value  = sPhone;
				}
				else
				{
					oCmdPMLADetails.Parameters["@Phone"].Value  = DBNull.Value;
				}
				
				if(sFax != "")
				{
					oCmdPMLADetails.Parameters["@Fax"].Value  = sFax;
				}
				else
				{
					oCmdPMLADetails.Parameters["@Fax"].Value  = DBNull.Value;
				}

				if(sEmail != "")
				{
					oCmdPMLADetails.Parameters["@Email"].Value  = sEmail;
				}
				else
				{
					oCmdPMLADetails.Parameters["@Email"].Value  = DBNull.Value;
				}

				oCmdPMLADetails.Parameters["@Opmode"].Value  = sOpmode;

				oCmdPMLADetails.Parameters["@UserId"].Value  = sUserId;

				outParameter = new SqlParameter("@RetVal",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output;
				outParameter.Value=System.DBNull.Value;
				oCmdPMLADetails.Parameters.Add(outParameter);
				
				outParameter = new SqlParameter("@RetMsg",SqlDbType.VarChar,255);
				outParameter.Direction = ParameterDirection.Output;
				outParameter.Value=System.DBNull.Value;
				oCmdPMLADetails.Parameters.Add(outParameter);
				
				oCmdPMLADetails.Parameters["@CurrentPage"].Value  = iCurrentPage;
				oCmdPMLADetails.Parameters["@PageSize"].Value  = iPageSize;

				//getparameterlistfromsqlcmd(oCmdClientAccounts);
				SqlDataAdapter dtApt=new SqlDataAdapter (oCmdPMLADetails);
				dtApt.Fill(dsDetails,"PMLADetails");
				if(oCmdPMLADetails.Parameters["@TotalRecs"].Value != System.DBNull.Value)
				{
					iTotRecords = System.Int32.Parse(oCmdPMLADetails.Parameters["@TotalRecs"].Value.ToString()) ;
				}
				if(oCmdPMLADetails.Parameters["@RetVal"].Value != System.DBNull.Value)
				{
					int iRetVal = System.Int32.Parse(oCmdPMLADetails.Parameters["@RetVal"].Value.ToString()); 
				}
				if(oCmdPMLADetails.Parameters["@RetMsg"].Value != System.DBNull.Value)
				{
					sRetMsg = oCmdPMLADetails.Parameters["@RetMsg"].Value.ToString();
				}
				return true;
		
			}
			catch(Exception ex)
			{
				this.mLastError += ex.Message ; 
				sRetMsg=ex.Message; 						
				return false;
			}
		}

		public int ValidateBankAcctMICR(string sBankAcct,string sMICR)
		{
			
			System.Data.SqlClient.SqlCommand oComm = new SqlCommand();  
			int iCount;			
			oComm.Connection = this.mConnNSDL ;
			try 
			{
				oComm.CommandText = "SELECT COUNT(1) FROM ECS_MANDATE_DETAILS WHERE BANK_ACCT_NO = '"+ sBankAcct +"'  AND MICR = '"+ sMICR +"'" ;
				iCount = (int)oComm.ExecuteScalar(); 		
				return iCount;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return -1; 
			}
		}



		public System.Data.DataSet getVoucherExportDetails(Decimal VoucheNoFrom,Decimal VoucheNoTo, DateTime VoucherDtFrom,DateTime VoucherDtTo,int iBatchNoFrom,int iBatchNoTo,DateTime BatchDtFrom,DateTime BatchDtTo,
			string strSearchType,string RecieptType, string BranchCode, string MICR, string ChequeNo,int ClientId, string ReceiptAmount,string EntryBy)
		{
			try
			{
				DataSet dsDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdVoucher = new SqlCommand("PRC_FA_ViewCashChequeExportDetails",nwconnect);
				oCmdVoucher.CommandType =CommandType.StoredProcedure;
				oCmdVoucher.CommandTimeout = 120;

				
				oCmdVoucher.Parameters.Add(new SqlParameter("@VoucherNoFrom",SqlDbType.Decimal));
				oCmdVoucher.Parameters.Add(new SqlParameter("@VoucherNoTo",SqlDbType.Decimal));
				oCmdVoucher.Parameters.Add(new SqlParameter("@VoucherDateFrom",SqlDbType.DateTime));
				oCmdVoucher.Parameters.Add(new SqlParameter("@VoucherDateTo",SqlDbType.DateTime));
				oCmdVoucher.Parameters.Add(new SqlParameter("@BatchNoFrom",SqlDbType.Int));
				oCmdVoucher.Parameters.Add(new SqlParameter("@BatchNoTo",SqlDbType.Int));
				oCmdVoucher.Parameters.Add(new SqlParameter("@BatchDateFrom",SqlDbType.DateTime));
				oCmdVoucher.Parameters.Add(new SqlParameter("@BatchDateTo",SqlDbType.DateTime));
				oCmdVoucher.Parameters.Add(new SqlParameter("@SearchType",SqlDbType.Char,1));
				
				oCmdVoucher.Parameters.Add(new SqlParameter("@ReceiptType",SqlDbType.VarChar,2));
				oCmdVoucher.Parameters.Add(new SqlParameter("@MICR",SqlDbType.VarChar,9));
				oCmdVoucher.Parameters.Add(new SqlParameter("@BranchCode",SqlDbType.VarChar,6));
				oCmdVoucher.Parameters.Add(new SqlParameter("@ChequeNo",SqlDbType.Decimal));				
				oCmdVoucher.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int));								
				oCmdVoucher.Parameters.Add(new SqlParameter("@ReceiptAmount",SqlDbType.Decimal,16));
				oCmdVoucher.Parameters.Add(new SqlParameter("@EntryBy",SqlDbType.VarChar,8));
								
				if(VoucheNoFrom != 0)
				{
					oCmdVoucher.Parameters["@VoucherNoFrom"].Value = VoucheNoFrom;
				}
				else
				{
					oCmdVoucher.Parameters["@VoucherNoFrom"].Value = System.DBNull.Value;
				}
				
				if(VoucheNoTo != 0)
				{
					oCmdVoucher.Parameters["@VoucherNoTo"].Value = VoucheNoTo;
				}
				else
				{
					oCmdVoucher.Parameters["@VoucherNoTo"].Value = System.DBNull.Value;
				}
	
				if(VoucherDtFrom != DateTime.MinValue)
				{
					oCmdVoucher.Parameters["@VoucherDateFrom"].Value =VoucherDtFrom;
				}
				else
				{
					oCmdVoucher.Parameters["@VoucherDateFrom"].Value =System.DBNull.Value;
				}
				if(VoucherDtTo != DateTime.MinValue)
				{
					oCmdVoucher.Parameters["@VoucherDateTo"].Value =VoucherDtTo;
				}
				else
				{
					oCmdVoucher.Parameters["@VoucherDateTo"].Value =System.DBNull.Value;
				}
					
				if(iBatchNoFrom != 0)
				{
					oCmdVoucher.Parameters["@BatchNoFrom"].Value =iBatchNoFrom;
				}
				else
				{
					oCmdVoucher.Parameters["@BatchNoFrom"].Value =System.DBNull.Value;
				}
				
				if(iBatchNoTo != 0)
				{
					oCmdVoucher.Parameters["@BatchNoTo"].Value =iBatchNoTo;
				}
				else
				{
					oCmdVoucher.Parameters["@BatchNoTo"].Value =System.DBNull.Value;
				}

				if(BatchDtFrom != DateTime.MinValue)
				{
					oCmdVoucher.Parameters["@BatchDateFrom"].Value =BatchDtFrom;
				}
				else
				{
					oCmdVoucher.Parameters["@BatchDateFrom"].Value =System.DBNull.Value;
				}
				if(BatchDtTo != DateTime.MinValue)
				{
					oCmdVoucher.Parameters["@BatchDateTo"].Value =BatchDtTo;
				}
				else
				{
					oCmdVoucher.Parameters["@BatchDateTo"].Value =System.DBNull.Value;
				}
				
				if(strSearchType !="")
				{
					oCmdVoucher.Parameters["@SearchType"].Value =strSearchType;
				}
				else
				{
					oCmdVoucher.Parameters["@SearchType"].Value =System.DBNull.Value;
				}

				if(RecieptType != "")
					oCmdVoucher.Parameters["@ReceiptType"].Value = RecieptType;
				else
					oCmdVoucher.Parameters["@ReceiptType"].Value = System.DBNull.Value;
				
				if(MICR != "")
					oCmdVoucher.Parameters["@MICR"].Value = MICR;
				else
					oCmdVoucher.Parameters["@MICR"].Value = System.DBNull.Value;
				
				if(BranchCode != "")
					oCmdVoucher.Parameters["@BranchCode"].Value = BranchCode;
				else
					oCmdVoucher.Parameters["@BranchCode"].Value = System.DBNull.Value;
				
				if(ChequeNo != "")
					oCmdVoucher.Parameters["@ChequeNo"].Value = Decimal.Parse(ChequeNo);
				else
					oCmdVoucher.Parameters["@ChequeNo"].Value = System.DBNull.Value;
										
				if(ClientId != 0)
					oCmdVoucher.Parameters["@ClientId"].Value = ClientId;
				else
					oCmdVoucher.Parameters["@ClientId"].Value = System.DBNull.Value;
					
				if(ReceiptAmount != "")
					oCmdVoucher.Parameters["@ReceiptAmount"].Value = Decimal.Parse(ReceiptAmount);
				else
					oCmdVoucher.Parameters["@ReceiptAmount"].Value = System.DBNull.Value;

				if(EntryBy !="")
				{
					oCmdVoucher.Parameters["@EntryBy"].Value = EntryBy;
				}
				else
				{
					oCmdVoucher.Parameters["@EntryBy"].Value = System.DBNull.Value;
				}
						
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdVoucher);			
				oDbAdptr.Fill(dsDetails,"VoucherDetails");
				
				return dsDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
			
		public bool ExportVoucherDetails(string strMode, int BatchNo, string strAcctId,string strVoucherCSV,string strReExport,string strUserId,string FolderPath,ref string strRetMsg,ref string strFileName)
		{
			try
			{
				DataSet dsDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;

				SqlCommand sqlCmd=new SqlCommand ("PRC_FA_ExportCashChequeDetails",nwconnect);
				sqlCmd.CommandType=CommandType.StoredProcedure;
				
				sqlCmd.CommandTimeout = 0;

				sqlCmd.Parameters.Add(new SqlParameter("@AcctNo",SqlDbType.VarChar,16));
				sqlCmd.Parameters["@AcctNo"].Value=strAcctId;
			
				sqlCmd.Parameters.Add(new SqlParameter("@Mode",SqlDbType.VarChar,1));
				if(strMode != "")
				{
					sqlCmd.Parameters["@Mode"].Value = strMode;
				}
				else
				{
					sqlCmd.Parameters["@Mode"].Value = System.DBNull.Value;
				}
				
				sqlCmd.Parameters.Add(new SqlParameter("@BNo",SqlDbType.Int));
				if(BatchNo != 0)
				{
					sqlCmd.Parameters["@BNo"].Value=BatchNo;
				}
				else
				{
					sqlCmd.Parameters["@BNo"].Value=System.DBNull.Value;
				}
				
				sqlCmd.Parameters.Add(new SqlParameter("@VoucherNoCSV",SqlDbType.VarChar,8000));
				sqlCmd.Parameters["@VoucherNoCSV"].Value=strVoucherCSV;
				sqlCmd.Parameters.Add(new SqlParameter("@ReExport",SqlDbType.Char,1));
				sqlCmd.Parameters["@ReExport"].Value=strReExport;

				sqlCmd.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
				sqlCmd.Parameters["@UserId"].Value=strUserId;
				
				SqlParameter outParameter = new SqlParameter("@RetVal",SqlDbType.Int);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter);
				
				outParameter = new SqlParameter("@FileName",SqlDbType.VarChar,20);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter);
				
				outParameter = new SqlParameter("@RetMsg",SqlDbType.VarChar,255);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter);
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(sqlCmd);			
				oDbAdptr.Fill(dsDetails,"ChequeExport");
				int iRetVal = System.Int32.Parse(sqlCmd.Parameters["@RetVal"].Value.ToString()); 
				strRetMsg = sqlCmd.Parameters["@RetMsg"].Value.ToString();			
				//string FolderPath=Application["RPT_FILES_PATH"].ToString();//"C://Temp//";
				string FileName = sqlCmd.Parameters["@FileName"].Value.ToString();
				FolderPath += FileName+ ".txt";
				strFileName=FolderPath;
				//if no records are present
				if(strMode == "A")
				{
					return true;
				}
				else
				{
					try
					{
						if(dsDetails != null)
						{							
							if(dsDetails.Tables[0].Rows.Count==0)
							{
								strRetMsg="No record to download.";
								return false;
							}
							else
							{
								DateTime dtNow = DateTime.Now;
								//File writing starts here
								dsDetails.Tables[0].TableName="ChequeDetails";
								string ChequeData= "";
								foreach(DataRow ChequeDataRow in dsDetails.Tables["ChequeDetails"].Rows)
								{
									StreamWriter sw_priFile;
									if(ChequeDataRow["EXPORT_DETAILS"] != System.DBNull.Value)
									{
										ChequeData += ChequeDataRow["EXPORT_DETAILS"].ToString() + Environment.NewLine;
										FileStream fs_File = new FileStream(FolderPath,FileMode.Create);
										sw_priFile = new StreamWriter(fs_File);
										sw_priFile.Write(ChequeData);
										sw_priFile.Close(); 
									}
								}
								strRetMsg += " At " + FolderPath; 								
							}
						}					
					}
					catch(Exception ex)
					{
						//exportTran.Rollback("Export");
						strRetMsg = ex.Message;  
						return false;
					}
					return true;
				}
			}
			catch(Exception ex)
			{
				strRetMsg= ex.Message ;
				return false;
			}
		}

	/// <summary>
	/// Get DASHBOARD details.
	/// </summary>
	/// <returns></returns>
	
		public DataSet getDashboardDetails(string strUserId)
		{
			System.Data.DataSet  dsDetails  = new System.Data.DataSet(); 
				
			try
			{
				SqlCommand oSqlCmd = new SqlCommand("PRC_DASHBOARD_GetCurrentStatus",this.mConnNSDL);
				oSqlCmd.CommandType = CommandType.StoredProcedure ;			
				Util.SetTimeOut(oSqlCmd);  ;	
				oSqlCmd.Parameters.Add(new SqlParameter("@LOCATION_ID",SqlDbType.VarChar,15));
				//oSqlCmd.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
										
				oSqlCmd.Parameters["@LOCATION_ID"].Value = System.DBNull.Value;
				/*				
				if(strUserId != "")
				{
					oSqlCmd.Parameters["@UserId"].Value = strUserId;
				}
				else
				{
					oSqlCmd.Parameters["@UserId"].Value = System.DBNull.Value;
				}
				*/
				SqlDataAdapter sqladp = new SqlDataAdapter(oSqlCmd);
				sqladp.Fill(dsDetails);
				return(dsDetails);				
			}
			catch(Exception ex)

			{
				mLastError = ex.Message;
				return null;
			}
		}


		public bool getDayEndBranchConfirmation(string strUserId,ref string strRetMsg)
		{
			try
			{
				SqlConnection nwconnect = this.mConnNSDL;

				SqlCommand sqlCmd=new SqlCommand ("PRC_EOD_BranchConfirmation",nwconnect);
				sqlCmd.CommandType=CommandType.StoredProcedure;

				sqlCmd.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
				sqlCmd.Parameters["@UserId"].Value=strUserId;

				SqlParameter outParameter = new SqlParameter("@RetVal",SqlDbType.Int);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter);
				
				outParameter = new SqlParameter("@RetMsg",SqlDbType.VarChar,255);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				sqlCmd.Parameters.Add(outParameter);
				
				sqlCmd.ExecuteNonQuery();
				int iRetVal = System.Int32.Parse(sqlCmd.Parameters["@RetVal"].Value.ToString()); 
				if(iRetVal == 1)
				{
					strRetMsg = sqlCmd.Parameters["@RetMsg"].Value.ToString();
					return false;
				}
				else
				{
					strRetMsg = sqlCmd.Parameters["@RetMsg"].Value.ToString();
					return true;
				}		

			}
			catch(Exception ex)
			{
				strRetMsg = ex.Message ;
				return false;
			}
		}

	
		public string GetIsInwardMandetory(string DocCode,string sMode)
		{
			try
			{
				string strCommand="";
				if(sMode=="MODIFY")
				{
					strCommand =	"SELECT IS_INWARD_MANDATORY FROM INWARD_DOCUMENT_TYPE_MASTER WHERE DOCUMENT_TYPE_CODE IN (3,4,5)";
				}
				else
				{
					strCommand =	"SELECT IS_INWARD_MANDATORY FROM INWARD_DOCUMENT_TYPE_MASTER WHERE DOCUMENT_TYPE_CODE='" + DocCode +"'";
				}
				
				string strValue="";
				SqlCommand sqlCom = new SqlCommand(strCommand,this.NSDLDataConnection);
				strValue = sqlCom.ExecuteScalar().ToString(); 
				return strValue;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		
		public bool IsDocumentInwarded(string sInwardNo,string sDocType,string sMode)
		{
			
			System.Data.SqlClient.SqlCommand oComm = new SqlCommand();  
			bool retVal=false;			
			oComm.Connection = this.mConnNSDL ;
			try 
			{
				if(sMode=="MODIFY")
				{
					oComm.CommandText = "SELECT * FROM DOCUMENT_INWARD_REGISTER WHERE INWARD_SR_NO= '"+ sInwardNo +"'  AND DOCUMENT_TYPE_CODE IN(3,4,5)" ;
				}
				else
				{
					oComm.CommandText = "SELECT * FROM DOCUMENT_INWARD_REGISTER WHERE INWARD_SR_NO= '"+ sInwardNo +"' AND DOCUMENT_TYPE_CODE= '"+ sDocType +"' " ;
				}
				
				object obj = oComm.ExecuteScalar();
				if (obj == null)
					retVal = false;
				else
					retVal = true;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				retVal = false;
			}
			oComm.Dispose();
			return retVal;
		}

		public bool ValidateDocumentInward(string sInwardNo,string sDocType,string sLocation,string sMode)
		{
			
			System.Data.SqlClient.SqlCommand oComm = new SqlCommand();  
			bool retVal=false;			
			oComm.Connection = this.mConnNSDL ;
			try 
			{
				if(sMode=="MODIFY")
				{
					oComm.CommandText = "SELECT * FROM DOCUMENT_INWARD_REGISTER WHERE INWARD_SR_NO= '"+ sInwardNo +"' AND LOCATION_ID= '"+ sLocation +"' AND DOCUMENT_TYPE_CODE IN(3,4,5)" ;
				}
				else
				{
					oComm.CommandText = "SELECT * FROM DOCUMENT_INWARD_REGISTER WHERE INWARD_SR_NO= '"+ sInwardNo +"' AND DOCUMENT_TYPE_CODE= '"+ sDocType +"' AND LOCATION_ID= '"+ sLocation +"'" ;
				}
				
				object obj = oComm.ExecuteScalar();
				if (obj == null)
					retVal = false;
				else
					retVal = true;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				retVal = false;
			}
			oComm.Dispose();
			return retVal;
		}


		public bool ValidateInwardRecFrom(string sInwardNo,string sDocType,string sRecFrom,string sMode)
		{
			
			System.Data.SqlClient.SqlCommand oComm = new SqlCommand();  
			bool retVal=false;			
			oComm.Connection = this.mConnNSDL ;
			try 
			{
				if(sMode=="MODIFY")
				{
					oComm.CommandText = "SELECT * FROM DOCUMENT_INWARD_REGISTER WHERE INWARD_SR_NO= '"+ sInwardNo +"' AND RECEIVED_FROM_DESC= '"+ sRecFrom +"' AND DOCUMENT_TYPE_CODE IN(3,4,5)" ;
				}
				else
				{
					oComm.CommandText = "SELECT * FROM DOCUMENT_INWARD_REGISTER WHERE INWARD_SR_NO= '"+ sInwardNo +"' AND DOCUMENT_TYPE_CODE= '"+ sDocType +"' AND RECEIVED_FROM= '"+ sRecFrom +"'" ;
				}
				
				object obj = oComm.ExecuteScalar();
				if (obj == null)
					retVal = false;
				else
					retVal = true;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				retVal = false;
			}
			oComm.Dispose();
			return retVal;
		}

		public DataSet GetNotes(string sReportName)
		{
			try
			{
				SqlCommand sqlCmd=new SqlCommand ("Select * from BILL_NOTES WHERE ReportName='"+sReportName.Trim()+ "'" ,this.mConnNSDL);
				sqlCmd.CommandType=CommandType.Text;

				DataSet ds=new DataSet ();
				SqlDataAdapter dtAPT=new SqlDataAdapter (sqlCmd);
				dtAPT.Fill(ds);

				if(ds.Tables[0].Rows.Count==0)
					return null;
				return ds;
			}
			catch(Exception ex )
			{
				this.mLastError = ex.Message ;
				return null ;
			}
		}
		
		public bool UpdateNotes(string sNote1,string sNote2,string sNote3,string sNote4,string sReportType)
		{		
			
			SqlCommand oCommand = new SqlCommand();			
			try 
			{			
				System.Data.SqlClient.SqlParameter oParam ;
				string sQuerry="";
	
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@NOTE1";
				oParam.SqlDbType = SqlDbType.VarChar ;
				oParam.Value = sNote1 ;
				oCommand.Parameters.Add(oParam);
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@NOTE2";
				oParam.SqlDbType = SqlDbType.VarChar ;
				oParam.Value = sNote2 ;
				oCommand.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@NOTE3";
				oParam.SqlDbType = SqlDbType.VarChar ;
				oParam.Value = sNote3 ;
				oCommand.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@NOTE4";
				oParam.SqlDbType = SqlDbType.VarChar ;
				oParam.Value = sNote4 ;
				oCommand.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@REPORT_NAME";
				oParam.SqlDbType = SqlDbType.VarChar ;
				oParam.Value = sReportType ;
				oCommand.Parameters.Add(oParam);

				sQuerry="UPDATE BILL_NOTES SET NOTE=@NOTE1 WHERE NoteNo= 1 AND ReportName = @REPORT_NAME ";
				sQuerry+="IF (@@ROWCOUNT=0) insert into BILL_NOTES select @REPORT_NAME,'1',@NOTE1" ;
				sQuerry += " UPDATE BILL_NOTES SET NOTE=@NOTE2 WHERE NoteNo= 2 AND ReportName = @REPORT_NAME ";
				sQuerry+="IF (@@ROWCOUNT=0) insert into BILL_NOTES select @REPORT_NAME,'2',@NOTE2" ;
				sQuerry += " UPDATE BILL_NOTES SET NOTE=@NOTE3 WHERE NoteNo= 3 AND ReportName = @REPORT_NAME ";
				sQuerry+="IF (@@ROWCOUNT=0) insert into BILL_NOTES select @REPORT_NAME,'3',@NOTE3" ;
				sQuerry += " UPDATE BILL_NOTES SET NOTE=@NOTE4 WHERE NoteNo= 4 AND ReportName = @REPORT_NAME ";
				sQuerry+="IF (@@ROWCOUNT=0) insert into BILL_NOTES select @REPORT_NAME,'4',@NOTE4" ;

				oCommand.Connection = this.mConnNSDL;													
				oCommand.CommandText = sQuerry;
				oCommand.ExecuteNonQuery();
				oCommand.Dispose(); 
				return (true );				
			}
			catch (Exception ex)
			{				
				oCommand.Dispose();
				this.mLastError =  ex.Message ;								
				return(false );
			}
		}

		public string UploadLogo(string FilePath)
		{
			// Upload company logo to COMPANY_LOGO table
			FileStream fs = null;
			BinaryReader br = null;
			try
			{
				fs = new FileStream(FilePath, FileMode.Open, FileAccess.Read);
				br = new BinaryReader(fs);
				SqlCommand cmdLogo = new SqlCommand("DELETE FROM COMPANY_LOGO; INSERT INTO COMPANY_LOGO VALUES (@LOGO);",this.mConnNSDL);
				if(this.mConnNSDL.State != ConnectionState.Open) mConnNSDL.Open();
				cmdLogo.Parameters.Add("@LOGO", SqlDbType.Image);
				cmdLogo.Parameters["@LOGO"].Value = br.ReadBytes(Convert.ToInt32(fs.Length));
				cmdLogo.ExecuteNonQuery();
				return "Company logo uploaded successfully";
			}
			catch(Exception ex)
			{
				return "Error Occured: " + ex.Message;
			}
			finally
			{
				if(fs != null) fs.Close();
				if(br != null) br.Close();
			}
		}

		public string ShowLogo(string FilePath)
		{
			// Show company logo from COMPANY_LOGO table
			FileStream fs = null;
			BinaryWriter bw = null;
			try
			{
				SqlCommand cmdLogo = new SqlCommand("SELECT LOGO FROM COMPANY_LOGO;",this.mConnNSDL);
				if(this.mConnNSDL.State != ConnectionState.Open) mConnNSDL.Open();
				object oLogo = cmdLogo.ExecuteScalar();
				if(oLogo != null)
				{
					fs = new FileStream(FilePath, FileMode.Create, FileAccess.Write);
					bw = new BinaryWriter(fs);
					byte[] bLogo = (byte[]) oLogo;
					bw.Write(bLogo);
					bw.Close();
					bw = null;
				}
				return FilePath;
			}
			catch
			{
				return "";
			}
			finally
			{
				if(fs != null) fs.Close();
				if(bw != null) bw.Close();
			}
		}

		public bool IsRollbackBODEnabled()
		{
			try 
			{			
				mLastError = "";
				if(mConnNSDL.State == ConnectionState.Broken || mConnNSDL.State == ConnectionState.Closed)
					mConnNSDL.Open();
				SqlCommand oCommand = new SqlCommand("SELECT [VALUE] FROM KEY_VALUE WHERE [KEY] = 'ENABLE_ROLLBACK_LAST_BOD'",mConnNSDL);
				if(oCommand.ExecuteScalar().ToString().ToUpper() == "TRUE")
					return true;
				else
					return false;
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message;
				return false;
			}
		}

		public bool IsRollbackEODEnabled()
		{
			try 
			{			
				mLastError = "";
				if(mConnNSDL.State == ConnectionState.Broken || mConnNSDL.State == ConnectionState.Closed)
					mConnNSDL.Open();
				SqlCommand oCommand = new SqlCommand("SELECT [VALUE] FROM KEY_VALUE WHERE [KEY] = 'ENABLE_ROLLBACK_LAST_EOD'",mConnNSDL);
				if(oCommand.ExecuteScalar().ToString().ToUpper() == "TRUE")
					return true;
				else
					return false;
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message;
				return false;
			}
		}

		public DataSet BODRollback(DateTime dtRollback, string sUserId)
		{
			try 
			{		
				mLastError = "";
				SqlCommand oCommand = new SqlCommand("BODRollback", mConnNSDL);
				oCommand.Parameters.Add("@rollback_date", SqlDbType.DateTime).Value = dtRollback;
				oCommand.Parameters.Add("@process_id", SqlDbType.VarChar, 40).Value = Guid.NewGuid().ToString();
				oCommand.Parameters.Add("@user_id", SqlDbType.VarChar, 8).Value = sUserId;
				oCommand.CommandType = CommandType.StoredProcedure;
				oCommand.CommandTimeout = 0;
				SqlDataAdapter da = new SqlDataAdapter(oCommand);
				DataSet ds = new DataSet();
				da.Fill(ds, "RESPONSE");
				return ds;
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public DataSet EODRollback(DateTime dtRollback, string sUserId)
		{
			try 
			{		
				mLastError = "";
				SqlCommand oCommand = new SqlCommand("EODRollback", mConnNSDL);
				oCommand.Parameters.Add("@rollback_date", SqlDbType.DateTime).Value = dtRollback;
				oCommand.Parameters.Add("@process_id", SqlDbType.VarChar, 40).Value = Guid.NewGuid().ToString();
				oCommand.Parameters.Add("@user_id", SqlDbType.VarChar, 8).Value = sUserId;
				oCommand.CommandType = CommandType.StoredProcedure;
				oCommand.CommandTimeout = 0;
				SqlDataAdapter da = new SqlDataAdapter(oCommand);
				DataSet ds = new DataSet();
				da.Fill(ds, "RESPONSE");
				return ds;
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public string GetValueForKey(string sKey)
		{
			try
			{
				string strCommand =	"SELECT VALUE FROM KEY_VALUE WHERE [KEY] = '" + sKey +"'"; 
				string strValue="";
				
				SqlCommand sqlCom = new SqlCommand(strCommand,this.mConnNSDL);
				
				strValue = sqlCom.ExecuteScalar().ToString(); 
				
				sqlCom.Dispose(); 
				return strValue;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return "";
			}
		}


		public System.Data.DataSet SearchCustClientLinking(string CustID,string ClientID,DateTime FromDate,DateTime ToDate,string status)
		{

			System.Data.DataSet oDs = new DataSet();
			try
			{				
				SqlCommand cmd = new SqlCommand("PRC_SearchCustIdClientIdLinking",this.mConnNSDL);
				cmd.CommandType  = CommandType.StoredProcedure ;
				
				SqlParameter oParam = new SqlParameter();
				oParam.ParameterName = "@CustId";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				if(CustID=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = CustID;   
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@ClientId";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Int;
				if(ClientID=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = ClientID;   
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@FromEntryOnDate";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.DateTime;
				if(FromDate==System.DateTime.MinValue)
					oParam.Value=DBNull.Value;
				else
					oParam.Value = FromDate.ToString("yyyy-MM-dd");  
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@ToEntryOnDate";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.DateTime;
				if(ToDate== System.DateTime.MinValue)
					oParam.Value=DBNull.Value;
				else
					oParam.Value = ToDate.ToString("yyyy-MM-dd");  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@MappingStatus";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				if(status == "" || status == "ALL" )
					oParam.Value = System.DBNull.Value;
				else
					oParam.Value =status;  
				cmd.Parameters.Add(oParam);
				
			/*	oParam = new SqlParameter();
				oParam.ParameterName = "@errorcode";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.Int;
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@errordata";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =80; 
				cmd.Parameters.Add(oParam);*/

				SqlDataAdapter adap = new SqlDataAdapter(cmd);
				adap.Fill(oDs); 
				if(oDs.Tables[0].Rows.Count ==0 )
				{
					return null;
				}
				else
					return oDs; 
			}
			catch(Exception ex)
			{
				mLastError =  ex.Message;
				return null;
			}
		}


		public string ManangeCustIDLinking(string MappingNo,string CustId,string ClientID,string strRemarks,
			string UserId,string sOPMode,string csvMapping,string csvUnMapping)
		{
			System.Data.SqlClient.SqlDataReader oReader = null ;
			try
			{		
				SqlCommand cmd = new SqlCommand("PRC_ManageCustIdClientIdLinking",this.mConnNSDL);
				cmd.CommandType  = CommandType.StoredProcedure ;
				
				SqlParameter oParam = new SqlParameter();
				oParam.ParameterName = "@MAPPING_SR_NO";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Int;
				if(MappingNo=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = MappingNo;   
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@CUSTOMER_ID";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =20;
				if(CustId=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = CustId;   
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@CLIENT_ID";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Int;
				if(ClientID=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = ClientID;  
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@REMARK";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =255; 
				oParam.Value = strRemarks;  
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@USER_ID";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =8; 
				oParam.Value = UserId;  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@OP_MODE";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =2; 
				oParam.Value =sOPMode;  
				cmd.Parameters.Add(oParam);

				oParam = new SqlParameter();
				oParam.ParameterName = "@CSV_MAPCUSTID";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =8000; 
				oParam.Value =csvMapping;  
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@CSV_UNMAPCUSTID";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =8000; 
				oParam.Value =csvUnMapping;  
				cmd.Parameters.Add(oParam);
				
				/*oParam = new SqlParameter();
				oParam.ParameterName = "@STATUS";
				oParam.Direction = ParameterDirection.Input;
				oParam.SqlDbType = SqlDbType.Int;
				if(status=="")
					oParam.Value=DBNull.Value;
				else
					oParam.Value = status;  
				cmd.Parameters.Add(oParam);*/

				oParam = new SqlParameter();
				oParam.ParameterName = "@OUT_SR_NO";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.Int;
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@RET_VALUE";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.Int;
				cmd.Parameters.Add(oParam);
				
				oParam = new SqlParameter();
				oParam.ParameterName = "@RET_MSG";
				oParam.Direction = ParameterDirection.Output;
				oParam.SqlDbType = SqlDbType.VarChar;
				oParam.Size =80; 
				cmd.Parameters.Add(oParam);

				oReader=cmd.ExecuteReader(); 
				oReader.Close();
				return Convert.ToString(cmd.Parameters["@RET_MSG"].Value);
				
			}
			catch(Exception ex)
			{
				mLastError =  ex.Message;
				if(oReader != null)
					oReader.Close();
				return mLastError;
				//return "Record Cannot be inserted";

			}
		}
		public DataSet GetSignatoryDetails(string sAuthoType,string sPOASigType, string sPOAName,string sPOAShortName,string sPOAId,string sAcctId, 
			string sBranchCode,DateTime dtFromDt,DateTime dtToDt,string sUserId,string sPAN,int CurrentPage,int PageSize,string OP_ID,ref int TotalRecs)
		{
			try
			{
				SqlCommand oCmd=null;
				
				oCmd = new SqlCommand ("PRC_Search_ExstPOASignatoryDetails");

				oCmd.Connection=this.mConnNSDL;
				oCmd.CommandType=CommandType.StoredProcedure;
				
				oCmd.Parameters.Add(new SqlParameter("@authoType",SqlDbType.VarChar,3));
				oCmd.Parameters.Add(new SqlParameter("@poaSigType",SqlDbType.VarChar,3));
				oCmd.Parameters.Add(new SqlParameter("@poaName",SqlDbType.VarChar,100));
				oCmd.Parameters.Add(new SqlParameter("@shortName",SqlDbType.VarChar,16));
				oCmd.Parameters.Add(new SqlParameter("@poaId",SqlDbType.VarChar,20));
				oCmd.Parameters.Add(new SqlParameter("@acctId",SqlDbType.VarChar,20));
				oCmd.Parameters.Add(new SqlParameter("@branchCode",SqlDbType.VarChar,6));
				oCmd.Parameters.Add(new SqlParameter("@fromDate",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@toDate",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@sessionUser",SqlDbType.VarChar,8));
				oCmd.Parameters.Add(new SqlParameter("@Pan_No",SqlDbType.VarChar,13));
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);
				
				if(sAuthoType.Trim()!="ALL")
					oCmd.Parameters["@authoType"].Value = sAuthoType;
				else
					oCmd.Parameters["@authoType"].Value = DBNull.Value;

				if(sPOASigType.Trim()!="")
					oCmd.Parameters["@poaSigType"].Value = sPOASigType;
				else
					oCmd.Parameters["@poaSigType"].Value = DBNull.Value;
					
				if(sPOAName.Trim()!="")
					oCmd.Parameters["@poaName"].Value = sPOAName;
				else
					oCmd.Parameters["@poaName"].Value = DBNull.Value;

				if(sPOAShortName.Trim()!="")
					oCmd.Parameters["@shortName"].Value = sPOAShortName;
				else
					oCmd.Parameters["@shortName"].Value = DBNull.Value;

				if(sPOAId.Trim()!="")
					oCmd.Parameters["@poaId"].Value = sPOAId;
				else
					oCmd.Parameters["@poaId"].Value = DBNull.Value;

				if(sAcctId.Trim()!="")
					oCmd.Parameters["@acctId"].Value = sAcctId;
				else
					oCmd.Parameters["@acctId"].Value = DBNull.Value;

				if(sBranchCode.Trim()!="")
					oCmd.Parameters["@branchCode"].Value = sBranchCode;
				else
					oCmd.Parameters["@branchCode"].Value = DBNull.Value;

				if(dtFromDt!=DateTime.MinValue)
					oCmd.Parameters["@fromDate"].Value = dtFromDt.ToString("MM/dd/yyyy");
				else
					oCmd.Parameters["@fromDate"].Value = DBNull.Value;

				if(dtToDt!=DateTime.MinValue)
					oCmd.Parameters["@toDate"].Value = dtToDt.ToString("MM/dd/yyyy");
				else
					oCmd.Parameters["@toDate"].Value = DBNull.Value;

				oCmd.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmd.Parameters["@PageSize"].Value = PageSize;

				if(sUserId.Trim()!="")
					oCmd.Parameters["@sessionUser"].Value = sUserId;
				else
					oCmd.Parameters["@sessionUser"].Value = DBNull.Value;

				if(sPAN.Trim()!="")
					oCmd.Parameters["@Pan_No"].Value = sPAN;
				else
					oCmd.Parameters["@Pan_No"].Value = DBNull.Value;

				DataSet ds=new DataSet();
				SqlDataAdapter dtAPT=new SqlDataAdapter(oCmd);
				dtAPT.Fill(ds,"SigDetails");

				TotalRecs = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString());
				if(ds.Tables[0].Rows.Count==0)
					return null;
				else
					return ds;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return null;
			}

		}
		
		public System.Data.DataSet getdocumentRejectionByPage(string ReasonType,string instType,int curentPage ,int pageSize , ref int TotRecs)
		{	
			try
			{
				DataSet dsRejRea  = new DataSet();
				SqlConnection sConn = this.dataConnection;
				SqlCommand oCmd = new SqlCommand("getDocumentRejectionByPage",sConn);
				oCmd.CommandType =CommandType.StoredProcedure;
				oCmd.Parameters.Add(new SqlParameter("@ReasonType",SqlDbType.VarChar,10));
				oCmd.Parameters.Add(new SqlParameter("@DocType",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@currentPage",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@pageSize",SqlDbType.Int));				

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);							
				
				oCmd.Parameters["@ReasonType"].Value = ReasonType;
				oCmd.Parameters["@DocType"].Value = instType;
				oCmd.Parameters["@currentPage"].Value = curentPage;
				oCmd.Parameters["@pageSize"].Value = pageSize;							
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(dsRejRea,"DOC_REJ_REASONS");
				TotRecs = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString());	
				return dsRejRea;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		public System.Data.DataView  GetDocumentRejectionReasons(string ReasonType,string DocType,string REASON_CODE ) 
		{
			System.Data.DataTable  Tbl  =
				new System.Data.DataTable(); 			
			try
			{	
				SqlCommand sqlCmd = new SqlCommand("GetDocumentRejDetails");
				sqlCmd.CommandType= CommandType.StoredProcedure;
				sqlCmd.Connection = mConnNSDL;
			
				sqlCmd.Parameters.Add(new SqlParameter("@REASON_TYPE",SqlDbType.VarChar,10));
				sqlCmd.Parameters.Add(new SqlParameter("@DOC_TYPE",SqlDbType.Int));
				sqlCmd.Parameters.Add(new SqlParameter("@REASON_CODE",SqlDbType.VarChar,3000));
				//sqlCmd.Parameters.Add(new SqlParameter("@REJECTION_REASON_SUBTYPE",SqlDbType.VarChar,300));
				
				sqlCmd.Parameters["@REASON_TYPE"].Value = ReasonType;
				sqlCmd.Parameters["@DOC_TYPE"].Value = DocType;
				sqlCmd.Parameters["@REASON_CODE"].Value = REASON_CODE;
				//sqlCmd.Parameters["@REJECTION_REASON_SUBTYPE"].Value = REJECTION_REASON_SUBTYPE;
				
				SqlDataAdapter oDataAdap=new  SqlDataAdapter(sqlCmd);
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


		public System.Data.DataView  GetDocumentRejectionReasons(string ReasonType,string DocType ) 
		{
			System.Data.DataTable  Tbl  =
				new System.Data.DataTable(); 			
			try
			{	
				System.Data.SqlClient.SqlDataAdapter oDataAdap = new SqlDataAdapter();
				if(ReasonType == "HOLD")
				{
					oDataAdap=	new System.Data.SqlClient.SqlDataAdapter("SELECT REASON_CODE,REASON_DESC FROM DOCUMENT_ONHOLD_REASON_MASTER WHERE DOCUMENT_TYPE_CODE = '" + DocType +"'"
						,this.mConnNSDL );  
				}
				else
				{
					oDataAdap=	new System.Data.SqlClient.SqlDataAdapter("SELECT REASON_CODE,REASON_DESC FROM DOCUMENT_REJECTION_REASON_MASTER WHERE DOCUMENT_TYPE_CODE = '" + DocType +"'"
						,this.mConnNSDL );
				}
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

		public void ClearTable(string TempTableName)
		{
			if(TempTableName=="" ||TempTableName==null)
				return;
			else
			{
				SqlCommand sqlcomm = new SqlCommand();
				sqlcomm = Util.SetTimeOut(sqlcomm);
				sqlcomm.CommandText = "truncate table  "+ TempTableName;
				//sqlcomm.CommandText = "Delete " + TempTableName +" where [USER_ID] = 'eDPBOS_" + UserId.ToString() + "'";
				sqlcomm.CommandType = CommandType.Text;
				sqlcomm.Connection = mConnNSDL;
				sqlcomm.ExecuteNonQuery(); 
				return;
			}
		}


		public bool ManageAdhocChargeTypeMaster(int code,string sExcludeServiceTax, string desc,string Shortdesc,ref string strResponse)
		{	
			System.Data.SqlClient.SqlCommand  oCommand = new SqlCommand();
			
			
			oCommand = new SqlCommand("ManageAdhocChargeTypeMaster", this.mConnNSDL);
			

			oCommand.CommandType  = System.Data.CommandType.StoredProcedure;                            			
			try
			{	
				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.VarChar,10);					
				outParameter.Direction = ParameterDirection.Output; 
				oCommand.Parameters.Add(outParameter);	

				outParameter = new SqlParameter("@retMsg",SqlDbType.VarChar,240);					
				outParameter.Direction = ParameterDirection.Output; 
				oCommand.Parameters.Add(outParameter);	
				
				oCommand.Parameters.Add(new SqlParameter("@code",SqlDbType.Int));
				oCommand.Parameters.Add(new SqlParameter("@ExcludeSerTax",SqlDbType.VarChar));
				oCommand.Parameters.Add(new SqlParameter("@desc",SqlDbType.VarChar));				
				oCommand.Parameters.Add(new SqlParameter("@ShortDesc",SqlDbType.VarChar));
				if (code==-1)
					oCommand.Parameters["@code"].Value= System.DBNull.Value;
				else 
					oCommand.Parameters["@code"].Value =code ;

				oCommand.Parameters["@desc"].Value  = desc ;
				oCommand.Parameters["@ShortDesc"].Value  = Shortdesc ;
				oCommand.Parameters["@ExcludeSerTax"].Value  = sExcludeServiceTax;
				oCommand.ExecuteNonQuery();	
				if(oCommand.Parameters["@retValue"].Value.ToString() == "TRUE")
				{
					strResponse = oCommand.Parameters["@retMsg"].Value.ToString();
					return true;
				}
				else
				{
					strResponse = oCommand.Parameters["@retMsg"].Value.ToString();
					return false;
				}
			}
			catch (Exception ex)
			{				
				this.mLastError = ex.Message ; 														
				return false;
			}			
		}


		public System.Data.DataSet getAdhocChargeTypeMasterDetails()
		{	
			try
			{
				DataSet dsAdhoc  = new DataSet();
				SqlConnection sConn = this.dataConnection;
				SqlCommand oCmd = new SqlCommand("select * from AD_HOC_CHARGETYPE_MASTER",sConn);
				oCmd.CommandType =CommandType.Text;
								
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
				oDbAdptr.Fill(dsAdhoc,"ADHOC_MASTER");
					
				return dsAdhoc;
			}
			catch(Exception ex)	
			{
				this.mLastError = ex.Message;
				return null;
			}
		}


		public bool ManageFranchiseDetails
			(
			string sFranchiseCode,string sFranchiseName,string sContactPerson,string sAddress1,string sAddress2,
			string sAddress3,string sAddress4,string sPinCode,string sPhone,string sPan,string sEmail,
			string sOpmode,
			string sUserId,ref string sRetMsg
			)
		{
			try
			{
				System.IFormatProvider format =
					new System.Globalization.CultureInfo("en-GB", true);
			
				SqlCommand oCmdFranchiseDetails = new SqlCommand("PRC_MANAGEFRANCHISEMASTER ",this.mConnNSDL);
				oCmdFranchiseDetails.CommandType  = CommandType.StoredProcedure;
				
				oCmdFranchiseDetails.Parameters.Add(new SqlParameter("@FRANCHISE_CODE",SqlDbType.VarChar,16 ));
				oCmdFranchiseDetails.Parameters.Add(new SqlParameter("@FRANCHISE_NAME",SqlDbType.VarChar,125 ));
				oCmdFranchiseDetails.Parameters.Add(new SqlParameter("@FRANCHISE_ADDRESS1",SqlDbType.VarChar,50));
				oCmdFranchiseDetails.Parameters.Add(new SqlParameter("@FRANCHISE_ADDRESS2",SqlDbType.VarChar,50));
				oCmdFranchiseDetails.Parameters.Add(new SqlParameter("@FRANCHISE_ADDRESS3",SqlDbType.VarChar,50));
				oCmdFranchiseDetails.Parameters.Add(new SqlParameter("@FRANCHISE_ADDRESS4",SqlDbType.VarChar,50));
				oCmdFranchiseDetails.Parameters.Add(new SqlParameter("@FRANCHISE_PINCODE",SqlDbType.Char,6));
				oCmdFranchiseDetails.Parameters.Add(new SqlParameter("@FRANCHISE_PHONE",SqlDbType.VarChar,30));
				oCmdFranchiseDetails.Parameters.Add(new SqlParameter("@FRANCHISE_CONTACT_PERSON",SqlDbType.VarChar,50));
				oCmdFranchiseDetails.Parameters.Add(new SqlParameter("@FRANCHISE_PAN",SqlDbType.VarChar,10));
				oCmdFranchiseDetails.Parameters.Add(new SqlParameter("@FRANCHISE_EMAILID",SqlDbType.VarChar,50));
				oCmdFranchiseDetails.Parameters.Add(new SqlParameter("@Opmode",SqlDbType.Char,1));
				oCmdFranchiseDetails.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
					
				if(sOpmode == "U" || sOpmode == "A")
				{
					if(sFranchiseCode != "")
					{
						oCmdFranchiseDetails.Parameters["@FRANCHISE_CODE"].Value  = sFranchiseCode;
					}
					else
					{
						oCmdFranchiseDetails.Parameters["@FRANCHISE_CODE"].Value  = DBNull.Value;
					}
				}
				else
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_CODE"].Value  = DBNull.Value;
				}
				
				if(sFranchiseName != "")
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_NAME"].Value  = sFranchiseName.Trim();
				}
				else
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_NAME"].Value  = DBNull.Value;
				}

				if(sAddress1 != "")
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_ADDRESS1"].Value  = sAddress1.Trim();
				}
				else
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_ADDRESS1"].Value  = DBNull.Value;
				}

				if(sAddress2!="")
					oCmdFranchiseDetails.Parameters["@FRANCHISE_ADDRESS2"].Value  = sAddress2.Trim();
				else
					oCmdFranchiseDetails.Parameters["@FRANCHISE_ADDRESS2"].Value  = DBNull.Value ;

				if(sAddress3!="")
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_ADDRESS3"].Value  = sAddress3.Trim();
				}
				else
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_ADDRESS3"].Value  = DBNull.Value;
				}

				if(sAddress4 != "")
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_ADDRESS4"].Value  = sAddress4;
				}
				else
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_ADDRESS4"].Value  = DBNull.Value;
				}

				if(sPinCode != "")
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_PINCODE"].Value  = sPinCode;
				}
				else
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_PINCODE"].Value  = DBNull.Value;
				}

				if(sPhone != "")
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_PHONE"].Value  = sPhone;
				}
				else
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_PHONE"].Value  = DBNull.Value;
				}
				
				if(sEmail != "")
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_EMAILID"].Value  = sEmail;
				}
				else
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_EMAILID"].Value  = DBNull.Value;
				}

				if(sContactPerson != "")
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_CONTACT_PERSON"].Value  = sContactPerson;
				}
				else
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_CONTACT_PERSON"].Value  = DBNull.Value;
				}

				if(sPan != "")
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_PAN"].Value  = sPan;
				}
				else
				{
					oCmdFranchiseDetails.Parameters["@FRANCHISE_PAN"].Value  = DBNull.Value;
				}
				

				oCmdFranchiseDetails.Parameters["@Opmode"].Value  = sOpmode;

				oCmdFranchiseDetails.Parameters["@UserId"].Value  = sUserId;

				SqlParameter outParameter = new SqlParameter("@RetVal",SqlDbType.VarChar,5);
				outParameter.Direction = ParameterDirection.Output;
				outParameter.Value=System.DBNull.Value;
				oCmdFranchiseDetails.Parameters.Add(outParameter);
				
				outParameter = new SqlParameter("@RetMsg",SqlDbType.VarChar,255);
				outParameter.Direction = ParameterDirection.Output;
				outParameter.Value=System.DBNull.Value;
				oCmdFranchiseDetails.Parameters.Add(outParameter);
				
				
				DataSet dsDetails=new DataSet();
				//getparameterlistfromsqlcmd(oCmdClientAccounts);
				SqlDataAdapter dtApt=new SqlDataAdapter (oCmdFranchiseDetails);
				dtApt.Fill(dsDetails,"FranchiseDetails");
				
				if(oCmdFranchiseDetails.Parameters["@RetVal"].Value != System.DBNull.Value)
				{
					string iRetVal = oCmdFranchiseDetails.Parameters["@RetVal"].Value.ToString(); 
				}
				if(oCmdFranchiseDetails.Parameters["@RetMsg"].Value != System.DBNull.Value)
				{
					sRetMsg = oCmdFranchiseDetails.Parameters["@RetMsg"].Value.ToString();
				}
				return true;
		
			}
			catch(Exception ex)
			{
				this.mLastError += ex.Message ; 
				sRetMsg=ex.Message; 						
				return false;
			}
		}


		public System.Data.DataSet getFranchiseDetails(string strCode,string strName,int iCurrentPage,
			int iPageSize,ref int iTotRecords)
		{
			try
			{
				DataSet dsDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdFranchise = new SqlCommand("PRC_SearchFranchiseDetails",nwconnect);
				oCmdFranchise.CommandType =CommandType.StoredProcedure;
				oCmdFranchise.CommandTimeout = 120;

				
				oCmdFranchise.Parameters.Add(new SqlParameter("@FranchiseCode",SqlDbType.VarChar,16));
				oCmdFranchise.Parameters.Add(new SqlParameter("@FranchiseName",SqlDbType.VarChar,125));
				oCmdFranchise.Parameters.Add(new SqlParameter("@OnlyAuthorisedRecords",SqlDbType.VarChar,1));
				oCmdFranchise.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdFranchise.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));				
				
				if(strCode !="")
				{
					oCmdFranchise.Parameters["@FranchiseCode"].Value =strCode;
				}
				else
				{
					oCmdFranchise.Parameters["@FranchiseCode"].Value =System.DBNull.Value;
				}

				if(strName != "")
					oCmdFranchise.Parameters["@FranchiseName"].Value = strName;
				else
					oCmdFranchise.Parameters["@FranchiseName"].Value = System.DBNull.Value;
				
				oCmdFranchise.Parameters["@OnlyAuthorisedRecords"].Value = "N";	
				oCmdFranchise.Parameters["@CurrentPage"].Value  = iCurrentPage;
				oCmdFranchise.Parameters["@PageSize"].Value  = iPageSize;
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdFranchise.Parameters.Add(outParameter);	
						
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdFranchise);			
				oDbAdptr.Fill(dsDetails,"Franchise");

				if(oCmdFranchise.Parameters["@TotalRecs"].Value != System.DBNull.Value)
				{
					iTotRecords = System.Int32.Parse(oCmdFranchise.Parameters["@TotalRecs"].Value.ToString()) ;
				}
				
				return dsDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
			


		public System.Data.DataSet getRevenueDetails(int iCurrentPage,
			int iPageSize,ref int iTotRecords)
		{
			try
			{
				DataSet dsDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL;
				SqlCommand oCmdFranchise = new SqlCommand("PRC_SearchRevenueSharingDetails",nwconnect);
				oCmdFranchise.CommandType =CommandType.StoredProcedure;
				oCmdFranchise.CommandTimeout = 120;
			
				oCmdFranchise.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdFranchise.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));				
				
				
				oCmdFranchise.Parameters["@CurrentPage"].Value  = iCurrentPage;
				oCmdFranchise.Parameters["@PageSize"].Value  = iPageSize;
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdFranchise.Parameters.Add(outParameter);	
						
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdFranchise);			
				oDbAdptr.Fill(dsDetails,"RevenueDetails");

				if(oCmdFranchise.Parameters["@TotalRecs"].Value != System.DBNull.Value)
				{
					iTotRecords = System.Int32.Parse(oCmdFranchise.Parameters["@TotalRecs"].Value.ToString()) ;
				}
				
				return dsDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
			

		public System.Data.DataSet GetFranchiseMasterDetails(string FranchiseCode,string FranchiseName,ref int TotalRecords ,int CurrentPage,int PageSize)
		{
			if(FranchiseName=="") { FranchiseName="%";}
			FranchiseName=FranchiseName.Replace('?','_');			
			FranchiseName=FranchiseName.Replace('*','%');
			FranchiseName=FranchiseName.Replace("'","");			
			
			try
			{
				DataSet DSFranchise = new DataSet();
				SqlConnection nwconnect = this.mConnNSDL; 
				SqlCommand oCmdDetails = new SqlCommand("PRC_SearchFranchiseDetails",nwconnect);
				oCmdDetails.CommandType =CommandType.StoredProcedure;
			
				oCmdDetails.Parameters.Add(new SqlParameter("@FranchiseCode",SqlDbType.VarChar,16 ));
				oCmdDetails.Parameters.Add(new SqlParameter("@FranchiseName",SqlDbType.VarChar,125 ));
				oCmdDetails.Parameters.Add(new SqlParameter("@OnlyAuthorisedRecords",SqlDbType.VarChar,1));
				oCmdDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdDetails.Parameters.Add(outParameter);	
				if(FranchiseCode=="")
					oCmdDetails.Parameters["@FranchiseCode"].Value = DBNull.Value;	
				else
					oCmdDetails.Parameters["@FranchiseCode"].Value = FranchiseCode;	

				if(FranchiseName=="")
					oCmdDetails.Parameters["@FranchiseName"].Value = DBNull.Value;	
				else
					oCmdDetails.Parameters["@FranchiseName"].Value = FranchiseName;	

				oCmdDetails.Parameters["@OnlyAuthorisedRecords"].Value = "Y";	

				oCmdDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdDetails);			
				oDbAdptr.Fill(DSFranchise ,"FRANCHISE_MASTER");
				TotalRecords = System.Int32.Parse(oCmdDetails.Parameters["@TotalRecs"].Value.ToString()); 
				return DSFranchise ;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}


		public DataSet GetClientFranchiseMapping(string CLIENT_ID,string FRANCHISE_CODE,DateTime START_DATE,
			DateTime TOSTART_DATE,int STATUS,int CurrentPage,int PageSize,ref int TotalRecs)
		{
			try
			{
				SqlCommand oCmd=new SqlCommand ("PRC_SearchFranchiseMappingDetails");
				oCmd.Connection=this.mConnNSDL;
				oCmd.CommandType=CommandType.StoredProcedure;

				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.VarChar));
				oCmd.Parameters.Add(new SqlParameter("@FRANCHISE_CODE",SqlDbType.VarChar,16));
				oCmd.Parameters.Add(new SqlParameter("@FROM_DATE",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@TO_DATE",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@STATUS",SqlDbType.SmallInt));
				oCmd.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);

					
				if(CLIENT_ID.Trim()!="")
					oCmd.Parameters["@CLIENT_ID"].Value = CLIENT_ID;
				else
					oCmd.Parameters["@CLIENT_ID"].Value = DBNull.Value;

				if(FRANCHISE_CODE.Trim()!="")
					oCmd.Parameters["@FRANCHISE_CODE"].Value = FRANCHISE_CODE;
				else
					oCmd.Parameters["@FRANCHISE_CODE"].Value = DBNull.Value;

				if(START_DATE!=DateTime.MinValue)
					oCmd.Parameters["@FROM_DATE"].Value = START_DATE.ToString("MM/dd/yyyy");
				else
					oCmd.Parameters["@FROM_DATE"].Value = DBNull.Value;

				if(TOSTART_DATE!=DateTime.MinValue)
					oCmd.Parameters["@TO_DATE"].Value = TOSTART_DATE.ToString("MM/dd/yyyy");
				else
					oCmd.Parameters["@TO_DATE"].Value = DBNull.Value;

				if(STATUS!=0)
					oCmd.Parameters["@STATUS"].Value =STATUS;
				else
					oCmd.Parameters["@STATUS"].Value = DBNull.Value;

				oCmd.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmd.Parameters["@PageSize"].Value = PageSize;

				DataSet ds=new DataSet ();
				SqlDataAdapter dtAPT=new SqlDataAdapter(oCmd);
				dtAPT.Fill(ds);

				TotalRecs = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString());
				if(ds.Tables[0].Rows.Count==0)
					return null;
				else
					return ds;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return null;
			}

		}


		public bool ProcessClientFranchiseMapping(string csvValues ,int CLIENT_ID,int OLD_CLIENT_ID,string FRANCHISE_CODE,
			DateTime START_DATE, DateTime END_DATE,string USER_ID,string OP_ID ,
			ref string RETVAL )
		{
		
			try
			{
				System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );

				SqlCommand oCmd=new SqlCommand ("PRC_CLIENT_FRANCHISE_MAPPING");
				oCmd.Connection=this.mConnNSDL;
				oCmd.CommandType=CommandType.StoredProcedure;

				oCmd.Parameters.Add(new SqlParameter("@csvRECORD_ID",SqlDbType.VarChar,800));
				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@OLD_CLIENT_ID",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@FRANCHISE_CODE",SqlDbType.VarChar,16));
				oCmd.Parameters.Add(new SqlParameter("@START_DATE",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@END_DATE",SqlDbType.DateTime));
				
				oCmd.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));
				oCmd.Parameters.Add(new SqlParameter("@OP_ID",SqlDbType.VarChar,1));
				
				
				SqlParameter outParameter = new SqlParameter("@RETVAL",SqlDbType.VarChar,250);
				outParameter.Value=System.DBNull.Value;
				outParameter.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParameter);

				
				if(csvValues!="")
					oCmd.Parameters["@csvRECORD_ID"].Value =csvValues;
				else
					oCmd.Parameters["@csvRECORD_ID"].Value = DBNull.Value;

				if(CLIENT_ID !=0)
					oCmd.Parameters["@CLIENT_ID"].Value = CLIENT_ID;
				else
					oCmd.Parameters["@CLIENT_ID"].Value = DBNull.Value;

				if(OLD_CLIENT_ID!=0)
					oCmd.Parameters["@OLD_CLIENT_ID"].Value = OLD_CLIENT_ID;
				else
					oCmd.Parameters["@OLD_CLIENT_ID"].Value = DBNull.Value;


				if(FRANCHISE_CODE.Trim()!="")
					oCmd.Parameters["@FRANCHISE_CODE"].Value = FRANCHISE_CODE;
				else
					oCmd.Parameters["@FRANCHISE_CODE"].Value = DBNull.Value;

				if(START_DATE!=DateTime.MinValue)
					oCmd.Parameters["@START_DATE"].Value = START_DATE;//.ToString("dd/MM/yyyy");
				else
					oCmd.Parameters["@START_DATE"].Value = DBNull.Value;

				if(END_DATE!=DateTime.MinValue)
					oCmd.Parameters["@END_DATE"].Value = END_DATE;//.ToString("yyyy/MM/dd",format);
				else
					oCmd.Parameters["@END_DATE"].Value = DBNull.Value;


				if(USER_ID.Trim()!="")
					oCmd.Parameters["@USER_ID"].Value = USER_ID;
				else
					oCmd.Parameters["@USER_ID"].Value = DBNull.Value;

				if(OP_ID.Trim()!="")
					oCmd.Parameters["@OP_ID"].Value = OP_ID;
				else
					oCmd.Parameters["@OP_ID"].Value = DBNull.Value;

				DataSet ds =new DataSet ();
				SqlDataAdapter dtAPT=new SqlDataAdapter (oCmd);
				dtAPT.Fill(ds);
				RETVAL=oCmd.Parameters["@RETVAL"].Value.ToString().Trim();
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message ;
				return false;
			}
		}
		
		public bool ValidateAppFormNoForModify(string AppFormNo,string AcctId)
		{
			string sAppNo="",sAppNo1="" ;			
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 			
			try
			{				
				oComm.CommandText = "SELECT APP_REF_NO FROM BO_CLIENT_MASTER WHERE APP_REF_NO = '"+ AppFormNo + "' and ACCT_ID != '"+ AcctId + "'" ;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				//oComm.Transaction=oTrn;
				try
				{
					sAppNo = oComm.ExecuteScalar().ToString();  
				}
				catch(Exception e)
				{ sAppNo="";}
				
				if(sAppNo=="")
				{
					oComm.CommandText = "SELECT APP_REF_NO FROM TMP_BO_CLIENT_MASTER WHERE APP_REF_NO = '"+ AppFormNo + "' and ACCT_ID != '"+ AcctId + "'" ;
					oComm.CommandType = CommandType.Text;
					oComm.Connection = this.mConnNSDL;
					//oComm.Transaction=oTrn;
					try
					{
						sAppNo1 = oComm.ExecuteScalar().ToString();
					}
					catch(Exception e)
					{ sAppNo1="";}

					if(sAppNo1=="")
						return true ;	
					else
						return false ;	
				}
				else
				{
					return false ;	
				}
				oComm.Dispose(); 

			}
			catch(Exception ex)
			{
				oComm.Dispose(); 
				this.mLastError = ex.Message ; 
				return false ;
			}			
		}
		
		public bool ValidateAppFormNo(string AppFormNo)
		{
			string sAppNo="",sAppNo1="" ;			
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 			
			try
			{				
				oComm.CommandText = "SELECT APP_REF_NO FROM BO_CLIENT_MASTER WHERE APP_REF_NO = '"+ AppFormNo + "'" ;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				try
				{
					sAppNo = oComm.ExecuteScalar().ToString();  
				}
				catch(Exception e)
				{ sAppNo="";}
				
				if(sAppNo=="")
				{
					oComm.CommandText = "SELECT APP_REF_NO FROM TMP_BO_CLIENT_MASTER WHERE APP_REF_NO = '"+ AppFormNo + "'" ;
					oComm.CommandType = CommandType.Text;
					oComm.Connection = this.mConnNSDL;	
					try
					{
						sAppNo1 = oComm.ExecuteScalar().ToString();
					}
					catch(Exception e)
					{ sAppNo1="";}

					if(sAppNo1=="")
						return true ;	
					else
						return false ;	
				}
				else
				{
					return false ;	
				}
				oComm.Dispose(); 

			}
			catch(Exception ex)
			{
				oComm.Dispose(); 
				this.mLastError = ex.Message ; 
				return false ;
			}			
		}
		


		public string ValidateClientDetails(string ClientId,string ClientType)
		{
			string sClientId="",sMessage="",sClientId1="";			
			System.Data.SqlClient.SqlCommand  oComm 
				= new  System.Data.SqlClient.SqlCommand(); 			
			try
			{				
				oComm.CommandText = "SELECT CLIENT_ID FROM BO_CLIENT_MASTER WHERE CLIENT_ID = '"+ ClientId + "'" ;
				oComm.CommandType = CommandType.Text;
				oComm.Connection = this.mConnNSDL;
				try
				{
					sClientId = oComm.ExecuteScalar().ToString();  
				}
				catch(Exception e)
				{ 
					sMessage="Invalid Client Id";
				}
				
				if(sClientId !="")
				{
					if(ClientType=="CM")
					{
						oComm.CommandText = "SELECT CLIENT_ID FROM BO_CLIENT_MASTER WHERE CLIENT_ID= '"+ ClientId + "' AND BENEFICIARY_CATEGORY_CODE = 3" ;
					}
					else
					{
						oComm.CommandText = "SELECT CLIENT_ID FROM BO_CLIENT_MASTER WHERE CLIENT_ID= '"+ ClientId + "' AND BENEFICIARY_CATEGORY_CODE != 3" ;
					}
					oComm.CommandType = CommandType.Text;
					oComm.Connection = this.mConnNSDL;	
					try
					{
						sClientId1 = oComm.ExecuteScalar().ToString();
					}
					catch(Exception e)
					{ sMessage="Invalid Client Type";}

					return sMessage;
				}
				else
				{
					return sMessage ;	
				}
				oComm.Dispose(); 

			}
			catch(Exception ex)
			{
				oComm.Dispose(); 
				this.mLastError = ex.Message ; 
				return this.mLastError ;
			}			
		}

		public System.Data.DataView  GetKYCStatus(string KRA)
		{ 
		
			string KRACode="";
			if(KRA == "NDML")
				KRACode="1";
			else
				KRACode="2";

			System.Data.DataTable oDTStatus 
				= new System.Data.DataTable();           			
			string query  ;
			try
			{		
				query = "SELECT KRA_CODE,KYC_STATUS_CODE,DESCRIPTION FROM KYC_STATUS_MASTER WHERE KRA_CODE= '"+ KRACode + "' "	;
				System.Data.SqlClient.SqlDataAdapter oDAOSTransStatus = 
					new System.Data.SqlClient.SqlDataAdapter(query ,this.mConnNSDL) ;
				oDAOSTransStatus.Fill(oDTStatus);
				System.Data.DataView oDVOSTransStatus =
					new System.Data.DataView(oDTStatus);
				return (oDVOSTransStatus);
			}
			catch(Exception ex)
			{ 
				this.mLastError = ex.Message ;
				return(null);
			}
		}
        public System.Data.DataView GetKRAType()
        {
            System.Data.DataTable oDTKRAType
                = new System.Data.DataTable();
            try
            {
                string query = "select * from KYC_REGISTRATION_AGENCY_MASTER order by KRA_CODE desc";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(oDTKRAType);
                DataRow dr = oDTKRAType.NewRow();
                dr["KRA_CODE"] = "0";
                dr["KRA_SHORT_NAME"] = "All";
                oDTKRAType.Rows.InsertAt(dr, 3);
                System.Data.DataView relations = new System.Data.DataView(oDTKRAType);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }

            
        }
		public bool IsHoldingMismatch(int FromClient, int ToClient,DateTime FromDate,DateTime ToDate,ref string sRetMsg)
		{
			SqlCommand oCmd=new SqlCommand ("RPT_TRN_HOLDING_MISMATCH");
			try
			{
				oCmd.Connection=this.mConnNSDL;
				oCmd.CommandType=CommandType.StoredProcedure;

				oCmd.Parameters.Add(new SqlParameter("@FROMCLIENTID",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@ToCLIENTID",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@FROMDATE",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@ToDATE",SqlDbType.DateTime));

				oCmd.Parameters["@FROMCLIENTID"].Value=FromClient;
				oCmd.Parameters["@ToCLIENTID"].Value=ToClient;
				oCmd.Parameters["@FROMDATE"].Value=FromDate;
				oCmd.Parameters["@ToDATE"].Value=ToDate;
				SqlParameter outParamRetMsg = new SqlParameter("@RETMSG",SqlDbType.VarChar,200);
				outParamRetMsg.Value=System.DBNull.Value;
				outParamRetMsg.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParamRetMsg);

				DataSet dsHoldingMismatch=new DataSet();
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);	
				oDbAdptr.Fill(dsHoldingMismatch);
				sRetMsg = oCmd.Parameters["@RetMsg"].Value.ToString();
				if(sRetMsg=="")
					return true;
				else
					return false;

			}
			catch(Exception ex)
			{
				mLastError = ex.Message;
				return false;
			}
		}
		public bool IsHoldingBalanceAvailable(ref DateTime HoldDate)
		{
			try
			{
				SqlCommand oComm = new System.Data.SqlClient.SqlCommand();
				oComm.Connection = this.mConnNSDL;				
				oComm.CommandText = "SELECT MIN(STATEMENT_From_DATE) FROM HEADER_RECORDS with (nolock) WHERE TABLE_NAME = 'STATEMENT_HOLDINGS' AND FULL_INCREMENTAL_FLAG != 'D';";
				DateTime obj1 = Convert.ToDateTime(oComm.ExecuteScalar().ToString());
				
					if (HoldDate.ToString("dd/MM/yyyy") == obj1.ToString("dd/MM/yyyy") )			
					{
						return true;
					}
				
				oComm.CommandText = "EXEC getPrevBusinessDate @Param_HOLDDATE, @Param_HOLDDATE OUT;";
				oComm.Parameters.Add("@Param_HOLDDATE",SqlDbType.DateTime).Value = HoldDate;
				oComm.Parameters["@Param_HOLDDATE"].Direction = ParameterDirection.InputOutput;
				oComm.ExecuteScalar();
				
				HoldDate = Convert.ToDateTime(oComm.Parameters["@Param_HOLDDATE"].Value);
				
				oComm.CommandText = "SELECT STATEMENT_From_DATE FROM HEADER_RECORDS with (nolock) WHERE TABLE_NAME = 'STATEMENT_HOLDINGS' AND STATEMENT_from_DATE = @Param_HOLDDATE AND FULL_INCREMENTAL_FLAG != 'D';";
				object obj = oComm.ExecuteScalar();				

				return (obj != null);
			}
			catch(Exception ex)
			{
				mLastError = ex.Message;
				return false;
			}
		}
		public bool CaptureFreezeUnfreezeRequests(string RequestType,int ClientId,DateTime FreezeActivationDate,DateTime FreezeExpiryDate,string Remarks,int RefFreezeRequestId,string UserId,ref int RequestId,ref string sRetMsg,ref DataSet dsValidationErrors)
		{
			SqlCommand oCmd=new SqlCommand ("PRC_BOFREEZE_CaptureFreezeUnfreezeRequest");
			try
			{
				oCmd.Connection=this.mConnNSDL;
				oCmd.CommandType=CommandType.StoredProcedure;

				oCmd.Parameters.Add(new SqlParameter("@REQUEST_TYPE",SqlDbType.VarChar,1));
				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@FREEZE_ACTIVATION_DATE",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@FREEZE_EXPIRY_DATE",SqlDbType.DateTime));
				oCmd.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar,255));
				oCmd.Parameters.Add(new SqlParameter("@REFERENCE_FREEZE_REQUEST_ID",SqlDbType.Int));
						
				oCmd.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));

				SqlParameter outParamRequestID = new SqlParameter("@REQUEST_ID",SqlDbType.Int);
				if(RequestId != -1)
					outParamRequestID.Value=RequestId;
				else
					outParamRequestID.Value=DBNull.Value;
				outParamRequestID.Direction = ParameterDirection.InputOutput; 
				oCmd.Parameters.Add(outParamRequestID);

				SqlParameter outParamRetVal = new SqlParameter("@RETVAL",SqlDbType.VarChar,5);
				outParamRetVal.Value=System.DBNull.Value;
				outParamRetVal.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParamRetVal);

				SqlParameter outParamRetMsg = new SqlParameter("@RETMSG",SqlDbType.VarChar,200);
				outParamRetMsg.Value=System.DBNull.Value;
				outParamRetMsg.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParamRetMsg);

				oCmd.Parameters["@REQUEST_TYPE"].Value=RequestType;
				
				if(ClientId != -1)
					oCmd.Parameters["@CLIENT_ID"].Value=ClientId;
				else
					oCmd.Parameters["@CLIENT_ID"].Value=DBNull.Value;

				if(FreezeActivationDate != DateTime.MinValue)
					oCmd.Parameters["@FREEZE_ACTIVATION_DATE"].Value=FreezeActivationDate;
				else
					oCmd.Parameters["@FREEZE_ACTIVATION_DATE"].Value=DBNull.Value;
					
				if(FreezeExpiryDate != DateTime.MinValue)
					oCmd.Parameters["@FREEZE_EXPIRY_DATE"].Value=FreezeExpiryDate;
				else
					oCmd.Parameters["@FREEZE_EXPIRY_DATE"].Value=DBNull.Value;

					oCmd.Parameters["@REMARKS"].Value=Remarks;
					
				if(RefFreezeRequestId != -1)
					oCmd.Parameters["@REFERENCE_FREEZE_REQUEST_ID"].Value=RefFreezeRequestId;
				else
					oCmd.Parameters["@REFERENCE_FREEZE_REQUEST_ID"].Value=DBNull.Value;

				if(UserId != "")
					oCmd.Parameters["@USER_ID"].Value=UserId;
				else
					oCmd.Parameters["@USER_ID"].Value=DBNull.Value;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);	
				oDbAdptr.Fill(dsValidationErrors);
				string sRetVal=oCmd.Parameters["@RETVAL"].Value.ToString().Trim();
				sRetMsg=oCmd.Parameters["@RETMSG"].Value.ToString().Trim();
				if(sRetVal.ToUpper() == "TRUE")
				{
					RequestId= Int32.Parse(oCmd.Parameters["@REQUEST_ID"].Value.ToString()) ;
					this.mLastError = sRetMsg;
					return true;
				}
				else
				{
					this.mLastError = sRetMsg;
					return false;
				}

				return false;
			}
			catch (Exception ex)
			{
				oCmd.Dispose(); 
				this.mLastError = ex.Message ;
				sRetMsg = ex.Message ;
				return(false);
			}
		}
		
		public bool ManageFreezeUnfreezeRequests(string RequestType,string ProcessMode,string csvRequestIds, string csvRejReasonCodes,string UserId,ref string sRetMsg,ref DataSet dsValidationErrors)
		{
			SqlCommand oCmd=new SqlCommand ("PRC_BOFREEZE_MANAGEFREEZEUNFREEZEREQUESTS");
			try
			{
				oCmd.Connection=this.mConnNSDL;
				oCmd.CommandType=CommandType.StoredProcedure;

				oCmd.Parameters.Add(new SqlParameter("@REQUEST_TYPE",SqlDbType.VarChar,1));
				oCmd.Parameters.Add(new SqlParameter("@PROCESS_MODE",SqlDbType.VarChar,1));
				oCmd.Parameters.Add(new SqlParameter("@CSV_REQUEST_IDS",SqlDbType.VarChar,1000));
				oCmd.Parameters.Add(new SqlParameter("@Rejection_Reason_Codes",SqlDbType.VarChar,255));
				oCmd.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));

				oCmd.Parameters["@REQUEST_TYPE"].Value=RequestType;
				oCmd.Parameters["@PROCESS_MODE"].Value=ProcessMode;
				oCmd.Parameters["@CSV_REQUEST_IDS"].Value=csvRequestIds;
				oCmd.Parameters["@Rejection_Reason_Codes"].Value=csvRejReasonCodes;
				oCmd.Parameters["@USER_ID"].Value=UserId;

				SqlParameter outParamRetVal = new SqlParameter("@RETVAL",SqlDbType.VarChar,5);
				outParamRetVal.Value=System.DBNull.Value;
				outParamRetVal.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParamRetVal);

				SqlParameter outParamRetMsg = new SqlParameter("@RETMSG",SqlDbType.VarChar,200);
				outParamRetMsg.Value=System.DBNull.Value;
				outParamRetMsg.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParamRetMsg);

				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);	
				oDbAdptr.Fill(dsValidationErrors);
				string sRetVal=oCmd.Parameters["@RETVAL"].Value.ToString().Trim();
				sRetMsg=oCmd.Parameters["@RETMSG"].Value.ToString().Trim();
				if(sRetVal.ToUpper() == "TRUE")
				{
					this.mLastError = sRetMsg;
					return true;
				}
				else
				{
					this.mLastError = sRetMsg;
					return false;
				}

				return false;
			}
			catch (Exception ex)
			{
				oCmd.Dispose(); 
				this.mLastError = ex.Message ;
				sRetMsg = ex.Message ;
				return(false);
			}
		}
		public bool GetFreezeUnfreezeRequests(string RequestType,string ProcessMode,
			string FreezeStatus,
			int FromClientId,
			int ToClientId,
			DateTime EntryOnFrom,
			DateTime EntryOnTo,
			DateTime FreezeActivationDateFrom,
			DateTime FreezeActivationDateTo,
			int BoStatus,
			string Remarks,
			string UserId,
			int CurrentPage,
			int PageSize,
			ref int TotalRecordCount,
			ref DataSet dsSearchResult 
			)
		{
			SqlCommand oCmd=new SqlCommand ("PRC_BOFREEZE_SearchFreezeUnfreezeRequest");
			oCmd.Connection=this.mConnNSDL;
			oCmd.CommandType=CommandType.StoredProcedure;

			oCmd.Parameters.Add(new SqlParameter("@REQUEST_TYPE",SqlDbType.VarChar,1));
			oCmd.Parameters.Add(new SqlParameter("@PROCESS_MODE",SqlDbType.VarChar,1));
			oCmd.Parameters.Add(new SqlParameter("@FREEZE_STATUS",SqlDbType.VarChar,1));
			oCmd.Parameters.Add(new SqlParameter("@FROM_CLIENT_ID",SqlDbType.Int));
			oCmd.Parameters.Add(new SqlParameter("@TO_CLIENT_ID",SqlDbType.Int));
			oCmd.Parameters.Add(new SqlParameter("@ENTRY_ON_FROM",SqlDbType.DateTime));
			oCmd.Parameters.Add(new SqlParameter("@ENTRY_ON_TO",SqlDbType.DateTime));
			oCmd.Parameters.Add(new SqlParameter("@FREEZE_ACTIVATION_DATE_FROM",SqlDbType.DateTime));
			oCmd.Parameters.Add(new SqlParameter("@FREEZE_ACTIVATION_DATE_TO",SqlDbType.DateTime));
			oCmd.Parameters.Add(new SqlParameter("@BO_STATUS",SqlDbType.VarChar,8));
			//oCmd.Parameters.Add(new SqlParameter("@FreezeStatus",SqlDbType.VarChar,1));
			oCmd.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar,255));
			oCmd.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));
			oCmd.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
			oCmd.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));

			SqlParameter outParamTotalRecordCount = new SqlParameter("@TotalRecs",SqlDbType.Int);
			if(TotalRecordCount != 0)
				outParamTotalRecordCount.Value=TotalRecordCount;
			else
				outParamTotalRecordCount.Value=DBNull.Value;
			outParamTotalRecordCount.Direction = ParameterDirection.Output; 
			oCmd.Parameters.Add(outParamTotalRecordCount);

			oCmd.Parameters["@REQUEST_TYPE"].Value=RequestType;
			oCmd.Parameters["@PROCESS_MODE"].Value=ProcessMode;
			oCmd.Parameters["@FREEZE_STATUS"].Value=FreezeStatus;
			oCmd.Parameters["@USER_ID"].Value=UserId;

			if(FreezeStatus!= "All")
				oCmd.Parameters["@FREEZE_STATUS"].Value=FreezeStatus;
			else
				oCmd.Parameters["@FREEZE_STATUS"].Value=DBNull.Value;

			if(BoStatus!= 0)
				oCmd.Parameters["@BO_STATUS"].Value=BoStatus;
			else
				oCmd.Parameters["@BO_STATUS"].Value=DBNull.Value;
			if(FromClientId!=-1)
				oCmd.Parameters["@FROM_CLIENT_ID"].Value=FromClientId;
			else
				oCmd.Parameters["@FROM_CLIENT_ID"].Value=DBNull.Value;

			if(ToClientId!=-1)
				oCmd.Parameters["@TO_CLIENT_ID"].Value=ToClientId;
			else
				oCmd.Parameters["@TO_CLIENT_ID"].Value=DBNull.Value;

			if(EntryOnFrom!= DateTime.MinValue)
				oCmd.Parameters["@ENTRY_ON_FROM"].Value=EntryOnFrom;
			else
				oCmd.Parameters["@ENTRY_ON_FROM"].Value=DBNull.Value;
			
			if(EntryOnTo!= DateTime.MinValue)
				oCmd.Parameters["@ENTRY_ON_TO"].Value=EntryOnTo;
			else
				oCmd.Parameters["@ENTRY_ON_TO"].Value=DBNull.Value;
				

			if(FreezeActivationDateFrom!= DateTime.MinValue)
				oCmd.Parameters["@FREEZE_ACTIVATION_DATE_FROM"].Value=FreezeActivationDateFrom;
			else
				oCmd.Parameters["@FREEZE_ACTIVATION_DATE_FROM"].Value=DBNull.Value;

			if(FreezeActivationDateTo != DateTime.MinValue)
				oCmd.Parameters["@FREEZE_ACTIVATION_DATE_TO"].Value=FreezeActivationDateTo;
			else
				oCmd.Parameters["@FREEZE_ACTIVATION_DATE_TO"].Value=DBNull.Value;
			oCmd.Parameters["@REMARKS"].Value=Remarks;
			oCmd.Parameters["@CurrentPage"].Value=CurrentPage;
			oCmd.Parameters["@PageSize"].Value=PageSize;
			SqlDataAdapter da=new SqlDataAdapter(oCmd);
			da.Fill(dsSearchResult,"FreezeDetails");
			TotalRecordCount= Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString()) ;
			return true;
		}

		public bool GetFreezeUnfreezeRequestInfo(string RequestType,int RequestId, int ClientId,ref string sRetMsg, ref DataSet dsFreezeUnfreezeInfo)
		{
			SqlCommand oCmd=new SqlCommand ("PRC_BOFREEZE_GetInfoForRequest");
			try
			{
				oCmd.Connection=this.mConnNSDL;
				oCmd.CommandType=CommandType.StoredProcedure;

				oCmd.Parameters.Add(new SqlParameter("@REQUEST_TYPE",SqlDbType.VarChar,1));
				oCmd.Parameters.Add(new SqlParameter("@REQUEST_ID",SqlDbType.Int));
				oCmd.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.Int));

				oCmd.Parameters["@REQUEST_TYPE"].Value=RequestType;

				if (RequestId != -1)
					oCmd.Parameters["@REQUEST_ID"].Value=RequestId;
				else
					oCmd.Parameters["@REQUEST_ID"].Value=DBNull.Value ;

				if (ClientId != -1)
					oCmd.Parameters["@CLIENT_ID"].Value=ClientId;
				else
					oCmd.Parameters["@CLIENT_ID"].Value=DBNull.Value ;

				SqlParameter outParamRetVal = new SqlParameter("@RETVAL",SqlDbType.VarChar,5);
				outParamRetVal.Value=System.DBNull.Value;
				outParamRetVal.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParamRetVal);

				SqlParameter outParamRetMsg = new SqlParameter("@RETMSG",SqlDbType.VarChar,200);
				outParamRetMsg.Value=System.DBNull.Value;
				outParamRetMsg.Direction = ParameterDirection.Output; 
				oCmd.Parameters.Add(outParamRetMsg);
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);	
				oDbAdptr.Fill(dsFreezeUnfreezeInfo);
				string sRetVal=oCmd.Parameters["@RETVAL"].Value.ToString().Trim();
				sRetMsg=oCmd.Parameters["@RETMSG"].Value.ToString().Trim();
				if(sRetVal.ToUpper() == "TRUE")
				{
					this.mLastError = sRetMsg;
					return true;
				}
				else
				{
					this.mLastError = sRetMsg;
					return false;
				}

				return false;
			}
			catch (Exception ex)
			{
				oCmd.Dispose(); 
				this.mLastError = ex.Message ;
				sRetMsg = ex.Message ;
				return(false);
			}
		}
        //added by kiran for off market family transfer

        public DataSet getOffMarketTransfer()
        {
            DataSet DsOffMarketTransfer = new DataSet();
            try
            {
                SqlConnection con = this.mConnNSDL;
                SqlCommand cmd = new SqlCommand();
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Connection = con;
                cmd.CommandText = "PRC_GET_OFF_MARKET_RELATION";
                SqlDataAdapter AdpOffMarketTransfer = new SqlDataAdapter(cmd);
                AdpOffMarketTransfer.Fill(DsOffMarketTransfer, "tblOffMarketTransfer");

            }
            catch(Exception ex)
            {
                return null;
            }
            return DsOffMarketTransfer;
        }


    }
}


