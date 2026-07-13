<%@ Page language="c#" Codebehind="frm_Client_GD.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frm_Client_GD" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frm_Client_GD</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
	</HEAD>
	<body text="#000000" vLink="#ffffff" aLink="#ffffff" link="#ffffff" bgColor="#ffffff" leftMargin="0" topMargin="0" onload="ShowTab('1')">
		<form id="frm_Client_GD" method="post" runat="server">
			<table cellSpacing="0" cellPadding="0" width="100%" bgColor="#000000" border="1">
				<TBODY>
					<tr>
						<td bgColor="#efefef" colSpan="7" height="23">
							<table cellSpacing="0" cellPadding="10" width="100%" border="0">
								<tr>
									<td>
										<p align="center"><b><font face="Verdana, Arial, Helvetica, sans-serif" size="2">Individual 
													Account</font></b></p>
									</td>
								</tr>
							</table>
						</td>
					</tr>
					<tr>
						<td width="10%" height="1">
							<div align="center">
								<asp:label id="Label56" runat="server" Font-Size="XX-Small" Font-Names="Verdana" ForeColor="White" title="Client General Details" style="CURSOR: hand" onClick="ShowTab('1')">General Details</asp:label>
							</div>
						</td>
						<td width="10%" height="1">
							<div align="center">
								<asp:label id="Label53" runat="server" Font-Size="XX-Small" Font-Names="Verdana" ForeColor="White" title="Address Details" style="CURSOR: hand" onClick="ShowTab('2')">Address</asp:label>
							</div>
						</td>
						<td width="20%" height="1">
							<div align="center">
								<asp:label id="Label36" runat="server" Font-Size="XX-Small" Font-Names="Verdana" ForeColor="White" title="Holder Nominee Details" style="CURSOR: hand">Holder Nominee Details</asp:label>
							</div>
						</td>
						<td width="10%" height="1">
							<div align="center">
								<asp:label id="Label54" runat="server" Font-Size="XX-Small" Font-Names="Verdana" ForeColor="White" title="Client's POA Details" style="CURSOR: hand">POA Details</asp:label>
							</div>
						</td>
						<td width="10%" height="1">
							<div align="center">
								<asp:label id="Label37" runat="server" Font-Size="XX-Small" Font-Names="Verdana" ForeColor="White" title="Client's Financial Details" style="CURSOR: hand">Financial Details</asp:label>
							</div>
						</td>
						<td width="10%" height="1">
							<div align="center">
								<asp:label id="Label55" runat="server" Font-Size="XX-Small" Font-Names="Verdana" ForeColor="White" title="Client's Signatories" style="CURSOR: hand">Signatories</asp:label>
							</div>
						</td>
						<td width="10%" height="1">
							<div align="center">
								<asp:label id="Label38" runat="server" Font-Size="XX-Small" Font-Names="Verdana" ForeColor="White" title="Client's Other Details" style="CURSOR: hand">Other Details</asp:label>
							</div>
						</td>
					</tr>
					<tr bgColor="#ffffff" id="tab1">
						<td colSpan="7">
							<table width="100%" border="0">
								<TBODY>
									<tr>
										<td><asp:label id="Label1" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Relationship Id</asp:label></td>
										<td><asp:textbox id="TextBox1" runat="server" Font-Size="XX-Small" Font-Names="Verdana"></asp:textbox></td>
										<td><asp:button id="Button1" runat="server" Font-Size="XX-Small" Font-Names="Verdana" Text="..."></asp:button></td>
										<td><asp:label id="Label2" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Account Ref. No (Form No)</asp:label></td>
										<td><asp:textbox id="TextBox2" runat="server" Font-Size="XX-Small" Font-Names="Verdana"></asp:textbox></td>
									</tr>
									<tr>
										<td><asp:label id="Label3" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Short Name</asp:label></td>
										<td><asp:textbox id="Textbox3" runat="server" Font-Size="XX-Small" Font-Names="Verdana"></asp:textbox></td>
										<td></td>
										<td><asp:label id="Label4" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Account Open Date(dd/mm/yyyy)</asp:label></td>
										<td><asp:textbox id="Textbox4" runat="server" Font-Size="XX-Small" Font-Names="Verdana"></asp:textbox></td>
									</tr>
									<tr>
										<td><asp:label id="Label5" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Branch</asp:label></td>
										<td><asp:textbox id="Textbox5" runat="server" Font-Size="XX-Small" Font-Names="Verdana"></asp:textbox></td>
										<td><asp:button id="Button2" runat="server" Font-Size="XX-Small" Font-Names="Verdana" Text="..."></asp:button></td>
										<td></td>
										<td></td>
									</tr>
									<tr>
										<td><asp:label id="Label6" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Account Type</asp:label></td>
										<td><asp:dropdownlist id="DropDownList1" runat="server" Font-Size="XX-Small" Font-Names="Verdana"></asp:dropdownlist></td>
										<td></td>
										<td><asp:label id="Label7" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Account Sub Type</asp:label></td>
										<td><asp:dropdownlist id="DropDownList2" runat="server" Font-Size="XX-Small" Font-Names="Verdana"></asp:dropdownlist></td>
									</tr>
									<tr>
										<td><asp:label id="Label8" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Name</asp:label></td>
										<td><asp:textbox id="TextBox6" runat="server" Font-Size="XX-Small" Font-Names="Verdana" Width="200px"></asp:textbox></td>
										<td></td>
										<td><asp:label id="Label9" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Father's/Husband's Name</asp:label></td>
										<td><asp:textbox id="Textbox7" runat="server" Font-Size="XX-Small" Font-Names="Verdana" Width="200px"></asp:textbox></td>
									</tr>
									<tr>
										<td><asp:label id="Label10" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Middle Name</asp:label></td>
										<td><asp:textbox id="TextBox8" runat="server" Font-Size="XX-Small" Font-Names="Verdana" Width="200px"></asp:textbox></td>
										<td></td>
										<td></td>
										<td></td>
									</tr>
									<tr>
										<td><asp:label id="Label11" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Last Name & Suffix</asp:label></td>
										<td><asp:textbox id="Textbox9" runat="server" Font-Size="XX-Small" Font-Names="Verdana" Width="200px"></asp:textbox><br>
											<asp:textbox id="Textbox10" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="20" Width="100px"></asp:textbox></td>
										<td></td>
										<td></td>
										<td></td>
									</tr>
									<tr>
										<td><asp:label id="Label12" runat="server" Font-Size="XX-Small" Font-Names="Verdana">DOB</asp:label></td>
										<td><asp:textbox id="Textbox11" runat="server" Font-Size="XX-Small" Font-Names="Verdana" Width="100px"></asp:textbox></td>
										<td></td>
										<td><asp:label id="Label13" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Occupation</asp:label></td>
										<td><asp:dropdownlist id="DropDownList3" runat="server"></asp:dropdownlist></td>
									</tr>
									<tr>
										<td><asp:label id="Label14" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Group Code</asp:label></td>
										<td><asp:dropdownlist id="Dropdownlist7" runat="server"></asp:dropdownlist></td>
										<td></td>
										<td><asp:label id="Label15" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Sex Code</asp:label></td>
										<td><asp:dropdownlist id="Dropdownlist4" runat="server"></asp:dropdownlist></td>
									</tr>
									<tr>
										<td><asp:label id="Label16" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Education </asp:label></td>
										<td><asp:dropdownlist id="Dropdownlist8" runat="server"></asp:dropdownlist></td>
										<td></td>
										<td><asp:label id="Label17" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Annual Income</asp:label></td>
										<td><asp:dropdownlist id="Dropdownlist5" runat="server"></asp:dropdownlist></td>
									</tr>
									<tr>
										<td><asp:label id="Label18" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Nationality </asp:label></td>
										<td><asp:dropdownlist id="Dropdownlist9" runat="server"></asp:dropdownlist></td>
										<td></td>
										<td><asp:label id="Label19" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Language</asp:label></td>
										<td><asp:dropdownlist id="Dropdownlist6" runat="server"></asp:dropdownlist></td>
									</tr>
									<tr>
										<td><asp:label id="Label20" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Geographical  Code</asp:label></td>
										<td><asp:dropdownlist id="Dropdownlist10" runat="server"></asp:dropdownlist></td>
										<td></td>
										<td><asp:label id="Label21" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Statement  Frequency code</asp:label></td>
										<td><asp:dropdownlist id="Dropdownlist11" runat="server"></asp:dropdownlist></td>
									</tr>
									<tr>
										<td>
											<asp:label id="Label24" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Staff code</asp:label></td>
										<td>
											<asp:dropdownlist id="Dropdownlist14" runat="server"></asp:dropdownlist></td>
										<td></td>
										<td><asp:label id="Label23" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Staff Relative</asp:label></td>
										<td><asp:dropdownlist id="Dropdownlist13" runat="server"></asp:dropdownlist></td>
									</tr>
									<tr>
										<td style="HEIGHT: 20px"><asp:label id="Label26" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Dividend currency</asp:label></td>
										<TD style="HEIGHT: 20px"><asp:dropdownlist id="Dropdownlist16" runat="server"></asp:dropdownlist></TD>
										<TD style="HEIGHT: 20px"></TD>
										<TD style="HEIGHT: 20px">
											<asp:CheckBox id="CheckBox1" runat="server" Font-Size="XX-Small" Font-Names="Verdana" Text="Confirmation Waived"></asp:CheckBox></TD>
										<td style="HEIGHT: 20px"></td>
									</tr>
								</TBODY>
							</table>
						</td>
					</tr>
					<tr bgColor="#ffffff" id="tab2">
						<td colSpan="7">
							<table width="100%" border="0">
								<TBODY>
									<tr>
										<td>
											<asp:Label id="Label22" runat="server" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True"> Local Address</asp:Label>
										</td>
										<td>
										</td>
										<td></td>
										<td>
											<asp:Label id="Label57" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Contact Person</asp:Label>
										</td>
										<td>
											<asp:TextBox id="Textbox34" runat="server" Font-Size="XX-Small" Font-Names="Verdana" Width="200px"></asp:TextBox>
										</td>
									</tr>
									<tr>
										<td>
										</td>
										<TD></TD>
										<td></td>
										<td>
											<asp:Label id="Label25" runat="server" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">Correspondance Address</asp:Label>
										</td>
										<td></td>
									</tr>
									<tr>
										<td>
											<asp:Label id="Label27" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Address 1</asp:Label>
										</td>
										<td>
											<asp:TextBox id="Textbox12" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="120" Width="200px"></asp:TextBox>
										</td>
										<td>
										</td>
										<td>
											<asp:Label id="Label28" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Address 1</asp:Label>
										</td>
										<td>
											<asp:TextBox id="TextBox13" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="120" Width="200px"></asp:TextBox>
										</td>
									</tr>
									<tr>
										<td>
											<asp:Label id="Label29" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Address 2</asp:Label>
										</td>
										<td>
											<asp:TextBox id="Textbox14" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="120" Width="200px"></asp:TextBox>
										</td>
										<td>
										</td>
										<td><asp:Label id="Label30" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Address 2</asp:Label>
										</td>
										<td>
											<asp:TextBox id="Textbox15" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="120" Width="200px"></asp:TextBox>
										</td>
									</tr>
									<tr>
										<td>
											<asp:Label id="Label31" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Address 3</asp:Label>
										</td>
										<td>
											<asp:TextBox id="Textbox16" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="120" Width="200px"></asp:TextBox>
										</td>
										<td>
										</td>
										<td><asp:Label id="Label32" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Address 3</asp:Label>
										</td>
										<td>
											<asp:TextBox id="Textbox17" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="120" Width="200px"></asp:TextBox>
										</td>
									</tr>
									<tr>
										<td>
											<asp:Label id="Label33" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Address 4</asp:Label>
										</td>
										<td>
											<asp:TextBox id="Textbox18" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="120" Width="200px"></asp:TextBox>
										</td>
										<td>
										</td>
										<td><asp:Label id="Label34" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Address 4</asp:Label>
										</td>
										<td>
											<asp:TextBox id="Textbox19" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="120" Width="200px"></asp:TextBox>
										</td>
									</tr>
									<tr>
										<td></td>
										<td>
											<table width="100%" cellpadding="3" cellspacing="0">
												<tr>
													<td>
														<asp:Label id="Label35" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Zip</asp:Label></td>
													<td>
														<asp:TextBox id="Textbox20" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="8" Width="64px"></asp:TextBox></td>
													<td>
														<asp:Label id="Label39" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Fax</asp:Label></td>
													<td>
														<asp:TextBox id="Textbox21" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="8" Width="64px"></asp:TextBox></td>
												</tr>
												<tr>
													<td>
														<asp:Label id="Label40" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Pri Phone Indr</asp:Label></td>
													<td>
														<asp:dropdownlist id="Dropdownlist12" runat="server"></asp:dropdownlist></td>
													<td>
														<asp:Label id="Label52" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Phone</asp:Label>
													</td>
													<td>
														<asp:dropdownlist id="Dropdownlist15" runat="server"></asp:dropdownlist>
													</td>
												</tr>
												<tr>
													<td>
														<asp:Label id="Label58" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Alt Phone Indr</asp:Label></td>
													<td>
														<asp:dropdownlist id="Dropdownlist17" runat="server"></asp:dropdownlist></td>
													<td>
														<asp:Label id="Label59" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Phone</asp:Label>
													</td>
													<td>
														<asp:dropdownlist id="Dropdownlist18" runat="server"></asp:dropdownlist>
													</td>
												</tr>
											</table>
										</td>
										<td></td>
										<td></td>
										<td>
											<table width="100%" cellpadding="3" cellspacing="0">
												<tr>
													<td>
														<asp:Label id="Label41" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Zip</asp:Label></td>
													<td>
														<asp:TextBox id="Textbox23" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="8" Width="64px"></asp:TextBox></td>
													<td>
														<asp:Label id="Label42" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Phone</asp:Label></td>
													<td>
														<asp:TextBox id="Textbox24" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="8" Width="64px"></asp:TextBox></td>
												</tr>
												<tr>
													<td>
														<asp:Label id="Label43" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Email Id</asp:Label></td>
													<td>
														<asp:TextBox id="Textbox25" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="20" Width="64px"></asp:TextBox></td>
													<td></td>
													<td></td>
												</tr>
											</table>
										</td>
									</tr>
									<tr>
										<td>
											<asp:Label id="Label44" runat="server" Font-Size="XX-Small" Font-Names="Verdana" Font-Bold="True">
												<p>Foregin Address(NRI's)
												</p>
											</asp:Label>
										</td>
										<td></td>
										<td></td>
										<td></td>
										<td></td>
									</tr>
									<tr>
										<td>
											<asp:Label id="Label45" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Address 1</asp:Label>
										</td>
										<td>
											<asp:TextBox id="Textbox26" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="120" Width="200px"></asp:TextBox>
										</td>
										<td></td>
										<td></td>
										<td></td>
									</tr>
									<tr>
										<td>
											<asp:Label id="Label46" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Address 2</asp:Label>
										</td>
										<td>
											<asp:TextBox id="Textbox27" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="120" Width="200px"></asp:TextBox>
										</td>
										<td></td>
										<td></td>
										<td></td>
									</tr>
									<tr>
										<td>
											<asp:Label id="Label47" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Address 3</asp:Label>
										</td>
										<td>
											<asp:TextBox id="Textbox28" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="120" Width="200px"></asp:TextBox>
										</td>
										<td></td>
										<td></td>
										<td></td>
									</tr>
									<tr>
										<td>
											<asp:Label id="Label48" runat="server" Font-Size="XX-Small" Font-Names="Verdana"> Address 4</asp:Label>
										</td>
										<td>
											<asp:TextBox id="Textbox29" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="120" Width="200px"></asp:TextBox>
										</td>
										<td></td>
										<td></td>
										<td></td>
									</tr>
									<tr>
										<td></td>
										<td>
											<table width="100%" cellpadding="3" cellspacing="0">
												<tr>
													<td>
														<asp:Label id="Label49" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Zip</asp:Label></td>
													<td>
														<asp:TextBox id="Textbox30" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="8" Width="64px"></asp:TextBox></td>
													<td>
														<asp:Label id="Label50" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Phone</asp:Label></td>
													<td>
														<asp:TextBox id="Textbox31" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="8" Width="64px"></asp:TextBox></td>
												</tr>
												<tr>
													<td>
														<asp:Label id="Label51" runat="server" Font-Size="XX-Small" Font-Names="Verdana">Fax</asp:Label></td>
													<td>
														<asp:TextBox id="TextBox32" runat="server" Font-Size="XX-Small" Font-Names="Verdana" MaxLength="8" Width="64px"></asp:TextBox></td>
													<td></td>
													<td></td>
												</tr>
											</table>
										</td>
										<td></td>
										<td></td>
										<td></td>
									</tr>
								</TBODY>
							</table>
						</td>
					</tr>
				</TBODY>
			</table>
		</form>
		<script>
var TotalTab = 7;
function ShowTab(TabID){
	for (var i=0; i <TotalTab; i++){
		var updateTag = document.getElementById("tab" + i);
		if(updateTag != null){	
			if(i != TabID)	{
				updateTag.style.position="absolute";
				updateTag.style.visibility="hidden";
			}
			else {
				updateTag.style.visibility="visible";
				updateTag.style.position="relative";
			}
		}
	}
}
		</script>
	</body>
</HTML>
