using System;
using System.Configuration;
using System.IO;
using System.Net;
using System.Text;
using System.Web;
using System.Xml;

namespace eDPBOS.Core.Components
{
    public class GenericSOAPServiceCall : System.ComponentModel.Component
    {
        private string _BASE_URL;
        private string _NAMESPACE;
        private string _INTERFACE;
        private string _WEB_METHOD;
        private string _SOAP_REQXML_BODY_FORMAT;
        private string _SOAP_EXCEPTIONXML_BODY_FORMAT;
        private bool _USE_PROXY;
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
        public string SOAP_REQXML_BODY_FORMAT { get { return _SOAP_REQXML_BODY_FORMAT; } set { _SOAP_REQXML_BODY_FORMAT = value; } }
        public string SOAP_EXCEPTIONXML_BODY_FORMAT { get { return _SOAP_EXCEPTIONXML_BODY_FORMAT; } set { _SOAP_EXCEPTIONXML_BODY_FORMAT = value; } }
        public bool USE_PROXY { get { return _USE_PROXY; } set { _USE_PROXY = value; } }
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
            if (USE_PROXY)
            {
                Req.Proxy = new WebProxy(PROXY_ADDR,Convert.ToInt32(PROXY_PORT));
            }
            Req.Method = "POST";
			if (ConfigurationSettings.AppSettings["SecurityProtocol"] != null )
			{
				if ( ConfigurationSettings.AppSettings["SecurityProtocol"] == "TLS")
				{
					ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls;
				}
				else if ( ConfigurationSettings.AppSettings["SecurityProtocol"] == "SSL3")
				{
					ServicePointManager.SecurityProtocol = SecurityProtocolType.Ssl3;
				}
			}
			/*----Start Below Code for IBL UAT Specific----*/
			if (ConfigurationSettings.AppSettings["Tokenizer-X-IBM-Client-Id"] != null)
			{
				Req.Headers.Add("X-IBM-Client-Id", ConfigurationSettings.AppSettings["Tokenizer-X-IBM-Client-Id"]);
			}
			if (ConfigurationSettings.AppSettings["Tokenizer-X-IBM-Client-Secret"] != null)
			{
				Req.Headers.Add("X-IBM-Client-Secret", ConfigurationSettings.AppSettings["Tokenizer-X-IBM-Client-Secret"]);
			}
			/*-----END Code for IBL UAT Specific----*/
            //return HttpWebRequest  
            return Req;
        }
        public string CallWebRequest()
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
                SOAP_REQXML_BODY_FORMAT = SOAP_REQXML_BODY_FORMAT.Replace("#NAMESPACE#", NAMESPACE).Replace("#STRXMLPARAM#", strXMLParam);
                //SOAPReqBody.LoadXml(@"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:ibl='" + NAMESPACE + "'><soapenv:Header/><soapenv:Body><ibl:demoAuth>" + strXMLParam + "</ibl:demoAuth></soapenv:Body></soapenv:Envelope>");
                SOAPReqBody.LoadXml(SOAP_REQXML_BODY_FORMAT);
                if (ConfigurationSettings.AppSettings["SOAP-DEBUG"] != null)
                {
                    if (ConfigurationSettings.AppSettings["SOAP-DEBUG"] == "true")
                    { //SOAPReqBody.InnerXml
                        eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllWebRequest() GenericSOAPServiceCall SOAPReqBody.InnerXml :- " + SOAPReqBody.InnerXml);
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
                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllWebRequest() GenericSOAPServiceCall webException :- " + webex.ToString());
                SOAP_EXCEPTIONXML_BODY_FORMAT = SOAP_EXCEPTIONXML_BODY_FORMAT.Replace("#NAMESPACE#", NAMESPACE).Replace("#EXCEPTION#", webex.Message);
                //ServiceResult = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:ibl='" + NAMESPACE + "'><soapenv:Header/><soapenv:Body><demoResp><respnseCode>EX</respnseCode><status>EXCEPTION</status><description>" + webex.Message + "</description></demoResp></soapenv:Body></soapenv:Envelope>";
                ServiceResult = SOAP_EXCEPTIONXML_BODY_FORMAT;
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
                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CAllWebRequest() GenericSOAPServiceCall Exception :- " + ex.ToString());
                SOAP_EXCEPTIONXML_BODY_FORMAT = SOAP_EXCEPTIONXML_BODY_FORMAT.Replace("#NAMESPACE#", NAMESPACE).Replace("#EXCEPTION#", ex.Message);
                //ServiceResult = @"<?xml version=""1.0"" encoding=""utf-8""?><soapenv:Envelope xmlns:soapenv=""http://schemas.xmlsoap.org/soap/envelope/"" xmlns:ibl='" + NAMESPACE + "'><soapenv:Header/><soapenv:Body><demoResp><respnseCode>EX</respnseCode><status>EXCEPTION</status><description>" + ex.Message + "</description></demoResp></soapenv:Body></soapenv:Envelope>";
                ServiceResult = SOAP_EXCEPTIONXML_BODY_FORMAT;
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
                for (int i = 0; i < (dicParam.Length / 2); i++)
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
                eDPBOS.Util.WriteTrace(LogPath, UserID, PageName, "Function CreateXMLFromParameter() GenericSOAPServiceCall Exception :- " + ex.ToString());
                //throw;
            }
            return strXML;
        }

    }
}