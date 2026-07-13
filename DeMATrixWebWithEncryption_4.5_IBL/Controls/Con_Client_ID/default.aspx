<%@ Page language="c#" %>
<%@ Import Namespace="eDPBOS"%>
<script runat="server" ID="Script1">
private void Page_Load(object sender, System.EventArgs e){
	string ISINno  = "" + Request["ISIN"]; 
	string FiledsRet  = "" + Request["FiledsRet"]; 
	string PageSize  = "" + Request["pageSize"]; 
	string SearchInterface  = "" + Request["SearchInterface"]; 
	string EnableCompany  = "" + Request["EnableCompany"]; 
	Con_Client_ID CheckClient_ID = new Con_Client_ID();
	CheckClient_ID.TextBox1_TextChanged(ISINno,FiledsRet,PageSize,SearchInterface,EnableCompany);
}
</script>
