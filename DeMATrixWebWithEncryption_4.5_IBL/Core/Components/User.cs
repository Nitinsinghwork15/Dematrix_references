using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Data.SqlClient ;  
using System.Xml;
using System.Data;
using System.Collections.Specialized;
using System.Web.UI;

namespace eDPBOS  
{
	public class eBOSException 
	{
		private string mMessage;
		private System.Exception mDetails;
		 
		
		public string Message
		{
			get{ return mMessage; }
			set{ mMessage = value; }
		}
		public System.Exception Details
		{
			get{ return mDetails; }
			set{ mDetails = value; }
		}
	}
	
	

	public class User : System.ComponentModel.Component
	{		
		 
		#region Private/Protected Variables

		private string mUserId; 
		private string mUserName;
		private eDPBOS.eBOSException mLastError = new eBOSException();		
		private string mDatabaseUserId;
		private string mPwd;
		private string mAddress1;
		private string mAddress2;
		private string mAddress3 ;
		private string mZipCode;
		private string mCity;
		private string mState;
		private string mEmail ; 
		private string mContactNumber ; 
		private string mStatus ;		
		private string mLocationId;
		private char mIsViewOnly;	
		private char NCFM_CERTIFIED;
		private string NCFM_VALIDITY;
		private char CDSL_CERTIFIED;
		private string CDSL_VALIDITY;
		private char IP_RESTRICT;
		private string IP;
		private string CategoryCode;
		private string LoggedIn_IP;
		private System.DateTime mLastModifiedOn;
		private System.DateTime mLastModifiedLocationOn;
		private System.DateTime mLastModifiedFranchiseOn;
		private System.DateTime mLastModifiedRoleOn;
		private System.Data.SqlClient.SqlConnection mConn = null;
		private System.Data.SqlClient.SqlTransaction mTrans = null;

		#endregion
		public const string TYPE_ACTIVE = "A";
		public const string TYPE_SUSPENDED = "S";
		public const string TYPE_CLOSED = "C";
		
		#region Constructors
		public User(System.ComponentModel.IContainer container)
		{
			container.Add(this);
			InitializeComponent();
		}

		public User()
		{
			InitializeComponent();
		}
		public User(string UserID )
		{
			this.mUserId = UserID ;
			InitializeComponent();			
		}
		
		#endregion
		#region Properties

		public eDPBOS.eBOSException LastError 
		{
			get{ return mLastError ; }
			set{ mLastError = value; }
		}
		public System.Data.SqlClient.SqlConnection DataConnection
		{
			get{ return this.mConn; }
			set{ mConn = value; }			
		}

		
		
		public System.Data.SqlClient.SqlTransaction DataTransaction
		{
			get{ return this.mTrans; }
			set{ mTrans = value; }			
		}
		public string UserID 
		{
			get{ return mUserId ; }
			set{ mUserId = value; }
		}
		public string UserName
		{
			get { return mUserName; }
		}
		public string LocationId
		{
			get { return mLocationId; }
		}
		
		public char IsViewOnly	
		{
			get { return mIsViewOnly; }
			set {mIsViewOnly= value; }
		}

		public string IP_Address
		{
			get { return IP; }
		}
		public string UserCategoryCode
		{
			get { return CategoryCode; }
			set {CategoryCode= value; }
		}

		public string LoggedInIP
		{
				get { return LoggedIn_IP; }
			    set {LoggedIn_IP= value; }
		}

		public char NCFMCERTIFIED
		{
			get { return NCFM_CERTIFIED; }
		}

		public string NCFMVALIDITY
		{
			get { return NCFM_VALIDITY; }
		}

		public char CDSLCERTIFIED
		{
			get { return CDSL_CERTIFIED; }
		}

		public string CDSLVALIDITY
		{
			get { return CDSL_VALIDITY; }
		}

		public char IPRESTRICT
		{
			get { return IP_RESTRICT; }
		}


		public string DBUserId
		{	
			get { return mDatabaseUserId;}
		}
		public string Password
		{
			get { return mPwd;}
		}
		public string Address1
		{
			get{return mAddress1;}
		}
		public string Address2
		{
			get {return  mAddress2;}
		}
		public string Address3
		{
			get { return mAddress3 ; }
		}
		public string ZipCode
		{
			get{return  mZipCode;}
		}
		public string City 
		{
			get {return mCity;}
		}
		
		public string State 
		{
			get {return mState;}
		}

		public string Email 
		{
			get {return mEmail ;} 
		}
		public string ContactNumber 
		{
			get	{return mContactNumber ; }
		}
		public string Status
		{
			get {return mStatus ;}		
		}		
		
		public DateTime LastModifiedOn
		{
			get {return mLastModifiedOn;}
		}
		public DateTime LastModifiedLocationOn
		{
			get {return mLastModifiedLocationOn;}
		}
		public DateTime LastModifiedFranchiseOn
		{
			get {return mLastModifiedFranchiseOn;}
		}
		public DateTime LastModifiedRoleOn
		{
			get {return mLastModifiedRoleOn;}
		}

		#endregion
		#region Public Methods	
		
		public string getKeyValue(string strKey)
		{
			SqlCommand oCommand = new SqlCommand();
			try 
			{
				string strCommand =	"SELECT VALUE FROM key_value WHERE [KEY]= '" + strKey.Trim()+"'" ;			
				oCommand.CommandType = CommandType.Text;	
				oCommand = new SqlCommand(strCommand,this.mConn);
				string strValue =  Convert.ToString(oCommand.ExecuteScalar()); 
				return strValue;
			}
			catch(Exception ex)
			{
				this.mLastError.Message = ex.Message ;
				return null;
			}
		}

		public string ChangeSqlPasswordWithDtsUser(string UserID, string password)
		{
			string UID=("eDPBOS_"+UserID).ToUpper();
		
			SqlCommand oCommand = new SqlCommand();
			try 
			{		
				oCommand = new SqlCommand("PRC_USM_CHANGE_SQL_PASSWORD",this.mConn)	;
				oCommand.CommandType = CommandType.StoredProcedure;					
				oCommand.Parameters.Add("@login_name",SqlDbType.VarChar);  
				oCommand.Parameters["@login_name"].Value = UID ;                      
				oCommand.Parameters.Add("@login_pwd",SqlDbType.VarChar);  
				oCommand.Parameters["@login_pwd"].Value = password ; 
				string result= oCommand.ExecuteScalar().ToString();		
				return(result);
			}
			catch(Exception ex)
			{
				this.mLastError.Message = ex.Message ;
				return null;
			}
		}

		public string GetXMLMenu(string OperationId,bool displayAll)
		{
			string sXmlMenu = "";
			try
			{
				SqlCommand oComm = new SqlCommand("getUserMenu",this.mConn);
				oComm.CommandType =CommandType.StoredProcedure;
				oComm.Parameters.Add(new SqlParameter("@USERID",SqlDbType.VarChar));
				oComm.Parameters["@USERID"].Value = this.UserID;				
				oComm.Parameters.Add(new SqlParameter("@PARENTID",SqlDbType.VarChar));
				if (OperationId.Trim()=="")
					oComm.Parameters["@PARENTID"].Value =System.DBNull.Value ; 
				else 
					oComm.Parameters["@PARENTID"].Value = OperationId;	

				oComm.Parameters.Add(new SqlParameter("@DISPLAY",SqlDbType.Char));
				if (displayAll)
					oComm.Parameters["@DISPLAY"].Value = 'A';	
				else 
					oComm.Parameters["@DISPLAY"].Value = 'N';	
			
				System.Data.SqlClient.SqlDataReader oReader ;				
				ArrayList ArrOperations = new ArrayList();			
				oReader = oComm.ExecuteReader(); 
				// LOAD OPERATION ARRAY 
				while(oReader.Read())
				{
					Operation tmpOperation  = new Operation(); 
					tmpOperation.Id  =  oReader["OP_ID"].ToString () ;
					tmpOperation.ParentID=  oReader["PARENT_ID"].ToString ();
					tmpOperation.Name = oReader ["NAME"].ToString ();
					tmpOperation.Link =oReader ["LINK"].ToString ();
					ArrOperations.Add(tmpOperation);
				}
				oReader.Close ();
				//CREATE XML 
			
				foreach(Operation operation in ArrOperations)
				{
					if(operation.ParentID.CompareTo("0")==0  )
					{	   
						sXmlMenu += "<entity id = \""+operation.Name + "\" >" ;
						sXmlMenu += "<description>" +operation.Name +"</description>";
						sXmlMenu += "<OP_ID>" + operation.Id  + "</OP_ID>";
						sXmlMenu += "<PARENT_ID>" + operation.ParentID + "</PARENT_ID>";
						sXmlMenu += "<link>" + operation.Link + "</link>";						
						sXmlMenu += "<contents>" + getChild(operation.Id,ArrOperations) + "</contents>";						
						sXmlMenu += "</entity>";
					}
				}
				sXmlMenu = "<tree>" + sXmlMenu + "</tree>";
				return(sXmlMenu);
			}
			catch (Exception ex)
			{
				this.mLastError.Message = ex.Message ;
				sXmlMenu = "";
				return(sXmlMenu);
			}		
		}
		public string GetXMLMenu()
		{
			string sXmlMenu = "";
			try
			{
				SqlCommand oComm = new SqlCommand("getUserMenu",this.mConn);
				oComm.CommandType =CommandType.StoredProcedure;
				oComm.Parameters.Add(new SqlParameter("@USERID",SqlDbType.VarChar));
				oComm.Parameters["@USERID"].Value = this.UserID;				
				System.Data.SqlClient.SqlDataReader oReader ;				
				ArrayList ArrOperations = new ArrayList();			
				oReader = oComm.ExecuteReader(); 
				// LOAD OPERATION ARRAY 
				while(oReader.Read())
				{
					Operation tmpOperation  = new Operation(); 
					tmpOperation.Id  =  oReader["OP_ID"].ToString () ;
					tmpOperation.ParentID=  oReader["PARENT_ID"].ToString ();
					tmpOperation.Name = oReader ["NAME"].ToString ();
					tmpOperation.Link =oReader ["LINK"].ToString ();
					ArrOperations.Add(tmpOperation);
				}
				oReader.Close ();
				//CREATE XML 
			
				foreach(Operation operation in ArrOperations)
				{
					if(operation.ParentID.CompareTo("0")==0  )
					{	   
						sXmlMenu += "<entity id = \""+operation.Name + "\" >" ;
						sXmlMenu += "<description>" +operation.Name +"</description>";
						sXmlMenu += "<OP_ID>" + operation.Id  + "</OP_ID>";
						sXmlMenu += "<PARENT_ID>" + operation.ParentID + "</PARENT_ID>";
						sXmlMenu += "<link>" + operation.Link + "</link>";						
						sXmlMenu += "<contents>" + getChild(operation.Id,ArrOperations) + "</contents>";						
						sXmlMenu += "</entity>";
					}
				}
				sXmlMenu = "<tree>" + sXmlMenu + "</tree>";
				return(sXmlMenu);
			}
			catch (Exception ex)
			{
				this.mLastError.Message = ex.Message ;
				sXmlMenu = "";
				return(sXmlMenu);
			}		
		}

		public string GetXMLMenu(string sFinYear)
		{
			string sXmlMenu = "";
			try
			{
				SqlCommand oComm = new SqlCommand("getUserMenu",this.mConn);
				oComm.CommandType =CommandType.StoredProcedure;
				oComm.Parameters.Add(new SqlParameter("@USERID",SqlDbType.VarChar));
				oComm.Parameters["@USERID"].Value = this.UserID;				

				oComm.Parameters.Add(new SqlParameter("@FINYEAR",SqlDbType.VarChar));
				oComm.Parameters["@FINYEAR"].Value = sFinYear.ToUpper() ;				

				System.Data.SqlClient.SqlDataReader oReader ;				
				ArrayList ArrOperations = new ArrayList();			
				oReader = oComm.ExecuteReader(); 
				// LOAD OPERATION ARRAY 
				while(oReader.Read())
				{
					Operation tmpOperation  = new Operation(); 
					tmpOperation.Id  =  oReader["OP_ID"].ToString () ;
					tmpOperation.ParentID=  oReader["PARENT_ID"].ToString ();
					tmpOperation.Name = oReader ["NAME"].ToString ();
					tmpOperation.Link =oReader ["LINK"].ToString ();
					ArrOperations.Add(tmpOperation);
				}
				oReader.Close ();
				//CREATE XML 
			
				foreach(Operation operation in ArrOperations)
				{
					if(operation.ParentID.CompareTo("0")==0  )
					{	   
						sXmlMenu += "<entity id = \""+operation.Name + "\" >" ;
						sXmlMenu += "<description>" +operation.Name +"</description>";
						sXmlMenu += "<OP_ID>" + operation.Id  + "</OP_ID>";
						sXmlMenu += "<PARENT_ID>" + operation.ParentID + "</PARENT_ID>";
						sXmlMenu += "<link>" + operation.Link + "</link>";						
						sXmlMenu += "<contents>" + getChild(operation.Id,ArrOperations) + "</contents>";						
						sXmlMenu += "</entity>";
					}
				}
				sXmlMenu = "<tree>" + sXmlMenu + "</tree>";
				return(sXmlMenu);
			}
			catch (Exception ex)
			{
				this.mLastError.Message = ex.Message ;
				sXmlMenu = "";
				return(sXmlMenu);
			}		
		}

		public string GetXMLMenuOptionWise(string sFinYear,string sCurrentMenuOpId)
		{
			string sXmlMenu = "";
			try
			{
				SqlCommand oComm = new SqlCommand("getUserMenu",this.mConn);
				oComm.CommandType =CommandType.StoredProcedure;
				oComm.Parameters.Add(new SqlParameter("@USERID",SqlDbType.VarChar));
				oComm.Parameters["@USERID"].Value = this.UserID;				

				oComm.Parameters.Add(new SqlParameter("@PARENTID",SqlDbType.VarChar));
				oComm.Parameters["@PARENTID"].Value = sCurrentMenuOpId;	

				oComm.Parameters.Add(new SqlParameter("@FINYEAR",SqlDbType.VarChar));
				oComm.Parameters["@FINYEAR"].Value = sFinYear.ToUpper() ;				

				System.Data.SqlClient.SqlDataReader oReader ;				
				ArrayList ArrOperations = new ArrayList();			
				oReader = oComm.ExecuteReader(); 
				// LOAD OPERATION ARRAY 
				while(oReader.Read())
				{
					Operation tmpOperation  = new Operation(); 
					tmpOperation.Id  =  oReader["OP_ID"].ToString () ;
					tmpOperation.ParentID=  oReader["PARENT_ID"].ToString ();
					tmpOperation.Name = oReader ["NAME"].ToString ();
					tmpOperation.Link =oReader ["LINK"].ToString ();
					ArrOperations.Add(tmpOperation);
				}
				oReader.Close ();
				//CREATE XML 
			
				foreach(Operation operation in ArrOperations)
				{
					if(operation.ParentID.CompareTo("0")==0  )
					{	   
						sXmlMenu += "<entity id = \""+operation.Name + "\" >" ;
						sXmlMenu += "<description>" +operation.Name +"</description>";
						sXmlMenu += "<OP_ID>" + operation.Id  + "</OP_ID>";
						sXmlMenu += "<PARENT_ID>" + operation.ParentID + "</PARENT_ID>";
						sXmlMenu += "<link>" + operation.Link + "</link>";						
						sXmlMenu += "<contents>" + getChild(operation.Id,ArrOperations) + "</contents>";						
						sXmlMenu += "</entity>";
					}
				}
				sXmlMenu = "<tree>" + sXmlMenu + "</tree>";
				return(sXmlMenu);
			}
			catch (Exception ex)
			{
				this.mLastError.Message = ex.Message ;
				sXmlMenu = "";
				return(sXmlMenu);
			}		
		}

		public int chkBusinessServerDate()
		{
			int iRetType;
			iRetType = 0;
			try
			{
				SqlCommand oCmd = new SqlCommand("getUserMenu",this.mConn);
				oCmd.CommandType =CommandType.StoredProcedure;
				oCmd.Parameters.Add(new SqlParameter("@USERID",SqlDbType.VarChar));
				oCmd.Parameters["@USERID"].Value = this.UserID;
				DataSet Response = new DataSet();
				SqlParameter RetVal = new SqlParameter("@RetVal",SqlDbType.Int);
				RetVal.Direction  = ParameterDirection.ReturnValue ; 
				oCmd.Parameters.Add(RetVal);
				SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);
				oDbAdptr.Fill(Response,"RESPONSE");
				iRetType = (int)oCmd.Parameters["@RetVal"].Value;
				oCmd.Dispose(); 
				return (iRetType);
			}
			catch (Exception ex)
			{
				this.mLastError.Message = ex.Message ;
				return(iRetType);
			}		
		}
	
		
		private string getChild(string operationId , ArrayList ArrOperation)
		{
			string childContent = "";
			foreach(Operation operation in  ArrOperation) 
			{				
				if ( operation.ParentID == operationId  )
				{
					childContent += "<entity id = \""+ operation.Name + "\" >" ;
					childContent += "<description>" + operation.Name +"</description>";
					childContent += "<OP_ID>" + operation.Id  + "</OP_ID>";
					childContent += "<PARENT_ID>" + operation.ParentID + "</PARENT_ID>";
					childContent += "<link>" + operation.Link + "</link>";
					childContent += "<contents>" + getChild(operation.Id,ArrOperation) + "</contents>";
					childContent += "</entity>";
				}
			
			}
			return(childContent);
			
		
		}

		/// <summary>
		/// update User session information in database
		/// It also updates the passed user session object
		/// </summary>
		/// <param name="oUserSession">User session object passed by ref</param>
		/// <returns>Return false if error accured. user GetLastError to get error</returns>
		/// 
		public bool UpdateUserSession(ref UserSession oUserSession)
		{
			System.Data.SqlClient.SqlCommand  oComm
				= new System.Data.SqlClient.SqlCommand();
			bool retVal;
			try
			{
				if(this.mConn == null)
				{
					this.mLastError.Message = Global.GetErrorMsg("ERR00023");
					this.mLastError.Details = null ;
					retVal = false;
				}
				else
				{
					string sSql;
					DateTime SessionTimeStamp = DateTime.Now; 					
					oComm.Connection = this.mConn;
					sSql = "UPDATE USER_SESSIONS SET LAST_ACTIVITY_ON = '"
						+ SessionTimeStamp.ToString("yyyy-MM-dd HH:mm:ss:fff")
						+"' WHERE SESSION_ID = '"
						+ oUserSession.SessionId +"'";  
					oComm.CommandText = sSql;
					oComm.ExecuteNonQuery();					
					oUserSession.LoginTime = SessionTimeStamp;
					retVal = true;
				}
			}
			catch(Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00024");
				this.mLastError.Details  = ex; 
					
				retVal = true;				
			}
			finally
			{
				oComm.Dispose(); 
			}
			return (retVal);
		}
		/// <summary>
		/// Make entry of user session
		/// </summary>
		/// <param name="oUserSession">Session object for the user</param>
		/// <returns>false if failed to add user session</returns>
		/// 
		public bool AddUserSession(UserSession oUserSession)
		{
			System.Data.SqlClient.SqlCommand  oComm
				= new SqlCommand();
			bool retVal;
			string sSql="";
			try
			{
				if(this.mConn == null)
				{
					this.mLastError.Message = Global.GetErrorMsg("ERR00023");
					this.mLastError.Details  = null ; 
					retVal = false;
				}
				else
				{					
					DateTime SessionTimeStamp = DateTime.Now; 					
					oComm.Connection = this.mConn;
					sSql = "INSERT INTO USER_SESSIONS "
						+" (USER_ID,SESSION_ID,LOGON_DATE,LAST_ACTIVITY_ON, IS_ACTIVE,FIN_YEAR,NSDL_DBNAME,CDSL_DBNAME,LOGGED_IN_IP,NSDL_DPID,CDSL_DPID) VALUES ("
						+ "'" + oUserSession.UserId +"',"
						+ "'" + oUserSession.SessionId +"',"
						+ "'" + SessionTimeStamp.ToString("yyyy-MM-dd HH:mm:ss:fff") + "'," 
						+ "'" + SessionTimeStamp.ToString("yyyy-MM-dd HH:mm:ss:fff") + "'," 
						+ " 'Y',"
						+ " '"+ oUserSession.FinYear +"',"
						+ " '"+ oUserSession.NSDLDBName +"',"
						+ " '"+ oUserSession.CDSLDBName +"',"
						+ " '"+ oUserSession.LoggedInIP +"',"
						+ " '"+ oUserSession.NSDLDPID +"'," 
						+ " '"+ oUserSession.CDSLDPID +"'"
						+ ")";						
					oComm.CommandText = sSql;
					try
					{
						oComm.ExecuteNonQuery();					
					}
					catch{}
					oUserSession.LoginTime = SessionTimeStamp;
					
					retVal = true;
				}
			}
			catch(Exception ex)
			{
				this.mLastError.Message = ex.Message +"[" + ex.StackTrace +"] " + "[" + sSql +"]" ; //Global.GetErrorMsg("ERR00024");
				this.mLastError.Details = ex ; 
				retVal = false;				
			}
			finally
			{
				oComm.Dispose(); 
			}
			return (retVal);
		}
		public bool RemoveRightToAllLocations()
		{			
			SqlCommand  oComm = new SqlCommand();			
			try
			{	
				oComm.Connection = this.mConn ;		
				oComm.CommandText = "UPDATE USER_MASTER SET ALL_LOC_ACCESS = 'N' WHERE USER_ID  = '" + this.UserID +"'" ;
				oComm.ExecuteNonQuery();		
				oComm.Dispose(); 
				return true ;
			}
			catch(Exception ex)
			{ 
				oComm.Dispose();
				this.mLastError.Message =  "Coudn't fetch Record";
				this.mLastError.Details = ex ; 
				return false;
			}			
		}
		public bool RemoveRightToAllFranchisees()
		{			
			SqlCommand  oComm = new SqlCommand();
			SqlCommand oComm1 = new SqlCommand();   		
			try
			{
				oComm.Connection = this.mConn ;		
				oComm.CommandText = "DELETE FROM FRANCHISEE_USERS WHERE USER_ID  = '" + this.UserID +"'" ;
				oComm.ExecuteNonQuery();		
				oComm.Dispose(); 
				return true ;
			}
			catch(Exception ex)
			{ 
				oComm.Dispose();
				oComm1.Dispose();
				this.mLastError.Message =  "Coudn't fetch Record";
				this.mLastError.Details = ex ; 
				return false;
			}			
		}
		public bool HasAccessToAllLocations(string Uid)		
		{			
			SqlCommand  oComm = new SqlCommand();
			oComm.Connection = this.mConn ;
			oComm.CommandText = "SELECT ALL_LOC_ACCESS FROM USER_MASTER WHERE USER_ID  = '" + Uid +"'" ;
			try
			{	
				string accessAll ; 
				accessAll = Convert.ToString(oComm.ExecuteScalar()).Trim(); 				
				if (accessAll=="Y")
					return true ;
				else 
					return false ;
				oComm.Dispose(); 
			}
			catch(Exception ex)
			{ 
				oComm.Dispose();
				this.mLastError.Message =  "Coudn't fetch Record";
				this.mLastError.Details = ex ; 
				return false;
			}			
		}
		public bool HasAccessToAllFranchisees(string Uid)		
		{			
			SqlCommand  oComm = new SqlCommand();
			oComm.Connection = this.mConn ;
			oComm.CommandText = "  select case when  " 
				+" (select count(1) from FRANCHISE_MASTER A with(nolock)  where A.STATUS='1002') = " 
				+" (SELECT count(1) FROM FRANCHISEE_USERS B with(nolock)  WHERE B.USER_ID='" + Uid +"') " 
				+"  then 'Y' else 'N' end " ;
 
			try
			{	
				string FranchaiseesAll ; 
				FranchaiseesAll = Convert.ToString(oComm.ExecuteScalar()).Trim(); 				
				if (FranchaiseesAll=="Y")
					return true ;
				else 
					return false ;
				oComm.Dispose(); 
			}
			catch(Exception ex)
			{ 
				oComm.Dispose();
				this.mLastError.Message =  "Coudn't fetch Record";
				this.mLastError.Details = ex ; 
				return false;
			}			
		}
		public System.Data.DataSet getUserLocationRights(string UserId,string IsViewOnly)
		{
			System.Data.DataSet oDSlLocations;
			System.Data.SqlClient.SqlDataAdapter oDaLocations;
			oDSlLocations = new System.Data.DataSet(); 
			try
			{	
				string sSql ;				
				if(IsViewOnly == "N")
				{
					sSql = "getUserLocationRights '"+UserId+"','"+this.UserID+"'";
				}
				else
				{
					sSql = "getUserLocationRights '"+UserId+"','"+this.UserID+"','"+IsViewOnly +"'";
				}
				oDaLocations = 
					new System.Data.SqlClient.SqlDataAdapter(sSql, this.mConn); 
				oDaLocations.Fill(oDSlLocations);
				return (oDSlLocations);				
			}
			catch(Exception ex)
			{ 
				this.mLastError.Message = Global.GetErrorMsg("ERR00000");
				this.mLastError.Details = ex ; 
				return(null);
			}			
		
		}
		public System.Data.DataSet GetUserFranchiseRights(string sUserId)
		{
			System.Data.DataSet oTblFranchiseDetails 
				= new System.Data.DataSet();           			
			try
			{						
				System.Data.SqlClient.SqlDataAdapter oDaFranchiseUser = 
					new System.Data.SqlClient.SqlDataAdapter(					
					 " select A.FRANCHISE_CODE,A.FRANCHISE_NAME, " 
					+" case when B.FRANCHISEE_CODE is null then 'N'  " 
					+" else 'Y'  " 
					+" end Status  " 
					+" from Franchise_master A left join (select * from FRANCHISEE_USERS where user_id ='"+sUserId+"') B " 
					+" on A.FRANCHISE_CODE = B.FRANCHISEE_CODE " 
					+" where A.STATUS='1002' " 
					,this.mConn ) ;
				oDaFranchiseUser.Fill(oTblFranchiseDetails);
				return (oTblFranchiseDetails);
			}
			catch(Exception ex)
			{ 
				this.mLastError.Message = Global.GetErrorMsg("ERR00000");
				this.mLastError.Details = ex ;
				return(null);
			}
		
		}
		public bool IsLoggedInAllowedIP(string IP,ref string Message)
		{
			try
			{
				SqlCommand sqlCmdIPRes=new SqlCommand ("select isnull(IP_RESTRICT,'N') 'IP_RESTRICT' from user_master where user_id=@USER_ID");
				sqlCmdIPRes.Connection = this.mConn;	
				sqlCmdIPRes.CommandType = CommandType.Text;	

				sqlCmdIPRes.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));
				sqlCmdIPRes.Parameters["@USER_ID"].Value = this.mUserId; 
				
				DataSet dsIPRes=new DataSet ();
				SqlDataAdapter dtApt=new SqlDataAdapter (sqlCmdIPRes);
				dtApt.Fill (dsIPRes);
				string IpRes="";
				foreach(DataRow dr in dsIPRes.Tables [0].Rows)
					IpRes=dr["IP_RESTRICT"].ToString ();

				if(IpRes=="Y" ||IpRes=="y")
				{
					SqlCommand sqlCmdIP=new SqlCommand ("select Allow_Ip from USER_ALLOW_IP where user_id=@USER_ID");
					sqlCmdIP.Connection = this.mConn;	
					sqlCmdIP.CommandType = CommandType.Text;	

					sqlCmdIP.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));
					sqlCmdIP.Parameters["@USER_ID"].Value = this.mUserId; 
				
					DataSet dsIP=new DataSet ();
					SqlDataAdapter dtAptIP=new SqlDataAdapter (sqlCmdIP);
					dtAptIP.Fill (dsIP);
					foreach(DataRow dr in dsIP.Tables [0].Rows)
					{
						if(dr["Allow_Ip"].ToString() ==IP ||dr["Allow_Ip"].ToString() =="127.0.0.1")
							return true;
					}
					Message="Can't Login From This IP";
					return false;
				}
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError.Message =ex.Message;;
				this.mLastError.Details = ex ; 
				return false;
			}
		
		}

		public bool IsLoggedInAllowedTimeSlot(ref string Message)
		{
			try
			{
				eDPBOS.Core.Classes.SecurityPolicySettings SecSettings=new eDPBOS.Core.Classes.SecurityPolicySettings ();
				SecSettings.DB_Connection=this.mConn; 
				if(!SecSettings.Initilize())
					Message="Unable To Get Security Configuration"; 

				DateTime dtFrom=new DateTime ();
				DateTime dtTo=new DateTime ();

				dtFrom=SecSettings.MARKET_START ;
				dtTo=SecSettings.MARKET_END;
				  
				if((DateTime.Now.Hour< dtFrom.Hour)&& (DateTime.Now.Minute < dtFrom.Minute))
				{
					Message="Can't Login Outside The Market Time" ;
					return false;
				}

				if((DateTime.Now.Hour >= dtTo.Hour)&&(DateTime.Now.Minute > dtTo.Minute))
				{
					Message="Can't Login Outside The Market Time" ;
					return false;
				}
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError.Message =ex.Message;;
				this.mLastError.Details = ex ; 
				return false;
			}
		}
		
		private void MarkSuspended(string User_id,string Reason)
		{
			try
			{

				string TDate=DateTime.Now.ToString ("yyyy/MM/dd hh:mm:ss");  
				SqlCommand sqlCmdUpdate=new SqlCommand ("update user_master set STATUS='S' where user_id=@USER_ID");
				sqlCmdUpdate.Connection = this.mConn;	
				sqlCmdUpdate.CommandType = CommandType.Text;	
				
				sqlCmdUpdate.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));
				sqlCmdUpdate.Parameters["@USER_ID"].Value = User_id;		

				sqlCmdUpdate.ExecuteNonQuery ();
                        
				SqlCommand sqlCmdUpdateStatus=new SqlCommand ("insert into USER_STATUS_HISTORY values(@USER_ID,@Status_Reason,@Status_changed_on,@ACTIVATED_ON)");
				sqlCmdUpdateStatus.Connection = this.mConn;	
				sqlCmdUpdateStatus.CommandType = CommandType.Text;	

				sqlCmdUpdateStatus.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));
				sqlCmdUpdateStatus.Parameters["@USER_ID"].Value = User_id;				
                       
				sqlCmdUpdateStatus.Parameters.Add(new SqlParameter("@Status_Reason",SqlDbType.VarChar,100));
				sqlCmdUpdateStatus.Parameters["@Status_Reason"].Value = Reason;				

				sqlCmdUpdateStatus.Parameters.Add(new SqlParameter("@Status_changed_on",SqlDbType.DateTime));
				sqlCmdUpdateStatus.Parameters["@Status_changed_on"].Value =DateTime.Now;//TDate; 			

				sqlCmdUpdateStatus.Parameters.Add(new SqlParameter("@ACTIVATED_ON",SqlDbType.DateTime));
				sqlCmdUpdateStatus.Parameters["@ACTIVATED_ON"].Value =DBNull.Value; 		

				try
				{
					sqlCmdUpdateStatus.ExecuteNonQuery();  
				}
				catch{}
			}
			catch(Exception ex)
			{
				this.mLastError.Message =ex.Message;;
				this.mLastError.Details = ex ; 
				
			}
		}
		public string CheckLastLoginDate(string UserId)
		{
			try
			{
				eDPBOS.Core.Classes.SecurityPolicySettings SecSettings=new eDPBOS.Core.Classes.SecurityPolicySettings ();    
				SecSettings.DB_Connection=this.mConn;
				SecSettings.Initilize();
 
				string query="select top 1 (logon_date)as Last_logon_date from user_sessions WHERE USER_ID=@USER_ID "
				+"AND logon_date NOT IN(select max(logon_date) from  user_sessions WHERE USER_ID=@USER_ID) order by logon_date desc";

				//eDPBOS.Core.Classes.SecurityPolicySettings SecSettiings=new eDPBOS.Core.Classes.SecurityPolicySettings ();  
				SqlCommand sqlCmdLastLogOn=new SqlCommand (query);  
				sqlCmdLastLogOn.Connection = this.mConn;	
				sqlCmdLastLogOn.CommandType = CommandType.Text;	

				sqlCmdLastLogOn.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));
				sqlCmdLastLogOn.Parameters["@USER_ID"].Value = UserId;			
                
				DataSet dsLastLogOn=new DataSet ();
				SqlDataAdapter dtApt=new SqlDataAdapter (sqlCmdLastLogOn);
				dtApt.Fill (dsLastLogOn);
				DateTime dtLastLogON=new DateTime ();

				//bool isvalidDate=true;
				foreach(DataRow dr in  dsLastLogOn.Tables[0].Rows )
				{
					if(dr["Last_logon_date"].ToString()!=DBNull.Value.ToString ()) 
					  dtLastLogON=Convert.ToDateTime(dr["Last_logon_date"].ToString()); 
				}
				
				return dtLastLogON.ToString("dd/MM/yyyy HH:mm:ss");
				//if(isvalidDate==false)
					//return true;

				/*//if(DateTime.Now.Day - dtLastLogON.Day >=5 && DateTime.Now.Year == dtLastLogON.Year && DateTime.Now.Month ==dtLastLogON.Month)   
				if(DateTime.Now.Day - dtLastLogON.Day >=SecSettings.UserInactivePeriod  || (DateTime.Now.Year != dtLastLogON.Year) || (DateTime.Now.Month != dtLastLogON.Month))   
				{
					MarkSuspended(UserId,"User Inactive"); 
					Message="User Inactive";
					return false;
				}
				*/
				//return true;
                
			}
			catch(Exception ex)
			{
				this.mLastError.Message =ex.Message;
				this.mLastError.Details = ex ; 
				return "";
			}
		}

		public int GetDateDiff(string DiffCri ,DateTime date)
		{
			try
			{
				if(DiffCri=="Day")
				{
					SqlCommand sqlCmdDiff=new SqlCommand ("select cast(abs(datediff(MINUTE,@Date,getdate()))as int) as Difference");
					sqlCmdDiff.Connection=this.mConn;
					sqlCmdDiff.CommandType=CommandType.Text;

					sqlCmdDiff.Parameters.Add(new SqlParameter("@Date",SqlDbType.DateTime));
					sqlCmdDiff.Parameters["@Date"].Value = date;
					return Convert.ToInt32(sqlCmdDiff.ExecuteScalar());
  				}
				if(DiffCri=="MINUTE")
				{
					SqlCommand sqlCmdDiff=new SqlCommand ("select cast(abs(datediff(MINUTE,@Date,getdate()))as int) as Difference");
					sqlCmdDiff.Connection=this.mConn;
					sqlCmdDiff.CommandType=CommandType.Text;

					sqlCmdDiff.Parameters.Add(new SqlParameter("@Date",SqlDbType.DateTime));
					sqlCmdDiff.Parameters["@Date"].Value = date;
   
					return Convert.ToInt32(sqlCmdDiff.ExecuteScalar());
				}

				if(DiffCri=="MONTH")
				{
					SqlCommand sqlCmdDiff=new SqlCommand ("select cast(abs(datediff(MONTH,@Date,getdate()))as int) as Difference");
					sqlCmdDiff.Connection=this.mConn;
					sqlCmdDiff.CommandType=CommandType.Text;

					sqlCmdDiff.Parameters.Add(new SqlParameter("@Date",SqlDbType.DateTime));
					sqlCmdDiff.Parameters["@Date"].Value = date;
   
					return Convert.ToInt32(sqlCmdDiff.ExecuteScalar());
				}
				return 1;
			}
			catch(Exception ex)
			{
				this.mLastError.Message =ex.Message;
				this.mLastError.Details = ex ; 
				return -1;
			}
		}

		public bool IsPwdExpier(string UserId,ref string Message)
		{
			try
			{
				#region old code
//					
//				int PassExp=0; 
//				bool isExist=true;
//
//				eDPBOS.Core.Classes.SecurityPolicySettings SecSettings=new eDPBOS.Core.Classes.SecurityPolicySettings ();     
//				SecSettings.DB_Connection=this.mConn;
//				SecSettings.Initilize ();
//
//				SqlCommand sqlCmdPass=new SqlCommand ("Select max (Password_No) as Password_No, max (Password_Modify_On) as Password_Modify_On from USER_PASSWORD_HISTORY where User_ID='"+ UserId +"'");     
//				sqlCmdPass.Connection = this.mConn;	
//				sqlCmdPass.CommandType = CommandType.Text;	
//
//				SqlDataAdapter DtAptPass=new SqlDataAdapter (sqlCmdPass);
//				DataSet dsPass=new DataSet ();
//				DtAptPass.Fill (dsPass);
//				 
//				DateTime dtModifyOn=new DateTime (1999,1,1);
//			
//				if(dsPass.Tables[0].Rows.Count!=0)   
//				{
//					foreach(DataRow dr in dsPass.Tables[0].Rows )
//					{
//						if(dr["Password_No"]==DBNull.Value)
//						{
//							isExist=false; 
//							break;
//						}
//			
//						dtModifyOn=Convert.ToDateTime(dr["Password_Modify_On"].ToString());  
//					}
//			
//					if(isExist==true)
//					{
//						PassExp=SecSettings.Pwd_Exp_Peroid;   
//						//int daydiff=System.Math.Abs(((DateTime.Now.Month-dtModifyOn.Month) *30)+DateTime.Now.Day -dtModifyOn.Day);
//						int daydiff=GetDateDiff("Day",dtModifyOn);
//						if(daydiff>=PassExp)        
//						{
//							// we will suspend the user and make entry in sytatus history
//					 
//							MarkSuspended(UserId,"Password Expier"); 
//							Message="Password Expires Contact Administrator";
//							return false;                     
//						}
//						else
//						{
//							//if((DateTime.Now.Day-dtModifyOn.Day<7) && (DateTime.Now.Month-dtModifyOn.Month==PassExp))        
//							if(daydiff<7)        
//							{
//								Message="Your Password Is Going To Expire in 7 Days";
//								return true;
//							}
//						}
//					}
//				}

				#endregion

				SqlCommand sqlCmdPass=new SqlCommand ("CHECK_USER_PASSWORD_EXPIRY");     
				sqlCmdPass.Connection = this.mConn;	
				sqlCmdPass.CommandType = CommandType.StoredProcedure;
				
				sqlCmdPass.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));
				sqlCmdPass.Parameters["@USER_ID"].Value = UserId;


				SqlParameter outParameter = new SqlParameter("@MESSAGE",SqlDbType.VarChar,50);			
				outParameter.Direction = ParameterDirection.Output;
				sqlCmdPass.Parameters.Add(outParameter);

				DataSet dsExp=new DataSet ();
				SqlDataAdapter dtApt=new SqlDataAdapter (sqlCmdPass);
				dtApt.Fill (dsExp);

				string SPMessage = sqlCmdPass.Parameters["@MESSAGE"].Value.ToString(); 	

				if(SPMessage=="PASSWORD EXPIRE")
				{
				
					//MarkSuspended(UserId,"Password Expier"); 
					Message="Password Expires Contact Administrator";
					
					
					//oreader.Close(); 
					return false;           
				}
				 
				Message=SPMessage;
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError.Message =ex.Message;;
				this.mLastError.Details = ex ; 
				return false;
			}

		}

		public bool IsUserSessionActive(string UserId)
		{
			System.Data.SqlClient.SqlCommand  oComm
				= new System.Data.SqlClient.SqlCommand();
			bool retVal;
			try
			{
				if(this.mConn == null)
				{
					this.mLastError.Message = Global.GetErrorMsg("ERR00023");
					this.mLastError.Details = null ; 
					retVal = false;
				}
				else
				{
					string sSql;
					DataSet DSLogin = new DataSet();
					DataSet ds = new DataSet();
					
					

					sSql ="SELECT * FROM USER_ROLE WHERE USER_ID='" + UserId + "' AND ROLE_ID=28";
					SqlDataAdapter dtApt= new SqlDataAdapter(sSql,this.mConn);
					dtApt.Fill(ds);
					if(	ds.Tables[0].Rows.Count == 0)
					{
						sSql="";
						sSql = "Select * from USER_SESSIONS WHERE USER_ID = '" + UserId + "'" +
							" and IS_ACTIVE = 'Y' ";			
						SqlDataAdapter oDataAdapter= new SqlDataAdapter(sSql,this.mConn);
						oDataAdapter.Fill(DSLogin,"User_sessions");
						if(DSLogin.Tables[0].Rows.Count != 0)
						{	
							this.mLastError.Message = Global.GetErrorMsg("ERR00002");
							retVal = true;
						}
						else
						{
							retVal = false;
						}
					}
					else
						retVal = false;


				}
			}
			catch(Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00002");
				this.mLastError.Details = ex ; 
				retVal = true;				
			}
			finally
			{
				oComm.Dispose(); 
			}
			return (retVal);

		}
		/// <summary>
		/// Update database and session update for session expiry
		/// </summary>
		/// <param name="oUserSession">User session object</param>
		/// <returns>false if error occured. Use GetLastError to get error </returns>
	
		public bool MarkSessionExpired(UserSession oUserSession)
		{
			System.Data.SqlClient.SqlCommand  oComm
				= new System.Data.SqlClient.SqlCommand();
			bool retVal;
			try
			{
				if(this.mConn == null)
				{
					this.mLastError.Message = Global.GetErrorMsg("ERR00023");
					this.mLastError.Details = null ; 
					retVal = false;
				}
				else
				{
					string sSql;
					DateTime SessionTimeStamp = DateTime.Now; 					
					oComm.Connection = this.mConn;
					sSql = "UPDATE USER_SESSIONS SET LAST_ACTIVITY_ON = "
						+ "'" + SessionTimeStamp.ToString("yyyy-MM-dd HH:mm:ss:fff") +"',"
						+" IS_ACTIVE = 'N' "						
						+" WHERE SESSION_ID = '"
						+ oUserSession.SessionId +"'";  					
					oComm.CommandText = sSql;
					oComm.ExecuteNonQuery();					
					retVal = true;
				}
			}
			catch(Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00000");
				this.mLastError.Details = ex ; ;
				retVal = false;				
			}
			finally
			{
				oComm.Dispose(); 
			}
			return (retVal);
		}
		/// <summary>
		/// get user info from database and updates member variables
		/// return false if error occured. mLastError is set to error code 
		/// </summary>
		public bool Initilize()
		{
			bool retVal;
			SqlDataReader oReader= null;								
			try 
			{
				SqlCommand oComm = new SqlCommand();
				oComm.Connection = this.mConn;								 
				oComm.CommandText = "SELECT USER_MASTER.USER_ID, NAME,"
                    + "NEW_VERSION_PWD ,ADDRESS1,ADDRESS2,ADDRESS3,ZIPCODE, CITY, STATE,IS_VIEWONLY, "
					+ "EMAIL, CONTACT_NO, DATABASE_USER_ID,STATUS, LOCATION_ID,USER_CATEGORY_CODE,LAST_MODIFIED_ON,LAST_MODIFYLOCATIONS_ON,LAST_MODIFYROLES_ON," 
					+ "isnull(NCFM_CERTIFIED,'N') 'NCFM_CERTIFIED',NCFM_VALIDITY ,isnull(CDSL_CERTIFIED,'N') 'CDSL_CERTIFIED', CDSL_VALIDITY, isnull(IP_RESTRICT,'N') 'IP_RESTRICT' , isnull(user_allow_ip.allow_ip,'') 'allow_ip' FROM USER_MASTER left join User_allow_ip"
					+" on USER_MASTER.user_id=User_allow_ip.user_id WHERE USER_MASTER.USER_ID = '" + this.mUserId + "'" ; 
				oReader = oComm.ExecuteReader();	
				if(oReader.Read())
				{
					this.mUserId = oReader["USER_ID"].ToString() ;				
					this.mUserName = oReader["NAME"].ToString();
					this.mDatabaseUserId = oReader["DATABASE_USER_ID"].ToString();
                    this.mPwd = oReader["NEW_VERSION_PWD"].ToString();		
					this.mAddress1  = oReader["ADDRESS1"].ToString();		
					this.mAddress2  = oReader["ADDRESS2"].ToString();		
					this.mAddress3 = oReader["ADDRESS3"].ToString();		
					this.mCity  = oReader["CITY"].ToString();		
					this.mContactNumber = oReader["CONTACT_NO"].ToString();		
					this.mEmail  = oReader["EMAIL"].ToString();		
					this.mLocationId  = oReader["LOCATION_ID"].ToString();		
					this.CategoryCode  = oReader["USER_CATEGORY_CODE"].ToString();
					this.mState = oReader["STATE"].ToString();		
					this.mStatus  = oReader["STATUS"].ToString();	
					this.mZipCode = oReader["ZIPCODE"].ToString();
					if(oReader["IS_VIEWONLY"].ToString()!="")
					{
						this.mIsViewOnly=Convert.ToChar(oReader["IS_VIEWONLY"].ToString());
					}
					else
					{
						this.mIsViewOnly='N';
					}
					this.mLastModifiedOn = System.DateTime.Parse(oReader["LAST_MODIFIED_ON"].ToString());//.ToString(); 
					this.mLastModifiedLocationOn = System.DateTime.Parse(oReader["LAST_MODIFYLOCATIONS_ON"].ToString());
					this.mLastModifiedRoleOn = System.DateTime.Parse(oReader["LAST_MODIFYROLES_ON"].ToString());
					this.NCFM_CERTIFIED=Convert.ToChar(oReader["NCFM_CERTIFIED"].ToString());  
					try
					{
						this.NCFM_VALIDITY=System.DateTime.Parse(oReader["NCFM_VALIDITY"].ToString()).ToString("dd/MM/yyyy");
					}
					catch
					{
						this.NCFM_VALIDITY = "dd/mm/yyyy";
					}

					this.CDSL_CERTIFIED =Convert.ToChar(oReader["CDSL_CERTIFIED"].ToString());  
					try
					{
						this.CDSL_VALIDITY =System.DateTime.Parse(oReader["CDSL_VALIDITY"].ToString()).ToString("dd/MM/yyyy");
					}
					catch
					{
						this.CDSL_VALIDITY = "dd/mm/yyyy";
					}
					this.IP_RESTRICT=Convert.ToChar(oReader["IP_RESTRICT"].ToString());   
					this.IP=oReader["allow_ip"].ToString (); 
					retVal = true;
				}
				else 
				{
					this.mLastError.Message = Global.GetErrorMsg("ERR00025") + " Invalid User Id";
					this.mLastError.Details = null ; 
					retVal = false;					
				}
			
			}
			catch (Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00025");
				this.mLastError.Details = ex ; 
				retVal = false;
				
			}
			if(oReader != null)
				oReader.Close();
			return (retVal);
		}
		
		public bool ValidateSecurityPolicyCheck(string User_id,char isValidPwd,string IP,int ConcUserCount,int ViewOnlyConcUserCount, ref DataTable dTable)
		{
			try
			{
			  SqlCommand SqlCmdChk=new SqlCommand ("PRC_ADMN_SECPOLICYCHECKS");
			 SqlCmdChk.Connection=this.mConn;
  	         SqlCmdChk.CommandType=CommandType.StoredProcedure;

			SqlCmdChk.Parameters.Add(new SqlParameter("@UserId",SqlDbType.VarChar,8));
			SqlCmdChk.Parameters["@UserId"].Value =this.mUserId;		
			
			SqlCmdChk.Parameters.Add(new SqlParameter("@LoginAttempt",SqlDbType.Char,1));
			SqlCmdChk.Parameters["@LoginAttempt"].Value =isValidPwd;		

			SqlCmdChk.Parameters.Add(new SqlParameter("@IPADD",SqlDbType.VarChar,15));
			SqlCmdChk.Parameters["@IPADD"].Value =IP;	
	
			SqlCmdChk.Parameters.Add(new SqlParameter("@DpDeliteCall",SqlDbType.VarChar,15));
			SqlCmdChk.Parameters["@DpDeliteCall"].Value ="Y";

			SqlCmdChk.Parameters.Add(new SqlParameter("@ConcUserCount",SqlDbType.Int));
			SqlCmdChk.Parameters["@ConcUserCount"].Value =ConcUserCount;

			SqlCmdChk.Parameters.Add(new SqlParameter("@ViewOnlyConcUserCount",SqlDbType.Int));
			SqlCmdChk.Parameters["@ViewOnlyConcUserCount"].Value =ViewOnlyConcUserCount;

			SqlParameter outParameter = new SqlParameter("@RetVal",SqlDbType.VarChar,10);			
			outParameter.Direction = ParameterDirection.Output;
			SqlCmdChk.Parameters.Add(outParameter);
			
            DataSet ds;
			SqlDataAdapter dtApt;
			ds=new DataSet ();
			dtApt=new SqlDataAdapter (SqlCmdChk);
			dtApt.Fill(ds);
			string Message="";
			Message = SqlCmdChk.Parameters["@RetVal"].Value.ToString(); 

				if(Message=="FALSE") 
				{
					dTable=ds.Tables[0];  
					return false;
				}
				else
                    return true; 

			}
			catch(Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00025");
				this.mLastError.Details = ex ; 
				return false;
			}
		}

		public bool isValidPassword(string sPassWord)
		{			
			bool retVal;
			string sPlainPwd = Util.DecryptText(this.mPwd);
			retVal = sPlainPwd.Equals(sPassWord);
//			DataTable resDtable=new DataTable (); 
//			if(retVal==true)
//			{
//				if(!ValidateSecurityPolicyCheck(this.mUserId,'T',this.LoggedInIP,ref resDtable))
//				{
//					string Message=null;
//					foreach(DataRow dr in resDtable.Rows)
//					{
//						Message+=dr["ERRMSG"].ToString ();  
//					}
//					this.mLastError.Message = Message;
//					return false;
//				}
//			}
			if(retVal == false)
			{
				#region my code(ajay)
				//				eDPBOS.Core.Classes.SecurityPolicySettings SecSettings=new eDPBOS.Core.Classes.SecurityPolicySettings ();
				//				SecSettings.DB_Connection=this.mConn;
				//				SecSettings.Initilize ();
				//				
				//				SqlCommand sqlCmdAtmpt=new SqlCommand ("Select max (First_Invalid_Login), Attempt_Count from INVALID_LOGIN_ATTEMPTS Where status='D' and User_ID=@User_ID group by Attempt_Count");
				//				sqlCmdAtmpt.Connection = this.mConn;	
				//				sqlCmdAtmpt.CommandType = CommandType.Text;	
				//
				//				sqlCmdAtmpt.Parameters.Add(new SqlParameter("@User_ID",SqlDbType.VarChar));
				//				sqlCmdAtmpt.Parameters["@User_ID"].Value = this.mUserId;		
				//			
				//				DataSet dsAtmpt=new DataSet ();
				//				SqlDataAdapter dtApt=new SqlDataAdapter (sqlCmdAtmpt);
				//				dtApt.Fill (dsAtmpt);
				//
				//				if(dsAtmpt.Tables[0].Rows.Count==0)
				//				{
				//					string Tdate=DateTime.Now.ToString ();  
				//					SqlCommand sqlCmdInsAtmpt=new SqlCommand ("insert into INVALID_LOGIN_ATTEMPTS values(@User_id,@First_Invalid_Login,@Attempt_Count,@Status)");
				//					sqlCmdInsAtmpt.Connection = this.mConn;	
				//					sqlCmdInsAtmpt.CommandType = CommandType.Text;	
				//
				//					sqlCmdInsAtmpt.Parameters.Add(new SqlParameter("@User_id",SqlDbType.VarChar,8));
				//					sqlCmdInsAtmpt.Parameters["@User_id"].Value = this.mUserId;		
				//
				//					sqlCmdInsAtmpt.Parameters.Add(new SqlParameter("@First_Invalid_Login",SqlDbType.DateTime));
				//					sqlCmdInsAtmpt.Parameters["@First_Invalid_Login"].Value =Tdate ;		
				//
				//					sqlCmdInsAtmpt.Parameters.Add(new SqlParameter("@Attempt_Count",SqlDbType.Int,4));
				//					sqlCmdInsAtmpt.Parameters["@Attempt_Count"].Value =1;		
				//
				//					sqlCmdInsAtmpt.Parameters.Add(new SqlParameter("@Status",SqlDbType.Char,1 ));
				//					sqlCmdInsAtmpt.Parameters["@Status"].Value ='A';
				//	
				//					sqlCmdInsAtmpt.ExecuteNonQuery ();
				//				}
				//				else
				//				{
				//				
				//				}

				

				//				eDPBOS.Core.Classes.SecurityPolicySettings SecSettings=new eDPBOS.Core.Classes.SecurityPolicySettings ();
				//				SecSettings.DB_Connection=this.mConn;
				//				bool res=SecSettings.Initilize ();
				//				if(SecSettings.Pwd_Attempt_Allow!=-1 && SecSettings.InvalidPwd_Attempt_Period!=-1)
				//				{
				//					SqlCommand sqlCmdAtmpt=new SqlCommand ("INVALID_LOGIN_ATTEMPT");
				//					sqlCmdAtmpt.Connection = this.mConn;	
				//					sqlCmdAtmpt.CommandType = CommandType.StoredProcedure ;	
				//
				//					sqlCmdAtmpt.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));
				//					sqlCmdAtmpt.Parameters["@USER_ID"].Value =this.mUserId;		
				//			
				//					SqlParameter outParameter = new SqlParameter("@MESSAGE",SqlDbType.VarChar,50);			
				//					outParameter.Direction = ParameterDirection.Output;
				//					sqlCmdAtmpt.Parameters.Add(outParameter);
				//
				//					SqlDataReader oreader=sqlCmdAtmpt.ExecuteReader ();
				//				
				//					string Message = sqlCmdAtmpt.Parameters["@MESSAGE"].Value.ToString(); 
				//
				//					if(Message!="")
				//						this.mLastError.Message = Message;//Global.GetErrorMsg("ERR00001");
				//					else
				//						this.mLastError.Message = Global.GetErrorMsg("ERR00001");
				//					this.mLastError.Details = null ; 
				//				}
				//				
				//			}
				//			else
				//			{
				//				string strSql= "UPDATE INVALID_LOGIN_ATTEMPTS ";
				//				strSql+="SET STATUS = 'D' WHERE FIRST_INVALID_LOGIN= ";
				//				strSql+="(SELECT MAX(FIRST_INVALID_LOGIN)FROM INVALID_LOGIN_ATTEMPTS WHERE  USER_ID=@USER_ID AND STATUS='A')";
				//
				//				SqlCommand sqlCmdUpdateSta=new SqlCommand (strSql);
				//				sqlCmdUpdateSta.Connection = this.mConn;	
				//				sqlCmdUpdateSta.CommandType = CommandType.Text;	
				//
				//				sqlCmdUpdateSta.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar,8));
				//				sqlCmdUpdateSta.Parameters["@USER_ID"].Value =this.mUserId;		
				//
				//				sqlCmdUpdateSta.ExecuteNonQuery();  
				//			}
				#endregion

				//DataTable resDtable=new DataTable (); 
				this.mLastError.Message = Global.GetErrorMsg("ERR00001");
//
//				if(!ValidateSecurityPolicyCheck(this.mUserId,'F',this.LoggedInIP,ref resDtable))
//				{
//					string Message=null;
//					foreach(DataRow dr in resDtable.Rows)
//					{
//						Message+=dr["ERRMSG"].ToString ();  
//					}
//					this.mLastError.Message = Message;
//					retVal=false;
//				}

			}
				return retVal;
		}

		public void UpdateActiveOnDate(string UserId)
		{

			try
			{
				string strSql="";
				strSql="select status_reason,Status_changed_on from USER_STATUS_HISTORY where Status_changed_on =";
				strSql+="(select max(Status_changed_on) from USER_STATUS_HISTORY where User_ID='"+ UserId +"')";
								
				SqlCommand sqlCmd=new SqlCommand  (strSql);
				sqlCmd.Connection = this.mConn;	
				sqlCmd.CommandType = CommandType.Text;	
						
				DataSet dsStatus=new DataSet ();
				SqlDataAdapter DtApt;
				DtApt=new SqlDataAdapter(sqlCmd);
				DtApt.Fill (dsStatus);

				string strSqlSta="";

				strSqlSta+=" UPDATE USER_STATUS_HISTORY SET ACTIVATED_ON =GETDATE() ";
				strSqlSta+=" WHERE USER_ID='"+UserId+"' and";
				strSqlSta+=" Status_changed_on =";
				strSqlSta+="(select max(Status_changed_on) from USER_STATUS_HISTORY where User_ID='"+ UserId +"')";

				SqlCommand sqlCmdUpdate=new SqlCommand (strSqlSta);
				sqlCmdUpdate.Connection = this.mConn;	
				sqlCmdUpdate.CommandType = CommandType.Text;	
				sqlCmdUpdate.ExecuteNonQuery ();

			}
			catch(Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00016");
				this.mLastError.Details = ex ; 
			}

		}
		public bool IsUserExistInDeMATrix(string UserId)
		{
			int iCount = 0;
			bool retVal=true;
			string SqlQuery ="SELECT COUNT(*) FROM USER_MASTER WHERE USER_ID= '"+ UserId +"'";
			try
			{				
				SqlCommand oCommand = new SqlCommand();
				oCommand.Connection = this.mConn;	
				oCommand.CommandType = CommandType.Text;	
				oCommand.CommandText = SqlQuery;				
				iCount = Convert.ToInt32(oCommand.ExecuteScalar());
				if(iCount > 0)
					retVal = true;
				else
					retVal = false;
					
				return retVal;
			}
			catch(Exception ex)
			{
				this.mLastError.Details = ex ; 
				return false;
			}
		}
		public string GetUserStatus(string UserId)
		{
			string sStatus="";			
			string SqlQuery ="SELECT STATUS FROM USER_MASTER WHERE USER_ID= '"+ UserId +"'";
			try
			{
				string pwd=null;
				SqlCommand oCommand = new SqlCommand();
				oCommand.Connection = this.mConn;	
				oCommand.CommandType = CommandType.Text;	
				oCommand.CommandText = SqlQuery;				
				sStatus = Convert.ToString(oCommand.ExecuteScalar());
				
				return sStatus;
			}
			catch(Exception ex)
			{
				this.LastError.Message = ex.Message;
				return "";
			}
		}
		public bool isUserActive(string UserId)
		{
				string status;
			bool retVal=true;
			string SqlQuery ="SELECT STATUS FROM USER_MASTER WHERE USER_ID= '"+ UserId +"'";
			try
			{
				string pwd=null;
				SqlCommand oCommand = new SqlCommand();
				oCommand.Connection = this.mConn;	
				oCommand.CommandType = CommandType.Text;	
				oCommand.CommandText = SqlQuery;				
				status = Convert.ToString(oCommand.ExecuteScalar());
				if(status.ToUpper() == "C")
				{
					this.mLastError.Message = "Your account has been Closed, \n Contact Administrator";
					this.mLastError.Details = null ; 
					retVal = false;
				}
				else if((status.ToUpper() == "A"))
				{
					retVal= true;
				}
				else 
				{
					if(status.ToUpper() =="S")
					{
						eDPBOS.Core.Classes .SecurityPolicySettings SecSettings=new eDPBOS.Core.Classes.SecurityPolicySettings ();
						SecSettings.DB_Connection=this.mConn;
						SecSettings.Initilize();

						if(SecSettings.GetSUSPENSION_PERIOD!=-1)
						{

							/* code added by ajay to check whether user is within suspention peroid or not */
							string strSql=null;
							strSql="select status_reason,Status_changed_on from USER_STATUS_HISTORY where Status_changed_on =";
							strSql+="(select max(Status_changed_on) from USER_STATUS_HISTORY where User_ID='"+ UserId +"')";
							
							SqlCommand sqlCmd=new SqlCommand  (strSql);
							sqlCmd.Connection = this.mConn;	
							sqlCmd.CommandType = CommandType.Text;	
					
							DataSet dsStatus=new DataSet ();
							SqlDataAdapter DtApt;

					
							DtApt=new SqlDataAdapter(sqlCmd);
							DtApt.Fill (dsStatus);
 

							DateTime dtStatus=new DateTime (); 
							string Status_Reason=null;
							int Suspension_peroid=SecSettings.GetSUSPENSION_PERIOD;
							
                            
							foreach(DataRow dr in dsStatus.Tables[0].Rows)
							{
								dtStatus=Convert.ToDateTime(dr["Status_changed_on"].ToString ());
								Status_Reason=dr["status_reason"].ToString ();
							}

							if(Status_Reason=="Suspended By Admin")
							{
								this.mLastError.Message = Global.GetErrorMsg("ERR00003");
								this.mLastError.Details = null ; 
								return false;
							}
							if(dtStatus.Date.Day == DateTime.Today.Day   && dtStatus.Date.Month == DateTime.Today.Month  && dtStatus.Date.Year  == DateTime.Today.Year  )
							{  
								if(Suspension_peroid!=-2)
								{

									if(Suspension_peroid==-1)
									{
										this.mLastError.Message = Global.GetErrorMsg("ERR00003");
										this.mLastError.Details = null ; 
										retVal = false;
									}
									else
									{
									
										int diff=((DateTime.Now.Hour-dtStatus.Hour) * 60)+(DateTime.Now.Minute- dtStatus.Minute);
			 
										if(diff <Suspension_peroid)    
										{
											this.mLastError.Message="You Are Suspended \n Contact Administrator"+Status_Reason;  
											this.mLastError.Details = null ; 
											retVal = false;
										}
										else
										{
											SqlCommand sqlCmdUpdate=new SqlCommand ("update user_master set STATUS='A' where user_id='"+ UserId +"'");
											sqlCmdUpdate.Connection = this.mConn;	
											sqlCmdUpdate.CommandType = CommandType.Text;	
											sqlCmdUpdate.ExecuteNonQuery ();
											 

											if(Status_Reason=="User Inactive")
											{
												strSql=null;
												strSql="update user_sessions set logon_date='"+DateTime.Now.ToString("yyyy/MM/dd")+"' where logon_date=(select max(logon_date)from user_sessions where user_id='"+ UserName +"')";
												SqlCommand sqlCmdUpdateSes=new SqlCommand (strSql);
												sqlCmdUpdateSes.Connection = this.mConn;	
												sqlCmdUpdateSes.CommandType = CommandType.Text;	
												sqlCmdUpdateSes.ExecuteNonQuery ();
											}

											UpdateActiveOnDate(UserId);
											retVal=true;	
										}
									}
								}
								else
								{
									SqlCommand sqlCmdUpdate=new SqlCommand ("update user_master set STATUS='A' where user_id='"+ UserId +"'");
									sqlCmdUpdate.Connection = this.mConn;	
									sqlCmdUpdate.CommandType = CommandType.Text;	
									sqlCmdUpdate.ExecuteNonQuery ();
									
									if(Status_Reason=="User Inactive")
									{
										strSql=null;
										strSql="update user_sessions set logon_date='"+DateTime.Now.ToString("yyyy/MM/dd")+"' where logon_date=(select max(logon_date)from user_sessions where user_id='"+ UserName +"')";
										SqlCommand sqlCmdUpdateSes=new SqlCommand (strSql);
										sqlCmdUpdateSes.Connection = this.mConn;	
										sqlCmdUpdateSes.CommandType = CommandType.Text;	
										sqlCmdUpdateSes.ExecuteNonQuery ();
									}
									UpdateActiveOnDate(UserId);
									retVal=true;	
								}
							}
							else
							{
								SqlCommand sqlCmdUpdate=new SqlCommand ("update user_master set STATUS='A' where user_id='"+ UserId +"'");
								sqlCmdUpdate.Connection = this.mConn;	
								sqlCmdUpdate.CommandType = CommandType.Text;	
								sqlCmdUpdate.ExecuteNonQuery ();
								
								if(Status_Reason=="User Inactive")
								{
									strSql=null;
									strSql="update user_sessions set logon_date='"+DateTime.Now.ToString("yyyy/MM/dd")+"' where logon_date=(select max(logon_date)from user_sessions where user_id='"+ UserName +"')";
									SqlCommand sqlCmdUpdateSes=new SqlCommand (strSql);
									sqlCmdUpdateSes.Connection = this.mConn;	
									sqlCmdUpdateSes.CommandType = CommandType.Text;	
									sqlCmdUpdateSes.ExecuteNonQuery ();
								}
								UpdateActiveOnDate(UserId);
								retVal=true;	
							}
						}
						else
						{
							this.mLastError.Message = "Your user account has been suspended, \n Contact Administrator";
							this.mLastError.Details = null ; 

							
							retVal = false;
						}
					}
					
				}
				// ajay's code ends here

				return retVal;
			}
			catch(Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00016");
				this.mLastError.Details = ex ; 
				return false;
			}

			
		}

		public bool CheckPWDValidity(string sNewPwd,ref string Message)
		{
			if(IsSessionActive())
			{
				Message = this.LastError.Message;
				return false;
			}

			try
			{
				string sNewEncryptedPwd = Util.EncryptText(sNewPwd);
				bool retVal;
				retVal = false;

				string pwd=null;
				eDPBOS.Core.Classes.SecurityPolicySettings SecSettings=new eDPBOS.Core.Classes.SecurityPolicySettings ();
				SecSettings.DB_Connection=this.mConn;
				SecSettings.Initilize ();
				int cnt=0;	
				bool isValid=false;

				if(SecSettings.Pwd_Repetation_No!=-1)
				{
					SqlCommand sqlCmdRept=new SqlCommand ("select max(password_no) as PASSWORD_NO from user_password_history where user_id='"+this.UserID+"'");
					sqlCmdRept.Connection=this.mConn;
					sqlCmdRept.CommandType=CommandType.Text ;  
					DataSet ds=new DataSet ();
					SqlDataAdapter dtApt=new SqlDataAdapter (sqlCmdRept);
					dtApt.Fill (ds);	   
					
					
					foreach(DataRow dr in ds.Tables[0].Rows)
					{
						if(dr["PASSWORD_NO"].ToString()==DBNull.Value.ToString ())
						{
							isValid=true;
							break;
						}
						else
						{
							cnt=Convert.ToInt32(dr["PASSWORD_NO"].ToString());
							if(cnt < SecSettings.Pwd_Repetation_No)
								isValid=true; 
							if(cnt == SecSettings.Pwd_Repetation_No)
								isValid=false; 

						}
					}
					//					}

				}
					if(isValid==true)
					{
						SqlCommand sqlCmdPass=new SqlCommand ("select password from user_password_history where user_id=@User_ID");
						sqlCmdPass.Connection=this.mConn;
						sqlCmdPass.CommandType=CommandType.Text ;  

						sqlCmdPass.Parameters.Add("@User_id",SqlDbType.VarChar,8 );  
						sqlCmdPass.Parameters["@User_id"].Value = this.mUserId; 

						DataSet dsPass=new DataSet ();
						SqlDataAdapter dtAptPass=new SqlDataAdapter (sqlCmdPass);
						dtAptPass.Fill (dsPass);	   
						bool isValidPWD=true;

						foreach(DataRow dr in dsPass.Tables[0].Rows)
							if(sNewPwd==Util.DecryptText(dr["password"].ToString()))
							{
								isValidPWD=false; 
								break;
							}
				
						if(isValidPWD==false) 
						{
							Message = "You Can't Repeat Last"+SecSettings.Pwd_Repetation_No.ToString()+"Passwords" ;
							return false;
						}
                            
						SqlCommand sqlCmdIns=new SqlCommand ("insert into user_password_history values(@User_id,@PASSWORD_NO,@PASSWORD,@PASSWORD_MODIFY_ON)");
						sqlCmdIns.Connection=this.mConn;
						sqlCmdIns.CommandType=CommandType.Text ;  

						sqlCmdIns.Parameters.Add("@User_id",SqlDbType.VarChar,8 );  
						sqlCmdIns.Parameters["@User_id"].Value = this.mUserId; 

						sqlCmdIns.Parameters.Add("@PASSWORD_NO",SqlDbType.Int,4 );  
						sqlCmdIns.Parameters["@PASSWORD_NO"].Value = cnt+1; 

						sqlCmdIns.Parameters.Add("@PASSWORD",SqlDbType.NVarChar,200 );  
						sqlCmdIns.Parameters["@PASSWORD"].Value = sNewEncryptedPwd; 

						sqlCmdIns.Parameters.Add("@PASSWORD_MODIFY_ON",SqlDbType.DateTime);  
						sqlCmdIns.Parameters["@PASSWORD_MODIFY_ON"].Value = DateTime.Now;

						try
						{
							sqlCmdIns.ExecuteNonQuery();   
						}
						catch{}
						
					}
					else
					{
						SqlCommand sqlCmdPass=new SqlCommand ("select password from user_password_history where user_id=@User_ID");
						sqlCmdPass.Connection=this.mConn;
						sqlCmdPass.CommandType=CommandType.Text ;  

						sqlCmdPass.Parameters.Add("@User_id",SqlDbType.VarChar,8 );  
						sqlCmdPass.Parameters["@User_id"].Value = this.mUserId; 

						DataSet dsPass=new DataSet ();
						SqlDataAdapter dtAptPass=new SqlDataAdapter (sqlCmdPass);
						dtAptPass.Fill (dsPass);	   
						bool isValidPass=true;
						
						foreach(DataRow dr in dsPass.Tables[0].Rows)
						{
							if(sNewPwd==Util.DecryptText(dr["password"].ToString()))
							{
								isValidPass=false; 
								break;
							}
							//							pwd=Util.Decrypt(dr["password"].ToString().Trim() );
							//							//Message="asASAS"+sNewEncryptedPwd+isValidPass.ToString () ;
							//							Message="asASAS"+Util.EncryptText(sNewPwd)+isValidPass.ToString () ;
						}
						if(!isValidPass)
						{
							Message = "You Can't Repeat Last"+SecSettings.Pwd_Repetation_No.ToString()+"Passwords" ;
							return false;
						}

						SqlCommand sqlCmdUPPass=new SqlCommand ("update user_password_history set password=@Password ,PASSWORD_MODIFY_ON=@PASSWORD_MODIFY_ON where user_id=@User_id and password_no=1");
						sqlCmdUPPass.Connection=this.mConn;
						sqlCmdUPPass.CommandType=CommandType.Text ; 

						sqlCmdUPPass.Parameters.Add("@Password",SqlDbType.NVarChar,200);  
						sqlCmdUPPass.Parameters["@Password"].Value = sNewEncryptedPwd; 
						
						sqlCmdUPPass.Parameters.Add("@User_id",SqlDbType.VarChar,8 );  
						sqlCmdUPPass.Parameters["@User_id"].Value = this.mUserId; 

						sqlCmdUPPass.Parameters.Add("@PASSWORD_MODIFY_ON",SqlDbType.DateTime);  
						sqlCmdUPPass.Parameters["@PASSWORD_MODIFY_ON"].Value = DateTime.Now  ; 
						
						sqlCmdUPPass.ExecuteNonQuery();  
						return true;

					
					}
					return true;
				//}
				//return true;
			}
			catch(Exception ex)
			{
				Message=ex.Message+ex.StackTrace;  
				this.mLastError.Message = Global.GetErrorMsg("ERR00016");
				this.mLastError.Details = ex ; 
				return false;
			}
		}

		/// <summary>
		/// Updates password into database
		/// </summary>
		/// <param name="sPwd">New password plian text format (w/o encryption)</param>
		/// <returns>bool :True if able to update password otherwise False. Use getLastError to get detail error message</returns>
		
		public void UpdatePasswordHistory()
		{
			try
			{
				SqlCommand sqlCmdPass=new SqlCommand ("select count(PASSWORD_NO) from user_password_history where user_id=@User_id");
				sqlCmdPass.Connection=this.mConn;
				sqlCmdPass.CommandType=CommandType.Text ; 
                 
				DataSet dsPass=new DataSet ();
				SqlDataAdapter dtApt=new SqlDataAdapter (sqlCmdPass);
				dtApt.Fill(dsPass);
 
				int cnt=0;
				foreach(DataRow dr in dsPass.Tables[0].Rows)
					 cnt=Convert.ToInt32(dr["PASSWORD_NO"].ToString ());

				if(cnt!=0)
				{
					SqlCommand sqlCmdUPPass=new SqlCommand ("update user_password_history set PASSWORD_MODIFY_ON=@PASSWORD_MODIFY_ON where PASSWORD_MODIFY_ON=(select max(PASSWORD_MODIFY_ON) from user_password_history where user_id=@User_id)");
					sqlCmdUPPass.Connection=this.mConn;
					sqlCmdUPPass.CommandType=CommandType.Text ; 

					sqlCmdUPPass.Parameters.Add("@User_id",SqlDbType.VarChar,8 );  
					sqlCmdUPPass.Parameters["@User_id"].Value = this.mUserId; 

					sqlCmdUPPass.Parameters.Add("@PASSWORD_MODIFY_ON",SqlDbType.DateTime);  
					sqlCmdUPPass.Parameters["@PASSWORD_MODIFY_ON"].Value = DateTime.Now  ; 
						
					sqlCmdUPPass.ExecuteNonQuery();  
				}

			}
			catch(Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00016");
				this.mLastError.Details = ex ; 
			}
		}
		
		public bool IsSessionActive()
		{			 
			bool retVal = false;
			try
			{  
				SqlCommand  oComm = new SqlCommand();
				oComm.CommandText = "select count(1) from user_sessions where [user_id] = '" + this.UserID + "' and is_active = 'Y'";
				oComm.Connection = this.mConn;
				int ActiveSessions = Convert.ToInt32(oComm.ExecuteScalar());
				if(ActiveSessions > 1)
				{
					retVal = true;
					this.mLastError.Message = "Can not change the password, because user '" + this.UserID + "' is currently logged on";
				}
			}
			catch(Exception ex)
			{
				this.mLastError.Message = ex.Message + " : "+ ex.StackTrace;
				this.mLastError.Details = ex;
				retVal = false;
			}
			return(retVal);
		}

		public string GetUserPassword(string sUserId)
		{			 
			try
			{  
				SqlCommand  oComm = new SqlCommand();
				oComm.CommandText = "select pwd from user_master where [user_id] = '" + sUserId + "'";
				oComm.Connection = this.mConn;
				return Util.DecryptText(Convert.ToString(oComm.ExecuteScalar()));
			}
			catch(Exception ex)
			{
				this.mLastError.Message = ex.Message + " : "+ ex.StackTrace;
				this.mLastError.Details = ex;
				return "";
			}
		}
		public string GetUserMobileno(string sUserId)
		{
			try
			{
				SqlCommand oComm = new SqlCommand();
				oComm.CommandText = "select CONTACT_NO from user_master where [user_id] = '" + sUserId + "'";
				oComm.Connection = this.mConn;
				return Convert.ToString(oComm.ExecuteScalar());
			}
			catch (Exception ex)
			{
				this.mLastError.Message = ex.Message + " : " + ex.StackTrace;
				this.mLastError.Details = ex;
				return "";
			}
		}
		public bool TwoFactorAuthAuditLog(string username, string ReferenceId)
		{
			bool retVal;
			retVal = false;
			try
			{
				SqlCommand oCmd = new SqlCommand();
				oCmd.CommandText = "Insert into TwoFactor_Auth_Audit_Log values('" + username + "','" + ReferenceId + "','" + DateTime.Now.ToString() + "') ";
				oCmd.Connection = this.mConn;
				oCmd.ExecuteNonQuery();
				retVal = true;
			}
			catch (Exception ex)
			{
				retVal = false;
			}
			return retVal;
		}

		public bool ChangePwd(string sNewPwd)
		{			 
			string sNewEncryptedPwd = Util.EncryptText(sNewPwd);
			bool retVal;
			retVal = false;
			try
			{  
                /*PWD Replaced with NEW_VERSION_PWD in below query at time of migration in 3.5*/
				System.Data.SqlClient.SqlCommand  oComm = new System.Data.SqlClient.SqlCommand();
				oComm.CommandText = "UPDATE USER_MASTER SET NEW_VERSION_PWD = N'" + sNewEncryptedPwd 
					+"' WHERE USER_ID = '" + this.UserID + "'";
				oComm.Connection = this.mConn;
				oComm.ExecuteNonQuery();	
				retVal = true;
			}
			catch(Exception ex)
			{
				this.mLastError.Message = ex.Message + " : "+ ex.StackTrace;
				this.mLastError.Details = ex ; 
				retVal = false;
			}
			return(retVal);
		}

		public bool RemoveAllOperations()
		{
			
			try 
			{					
				SqlCommand oComm = new SqlCommand();     					
				oComm.Connection = this.mConn  ;
				oComm.Transaction = this.mTrans;
				oComm.CommandText = "DELETE FROM  USER_OPERATION WHERE  USER_ID = '" + this.UserID + "'" ; 					
				oComm.ExecuteNonQuery(); 
				return(true) ;
			}					
			catch(Exception ex )		
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00000");
				this.mLastError.Details = ex ; 
				return(false);
			}
		
		
		}
		public bool RemoveAllRoles()
		{
			
			try 
			{					
				SqlCommand oComm = new SqlCommand();     					
				oComm.Connection = this.mConn  ;
				oComm.Transaction = this.mTrans;
				//oComm.CommandText = "DELETE FROM  USER_ROLE WHERE  USER_ID = '" + this.UserID + "'" ; 					
				//oComm.ExecuteNonQuery(); 

				SqlCommand oComDateMod = new SqlCommand();  
				oComDateMod.Connection = this.mConn  ;
				oComDateMod.Transaction = this.mTrans;
				oComDateMod.CommandText = "UPDATE ROLE_MASTER SET LAST_MODIFYUSER_ON = getdate() "+ 
					"WHERE ROLE_ID = ANY(SELECT ROLE_ID FROM USER_ROLE WHERE USER_ID='"+this.UserID+"')" ; 					
				oComDateMod.ExecuteNonQuery(); 
				
				SqlCommand oComm1 = new SqlCommand();     					
				oComm1.Connection = this.mConn  ;
				oComm1.Transaction = this.mTrans;
				oComm1.CommandText = "UPDATE  USER_MASTER SET LAST_MODIFYROLES_ON = getdate() WHERE  USER_ID = '" + this.UserID + "'" ; 					
				oComm1.ExecuteNonQuery(); 
				return(true) ;
			}					
			catch(Exception ex )		
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00000");
				this.mLastError.Details = ex ; 
				return(false);
			}
		
		
		}
		
		public bool RemoveAllLocationsUsingList(NameValueCollection oLocations)
		{
			SqlCommand oComm = new SqlCommand();     					
			oComm.Connection = this.mConn  ;
			oComm.Transaction = this.mTrans;
			try 
			{					
				//for(int i = 0 ; i < oLocations.Count; i++ ) 
			{	
				//oComm.CommandText = "DELETE FROM  USER_location  WHERE  USER_ID = '" + this.UserID + "' ";//AND " 
				//+ " LOCATION_ID LIKE  '"+ oLocations.AllKeys[i] +"'" ; 					
				//oComm.ExecuteNonQuery(); 
			}
				SqlCommand oComm1 = new SqlCommand();     					
				oComm1.Connection = this.mConn  ;
				oComm1.Transaction = this.mTrans;
				oComm1.CommandText = "UPDATE  USER_MASTER SET LAST_MODIFYLOCATIONS_ON = getdate() WHERE  USER_ID = '" + this.UserID + "'" ; 					
				oComm1.ExecuteNonQuery(); 
				return(true) ;
			}					
			catch(Exception ex )		
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00000");
				this.mLastError.Details = ex ; 
				return(false);
			}
			
	
		
		}
		public bool AssignOperations(System.Collections.ArrayList operations )
		{
			SqlCommand oComm = new SqlCommand();     					
			oComm.Connection = this.mConn  ;
			oComm.Transaction = this.mTrans; 
			try 
			{
				foreach( string operation in operations)
				{														
					oComm.CommandText = "INSERT INTO TEMP_USER_OPERATION VALUES( '"+ this.UserID + "','" + operation + "', 'A' )" ; 					
					try
					{
						oComm.ExecuteNonQuery(); 					
					}
					catch{}
				}
				return(true) ;				
			}					
			catch(Exception ex )		
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00000");
				this.mLastError.Details = ex ; 
				return (false);
			}
		
		
			
		}

		public bool AssignRoles(System.Collections.ArrayList Roles )
		{
	
			SqlCommand oComm = new SqlCommand();     					
			oComm.Connection = this.mConn  ;
			oComm.Transaction = this.mTrans; 
			try 
			{
				foreach( string role in Roles)
				{														
					oComm.CommandText = "INSERT INTO TEMP_USER_ROLE VALUES( '"+ this.UserID + "','" + role + "', 'A' )" ; 					
					try
					{
						oComm.ExecuteNonQuery(); 					
					}
					catch{}
				}
				//update last_modifyroles_on from user_master
				SqlCommand oComUserRoleDateMod = new SqlCommand();  
				oComUserRoleDateMod.Connection = this.mConn  ;
				oComUserRoleDateMod.Transaction = this.mTrans;
				oComUserRoleDateMod.CommandText = "UPDATE USER_MASTER SET LAST_MODIFYROLES_ON = getdate() "+ 
					"WHERE USER_ID='"+this.UserID+"'" ; 					
				oComUserRoleDateMod.ExecuteNonQuery(); 

				//update last_modifyusers_on from Role_master
				SqlCommand oComRoleUserDateMod = new SqlCommand();  
				oComRoleUserDateMod.Connection = this.mConn  ;
				oComRoleUserDateMod.Transaction = this.mTrans;
				oComRoleUserDateMod.CommandText = "UPDATE ROLE_MASTER SET LAST_MODIFYUSER_ON = getdate() "+ 
					"WHERE ROLE_ID = ANY(SELECT ROLE_ID FROM USER_ROLE WHERE USER_ID='"+this.UserID+"')" ; 					
				oComRoleUserDateMod.ExecuteNonQuery(); 

				return(true) ;				
			}					
			catch(Exception ex )		
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00000");
				this.mLastError.Details = ex ; 
				return (false);
			}
		
		
			
		}
		public string GetLastModifiedUserDate(string UserId)
		{
			string dateQuery ="SELECT LAST_MODIFIED_ON FROM USER_MASTER WHERE USER_ID= '"+ UserId +"'";
			try
			{
				SqlCommand dateCommand = new SqlCommand();
				dateCommand.Connection = this.mConn;	
				dateCommand.CommandType = CommandType.Text;	
				dateCommand.CommandText = dateQuery;				
				DateTime retDate = Convert.ToDateTime(dateCommand.ExecuteScalar());
				return retDate.ToString();
			}
			catch(Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00016");
				this.mLastError.Details = ex ; 
				return null;
			}
		}
		public string GetLastModifiedRolesDate(string UserId)
		{
			string dateQuery ="SELECT LAST_MODIFYROLES_ON FROM USER_MASTER WHERE USER_ID= '"+ UserId +"'";
			try
			{
				SqlCommand dateCommand = new SqlCommand();
				dateCommand.Connection = this.mConn;	
				dateCommand.CommandType = CommandType.Text;	
				dateCommand.CommandText = dateQuery;				
				DateTime retDate = Convert.ToDateTime(dateCommand.ExecuteScalar());
				return retDate.ToString();
			}
			catch(Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00016");
				this.mLastError.Details = ex ; 
				return null;
			}
		}
		public string GetLastModifiedLocationsDate(string UserId)
		{
			string dateQuery ="SELECT LAST_MODIFYLOCATIONS_ON FROM USER_MASTER WHERE USER_ID= '"+ UserId +"'";
			try
			{
				SqlCommand dateCommand = new SqlCommand();
				dateCommand.Connection = this.mConn;	
				dateCommand.CommandType = CommandType.Text;	
				dateCommand.CommandText = dateQuery;				
				DateTime retDate = Convert.ToDateTime(dateCommand.ExecuteScalar());
				return retDate.ToString();
			}
			catch(Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00016");
				this.mLastError.Details = ex ; 
				return null;
			}
		}
		public string GetLastModifiedFranchiseesDate(string UserId)
		{
			string dateQuery ="SELECT LAST_MODIFYLOCATIONS_ON FROM USER_MASTER WHERE USER_ID= '"+ UserId +"'";
			try
			{
				SqlCommand dateCommand = new SqlCommand();
				dateCommand.Connection = this.mConn;	
				dateCommand.CommandType = CommandType.Text;	
				dateCommand.CommandText = dateQuery;				
				DateTime retDate = Convert.ToDateTime(dateCommand.ExecuteScalar());
				return retDate.ToString();
			}
			catch(Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00016");
				this.mLastError.Details = ex ; 
				return null;
			}
		}
		public bool AssignAllOperations(bool assignAllopr)
		{
			SqlCommand oComm = new SqlCommand();     					
			oComm.Connection = this.mConn  ;			
			string operation ;  
			if (assignAllopr)
				operation = "Y" ;
			else 
				operation = "N";
			try 
			{			
				oComm.CommandText =  "UPDATE USER_MASTER SET ALL_LOC_ACCESS = '"+operation+ "' WHERE USER_ID  = '" + this.UserID + "'";
				oComm.ExecuteNonQuery(); 													
				return(true) ;
			}					
			catch(Exception ex )		
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00018");
				this.mLastError.Details = ex ; 
				return(false);
			}
		}

		

		public bool AssignLocations(NameValueCollection oLocations )
		{
			SqlCommand oComm = new SqlCommand();     					
			oComm.Connection = this.mConn  ;
			oComm.Transaction = this.mTrans;
			try 
			{				
				//throw new ApplicationException("my exception error");
				for(int i = 0 ; i < oLocations.Count; i++ ) 
				{	
					if  (oLocations.GetValues(i)[0].ToString().CompareTo("true")==0)
					{
						oComm.CommandText = "INSERT INTO  TEMP_USER_LOCATION VALUES('"
							+ this.UserID + "','"+ oLocations.GetKey(i).ToString()+"')" ; 					
						try
						{
							oComm.ExecuteNonQuery(); 
						}
						catch{}
					}							
				}
				return(true) ;
			}					
			catch(Exception ex )		
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00018");
				this.mLastError.Details = ex ; 
				return(false);
			}
		}
		public bool AssignFranchisees(NameValueCollection oFranchisees )
		{
			SqlCommand oComm = new SqlCommand();     					
			oComm.Connection = this.mConn  ;
			oComm.Transaction = this.mTrans;
			try 
			{				
				//throw new ApplicationException("my exception error");
				for(int i = 0 ; i < oFranchisees.Count; i++ ) 
				{	
					if  (oFranchisees.GetValues(i)[0].ToString().CompareTo("true")==0)
					{
						oComm.CommandText = "INSERT INTO  FRANCHISEE_USERS VALUES('"
							+ oFranchisees.GetKey(i).ToString() + "','"+ this.UserID+"')" ; 					
						try
						{
							oComm.ExecuteNonQuery(); 
						}
						catch{}
					}							
				}
				return(true) ;
			}					
			catch(Exception ex )		
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00018");
				this.mLastError.Details = ex ; 
				return(false);
			}
		}
		public bool AssignZones(NameValueCollection oZones )
		{
			SqlCommand oComm = new SqlCommand();     					
			oComm.Connection = this.mConn  ;
			oComm.Transaction = this.mTrans;
			try 
			{				
				//throw new ApplicationException("my exception error");
				for(int i = 0 ; i < oZones.Count; i++ ) 
				{	
					if  (oZones.GetValues(i)[0].ToString().CompareTo("true")==0)
					{
						oComm.CommandText = "INSERT INTO  USER_ZONE VALUES('"
							+ this.UserID + "','"+ oZones.GetKey(i).ToString()+"')" ; 					
						try
						{
							oComm.ExecuteNonQuery(); 
						}
						catch{}
					}							
				}
				return(true) ;
			}					
			catch(Exception ex )		
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00018");
				this.mLastError.Details = ex ; 
				return(false);
			}
			
			

		}
		public System.Data.DataView GetUserRolesDetails()
		{
			System.Data.DataTable oTblRolesDetails 
				= new System.Data.DataTable();           			
			try
			{						
				System.Data.SqlClient.SqlDataAdapter oDaAssgnUser = 
					new System.Data.SqlClient.SqlDataAdapter("select A.*, " 
					+ "case when B.role_id is null then 'N' "
					+ "else 'Y' "
					+ "end Status "
					+ " from role_master A left join (select * from user_role where user_id = '"+this.UserID +"') B"
					+ " on A.role_id = B.role_id" ,this.mConn ) ;
				oDaAssgnUser.Fill(oTblRolesDetails);
				System.Data.DataView oRoleDetails =
					new System.Data.DataView(oTblRolesDetails);
				return (oRoleDetails);
			}
			catch(Exception ex)
			{ 
				this.mLastError.Message = Global.GetErrorMsg("ERR00000");
				this.mLastError.Details = ex ;
				return(null);
			}
		
		}

		public System.Data.DataView GetUserOperationsDetails()
		{
			System.Data.DataTable oTblOperationsDetails 
				= new System.Data.DataTable();           			
			try
			{						
				System.Data.SqlClient.SqlDataAdapter oDaAssgnUser = 
					new System.Data.SqlClient.SqlDataAdapter("select A.op_id ,A.[Name],isnull(A.Parent_id,0)parent_id,A.LINK,A.DP_CODE,[LEVEL], " 
					+ "case when B.op_id is null then 'N' "
					+ "else 'Y' "
					+ "end included , b.STATUS "
					+ " from operation_master A left join (select * from user_operation where user_id = '"+this.UserID +"') B"
					+ " on A.op_id = B.op_id" ,this.mConn ) ;
				oDaAssgnUser.Fill(oTblOperationsDetails);
				System.Data.DataView oOperationDetails =
					new System.Data.DataView(oTblOperationsDetails);
				return (oOperationDetails);
			}
			catch(Exception ex)
			{ 
				this.mLastError.Message = Global.GetErrorMsg("ERR00000");
				this.mLastError.Details = ex ;
				return(null);
			}
		
		}

		/// <summary>
		/// Returns All locations for which user has access
		/// </summary>
		/// <returns>DataView LOCATION_MASTER definition</returns>
		public System.Data.DataView GetLocations()		
		{
			System.Data.DataTable oTblLocations 
				= new System.Data.DataTable();
			eDPBOS.LocationManager oLocMngr = new LocationManager();
			System.Data.DataView oLocations;
			try
			{	
				oLocMngr.DataConnection = this.mConn; 
				oLocMngr.Initialize(); 
				oLocations = oLocMngr.getUserLocations(this.UserID);  
				if (oLocations == null) 
					this.mLastError.Message  = oLocMngr.LastError.Message; 				
			}
			catch(Exception ex)
			{ 
				this.mLastError.Message = Global.GetErrorMsg("ERR00000");
				this.mLastError.Details = ex ; 
				oLocations = null;
			}	
			return oLocations;
		}
		public System.Data.DataView getUserCategoryCode()		
		{
			System.Data.DataTable oTblUserCategoryCode
				= new System.Data.DataTable();           			
			try
			{	
				System.Data.SqlClient.SqlDataAdapter oDaCategoryCode;
				string sSql;
				sSql = "select * from USER_CATEGORY_MASTER ";
				oDaCategoryCode = new System.Data.SqlClient.SqlDataAdapter(sSql, this.mConn ) ;
				oDaCategoryCode.Fill(oTblUserCategoryCode);
				System.Data.DataView oCategoryCode =
					new System.Data.DataView(oTblUserCategoryCode);
				return (oCategoryCode);
			}
			catch(Exception ex)
			{ 
				this.mLastError.Message = Global.GetErrorMsg("ERR00026");
				this.mLastError.Details = ex ;
				return(null);
			}
		}
		public string getUserLocationId(string UserId)
		{
			string LocationId;
			SqlCommand oComm = new SqlCommand(); 
			
			string QueryString = "select location_id from user_master where user_id='"+UserId+"'";								
			
			try
			{
				oComm.Connection = this.mConn;	
				oComm.CommandType = CommandType.Text;	
				oComm.CommandText = QueryString;				
				LocationId=oComm.ExecuteScalar().ToString();					  
				return (LocationId);
			}
			catch(Exception ex)
			{
				//this.mLastError = "Failed to Retrieve Location Id" + ex.Message ;
				return(null) ;
			}
		}

		public int CheckSqlDbUserRole(string dbUserId)
		{
			SqlCommand oComm = new SqlCommand(); 
			
			string QueryString = "select COUNT(1) from [master].dbo.syslogins where (securityadmin = 1 or sysadmin = 1 ) AND [name] = '"+dbUserId+"'";								
			
			try
			{
				int Permission;
				oComm.Connection = this.mConn;	
				oComm.CommandType = CommandType.Text;	
				oComm.CommandText = QueryString;				
				Permission=Convert.ToInt16( oComm.ExecuteScalar().ToString());					  
				return (Permission);
			}
			catch(Exception ex)
			{
				//this.mLastError = "Failed to Retrieve Location Id" + ex.Message ;
				return(1) ;
			}
		}
		//ADDED FOR KOTAC SECURITY Changes
		public string CheckSpsExistsInSYSdb()
		{
			SqlCommand oCommand = new SqlCommand();
			try 
			{
				string strValue="";

				string strCommand =	"IF NOT EXISTS(select name from dbo.sysobjects where id = object_id(N'[dbo].[PRC_USM_CREATE_SQL_USER]') and OBJECTPROPERTY(id, N'IsProcedure') = 1)BEGIN SELECT 'PRC_USM_CREATE_SQL_USER sp not exists in the database. ' END" ;	
				oCommand.CommandType = CommandType.Text;	
				oCommand = new SqlCommand(strCommand,this.mConn);
				strValue += Convert.ToString(oCommand.ExecuteScalar()); 

				string strCommand2 =	"IF NOT EXISTS(select name from dbo.sysobjects where id = object_id(N'[dbo].[PRC_USM_CREATE_SQL_LOGIN]') and OBJECTPROPERTY(id, N'IsProcedure') = 1)BEGIN SELECT 'PRC_USM_CREATE_SQL_LOGIN sp not exists in the database. ' END" ;	
				oCommand.CommandType = CommandType.Text;	
				oCommand = new SqlCommand(strCommand2,this.mConn);
				strValue += Convert.ToString(oCommand.ExecuteScalar()); 

				string strCommand3 =	"IF NOT EXISTS(select name from dbo.sysobjects where id = object_id(N'[dbo].[PRC_USM_CHANGE_SQL_PASSWORD]') and OBJECTPROPERTY(id, N'IsProcedure') = 1)BEGIN SELECT 'PRC_USM_CHANGE_SQL_PASSWORD sp not exists in the database. ' END" ;	
				oCommand.CommandType = CommandType.Text;	
				oCommand = new SqlCommand(strCommand3,this.mConn);
				strValue += Convert.ToString(oCommand.ExecuteScalar()); 

				return strValue;
			}
			catch(Exception ex)
			{
				this.mLastError.Message = ex.Message ;
				return null;
			}
		}

		public System.Data.DataView GetCoUsersDetailsByZone(string ZoneId) 
		{
			System.Data.DataTable oTblZone 
				= new System.Data.DataTable();           			
			try
			{
				string query = "";				
				query = "select a.user_id,name,case when B.Zone_ID is null then 'N' "+
					" else 'Y' end Status  from user_master a "+
					" LEFT outer JOIN "+
					" (select * FROM USER_ZONE WHERE ZONE_ID = '"+ ZoneId +"') B "+
					" ON A.USER_ID = B.USER_ID "+
					" where a.status != 'c'";

				System.Data.SqlClient.SqlDataAdapter oDaLocations = 
					new System.Data.SqlClient.SqlDataAdapter(query ,this.mConn ) ;
				oDaLocations.Fill(oTblZone);
				System.Data.DataView oZones  =
					new System.Data.DataView(oTblZone);
				return (oZones);
			}
			catch(Exception ex)
			{ 
				this.mLastError.Message = Global.GetErrorMsg("ERR00000");
				this.mLastError.Details = ex ;
				return(null);
			}
			
			

		}
		public System.Data.DataView GetCoUsersDetailsByLocation(string locationId, string IsViewOnly) 
		{
			System.Data.DataTable oTblLocations 
				= new System.Data.DataTable();           			
			try
			{
				string query = "";
				/*query = "select A.* ,C.NAME ,case when B.Location_id is null then 'N' "
						+"	else 'Y' end Status "
						+"	from (SELECT DISTINCT(USER_ID) FROM vUSER_LOCATIONS where location_id in  "
						+"	(select distinct location_id from vUSER_LOCATIONS where user_id like '"+this.UserID+"')) A "
						+"	LEFT JOIN "
						+"	(select * FROM vUSER_LOCATIONS WHERE LOCATION_ID = '"+ locationId +"'   ) B "
						+"	ON A.USER_ID = B.USER_ID "
						+"	join user_master c  on a.user_id = c.user_id ";
				*/
				query = "select a.user_id,name,case when B.Location_id is null then 'N' "+
					" else 'Y' end Status  from user_master a "+
					" LEFT outer JOIN "+
					" (select * FROM vUSER_LOCATIONS1 WHERE LOCATION_ID = '"+locationId+"') B "+
					" ON A.USER_ID = B.USER_ID "+
					" where a.status != 'c'";

				//Read_write location can be assigned to only Read-Write users.	
				if (IsViewOnly != "Y")
					query = query + "AND (a.IS_VIEWONLY='N' or a.IS_VIEWONLY is null)";
		 
				System.Data.SqlClient.SqlDataAdapter oDaLocations = 
					new System.Data.SqlClient.SqlDataAdapter(query ,this.mConn ) ;
				oDaLocations.Fill(oTblLocations);
				System.Data.DataView oLocations =
					new System.Data.DataView(oTblLocations);
				return (oLocations);
			}
			catch(Exception ex)
			{ 
				this.mLastError.Message = Global.GetErrorMsg("ERR00000");
				this.mLastError.Details = ex ;
				return(null);
			}
			
			

		}
		public eDPBOS.eBOSException  getLastError()
		{
			return this.mLastError;
		}		
		public bool UpdateUserInfo(		 
			string UserName,		 		 		
			string Address1,
			string Address2,
			string Address3,
			string ZipCode,
			string City,
			string State,
			string Email, 
			string ContactNumber, 
			string Status,		
			string LocationId,
			string NCFM_Validity,
			string CDSL_Validity,
			string IP,
			string ViewOnly,
			string UserCategory
			)
		{	
			char NCFM_CERTIFIED;
			char CDSL_CERTIFIED;
			char IPRes;

			System.IFormatProvider format =
				new System.Globalization.CultureInfo("en-GB", true);

			if(NCFM_Validity==null)
			{
				//NCFM_Validity=DBNull.Value.ToString (); 
				NCFM_CERTIFIED='N';
			}
			else
				NCFM_CERTIFIED='Y';
			
			if(CDSL_Validity==null)
			{
				//CDSL_Validity=DBNull.Value.ToString ();
				CDSL_CERTIFIED='N';
			}
			else
				CDSL_CERTIFIED='Y';
			if(IP==null)
				IPRes='N';
			else
				IPRes='Y';

			

			UserName=	UserName.Replace("'","''");
			Address1 =Address1.Replace("'","''");
			Address2=Address2.Replace("'","''");
			Address3=Address3.Replace("'","''");
			ZipCode=ZipCode.Replace("'","''");
			City=City.Replace("'","''");
			State=State.Replace("'","''");
			Email= Email.Replace("'","''");
			ContactNumber= ContactNumber.Replace("'","''");
			Status=		Status.Replace("'","''");
			LocationId=	LocationId.Replace("'","''");
			UserCategory=UserCategory.Replace("'","''");

			if(CDSL_Validity!=null)
				CDSL_Validity=CDSL_Validity.Replace("'","''");
			if(NCFM_Validity !=null)
				NCFM_Validity=NCFM_Validity.Replace("'","''");
			if(IP!=null)
				IP=IP.Replace("'","''");
			
			SqlCommand sqlCmdSta = new SqlCommand("select status from user_master where user_id='"+this.mUserId +"'");
			sqlCmdSta.Connection=this.mConn;
			sqlCmdSta.CommandType=CommandType.Text;   
 
			DataSet dsSta=new DataSet ();
			SqlDataAdapter dtApt=new SqlDataAdapter (sqlCmdSta);
			dtApt.Fill(dsSta);
  
			string prevStatus=null;

			foreach(DataRow dr in dsSta.Tables[0].Rows)    
				 prevStatus=dr["status"].ToString(); 

			if(Status=="A" || Status=="a")
			{
				if(prevStatus=="S" ||prevStatus=="s") 
				{
						string strSql="update user_password_history";
								strSql+=" set PASSWORD_MODIFY_ON =getdate()";
								strSql+=" where PASSWORD_MODIFY_ON in"; 
								strSql+=" (select max(PASSWORD_MODIFY_ON) from user_password_history";
								strSql+=" where user_id='"+ this.mUserId  +"' )";

						SqlCommand sqlCmdUpdatePass=new SqlCommand (strSql);
						sqlCmdUpdatePass.Connection = this.mConn;	
						sqlCmdUpdatePass.CommandType = CommandType.Text;	
						sqlCmdUpdatePass.ExecuteNonQuery ();

						strSql="";
						strSql="update user_sessions set logon_date='"+DateTime.Now.ToString("yyyy/MM/dd")+"' where logon_date=(select max(logon_date)from user_sessions where user_id='"+ this.mUserId +"')";
						SqlCommand sqlCmdUpdateSes=new SqlCommand (strSql);
						sqlCmdUpdateSes.Connection = this.mConn;	
						sqlCmdUpdateSes.CommandType = CommandType.Text;	
						sqlCmdUpdateSes.ExecuteNonQuery ();

						strSql="";
						strSql="select status_reason,Status_changed_on from USER_STATUS_HISTORY where Status_changed_on =";
						strSql+="(select max(Status_changed_on) from USER_STATUS_HISTORY where User_ID='"+ this.mUserId +"')";
								
						SqlCommand sqlCmd=new SqlCommand  (strSql);
						sqlCmd.Connection = this.mConn;	
						sqlCmd.CommandType = CommandType.Text;	
						
						DataSet dsStatus=new DataSet ();
						SqlDataAdapter DtApt;
						DtApt=new SqlDataAdapter(sqlCmd);
						DtApt.Fill (dsStatus);

					foreach(DataRow dr in dsStatus.Tables[0].Rows)
					{
						
						string strSqlSta="";
						strSqlSta="  UPDATE USER_STATUS_HISTORY";
						strSqlSta+=" SET ACTIVATED_ON =GETDATE()";
						strSqlSta+=" WHERE USER_ID='"+this.mUserId+"' and";
						strSqlSta+=" STATUS_REASON='"+dr["STATUS_REASON"].ToString()+"' and";
						strSqlSta+=" STATUS_CHANGED_ON >= @StsChngDt"; 
						
						SqlCommand sqlCmdUpdate=new SqlCommand (strSqlSta);
						sqlCmdUpdate.Parameters.Add(new SqlParameter("@StsChngDt",SqlDbType.DateTime));   
						sqlCmdUpdate.Parameters["@StsChngDt"].Value = dr["Status_changed_on"];
						sqlCmdUpdate.Connection = this.mConn;	
						sqlCmdUpdate.CommandType = CommandType.Text;	
						sqlCmdUpdate.ExecuteNonQuery ();
							
					}
				}
			}

			SqlCommand oComm = new SqlCommand();
			try 
			{
			
				string tmp = "";
				tmp = "null";

				if(CDSL_Validity!=null && NCFM_Validity!=null)
				{ 		
					oComm.CommandText = "UPDATE USER_MASTER SET " + 		
						"NAME ='"+ UserName + "',"				
						+"ADDRESS1='" + Address1+ "',"
						+"ADDRESS2='" + Address2+"',"
						+"ADDRESS3='"+ Address3+"',"
						+"ZIPCODE='"+ ZipCode+"',"
						+"CITY='"   + City+"',"
						+"STATE='"  + State+"',"
						+"EMAIL='"  +  Email+"',"
						+"CONTACT_NO='"+ ContactNumber+"',"
						+"LOCATION_ID='" +LocationId	+"',"	
						+"STATUS = '" + Status +"',"	
						+ "LAST_MODIFIED_ON = getDate(),"
						+"NCFM_CERTIFIED ='"+NCFM_CERTIFIED+"',"
						+"NCFM_VALIDITY ='"+NCFM_Validity+"',"
						+"CDSL_CERTIFIED ='"+CDSL_CERTIFIED+"',"
						+"CDSL_VALIDITY ='"+CDSL_Validity+"',"
						+"IS_VIEWONLY='"+ViewOnly+"',"
						+"USER_CATEGORY_CODE='"+UserCategory+"'"
						+" WHERE USER_ID = '"+ this.mUserId +"'"
						;
				}
				if(CDSL_Validity==null && NCFM_Validity!=null)
				{ 			
					oComm.CommandText = "UPDATE USER_MASTER SET " + 		
						"NAME ='"+ UserName + "',"				
						+"ADDRESS1='" + Address1+ "',"
						+"ADDRESS2='" + Address2+"',"
						+"ADDRESS3='"+ Address3+"',"
						+"ZIPCODE='"+ ZipCode+"',"
						+"CITY='"   + City+"',"
						+"STATE='"  + State+"',"
						+"EMAIL='"  +  Email+"',"
						+"CONTACT_NO='"+ ContactNumber+"',"
						+"LOCATION_ID='" +LocationId	+"',"	
						+"STATUS = '" + Status +"',"	
						+ "LAST_MODIFIED_ON = getDate(),"
						+"NCFM_CERTIFIED ='"+NCFM_CERTIFIED+"',"
						+"NCFM_VALIDITY ='"+NCFM_Validity+"',"
						+"CDSL_CERTIFIED ='"+CDSL_CERTIFIED+"',"
						+"CDSL_VALIDITY ="+tmp+","
						+"IP_RESTRICT='"+IPRes+"',"
						+"IS_VIEWONLY='"+ViewOnly+"',"
						+"USER_CATEGORY_CODE='"+UserCategory+"'"
						+" WHERE USER_ID = '"+ this.mUserId +"'"
						;
				}

				if(CDSL_Validity!=null && NCFM_Validity==null)
				{ 		
					oComm.CommandText = "UPDATE USER_MASTER SET " + 		
						"NAME ='"+ UserName + "',"				
						+"ADDRESS1='" + Address1+ "',"
						+"ADDRESS2='" + Address2+"',"
						+"ADDRESS3='"+ Address3+"',"
						+"ZIPCODE='"+ ZipCode+"',"
						+"CITY='"   + City+"',"
						+"STATE='"  + State+"',"
						+"EMAIL='"  +  Email+"',"
						+"CONTACT_NO='"+ ContactNumber+"',"
						+"LOCATION_ID='" +LocationId	+"',"	
						+"STATUS = '" + Status +"',"	
						+ "LAST_MODIFIED_ON = getDate(),"
						+"NCFM_CERTIFIED ='"+NCFM_CERTIFIED+"',"
						+"NCFM_VALIDITY ="+tmp+","
						+"CDSL_CERTIFIED ='"+CDSL_CERTIFIED+"',"
						+"CDSL_VALIDITY ='"+CDSL_Validity+"',"
						+"IP_RESTRICT='"+IPRes+"',"
						+"IS_VIEWONLY='"+ViewOnly+"',"
						+"USER_CATEGORY_CODE='"+UserCategory+"'"
						+" WHERE USER_ID = '"+ this.mUserId +"'"
						;
				}
				if(CDSL_Validity==null && NCFM_Validity==null)
				{
					oComm.CommandText = "UPDATE USER_MASTER SET " + 		
						"NAME ='"+ UserName + "',"				
						+"ADDRESS1='" + Address1+ "',"
						+"ADDRESS2='" + Address2+"',"
						+"ADDRESS3='"+ Address3+"',"
						+"ZIPCODE='"+ ZipCode+"',"
						+"CITY='"   + City+"',"
						+"STATE='"  + State+"',"
						+"EMAIL='"  +  Email+"',"
						+"CONTACT_NO='"+ ContactNumber+"',"
						+"LOCATION_ID='" +LocationId	+"',"	
						+"STATUS = '" + Status +"',"	
						+ "LAST_MODIFIED_ON = getDate()," 
						+"NCFM_CERTIFIED ='"+NCFM_CERTIFIED+"',"
						+"NCFM_VALIDITY ="+tmp+","
						+"CDSL_CERTIFIED ='"+CDSL_CERTIFIED+"',"
						+"CDSL_VALIDITY ="+tmp+","
						+"IP_RESTRICT='"+IPRes+"',"
						+"IS_VIEWONLY='"+ViewOnly+"',"
						+"USER_CATEGORY_CODE='"+UserCategory+"'"
						+" WHERE USER_ID = '"+ this.mUserId +"'"
						;
				}

				oComm.Connection = this.mConn ;
				oComm.ExecuteNonQuery(); 

				

				///oComm.Connection = this.mConn ;
				//oComm.ExecuteNonQuery(); 

				if(Status=="S")
				{
					MarkSuspended(this.mUserId,"Suspended By Admin");  
				}

				if(IPRes=='Y')
				{
					SqlCommand SqlCmdIPUpdate=new SqlCommand ("update User_allow_ip set Allow_Ip =@ALLOW_IP where User_id=@User_id");
					SqlCmdIPUpdate.Connection=this.mConn;
					SqlCmdIPUpdate.CommandType=CommandType.Text;

					SqlCmdIPUpdate.Parameters.Add("@User_id",SqlDbType.VarChar,8 );  
					SqlCmdIPUpdate.Parameters["@User_id"].Value = this.mUserId; 
                     
					SqlCmdIPUpdate.Parameters.Add("@Allow_Ip",SqlDbType.VarChar,15);  
					SqlCmdIPUpdate.Parameters["@Allow_Ip"].Value = IP;                      
   
					int res= SqlCmdIPUpdate.ExecuteNonQuery(); 
					if(res==0)
					{
						SqlCommand SqlCmdIP=new SqlCommand ("insert into User_allow_ip values (@User_id,@Allow_Ip)");
						SqlCmdIP.Connection=this.mConn;
						SqlCmdIP.CommandType=CommandType.Text;

						SqlCmdIP.Parameters.Add("@User_id",SqlDbType.VarChar,8 );  
						SqlCmdIP.Parameters["@User_id"].Value = this.mUserId ; 
                     
						SqlCmdIP.Parameters.Add("@Allow_Ip",SqlDbType.VarChar,15);  
						SqlCmdIP.Parameters["@Allow_Ip"].Value = IP;                      
   
						try
						{
							SqlCmdIP.ExecuteNonQuery(); 
						}
						catch{}
					}
				}
//				else
//				{
//					SqlCommand SqlCmdIPChk=new SqlCommand ("select * from User_allow_ip where User_id=@User_id");
//					SqlCmdIPChk.Connection=this.mConn;
//					SqlCmdIPChk.CommandType=CommandType.Text;
//
//					SqlCmdIPChk.Parameters.Add("@User_id",SqlDbType.VarChar,8 );  
//					SqlCmdIPChk.Parameters["@User_id"].Value = this.mUserId; 
//                    int resChk= SqlCmdIPChk.ExecuteNonQuery(); 
//
//					if(resChk!=0)
//					{
//						SqlCommand SqlCmdIPDel=new SqlCommand ("delete from User_allow_ip where User_id=@User_id");
//						SqlCmdIPDel.Connection=this.mConn;
//						SqlCmdIPDel.CommandType=CommandType.Text;
//						SqlCmdIPDel.ExecuteNonQuery(); 
//					}
//					  
//				}

				if(Status == "C")
				{
					oComm.CommandText = "dropLogin";
					oComm.CommandType = CommandType.StoredProcedure;
					oComm.Parameters.Clear();
					oComm.Parameters.Add("@user",SqlDbType.VarChar,50).Value = mUserId;
					oComm.Parameters.Add("@retval",SqlDbType.VarChar,5).Direction = ParameterDirection.Output;
					oComm.Parameters.Add("@retmsg",SqlDbType.VarChar,100).Direction = ParameterDirection.Output;
					if(oComm.Connection.State == ConnectionState.Broken || oComm.Connection.State == ConnectionState.Closed)
						oComm.Connection.Open();
					oComm.ExecuteNonQuery();
				}

				return true;
			}
			catch(Exception ex )
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00007");
				this.mLastError.Details = ex ;
				return false ;
			}

  

			return(true);


		}
		
		

		public bool CheckLastModifiedDate(string UserId,string ClientModDate)
		{
			string dateQuery ="SELECT LAST_MODIFIED_ON FROM USER_MASTER WHERE USER_ID= '"+ UserId +"'";
			try
			{
				SqlCommand dateCommand = new SqlCommand();
				dateCommand.Connection = this.mConn;	
				dateCommand.CommandType = CommandType.Text;	
				dateCommand.CommandText = dateQuery;				
				DateTime retDate = Convert.ToDateTime(dateCommand.ExecuteScalar());
				if(ClientModDate.ToString() == retDate.ToString())
				{
					return true;
				}
				else
				{

					//this.mLastError.Message = Global.GetErrorMsg("ERR00017");
					this.mLastError.Details = null ; 
					// code commented by ajay for hiding message & allow to save details
					//return false;
					
					return true;	
				}

			}
			catch(Exception ex)
			{
				this.mLastError.Message = Global.GetErrorMsg("ERR00016");
				this.mLastError.Details = ex ;
				return false;
			}
		}
		public bool CheckLastLocationModifiedDate(string UserId,string ClientModDate)
		{
			string dateQuery ="SELECT LAST_MODIFYLOCATIONS_ON FROM USER_MASTER WHERE USER_ID= '"+ UserId +"'";
			try
			{
				SqlCommand dateCommand = new SqlCommand();
				dateCommand.Connection = this.mConn;	
				dateCommand.CommandType = CommandType.Text;	
				dateCommand.CommandText = dateQuery;				
				DateTime retDate = Convert.ToDateTime(dateCommand.ExecuteScalar());
				if(ClientModDate.ToString() == retDate.ToString())
				{
					return true;
				}
				else
				{
					this.mLastError.Message = Global.GetErrorMsg("ERR00017");
					this.mLastError.Details = null ;
					return false;
				}

			}
			catch(Exception ex)
			{

				this.mLastError.Message = Global.GetErrorMsg("ERR00016");
				this.mLastError.Details = ex ;
				return false;
			}
		}
		public bool CheckLastFranchiseesModifiedDate(string UserId,string ClientModDate)
		{
			string dateQuery ="SELECT LAST_MODIFYLOCATIONS_ON FROM USER_MASTER WHERE USER_ID= '"+ UserId +"'";
			try
			{
				SqlCommand dateCommand = new SqlCommand();
				dateCommand.Connection = this.mConn;	
				dateCommand.CommandType = CommandType.Text;	
				dateCommand.CommandText = dateQuery;				
				DateTime retDate = Convert.ToDateTime(dateCommand.ExecuteScalar());
				if(ClientModDate.ToString() == retDate.ToString())
				{
					return true;
				}
				else
				{
					this.mLastError.Message = Global.GetErrorMsg("ERR00017");
					this.mLastError.Details = null ;
					return false;
				}

			}
			catch(Exception ex)
			{

				this.mLastError.Message = Global.GetErrorMsg("ERR00016");
				this.mLastError.Details = ex ;
				return false;
			}
		}
		public bool CheckLastRoleModifiedDate(string UserId,string ClientModDate)
		{
			string dateQuery ="SELECT LAST_MODIFYROLES_ON FROM USER_MASTER WHERE USER_ID= '"+ UserId +"'";
			try
			{
				SqlCommand dateCommand = new SqlCommand();
				dateCommand.Connection = this.mConn;	
				dateCommand.CommandType = CommandType.Text;	
				dateCommand.CommandText = dateQuery;				
				DateTime retDate = Convert.ToDateTime(dateCommand.ExecuteScalar());
				if(ClientModDate.ToString() == retDate.ToString())
				{
					return true;
				}
				else
				{
					this.mLastError.Message = Global.GetErrorMsg("ERR00017");
					this.mLastError.Details = null ;
					return false;
				}

			}
			catch(Exception ex)
			{

				this.mLastError.Message = Global.GetErrorMsg("ERR00016");
				this.mLastError.Details = ex ;
				return false;
			}
		}
		public void clearError()
		{
			this.mLastError = null;
		}

		
		public bool SetStatusActive()
		{			 
			
			bool retVal;
			retVal = false;
			try
			{  
				System.Data.SqlClient.SqlCommand  oComm = new System.Data.SqlClient.SqlCommand();
				oComm.CommandText = "UPDATE USER_MASTER SET STATUS='A' WHERE USER_ID = '" + this.UserID + "'";
				oComm.Connection = this.mConn;
				oComm.ExecuteNonQuery();	
				
				
				retVal = true;
			}
			catch(Exception ex)
			{
				this.mLastError.Message = ex.Message + " : "+ ex.StackTrace;
				this.mLastError.Details = ex ; 
				retVal = false;
			}
			return(retVal);
		}

		public void GetDBListInfo(string sDatabaseListPath, ref ArrayList arrDBServers, ref ArrayList arrDBs)
		{
			try 
			{
				System.Xml.XmlDocument XmlDbList = new XmlDocument();
			
				//Load the database details stored in xml format
				XmlDbList.LoadXml(sDatabaseListPath);
				XmlNodeList DbList = XmlDbList.GetElementsByTagName("DATABASE");
				if(DbList.Count > 0)
				{
					for(int i=0;i<DbList.Count;i++)
					{
						XmlNodeList Nodes = DbList.Item(i).ChildNodes;
						for(int j = 0; j < Nodes.Count; j++)
						{
							XmlNodeList SubNodes = Nodes.Item(j).ChildNodes;
							int k = 0;
							for(; k < arrDBServers.Count; k++)
								if(arrDBServers[k].ToString() == SubNodes.Item(0).Attributes["DBSERVER"].Value.ToString())
									break;
							if(k == arrDBServers.Count)
							{
								arrDBServers.Add(SubNodes.Item(0).Attributes["DBSERVER"].Value.ToString());
								arrDBs.Add(SubNodes.Item(0).Attributes["DBNAME"].Value.ToString());
							}
						}
					}
				}
			}
			catch(Exception Ex)
			{
				this.mLastError.Message = Ex.Message;
				this.mLastError.Details = Ex;
			}
		}

		public bool Manage_USER_ROLE_AuditLog(string userID)
		{					
			SqlCommand oCmd = new SqlCommand("Manage_USER_ROLE_AuditLog");
			try 
			{ 
				oCmd.Connection = this.mConn ;
				if(this.mTrans != null)
					oCmd.Transaction = this.mTrans; 
				oCmd.CommandType =CommandType.StoredProcedure;
				oCmd.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar));
				
				if(userID != "0")
				{
					oCmd.Parameters["@USER_ID"].Value = userID ;
				}
				else
				{
					oCmd.Parameters["@USER_ID"].Value = System.DBNull.Value;
				}
				oCmd.ExecuteNonQuery();
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError.Message=ex.Message;
				this.mLastError.Details = ex ;
				return (false) ;			
			}			
		}

		public bool Manage_USER_OPERATION_AuditLog(string userID)
		{					
			SqlCommand oCmd = new SqlCommand("Manage_USER_OPERATION_AuditLog");
			try 
			{ 
				oCmd.Connection = this.mConn ;
				if(this.mTrans != null)
					oCmd.Transaction = this.mTrans; 
				oCmd.CommandType =CommandType.StoredProcedure;
				oCmd.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar));
				
				if(userID != "0")
				{
					oCmd.Parameters["@USER_ID"].Value = userID ;
				}
				else
				{
					oCmd.Parameters["@USER_ID"].Value = System.DBNull.Value;
				}
				oCmd.ExecuteNonQuery();
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError.Message=ex.Message;
				this.mLastError.Details = ex ;
				return (false) ;			
			}			
		}
		
		public bool Manage_USER_LOCATION_AuditLog(string userID)
		{					
			SqlCommand oCmd = new SqlCommand("Manage_USER_LOCATION_AuditLog");
			try 
			{ 
				oCmd.Connection = this.mConn ;
				if(this.mTrans != null)
					oCmd.Transaction = this.mTrans; 
				oCmd.CommandType =CommandType.StoredProcedure;
				oCmd.Parameters.Add(new SqlParameter("@USER_ID",SqlDbType.VarChar));
				
				if(userID != "0")
				{
					oCmd.Parameters["@USER_ID"].Value = userID ;
				}
				else
				{
					oCmd.Parameters["@USER_ID"].Value = System.DBNull.Value;
				}
				oCmd.ExecuteNonQuery();
				return true;
			}
			catch(Exception ex)
			{
				this.mLastError.Message=ex.Message;
				this.mLastError.Details = ex ;
				return (false) ;			
			}			
		}
		#endregion
		#region Component Designer generated code
		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()
		{			

		}
		#endregion
        
        public bool CheckIDMUser(string userID)
        {
            SqlCommand oCmd = new SqlCommand("select 1 from IDM_USERMASTER_AUDIT where USER_ID='" + userID + "'");
            try
            {
                oCmd.Connection = this.mConn;
                oCmd.CommandType = CommandType.Text;
                string Result = oCmd.ExecuteScalar().ToString();
                if (Result != "1")
                {
                    return false;
                }
                else
                {
                   return true;
                }
                
                return false;
            }
            catch (Exception ex)
            {
                this.mLastError.Message = ex.Message;
                this.mLastError.Details = ex;
                return (false);
            }
        }
		
	}
}
