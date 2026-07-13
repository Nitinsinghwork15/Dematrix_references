<%@ Page language="c#" %>
<%@ Import Namespace="System.Xml"%>
<%@ Import Namespace="eDPBOS"%>
<script runat="server" ID="Script1">
private void Page_Load(object sender, System.EventArgs e){
	Sess S = (Sess)Session["S"];
	if(S==null){
		S = new Sess();		
	}
	Session["S"] = S;
	LogOff logoff = new LogOff();
	logoff.PutSessInfo(S);
	Response.Redirect("../logon/default.aspx");
}
</script>
</html>
