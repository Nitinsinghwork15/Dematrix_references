<%@ Page language="c#" Codebehind="INST_UserInstValueCfg.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_UserInstValueCfg" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>INST_UserInstValueCfg</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function cmdClear_onClick()
		{
			document.all("txtSUserId").value="";
			document.all("lstSInstructionCode").selectedIndex = 0
		}
function SearchUser2()
{
	var retVal;
	retVal = window.showModalDialog("../Core/frameUserList.htm"); 
	if(retVal == null)
		return;
	document.all("txtUserId").value=retVal.UserId;
}
function SearchUser1()
{
	var retVal;
	retVal = window.showModalDialog("../Core/frameUserList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtSUserId").value=retVal.UserId;
}


	function ValidateNewEntry()
	{
		var sErrors ="";
		var sUserId = trim(document.all("txtUserId").value);
		var sValue = trim(document.all("txtValue").value);
		if(sUserId.length == 0)
			sErrors = sErrors + "\n Missing User  Id";
		if(sValue.length == 0)
			sErrors = sErrors + "\n Missing Value";
			
		if(sErrors != "")
		{
		alert(sErrors);
		return false;
		}
		else
		{
		return true;
		}
	}
	function cmdSearch_onClick()
		{ 
			
		    var sUserId = "";
		    sUserId = document.all("txtSUserId").value;
		   	if(sUserId.length == 0)
			{
				alert("User ID is Required.");
				return false;
			}
			else
			{
				return true;
			}
		}
	
	function validateUpdateValues()
	{
	var sErrors ="";
	var eleValues = document.getElementsByName("VALUE");
		for(var i=0; i < eleValues.length; i++)
		{
			if(trim(eleValues(i).value).length == 0)
			{
			sErrors = "Invalid entry, one more more fields are blank";
			break;
			}
		}
		if(sErrors != "")
		{
		alert(sErrors);
		return false;
		}
		else
		{
		return true;
		}
	}
	
	
function addhandlers(f)
 {
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
            
		if (e.name == "txtValue" || e.name == "VALUE")
        {        
			e.onkeypress = new Function ("eventHandler('QUANTITY')") ;	
        }
        else if (e.name == "txtUserId")
		{        
			e.onkeypress = new Function ("eventHandler('SLIP')") ;	
		} 
		else if (e.name == "txtSUserId")
        {        
			e.onkeypress = new Function ("eventHandler('FILTER')") ;	
        }
		}		      
		 return true ;
}

	
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 0px"
			DESIGNTIMEDRAGDROP="1141">
			<TABLE width="100%" align="center">
				<form id="INST_UserInstValueCfg" method="post" runat="server">
			</TABLE>
			<table>
				<TR>
					<TD width="70%">
						<asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle">User Instruction Config</asp:label>
						<asp:label id="lblMsg" runat="server" Height="20" ForeColor="Red" Width="149px"></asp:label></TD>
					<TD></TD>
				</TR>
				<tr>
					<td valign="top">
						<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="1">
							<TR>
								<TD></TD>
								<TD></TD>
								<TD style="WIDTH: 48px"></TD>
								<TD></TD>
							</TR>
							<TR>
								<TD>Instrunction&nbsp;</TD>
								<TD><SELECT id="lstSInstructionCode" style="WIDTH: 156px" name="lstInstructionCode" runat="server">
										<OPTION selected></OPTION>
									</SELECT>
								</TD>
								<TD style="WIDTH: 48px">User ID</TD>
								<TD>
									<INPUT class="inputText" id="txtSUserId" style="HEIGHT: 20px" type="text" name="Text1"
										runat="server" maxLength="8"> <INPUT class="InputButton" id="cmdUserSearch" style="HEIGHT: 20px" onclick="SearchUser1()"
										type="button" value="..." name="cmdUserSearch">
								</TD>
							</TR>
							<TR>
								<TD></TD>
								<TD></TD>
								<TD style="WIDTH: 48px"></TD>
								<TD align="right">
									<INPUT class="inputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
										value="Search" name="cmdSearch" runat="server" accessKey="E" onclick="return cmdSearch_onClick();">
									<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
										type="button" value="Clear" name="cmdClear" onclick="cmdClear_onClick()">
								</TD>
							</TR>
						</TABLE>
					</td>
					<td valign="top" rowspan="2">
						<TABLE id="pnlUserInstMap" cellSpacing="1" cellPadding="1" width="100%" border="1" runat="server">
							<TR>
								<TD colspan="2"><b>New Entry</b></TD>
							</TR>
							<TR>
								<TD>Instruction</TD>
								<TD style="COLOR: red"><SELECT id="lstInstructionCode" style="WIDTH: 161px" name="lstInstructionCode" runat="server">
										<OPTION selected></OPTION>
									</SELECT>&nbsp;*
								</TD>
							</TR>
							<TR>
								<TD>User ID</TD>
								<TD style="COLOR: red">
									<INPUT class="inputText" id="txtUserId" style="HEIGHT: 20px" type="text" name="Text4" runat="server"
										maxLength="8"> <INPUT class="InputButton" id="Button1" style="HEIGHT: 20px" onclick="SearchUser2()" type="button"
										value="..." name="cmdUserSearch">&nbsp;*</TD>
							</TR>
							<TR>
								<TD>Value
								</TD>
								<TD style="COLOR: red">
									<INPUT class="inputText" id="txtValue" style="WIDTH: 135px; HEIGHT: 20px" type="text" size="17"
										name="Text1" runat="server" maxLength="10"> *
								</TD>
							</TR>
							<TR>
								<TD></TD>
								<TD align="right">
									<INPUT class="inputButton" id="cmdSaveUserInstMap" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
										value="Save" name="cmdSaveUserInstMap" runat="server" onclick="return ValidateNewEntry();"
										accessKey="S"></TD>
							</TR>
						</TABLE>
					</td>
				</tr>
				<tr>
					<td>
						<TABLE id="pnlUserInstDisplay" cellSpacing="1" cellPadding="1" width="100%" border="1"
							runat="server">
							<TR>
								<TD colSpan="3">
									<div style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 250px">
										<asp:xml id="XmlUserInstDetails" runat="server" TransformSource="css/INST_UserInstValueCfg.xslt"></asp:xml>
									</div>
								</TD>
							</TR>
							<TR>
								<TD colSpan="3" align="right">
									<INPUT class="inputButton" id="cmdSaveUserInstValue" style="WIDTH: 80px; HEIGHT: 20px"
										type="submit" value="Update" name="cmdSaveUserInstValue" runat="server" onclick="return validateUpdateValues();">
								</TD>
							</TR>
						</TABLE>
					</td>
				</tr>
			</table>
			</FORM></TABLE>
		</DIV>
	</body>
</HTML>
