<%@ Page language="c#" Codebehind="FrmViewUndeliveredStatementDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FrmViewUndeliveredStatementDetails" %>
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
					if(document.all("txtStmtYear").value.length < 4 || document.all("txtStmtYear").value =="0000")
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
					if(document.all("txtToClientId").value.trim() =="") 
					{
						sError = sError + "Please enter valid ClientID Range.\n";		
					}
				}
				if(document.all("txtToClientId").value.trim() !=""  && document.all("txtFromClientID").value.trim() =="") 
				{
						sError = sError + "Please enter valid ClientID Range.\n";						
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
				if(retVal == null)
				{
					return;
				}					
				document.all("txtFromClientID").value=retVal.ClientId;
			}	
			function cmdGetToClient_OnClick()
			{
				var retVal; 
				var oArg = new Object();
				oArg.AcctType="All";
				retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
				if(retVal == null)
				{
					return;
				}								
				document.all("txtToClientId").value=retVal.ClientId;
			}					
		</SCRIPT>
	</HEAD>
	<body onload="InitializeMenuArea(); addhandlers(document.all); body_OnLoad();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px; HEIGHT: 100%">
			<form id="FrmViewUndeliveredStatementDetails" method="post" runat="server">
				<table width="100%" border="1">
					<tr>
						<td width="100%" colSpan="2"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="100%" tabIndex="45">View Undelivered Statement Details</asp:label></td>
					</tr>
					<tr>
						<td>
							<table width="100%">
								<tr>
									<td colSpan="6"><asp:label id="lblMessage" runat="server" Width="100%" ForeColor="Red" tabIndex="28"></asp:label></td>
								</tr>
								<tr>
									<td align="left">Statement&nbsp;Month&nbsp;&nbsp;
									</td>
									<TD align="left">
										<SELECT id="lstInvoiceMonth" style="WIDTH: 60px; HEIGHT: 17px" tabIndex="1" name="cboStatus"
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
										</SELECT>&nbsp;<INPUT class="inputtext" id="txtStmtYear" style="WIDTH: 56px; HEIGHT: 20px" type="text"
											maxLength="4" size="4" name="Text2" runat="server" tabIndex="1"></TD>
									<TD align="left">Type</TD>
									<TD align="left"><SELECT id="lstStmtType" style="WIDTH: 130px" tabIndex="2" name="cboStatus" runat="server">
											<OPTION value="0" selected>All</OPTION>
											<OPTION value="1">Transaction</OPTION>
											<OPTION value="2">Holding</OPTION>
										</SELECT></TD>
									<td align="left">Dispatch Mode</td>
									<td align="left">
										<SELECT id="lstDispatchMode" style="WIDTH: 95px" tabIndex="3" name="cboStatus" runat="server">
											<option value="" selected>All</option>
											<option value="P">Physical</option>
											<option value="E">Email</option>
										</SELECT>
									</td>
								</tr>
								<tr>
									<td align="left">Client 
										Id&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
									</td>
									<TD align="left">
										<INPUT class="inputtext" id="txtFromClientID" style="WIDTH: 92px; HEIGHT: 20px" type="text"
											maxLength="8" size="12" onchange="CopyTo(this.value,'txtToClientId');" name="txtClientID"
											runat="server" tabIndex="4">&nbsp;<INPUT class="inputbutton" id="cmdGetFromClient" onclick="cmdGetFromClient_OnClick();"
											type="button" value="..." name="Button1" tabIndex="5"></TD>
									<TD align="left">To&nbsp;&nbsp;</TD>
									<TD align="left"><INPUT class="inputtext" id="txtToClientId" style="WIDTH: 105px; HEIGHT: 20px" type="text"
											maxLength="8" size="11" name="Text1" runat="server" tabIndex="6">&nbsp;<INPUT class="inputbutton" id="cmdGetToClient" onclick="cmdGetToClient_OnClick();" type="button"
											value="..." name="Button1" tabIndex="7"></TD>
									<td align="left">
										No. Of Undelivered&nbsp;&nbsp;</td>
									<td align="left">
										<INPUT class="inputtext" id="txtNoOfUndeliveredStmts" style="WIDTH: 56px; HEIGHT: 20px"
											type="text" maxLength="8" size="4" name="Text2" runat="server" tabIndex="8"></td>
								</tr>
								<tr>
									<td align="left">Follow up Status&nbsp;&nbsp;&nbsp;&nbsp;</td>
									<TD align="left">
										<SELECT id="lstFollowupStatus" style="WIDTH: 115px" tabIndex="9" name="lstFollowupStatus"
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
									<td align="left" colSpan="1" vAlign="top">Statements &gt;=</td>
								</tr>
								<tr>
									<td align="right" colSpan="6" rowSpan="1">
										<INPUT class="inputbutton" id="cmdSearch" onclick="return cmdSearch_OnClick();" style="WIDTH: 88px; HEIGHT: 20px"
											type="submit" value="Search" name="cmdSearch" runat="server" tabIndex="11"> <INPUT class="inputbutton" id="cmdClear" style="WIDTH: 88px; HEIGHT: 20px" onclick="cmdClear_OnClick();"
											type="button" value="Clear" name="Button1" runat="server" tabIndex="12" accessKey="c">
										<INPUT class="inputbutton" id="cmdViewDetails" type="submit" style="WIDTH: 88px; HEIGHT: 20px"
											value="View Details" name="cmdViewDetails" runat="server" disabled tabIndex="13"></td>
								</tr>
							</table>
						</td>
					</tr>
					<tr id="trPaging" runat="server">
						<td align="left" colSpan="2"><INPUT class="inputbutton" id="cmdFirst" style="WIDTH: 25px; HEIGHT: 20px" type="button"
								value="<<" name="cmdFirst" runat="server" tabIndex="14"> <INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 25px; HEIGHT: 20px" type="button"
								value="<" name="cmdPrev" runat="server" tabIndex="15">&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="16px" tabIndex="25">1</asp:label>
							&nbsp;Of
							<asp:label id="TotalPg" runat="server" Width="23px" tabIndex="26">1</asp:label>
							<INPUT class="inputbutton" id="cmdNext" style="WIDTH: 25px; HEIGHT: 20px" type="button"
								value=">" name="cmdNext" runat="server" tabIndex="16"> <INPUT class="inputbutton" id="cmdLast" style="WIDTH: 25px; HEIGHT: 20px" type="button"
								value=">>" name="cmdLast" runat="server" tabIndex="17">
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
