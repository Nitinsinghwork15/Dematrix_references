<%@ Page language="c#" %>
<%@ Import Namespace="eDPBOS"%>
<script runat="server" ID="Script1">
private void Page_Load(object sender, System.EventArgs e){
	string ISINno  = "" + Request["ISIN"]; 
	string FiledsRet  = "" + Request["FiledsRet"]; 
	string PageSize  = "" + Request["pageSize"]; 
	string SearchInterface  = "" + Request["SearchInterface"]; 
	string EnableCompany  = "" + Request["EnableCompany"]; 
	Ctrl_ISIN CheckISIN = new Ctrl_ISIN();
	CheckISIN.TextBox1_TextChanged(ISINno,FiledsRet,PageSize,SearchInterface,EnableCompany);
}
</script>
