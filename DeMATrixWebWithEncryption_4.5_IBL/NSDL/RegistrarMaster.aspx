<%@ Page language="c#" Codebehind="RegistrarMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.RegistrarMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>POAMaster</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{	
			var e = f[i];
			if(e.tagName.toUpperCase() != "INPUT")
			{
			continue;
			}     
		          
			else if (e.name=="txtTelNo" || e.name=="txtFax" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
				continue;
			}   		
			else if (e.name=="txtAddress" ||e.name=="txtAddress1" )
			{
				var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
				e.onkeypress = new Function ("eventHandler('ADDRESS','"+genericMask +"');") ;
				continue;
			} 
			else if (e.name=="txtIsin")
			{
				var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
				e.onkeypress = new Function ("eventHandler('STRING1','"+genericMask +"');") ;
				continue;
			}     
			else if (e.name=="txtEmailId1" || e.name=="txtEmailId2" )
			{
				var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
				e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
				if(e.name == "txtEmail1")
					e.onblur = new Function ("ValidateEmailId(document.all('txtEmailId1'),document.all('txtEmailId1').value)");
				if(e.name == "txtEmail2")
					e.onblur = new Function ("ValidateEmailId(document.all('txtEmailId2'),document.all('txtEmailId2').value)");
				continue;
			}     
			      
			else if (e.name=="txtName" || e.name=="txtRegistrar") 
			{
				var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
				e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
				continue;
			} 
	 
		}
}
function ValidateEmailId(Ctrl,sEmailId)
{
	//ErrorHandlerPageName = "NSDL/Scripts/CMAccnt.js";
	//ErrorHandlerFunctionName = "ValidateEmailId";

	if(sEmailId.length ==0)
		return;
	
	if(	(sEmailId.indexOf("@") == 0)||
		(sEmailId.indexOf("@") < 0)||
		(sEmailId.indexOf(".") < 0)||
		(sEmailId.indexOf("@@") >= 0)||
		(sEmailId.indexOf("@.") >= 0)||
		(sEmailId.indexOf(".@") >= 0)||
		(sEmailId.indexOf("..") >= 0)||
		(sEmailId.indexOf("_@") >= 0)||
		(sEmailId.indexOf("@_") >= 0)||
		(sEmailId.indexOf("_.") >= 0)||
		(sEmailId.indexOf("._") >= 0)||
		(sEmailId.indexOf("__") >= 0) ||
		(sEmailId.indexOf("#") > 0) || (sEmailId.indexOf("~") > 0)|| (sEmailId.indexOf("`") > 0) ||
		(sEmailId.indexOf("!") > 0) || (sEmailId.indexOf("$") > 0)|| (sEmailId.indexOf("%") > 0) ||
		(sEmailId.indexOf("^") > 0) || (sEmailId.indexOf("&") > 0)|| (sEmailId.indexOf("*") > 0) ||
		(sEmailId.indexOf("(") > 0) || (sEmailId.indexOf(")") > 0)|| (sEmailId.indexOf("[") > 0) ||
		(sEmailId.indexOf("{") > 0) || (sEmailId.indexOf("}") > 0)|| (sEmailId.indexOf("]") > 0) ||
		(sEmailId.indexOf(",") > 0) || (sEmailId.indexOf(";") > 0)|| (sEmailId.indexOf(":") > 0) ||
		(sEmailId.indexOf("'") > 0) || (sEmailId.indexOf("?") > 0)|| (sEmailId.indexOf("/") > 0) ||
		(sEmailId.indexOf("+") > 0) || (sEmailId.indexOf("=") > 0)|| (sEmailId.indexOf("|") > 0) ||
		(sEmailId.indexOf("\\") > 0) || (sEmailId.indexOf("<") > 0)|| (sEmailId.indexOf(">") > 0) 
		)
	{
		alert("Invalid Email Id");
		Ctrl.focus();
		return;
	}
	
	var FirstOccur = sEmailId.indexOf("@");
	var LastOccur = sEmailId.lastIndexOf("@");

	if(FirstOccur != LastOccur)
		{
		alert("Invalide Email Id");
		Ctrl.focus();
		return;
	}
	
	var LastDOTOccur = sEmailId.lastIndexOf(".");
	var LastATOccur = sEmailId.lastIndexOf("@");
	
	if (((LastDOTOccur + 1)== sEmailId.length) ||
		((LastATOccur + 1) == sEmailId.length))
	{
		alert("Invalid Email Id");
		Ctrl.focus();
	}
	if(sEmailId.indexOf(".") == 0)
	{
		alert("Invalid Email Id, Email id should not start with dot.");			
		Ctrl.focus();
	}
	else if(sEmailId.indexOf(" ", 0) > 0)
	{
		alert("Invalid Email Id, Space(s) are not allowed");			
		Ctrl.focus();
	}
	return;
}

		 function cmdClear_onClick()
		 {
		  document.all("txtCode").value = "";
		  document.all("txtCode").readOnly= false;
		  document.all("txtCode").focus();
		  document.all("txtCompanyName").value = "";
		  document.all("txtIsin").value = "";
		  document.all("txtDPid").value = "";
		  document.all("txtRegistrar").value = "";
		  document.all("txtPersonIncharge").value = "";
		  document.all("txtDesignation").value = "";
		  document.all("txtName").value = "";
		  document.all("txtAddress").value = "";
		  document.all("txtAddress1").value = "";
		  document.all("txtAddress2").value = "";
		  document.all("txtAddress3").value = "";
		  document.all("txtAddress4").value = "";
		  document.all("txtFax").value = "";
		  document.all("txtTelNo").value = "";
		  document.all("txtEmailId1").value = "";
		  document.all("txtEmailId2").value = "";
		  document.all("txtRemarks").value = "";
		  document.all("chkStopService").checked = false;
		  document.all("cmdUpdate").style.display = "none";
		  document.all("cmdDelete").style.display = "none";
		  document.all("cmdSave").style.display = "inline";
		  
		 }
		 
		 function Validate()
		 {
		 var Error;
		  Error  = "";
		  if(document.all("txtCode").value == "")
		  {
		   Error = Error + "Insert Code\n"
		  }		  
		  if(document.all("txtCompanyName").value =="")
		  {
		   Error = Error + "Insert Company Name \n"
		  }
		   if(document.all("txtIsin").value =="")
		  {
		   Error = Error + "Insert ISIN \n"
		  }
		   if(document.all("txtDPid").value =="")
		  {
		   Error = Error + "Insert BP ID \n"
		  }
		   if(document.all("txtRegistrar").value =="")
		  {
		   Error = Error + "Insert Registrar \n"
		  }
		   if(document.all("txtPersonIncharge").value =="")
		  {
		   Error = Error + "Insert Person Incharge \n"
		  }
		   if(document.all("txtDesignation").value =="")
		  {
		   Error = Error + "Insert Designation \n"
		  }
		   if(document.all("txtName").value =="")
		  {
		   Error = Error + "Insert Resgistrar Name \n"
		  }
		  if(document.all("txtAddress").value =="" && document.all("txtAddress1").value =="" && document.all("txtAddress2").value =="" && document.all("txtAddress3").value =="" && document.all("txtAddress4").value =="")
		  {
		   Error = Error + "Insert Address \n"
		  }
		   if(document.all("txtTelNo").value =="")
		  {
		   Error = Error + "Insert Telephone No \n"
		  }
		   if(document.all("txtEmailId1").value =="" && document.all("txtEmailId1").value =="")
		  {
		   Error = Error + "Insert Email Id"
		  }
		  		  
		  if(Error =="")
		  {
		   return true;
		   }
		  else
		  {
		   alert(Error)
		   return false;
		  } 		  
		 }
		 
		 function SearchClear()
		 {
		  document.all("txtClientIdFrom").value = "";
		  document.all("txtISINFrom").value = "";
		  document.all("txtBPIdFrom").value = "";
		  document.all("txtCompanyNameSearch").value = "";
		  document.all("txtRegistrarNameSearch").value = "";	 
		 }
		 
		 function cmdDelete_onClick()
		 {
		 var flag;
		 flag = confirm("Do you want to Delete?")
		 if(flag == true)
		  return true;
		 else
		  return false; 
		 
		 }
		 		 		 
		 function SearchValidate()
		 {
		  if (document.all("txtClientIdFrom").value == "" && document.all("txtISINFrom").value == "" && document.all("txtBPIdFrom").value == "" && document.all("txtCompanyNameSearch").value == "" && document.all("txtRegistrarNameSearch").value == "")
		  {
		   alert("Enter into one of the Client Id \n,ISIN,BP ID,Company Name,Registrar Name");
		   return false;
		  }
		 return true;	  		   
		 }
		 
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers((document.all))">
		<DIV style="Z-INDEX: 101; LEFT: 50px; VISIBILITY: visible; WIDTH: 80%; POSITION: absolute; TOP: 10px; HEIGHT: 512px">
			<form id="POAMaster" method="post" runat="server">
				<TABLE cellSpacing="0" cellPadding="0" width="100%" border="1">
					<TR>
						<TD style="WIDTH: 432px">
							<TABLE width="100%">
								<TR>
									<TD colSpan="2"><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Height="20px" Width="328px" Font-Size="X-Small"
											Font-Bold="True">Registrar Master</asp:label></TD>
								</TR>
								<TR>
									<TD colSpan="2"><asp:label id="lblMessage" runat="server" CssClass="clsMsg" ForeColor="Red" WIDTH="352px"></asp:label></TD>
								</TR>
							</TABLE>
							<table id="pnlLable" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; HEIGHT: 436px"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<tr>
									<td style="WIDTH: 110px">Code</td>
									<td style="HEIGHT: 22px"><input class="InputText" id="txtCode" style="WIDTH: 96px; HEIGHT: 20px" type="text" maxLength="8"
											size="10" name="txtCode" runat="server"></td>
								</tr>
								<TR>
									<TD style="WIDTH: 110px; HEIGHT: 22px">Company Name</TD>
									<TD style="HEIGHT: 22px"><input class="InputText" id="txtCompanyName" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="256" size="39" name="txtCompanyName" runat="server">
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px; HEIGHT: 22px">ISIN</TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtIsin" style="WIDTH: 96px; HEIGHT: 20px" type="text" maxLength="12"
											size="10" name="txtIsin" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px; HEIGHT: 15px">BP ID</TD>
									<TD style="HEIGHT: 15px"><INPUT class="InputText" id="txtDPid" style="WIDTH: 96px; HEIGHT: 20px" type="text" maxLength="8"
											size="10" name="txtDPid" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px; HEIGHT: 21px">Registrar</TD>
									<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtRegistrar" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="136" size="44" name="txtRegistrar" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px; HEIGHT: 11px">Person Incharge</TD>
									<TD style="HEIGHT: 11px"><INPUT class="InputText" id="txtPersonIncharge" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="136" size="44" name="txtPersonIncharge" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px; HEIGHT: 21px">Designation</TD>
									<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtDesignation" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="136" size="44" name="txtDesignation" runat="server"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 18px" colSpan="2"><STRONG>Registrar Details</STRONG></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px; HEIGHT: 18px">Name</TD>
									<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtName" style="WIDTH: 300px; HEIGHT: 20px" type="text" maxLength="136"
											size="44" name="txtName" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px; HEIGHT: 18px">Address</TD>
									<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtAddress" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="100" size="44" name="txtAddress" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px"></TD>
									<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtAddress1" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="100" size="44" name="txtAddress1" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px"></TD>
									<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtAddress2" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="100" size="44" name="txtAddress2" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px"></TD>
									<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtAddress3" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="100" size="14" name="txtAddress3" runat="server"><INPUT class="InputText" id="txtAddress4" style="VISIBILITY: hidden; WIDTH: 116px; HEIGHT: 20px"
											type="text" maxLength="100" size="13" name="txtAddress4" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px; HEIGHT: 7px">Tel. No.&nbsp;and&nbsp;Fax</TD>
									<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtTelNo" style="WIDTH: 150px; HEIGHT: 20px" type="text" maxLength="100"
											size="18" name="txtTelNo" runat="server"><INPUT class="InputText" id="txtFax" style="WIDTH: 150px; HEIGHT: 20px" type="text" maxLength="100"
											size="26" name="txtFax" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px; HEIGHT: 3px">Email Id1</TD>
									<TD style="HEIGHT: 3px"><INPUT class="InputText" id="txtEmailId1" style="WIDTH: 300px" type="text" maxLength="256"
											size="26" name="txtEmailId1" runat="server">
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px; HEIGHT: 10px">Email Id2</TD>
									<TD style="HEIGHT: 10px"><INPUT class="InputText" id="txtEmailId2" style="WIDTH: 300px" type="text" maxLength="256"
											size="26" name="txtEmailId2" runat="server">
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px; HEIGHT: 10px">Remarks</TD>
									<TD style="HEIGHT: 10px"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="256" size="33" name="txtRemarks" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px; HEIGHT: 10px">Registrar has stop services&nbsp;</TD>
									<TD style="HEIGHT: 10px"><INPUT id="chkStopService" type="checkbox" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px"></TD>
									<TD></TD>
								</TR>
								<TR align="right">
									<TD colSpan="2"><input id="hdnLastPage" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnLastPage"
											runat="server"><input id="hdnTotalPage" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnTotalPage"
											runat="server"><input id="hdnCurrentPage" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnCurrentPage"
											runat="server"><input id="hdnSelType" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnSelType"
											runat="server"><BUTTON class="InputButton" id="cmdNew" style="WIDTH: 56px; HEIGHT: 20px" onclick="cmdClear_onClick();"
											type="button" runat="server" value="Search">New</BUTTON>&nbsp;<input class="InputButton" id="cmdSave" style="WIDTH: 56px; HEIGHT: 20px" onclick="return Validate();"
											type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<input class="InputButton" id="cmdUpdate" style="WIDTH: 56px; HEIGHT: 20px" onclick="return Validate();"
											type="submit" value="Update" name="cmdUpdate" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClear" style="WIDTH: 56px; HEIGHT: 20px" onclick="cmdClear_onClick();"
											type="button" runat="server" value="Search">Clear</BUTTON>&nbsp;<INPUT class="InputButton" id="cmdDelete" style="WIDTH: 56px; HEIGHT: 20px" onclick="return cmdDelete_onClick();"
											type="submit" value="Delete" name="cmdDelete" runat="server"></TD>
								</TR>
							</table>
						</TD>
						<TD>&nbsp;</TD>
						<TD vAlign="top">
							<table>
								<TR>
									<TD>&nbsp;</TD>
								</TR>
								<TR>
									<TD>&nbsp;</TD>
								</TR>
								<TR>
									<TD><STRONG>Search Details</STRONG></TD>
								</TR>
							</table>
							<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 328px; BORDER-BOTTOM: 1px solid; HEIGHT: 112px"
								cellSpacing="0" cellPadding="0" width="328" border="0">
								<TBODY>
									<TR>
										<TD></TD>
										<TD></TD>
										<TD></TD>
										<TD></TD>
									</TR>
									<TR>
										<TD>Code</TD>
										<TD><input class="inputText" id="txtClientIdFrom" style="WIDTH: 91px; HEIGHT: 20px" type="text"
												maxLength="8" size="9" name="txtClientIdFrom" runat="server">
										<TD>ISIN</TD>
										<TD>&nbsp;<INPUT class="inputText" id="txtISINFrom" style="WIDTH: 91px; HEIGHT: 20px" type="text"
												maxLength="12" size="9" name="txtISINFrom" runat="server">
										</TD>
									</TR>
									<TR>
										<TD>BP ID</TD>
										<TD><INPUT class="inputText" id="txtBPIdFrom" style="WIDTH: 91px; HEIGHT: 20px" type="text"
												maxLength="8" size="9" name="txtBPIdFrom" runat="server"></TD>
										<TD></TD>
										<TD></TD>
									</TR>
									<TR>
										<TD>Company Name</TD>
										<TD colSpan="3"><INPUT class="inputText" id="txtCompanyNameSearch" style="WIDTH: 212px; HEIGHT: 20px" type="text"
												maxLength="50" size="30" name="txtCompanyNameSearch" runat="server"></TD>
									</TR>
									<TR>
										<TD>Registrar Name</TD>
										<TD colSpan="3"><INPUT class="inputText" id="txtRegistrarNameSearch" style="WIDTH: 212px; HEIGHT: 20px"
												type="text" maxLength="50" size="30" name="txtRegistrarNameSearch" runat="server"></TD>
									</TR>
									<TR>
										<TD colSpan="4"></TD>
									</TR>
									<TR align="right">
										<TD align="right" colSpan="4"><input class="InputButton" id="cmdSearch" style="WIDTH: 56px; HEIGHT: 20px" onclick="return SearchValidate();"
												type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClear" style="WIDTH: 56px; HEIGHT: 20px" onclick="SearchClear();"
												type="button" runat="server" value="Clear">Clear</BUTTON>
										</TD>
									</TR>
								</TBODY>
							</table>
							<TABLE width="100%">
								<TR>
									<TD id="TD1" width="100%" colSpan="4" runat="server"><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<<" name="cmdFirst" runat="server">&nbsp;<INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<" name="cmdFirst" runat="server">
										<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label>&nbsp;<INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">" name="cmdNext" runat="server">&nbsp;<INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">>" name="cmdLast" runat="server">
										<asp:label id="lblTotalRecords" runat="server" Width="106px"></asp:label></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 100%">&nbsp;
										<asp:xml id="xmlRegistrarMaster" runat="server" TransformSource="css/RegistrarMaster.xslt"></asp:xml>&nbsp;
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
