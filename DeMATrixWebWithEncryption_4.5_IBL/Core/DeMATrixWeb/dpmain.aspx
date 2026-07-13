<%@ Page language="c#" %>
<%@ Import Namespace="System.Xml"%>
<%@ Import Namespace="eDPBOS"%>
<script runat="server" ID="Script1">
string UserName="";
string BranchName="";
private void Page_Load(object sender, System.EventArgs e){
	Sess S = (Sess)Session["S"];
	if(S==null){
		S = new Sess();	
	}
	Session["S"] = S;	
	if(S.UserName!="anon")UserName = S.UserName;
}
</script>
<html>
	<head>
		<title>eDPBOS</title>
		<meta name="GENERATOR" content="Microsoft FrontPage 4.0" />
		<meta name="ProgId" content="FrontPage.Editor.Document" />
	</head>
	<frameset rows="101,66%,*" framespacing="0" border="0" frameborder="0">
		<frame name="top" scrolling="no" noresize="true" target="middle" src="core/header.aspx" />
		<frame name="middle" target="bottom" src="Core/LogonDefault.aspx" scrolling="yes" frameborder="1" />
		<frame name="bottom" src="core/footer.htm" target="_self" />
		<noframes>
			<body onload="ini()">
				<p>This page uses frames, but your browser doesn't support them.</p>
			</body>
		</noframes>
	</frameset>
</html>
