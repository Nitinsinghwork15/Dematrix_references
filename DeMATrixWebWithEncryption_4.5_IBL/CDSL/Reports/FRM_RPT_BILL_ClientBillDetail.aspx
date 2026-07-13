<%@ Page language="c#" Codebehind="FRM_RPT_BILL_ClientBillDetail.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_BIL_ClientBillDetail" %>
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
		<SCRIPT language="Javascript" src="../../cdsl/scripts/util.js"></SCRIPT>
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
			if(sBUlkClientIDArray.length >99)
			{
				alert("First 99 clients considered for report generation.");
			}
			//alert(document.all("lstClient").length);
			//alert(count);
			for(var i=0; i<sBUlkClientIDArray.length; i++)
			{
				if(document.all("lstClient").length<100)
				{
					if(count<100)
					{
						newoption = document.createElement("OPTION");
						newoption.text = sBUlkClientIDArray[i].substring(0,16);
						//alert(1);
						sPresent ="";
						sSpace="";
						for(var j=0; j<document.all("lstClient").length; j++)
						{
							if(document.all("lstClient")(j).text == sBUlkClientIDArray[i].substring(0,16))
							{
								sPresent = sBUlkClientIDArray[i].substring(0,16);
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
						
						if(!isNaN(sBUlkClientIDArray[i].substring(0,16)))
							if(sSpace == "")
							{
								if(sPresent == "")
								{
									document.all("lstClient").add(newoption);
									count = count+1;
								}
							}	
						if(isNaN(sBUlkClientIDArray[i].substring(0,16)))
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
		}
		function cmdGroupIdSearch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../FrameGroupHelpList.htm",oArg);			
			if (retVal != null)
			{						
				document.all("txtGroupId").value = retVal.GroupId;		
			}
		}
		function configOnclick()
		{
			var oArg = new Object();		
			// default values  		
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
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;	
			}	
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../NSDL/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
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
					|| e.name == "txtBranch" 
					|| e.name == "txtCopyClients" 				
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
				else if (e.name == "txtScheme")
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
		
		function cmdAddClients_onclick()
		{
			if (document.all("txtClientId").value.length < 8)
			{
				alert("Invalid Client ID");
				return;
			} 
			//var txtClient = document.getElementById("txtClientId").value;
			var txtClientId1 = document.getElementById("txtClientId");
			//alert(txtClient);	
			txtClientId1 = document.all("txtClientDPID").value  + txtClientId1.value;
			var lstClient = document.all("lstClient");
			var newoption;  
			if(txtClientId1.value != "" )
			{
				var bClientExists;
				for(var i = lstClient.length-1; i >= 0 ;--i)
				{
					if(lstClient[i].text == txtClientId1)
					{
						bClientExists = true;						
					}				
				}
				if(!bClientExists)
				{
					newoption = document.createElement("OPTION");			
					newoption.text = txtClientId1;			
					lstClient.add(newoption);		
				}
				else
				{
					alert("This Id already exist in list")
				}
			}
			txtClientId1.value="";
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
		
		function cmbReportType_OnChange()
		{		
				if(document.all("cmbBillType").value == "GN" && document.all("cmbReportType").value == "D")
				{
				document.all("chkCdslCharges").disabled = false;
				document.all("chkCdslCharges").checked = false;
				}
				else
				{
				document.all("chkCdslCharges").disabled = true;
				}		 
		
		}
		
		function cmbBillType_OnChange()
		{
		
				if(document.all("cmbBillType").value == "GN" && document.all("cmbReportType").value == "D")
				{
				document.all("chkCdslCharges").disabled = false;
				document.all("chkCdslCharges").checked = false;
				}
				else
				{
				document.all("chkCdslCharges").disabled = true;
				}		 
		
		}
		function setGroupControls()
		{
			if(document.all("cmbReportType").value=="D")	
			{
				document.all("txtGroupId").readOnly=false;
			}
			else
			{
				document.all("txtGroupId").readOnly=true;
				document.all("txtGroupId").value="";
			}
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
				var txtGroupId = document.all("txtGroupId").value ; 
				if(cmbClients.value == "R")
				{
					var GId = document.all("txtGroupId").value;
					if(GId.length == 0)
					{
						if(trim(txtFromClient.value) == "" && trim(txtToClient.value) == "" && trim(txtGroupId) == "")
						{
							alert("Enter client Id or Group Code.");
							retVal = false;		
							return retVal;
						}
					}	
				}
				else if(cmbClients.value == "S")
				{
					var lst =  document.getElementById("lstClient");
					if(lst.length == 0)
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
					document.all("lstClient")[i].selected = false;
				}
				setClientControls();
			}
		</script>
</HEAD>
	<body onload="addhandlers(document.all);bodyOnload()">
		<form id="FRM_RPT_BILL_BrwisechrgSummary" method="post" runat="server">
			<TABLE width="100%">
				<TR>
					<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" BackColor="Transparent">Client Detailed/Summary Bill Report</asp:label></TD>
					<TD align="right"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
				</TR>
			</TABLE>
			<TABLE id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: black 1px solid; BORDER-BOTTOM: black 1px solid"
				cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD width="13%"></TD>
					<TD width="18%"></TD>
					<TD width="10%"></TD>
					<TD width="22%"></TD>
					<TD></TD>
					<TD width="20%"></TD>
					<TD width="10%"></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD>Bill Type
					</TD>
					<TD><SELECT id="cmbBillType" name="cmbBillType" runat="server" onchange="cmbBillType_OnChange()">
							<OPTION value="GN" selected>GENERAL</OPTION>
							<OPTION value="PS">PSEUDO</OPTION>
							<OPTION value="AY">ANALYTICAL</OPTION>
							<OPTION value="CL">CLOSED</OPTION>
							<OPTION value="TM">TEMPORARY</OPTION>
						</SELECT></TD>
					<TD>Branch
					</TD>
					<TD><INPUT class="InputText" id="txtBranch" style="WIDTH: 64px; HEIGHT: 20px" type="text" maxLength="6"
							size="5" name="txtBranch" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." name="cmdSearchBranch" runat="server"></TD>
					<TD>Scheme
					</TD>
					<td><INPUT class="InputText" id="txtScheme" style="HEIGHT: 20px" type="text" maxLength="2"
							size="3" name="txtScheme" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchScheme" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchScheme_OnClick();"
							type="button" value="..." name="cmdSearchScheme" runat="server">
					</td>
					<TD>Due Date
					</TD>
					<TD><INPUT class="inputtext" id="txtDueDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtDueDate" runat="server"></TD>
				</TR>
				<TR>
					<TD>Report Type
					</TD>
					<TD><SELECT id="cmbReportType" onclick="setGroupControls();" name="cmbReportType" runat="server"
							onchange="cmbReportType_OnChange()">
							<OPTION value="D" selected>DETAILED</OPTION>
							<OPTION value="S">SUMMARY</OPTION>
						</SELECT></TD>
					<TD style="WIDTH: 38px"><asp:label id="Label2" runat="server">Date </asp:label></TD>
					<TD><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 82px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
					<TD>To</TD>
					<TD><INPUT class="inputtext" id="txtToDate" style="WIDTH: 79px; HEIGHT: 20px" type="text" maxLength="10"
							size="7" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdBillPeriodDetails" style="WIDTH: 20px; HEIGHT: 20px"
							onclick="ShowBillDetailsPeriods('REPORT',document.all('cmbBillType').value,'txtFromDate,txtToDate');" tabIndex="5" name="cmdBillPeriodDetails" type="button"
							value="Save">...</BUTTON></TD>
					<TD>Group Id
					</TD>
					<TD><INPUT class="InputText" id="txtGroupId" style="HEIGHT: 20px" type="text" maxLength="8"
							size="3" name="txtGroupId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdGroupIdSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdGroupIdSearch_onclick();"
							type="button" value="..." name="cmdGroupIdSearch"></TD>
				</TR>
				<TR>
					<TD>Clients
					</TD>
					<TD><SELECT id="cmbClients" onclick="setClientControls();" onchange="setClientControls();" name="cmbClients"
							runat="server">
							<OPTION value="S" selected>SPECIFIC</OPTION>
							<OPTION value="R">RANGE</OPTION>
						</SELECT></TD>
					<TD>Client
					</TD>
					<TD><INPUT class="InputText" id="txtFromClientDPID" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="8" onchange="txtClientId_onChange()" size="5" name="txtFromClientDPID"
							runat="server" Height="20px"><INPUT class="InputText" id="txtFromClient" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClient');"
							style="WIDTH: 60px; HEIGHT: 20px" accessKey="txtFromClient" type="text" maxLength="8" size="4" name="txtFromClient"
							runat="server"><INPUT class="InputButton" id="cmdSearchFromClient" style="DISPLAY: none; HEIGHT: 20px"
							disabled onclick="cmdSearchClient_OnClick('FROM');" type="button" value="..." name="cmdSearchFromClient"
							runat="server"></TD>
					<TD>To</TD>
					<TD>
						<INPUT class="InputText" id="txtToClientDPID" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="8" onchange="txtClientId_onChange()" size="5" name="txtToClientDPID"
							runat="server" Width="137" Height="20px"><INPUT class="InputText" id="txtToClient" style="WIDTH: 62px; HEIGHT: 20px" type="text"
							maxLength="8" onchange="addZerosToLeft(this)" size="5" name="txtToClient" runat="server"></TD>
					<TD><INPUT class="InputButton" id="cmdSearchToClient" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled onclick="cmdSearchClient_OnClick('TO');" type="button" value="..." name="cmdSearchToClient"
							runat="server"></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD></TD>
					<TD></TD>
					<TD></TD>
					<TD></TD>
					<TD></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR id="lstclientdtls" style="DISPLAY: none" vAlign="top" runat="server">
					<TD>Client List
					</TD>
					<TD><SELECT id="lstClient" style="WIDTH: 139px; HEIGHT: 128px" multiple size="8" name="lstClient"
							runat="server"></SELECT>
					</TD>
					<TD colSpan="3">
						<P><INPUT class="InputText" id="txtClientDPID" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
								readOnly maxLength="8" onchange="txtClientId_onChange()" size="5" name="txtClientDPID"
								runat="server" Width="137" Height="20px"><INPUT class="InputText" id="txtClientId" style="WIDTH: 64px; HEIGHT: 20px" type="text"
								maxLength="8" size="5" onblur="addZerosToLeft(this)" name="txtClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchClientId" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientId_onclick();"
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
					<TD><TEXTAREA id="txtCopyClients" style="OVERFLOW: auto; WIDTH: 144px; HEIGHT: 120px" name="txtCopyClients"
							rows="7" cols="15"></TEXTAREA></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD colSpan="8">
						<INPUT id="chkPrintClosedAc" type="checkbox" name="chkPrintClosedAc" runat="server" CHECKED>Print 
						Closed Accounts Also <INPUT id="chkDPEvent" type="checkbox" name="chkDPEvent" runat="server" CHECKED>DP 
						User Event <INPUT id="chkMultipleBillNo" type="checkbox" name="chkMultipleBillNo" runat="server" CHECKED>
						Multiple Bill No for&nbsp;client on&nbsp;new Page <INPUT id="hdnSessionUserId" style="WIDTH: 9px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server">
					</TD>
				</TR>
				<TR>
					<TD colSpan="8" align="left" style="HEIGHT: 20px"><INPUT id="chkCdslCharges" type="checkbox" name="chkCdslCharges" runat="server" disabled>CDSL 
						Charges&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<INPUT id="chkTextFile" type="checkbox" name="chkTextFile" runat="server" CHECKED>Text 
						File&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;
						<asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
							Text="View Report"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="HEIGHT: 20px" accessKey="F" onclick="configOnclick()"
							type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear" runat="server"></TD>
				</TR>
				<TR>
					<TD colSpan="2"><INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server">
					</TD>
					<TD colSpan="2">
						<INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="DisplayType" runat="server"></TD>
					<TD align="right" colSpan="4"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
