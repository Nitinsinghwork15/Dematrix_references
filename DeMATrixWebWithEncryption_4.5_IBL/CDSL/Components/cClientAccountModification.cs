using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Data;
using System.Data.SqlClient;

namespace eDPBOS.CDSL
{
	public class cClientAccountModification : System.ComponentModel.Component
	{
		private Exception exLastException = null;
		private SqlConnection connMaster = null;
		private System.ComponentModel.Container components = null;

		public cClientAccountModification(System.ComponentModel.IContainer container)
		{
			container.Add(this);
			InitializeComponent();
		}

		public cClientAccountModification()
		{
			InitializeComponent();
		}

		protected override void Dispose( bool disposing )
		{
			if( disposing )
			{
				if(components != null)
				{
					components.Dispose();
				}
			}
			base.Dispose( disposing );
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

		public Exception LastException
		{
			get {return exLastException;}
			set {exLastException = value;}
		}

		public SqlConnection MasterConnection
		{
			get
			{
				if(connMaster.State == ConnectionState.Broken || connMaster.State == ConnectionState.Closed)
					connMaster.Open();
				return connMaster;
			}
			set {connMaster = value;}
		}
		
		public void GetClientModificationData(long iClientId, ref int iModificationId, 
			ref string sModificationFor, ref int iBoStatus, ref DataSet dsData)
		{
			try
			{
				dsData = new DataSet(); 

				SqlCommand cmd = new SqlCommand("PRC_CLIMOD_GETDATA",MasterConnection);
				cmd.CommandType = CommandType.StoredProcedure;
				SqlDataAdapter da = new SqlDataAdapter(cmd);
				
				cmd.Parameters.Add("@CLIENT_ID", SqlDbType.Decimal).Value = iClientId;
				
				if(iModificationId != -1)
					cmd.Parameters.Add("@MODIFICATION_REQUEST_ID", SqlDbType.Int).Value = iModificationId;
				else
					cmd.Parameters.Add("@MODIFICATION_REQUEST_ID", SqlDbType.Int).Value = DBNull.Value;

				cmd.Parameters.Add("@MODIFICATION_TYPE_CODE", SqlDbType.VarChar, 1000).Value = sModificationFor;
				cmd.Parameters.Add("@BO_STATUS", SqlDbType.Int).Value = iBoStatus;

				cmd.Parameters["@MODIFICATION_REQUEST_ID"].Direction = ParameterDirection.InputOutput;
				cmd.Parameters["@MODIFICATION_TYPE_CODE"].Direction = ParameterDirection.InputOutput;
				cmd.Parameters["@BO_STATUS"].Direction = ParameterDirection.Output;

				da.Fill(dsData);

				if(cmd.Parameters["@MODIFICATION_REQUEST_ID"].Value != DBNull.Value)
					iModificationId = Convert.ToInt32(cmd.Parameters["@MODIFICATION_REQUEST_ID"].Value);

				if(cmd.Parameters["@MODIFICATION_TYPE_CODE"].Value != DBNull.Value)
					sModificationFor = Convert.ToString(cmd.Parameters["@MODIFICATION_TYPE_CODE"].Value);

				if(cmd.Parameters["@BO_STATUS"].Value != DBNull.Value)
					iBoStatus = Convert.ToInt32(cmd.Parameters["@BO_STATUS"].Value);
			}
			catch(Exception ex)
			{
				exLastException = ex;
				dsData = null;
			}
		}

		public DataTable FillDocumentsReceived(string sFieldType)
		{
			DataTable dt = new DataTable();
			try
			{
				SqlDataAdapter da = new SqlDataAdapter("SELECT DOC_CODE, DOC_DESCRIPTION FROM ACCTOPENDOCS_MASTER WITH(NOLOCK)", connMaster);
				da.Fill(dt);
			}
			catch(Exception ex)
			{
				exLastException = ex;
			}
			return dt;
		}

		public DataTable FillSpecialAccounts(string sFieldType)
		{
			DataTable dt = new DataTable();
			try
			{
				SqlDataAdapter da = new SqlDataAdapter("SELECT CODE, REMARK FROM BO_CLIENT_SPECIAL_REMARK_MASTER WITH(NOLOCK)", connMaster);
				da.Fill(dt);
			}
			catch(Exception ex)
			{
				exLastException = ex;
			}
			return dt;
		}

		public bool ValidateModificationData(ref int iModificationId, char cProcessMode, 
			string sSOURCE_APP_NAME,string sSOURCE_APP_UNIQUE_ID, ref string RetVal, ref string RetMsg, ref DataSet dsError)
		{
			try
			{
				DateTime dtCurrent = DateTime.Now;

				SqlCommand oCommAcct = new SqlCommand("PRC_ACOPEN_VALIDATEIMPORTDATA",connMaster);
				oCommAcct.CommandType = CommandType.StoredProcedure;

				oCommAcct.Parameters.Add("@THIRD_PARTY_UNIQUE_NO",SqlDbType.VarChar,32).Value = sSOURCE_APP_UNIQUE_ID;
				oCommAcct.Parameters.Add("@THIRDPARTY_APP_ID",SqlDbType.Int).Value = 0;
				oCommAcct.Parameters.Add("@DOCUMENT_TYPE_CODE",SqlDbType.Int).Value = 2;
				oCommAcct.Parameters.Add("@DEMATRIX_UNIQUE_NO",SqlDbType.VarChar,14).Value = iModificationId;
				oCommAcct.Parameters.Add("@IS_CLIENT_ACCOUNT_MODIFICATION",SqlDbType.Char,1).Value = 'Y';
				oCommAcct.Parameters.Add("@PROCESS_MODE",SqlDbType.Char,1).Value = cProcessMode;
				
				oCommAcct.Parameters.Add("@RETVAL",SqlDbType.VarChar,5).Direction = ParameterDirection.Output;
				oCommAcct.Parameters.Add("@RETMSG",SqlDbType.VarChar,256).Direction = ParameterDirection.Output;
				oCommAcct.Parameters.Add("@BATCHNO",SqlDbType.Int).Direction = ParameterDirection.Output;
				oCommAcct.Parameters.Add("@PROCESS_TOKEN_NO",SqlDbType.VarChar,32).Value = DBNull.Value;
				oCommAcct.Parameters.Add("@TOTAL_RECORD",SqlDbType.Int).Direction = ParameterDirection.Output;
				oCommAcct.Parameters.Add("@SUCCESS_RECORD",SqlDbType.Int).Direction = ParameterDirection.Output;
				oCommAcct.Parameters.Add("@FAILURE_RECORD",SqlDbType.Int).Direction = ParameterDirection.Output;
				
				dsError = new DataSet();
				SqlDataAdapter daValidatedAcctDetails = new SqlDataAdapter(oCommAcct);
				daValidatedAcctDetails.Fill(dsError);

				RetVal = oCommAcct.Parameters["@RETVAL"].Value.ToString();
				RetMsg = oCommAcct.Parameters["@RETMSG"].Value.ToString();
			}
			catch (Exception ex)
			{
				RetVal = "FALSE";
				RetMsg = "Error occured while validating the data stored in new account temporary tables: " + ex.Message;
				this.LastException = ex;
			}
			return (RetVal.ToUpper() == "TRUE");
		}

		public bool SaveHeader(int iModificationId, long iClientId, Int64 iModificationFor, string sSOURCE_APP_UNIQUE_ID, DataRow row)
		{
			try
			{
				string sQuery = "INSERT INTO TMP_CLIENT_MODIFICATION_REQUEST_HEADER " +
					"(MODIFICATION_REQUEST_ID, CLIENT_ID, MODIFIED_DATA_GROUPS, BO_STATUS, INSTRUCTION_NO, ENTRY_BY, ENTRY_ON, AUTHO_BY, AUTHO_ON, REJECTED_BY, REJECTED_ON, LAST_MODIFIED_BY, LAST_MODIFIED_ON, REJECTION_REASON, REMARKS, APPLICATION_ID, REFERENCE_UNIQUE_ID) VALUES " +
					"(@MODIFICATION_REQUEST_ID, @CLIENT_ID, @MODIFIED_DATA_GROUPS, @BO_STATUS, @INSTRUCTION_NO, @ENTRY_BY, @ENTRY_ON, @AUTHO_BY, @AUTHO_ON, @REJECTED_BY, @REJECTED_ON, @LAST_MODIFIED_BY, @LAST_MODIFIED_ON, @REJECTION_REASON, @REMARKS, @APPLICATION_ID, @REFERENCE_UNIQUE_ID)";

				SqlCommand cmd = new SqlCommand(sQuery, MasterConnection);
				
				if(iModificationId != -1)
					cmd.Parameters.Add("@MODIFICATION_REQUEST_ID", SqlDbType.Int).Value = iModificationId;
				else
					cmd.Parameters.Add("@MODIFICATION_REQUEST_ID", SqlDbType.Int).Value = DBNull.Value;

				cmd.Parameters.Add("@CLIENT_ID",SqlDbType.Decimal).Value = iClientId;
				cmd.Parameters.Add("@MODIFIED_DATA_GROUPS",SqlDbType.BigInt).Value = iModificationFor;
				cmd.Parameters.Add("@BO_STATUS",SqlDbType.Int).Value = row["BO_STATUS"];
				cmd.Parameters.Add("@INSTRUCTION_NO",SqlDbType.BigInt).Value = DBNull.Value;
				cmd.Parameters.Add("@ENTRY_BY",SqlDbType.VarChar,8).Value = row["ENTRY_BY"];
				cmd.Parameters.Add("@ENTRY_ON",SqlDbType.DateTime).Value = row["ENTRY_ON"];
				cmd.Parameters.Add("@AUTHO_BY",SqlDbType.VarChar,8).Value = row["AUTHORISED_BY"];
				cmd.Parameters.Add("@AUTHO_ON",SqlDbType.DateTime).Value = row["AUTHORISED_ON"];
				cmd.Parameters.Add("@REJECTED_BY",SqlDbType.VarChar,8).Value = row["REJECTED_BY"];
				cmd.Parameters.Add("@REJECTED_ON",SqlDbType.DateTime).Value = row["REJECTED_ON"];
				cmd.Parameters.Add("@LAST_MODIFIED_BY",SqlDbType.VarChar,8).Value = row["LAST_MODIFIED_BY"];
				cmd.Parameters.Add("@LAST_MODIFIED_ON",SqlDbType.DateTime).Value = row["LAST_MODIFIED_ON"];
				cmd.Parameters.Add("@REJECTION_REASON",SqlDbType.VarChar,255).Value = row["REJECTION_REASON"];
				cmd.Parameters.Add("@REMARKS",SqlDbType.VarChar,255).Value = row["REMARKS"];
				cmd.Parameters.Add("@APPLICATION_ID",SqlDbType.VarChar,20).Value = row["SOURCE_APP_NAME"];
				cmd.Parameters.Add("@REFERENCE_UNIQUE_ID",SqlDbType.VarChar,32).Value = sSOURCE_APP_UNIQUE_ID;
				cmd.ExecuteNonQuery();
				return true;
			}
			catch(Exception ex)
			{
				exLastException = ex;
				return false;
			}
		}

		public bool SaveModificationDetailEntry(int ModificationRequestId, string FieldName, string ExistingValue, string ModifiedValue, string APP_NAME, string APP_UNIQUE_ID, string ModDelFlag)
		{
			try
			{

				string sQuery = "INSERT TMP_CLIENT_MODIFICATION_REQUEST_DETAILS (MODIFICATION_REQUEST_ID,FIELD_NAME,EXISTING_VALUE,MODIFIED_VALUE, APPLICATION_ID,REFERENCE_UNIQUE_ID,MODIFICATION_DELETION_FLAG)"+ 
						"VALUES (@MODIFICATION_REQUEST_ID,@FIELD_NAME,@EXISTING_VALUE,@MODIFIED_VALUE, @APPLICATION_ID,@REFERENCE_UNIQUE_ID,@MODIFICATION_DELETION_FLAG)" ;
				SqlCommand cmd = new SqlCommand(sQuery, MasterConnection);
				cmd.Parameters.Add("@MODIFICATION_REQUEST_ID",SqlDbType.Int).Value = ModificationRequestId;
				cmd.Parameters.Add("@FIELD_NAME",SqlDbType.VarChar,255).Value = FieldName;
				cmd.Parameters.Add("@EXISTING_VALUE",SqlDbType.VarChar,255).Value = ExistingValue;
				cmd.Parameters.Add("@MODIFIED_VALUE",SqlDbType.VarChar,255).Value = ModifiedValue;
				cmd.Parameters.Add("@APPLICATION_ID",SqlDbType.VarChar,20).Value = APP_NAME;
				cmd.Parameters.Add("@REFERENCE_UNIQUE_ID",SqlDbType.VarChar,32).Value = APP_UNIQUE_ID;
				cmd.Parameters.Add("@MODIFICATION_DELETION_FLAG",SqlDbType.VarChar,1).Value = ModDelFlag;
				
				cmd.ExecuteNonQuery();
				return true;
			}
			catch(Exception ex)
			{
				exLastException = ex;
				return false;
			}
		}

		public bool SaveData(string sQuery)
		{
			try
			{
				SqlCommand cmd = new SqlCommand(sQuery, MasterConnection);
				cmd.ExecuteNonQuery();
				return true;
			}
			catch(Exception ex)
			{
				exLastException = ex;
				return false;
			}
		}

		public bool AddPOADetails(string CLIENT_ID,string SOURCE_APP_NAME, string SOURCE_APP_UNIQUE_ID, long MODIFIED_FOR,ArrayList POADetails)
		{
			try
			{
				System.Data.SqlClient.SqlCommand oCommand = new  SqlCommand();
				
				//Delete Existing signatory records
				oCommand.CommandText = "DELETE T FROM TMP_CDSL_POA_CLIENT_MAPPING_MODIFICATION T JOIN BO_CLIENT_MASTER B ON T.ACCT_ID = B.ACCT_ID WHERE B.CLIENT_ID = '"+ CLIENT_ID +"'";
				oCommand.Connection = MasterConnection;
				oCommand.ExecuteNonQuery(); 

				int iMappingId = 1;

				string strUpdatePOADetails = "";		
				ArrayList alstUpdatePOADetails =  new ArrayList (); 			
				foreach (POAHolderDetails p in POADetails)
				{
				
					oCommand.Parameters.Clear();
					strUpdatePOADetails = "INSERT INTO TMP_CDSL_POA_CLIENT_MAPPING_MODIFICATION "
						+"( "
						+"SOURCE_APP_NAME,"						
						+"SOURCE_APP_UNIQUE_ID,"						
						+"MODIFIED_FOR,"						
						+"MAPPING_ID,"						
						+"POA_ID,"
						+"CLIENT_ID,"
						+"POA_CREATION_DATE,"
						+"POA_DEACTIVATION_DATE,"
						+"HOLDER_INDICATOR,"
						+"MAPPING_STATUS,"
						+"POA_TYPE,"
						+"CREATION_MODIFICATION,"
						+"REMARKS,"
						+"BO_STATUS,"
						+"ENTRY_BY,"
						+"ENTRY_ON,"
						+"AUTH_BY,"
						+"AUTH_ON,"
						+"LAST_MODIFIED_BY,"
						+"LAST_MODIFIED_ON,"
						+"REJECTION_CODE,"
						+"INSTRUCTION_NO,"
						+"REJ_REASON_CODE,"
						+"ACCT_ID"
						+")"
						+"VALUES (" 
						+"@SOURCE_APP_NAME,"						
						+"@SOURCE_APP_UNIQUE_ID,"						
						+"@MODIFIED_FOR,"		
						+"@MAPPING_ID,"						
						+"@POA_ID,"
						+"@CLIENT_ID,"
						+"@POA_CREATION_DATE,"
						+"@POA_DEACTIVATION_DATE,"
						+"@HOLDER_INDICATOR,"
						+"@MAPPING_STATUS,"
						+"@POA_TYPE,"
						+"@CREATION_MODIFICATION,"
						+"@REMARKS,"
						+"@BO_STATUS,"
						+"@ENTRY_BY,"
						+"@ENTRY_ON,"
						+"@AUTH_BY,"
						+"@AUTH_ON,"
						+"@LAST_MODIFIED_BY,"
						+"@LAST_MODIFIED_ON,"
						+"@REJECTION_CODE,"
						+"@INSTRUCTION_NO,"
						+"@REJ_REASON_CODE,"
						+"@ACCT_ID"
						+")";

					System.Data.SqlClient.SqlParameter oParam;

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@SOURCE_APP_NAME";
					oParam.SqlDbType = SqlDbType.VarChar ;
					oParam.Size = 20;
					oParam.Value = SOURCE_APP_NAME;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@SOURCE_APP_UNIQUE_ID";
					oParam.SqlDbType = SqlDbType.VarChar ;
					oParam.Size = 32;
					oParam.Value = SOURCE_APP_UNIQUE_ID;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@MODIFIED_FOR";
					oParam.SqlDbType = SqlDbType.BigInt ;
					oParam.Value = MODIFIED_FOR;
					oCommand.Parameters.Add(oParam);
	 
					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@MAPPING_ID";
					oParam.SqlDbType = SqlDbType.Int;
					oParam.Value = iMappingId;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@POA_ID";
					oParam.SqlDbType = SqlDbType.Decimal;
					oParam.Value = p.Id;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@CLIENT_ID";
					oParam.SqlDbType = SqlDbType.Decimal;
					oParam.Value = p.ClientID;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@POA_CREATION_DATE";
					oParam.SqlDbType = SqlDbType.DateTime;
					if(p.EffectiveFrom != DateTime.MinValue) 
						oParam.Value = p.EffectiveFrom;
					else
						oParam.Value = System.DBNull.Value;

					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@POA_DEACTIVATION_DATE";
					oParam.SqlDbType = SqlDbType.DateTime;
					if(p.EffectiveTo != DateTime.MinValue) 
						oParam.Value = p.EffectiveTo;
					else
						oParam.Value = System.DBNull.Value;

					oCommand.Parameters.Add(oParam);
				
					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@HOLDER_INDICATOR";
					oParam.SqlDbType = SqlDbType.Int;
					oParam.Value = p.HolderIndicator;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@MAPPING_STATUS";
					oParam.SqlDbType = SqlDbType.VarChar;
					oParam.Value = "A";
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@POA_TYPE";
					oParam.SqlDbType = SqlDbType.VarChar;
					oParam.Value = p.GpaBpa;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@CREATION_MODIFICATION";
					oParam.SqlDbType = SqlDbType.VarChar;
					oParam.Value = "C";
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@REMARKS";
					oParam.SqlDbType = SqlDbType.VarChar;
					oParam.Value = p.Remarks;
					oCommand.Parameters.Add(oParam);
	
					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@BO_STATUS";
					oParam.SqlDbType = SqlDbType.Int;
					oParam.Value = 1001;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@ENTRY_BY";
					oParam.SqlDbType = SqlDbType.VarChar;
					oParam.Value = "Demo";
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@ENTRY_ON";
					oParam.SqlDbType = SqlDbType.DateTime;
					oParam.Value = DateTime.Now;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@AUTH_BY";
					oParam.SqlDbType = SqlDbType.VarChar;
					oParam.Value = System.DBNull.Value ;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@AUTH_ON";
					oParam.SqlDbType = SqlDbType.DateTime;
					oParam.Value = System.DBNull.Value ;
					oCommand.Parameters.Add(oParam);
	
					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@LAST_MODIFIED_BY";
					oParam.SqlDbType = SqlDbType.VarChar;
					oParam.Value = System.DBNull.Value ;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@LAST_MODIFIED_ON";
					oParam.SqlDbType = SqlDbType.DateTime;
					oParam.Value = System.DBNull.Value ;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@REJECTION_CODE";
					oParam.SqlDbType = SqlDbType.VarChar;
					oParam.Value = System.DBNull.Value ;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@INSTRUCTION_NO";
					oParam.SqlDbType = SqlDbType.VarChar;
					oParam.Value = System.DBNull.Value ;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@REJ_REASON_CODE";
					oParam.SqlDbType = SqlDbType.VarChar;
					oParam.Value = System.DBNull.Value ;
					oCommand.Parameters.Add(oParam);

					oParam = new System.Data.SqlClient.SqlParameter();
					oParam.ParameterName = "@ACCT_ID";
					oParam.SqlDbType = SqlDbType.Int;
					oParam.Value = p.AcctId;
					oCommand.Parameters.Add(oParam);

					oCommand.Connection = MasterConnection;
					oCommand.CommandText = strUpdatePOADetails;
					oCommand.ExecuteNonQuery(); 
				
					iMappingId = iMappingId + 1;
				}
	
				return true;
			}
			catch(Exception ex)
			{
				exLastException = ex;
				return false;
			}
		}

		public bool AddSignatory(string CLIENT_ID,string SOURCE_APP_NAME, string SOURCE_APP_UNIQUE_ID, long MODIFIED_FOR,ArrayList SignatoryDetails)
		{
			try
			{
				System.Data.SqlClient.SqlCommand oCommand = new  SqlCommand();  					

				//Delete Existing signatory records
				oCommand.CommandText = "DELETE T FROM TMP_SIGNATORY_DETAILS_MODIFICATION T JOIN BO_CLIENT_MASTER B ON T.ACCT_ID = B.ACCT_ID WHERE B.CLIENT_ID = '"+ CLIENT_ID +"'";
				oCommand.Connection = MasterConnection;
				oCommand.ExecuteNonQuery(); 
				
				//inserts  signatory 
				string strUpdateSignatoryDetails = "";		
				ArrayList alstUpdateSignatoryDetails =  new ArrayList (); 			
				foreach (ClientSignatory s in SignatoryDetails)
				{
					strUpdateSignatoryDetails = "INSERT INTO TMP_SIGNATORY_DETAILS_MODIFICATION "
						+"("
						+"SOURCE_APP_NAME,"						
						+"SOURCE_APP_UNIQUE_ID,"						
						+"MODIFIED_FOR,"	
						+"ACCT_ID,"						
						+"CLIENT_ID,"						
						+"SIGNATORY_NO,"
						+"SIGNATORY_INDICATOR,"
						+"SIGNATORY_NAME,"
						+"REFERENCE,"
						+"SIGNATORY_ID"
						+")"
						+"VALUES ('" 
						+ SOURCE_APP_NAME + "','" 							
						+ SOURCE_APP_UNIQUE_ID  + "'," 
						+ MODIFIED_FOR  + "," 
						+ s.AcctId + "," 
						+ s.ClientID + "," 		
						+ s.Number  + "," 
						+ s.Indicator  + ",'" 
						+ s.Name  + "','" 
						+ s.Reference + "',"
						+ "null"
						+ ")" ;	
				
					oCommand.CommandText = strUpdateSignatoryDetails;
					oCommand.Connection = MasterConnection;
					oCommand.ExecuteNonQuery(); 
				}			
		
				return (true);
			}
			catch(Exception ex)
			{
				exLastException = ex;
				return false;
			}
		}

		public string GetSourceAppUniqueId(string sModificationId)
		{
			string sSOURCE_APP_UNIQUE_ID = "";
			try
			{
				string sQuery = "SELECT REFERENCE_UNIQUE_ID FROM CLIENT_MODIFICATION_REQUEST_HEADER " +
					"WITH (NOLOCK) WHERE MODIFICATION_REQUEST_ID = " + sModificationId;
				SqlCommand cmd = new SqlCommand(sQuery, MasterConnection);
				sSOURCE_APP_UNIQUE_ID = Convert.ToString(cmd.ExecuteScalar());
			}
			catch(Exception ex)
			{
				exLastException = ex;
			}
			return sSOURCE_APP_UNIQUE_ID;
		}
		public long GetClientId(string sModificationId)
		{
			long sClient_id =0;
			int iModificationId	 =Convert.ToInt32 (sModificationId);
			try
			{
				string sQuery = "SELECT Client_id FROM CLIENT_MODIFICATION_REQUEST_HEADER  WHERE MODIFICATION_REQUEST_ID ="+iModificationId;
					
				SqlCommand cmd = new SqlCommand(sQuery, MasterConnection);
				sClient_id = Convert.ToInt64(cmd.ExecuteScalar());
			}
			catch(Exception ex)
			{
				exLastException = ex;
			}
			return sClient_id;
		}
        public long GetSignatoryClientID(string sModificationId)
        {
            long sClient_id = 0;
            int iModificationId = Convert.ToInt32(sModificationId);
            try
            {
                string sQuery = "SELECT Client_id FROM TMP_SIGNATORY_AADHAR_HEADER WHERE MODIFICATION_ID =" + iModificationId;

                SqlCommand cmd = new SqlCommand(sQuery, MasterConnection);
                sClient_id = Convert.ToInt64(cmd.ExecuteScalar());
            }
            catch (Exception ex)
            {
                exLastException = ex;
            }
            return sClient_id;
        }


        public string GetMasterTableDescription(string sFieldName, string sCode)
		{
			string sQuery = "", sDesc = "";
			try
			{
				if(sFieldName == "NOMINEE_GUARDIAN_INDICATOR")
				{
					sDesc = (sCode == "N") ? "Nominee" : "Guardian";
				}
				else
				{
					switch(sFieldName)
					{
						case "BRANCH_CODE": sQuery = "SELECT DISTINCT [BRANCH_NAME] FROM BRANCH_MASTER WITH (NOLOCK) WHERE [BRANCH_CODE] = '" + sCode + "'"; break;
					}
					if(sQuery != "")
					{
						SqlCommand cmd = new SqlCommand(sQuery, MasterConnection);
						sDesc = Convert.ToString(cmd.ExecuteScalar());
					}
				}
			}
			catch(Exception ex)
			{
				exLastException = ex;
			}
			return sDesc;
		}

		public bool ManageModificationData(long iClientId, ref int iModificationId, char cProcessMode, 
			string SOURCE_APP_NAME,string sSOURCE_APP_UNIQUE_ID, string sUserId, string lRejRsnCode,  ref string RetVal, ref string RetMsg, ref DataSet dsError)
		{
			try
			{
				if(dsError != null) dsError.Tables.Clear();

				SqlCommand cmd = new SqlCommand("PRC_CLIMOD_MANAGEDATA",MasterConnection);
				cmd.CommandType = CommandType.StoredProcedure;
				SqlDataAdapter da = new SqlDataAdapter(cmd);
				cmd.Parameters.Add("@CLIENT_ID",SqlDbType.Decimal).Value = iClientId;
				cmd.Parameters.Add("@SOURCE_APP_NAME", SqlDbType.VarChar, 20).Value = SOURCE_APP_NAME;
				cmd.Parameters.Add("@SOURCE_APP_UNIQUE_ID", SqlDbType.VarChar, 32).Value = sSOURCE_APP_UNIQUE_ID;
				cmd.Parameters.Add("@PROCESS_TOKEN_BATCH_NO", SqlDbType.VarChar, 20).Value = DBNull.Value;
				cmd.Parameters.Add("@PROCESS_MODE", SqlDbType.Char, 1).Value = cProcessMode;
				cmd.Parameters.Add("@USER_ID", SqlDbType.VarChar, 8).Value = sUserId;
				if (lRejRsnCode == "")
					cmd.Parameters.Add("@REJECTION_REASON_CODE", SqlDbType.VarChar).Value = DBNull.Value;
				else
					cmd.Parameters.Add("@REJECTION_REASON_CODE", SqlDbType.VarChar).Value = lRejRsnCode;
				
				if(iModificationId != -1)
					cmd.Parameters.Add("@MODIFICATION_REQUEST_ID", SqlDbType.Int).Value = iModificationId;
				else
					cmd.Parameters.Add("@MODIFICATION_REQUEST_ID", SqlDbType.Int).Value = DBNull.Value;

				cmd.Parameters["@MODIFICATION_REQUEST_ID"].Direction = ParameterDirection.InputOutput;
				cmd.Parameters.Add("@RETVAL", SqlDbType.VarChar, 5).Direction = ParameterDirection.Output;
				cmd.Parameters.Add("@RETMSG", SqlDbType.VarChar, 256).Direction = ParameterDirection.Output;
				da.Fill(dsError);

				if(cmd.Parameters["@MODIFICATION_REQUEST_ID"].Value != DBNull.Value)
					iModificationId = Convert.ToInt32(cmd.Parameters["@MODIFICATION_REQUEST_ID"].Value);
				RetVal = cmd.Parameters["@RETVAL"].Value.ToString();
				RetMsg = cmd.Parameters["@RETMSG"].Value.ToString();
				return true;
			}
			catch(Exception ex)
			{
				exLastException = ex;
				dsError = null;
				return false;
			}
		}

		public DataTable getModificationForTypes()
		{
			try
			{
				DataTable dt= new DataTable();
				SqlCommand sqlCmd = new SqlCommand();
				sqlCmd.Connection = this.MasterConnection;
				sqlCmd.CommandText = "select * from CLIENT_MODIFICATION_TYPE_MASTER order by MODIFICATION_TYPE_CODE";
				
				SqlDataAdapter da = new SqlDataAdapter(sqlCmd);
				da.Fill(dt);
				return dt;
			}
			catch(Exception ex)
			{
				exLastException = ex;
				return null;
			}
		}

        //added by kajal
        public bool AddSignatoryAadharData(long ClientId, ref int Modification_id, char cProcessMode, int SignatoryNo, int SignatoryIndicator,
            string SignatoryName, string reference, string AadharId, string IsAadharVerified, string sUserId, string rejectionReasonCode,
             ref string RetVal, ref string RetMsg, ref DataSet dsError)
        {
            try
            {

                DateTime dtCurrent = DateTime.Now;

                SqlCommand oCommAcct = new SqlCommand("PRC_CLIMOD_SIGNATORY_AADHAR_MANAGEDATA", connMaster);
                oCommAcct.CommandType = CommandType.StoredProcedure;

                oCommAcct.Parameters.Add("@CLIENT_ID", SqlDbType.VarChar, 32).Value = ClientId;
                oCommAcct.Parameters.Add("@MODIFICATION_ID", SqlDbType.Int).Value = Modification_id;
                oCommAcct.Parameters["@MODIFICATION_ID"].Direction = ParameterDirection.InputOutput;
                oCommAcct.Parameters.Add("@PROCESS_MODE", SqlDbType.Char,1).Value = cProcessMode;
                oCommAcct.Parameters.Add("@SIGNATORY_NO", SqlDbType.Int).Value = SignatoryNo;
                oCommAcct.Parameters.Add("@SIGNATORY_INDICATOR", SqlDbType.Int).Value = SignatoryIndicator;
                oCommAcct.Parameters.Add("@SIGNATORY_NAME", SqlDbType.VarChar, 255).Value = SignatoryName;
                oCommAcct.Parameters.Add("@REFERENCE", SqlDbType.VarChar, 50).Value = reference;
                oCommAcct.Parameters.Add("@UNIQUE_IDENTIFICATION_NUMBER", SqlDbType.VarChar, 15).Value = AadharId;
                oCommAcct.Parameters.Add("@IS_AADHAR_VERIFIED", SqlDbType.VarChar, 1).Value = IsAadharVerified;

                oCommAcct.Parameters.Add("@USER_ID", SqlDbType.VarChar, 50).Value = sUserId;
                oCommAcct.Parameters.Add("@REJECTION_REASON", SqlDbType.VarChar, 255).Value = rejectionReasonCode;

                oCommAcct.Parameters.Add("@RETVAL", SqlDbType.VarChar, 10).Direction = ParameterDirection.Output;
                oCommAcct.Parameters.Add("@RETMSG", SqlDbType.VarChar, 256).Direction = ParameterDirection.Output;
                oCommAcct.Parameters.Add("@TOTAL_RECORD", SqlDbType.Int).Direction = ParameterDirection.Output;

                dsError = new DataSet();
                SqlDataAdapter daValidatedAcctDetails = new SqlDataAdapter(oCommAcct);
                daValidatedAcctDetails.Fill(dsError);

                RetVal = oCommAcct.Parameters["@RETVAL"].Value.ToString();
                RetMsg = oCommAcct.Parameters["@RETMSG"].Value.ToString();
                Modification_id= Convert.ToInt32(oCommAcct.Parameters["@MODIFICATION_ID"].Value);
            }
            catch (Exception ex)
            {
                RetVal = "FALSE";
                RetMsg = "Error occured while validating the data stored in new account temporary tables: " + ex.Message;
                this.LastException = ex;
            }
            return (RetVal.ToUpper() == "TRUE");
        }

        public DataSet GetOtherDetailsForAadhar(long ClientID, ref string RetVal, ref string RetMsg)
        {
            DataSet dsData = new DataSet();
            try
            {
                dsData = new DataSet();
                SqlCommand cmd = new SqlCommand("PRC_CLIMOD_OTHERDETAILS_FORAADHAR", MasterConnection);
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                cmd.Parameters.Add("@CLIENT_ID", SqlDbType.Decimal).Value = ClientID;
                cmd.Parameters.Add("@RET_VAL", SqlDbType.VarChar, 5).Direction = ParameterDirection.Output;
                cmd.Parameters.Add("@RET_MSG", SqlDbType.VarChar, 256).Direction = ParameterDirection.Output;
                da.Fill(dsData);
                RetVal = cmd.Parameters["@RET_VAL"].Value.ToString();
                RetMsg = cmd.Parameters["@RET_MSG"].Value.ToString();
                return dsData;
            }
            catch (Exception ex)
            {
                RetVal = "FALSE";
                RetMsg = "Error occured while getting data : " + ex.Message;
                this.LastException = ex;
                return null;
            }
        }

        //end
    }
}
