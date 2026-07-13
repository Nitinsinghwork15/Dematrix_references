<%@ Page language="c#" Codebehind="popwin.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Controls.Con_Client_ID.popwin" %>
<HTML>
	<HEAD>
		<title>popwin</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
	</HEAD>
	<body MS_POSITIONING="GridLayout">
		<form id="popwin" method="post" runat="server">
			<Table width='40%' border='1' cellspacing='0' cellpadding='0' align='center' ID='SearchTable1' Runat="server">
				<tr>
					<td height='58'>
						<table width='480' border='0' cellspacing='0' cellpadding='0' background='../Image/bgtop.gif' align='center' ID='Table2'>
							<tr>
								<td width='78%' height='32' valign='top'>
									<table width='100%' border='0' cellspacing='0' cellpadding='15' align='center' height='22' ID='Table3'>
										<tr>
											<td valign='top' height='5'>
												<div align='right'><font face='Verdana, Arial, Helvetica, sans-serif' size='2'><b>Enter 
															Keyword &nbsp;</b></font> <input type='text' name='KeyWord' id='KeyWord' size='28'>
													<font face='Verdana, Arial, Helvetica, sans-serif' size='2'></font>
												</div>
											</td>
										</tr>
									</table>
									<div align='center'><font face='Verdana, Arial, Helvetica, sans-serif' size='1'>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
											<font color='#666666'>Click <b>'Search'</b> after entering the keyword</font></font>
									</div>
								</td>
								<td width='22%' height='32'>
									<div align='center'><font face='Verdana, Arial, Helvetica, sans-serif' size='2'><b> <a href='JavaScript:window.document.forms[0].submit();'>
													<img src='../Image/searchglass.gif' border='0' width='108' height='73'></a></b></font></div>
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</Table>
			<ASP:DATAGRID OnLoad="DataGrid1_OnLoad" id="DataGrid1" runat="server" AllowPaging="True" AllowSorting="True" OnPageIndexChanged="DataGrid1_Page" AlternatingItemStyle-BackColor="#eeeeee" HeaderStyle-BackColor="#aaaadd" Font-Size="8pt" Font-Name="Verdana" CellPadding="3" BorderWidth="1px" BorderColor="Black" PagerStyle-HorizontalAlign="Right" PagerStyle-Mode="NumericPages" OnSortCommand="DataGrid1_Sort" OnSelectedIndexChanged="DataGrid1_SelectedIndexChanged" Font-Names="Verdana" AutoGenerateColumns="False" SelectedIndex="1">
				<SelectedItemStyle BackColor="#FFC0C0"></SelectedItemStyle>
				<AlternatingItemStyle BackColor="#EEEEEE"></AlternatingItemStyle>
				<HeaderStyle BackColor="#AAAADD"></HeaderStyle>
				<PagerStyle HorizontalAlign="Right" Mode="NumericPages"></PagerStyle>
				<Columns>
					<ASP:TemplateColumn HeaderText="ISIN NO" SortExpression>
						<ItemTemplate>
							<table onclick="SendText('<%# DataBinder.Eval(Container.DataItem, "NO") %>', '<%# DataBinder.Eval(Container.DataItem, "CNAME") %>')" >
								<%# DataBinder.Eval(Container.DataItem, "NO") %>
							</table>
						</ItemTemplate>
					</ASP:TemplateColumn>
					<ASP:TemplateColumn HeaderText="Client Name" FooterStyle-Wrap="True" Visible="False">
						<ItemTemplate>
							<%# DataBinder.Eval(Container.DataItem, "CNAME") %>
						</ItemTemplate>
					</ASP:TemplateColumn>
				</Columns>
			</ASP:DATAGRID>
			<p><asp:linkbutton id="btnPrev" onclick="PagerButtonClick" runat="server" Text="Previous page" Font-Name="verdana" Font-size="8pt" ForeColor="navy" CommandArgument="prev"></asp:linkbutton>&nbsp;
				<asp:linkbutton id="btnNext" onclick="PagerButtonClick" runat="server" Text="Next page" Font-Name="verdana" Font-size="8pt" ForeColor="navy" CommandArgument="next"></asp:linkbutton>&nbsp; 
				<!--<asp:LinkButton id="btnPage8" runat="server" Text="Go to Page 8" CommandArgument="7" ForeColor="navy" Font-Name="verdana" Font-size="8pt" OnClick="PagerButtonClick" />
				&nbsp;--><asp:linkbutton id="btnFirst" onclick="PagerButtonClick" runat="server" Text="Go to the first page" Font-Name="verdana" Font-size="8pt" ForeColor="navy" CommandArgument="0"></asp:linkbutton>&nbsp;
				<asp:linkbutton id="btnLast" onclick="PagerButtonClick" runat="server" Text="Go to the last page" Font-Name="verdana" Font-size="8pt" ForeColor="navy" CommandArgument="last"></asp:linkbutton>
			<p><br>
				<br>
			<!--<asp:Checkbox id="chk1" runat="server" Text="Show built-in pager" Font-Name="Verdana" Font-Size="8pt" AutoPostBack="true" />-->
			<p>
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
		</form>
		</TBODY>
		<script>
function SendText(ISINValue, CompanyName) { 
var FileList = FiledsRet.split(",")
	try{			
		if(FileList.length==1)window.opener.parent.PutText(ISINValue,CompanyName); 
		else  window.opener.parent.PutText(ISINValue,""); 	       
		this.close()
	}catch(e){alert(e)}
}
HideTable(SearchTableClientID);
function HideTable(SearchInterface) {  
	if(SearchInterface == "false"){
		try{			
			var searchTable = document.getElementById ("SearchTable1");
			if(searchTable != null){
				searchTable.style.position="absolute";
				searchTable.style.visibility="hidden";
			}
			
		}catch(e){alert(e)}
	}
}
		</script>
		<P></P>
		</P>
	</body>
</HTML>
