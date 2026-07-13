using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Collections.Specialized;
using System.Data;
using System.Data.SqlClient;
using eDPBOS.NSDL;
namespace eDPBOS.NSDL
{ 
	/// <summary>
	/// Summary description for SlipBookInventoryMngr.
	/// </summary>
	/// 

	public class SlipBookInvDetails
	{
		public string InstCode;
		public string FromSlipNo;
		public string ToSlipNo;
		public int NoOfBooks;
		public int BookSize;
		public int Status;
	}
	public class SlipNoFormatDetails
	{
		public int SeriesPartLen;
		public int TotalLen;
	}
	public class cSlipBookRequest
	{
		public int RequestNo;
		public string RequesterId;
		public string RequesterType;
		public string InstCode;
		public int NoOfBooks;
		public int BookSize;
		public DateTime ReceivedOn;
		public string EntryBy;
		public DateTime EntryOn;
		public string LastModifiedBy;
		public DateTime LastModifiedOn;
	}
	public class SlipBookInventoryMngr : System.ComponentModel.Component
	{
		/// <summary>
		/// Required designer variable.
		/// </summary>
		///
		#region Constants
		public const int SLIP_BOOK_CREATED = 1;
		public const int SLIP_BOOK_RELEASED = 2;

		#endregion 

		#region Private/Protected Members		
		private System.Data.SqlClient.SqlConnection mConnNsdl;		
		private System.Data.SqlClient.SqlConnection mConn;		
		private System.ComponentModel.Container components = null;
		private string mLastError;
		#endregion
		#region Properties
		public  System.Data.SqlClient.SqlConnection DataConnection
		{
			get {return(this.mConn );}
			set {mConn = value ;}
		}
		public  System.Data.SqlClient.SqlConnection DataConnectionNsdl
		{
			get {return(this.mConnNsdl );}
			set {mConnNsdl = value ;}
		}
		#endregion
		
		
		#region Constructors
		public SlipBookInventoryMngr(System.ComponentModel.IContainer container)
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

		public SlipBookInventoryMngr()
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
		#region Public Methods
		public bool Initialize()
		{
			return(true );
		}
		public string getLastError()	
		{
			return(this.mLastError ); 

		}

		public void clearError()
		{
			this.mLastError  = "";		
		}

		/// <summary>
		/// this function gives details of instructionwise reorder and safety levels for the entered instructions
		/// for capturing details it uses stored procedure [getSlipBookLevelsByLocations]
		/// 
		/// <flow>
		/// init connection
		/// create & init command using SP [getSlipBookLevelsByLocations] as commantext
		/// retrive details in datatable using DataAdapter
		/// oDataAdap.Fill(ReorderSafetyTbl);	
		/// System.Data.DataView DVReorderSefetyLevels = new System.Data.DataView(ReorderSafetyTbl)  ; 						
		/// return(DVReorderSefetyLevels);			
		/// </flow>
		/// </summary>
		/// <param name="LocationId">Location id for which details need to retrieved</param>
		/// <returns>DataView</returns>
		public System.Data.DataView getReorderSafetyLevels(string LocationId)
		{
			//string sConnect="Data Source=winsoft2003;Initial Catalog=eDPBOS_NSDL;user id=sa;password=;";     
			SqlConnection oConnection = this.mConnNsdl;
			System.Data.DataTable  ReorderSafetyTbl  = new System.Data.DataTable (); 			
			
			try
			{	
				SqlCommand sqlcom = new SqlCommand("getSlipBookLevelsByLocations",oConnection);
				sqlcom.CommandType = CommandType.StoredProcedure;
				sqlcom.Parameters.Add(new SqlParameter("@Location_id",SqlDbType.VarChar,50));
				sqlcom.Parameters["@Location_id"].Value = LocationId ;
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(sqlcom);  							
				oDataAdap.Fill(ReorderSafetyTbl);	
				System.Data.DataView DVReorderSefetyLevels = new System.Data.DataView(ReorderSafetyTbl)  ; 						
				return(DVReorderSefetyLevels);			
			}
			catch (Exception ex)
			{
				this.mLastError = ex.Message; 										
				return(null);
			}
		}
	
		public System.Data.DataView getSlipNoFormats(string InstCode)
		{
			//string sConnect="Data Source=winsoft2003;Initial Catalog=eDPBOS_NSDL;user id=sa;password=;";     
			SqlConnection oConnection = this.mConnNsdl; //new SqlConnection(sConnect)
			System.Data.DataTable  SlipNoFormatTbl  = new System.Data.DataTable (); 			
			
			try
			{
					
				string QueryString = 
					" select A.*,INST_CODE_MST.[DESCRIPTION] 'INST_DESC', B.COUNT1 "
					+" from slip_no_format A "
					+" left join "
					+" (select SLIP_NO_FORMAT_ID,count(*) COUNT1 "
					+" from slip_book_inventory group by SLIP_NO_FORMAT_ID) B "
					+" on A.SLIP_NO_FORMAT_ID = B.SLIP_NO_FORMAT_ID "
					+" join INST_CODE_MST "
					+" on INST_CODE_MST.INST_CODE = A.INST_CODE "
					+" where A.Inst_code like'" +InstCode+"%'";
				System.Data.SqlClient.SqlDataAdapter oDataAdap =

					new System.Data.SqlClient.SqlDataAdapter(QueryString,oConnection );  							
				oDataAdap.Fill(SlipNoFormatTbl);	
				System.Data.DataView DVSlipNoFormat = new System.Data.DataView(SlipNoFormatTbl)  ; 						
				return(DVSlipNoFormat);			
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}

		/// <summary>
/// not in use
/// </summary>
/// <param name="InstCode"></param>
/// <param name="Currentpage"></param>
/// <param name="PageSize"></param>
/// <param name="TotalRecs"></param>
/// <returns></returns>
		public System.Data.DataView getSlipNoFormats(string InstCode,int Currentpage,int PageSize,ref int TotalRecs )
		{
			try
			{
				SqlConnection oConnection = this.mConnNsdl; //new SqlConnection(sConnect)
				System.Data.DataTable  SlipNoFormatTbl  = new System.Data.DataTable (); 			
				SqlCommand sqlcom = new SqlCommand("SearchSlipNoFormatDetailsByPage",oConnection);
				sqlcom.CommandType= CommandType.StoredProcedure;
				
				sqlcom.Parameters.Add("@INST_CODE",SqlDbType.VarChar,12);
				sqlcom.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				sqlcom.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				sqlcom.Parameters.Add(outParameter);


				sqlcom.Parameters["@INST_CODE"].Value = InstCode;
				sqlcom.Parameters["@CurrentPage"].Value = Currentpage;
				sqlcom.Parameters["@PageSize"].Value = PageSize;

				System.Data.SqlClient.SqlDataAdapter oDataAdap =

					new System.Data.SqlClient.SqlDataAdapter(sqlcom);  							
				oDataAdap.Fill(SlipNoFormatTbl);	
				System.Data.DataView DVSlipNoFormat = new System.Data.DataView(SlipNoFormatTbl)  ; 						
				

				TotalRecs = System.Int32.Parse(sqlcom.Parameters["@TotalRecs"].Value.ToString());
				
				return(DVSlipNoFormat);			
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}
		/// <summary>
		/// not in use
		/// </summary>
		/// <param name="FormatId"></param>
		/// <returns></returns>
		public eDPBOS.NSDL.SlipNoFormatDetails  getSlipNoFormatDetails(int FormatId)
		{
			//string sConnect="Data Source=winsoft2003;Initial Catalog=eDPBOS_NSDL;user id=sa;password=;";     
			SqlConnection oConnection = this.mConnNsdl; //new SqlConnection(sConnect)
			System.Data.DataTable  SlipNoFormatTbl  = new System.Data.DataTable (); 			
			try
			{
				string QueryString = "SELECT SERIES_PART_LEN,TOTAL_LEN from SLIP_NO_FORMAT where SLIP_NO_FORMAT_ID ="+FormatId;
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(QueryString,oConnection );  							
				oDataAdap.Fill(SlipNoFormatTbl);	
				eDPBOS.NSDL.SlipNoFormatDetails oSlipNoFormatDetails = new SlipNoFormatDetails();
				oSlipNoFormatDetails.SeriesPartLen=System.Int32.Parse(SlipNoFormatTbl.Rows[0]["SERIES_PART_LEN"].ToString());
				oSlipNoFormatDetails.TotalLen =System.Int32.Parse(SlipNoFormatTbl.Rows[0]["TOTAL_LEN"].ToString());
				return(oSlipNoFormatDetails);			
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}
		
		/// <summary>
		/// not in use
		/// </summary>
		/// <param name="InventoryId"></param>
		/// <returns></returns>
		public eDPBOS.NSDL.SlipBookInvDetails  getSlipBookInvDetails(int InventoryId)
		{
			SqlConnection oConnection = this.mConnNsdl; 
			System.Data.DataTable  SlipBookInvTbl  = new System.Data.DataTable (); 			
			try
			{
				string QueryString = "SELECT INST_CODE,FROM_SLIP_NO,TO_SLIP_NO,NO_OF_BOOKS,BOOK_SIZE,STATUS from SLIP_BOOK_INVENTORY where INVENTORY_ID ="+InventoryId;
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(QueryString,oConnection );  							
				oDataAdap.Fill(SlipBookInvTbl);	
				eDPBOS.NSDL.SlipBookInvDetails oSlipBookInvDetails = new SlipBookInvDetails();
				oSlipBookInvDetails.InstCode=SlipBookInvTbl.Rows[0]["INST_CODE"].ToString();
				oSlipBookInvDetails.FromSlipNo  =SlipBookInvTbl.Rows[0]["FROM_SLIP_NO"].ToString();
				oSlipBookInvDetails.ToSlipNo =SlipBookInvTbl.Rows[0]["TO_SLIP_NO"].ToString();
				oSlipBookInvDetails.NoOfBooks  =System.Int32.Parse(SlipBookInvTbl.Rows[0]["NO_OF_BOOKS"].ToString());
				oSlipBookInvDetails.BookSize  =System.Int32.Parse(SlipBookInvTbl.Rows[0]["BOOK_SIZE"].ToString());
				oSlipBookInvDetails.Status  =System.Int32.Parse(SlipBookInvTbl.Rows[0]["STATUS"].ToString());
				return(oSlipBookInvDetails);			
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}

		/// <summary>
		/// This function is used for retrieving details about slip inventory created,released
		/// </summary>
		/// <param name="InstCode">Instruction code</param>
		/// <param name="SlipSeriesPart">slip series</param>
		/// <param name="FromSlipNo">From Slip No</param>
		/// <param name="ToSlipNo">To Slip No</param>
		/// <param name="FromDate">From Date</param>
		/// <param name="ToDate">To Date</param>
		/// <param name="SearchMode">Search Mode pending for release or released</param>
		/// <param name="CurrentPage">page no for page wise display</param>
		/// <param name="PageSize">total no of record per page</param>
		/// <param name="totalRecords">ref param, no of records</param>
		/// <returns>DataSet or null if failed</returns>
		public System.Data.DataSet getBookInventoryDetails(string InstCode,
			string SlipSeriesPart,string FromSlipNo,
			string ToSlipNo,DateTime FromDate,DateTime ToDate,
			string SearchMode,int CurrentPage,int PageSize,ref int totalRecords)
		{
			try
			{
				SlipSeriesPart = SlipSeriesPart.Replace("*","%");
				SlipSeriesPart = SlipSeriesPart.Replace("?","_");

				DataSet DSBookInventoryDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmdGetInventoryDetails = new SqlCommand("getBookInventoryDetailsByPage",nwconnect);
				oCmdGetInventoryDetails.CommandType =CommandType.StoredProcedure;
				oCmdGetInventoryDetails = Util.SetTimeOut(oCmdGetInventoryDetails);  
				oCmdGetInventoryDetails.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,8));
				oCmdGetInventoryDetails.Parameters.Add(new SqlParameter("@SeriesPart",SqlDbType.VarChar,8));
				oCmdGetInventoryDetails.Parameters.Add(new SqlParameter("@FromSlipNo",SqlDbType.Decimal));
				oCmdGetInventoryDetails.Parameters.Add(new SqlParameter("@ToSlipNo",SqlDbType.Decimal));
				oCmdGetInventoryDetails.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.DateTime));
				oCmdGetInventoryDetails.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.DateTime));
				oCmdGetInventoryDetails.Parameters.Add(new SqlParameter("@SearchMode",SqlDbType.VarChar,8));
				oCmdGetInventoryDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdGetInventoryDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdGetInventoryDetails.Parameters.Add(outParameter);

				oCmdGetInventoryDetails.Parameters["@InstCode"].Value = InstCode;
				oCmdGetInventoryDetails.Parameters["@SeriesPart"].Value =SlipSeriesPart;
				if(FromSlipNo.Length != 0)
					oCmdGetInventoryDetails.Parameters["@FromSlipNo"].Value =System.Decimal.Parse(FromSlipNo);			
				else
					oCmdGetInventoryDetails.Parameters["@FromSlipNo"].Value = DBNull.Value;			
				if(ToSlipNo.Length != 0)
					oCmdGetInventoryDetails.Parameters["@ToSlipNo"].Value =System.Decimal.Parse(ToSlipNo);			
				else
					oCmdGetInventoryDetails.Parameters["@ToSlipNo"].Value = DBNull.Value;			
				
				if(FromDate == DateTime.MinValue)
					oCmdGetInventoryDetails.Parameters["@FromDate"].Value = System.DBNull.Value ; 
				else oCmdGetInventoryDetails.Parameters["@FromDate"].Value =FromDate;			
				if(ToDate == DateTime.MaxValue)
					oCmdGetInventoryDetails.Parameters["@ToDate"].Value =System.DBNull.Value ;			
				else oCmdGetInventoryDetails.Parameters["@ToDate"].Value =ToDate;			
				
				oCmdGetInventoryDetails.Parameters["@SearchMode"].Value = SearchMode;
				oCmdGetInventoryDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdGetInventoryDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGetInventoryDetails);			
				oDbAdptr.Fill(DSBookInventoryDetails,"SLIP_BOOK_INVENTORY");
				totalRecords = System.Int32.Parse(oCmdGetInventoryDetails.Parameters["@TotalRecs"].Value.ToString());
				return DSBookInventoryDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		
		/// <summary>
	/// returns pagewise datails of slipbooks transferd from one location to another
	/// </summary>
	/// <flow>
	/// replace wildcards * and ? with % and _ from function params
	/// set Database connection 
	/// create and init DataSet object
	/// create and init command object with SP [getSlipBookTransferDetails] as commandtext
	/// set command parameters 
	/// SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
	/// oDbAdptr.Fill(DS,"TableName")
	/// TotalRecs = total records selected 
	/// return DS
	/// </flow>
	/// <param name="LocationId">Location for which details needs to be displayed </param>
	/// <param name="UserId">User id who transfered the books (search filter)</param>
	/// <param name="CurrentPage">page no for page wise display </param>
	/// <param name="PageSize"> total records pers page</param>
	/// <param name="TotalRecs">total records (ref param)</param>
	/// <returns>DataSet or null if failed</returns>
		public System.Data.DataSet getSlipBookTransferDetails(string LocationId,string UserId,int CurrentPage,int PageSize,ref int TotalRecs)
		{
			try
			{
				DataSet DSSlipBookTransferDetails = new DataSet();

				if(LocationId.Length == 0)
					LocationId = "%";
				if(UserId.Length == 0)
					UserId = "%";

				LocationId = LocationId.Replace("*","%");
				LocationId = LocationId.Replace("?","_");

				UserId = UserId.Replace("*","%");
				UserId = UserId.Replace("?","_");

				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmdSlipBookTransferDetails = new SqlCommand("getSlipBookTransferDetails",nwconnect);
				oCmdSlipBookTransferDetails.CommandType =CommandType.StoredProcedure;
				oCmdSlipBookTransferDetails = Util.SetTimeOut(oCmdSlipBookTransferDetails);  
				oCmdSlipBookTransferDetails.Parameters.Add(new SqlParameter("@LocationId",SqlDbType.VarChar,50));
				oCmdSlipBookTransferDetails.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
				oCmdSlipBookTransferDetails.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdSlipBookTransferDetails.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdSlipBookTransferDetails.Parameters.Add(outParameter);

				oCmdSlipBookTransferDetails.Parameters["@LocationId"].Value = LocationId;
				oCmdSlipBookTransferDetails.Parameters["@UserId"].Value =UserId;	
				oCmdSlipBookTransferDetails.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdSlipBookTransferDetails.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdSlipBookTransferDetails);			
				oDbAdptr.Fill(DSSlipBookTransferDetails,"SLIP_BOOK_TRANSFERS");
				TotalRecs = System.Int32.Parse(oCmdSlipBookTransferDetails.Parameters["@TotalRecs"].Value.ToString());
				return DSSlipBookTransferDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		/// <summary>
/// not used
/// </summary>
/// <param name="InstCode"></param>
/// <param name="CurrentPage"></param>
/// <param name="PageSize"></param>
/// <returns></returns>
		public System.Data.DataSet getInwardSlipDetails(string InstCode,int CurrentPage,int PageSize)
		{
			try
			{
				DataSet DSSlopBookRequests = new DataSet();
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmdSlipBookRequestss = new SqlCommand("getInwardSlipsByPage",nwconnect);
				oCmdSlipBookRequestss.CommandType =CommandType.StoredProcedure;
				oCmdSlipBookRequestss = Util.SetTimeOut(oCmdSlipBookRequestss);  
				oCmdSlipBookRequestss.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,8));
				oCmdSlipBookRequestss.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdSlipBookRequestss.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdSlipBookRequestss.Parameters.Add(outParameter);

				oCmdSlipBookRequestss.Parameters["@InstCode"].Value = InstCode;
				oCmdSlipBookRequestss.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdSlipBookRequestss.Parameters["@PageSize"].Value = PageSize;
			
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdSlipBookRequestss);			
				oDbAdptr.Fill(DSSlopBookRequests,"INWARD_SLIPS");
				return DSSlopBookRequests;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		
		/// <summary>
	/// returns details pagewise about slip books issued,released to location and also calculates the 
	/// books available for issue with help of missing record using SP [getInventoryLocationDetails]
	/// displays invnetory details from LOCATION_SLIP_BOOKS with help of inventory id and slip No passed
	/// </summary>
	/// <flow>
	/// set Database connection object
	/// Create and Init DataSet object
	/// create and init Command object using SP getInventoryLocationDetails as commandtext
	/// set command parameters
	/// set SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
	/// oDbAdptr.Fill(DS,"INVENTORY_LOCATIONS");
	/// TotalRecs = total record out param from sp
	///	return DS;
	/// </flow>
	/// <param name="InventoryId"></param>
	/// <param name="SlipNo"></param>
	/// <param name="CurrentPage"></param>
	/// <param name="PageSize"></param>
	/// <param name="TotalRecs"></param>
	/// <returns></returns>
		public System.Data.DataSet getInventoryLocationDetails(int InventoryId,string SlipNo,int CurrentPage,int PageSize,ref int TotalRecs)
		{
			try
			{
				DataSet DSInventoryLocationDetails = new DataSet();
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmdGetInventoryLocations = new SqlCommand("getInventoryLocationDetails",nwconnect);
				oCmdGetInventoryLocations.CommandType =CommandType.StoredProcedure;
				oCmdGetInventoryLocations = Util.SetTimeOut(oCmdGetInventoryLocations);  
				oCmdGetInventoryLocations.Parameters.Add(new SqlParameter("@inventory_id",SqlDbType.Int));
				oCmdGetInventoryLocations.Parameters.Add(new SqlParameter("@SlipNo",SqlDbType.Decimal));
				oCmdGetInventoryLocations.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdGetInventoryLocations.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
			
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdGetInventoryLocations.Parameters.Add(outParameter);
				
				oCmdGetInventoryLocations.Parameters["@inventory_id"].Value = InventoryId;
				oCmdGetInventoryLocations.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdGetInventoryLocations.Parameters["@PageSize"].Value = PageSize;
				
				if(SlipNo.Length != 0)
					oCmdGetInventoryLocations.Parameters["@SlipNo"].Value = Decimal.Parse(SlipNo);					
				else
					oCmdGetInventoryLocations.Parameters["@SlipNo"].Value = System.DBNull.Value;					

				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGetInventoryLocations);			
				oDbAdptr.Fill(DSInventoryLocationDetails,"INVENTORY_LOCATIONS");
				TotalRecs = (int) oCmdGetInventoryLocations.Parameters["@TotalRecs"].Value;
				return DSInventoryLocationDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}
		/// <summary>
/// not used
/// </summary>
/// <param name="InstCode"></param>
/// <returns></returns>
		public System.Data.DataSet getDSSlipNoFormats(string InstCode)
		{
			
			SqlConnection oConnection = this.mConnNsdl; 
			System.Data.DataSet DSSlipNoFormat = new System.Data.DataSet()  ; 						
			try
			{
				string QueryString = "SELECT *,TOTAL_LEN-SERIES_PART_LEN 'NUMBER_LEN' FROM SLIP_NO_FORMAT where Inst_code like'" +InstCode+"%'";
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(QueryString,oConnection );  							
				oDataAdap.Fill(DSSlipNoFormat,"slip_no_format");	
				
				return(DSSlipNoFormat);			
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}
		
		/// <summary>
		/// returns details about slipbooks issued to location with status of inventory
		/// </summary>
		/// <flow>
		/// replace wild card * and ? with % and _
		/// try{
		/// set Database connection 
		/// create and init DataSet object
		/// create and init command object with SP [getLocationSlipBooks] as CommandText
		/// SqlDataAdapter oDataAdap = new System.Data.SqlClient.SqlDataAdapter(oCmdLocationSlipBooks);  							
		/// oDataAdap.Fill(DSLocationSlipBooks,"LOCATIONS_SLIP_BOOKS");	
		/// TotalRecs = (int) oCmdLocationSlipBooks.Parameters["@TotalRecs"].Value;
		/// set mLastError 
		/// return DS
		/// catch { handle exception )
		/// </flow>
		/// <param name="InstCode">Instruction Code</param>
		/// <param name="SeriesPart">Slip Series</param>
		/// <param name="FromSlipNo">From Slip No</param>
		/// <param name="ToSlipNo">To Slip No</param>
		/// <param name="LocationId">Location Id</param>
		/// <param name="IssuedBy">User who issued books to location</param>
		/// <param name="FromDate">Date of Issue From</param>
		/// <param name="ToDate">Date of Issue From</param>
		/// <param name="SearchMode">mode pending or release</param>
		/// <param name="CurrentPage">page no for pagewise display</param>
		/// <param name="PageSize">total record per page</param>
		/// <param name="TotalRecs">total records (ref param)</param>
		/// <returns>DataSet</returns>
		public System.Data.DataSet getLocationSlipBooks(
			string InstCode , string SeriesPart , string FromSlipNo ,
			string ToSlipNo , string LocationId , string IssuedBy ,
			string FromDate  , string ToDate , string SearchMode ,
			int  CurrentPage, int PageSize,	ref int TotalRecs)
		{
			SqlConnection oConnection = this.mConnNsdl; 
			System.Data.DataSet DSLocationSlipBooks = new System.Data.DataSet()  ; 						
			try
			{
				
				SeriesPart = SeriesPart.Replace("*","%");
				SeriesPart = SeriesPart.Replace("?","_");

				IssuedBy = IssuedBy.Replace("*","%");
				IssuedBy = IssuedBy.Replace("?","_");

				LocationId = LocationId.Replace("*","%");
				LocationId = LocationId.Replace("?","_");

				SqlCommand oCmdLocationSlipBooks = new SqlCommand("getLocationSlipBooks",oConnection);
				oCmdLocationSlipBooks.CommandType = CommandType.StoredProcedure;
				oCmdLocationSlipBooks = Util.SetTimeOut(oCmdLocationSlipBooks);  
				oCmdLocationSlipBooks.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,20));
				oCmdLocationSlipBooks.Parameters.Add(new SqlParameter("@SeriesPart",SqlDbType.VarChar,8)); 
				oCmdLocationSlipBooks.Parameters.Add(new SqlParameter("@FromSlipNo",SqlDbType.Decimal));
				oCmdLocationSlipBooks.Parameters.Add(new SqlParameter("@ToSlipNo",SqlDbType.Decimal)); 
				oCmdLocationSlipBooks.Parameters.Add(new SqlParameter("@LocationId",SqlDbType.VarChar,50));
				oCmdLocationSlipBooks.Parameters.Add(new SqlParameter("@IssuedBy",SqlDbType.VarChar,8)); 
				oCmdLocationSlipBooks.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.DateTime));
				oCmdLocationSlipBooks.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.DateTime));
				oCmdLocationSlipBooks.Parameters.Add(new SqlParameter("@SearchMode",SqlDbType.VarChar,10));
				oCmdLocationSlipBooks.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdLocationSlipBooks.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdLocationSlipBooks.Parameters.Add(outParameter);

				if(InstCode.Length != 0) 
					oCmdLocationSlipBooks.Parameters["@InstCode"].Value = InstCode.ToString();
				else
					oCmdLocationSlipBooks.Parameters["@InstCode"].Value = System.DBNull.Value;
				
				if(SeriesPart.Length !=0)
					oCmdLocationSlipBooks.Parameters["@SeriesPart"].Value = SeriesPart;
				else
					oCmdLocationSlipBooks.Parameters["@SeriesPart"].Value = System.DBNull.Value ;

				
				if(FromSlipNo.Length != 0) 
					oCmdLocationSlipBooks.Parameters["@FromSlipNo"].Value = Decimal.Parse(FromSlipNo.ToString());
				else
					oCmdLocationSlipBooks.Parameters["@FromSlipNo"].Value = System.DBNull.Value;

				if(ToSlipNo.Length != 0) 
					oCmdLocationSlipBooks.Parameters["@ToSlipNo"].Value = Decimal.Parse(ToSlipNo.ToString());
				else
					oCmdLocationSlipBooks.Parameters["@ToSlipNo"].Value = System.DBNull.Value;
	

				if(LocationId.Length != 0)
					oCmdLocationSlipBooks.Parameters["@LocationId"].Value = LocationId.ToString();
				else
					oCmdLocationSlipBooks.Parameters["@LocationId"].Value = System.DBNull.Value;
							
				if(IssuedBy.Length != 0)
					oCmdLocationSlipBooks.Parameters["@IssuedBy"].Value = IssuedBy.ToString();
				else
					oCmdLocationSlipBooks.Parameters["@IssuedBy"].Value = System.DBNull.Value;
							
				if((FromDate.Length != 0) && (ToDate.Length != 0)&&(ToDate.ToString() != "dd/mm/yyyy"))		
				{
					System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );  					 
					DateTime dtFromDate = System.DateTime.Parse(FromDate.ToString(),format);
					DateTime dtToDate = System.DateTime.Parse(ToDate.ToString(),format);

					oCmdLocationSlipBooks.Parameters["@FromDate"].Value = dtFromDate;
					oCmdLocationSlipBooks.Parameters["@ToDate"].Value = dtToDate;
				}
				else
				{
					oCmdLocationSlipBooks.Parameters["@FromDate"].Value = System.DBNull.Value;
					oCmdLocationSlipBooks.Parameters["@ToDate"].Value =  System.DBNull.Value;
				}	
			//if(SearchMode=="Pending")
				oCmdLocationSlipBooks.Parameters["@SearchMode"].Value = SearchMode;
			//else
			//	oCmdLocationSlipBooks.Parameters["@SearchMode"].Value = "All";

				oCmdLocationSlipBooks.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdLocationSlipBooks.Parameters["@PageSize"].Value = PageSize;
		
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
						new System.Data.SqlClient.SqlDataAdapter(oCmdLocationSlipBooks);  							
				oDataAdap.Fill(DSLocationSlipBooks,"LOCATIONS_SLIP_BOOKS");	
			TotalRecs = (int) oCmdLocationSlipBooks.Parameters["@TotalRecs"].Value;
			if (DSLocationSlipBooks == null) 
				this.mLastError = "Error No result";
					
				return(DSLocationSlipBooks);			
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}
		/// <summary>
/// returns details of slip books issued to client along with lost slip marked
/// </summary>
/// <flow>
/// replace wild card * and ? with % and _
/// try{
/// set Database connection 
/// create and init DataSet object
/// create and init command object with SP [getClientSlipBooksDetails] as CommandText
/// set command parameters
/// SqlDataAdapter oDataAdap = new System.Data.SqlClient.SqlDataAdapter(oCmdLocationSlipBooks);  							
/// oDataAdap.Fill(DS,"CLIENT_SLIP_BOOKS");	
/// TotalRecs = (int) oCmdLocationSlipBooks.Parameters["@TotalRecs"].Value;
/// set mLastError 
/// return DS
/// catch { handle exception )
/// </flow>
/// <param name="InstCode">Instruction code</param>
/// <param name="SeriesPart">Slip Series</param>
/// <param name="FromSlipNo">From Slip No</param>
/// <param name="ToSlipNo">To Slip No</param>
/// <param name="LocationId">Location Id for which book is issued</param>
/// <param name="ClientId">Client Id for which book is issued</param>
/// <param name="UserId">User who issued book to client</param>
/// <param name="FromDate">Issue data from</param>
/// <param name="ToDate">Issue data To</param>
/// <param name="SearchMode">mode pending or Released or All</param>
/// <param name="CurrentPage">page no for page wise display</param>
/// <param name="PageSize">total records per page</param>
/// <param name="TotalRecs">total records</param>
/// <returns>DataSet</returns>
		public System.Data.DataSet getClientSlipBookDetailsForView(string InstCode,
			string SeriesPart , string FromSlipNo ,
			string ToSlipNo , string LocationId,string BranchCode, string ClientId,string UserId ,string FromDate, string ToDate,int DpmExportStatus,string SearchMode,int CurrentPage,int PageSize,ref int TotalRecs)
		{	
			DateTime dtToDate ;
			DateTime dtFromDate;
			SqlConnection oConnection = this.mConnNsdl; 
			System.Data.DataSet DSClientSlipBooks = new System.Data.DataSet()  ; 						
			try
			{
			
				SeriesPart = SeriesPart.Replace("*","%");
				SeriesPart = SeriesPart.Replace("?","_");

				UserId = UserId.Replace("*","%");
				UserId = UserId.Replace("?","_");

				LocationId = LocationId.Replace("*","%");
				LocationId = LocationId.Replace("?","_");
 
				ClientId = ClientId.Replace("*","%");
				ClientId = ClientId.Replace("?","_");


				SqlCommand oCmdClientSlipBooks = new SqlCommand("getClientSlipBooksDetails",oConnection);
				oCmdClientSlipBooks.CommandType = CommandType.StoredProcedure;
				oCmdClientSlipBooks = Util.SetTimeOut(oCmdClientSlipBooks);  

				oCmdClientSlipBooks.Parameters.Add("@InstCode",SqlDbType.VarChar,8);
		
				oCmdClientSlipBooks.Parameters.Add(new SqlParameter("@SeriesPart",SqlDbType.VarChar,8)); 
				oCmdClientSlipBooks.Parameters.Add(new SqlParameter("@FromSlipNo",SqlDbType.Decimal));
				oCmdClientSlipBooks.Parameters.Add(new SqlParameter("@ToSlipNo",SqlDbType.Decimal)); 
				
				oCmdClientSlipBooks.Parameters.Add("@LocationId",SqlDbType.VarChar,50);
				oCmdClientSlipBooks.Parameters.Add("@BranchCode",SqlDbType.VarChar,6);
				
				oCmdClientSlipBooks.Parameters.Add("@ClientId",SqlDbType.VarChar,20); 
				oCmdClientSlipBooks.Parameters.Add("@FromDate",SqlDbType.DateTime);
				oCmdClientSlipBooks.Parameters.Add("@ToDate",SqlDbType.DateTime);
				oCmdClientSlipBooks.Parameters.Add("@DpmExportStatus",SqlDbType.Int);
				oCmdClientSlipBooks.Parameters.Add("@UserId",SqlDbType.VarChar,8);
				oCmdClientSlipBooks.Parameters.Add("@SearchMode",SqlDbType.VarChar,10);

				oCmdClientSlipBooks.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdClientSlipBooks.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdClientSlipBooks.Parameters.Add(outParameter);


				if(InstCode.Length != 0) 
					oCmdClientSlipBooks.Parameters["@InstCode"].Value = InstCode.ToString();
				else
					oCmdClientSlipBooks.Parameters["@InstCode"].Value = System.DBNull.Value;
				
				if(SeriesPart.Length != 0) 
					oCmdClientSlipBooks.Parameters["@SeriesPart"].Value = SeriesPart.ToString();
				else
					oCmdClientSlipBooks.Parameters["@SeriesPart"].Value = System.DBNull.Value;


				if(FromSlipNo.Length != 0) 
					oCmdClientSlipBooks.Parameters["@FromSlipNo"].Value = Decimal.Parse(FromSlipNo.ToString());
				else
					oCmdClientSlipBooks.Parameters["@FromSlipNo"].Value = System.DBNull.Value;

				if(ToSlipNo.Length != 0) 
					oCmdClientSlipBooks.Parameters["@ToSlipNo"].Value = Decimal.Parse(ToSlipNo.ToString());
				else
					oCmdClientSlipBooks.Parameters["@ToSlipNo"].Value = System.DBNull.Value;
	

				
				
				if(LocationId.Length != 0)
					oCmdClientSlipBooks.Parameters["@LocationId"].Value = LocationId.ToString();
				else
					oCmdClientSlipBooks.Parameters["@LocationId"].Value = System.DBNull.Value;
				
				if(BranchCode.Length != 0)
					oCmdClientSlipBooks.Parameters["@BranchCode"].Value = BranchCode.ToString();
				else
					oCmdClientSlipBooks.Parameters["@BranchCode"].Value = System.DBNull.Value;
	

				if(ClientId.Length != 0)
					oCmdClientSlipBooks.Parameters["@ClientId"].Value = ClientId.ToString();
				else
					oCmdClientSlipBooks.Parameters["@ClientId"].Value = System.DBNull.Value;
		
				if(UserId.Length != 0)
					oCmdClientSlipBooks.Parameters["@UserId"].Value = UserId.ToString();
				else
					oCmdClientSlipBooks.Parameters["@UserId"].Value = System.DBNull.Value;
		

				if((FromDate.Length != 0) && (ToDate.Length != 0)&& (ToDate != "dd/mm/yyyy"))
				{
					System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );  					 
					dtFromDate = System.DateTime.Parse(FromDate.ToString(),format);
					dtToDate = System.DateTime.Parse(ToDate.ToString(),format);

					oCmdClientSlipBooks.Parameters["@FromDate"].Value = dtFromDate;
					oCmdClientSlipBooks.Parameters["@ToDate"].Value = dtToDate;
				}
				else
				{
					oCmdClientSlipBooks.Parameters["@FromDate"].Value = System.DBNull.Value;
					oCmdClientSlipBooks.Parameters["@ToDate"].Value =  System.DBNull.Value;
				}
				if(DpmExportStatus !=0) 
					oCmdClientSlipBooks.Parameters["@DpmExportStatus"].Value = DpmExportStatus.ToString();
				else
					oCmdClientSlipBooks.Parameters["@DpmExportStatus"].Value = System.DBNull.Value;
				if(SearchMode=="Pending")
					oCmdClientSlipBooks.Parameters["@SearchMode"].Value = SearchMode;
				else
					oCmdClientSlipBooks.Parameters["@SearchMode"].Value = "All";

				oCmdClientSlipBooks.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdClientSlipBooks.Parameters["@PageSize"].Value = PageSize;
	
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(oCmdClientSlipBooks);  							
				oDataAdap.Fill(DSClientSlipBooks,"CLIENT_SLIP_BOOKS");	

				TotalRecs = (int) oCmdClientSlipBooks.Parameters["@TotalRecs"].Value;
				if (DSClientSlipBooks == null) 
					this.mLastError = "Eroor NO result";
				return(DSClientSlipBooks);			
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message  ; 										
				return(null);
			}
		}

		public System.Data.DataSet getClientSlipBooks(string InstCode,
			string SeriesPart , string FromSlipNo ,
			string ToSlipNo , string LocationId,string ClientId,string UserId ,string FromDate, 
			string ToDate,string SearchMode,int CurrentPage,int PageSize,string FromIssue_ID,string ToIssue_ID,
			ref int TotalRecs)
		{	
			DateTime dtToDate ;
			DateTime dtFromDate;
			SqlConnection oConnection = this.mConnNsdl; 
			System.Data.DataSet DSClientSlipBooks = new System.Data.DataSet()  ; 						
			try
			{
			
				SeriesPart = SeriesPart.Replace("*","%");
				SeriesPart = SeriesPart.Replace("?","_");

				UserId = UserId.Replace("*","%");
				UserId = UserId.Replace("?","_");

				LocationId = LocationId.Replace("*","%");
				LocationId = LocationId.Replace("?","_");
 
				ClientId = ClientId.Replace("*","%");
				ClientId = ClientId.Replace("?","_");


				SqlCommand oCmdClientSlipBooksAutho = new SqlCommand("getClientSlipBooksAuth",oConnection);
				oCmdClientSlipBooksAutho.CommandType = CommandType.StoredProcedure;
				oCmdClientSlipBooksAutho = Util.SetTimeOut(oCmdClientSlipBooksAutho);  

				oCmdClientSlipBooksAutho.Parameters.Add("@InstCode",SqlDbType.VarChar,8);
		
				oCmdClientSlipBooksAutho.Parameters.Add(new SqlParameter("@SeriesPart",SqlDbType.VarChar,8)); 
				oCmdClientSlipBooksAutho.Parameters.Add(new SqlParameter("@FromSlipNo",SqlDbType.Decimal));
				oCmdClientSlipBooksAutho.Parameters.Add(new SqlParameter("@ToSlipNo",SqlDbType.Decimal)); 
				
				oCmdClientSlipBooksAutho.Parameters.Add("@LocationId",SqlDbType.VarChar,50);
				oCmdClientSlipBooksAutho.Parameters.Add("@ClientId",SqlDbType.VarChar,20); 
				oCmdClientSlipBooksAutho.Parameters.Add("@FromDate",SqlDbType.DateTime);
				oCmdClientSlipBooksAutho.Parameters.Add("@ToDate",SqlDbType.DateTime);
				oCmdClientSlipBooksAutho.Parameters.Add("@UserId",SqlDbType.VarChar,8);
				oCmdClientSlipBooksAutho.Parameters.Add("@SearchMode",SqlDbType.VarChar,10);

				oCmdClientSlipBooksAutho.Parameters.Add(new SqlParameter("@From_ISSUE_ID",SqlDbType.Int));
				oCmdClientSlipBooksAutho.Parameters.Add(new SqlParameter("@To_ISSUE_ID",SqlDbType.Int));

				oCmdClientSlipBooksAutho.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdClientSlipBooksAutho.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdClientSlipBooksAutho.Parameters.Add(outParameter);


				if(InstCode.Length != 0) 
					oCmdClientSlipBooksAutho.Parameters["@InstCode"].Value = InstCode.ToString();
				else
					oCmdClientSlipBooksAutho.Parameters["@InstCode"].Value = System.DBNull.Value;
				
				if(SeriesPart.Length != 0) 
					oCmdClientSlipBooksAutho.Parameters["@SeriesPart"].Value = SeriesPart.ToString();
				else
					oCmdClientSlipBooksAutho.Parameters["@SeriesPart"].Value = System.DBNull.Value;


				if(FromSlipNo.Length != 0) 
					oCmdClientSlipBooksAutho.Parameters["@FromSlipNo"].Value = Decimal.Parse(FromSlipNo.ToString());
				else
					oCmdClientSlipBooksAutho.Parameters["@FromSlipNo"].Value = System.DBNull.Value;

				if(ToSlipNo.Length != 0) 
					oCmdClientSlipBooksAutho.Parameters["@ToSlipNo"].Value = Decimal.Parse(ToSlipNo.ToString());
				else
					oCmdClientSlipBooksAutho.Parameters["@ToSlipNo"].Value = System.DBNull.Value;
	

				
				
				if(LocationId.Length != 0)
					oCmdClientSlipBooksAutho.Parameters["@LocationId"].Value = LocationId.ToString();
				else
					oCmdClientSlipBooksAutho.Parameters["@LocationId"].Value = System.DBNull.Value;
				
				if(ClientId.Length != 0)
					oCmdClientSlipBooksAutho.Parameters["@ClientId"].Value = ClientId.ToString();
				else
					oCmdClientSlipBooksAutho.Parameters["@ClientId"].Value = System.DBNull.Value;
		
				if(UserId.Length != 0)
					oCmdClientSlipBooksAutho.Parameters["@UserId"].Value = UserId.ToString();
				else
					oCmdClientSlipBooksAutho.Parameters["@UserId"].Value = System.DBNull.Value;
		

				if((FromDate.Length != 0) && (ToDate.Length != 0)&& (ToDate != "dd/mm/yyyy"))
				{
					System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );  					 
					dtFromDate = System.DateTime.Parse(FromDate.ToString(),format);
					dtToDate = System.DateTime.Parse(ToDate.ToString(),format);

					oCmdClientSlipBooksAutho.Parameters["@FromDate"].Value = dtFromDate;
					oCmdClientSlipBooksAutho.Parameters["@ToDate"].Value = dtToDate;
				}
				else
				{
					oCmdClientSlipBooksAutho.Parameters["@FromDate"].Value = System.DBNull.Value;
					oCmdClientSlipBooksAutho.Parameters["@ToDate"].Value =  System.DBNull.Value;
				}
				if(SearchMode=="Pending")
					oCmdClientSlipBooksAutho.Parameters["@SearchMode"].Value = SearchMode;
				else
					oCmdClientSlipBooksAutho.Parameters["@SearchMode"].Value = "All";

				if(FromIssue_ID.Length != 0) 
					oCmdClientSlipBooksAutho.Parameters["@From_ISSUE_ID"].Value = System.Int64.Parse(FromIssue_ID.ToString());
				else
					oCmdClientSlipBooksAutho.Parameters["@From_ISSUE_ID"].Value = System.DBNull.Value;

				if(ToIssue_ID.Length != 0) 
					oCmdClientSlipBooksAutho.Parameters["@To_ISSUE_ID"].Value = System.Int64.Parse(ToIssue_ID.ToString());
				else
					oCmdClientSlipBooksAutho.Parameters["@To_ISSUE_ID"].Value = System.DBNull.Value;

				oCmdClientSlipBooksAutho.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdClientSlipBooksAutho.Parameters["@PageSize"].Value = PageSize;
	
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(oCmdClientSlipBooksAutho);  							
				oDataAdap.Fill(DSClientSlipBooks,"CLIENT_SLIP_BOOKS");	

				TotalRecs = (int) oCmdClientSlipBooksAutho.Parameters["@TotalRecs"].Value;
				if (DSClientSlipBooks == null) 
					this.mLastError = "Eroor NO result";
				return(DSClientSlipBooks);			
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message  ; 										
				return(null);
			}
		}

		/// <summary>
		/// returns details of slip books issued to client 
		/// </summary>
		/// <flow>
		/// replace wild card * and ? with % and _
		/// try{
		/// set Database connection 
		/// create and init DataSet object
		/// create and init command object with SP [getClientSlipBooksAuth] as CommandText
		/// set command parameters
		/// SqlDataAdapter oDataAdap = new System.Data.SqlClient.SqlDataAdapter(oCmdLocationSlipBooks);  							
		/// oDataAdap.Fill(DS,"CLIENT_SLIP_BOOKS");	
		/// TotalRecs = (int) oCmdLocationSlipBooks.Parameters["@TotalRecs"].Value;
		/// set mLastError 
		/// return DS
		/// catch { handle exception )
		/// </flow>
		/// <param name="InstCode">Instruction code</param>
		/// <param name="SeriesPart">Slip Series</param>
		/// <param name="FromSlipNo">From Slip No</param>
		/// <param name="ToSlipNo">To Slip No</param>
		/// <param name="LocationId">Location Id for which book is issued</param>
		/// <param name="ClientId">Client Id for which book is issued</param>
		/// <param name="UserId">User who issued book to client</param>
		/// <param name="FromDate">Issue data from</param>
		/// <param name="ToDate">Issue data To</param>
		/// <param name="SearchMode">mode pending or Released or All</param>
		/// <param name="CurrentPage">page no for page wise display</param>
		/// <param name="PageSize">total records per page</param>
		/// <param name="TotalRecs">total records</param>
		/// <returns>DataSet</returns>
		public System.Data.DataSet getClientSlipBooks(string InstCode,
			string SeriesPart , string FromSlipNo ,
			string ToSlipNo , string LocationId,string ClientId,string UserId ,string FromDate, string ToDate,string SearchMode,int CurrentPage,int PageSize,ref int TotalRecs)
		{	
			DateTime dtToDate ;
			DateTime dtFromDate;
			SqlConnection oConnection = this.mConnNsdl; 
			System.Data.DataSet DSClientSlipBooks = new System.Data.DataSet()  ; 						
			try
			{
			
				SeriesPart = SeriesPart.Replace("*","%");
				SeriesPart = SeriesPart.Replace("?","_");

				UserId = UserId.Replace("*","%");
				UserId = UserId.Replace("?","_");

				LocationId = LocationId.Replace("*","%");
				LocationId = LocationId.Replace("?","_");
 
				ClientId = ClientId.Replace("*","%");
				ClientId = ClientId.Replace("?","_");


				SqlCommand oCmdClientSlipBooksAutho = new SqlCommand("getClientSlipBooksAuth",oConnection);
				oCmdClientSlipBooksAutho.CommandType = CommandType.StoredProcedure;
				oCmdClientSlipBooksAutho = Util.SetTimeOut(oCmdClientSlipBooksAutho);  

				oCmdClientSlipBooksAutho.Parameters.Add("@InstCode",SqlDbType.VarChar,8);
		
				oCmdClientSlipBooksAutho.Parameters.Add(new SqlParameter("@SeriesPart",SqlDbType.VarChar,8)); 
				oCmdClientSlipBooksAutho.Parameters.Add(new SqlParameter("@FromSlipNo",SqlDbType.Decimal));
				oCmdClientSlipBooksAutho.Parameters.Add(new SqlParameter("@ToSlipNo",SqlDbType.Decimal)); 
				
				oCmdClientSlipBooksAutho.Parameters.Add("@LocationId",SqlDbType.VarChar,50);
				oCmdClientSlipBooksAutho.Parameters.Add("@ClientId",SqlDbType.VarChar,20); 
				oCmdClientSlipBooksAutho.Parameters.Add("@FromDate",SqlDbType.DateTime);
				oCmdClientSlipBooksAutho.Parameters.Add("@ToDate",SqlDbType.DateTime);
				oCmdClientSlipBooksAutho.Parameters.Add("@UserId",SqlDbType.VarChar,8);
				oCmdClientSlipBooksAutho.Parameters.Add("@SearchMode",SqlDbType.VarChar,10);

				oCmdClientSlipBooksAutho.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdClientSlipBooksAutho.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdClientSlipBooksAutho.Parameters.Add(outParameter);


				if(InstCode.Length != 0) 
					oCmdClientSlipBooksAutho.Parameters["@InstCode"].Value = InstCode.ToString();
				else
					oCmdClientSlipBooksAutho.Parameters["@InstCode"].Value = System.DBNull.Value;
				
				if(SeriesPart.Length != 0) 
					oCmdClientSlipBooksAutho.Parameters["@SeriesPart"].Value = SeriesPart.ToString();
				else
					oCmdClientSlipBooksAutho.Parameters["@SeriesPart"].Value = System.DBNull.Value;


				if(FromSlipNo.Length != 0) 
					oCmdClientSlipBooksAutho.Parameters["@FromSlipNo"].Value = Decimal.Parse(FromSlipNo.ToString());
				else
					oCmdClientSlipBooksAutho.Parameters["@FromSlipNo"].Value = System.DBNull.Value;

				if(ToSlipNo.Length != 0) 
					oCmdClientSlipBooksAutho.Parameters["@ToSlipNo"].Value = Decimal.Parse(ToSlipNo.ToString());
				else
					oCmdClientSlipBooksAutho.Parameters["@ToSlipNo"].Value = System.DBNull.Value;
	

				
				
				if(LocationId.Length != 0)
					oCmdClientSlipBooksAutho.Parameters["@LocationId"].Value = LocationId.ToString();
				else
					oCmdClientSlipBooksAutho.Parameters["@LocationId"].Value = System.DBNull.Value;
				
				if(ClientId.Length != 0)
					oCmdClientSlipBooksAutho.Parameters["@ClientId"].Value = ClientId.ToString();
				else
					oCmdClientSlipBooksAutho.Parameters["@ClientId"].Value = System.DBNull.Value;
		
				if(UserId.Length != 0)
					oCmdClientSlipBooksAutho.Parameters["@UserId"].Value = UserId.ToString();
				else
					oCmdClientSlipBooksAutho.Parameters["@UserId"].Value = System.DBNull.Value;
		

				if((FromDate.Length != 0) && (ToDate.Length != 0)&& (ToDate != "dd/mm/yyyy"))
				{
					System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );  					 
					dtFromDate = System.DateTime.Parse(FromDate.ToString(),format);
					dtToDate = System.DateTime.Parse(ToDate.ToString(),format);

					oCmdClientSlipBooksAutho.Parameters["@FromDate"].Value = dtFromDate;
					oCmdClientSlipBooksAutho.Parameters["@ToDate"].Value = dtToDate;
				}
				else
				{
					oCmdClientSlipBooksAutho.Parameters["@FromDate"].Value = System.DBNull.Value;
					oCmdClientSlipBooksAutho.Parameters["@ToDate"].Value =  System.DBNull.Value;
				}
				if(SearchMode=="Pending")
					oCmdClientSlipBooksAutho.Parameters["@SearchMode"].Value = SearchMode;
				else
					oCmdClientSlipBooksAutho.Parameters["@SearchMode"].Value = "All";

				oCmdClientSlipBooksAutho.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdClientSlipBooksAutho.Parameters["@PageSize"].Value = PageSize;
	
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(oCmdClientSlipBooksAutho);  							
				oDataAdap.Fill(DSClientSlipBooks,"CLIENT_SLIP_BOOKS");	

				TotalRecs = (int) oCmdClientSlipBooksAutho.Parameters["@TotalRecs"].Value;
				if (DSClientSlipBooks == null) 
					this.mLastError = "Eroor NO result";
				return(DSClientSlipBooks);			
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message  ; 										
				return(null);
			}
		}

		/// <summary>
/// not in use
/// </summary>
/// <param name="InventoryId"></param>
/// <param name="SearchMode"></param>
/// <returns></returns>
		public System.Data.DataSet getClientSlipBooks(int InventoryId, string SearchMode)
		{
			
			SqlConnection oConnection = this.mConnNsdl; 
			System.Data.DataSet DSClientSlipBooks = new System.Data.DataSet()  ; 						
			try
			{
				string QueryString = "select INVENTORY_ID,FROM_SLIP_NO,TO_SLIP_NO,NO_OF_BOOKS,CLIENT_ID,ISSUED_BY,STATUS  "+
					" from CLIENT_SLIP_BOOKS where 1=1";
				if(InventoryId > 0) 
				{
					QueryString= QueryString + " and INVENTORY_ID =" + InventoryId +")";
				}
				
				if(SearchMode=="Pending")
				{
					QueryString= QueryString + " AND (Status=1 )";
				} 
				
	
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter(QueryString,oConnection );  							
				oDataAdap.Fill(DSClientSlipBooks,"CLIENT_SLIP_BOOKS");	
				if (DSClientSlipBooks == null) 
					this.mLastError = "SQLQUERY:[" + QueryString + "]";
				return(DSClientSlipBooks);			
			}
			catch (Exception ex)
			{	
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}


		/// <summary>
		/// returns details pagewise about slip books issued,released to clients and also calculates the 
		/// books available for issue with help of missing record using SP [getInventoryClientDetails]
		/// displays invnetory details from CLIENT_SLIP_BOOKS with help of inventory id and slip Nos passed
		/// it also displays the details of a specific book containg SlipNo, if param SlipNo is passed
		/// </summary>
		/// <flow>
		/// set Database connection object
		/// Create and Init DataSet object
		/// create and init Command object using SP getInventoryLocationDetails as commandtext
		/// set command parameters
		/// set SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);			
		/// oDbAdptr.Fill(DS,"INVENTORY_CLIENTS");
		/// /* SP return two tables 1) deatils of inventory 2) details of book containing given slipNo(if passed)*/
		/// /*refer the SP logic*/
		/// TotalRecs = total records (out param from sp)
		///	return DS;
		/// </flow>
		/// <param name="InventoryId">Inventory Id</param>
		/// <param name="SlipSeries">Slip Series</param>
		/// <param name="FromSlipNo">From Slip No</param>
		/// <param name="ToSlipNo">To Slip No</param>
		/// <param name="SlipNo">Slip No used for specific book search(if passed SP displays the page that has a slipbook containing given slip No) </param>
		/// <param name="CurrentPage">Page no for pagewise display</param>
		/// <param name="PageSize">total no of records per page</param>
		/// <param name="TotalRecs">total record (out param)</param>
		/// <returns></returns>
		public System.Data.DataSet getInventoryClientDetails(int InventoryId,string SlipSeries,string FromSlipNo,string ToSlipNo,string SlipNo,int CurrentPage,int PageSize,ref int TotalRecs)
		{
			try
			{
				DataSet DSClientSlipBookDetails = new DataSet();
				SqlCommand oCmdGetClientSlipBooks = new SqlCommand("getInventoryClientDetails",this.mConnNsdl);
				oCmdGetClientSlipBooks.CommandType =CommandType.StoredProcedure;
				oCmdGetClientSlipBooks = Util.SetTimeOut(oCmdGetClientSlipBooks);  
				oCmdGetClientSlipBooks.Parameters.Add(new SqlParameter("@inventory_id",SqlDbType.Int));
				oCmdGetClientSlipBooks.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				oCmdGetClientSlipBooks.Parameters.Add(new SqlParameter("@FromSlipNo",SqlDbType.Decimal));
				oCmdGetClientSlipBooks.Parameters.Add(new SqlParameter("@ToSlipNo",SqlDbType.Decimal));
				oCmdGetClientSlipBooks.Parameters.Add(new SqlParameter("@SlipNo",SqlDbType.Decimal));
				oCmdGetClientSlipBooks.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdGetClientSlipBooks.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));


				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdGetClientSlipBooks.Parameters.Add(outParameter);

				oCmdGetClientSlipBooks.Parameters["@inventory_id"].Value = InventoryId;
				oCmdGetClientSlipBooks.Parameters["@SlipSeries"].Value = SlipSeries;
				oCmdGetClientSlipBooks.Parameters["@FromSlipNo"].Value = Decimal.Parse(FromSlipNo);
				oCmdGetClientSlipBooks.Parameters["@ToSlipNo"].Value = Decimal.Parse(ToSlipNo);
				oCmdGetClientSlipBooks.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdGetClientSlipBooks.Parameters["@PageSize"].Value = PageSize;
				
				if(SlipNo.Length != 0)
					oCmdGetClientSlipBooks.Parameters["@SlipNo"].Value = Decimal.Parse(SlipNo);					
				else
					oCmdGetClientSlipBooks.Parameters["@SlipNo"].Value = System.DBNull.Value;					



				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGetClientSlipBooks);			
				oDbAdptr.Fill(DSClientSlipBookDetails,"INVENTORY_CLIENTS");
				
				TotalRecs = (int) oCmdGetClientSlipBooks.Parameters["@TotalRecs"].Value;

				return DSClientSlipBookDetails;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message;
				return null;
			}
		}

		
		public System.Data.DataSet getBookRangeClientDetailsBySlipNo(string InstCode,string SlipSeries,string SlipNo,string UserId,int CurrentPage,int PageSize,ref int TotalRecs)
			{
				try
				{
					DataSet DSClientSlipBookDetails = new DataSet();
					SqlCommand oCmdGetClientSlipBooks = new SqlCommand("getBookRangeClientDetailsBySlipNo",this.mConnNsdl);
					oCmdGetClientSlipBooks.CommandType =CommandType.StoredProcedure;
					oCmdGetClientSlipBooks = Util.SetTimeOut(oCmdGetClientSlipBooks);  

					oCmdGetClientSlipBooks.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,10));
					oCmdGetClientSlipBooks.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
					oCmdGetClientSlipBooks.Parameters.Add(new SqlParameter("@SlipNo",SqlDbType.Decimal));
					oCmdGetClientSlipBooks.Parameters.Add(new SqlParameter("@IssuedBy",SqlDbType.VarChar,8)); 
					oCmdGetClientSlipBooks.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
					oCmdGetClientSlipBooks.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
					SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
					outParameter.Direction = ParameterDirection.Output; 
					oCmdGetClientSlipBooks.Parameters.Add(outParameter);
					
					oCmdGetClientSlipBooks.Parameters["@InstCode"].Value = InstCode.ToString();
					oCmdGetClientSlipBooks.Parameters["@SlipSeries"].Value = SlipSeries;
					oCmdGetClientSlipBooks.Parameters["@SlipNo"].Value = Decimal.Parse(SlipNo);
					oCmdGetClientSlipBooks.Parameters["@IssuedBy"].Value = UserId;
					oCmdGetClientSlipBooks.Parameters["@CurrentPage"].Value = CurrentPage;
					oCmdGetClientSlipBooks.Parameters["@PageSize"].Value = PageSize;

					SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGetClientSlipBooks);			
					oDbAdptr.Fill(DSClientSlipBookDetails ,"INVENTORY_CLIENTS");
					//oDbAdptr.Fill(DSClientSlipBookDetails);
				
					TotalRecs = (int) oCmdGetClientSlipBooks.Parameters["@TotalRecs"].Value;

					return DSClientSlipBookDetails;
				}
				catch(Exception ex)
				{
					this.mLastError = ex.Message;
					return null;
				}
			}
		/// <summary>
		/// returns instruction codes with their descriptions
		/// </summary>
		/// <flow>
		/// set connection 
		/// create and init Command object
		/// SqlDataAdapter oDataAdap = SqlDataAdapter("SELECT * from inst_code_mst order by [DESCRIPTION]",oConnection );  							
		/// oDataAdap.Fill(InstructionTbl);	
		/// Set DataView Instructions = new DataView(InstructionTbl); 						
		/// return DataView;	
		/// </flow>
		/// <returns>DataView</returns>
		public System.Data.DataView getInstructionCodes()
		{
			//string sConnect="Data Source=winsoft2003;Initial Catalog=eDPBOS_NSDL;user id=sa;password=;";     
			SqlConnection oConnection = this.mConnNsdl;
			System.Data.DataTable  InstructionTbl  = new System.Data.DataTable (); 			
			try
			{	
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter("SELECT * from inst_code_mst where INST_CODE <> 'PAN' order by [DESCRIPTION]",oConnection );  							
				oDataAdap.Fill(InstructionTbl);
//				DataRow dr = InstructionTbl.NewRow();
//				dr[0]="GA";
				System.Data.DataView Instructions = new System.Data.DataView(InstructionTbl)  ; 						
				return(Instructions);			
			}
			catch (Exception ex)
			{
					
				this.mLastError = ex.Message   ; 										
				return(null);
			}
		}
		public System.Data.DataView getPledgeInstructionCodes()
		{
			//string sConnect="Data Source=winsoft2003;Initial Catalog=eDPBOS_NSDL;user id=sa;password=;";     
			SqlConnection oConnection = this.mConnNsdl;
			System.Data.DataTable  InstructionTbl  = new System.Data.DataTable (); 			
			try
			{	
				System.Data.SqlClient.SqlDataAdapter oDataAdap =
					new System.Data.SqlClient.SqlDataAdapter("SELECT * from inst_code_mst where INST_CODE in ('F','K','L','M','N','O','H', 'E', 'D') order by [DESCRIPTION]",oConnection );  							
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
		/// <summary>
		/// not in use
		/// </summary>
		/// <param name="InstCode"></param>
		/// <param name="SeriesPartLen"></param>
		/// <param name="TotalLen"></param>
		/// <param name="CreatedBy"></param>
		/// <returns></returns>
		public bool InsertSlipNoFormat(string InstCode,int SeriesPartLen,int TotalLen,string CreatedBy)
		{
			
			SqlCommand oComm = new SqlCommand(); 
			
			string TableCol = "INST_CODE,SERIES_PART_LEN,TOTAL_LEN,CREATED_BY,CREATED_ON";
			string TableVal = "'" + InstCode + "'," + SeriesPartLen + "," + TotalLen +",'" + CreatedBy + "',getdate()";
			string QueryString = "INSERT INTO SLIP_NO_FORMAT (" + TableCol + ") VALUES (" + TableVal +")";								
			
			try
			{  //remove hard coded connection
				//string sConnect="Data Source=winsoft2003;Initial Catalog=eDPBOS_NSDL;user id=sa;password=;";     
				//SqlConnection oConnection = new SqlConnection(sConnect);	 			
				//oConnection.Open();
				oComm.Connection = this.mConnNsdl;	
				oComm.CommandType = CommandType.Text;	
				oComm.CommandText = QueryString;				
				oComm.ExecuteNonQuery();					  
				return (true);
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to create Slip No. Format " + ex.Message ;
				return(false) ;
			}
		}

		/// <summary>
		/// returns last modified datetime as string for the record with passed Inventory Id,From Slip No, for the inventory type entered(ISMFlag)
		/// </summary>
		/// <flow>
		/// build query
		/// if(ISMFlag == 1)
		///		dateQuery="SELECT LAST_MODIFIED_ON FROM SLIP_BOOK_INVENTORY "
		///		+" WHERE  INVENTORY_ID = @INV_ID AND FROM_SLIP_NO= @FROM_SLIP_NO ";
		/// if(ISMFlag == 2)
		///		 dateQuery="SELECT LAST_MODIFIED_ON FROM LOCATION_SLIP_BOOKS "
		///		+" WHERE  INVENTORY_ID = @INV_ID AND FROM_SLIP_NO= @FROM_SLIP_NO ";
		/// if(ISMFlag == 3)
		///		 dateQuery="SELECT LAST_MODIFIED_ON FROM CLIENT_SLIP_BOOKS "
		///		+" WHERE  INVENTORY_ID = @INV_ID AND FROM_SLIP_NO= @FROM_SLIP_NO ";
		/// execute query, capture date
		/// return date.ToString()
		/// </flow>
		/// <param name="InvId">Inventory Id</param>
		/// <param name="FromSlipNo">From Slip No</param>
		/// <param name="ISMFlag">1: SlipBook Creation 2: Location SlipBooks 3:Client Slip Books</param>
		/// <returns>string</returns>
		public string GetLastModifiedDate(int InvId,string FromSlipNo,int ISMFlag)
		{
			string dateQuery="";
			if(ISMFlag == 1)
			{
				dateQuery="SELECT LAST_MODIFIED_ON FROM SLIP_BOOK_INVENTORY "
					+" WHERE  INVENTORY_ID = @INV_ID AND FROM_SLIP_NO= @FROM_SLIP_NO ";
			}

			if(ISMFlag == 2)
			{
				dateQuery="SELECT LAST_MODIFIED_ON FROM LOCATION_SLIP_BOOKS "
					+" WHERE  INVENTORY_ID = @INV_ID AND FROM_SLIP_NO= @FROM_SLIP_NO ";
			}
			if(ISMFlag == 3)
			{
				dateQuery="SELECT LAST_MODIFIED_ON FROM CLIENT_SLIP_BOOKS "
					+" WHERE  INVENTORY_ID = @INV_ID AND FROM_SLIP_NO= @FROM_SLIP_NO ";
			}
			
			try
			{
				SqlCommand dateCommand = new SqlCommand();
				dateCommand.Connection = this.mConnNsdl;	
				dateCommand.CommandType = CommandType.Text;	
				dateCommand.CommandText = dateQuery;		
				dateCommand.Parameters.Add(new SqlParameter("@INV_ID",SqlDbType.Int));
				dateCommand.Parameters.Add(new SqlParameter("@FROM_SLIP_NO",SqlDbType.Decimal));
				dateCommand.Parameters["@INV_ID"].Value = InvId;
				dateCommand.Parameters["@FROM_SLIP_NO"].Value = System.Decimal.Parse(FromSlipNo);

				DateTime retDate=(System.DateTime)dateCommand.ExecuteScalar();
				return retDate.ToString();
			}
			catch(Exception ex)
			{
				//this.mLastError.Message = Global.GetErrorMsg("ERR00016");
				//this.mLastError.Details = ex ; 
				mLastError = ex.Message;
				return null;
			}
		}
		/// <summary>
		/// returns LAST_MODIFIED_ON datetime for SLIP_BOOK_LEVEL_CFG records with the passed InstCode and Location
		/// </summary>
		/// <flow>
		/// Query:
		/// SELECT LAST_MODIFIED_ON FROM SLIP_BOOK_LEVEL_CFG 
		///  WHERE INST_CODE= @InstCode AND LOCATION_ID = @LocationId 
		/// </flow>
		/// <param name="InstCode">Instruction Code</param>
		/// <param name="LocationId">Location Id</param>
		/// <returns></returns>
		public System.DateTime getLastModifiedDate(string InstCode,string LocationId)
		{
			string dateQuery ="SELECT LAST_MODIFIED_ON FROM SLIP_BOOK_LEVEL_CFG "+
						" WHERE INST_CODE= '"+ InstCode +"'" +
						" AND LOCATION_ID = '" + LocationId +"'";
			
			SqlCommand dateCommand = new SqlCommand();
			dateCommand.Connection = this.mConnNsdl;	
			dateCommand.CommandType = CommandType.Text;	
			dateCommand.CommandText = dateQuery;				
			DateTime retDate=(System.DateTime)dateCommand.ExecuteScalar();
			return retDate;
		}

		public bool isLevelExists(string InstCode,string LocationId)
		{
			string Query ="SELECT count(*) FROM SLIP_BOOK_LEVEL_CFG "+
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
		/// <summary>
		/// returns Reorder & safety levels for location and instruction passed
		/// </summary>
		/// <flow>
		/// set connection 
		/// build command query
		/// Query :
		/// select A.*,b.REORDER_LEVEL,b.SAFETY_LEVEL from 
		///  (select sum(no_of_books) 'TOTAL_BOOKS' , sum(no_of_books_issued) 'BOOKS_ISSUED', 
		///  sum(no_of_books) - sum(no_of_books_issued) 'BOOKS_AVAILABLE' from location_slip_books "+
		///  where inventory_id in(select inventory_id from slip_book_inventory  "+
		///  where inst_code = @InstCode and Location_id = @LocationId )) A  "+
		///  left join (select * from slip_book_level_cfg 
		///  where inst_code =@InstCode  and Location_id =@LocationId ) B 
		///  on b.Location_id = @LocationId 
		/// set parameters
		/// execute command & capture DataTable using DataAdapter
		/// return DataTable
		/// </flow>
		/// <param name="InstCode">Instruction Code</param>
		/// <param name="LocationId">Location Id</param>
		/// <returns></returns>
		public DataTable GetBookLevelStatus(string InstCode,string LocationId,string InventoryId)
		{
			/*string Query =" select A.*,b.REORDER_LEVEL,b.SAFETY_LEVEL from "+
						" (select sum(no_of_books) 'TOTAL_BOOKS' , sum(no_of_books_issued) 'BOOKS_ISSUED', "+
						" sum(no_of_books) - sum(no_of_books_issued) 'BOOKS_AVAILABLE' from location_slip_books "+
						" where inventory_id in( "+
						" select inventory_id from slip_book_inventory  "+
						" where inst_code = '" + InstCode + "' and Location_id = '" + LocationId + "')) A  "+
						" left join " + 
						" (select * from slip_book_level_cfg "+
						" where inst_code = '" + InstCode + "' and Location_id = '" + LocationId + "') B "+
						" on b.Location_id = '" + LocationId + "'"; */
			string Query ="select A.*,b.REORDER_LEVEL,b.SAFETY_LEVEL from "+ 
						  "(select LOCATION_ID,BOOK_SIZE,sum(l.no_of_books) 'TOTAL_BOOKS' ,"+
						  "sum(l.no_of_books_issued) 'BOOKS_ISSUED', "+
						  "sum(l.no_of_books) - sum(l.no_of_books_issued) 'BOOKS_AVAILABLE' "+ 
						  "from location_slip_books L join slip_book_inventory S "+
						  "on L.inventory_id = s.inventory_id "+
						  "where inst_code = '" + InstCode + "' and s.inventory_id = '" + InventoryId + "' group by LOCATION_ID,BOOK_SIZE) A left join "+
						  "(select * from slip_book_level_cfg  where inst_code = '" + InstCode + "' ) B "+
						  " on A.Location_id = B.Location_id where A.Location_id = '" + LocationId + "'";

			try
			{
				SqlCommand cmdGetLevelStatus = new SqlCommand();
				cmdGetLevelStatus.Connection = this.mConnNsdl;	
				cmdGetLevelStatus.CommandType = CommandType.Text;	
				cmdGetLevelStatus.CommandText = Query;		
				DataTable BookLvlStatusTbl = new DataTable();
				SqlDataAdapter oDa = new SqlDataAdapter(cmdGetLevelStatus);
				oDa.Fill(BookLvlStatusTbl);
				return BookLvlStatusTbl;
			}
			catch(Exception Ex)
			{
				this.mLastError = Ex.Message;
				return null;
			}
		}
		public bool CheckLastModifiedDate(int InvId,string SlipSeries,string FromSlipNo,string ClientModDate,int ISMFlag)
		{
			string dateQuery ="";
			if(ISMFlag == 1)
			{
				dateQuery = "SELECT LAST_MODIFIED_ON FROM SLIP_BOOK_INVENTORY "
					+" WHERE  INVENTORY_ID = @INV_ID AND SLIP_SERIES = @SlipSeries AND FROM_SLIP_NO= @FROM_SLIP_NO ";
				
			}
			if(ISMFlag == 2)
			{
				dateQuery="SELECT LAST_MODIFIED_ON FROM LOCATION_SLIP_BOOKS "
                    +" WHERE  INVENTORY_ID = @INV_ID AND SLIP_SERIES = @SlipSeries AND FROM_SLIP_NO= @FROM_SLIP_NO ";
			}
			if(ISMFlag == 3)
			{
				dateQuery="SELECT LAST_MODIFIED_ON FROM CLIENT_SLIP_BOOKS "
					+" WHERE  INVENTORY_ID = @INV_ID AND SLIP_SERIES = @SlipSeries AND FROM_SLIP_NO= @FROM_SLIP_NO ";

			}
			
			try
			{
				SqlCommand dateCommand = new SqlCommand();
				dateCommand.Parameters.Add(new SqlParameter("@INV_ID",SqlDbType.Int));
				dateCommand.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				dateCommand.Parameters.Add(new SqlParameter("@FROM_SLIP_NO",SqlDbType.Decimal));

				dateCommand.Parameters["@INV_ID"].Value= InvId;
				dateCommand.Parameters["@SlipSeries"].Value= SlipSeries;
				dateCommand.Parameters["@FROM_SLIP_NO"].Value= Decimal.Parse(FromSlipNo);
				
				dateCommand.Connection = this.mConnNsdl;	
				dateCommand.CommandType = CommandType.Text;	
				dateCommand.CommandText = dateQuery;				
				object dateobj = dateCommand.ExecuteScalar();
				DateTime retDate=(System.DateTime)dateobj;
				DateTime ClientDate =System.DateTime.Parse(ClientModDate);
			

				if( ClientDate == retDate)
				{
					return true;
				}
				else
				{
					/*this.mLastError.Message = Global.GetErrorMsg("ERR00017");
					this.mLastError.Details = null ; */
					mLastError = "current record is modidfied by someone else";
					return false;
				}

			}
			catch(Exception ex)
			{
				/*this.mLastError.Message = Global.GetErrorMsg("ERR00016");
				this.mLastError.Details = ex ;*/
				mLastError = ex.Message;
				return false;
			}
		}

		/// <summary>
		/// not in use
		/// </summary>
		/// <param name="InstCode"></param>
		/// <param name="FromSlipNo"></param>
		/// <param name="ToSlipNo"></param>
		/// <returns></returns>
		public bool isCreateNewSlipNoRangeOverLap(string InstCode,string FromSlipNo, string ToSlipNo)
		{
			
			DataSet DsSlip = new DataSet();
			SqlDataAdapter DaSlip = null;
			SqlCommand oCmdChkRange = new SqlCommand("isSlipNoRangeOverLap",this.mConnNsdl);
			oCmdChkRange.CommandType =CommandType.StoredProcedure;
			oCmdChkRange.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,10));
			oCmdChkRange.Parameters.Add(new SqlParameter("@FromSlipNo",SqlDbType.VarChar,20));
			oCmdChkRange.Parameters.Add(new SqlParameter("@ToSlipNo",SqlDbType.VarChar,20));
			oCmdChkRange.Parameters.Add(new SqlParameter("@RequestFlag",SqlDbType.Int));
				
			oCmdChkRange.Parameters["@InstCode"].Value = InstCode ;
			oCmdChkRange.Parameters["@FromSlipNo"].Value = FromSlipNo;
			oCmdChkRange.Parameters["@ToSlipNo"].Value = ToSlipNo;
			oCmdChkRange.Parameters["@RequestFlag"].Value = 1 ;

			SqlParameter RetVal = new SqlParameter("@RetVal",SqlDbType.Int);
			RetVal.Direction  = ParameterDirection.ReturnValue ; 
						
			SqlParameter RetId1 = new SqlParameter("@RetId1", SqlDbType.VarChar,40);
			SqlParameter RetId2 = new SqlParameter("@RetId2", SqlDbType.VarChar,40);
			RetId1.Direction = ParameterDirection.Output;
			RetId2.Direction = ParameterDirection.Output;
			
			oCmdChkRange.Parameters.Add(RetId1);
			oCmdChkRange.Parameters.Add(RetId2);
			oCmdChkRange.Parameters.Add(RetVal);

			DaSlip = new SqlDataAdapter(oCmdChkRange);
			DaSlip.Fill(DsSlip,"SlipTable");
			int retval = (int)oCmdChkRange.Parameters["@RetVal"].Value;
			string OutId1 = oCmdChkRange.Parameters["@RetId1"].Value.ToString();
			string OutId2 = oCmdChkRange.Parameters["@RetId2"].Value.ToString();
			if(retval==0)
			{
				return true;
			}
			else
			{
				return false;
			}
				
		}
			
		public bool isSlipNoRangeOverLap(string InstCode,string SlipSeries,string FromSlipNo, string ToSlipNo,Object CompareParam,int RequestFlag)
		{
			
			try
			{
				SqlCommand oCmdChkRange = new SqlCommand("isSlipNoRangeOverLap",this.mConnNsdl);
				oCmdChkRange.CommandType =CommandType.StoredProcedure;
				oCmdChkRange.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,10));
				oCmdChkRange.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				oCmdChkRange.Parameters.Add(new SqlParameter("@FromSlipNo",SqlDbType.VarChar,18));
				oCmdChkRange.Parameters.Add(new SqlParameter("@ToSlipNo",SqlDbType.VarChar,18));
				oCmdChkRange.Parameters.Add(new SqlParameter("@RequestFlag",SqlDbType.Int));
				
				oCmdChkRange.Parameters["@InstCode"].Value = InstCode ;
				oCmdChkRange.Parameters["@SlipSeries"].Value = SlipSeries;
				oCmdChkRange.Parameters["@FromSlipNo"].Value = FromSlipNo;
				oCmdChkRange.Parameters["@ToSlipNo"].Value = ToSlipNo;
				oCmdChkRange.Parameters["@RequestFlag"].Value = RequestFlag;//1 for slip_book_inventory

				SqlParameter RetVal = new SqlParameter("@RetVal",SqlDbType.Int);
				RetVal.Direction  = ParameterDirection.ReturnValue ; 
						
				SqlParameter RetId1 = new SqlParameter("@RetId1", SqlDbType.VarChar,40);
				SqlParameter RetId2 = new SqlParameter("@RetId2", SqlDbType.VarChar,40);
				RetId1.Direction = ParameterDirection.Output;
				RetId2.Direction = ParameterDirection.Output;
			
				oCmdChkRange.Parameters.Add(RetId1);
				oCmdChkRange.Parameters.Add(RetId2);
				oCmdChkRange.Parameters.Add(RetVal);

				SqlDataReader sampReader = oCmdChkRange.ExecuteReader();
				sampReader.Close();
				int retval = (int)oCmdChkRange.Parameters["@RetVal"].Value;
				string OutId1 = oCmdChkRange.Parameters["@RetId1"].Value.ToString();
				string OutId2 = oCmdChkRange.Parameters["@RetId2"].Value.ToString();
			
			
				if(retval==0)
				{
					return true;
				}
				else
				{
					if(RequestFlag == 1)
					{
						int SlipBookInvId=0;
						if(CompareParam.ToString()=="NEW")
							SlipBookInvId=0;
						else
							SlipBookInvId = System.Int32.Parse(CompareParam.ToString());
					
						if((SlipBookInvId != 0 )&&((OutId1 == SlipBookInvId.ToString()) &&((OutId2 == SlipBookInvId.ToString())||(OutId2=="0"))))
						{
						
							return true;
						}
						else
						{
							this.mLastError="Failed to create inventory. One or more slip books from the given range already created"  ;
							return false;
						}
					}
					if(RequestFlag == 2)
					{
						string LocationId= CompareParam.ToString();
						if((CompareParam.ToString() != "New" )&&((OutId1 == LocationId) &&((OutId1 == LocationId)||(OutId2=="0"))))
						{
							return true;
						}
						else
						{
							this.mLastError="OverLapping Slip No Range";
							return false;
						}
					}
					if(RequestFlag == 3)
					{
						string ClientId= CompareParam.ToString();
						if((CompareParam.ToString() != "New" )&&((OutId1 == ClientId) &&((OutId2 == ClientId)||(OutId2=="0"))))
						{
							return true;
						}
						else
						{
							this.mLastError="OverLapping Slip No Range";
							return false;
						}
					}
					return false;
				}
			}
			catch(Exception ex)
			{
				throw ex;
			}

			
		}
		
		public bool AddModifySlipBookInventory(string InstCode,string SlipSeries, string FromSlipNo,string ToSlipNo,int NoOfBooks,int BookSize,int InstAllowed,string LocationId,int InvFormat,int BookletType,string CreatedBy,DateTime LastModifiedOn,ref int InvId,ref System.Data.DataTable ErrTable,string sInventoryMode)
		{
			string prcRetVal;
			bool RetVal=false;
			try
			{
				int mInvId =0;
				DataTable ErrTbl =new DataTable();
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmdInsertSlipInvDtls = new SqlCommand("PRC_INV_CREATESLIPINVENTORY",nwconnect);
				oCmdInsertSlipInvDtls.CommandType = CommandType.StoredProcedure;
				oCmdInsertSlipInvDtls.CommandTimeout = 600;
				oCmdInsertSlipInvDtls.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,2));
				oCmdInsertSlipInvDtls.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				oCmdInsertSlipInvDtls.Parameters.Add(new SqlParameter("@FromSlipNo",SqlDbType.Decimal));
				oCmdInsertSlipInvDtls.Parameters.Add(new SqlParameter("@ToSlipNo",SqlDbType.Decimal));
				oCmdInsertSlipInvDtls.Parameters.Add(new SqlParameter("@NoOfBooks",SqlDbType.Int ));
				oCmdInsertSlipInvDtls.Parameters.Add(new SqlParameter("@BookSize",SqlDbType.Int));
				oCmdInsertSlipInvDtls.Parameters.Add(new SqlParameter("@InstAllowed",SqlDbType.Int));
				oCmdInsertSlipInvDtls.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
				oCmdInsertSlipInvDtls.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,20));
				oCmdInsertSlipInvDtls.Parameters.Add(new SqlParameter("@TimeStamp",SqlDbType.DateTime));
				oCmdInsertSlipInvDtls.Parameters.Add(new SqlParameter("@InventoryMode",SqlDbType.Char,1));
				oCmdInsertSlipInvDtls.Parameters.Add(new SqlParameter("@InventoryFormatIndicator",SqlDbType.Int));
				oCmdInsertSlipInvDtls.Parameters.Add(new SqlParameter("@BookletType",SqlDbType.Int));
				SqlParameter outParameter1 = new SqlParameter("@InvId",SqlDbType.Int);
				outParameter1.Direction = ParameterDirection.InputOutput; 
				oCmdInsertSlipInvDtls.Parameters.Add(outParameter1);

				SqlParameter outParameter2 = new SqlParameter("@RET_VALUE",SqlDbType.VarChar,10);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdInsertSlipInvDtls.Parameters.Add(outParameter2);

				
				oCmdInsertSlipInvDtls.Parameters["@InstCode"].Value = InstCode;
				oCmdInsertSlipInvDtls.Parameters["@SlipSeries"].Value = SlipSeries;				
				oCmdInsertSlipInvDtls.Parameters["@FromSlipNo"].Value = FromSlipNo;
				oCmdInsertSlipInvDtls.Parameters["@ToSlipNo"].Value = ToSlipNo;
				oCmdInsertSlipInvDtls.Parameters["@NoOfBooks"].Value = NoOfBooks;
				oCmdInsertSlipInvDtls.Parameters["@BookSize"].Value = BookSize;
				oCmdInsertSlipInvDtls.Parameters["@InstAllowed"].Value = InstAllowed;
				if(LocationId.Trim().Length == 0)
					oCmdInsertSlipInvDtls.Parameters["@LocId"].Value = DBNull.Value;
				else
					oCmdInsertSlipInvDtls.Parameters["@LocId"].Value = LocationId;
				
				oCmdInsertSlipInvDtls.Parameters["@UserId"].Value = CreatedBy ;

				if(LastModifiedOn == DateTime.MinValue)
					oCmdInsertSlipInvDtls.Parameters["@TimeStamp"].Value = System.DBNull.Value;
				else
					oCmdInsertSlipInvDtls.Parameters["@TimeStamp"].Value = LastModifiedOn;
				
				oCmdInsertSlipInvDtls.Parameters["@InventoryMode"].Value = sInventoryMode.Trim();
				oCmdInsertSlipInvDtls.Parameters["@InventoryFormatIndicator"].Value = InvFormat;
				oCmdInsertSlipInvDtls.Parameters["@BookletType"].Value = BookletType;
				if(InvId == 0)
					oCmdInsertSlipInvDtls.Parameters["@InvId"].Value = System.DBNull.Value ;
				else
					oCmdInsertSlipInvDtls.Parameters["@InvId"].Value = InvId ;
				
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdInsertSlipInvDtls);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = oCmdInsertSlipInvDtls.Parameters["@RET_VALUE"].Value.ToString();
				
				if(prcRetVal.ToUpper() == "TRUE")
				{
					mInvId = Int32.Parse(oCmdInsertSlipInvDtls.Parameters["@InvId"].Value.ToString());
					InvId = mInvId;
					RetVal = true;
				}
				else
				{
					InvId = 0;
					this.mLastError = "Failed to Save Record Invalid Inputs ";
					RetVal = false;
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Insert Slip inventory Details " +ex.Message;
				RetVal = false;
			}
			return RetVal;
		}

		public bool CreateSlipBooks(string InstCode,string SlipSeries, string FromSlipNo,string ToSlipNo,int NoOfBooks,int BookSize,int InstAllowed,string CreatedBy)
		{
			
			SqlCommand oComm = new SqlCommand(); 
			if(InstCode != "GN" && InstCode != "GD")
			{
				string strCom = "select inst_code_value from Inst_code_mst where inst_code = '"+InstCode+"'";
				SqlCommand oComm1 = new SqlCommand(strCom,this.mConnNsdl); 
				InstAllowed = System.Int32.Parse((oComm1.ExecuteScalar().ToString()));
			}
			
			string TableCol = "INST_CODE,SLIP_SERIES,FROM_SLIP_NO,TO_SLIP_NO,NO_OF_BOOKS,BOOK_SIZE,STATUS,INST_ALLOWED,CREATED_BY,CREATED_ON,LAST_MODIFIED_BY,LAST_MODIFIED_ON";
			string TableVal =  "'"+InstCode + "','"+ SlipSeries + "'," + FromSlipNo + "," + ToSlipNo +","+NoOfBooks+","+BookSize+",1,"+ InstAllowed +",'"+CreatedBy +"',getdate(),'"+CreatedBy +"',getdate()" ;
			string QueryString = "INSERT INTO SLIP_BOOK_INVENTORY (" + TableCol + ") VALUES (" + TableVal +")";								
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
				this.mLastError = "Failed to create Slip Books " + ex.Message ;
				return(false) ;
			}
		}
		public bool UpdateSlipBooksInvDetails(int InventoryId,string InstCode,string SlipSeries,string FromSlipNo,string ToSlipNo,int NoOfBooks,int BookSize,int InstAllowed,string ModifiedBy)
		{
			
			SqlCommand oComm = new SqlCommand(); 
			
			if(InstCode != "GN" && InstCode != "GD")
			{
				string strCom = "select inst_code_value from Inst_code_mst where inst_code = '"+InstCode+"'";
				SqlCommand oComm1 = new SqlCommand(strCom,this.mConnNsdl); 
				InstAllowed = System.Int32.Parse((oComm1.ExecuteScalar().ToString()));
			}

			string QueryString =	"UPDATE SLIP_BOOK_INVENTORY SET" + 
				" SLIP_SERIES='" +SlipSeries +"',"+				
				" FROM_SLIP_NO=" +FromSlipNo +","+				
				" TO_SLIP_NO=" +ToSlipNo +","+
				" NO_OF_BOOKS=" +NoOfBooks +","+
				" BOOK_SIZE=" +BookSize +","+
				" INST_ALLOWED=" +InstAllowed +
				", LAST_MODIFIED_BY = '" + ModifiedBy +"'," +
				" LAST_MODIFIED_ON = getdate() " +
				" WHERE INVENTORY_ID= "+ InventoryId;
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
				this.mLastError = "Failed to create Slip Books " + ex.Message ;
				return(false) ;
			}
		}

		/// <summary>
		/// checks weather any slip from the input range is marked as lost or not returns if marked as lost else false
		/// </summary>
		/// <flow>
		/// set connection
		/// build command query
		/// query:
		/// SELECT COUNT(1) FROM LOST_SLIPS WHERE SLIP_SERIES = @SlipSeries AND ((FROM_SLIP_NO BETWEEN
		/// @FromSlipNo and @ToSlipNo+")  OR (TO_SLIP_NO BETWEEN @FromSlipNo and @ToSlipNo)) AND STATUS = 2
		/// 
		/// int cnt = Int32.Parse(oComm.ExecuteScalar().ToString());					  
		/// if(cnt == 0)
		/// return (true);
		/// else
		/// return (false);
		/// </flow>
		/// <param name="InstCode"></param>
		/// <param name="SlipSeries"></param>
		/// <param name="FromSlipNo"></param>
		/// <param name="ToSlipNo"></param>
		/// <returns></returns>
		public bool IsSlipLost(string InstCode,string SlipSeries, string FromSlipNo,string ToSlipNo)
		{
			SqlCommand oComm = new SqlCommand(); 
			string QueryString = "SELECT COUNT(1) FROM LOST_SLIPS "+
							" WHERE SLIP_SERIES ='"+SlipSeries+
							"' AND (  "+
							" (FROM_SLIP_NO BETWEEN  "+FromSlipNo+" and "+ ToSlipNo+")  "+
							" OR  "+
							" (TO_SLIP_NO BETWEEN "+FromSlipNo+" and "+ ToSlipNo+")  "+
							" ) AND STATUS = 2 AND INST_CODE = '" + InstCode + "'"
							;
							
			try
			{
				oComm.Connection = this.mConnNsdl;	
				oComm.CommandType = CommandType.Text;	
				oComm.CommandText = QueryString;				
				int cnt = Int32.Parse(oComm.ExecuteScalar().ToString());					  
				if(cnt == 0)
					return (true);
				else
					return (false);
			}
			catch(Exception ex)
			{
				this.mLastError =  ex.Message ;
				throw ex;
				return(false) ;
			}
		}

        public bool IsSlipPrinted(string SlipSeries, string FromSlipNo, string ToSlipNo)
        {
            String DPId = string.Empty;
            string strCom = "SELECT DP_ID FROM DP_INFO";
            SqlCommand oComm1 = new SqlCommand(strCom, this.mConnNsdl);
            DPId = (oComm1.ExecuteScalar().ToString());

            if (DPId == "IN300386")
            {
                SqlCommand oComm = new SqlCommand();
                string QueryString = "if exists(select I.ISSUE_ID from INV_EXPORT_DETAIL I join CLIENT_SLIP_BOOKS C on C.ISSUE_ID = I.ISSUE_ID  WHERE C.SLIP_SERIES ='" + SlipSeries + "' AND C.FROM_SLIP_NO='" + FromSlipNo + "'  AND C.TO_SLIP_NO = '" + ToSlipNo + "'    ) " +
                                    "select 1 " +
                                    "else " +
                                    "select 0  ";

                try
                {
                    oComm.Connection = this.mConnNsdl;
                    oComm.CommandType = CommandType.Text;
                    oComm.CommandText = QueryString;
                    string res = oComm.ExecuteScalar().ToString();
                    if (res == "1")
                        return (true);
                    else
                        return (false);
                }

                catch (Exception ex)
                {
                    this.mLastError = ex.Message;
                    throw ex;
                    return (false);
                }
            }
            else {
                return true;
            }
        }

	/// <summary>
	/// This function will validate wheter the entered request number is correct/valide for the selected client and instruction code combination
	/// will return true if request is valid else false.
	/// The function will not work if request id is blank in this case it will return true
	/// </summary>
	/// <param name="InstCode"></param>
	/// <param name="ClientId"></param>
	/// <param name="RequestNo"></param>
	/// <returns></returns>
		public bool ValidateSlipRequestNo(string InstCode, string ClientId,string RequestNo)
		{
			if(RequestNo.Trim().Length == 0)
				return true;
			SqlCommand oComm = new SqlCommand(); 
			string QueryString = "";
			try
			{
				QueryString = " select count(1) from SLIP_BOOK_REQUISITION  " +
					" where REQUESTER_ID = "+ ClientId + "  " +
					" and INST_CODE = '"+InstCode+"' and REQUEST_NO = " + RequestNo + " ";

				oComm.Connection = this.mConnNsdl;	
				oComm.CommandType = CommandType.Text;	
				oComm.CommandText = QueryString;				
				int cnt = Int32.Parse(oComm.ExecuteScalar().ToString());					  
				if(cnt > 0)
					return (true);
				else
					return (false);
			}
			catch(Exception ex)
			{
				this.mLastError =  ex.Message ;
				return(false) ;
			}
		}


		/// <summary>
		/// not in use
		/// </summary>
		/// <param name="FormatID"></param>
		/// <param name="SeriesPartLen"></param>
		/// <param name="TotalLen"></param>
		/// <returns></returns>
		public bool UpdateSlipNoFormat(int FormatID,int SeriesPartLen,int TotalLen)
		{		
			bool SlipNoFormatEdited = false;
			this.mLastError = "";
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();
				string QueryStr =	"UPDATE SLIP_NO_FORMAT SET" + 
					" SERIES_PART_LEN=" +SeriesPartLen +","+				
					" TOTAL_LEN=" +TotalLen +
					" WHERE SLIP_NO_FORMAT_ID= "+ FormatID ;
				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				
				try	
				{		
					myCommand.ExecuteNonQuery();	
					SlipNoFormatEdited  = true;
					return true;
				}
				catch(Exception err)
				{
					
					this.mLastError = err.Message ;		
					SlipNoFormatEdited    = false;
					return false;
				}
				
									
			}
			catch(Exception err)
			{
				this.mLastError = err.Message ;		
				return false;
			}
			
		}
	
		/// <summary>
		/// not in use
		/// </summary>
		/// <param name="FormatID"></param>
		/// <returns></returns>
		public bool DeleteSlipNoFormat(int FormatID)
		{		
			bool SlipNoFormatDeleted = false;
			this.mLastError = "";
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();
				string QueryStr =	"DELETE SLIP_NO_FORMAT " + 
									" WHERE SLIP_NO_FORMAT_ID= "+ FormatID ;
				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				
				try	
				{		
					myCommand.ExecuteNonQuery();	
					SlipNoFormatDeleted  = true;
					this.mLastError = "Record Deleted Successfully";
					return true;
				}
				catch(Exception err)
				{
					
					this.mLastError = err.Message ;		
					SlipNoFormatDeleted    = false;
					return false;
				}
				
									
			}
			catch(Exception err)
			{
				this.mLastError = err.Message ;		
				return false;
			}
			
		}

		/// <summary>
		/// Release(authorizes) Slip Book Creation, updates Autho by  and autho on
		/// </summary>
		/// <flow>
		/// build command query 
		/// set connections
		/// Query : UPDATE SLIP_BOOK_INVENTORY SET STATUS=2, AUTHORISED_BY=  @AuthorisedBy,  AUTHORISED_ON = getdate() WHERE INVENTORY_ID=@InventoryId 
		/// try	{		
		/// oCommand.ExecuteNonQuery();	
		/// 	return true;
		/// }catch(Exception err){mLastError = err.Message ; return false; }
		/// </flow>
		/// <param name="InventoryId">Inventory Id</param>
		/// <param name="AuthorisedBy">User Id who authorizes the slip book</param>
		/// <returns>bool</returns>
		public bool ReleaseBooks(int InventoryId,string AuthorisedBy)
		{		
			bool BooksReleased = false;
			this.mLastError = "";
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();
				SqlCommand myCommandLoc = new SqlCommand();
				string QueryStr =	"UPDATE SLIP_BOOK_INVENTORY SET" + 
					" STATUS=2," +				
					" AUTHORISED_BY='" +AuthorisedBy +"',"+
					" AUTHORISED_ON=getdate()" + 
					" WHERE INVENTORY_ID= "+ InventoryId ;
				
				string QueryStrLoc =	"UPDATE LOCATION_SLIP_BOOKS SET" + 
					" STATUS=2," +				
					" AUTHORISED_BY='" +AuthorisedBy +"',"+
					" AUTHORISED_ON=getdate()" + 
					" WHERE INVENTORY_ID= "+ InventoryId ;
				myCommand.Connection = oConnection;	
				myCommandLoc.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommandLoc.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				
				myCommandLoc.CommandText = QueryStrLoc;				
				try	
				{		
					myCommand.ExecuteNonQuery();	
					myCommandLoc.ExecuteNonQuery();	
					BooksReleased  = true;
					
				}
				catch(Exception err)
				{
					
					this.mLastError = err.Message ;		
					BooksReleased    = false;
					return false;
				}
				// Select Inventory mode from SLIP_BOOK_INVENTORY for inventory_id.
				string sPrePrinted = "S";
				string sInvModeQry = "SELECT INVENTORY_MODE FROM SLIP_BOOK_INVENTORY WHERE INVENTORY_ID = " + InventoryId + "";
				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;
				myCommand.CommandText = sInvModeQry;
				try	
				{		
					sPrePrinted  = myCommand.ExecuteScalar().ToString();
					// If inventory mode = "P" : PrePrinted.
					if(sPrePrinted =="P")
					{
						try	
						{
							// Insert values into preprinted_inv_no table for preprinted inventory id.
							string PreprintedQry = "insert into preprinted_inv_no select INVENTORY_ID, INST_CODE, SLIP_SERIES, " +
								" FROM_SLIP_NO, '' as ACCT_HOLDER_TYPE from slip_book_inventory where INVENTORY_ID = " + InventoryId +
								" and inventory_mode = 'P'";
							myCommand.Connection = oConnection;	
							myCommand.CommandType = CommandType.Text;
							myCommand.CommandText = PreprintedQry;
								
							myCommand.ExecuteNonQuery();		
							return true;
						}
						catch(Exception err)
						{
					
							this.mLastError = err.Message ;		
							return false;
						}
					}
					return true;
				}
				catch(Exception err)
				{
					
					this.mLastError = err.Message ;		
					return false;
				}
				
			}
			catch(Exception Ex)
			{
				this.mLastError = Ex.Message ;		
				BooksReleased    = false;
				return false;
			}

		}
		

		/// <summary>
		/// Release(authorizes) Lost Slip Entry, updates Autho by  and autho on in LOST_SLIPS table
		/// </summary>
		/// <flow>
		/// build command query 
		/// set connection
		/// Query : UPDATE LOST_SLIPS SET SET STATUS=2, AUTHORISED_BY=  @AuthorisedBy,  AUTHORISED_ON = getdate() WHERE INST_CODE =@InstCode AND SLIP_SERIES =@SlipSeries AND FROM_SLIP_NO= @FromSlipNo 
		/// try	{		
		/// oCommand.ExecuteNonQuery();	
		/// 	return true;
		/// }catch(Exception err){mLastError = err.Message ; return false; }
		/// </flow>
		/// <param name="InstCode">Instruction code</param>
		/// <param name="SlipSeries">Slip Series</param>
		/// <param name="FromSlipNo">From Slip No</param>
		/// <param name="AuthorisedBy">User who authorizes the entry</param>
		/// <returns>bool</returns>
		public bool AuthorizeLostSlipBooks(string InstCode,string SlipSeries,string FromSlipNo,string AuthorisedBy)
		{		
			bool BooksReleased = false;
			this.mLastError = "";
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();
				string QueryStr =	"UPDATE LOST_SLIPS SET" + 
					" STATUS=2," +				
					" AUTHORISED_BY='" +AuthorisedBy +"',"+
					" AUTHORISED_ON=getdate()" + 
					" WHERE INST_CODE ='"+ InstCode +"' AND SLIP_SERIES ='"+ SlipSeries +"' AND FROM_SLIP_NO= "+ FromSlipNo +"";
				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				
				try	
				{		
					myCommand.ExecuteNonQuery();	
					BooksReleased  = true;
					return true;
				}
				catch(Exception err)
				{
					
					this.mLastError = err.Message ;		
					BooksReleased = false;
					return false;
				}
			}
			catch(Exception Ex)
			{
				this.mLastError = Ex.Message ;		
				BooksReleased    = false;
				return false;
			}

		}
		
		/// <summary>
		/// Release(authorizes) CLIENT_SLIP_BOOKS Entry, updates Autho by  and autho on in LOST_SLIPS table
		/// /* check method, modification requird to pass and use inst InvId in where clause */
		/// </summary>
		/// <flow>
		/// build command query 
		/// set connection
		/// Query : UPDATE CLIENT_SLIP_BOOKS SET SET STATUS=2, AUTHORISED_BY=  @AuthorisedBy,  AUTHORISED_ON = getdate() WHERE INST_CODE =@InstCode AND SLIP_SERIES =@SlipSeries AND FROM_SLIP_NO= @FromSlipNo 
		/// try	{		
		/// oCommand.ExecuteNonQuery();	
		/// 	return true;
		/// }catch(Exception err){mLastError = err.Message ; return false; }
		/// </flow>
		/// <param name="SlipSeries">Slip series</param>
		/// <param name="FromSlipNo">From Slip no</param>
		/// <param name="AuthorisedBy">Authorized By</param>
		/// <returns></returns>
		//public bool AuthorizeClientSlipBooks(string SlipSeries,string FromSlipNo,string AuthorisedBy)
		public bool AuthorizeClientSlipBooks(string SlipSeries,string FromSlipNo,string AuthorisedBy, string InvId )
		{		
			bool BooksAuthorized = false;
			this.mLastError = "";
			try
			{	
				SqlCommand myCommand = new SqlCommand();
				myCommand.Connection = this.mConnNsdl;	
				myCommand.CommandType = CommandType.StoredProcedure ;	
				myCommand.CommandText = "PRC_INV_AuthorizeClientSlipBooks";				
				myCommand.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,6));
				myCommand.Parameters["@SlipSeries"].Value = SlipSeries;
				myCommand.Parameters.Add(new SqlParameter("@FromSlipNo",SqlDbType.VarChar,12));
				myCommand.Parameters["@FromSlipNo"].Value = FromSlipNo;
				myCommand.Parameters.Add(new SqlParameter("@AuthorisedBy",SqlDbType.VarChar,8));
				myCommand.Parameters["@AuthorisedBy"].Value = AuthorisedBy;
				myCommand.Parameters.Add(new SqlParameter("@InvId",SqlDbType.VarChar,10));
				myCommand.Parameters["@InvId"].Value = InvId;

				try	
				{		
					myCommand.ExecuteNonQuery();
					BooksAuthorized  = true;
					return true;
				}
				catch(Exception err)
				{
					
					this.mLastError = err.Message ;		
					BooksAuthorized = false;
					return false;
				}
			}
			catch(Exception Ex)
			{
				this.mLastError = Ex.Message ;		
				BooksAuthorized    = false;
				return false;
			}

		}

		/// <summary>
		/// Release(authorizes) LOCATION_SLIP_BOOKS Entry, updates Autho by  and autho on in LOST_SLIPS table
		/// </summary>
		/// <flow>
		/// build command query 
		/// set connection
		/// Query : UPDATE LOCATION_SLIP_BOOKS SET SET STATUS=2, AUTHORISED_BY=  @AuthorisedBy,  AUTHORISED_ON = getdate() WHERE INST_CODE =@InstCode AND SLIP_SERIES =@SlipSeries AND FROM_SLIP_NO= @FromSlipNo 
		/// try	{		
		/// oCommand.ExecuteNonQuery();	
		/// 	return true;
		/// }catch(Exception err){mLastError = err.Message ; return false; }
		/// </flow>
		/// <param name="SlipSeries">Slip Series</param>
		/// <param name="FromSlipNo">From Slip No</param>
		/// <param name="AuthorisedBy">Authorized By</param>
		/// <returns>Bool</returns>
        /// 
		public bool ReleaseLocationSlipBooks(string SlipSeries,string FromSlipNo,string AuthorisedBy)
		{		
			bool BooksReleased = false;
			this.mLastError = "";
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();
				string QueryStr =	"UPDATE LOCATION_SLIP_BOOKS SET" + 
					" STATUS=2," +				
					" AUTHORISED_BY='" +AuthorisedBy +"',"+
					" AUTHORISED_ON=getdate()" + 
					" WHERE SLIP_SERIES ='"+ SlipSeries +"' AND FROM_SLIP_NO= "+ FromSlipNo +"";
				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				
				try	
				{		
					myCommand.ExecuteNonQuery();	
					BooksReleased  = true;
					return true;
				}
				catch(Exception err)
				{
					
					this.mLastError = err.Message ;		
					BooksReleased = false;
					return false;
				}
			}
			catch(Exception Ex)
			{
				this.mLastError = Ex.Message ;		
				BooksReleased    = false;
				return false;
			}

		}

		public bool UpdateIssueModeRemarkCfg(string InstCode,string IssueMode,string RemarkFlag)
		{		
			this.mLastError = "";
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();
				string QueryStr =	"UPDATE INST_CODE_MST SET" + 
					" SLIP_ISSUE_MODE='" +IssueMode +"',"+
					" SLIP_NO_IN_REMARKS='" +RemarkFlag +"' "+
					" WHERE INST_CODE= '"+ InstCode +"'";
				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				
					myCommand.ExecuteNonQuery();	
					return true;
			}
			catch(Exception Ex)
			{
				this.mLastError = Ex.Message ;		
				return false;
			}
		}
		public bool UpdateReorderSafetyLevels(string InstCode,int ReorderLvl,int SafetyLvl,string LastModBy,string LocationId)
		{		
			bool LevelsEdited = false;
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();

				string QueryStr =	"UPDATE SLIP_BOOK_LEVEL_CFG SET" + 
					" REORDER_LEVEL=" +ReorderLvl +","+				
					" SAFETY_LEVEL=" +SafetyLvl +","+				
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
					LevelsEdited  = true;
					this.mLastError="Records Updated Successfully";
					return true;
				}
				catch(Exception err)
				{
					
					this.mLastError = err.Message ;		
					LevelsEdited    = false;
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

		public bool SaveReorderSafetyLevels(string InstCode,int ReorderLvl,int SafetyLvl,string LastModBy,string LocationId)
		{		
			bool LevelsEdited = false;
			try
			{	
				SqlConnection oConnection = this.mConnNsdl;
				SqlCommand myCommand = new SqlCommand();

				string QueryStr ="insert into SLIP_BOOK_LEVEL_CFG(INST_CODE,REORDER_LEVEL,SAFETY_LEVEL,LAST_MODIFIED_BY,LAST_MODIFIED_ON,LOCATION_ID) "+
				" values(@InstCode,@ReorderLvl,@SafetyLvl,@LastModBy,@LastModOn,@LocationId) ";
				 
				myCommand.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,20));
				myCommand.Parameters.Add(new SqlParameter("@ReorderLvl",SqlDbType.Int));
				myCommand.Parameters.Add(new SqlParameter("@SafetyLvl",SqlDbType.Int));
				myCommand.Parameters.Add(new SqlParameter("@LastModBy",SqlDbType.VarChar,8));
				myCommand.Parameters.Add(new SqlParameter("@LastModOn",SqlDbType.DateTime));
				myCommand.Parameters.Add(new SqlParameter("@LocationId",SqlDbType.VarChar,50));

		
				myCommand.Parameters["@InstCode"].Value = InstCode;
				myCommand.Parameters["@ReorderLvl"].Value = ReorderLvl;
				myCommand.Parameters["@SafetyLvl"].Value = SafetyLvl;
				myCommand.Parameters["@LastModBy"].Value = LastModBy;
				myCommand.Parameters["@LastModOn"].Value = System.DateTime.Now;
				myCommand.Parameters["@LocationId"].Value = LocationId;
				
				

				myCommand.Connection = oConnection;	
				myCommand.CommandType = CommandType.Text;	
				myCommand.CommandText = QueryStr;				
				try	
				{		
					myCommand.ExecuteNonQuery();	
					LevelsEdited  = true;
					this.mLastError="Records Saved Successfully";
					return true;
				}
				catch(Exception err)
				{
					
					this.mLastError = err.Message ;		
					LevelsEdited    = false;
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
		/// <summary>
		/// not in use
		/// </summary>
		/// <param name="SeriesLength"></param>
		/// <param name="NumberLength"></param>
		/// <returns></returns>
		public bool validateSlipNoFormatLength(int SeriesLength, int NumberLength)
		{
			if(SeriesLength > 8 || SeriesLength <  0 )
			{
				this.mLastError="Series Part Length should be in between 0 and 8";
				return false;
			}
			if(NumberLength > 20 || NumberLength <  1 )
			{
				this.mLastError="Number Part Length should be in between 1 and 20";
				return false;
			}
			if((SeriesLength+NumberLength)>20 || (SeriesLength+NumberLength) < 0)
			{
				this.mLastError="Total Length for Slip No format  should be in between 0 and 20";
				return false;
			}
			return true;
			
		}

		public bool DeleteSlipBookInventoryDetails(int InventoryId)
		{
			
			SqlCommand oComm = new SqlCommand(); 
			string QueryString = "DELETE SLIP_BOOK_INVENTORY WHERE INVENTORY_ID =" + InventoryId;								
			string LocDelQueryString = "DELETE LOCATION_SLIP_BOOKS WHERE INVENTORY_ID =" + InventoryId;								
			try
			{
				oComm.Connection = this.mConnNsdl;	
				oComm.CommandType = CommandType.Text;	

				oComm.CommandText = LocDelQueryString;				
				oComm.ExecuteNonQuery();

				oComm.CommandText = QueryString;				
				oComm.ExecuteNonQuery();
				return (true);
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Delete Slip Book Inventory Record " + ex.Message ;
				return(false) ;
			}
		}
		
		/// <summary>
		/// Inserts records for new issue to LOCATION in LOCATION_SLIP_BOOKS and updates NO_OF_BOOKS in SLIP_BOOK_INVENTORY
		/// </summary>
		/// <flow>
		/// set conection
		/// Create & init Insert Command
		/// Create & init Update Command
		/// execute commands
		/// handle exceptions
		/// </flow>
		/// <param name="InventoryId"></param>
		/// <param name="SlipSeries"></param>
		/// <param name="FromSlipNo"></param>
		/// <param name="ToSlipNo"></param>
		/// <param name="NoOfBooks"></param>
		/// <param name="LocationId"></param>
		/// <param name="IssuedBy"></param>
		/// <returns></returns>
		public bool IssueSlipBooksToLocations(int InventoryId,string SlipSeries,string FromSlipNo,string ToSlipNo,int NoOfBooks,string LocationId,string IssuedBy)
		{
			
			SqlCommand oComm = new SqlCommand(); 
			
			string TableCol = "INVENTORY_ID,SLIP_SERIES,FROM_SLIP_NO,TO_SLIP_NO,NO_OF_BOOKS,LOCATION_ID,ISSUED_BY,ISSUED_ON,LAST_MODIFIED_BY,LAST_MODIFIED_ON,STATUS,NO_OF_BOOKS_ISSUED";
			string TableVal = InventoryId+",'"+SlipSeries+"'," + FromSlipNo + "," + ToSlipNo + ","+NoOfBooks+",'"+LocationId+"','"+IssuedBy +"',getdate(),'" + IssuedBy +"',getdate(),1,0" ;
			string QueryString = "INSERT INTO LOCATION_SLIP_BOOKS (" + TableCol + ") VALUES (" + TableVal +")";
						
			string sUpdateQuery = "UPDATE SLIP_BOOK_INVENTORY SET NO_OF_BOOKS_ISSUED = "+
				"NO_OF_BOOKS_ISSUED + " + NoOfBooks + " WHERE INVENTORY_ID = " + InventoryId ;
				
			try
			{
				oComm.Connection = this.mConnNsdl;	
				oComm.CommandType = CommandType.Text;	
				oComm.CommandText = QueryString;				
				oComm.ExecuteNonQuery();
				oComm.CommandText = sUpdateQuery;				
				oComm.ExecuteNonQuery();	  
				return (true);
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Issue Slip Books " + ex.Message ;
				return(false) ;
			}
		}
		/// <summary>
		/// Updates LOCATION_SLIP_BOOK and NO_OF_BOOKS in SLIP_BOOK_INVENTORY
		/// </summary>
		/// <flow>
		/// set connection
		/// update SLIP_BOOK_INVENTORY set NO_OF_BOOKS_ISSUED = NO_OF_BOOKS_ISSUED - NO_OF_BOOKS(of original record from LOCATION_SLIP_BOOKS) 
		/// update LOCATION_SLIP_BOOKS table with new details
		/// update SLIP_BOOK_INVENTORY set NO_OF_BOOKS_ISSUED = NO_OF_BOOKS_ISSUED + NO_OF_BOOKS(of updated record from LOCATION_SLIP_BOOKS) 
		/// handle exceptions 
		/// return bool value
		/// </flow>
		/// <param name="InventoryId"></param>
		/// <param name="SlipSeries"></param>
		/// <param name="FromSlipNo"></param>
		/// <param name="ToSlipNo"></param>
		/// <param name="NoOfBooks"></param>
		/// <param name="LocationId"></param>
		/// <param name="OldFromSlip"></param>
		/// <param name="ModifiedBy"></param>
		/// <returns>bool</returns>
		public bool UpdateSlipBookLocations(int InventoryId,string SlipSeries,string FromSlipNo,string ToSlipNo,int NoOfBooks,string LocationId,string OldFromSlip,string ModifiedBy)
		{
			
			SqlCommand oComm = new SqlCommand(); 

			

			string sUpdateQuery1 = "UPDATE SLIP_BOOK_INVENTORY SET NO_OF_BOOKS_ISSUED = "+
				"NO_OF_BOOKS_ISSUED - " + NoOfBooks + " WHERE INVENTORY_ID = " + InventoryId;
			
			string QueryString = "UPDATE LOCATION_SLIP_BOOKS "
			+" SET SLIP_SERIES = '" + SlipSeries + "',"
			+"	FROM_SLIP_NO = " + FromSlipNo + ","
			+"	TO_SLIP_NO = " + ToSlipNo + ","
			+"	NO_OF_BOOKS = "+NoOfBooks+","
			+"	LOCATION_ID ='"+LocationId+"',"
			+"	LAST_MODIFIED_BY ='"+ModifiedBy+"',"
			+"	LAST_MODIFIED_ON =  getdate() ,"
			+"	NO_OF_BOOKS_ISSUED = " + 0  
			+" WHERE INVENTORY_ID = "+ InventoryId + " and FROM_SLIP_NO = '" + OldFromSlip + "'" ;
			
			string sUpdateQuery2 = "UPDATE SLIP_BOOK_INVENTORY SET NO_OF_BOOKS_ISSUED = "+
				"NO_OF_BOOKS_ISSUED + " + NoOfBooks + " WHERE INVENTORY_ID = " + InventoryId;
			try
			{
				oComm.Connection = this.mConnNsdl;	
				oComm.CommandType = CommandType.Text;	
				oComm.CommandText = sUpdateQuery1;				
				oComm.ExecuteNonQuery();	  
 
				oComm.CommandText = QueryString;				
				oComm.ExecuteNonQuery();

				oComm.CommandText = sUpdateQuery2;				
				oComm.ExecuteNonQuery();	  
				return (true);
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Issue Slip Books " + ex.Message ;
				return(false) ;
			}
		}

		/// <summary>
		/// Inserts records for new issue in CLIENT_SLIP_BOOKS and updates NO_OF_BOOKS in LOCATION_SLIP_BOOKS
		/// </summary>
		/// <flow>
		/// set conection
		/// Create & init Insert Command
		/// Create & init Update Command
		/// execute commands
		/// handle exceptions
		/// </flow>
		/// <param name="InventoryId"></param>
		/// <param name="SlipSeries"></param>
		/// <param name="FromSlipNo"></param>
		/// <param name="ToSlipNo"></param>
		/// <param name="NoOfBooks"></param>
		/// <param name="ClientId"></param>
		/// <param name="IssuedBy"></param>
		/// <param name="RangeFromSlipNo">Range From No for updating details in LOCATION_SLIP_BOOKS</param>
		/// <returns>bool</returns>
		public bool IssueSlipBooksToClients(int InventoryId,string SlipSeries,string FromSlipNo,string ToSlipNo,int NoOfBooks,string ClientId,string IssueType,string IssuedBy,string RangeFromSlipNo,string RequisitionId,ref string RetError)
		{
			
			SqlCommand oComm = new SqlCommand(); 
			
			string TableCol = "INVENTORY_ID,SLIP_SERIES,FROM_SLIP_NO,TO_SLIP_NO,NO_OF_BOOKS,CLIENT_ID,ISSUE_TYPE,ISSUED_BY,ISSUED_ON,LAST_MODIFIED_BY,LAST_MODIFIED_ON,STATUS,REQUEST_NO";
			string TableVal = InventoryId+",'" + SlipSeries +"',"+ FromSlipNo + "," + ToSlipNo + ","+NoOfBooks+",'"+ClientId+"','"+IssueType +"','"+IssuedBy +"',getdate(),'"+IssuedBy +"',getdate(),1"  + ", '" + RequisitionId +"'"  ;
			string QueryString = "INSERT INTO CLIENT_SLIP_BOOKS (" + TableCol + ") VALUES (" + TableVal +")";								
			string sUpdateQuery = "UPDATE LOCATION_SLIP_BOOKS SET NO_OF_BOOKS_ISSUED = "+
				"NO_OF_BOOKS_ISSUED + " + NoOfBooks + " WHERE INVENTORY_ID = " + InventoryId +
				" AND From_slip_no = '"+ RangeFromSlipNo +"'";

			string QueryString1 = "UPDATE SLIP_BOOK_REQUISITION  SET BOOK_ISSUED = 'Y' WHERE REQUEST_NO = " + RequisitionId;

			string QryCheckIsBookIssued = "";
			
			QryCheckIsBookIssued = "SELECT BOOK_ISSUED FROM SLIP_BOOK_REQUISITION WHERE REQUEST_NO = " + RequisitionId;

			try
			{
				oComm.Connection = this.mConnNsdl;	
				oComm.CommandType = CommandType.Text;	
				string IsBookIssued = "";
				RetError ="";
				if(RequisitionId.Trim().Length > 0)
				{
					oComm.CommandText = QryCheckIsBookIssued;				
					IsBookIssued  = oComm.ExecuteScalar().ToString();	
			
					if(IsBookIssued.ToUpper() == "Y" )
					{
						RetError = "Slip is already issued to the client for specified Request No.";
						return false;
					}
				}
				oComm.CommandText = QueryString;				
				oComm.ExecuteNonQuery();	
				oComm.CommandText = sUpdateQuery;				
				oComm.ExecuteNonQuery();  
				if(RequisitionId.Trim().Length > 0)
				{
					oComm.CommandText = QueryString1;				
					oComm.ExecuteNonQuery();	
				}
				return (true);
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Issue Slip Books to Clients " + ex.Message ;
				return(false) ;
			}
		}
		
		public bool ValidateSlipRequestDetails
			(string InstCode, string ClientId ,string RequisitionId ,
			int TotalBooks ,string BookSize, ref string ReturnValue, 
			ref System.Data.DataTable ErrTable
			) 
		{
			SqlCommand oComm = null ;
			
			try
			{
				DataTable ErrTbl =new DataTable();

				oComm = new SqlCommand("ValidateSlipRequestDetails",this.mConnNsdl); 
				oComm.CommandType = CommandType.StoredProcedure;	

				oComm.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,2)); 
				oComm.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int));
				oComm.Parameters.Add(new SqlParameter("@RequisitionId",SqlDbType.Int));
				oComm.Parameters.Add(new SqlParameter("@pTotalBooks",SqlDbType.Int));
				oComm.Parameters.Add(new SqlParameter("@pBookSize",SqlDbType.Int));
				

				SqlParameter RetValue = new SqlParameter("@RetValue",SqlDbType.VarChar,6);
				RetValue.Direction  = ParameterDirection.Output; 
				oComm.Parameters.Add(RetValue);

				oComm.Parameters["@InstCode"].Value = InstCode.Trim();
				oComm.Parameters["@ClientId"].Value = System.Int32.Parse(ClientId.ToString().Trim());
				oComm.Parameters["@RequisitionId"].Value = System.Int32.Parse(RequisitionId.Trim().ToString());
				oComm.Parameters["@pTotalBooks"].Value = TotalBooks;
				oComm.Parameters["@pBookSize"].Value = System.Int32.Parse(BookSize.Trim().ToString());

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oComm);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;

				string RetVal = oComm.Parameters["@RetValue"].Value.ToString();

				if(RetVal.ToUpper() == "TRUE" )
				{
					return (true);
				}
				else
				{
					this.mLastError = "Failed to Save Record, Invalid Inputs ";
					return false;
				}
				
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message + ex.StackTrace;
				throw ex;
				return(false) ;

			}
			return true;
		}

		/// <summary>
		/// This function is for Add modify Client Slip Books
		/// </summary>
		/// <param name="INVENTORYID"></param>
		/// <param name="SLIPSERIES"></param>
		/// <param name="FromSlipNo"></param>
		/// <param name="ToSlipNo"></param>
		/// <param name="NoOfBooks"></param>
		/// <param name="Client_Id"></param>
		/// <param name="IssueType"></param>
		/// <param name="UserId"></param>
		/// <param name="RangeFromSlipNo"></param>
		/// <param name="RequisitionId"></param>
		/// <param name="OldFromSlipNo"></param>
		/// <param name="OP_MODE"></param>
		/// <param name="RETERROR"></param>
		/// <param name="ISSUE_ID"></param>
		/// <param name="ErrTable"></param>
		/// <returns></returns>

		public bool AddModifyClientSlipBooks
			(
			string INVENTORYID,string @SLIPSERIES,string FromSlipNo,string ToSlipNo,string NoOfBooks,string Client_Id,
			string IssueType,string UserId,string RangeFromSlipNo,string RequisitionId,string OldFromSlipNo,
            string OP_MODE, string Inst_code, DateTime IssueOn, ref string RETERROR, ref string ISSUE_ID, ref System.Data.DataSet ErrTable, string AddressConfirmation
			)
		{
			bool RetVal=false;
			try
			{
				DataSet ErrTbl =new DataSet();
				SqlConnection nwconnect = this.mConnNsdl;
				SqlCommand oCmdClientSlips = new SqlCommand("ADDMODIFYCLIENTSLIPBOOKS",nwconnect);
				oCmdClientSlips.CommandType = CommandType.StoredProcedure;
				
				oCmdClientSlips.Parameters.Add(new SqlParameter("@INVENTORYID",SqlDbType.VarChar,10));
				oCmdClientSlips.Parameters.Add(new SqlParameter("@SLIPSERIES",SqlDbType.VarChar,8));
				oCmdClientSlips.Parameters.Add(new SqlParameter("@FromSlipNo",SqlDbType.Decimal));
				oCmdClientSlips.Parameters.Add(new SqlParameter("@ToSlipNo",SqlDbType.Decimal));
				oCmdClientSlips.Parameters.Add(new SqlParameter("@NoOfBooks",SqlDbType.Int));
				oCmdClientSlips.Parameters.Add(new SqlParameter("@CLIENTID",SqlDbType.VarChar,16));
				oCmdClientSlips.Parameters.Add(new SqlParameter("@IssueType",SqlDbType.VarChar,2));
				oCmdClientSlips.Parameters.Add(new SqlParameter("@ISSUED_ON",SqlDbType.DateTime));
				oCmdClientSlips.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
				oCmdClientSlips.Parameters.Add(new SqlParameter("@RangeFromSlipNo",SqlDbType.Decimal));
				oCmdClientSlips.Parameters.Add(new SqlParameter("@RequisitionId",SqlDbType.Int));
				oCmdClientSlips.Parameters.Add(new SqlParameter("@OldFromSlipNo",SqlDbType.Decimal));
				oCmdClientSlips.Parameters.Add(new SqlParameter("@OP_ID",SqlDbType.VarChar,2));
				oCmdClientSlips.Parameters.Add(new SqlParameter("@INST_CODE",SqlDbType.VarChar,3));
                oCmdClientSlips.Parameters.Add(new SqlParameter("@Address_Confirmation", SqlDbType.VarChar, 5));
                

				SqlParameter outParameter = new SqlParameter("@RETERROR",SqlDbType.VarChar,10);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdClientSlips.Parameters.Add(outParameter);

				outParameter = new SqlParameter("@ISSUE_ID",SqlDbType.VarChar,10);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdClientSlips.Parameters.Add(outParameter);

				if(INVENTORYID.Trim()!="")
					oCmdClientSlips.Parameters["@INVENTORYID"].Value = System.Int64.Parse(INVENTORYID);
				else
					oCmdClientSlips.Parameters["@INVENTORYID"].Value = DBNull.Value;

				if(SLIPSERIES.Trim()!="")
					oCmdClientSlips.Parameters["@SLIPSERIES"].Value = SLIPSERIES;
				else
					oCmdClientSlips.Parameters["@SLIPSERIES"].Value = DBNull.Value;

				if(FromSlipNo.Trim()!="")
					oCmdClientSlips.Parameters["@FromSlipNo"].Value = System.Int64.Parse(FromSlipNo);
				else
					oCmdClientSlips.Parameters["@FromSlipNo"].Value = DBNull.Value;

				if(ToSlipNo.Trim()!="")
					oCmdClientSlips.Parameters["@ToSlipNo"].Value = System.Int64.Parse(ToSlipNo);
				else
					oCmdClientSlips.Parameters["@ToSlipNo"].Value = DBNull.Value;

				if(NoOfBooks.Trim()!="")
					oCmdClientSlips.Parameters["@NoOfBooks"].Value = System.Int64.Parse(NoOfBooks);
				else
					oCmdClientSlips.Parameters["@NoOfBooks"].Value = DBNull.Value;

				if(Client_Id.Trim()!="")
					oCmdClientSlips.Parameters["@CLIENTID"].Value = Client_Id.Trim();
				else
					oCmdClientSlips.Parameters["@CLIENTID"].Value = DBNull.Value;

			
				if(IssueType.Trim()!="")
					oCmdClientSlips.Parameters["@IssueType"].Value = IssueType;
				else
					oCmdClientSlips.Parameters["@IssueType"].Value = DBNull.Value;

				if(IssueOn==DateTime.MinValue)
					oCmdClientSlips.Parameters["@ISSUED_ON"].Value = DBNull.Value;
				else
					oCmdClientSlips.Parameters["@ISSUED_ON"].Value = IssueOn;

				if(UserId.Trim()!="")
					oCmdClientSlips.Parameters["@UserId"].Value = UserId;
				else
					oCmdClientSlips.Parameters["@UserId"].Value = DBNull.Value;

				if(RangeFromSlipNo.Trim()!="")
					oCmdClientSlips.Parameters["@RangeFromSlipNo"].Value = System.Int64.Parse(RangeFromSlipNo);
				else
					oCmdClientSlips.Parameters["@RangeFromSlipNo"].Value = DBNull.Value;

				if(RequisitionId.Trim()!="")
					oCmdClientSlips.Parameters["@RequisitionId"].Value = System.Int64.Parse(RequisitionId);
				else
					oCmdClientSlips.Parameters["@RequisitionId"].Value = DBNull.Value;

				if(OldFromSlipNo.Trim()!="")
					oCmdClientSlips.Parameters["@OldFromSlipNo"].Value = System.Int64.Parse(OldFromSlipNo);
				else
					oCmdClientSlips.Parameters["@OldFromSlipNo"].Value = DBNull.Value;
                
                
                if (AddressConfirmation != null && AddressConfirmation != "")
                    oCmdClientSlips.Parameters["@Address_Confirmation"].Value = AddressConfirmation;
				else
                    oCmdClientSlips.Parameters["@Address_Confirmation"].Value = DBNull.Value;
                    
				
				oCmdClientSlips.Parameters["@OP_ID"].Value = OP_MODE;
				oCmdClientSlips.Parameters["@INST_CODE"].Value = Inst_code;
               

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientSlips);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				ISSUE_ID=oCmdClientSlips.Parameters["@ISSUE_ID"].Value.ToString();
				if(oCmdClientSlips.Parameters["@RETERROR"].Value.ToString()=="TRUE")
					RetVal=true;
				else
					RetVal=false;

			}
			catch(Exception ex)
			{
				this.mLastError =ex.Message+ex.StackTrace;
				throw ex;
				RetVal=false;
			}
			return RetVal;
		}

		/// <summary>
		/// Updates CLIENT_SLIP_BOOKS and NO_OF_BOOKS in LOCATION_SLIP_BOOKS
		/// </summary>
		/// <flow>
		/// set connection
		/// update LOCATION_SLIP_BOOKS set NO_OF_BOOKS_ISSUED = NO_OF_BOOKS_ISSUED - NO_OF_BOOKS(of original record from CLIENT_SLIP_BOOKS) 
		/// update CLIENT_SLIP_BOOKS table with new details
		/// update LOCATION_SLIP_BOOKS set NO_OF_BOOKS_ISSUED = NO_OF_BOOKS_ISSUED + NO_OF_BOOKS(of updated record from CLIENT_SLIP_BOOKS) 
		/// handle exceptions 
		/// return bool value
		/// </flow>
		/// <param name="InventoryId"></param>
		/// <param name="SlipSeries"></param>
		/// <param name="FromSlipNo"></param>
		/// <param name="ToSlipNo"></param>
		/// <param name="NoOfBooks"></param>
		/// <param name="ClientId"></param>
		/// <param name="OldFromSlip"></param>
		/// <param name="RangeFromSlipNo"></param>
		/// <param name="ModifiedBy"></param>
		/// <returns></returns>
		public bool UpdateSlipBookClient(int InventoryId,string SlipSeries,string FromSlipNo,string ToSlipNo,int NoOfBooks,string ClientId,string IssueType,string OldFromSlip,string RangeFromSlipNo,string ModifiedBy, string RequisitionId)
		{
			
			SqlCommand oComm = new SqlCommand(); 
			

			string QryGetNoOfBooks = "";
			QryGetNoOfBooks = "SELECT NO_OF_BOOKS FROM SLIP_BOOK_REQUISITION WHERE REQUEST_NO = " + RequisitionId;


			string sUpdateQuery1 = "UPDATE LOCATION_SLIP_BOOKS SET NO_OF_BOOKS_ISSUED = "+
				"NO_OF_BOOKS_ISSUED - (" + 
					" select NO_OF_BOOKS from CLIENT_SLIP_BOOKS "+
					" WHERE INVENTORY_ID = "+ InventoryId + 
					" and SLIP_SERIES = '" + SlipSeries + "'" +
					" and FROM_SLIP_NO = " + OldFromSlip + 
				 ") WHERE INVENTORY_ID = " + InventoryId +
				" and FROM_SLIP_NO ='"+RangeFromSlipNo + "'";
			
			string QueryString = "UPDATE CLIENT_SLIP_BOOKS "
				+" SET SLIP_SERIES = '" + SlipSeries + "',"
				+"	FROM_SLIP_NO = " + FromSlipNo + ","
				+"	TO_SLIP_NO = " + ToSlipNo + ","
				+"	NO_OF_BOOKS = "+NoOfBooks+","
				+"	CLIENT_ID ='"+ClientId+"',"
				+"	ISSUE_TYPE ='"+IssueType +"',"
				+"  REQUEST_NO = '"+ RequisitionId.Trim() + "',"
				+"	LAST_MODIFIED_BY ='"+ModifiedBy+"',"
				+"	LAST_MODIFIED_ON =  getdate() "
				+" WHERE INVENTORY_ID = "+ InventoryId + " and FROM_SLIP_NO = '" + OldFromSlip + "'" ;
			
			string sUpdateQuery2 = "UPDATE LOCATION_SLIP_BOOKS SET NO_OF_BOOKS_ISSUED = "+
				"NO_OF_BOOKS_ISSUED + " + NoOfBooks + " WHERE INVENTORY_ID = " + InventoryId +
				" and FROM_SLIP_NO ='"+RangeFromSlipNo + "'";
			
			try
			{
				oComm.CommandText = QryGetNoOfBooks;				
				//int NO_OF_BOOKS ;
				//NO_OF_BOOKS = System.Int32.Parse(oComm.ExecuteScalar().ToString());	
				//NO_OF_BOOKS = (int32) oComm.ExecuteScalar();
				/*if(NoOfBooks > NO_OF_BOOKS )
				{
					return false;
				}*/

				oComm.Connection = this.mConnNsdl;	
				oComm.CommandType = CommandType.Text;	
				oComm.CommandText = sUpdateQuery1;				
				oComm.ExecuteNonQuery();	  
 
				oComm.CommandText = QueryString;				
				oComm.ExecuteNonQuery();

				oComm.CommandText = sUpdateQuery2;				
				oComm.ExecuteNonQuery();	  
				return (true);
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Issue Slip Books " + ex.Message+ex.StackTrace ;
				return(false) ;
			}
		}

		/// <summary>
		/// Transfers Slip Books from one location to another with the help of SP [TransferLocationSlipbooks]
		/// </summary>
		/// <flow>
		/// Logic in SP:
		///		checks for multiuser access
		///		check for availability if books for transfer from the given range of slips
		///		updates the location_slip_book inserts a record with new location details and 
		///		modifies the original record by updating book range
		///		returns a flag
		///			flag values:- 0 : successful transfer 1:error multiuser check
		///	
		///	set Connection
		///	create and init Command objects with SP [TransferLocationSlipbooks] as CommandText
		///	set command parameters
		///	execute command
		///	capture return value
		///	if returnvalue = 0 
		///		mLastError = "successful Transfer"
		///		return false
		///	else if returnvalue = 1 
		///		mLastError = "error multiuser check"
		///		return false
		///	else 
		///		"unknown error"
		///		return false
		/// </flow>
		/// <param name="InventoryId">Inventory Id</param>
		/// <param name="SlipSeries">Slip Series</param>
		/// <param name="OldFromSlipNo">Original From slip No before Transfer</param>
		/// <param name="OldToSlipNo">Original To slip No before Transfer</param>
		/// <param name="FromSlipNo">Slip No From which books to be transferd</param>
		/// <param name="ToSlipNo">Slip No To which books to be transferd</param>
		/// <param name="LocationId">Location Id (Transfer To)</param>
		/// <param name="IssuedBy">User who transfers books</param>
		/// <param name="TIMESTAMP">TimeStamp Last modifies DateTime for Multiuser check</param>
		/// <returns></returns>
		public bool TransferSlipBooks(int InventoryId,string SlipSeries,string OldFromSlipNo ,string OldToSlipNo ,
		string FromSlipNo ,	string ToSlipNo ,string LocationId ,string IssuedBy ,System.DateTime TIMESTAMP) 
		{
			SqlCommand oComm = null ;
			
			try
			{
				oComm = new SqlCommand("TransferLocationSlipbooks",this.mConnNsdl); 
				oComm.CommandType = CommandType.StoredProcedure;	

				oComm.Parameters.Add(new SqlParameter("@INVENTORY_ID",SqlDbType.Int)); 
				oComm.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				oComm.Parameters.Add(new SqlParameter("@OldFromSlipNo",SqlDbType.VarChar,20));
				oComm.Parameters.Add(new SqlParameter("@OldToSlipNo",SqlDbType.VarChar,20));
				oComm.Parameters.Add(new SqlParameter("@FromSlipNo",SqlDbType.VarChar,20));
				oComm.Parameters.Add(new SqlParameter("@ToSlipNo",SqlDbType.VarChar,20));
				oComm.Parameters.Add(new SqlParameter("@LocationId",SqlDbType.VarChar,50));
				oComm.Parameters.Add(new SqlParameter("@IssuedBy",SqlDbType.VarChar,8));
				oComm.Parameters.Add(new SqlParameter("@TIMESTAMP",SqlDbType.DateTime));


				SqlParameter ReturnVal = new SqlParameter("@ReturnVal",SqlDbType.Int);
				ReturnVal.Direction  = ParameterDirection.ReturnValue ; 
				oComm.Parameters.Add(ReturnVal);

				oComm.Parameters["@INVENTORY_ID"].Value = InventoryId;
				oComm.Parameters["@SlipSeries"].Value = SlipSeries;
				oComm.Parameters["@OldFromSlipNo"].Value = OldFromSlipNo;
				oComm.Parameters["@OldToSlipNo"].Value = OldToSlipNo;
				oComm.Parameters["@FromSlipNo"].Value = FromSlipNo;
				oComm.Parameters["@ToSlipNo"].Value = ToSlipNo;
				oComm.Parameters["@LocationId"].Value = LocationId;
				oComm.Parameters["@IssuedBy"].Value = IssuedBy;
				oComm.Parameters["@TIMESTAMP"].Value = TIMESTAMP;
				oComm.ExecuteNonQuery();	
				int RetVal = (int)oComm.Parameters["@ReturnVal"].Value;

				if(RetVal == 0 )
				{
				this.mLastError = "SlipBooks with Series ["+SlipSeries +"] From Slip No ["+FromSlipNo +" ] To Slip No ["+ToSlipNo +"] Transfered successfully to Location ["+ LocationId+"]";
				return (true);
				}
				else if(RetVal == 1)
				{
				this.mLastError = "This Record is modified by some else. please reload Data";
				return (false);
				}
				else
				{
				this.mLastError = "Failed To Transfer Slipbooks.";
				return (false);
				}
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to Transfer Slip Books " + ex.Message ;
				return(false) ;
			}
		}

		/// <summary>
		/// This function checks if slip no exists in inventory or not
		/// </summary>
		/// <param name="sSlipNo">Slip no to check</param>
		/// <returns>returns true if slip exists in SLIP_BOOK_INVENTORY</returns>
		public bool IsSlipExist(string sSlipNo)
		{
			return (IsSlipExist(sSlipNo,"ALL"));
		}
		public bool IsSlipExist(string sSlipNo,string sInstructionCode)
		{
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{
				
				if (sInstructionCode.Trim() == "ALL" ) 
				{
					oComm.CommandText = "SELECT COUNT(*) AS COUNT1 FROM SLIP_BOOK_INVENTORY WHERE '"
					+ sSlipNo  + "' BETWEEN FROM_SLIP_NO AND TO_SLIP_NO ";
				}
				else
				{
					oComm.CommandText = "SELECT COUNT(*) AS COUNT1 FROM SLIP_BOOK_INVENTORY WHERE '"
						+ sSlipNo  + "' BETWEEN FROM_SLIP_NO AND TO_SLIP_NO AND INST_CODE = '" + sInstructionCode.ToString().Trim() + "'";
				}
				oComm.Connection = this.mConnNsdl; 
				int count = System.Int32.Parse(oComm.ExecuteScalar().ToString());
				if (count > 0) 
				{
					retVal = true;
				}
				else
				{
					retVal = false;
				}
			}
			catch(Exception ex)
			{
				retVal = false;
				this.mLastError = ex.Message;
			}
			oComm.Dispose(); 
			return(retVal); 
		}
		public bool IsSlipReleased(string sSlipNo,string sInstructionCode)
		{
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{
				oComm.CommandText = "SELECT COUNT(*) AS COUNT1 FROM CLIENT_SLIP_BOOKS " 
					+" WHERE  '" + sSlipNo.Trim() +  "' BETWEEN FROM_SLIP_NO AND TO_SLIP_NO "
					+" and status = 2 ";
				oComm.Connection = this.mConnNsdl; 

				int count = System.Int32.Parse(oComm.ExecuteScalar().ToString());
				if (count > 0) 
				{
					retVal = true;
				}
				else
				{
					retVal = false;
				}
			}
			catch(Exception ex)
			{
				retVal = false;
				this.mLastError = ex.Message;
			}
			oComm.Dispose(); 
			return(retVal); 
		}
		/// <summary>
		/// This function checks if slip is marked as lost or not
		/// </summary>
		/// <param name="sSlipNo">Slip no to check</param>
		/// <returns>returns true if slip exist in LOST_SLIPS</returns>
		public bool IsSlipLost(string sSlipNo)
		{
			return(IsSlipLost(sSlipNo,"ALL"));
		}
		public bool IsSlipLost(string sSlipNo,string sInstructionCode)
		{
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{			
				
				if (sInstructionCode.Trim() == "ALL")
				{
					oComm.CommandText = "SELECT COUNT(*) AS COUNT1 FROM LOST_SLIPS WHERE '"
						+ sSlipNo  + "' BETWEEN FROM_SLIP_NO AND TO_SLIP_NO ";
				}
				else
				{
					oComm.CommandText = "SELECT COUNT(*) AS COUNT1 FROM LOST_SLIPS WHERE '"
						+ sSlipNo  + "' BETWEEN FROM_SLIP_NO AND TO_SLIP_NO AND INST_CODE = '" + sInstructionCode.ToString().Trim() + "'";
				}
				
				oComm.Connection = this.mConnNsdl; 
				int count = System.Int32.Parse(oComm.ExecuteScalar().ToString());
				if (count > 0) 
				{
					retVal = true;
				}
				else
				{
					retVal = false;
				}
			}
			catch(Exception ex)
			{
				retVal = false;
				this.mLastError = ex.Message;
			}
			oComm.Dispose(); 
			return(retVal); 
		}
		/// <summary>
		/// this function checks weather the given range of slips can be marked as lost or not,
		/// it calls the stored procedures for the validation
		/// the stored procedures indeed checks for weather
		///	1)  The range of slips or any slip from the range is marked as lost 
		///	2)  The range of slips or any slip from the range is used for instructions 
		///	3)  The range of slips or any slip from the range is created and authorized in inventory
		///	store procedure returns list of error and return value 0 or 1 
		///	0 is true , 1 is false
		/// on errors, capture errors in DataTable 
		/// <flow>
		/// init db connection 
		/// init command (sp ValidateLostSlipRange)
		/// init DataTable
		/// Set Parameters for command
		/// execute command using dataadapter
		/// SqlDataAdapter oDbAdptr = new SqlDataAdapter(oComm);			
		/// oDbAdptr.Fill(ErrTbl);
		/// ErrTable=ErrTbl;
		/// prcRetVal = (int) oComm.Parameters["@RET_VALUE"].Value;
		/// if(prcRetVal == 0)
		///		retVal = true;
		/// else
		///		retVal = false;
		/// </flow>
		/// </summary>
		/// <param name="sInstCode">Instruction code</param>
		/// <param name="sSlipSeries">Slip Series</param>
		/// <param name="sFromSlipNo">From Slip No</param>
		/// <param name="sToSlipNo">To Slip No</param>
		/// <param name="ErrTable">Data table for Errors( is a reference parameter)  </param>
		/// <returns>bool</returns>
		public bool ValidateLostSlipRange(string sInstCode,string sSlipSeries,string sFromSlipNo, string sToSlipNo,string sClientId, ref DataTable ErrTable,string Mode)
		{

			bool retVal = false;
			int prcRetVal;
			System.Data.SqlClient.SqlCommand oComm = null;  
			DataTable ErrTbl =new DataTable();
			try
			{
				SqlConnection nwconnect = this.mConnNsdl;
				oComm = new SqlCommand("ValidateLostSlipRange",nwconnect);
				oComm.CommandType = CommandType.StoredProcedure;
				
				oComm.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,8));
				oComm.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,8));
				oComm.Parameters.Add(new SqlParameter("@FromSlipNo",SqlDbType.VarChar,20));
				oComm.Parameters.Add(new SqlParameter("@ToSlipNo",SqlDbType.VarChar,20));
				oComm.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.VarChar,20));
				oComm.Parameters.Add(new SqlParameter("@Mode",SqlDbType.VarChar,10));

				
				SqlParameter RetParam = new SqlParameter("@RET_VALUE",SqlDbType.Int);
				RetParam.Direction = ParameterDirection.ReturnValue; 
				oComm.Parameters.Add(RetParam);
			
				oComm.Parameters["@Mode"].Value = Mode;
				oComm.Parameters["@InstCode"].Value = sInstCode;
				oComm.Parameters["@SlipSeries"].Value = sSlipSeries;
				oComm.Parameters["@FromSlipNo"].Value = sFromSlipNo;
				oComm.Parameters["@ToSlipNo"].Value = sToSlipNo;
				if(sClientId.Length==0)
				{
					oComm.Parameters["@ClientId"].Value = DBNull.Value;
				}
				else
				{
					oComm.Parameters["@ClientId"].Value = sClientId;
				}

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oComm);			
				oDbAdptr.Fill(ErrTbl);
				ErrTable=ErrTbl;
				prcRetVal = (int) oComm.Parameters["@RET_VALUE"].Value;
				
				if(prcRetVal == 0)
				{
					this.mLastError = "Record Saved Successfully";
					retVal = true;
				}
				else
				{
					this.mLastError = "Failed to Save Record Invalid Inputs ";
					retVal = false;
				}
				
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message; 
				retVal = false;
			}
			return (retVal);
		}

		public bool DeleteLostSlips(string sInstCode,string sSlipSeries,string sFromSlipNo)
		{
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm = null;  
			try
			{
				
				oComm = new System.Data.SqlClient.SqlCommand();
				oComm.CommandText = " DELETE FROM LOST_SLIPS WHERE "
								  + " SLIP_SERIES = @SLIP_SERIES AND FROM_SLIP_NO = @FROM_SLIP_NO AND INST_CODE = @INST_CODE "; 

				System.Data.SqlClient.SqlParameter oParam;
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@SLIP_SERIES";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				oParam.Value = sSlipSeries; 				
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@FROM_SLIP_NO";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 20;
				oParam.Value = sFromSlipNo; 				
				oComm.Parameters.Add(oParam); 
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@INST_CODE";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 10;
				oParam.Value = sInstCode; 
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
			return (retVal);
		}

		/// <summary>
		/// This function enters a record in LOST_SLIP.
		/// </summary>
		/// <param name="sInstCode">Instruction code</param>
		/// <param name="sFromSlipNo">From slip no</param>
		/// <param name="sToSlipNo"> Ro Slip no</param>
		/// <param name="Remarks"> Remarks</param>
		/// <param name="MarkedBy">user who marked slips as lost</param>
		/// <returns>bool</returns>
		public bool UpdateLostSlips(string sInstCode,string sSlipSeries,string sFromSlipNo, string sToSlipNo, 
				string sClientId, string Remarks, string oldSlipSeries,
				string oldFromSlipNo,string oldInstCode,int REASON)
		{
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm = null;  
			try
			{
				oComm = new System.Data.SqlClient.SqlCommand();
					oComm.CommandText = "UPDATE LOST_SLIPS"
					+ " set INST_CODE=@INST_CODE, "
					+ " SLIP_SERIES=@SLIP_SERIES, "
					+ " FROM_SLIP_NO=@FROM_SLIP_NO, "
					+ " TO_SLIP_NO=@TO_SLIP_NO, "
					+ " CLIENT_ID=@CLIENT_ID, "
					+ " REMARKS=@REMARKS ,"
					+ " REASON=@REASON"
					+ " where "
					+ " SLIP_SERIES = @OLDSLIP_SERIES and FROM_SLIP_NO = @OLDFROM_SLIP_NO and INST_CODE = @OLDINST_CODE ";


				System.Data.SqlClient.SqlParameter oParam;
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@SLIP_SERIES";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				oParam.Value = sSlipSeries; 				
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@FROM_SLIP_NO";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 20;
				oParam.Value = sFromSlipNo; 				
				oComm.Parameters.Add(oParam); 
				
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@REASON";
				oParam.SqlDbType = System.Data.SqlDbType.Int;				
				oParam.Value = REASON; 				
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@TO_SLIP_NO";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 20;
				oParam.Value = sToSlipNo; 				
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@CLIENT_ID";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 20;
				if(sClientId=="")
                    oParam.Value = DBNull.Value; 				
				else
					oParam.Value = sClientId; 				
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@REMARKS";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 50;
				oParam.Value = Remarks; 				
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@INST_CODE";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 10;
				oParam.Value = sInstCode; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@OLDSLIP_SERIES";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				oParam.Value = oldSlipSeries; 
				oComm.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@OLDFROM_SLIP_NO";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 20;
				oParam.Value = oldFromSlipNo; 
				oComm.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@OLDINST_CODE";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 10;
				oParam.Value = oldInstCode; 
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
			return (retVal);
		}
		

		/// <summary>
		/// This function enters a record in LOST_SLIP.
		/// </summary>
		/// <param name="sInstCode">Instruction code</param>
		/// <param name="sFromSlipNo">From slip no</param>
		/// <param name="sToSlipNo"> Ro Slip no</param>
		/// <param name="Remarks"> Remarks</param>
		/// <param name="MarkedBy">user who marked slips as lost</param>
		/// <returns>bool</returns>
		public bool MarkLostSlips(string sInstCode,string sSlipSeries,string sFromSlipNo, string sToSlipNo, string sClientId, string Remarks, string MarkedBy,int REASON)
		{
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm = null;  
			try
			{
				oComm = new System.Data.SqlClient.SqlCommand();
				oComm.CommandText = "INSERT INTO LOST_SLIPS " 
					+ "(INST_CODE, SLIP_SERIES,FROM_SLIP_NO, TO_SLIP_NO, CLIENT_ID, REMARKS, MARKED_BY ,REASON)"
					+" VALUES (@INST_CODE,@SLIP_SERIES, @FROM_SLIP_NO, @TO_SLIP_NO, @CLIENT_ID, @REMARKS, @MARKED_BY ,@REASON)";
				
				System.Data.SqlClient.SqlParameter oParam;
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@SLIP_SERIES";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				oParam.Value = sSlipSeries; 				
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@FROM_SLIP_NO";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 20;
				oParam.Value = sFromSlipNo; 				
				oComm.Parameters.Add(oParam); 
				
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@TO_SLIP_NO";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 20;
				oParam.Value = sToSlipNo; 				
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@CLIENT_ID";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 20;
				if(sClientId=="")
                    oParam.Value = DBNull.Value; 				
				else
					oParam.Value = sClientId; 				
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@REMARKS";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 50;
				oParam.Value = Remarks; 				
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@INST_CODE";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 10;
				oParam.Value = sInstCode; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@MARKED_BY";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 8;
				oParam.Value = MarkedBy; 
				oComm.Parameters.Add(oParam); 	

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@REASON";
				oParam.SqlDbType = System.Data.SqlDbType.Int;				
				oParam.Value = REASON; 				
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
			return (retVal);
		}
		
		/// <summary>
		///  This Function will Be called in case of 75% block case only
		/// </summary>
		/// <param name="Client_ID"></param>
		/// <param name="Inst_Code"></param>
		/// <param name="Remarks"></param>
		/// <param name="UserID"></param>
		/// <param name="ErrDesc"></param>
		/// <returns></returns>
		public bool MarkLostSlipsInBulk(string Client_ID,string Inst_Code,string Remarks,string UserID,ref string ErrDesc)
		{
			
			try
			{  
				SqlCommand oComm = new SqlCommand("MARKLOASTSLIPS_BULK",mConnNsdl); 
				oComm.CommandType = CommandType.StoredProcedure;
				oComm = Util.SetTimeOut(oComm);  

				oComm.Parameters.Add(new SqlParameter("@CLIENT_ID",SqlDbType.VarChar,8));
				oComm.Parameters.Add(new SqlParameter("@INST_CODE",SqlDbType.VarChar,3));
				oComm.Parameters.Add(new SqlParameter("@REMARKS",SqlDbType.VarChar,50));
				oComm.Parameters.Add(new SqlParameter("@USERID",SqlDbType.VarChar,8));
				
				SqlParameter outParameter = new SqlParameter("@ReturnValue",SqlDbType.VarChar,5);
				outParameter.Direction = ParameterDirection.Output; 
				oComm.Parameters.Add(outParameter);


				SqlParameter outParameter1 = new SqlParameter("@ErrorDescription",SqlDbType.VarChar,500);
				outParameter1.Direction = ParameterDirection.Output; 
				oComm.Parameters.Add(outParameter1);


				oComm.Parameters["@CLIENT_ID"].Value = Client_ID;
				oComm.Parameters["@INST_CODE"].Value = Inst_Code;
				oComm.Parameters["@REMARKS"].Value = Remarks.Trim();
				oComm.Parameters["@USERID"].Value = UserID.Trim();

				DataSet ds=new DataSet ();	
				System.Data.SqlClient.SqlDataAdapter oDataAdap =new System.Data.SqlClient.SqlDataAdapter(oComm);  							
				oDataAdap.Fill(ds);	

				string RetValue = oComm.Parameters["@ReturnValue"].Value.ToString();
				ErrDesc = oComm.Parameters["@ErrorDescription"].Value.ToString();

				if(RetValue.ToUpper()=="FALSE")
                    return false;
				else
					return true;
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to delete Entry " + ex.Message ;
				return(false) ;
			}
		}

		/// <summary>
		/// This function checks slip no in INWARD_SLIP to check if that slip is used or not
		/// </summary>
		/// <param name="sSlipNo"> Slip no to check</param>
		/// <returns> true if slip no is used else false throws an exception</returns>
		public bool IsSlipsUsed(string sSlipNo)
		{
			return(IsSlipUsed(sSlipNo,"ALL",0));
		}
		public bool IsSlipUsed(string sSlipNo,string sInstructionCode,int sClientId)
		{
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{
				
				if (sInstructionCode.Trim() == "ALL")
				{
					oComm.CommandText = "SELECT COUNT(*) AS COUNT1 FROM INWARD_SLIPS WHERE SLIP_NO = '"
						+ sSlipNo  + "'";
				}
				else if(sInstructionCode.Trim() == "GN")
				{
					oComm.CommandText = "SELECT COUNT(*) AS COUNT1 FROM INWARD_SLIPS WHERE SLIP_NO = '"
						+ sSlipNo  + "' AND INST_CODE <> 'A'" ;
				}
				else if(sInstructionCode.Trim() == "GD")
				{
					oComm.CommandText = "SELECT COUNT(*) AS COUNT1 FROM INWARD_SLIPS WHERE SLIP_NO = '"
						+ sSlipNo  + "' AND INST_CODE in ('D','E','H')" ;
				}
				else
				{
					oComm.CommandText = "SELECT COUNT(*) AS COUNT1 FROM INWARD_SLIPS WHERE SLIP_NO = '"
						+ sSlipNo  + "' AND INST_CODE = '" + sInstructionCode.ToString().Trim() + "'" ;
				}
				if (sClientId > 0)
				{
					oComm.CommandText = oComm.CommandText + " AND CLIENT_ID <> " + sClientId;
				}

				oComm.Connection = this.mConnNsdl; 
				int count = System.Int32.Parse(oComm.ExecuteScalar().ToString());
				if (count > 0) 
				{
					retVal = true;
				}
				else
				{
					retVal = false;
				}
			}
			catch(Exception ex)
			{
				retVal = false;
				this.mLastError = ex.Message;
			}
			oComm.Dispose(); 
			return(retVal); 
		}


		public bool IsDuplicateSlipSerialNo(string sSlipNo,int SlipSrNo,string sInstType)
		{
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			string QueryString="";
			switch(sInstType)
			{
				case eDPBOS.NSDL.Instruction.InstructionCodes.ACCOUNT_TRANSFER:
				{
					QueryString= "SELECT COUNT(*) FROM ACCOUNT_TRANSFER "
					+ " WHERE SLIP_NO ='" + sSlipNo + "' AND SLIP_SR_NO ="+ SlipSrNo
					+ " AND BO_STATUS!= " + eDPBOS.NSDL.AccountManager.CANCELLED_AT_BO;
					break;
				}
				case eDPBOS.NSDL.Instruction.InstructionCodes.DELIVERY_OUT:
				{
					QueryString= "SELECT COUNT(*) FROM DELIVERY_OUT "
						+ " WHERE SLIP_NO ='" + sSlipNo + "' AND SLIP_SR_NO ="+ SlipSrNo
						+ " AND BO_STATUS!= " + eDPBOS.NSDL.AccountManager.CANCELLED_AT_BO;
					break;
				}

			}

			try
			{
				oComm.CommandText = QueryString;
				oComm.Connection = this.mConnNsdl; 
				int count = System.Int32.Parse(oComm.ExecuteScalar().ToString());
				if (count > 0) 
				{
					retVal = true;
				}
				else
				{
					retVal = false;
				}
			}
			catch(Exception ex)
			{
				retVal = false;
				this.mLastError = ex.Message;
			}
			oComm.Dispose(); 
			return(retVal); 
		}

		/// <summary>
		/// This function checks slip no range in INWARD_SLIP to check if that slip is used or not
		/// </summary>
		/// <param name="sFromSlipNo"> From Slip no to check</param>
		/// <param name="sToSlipNo"> To Slip no to check</param>
		/// <returns> true if any slip no is used else false throws an exception</returns>
		public bool IsSlipsUsed(string sInstCode,string sSlipSeries,string sFromSlipNo, string sToSlipNo)
		{
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm;  			
			try
			{
				oComm = new System.Data.SqlClient.SqlCommand();
				oComm.CommandText = "SELECT COUNT(*) AS COUNT1 FROM INWARD_SLIPS "
					+" WHERE SLIP_SERIES = '"+sSlipSeries +"' AND SLIP_NO BETWEEN "
					+ sFromSlipNo  + " AND " + sToSlipNo +"";
				if(sInstCode.ToUpper() == "GN")
				{
					oComm.CommandText += " AND INST_CODE <> 'A'";
				}
				else if(sInstCode.ToUpper() == "GD")
				{
					oComm.CommandText += " AND INST_CODE in ('D','E','H')";
					
				}
				else
				{
					oComm.CommandText += " AND INST_CODE = '"+sInstCode+"'";
				}
				
				oComm.Connection = this.mConnNsdl; 
				int count = System.Int32.Parse(oComm.ExecuteScalar().ToString());
				if (count > 0) 
				{
					retVal = true;
				}
				else
				{
					retVal = false;
				}
			}
			catch(Exception ex)
			{
				retVal = false;
				throw(ex);
			}
			oComm.Dispose(); 
			return(retVal); 
		}
		/// <summary>
		/// This function gets the client ID for the given slip no 
		/// </summary>
		/// <param name="sSlipNo"> Slip no to check</param>
		/// <param name="sInstructionCode"> Instruction Code</param>
		/// <returns> client id if slip no found else blank string </returns>
		public bool checkSlipClient(string sSlipNo, int sClientID,string sInstructionCode)
		{
			bool retVal= false;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{
				oComm.CommandText = "SELECT COUNT(*) as COUNT1 FROM CLIENT_SLIP_BOOKS C, SLIP_BOOK_INVENTORY S "
						+ " WHERE S.INVENTORY_ID = C.INVENTORY_ID AND '" + sSlipNo  + "'" 
						+ " BETWEEN C.FROM_SLIP_NO AND C.TO_SLIP_NO AND INST_CODE = '" + sInstructionCode.ToString().Trim() + "'" 
						+ " AND CLIENT_ID = " + sClientID ;
				oComm.Connection = this.mConnNsdl; 
				int count = System.Int32.Parse(oComm.ExecuteScalar().ToString());
				if (count > 0) 
				{
					retVal = true;
				}
				else
				{
					retVal = false;
				}
				this.mLastError = "";
			}
			catch(Exception ex)
			{
				retVal = false;
				this.mLastError = ex.Message;
			}
			oComm.Dispose(); 
			return(retVal); 
		}
		
		/// <summary>
		/// not in use
		/// </summary>
		/// <param name="sSlipNo"></param>
		/// <param name="sInstructionCode"></param>
		/// <returns></returns>
		public bool CheckInstrunctionCount(string sSlipNo,string sInstructionCode)
		{
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm;  			
			oComm = new System.Data.SqlClient.SqlCommand();
			try
			{
	
				oComm.CommandText = "SELECT CASE WHEN ACTUAL_INST_PUNCHED < INST_COUNT THEN 'TRUE' ELSE 'FALSE' END FROM INWARD_SLIPS "+
					" WHERE SLIP_NO = '"+ sSlipNo  + "'" ;
				
				oComm.Connection = this.mConnNsdl; 
				string ReturnValue = oComm.ExecuteScalar().ToString();
				if ( ReturnValue.ToUpper() == "TRUE") 
				{
					retVal = true;
				}
				else
				{
					retVal = false;
				}
			}
			catch(Exception ex)
			{
				retVal = false;
				this.mLastError = ex.Message;
			}
			oComm.Dispose(); 
			return(retVal); 
		}

		/// <summary>
		/// Deletes client slip book entry from CLIENT_SLIP_BOOKS and Adds the count the NO_OF_SLIPS_USED in LOCATION_SLIP_BOOKS
		/// <flow>
		/// create Delete command
		/// create Update command
		///	Queries
		/// DeleteQuery = "DELETE CLIENT_SLIP_BOOKS WHERE FROM_SLIP_NO = '"+FromSlipNo+"'";								
		/// sUpdateQuery = "UPDATE LOCATION_SLIP_BOOKS SET NO_OF_BOOKS_ISSUED = "+
		///	"NO_OF_BOOKS_ISSUED - " + NoOfBooks + " WHERE INVENTORY_ID = " + InventoryId +
		///	"  and FROM_SLIP_NO = '" + RangeFromSlipNo + "'";
		///	execute queries
		///	handle exception 
		///	return bool
		/// </flow>
		/// </summary>
		/// <param name="InventoryId">Inventory Id</param>
		/// <param name="FromSlipNo">From Slip No</param>
		/// <param name="NoOfBooks">No of Books (for updation in LOCATION_SLIP_BOOKS)</param>
		/// <param name="RangeFromSlipNo">Range From No (for finding a record in LOCATION_SLIP_BOOK)</param>
		/// <returns>bool</returns>
		public bool DeleteClientSlipBook(int InventoryId, string FromSlipNo,int NoOfBooks,string RangeFromSlipNo, string RequestNo)
		{
			SqlCommand oComm = new SqlCommand(); 
			string QueryString = "DELETE CLIENT_SLIP_BOOKS WHERE INVENTORY_ID= "+ InventoryId.ToString() +" and FROM_SLIP_NO = '"+FromSlipNo+"'";								
			string sUpdateQuery = "UPDATE LOCATION_SLIP_BOOKS SET NO_OF_BOOKS_ISSUED = "+
				"NO_OF_BOOKS_ISSUED - " + NoOfBooks + " WHERE INVENTORY_ID = " + InventoryId +
				"  and FROM_SLIP_NO = '" + RangeFromSlipNo + "'";

			string sUpdateSlipRequisition ="";
			if(RequestNo.Trim().Length > 0)
			{
				sUpdateSlipRequisition = "UPDATE SLIP_BOOK_REQUISITION SET BOOK_ISSUED = 'N' WHERE REQUEST_NO = "+ RequestNo ;
			}
			try
			{  
				oComm.Connection = this.mConnNsdl;	
				oComm.CommandType = CommandType.Text;	
				oComm.CommandText = QueryString;				
				oComm.ExecuteNonQuery();					  
				oComm.CommandText = sUpdateQuery;				
				oComm.ExecuteNonQuery();	  
				if(RequestNo.Trim().Length > 0)
				{
					oComm.CommandText = sUpdateSlipRequisition;				
					oComm.ExecuteNonQuery();	  
				}
				return (true);
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to delete Entry " + ex.Message ;
				return(false) ;
			}
		}
		
		/// <summary>
		/// Deletes Location slip book entry from LOCATION_SLIP_BOOKS and Adds the count the NO_OF_SLIPS_USED in SLIP_BOOK_INVENTORY
		/// </summary>
		/// <flow>
		/// create Delete command
		/// create Update command
		///	Queries
		/// DeleteQuery = "DELETE LOCATION_SLIP_BOOKS WHERE SLIP_SERIES='"+ SlipSeries +"' AND FROM_SLIP_NO = '"+FromSlipNo+"'";								
		/// sUpdateQuery = "UPDATE SLIP_BOOK_INVENTORY SET NO_OF_BOOKS_ISSUED = "+
		///	"NO_OF_BOOKS_ISSUED - " + NoOfBooks + " WHERE INVENTORY_ID = " + InventoryId;
		///	execute queries
		///	handle exception 
		///	return bool
		/// </flow>
		/// <param name="InventoryId">Invnetory Id</param>
		/// <param name="SlipSeries">Slip Series</param>
		/// <param name="FromSlipNo">From Slip No</param>
		/// <param name="NoOfBooks">No of Books (for updation in LOCATION_SLIP_BOOKS)</param>
		/// <returns></returns>
		public bool DeleteLocationSlipBook(int InventoryId,string SlipSeries,string FromSlipNo,int NoOfBooks)
		{
			
			try
			{  
				SqlCommand oComm = new SqlCommand("DeleteLocationSlipBooks",mConnNsdl); 
				oComm.CommandType = CommandType.StoredProcedure;

				oComm.Parameters.Add(new SqlParameter("@InventoryId",SqlDbType.Int));
				oComm.Parameters.Add(new SqlParameter("@SlipSeries",SqlDbType.VarChar,20));
				oComm.Parameters.Add(new SqlParameter("@FromSlipNo",SqlDbType.Decimal,16));
				oComm.Parameters.Add(new SqlParameter("@NoOfBooks",SqlDbType.Int));
				
				oComm.Parameters["@InventoryId"].Value = InventoryId;
				oComm.Parameters["@SlipSeries"].Value = SlipSeries;
				oComm.Parameters["@FromSlipNo"].Value = Decimal.Parse(FromSlipNo);
				oComm.Parameters["@NoOfBooks"].Value = NoOfBooks;

				oComm.ExecuteNonQuery();	  
				return (true);
			}
			catch(Exception ex)
			{
				this.mLastError = "Failed to delete Entry " + ex.Message ;
				return(false) ;
			}
		}

		public bool DeleteSlipBookRequest(string RequestId)
		{
			SqlCommand oComm = new SqlCommand(); 
			
			//string QueryString = "DELETE SLIP_BOOK_REQUISITION WHERE REQUESTER_ID = '" + RequestId +"' " ;
			string QueryString = "DELETE SLIP_BOOK_REQUISITION WHERE REQUEST_NO = " + RequestId ;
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

		public bool MakeSlipBookRequestEntry(eDPBOS.NSDL.cSlipBookRequest oSlip,ref string sRequestNo, ref DataTable oTblForError)
		{
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm = null;  
			try
			{
				oComm = new System.Data.SqlClient.SqlCommand();
				oComm.CommandText = "AddModifySlipBookRequest";
				oComm.CommandType = System.Data.CommandType.StoredProcedure;    
				System.Data.SqlClient.SqlParameter oParam;
				oComm = Util.SetTimeOut(oComm);  

				System.Data.SqlClient.SqlParameter oParamRequest = new System.Data.SqlClient.SqlParameter();
				oParamRequest.ParameterName = "@pRequestId";
				oParamRequest.Direction = ParameterDirection.InputOutput; 
				oParamRequest.SqlDbType = System.Data.SqlDbType.Int; 
				oParamRequest.Value = DBNull.Value; 
				oComm.Parameters.Add(oParamRequest); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pInstCode";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 10;
				oParam.Value = oSlip.InstCode; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRequesterId";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar ;
				oParam.Size = 16;
				oParam.Value = oSlip.RequesterId; 
				oComm.Parameters.Add(oParam); 
				

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRequesterType";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar  ;
				oParam.Size = 2;
				oParam.Value = oSlip.RequesterType; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pNoOfBooks";
				oParam.SqlDbType = System.Data.SqlDbType.Int ;
				oParam.Value = oSlip.NoOfBooks; 
				oComm.Parameters.Add(oParam);
 
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pBookSize";
				oParam.SqlDbType = System.Data.SqlDbType.Int ;
				oParam.Value = oSlip.BookSize; 
				oComm.Parameters.Add(oParam); 
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRECEIVED_ON";
				oParam.SqlDbType = System.Data.SqlDbType.DateTime;
				oParam.Value = oSlip.ReceivedOn; 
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

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRETVAL";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 5;
				oParam.Direction = System.Data.ParameterDirection.Output;  
				oComm.Parameters.Add(oParam);

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pError";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 100;
				oParam.Direction = System.Data.ParameterDirection.Output;  
				oComm.Parameters.Add(oParam);


				oComm.Connection = this.mConnNsdl; 
				System.Data.SqlClient.SqlDataAdapter oDa = new System.Data.SqlClient.SqlDataAdapter();  
				oDa.SelectCommand = oComm;
				oDa.Fill(oTblForError);	
				string sOutParam = (string)oComm.Parameters["@pRETVAL"].Value; 
				if(sOutParam == "FALSE")
				{
					retVal = false;
					this.mLastError=(string)oComm.Parameters["@pError"].Value; 
					oTblForError = null;
				}
				else 
				{			
					sRequestNo = oParamRequest.Value.ToString();
					retVal = true;
					oTblForError = null;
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

		public bool UpdateSlipBookRequestEntry(eDPBOS.NSDL.cSlipBookRequest oSlip,
			DateTime dtTimeStamp, ref DataTable oTblForError)
		{
			bool retVal = false;
			System.Data.SqlClient.SqlCommand oComm = null;  
			try
			{
				oComm = new System.Data.SqlClient.SqlCommand();
				oComm.CommandText = "AddModifySlipBookRequest";
				oComm.CommandType = System.Data.CommandType.StoredProcedure;    
				System.Data.SqlClient.SqlParameter oParam;
				oComm = Util.SetTimeOut(oComm);  

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRequestId";
				oParam.SqlDbType = System.Data.SqlDbType.Int ;
				oParam.Value = oSlip.RequestNo; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pInstCode";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 10;
				oParam.Value = oSlip.InstCode; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRequesterId";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar ;
				oParam.Size = 16;
				oParam.Value = oSlip.RequesterId; 
				oComm.Parameters.Add(oParam); 
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRequesterType";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar  ;
				oParam.Size = 2;
				oParam.Value = oSlip.RequesterType; 
				oComm.Parameters.Add(oParam); 

				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pNoOfBooks";
				oParam.SqlDbType = System.Data.SqlDbType.Int ;
				oParam.Value = oSlip.NoOfBooks; 
				oComm.Parameters.Add(oParam);
 
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pBookSize";
				oParam.SqlDbType = System.Data.SqlDbType.Int ;
				oParam.Value = oSlip.BookSize; 
				oComm.Parameters.Add(oParam); 
				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRECEIVED_ON";
				oParam.SqlDbType = System.Data.SqlDbType.DateTime;
				oParam.Value = oSlip.ReceivedOn; 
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
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pRETVAL";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 5;
				oParam.Direction = System.Data.ParameterDirection.Output;  
				oComm.Parameters.Add(oParam);

				
				oParam = new System.Data.SqlClient.SqlParameter();
				oParam.ParameterName = "@pError";
				oParam.SqlDbType = System.Data.SqlDbType.VarChar;
				oParam.Size = 100;
				oParam.Direction = System.Data.ParameterDirection.Output;  
				oComm.Parameters.Add(oParam);

				oComm.Connection = this.mConnNsdl; 
				System.Data.SqlClient.SqlDataAdapter oDa = new System.Data.SqlClient.SqlDataAdapter();  
				oDa.SelectCommand = oComm;
				oDa.Fill(oTblForError);	
				string sOutParam = (string)oComm.Parameters["@pRETVAL"].Value; 
				if(sOutParam == "FALSE")
				{
					retVal = false;
					this.mLastError=(string)oComm.Parameters["@pError"].Value; 
					oTblForError = null;
				}
				else 
				{			
					retVal = true;
					oTblForError = null;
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
		
		public System.Data.DataSet getSlipBookRequestDetails(string InstCode,
			string RequesterId,System.DateTime FromDate,System.DateTime ToDate,
			string ViewMode,string sLocId,int CurrentPage,int PageSize,char ReqType,string Status,ref int totalRecords)
		{
			try
			{
				RequesterId = RequesterId.Replace("*","%");
				RequesterId = RequesterId.Replace("?","_");
				RequesterId = RequesterId.Replace("'","");				

				sLocId = sLocId.Replace("*","%");
				sLocId = sLocId.Replace("?","_");
				sLocId = sLocId.Replace("'","");
				
				DataSet DSSlipBookRequests = new DataSet();
				SqlConnection nwconnect = this.DataConnectionNsdl ;
				SqlCommand oCmdSlipBookRequestss = new SqlCommand("getSlipBookRequestsByPage",nwconnect);
				oCmdSlipBookRequestss.CommandType =CommandType.StoredProcedure;
				oCmdSlipBookRequestss = Util.SetTimeOut(oCmdSlipBookRequestss);  

				oCmdSlipBookRequestss.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,8));
				oCmdSlipBookRequestss.Parameters.Add(new SqlParameter("@RequesterId",SqlDbType.VarChar,16));
				oCmdSlipBookRequestss.Parameters.Add(new SqlParameter("@FromDate",SqlDbType.DateTime));
				oCmdSlipBookRequestss.Parameters.Add(new SqlParameter("@ToDate",SqlDbType.DateTime));
				
				oCmdSlipBookRequestss.Parameters.Add(new SqlParameter("@ViewMode",SqlDbType.VarChar,10));
				oCmdSlipBookRequestss.Parameters.Add(new SqlParameter("@LocId",SqlDbType.VarChar,50));
				oCmdSlipBookRequestss.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdSlipBookRequestss.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
				oCmdSlipBookRequestss.Parameters.Add(new SqlParameter("@IssueType",SqlDbType.Char));     
				oCmdSlipBookRequestss.Parameters.Add(new SqlParameter("@staus",SqlDbType.VarChar,3));     

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdSlipBookRequestss.Parameters.Add(outParameter);
				
				oCmdSlipBookRequestss.Parameters["@InstCode"].Value = InstCode;
				if(RequesterId.ToUpper() =="ALL")
					//oCmdSlipBookRequestss.Parameters["@RequesterId"].Value = System.DBNull.Value;
					oCmdSlipBookRequestss.Parameters["@RequesterId"].Value="All";
				else
					oCmdSlipBookRequestss.Parameters["@RequesterId"].Value = RequesterId.ToString();
				oCmdSlipBookRequestss.Parameters["@FromDate"].Value = FromDate;
				oCmdSlipBookRequestss.Parameters["@ToDate"].Value = ToDate;				
				
				oCmdSlipBookRequestss.Parameters["@ViewMode"].Value = ViewMode;

				oCmdSlipBookRequestss.Parameters["@staus"].Value=Status;

				if(sLocId.Trim().Length==0)
					oCmdSlipBookRequestss.Parameters["@LocId"].Value = System.DBNull.Value; 
				else
					oCmdSlipBookRequestss.Parameters["@LocId"].Value = sLocId;

				oCmdSlipBookRequestss.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdSlipBookRequestss.Parameters["@PageSize"].Value = PageSize;
				if(ReqType==' ')
				oCmdSlipBookRequestss.Parameters["@IssueType"].Value=System.DBNull.Value;
				else
				oCmdSlipBookRequestss.Parameters["@IssueType"].Value =ReqType;  

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdSlipBookRequestss);			
				oDbAdptr.Fill(DSSlipBookRequests,"SLIP_BOOK_REQUESTS");
				
				totalRecords = System.Int32.Parse(oCmdSlipBookRequestss.Parameters["@TotalRecs"].Value.ToString());				
				return DSSlipBookRequests;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message + "[" + ex.StackTrace + "]";
				return null;
			}
		}
		public System.Data.DataSet getAllUnusedSlipDetails(string InstCode, int iClientId, int CurrentPage,int PageSize, ref int totalRecords)
		{
			try
			{
				DataSet DSAllUnusedSlips = new DataSet();
				SqlConnection nwconnect = this.DataConnectionNsdl ;
				SqlCommand oCmdAllUnusedSlips = new SqlCommand("getAllUnusedSlips",nwconnect);
				oCmdAllUnusedSlips.CommandType =CommandType.StoredProcedure;
				oCmdAllUnusedSlips = Util.SetTimeOut(oCmdAllUnusedSlips); 
				
				oCmdAllUnusedSlips.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,10));
				oCmdAllUnusedSlips.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int));
				oCmdAllUnusedSlips.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdAllUnusedSlips.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));	

				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdAllUnusedSlips.Parameters.Add(outParameter);

				oCmdAllUnusedSlips.Parameters["@InstCode"].Value=InstCode;
				oCmdAllUnusedSlips.Parameters["@ClientId"].Value=iClientId;
				oCmdAllUnusedSlips.Parameters["@CurrentPage"].Value=CurrentPage;
				oCmdAllUnusedSlips.Parameters["@PageSize"].Value=PageSize;

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdAllUnusedSlips);			
				oDbAdptr.Fill(DSAllUnusedSlips,"UnusedSlips");
				
				totalRecords = System.Int32.Parse(oCmdAllUnusedSlips.Parameters["@TotalRecs"].Value.ToString());				
				return DSAllUnusedSlips;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message + "[" + ex.StackTrace + "]";
				return null;
			}	
		}
		public System.Data.DataSet BlockUnusedSlips(string strSlipCSV, string strRemarks,int REASON )
		{
			try
			{
				DataSet DSAllUnusedSlips = new DataSet();
				SqlConnection nwconnect = this.DataConnectionNsdl ;
				SqlCommand oCmdAllUnusedSlips = new SqlCommand("PRC_Block_UnusedSlips",nwconnect);
				oCmdAllUnusedSlips.CommandType =CommandType.StoredProcedure;
				oCmdAllUnusedSlips = Util.SetTimeOut(oCmdAllUnusedSlips);
				oCmdAllUnusedSlips.Parameters.Add(new SqlParameter("@SlipCSV",SqlDbType.VarChar,2000));
				oCmdAllUnusedSlips.Parameters.Add(new SqlParameter("@Remarks",SqlDbType.VarChar,50));	
				oCmdAllUnusedSlips.Parameters.Add(new SqlParameter("@Reason",SqlDbType.VarChar,50));	
				
				oCmdAllUnusedSlips.Parameters["@SlipCSV"].Value=strSlipCSV;
				oCmdAllUnusedSlips.Parameters["@Remarks"].Value=strRemarks;
				if(REASON == -1)
				{
					oCmdAllUnusedSlips.Parameters["@Reason"].Value=System.DBNull.Value;
				}
				else
				{
					oCmdAllUnusedSlips.Parameters["@Reason"].Value=REASON;
				}


				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdAllUnusedSlips);			
				oDbAdptr.Fill(DSAllUnusedSlips,"UsedSlips");

				return DSAllUnusedSlips;


			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message + "[" + ex.StackTrace + "]";
				return null;
			}	
		}
		public System.Data.DataSet getSlipConfirmDetails(string BatchNoForm,string BatchNoTo,string SlipNoFrom,string SlipNoTo,string ClientIdForm,string ClientIdTo,string InstrType,
			string Status ,int CurrentPage,int PageSize,ref int TotalRecs)
		{
			try
			{
				BatchNoForm = BatchNoForm.Replace("*","%");
				BatchNoForm = BatchNoForm.Replace("?","_");

				BatchNoTo = BatchNoTo.Replace("*","%");
				BatchNoTo = BatchNoTo.Replace("?","_");

				SlipNoFrom = SlipNoFrom.Replace("*","%");
				SlipNoFrom = SlipNoFrom.Replace("?","_");

				SlipNoTo = SlipNoTo.Replace("*","%");
				SlipNoTo = SlipNoTo.Replace("?","_");

				ClientIdForm = ClientIdForm.Replace("*","%");
				ClientIdForm = ClientIdForm.Replace("?","_");

				ClientIdTo = ClientIdTo.Replace("*","%");
				ClientIdTo = ClientIdTo.Replace("?","_");

				InstrType = InstrType.Replace("*","%");
				InstrType = InstrType.Replace("?","_");				

				DataSet DStSlips = new DataSet();
				//SqlConnection nwconnect = this.oNsdlConn;
				SqlConnection nwconnect = this.DataConnectionNsdl ;
				SqlCommand oCmdSlipCnirmDetail = new SqlCommand("RPT_CONFIRM_RECEIPT_PRINTED_SLIP_BOOKS",nwconnect);
				//SqlCommand oCmdLostSlips = new SqlCommand("DEMO",nwconnect);
				oCmdSlipCnirmDetail.CommandType =CommandType.StoredProcedure;
				oCmdSlipCnirmDetail = Util.SetTimeOut(oCmdSlipCnirmDetail); 
				oCmdSlipCnirmDetail.Parameters.Add(new SqlParameter("@FROM_BATCH_NO",SqlDbType.Int));
				oCmdSlipCnirmDetail.Parameters.Add(new SqlParameter("@TO_BATCH_NO",SqlDbType.Int));
				oCmdSlipCnirmDetail.Parameters.Add(new SqlParameter("@TO_CLIENT_ID",SqlDbType.Int));
				oCmdSlipCnirmDetail.Parameters.Add(new SqlParameter("@FROM_CLIENT_ID",SqlDbType.Int));
				oCmdSlipCnirmDetail.Parameters.Add(new SqlParameter("@STATUS",SqlDbType.VarChar,3));

				oCmdSlipCnirmDetail.Parameters.Add(new SqlParameter("@FROM_SLIP_NO",SqlDbType.Int));
				oCmdSlipCnirmDetail.Parameters.Add(new SqlParameter("@TO_SLIP_NO",SqlDbType.Int));
				oCmdSlipCnirmDetail.Parameters.Add(new SqlParameter("@INST_TYPE",SqlDbType.VarChar,3));

				oCmdSlipCnirmDetail.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdSlipCnirmDetail.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));					

				if(BatchNoForm.Length == 0)
					oCmdSlipCnirmDetail.Parameters["@FROM_BATCH_NO"].Value = System.DBNull.Value;
				else
					oCmdSlipCnirmDetail.Parameters["@FROM_BATCH_NO"].Value = BatchNoForm;
				
				if(BatchNoTo.Length == 0)
					oCmdSlipCnirmDetail.Parameters["@TO_BATCH_NO"].Value = System.DBNull.Value;
				else
					oCmdSlipCnirmDetail.Parameters["@TO_BATCH_NO"].Value = BatchNoTo;
				
				if(SlipNoFrom.Length == 0)
					oCmdSlipCnirmDetail.Parameters["@FROM_SLIP_NO"].Value = System.DBNull.Value;
				else
					oCmdSlipCnirmDetail.Parameters["@FROM_SLIP_NO"].Value = SlipNoFrom;
				
				if(SlipNoTo.Length == 0)
					oCmdSlipCnirmDetail.Parameters["@TO_SLIP_NO"].Value = System.DBNull.Value;
				else
					oCmdSlipCnirmDetail.Parameters["@TO_SLIP_NO"].Value = SlipNoTo;
				
				if(ClientIdForm.Length == 0)
					oCmdSlipCnirmDetail.Parameters["@FROM_CLIENT_ID"].Value = System.DBNull.Value;
				else
					oCmdSlipCnirmDetail.Parameters["@FROM_CLIENT_ID"].Value = ClientIdForm;
			
				if(ClientIdTo.Length==0)
					oCmdSlipCnirmDetail.Parameters["@TO_CLIENT_ID"].Value = System.DBNull.Value;
				else					
					oCmdSlipCnirmDetail.Parameters["@TO_CLIENT_ID"].Value = ClientIdTo;

				oCmdSlipCnirmDetail.Parameters["@STATUS"].Value = Status;
				oCmdSlipCnirmDetail.Parameters["@INST_TYPE"].Value = InstrType;
				oCmdSlipCnirmDetail.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdSlipCnirmDetail.Parameters["@PageSize"].Value = PageSize;
				
				SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdSlipCnirmDetail.Parameters.Add(outParameter);

				SqlParameter outParameter1 = new SqlParameter("@RET_TOKEN",SqlDbType.Int);
				outParameter1.Direction = ParameterDirection.Output; 
				oCmdSlipCnirmDetail.Parameters.Add(outParameter1);

				SqlParameter outParameter2 = new SqlParameter("@RET_MSG",SqlDbType.VarChar,200);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdSlipCnirmDetail.Parameters.Add(outParameter2);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdSlipCnirmDetail);			
				oDbAdptr.Fill(DStSlips,"SLIPS_DETAILS");
				TotalRecs = (int) oCmdSlipCnirmDetail.Parameters["@TotalRecs"].Value;
				return DStSlips;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message + "[" + ex.StackTrace + "]";
				//this.mLastError = ex.Message;
				return null;
			}
		}

		public System.Data.DataSet getSlipIssueToNewClient(System.DateTime  ActiveFromDate, System.DateTime ActiveToDate, string ClientIdForm, string ClientIdTo, string BranchCode, string Status, int CurrentPage, int PageSize,string BulkClientIdCSV, ref int TotalRecs)	
		{
			try
			{
				
				DataSet DStSlipsNewActivClient = new DataSet();
				//SqlConnection nwconnect = this.oNsdlConn;
				SqlConnection nwconnect = this.DataConnectionNsdl ;
				SqlCommand oCmdSlipIssueToClient = new SqlCommand("PRC_INV_SEARCH_NEW_CLIENTS",nwconnect);
				oCmdSlipIssueToClient.CommandType =CommandType.StoredProcedure;
				oCmdSlipIssueToClient = Util.SetTimeOut(oCmdSlipIssueToClient);	
				oCmdSlipIssueToClient.Parameters.Add(new SqlParameter("@BRANCH_CODE",SqlDbType.VarChar,6));					
				oCmdSlipIssueToClient.Parameters.Add(new SqlParameter("@TO_CLIENT_ID",SqlDbType.Int));
				oCmdSlipIssueToClient.Parameters.Add(new SqlParameter("@FROM_CLIENT_ID",SqlDbType.Int));
				oCmdSlipIssueToClient.Parameters.Add(new SqlParameter("@FROM_ACTIVATION_DATE",SqlDbType.DateTime));
				oCmdSlipIssueToClient.Parameters.Add(new SqlParameter("@TO_ACTIVATION_DATE",SqlDbType.DateTime));
				oCmdSlipIssueToClient.Parameters.Add(new SqlParameter("@STATUS",SqlDbType.VarChar,3));
				oCmdSlipIssueToClient.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdSlipIssueToClient.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
                oCmdSlipIssueToClient.Parameters.Add(new SqlParameter("@BULK_CLIENT_ID", SqlDbType.VarChar,8000));

                if (BranchCode.Length == 0)
					oCmdSlipIssueToClient.Parameters["@BRANCH_CODE"].Value = System.DBNull.Value;
				else
					oCmdSlipIssueToClient.Parameters["@BRANCH_CODE"].Value = BranchCode;
					
				//					if(ActiveFromDate.Length == 0)
				//						oCmdSlipIssueToClient.Parameters["@TO_ACTIVATION_DATE"].Value = System.DBNull.Value;
				//					else
				oCmdSlipIssueToClient.Parameters["@TO_ACTIVATION_DATE"].Value = ActiveToDate;
					
				//					if(ActiveToDate.Length == 0)
				//						oCmdSlipIssueToClient.Parameters["@FROM_ACTIVATION_DATE"].Value = System.DBNull.Value;
				//					else
				oCmdSlipIssueToClient.Parameters["@FROM_ACTIVATION_DATE"].Value = ActiveFromDate;	
					
				if(ClientIdForm.Length == 0)
					oCmdSlipIssueToClient.Parameters["@FROM_CLIENT_ID"].Value = System.DBNull.Value;
				else
					oCmdSlipIssueToClient.Parameters["@FROM_CLIENT_ID"].Value = ClientIdForm;
				
				if(ClientIdTo.Length==0)
					oCmdSlipIssueToClient.Parameters["@TO_CLIENT_ID"].Value = System.DBNull.Value;
				else					
					oCmdSlipIssueToClient.Parameters["@TO_CLIENT_ID"].Value = ClientIdTo;

				oCmdSlipIssueToClient.Parameters["@STATUS"].Value = Status;
				oCmdSlipIssueToClient.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdSlipIssueToClient.Parameters["@PageSize"].Value = PageSize;
                oCmdSlipIssueToClient.Parameters["@BULK_CLIENT_ID"].Value = BulkClientIdCSV;
                SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdSlipIssueToClient.Parameters.Add(outParameter);

//				SqlParameter outParameter1 = new SqlParameter("@RET_TOKEN",SqlDbType.Int);
//				outParameter1.Direction = ParameterDirection.Output; 
//				oCmdSlipIssueToClient.Parameters.Add(outParameter1);

//				SqlParameter outParameter2 = new SqlParameter("@RET_MSG",SqlDbType.VarChar,200);
//				outParameter2.Direction = ParameterDirection.Output; 
//				oCmdSlipIssueToClient.Parameters.Add(outParameter2);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdSlipIssueToClient);			
				oDbAdptr.Fill(DStSlipsNewActivClient,"SLIPS_DETAILS_NEW_CLIENT");				
				TotalRecs = (int) oCmdSlipIssueToClient.Parameters["@TotalRecs"].Value;
				return DStSlipsNewActivClient;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message + "[" + ex.StackTrace + "]";
				//this.mLastError = ex.Message;
				return null;
			}
		}

		
		public System.Data.DataSet getSlipIssueForRequisition(System.DateTime  ReqFromDate, System.DateTime ReqToDate, string ClientIdForm,string ClientIdTo,string ReqNoFrom,string ReqNoTo, string BranchCode,string InstType, string Status, int CurrentPage, int PageSize,string BulkClientIdCSV, ref int TotalRecs)	
		{
			try
			{
				
				DataSet DStSlipsNewActivClient = new DataSet();
				//SqlConnection nwconnect = this.oNsdlConn;
				SqlConnection nwconnect = this.DataConnectionNsdl ;
				SqlCommand oCmdSlipIssueForRequisition = new SqlCommand("PRC_INV_ClientSlipRequisition",nwconnect);
				oCmdSlipIssueForRequisition.CommandType =CommandType.StoredProcedure;
				oCmdSlipIssueForRequisition = Util.SetTimeOut(oCmdSlipIssueForRequisition);	
				oCmdSlipIssueForRequisition.Parameters.Add(new SqlParameter("@BRANCH_CODE",SqlDbType.VarChar,6));					
				oCmdSlipIssueForRequisition.Parameters.Add(new SqlParameter("@TO_CLIENT_ID",SqlDbType.Int));
				oCmdSlipIssueForRequisition.Parameters.Add(new SqlParameter("@FROM_CLIENT_ID",SqlDbType.Int));
				oCmdSlipIssueForRequisition.Parameters.Add(new SqlParameter("@TO_REQUEST_NO",SqlDbType.Int));
				oCmdSlipIssueForRequisition.Parameters.Add(new SqlParameter("@FROM_REQUEST_NO",SqlDbType.Int));
				oCmdSlipIssueForRequisition.Parameters.Add(new SqlParameter("@FROM_REQUISITION_DATE",SqlDbType.DateTime));
				oCmdSlipIssueForRequisition.Parameters.Add(new SqlParameter("@TO_REQUISITION_DATE",SqlDbType.DateTime));
				oCmdSlipIssueForRequisition.Parameters.Add(new SqlParameter("@STATUS",SqlDbType.VarChar,3));
				oCmdSlipIssueForRequisition.Parameters.Add(new SqlParameter("@INST_CODE",SqlDbType.VarChar,10));
				oCmdSlipIssueForRequisition.Parameters.Add(new SqlParameter("@CurrentPage",SqlDbType.Int));
				oCmdSlipIssueForRequisition.Parameters.Add(new SqlParameter("@PageSize",SqlDbType.Int));
                oCmdSlipIssueForRequisition.Parameters.Add(new SqlParameter("@BULK_CLIENT_ID", SqlDbType.VarChar,8000));

                if (BranchCode.Length == 0)
					oCmdSlipIssueForRequisition.Parameters["@BRANCH_CODE"].Value = System.DBNull.Value;
				else
					oCmdSlipIssueForRequisition.Parameters["@BRANCH_CODE"].Value = BranchCode;
					
				//					if(ReqFromDate.Length == 0)
				//						oCmdSlipIssueForRequisition.Parameters["@TO_ACTIVATION_DATE"].Value = System.DBNull.Value;
				//					else
				oCmdSlipIssueForRequisition.Parameters["@TO_REQUISITION_DATE"].Value = ReqToDate;
					
				//					if(ReqToDate.Length == 0)
				//						oCmdSlipIssueForRequisition.Parameters["@FROM_ACTIVATION_DATE"].Value = System.DBNull.Value;
				//					else
				oCmdSlipIssueForRequisition.Parameters["@FROM_REQUISITION_DATE"].Value = ReqFromDate;	
					
				if(ClientIdForm.Length == 0)
					oCmdSlipIssueForRequisition.Parameters["@FROM_CLIENT_ID"].Value = System.DBNull.Value;
				else
					oCmdSlipIssueForRequisition.Parameters["@FROM_CLIENT_ID"].Value = ClientIdForm;
				
				if(ClientIdTo.Length==0)
					oCmdSlipIssueForRequisition.Parameters["@TO_CLIENT_ID"].Value = System.DBNull.Value;
				else					
					oCmdSlipIssueForRequisition.Parameters["@TO_CLIENT_ID"].Value = ClientIdTo;

				if(ReqNoFrom.Length == 0)
					oCmdSlipIssueForRequisition.Parameters["@FROM_REQUEST_NO"].Value = System.DBNull.Value;
				else
					oCmdSlipIssueForRequisition.Parameters["@FROM_REQUEST_NO"].Value = ReqNoFrom;
				
				if(ReqNoTo.Length==0)
					oCmdSlipIssueForRequisition.Parameters["@TO_REQUEST_NO"].Value = System.DBNull.Value;
				else					
					oCmdSlipIssueForRequisition.Parameters["@TO_REQUEST_NO"].Value = ReqNoTo;
				if(Status == "")
					oCmdSlipIssueForRequisition.Parameters["@STATUS"].Value = DBNull.Value;
				else
                    oCmdSlipIssueForRequisition.Parameters["@STATUS"].Value = Status;
				oCmdSlipIssueForRequisition.Parameters["@INST_CODE"].Value = InstType;
				oCmdSlipIssueForRequisition.Parameters["@CurrentPage"].Value = CurrentPage;
				oCmdSlipIssueForRequisition.Parameters["@PageSize"].Value = PageSize;
                oCmdSlipIssueForRequisition.Parameters["@BULK_CLIENT_ID"].Value = BulkClientIdCSV;

                SqlParameter outParameter = new SqlParameter("@TotalRecs",SqlDbType.Int);
				outParameter.Direction = ParameterDirection.Output; 
				oCmdSlipIssueForRequisition.Parameters.Add(outParameter);

				//				SqlParameter outParameter1 = new SqlParameter("@RET_TOKEN",SqlDbType.Int);
				//				outParameter1.Direction = ParameterDirection.Output; 
				//				oCmdSlipIssueForRequisition.Parameters.Add(outParameter1);

				//				SqlParameter outParameter2 = new SqlParameter("@RET_MSG",SqlDbType.VarChar,200);
				//				outParameter2.Direction = ParameterDirection.Output; 
				//				oCmdSlipIssueForRequisition.Parameters.Add(outParameter2);

				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdSlipIssueForRequisition);			
				oDbAdptr.Fill(DStSlipsNewActivClient,"SLIPS_DETAILS_REQUISITION");				
				TotalRecs = (int) oCmdSlipIssueForRequisition.Parameters["@TotalRecs"].Value;




				return DStSlipsNewActivClient;
			}
			catch(Exception ex)
			{
				this.mLastError = ex.Message + "[" + ex.StackTrace + "]";
				//this.mLastError = ex.Message;
				return null;
			}
		}

		public string ConfirmBookReceiptFromVendor(string strCSV,string status)
		{
			//@csvBookIds varchar(8000),@Status varchar(1),@UserId varchar(8), 
			string strOut="";
			try
			{				

				SqlConnection nwconnect = this.DataConnectionNsdl ;
				SqlCommand oCmdConfirmFormVendor = new SqlCommand("PRC_INV_ConfirmBookReceiptFromVendor",nwconnect);
				oCmdConfirmFormVendor.CommandType =CommandType.StoredProcedure;
				oCmdConfirmFormVendor = Util.SetTimeOut(oCmdConfirmFormVendor);	
				oCmdConfirmFormVendor.Parameters.Add(new SqlParameter("@csvBookIds",SqlDbType.VarChar,8000));
				oCmdConfirmFormVendor.Parameters.Add(new SqlParameter("@Status",SqlDbType.VarChar,1));
				//oCmdConfirmFormVendor.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
			
				oCmdConfirmFormVendor.Parameters["@csvBookIds"].Value = strCSV;	
				oCmdConfirmFormVendor.Parameters["@Status"].Value = status;	
				//oCmdConfirmFormVendor.Parameters["@UserId"].Value = UserID;	
			
				SqlParameter outParameter1 = new SqlParameter("@RetVal",SqlDbType.Int);
				outParameter1.Direction = ParameterDirection.Output; 
				oCmdConfirmFormVendor.Parameters.Add(outParameter1);

				SqlParameter outParameter2 = new SqlParameter("@RetMsg",SqlDbType.VarChar,1000);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdConfirmFormVendor.Parameters.Add(outParameter2);
				oCmdConfirmFormVendor.ExecuteNonQuery();
	
				strOut=(string)oCmdConfirmFormVendor.Parameters["@RetMsg"].Value;
				return strOut;
			}
			catch(Exception ex)
			{
				return ex.Message;
				//this.mLastError = strOut;//ex.Message + "[" + ex.StackTrace + "]";
				//this.mLastError = ex.Message;
				//return null;			
			}
	
		}

		public string AssignSlipBooksToNewClients(string strCSV)
		{
			string strOut="";
			try
			{				

				SqlConnection nwconnect = this.DataConnectionNsdl ;
				SqlCommand oCmdAsnSlipNewClient = new SqlCommand("PRC_INV_AssignSlipBooksToNewClients",nwconnect);
				oCmdAsnSlipNewClient.CommandType =CommandType.StoredProcedure;
				oCmdAsnSlipNewClient = Util.SetTimeOut(oCmdAsnSlipNewClient);	
				oCmdAsnSlipNewClient.Parameters.Add(new SqlParameter("@csvClients",SqlDbType.VarChar,8000));
				//oCmdAsnSlipNewClient.Parameters.Add(new SqlParameter("@Status",SqlDbType.VarChar,1));
				//oCmdAsnSlipNewClient.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
			
				oCmdAsnSlipNewClient.Parameters["@csvClients"].Value = strCSV;	
				//oCmdAsnSlipNewClient.Parameters["@Status"].Value = status;	
				//oCmdAsnSlipNewClient.Parameters["@UserId"].Value = UserID;	
			
				SqlParameter outParameter1 = new SqlParameter("@ret_tok",SqlDbType.Int);
				outParameter1.Direction = ParameterDirection.Output; 
				oCmdAsnSlipNewClient.Parameters.Add(outParameter1);

				SqlParameter outParameter2 = new SqlParameter("@ret_msg",SqlDbType.VarChar,100);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdAsnSlipNewClient.Parameters.Add(outParameter2);
				oCmdAsnSlipNewClient.ExecuteNonQuery();
	
				strOut=(string)oCmdAsnSlipNewClient.Parameters["@ret_msg"].Value;
				return strOut;
			}
			catch(Exception ex)
			{
				return ex.Message ;
				//this.mLastError = strOut;//ex.Message + "[" + ex.StackTrace + "]";
				//this.mLastError = ex.Message;
				//return null;			
			}
		}

		public string AssignSlipBooksForRequisition(string strCSV,string InstCode)
		{
			string strOut="";
			try
			{				
				SqlConnection nwconnect = this.DataConnectionNsdl ;
				SqlCommand oCmdAsnSlipRequisition = new SqlCommand("PRC_INV_AssignSlipBooksForRequisition",nwconnect);
				oCmdAsnSlipRequisition.CommandType =CommandType.StoredProcedure;
				oCmdAsnSlipRequisition = Util.SetTimeOut(oCmdAsnSlipRequisition);	
				oCmdAsnSlipRequisition.Parameters.Add(new SqlParameter("@csvRequests",SqlDbType.VarChar,8000));
				oCmdAsnSlipRequisition.Parameters.Add(new SqlParameter("@InstCode",SqlDbType.VarChar,10));
			
				oCmdAsnSlipRequisition.Parameters["@csvRequests"].Value = strCSV;	
				oCmdAsnSlipRequisition.Parameters["@InstCode"].Value = InstCode;	
				
			
				SqlParameter outParameter1 = new SqlParameter("@ret_tok",SqlDbType.Int);
				outParameter1.Direction = ParameterDirection.Output; 
				oCmdAsnSlipRequisition.Parameters.Add(outParameter1);

				SqlParameter outParameter2 = new SqlParameter("@ret_msg",SqlDbType.VarChar,100);
				outParameter2.Direction = ParameterDirection.Output; 
				oCmdAsnSlipRequisition.Parameters.Add(outParameter2);
				oCmdAsnSlipRequisition.ExecuteNonQuery();
	
				strOut=(string)oCmdAsnSlipRequisition.Parameters["@ret_msg"].Value;
				return strOut;
			}
			catch(Exception ex)
			{
				return ex.Message ;
			}
		}

		public string Unathorized_Slip_Book_Issuance(int IssueId, string SlipSeries, int FromSlipNo, int ToSlipNo, string InstCode)
		{
			try
			{				
				SqlConnection nwconnect = this.DataConnectionNsdl ;
				SqlCommand oCmd = new SqlCommand("PRC_INV_UNAUTHORIZED_SLIP_BOOK_ISSUANCE",nwconnect);
				oCmd.CommandType =CommandType.StoredProcedure;
				oCmd = Util.SetTimeOut(oCmd);	
				oCmd.Parameters.Add(new SqlParameter("@ISSUE_ID",SqlDbType.Int)).Value = IssueId;
				oCmd.Parameters.Add(new SqlParameter("@SLIP_SERIES",SqlDbType.VarChar,20)).Value = SlipSeries;
				oCmd.Parameters.Add(new SqlParameter("@FROM_SLIP_NO",SqlDbType.Int)).Value = FromSlipNo;
				oCmd.Parameters.Add(new SqlParameter("@TO_SLIP_NO",SqlDbType.Int)).Value = ToSlipNo;
				oCmd.Parameters.Add(new SqlParameter("@INST_CODE",SqlDbType.VarChar,10)).Value = InstCode;
				oCmd.Parameters.Add(new SqlParameter("@RET_VAL",SqlDbType.VarChar,5)).Direction = ParameterDirection.Output;
				oCmd.Parameters.Add(new SqlParameter("@RET_MSG",SqlDbType.VarChar,200)).Direction = ParameterDirection.Output;
				oCmd.ExecuteNonQuery();
				return oCmd.Parameters["@RET_MSG"].Value.ToString();
			}
			catch(Exception ex)
			{
				return ex.Message ;
			}
		}

		#endregion
		#region Private Methods

		#endregion

		
		public System.Data.DataSet GetResonMaster()
		{
			try
			{
				DataSet ds= new DataSet();
				SqlConnection sqlcon= this.DataConnectionNsdl ;
				SqlCommand oCmd = new SqlCommand("Select REASON_CODE, REASON_DESCRIPTION from LOST_SLIP_REASON_MASTER",sqlcon);
				SqlDataAdapter ad= new SqlDataAdapter(oCmd);
				ad.Fill(ds);
				DataRow dr=ds.Tables[0].NewRow();
				dr["REASON_CODE"]=-1;
				dr["REASON_DESCRIPTION"]="All";
				ds.Tables[0].Rows.InsertAt(dr,0);
				return ds;
			}
			catch(Exception ex)
			{
				this.mLastError=ex.Message + "[" + ex.StackTrace + "]";
				throw ex;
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
	}
}
