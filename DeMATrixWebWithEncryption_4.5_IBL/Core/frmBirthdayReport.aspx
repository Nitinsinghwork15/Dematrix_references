<%@ Page language="c#" Codebehind="frmBirthdayReport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frmBirthdayReport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD id="Head1">
		<title>Birthday Report</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/maskcontrols.js"></SCRIPT>
		<script runat="server">
      void calBirthday_SelectionChanged(Object sender, EventArgs e)
        {
            // Clear the current text.
            // Iterate through the SelectedDates collection and display the dates selected in the Calendar control.
           /* txtDateFrom.Value = "";
            txtDateTo.Value = "";
            foreach(DateTime day in calBirthday.SelectedDates)
            {
                txtDateFrom.Value += day.Date.ToString("dd/MM/yyyy");
                txtDateTo.Value += day.Date.ToString("dd/MM/yyyy");
            }*/
        }
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();">
		<div style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="BirthdaytReport" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Height="20px" Width="328px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">Birthday Report</asp:label></TD>
					</TR>
					<TR>
						<TD  align="left"><asp:calendar id="calBirthday" runat="server" Width="70%" ForeColor="Black" BorderColor="Black"
								 Font-Names="Verdana" Font-Size="9pt" Height="260px" CellSpacing="1" BackColor="White" NextPrevFormat="ShortMonth" BorderStyle="Solid" OnSelectionChanged="calBirthday_SelectionChanged" EnableTheming="False">
								<TodayDayStyle ForeColor="White" BackColor="#999999"></TodayDayStyle>
								<DayStyle BackColor="#CCCCCC" BorderStyle="Ridge" BorderWidth="1" BorderColor="WhiteSmoke"  ></DayStyle>
								<NextPrevStyle Font-Size="8pt" Font-Bold="True" ForeColor="White"></NextPrevStyle>
								<DayHeaderStyle Font-Size="8pt" Font-Bold="True" Height="8pt" ForeColor="#333333"></DayHeaderStyle>
								<SelectedDayStyle ForeColor="White" BackColor="#333399"></SelectedDayStyle>
								<TitleStyle Font-Size="12pt" Font-Bold="True" Height="12pt" ForeColor="White" BackColor="#333399"></TitleStyle>
								<OtherMonthDayStyle ForeColor="#999999"></OtherMonthDayStyle>
							</asp:calendar></TD>
					</TR>
                <TR>
						<TD align="left"><%--From Date <INPUT class="inputtext" id="txtDateFrom" style="WIDTH: 100px; HEIGHT: 20px" type="text"
								maxLength="10" size="13" name="txtDateFrom" runat="server">&nbsp;To <INPUT class="inputtext" id="txtDateTo" style="WIDTH: 100px; HEIGHT: 20px" type="text"
								maxLength="10" size="13" name="txtDateTo" runat="server">--%>
                            <br />
							<INPUT id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" type="submit" value="Export Data" name="cmdView" runat="server">
							<asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="526px"></asp:label>
						</TD>
					</TR>
					<TR>
                        <TD><br />
						<asp:datagrid id=DGDetails runat="server" Font-Size="X-Small" Width="100%" ForeColor="#000040" BackColor="#AABBCC"  AllowPaging="true"  AutoGenerateColumns="False" CellPadding="0" OnPageIndexChanged="DGDetails_PageIndexChanged"  PageSize="20" DataSource="<%# oDv %>">
							<SelectedItemStyle BackColor="LightGray"></SelectedItemStyle>
							<ItemStyle Font-Size="Smaller" BorderColor="#AABBCC" Width="10%"></ItemStyle>
							<HeaderStyle Font-Bold="True" BackColor="Silver"></HeaderStyle>
							<Columns>
								<asp:BoundColumn DataField="CLIENT_ID" HeaderText="Client Id"></asp:BoundColumn>
								<asp:BoundColumn DataField="FIRST_HOLDER_NAME" HeaderText="Holder Name"></asp:BoundColumn>
								<asp:BoundColumn DataField="DOB" HeaderText="Date of Birth"></asp:BoundColumn>
								<asp:BoundColumn DataField="Age" HeaderText="Age"></asp:BoundColumn>
								<asp:HyperLinkColumn DataNavigateUrlField="EMAIL_ID" DataNavigateUrlFormatString="mailto:{0}" DataTextField="EMAIL_ID"
									HeaderText="Email Id" NavigateUrl="mailto:{0}"></asp:HyperLinkColumn>
								<asp:BoundColumn DataField="Mobile_No" HeaderText="Mobile No"></asp:BoundColumn>
							</Columns>
							<PagerStyle NextPageText="Next&amp;gt;" PrevPageText="&amp;lt;Previous "></PagerStyle>
						</asp:datagrid></TD>
					</TR>
				</TABLE>
			</form>
		</div>
	</body>
</HTML>
