<%@ Page language="c#"%>
<%@ Import Namespace="System.Xml"%>
<%@ Import Namespace="eDPBOS"%>
<script runat="server" ID="Script1">
private void Page_Load(object sender, System.EventArgs e){
	Sess S = (Sess)Session["S"];
	if(S==null){
		S = new Sess();
	}
	Session["S"] = S;
}
</script>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>MainMenu</title>
	</HEAD>
	<body bgcolor="#ffffff" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">
		<table width="100%" border="0" cellspacing="0" cellpadding="2" bordercolorlight="#ffffff" bordercolordark="#cccccc">
			<tr>
				<td>
					<table width="100%" border="1" cellspacing="0" cellpadding="2" bordercolorlight="#ffffff" bordercolordark="#cccccc">
						<tr bgcolor="#f1f3fa">
							<td colspan="10" height="40">
								<table width="100%" border="0" cellspacing="0" cellpadding="10">
									<tr>
										<td width="3%">&nbsp;</td>
										<td width="97%">
											<font size="3" face="Verdana"><strong>DP BackOffice </strong></font>
											<br>
										</td>
									</tr>
								</table>
							</td>
						</tr>
						<tr bgcolor="#f1f3fa">
							<td width="10%" height="2" valign="top">
								<div align="center">
									<font id="Bar1" class="Bar" menu="menu1" size="1" color="#0000ff" face="Verdana" style="CURSOR:hand">
										<u>Maintaince</u> </font>
								</div>
							</td>
							<td width="10%" height="2" valign="top">
								<div align="center">
									<font id="Bar2" class="Bar" menu="menu2" size="1" color="#0000ff" face="Verdana" style="CURSOR:hand">
										<u>Bill</u></font>
								</div>
							</td>
							<td width="10%" height="2" valign="top">
								<div align="center">
									<font id="Bar3" class="Bar" menu="menu3" size="1" color="#0000ff" face="Verdana" style="CURSOR:hand">
										<u>Instructions</u> </font>
								</div>
							</td>
							<td width="10%" height="2" valign="top">
								<div align="center">
									<font id="Bar4" class="Bar" menu="menu4" size="1" color="#0000ff" face="Verdana" style="CURSOR:hand">
										<u>Tools</u> </font>
								</div>
							</td>
							<td width="10%" height="2" valign="top">
								<div align="center">
									<font id="Bar5" class="Bar" menu="menu5" size="1" color="#0000ff" face="Verdana" style="CURSOR:hand">
										<u>View</u> </font>
								</div>
							</td>
							<td width="10%" height="2" valign="top">
								<div align="center">
									<font id="Bar6" class="Bar" menu="menu6" size="1" color="#0000ff" face="Verdana" style="CURSOR:hand">
										<u>Reports</u> </font>
								</div>
							</td>
							<td width="10%" height="2" valign="top">
								<div align="center">
									<font id="Bar6" class="Bar" menu="menu6" size="1" color="#0000ff" face="Verdana" style="CURSOR:hand">
										<u>Systems&nbsp;Utilities</u> </font>
								</div>
							</td>
							<td width="10%" height="2" valign="top">
								<div align="center">
									<font id="Bar6" class="Bar" menu="menu6" size="1" color="#0000ff" face="Verdana" style="CURSOR:hand">
										<u>Window</u> </font>
								</div>
							</td>
							<td width="10%" height="2" valign="top">
								<div align="center">
									<font id="Bar6" class="Bar" menu="menu6" size="1" color="#0000ff" face="Verdana" style="CURSOR:hand">
										<u>Help</u> </font>
								</div>
							</td>
							<td width="10%" height="2" valign="top">
								<div align="center">
									<font id="Bar6" class="Bar" menu="menu6" size="1" color="#0000ff" face="Verdana" style="CURSOR:hand"">
										<a href="../Logoff/default.aspx" target="_self"><u>Sign&nbsp;Out</u> </a></font>
								</div>
							</td>
						</tr>
						<tr bgcolor="#f1f3fa">
							<td width="100%" height="2" valign="top" colspan="10">
								<div align="center">
									<font id="Bar1" class="Bar" menu="menu1" size="1" color="#0000ff" face="Verdana">Tool 
										Bar </font>
								</div>
							</td>
						</tr>
					</table>
				</td>
			</tr>
		</table>
		<table width="100%" border="1" cellspacing="0" cellpadding="0" bgcolor="#ffffff" bordercolor="#cccccc">
			<tr>
				<td width="16%" height="116" valign="top"><iframe id="left" width="140" height="450"></iframe>
				</td>
				<td width="84%" height="116" valign="top">
					<!--<table width="100%" border="0" cellspacing="0" cellpadding="5" bgcolor="#FCFCFC">
						<tr>
							<td height="450" valign="top" width = "100%" >
							--><iframe id="main1" height="450" width="630"></iframe>
					<!--</td>
						</tr>
					</table>-->
				</td>
			</tr>
		</table>
	</body>
</HTML>
