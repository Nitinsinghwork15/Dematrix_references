using System;
using System.Collections;
using System.ComponentModel;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Web;
using System.Web.SessionState;
using System.Configuration ;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using eDPBOS  ;
using System.Xml;
using System.Xml.XPath;
using System.Xml.Xsl;
using cwbx;
using System.IO;
using System.Net;

namespace eDPBOS.Core
{
	/// <summary> 
	/// Summary description for Login.
	/// </summary>
	public class Login : System.Web.UI.Page
	{
		protected System.Web.UI.WebControls.RequiredFieldValidator rqrdUserIdValidator;
		protected System.Web.UI.WebControls.Label Label1;
		protected System.Web.UI.WebControls.TextBox txtUserId;
		protected System.Web.UI.WebControls.Label Label2;
		protected System.Web.UI.WebControls.TextBox txtPwd;
		protected System.Web.UI.WebControls.Button cmdLogin;
		protected System.Web.UI.WebControls.Label lblMessage;
		protected System.Web.UI.WebControls.Button cmdCancel;
		
		private eDPBOS.ConnectionManager oConnMngr=null;
		protected System.Web.UI.WebControls.DropDownList ddlDbYearList;
		protected System.Web.UI.WebControls.Label Label3; 

		string sYearDescription="";
		string sNsdlDbName="";
		string sCdslDbName="";
		string sLADSDbName="";
		string sSYSDbName="";
		string sNsdlDbServerName="";
		string sCdslDbServerName="";
		string sLADSDbServerName="";
		string sSYSDbServerName="";
		string sNsdlDpId="";
		string sCdslDpId ="";
		
		bool bLicExpired=false;
		
		protected System.Web.UI.WebControls.Label Label4;
		protected System.Web.UI.WebControls.Label Label5;
		protected System.Web.UI.WebControls.DropDownList ddlDbNSDLDpId;
		protected System.Web.UI.WebControls.DropDownList ddlDbCDSLDpId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSSOID;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSSOUserId;

        //Navnath
        protected System.Web.UI.HtmlControls.HtmlInputHidden uyiuusa;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hkjhglkj;

		System.Data.SqlClient.SqlConnection oConn = null;
		protected System.Web.UI.WebControls.RequiredFieldValidator rqrdUserPassword;

		DeMATrixUserAuthentication.DeMATrixAuthentication.DeMATrixAuthenticationService oService = new DeMATrixUserAuthentication.DeMATrixAuthentication.DeMATrixAuthenticationService();
		
		/// <summary>
		/// Unload Event - Clean up resources from page
		/// </summary>
		/// <param name="sender"></param>
		/// <param name="e"></param>
		private void Page_Unload(object sender, System.EventArgs e)
		{
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),this.txtUserId.Text.Trim(),this.Page.ToString(),"Page unload called"); 
			if(oConnMngr != null)
			{
				oConnMngr.ReleaseDBConnection(); 				
				oConnMngr = null;
			}
			if(oConn != null)
			{
				oConn.Close(); 	
				oConn = null;
			}
		}

		private void Page_Load(object sender, System.EventArgs e)
		{									
			if(!this.IsPostBack)
			{	
				CheckDataBaseListXMLFile();	
			}
			
			Util.SetLogMode(Application["LOG_MODE"].ToString());
            Util.DeleteDirectories(Application["RPT_FILES_PATH"].ToString());

			oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() ,Application["SYS_DATABASE"].ToString() );			
			oConn = oConnMngr.GetDefaultDBConnection(); 
			
			if(oConn == null)
			{
				lblMessage.Text = "User eDPBOS_SA dont have sysadmin role and permission to access DeMatrix databases. Contact DBA/Support team";
				oConnMngr.ReleaseDBConnection();
				return;
			}
			
			if(!this.IsPostBack)
			{	
				string RetMsgLicense = "", APP_NAME = "", LICENCE_TYPE = "", EXPIRE_DATE = "", 
					INSTALLATION_TYPE = "", NSDLDPID = "", CDSLDPID = "", BRANCHCOUNT = "", CONCUSERCOUNT = "", 
					DPACTIVECLIENTCOUNT = "", MAXINSTCOUNT = "", VIEWONLYCONCUSERCOUNT = "",EXPIRYWARNINGPERIOD="";
				EXPIRYWARNINGPERIOD= "15";
				DeMATrixUserAuthentication.LicenseInfo objLicenseInfo = new DeMATrixUserAuthentication.LicenseInfo(oConn);
                objLicenseInfo.SetLicenceInfoVariables(ref RetMsgLicense,
                    ref APP_NAME, ref LICENCE_TYPE, ref EXPIRE_DATE, ref INSTALLATION_TYPE,
                    ref NSDLDPID, ref CDSLDPID, ref BRANCHCOUNT, ref CONCUSERCOUNT,
                    ref DPACTIVECLIENTCOUNT, ref MAXINSTCOUNT, ref VIEWONLYCONCUSERCOUNT, ref EXPIRYWARNINGPERIOD);
                EXPIRYWARNINGPERIOD = "15";
		
				if(RetMsgLicense == "")
				{
					Application["AppName"] = APP_NAME;
					Application["LicenceType"] = LICENCE_TYPE;
					Application["ExpiryDate"] = EXPIRE_DATE;
					Application["Installationtype"] = INSTALLATION_TYPE;
					Application["NSDLDPID"] = NSDLDPID;
					Application["CDSLDPID"] = CDSLDPID;
					Application["BRANCHCOUNT"] = BRANCHCOUNT;
					Application["CONCUSERCOUNT"] = CONCUSERCOUNT;
					Application["DPACTIVECLIENTCOUNT"] = DPACTIVECLIENTCOUNT;
					Application["MAXINSTCOUNT"] = MAXINSTCOUNT;
					Application["VIEWONLYCONCUSERCOUNT"] = VIEWONLYCONCUSERCOUNT;
					Application["VIEWONLYBRANCHCOUNT"]=10;
					Application["EXPIRYWARNINGPERIOD"]=EXPIRYWARNINGPERIOD;
				}
				else
				{
					lblMessage.Text = RetMsgLicense;
					DisableControls();		
					return;
				}
			}
			
			if(Application["ExpiryDate"] != null || Application["EXPIRYWARNINGPERIOD"] != null)
			{
				DateTime dtExpDate;
				dtExpDate=DateTime.Parse(Application["ExpiryDate"].ToString());
				DateTime dtToday=System.DateTime.Now;
				if(dtToday.Date > dtExpDate.Date )
				{
					lblMessage.Text ="Licence is expired, Please contact Winsoft Support Team.";
					bLicExpired=true;
					cmdLogin.Enabled = false; 
					return;  
				}
				
				string expiryPeriodInDays=Application["EXPIRYWARNINGPERIOD"].ToString();
			
				BOMaster oBoMster = new BOMaster();
				oBoMster.DataConnection = this.oConn;
				string sWarning= oBoMster.GetLicExpireWarning(dtExpDate,expiryPeriodInDays);
				if(sWarning != "")
				{
					lblMessage.Text =sWarning;
				}
			}

			#region	// check for post request ; DPM Interface 						
			string sDpmReq; 			
			sDpmReq = Request.QueryString["REQ_FROM"]; 
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),this.txtUserId.Text.Trim(),this.Page.ToString(),"sDpmReq" + sDpmReq); 
			if (sDpmReq!= null && sDpmReq == "VB_CLIENT")			
			{	
				string opId ="";
				string userId ="";				
				string strResponse = ""; 
				string strMenu ="";					
				opId  = Request.QueryString["OP_ID"].ToString();				

				# region get menu
				if (opId.ToUpper() == "GET_MENU")
				{						
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),this.txtUserId.Text.Trim(),this.Page.ToString(),"get menu request from vb client"); 
					opId = Request.QueryString["PARAM1"].ToString(); 
					userId = Request.QueryString["UID"].ToString();  						
					eDPBOS.User oUser = new eDPBOS.User(userId);	
					oUser.DataConnection = this.oConn ; 				
					oUser.Initilize(); 
					strMenu   = oUser.GetXMLMenu("",true);													
					strResponse  = "<RESPONSE>" +
						"<OP_ID>"+opId+"</OP_ID>"+
						"<UID>"+userId+"</UID>"+
						"<RESTYPE> SUCCESS </RESTYPE>" + 
						"<MSG>"+strMenu+"</MSG>" +
						"</RESPONSE>" ;			
					strResponse = "<?xml version=\"1.0\"?>" + strResponse;
					Response.Clear(); 
					Response.Write(strResponse)  ;
					Response.End(); 
					return; 
				}	
				# endregion 

				# region login request  				

				string strResponseString = "" ;
				if (opId.ToUpper() == "LOGIN")
				{
					userId = Request.QueryString["UID"].ToString();				
					string password = Request.QueryString["PARAM1"].ToString();										 
					eDPBOS.User oUser = new eDPBOS.User(userId);
					oUser.DataConnection = this.oConn ;	
					if (oUser.Initilize())
					{
						if (oUser.isValidPassword(password))
						{
							if (oUser.isUserActive(userId))							 
								strResponseString = "SUCCESS";								 													 
							else 
								strResponseString = "USER NOT ACTIVE ";					
						}
						else
						{
							strResponseString  = "INVALID PASSWORD" ; 
						 
						}
					}
					else 
					{
						// coudn't initialise user object 
						strResponseString = oUser.getLastError().Message;
					}					
					///form response					
					if(strResponseString.ToUpper() == "SUCCESS")
					{
						strResponse  = "<RESPONSE>" +
							"<OP_ID></OP_ID>"+
							"<UID></UID>"+
							"<RESTYPE> SUCESS </RESTYPE>" + 
							"</RESPONSE>" ;
					}
					else 
					{
						strResponse  = "<RESPONSE>" +
							"<OP_ID></OP_ID>"+
							"<UID></UID>"+
							"<RESTYPE> ERROR </RESTYPE>" + 
							"<ERR>"+strResponseString+"</ERR>" + 
							"</RESPONSE>" ;
					}			
				}

				# endregion 

				Response.Clear();
				strResponse = "<?xml version=\"1.0\"?>" + strResponse;
				Response.Write(strResponse) ;
				Response.End();  
				return ;
			}
			
			#endregion
			// Put user code to initialize the page here			
								
			string sResult = "";
			string sSSOUserID = "";						
			string sErrorMessage = "";	
			BOMaster oBoMaster = new BOMaster();
			oBoMaster.DataConnection = this.oConn;						
			if(oBoMaster.IsSSOSupport())
			{
				/// User Validation for SSO Module.
				if(Request.QueryString.Count > 0)
				{
					if(Request.QueryString["SSOID"] != null)
					{
						sSSOUserID = Request.QueryString["SSOID"];					
						if(sSSOUserID.Trim() != "-1")
						{
							this.hdnSSOUserId.Value = sSSOUserID;	
							string sNonCwbxUsers = "";
							bool bNonCwbxUser=false;
							sNonCwbxUsers = oBoMaster.GetNonCWBXUsers();
                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "sNonCwbxUsers.ToUpper().IndexOf(sSSOUserID) : " + sNonCwbxUsers.ToUpper().IndexOf(sSSOUserID));
                            //Setting flag for Non CWBX users
                            if (sNonCwbxUsers.ToUpper().IndexOf(sSSOUserID) != -1)
							{
								bNonCwbxUser=true;
							}
							if(bNonCwbxUser == false)
							{
								sResult	 = ValidateUserAccount(sSSOUserID, ref sErrorMessage);
							}
							else
							{
								sResult = "VALID_USER";
							}
                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "sNonCwbxUsers.ToUpper().IndexOf(sSSOUserID) : ");
                            if (sResult.Trim() != "VALID_USER" && sResult.Trim() != "")
							{				
								Server.Transfer("frmDisplayErrorMsg.aspx?USERID="+ sSSOUserID + "&ERRTYPE=" + sResult + "&ERRMSG=" + sErrorMessage,false);														
							}
							
						}
						else
						{
							sResult = "DISABLE_LOGIN_FROM_DEMATRIX";
							sSSOUserID = "";
							Server.Transfer("frmDisplayErrorMsg.aspx?USERID="+ sSSOUserID + "&ERRTYPE=" + sResult,false);																		
							
						}	
					}			
				}
				else
				{
					sResult = "DISABLE_LOGIN_FROM_DEMATRIX";
					sSSOUserID = "";
					Server.Transfer("frmDisplayErrorMsg.aspx?USERID="+ sSSOUserID + "&ERRTYPE=" + sResult);					
				}																
			}					
			string sQueryUid = "";					
			sQueryUid = Request.QueryString["UID"];					
			string sQueryErr = Request.QueryString["ERR"];
			if(sQueryErr!= null && sQueryErr.Length != 0) 
			{
				this.lblMessage.Text  = sQueryErr;				
			}
			if (sQueryUid != null &&sQueryUid.Length !=0)
			{
				this.txtUserId.Text = sQueryUid;
			}
			UserSession oUserSession = (UserSession)Session["USER_SESSION"];
			if(oUserSession != null) 
			{
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),this.txtUserId.Text.Trim(),this.Page.ToString(),"Active session exist for user["+oUserSession.UserId+"]");
				lblMessage.Text = "["+oUserSession.UserId +"]";
				eDPBOS.User oUser = new User(oUserSession.UserId);
				oUser.DataConnection = oConn;
				if(oUser.Initilize())
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),this.txtUserId.Text.Trim(),this.Page.ToString(),"Forcing session to expire for user["+oUserSession.UserId+"]");
					if(!oUser.MarkSessionExpired(oUserSession)) 
					{
						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),this.txtUserId.Text.Trim(),this.Page.ToString(),"Unable to expire session. Error details ["+oUser.LastError.Message+"]"); 
						lblMessage.Text = "["+oUser.LastError.Message	  +"]";
					}
					else 
					{
						oUserSession = null;
						Session["USER_SESSION"] = oUserSession;
						lblMessage.Text = App.GetErrorMsg("MSG00003");

						Trace.Write("Reloading header page");
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "Reloading header page");
                        string sScriptHtml="";
						sScriptHtml += "<script>parent.frames.item('Header').window.location.reload();\n"
							+ " </script>";
						this.Page.RegisterClientScriptBlock("",sScriptHtml);  
						return;
					}
				}
				else
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),this.txtUserId.Text.Trim(),this.Page.ToString(),"Unable to initilize user obj. Error details["+oUser.LastError.Message+"]"); 
					lblMessage.Text = "["+oUser.LastError.Message +"]";
				}
				return;
			}
		}
		
		public string ValidateUserAccount(string sUserID,ref string sErrorMessage)
		{
			string sRetMsg = "";
			eDPBOS.Core.Classes.SecurityPolicySettings SecSettings=new eDPBOS.Core.Classes.SecurityPolicySettings ();
			SecSettings.DB_Connection=this.oConn;
			bool ConFigRes=SecSettings.Initilize(); 
			UserSession oUserSession = (UserSession)Session["USER_SESSION"];
			
			if(oUserSession != null) 
			{				
				lblMessage.Text = "["+oUserSession.UserId +"]";
				eDPBOS.User oUser = new User(oUserSession.UserId);
				oUser.DataConnection = oConn;
								
				if(oUser.Initilize())
				{
					if(!oUser.MarkSessionExpired(oUserSession)) 
						lblMessage.Text = "["+oUser.LastError.Message	  +"]";
				}
				else
				{
					lblMessage.Text = "["+oUser.LastError.Message	  +"]";
				}					
				return "";
			}
			if(oUserSession == null) 
			{
				/// No active session for this request									
					eDPBOS.User oUser = new User(sUserID);
					oUser.DataConnection = oConn;

				/// Is User Exist In DeMATrix or not.
					if(!oUser.IsUserExistInDeMATrix(sUserID))
					{
						sRetMsg = "USER_DOESNOT_EXIST";
						return sRetMsg;
					}							
				/// Is User Already LoggedIn in DeMATrix.					
					if(oUser.IsUserSessionActive(sUserID))
					{					
						sRetMsg = "ALREADY_LOGGED_IN_USER";
						return sRetMsg;
					}				
									
				/// Is User Account Status
				if(oUser.Initilize())
				{				
												
				/// Is Login Allowed For the specified Period.
					BOMaster oBoMaster = new BOMaster();
					oBoMaster.DataConnection = this.oConn;
					if(oBoMaster.UserPolicyCheck())
					{
						string sStatus = "";
						sStatus = oUser.GetUserStatus(sUserID);	
						if(sStatus != "")
						{		
							if(sStatus == "C")
							{
								/// Closed
								sRetMsg = "CLOSED_USER";
								oConnMngr.ReleaseDBConnection();						
								return sRetMsg;
							}
							else if(sStatus == "S")
							{
								/// Suspended
								sRetMsg = "SUSPENDED_USER";
								oConnMngr.ReleaseDBConnection();						
								return sRetMsg;
							}						
						}	
						
						oUser.LoggedInIP = Request.UserHostAddress;
						DataTable resDtable=new DataTable (); 					
						
						int iConcUserCount;
						int iViewOnlyConcUserCount;
						DateTime dtExpDate;
						iConcUserCount=int.Parse(Application["CONCUSERCOUNT"].ToString());
						iViewOnlyConcUserCount=int.Parse(Application["VIEWONLYCONCUSERCOUNT"].ToString());
						dtExpDate=DateTime.Parse(Application["ExpiryDate"].ToString());

						if(!oUser.ValidateSecurityPolicyCheck(sUserID,'T',Request.UserHostAddress,iConcUserCount,iViewOnlyConcUserCount,ref resDtable))
						{
							string ValMessage=null;
							foreach(DataRow dr in resDtable.Rows)
							{
								ValMessage+=dr["ERRMSG"].ToString ();  
							}
							sRetMsg = "SECURITY_POLICY_CHECK";
							sErrorMessage = ValMessage;
							oConnMngr.ReleaseDBConnection();
							return sRetMsg;
						}
						if(ConFigRes)
						{
							if(SecSettings.Pwd_Exp_Peroid!=-1)
							{
								string Message= "";
								if(!oUser.IsPwdExpier(sUserID,ref Message))
								{
									sRetMsg = "SECURITY_POLICY_CHECK";
									sErrorMessage = Message;
									
									oConnMngr.ReleaseDBConnection();									
									return sRetMsg;
								}										
							}
								
						}						
					}
									
					System.Xml.XmlDocument XmlDbList = new XmlDocument();
					XmlDbList.LoadXml(Application["DatabaseListXML"].ToString()); 
									
					try
					{
						string sNSDLDbName = "";
						string sCDSLDbName = "";
						string sLADSDbName = "";

						XmlNodeList DbList = XmlDbList.SelectNodes("//DATABASE[@YEAR='"+ ddlDbYearList.SelectedItem.Text +"']//NSDLDB//NSDLDP[@DPID='"+ ddlDbNSDLDpId.SelectedItem.Text +"']");
						sNSDLDbName = DbList[0].Attributes["DBNAME"].Value.ToString() + "@" + DbList[0].Attributes["DBSERVER"].Value.ToString();   
								
						DbList = XmlDbList.SelectNodes("//DATABASE[@YEAR='"+ ddlDbYearList.SelectedItem.Text +"']//CDSLDB//CDSLDP[@DPID='"+ ddlDbCDSLDpId.SelectedItem.Text +"']");
						sCDSLDbName = DbList[0].Attributes["DBNAME"].Value.ToString() + "@" + DbList[0].Attributes["DBSERVER"].Value.ToString();   
								
						DbList = XmlDbList.SelectNodes("//DATABASE[@YEAR='"+ ddlDbYearList.SelectedItem.Text +"']//LADSDB//LADSDP[@DPID='"+ ddlDbNSDLDpId.SelectedItem.Text +"']");
						if(DbList.Count !=0)
						{
							sLADSDbName = DbList[0].Attributes["DBNAME"].Value.ToString() + "@" + DbList[0].Attributes["DBSERVER"].Value.ToString();   
						}
						else
						{
							sLADSDbName ="@";
						}
						
						
						if(!oConnMngr.SetDataBasesForUserSession("EDPBOS_"+oUser.UserID.ToUpper(),sNSDLDbName,sCDSLDbName,sLADSDbName))
						{
							Trace.Write("Failed to set the fin. year database selection inforation");
                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "Failed to set the fin. year database selection inforation");
                            return "";
						}
					///Create session
						oUserSession = new eDPBOS.UserSession(oUser.UserID, oUser.UserName);

					///set the fin. year details selected by user in usersession object
						oUserSession.FinYear  = ddlDbYearList.SelectedItem.Text.ToString();
						oUserSession.NSDLDPID = ddlDbNSDLDpId.SelectedValue.ToString();
						oUserSession.CDSLDPID = ddlDbCDSLDpId.SelectedValue.ToString();
						oUserSession.LoggedInIP=Request.UserHostAddress;
								
						oUserSession.NSDLDBName = sNSDLDbName;  
						oUserSession.CDSLDBName = sCDSLDbName;  
						oUserSession.LADSDBName = sLADSDbName;
					}
					catch(Exception)
					{
						lblMessage.Text = "Invalid Combination of NSDL CDSL DPID's.";
						return "";
					}
					Trace.Write("Create user session");
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "Create user session");
                    if (!oUser.AddUserSession(oUserSession)) 
					{
						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),this.txtUserId.Text.Trim(),this.Page.ToString(),"Unable to add user session. error details["+oUser.LastError.Message+"]"); 
						lblMessage.Text = oUser.LastError.Message	;				
					}							
					else 
					{
					/// User check end. Valid user hence redirect to home page. Get Business Day Info
						eDPBOS.NSDL.NSDLBusinessDay oBod;
						oBod = new eDPBOS.NSDL.NSDLBusinessDay();
						System.Data.SqlClient.SqlConnection oNsdlConn = null;	
						eDPBOS.NSDL.NSDLBOMaster oBoMst = new eDPBOS.NSDL.NSDLBOMaster();
						eDPBOS.ConnectionManager oConMngr = null;
									
						oConMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString(),Application["NSDL_DATABASE"].ToString() );

						oNsdlConn = oConMngr.GetDefaultDBConnection();
						oBoMst.NSDLDataConnection = oNsdlConn;
						oBod = oBoMst.getBusinessDayInfo(); 
						Application["NSDL_BUSINESS_DAY"] = oBod;

					/// Get Business Day Info for CDSL.		
						eDPBOS.CDSL.CDSLBusinessDay oBodCdsl;
						oBodCdsl = new eDPBOS.CDSL.CDSLBusinessDay();
						System.Data.SqlClient.SqlConnection oCdslConn = null;	
						eDPBOS.CDSL.CDSLBOMaster oBoMstCdsl = new eDPBOS.CDSL.CDSLBOMaster();
						//eDPBOS.ConnectionManager oConMngr = null;
									
						oConMngr = new eDPBOS.ConnectionManager(Application["CDSL_DB_SERVER"].ToString(),Application["CDSL_DATABASE"].ToString() );

						oCdslConn = oConMngr.GetDefaultDBConnection();
						oBoMstCdsl.DataConnection = oCdslConn ;
						oBodCdsl = oBoMstCdsl.getBusinessDayInfo(); 
						Application["CDSL_BUSINESS_DAY"] = oBodCdsl;

						//End
						Trace.Write("Usee session created session id["+oUserSession.SessionId+"]");
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "Usee session created session id[" + oUserSession.SessionId + "]");
                        Session["USER_SESSION"] = oUserSession;
						string sScriptHtml="";
						Trace.Write("Reload header page");
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "Reload header page");
                        sScriptHtml += "<script>parent.frames.item('Header').window.location.reload();\n"
							+ "window.location.href='home.aspx'; </script>";
						Response.Write(sScriptHtml);
						Response.End();							
					}	
				}
				else 
				{
					oConnMngr.ReleaseDBConnection(); 
					lblMessage.Text = oUser.LastError.Message	;
				}			
			}
			return sRetMsg;	
		}
		 
		#region Web Form Designer generated code
		override protected void OnInit(EventArgs e)
		{
			//
			// CODEGEN: This call is required by the ASP.NET Web Form Designer.
			//
			InitializeComponent();
			base.OnInit(e);
		}
		
		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()
		{    
			this.cmdLogin.Attributes.Add("onclick","return encryptpass();");
			this.ddlDbYearList.SelectedIndexChanged += new System.EventHandler(this.ddlDbYearList_SelectedIndexChanged);
			this.cmdLogin.Click += new System.EventHandler(this.cmdLogin_Click);
			this.cmdCancel.Click += new System.EventHandler(this.cmdCancel_Click);
			this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);
			
		}
		#endregion		
		// Check DatabaseList.XML file validations.
		public void CheckDataBaseListXMLFile()
		{
			#region Code to Check Database list XML File Validations."
			try 
			{
				//*Load Database list from file*/
				System.Xml.XmlDocument XmlDbList = new XmlDocument();	
				string DbListfilePath =  Request.PhysicalApplicationPath + "CORE/Resources/XML/DatabaseList.xml";
			
				//Load the database details store in xml format in xml file 
				XmlDbList.Load(DbListfilePath);	
				Application["DatabaseListXML"] = XmlDbList.InnerXml;
				XmlNodeList DbList = XmlDbList.GetElementsByTagName("DATABASE");
				if(DbList.Count >0)
				{
					for(int i=0;i<DbList.Count;i++)
					{
						sYearDescription="";
						sNsdlDbName="";
						sCdslDbName="";
						sLADSDbName="";
						sSYSDbName="";
						sNsdlDbServerName="";
						sCdslDbServerName="";
						sLADSDbServerName="";
						sSYSDbServerName="";
						sNsdlDpId="";
						sCdslDpId = "";
						
						try
						{	
							sYearDescription = DbList[i].Attributes["YEAR"].Value.ToString();							
							if(sYearDescription=="")
							{
								lblMessage.Text= "&lt;YEAR&gt; missing in DatabaseList.xml File";
								return;
							}
						}
						catch(Exception Ex)
						{
							lblMessage.Text= Ex + "Missing Parameter [YEAR] in DatabaseList.xml file.";
							return;
						}
						XmlNodeList DbListN = DbList[i].ChildNodes;
						if(DbListN.Count >0)
						{
							try
							{	//GET NSDL DATABASE & SERVER NAMES.								
								XmlNode DbNode = DbListN.Item(0);
								for(int j=0; j<DbNode.ChildNodes.Count;j++)
								{
									//NSDL DBSERVER 													
									try
									{									
										if(DbNode.ChildNodes[j].Attributes["DBSERVER"].Value.ToString() =="")
										{
											lblMessage.Text= "NSDL DBServer Name missing in DatabaseList.xml file for the Year = [" + sYearDescription + " ], Database=[ " +DbNode.ChildNodes[j].Attributes["DBNAME"].Value.ToString()+"]";
											return;
										}
										else if(CheckServerName(DbNode.ChildNodes[j].Attributes["DBSERVER"].Value.ToString())== "true")
										{
											lblMessage.Text= "'@' sign must be avoided while giving Database Server Name " + DbNode.ChildNodes[j].Attributes["DBSERVER"].Value.ToString() ;
											return;
										}
										else
										{
											sNsdlDbServerName = DbNode.ChildNodes[j].Attributes["DBSERVER"].Value.ToString();
										}
									}
									catch(Exception)
									{
										lblMessage.Text = "Missing Parameter NSDL [DBSERVERNAME] for the Year =" +sYearDescription ;
										return;
									}
									//NSDL DATABASE NAME.
									try
									{
										if(DbNode.ChildNodes[j].Attributes["DBNAME"].Value.ToString() =="")
										{
											lblMessage.Text= "NSDL DataBase Name missing in DatabaseList.xml file for the Year = " + sYearDescription + ", Server= " +DbNode.ChildNodes[j].Attributes["DBSERVER"].Value.ToString();
											return;
										}
										else if(CheckNSDLDbName(DbNode.ChildNodes[j].Attributes["DBNAME"].Value.ToString())=="false")
										{										
											lblMessage.Text= "Invalid NSDL Database Name for the DPID = " +DbNode.ChildNodes[j].Attributes["DPID"].Value.ToString() +" Year =" + sYearDescription + ", Server = "+sNsdlDbServerName ;
											return;
										}
										else
										{
											sNsdlDbName = DbNode.ChildNodes[j].Attributes["DBNAME"].Value.ToString();
										}
										if(sNsdlDbName != "" && sNsdlDbServerName !="")
										{
											CheckDBConnection(sNsdlDbName,sNsdlDbServerName,sYearDescription,"NSDL");
										}
									}
									catch(Exception)
									{
										lblMessage.Text = "Missing Parameter NSDL [DBNAME]for the Year = " +sYearDescription;
										return;
									}
									// NSDL DPID
									try
									{										
										if(DbNode.ChildNodes[j].Attributes["DPID"].Value.ToString() =="")
										{
											lblMessage.Text= "NSDL DPID missing in DatabaseList.xml file for the Year= " + sYearDescription + ", Server = " +DbNode.ChildNodes[j].Attributes["DBSERVER"].Value.ToString();
											return;
										}
										else if(DbNode.ChildNodes[j].Attributes["DPID"].Value.ToString().Length<8)
										{
											lblMessage.Text= "Invalid NSDL DPID ["+ sNsdlDpId + "] in DatabaseList.xml file for the Year= " + sYearDescription + ", Server = " +DbNode.ChildNodes[j].Attributes["DBSERVER"].Value.ToString();
											return;
										}
										else
										{
											sNsdlDpId = DbNode.ChildNodes[j].Attributes["DPID"].Value.ToString();
										}
									}
									catch(Exception)
									{
										lblMessage.Text = "Missing Parameter NSDL [DPID] for the Year =" +sYearDescription;
										return;
									}
								}
								//GET CDSL DATABASE & SERVER NAMES.
								DbNode = DbListN.Item(1);
								for(int k=0; k<DbNode.ChildNodes.Count;k++)
								{
									try
									{										
										if(DbNode.ChildNodes[k].Attributes["DBSERVER"].Value.ToString() =="")
										{
											lblMessage.Text= "CDSL DBServer Name missing in DatabaseList.xml file for the Year = " + sYearDescription + ",  Database= " +DbNode.ChildNodes[k].Attributes["DBNAME"].Value.ToString();
											return;
										}
										else if(CheckServerName(DbNode.ChildNodes[k].Attributes["DBSERVER"].Value.ToString())== "true")
										{
											lblMessage.Text= "'@' sign must be avoided while giving DBServer Name " + DbNode.ChildNodes[k].Attributes["DBSERVER"].Value.ToString();
											return;
										}
										else
										{
											sCdslDbServerName = DbNode.ChildNodes[k].Attributes["DBSERVER"].Value.ToString();
										}
									}
									catch(Exception )
									{
										lblMessage.Text = "Missing Parameter [DBSERVER] for CDSL Database, Year =" +sYearDescription;
										return;
									}
									// CDSL DATABASE NAME
									try
									{										
										if(DbNode.ChildNodes[k].Attributes["DBNAME"].Value.ToString() =="")
										{
											lblMessage.Text= "CDSL DataBase Name missing in DatabaseList.xml file for the Year = " + sYearDescription + ",  Server =" +DbNode.ChildNodes[k].Attributes["DBSERVER"].Value.ToString();
											return;
										}
										else if(CheckCDSLDbName(DbNode.ChildNodes[k].Attributes["DBNAME"].Value.ToString())=="false")
										{										
											lblMessage.Text= "Invalid CDSL Database Name for the Year =" + sYearDescription + "Server = " +sCdslDbServerName ;
											return;
										}
										else
										{
											sCdslDbName = DbNode.ChildNodes[k].Attributes["DBNAME"].Value.ToString();
										}
										if(sCdslDbName != "" && sCdslDbServerName !="")
										{
											CheckDBConnection(sCdslDbName,sCdslDbServerName,sYearDescription,"CDSL");
										}
									}
									catch(Exception)
									{
										lblMessage.Text = "Missing Parameter [DBNAME] for CDSL Database ,Year =" +sYearDescription;
										return;

									}
									// CDSL DPID
									try
									{
										if(DbNode.ChildNodes[k].Attributes["DPID"].Value.ToString() =="")
										{
											lblMessage.Text= "DPID missing in DatabaseList.xml file for the Year= " + sYearDescription + ", Server = " +DbNode.ChildNodes[k].Attributes["DBSERVER"].Value.ToString();
											return;
										}
										else if(DbNode.ChildNodes[k].Attributes["DPID"].Value.ToString().Length<8)
										{
											lblMessage.Text= "Invalid CDSL DPID ["+ DbNode.ChildNodes[k].Attributes["DPID"].Value.ToString() + "] in DatabaseList.xml file for the Year= " + sYearDescription + ", Server = " +DbNode.ChildNodes[k].Attributes["DBSERVER"].Value.ToString();
											return;
										}
										else
										{
											sCdslDpId = DbNode.ChildNodes[k].Attributes["DPID"].Value.ToString();
										}
									}
									catch(Exception )
									{
										lblMessage.Text = "Missing Parameter [DPID] for CDSL Database, Year =" +sYearDescription;
										return;
									}
								}
								//GET LADS DATABASE & SERVER NAMES.
								DbNode = DbListN.Item(2);
								string sDBNAME = DbNode.Name.ToString();
								if(sDBNAME =="LADSDB")
								{
									for(int p=0; p<DbNode.ChildNodes.Count;p++)
									{
										try
										{
											if(DbNode.ChildNodes[p].Attributes["DBSERVER"].Value.ToString() =="")
											{
												lblMessage.Text= "LADS DBServer Name missing in DatabaseList.xml file for the database " +DbNode.ChildNodes[p].Attributes["DBNAME"].Value.ToString();
												return;
											}
											else if(CheckServerName(DbNode.ChildNodes[p].Attributes["DBSERVER"].Value.ToString())== "true")
											{
												lblMessage.Text= "'@' sign must be avoided while giving DBServer Name,Change the DatabaseList.xml file.";
												return;
											}
											else
											{
												sLADSDbServerName = DbNode.ChildNodes[p].Attributes["DBSERVER"].Value.ToString();
											}
										
										}
										catch(Exception )
										{
											lblMessage.Text = "Missing Parameter [DBSERVER] for LADS Database ,Year =" +sYearDescription;
											return;
										}
										//LADS DBNAME
										try
										{
										
											if(CheckLADSDbName(DbNode.ChildNodes[p].Attributes["DBNAME"].Value.ToString())=="false")
											{										
												lblMessage.Text= "Invalid LADS Database Name for the DPID = "+DbNode.ChildNodes[p].Attributes["DPID"].Value.ToString() + ", Year =" + sYearDescription + " Server = " + DbNode.ChildNodes[p].Attributes["DBNAME"].Value.ToString(); ;
												//return;
											}
											else if(DbNode.ChildNodes[p].Attributes["DBNAME"].Value.ToString() !="")
											{
												sLADSDbName = DbNode.ChildNodes[p].Attributes["DBNAME"].Value.ToString();
											}
											else
											{
												sLADSDbName = "";
											}
										}
										catch(Exception )
										{
											lblMessage.Text = "Missing Parameter [DBNAME] for LADS Database ,Year =" +sYearDescription;
											return;
										}
									}
									if(sLADSDbName.Trim() != "" && sLADSDbServerName.Trim() !="")
									{
										CheckDBConnection(sLADSDbName,sLADSDbServerName,sYearDescription,"LADS");
									}
								}
								else if(sDBNAME =="SYSDB")
								{
									//GET SYS DATABASE & SERVER NAMES.
									DbNode = DbListN.Item(2);
									sSYSDbServerName = DbNode.ChildNodes[0].Attributes["DBSERVER"].Value.ToString();
									sSYSDbName = DbNode.ChildNodes[0].Attributes["DBNAME"].Value.ToString();
									sLADSDbName = "";
									sLADSDbServerName ="";
								}
								else
								{
									DbNode = DbListN.Item(3);
									sSYSDbServerName = DbNode.ChildNodes[0].Attributes["DBSERVER"].Value.ToString();
									sSYSDbName = DbNode.ChildNodes[0].Attributes["DBNAME"].Value.ToString();
									
								}
								//store the year description as display property and 
								//database names as value property , both nsdl and cdsl databases are stored as single string seperated by "|"
																	
								ListItem itm = new ListItem(sYearDescription,sYearDescription );   
									
								//ListItem itm = new ListItem(sYearDescription); 
								ddlDbYearList.Items.Add(itm); 								
								// Store the NSDL DPID in DropDown					
																
							}
							catch(Exception ex)
							{
								lblMessage.Text=ex.Message +"DatabaseList.xml File is not in proper format.";

							}							
						} //IF END		
					}	//FOR END
					ddlDbYearList.SelectedIndex=0;
					string strYear = ddlDbYearList.SelectedItem.ToString().Trim();
					ReturnDPID(strYear);

				}	//IF END
				else
				{
					lblMessage.Text= " &lt;DATABASE&gt; Elements are not present in DatabaseList.xml File";
					return;
				}
			}						
			catch (Exception)
			{
				lblMessage.Text ="Error occured while loading database year list, DatabaseList.xml file is not in proper format";
				return;	
			}
			finally
			{
			}
			#endregion
		}
		// Check whether Database or DBServer exists or not
		public void CheckDBConnection(string DbName, string DbServerName,string sYear,string sFlag)
		{
			try
			{
				SqlConnection mConn;
				string sUid = "eDPBOS_SA";
				string sPwd = ConnectionManager.GetUserPassword(sUid);
				
				string connectionString = "Server="+DbServerName+";UID="+sUid+";PWD="+sPwd+";database="+DbName + ";Connect Timeout=120;";
				mConn = new SqlConnection(connectionString);
				if(mConn != null)  
				{					
					mConn.Open();
					mConn.Close();
				}				
			}
			catch(Exception e)
			{
				lblMessage.Text = "Invalid "+sFlag+" DBName ["+DbName + "] or invalid "+ sFlag+" DBServer Name [" + DbServerName +"] for the year [" +sYear+ "]";
			}
		}
		// Validations for DB Server Name.
		public string CheckServerName(string DbServerName)
		{
			string result = "false";
			for(int i=0;i<DbServerName.Length;i++)
			{
				if(DbServerName.Substring(i,1) == "@")
				{
					result= "true";
					break;
				}
				else
				{	result= "false"; }
				
			}
			return result;
		}
		// Validations for NSDL DB Name.
		public string CheckNSDLDbName(string DbName)
		{	
			string result = "false";
			for(int j=0; j<DbName.Length-3; j++)
			{
				if(DbName.Substring(j,4).ToUpper() =="NSDL")
				{
					result= "true";
					break;
				}
				else
				{result= "false";}
			}return result;
		}
		// Validations for CDSL DB Name.
		public string CheckCDSLDbName(string DbName)
		{	
			string result = "false";
			for(int j=0; j<DbName.Length-3; j++)
			{
				if(DbName.Substring(j,4).ToUpper() =="CDSL")
				{
					result= "true";
					break;
				}
				else
				{	result= "false";	}
			}return result;
		}
		// Validations for LADS DB Name.
		public string CheckLADSDbName(string DbName)
		{	
			string result = "false";
			for(int j=0; j<DbName.Length-3; j++)
			{
				if(DbName.Substring(j,4).ToUpper() =="LADS")
				{
					result= "true";
					break;
				}
				else
				{	result= "false";	}
			}return result;
		}
		
		// Method to fill  DPID Dropdown For Selected year. 
		public void ReturnDPID(string sYearDesc)
		{
			System.Xml.XmlDocument XmlDbList = new XmlDocument();	

			XmlDbList.LoadXml(Application["DatabaseListXML"].ToString()); 
			XmlNodeList DbList = XmlDbList.GetElementsByTagName("DATABASE");
				
			ddlDbCDSLDpId.Items.Clear();
			ddlDbNSDLDpId.Items.Clear();
				
			for(int i=0;i<DbList.Count;i++)//database count
			{	
				XmlNodeList DbListN = DbList[i].ChildNodes;
				string sYear = DbList[i].Attributes["YEAR"].Value.ToString();
				if(sYearDesc == sYear)
				{
					string sNSDLDPID = "";
					string sCDSLDPID = "";
					// Fill DROPDOWN with NSDL DPID 
					XmlNode DbNode = DbListN.Item(0);
					for(int j=0; j<DbNode.ChildNodes.Count;j++)
					{
						sNSDLDPID = DbNode.ChildNodes[j].Attributes["DPID"].Value.ToString();
							ListItem lst = new ListItem(sNSDLDPID);
							if(!ddlDbNSDLDpId.Items.Contains(lst))
							{
								ddlDbNSDLDpId.Items.Add(sNSDLDPID);
							}
					}

					// Fill DROPDOWN with CDSL DPID 
					DbNode = DbListN.Item(1);
					for(int k=0; k<DbNode.ChildNodes.Count;k++)
					{
						sCDSLDPID = DbNode.ChildNodes[k].Attributes["DPID"].Value.ToString();
						ListItem lst = new ListItem(sCDSLDPID);
						if(!ddlDbCDSLDpId.Items.Contains(lst))
						{
							ddlDbCDSLDpId.Items.Add(sCDSLDPID);
						}
						//sNsdlDbName = DbNode.ChildNodes[k].Attributes["DBNAME"].Value.ToString();
					}
					return;
				}	
			}						
		}
        // new function added by navnath for password encryption
        private string decrypt(string str)
        {
			string _result = string.Empty;
			char[] temp = str.ToCharArray();
			int length = str.Length;
			for(int i=0;i<temp.Length;i++)
			{
				temp[i] = Convert.ToChar((int)temp[i]);
				temp[i] = Convert.ToChar(temp[i] + (length - 15));
				_result += (char)temp[i];
			}           
			//_result = _result.Substring(13, (str.Length-15));

			return _result.Remove(_result.Length - 15,15);

        }
        //END  new function added by navnath for password encryption

		// OnLogin Click.
		private void cmdLogin_Click(object sender, System.EventArgs e)
		{	
			try
			{
				Trace.Write("in login");
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "in login");

                //string sUid = this.txtUserId.Text;
                //string sPwd = this.txtPwd.Text;

                string sUid = this.hkjhglkj.Value;
				string sPwd = this.uyiuusa.Value;
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "sUid: " + sUid);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "sPwd: " + sPwd);

                sPwd = decrypt(sPwd); // new code added by navath password encryption
                sUid = decrypt(sUid); // new code added by navath password encryption
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "sUid: "+ sUid);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "sPwd: "+ sPwd);
                string Message=null;

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "CheckIDMUSer");
                if (CheckIDMUSer(sUid))
                {
                    sUid = "eDPBOS_" + sUid.ToUpper();
                    ConnectionManager.SetUserPassword(ConnectionManager.SYS_DB_SERVER, sUid, "");
                    sPwd = ConnectionManager.GetUserPassword(sUid);

                    eDPBOS.Core.Components.IDAMUser objUManage = new eDPBOS.Core.Components.IDAMUser();
                    objUManage.dataConnection = this.oConn;
                    objUManage.UserId = this.txtUserId.Text;
                    objUManage.CreateDBUser(sUid,sPwd, Application["DatabaseListXML"].ToString());
                    if (objUManage.ErrorMsg != "")
                    {
                        this.lblMessage.Text = objUManage.ErrorMsg;
                        return;
                    }
                }
                //sUid = this.txtUserId.Text;
                //sPwd  = this.txtPwd.Text;
                sUid = this.hkjhglkj.Value;
                sPwd = this.uyiuusa.Value;

                sPwd = decrypt(sPwd); // new code added by navath password encryption
                sUid = decrypt(sUid); // new code added by navath password encryption

                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "sUid: " + sUid);
                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "sPwd: " + sPwd);

                ConnectionManager.SetUserPassword(ConnectionManager.SYS_DB_SERVER,"eDPBOS_" + sUid.ToUpper(),sPwd);


				int iConcUserCount=0;
				int iViewOnlyConcUserCount=0;
				DateTime dtExpDate;
				if(Application["CONCUSERCOUNT"].ToString() !="")
				{
					iConcUserCount=int.Parse(Application["CONCUSERCOUNT"].ToString());
				}
				if(Application["VIEWONLYCONCUSERCOUNT"].ToString() !="")
				{
					iViewOnlyConcUserCount=int.Parse(Application["VIEWONLYCONCUSERCOUNT"].ToString());
				}
				if(bLicExpired ==true)
				{
					lblMessage.Text ="Licence is is expired, Please contact Winsoft Support Team.";
					return;
				}
				dtExpDate=DateTime.Parse(Application["ExpiryDate"].ToString());

				eDPBOS.Core.Classes.SecurityPolicySettings SecSettings=new eDPBOS.Core.Classes.SecurityPolicySettings ();
				SecSettings.DB_Connection=this.oConn;
				bool ConFigRes=SecSettings.Initilize(); 
				UserSession oUserSession = (UserSession)Session["USER_SESSION"];
				 
				if(oUserSession != null) 
				{					
					Trace.Write("not null");
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "not null");
                    lblMessage.Text = "["+oUserSession.UserId +"]";
					eDPBOS.User oUser = new User(oUserSession.UserId);
					oUser.DataConnection = oConn;
					
					if(oUser.Initilize())
					{
						if(!oUser.MarkSessionExpired(oUserSession)) 
							lblMessage.Text = "["+oUser.LastError.Message	  +"]";
					}
					else
					{
						lblMessage.Text = "["+oUser.LastError.Message	  +"]";
					}
					return;
				}
				if(oUserSession == null) 
				{// No active session for this request					
					Trace.Write("is null");
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "is null");
                    eDPBOS.User oUser = new User(sUid);
					oUser.DataConnection = oConn;

					if(oUser.IsUserSessionActive(sUid))
					{
						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),this.txtUserId.Text.Trim(),this.Page.ToString(),"User session is already active.");  
						this.lblMessage.Text= oUser.LastError.Message;
						return;
					}
					if(oUser.Initilize())
					{// valid user id

						Trace.Write("Check user for login checks");
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "Check user for login checks");
                        //check status of the user.
                        if (!oUser.isUserActive(sUid))
						{						
							lblMessage.Text = oUser.LastError.Message ;
							oConnMngr.ReleaseDBConnection();
							return;
						}

						//check password					
						BOMaster oBoMaster = new BOMaster();
						oBoMaster.DataConnection = this.oConn;
						
						if(oBoMaster.UserPolicyCheck())
						{
							oBoMaster.DataConnection = this.oConn;
							oUser.LoggedInIP=Request.UserHostAddress;
							DataTable resDtable=new DataTable (); 					
							if (!oUser.isValidPassword(sPwd))
							{
								if(!oUser.ValidateSecurityPolicyCheck(sUid,'F',Request.UserHostAddress,iConcUserCount,iViewOnlyConcUserCount, ref resDtable))
								{
									string ValMessage=null;
									foreach(DataRow dr in resDtable.Rows)
						    			{
											ValMessage+=dr["ERRMSG"].ToString ();  
										}
									lblMessage.Text  = ValMessage;
									oConnMngr.ReleaseDBConnection();
									return;
								}
									lblMessage.Text = oUser.LastError.Message;//"Invalid password";
									oConnMngr.ReleaseDBConnection();
									return;
							} 

							if(!oUser.ValidateSecurityPolicyCheck(sUid,'T',Request.UserHostAddress,iConcUserCount,iViewOnlyConcUserCount,ref resDtable))
							{
								string ValMessage=null;
								foreach(DataRow dr in resDtable.Rows)
								{
									ValMessage+=dr["ERRMSG"].ToString ();  
								}
								lblMessage.Text = ValMessage;
								oConnMngr.ReleaseDBConnection();
								return;
							}
						}
						//code to set the database information in connection manager class
						//retrieve the dbnames from the value of combobox for fin. year selection
						//the database names are stored in value of combobox with "|" as seperator
						//so split the string on the basis on "|"
						System.Xml.XmlDocument XmlDbList = new XmlDocument();
						XmlDbList.LoadXml(Application["DatabaseListXML"].ToString()); 
							
						try
						{
							string sNSDLDbName = "";
							string sCDSLDbName = "";
							string sLADSDbName = "";

							XmlNodeList DbList = XmlDbList.SelectNodes("//DATABASE[@YEAR='"+ ddlDbYearList.SelectedItem.Text +"']//NSDLDB//NSDLDP[@DPID='"+ ddlDbNSDLDpId.SelectedItem.Text +"']");
							sNSDLDbName = DbList[0].Attributes["DBNAME"].Value.ToString() + "@" + DbList[0].Attributes["DBSERVER"].Value.ToString();   
						
							DbList = XmlDbList.SelectNodes("//DATABASE[@YEAR='"+ ddlDbYearList.SelectedItem.Text +"']//CDSLDB//CDSLDP[@DPID='"+ ddlDbCDSLDpId.SelectedItem.Text +"']");
							sCDSLDbName = DbList[0].Attributes["DBNAME"].Value.ToString() + "@" + DbList[0].Attributes["DBSERVER"].Value.ToString();   
						
							DbList = XmlDbList.SelectNodes("//DATABASE[@YEAR='"+ ddlDbYearList.SelectedItem.Text +"']//LADSDB//LADSDP[@DPID='"+ ddlDbNSDLDpId.SelectedItem.Text +"']");
							if(DbList.Count !=0)
							{
								sLADSDbName = DbList[0].Attributes["DBNAME"].Value.ToString() + "@" + DbList[0].Attributes["DBSERVER"].Value.ToString();   
							}
							else
							{
								sLADSDbName ="@";
							}
							
							DbList = XmlDbList.SelectNodes("//DATABASE[@YEAR='"+ ddlDbYearList.SelectedItem.Text +"']//SYSDB//SYSDP");
							string sSYSDbServerName = DbList[0].Attributes["DBSERVER"].Value.ToString();
							string sSYSDbName = DbList[0].Attributes["DBNAME"].Value.ToString();

							System.Reflection.Assembly assemb = System.Reflection.Assembly.GetExecutingAssembly();
							string sProductVersion = assemb.GetName().Version.ToString();
							string RetMsg = "";
							if(!oService.ValidateUserPassword(sSYSDbServerName, sUid, sPwd, "eDPBOS.dll", sProductVersion, ref RetMsg))
							{
								lblMessage.Text = RetMsg;
								return;
							}

							if(!oService.ValidateSQLSYSDBLoginPassword(sSYSDbServerName,sSYSDbName,sUid,sPwd,ref RetMsg))
							{
								lblMessage.Text = RetMsg;
								return;
							}

							if (RetMsg != "" && RetMsg != "Valid Password")
								Response.Write("<script>alert('" + RetMsg + "')</script>");

							Trace.Write("Start to set the fin. year database selection inforation");
                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "Start to set the fin. year database selection inforation");

                            //now the arr will contain nsdl dbname in first element and cdsl in 2nd 
                            //set this information in connection manager using following method
                            //this information is stored in a static hashtable hence it can be retrieved in page calls also
                            if (!oConnMngr.SetDataBasesForUserSession("EDPBOS_"+oUser.UserID.ToUpper(),sNSDLDbName,sCDSLDbName,sLADSDbName))
							{
								Trace.Write("Failed to set the fin. year database selection inforation");
                                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "Failed to set the fin. year database selection inforation");
                                return;
							}

							//Create session
							oUserSession = new eDPBOS.UserSession(oUser.UserID, oUser.UserName);

							//set the fin. year details selected by user in usersession object
							oUserSession.FinYear  = ddlDbYearList.SelectedItem.Text.ToString();
							oUserSession.NSDLDPID = ddlDbNSDLDpId.SelectedValue.ToString();
							oUserSession.CDSLDPID = ddlDbCDSLDpId.SelectedValue.ToString();
							oUserSession.LoggedInIP=Request.UserHostAddress;
							
							oUserSession.NSDLDBName = sNSDLDbName;  
							oUserSession.CDSLDBName = sCDSLDbName;  
							oUserSession.LADSDBName = sLADSDbName;

							try
							{
								string rptFilePath = ConfigurationSettings.AppSettings["VIEW_RPT_FILES_PATH"];
								rptFilePath = rptFilePath.Replace("#SERVER#", Dns.Resolve(Dns.GetHostName()).AddressList[0].ToString());
								rptFilePath = rptFilePath.Replace("#DIRECTORY#", Request.ApplicationPath);
								Application["VIEW_RPT_FILES_PATH"] = rptFilePath;

								string signpath = ConfigurationSettings.AppSettings["VIEW_SIGN_PAGE_FILE_PATH"];
								signpath = signpath.Replace("#SERVER#", Dns.Resolve(Dns.GetHostName()).AddressList[0].ToString());
								signpath = signpath.Replace("#DIRECTORY#", Request.ApplicationPath);
								Application["VIEW_SIGN_PAGE_FILE_PATH"] = signpath;

								string imagepath = ConfigurationSettings.AppSettings["VIEW_SLIP_IMAGE_PATH"];
								imagepath = imagepath.Replace("#SERVER#", Dns.Resolve(Dns.GetHostName()).AddressList[0].ToString());
								imagepath = imagepath.Replace("#DIRECTORY#", Request.ApplicationPath);
								Application["VIEW_SLIP_IMAGE_PATH"] = imagepath;

							}
							catch (Exception ex)
							{
								lblMessage.Text=ex.Message.ToString();
							}
						}
						catch(Exception Ex)
						{
							lblMessage.Text = "Invalid Combination of NSDL CDSL DPID's.";
							return;
						}
					
						//set the NSDL & CDSL DPID to User Session
    					Trace.Write("Create user session");
                        Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "Create user session");
                        if (!oUser.AddUserSession(oUserSession)) 
						{
							Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),this.txtUserId.Text.Trim(),this.Page.ToString(),"Unable to add user session. error details["+oUser.LastError.Message+"]"); 
							lblMessage.Text = oUser.LastError.Message	;
						}							
						else 
						{
							//Get Business Day Info
							eDPBOS.NSDL.NSDLBusinessDay oBod;
							oBod = new eDPBOS.NSDL.NSDLBusinessDay();
							System.Data.SqlClient.SqlConnection oNsdlConn = null;	
							eDPBOS.NSDL.NSDLBOMaster oBoMst = new eDPBOS.NSDL.NSDLBOMaster();
							eDPBOS.ConnectionManager oConMngr = null;
							
							oConMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString() 
								,Application["NSDL_DATABASE"].ToString() );

							oNsdlConn = oConMngr.GetDefaultDBConnection();
							oBoMst.NSDLDataConnection = oNsdlConn;
							oBod = oBoMst.getBusinessDayInfo(); 
							Application["NSDL_BUSINESS_DAY"] = oBod;

							//Get Business Day Info for CDSL.		
							eDPBOS.CDSL.CDSLBusinessDay oBodCdsl;
							oBodCdsl = new eDPBOS.CDSL.CDSLBusinessDay();
							System.Data.SqlClient.SqlConnection oCdslConn = null;	
							eDPBOS.CDSL.CDSLBOMaster oBoMstCdsl = new eDPBOS.CDSL.CDSLBOMaster();
							//eDPBOS.ConnectionManager oConMngr = null;
							
							oConMngr = new eDPBOS.ConnectionManager(Application["CDSL_DB_SERVER"].ToString() 
								,Application["CDSL_DATABASE"].ToString() );

							oCdslConn = oConMngr.GetDefaultDBConnection();
							oBoMstCdsl.DataConnection = oCdslConn ;
							oBodCdsl = oBoMstCdsl.getBusinessDayInfo(); 
							Application["CDSL_BUSINESS_DAY"] = oBodCdsl;

							//End
							Trace.Write("Usee session created session id["+oUserSession.SessionId+"]");
                            Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "Usee session created session id[" + oUserSession.SessionId + "]");
                            Session["USER_SESSION"] = oUserSession;

							// check added for pwd expiry validation
							if(ConFigRes)
							{
								if(SecSettings.Pwd_Exp_Peroid!=-1)
								{
									if(!oUser.IsPwdExpier(sUid,ref Message))
									{
										lblMessage.Text = Message;
										oConnMngr.ReleaseDBConnection();
										Response.Redirect("ChangePassword.aspx?Mode=PasswordExpiry");
										return;
									}

									try
									{
										if(Message.Length > 0)
										{
											this.RegisterClientScriptBlock("","<script>alert('"+Message+"');</script>");
											Session["PasswordExpiration"] = Message; 
										}
										else
										{
											Session["PasswordExpiration"] = "";; 
										}
									}
									catch { }
								}
							}
                            string ENABLE_TWO_FACTOR_AUTH = oUser.getKeyValue("ENABLE_TWO_FACTOR_AUTH");
                            if (ENABLE_TWO_FACTOR_AUTH == "Y")
                            {
                                string sScriptHtml = "";
                                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "Reload header page");
                                sScriptHtml += "<script>window.location.href='OTPAuth.aspx';</script>";
                                Response.Write(sScriptHtml);
                                Response.End();
                            }
                            else
                            {
                                string sScriptHtml = "";                                
                                Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "Reload header page");
                                sScriptHtml += "<script>parent.frames.item('Header').window.location.reload();\n"
                                    + "window.location.href='Home.aspx'; </script>";
                                Response.Write(sScriptHtml);
                                Response.End();
                            }
						}						
					}
					else 
					{// error in fetching user info [invalid user id]
						oConnMngr.ReleaseDBConnection(); 
						lblMessage.Text = oUser.LastError.Message	;
					}					
				}
				else
				{
					Trace.Write("Active session");
                    Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(), this.txtUserId.Text.Trim(), this.Page.ToString(), "Active session");
                    lblMessage.Text = "Active session";
				}
			}
			catch(Exception ex)
			{
				lblMessage.Text = ex.Message;
			}
			return;
		}
		
		// Fill DPID dropdown if selected year changed.
		private void ddlDbYearList_SelectedIndexChanged(object sender, System.EventArgs e)
		{ 			
			ReturnDPID(ddlDbYearList.SelectedItem.ToString().Trim());			
		}

		// On Cancel Click.
		private void cmdCancel_Click(object sender, System.EventArgs e)
		{
			ddlDbYearList.SelectedIndex = 0;
			txtUserId.Text="";
			ReturnDPID(ddlDbYearList.SelectedItem.ToString().Trim());
		}

		public static DataSet getDSForXMLFile(string sXmlFileName)
		{
			DataSet dsXml = new DataSet(); 
			FileInfo objFileInfo = new FileInfo(sXmlFileName);
			if(objFileInfo.Exists)
			{
				dsXml.ReadXml(sXmlFileName);
				return dsXml;
			}				
			else
			{				
				return null;
			}
		}
		private void DisableControls()
		{
			txtUserId.ReadOnly = true;
			txtPwd.ReadOnly = true;
			cmdLogin.Enabled = false;
			cmdCancel.Enabled = false;
		}
		private bool CheckIDMUSer(string sUID)
		{
			eDPBOS.User oUser = new User(sUID);
			oUser.DataConnection = this.oConn;
			if (oUser.CheckIDMUser(sUID))
			{
				return true;
			}
			return false;
		}
		private void EnableControls()
		{
			txtUserId.ReadOnly = false;
			txtPwd.ReadOnly = false;
			cmdLogin.Enabled = true;
			cmdCancel.Enabled = true;
		}
	}
}
