<%@ Page language="c#" %>
<%@ Import Namespace="eDPBOS"%>
<script runat="server" ID="Script1">

private void Page_Load(object sender, System.EventArgs e){
	string Client_Id  = "" + Request["Client_ID"]; 
	string FiledsRet  = "" + Request["FiledsRet"]; 
	string PageSize  = "" + Request["pageSize"]; 
	string SearchInterface  = "" + Request["SearchInterface"]; 
	string EnableCName  = "" + Request["EnableCName"]; 
	Ctrl_Client_ID CheckClient_ID = new Ctrl_Client_ID();
	CheckClient_ID.TextBox1_TextChanged(Client_Id,FiledsRet,PageSize,SearchInterface,EnableCName);
}
</script>
