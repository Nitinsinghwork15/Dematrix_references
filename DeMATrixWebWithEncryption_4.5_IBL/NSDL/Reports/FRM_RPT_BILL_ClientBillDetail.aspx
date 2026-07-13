<%@ Page language="c#" Codebehind="FRM_RPT_BILL_ClientBillDetail.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_BIL_ClientBillDetail" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_BILL_BrwisechrgSummary</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		
	
		function cmdAddClientsInBulk_onclick()
		{
			var sBulkClients = document.all("txtCopyClients").value;
			if(sBulkClients.length == 0)
			{
				alert("No Client data found.");
				return;
			}
			var sBUlkClientIDArray = sBulkClients.split("\n");
			var newoption;
			var sError = ""; 
			var sPresent;
			var sSpace;
			count=0;
			for(var i=0; i<sBUlkClientIDArray.length; i++)
			{
				if(document.all("lstClient").length<100)
				{
					if(count<100)
					{
						newoption = document.createElement("OPTION");
						newoption.text = sBUlkClientIDArray[i].substring(0,8);
						//alert(1);
						sPresent ="";
						sSpace="";
						for(var j=0; j<document.all("lstClient").length; j++)
						{
							if(document.all("lstClient")(j).text == sBUlkClientIDArray[i].substring(0,8))
							{
								sPresent = sBUlkClientIDArray[i].substring(0,8);
							}
						}
						
						for(var j=1; j<9; j++)
						{
							if(sBUlkClientIDArray[i].substring(0,j)== " ")
							{
								sSpace = "Y";
								sError = "Non numeric data excluded.";
							}
						}
						
						if(!isNaN(sBUlkClientIDArray[i].substring(0,8)))
							if(sSpace == "")
							{
								if(sPresent == "")
								{
									document.all("lstClient").add(newoption);
									count = count+1;
								}
							}	
						if(isNaN(sBUlkClientIDArray[i].substring(0,8)))
						{
							sError = "Non numeric data excluded.";
						}
					}
				}
			}
			if(sError != "")
			{
				alert(sError);
				//cmdRemoveAllClients_onclick();
				//document.all("lstClient").innerHTML="";
			}
		}
		function cmdClear_onClick()
		{
			document.all("txtFromDate").value = "dd/mm/yyyy";
			document.all("txtToDate").value = "dd/mm/yyyy";
			document.all("txtBranch").value =""
			document.all("txtClientId").value =""
			document.all("txtGroupId").value  =""
			document.all("txtScheme").value    =""
			document.all("txtFromClient").value    ="" 
			document.all("txtToClient").value    ="" 
			cmdRemoveAllClients_onclick();
			document.all("cmbBillType").selectedIndex=0;
			document.all("cmbClients").selectedIndex=0
			document.all("cmbReportType").selectedIndex=0
		}
		
	function cmdGroupSearch_onclick()
	{
	var oArg = null;
	var retVal = window.showModalDialog("../FrameGroupHelpList.htm",oArg);			
	if (retVal != null)
		{						
		document.getElementById("txtGroupId").value =  retVal.GroupId ;		
		}		
	}
	
	function configOnclick()
		{
					var oArg = new Object();
			var oArgType= new Object();	
			if(document.all("chkTextFile").checked)
			{					 								
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				oArg.printedStationary = document.all("hdnPrintedStny").value ;
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.DisplayType= document.all("DisplayType").value;							
												
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 100 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 100;
				oArg.leftMarginMax = 100;			
				
				oArg.bottomMarginMax = 100;											
				oArg.RightMarginMax = 100;
				oArg.bottomMarginMin = 0;											
				oArg.RightMarginMin =0;
								
				oArg.colPerLineMin = 80; 
				oArg.linesPerPageMin = 60 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;														  								
							  								
							  								
				var oRetValue = window.showModalDialog("../../CORE/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue)
				document.all("DisplayType").value=oRetValue.DisplayType;
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				//SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);	
			}	
		}

function cmbBillType_Onchange()
{
		if(document.all("cmbReportType").value == "D" && document.all("cmbBillType").value == "GN")
		{
			document.all("chkNsdlCharges").disabled = false ;
		}
		else
		{
			document.all("chkNsdlCharges").disabled = true ;
			document.all("chkNsdlCharges").checked = false ;
		} 
 
}

function cmbReportType_OnChange()
{
 	if(document.all("cmbReportType").value == "D" && document.all("cmbBillType").value == "GN")
	  document.all("chkNsdlCharges").disabled = false;
	else	
	  {
      document.all("chkNsdlCharges").disabled = true ;
      document.all("chkNsdlCharges").checked = false ;
      }
}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromClient" 
					|| e.name == "txtToClient" 
					|| e.name == "txtGroupId"
					|| e.name == "txtClientId"					
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtFromDate"
						|| e.name == "txtToDate"
						|| e.name == "txtDueDate"
				) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtBranch" || e.name == "txtScheme")
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}       
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		function cmdSearchClientId_onclick()	
		{
			var oArg = new Object();		 		
			oArg.operation = "GROUP_ACCOUNTS_ADD";		
			var retVal = window.showModalDialog("../FrameBOClientHelpList.htm",oArg);	
			if(retVal != null)
			{	
				if(retVal.SelectedClients!= null )
				{
					if(retVal.SelectedClients.length!=0)
					{ 
						document.all("lstClient").value = retVal.SelectedClients;
						var s,ss;
						s= retVal.SelectedClients.substring(0,(retVal.SelectedClients.length * 1) - 1);
						ss = s.split(",");
						for(var i =0; i<ss.length;i++)
						{
							if(ss[i] != "")
							{
								newoption = document.createElement("OPTION");			
								newoption.text = ss[i];			
								document.getElementById("lstClient").add(newoption);				
							}
						}
					}
				}
			}
		}
		
		function cmdAddClients_onclick()
		{
			var txtClientId = document.getElementById("txtClientId");
			var lstClient = document.all("lstClient");
			var newoption; 
			if (txtClientId.value.length < 8)  
			{
				alert("Enter 8 digit Client ID");
				return;
			}
			if(txtClientId.value != "" )
			{
				var bClientExists;
				for(var i = lstClient.length-1; i >= 0 ;--i)
				{
					if(lstClient[i].text == txtClientId.value)
					{
						bClientExists = true;						
					}				
				}
				if(!bClientExists)
				{
					newoption = document.createElement("OPTION");			
					newoption.text = txtClientId.value;			
					lstClient.add(newoption);		
				}
				else
				{
					alert("This Id already exist in list")
				}
			}
		}		
		function cmdRemoveClients_onclick()	
		{
			var lstClient = document.all("lstClient");			
			for(var i = lstClient.length-1; i >= 0 ;--i)
			{			
				if(lstClient[i].selected == true )
				{
					lstClient.remove(i);				
				}							
			}		
		}
		function cmdRemoveAllClients_onclick()	
		{
			document.all("lstClient").innerHTML="";
		}
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClient").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId;
			return;
		}
		function cmdSearchScheme_OnClick()
		{ 
			var retVal; 
			retVal = window.showModalDialog("../FrameBillSchemeHelpList.htm"); 
			if (retVal != null)
				document.all("txtScheme").value=retVal.SchemeCode;
			return;
		}
		
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		function setClientControls()
		{
			if(document.all("cmbClients").value=="R")	
			{
				document.all("txtFromClient").readOnly=false;
				document.all("txtToClient").readOnly=false;
				document.all("cmdSearchFromClient").disabled=false;
				document.all("cmdSearchToClient").disabled=false;
			}
			else
			{
				document.all("txtFromClient").readOnly=true;
				document.all("txtToClient").readOnly=true;
				document.all("cmdSearchFromClient").disabled=true;
				document.all("cmdSearchToClient").disabled=true;
				document.all("txtFromClient").value="";
				document.all("txtToClient").value="";
			}
			var eleList = document.all("lstclientdtls")
			eleList.style.display = "none";
			if(document.all("cmbClients").value=="S")	
			{				
				eleList.style.display = "block";
				document.all("txtFromClient").readOnly=true;
				document.all("txtToClient").readOnly=true;
				document.all("cmdSearchFromClient").disabled=true;
				document.all("cmdSearchToClient").disabled=true;
			}
			else
			{
				document.all("lstClient").innerHTML="";
			}
		}
		function setGroupControls()
		{		
			if(document.all("cmbReportType").value =="D")	
			{
				document.all("txtGroupId").readOnly=false;			
			}
			else
			{
				document.all("txtGroupId").readOnly=true;
				document.all("txtGroupId").value="";
			}
		}
		function OpenPrintWin()
			{
			window.open("PrintFile.aspx");	
			}
			function submitMe()
			{
				var retVal = false;
				var sYear = new String()
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				var sDueDate = document.all("txtDueDate").value;
				var txtFromClient = document.all("txtFromClient");
				var txtToClient = document.all("txtToClient");
				var cmbClients = document.all("cmbClients");
				var txtGrpId = document.all("txtGroupId").value;
				
				if(cmbClients.value == "R")
				{		
					//if(trim(txtGrpId.value)=="")
					//{
						if((trim(txtFromClient.value) == "" && trim(txtToClient.value) == "" ) && ( txtGrpId == ""))
						{
							alert("Enter client ID or Group Id.");
							retVal = false;		
							return retVal;
						}
					//}
				}
				else if(cmbClients.value == "S")
				{
					if (document.all("lstClient").length == 0 )
					{
						alert("Specify client id.");
						retVal = false;
						return retVal;
					}
				}				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
						&& isDate(sToDate,"dd/MM/yyyy") ;				
				if(!retVal) 
				{
					alert("Enter valid date range")
					retVal = false;
					return retVal;
				}
				
				if(retVal) 
				{
					sYear = sFromDate;
					if (sYear.substr(6,4)*1 < 1753)
					{
						alert("Invalid From Date");
						return false;	
					}

					
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
					
					var retValCompare1 = compareDates(sFromDate,sDueDate);
					
					if(!retValCompare1)
					{
					alert("Error, Due Date must be greater than From Date.");
					return(retValCompare1);
					}
				
				}
				retVal = isDate(sDueDate,"dd/MM/yyyy"); 
				if(!retVal) 
				{
					alert("Enter valid due date")
					return false;	
				}
				var count  = document.all("lstClient").length*1;				 
				for (var i=0 ; i<count ; i++ )
				{					
					document.all("lstClient")[i].selected = true ;
				}
				return(retVal);
				
				
			}
			function bodyOnload()
			{
				document.all("txtCopyClients").value = "";
				var count  = document.all("lstClient").length*1;				 
				for (var i=0 ; i<count ; i++ )
				{					
					document.all("lstClient")[i].selected = false ;
				}
				setClientControls();
			}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);bodyOnload()">
		<form id="FRM_RPT_BILL_BrwisechrgSummary" method="post" target="RptFrame" runat="server">
			<table>
				<TR>
					<TD><asp:label id="lblTitle" runat="server" BackColor="#EBF2FF" CssClass="pagetitle" Width="291px">Client Detailed/Summary Bill Report</asp:label></TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD width="9%">Bill Type :</TD>
					<TD width="8%"><SELECT id="cmbBillType" style="WIDTH: 92px" onchange="cmbBillType_Onchange()" name="cmbBillType"
							runat="server">
							<OPTION value="GN" selected>GENERAL</OPTION>
							<OPTION value="PS">PSEUDO</OPTION>
							<OPTION value="AY">ANALYTICAL</OPTION>
							<OPTION value="CL">CLOSED</OPTION>
							<OPTION value="TM">TEMPORARY</OPTION>
						</SELECT></TD>
					<TD width="12%">Branch :</TD>
					<TD width="10%"><INPUT class="InputText" id="txtBranch" style="WIDTH: 60px; HEIGHT: 20px" type="text" maxLength="6"
							size="3" name="txtBranch" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." name="cmdSearchBranch" runat="server"></TD>
					<TD width="6%">Scheme :
					</TD>
					<td width="202" style="WIDTH: 202px"><INPUT class="InputText" id="txtScheme" style="WIDTH: 60px; HEIGHT: 20px" type="text" maxLength="2"
							size="3" name="txtScheme" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchScheme" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchScheme_OnClick();"
							type="button" value="..." name="cmdSearchScheme" runat="server">
					</td>
					<TD width="10%">Due Date :</TD>
					<TD width="10%"><INPUT class="inputtext" id="txtDueDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="txtDueDate" runat="server"></TD>
				</TR>
				<TR>
					<TD>Report Type :</TD>
					<TD><SELECT id="cmbReportType" style="WIDTH: 91px" onclick="setGroupControls();" onchange="cmbReportType_OnChange()"
							name="cmbReportType" runat="server">
							<OPTION value="D" selected>DETAILED</OPTION>
							<OPTION value="S">SUMMARY</OPTION>
						</SELECT></TD>
					<TD><asp:label id="Label2" runat="server">Date :</asp:label></TD>
					<TD><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 83px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
					<TD>To
					</TD>
					<TD style="WIDTH: 202px"><INPUT class="inputtext" id="txtToDate" style="WIDTH: 83px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
							onclick="ShowBillDetailsPeriods('REPORT',document.all('cmbBillType').value,'txtFromDate,txtToDate');" tabIndex="5" name="cmdBillPeriodDetails" type="button"
							value="Save">...</BUTTON></TD>
					<TD>Group Id :</TD>
					<TD><INPUT class="InputText" id="txtGroupId" style="WIDTH: 55px; HEIGHT: 20px" type="text"
							maxLength="8" size="3" name="txtGroupId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdGroupSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdGroupSearch_onclick();"
							tabIndex="12" type="button" value="..." name="cmdGroupSearch" runat="server"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 22px">Clients :</TD>
					<!--<OPTION value="A" selected>ALL</OPTION>-->
					<TD style="HEIGHT: 22px"><SELECT id="cmbClients" style="WIDTH: 90px" onclick="setClientControls();" onchange="setClientControls();"
							name="cmbClients" runat="server">
							<OPTION value="S" selected>SPECIFIC</OPTION>
							<OPTION value="R">RANGE</OPTION>
						</SELECT></TD>
					<TD style="HEIGHT: 22px">Client :</TD>
					<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtFromClient" style="WIDTH: 60px; HEIGHT: 20px" accessKey="txtFromClient"
							readOnly type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClient');" size="4" name="txtFromClient"
							runat="server"> <INPUT class="InputButton" id="cmdSearchFromClient" style="WIDTH: 20px; HEIGHT: 20px" disabled
							onclick="cmdSearchClient_OnClick('FROM');" type="button" value="..." name="cmdSearchFromClient" runat="server"></TD>
					<TD style="HEIGHT: 22px">To</TD>
					<TD style="WIDTH: 202px; HEIGHT: 22px"><INPUT class="InputText" id="txtToClient" style="WIDTH: 60px; HEIGHT: 20px" readOnly type="text"
							maxLength="8" size="3" name="txtToClient" runat="server"> <INPUT class="InputButton" id="cmdSearchToClient" style="WIDTH: 20px; HEIGHT: 20px" disabled
							onclick="cmdSearchClient_OnClick('TO');" type="button" value="..." name="cmdSearchToClient" runat="server"></TD>
					<TD style="HEIGHT: 22px"></TD>
					<TD style="HEIGHT: 22px"></TD>
				</TR>
				<TR id="lstclientdtls" style="DISPLAY: none" vAlign="top" runat="server">
					<TD>Client List :</TD>
					<TD><SELECT id="lstClient" style="WIDTH: 88px; HEIGHT: 128px" multiple size="8" name="lstClient"
							runat="server"></SELECT>
					</TD>
					<TD>
						<P><INPUT class="InputText" id="txtClientId" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="8" size="4" name="txtClientId" runat="server">&nbsp; <INPUT class="InputButton" id="cmdSearchClientId" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientId_onclick();"
								type="button" value="..." name="cmdSearchClientId" runat="server"><BR>
							<INPUT class="InputButton" id="cmdAdd" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdAddClients_onclick();"
								type="button" value="Add" name="cmdAdd" runat="server"><BR>
							<INPUT class="InputButton" id="cmdRemove" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdRemoveClients_onclick();"
								type="button" value="Remove" name="cmdRemove" runat="server"><BR>
							<INPUT class="InputButton" id="cmdRemoveAll" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdRemoveAllClients_onclick();"
								type="button" value="Remove All" name="cmdRemoveAll" runat="server"></P>
						<P><INPUT class="InputButton" id="cmdAddClientsInBulk" style="WIDTH: 144px; HEIGHT: 20px"
								onclick="cmdAddClientsInBulk_onclick();" type="button" value="<< Add Client in Bulk"
								name="cmdAddClientsInBulk" runat="server"></P>
					</TD>
					<TD colSpan="2">&nbsp; <INPUT id="hdnSessionUserId" style="WIDTH: 9px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server">
					</TD>
					<TD style="WIDTH: 202px"><TEXTAREA id="txtCopyClients" style="OVERFLOW: auto; WIDTH: 144px; HEIGHT: 120px" name="txtCopyClients"
							rows="7" cols="15">						</TEXTAREA></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD colSpan="2"><INPUT id="chkPrintClosedAc" type="checkbox" CHECKED name="chkPrintClosedAc" runat="server">Print 
						Closed Accounts Also
					</TD>
					<TD colSpan="2"><INPUT id="chkDPEvent" type="checkbox" name="chkDPEvent" runat="server" disabled CHECKED>DP 
						User Event</TD>
					<TD colSpan="4"><INPUT id="chkMultipleBillNo" type="checkbox" CHECKED name="chkMultipleBillNo" runat="server">
						Multiple Bill No for&nbsp;client on&nbsp;new Page&nbsp;&nbsp;<input id="ExportType" type="hidden" value="PDF" name="ExportType" runat="server">
					</TD>
				</TR>
				<TR>
					<TD colSpan="2"><INPUT id="chkNsdlCharges" disabled type="checkbox" name="chkNsdlCharges" runat="server">Nsdl 
						Charges</TD>
					<TD colSpan="2"><INPUT id="chkTextFile" type="checkbox" CHECKED name="chkTextFile" runat="server">Text 
						File</TD>
					<TD colSpan="4">&nbsp;
						<asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Text="View Report"
							Height="20px"></asp:button><INPUT class="inputButton" id="cmdConfig" style="HEIGHT: 20px" accessKey="F" onclick="configOnclick()"
							type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear" runat="server"></TD>
				</TR>
				<TR>
					<TD colSpan="2"><INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="93" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnTopMargin" runat="server"></TD>
					<TD colSpan="2"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server"></TD>
					<TD colSpan="4"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
