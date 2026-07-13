<%@ Page language="c#" CodeBehind="FormCollectionResult.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.Components.FormCollectionResult" %>
<%@ Import Namespace="System.Xml"%>
<%@ Import Namespace="eDPBOS"%>
<%@ Import Namespace="System.Collections.Specialized" %>
<script runat="server" ID="Script1">
private void Page_Load(object sender, System.EventArgs e){ 
Sess S = (Sess)Session["S"]; 
if(S==null){ S = new Sess(); } 
Session["S"] = S; 

NameValueCollection NVCSrvElements = Request.ServerVariables;
string[] array1 = NVCSrvElements.AllKeys;
Response.Write("<script>alert('hello');</scr" + "ipt>");;
/*for (int i = 0; i < array1.Length; i++){
Response.Write(array1[i] + "<br>");
}*/

Response.End();


/*string USER_ID = "" + Request["USER_ID"]; 
string NAME = "" + Request["NAME"]; 
string PWD = "" + Request["PWD"]; 
string ADDRESS1 = "" + Request["ADDRESS1"]; 
string ADDRESS2 = "" + Request["ADDRESS2"]; 
string ADDRESS3 = "" + Request["ADDRESS3"]; 
string CITY = "" + Request["CITY"]; 
string STATE = "" + Request["STATE"]; 
string EMAIL = "" + Request["EMAIL"]; 
string CONTACT_NO = "" + Request["CONTACT_NO"]; 
string LOCATION_ID = "" + Request["LOCATION_ID"];
string CREATED_ON = "" + Request["CREATED_ON"]; 
string LAST_MODIFIED_ON = "" + Request["LAST_MODIFIED_ON"]; 
string BRANCH_CD = "" + Request["BRANCH_CD"]; */


try{ 
} 
catch(Exception E){} 
}
</script>