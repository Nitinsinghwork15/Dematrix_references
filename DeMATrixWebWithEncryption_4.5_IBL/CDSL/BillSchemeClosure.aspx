<%@ Page language="c#" Codebehind="BillSchemeClosure.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.BillSchemeClosure" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BillSchemeClosure</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function HideErrors()
		{ 
			if(document.all("divErrors").style.display=="block")
			{
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("s1").innerText="Show Errors";
			
			}
			else
			{
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			document.all("s1").innerText="Hide Errors ";
			}
		}
		function cmdClear_onClick()
		{
		  document.all("txtSchemeCode").value ="";
		  document.all("txtScheme").value ="";
		  document.all("ddlStatus").selectedIndex =0;
		  document.all("txtToDate").value ="dd/mm/yyyy";
		  document.all("txtFromDate").value ="dd/mm/yyyy";
		  
		}	
		function cmdSearch_onClick()
		{
			var sErrors="";
			var validateDate = true;
			
			if((document.all("txtToDate").value =="dd/mm/yyyy") || (document.all("txtToDate").value==""))
			{
				
				if((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtFromDate").value!=""))
				{
				
				sErrors = sErrors + "<LI> Please Enter Date In Search Filter.";			
				validateDate = false;
				}
			}
		
			if((document.all("txtFromDate").value =="dd/mm/yyyy") || (document.all("txtFromDate").value==""))
			{
				
				if((document.all("txtToDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value!=""))
				{
				
				sErrors = sErrors + "<LI> Please Enter Date In Search Filter.";			
				validateDate = false;
				}
			}
			
			var fromDate = document.all("txtFromDate").value ;
			var toDate  = document.all("txtToDate").value ;
		
			if( validateDate == true )
			{
				if(fromDate != "dd/mm/yyyy" && toDate != "dd/mm/yyyy" )
				{
					
					if(!compareDates(fromDate,toDate))
					{
						sErrors = sErrors + "<LI> To date must be greater than from date.";			
						//alert("To date must be greater than from date");
						//return(false);
					}
				}	
			}

			if(sErrors=="")
			{
				
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
			
				//clearDetails();
				return true;
			}
			else
			{
		
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";
				
				return false;			
			}
			
		}
		function Export_Click()
		{
		 var win=window.open("bsb");
		 win.document.write("<FONT size="+'"'+"1"+'"' +">"+ document.all("Details").innerHTML + "</FONT>");
		}
		
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea()">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 97%; POSITION: absolute; TOP: 5px">
			<form id="BillSchemeClosure" method="post" runat="server">
				<TABLE id="Table1" style="WIDTH: 100%" align="left">
					<TR>
						<TD>
							<TABLE width="100%">
								<TR>
									<TD colSpan="4">
										<DIV class="PageTitle" id="Div1" style="DISPLAY: inline" runat="server"><FONT color="#3366ff"><STRONG>
													<asp:Label id="lbltitle" runat="server" CssClass="pagetitle" Width="375px">Bill Scheme Closure </asp:Label>
													<INPUT id="hdnLastModifiedOn" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnLastModifiedOn" runat="server"><INPUT id="hdenSchemeCode" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdenSchemeCode"
														runat="server"><INPUT id="hdnCurrentUserId" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnCurrentUserId"
														runat="server"></STRONG></FONT></DIV>
									</TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:label id="lblMessage" runat="server" ForeColor="#C00000" CssClass="clsMsg"></asp:label></TD>
								</TR>
								<TR>
									<TD colSpan="4" align="right">
										<TABLE id="Table2" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; BORDER-BOTTOM: black 1px solid"
											cellSpacing="1" cellPadding="1" width="100%" border="0">
											<TR>
												<TD style="WIDTH: 80px">Scheme code</TD>
												<TD style="WIDTH: 100px">
													<INPUT class="inputText" id="txtSchemeCode" style="WIDTH: 62px; HEIGHT: 20px" type="text"
														name="txtSchemeCode" runat="server" maxLength="2" size="5" tabIndex="1"></TD>
												<TD style="WIDTH: 60px">Scheme</TD>
												<TD>
													<INPUT class="inputText" id="txtScheme" style="WIDTH: 151px; HEIGHT: 20px" type="text"
														name="txtScheme" runat="server" size="19" tabIndex="2">
												</TD>
												<TD>Status</TD>
												<TD>
													<asp:DropDownList id="ddlStatus" runat="server" Width="88px" Height="20px" tabIndex="3">
														<asp:ListItem Value="0">All</asp:ListItem>
														<asp:ListItem Value="1002">Released</asp:ListItem>
														<asp:ListItem Value="1005">Closure Captured</asp:ListItem>
														<asp:ListItem Value="1003">Closed</asp:ListItem>
													</asp:DropDownList>
												</TD>
											</TR>
											<TR>
												<TD>Date</TD>
												<TD>
													<INPUT class="inputtext" id="txtFromDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
														type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server" tabIndex="4"></TD>
												<TD>To</TD>
												<TD>
													<INPUT class="inputtext" id="txtToDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
														type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="txtToDate" runat="server"
														tabIndex="5">&nbsp;&nbsp;&nbsp;&nbsp;</TD>
												<TD align="right"></TD>
												<TD align="right">&nbsp;<INPUT class="InputButton" id="cmdClosure" style="WIDTH: 90px; HEIGHT: 20px" disabled accessKey="L"
														type="submit" value="Closure" name="cmdClosure" runat="server" tabIndex="6">&nbsp;
													<INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdSearch_onClick();"
														type="submit" value="Search" name="cmdSearch" runat="server" tabIndex="7">&nbsp;
													<INPUT class="inputButton" id="cmdClear" onclick="return cmdClear_onClick();" type="button"
														value="Clear" name="cmdClear" style="WIDTH: 90px; HEIGHT: 20px">
												</TD>
											</TR>
										</TABLE>
										<TABLE id="Table3" cellSpacing="1" cellPadding="1" width="100%" border="1" tabIndex="-1">
											<TR>
												<TD>
													<asp:button id="cmdFirst" runat="server" CssClass="InputButton" Text="<<" tabIndex="8"></asp:button>
													<asp:button id="cmdPrev" runat="server" Width="21px" CssClass="InputButton" Text="<" tabIndex="9"></asp:button>&nbsp; 
													Page&nbsp;
													<asp:Label id="currentpg" runat="server" Width="16px">1</asp:Label>&nbsp;&nbsp;&nbsp;of&nbsp;
													<asp:Label id="TotalPg" runat="server" Width="19px">1</asp:Label>&nbsp;&nbsp;&nbsp;
													<asp:button id="cmdNext" runat="server" Width="21px" CssClass="InputButton" Text=">" tabIndex="10"></asp:button>
													<asp:button id="cmdLast" runat="server" CssClass="InputButton" Text=">>" tabIndex="11"></asp:button>&nbsp;</TD>
											</TR>
											<TR>
												<TD>
													<asp:Xml id="XmlBillSchemes" runat="server" TransformSource="css/BillSchemeClosure.xslt"></asp:Xml></TD>
											</TR>
											<TR>
												<TD align="right"><INPUT class="InputButton" id="cmdConfirmClosure" style="WIDTH: 106px; HEIGHT: 20px" disabled
														accessKey="L" type="submit" value="Confirm Closure" name="cmdConfirmClosure" runat="server" tabIndex="12"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD colSpan="4"></TD>
								</TR>
								<TR>
									<!--TD colSpan="4">
										<span id="Details">
											<table>
												<tr>
													<td>
														<asp:Xml id="XmlBillSchemesheader" runat="server" TransformSource="css/BillSchemeHeader.xslt"></asp:Xml>
													</td>
												</tr>
											</table>
										</span>
									</TD-->
								</TR>
								<TR>
									<TD colSpan="4"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide Errors</span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; LEFT: 500px; WIDTH: 35%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0%; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>
