<%@ Page language="c#" Codebehind="frmSlipConfirmReceipt.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmSlipConfirmReceipt" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmSlipConfirmReceipt</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
				function cmdSearchClientIDTo_Onclick()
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
			
				function cmdSearchClientID_Onclick()
				{
					var retVal; 
					var oArg = new Object();
					oArg.AcctType="All";
					retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
					if(retVal == null)
					{
						return;
					}	
					document.all("txtFromClientId").value=retVal.ClientId;
				}
				
				function cmdSearch_onClick()
				{	
					if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value != ""))
						{			
							if((document.all("txtFromClientId").value.trim().length < 8) || (document.all("txtToClientId").value.trim().length < 8))
							{
								alert("Enter 8 digits Client ID");
								return false;
							}
						}
					
					
					if(((document.all("txtFromBatchCode").value=="")&&(document.all("txtToBatchCode").value!=""))||((document.all("txtFromBatchCode").value!="")&&(document.all("txtToBatchCode").value=="")))
						{
							alert("From batch code and To batch code are mandatory fields.");
							document.all("pnlSearch").style["display"]="none"; 
							return false;
						}					
					else if(((document.all("txtFromClientId").value=="")&&(document.all("txtToClientId").value!=""))||((document.all("txtFromClientId").value!="")&&(document.all("txtToClientId").value=="")))
						{
							alert("From client id and To client id are mandatory fields.");
							document.all("pnlSearch").style["display"]="none"; 
							return false;							
						}	
					else if(((document.all("txtFromBook").value=="")&&(document.all("txtToBook").value!=""))||((document.all("txtFromBook").value!="")&&(document.all("txtToBook").value=="")))
						{
							alert("From slip no. and To slip no. are mandatory fields.");
							document.all("pnlSearch").style["display"]="none"; 
							return false;							
						}
						
					 else if(parseInt(document.all("txtFromClientId").value) > parseInt(document.all("txtToClientId").value ))
						{
							alert("From client Id should be less than To client id.");
							document.all("pnlSearch").style["display"]="none"; 
							return false;				
						}					
					else if(parseInt(document.all("txtFromBook").value) > parseInt(document.all("txtToBook").value) )
						{
							alert("From slip no. should be less than To slip no.");
							document.all("pnlSearch").style["display"]="none"; 
							return false;
						}
					else if(parseInt(document.all("txtFromBatchCode").value) > parseInt(document.all("txtToBatchCode").value))
						{
							alert("From batch no. should be less than To batch no.");
							document.all("pnlSearch").style["display"]="none"; 
							return false;
						}	
					else
						{
							return true;
						}
				}
				
				function SelectAll()
				{
					//alert("hi");
					for (var i=0;i<document.all.length;i++)
					{
						var e=document.all(i);
						if (e.name == 'chkConfirmSlip')
						{	
							e.checked=document.all("chkAllSlip").checked;							
						}
					}
				}
				
				function IsSlipSelected()
				{
					var chkFlag = 0;
					for(var i = 0; i < document.getElementsByName("chkConfirmSlip").length; i++)
					{
						if(document.getElementsByName("chkConfirmSlip").item(i).checked)
						{
							chkFlag = 1;
							break;
						}		
				
					}
				
					if(chkFlag == 0)
					{
						alert("Please select Slip(s) to be Confirmed.");
						return false;	
					}
						return true;
				}
				
				function cmdClear_onClick()
				{
					document.all("txtFromBatchCode").value="";
					document.all("txtToBatchCode").value="";
					document.all("txtToClientId").value="";
					document.all("txtFromClientId").value="";
					document.all("txtFromBook").value="";
					document.all("txtToBook").value="";
					document.all("cmbInstructionType").value="ALL";	
					document.all("cmbStatus").value="";	
					document.all("pnlSearch").style["display"]="none"; 													
				}
				
				function addhandlers(f)
				{
					for(var i = 0; i < f.length; i++)
					{
						var e = f[i];  
		         
						// numbers  
						if (e.name == "txtFromBatchCode" || e.name == "txtToBatchCode" || e.name == "txtFromClientId" || e.name == "txtToClientId" || e.name == "txtFromBook" || e.name == "txtToBook")
						{   
							e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
						}
						/*else if (e.name == "txtSlipSeries" )
						{        
							e.onkeypress = new Function ("eventHandler('FILTER')") ;	
						}
						else if (e.name == "txtFromDate" ||	e.name == "txtToDate" ||e.name == "txtFromExeDate" ||e.name == "txtToExeDate")
						{        
							e.onkeydown = new Function("date_onkeydown();");			
						}
						else if (e.name == "txtRcvDate")
						{        
							e.onkeydown = new Function("date_onkeydown();");								
						} 				      
						else if (e.name == "txtSearchRegistrarCode" )
						{
							e.onkeypress = new Function ("eventHandler('NUMBER')") ;				
						}*/
					}      
					return true ;
				}
		
		</script>
	</HEAD>
	<BODY onload="InitializeMenuArea();addhandlers(document.all);">
		<form id="SlipConfirmReciept" method="post" runat="server">
			<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 8px"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pageTitle"
					Width="413px">Confirm The Slip Inventory Received From Vendor</asp:label>
				<TABLE id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; BORDER-BOTTOM: black 1px solid"
					borderColor="white" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD style="WIDTH: 95px; HEIGHT: 14px"><asp:label id="lblMessage" runat="server" Width="112px" ForeColor="Red">lblMessage</asp:label></TD>
						<TD style="WIDTH: 270px; HEIGHT: 14px"></TD>
						<TD style="WIDTH: 136px; HEIGHT: 14px"></TD>
						<TD style="HEIGHT: 14px"></TD>
					</TR>
					<tr>
						<td style="WIDTH: 95px; HEIGHT: 19px">Batch No. From
						</td>
						<td style="WIDTH: 270px; HEIGHT: 20px"><INPUT class="InputText" id="txtFromBatchCode" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="1"
								onchange="CopyTo(this.value,'txtToBatchCode');" type="text" maxLength="9" size="8" name="txtFromBatchCode" runat="server"
								Height="20px" WIDTH="137">&nbsp; To <INPUT class="InputText" id="txtToBatchCode" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="2"
								type="text" maxLength="9" size="8" name="txtToBatchCode" runat="server" Height="20px" WIDTH="137">
						</td>
						<td style="WIDTH: 136px; HEIGHT: 20px">Client ID From
						</td>
						<td style="HEIGHT: 20px"><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="8" size="12" name="txtFromClientId" onchange="CopyTo(this.value,'txtToClientId');"
								runat="server" Height="20px" WIDTH="271px">&nbsp;<BUTTON class="InputButton" id="cmdClientID" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientID_Onclick();"
								name="cmd" type="button" runat="server" value="...">...</BUTTON> To <INPUT class="InputText" id="txtToClientId" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="8" size="12" name="txtToClientId" runat="server" Height="20px" WIDTH="271px">&nbsp;
							<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientIDTo_Onclick();"
								name="cmd" type="button" runat="server" value="...">...</BUTTON>
						</td>
					</tr>
					<tr>
						<td style="WIDTH: 95px">Slip&nbsp;No. From
						</td>
						<td style="WIDTH: 270px"><INPUT class="InputText" id="txtFromBook" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="15" size="13" name="txtFromBook" runat="server" Height="20px" onchange="CopyTo(this.value,'txtToBook');"
								WIDTH="271px">&nbsp; To <INPUT class="InputText" id="txtToBook" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="6"
								type="text" maxLength="15" size="13" name="txtToBook" runat="server" Height="20px" WIDTH="271px">
						</td>
						<td style="WIDTH: 136px">Instruction Type
						</td>
						<td><SELECT id="cmbInstructionType" style="WIDTH: 236px" tabIndex="7" name="cmbInstructionType"
								runat="server"></SELECT>
						</td>
					<tr>
						<td style="WIDTH: 95px; HEIGHT: 22px"></td>
						<td style="WIDTH: 270px; HEIGHT: 22px">&nbsp;
						</td>
						<td style="WIDTH: 136px; HEIGHT: 22px">Status</td>
						<td style="HEIGHT: 22px"><SELECT id="cmbStatus" style="WIDTH: 104px" tabIndex="6" name="cmbStatus" runat="server">
								<OPTION value="" selected>ALL</OPTION>
								<OPTION value="A">Accepted</OPTION>
								<OPTION value="E">Pending</OPTION>
								<OPTION value="R">Rejected</OPTION>
							</SELECT></td>
					<tr>
						<td style="WIDTH: 95px">&nbsp;
						</td>
						<td style="WIDTH: 270px">&nbsp;
						</td>
						<td style="WIDTH: 136px">&nbsp;
						</td>
						<td align="right"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 74px; HEIGHT: 20px" accessKey="S"
								onclick="return cmdSearch_onClick()" tabIndex="8" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="InputButton" id="cmdCancel" style="WIDTH: 72px; HEIGHT: 20px" accessKey="N"
								onclick="cmdClear_onClick()" tabIndex="9" type="button" value="Cancel" name="cmdCancel" runat="server">
						</td>
					</tr>
				</TABLE>
				<TABLE id="pnlSearch" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
					cellSpacing="0" cellPadding="0" width="100%" border="1" runat="server">
					<TR>
						<TD style="HEIGHT: 21px"><asp:button id="cmdFirst" tabIndex="10" runat="server" CssClass="InputButton" Width="20px" Height="20px"
								Text="<<"></asp:button>&nbsp;<asp:button id="CmdPrev" accessKey="," tabIndex="11" runat="server" CssClass="Inputbutton" Width="20px"
								Height="20px" Text="<" CausesValidation="False"></asp:button>&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;
							<asp:button id="cmdNext" accessKey="." tabIndex="12" runat="server" CssClass="Inputbutton" Width="20px"
								Height="20px" Text=">" CausesValidation="False"></asp:button>&nbsp;<asp:button id="cmdLast" accessKey="]" tabIndex="13" runat="server" CssClass="InputButton" Width="20px"
								Height="20px" Text=">>"></asp:button>&nbsp;
							<asp:label id="lblInstructionDetails" runat="server" Width="378px"></asp:label></TD>
					</TR>
					<TR>
						<TD><asp:xml id="XmlConfirmSlipInventory" runat="server" TransformSource="css/SlipConfirmReceipt.xslt"></asp:xml></TD>
					</TR>
					<tr>
						<td align="right"><INPUT class="inputbutton" id="cmdCofirm" style="WIDTH: 74px; HEIGHT: 20px" accessKey="C"
								onclick="return IsSlipSelected();" tabIndex="14" type="submit" value="Confirm" name="cmdCofirm" runat="server">
						</td>
					</tr>
				</TABLE>
			</DIV>
		</form>
	</BODY>
</HTML>
