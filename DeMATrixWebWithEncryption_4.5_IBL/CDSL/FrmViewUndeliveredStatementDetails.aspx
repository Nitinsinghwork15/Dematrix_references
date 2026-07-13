<%@ Page language="c#" Codebehind="FrmViewUndeliveredStatementDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FrmViewUndeliveredStatementDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FrmViewUndeliveredStatementDetails</title>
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
		<SCRIPT language="javascript">
		
			function body_OnLoad()
			{	
				document.all("txtFromDPID").readOnly = true;		
				document.all("txtToDPID").readOnly = true;						
			}
			
			function addhandlers(f)
			{			
				for(var i = 0; i < f.length; i++)
				{
					var e = f[i];  
					if (e.name == "txtFromClientID" || e.name == "txtToClientId" || e.name =="txtStmtYear" ||e.name == "txtNoOfUndeliveredStmts" )
					{   				
						e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
					}					
					else
					{						
					}																
				}      
				return true ;
			}					
			
			function cmdClear_OnClick()
			{
				document.all("txtFromClientID").value = "";
				document.all("txtToClientId").value = "";
				document.all("txtStmtYear").value = "";
				document.all("txtNoOfUndeliveredStmts").value = "";	
				document.all("cmdViewDetails").disabled=true;		
				document.all("trPaging").style.display="none";	
				document.all("trxmlViewUndelieverdStmtDtls").style.display="none";				
				
				document.all("lstActionStatus").selectedIndex = 0;
				document.all("lstDispatchMode").selectedIndex = 0;
				document.all("lstFollowupStatus").selectedIndex = 0;
				document.all("lstInvoiceMonth").selectedIndex = 0;				
				document.all("lstStmtType").selectedIndex = 0;
			}			
			function cmdSearch_OnClick()
			{			   
				var sError= "";									
				if(document.all("txtStmtYear").value != "")
				{
					if(document.all("txtStmtYear").value.length < 4 || parseInt(document.all("txtStmtYear").value) == 0)
					{
						sError = sError + "Enter Valid Year.\n";		
					}
					else
					{
						if(document.all("lstInvoiceMonth").value == "0")
						{
							sError = sError + "Select Statement month from the list.\n";		
						}
					}
				}				
				if(document.all("txtFromClientID").value.trim() !="") 
				{			
				
					if(document.all("txtFromClientID").value.length < 8 || parseInt(document.all("txtFromClientID").value) == 0) 
					{
						sError = sError + "Enter Valid From ClientID.\n";		
					}					
					if(document.all("txtToClientId").value.trim() =="") 
					{
						sError = sError + "Enter Valid ClientID Range.\n";		
					}
				}	
				if(document.all("txtToClientId").value.trim() !="") 
				{		
					if(document.all("txtToClientId").value.length < 8 || parseInt(document.all("txtToClientId").value) == 0) 
					{
						sError = sError + "Enter Valid To ClientID.\n";		
					}	
					if(document.all("txtFromClientID").value.trim() =="") 
					{
						sError = sError + "Enter Valid ClientID Range.\n";		
					}
				}									
				if(sError != "")
				{
					alert(sError);
					return false;
				}							
				return true;			
			}
			
			function cmdGetFromClient_OnClick()
			{				
				var retVal; 
				var oArg = new Object();	
				oArg.AcctType="All";			
				retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
				if (retVal != null)
				{				
					document.all("txtFromClientID").value=retVal.ClientId.substring(8,16);
					document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
				}
				return;
			}	
			function cmdGetToClient_OnClick()
			{
				var retVal; 
				var oArg = new Object();	
				oArg.AcctType="All";			
				retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
				if (retVal != null)
				{
					document.all("txtToClientId").value=retVal.ClientId.substring(8,16);					
				}
				return;
			}					
		</SCRIPT>
	</HEAD>
	<body onload="InitializeMenuArea(); addhandlers(document.all); body_OnLoad();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="FrmViewUndeliveredStatementDetails" method="post" runat="server">
				<table width="100%">
					<tr>
						<td width="100%" colSpan="2"><asp:label id="lblTitle" tabIndex="45" runat="server" Width="100%" CssClass="pagetitle">View Undelivered Statement Details</asp:label></td>
					</tr>
					<tr>
						<td>
							<table width="100%"  style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid">
								<tr>
									<td colSpan="6"><asp:label id="lblMessage" tabIndex="28" runat="server" Width="100%" ForeColor="Red"></asp:label></td>
								</tr>
								<tr>
									<td align="left">Statement&nbsp;Month&nbsp;&nbsp;
									</td>
									<TD align="left"><SELECT id="lstInvoiceMonth" style="WIDTH: 60px; HEIGHT: 17px" tabIndex="1" name="cboStatus"
											runat="server">
											<OPTION value="0" selected>Select</OPTION>
											<OPTION value="1">Jan</OPTION>
											<OPTION value="2">Feb</OPTION>
											<OPTION value="3">Mar</OPTION>
											<OPTION value="4">Apr</OPTION>
											<OPTION value="5">May</OPTION>
											<OPTION value="6">Jun</OPTION>
											<OPTION value="7">Jul</OPTION>
											<OPTION value="8">Aug</OPTION>
											<OPTION value="9">Sep</OPTION>
											<OPTION value="10">Oct</OPTION>
											<OPTION value="11">Nov</OPTION>
											<OPTION value="12">Dec</OPTION>
										</SELECT>&nbsp;<INPUT class="inputtext" id="txtStmtYear" style="WIDTH: 56px; HEIGHT: 20px" tabIndex="1"
											type="text" maxLength="4" size="4" name="Text2" runat="server"></TD>
									<TD align="left">Type</TD>
									<TD align="left"><SELECT id="lstStmtType" style="WIDTH: 130px" tabIndex="2" name="cboStatus" runat="server">
											<OPTION value="0" selected>All</OPTION>
											<OPTION value="1">Transaction</OPTION>
											<OPTION value="2">Holding</OPTION>
										</SELECT></TD>
									<td align="left">Dispatch Mode</td>
									<td align="left"><SELECT id="lstDispatchMode" style="WIDTH: 95px" tabIndex="3" name="cboStatus" runat="server">
											<option value="" selected>All</option>
											<option value="P">Physical</option>
											<option value="E">Email</option>
										</SELECT>
									</td>
								</tr>
								<tr>
									<td align="left">Client Id</td>
									<TD align="left"><INPUT class="inputtext" id="txtFromDPID" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="3"
											readOnly type="text" maxLength="8" size="5" name="txtFromDPID" runat="server">&nbsp;<INPUT class="inputtext" id="txtFromClientID" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="4"
											type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId');" size="12" name="txtClientID" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdGetFromClient" onclick="cmdGetFromClient_OnClick();"
											tabIndex="5" type="button" size="20" value="..." name="Button1"></TD>
									<TD align="left">To&nbsp;&nbsp;</TD>
									<TD align="left"><INPUT class="inputtext" id="txtToDPID" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="6"
											readOnly type="text" maxLength="8" size="5" name="txtToDPID" runat="server">&nbsp;<INPUT class="inputtext" id="txtToClientId" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="6"
											type="text" maxLength="8" size="11" name="Text1" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdGetToClient" onclick="cmdGetToClient_OnClick();" tabIndex="7"
											type="button" value="..." name="Button1"></TD>
									<td align="left" rowspan="2">No. Of Undelivered Statements &gt;=</td>
									<td align="left" rowspan="2"><INPUT class="inputtext" id="txtNoOfUndeliveredStmts" style="WIDTH: 56px; HEIGHT: 20px"
											tabIndex="8" type="text" maxLength="2" size="4" name="Text2" runat="server"></td>
								</tr>
								<tr>
									<td align="left">Follow up Status&nbsp;&nbsp;&nbsp;&nbsp;</td>
									<TD align="left"><SELECT id="lstFollowupStatus" style="WIDTH: 115px" tabIndex="9" name="lstFollowupStatus"
											runat="server">
											<OPTION value="" selected>All</OPTION>
											<OPTION value="D">Done</OPTION>
											<OPTION value="P">Pending For Followup</OPTION>
										</SELECT></TD>
									<TD align="left">Action Status</TD>
									<TD align="left"><SELECT id="lstActionStatus" style="WIDTH: 104px" tabIndex="10" name="lstActionStatus" runat="server">
											<OPTION value="A" selected>All</OPTION>
											<OPTION value="Y">Yes</OPTION>
											<OPTION value="N">No</OPTION>
										</SELECT></TD>
								</tr>
								<tr>
									<td align="right" colSpan="6" rowSpan="1">&nbsp;&nbsp;&nbsp;&nbsp;<INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdSearch_OnClick();"
											tabIndex="11" type="submit" value="Search" name="cmdSearch" runat="server"> <INPUT class="inputbutton" id="cmdClear" style="WIDTH: 88px; HEIGHT: 20px" accessKey="c"
											onclick="cmdClear_OnClick();" tabIndex="12" type="button" value="Clear" name="Button1" runat="server">
										<INPUT class="inputbutton" id="cmdViewDetails" style="WIDTH: 88px; HEIGHT: 20px" disabled
											tabIndex="13" type="submit" value="View Details" name="cmdViewDetails" runat="server"></td>
								</tr>
							</table>
						</td>
					</tr>
					<tr id="trPaging" runat="server">
						<td align="left" colSpan="2"><INPUT class="inputbutton" id="cmdFirst" style="WIDTH: 25px; HEIGHT: 20px" tabIndex="14"
								type="button" value="<<" name="cmdFirst" runat="server"> <INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 25px; HEIGHT: 20px" tabIndex="15"
								type="button" value="<" name="cmdPrev" runat="server">&nbsp;Page
							<asp:label id="currentpg" tabIndex="25" runat="server" Width="16px">1</asp:label>&nbsp;Of
							<asp:label id="TotalPg" tabIndex="26" runat="server" Width="23px">1</asp:label><INPUT class="inputbutton" id="cmdNext" style="WIDTH: 25px; HEIGHT: 20px" tabIndex="16"
								type="button" value=">" name="cmdNext" runat="server"> <INPUT class="inputbutton" id="cmdLast" style="WIDTH: 25px; HEIGHT: 20px" tabIndex="17"
								type="button" value=">>" name="cmdLast" runat="server">
							<asp:label id="lblReocrds" runat="server" Width="368px"></asp:label>&nbsp;<INPUT id="hdnClientId" style="WIDTH: 10px; HEIGHT: 19px" type="hidden" size="1" runat="server"><INPUT id="hdnRefRejId" style="WIDTH: 10px; HEIGHT: 19px" type="hidden" size="1" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
					</tr>
					<tr id="trxmlViewUndelieverdStmtDtls" runat="server">
						<td colSpan="2"><asp:xml id="xmlViewUndelieverdStmtDtls" runat="server" TransformSource="css/ViewUndeliveredStatementClients.xslt"></asp:xml></td>
					</tr>
				</table>
			</form>
		</DIV>
	</body>
</HTML>
