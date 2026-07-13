using System;
//using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Net;
//using System.Net.Security;
using System.Text;
using System.Xml;


namespace eDPBOS.Core.Components
{
    public class ESBSOAPServiceCall : System.ComponentModel.Component
    {
        private string _BASE_URL;
        private string _NAMESPACE;
        private string _INTERFACE;
        private string _WEB_METHOD;
        private string _PROXY_ADDR;
        private string _PROXY_PORT;
        private string _UserID;
        private string _LogPath;
        private string _PageName;
        //private string[,] _PARAMETER;
        public string BASE_URL { get { return _BASE_URL; } set { _BASE_URL = value; } }
        public string NAMESPACE { get { return _NAMESPACE; } set { _NAMESPACE = value; } }
        public string INTERFACE { get { return _INTERFACE; } set { _INTERFACE = value; } }
        public string WEB_METHOD { get { return _WEB_METHOD; } set { _WEB_METHOD = value; } }
        public string PROXY_ADDR { get { return _PROXY_ADDR; } set { _PROXY_ADDR = value; } }
        public string PROXY_PORT { get { return _PROXY_PORT; } set { _PROXY_PORT = value; } }
        public string[,] PARAMETER = new string[7, 1];
        public string UserID { get { return _UserID; } set { _UserID = value; } }
        public string LogPath { get { return _LogPath; } set { _LogPath = value; } }
        public string PageName { get { return _PageName; } set { _PageName = value; } }

        public HttpWebRequest CreateSOAPWebRequest()
        {
            if (NAMESPACE == "")
            {
                NAMESPACE = "http://tempuri.org/";
            }

            //Making Web Request  
            HttpWebRequest Req = (HttpWebRequest)WebRequest.Create(BASE_URL);
            //SOAPAction  
            Req.Headers.Clear();

            if (INTERFACE == "" || INTERFACE == null)
            {
                Req.Headers.Add(@"SOAPAction:" + NAMESPACE + "/" + WEB_METHOD);
                //Req.Headers.Add(@"SOAPAction:" + NAMESPACE);
            }
            else
            {
                Req.Headers.Add(@"SOAPAction:" + NAMESPACE + "/" + INTERFACE + "/" + WEB_METHOD);
            }
            //Content_type  
            Req.ContentType = "text/xml;charset=\"utf-8\"";
            Req.Accept = "text/xml";
            //HTTP method  
            //Req.Proxy = new WebProxy("192.9.200.11",8080);
            Req.Method = "POST";
            Req.Headers.Add("X-IBM-Client-Id", ConfigurationSettings.AppSettings["ESB-X-IBM-Client-Id"]);
            Req.Headers.Add("X-IBM-Client-Secret", ConfigurationSettings.AppSettings["ESB-X-IBM-Client-Secret"]);
            //Req.Headers.Add("X-IBM-Client-Id", "85ba62d7-d1a3-4171-ab70-e8c55e7c52de");
            //Req.Headers.Add("X-IBM-Client-Secret", "U7iL0mA3uH8wC7bX2iP0lT3dY8eE6oI1cM4dH6tO1pQ6mM8yM2");
            //return HttpWebRequest  
            return Req;
        }

        public string CAllAEPSWebRequest()
        {
            string ServiceResult = "";
            try
            {
                //Calling CreateSOAPWebRequest method  
                HttpWebRequest request = CreateSOAPWebRequest();
                System.Net.ServicePointManager.Expect100Continue = false;
                XmlDocument SOAPReqBody = new XmlDocument();
                //SOAP Body Request  

                string strXMLParam = "";
                strXMLParam = CreateXMLFromParameter(PARAMETER);

                //SOAPReqBody.LoadXml(@"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:ibl=""http://webmuat.indusind.com/Ibl_Demo.ws:demo""><soapenv:Header/><soapenv:Body><ibl:demoAuth>" + strXMLParam + "</ibl:demoAuth></soapenv:Body></soapenv:Envelope>");
                //SOAPReqBody.LoadXml(@"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:ibl='" + NAMESPACE + "'><soapenv:Header/><soapenv:Body><ibl:demoAuth>" + strXMLParam + "</ibl:demoAuth></soapenv:Body></soapenv:Envelope>");

                SOAPReqBody.LoadXml(@"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:ibl='" + NAMESPACE + "'><soapenv:Header/><soapenv:Body><ibl:GetToken>" + strXMLParam + "</ibl:GetToken></soapenv:Body></soapenv:Envelope>");
				if (ConfigurationSettings.AppSettings["ESB-DEBUG"] != null)
				{
					if (ConfigurationSettings.AppSettings["ESB-DEBUG"] == "true")
					{ //SOAPReqBody.InnerXml
						eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllAEPSWebRequest() ESBSOAPServiceCall SOAPReqBody.InnerXml :- " + SOAPReqBody.InnerXml);
					}
				}
                using (Stream stream = request.GetRequestStream())
                {
                    //request.ContentLength = 405;//SOAPReqBody.InnerXml.Length;
                    SOAPReqBody.Save(stream);
                }
                //Geting response from request  
                using (WebResponse Serviceres = request.GetResponse())
                {
                    using (StreamReader rd = new StreamReader(Serviceres.GetResponseStream()))
                    {
                        //reading stream  
                        ServiceResult = rd.ReadToEnd();
                        ServiceResult = ServiceResult.Replace("&gt;", ">");
                        ServiceResult = ServiceResult.Replace("&lt;", "<");
                    }
                }
            }
            catch (WebException webex)
            {
                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllAEPSWebRequest() ESBSOAPServiceCall webException :- " + webex.ToString());
                ServiceResult = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:ibl='" + NAMESPACE + "'><soapenv:Header/><soapenv:Body><UIDToken>EX</UIDToken><Status>EXCEPTION</Status><Message>" + webex.Message + "</Message></soapenv:Body></soapenv:Envelope>";
                if (webex.Response != null)
                {
                    WebResponse errResp = webex.Response;
                    using (Stream respStream = errResp.GetResponseStream())
                    {
                        StreamReader reader = new StreamReader(respStream);
                        string text = reader.ReadToEnd();
                    }
                }
            }
            catch (Exception ex)
            {
                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllAEPSWebRequest() ESBSOAPServiceCall Exception :- " + ex.ToString());
                ServiceResult = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:ibl='" + NAMESPACE + "'><soapenv:Header/><soapenv:Body><UIDToken>EX</UIDToken><Status>EXCEPTION</Status><Message>" + ex.Message + "</Message></soapenv:Body></soapenv:Envelope>";
            }
            return ServiceResult;
        }

        public string CAllWebRequest()
        {
            string ServiceResult = "";
            try
            {
                //Calling CreateSOAPWebRequest method  
                HttpWebRequest request = CreateSOAPWebRequest();
                System.Net.ServicePointManager.Expect100Continue = false;
                XmlDocument SOAPReqBody = new XmlDocument();
                //SOAP Body Request  

                string strXMLParam = "";
                strXMLParam = CreateXMLFromParameter(PARAMETER);

                //SOAPReqBody.LoadXml(@"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:ibl=""http://webmuat.indusind.com/Ibl_Demo.ws:demo""><soapenv:Header/><soapenv:Body><ibl:demoAuth>" + strXMLParam + "</ibl:demoAuth></soapenv:Body></soapenv:Envelope>");
                SOAPReqBody.LoadXml(@"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:ibl='" + NAMESPACE + "'><soapenv:Header/><soapenv:Body><ibl:demoAuth>" + strXMLParam + "</ibl:demoAuth></soapenv:Body></soapenv:Envelope>");
				if (ConfigurationSettings.AppSettings["ESB-DEBUG"] != null)
				{
					if (ConfigurationSettings.AppSettings["ESB-DEBUG"] == "true")
					{ //SOAPReqBody.InnerXml
						eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllWebRequest() ESBSOAPServiceCall SOAPReqBody.InnerXml :- " + SOAPReqBody.InnerXml);
					}
				}
				using (Stream stream = request.GetRequestStream())
                {
                    //request.ContentLength = 405;//SOAPReqBody.InnerXml.Length;
                    SOAPReqBody.Save(stream);
                }				
                //Geting response from request  
                using (WebResponse Serviceres = request.GetResponse())
                {
                    using (StreamReader rd = new StreamReader(Serviceres.GetResponseStream()))
                    {
                        //reading stream  
                        ServiceResult = rd.ReadToEnd();
                        ServiceResult = ServiceResult.Replace("&gt;", ">");
                        ServiceResult = ServiceResult.Replace("&lt;", "<");
                    }
                }
            }
            catch (WebException webex)
            {
                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllWebRequest() ESBSOAPServiceCall webException :- " + webex.ToString());
                ServiceResult = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:ibl='" + NAMESPACE + "'><soapenv:Header/><soapenv:Body><demoResp><respnseCode>EX</respnseCode><status>EXCEPTION</status><description>" + webex.Message + "</description></demoResp></soapenv:Body></soapenv:Envelope>";
                if (webex.Response != null)
                {
                    WebResponse errResp = webex.Response;
                    using (Stream respStream = errResp.GetResponseStream())
                    {
                        StreamReader reader = new StreamReader(respStream);
                        string text = reader.ReadToEnd();
                    }
                }
            }
            catch (Exception ex)
            {
                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllWebRequest() ESBSOAPServiceCall Exception :- " + ex.ToString());
                ServiceResult = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:ibl='" + NAMESPACE + "'><soapenv:Header/><soapenv:Body><demoResp><respnseCode>EX</respnseCode><status>EXCEPTION</status><description>" + ex.Message + "</description></demoResp></soapenv:Body></soapenv:Envelope>";
            }
            return ServiceResult;
        }


        public string CreateXMLFromParameter(string[,] dicParam)
        {
            string strXML = "";
            try
            {
                StringBuilder sbParameters = new StringBuilder();
                //sbParameters.Append("<" + WEB_METHOD + " xmlns=\"" + NAMESPACE + "\">");
                if (WEB_METHOD != "")
                    sbParameters.Append("<" + WEB_METHOD + ">");
                //sbParameters.Append(Environment.NewLine);
                //foreach (string param in dicParam.Keys)
                for (int i = 0; i < (dicParam.Length/2); i++)
                {
                    sbParameters.Append("<" + dicParam[i, 0] + ">");//key => parameter name
                    sbParameters.Append(dicParam[i, 1]);//key value
                    sbParameters.Append("</" + dicParam[i, 0] + ">");
                    //sbParameters.Append(Environment.NewLine);
                }
                if (WEB_METHOD != "")
                    sbParameters.Append("</" + WEB_METHOD + ">");
                strXML = Convert.ToString(sbParameters.ToString());
            }
            catch (Exception ex)
            {
                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CreateXMLFromParameter() ESBSOAPServiceCall Exception :- " + ex.ToString());
				//throw;
            }
            return strXML;
        }
		public string ValidateAadharAEPS(string AadharID, string OtherDetails, ref string UIDTokenResponse, string AadharIdentifier)
		{
			string sMsg = "";
			if (AadharID != "")
			{
				//-- AEPS
			//{
				NAMESPACE = ConfigurationSettings.AppSettings["AEPS-NAMESPACE"];
				BASE_URL = ConfigurationSettings.AppSettings["AEPS-SOAPAPI-URL"];
				WEB_METHOD = "";
				PARAMETER = new string[,]
					{
					{ "AadharNumber", AadharID },
					{ "SourceSys", "SOURCE" }
					};
				string AEPSresp = CAllAEPSWebRequest();
				XmlDocument AEPSSOAPResponse = new XmlDocument();
				AEPSSOAPResponse.LoadXml(AEPSresp);
				eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadharAEPS() ESBSOAPServiceCall AEPSSOAPResponse.InnerXml :- " + AEPSSOAPResponse.InnerXml);

				if (AEPSSOAPResponse != null && AEPSSOAPResponse.SelectSingleNode("//Status") != null)
				{

					if (AEPSSOAPResponse.SelectSingleNode("//Status").InnerText == "SUCCESS")
					{
						eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadharAEPS() ESBSOAPServiceCall: AEPSSOAPResponse: Success : /UIDToken :- " + AEPSSOAPResponse.SelectSingleNode("//UIDToken").InnerText);
						UIDTokenResponse = AEPSSOAPResponse.SelectSingleNode("//UIDToken").InnerText;
						sMsg = AEPSSOAPResponse.SelectSingleNode("//Message").InnerText;
						return sMsg;
					}
					else
					{
						if (AEPSSOAPResponse.SelectSingleNode("//UIDToken").InnerText != "EX" && AEPSSOAPResponse.SelectSingleNode("//Status").InnerText == "FAILURE")
						{
							eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadharAEPS() ESBSOAPServiceCall:AEPSSOAPResponse /UIDToken:- " + AEPSSOAPResponse.SelectSingleNode("//UIDToken").InnerText);
							sMsg = AadharIdentifier + " Aadhar " + AadharID + " is Invalid. Response status : " + AEPSSOAPResponse.SelectSingleNode("//Message").InnerText;
							return sMsg;
						}
						else if (AEPSSOAPResponse.SelectSingleNode("//UIDToken").InnerText == "EX")
						{
							//sMsg = SOAPResponse.SelectSingleNode("//demoResp/description").ChildNodes.Item(2).InnerText;
							eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadharAEPS() ESBSOAPServiceCall :AEPSSOAPResponse: Exception :" + AEPSSOAPResponse.SelectSingleNode("//Message").InnerText);
							sMsg = "Exception Occured while requesting API";
							return sMsg;
						}
						else{
							return sMsg;
						}
					}
				}
				else
				{
					eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadharAEPS() ESBSOAPServiceCall AEPSSOAPResponse :- <Status> is not present in the response XML");
					sMsg = "Invalid API Response";
					return sMsg;
				}
			//}
			}
			else
			{
				sMsg = AadharIdentifier + " Aadhar should not be blank.";
				return sMsg;
			}
		}
        public string ValidateAadhar(string AadharID, string OtherDetails, ref string UIDTokenResponse, string AadharIdentifier)
        {
            string sMsg = "";
            if (AadharID != "")
            {
                NAMESPACE = ConfigurationSettings.AppSettings["ESB-NAMESPACE"];
                BASE_URL = ConfigurationSettings.AppSettings["ESB-SOAPAPI-URL"];
                WEB_METHOD = "demoReq";
                PARAMETER = new string[,]
                {
                    { "AadharNum", AadharID },
                    { "DOB", OtherDetails.IndexOf("DOB")>=0?OtherDetails.Split(':')[1].Trim():string.Empty },
                    { "Name", OtherDetails.IndexOf("NAME")>=0?OtherDetails.Split(':')[1].Trim():string.Empty },
                    { "pc", OtherDetails.IndexOf("PINCODE")>=0?OtherDetails.Split(':')[1].Trim():string.Empty },
                    { "MobileNumber", OtherDetails.IndexOf("MOBILE")>=0?OtherDetails.Split(':')[1].Trim():string.Empty },
                    { "Gender", OtherDetails.IndexOf("GENDER")>=0?OtherDetails.Split(':')[1].Trim():string.Empty }
                };
                string resp = CAllWebRequest();
                XmlDocument SOAPResponse = new XmlDocument();
                SOAPResponse.LoadXml(resp);
                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadhar() ESBSOAPServiceCall SOAPResponse.InnerXml :- " + SOAPResponse.InnerXml);
                if (SOAPResponse.SelectSingleNode("//demoResp") != null)
                {
                    eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadhar() ESBSOAPServiceCall SOAPResponse.SelectSingleNode(demoResp) :- " + SOAPResponse.SelectSingleNode("//demoResp").InnerXml);
                    //if (SOAPResponse.SelectSingleNode("//demoResp").ChildNodes.Item(0).InnerText == "00" && SOAPResponse.SelectSingleNode("//demoResp").ChildNodes.Item(1).InnerText == "SUCCESS")
                    if (SOAPResponse.SelectSingleNode("//demoResp/respnseCode") != null && SOAPResponse.SelectSingleNode("//demoResp/status") != null)
                    {
                        if (SOAPResponse.SelectSingleNode("//demoResp/respnseCode").InnerText == "00" && SOAPResponse.SelectSingleNode("//demoResp/status").InnerText == "SUCCESS")
                        {
                            //UidToken
                            eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadhar() ESBSOAPServiceCall Success : //demoResp/UidToken :- " + SOAPResponse.SelectSingleNode("//demoResp/UidToken").InnerText);
                            UIDTokenResponse = SOAPResponse.SelectSingleNode("//demoResp/UidToken").InnerText;
                            sMsg = SOAPResponse.SelectSingleNode("//demoResp/status").InnerText;
                            return sMsg;
                        }
                        else
                        {
                            if (SOAPResponse.SelectSingleNode("//demoResp/respnseCode").InnerText != "EX" && SOAPResponse.SelectSingleNode("//demoResp/status").InnerText == "FAILURE")
                            {
                                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadhar() ESBSOAPServiceCall //demoResp/respnseCode:- " + SOAPResponse.SelectSingleNode("//demoResp/respnseCode").InnerText);
								eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadhar() ESBSOAPServiceCall //demoResp/respnseCode:- " + SOAPResponse.SelectSingleNode("//demoResp/description").InnerText);
                              /*  sMsg = AadharIdentifier + " Aadhar " + AadharID + " is Invalid. Response status : " + SOAPResponse.SelectSingleNode("//demoResp/status").InnerText; */
								/*sMsg = AadharIdentifier + " Aadhar " + AadharID + " is Invalid.Response Code ("+ SOAPResponse.SelectSingleNode("//demoResp/respnseCode").InnerText + "), Response status : " + SOAPResponse.SelectSingleNode("//demoResp/status").InnerText;*/
								sMsg = AadharIdentifier + " Aadhar " + AadharID + " is Invalid.Response Code ("+ SOAPResponse.SelectSingleNode("//demoResp/respnseCode").InnerText + "), Description :" + SOAPResponse.SelectSingleNode("//demoResp/description").InnerText + " , Response status : " + SOAPResponse.SelectSingleNode("//demoResp/status").InnerText;
                                return sMsg;
                            }
                            else if (SOAPResponse.SelectSingleNode("//demoResp/respnseCode").InnerText == "EX")
                            {
                                //sMsg = SOAPResponse.SelectSingleNode("//demoResp/description").ChildNodes.Item(2).InnerText;
                                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadhar() ESBSOAPServiceCall Exception :" + SOAPResponse.SelectSingleNode("//demoResp/description").InnerText);
                                sMsg = "Exception Occured while requesting API";
                                return sMsg;
                            }                            
                            else
                            {
                                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadhar() ESBSOAPServiceCall status : //demoResp/status :- " + SOAPResponse.SelectSingleNode("//demoResp/status").InnerText);
                                sMsg = AadharIdentifier + " Aadhar " + AadharID + " is Invalid. Response status : " + SOAPResponse.SelectSingleNode("//demoResp/status").InnerText;
                                return sMsg;
                            }
                        }
                    }
                    else
                    {
                        eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadhar() ESBSOAPServiceCall SOAPResponse.SelectSingleNode(demoResp) :- " + SOAPResponse.SelectSingleNode("//demoResp").InnerXml);
                        sMsg = "Response received but it does not contain <respnseCode> and <status> values";
                        return sMsg;
                    }
                    //---
                    //if (SOAPResponse.SelectSingleNode("//demoResp/respnseCode").ChildNodes.Item(0).InnerText == "00" && SOAPResponse.SelectSingleNode("//demoResp").ChildNodes.Item(1).InnerText == "SUCCESS")
                    //{
                    //    eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadhar() ESBSOAPServiceCall Success Nodes Count :- " + SOAPResponse.SelectNodes("/").Count);
                    //    UIDTokenResponse = SOAPResponse.SelectNodes("/").Item(3).InnerText;
                    //    sMsg = SOAPResponse.SelectNodes("/").Item(1).InnerText;
                    //    return sMsg;
                    //}
                    //else if (SOAPResponse.SelectSingleNode("//demoResp").ChildNodes.Item(0).InnerText != "EX" && SOAPResponse.SelectSingleNode("//demoResp").ChildNodes.Item(1).InnerText == "FAILURE")
                    //{
                    //    sMsg = AadharIdentifier + " Aadhar " + AadharID + " is Invalid.";
                    //    eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadhar() ESBSOAPServiceCall Response Code:- " + SOAPResponse.SelectSingleNode("//demoResp").ChildNodes.Item(0).InnerText);
                    //    return sMsg;
                    //}
                    //else
                    //{
                    //    if (SOAPResponse.SelectSingleNode("//demoResp").ChildNodes.Item(0).InnerText == "EX")
                    //    {
                    //        eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadhar() ESBSOAPServiceCall Exception Nodes Count :- " + SOAPResponse.SelectSingleNode("//demoResp").ChildNodes.Count);
                    //        sMsg = SOAPResponse.SelectSingleNode("//demoResp").ChildNodes.Item(2).InnerText;
                    //        eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadhar() ESBSOAPServiceCall" + sMsg);
                    //    }
                    //    sMsg = "Exception Occured while requesting API";
                    //    return sMsg;
                    //}
                }
                else
                {
                    eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function ValidateAadhar() ESBSOAPServiceCall SOAPResponse :- <demoResp> is not present in the response XML");
                    sMsg = "Invalid ESB API Response";
                    return sMsg;
                }
            }
            else
            {
                sMsg = AadharIdentifier + " Aadhar should not be blank.";
                return sMsg;
            }
        }
    }
}