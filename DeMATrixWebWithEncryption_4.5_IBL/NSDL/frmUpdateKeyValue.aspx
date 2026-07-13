<%@ Page language="c#" Codebehind="frmUpdateKeyValue.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmUpdateKeyValue" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmUpdateKeyValue</title>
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
	</HEAD>
	<BODY onload="InitializeMenuArea(); addhandlers(document.all)">
		<script>
		function IsRecordSelected()
		{
			/*var chkAuthFlag = 0;
			var chkMarkFlag = 0;
			var chkUnmarkFlag = 0;
			for(var i = 0; i < document.getElementsByName("chkAuthorise").length; i++)
			{
				if(document.getElementsByName("chkAuthorise").item(i).checked )
				{
					chkAuthFlag = 1;
					break;
				}	
				
			}
			for(var i = 0; i < document.getElementsByName("chkMark").length; i++)
			{
				if(document.getElementsByName("chkMark").item(i).checked )
				{
					chkMarkFlag = 1;
					break;
				}	
				
			}
			for(var i = 0; i < document.getElementsByName("chkUnmark").length; i++)
			{
				if(document.getElementsByName("chkUnmark").item(i).checked )
				{
					chkUnmarkFlag = 1;
					break;
				}	
				
			}
			if(chkAuthFlag == 0 && chkMarkFlag == 0 && chkUnmarkFlag == 0)
			{
				alert("Please select Records");
				return false;	
			}
			
			if(chkAuthFlag == 1)
			{
				if(document.all("hdnClientId").value != "")
				{
					if(document.all("hdnClientId").value == document.all("hdnSessionUserId").value)
					{
						alert("Maker and Checker can not be same.");
						return false;
					}
				}
			}*/
				return true;
		}
		function cmdSearch_Click()
		{
			/*var sError ="";
			if(document.all("txtClientId").value.length != 8)
			{
				sError = sError +"Please Enter 8 digit Client Id.\n";
			}
			if((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
			{
				sError = sError +"Please Enter Bill Period.\n";
			}
			if((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
			{
				var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
				if(!retValCompare)
				{
					sError = sError + "From Date is greater than To Date.\n";
				}
			}
		
			if ((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
			{
				sError = sError +"Enter valid Bill Period range.\n";
			}
			if ((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
			{
				sError = sError +"Enter valid Bill Period range.\n";
			}
			if(sError != "")
			{
				alert(sError);
				return false;
			}*/
			
			return true;
		}
		function cmdClearOnclick()
		{
			/*document.all("lstInstructionCode").selectedIndex = 0;
			document.all("txtClientId").value = "";
			document.all("txtTargetClientId").value = "";
			document.all("txtISINNo").value = "";
			document.all("txtTranctionNo").value = "";
			document.all("txtPledgeNo").value = "";
			document.all("txtFromDate").value = "dd/mm/yyyy";
			document.all("txtToDate").value = "dd/mm/yyyy";*/
		}
			function addhandlers(f)
			{
				for(var i = 0; i < f.length; i++)
				{
					var e = f[i];      
					
					/*if (e.name == "txtClientId" || e.name == "txtTargetClientId" || e.name == "txtTranctionNo" || e.name == "txtPledgeNo")
					{        
						e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
					}
					else  if (e.name == "txtFromDate" || e.name == "txtToDate")
					{        
						e.onkeydown = new Function("date_onkeydown();");								
					}
					else  if (e.name == "txtISINNo")
					{     
						e.onkeypress = new Function ("eventHandler('ISIN')");							
					}
					else
					{
						e.onkeypress = new Function ("eventHandler('STRING')") ;
					}*/
				}
			}
			
		function SelectAll()
		{
			for (var i=0;i<document.all.length;i++)
			{
				var e=document.all(i);
				if (e.name == 'chkBlockSlip')
				{
					e.checked=document.all("chkSelectAll").checked;
					
				}
			}
		}		
		
		
		</script>
		&nbsp;
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 97.41%; POSITION: absolute; TOP: 5px; HEIGHT: 145px">
			<form id="frmfrmUpdateKeyValue" method="post" runat="server">
				<table>
					<tr>
						<td>
							<P>
								<asp:label id="lbltitle" runat="server" Width="375px" CssClass="pagetitle">Update Key Value</asp:label></P>
							<P>
								<asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></P>
						</td>
					</tr>
					<tr id="trMarkNonBillableTxn" runat="server">
						<td>
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 752px; BORDER-BOTTOM: 1px solid; HEIGHT: 216px"
								cellSpacing="0" cellPadding="1" align="left" border="0">
								<TR>
									<TD style="HEIGHT: 26px" colSpan="5"><asp:button id="cmdFirst" runat="server" CssClass="InputButton" Width="24px" Text="<<" Height="18px"></asp:button>&nbsp;<asp:button id="cndPreve" runat="server" CssClass="InputButton" Width="24px" Text="<" Height="18px"></asp:button>&nbsp;Page
										<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>&nbsp;of&nbsp;
										<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;&nbsp;
										<asp:button id="cmdNext" runat="server" CssClass="Inputbutton" Width="26px" Text=">" Height="18px"></asp:button>&nbsp;<asp:button id="cmdLast" runat="server" CssClass="InputButton" Width="23px" Text=">>" Height="18px"></asp:button><INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT id="hdnClientId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="hdnClientId"
											runat="server"><INPUT id="txthdnDpmStatus" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
											size="1" name="txthdnDpmStatus" runat="server"><INPUT id="txthdnInstCode" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
											size="1" name="txthdnInstCode" runat="server"><INPUT id="hdnKeyValue" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text" size="1"
											name="hdnKeyValue" runat="server">
									</TD>
								</TR>
								<TR id="trNoRecords" runat="server">
									<TD id="tdNoRecords" style="HEIGHT: 26px" colSpan="5" runat="server"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 26px" colSpan="5">
										<DIV id="dUnusedSlips" style="WIDTH: 747px; HEIGHT: 112px"><asp:xml id="xmlUpdateKeyValue" runat="server" TransformSource="css/KeyValueDetails.xslt"></asp:xml></DIV>
									</TD>
								</TR>
								<TR>
									<TD align="right" colSpan="5" vAlign="top"><INPUT class="inputButton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
											onclick="return IsRecordSelected();" tabIndex="20" type="submit" value="Update" name="cmdUpdate" runat="server">
									</TD>
								</TR>
							</TABLE>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
	</BODY>
</HTML>
