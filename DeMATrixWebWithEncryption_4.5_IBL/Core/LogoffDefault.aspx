<%@ Page language="c#" %>
<%@ Import Namespace="System.Xml"%>
<%@ Import Namespace="eDPBOS"%>
<script runat="server" ID="Script1">
private void Page_Load(object sender, System.EventArgs e){
	Sess S = (Sess)Session["S"];
	if(S==null){
		Response.Redirect("../core/LogonDefault.aspx");
	}
	Session["S"] = S;
	UserManager CurrUser = new UserManager();
	Session["S"] = CurrUser.LogOff(S);
	Response.Redirect("../core/LogonDefault.aspx");
}
</script>
</html>
