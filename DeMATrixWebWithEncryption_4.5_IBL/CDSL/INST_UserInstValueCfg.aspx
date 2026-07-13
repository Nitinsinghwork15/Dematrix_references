<%@ Page language="c#" Codebehind="INST_UserInstValueCfg.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.INST_UserInstValueCfg" %>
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
		<SCRIPT language="Javascript" src="scripts/INST_UserInstValueCfg.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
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

		function cmdClear_onClick()
		{
			document.all("txtSUserId").value="";
			document.all("lstSInstructionCode").selectedIndex = 0
		}
		function cmdUserSearch1Onclick()
		{
			var retVal;
			retVal = window.showModalDialog("../Core/frameUserList.htm"); 
			if(retVal == null)
				return;
			document.all("txtUserId").value=retVal.UserId;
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
		
		function cmdUserSearchOnclick()
		{
	  		var retVal;
			retVal = window.showModalDialog("../Core/frameUserList.htm"); 	
			if(retVal == null)
			return;	
			document.all("txtSUserId").value=retVal.UserId;
		}
		function newOnclick()
		{	
		document.all("pnlUserInstMap").style.display = "block";			
		document.all("pnlUserInstDisplay").style.display = "none";				
		}	
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);">
		<form id="INST_UserInstValueCfg" method="post" runat="server">
			<TABLE id="Table3" style="Z-INDEX: 101; LEFT: 45px; WIDTH: 685px; POSITION: absolute; TOP: 10px; HEIGHT: 371px"
				cellSpacing="1" cellPadding="1" width="685" border="0">
				<TR>
					<TD vAlign="top" align="left">
						<asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle">User Instruction Config</asp:label></TD>
					<TD vAlign="top" align="left">
						<asp:label id="lblMsg" runat="server" Height="20" ForeColor="Red" Width="99px"></asp:label></TD>
				</TR>
				<TR>
					<TD vAlign="top" align="left">
						<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="1">
							<TR>
								<TD style="WIDTH: 256px" colSpan="4"></TD>
							</TR>
							<TR>
								<TD>Inst Code &nbsp;
								</TD>
								<TD style="WIDTH: 154px">
									<P align="left"><SELECT id="lstSInstructionCode" style="WIDTH: 138px" name="lstInstructionCode" runat="server">
											<OPTION selected></OPTION>
										</SELECT></P>
								</TD>
								<TD>User ID&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
								</TD>
								<TD><INPUT class="inputText" id="txtSUserId" style="HEIGHT: 20px" type="text" name="Text1"
										runat="server">&nbsp;<INPUT class="InputButton" id="cmdUserSearch" style="HEIGHT: 20px" onclick="cmdUserSearchOnclick()"
										type="button" value="..."></TD>
							</TR>
							<TR>
								<TD></TD>
								<TD style="WIDTH: 154px">
									<P align="left">&nbsp;</P>
								</TD>
								<TD></TD>
								<TD>
									<P align="right"><INPUT class="inputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
											value="Search" name="cmdSearch" runat="server" accessKey="E" onclick="return cmdSearch_onClick();">&nbsp;
										<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></P>
								</TD>
							</TR>
						</TABLE>
						<TABLE id="pnlUserInstDisplay" style="WIDTH: 403px; HEIGHT: 261px" cellSpacing="1" cellPadding="1"
							width="403" border="0" runat="server">
							<TR>
								<TD vAlign="top" align="right" colSpan="3">
									<DIV style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; OVERFLOW: auto; BORDER-LEFT: #000000 1px solid; WIDTH: 100.32%; BORDER-BOTTOM: #000000 1px solid; HEIGHT: 202px"><asp:xml id="XmlUserInstDetails" runat="server" TransformSource="css/INST_UserInstValueCfg.xslt"></asp:xml>
										<P></P>
									</DIV>
									<INPUT class="inputButton" id="cmdSaveUserInstValue" style="WIDTH: 80px; HEIGHT: 20px"
										type="submit" value="Update" runat="server" onclick="return validateUpdateValues();"
										accessKey="U">
									<P></P>
								</TD>
							</TR>
							<TR>
								<TD colSpan="3">
									<P align="right">&nbsp;</P>
								</TD>
							</TR>
						</TABLE>
					</TD>
					<TD vAlign="top" align="left">
						<TABLE id="pnlUserInstMap" style="WIDTH: 269px; HEIGHT: 118px" cellSpacing="1" cellPadding="1"
							width="269" border="1" runat="server">
							<TR>
								<TD colSpan="3"><STRONG>New Entry</STRONG></TD>
							</TR>
							<TR>
								<TD>Instruction</TD>
								<TD colSpan="2">
									<P align="left" style="COLOR: red"><SELECT id="lstInstructionCode" style="WIDTH: 136px" name="lstInstructionCode" runat="server">
											<OPTION selected></OPTION>
										</SELECT>&nbsp;*</P>
								</TD>
							</TR>
							<TR>
								<TD>User ID</TD>
								<TD colSpan="2">
									<P align="left" style="COLOR: red"><INPUT class="inputText" id="txtUserId" style="HEIGHT: 20px" type="text" name="Text4" runat="server">&nbsp;
										<INPUT class="InputButton" id="cmdUserSearch1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdUserSearch1Onclick()"
											type="button" value="..." name="cmdUserSearch1">&nbsp;*</P>
								</TD>
							</TR>
							<TR>
								<TD>Value
								</TD>
								<TD colSpan="2">
									<P align="left" style="COLOR: red"><INPUT class="inputText" id="txtValue" style="WIDTH: 135px; HEIGHT: 20px" type="text" size="17"
											name="Text1" runat="server" maxLength="10">&nbsp;*</P>
								</TD>
							</TR>
							<TR>
								<TD align="right" colSpan="3">&nbsp; <INPUT class="inputButton" id="cmdSaveUserInstMap" style="WIDTH: 80px; HEIGHT: 20px" onclick="return ValidateNewEntry();"
										type="submit" value="Save" runat="server" accessKey="S"></TD>
							</TR>
						</TABLE>
					</TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
