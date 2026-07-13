<%@ Page language="c#" Codebehind="IFSCMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.IFSCMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>IFSCMaster</title>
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
		 function cmdClear_onClick()
		 {
		  document.all("txtIFSCCode").readOnly = false;
		  document.all("txtIFSCCode").value = "";
		  document.all("txtIFSCCode").focus();
		  document.all("txtBankName").value = "";
		  document.all("txtBankCode").value = "";
		  document.all("txtBranchName").value = "";
		  document.all("txtMICR").value = "";
		  document.all("txtAddress1").value = "";
		  document.all("txtAddress2").value = "";
		  document.all("txtAddress3").value = "";
		  document.all("txtAddress4").value = "";
		  document.all("txtPin").value = "";
		  document.all("ddlStatusCode").value = "1";
		  document.all("cmdUpdate").style.display = "none";
		  document.all("cmdDelete").style.display = "none";
		  document.all("cmdSave").style.display = "inline";
		  
		 }
		 
		 function Validate()
		 {
		  var Error;
		  Error  = "";
		  if(document.all("txtIFSCCode").value == "")
		  {
		   Error = Error + "Enter IFSC Code\n"
		  }	
		  else if (document.all("txtIFSCCode").value.length < 11)
		  {
			Error = Error + "Please enter IFSC code 11 characters long\n"
		  }	  
		  if(document.all("txtBankCode").value =="")
		  {
		   Error = Error + "Enter Bank Code \n"
		  }
		   if(document.all("txtBankName").value =="")
		  {
		   Error = Error + "Enter Bank Name \n"
		  }
		   if(document.all("txtBranchName").value =="")
		  {
		   Error = Error + "Enter Branch Name \n"
		  }
		   if(document.all("txtMICR").value =="")
		  {
		   Error = Error + "Enter MICR \n"
		  }
		  if(document.all("txtAddress1").value =="" && document.all("txtAddress2").value =="" && document.all("txtAddress3").value =="" && document.all("txtAddress4").value =="")
		  {
		   Error = Error + "Enter Address \n"
		  }
		   if(document.all("txtPin").value =="")
		  {
		   Error = Error + "Enter Pin No \n"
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
		  document.all("txtSearchIFSCCode").value = "";
		  document.all("txtSearchBankCode").value = "";
		  document.all("txtSearchBankName").value = "";
		  document.all("txtSearchBranchName").value = ""; 
		 }
		 
		 function cmdDelete_onClick()
		 {
		 var flag;
		 flag = confirm("Do you want to Delete?")
		 if(flag == true)
		 {
		  cmdClear_onClick();
		  return true;
		 }
		 else
		  return false; 
		 
		 }
		 	
		function addhandlers(f)
		{
		for(var i = 0; i < f.length; i++){
			var e = f[i];      
			// numbers  
			if (e.name == "txtPin" || e.name=="txtMICR" ) 
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')");	
			}  
			//else if(e.name == "txtClientName" || e.name == "txtGroupName")
			//{
			//	e.onkeypress = new Function ("eventHandler('STRING')");
			//}
		}
	 			return true ;
		}
		 		 
		 function SearchValidate()
		 {
		  if (document.all("txtSearchIFSCCode").value == "" && document.all("txtSearchBankCode").value == "" && document.all("txtSearchBankName").value == "" && document.all("txtSearchBranchName").value == "" )
		  {
		   alert("Please enter one of the search criteria");
		   return false;
		  }
		 return true;	  		   
		 }
		 
		</script>
</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);">
		<DIV style="Z-INDEX: 101; LEFT: 50px; VISIBILITY: visible; WIDTH: 96.61%; POSITION: absolute; TOP: 10px; HEIGHT: 448px">
			<form id="FRMIFSCMaster" method="post" runat="server">
				<TABLE style="WIDTH: 927px; HEIGHT: 432px; valign: top" cellSpacing="0" cellPadding="0"
					width="927" border="1">
					<TR>
						<TD style="WIDTH: 432px" vAlign="top">
							<TABLE width="100%">
								<TR>
									<TD colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" Width="328px"
											Height="20px" CssClass="pageTitle">IFSC Master</asp:label></TD>
								</TR>
								<TR>
									<TD colSpan="2"><asp:label id="lblMessage" runat="server" CssClass="clsMsg" WIDTH="352px" ForeColor="Red"></asp:label></TD>
								</TR>
							</TABLE>
							<table id="pnlLable" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 432px; BORDER-BOTTOM: 1px solid; HEIGHT: 272px"
								cellSpacing="0" cellPadding="0" width="432" border="0">
								<tr>
									<td style="WIDTH: 110px">IFSC Code</td>
									<td style="HEIGHT: 22px"><input class="InputText" id="txtIFSCCode" style="WIDTH: 88px; HEIGHT: 20px" type="text"
											maxLength="11" size="9" name="txtIFSCCode" runat="server"></td>
								</tr>
								<TR>
									<TD style="WIDTH: 110px; HEIGHT: 22px">Bank Code</TD>
									<TD style="HEIGHT: 22px"><input class="InputText" id="txtBankCode" style="WIDTH: 192px; HEIGHT: 20px" type="text"
											maxLength="20" size="26" name="txtBankCode" runat="server">
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px; HEIGHT: 22px">Bank Name</TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtBankName" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="135" size="44" name="txtBankName" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px; HEIGHT: 15px">Branch Name</TD>
									<TD style="HEIGHT: 15px"><INPUT class="InputText" id="txtBranchName" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="100" size="10" name="txtBranchName" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px; HEIGHT: 21px">MICR</TD>
									<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtMICR" style="WIDTH: 88px; HEIGHT: 20px" type="text" maxLength="9"
											size="8" name="txtMICR" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px">Address</TD>
									<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtAddress1" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="36" size="44" name="txtAddress1" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px"></TD>
									<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtAddress2" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="36" size="44" name="txtAddress2" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px"></TD>
									<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtAddress3" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="36" size="14" name="txtAddress3" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px"></TD>
									<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtAddress4" style="WIDTH: 300px; HEIGHT: 20px" type="text"
											maxLength="36" size="44" name="txtAddress4" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px; HEIGHT: 7px">PIN</TD>
									<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtPin" style="WIDTH: 88px; HEIGHT: 20px" type="text" maxLength="10"
											size="18" name="txtPin" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 109px; HEIGHT: 3px">Status Code</TD>
									<TD style="HEIGHT: 3px"><select id="ddlStatusCode" style="WIDTH: 88px" name="ddlStatusCode" runat="server">
											<option value="1" selected>Active</option>
										</select>
									</TD>
								</TR>
								<TR align="right">
									<TD colSpan="2"><input id="hdnLastPage" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnLastPage"
											runat="server"><input id="hdnTotalPage" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnTotalPage"
											runat="server"><input id="hdnCurrentPage" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnCurrentPage"
											runat="server"><input id="hdnSelType" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnSelType"
											runat="server"><BUTTON class="InputButton" id="cmdNew" style="WIDTH: 56px; HEIGHT: 20px" onclick="cmdClear_onClick();"
											type="button" runat="server" value="Search" accessKey="N">New</BUTTON>&nbsp;<input class="InputButton" id="cmdSave" style="WIDTH: 56px; HEIGHT: 20px" onclick="return Validate();"
											type="submit" value="Save" name="cmdSave" runat="server" accessKey="S">&nbsp;<input class="InputButton" id="cmdUpdate" style="WIDTH: 56px; HEIGHT: 20px" onclick="return Validate();"
											type="submit" value="Update" name="cmdUpdate" runat="server" accessKey="U">&nbsp;<BUTTON class="InputButton" id="cmdClear" style="WIDTH: 56px; HEIGHT: 20px" onclick="cmdClear_onClick();"
											type="button" runat="server" value="Search" accessKey="C">Clear</BUTTON>&nbsp;<INPUT class="InputButton" id="cmdDelete" style="WIDTH: 56px; HEIGHT: 20px" onclick="return cmdDelete_onClick();"
											type="submit" value="Delete" name="cmdDelete" runat="server" accessKey="D"></TD>
								</TR>
								<TR>
									<TD colSpan="2"></TD>
								</TR>
								<TR>
									<TD colSpan="2"></TD>
								</TR>
							</table>
						</TD>
						<TD>&nbsp;</TD>
						<TD vAlign="top">
							<table>
								<TR>
									<TD><STRONG>Search Details</STRONG></TD>
								</TR>
							</table>
							<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 407px; BORDER-BOTTOM: 1px solid; HEIGHT: 112px"
								cellSpacing="0" cellPadding="0" width="407" border="0">
								<TBODY>
									<TR>
										<TD>IFSC Code</TD>
										<TD><input class="inputText" id="txtSearchIFSCCode" style="WIDTH: 91px; HEIGHT: 20px" type="text"
												maxLength="11" size="9" name="txtSearchIFSCCode" runat="server">
										</TD>
									<TR>
										<TD>Bank Code</TD>
										<TD><INPUT class="inputText" id="txtSearchBankCode" style="WIDTH: 144px; HEIGHT: 20px" type="text"
												maxLength="20" size="18" name="txtSearchBankCode" runat="server"></TD>
									</TR>
									<TR>
										<TD>Bank Name</TD>
										<TD colSpan="3"><INPUT class="inputText" id="txtSearchBankName" style="WIDTH: 212px; HEIGHT: 20px" type="text"
												maxLength="135" size="30" name="txtSearchBankName" runat="server"></TD>
									</TR>
									<TR>
										<TD>Branch Name</TD>
										<TD colSpan="3"><INPUT class="inputText" id="txtSearchBranchName" style="WIDTH: 212px; HEIGHT: 20px" type="text"
												maxLength="100" size="30" name="txtSearchBranchName" runat="server"></TD>
									</TR>
									<TR>
										<TD colSpan="4"></TD>
									</TR>
									<TR align="right">
										<TD align="right" colSpan="4"><input class="InputButton" id="cmdSearch" style="WIDTH: 56px; HEIGHT: 20px" onclick="return SearchValidate();"
												type="submit" value="Search" name="cmdSearch" runat="server" accessKey="E">&nbsp;<BUTTON class="InputButton" id="cmdSearchClear" style="WIDTH: 56px; HEIGHT: 20px" onclick="SearchClear();"
												type="button" runat="server" value="Clear" accessKey="C">Clear</BUTTON>
										</TD>
									</TR>
								</TBODY>
							</table>
							<TABLE width="100%">
								<TR>
									<TD id="TD1" width="100%" colSpan="4" runat="server"><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<<" name="cmdFirst" runat="server">&nbsp;<INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<" name="cmdFirst" runat="server">
										<asp:label id="lblPageDetails" runat="server" Width="146px"></asp:label>&nbsp;<INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">" name="cmdNext" runat="server">&nbsp;<INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">>" name="cmdLast" runat="server">
										<asp:label id="lblTotalRecords" runat="server" Width="168px"></asp:label></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 100%">&nbsp;
										<asp:xml id="xmlIFSCMaster" runat="server" TransformSource="css/IFSCMaster.xslt"></asp:xml>&nbsp;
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
