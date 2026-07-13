using System;
//using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Net;
//using System.Net.Security;
using System.Text;
using System.Xml;
using System.Security.Cryptography.X509Certificates;

namespace eDPBOS.Core.Components
{
    public class TokenizerSOAPServiceCall : System.ComponentModel.Component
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
            if (ConfigurationSettings.AppSettings["Tokenizer-SSL-CERT-PATH"] != null)
            {
                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllWebRequest() TokenizerSOAPServiceCall Loading SSL Certificate Path :- " + ConfigurationSettings.AppSettings["Tokenizer-SSL-CERT-PATH"]);
                X509Certificate Cert = X509Certificate.CreateFromCertFile(ConfigurationSettings.AppSettings["Tokenizer-SSL-CERT-PATH"]);
                Req.ClientCertificates.Add(Cert);
                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllWebRequest() TokenizerSOAPServiceCall SSL Certificate Attached Successfull");
            }
            if (INTERFACE == "")
            {
                Req.Headers.Add(@"SOAPAction:" + NAMESPACE + "" + WEB_METHOD);
            }
            else
            {
                Req.Headers.Add(@"SOAPAction:" + NAMESPACE + "" + INTERFACE + "/" + WEB_METHOD);
            }
            //Content_type  
            Req.ContentType = "text/xml;charset=\"utf-8\"";
            Req.Accept = "text/xml";
            //HTTP method  
            //Req.Proxy = new WebProxy("192.9.200.11",8080);
            Req.Method = "POST";
            if (ConfigurationSettings.AppSettings["Tokenizer-X-IBM-Client-Id"] != null)
            {
                Req.Headers.Add("X-IBM-Client-Id", ConfigurationSettings.AppSettings["Tokenizer-X-IBM-Client-Id"]);
            }
            if (ConfigurationSettings.AppSettings["Tokenizer-X-IBM-Client-Secret"] != null)
            {
                Req.Headers.Add("X-IBM-Client-Secret", ConfigurationSettings.AppSettings["Tokenizer-X-IBM-Client-Secret"]);
            }
            //Req.Headers.Add("X-IBM-Client-Id", "85ba62d7-d1a3-4171-ab70-e8c55e7c52de");
            //Req.Headers.Add("X-IBM-Client-Secret", "U7iL0mA3uH8wC7bX2iP0lT3dY8eE6oI1cM4dH6tO1pQ6mM8yM2");
            //return HttpWebRequest  
            return Req;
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
                //SOAPReqBody.LoadXml(@"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:axis=""http://ws.apache.org/axis2""><soapenv:Header/><soapenv:Body>" + strXMLParam + "</soapenv:Body></soapenv:Envelope>");
                SOAPReqBody.LoadXml(@"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:axis='" + NAMESPACE + "'><soapenv:Header/><soapenv:Body>" + strXMLParam + "</soapenv:Body></soapenv:Envelope>");
                using (Stream stream = request.GetRequestStream())
                {
                    SOAPReqBody.Save(stream);
                }
                if (ConfigurationSettings.AppSettings["Tokenizer-DEBUG"] != null)
                {
                    if (ConfigurationSettings.AppSettings["Tokenizer-DEBUG"] == "true")
                    { //SOAPReqBody.InnerXml
                        eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllWebRequest() TokenizerSOAPServiceCall SOAPReqBody.InnerXml :- " + SOAPReqBody.InnerXml);
                    }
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
                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllWebRequest() TokenizerSOAPServiceCall WebException :- " + webex.StackTrace);
                //ServiceResult = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:axis=""http://ws.apache.org/axis2""><soapenv:Header/><soapenv:Body>" + webex.ToString() + "</soapenv:Body></soapenv:Envelope>";
                ServiceResult = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:axis='" + NAMESPACE + "'><soapenv:Header/><soapenv:Body>" + webex.Message + "</soapenv:Body></soapenv:Envelope>";
                if (webex.Response != null)
                {
                    WebResponse errResp = webex.Response;
                    using (Stream respStream = errResp.GetResponseStream())
                    {
                        StreamReader reader = new StreamReader(respStream);
                        string text = reader.ReadToEnd();
                        eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllWebRequest() TokenizerSOAPServiceCall WebException WebResponse :- " + text);
                    }
                }
            }
            catch (Exception ex)
            {
                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllWebRequest() TokenizerSOAPServiceCall Exception :- " + ex.ToString());
                ServiceResult = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:axis='" + NAMESPACE + "'><soapenv:Header/><soapenv:Body>" + ex.Message + "</soapenv:Body></soapenv:Envelope>";
            }
            return ServiceResult;
        }


        public string CreateXMLFromParameter(string[,] dicParam)
        {
            string strXML = "";
            try
            {
                StringBuilder sbParameters = new StringBuilder();
                sbParameters.Append("<" + WEB_METHOD + " xmlns=\"" + NAMESPACE + "\">");
                //sbParameters.Append(Environment.NewLine);
                //foreach (string param in dicParam.Keys)
                for (int i = 0; i < (dicParam.Length / 2); i++)
                {
                    sbParameters.Append("<" + dicParam[i, 0] + ">");//key => parameter name
                    sbParameters.Append(dicParam[i, 1]);//key value
                    sbParameters.Append("</" + dicParam[i, 0] + ">");
                    //sbParameters.Append(Environment.NewLine);
                }
                sbParameters.Append("</" + WEB_METHOD + ">");
                strXML = Convert.ToString(sbParameters);
            }
            catch (Exception ex)
            {
                //throw;
            }
            return strXML;
        }


        public string GetTokenFromAadhar(string AadharID, string OtherDetails, ref string VaultRefNo, string AadharIdentifier)
        {
            string sMsg = "";
            if (AadharID != "")
            {
                ESBSOAPServiceCall ESB = new ESBSOAPServiceCall();
                ESB.LogPath = this.LogPath;
                ESB.UserID = this.UserID;
                ESB.PageName = this.PageName;
                string UIDTokenResponse = string.Empty;
                sMsg = ESB.ValidateAadharAEPS(AadharID, OtherDetails, ref UIDTokenResponse, AadharIdentifier);
                if (sMsg.ToUpper() == "SUCCESS")
                {
                    VaultRefNo = UIDTokenResponse;
                }
                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function GetTokenFromAadhar() TokenizerSOAPServiceCall UIDTokenResponse :- " + UIDTokenResponse);
                if (UIDTokenResponse == string.Empty)
                {
                    sMsg = ESB.ValidateAadhar(AadharID, OtherDetails, ref UIDTokenResponse, AadharIdentifier);
                    if (UIDTokenResponse == string.Empty)
                    {
                        return sMsg;//response handling pending
                    }
                    else
                    {
                        NAMESPACE = ConfigurationSettings.AppSettings["Tokenizer-NAMESPACE"];
                        BASE_URL = ConfigurationSettings.AppSettings["Tokenizer-SOAPAPI-URL"];
                        WEB_METHOD = "axis:InsertTokenWithCustomDataWithTokenProperty";
                        PARAMETER = new string[,]
                    {
                        { "axis:naeUser", ConfigurationSettings.AppSettings["Tokenizer-naeUser"] },
                        { "axis:naePassword", ConfigurationSettings.AppSettings["Tokenizer-naePassword"] },
                        { "axis:dbUser", ConfigurationSettings.AppSettings["Tokenizer-dbUser"] },
                        { "axis:dbPswd", ConfigurationSettings.AppSettings["Tokenizer-dbPswd"] },
                        { "axis:tableName", ConfigurationSettings.AppSettings["Tokenizer-tableName"] },
                        { "axis:value", AadharID },
                        { "axis:customData", string.Empty },
                        { "axis:format", "1" },
                        { "axis:luhnCheck", "false" },
                        { "axis:tokenProp", "1234567812345678" },//hardcode dummy value - 16 digit value
						{ "axis:customTokenProperty", UIDTokenResponse }
                    };
                        //						#region Commented Old request
                        //						//    WEB_METHOD = "axis:GetTokenWithCustomData";
                        //						//    PARAMETER = new string[,]
                        //						//{
                        //						//    { "axis:naeUser", ConfigurationSettings.AppSettings["Tokenizer-naeUser"] },
                        //						//    { "axis:naePassword", ConfigurationSettings.AppSettings["Tokenizer-naePassword"] },
                        //						//    { "axis:dbUser", ConfigurationSettings.AppSettings["Tokenizer-dbUser"] },
                        //						//    { "axis:dbPswd", ConfigurationSettings.AppSettings["Tokenizer-dbPswd"] },
                        //						//    { "axis:tableName", "AADHAR_VAULT" },
                        //						//    { "axis:value", AadharID },
                        //						//    { "axis:customData", "" }
                        //						//}; 
                        //						#endregion
                        string resp = CAllWebRequest();
                        XmlDocument SOAPResponse = new XmlDocument();
                        SOAPResponse.LoadXml(resp);
                        //Response handling Pending
                        if (SOAPResponse.SelectNodes("/").Item(0).InnerText.IndexOf("Exception") > 0)
                        {
                            VaultRefNo = AadharIdentifier + ":" + SOAPResponse.SelectNodes("/").Item(0).InnerText;
                            eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function GetTokenFromAadhar() Tokenizer" + VaultRefNo);
                            sMsg = "Exception Occured while requesting API";
                            return sMsg;
                        }
                        else if (SOAPResponse.SelectNodes("/").Item(0).InnerText == "")
                        {
                            sMsg = AadharIdentifier + " Aadhar " + AadharID + " not registered with us, request you to do CKYC for the same";
                            return sMsg;
                        }
                        else
                        {
                            VaultRefNo = SOAPResponse.SelectNodes("/").Item(0).InnerText;
                            eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function GetTokenFromAadhar() Tokenizer VaultRefNo:" + VaultRefNo);
                            eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function GetTokenFromAadhar() Tokenizer UIDTokenResponse:" + UIDTokenResponse);
                            VaultRefNo = UIDTokenResponse;
                            sMsg = "Success";
                            return sMsg;
                        }

                        //						#region Comment Old response handling
                        //						//if (SOAPResponse.SelectNodes("/").Item(0).InnerText.IndexOf("Exception") > 0)
                        //						//{
                        //						//    VaultRefNo = AadharIdentifier + ":" + SOAPResponse.SelectNodes("/").Item(0).InnerText;
                        //						//    sMsg = "Exception Occured while requesting API";
                        //						//    return sMsg;
                        //						//}
                        //						//else if (SOAPResponse.SelectNodes("/").Item(0).InnerText == "")
                        //						//{
                        //						//    sMsg = AadharIdentifier + " Aadhar " + AadharID + " not registered with us, request you to do CKYC for the same";
                        //						//    return sMsg;
                        //						//}
                        //						//else
                        //						//{
                        //						//    VaultRefNo = SOAPResponse.SelectNodes("/").Item(0).InnerText;
                        //						//    sMsg = "Success";
                        //						//    return sMsg;
                        //						//} 
                        //						#endregion
                    }
                    eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function GetTokenFromAadhar() TokenizerSOAPServiceCall UIDTokenResponse :- " + UIDTokenResponse);
                }
                else
                {
                    //kajal
                    return sMsg;
                }
            }
            else
            {
                sMsg = AadharIdentifier + " Aadhar should not be blank to fetch Vault Ref. No.";
                return sMsg;
            }
        }

        public string GetAadharFromToken(string VaultRefNo, ref string AadharNo, string AadharIdentifier)
        {
            string sMsg = "";
            if (VaultRefNo != "")
            {
                NAMESPACE = ConfigurationSettings.AppSettings["Tokenizer-NAMESPACE"];
                BASE_URL = ConfigurationSettings.AppSettings["Tokenizer-SOAPAPI-URL"];
                WEB_METHOD = "axis:GetTokensByTokenProperty";   // API Call Step 1
                PARAMETER = new string[,]
                {
                    { "axis:naeUser", ConfigurationSettings.AppSettings["Tokenizer-naeUser"] },
                    { "axis:naePassword", ConfigurationSettings.AppSettings["Tokenizer-naePassword"] },
                    { "axis:dbUser", ConfigurationSettings.AppSettings["Tokenizer-dbUser"] },
                    { "axis:dbPswd", ConfigurationSettings.AppSettings["Tokenizer-dbPswd"] },
                    { "axis:tableName", ConfigurationSettings.AppSettings["Tokenizer-tableName"] },
                    { "axis:tokenProp", "1234567812345678" },
                    { "axis:customTokenProperty", VaultRefNo }
                };
                string resp = CAllWebRequest();
                XmlDocument SOAPResponse = new XmlDocument();
                SOAPResponse.LoadXml(resp);

                if (SOAPResponse.SelectNodes("/").Item(0).InnerText.IndexOf("Exception") > 0)
                {
                    AadharNo = AadharIdentifier + ":" + SOAPResponse.SelectNodes("/").Item(0).InnerText;
                    sMsg = "Exception Occured while requesting Tokenizer API";
                    return sMsg;
                }
                else if (SOAPResponse.SelectNodes("/").Item(0).InnerText == "")
                {
                    sMsg = AadharIdentifier + " Token " + VaultRefNo + " not registered with us, request you to do CKYC for the same";
                    return sMsg;
                }
                else
                {
                    string AadharNoToken = SOAPResponse.SelectNodes("/").Item(0).InnerText;

                    WEB_METHOD = "axis:GetValue";   // API Call Step 2
                    PARAMETER = new string[,]
                    {
                    { "axis:naeUser", ConfigurationSettings.AppSettings["Tokenizer-naeUser"] },
                    { "axis:naePassword", ConfigurationSettings.AppSettings["Tokenizer-naePassword"] },
                    { "axis:dbUser", ConfigurationSettings.AppSettings["Tokenizer-dbUser"] },
                    { "axis:dbPswd", ConfigurationSettings.AppSettings["Tokenizer-dbPswd"] },
                    { "axis:tableName", ConfigurationSettings.AppSettings["Tokenizer-tableName"] },
                    { "axis:token", AadharNoToken },
                    { "axis:format", "0" } // 0 = Plain text , 6 = Masked
					};
                    string respAadhar = CAllWebRequest();
                    XmlDocument SOAPResponseAadhar = new XmlDocument();
                    SOAPResponseAadhar.LoadXml(respAadhar);
                    if (SOAPResponseAadhar.SelectNodes("/").Item(0).InnerText.IndexOf("Exception") > 0)
                    {
                        AadharNo = AadharIdentifier + ":" + SOAPResponseAadhar.SelectNodes("/").Item(0).InnerText;
                        sMsg = "Exception Occured while requesting Tokenizer API";
                        return sMsg;
                    }
                    else if (SOAPResponseAadhar.SelectNodes("/").Item(0).InnerText == "")
                    {
                        sMsg = AadharIdentifier + " Token " + VaultRefNo + " not registered with us, request you to do CKYC for the same";
                        return sMsg;
                    }
                    else
                    {
                        AadharNo = SOAPResponseAadhar.SelectNodes("/").Item(0).InnerText;
                        sMsg = "Success";
                        return sMsg;
                    }
                }
            }
            else
            {
                sMsg = AadharIdentifier + " should not be blank to fetch Aadhar.";
                return sMsg;
            }
        }
    }
}