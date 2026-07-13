using System;
using System.Web;
using System.Xml;

namespace eDPBOS.Core.Components
{
	public class OTPAuthManager
	{
		public OTPAuthManager(eDPBOS.ConnectionManager ConMgr, eDPBOS.User User, string LogPath)
		{
			oConnMngr = ConMgr;
			oUser = User;
			this.UserID = User.UserID;
			this.LogPath = LogPath;
			this.PageName = "OTPAuthManager";
		}
		private eDPBOS.ConnectionManager _oConnMngr;
		private eDPBOS.ConnectionManager oConnMngr { get{return _oConnMngr;} set{_oConnMngr=value;} }
		private eDPBOS.User _oUser;
		public eDPBOS.User oUser { get{return _oUser;} set{_oUser=value;} }
		public string[,] PARAMETER { get { return pARAMETER; } set { pARAMETER = value; } }

		private string[,] pARAMETER = new string[3, 1];
		private string _UserID;
		private string UserID { get{return _UserID;} set{_UserID=value;} }
		private string _LogPath;
		private string LogPath { get{return _LogPath;} set{_LogPath=value;} }
		private string _PageName;
		private string PageName { get{return _PageName;} set{_PageName=value;} }

		public string GetURL()
		{
			return oUser.getKeyValue("TWO_FACTOR_AUTH_API_URL");
		}

		public string GetOTP(string MobileNo, ref string ReferenceId, ref string OTP)
		{
			GenericSOAPServiceCall soapcall = new GenericSOAPServiceCall();
			string RetResponse = "";
			try
			{
				PARAMETER = new string[,]
				{
					{"ser:mobileNum",MobileNo },
					{"ser:channelId",oUser.getKeyValue("TWO_FACTOR_AUTH_CHANNELID") }
				};
				soapcall.PARAMETER = this.PARAMETER;
				soapcall.BASE_URL = this.GetURL();
				soapcall.NAMESPACE = oUser.getKeyValue("TWO_FACTOR_AUTH_XML_NAMESPACE");
				soapcall.INTERFACE = "";

				soapcall.WEB_METHOD = "ser:generateOtpRequest";
				soapcall.SOAP_REQXML_BODY_FORMAT = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:ser=""http://service.otp.indus.http""><soapenv:Header/><soapenv:Body>#STRXMLParam#</soapenv:Body></soapenv:Envelope>";
				soapcall.SOAP_EXCEPTIONXML_BODY_FORMAT = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/""><soapenv:Body><generateOtpRequestException>#EXCEPTION#</generateOtpRequestException></soapenv:Body></soapenv:Envelope>";
				soapcall.USE_PROXY = (oUser.getKeyValue("TWO_FACTOR_AUTH_USE_PROXY") == "Y" ? true : false);
				soapcall.PROXY_ADDR = oUser.getKeyValue("TWO_FACTOR_AUTH_PROXY_ADDR");
				soapcall.PROXY_PORT = oUser.getKeyValue("TWO_FACTOR_AUTH_PROXY_PORT");

				soapcall.UserID = this.UserID;
				soapcall.LogPath = this.LogPath;
				soapcall.PageName = this.PageName;
				string response = soapcall.CallWebRequest();
				//Sample hardcode response from FSD  xmlns=""http://service.otp.indus.http""
				//response = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" xmlns:xsd=""http://www.w3.org/2001/XMLSchema"" xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/""><soapenv:Body><generateOtpRequestResponse xmlns=""http://service.otp.indus.http""><generateOtpRequestReturn><![CDATA[<OtpResponseInfo><ReferenceId>8185830</ReferenceId><OTPNumber>257778</OTPNumber><MobileNumber>XXXXXX4228</MobileNumber><Status>S</Status></OtpResponseInfo>]]></generateOtpRequestReturn></generateOtpRequestResponse></soapenv:Body></soapenv:Envelope>";
				//response = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/""><soapenv:Body><generateOtpRequestException>Hard code exception for testing</generateOtpRequestException></soapenv:Body></soapenv:Envelope>";
				response = response.Replace("&gt;", ">").Replace("&lt;", "<").Replace("<![CDATA[", "").Replace("]]>", "").Replace(@" xmlns=""http://service.otp.indus.http""", "");
				XmlDocument DOC = new XmlDocument();
				DOC.LoadXml(response);
				/*
				XmlNamespaceManager xn = new XmlNamespaceManager(DOC.NameTable);
				xn.AddNamespace("Resp", "http://service.otp.indus.http");
				if (DOC.SelectSingleNode("//Resp:generateOtpRequestReturn", xn) != null)
				{
					string chResp = DOC.SelectSingleNode("//Resp:generateOtpRequestReturn", xn).InnerText;
					DOC = new XmlDocument();
					DOC.LoadXml(chResp);
				*/
				if (DOC.SelectSingleNode("//generateOtpRequestReturn") != null)
				{
					if (DOC.SelectSingleNode("//OtpResponseInfo/Status") != null)
					{
						OTP = DOC.SelectSingleNode("//OtpResponseInfo/OTPNumber").InnerText.ToString();
						ReferenceId = DOC.SelectSingleNode("//OtpResponseInfo/ReferenceId").InnerText.ToString();
						RetResponse = DOC.SelectSingleNode("//OtpResponseInfo/Status").InnerText.ToString();
					}
					else
					{
						RetResponse = DOC.SelectSingleNode("//OtpResponseInfo/Status").InnerText.ToString();
					}
				}
				else if (DOC.SelectSingleNode("//generateOtpRequestException") != null)
				{
					RetResponse = "Exception Occured: " + DOC.SelectSingleNode("//generateOtpRequestException").InnerText;
				}
				else
				{
					RetResponse = "No Response";
				}
				Util.WriteTrace(this.LogPath, this.UserID.Trim(), this.PageName.ToString(), "GetOTP RetResponse: " + RetResponse);
			}
			catch (Exception ex)
			{
				Util.WriteTrace(this.LogPath, this.UserID.Trim(), this.PageName.ToString(), "GetOTP Exception: " + ex.StackTrace);
				Util.WriteTrace(this.LogPath, this.UserID.Trim(), this.PageName.ToString(), "GetOTP Exception: " + ex.ToString());
				RetResponse = "Exception Occured: " + ex.Message;
			}
			return RetResponse;
		}

		public string ValidateOTP(string ReferenceId, string OTPNumber, string MobileNo)
		{
			GenericSOAPServiceCall soapcall = new GenericSOAPServiceCall();

			string RetResponse = "";
			try
			{
				PARAMETER = new string[,]
				{
					{"ser:mobileNo",MobileNo },
					{"ser:referenceId",ReferenceId },
					{"ser:otp",OTPNumber }
				};
				soapcall.PARAMETER = this.PARAMETER;
				soapcall.BASE_URL = this.GetURL();
				soapcall.NAMESPACE = oUser.getKeyValue("TWO_FACTOR_AUTH_XML_NAMESPACE");
				soapcall.INTERFACE = "";

				soapcall.WEB_METHOD = "ser:validateOtpRequest";
				soapcall.SOAP_REQXML_BODY_FORMAT = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:ser=""http://service.otp.indus.http""><soapenv:Header/><soapenv:Body>#STRXMLParam#</soapenv:Body></soapenv:Envelope>";
				soapcall.SOAP_EXCEPTIONXML_BODY_FORMAT = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/""><soapenv:Body><soapenv:Body><validateOtpRequestException>#EXCEPTION#</validateOtpRequestException></soapenv:Body></soapenv:Envelope>";
				soapcall.USE_PROXY = (oUser.getKeyValue("TWO_FACTOR_AUTH_USE_PROXY") == "Y" ? true : false);
				soapcall.PROXY_ADDR = oUser.getKeyValue("TWO_FACTOR_AUTH_PROXY_ADDR");
				soapcall.PROXY_PORT = oUser.getKeyValue("TWO_FACTOR_AUTH_PROXY_PORT");

				soapcall.UserID = this.UserID;
				soapcall.LogPath = this.LogPath;
				soapcall.PageName = this.PageName;
				string response = soapcall.CallWebRequest();
				//Sample hardcode response from FSD
//				response = @"<soapenv:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" xmlns:xsd=""http://www.w3.org/2001/XMLSchema"" xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"">
//                            <soapenv:Body>
//                            <validateOtpRequestResponse xmlns=""http://service.otp.indus.http"">
//                            <validateOtpRequestReturn>
//                            &lt;validateOtpResp>
//                            &lt;Status>Success&lt;/Status>
//                            &lt;/validateOtpResp></validateOtpRequestReturn>
//                            </validateOtpRequestResponse>
//                            </soapenv:Body>
//                            </soapenv:Envelope>";
//				response = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/""><soapenv:Body><validateOtpRequestException>Hard code exception for testing</validateOtpRequestException></soapenv:Body></soapenv:Envelope>";
				response = response.Replace("&gt;", ">").Replace("&lt;", "<").Replace("<![CDATA[", "").Replace("]]>", "").Replace(@" xmlns=""http://service.otp.indus.http""", "");
				XmlDocument DOC = new XmlDocument();
				DOC.LoadXml(response);
				/*
				XmlNamespaceManager xn = new XmlNamespaceManager(DOC.NameTable);
				xn.AddNamespace("Resp", "http://service.otp.indus.http");
				if (DOC.SelectSingleNode("//Resp:validateOtpRequestReturn", xn) != null)
				{
					string chResp = DOC.SelectSingleNode("//Resp:validateOtpRequestReturn", xn).InnerXml;
					DOC = new XmlDocument();
					DOC.LoadXml(chResp);
					if (DOC.SelectSingleNode("//Resp:Status", xn) != null)
					{
						RetResponse = DOC.SelectSingleNode("//Resp:Status", xn).InnerText.ToString();
					}
					else
					{
						RetResponse = "Blank Response";
					}
				}
				*/
				if (DOC.SelectSingleNode("//validateOtpRequestReturn") != null)
				{
					if (DOC.SelectSingleNode("//Status") != null)
					{
						RetResponse = DOC.SelectSingleNode("//Status").InnerText.ToString();
					}
					else
					{
						RetResponse = "Blank Response";
					}
				}
				else if (DOC.SelectSingleNode("//validateOtpRequestException") != null)
				{
					RetResponse = "Exception Occured: " + DOC.SelectSingleNode("//validateOtpRequestException").InnerText;
				}
				else
				{
					RetResponse = "No Response";
				}
				Util.WriteTrace(this.LogPath, this.UserID.Trim(), this.PageName.ToString(), "ValidateOTP RetResponse: " + RetResponse);
			}
			catch (Exception ex)
			{
				Util.WriteTrace(this.LogPath, this.UserID.Trim(), this.PageName.ToString(), "ValidateOTP Exception: " + ex.StackTrace);
				Util.WriteTrace(this.LogPath, this.UserID.Trim(), this.PageName.ToString(), "ValidateOTP Exception: " + ex.ToString());
				RetResponse = "Exception Occured: " + ex.Message;
			}
			return RetResponse;
		}
	}
}