using System;
using System.Collections;
using System.ComponentModel;
using System.Web;
using System.Web.SessionState;
using System.Configuration; 
using System.Data.SqlClient;
using System.Xml;
using System.Web.Caching;
using System.Xml.XPath;
using System.Xml.Xsl;
using eDPBOS;


namespace eDPBOS 
{
	/// <summary>
	/// Summary description for Global.
	/// </summary>
	public class Global : System.Web.HttpApplication
	{

        
		public static Cache c = HttpContext.Current.Cache;
		public Global()
		{
			InitializeComponent();
		
		}
	
		private static void PutInCache(XmlDocument DocObj,string Cache_Id)	
		{
			
			if(c.Get(Cache_Id)==null)
			{
				if(DocObj!=null)
				{					
					c.Insert(Cache_Id, DocObj);	
				}
			}
			
		}

		public static string GetErrorMsg(string ErrorId)
		{
			try
			{
				XmlDocument DocObj=new XmlDocument();
				DocObj=(XmlDocument)c.Get("obj_Error_ErrorFile");
			if(DocObj==null)
			{
				DocObj = GetFile("\\Core\\Error.xml");
				PutInCache(DocObj,"obj_Error_ErrorFile");				
			}			
				if(DocObj.DocumentElement!=null)
				{				
					string code1 = ErrorId.ToString().Trim();
					string str="./ERROR[ID='" +  code1 + "']/DESC";
					XmlNode ErrorNode =DocObj.DocumentElement.SelectSingleNode(str);
					if(ErrorNode != null)return ErrorNode.InnerText ;
					else return ErrorId;
				}
			}
			catch (Exception Ex)
			{  
				//return Ex.Message;
				return "Missing Error File Error.xml";
			}
			return "Error";
		
		}

		private static XmlDocument GetFile (string FileName)
		{			
			XmlDocument DocObj = new XmlDocument ();

			string AppPath=HttpContext.Current.Server.MapPath(HttpContext.Current.Request.ApplicationPath);
			DocObj.Load (AppPath + FileName);
			return DocObj;		
		}
	
		protected void Application_Start(Object sender, EventArgs e)
		{
            System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12;
            System.Net.ServicePointManager.Expect100Continue = false;
            System.Net.ServicePointManager.ServerCertificateValidationCallback = delegate { return true; };

            string sSystemDBServerName 
				= ConfigurationSettings.AppSettings["SYS_DB_SERVER"];
			string sSystemDatabaseName 
				= ConfigurationSettings.AppSettings["SYS_DATABASE"];

			Application["SYS_DB_SERVER"] = sSystemDBServerName;
			Application["SYS_DATABASE"] = sSystemDatabaseName;
			Application["NSDL_DB_SERVER"]= ConfigurationSettings.AppSettings["NSDL_DB_SERVER"];
			Application["NSDL_DATABASE"] = ConfigurationSettings.AppSettings["NSDL_DATABASE"];
			Application["CDSL_DB_SERVER"]= ConfigurationSettings.AppSettings["CDSL_DB_SERVER"];
			Application["CDSL_DATABASE"] = ConfigurationSettings.AppSettings["CDSL_DATABASE"];
			try
			{
				Application["LADS_DB_SERVER"]= ConfigurationSettings.AppSettings["LADS_DB_SERVER"];
				Application["LADS_DATABASE"] = ConfigurationSettings.AppSettings["LADS_DATABASE"];
			}
			catch
			{
				Application["LADS_DB_SERVER"]="NOTAVLBL";
				Application["LADS_DATABASE"]="NOTAVLBL";
			}

			Application["RPT_FILES_PATH"] = ConfigurationSettings.AppSettings["RPT_FILES_PATH"];
			
			Application["SLIP_FILE_PATH"] = ConfigurationSettings.AppSettings["SLIP_FILE_PATH"];
			Application["SIGN_FILE_PATH"] = ConfigurationSettings.AppSettings["SIGN_FILE_PATH"];
            Application["VIEW_SLIP_FILE_PATH"] = ConfigurationSettings.AppSettings["VIEW_SLIP_FILE_PATH"];
			Application["VIEW_SIGN_FILE_PATH"] = ConfigurationSettings.AppSettings["VIEW_SIGN_FILE_PATH"];

			///Broker Instruction upload
			Application["DGErrorFilePath"] = ConfigurationSettings.AppSettings["DGErrorFilePath"];
			Application["DGExportFilePath"] = ConfigurationSettings.AppSettings["DGExportFilePath"];
			Application["DGImportFilePath"] = ConfigurationSettings.AppSettings["DGImportFilePath"];
			Application["DGInstructionFilePath"] = ConfigurationSettings.AppSettings["DGInstructionFilePath"];
			Application["DGRespFilePath"] = ConfigurationSettings.AppSettings["DGRespFilePath"];
			Application["DGRespMovedFilePath"] = ConfigurationSettings.AppSettings["DGRespMovedFilePath"];
			Application["DigiDuplicateFiles"] = ConfigurationSettings.AppSettings["DigiDuplicateFiles"];
			Application["DigiKey"] = ConfigurationSettings.AppSettings["DigiKey"];
			Application["NonDigiEmailIds"] = ConfigurationSettings.AppSettings["NonDigiEmailIds"];
		
			Application["CDSL_SIGNATURE_PATH"] = ConfigurationSettings.AppSettings["CDSL_SIGNATURE_PATH"];
			Application["NSDL_SIGNATURE_PATH"] = ConfigurationSettings.AppSettings["NSDL_SIGNATURE_PATH"];

			Application["Signature_FILES_PATH"] = ConfigurationSettings.AppSettings["Signature_FILES_PATH"];

			Application["VIEW_SIGN_PAGE_FILE_PATH"] = ConfigurationSettings.AppSettings["VIEW_SIGN_PAGE_FILE_PATH"];
			Application["STORE_SIGN_PAGE_FILE_PATH"] = ConfigurationSettings.AppSettings["STORE_SIGN_PAGE_FILE_PATH"];

			Application["STORE_SLIP_IMAGE_PATH"] = ConfigurationSettings.AppSettings["STORE_SLIP_IMAGE_PATH"];
			Application["VIEW_SLIP_IMAGE_PATH"] = ConfigurationSettings.AppSettings["VIEW_SLIP_IMAGE_PATH"];


			Application["VIEW_RPT_FILES_PATH"] = ConfigurationSettings.AppSettings["VIEW_RPT_FILES_PATH"];
			Application["NSDL_RPT_DSN"] = ConfigurationSettings.AppSettings["NSDL_RPT_DSN"];
			Application["CDSL_RPT_DSN"] = ConfigurationSettings.AppSettings["CDSL_RPT_DSN"];
			
			Application["LOG_MODE"] = ConfigurationSettings.AppSettings["LOG_MODE"];
			Application["SSO_APPLICATION_URL"] = ConfigurationSettings.AppSettings["SSO_APPLICATION_URL"];


			ConnectionManager.Pooling = ConfigurationSettings.AppSettings["POOLING"];
			ConnectionManager.PoolMinSize = int.Parse(ConfigurationSettings.AppSettings["POOL_MIN_SIZE"].ToString());
			ConnectionManager.PoolMaxSize = int.Parse(ConfigurationSettings.AppSettings["POOL_MAX_SIZE"].ToString());
            //System.Net.ServicePointManager.CertificatePolicy = new eDPBOS.Core.Components.CustomCertificatePolicy();
        }
 
		protected void Session_Start(Object sender, EventArgs e)
		{
//			eDPBOS.NSDL.NSDLBusinessDay oBod;
//			oBod = new eDPBOS.NSDL.NSDLBusinessDay();
//			System.Data.SqlClient.SqlConnection oNsdlConn = null;	
//			eDPBOS.NSDL.NSDLBOMaster oBoMst = new eDPBOS.NSDL.NSDLBOMaster();
//			eDPBOS.ConnectionManager oConnMngr = null;
//			oConnMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString() 
//				,Application["NSDL_DATABASE"].ToString() );
//			oNsdlConn = oConnMngr.GetDefaultDBConnection();
//			oBoMst.NSDLDataConnection = oNsdlConn;
//			oBod = oBoMst.getBusinessDayInfo(); 
//			Application["NSDL_BUSINESS_DAY"] = oBod;
			
			
			
		}

		protected void Application_BeginRequest(Object sender, EventArgs e)
		{

		}

		protected void Application_EndRequest(Object sender, EventArgs e)
		{

		}

		protected void Application_AuthenticateRequest(Object sender, EventArgs e)
		{

		}

		protected void Application_Error(Object sender, EventArgs e)
		{

		}

		protected void Session_End(Object sender, EventArgs e)
		{
			System.Data.SqlClient.SqlConnection oConn = null;	
			eDPBOS.ConnectionManager oConnMngr = null;
			oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
				,Application["SYS_DATABASE"].ToString() );
			oConn = oConnMngr.GetDefaultDBConnection();
			eDPBOS.User oUser = new User();
			oUser.DataConnection = oConn;
			oUser.MarkSessionExpired((UserSession)Session["USER_SESSION"]);
			oConnMngr.ReleaseDBConnection(); 			
			if(oConn != null)
			{
				oConn.Close();
				oConn = null; 
			}			
			oConnMngr = null;
			
		}

		protected void Application_End(Object sender, EventArgs e)
		{
            System.Data.SqlClient.SqlConnection oConn = null;
            eDPBOS.ConnectionManager oConnMngr = null;
            oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString(), Application["SYS_DATABASE"].ToString());
            oConn = oConnMngr.GetDefaultDBConnection();
            eDPBOS.User oUser = new User();
            oUser.DataConnection = oConn;
            oUser.MarkSessionExpired((UserSession)Session["USER_SESSION"]);
            oConnMngr.ReleaseDBConnection();
            if (oConn != null)
            {
                oConn.Close();
                oConn = null;
            }
            oConnMngr = null;
        }
			
		#region Web Form Designer generated code
		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()
		{    
		}
		#endregion
	}
}

