<%@ Page language="c#" Codebehind="FranchiseRatio.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FranchiseRatio" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Franchise Ratio</title>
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
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
			
				// Dates      
				if (e.name == "txtFromDate" ||  
					e.name == "txtToDate" ||
					e.name == "txtStartDate" ||
					e.name == "txtEndDate") 
					{        
						e.onkeydown = new Function("date_onkeydown();");
					}
				
				// Numbers 
				else if (e.name == "txtRatio" ||
					e.name == "txtMinAmt" ||
					e.name == "txtMaxAmt")
				{
					e.onkeypress = new Function ("eventHandler('AMOUNT')") ;	
				}  
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}     
			}  
			return true ;
		}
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
		function cmdSearch_onClick()
		{
			var sErrors="";
			var validateDate = true;
			
			if((document.all("txtFromDate").value != 'dd/mm/yyyy') && (document.all("txtToDate").value != 'dd/mm/yyyy'))
			if(!(isDate(document.all("txtFromDate").value,'dd/mm/yyyy') && isDate(document.all("txtToDate").value,'dd/mm/yyyy')))
				return false;
						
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
			document.all("cmdExport").disabled=true;
			document.all("Details").style.display="none";
		}
		function SetRatioDetails(EventCode)
		{
			if(document.all("ddlSharingType"+EventCode).value == "")
				return;
			
			var csvRatioDetails =  EventCode + "~" +
				document.all("ddlSharingType"+EventCode).value + "~" +
				document.all("txtEvtRatio"+EventCode).value + "~" +
				document.all("txtEvtMinAmt"+EventCode).value + "~" + 
				document.all("txtEvtMaxAmt"+EventCode).value;
			
			document.all("chkRatioDetails"+EventCode).value = csvRatioDetails;
			document.all("chkRatioDetails"+EventCode).title = csvRatioDetails;
			
			if(document.all("ddlSharingType"+EventCode).value == "F")
			{
				document.all("txtEvtMinAmt"+EventCode).disabled = document.all("txtEvtMaxAmt"+EventCode).disabled = true;
				document.all("txtEvtMinAmt"+EventCode).value = document.all("txtEvtMaxAmt"+EventCode).value = "";
			}
			else
				document.all("txtEvtMinAmt"+EventCode).disabled = document.all("txtEvtMaxAmt"+EventCode).disabled = false;
		}
		function validate()
		{
			try
			{
				document.all("hdnExFYAMC").value = document.all("chkExFYAMC").checked;
			}
			catch(e){}
			try
			{
				document.all("hdnRemark").value = document.all("txtRemarkXslt").value;
			}
			catch(e){}
			
			if((document.all("txtFromDate").value != 'dd/mm/yyyy') && (document.all("txtToDate").value != 'dd/mm/yyyy'))
			if(!(isDate(document.all("txtFromDate").value,'dd/mm/yyyy') && isDate(document.all("txtToDate").value,'dd/mm/yyyy')))
				return false;
						
			if(document.all("txtStartDate").value == "dd/mm/yyyy")
			{
				alert("Please enter Start Date");
				document.all("txtStartDate").focus();
				return false;
			}
			return true;
		}
		function cmdClear_onClick()
		{
			document.getElementById("txtSchemeCode").value = "";
			document.getElementById("txtScheme").value = "";
			document.getElementById("txtFromDate").value = "dd/mm/yyyy";
			document.getElementById("txtToDate").value = "dd/mm/yyyy";
			document.getElementById("txtRatioCode").value = "";
			document.getElementById("txtRemark").value = "";
			document.getElementById("ddlStatus").value = "0";
		}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 97%; POSITION: absolute; TOP: 5px">
			<form id="BillSchemeAuthoriztion" method="post" runat="server">
				<TABLE id="Table1" style="WIDTH: 100%" align="left">
					<TR>
						<TD>
							<TABLE width="100%">
								<TR>
									<TD colSpan="4">
										<DIV class="PageTitle" id="Div1" style="DISPLAY: inline" runat="server"><FONT color="#3366ff"><STRONG><asp:label id="lbltitle" runat="server" CssClass="pagetitle" Width="100%"> Franchise Ratio </asp:label></STRONG></FONT></DIV>
										<INPUT id="hdnLastModifiedOn" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
											name="hdnLastModifiedOn" runat="server"><INPUT id="hdenSchemeCode" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdenSchemeCode"
											runat="server"><INPUT id="hdnCurrentUserId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnCurrentUserId"
											runat="server"><INPUT id="hdnExFYAMC" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnExFYAMC"
											runat="server"><INPUT id="hdnRemark" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnRemark"
											runat="server"><INPUT id="hdenRatioCode" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdenRatioCode"
											runat="server">
									</TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:label id="lblMessage" runat="server" CssClass="clsMsg" ForeColor="#C00000"></asp:label></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4">
										<TABLE id="Table2" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; BORDER-BOTTOM: black 1px solid"
											cellSpacing="1" cellPadding="1" width="100%" border="0">
											<TR>
												<TD style="WIDTH: 80px">Scheme code</TD>
												<TD style="WIDTH: 100px"><INPUT class="inputText" id="txtSchemeCode" style="WIDTH: 80px; HEIGHT: 20px" type="text"
														maxLength="2" size="8" name="txtSchemeCode" runat="server"></TD>
												<TD style="WIDTH: 60px">Scheme</TD>
												<TD><INPUT class="inputText" id="txtScheme" type="text" name="txtScheme" runat="server" style="WIDTH: 136px; HEIGHT: 20px"
														maxLength="35" size="17">
												</TD>
												<TD>From Date</TD>
												<TD><INPUT class="inputtext" id="txtFromDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
														type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
												<TD>To Date</TD>
												<TD><INPUT class="inputtext" id="txtToDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
														type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;</TD>
											</TR>
											<TR>
												<TD>Ratio Code</TD>
												<TD><INPUT class="inputText" id="txtRatioCode" style="WIDTH: 80px; HEIGHT: 20px" type="text"
														maxLength="2" size="8" name="txtRatioCode" runat="server">
												</TD>
												<TD>Remark</TD>
												<td><INPUT class="inputText" id="txtRemark" type="text" name="txtRemark" runat="server" style="WIDTH: 136px; HEIGHT: 20px"></td>
												<TD>Status</TD>
												<TD><asp:dropdownlist id="ddlStatus" runat="server" Width="150px" Height="20px">
														<asp:ListItem Value="0">All</asp:ListItem>
														<asp:ListItem Value="1002">Released</asp:ListItem>
														<asp:ListItem Value="1001">Unreleased</asp:ListItem>
														<asp:ListItem Value="4">Scheme without ratio</asp:ListItem>
													</asp:dropdownlist></TD>
												<TD align="right" colSpan="2"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 90px; HEIGHT: 20px" accessKey="E"
														onclick="return cmdSearch_onClick();" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="C"
														onclick="cmdClear_onClick();" type="button" value="Clear" name="cmdClear"></TD>
											</TR>
										</TABLE>
										<TABLE id="Table3" cellSpacing="1" cellPadding="1" width="100%" border="1">
											<TR>
												<TD>
													<asp:button id="cmdFirst" accessKey="{" designtimesp="36104" runat="server" CssClass="InputButton"
														Text="<<"></asp:button><asp:button id="cmdPrev" accessKey="<" runat="server" CssClass="InputButton" Width="21px" Text="<"></asp:button>&nbsp; 
													Page&nbsp;
													<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp;&nbsp;of&nbsp;
													<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;&nbsp;&nbsp;
													<asp:button id="cmdNext" accessKey=">" runat="server" CssClass="InputButton" Width="21px" Text=">"></asp:button>
													<asp:button id="cmdLast" accessKey="}" designtimesp="36159" runat="server" CssClass="InputButton"
														Text=">>"></asp:button>&nbsp;</TD>
											</TR>
											<TR>
												<TD><asp:xml id="XmlFranchiseRatioAuthorization" runat="server" TransformSource="css/FranchiseRatioAuthorization.xslt"></asp:xml></TD>
											</TR>
											<TR>
												<TD align="right"><INPUT class="InputButton" id="cmdNew" style="WIDTH: 90px; HEIGHT: 20px" disabled accessKey="N"
														type="submit" value="New" name="cmdNew" runat="server">&nbsp;<INPUT class="InputButton" id="cmdView" style="WIDTH: 90px; HEIGHT: 20px" disabled accessKey="V"
														type="submit" value="View Details" name="cmdView" runat="server">&nbsp;<INPUT class="InputButton" id="cmdModify" style="WIDTH: 90px; HEIGHT: 20px" disabled accessKey="M"
														type="submit" value="Modify" name="cmdModify" runat="server">&nbsp;<INPUT class="InputButton" id="cmdRelease" style="WIDTH: 90px; HEIGHT: 20px" disabled accessKey="R"
														type="submit" value="Release" name="cmdRelease" runat="server">
												</TD>
											</TR>
										</TABLE>
										<INPUT class="InputButton" id="cmdExport" style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px"
											disabled onclick="Export_Click();" type="submit" value="Export" name="cmdExport" runat="server">
									</TD>
								</TR>
								<TR>
									<TD colSpan="4"></TD>
								</TR>
								<TR>
									<TD colSpan="4"><span id="Details"><asp:xml id="XmlFranchiseRatioDetails" runat="server" TransformSource="css/FranchiseRatioDetails.xslt"></asp:xml></span></TD>
								</TR>
								<TR>
									<TD colSpan="4"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"><INPUT class="InputButton" id="cmdSave" style="WIDTH: 90px; HEIGHT: 20px" disabled accessKey="S"
											onclick="return validate()" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="InputButton" id="cmdUpdate" style="WIDTH: 90px; HEIGHT: 20px" disabled accessKey="U"
											onclick="return validate()" type="submit" value="Update" name="cmdUpdate" runat="server"></TD>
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
