<%@ Page language="c#" Codebehind="Courier_master.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Courier_Master" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>View_Courier_master</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/maskcontrols.js"></SCRIPT>
		<script>
		 
		function ClearSearchDetails()
		{
			document.all("txtCourierCode").value="";
			document.all("txtSerCourierName").value="";
		}
		 
		function addhandlers(f)
		{
		
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
       // numbers  
        if (e.name == "txtCourierId" ||
        e.name == "txtCourierCode")
        {
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }

        else if (e.name == "txtCourierName" ||
				
				e.name == "txtPhone" ||
				e.name == "txtFax" ||
				e.name == "txtRemarks")
			{        
			e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}
			
		else if(e.name == "txtAddress1" ||
				e.name == "txtAddress2" ||
				e.name == "txtAddress3" )
				{        
			e.onkeypress = new Function ("eventHandler('ADDRESS')") ;	
			}
			
		}      
		 return true ;
	}
	
	function ClearDetails()
	{		
		document.all("txtCourierId").value="";
		document.all("txtCourierName").value="";
		document.all("txtRemarks").value="";
		document.all("txtAddress1").value="";
		document.all("txtAddress2").value="";
		document.all("txtAddress3").value="";
		document.all("txtPhone").value="";
		document.all("txtFax").value="";		
		document.all("txtPinCodeList").value="";		
		document.all("cmdSave").style.display="inline";		
		document.all("cmdUpdate").style.display="none";
		document.all("txtCourierId").readOnly=false;
		
	}
	
	function ValidateEntry()
	{
	var sErrors="";
	if(document.all("txtCourierId").value.length==0)
	{
	sErrors=sErrors + "Missing CourierId\n";
	}
	
	if(document.all("txtCourierName").value.length==0)
	{
	sErrors=sErrors + "Missing Courier Name\n";
	}
	if(document.all("txtAddress1").value.length==0)
	{
	sErrors=sErrors + "Missing Courier Address 1\n";
	}	
	if(sErrors.length!=0)
	{
	alert(sErrors);
	return false;
	}
	else
	{
	return true;
	}
	
	}

		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_Courier_master" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" Width="328px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">Courier Master</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top" width="353" style="WIDTH: 353px">
							<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" border="0">
								<TR>
									<TD style="WIDTH: 60px"></TD>
									<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 60px">Courier&nbsp;Id</TD>
									<TD><INPUT class="InputText" id="txtCourierId" style="WIDTH: 135px; HEIGHT: 20px" type="text"
											maxLength="4" size="17" name="Text1" runat="server" Height="20px" Width="138px">&nbsp;
										<asp:Label id="Label1" runat="server" ForeColor="Red">*</asp:Label>&nbsp;</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 60px">Name</TD>
									<TD><INPUT class="InputText" id="txtCourierName" style="WIDTH: 189px; HEIGHT: 20px" type="text"
											maxLength="32" size="26" name="Text1" runat="server" Height="20px" Width="138px">&nbsp;
										<asp:Label id="Label2" runat="server" ForeColor="Red">*</asp:Label></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 60px; HEIGHT: 21px">Address 1</TD>
									<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtAddress1" style="WIDTH: 264px; HEIGHT: 20px" type="text"
											maxLength="35" size="38" name="Text1" runat="server" Height="20px" Width="138px">&nbsp;
										<asp:Label id="Label3" runat="server" ForeColor="Red">*</asp:Label></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 60px">Address 2</TD>
									<TD><INPUT class="InputText" id="txtAddress2" style="WIDTH: 264px; HEIGHT: 20px" type="text"
											maxLength="35" size="38" name="Text1" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 60px">Address 3</TD>
									<TD><INPUT class="InputText" id="txtAddress3" style="WIDTH: 264px; HEIGHT: 20px" type="text"
											maxLength="35" size="38" name="Text1" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 60px">Phone No.</TD>
									<TD><INPUT class="InputText" id="txtPhone" style="WIDTH: 264px; HEIGHT: 20px" type="text" maxLength="18"
											size="38" name="Text1" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 60px">Fax</TD>
									<TD><INPUT class="InputText" id="txtFax" style="WIDTH: 264px; HEIGHT: 20px" type="text" maxLength="18"
											size="38" name="Text1" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 60px">Remarks</TD>
									<TD><INPUT class="InputText" id="txtRemarks" style="WIDTH: 264px; HEIGHT: 20px" type="text"
											maxLength="50" size="38" name="Text1" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 60px; HEIGHT: 21px">Pin Codes</TD>
									<TD style="HEIGHT: 21px"><TEXTAREA id="txtPinCodeList" style="WIDTH: 260px; HEIGHT: 32px" name="txtPinCodeList" rows="2"
											cols="30" runat="server"></TEXTAREA>
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 60px"></TD>
									<TD align="right"><INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
											onclick="ClearDetails()" type="button" value="New" name="Submit1"> <INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
											onclick="return ValidateEntry();" type="submit" value="Save" runat="server">
										<INPUT class="inputbutton" id="cmdUpdate" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="u" onclick="return ValidateEntry();" type="submit" value="Update" name="Submit1"
											runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top">
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 52px"
								cellSpacing="1" cellPadding="1" width="100%" border="1">
								<TR>
									<TD style="WIDTH: 106px; HEIGHT: 7px">Courier Code</TD>
									<TD style="WIDTH: 137px; HEIGHT: 7px"><input type="text" name="txtCourierCode" id="txtCourierCode" runat="server" style="WIDTH: 103px; HEIGHT: 20px"
											maxLength="4" size="11"></TD>
									<td style="WIDTH: 110px; HEIGHT: 7px">Courier Name</td>
									<td style="WIDTH: 133px; HEIGHT: 7px"><input type="text" id="txtSerCourierName" name="txtCourierName" runat="server" style="WIDTH: 132px; HEIGHT: 20px"
											maxLength="31" size="16"></td>
								</TR>
								<tr>
									<td colspan="4" align="right">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
										&nbsp; <input type="button" name="cmdSearch" id="cmdSearch" runat="server" class="InputButton"
											value="Search" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"> <INPUT class="inputbutton" id="cmdClearSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="ClearSearchDetails()" type="button" value="Clear" name="cmdClearSearch">
									</td>
								</tr>
								<TR>
									<TD style="WIDTH: 472px; HEIGHT: 3px" align="left" colSpan="4">
										<asp:button id="cmdFirst" accessKey="{" designtimesp="5680" runat="server" CssClass="InputButton"
											Width="20px" Height="20px" Text="<<"></asp:button>
										<asp:button id="cmdPrev" accessKey="<" runat="server" CssClass="InputButton" Width="20px" Height="20px"
											Text="<"></asp:button>&nbsp;Page&nbsp;
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
										of&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;&nbsp;
										<asp:button id="cmdNext" accessKey=">" runat="server" CssClass="InputButton" Width="20px" Height="20px"
											Text=">"></asp:button>
										<asp:button id="cmdLast" accessKey="}" designtimesp="5685" runat="server" CssClass="InputButton"
											Width="20px" Height="20px" Text=">>"></asp:button></TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:xml id="XmlCouerierDetails" runat="server" TransformSource="css/Couerier_Master.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
