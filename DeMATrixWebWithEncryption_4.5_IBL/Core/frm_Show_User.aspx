<%@ Page language="c#" Codebehind="frm_Show_User.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frm_Show_User" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frm_Show_User</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
	</HEAD>
	<body bgcolor="#ffffff" text="#000000" link="#ffffff" vlink="#ffffff" alink="#ffffff" leftmargin="0" topmargin="0">
		<form id="frm_User_Edit" method="post" runat="server">
			<table width="100%" border="0" cellspacing="1" cellpadding="5" bgcolor="#000000">
				<tr>
					<td height="23" bgcolor="#efefef">
						<table width="100%" border="0" cellspacing="0" cellpadding="10">
							<tr>
								<td>
									<p align="center"><b><font face="Verdana, Arial, Helvetica, sans-serif" size="2">Edit 
											User</b></p>
									</FONT>
								</td>
							</tr>
						</table>
					</td>
				</tr>
				<tr bgcolor="#ffffff" align="middle" valign="top">
					<td>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
							<TBODY>
								<tr>
									<td>
											<ASP:DATAGRID  id="DataGrid1" runat="server" AllowPaging="True" AllowSorting="True" OnPageIndexChanged="DataGrid1_Page" AlternatingItemStyle-BackColor="#eeeeee" HeaderStyle-BackColor="#aaaadd" Font-Size="8pt" Font-Name="Verdana" CellPadding="3" BorderWidth="1px" BorderColor="Black" PagerStyle-HorizontalAlign="Right" PagerStyle-Mode="NumericPages" OnSortCommand="DataGrid1_Sort" OnSelectedIndexChanged="DataGrid1_SelectedIndexChanged" Font-Names="Verdana" AutoGenerateColumns="false" SelectedIndex="1">
											<SelectedItemStyle BackColor="#FFC0C0"></SelectedItemStyle>
											<AlternatingItemStyle BackColor="#EEEEEE"></AlternatingItemStyle>
											<HeaderStyle BackColor="#AAAADD"></HeaderStyle>
											<PagerStyle HorizontalAlign="Right" Mode="NumericPages"></PagerStyle>
											<Columns>
												<ASP:TemplateColumn HeaderText="USER_ID" >
													<ItemTemplate>
														<table onclick="SendText('<%# DataBinder.Eval(Container.DataItem, "USERID") %>')" >
															<%# DataBinder.Eval(Container.DataItem, "USERID") %>
														</table>
													</ItemTemplate>
												</ASP:TemplateColumn>
												<ASP:TemplateColumn HeaderText="User Name" FooterStyle-Wrap="True" >
													<ItemTemplate>
													<table onclick="SendText('<%# DataBinder.Eval(Container.DataItem, "USERID") %>')" >
														<%# DataBinder.Eval(Container.DataItem, "NAME") %>
												
													</table>	</ItemTemplate>
												</ASP:TemplateColumn>
											</Columns>
										</ASP:DATAGRID>
									</td>
								</tr>
								<tr>
									<td><asp:LinkButton id="btnFirst" runat="server" Text="Go to the first page" CommandArgument="0" ForeColor="navy" Font-Name="verdana" Font-size="8pt" OnClick="PagerButtonClick" />
									&nbsp;
									<asp:LinkButton id="btnPrev" runat="server" Text="Previous page" CommandArgument="prev" ForeColor="navy" Font-Name="verdana" Font-size="8pt" OnClick="PagerButtonClick" />
									&nbsp;
									<asp:LinkButton id="btnNext" runat="server" Text="Next page" CommandArgument="next" ForeColor="navy" Font-Name="verdana" Font-size="8pt" OnClick="PagerButtonClick" />
									&nbsp;
									<asp:LinkButton id="btnLast" runat="server" Text="Go to the last page" CommandArgument="last" ForeColor="navy" Font-Name="verdana" Font-size="8pt" OnClick="PagerButtonClick" />
					</td>
								
				</tr>
				<tr>
					<td>
						<table cellPadding="6" bgColor="#eeeeee">
							<TBODY>
								<tr>
									<td noWrap><font face="Verdana" size="-2">
											<asp:Label id="lblCurrentIndex" runat="server" /><br>
											<asp:Label id="lblPageCount" runat="server" /><br>
											<asp:Label id="Label1" runat="server" /><br>
										</font>
									</td>
								</tr>
							</TBODY>
						</table>
					</td>
				</tr>
				</TD></TR>
			</table>
			<P></P>
			</TD></TR></TBODY></TABLE></TD></TR></TABLE>
		</form>
		</TR></TBODY></TABLE>
		<script>
function SendText(UserID) { 

	try{			
	window.location.href = "frm_Modify_User.aspx?User_ID=" + UserID;
	}catch(e){alert(e)}
}

		</script>
	</body>
</HTML>
