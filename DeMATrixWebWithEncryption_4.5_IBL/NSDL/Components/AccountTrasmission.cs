using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Data;
using System.Data.SqlClient;

namespace eDPBOS.NSDL
{
	/// <summary>
	/// Summary description for AccountTrasmission.
	/// </summary>
	public class AccountTrasmission
	{	
		public string TransmissionType ;
		public string InstCode;
		public string Acct_closure_flag;
		public string InstID;
		public int BoStatus;
		public string SlipNo;
		public string SlipSeries;
		public int SlipSrNo;
		public int ClientId;
		public int DPID;
		public string FirstHolderName;
		public string SecondHolderName;
		public string ThirdHolderName;
		public int TargetClientId;		
		public int TargetDPID;
		public string TargetDP;		
		public int DocumentReceived;			
		public string EntryBy; 
		public System.DateTime EntryOn; 
		public string AuthorisedBy;
		public DateTime AuthorisedOn;
		public string AuthorisedBy2 ;
		public DateTime AuthorisedOn2;
		public string LastModifiedBy ;
		public DateTime LastModifiedOn ;		
		public string Remarks;				
		public string ToDPId;  
		public string ToCMBPId;  
		public string ToClientId;			
		public string InstPurpose;
		public string InstConsideration;
		public string InstType;	
		public Int64 DocumentList;	
		public string DPBillable;
		public string NSDLBillable;
		public string mLastError;
		public string Warnings;
		public string RetValue;
		public string Message;
		public DateTime BusinessDate;
		public DateTime ExecutionDate;
		public SqlConnection  mNsdlConn;	
		public int RejReasonCode;
        public DateTime DocumentRecievedDate;
        public int DPMRejReasonCode;
		public int TransSrNo;
		public int TransferReasonCode=-1;
		public char DemiseFlagHolder1, DemiseFlagHolder2, DemiseFlagHolder3;
		protected ArrayList mDocumentRecieved   = new ArrayList() ;
		
		public ArrayList oDocumentRecieved
		{
			get{return (this.mDocumentRecieved  );	}
			set{this.mDocumentRecieved = value ; }				
		}
		
		public AccountTrasmission()
		{
			
		}
	
		public DataSet ManageAccountTransmissionDetails(ref AccountTrasmission oAccountTransmission,string strOPMode,string strSupressWarnings,int CurrentPage,int PageSize,ref int totalRecords)
		{	
			DataSet dsTransmissionDtls = new DataSet();		
			try
			{
				
				SqlConnection nwconnect = this.mNsdlConn;				
				SqlCommand oCmdAcctTransmissionInst = new SqlCommand("PRC_INST_AccountTransmission",nwconnect);				
				oCmdAcctTransmissionInst.CommandType = CommandType.StoredProcedure;
				
			//  Add new Parameters
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@AcTranType",SqlDbType.VarChar,2));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@BusinessDate",SqlDbType.DateTime));					
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@ExecutionDate",SqlDbType.DateTime));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,18));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@SlipNo",SqlDbType.Decimal));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@FromClientId",SqlDbType.Int));				
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,1));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@ToDPID",SqlDbType.VarChar,8));				
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@ToClientId",SqlDbType.VarChar,16));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@TargetDepository",SqlDbType.VarChar,10));				
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@SuppressWarnings",SqlDbType.VarChar,5));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@OpMode",SqlDbType.VarChar,1));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@Remarks",SqlDbType.VarChar,255));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@InstReason",SqlDbType.VarChar,255));				
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@InstConsideration",SqlDbType.VarChar,255));	
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@ProofDocs",SqlDbType.BigInt));							
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@DPBillable",SqlDbType.VarChar));	
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@NSDLBillable",SqlDbType.VarChar));	
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@DemiseFlagHolder1",SqlDbType.Char,1));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@DemiseFlagHolder2",SqlDbType.Char,1));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@DemiseFlagHolder3",SqlDbType.Char,1));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@UserID",SqlDbType.VarChar,8));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@ACCOUNT_CLOSURE_FLAG",SqlDbType.VarChar,1));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@TRANSFER_REASON_CODE",SqlDbType.VarChar,25));				
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));

                oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@DocumentrecivedDate", SqlDbType.DateTime));

                // Output Parameters
                SqlParameter outParameterTotalRecs = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameterTotalRecs.Direction = ParameterDirection.Output; 
				oCmdAcctTransmissionInst.Parameters.Add(outParameterTotalRecs);

				SqlParameter outParameter = new SqlParameter("@RetWarnings",SqlDbType.VarChar,10);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdAcctTransmissionInst.Parameters.Add(outParameter);
				
				SqlParameter outParameterRetValue = new SqlParameter("@RetValue",SqlDbType.VarChar,10);
				outParameterRetValue.Direction = ParameterDirection.Output; 
				oCmdAcctTransmissionInst.Parameters.Add(outParameterRetValue);
					
				SqlParameter outParameterTokenNo = new SqlParameter("@TokenNo",SqlDbType.Int);
				outParameterTokenNo.Direction = ParameterDirection.Output; 
				oCmdAcctTransmissionInst.Parameters.Add(outParameterTokenNo);
			//  Add Parameter Value
				oCmdAcctTransmissionInst.Parameters["@AcTranType"].Value = oAccountTransmission.TransmissionType;
				
				if(oAccountTransmission.BusinessDate != System.DateTime.MinValue)
					oCmdAcctTransmissionInst.Parameters["@BusinessDate"].Value = oAccountTransmission.BusinessDate;
				else
					oCmdAcctTransmissionInst.Parameters["@BusinessDate"].Value = System.DBNull.Value;
				
				if(oAccountTransmission.ExecutionDate != System.DateTime.MinValue)
					oCmdAcctTransmissionInst.Parameters["@ExecutionDate"].Value = oAccountTransmission.ExecutionDate;
				else
					oCmdAcctTransmissionInst.Parameters["@ExecutionDate"].Value = System.DBNull.Value;

                if (oAccountTransmission.ExecutionDate != System.DateTime.MinValue)
                    oCmdAcctTransmissionInst.Parameters["@DocumentrecivedDate"].Value = oAccountTransmission.DocumentRecievedDate;
                else
                    oCmdAcctTransmissionInst.Parameters["@DocumentrecivedDate"].Value = System.DBNull.Value;

                oCmdAcctTransmissionInst.Parameters["@SlipSeries"].Value		= oAccountTransmission.SlipSeries;
				oCmdAcctTransmissionInst.Parameters["@SlipNo"].Value			= Decimal.Parse(oAccountTransmission.SlipNo);				
				oCmdAcctTransmissionInst.Parameters["@FromClientId"].Value		= oAccountTransmission.ClientId;
				oCmdAcctTransmissionInst.Parameters["@InstCode"].Value			= oAccountTransmission.InstCode;
				oCmdAcctTransmissionInst.Parameters["@ToDPID"].Value			= oAccountTransmission.ToDPId;
				oCmdAcctTransmissionInst.Parameters["@ToClientId"].Value		= oAccountTransmission.ToClientId;
				oCmdAcctTransmissionInst.Parameters["@TargetDepository"].Value	= oAccountTransmission.TargetDP;
				oCmdAcctTransmissionInst.Parameters["@SuppressWarnings"].Value	= strSupressWarnings;
				oCmdAcctTransmissionInst.Parameters["@OpMode"].Value			= strOPMode;
				oCmdAcctTransmissionInst.Parameters["@Remarks"].Value			= oAccountTransmission.Remarks;
				oCmdAcctTransmissionInst.Parameters["@InstReason"].Value		= oAccountTransmission.InstPurpose;
				oCmdAcctTransmissionInst.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdAcctTransmissionInst.Parameters["@PageSize"].Value = PageSize;
				oCmdAcctTransmissionInst.Parameters["@InstConsideration"].Value	= oAccountTransmission.InstConsideration;
				oCmdAcctTransmissionInst.Parameters["@ProofDocs"].Value			= oAccountTransmission.DocumentList;				
				oCmdAcctTransmissionInst.Parameters["@DPBillable"].Value		= oAccountTransmission.DPBillable;				
				oCmdAcctTransmissionInst.Parameters["@NSDLBillable"].Value		= oAccountTransmission.NSDLBillable;				
				oCmdAcctTransmissionInst.Parameters["@DemiseFlagHolder1"].Value = oAccountTransmission.DemiseFlagHolder1;
				oCmdAcctTransmissionInst.Parameters["@DemiseFlagHolder2"].Value = oAccountTransmission.DemiseFlagHolder2;
				oCmdAcctTransmissionInst.Parameters["@DemiseFlagHolder3"].Value = oAccountTransmission.DemiseFlagHolder3;
				oCmdAcctTransmissionInst.Parameters["@UserId"].Value			= oAccountTransmission.EntryBy;
				oCmdAcctTransmissionInst.Parameters["@ACCOUNT_CLOSURE_FLAG"].Value= oAccountTransmission.Acct_closure_flag;
				if(oAccountTransmission.TransferReasonCode == -1)
				{
					oCmdAcctTransmissionInst.Parameters["@TRANSFER_REASON_CODE"].Value= DBNull.Value;
				}
				else
				{
					oCmdAcctTransmissionInst.Parameters["@TRANSFER_REASON_CODE"].Value= oAccountTransmission.TransferReasonCode ;
				}

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdAcctTransmissionInst);			
				oDbAdptr.Fill(dsTransmissionDtls);
							
				if(oCmdAcctTransmissionInst.Parameters["@RetValue"].Value != null)
					RetValue = oCmdAcctTransmissionInst.Parameters["@RetValue"].Value.ToString();
				if(oCmdAcctTransmissionInst.Parameters["@RetWarnings"].Value != null)
					Warnings = oCmdAcctTransmissionInst.Parameters["@RetWarnings"].Value.ToString();
				if(oCmdAcctTransmissionInst.Parameters["@TokenNo"].Value != DBNull.Value)
					TransSrNo =int.Parse(oCmdAcctTransmissionInst.Parameters["@TokenNo"].Value.ToString());
					totalRecords = System.Int32.Parse(oCmdAcctTransmissionInst.Parameters["@TotalRecs"].Value.ToString());				
				return dsTransmissionDtls;
			
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to get Account Transmission details : " +ex.Message;
				return null;
			}
			
		}			
				
		public DataSet GetAcctTransmissionDtlsForRelease(int TransmissionNo,int CurrentPage,int PageSize,ref int totalRecords)
		{	
			DataSet dsTransmissionDtls = new DataSet();		
			try
			{
				
				SqlConnection nwconnect = this.mNsdlConn;				
				SqlCommand oCmdAcctTransmissionInst = new SqlCommand("PRC_INST_GetAcctTransmissionsForRelease",nwconnect);				
				oCmdAcctTransmissionInst.CommandType = CommandType.StoredProcedure;
				
				
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@TranSrNo ",SqlDbType.Int));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdAcctTransmissionInst.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));

			
				// Output Parameters
				SqlParameter outParameterTotalRecs = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameterTotalRecs.Direction = ParameterDirection.Output; 
				oCmdAcctTransmissionInst.Parameters.Add(outParameterTotalRecs);

				oCmdAcctTransmissionInst.Parameters["@TranSrNo "].Value		= TransmissionNo;
				oCmdAcctTransmissionInst.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdAcctTransmissionInst.Parameters["@PageSize"].Value = PageSize;
																
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdAcctTransmissionInst);	
				oCmdAcctTransmissionInst.CommandTimeout=100000;
				oDbAdptr.Fill(dsTransmissionDtls);
				totalRecords = System.Int32.Parse(oCmdAcctTransmissionInst.Parameters["@TotalRecs"].Value.ToString());													
				return dsTransmissionDtls;
			
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to get Account Transmission details : " +ex.Message;
				return null;
			}
			
		}			
				
		
		public bool GetInstructionDetails(ref AccountTrasmission oAccountTransmission, string strSlipSeries, string strSlipNo, string strInstCode)
		{
			SqlCommand oCommand = new SqlCommand ();
			oCommand.Connection = this.mNsdlConn ;
			System.Data.SqlClient.SqlDataReader oReader = null; 
			
			try 
			{				
				if(strInstCode == "E")
				{
				oCommand.CommandText  =  " SELECT A.*,B.*,I.INST_REASON, I.INST_CONSIDERATION FROM ACCOUNT_TRANSMISSION_DETAILS A LEFT JOIN ACCOUNT_TRANSFER B " 
										+" ON (A.CLIENT_ID = B.CLIENT_ID AND A.INST_CODE = 'E' AND B.SLIP_SERIES = A.SLIP_SERIES AND A.SLIP_NO = B.SLIP_NO "
										+" AND A.TRANSMISSION_DATE = B.EXECUTION_DATE)"
										+" LEFT JOIN INST_OTHER_INFO I ON I.INST_ID = B.INST_ID "
										+" WHERE A.SLIP_SERIES = '"+strSlipSeries + "' AND  A.SLIP_NO = " + strSlipNo;
				}
				else if(strInstCode == "D")
				{
				oCommand.CommandText  =  " SELECT A.*,B.*,I.INST_REASON, I.INST_CONSIDERATION FROM ACCOUNT_TRANSMISSION_DETAILS A LEFT JOIN INTER_DEPOSITORY_TRANSFER B " 
										+" ON (A.CLIENT_ID = B.CLIENT_ID AND A.INST_CODE = 'E' AND B.SLIP_SERIES = A.SLIP_SERIES AND A.SLIP_NO = B.SLIP_NO "
										+" AND A.TRANSMISSION_DATE = B.EXECUTION_DATE)"
										+" LEFT JOIN INST_OTHER_INFO I ON I.INST_ID = B.INST_ID "
										+" WHERE A.SLIP_SERIES = '"+strSlipSeries + "' AND  A.SLIP_NO = " + strSlipNo;
				}			
				oReader =   oCommand.ExecuteReader();
				while (oReader.Read())
				{					
					if (oReader["INST_ID"]!= System.DBNull.Value) 
						oAccountTransmission.InstID  = oReader["INST_ID"].ToString();
					else
						oAccountTransmission.InstID = "";
					
					if (oReader["SLIP_SERIES"]!= System.DBNull.Value) 
						oAccountTransmission.SlipSeries = oReader["SLIP_SERIES"].ToString();
					else
						oAccountTransmission.SlipSeries = "";

					if (oReader["SLIP_NO"]!= System.DBNull.Value) 
						oAccountTransmission.SlipNo = oReader["SLIP_NO"].ToString();
					else
						oAccountTransmission.SlipNo = "";
					if (oReader["BO_STATUS"]!= System.DBNull.Value) 
						oAccountTransmission.BoStatus = System.Int32.Parse(oReader["BO_STATUS"].ToString());
					else
						oAccountTransmission.BoStatus = -1;
					
					if (oReader["REJ_REASON_CODE"]!= System.DBNull.Value) 
						oAccountTransmission.RejReasonCode = System.Int32.Parse(oReader["REJ_REASON_CODE"].ToString());
					else
						oAccountTransmission.RejReasonCode = -1;
					
					if (oReader["DPM_REASON_CODE"]!= System.DBNull.Value) 
						oAccountTransmission.DPMRejReasonCode = System.Int32.Parse(oReader["DPM_REASON_CODE"].ToString());
					else
						oAccountTransmission.DPMRejReasonCode = -1;
					
					if (oReader["REMARKS"]!= System.DBNull.Value) 
						oAccountTransmission.Remarks = oReader["REMARKS"].ToString();
					else
						oAccountTransmission.Remarks = "";

					if (oReader["CLIENT_ID"]!= System.DBNull.Value) 
						oAccountTransmission.ClientId = System.Int32.Parse(oReader["CLIENT_ID"].ToString());
					else
						oAccountTransmission.ClientId = -1;
					
					if (oReader["TO_DP_ID"]!= System.DBNull.Value) 
						oAccountTransmission.ToDPId = oReader["TO_DP_ID"].ToString();
					else
						oAccountTransmission.ToDPId = "";
						
					if (oReader["TARGET_DEPOSITORY"]!= System.DBNull.Value) 
						oAccountTransmission.TargetDP = oReader["TARGET_DEPOSITORY"].ToString();
					else
						oAccountTransmission.TargetDP = "";
						
					

					if (oReader["TO_CLIENT_ID"]!= System.DBNull.Value) 
						oAccountTransmission.ToClientId = oReader["TO_CLIENT_ID"].ToString();
					else
						oAccountTransmission.ToClientId = "";

					if (oReader["INST_TYPE"]!= System.DBNull.Value) 
						oAccountTransmission.InstType = oReader["INST_TYPE"].ToString();
					else
						oAccountTransmission.InstType = "";
									
					if (oReader["EXECUTION_DATE"]!= System.DBNull.Value) 
					{
						oAccountTransmission.ExecutionDate = System.DateTime.Parse(oReader["EXECUTION_DATE"].ToString());
					}
					else
					{
						oAccountTransmission.ExecutionDate = System.DateTime.MinValue;
					}

					if (oReader["BUSINESS_DATE"]!= System.DBNull.Value) 
					{
						oAccountTransmission.BusinessDate  = System.DateTime.Parse(oReader["BUSINESS_DATE"].ToString());
					}
					else
					{
						oAccountTransmission.BusinessDate  = System.DateTime.MinValue;
					}
					
					if (oReader["INST_REASON"]!= System.DBNull.Value) 
						oAccountTransmission.InstPurpose = oReader["INST_REASON"].ToString();
					else
						oAccountTransmission.InstPurpose= "";
					
					if (oReader["INST_CONSIDERATION"]!= System.DBNull.Value) 
						oAccountTransmission.InstConsideration = oReader["INST_CONSIDERATION"].ToString();
					else
						oAccountTransmission.InstConsideration= "";

					if (oReader["DEMISE_FLAG_HOLDER1"]!= System.DBNull.Value) 
						oAccountTransmission.DemiseFlagHolder1 = (char) oReader["DEMISE_FLAG_HOLDER1"];
					else
						oAccountTransmission.DemiseFlagHolder1 = ' ';

					if (oReader["DEMISE_FLAG_HOLDER2"]!= System.DBNull.Value) 
						oAccountTransmission.DemiseFlagHolder2 = (char) oReader["DEMISE_FLAG_HOLDER2"];
					else
						oAccountTransmission.DemiseFlagHolder2 = ' ';

					if (oReader["DEMISE_FLAG_HOLDER3"]!= System.DBNull.Value) 
						oAccountTransmission.DemiseFlagHolder3 = (char) oReader["DEMISE_FLAG_HOLDER3"];
					else
						oAccountTransmission.DemiseFlagHolder3 = ' ';

					if (oReader["LAST_MODIFIED_BY"]!= System.DBNull.Value) 
						oAccountTransmission.LastModifiedBy = oReader["LAST_MODIFIED_BY"].ToString();
					else
						oAccountTransmission.LastModifiedBy = "";

					if (oReader["LAST_MODIFIED_ON"]!= System.DBNull.Value) 
						oAccountTransmission.LastModifiedOn = (DateTime)oReader["LAST_MODIFIED_ON"];
					else
						oAccountTransmission.LastModifiedOn = System.DateTime.MinValue;
										
					if (oReader["ENTRY_BY"]!= System.DBNull.Value) 
						oAccountTransmission.EntryBy = oReader["ENTRY_BY"].ToString();
					else
						oAccountTransmission.EntryBy = "";
						
					if (oReader["AUTHORISED_BY"]!= System.DBNull.Value) 
						oAccountTransmission.AuthorisedBy = oReader["AUTHORISED_BY"].ToString();
					else
						oAccountTransmission.AuthorisedBy = "";
						
					if (oReader["AUTHORISED_BY2"]!= System.DBNull.Value) 
						oAccountTransmission.AuthorisedBy2 = oReader["AUTHORISED_BY2"].ToString();
					else
						oAccountTransmission.AuthorisedBy2= "";

					if (oReader["ENTRY_ON"]!= System.DBNull.Value) 
						oAccountTransmission.EntryOn = (DateTime)oReader["ENTRY_ON"];
					else
						oAccountTransmission.EntryOn = System.DateTime.MinValue;
						
					if (oReader["AUTHORISED_ON"]!= System.DBNull.Value) 
						oAccountTransmission.AuthorisedOn = (DateTime)oReader["AUTHORISED_ON"];
					else
						oAccountTransmission.AuthorisedOn = System.DateTime.MinValue;
				}
				oReader.Close(); 
				return true;				
			}
			catch (Exception ex)	
			{				
				this.mLastError = ex.Message ;
				return false;
			
			}
		}
		
		public System.Data.DataView  GetRequiredDocuments (string ActivityType )
		{
			return GetRequiredDocs(ActivityType);
		}

		public System.Data.DataView  GetRequiredDocs (string ActivityType)
		{
			System.Data.DataTable  tblDocs  = new System.Data.DataTable(); 			
			try
			{	
				string strCmd = "SELECT * FROM DOCUMENT_CHECKLIST_MASTER WHERE ACTIVITY_TYPE =  '"+ ActivityType +"'";
				
				System.Data.SqlClient.SqlDataAdapter oDataAdap = new System.Data.SqlClient.SqlDataAdapter(strCmd ,this.mNsdlConn );  
				oDataAdap.Fill(tblDocs);	
				System.Data.DataView documents  = new System.Data.DataView(tblDocs)  ; 						
				return(documents);			
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message ; 										
				return(null);
			}
		}
				
				
				
		public ArrayList DocsIntToArrayList(int tempDocRecievedCode)
		{
			this.mDocumentRecieved  =   this.DocumentsIntToArrayList(tempDocRecievedCode);
			return mDocumentRecieved;
		}
		
		private ArrayList DocumentsIntToArrayList(int docsRevieved)
		{
			SqlCommand oCommand = new SqlCommand ();
			ArrayList   SelectedDocuments  = new ArrayList(); 
			SqlDataReader oReader = null ;  
			string strAllDocuments = "";		
			int currentDocCode = 0 ;
			
			strAllDocuments  = "SELECT DOCUMENT_ID,DOCUMENT_DESCRIPTION FROM  DOCUMENT_CHECKLIST_MASTER WHERE ACTIVITY_TYPE = 'TRANSMISSION' ";
				
			oCommand.CommandText = strAllDocuments;
			oCommand.Connection = this.mNsdlConn ;
			oReader = oCommand.ExecuteReader() ;	
				
			while(oReader.Read()) 
			{
				currentDocCode = System.Int32.Parse( oReader["DOCUMENT_ID"].ToString()) ;
				if ((docsRevieved & currentDocCode) != 0 )/*CHECK IF DOC IS SELECTED ONE */       
				{
					SelectedDocuments.Add (currentDocCode.ToString() );		
				}
			}
			oReader.Close(); 
			return (SelectedDocuments);
		
		}
	}
}

