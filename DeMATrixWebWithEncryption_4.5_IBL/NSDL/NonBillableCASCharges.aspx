<%@ Page Language="C#" CodeBehind="NonBillableCASCharges.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.NonBillableCASCharges" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>NonBillableCASCharges</title>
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
		
		function ReleaseClients(flag,sClientId)
		{
			var SelectedClients="";
			

			SelectedClients = document.all("hdnRClients").value;
			
			if(flag==true)
			{
			SelectedClients=SelectedClients+ sClientId+',';
			}
			else
			{
			SelectedClients = SelectedClients.replace(sClientId + ',','')
			}
			
			if(SelectedClients!="")
			{
			
			document.all("cmdRelease").disabled=false;
			document.getElementById("cmdCancel").disabled=false;	
			}
			else
			{
			document.all("cmdRelease").disabled="disabled";
			document.all("cmdCancel").disabled="disabled";
			}			
			document.all("hdnRClients").value=SelectedClients;	
			
		}
		
		function SelectAll()
		{
				
			for (var i=0;i<document.all.length;i++)
			{	
				var e=document.all(i);
				if (e.name =='chkRelease')
				{	//alert(document.all.length);
					//alert(1);
					e.checked=document.all("chkSelectAll").checked;
					//alert(2);
					//ReleaseClients(e);
					ReleaseClients(true,e.value);
					//alert(3);
					if(document.all("hdnRClients").value.length > 7980)
					{
						alert("Selection criteria is reached to it's maximum limit,Please proceed with selected items and then select remaining records.");
						break;	
					}
					
				}
				
				
			}
			
		}
			
		function cmdSearchClientID1_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="All";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtClientID1").value=retVal.ClientId;
			document.all("txtName1").value=retVal.FirstHolderName;
		
		}
		
		function cmdClear_OnClick()
		{
		    document.all("cmdRelease").disabled=true;
			document.all("cmdCancel").disabled=true;	
			document.all("optClient").checked=true;
			document.all("optBranch").checked=false;
			document.all("optGroup").checked=false;
			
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
			document.all("txtClientID").value=retVal.ClientId;
			document.all("txtName").value=retVal.FirstHolderName;
		}
		
		function cmdUpdate_Click()
		{
		  	var sErrors=""; 
			var BillDateFrom;
			var BillDateTo;
			var BillDateretVal;
			var BillDateHdn;
		
		try
		{	
		
		var FromDate = trim(document.all("txtFromDate1").value) ;
		var toDate = trim(document.all("txtToDate1").value);
		
		if(document.all("txtFromDate1").value=='dd/mm/yyyy')
		{
			sErrors+="Enter Valid From  Date"+"\n";
			alert(sErrors);
			return false;
		}
		 
			if(!ValidateDate(FromDate))
			{
				sErrors = sErrors + " Invalid  From Date.";
			}
			
			if(toDate != 'dd/mm/yyyy')
			{
				if(!ValidateDate(toDate))
				{
					sErrors = sErrors + " Invalid To Date.";
				//	document.all("txtFromDate").value="dd/mm/yyyy";
				}
			}
				 
		if(document.all("txtToDate1").value == 'dd/mm/yyyy')
		{
			//sErrors+="Enter Valid To Date"+"\n";
		}
		
		if(document.all("txtToDate1").value != 'dd/mm/yyyy')
		{
			BillDateTo = document.all("txtToDate1").value;
		}
		BillDateFrom = document.all("txtFromDate1").value;
		BillDateHdn = document.all("hdnBillDate").value;
		
		var dateCompare;
		
		
			if(document.all("txtToDate1").value != 'dd/mm/yyyy')
			{
			if(isDate(BillDateFrom,"dd/MM/yyyy") && isDate(BillDateTo,"dd/MM/yyyy"))
			{
				dateCompare = getDateDiff(BillDateFrom ,BillDateTo); 
				
				if(dateCompare < 0)
				{
					sErrors+="From Date cannot be greater than To Date" +"\n";
				}
			}
		}
		if(document.all("txtStatus").value !="Released At BO")
		{
			if(isDate(BillDateFrom,"dd/MM/yyyy"))
			{
				dateCompare = getDateDiff(BillDateHdn,BillDateFrom); 
				if(dateCompare < 0)
				{
					sErrors+="The period From Date cannot be less than last bill generated period";
				}	
			}		
		}	
		if(document.all("txtStatus").value =="Released At BO")
		{
			if(isDate(BillDateTo,"dd/MM/yyyy"))
			{
				dateCompare = getDateDiff(BillDateHdn,BillDateTo); 
				if(dateCompare < 0)
				{
					sErrors+="The period To Date cannot be less than last bill generated period";
				}	
			}		
		}	
			if(sErrors=="")
			return true;
			else
			{
				alert(sErrors);
				return false;
			}
		}
		catch(err)
		{
			alert("Invalid Date");
		}
		 
		}
		function cmdSearch_OnClick()
		{
			var StartDate = trim(document.all("txtFromDate").value) ;
			var EndDate = trim(document.all("txtToDate").value);
			 
			var Errors ="";
			
			if(document.all("txtPageSize").value =="" || document.all("txtPageSize").value == 0 )
			{
				Errors = Errors + "Enter valid page size.\n";
			}
			
			if(document.all("txtPageSize").value !="" && document.all("txtPageSize").value > 1000 )
			{
				Errors = Errors + "Enter valid page size. Page size can not be greater then 1000.\n";
			}
			
			if(document.all("txtClientID").value =="" && document.all("txtFromDate").value == "dd/mm/yyyy" 
			&& document.all("txtToDate").value == "dd/mm/yyyy" && document.all("lstNBCStatus").selectedIndex == 0)
			{
				Errors = Errors + "Enter atleast 1 search filter,either Client Id or Date range or Status.\n";
			}
			
			if(!ValidateDate(StartDate))
			{
				Errors = Errors + "Invalid  From Date.\n";
			}
			
			if(EndDate != 'dd/mm/yyyy') 
			{			
				if(!ValidateDate(EndDate))
				{
					Errors = Errors + "Invalid  To Date.\n";
				}
				else
				{
					if(EndDate != 'dd/mm/yyyy' && StartDate != 'dd/mm/yyyy') 
					{
						if(isDate(StartDate,"dd/MM/yyyy") && isDate(EndDate,"dd/MM/yyyy"))
						{
							if(!compareDates(StartDate,EndDate))
								Errors = Errors + "From Date is greater than To Date.\n";	
						}
					}		
				}
			}
			if(Errors != "")
			{
				alert(Errors);
				Errors="";
				return false;
			}
			else
			{
				Errors="";
				return true;
			}
		  
		 
		}
		function body_Onload()
		{			
			var windowName = window.name;
				if(windowName != "HoldingWindow") 
				InitializeMenuArea();	
				addhandlers(document.all);				
				document.all("hdnRClients").value="";	
				document.all("optClient").checked=true;
				EnableDisableFilters();			
		}
		
	function cmdSave_OnClick()
	{
		var sErrors=""; 
		var BillDateFrom;
		var BillDateTo;
		var BillDateretVal;
		var BillDateHdn;
		
		var FromDate = trim(document.all("txtFromDate1").value) ;
		var toDate = trim(document.all("txtToDate1").value);

		if(document.all("txtFromDate1").value=='dd/mm/yyyy')
		{
			sErrors+="Enter Valid From Date"+"\n";
			alert(sErrors);
			return false;
		}
		
		if(!ValidateDate(FromDate))
			{
				sErrors = sErrors + " Invalid  From Date.\n";
			}
			
			if(toDate != 'dd/mm/yyyy')
			{
				if(!ValidateDate(toDate))
				{
					sErrors = sErrors + " Invalid To Date.\n";
				}
			}
			
		if(document.all("txtToDate1").value != 'dd/mm/yyyy')
		{
			BillDateTo = document.all("txtToDate1").value;
		}
	
		BillDateFrom = document.all("txtFromDate1").value;
		BillDateHdn = document.all("hdnBillDate").value;
	//	BillDateretVal = isDate(BillDateFrom,"dd/MM/yyyy") && isDate(BillDateTo,"dd/MM/yyyy"); 
			
		var dateCompare;
					
			if(document.all("txtToDate1").value != 'dd/mm/yyyy')
			{
				if(isDate(BillDateFrom,"dd/MM/yyyy") && isDate(BillDateTo,"dd/MM/yyyy"))
				{	
					dateCompare = getDateDiff(BillDateFrom ,BillDateTo); 
				
					if(dateCompare < 0)
					{
						sErrors+="From Date cannot be greater than To Date" +"\n";
					}
				}
			}
		if(isDate(BillDateFrom,"dd/MM/yyyy"))
		{
			dateCompare = getDateDiff(BillDateHdn,BillDateFrom); 
			if(dateCompare < 0)
			{
			
				sErrors+="The period From Date cannot be less than last bill generated period";
			}	
		}			
		if(sErrors=="")
		{
			return true;
		}
		else
		{
			alert(sErrors);
			return false;
		}
	
	}
	
	function addhandlers(f)
	  {
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       // numbers  
        if (e.name == "txtClientID" || e.name == "txtClientID1" || e.name == "txtPageSize")
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }

        else if (e.name == "txtFromDate" ||
				 e.name == "txtToDate" ||
				 e.name == "txtFromDate1" ||
				 e.name == "txtToDate1" )
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}
		else if(e.name == "txtRemarks")
		{
		e.onkeypress = new Function ("eventHandler('STRING')") ;
		}        
			
		}      
		 return true ;
	}
	
		function EnableDisableFilters()
		{
		
			if(document.all("optClient").checked)
			{
				document.all("txtClientID1").value = "";
				document.all("txtGroupId").value = "";
				document.all("txtBranch").value = "";
				document.all("txtClientID1").disabled = false;
				document.all("txtGroupId").disabled = true;
				document.all("txtBranch").disabled = true;
				document.all("cmdSearchBranch").disabled = true;
				document.all("cmdGroupIdSearch").disabled = true;
				document.all("cmdClientID1").disabled = false;
				
			}
			else if(document.all("optBranch").checked)
			{
				document.all("txtClientID1").value = "";
				document.all("txtGroupId").value = "";
				document.all("txtBranch").value = "";
				document.all("txtClientID1").disabled = true;
				document.all("txtGroupId").disabled = true;
				document.all("txtBranch").disabled = false;
				document.all("cmdSearchBranch").disabled = false;
				document.all("cmdGroupIdSearch").disabled = true;
				document.all("cmdClientID1").disabled = true;
				
			}
			else 
			{
				document.all("txtClientID1").value = "";
				document.all("txtGroupId").value = "";
				document.all("txtBranch").value = "";
				document.all("txtClientID1").disabled = true;
				document.all("txtGroupId").disabled = false;
				document.all("txtBranch").disabled = true;
				document.all("cmdSearchBranch").disabled = true;
				document.all("cmdGroupIdSearch").disabled = false;
				document.all("cmdClientID1").disabled = true;
			}
		}
		
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		
		function cmdGroupIdSearch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
			if (retVal != null)
			{						
				document.all("txtGroupId").value = retVal.GroupId;		
			}
		}
		
		function IsSelected()
		{
			var chkAuthFlag = 0;
			for(var i = 0; i < document.getElementsByName("chkRelease").length; i++)
			{
				if(document.getElementsByName("chkRelease").item(i).checked )
				{
					chkAuthFlag = 1;
					break;
				}	
				
			}
			if(chkAuthFlag == 0 )
			{
				alert("Please select records to release.");
				return false;	
			}
			return true;
		}
		
		
		
		function IsCancleSelected()
		{
			var chkAuthFlag = 0;
			for(var i = 0; i < document.getElementsByName("chkRelease").length; i++)
			{
				if(document.getElementsByName("chkRelease").item(i).checked )
				{
					chkAuthFlag = 1;
					break;
				}	
				
			}
			if(chkAuthFlag == 0 )
			{
				alert("Please select records to cancle.");
				return false;	
			}
			return true;
		}
		
		
		</script>
</head>
<body onload="body_Onload()">
   <DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="Form1" method="post" runat="server">
				<table width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" Width="328px"
								Height="20px" CssClass="pageTitle">Non Billable CAS Charges</asp:label><INPUT id="hdnCurrentUserId" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnCurrentUserId"
								runat="server"><INPUT id="hdnBillDate" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnBillDate"
								runat="server">
						</TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="clsMsg" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
				</table>
				<TABLE style="WIDTH: 100%">
					<TR>
						<TD vAlign="top" align="left">
							<table style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								width="100%">
								<TR>
									<TD style="HEIGHT: 15px"></TD>
									<TD style="HEIGHT: 15px" colSpan="3"><INPUT id="optClient" onclick="EnableDisableFilters()" type="radio" CHECKED value="optClient"
											name="optNonBillable" runat="server">&nbsp;Client Id&nbsp; <INPUT id="optGroup" onclick="EnableDisableFilters()" type="radio" value="optGroup" name="optNonBillable"
											runat="server">&nbsp;Group &nbsp;<INPUT id="optBranch" onclick="EnableDisableFilters()" type="radio" value="optBranch" name="optNonBillable"
											runat="server">&nbsp;Branch</TD>
								</TR>
								<TR>
									<TD>Client ID</TD>
									<TD><INPUT class="InputText" id="txtClientID1" style="WIDTH: 61px; HEIGHT: 20px" tabIndex="1"
											maxLength="8" onchange="ClearDescription('txtName1'); GET_DECRIPTION_FOR_CODE('','HOLDER',document.all('txtClientID1').value,'txtName1,txtSecondHolderName,txtThirdHolderName');"
											size="4" name="txtClientID1" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientID1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientID1_Onclick();"
											tabIndex="2" name="cmdClientID1" type="button" value="...">...</BUTTON>
									</TD>
									<TD>Name</TD>
									<TD><INPUT class="InputText" id="txtName1" style="WIDTH: 216px; HEIGHT: 20px" disabled tabIndex="3"
											readOnly type="text" size="30" name="txtName1"></TD>
								</TR>
								<TR>
									<TD>Branch</TD>
									<TD><asp:textbox id="txtBranch" tabIndex="1" runat="server" Height="20px" CssClass="inputtext" MaxLength="6"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
											type="button" value="..." name="cmdSearchBranch"></TD>
									<TD>Group</TD>
									<TD><INPUT class="inputtext" id="txtGroupId" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="19"
											type="text" maxLength="7" size="7" name="txtGroupId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdGroupIdSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdGroupIdSearch_onclick();"
											tabIndex="20" type="button" value="..." name="cmdGroupIdSearch"></TD>
								</TR>
								<TR>
									<TD>Period From</TD>
									<TD><INPUT class="InputText" id="txtFromDate1" onkeydown="date_onkeydown();" style="WIDTH: 81px; HEIGHT: 20px"
											tabIndex="4" type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtFromDate1"
											runat="server"> To <INPUT class="InputText" id="txtToDate1" onkeydown="date_onkeydown();" style="WIDTH: 81px; HEIGHT: 20px"
											tabIndex="5" type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtToDate1" runat="server">
									</TD>
									<TD>Status</TD>
									<TD><INPUT class="InputText" id="txtStatus" style="HEIGHT: 20px" disabled tabIndex="6" readOnly
											maxLength="15" size="15" name="txtStatus" runat="server"></TD>
								</TR>
								<TR>
									<TD>Remarks</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 565px; HEIGHT: 20px" tabIndex="7"
											type="text" size="86" name="txtName1" runat="server"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"><INPUT class="Inputbutton" id="cmdUpdate" style="WIDTH: 81px; HEIGHT: 20px" disabled onclick="return cmdUpdate_Click();"
											tabIndex="8" type="submit" value="Update" name="cmdUpdate" runat="server" accessKey="u">
										<INPUT class="Inputbutton" id="cmdSave" style="WIDTH: 81px; HEIGHT: 20px" onclick="return cmdSave_OnClick();"
											tabIndex="9" type="submit" value="Save" name="cmdSave" runat="server" accessKey="s"></TD>
								</TR>
							</table>
						</TD>
					</TR>
					<TR>
						<TD vAlign="top"><asp:label id="Label2" runat="server" Font-Bold="True" Font-Size="X-Small" Width="328px" Height="20px"
								CssClass="pageTitle">View Non Billable CAS Charges</asp:label></TD>
					</TR>
					<tr>
						<td vAlign="top">
							<table style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								width="100%">
								<tr>
									<td>Client ID</td>
									<td><INPUT class="inputtext" id="txtClientID" style="WIDTH: 61px; HEIGHT: 20px" tabIndex="10"
											type="text" maxLength="8" onchange="ClearDescription('txtName'); GET_DECRIPTION_FOR_CODE('','HOLDER',document.all('txtClientID').value,'txtName,txtSecondHolderName,txtThirdHolderName');"
											size="10" name="txtClientID" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientID" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientID_Onclick();"
											tabIndex="11" name="cmdClientID" type="button" value="...">...</BUTTON>
									</td>
									<TD>Name</TD>
									<TD><INPUT class="InputText" id="txtName" style="WIDTH: 216px; HEIGHT: 20px" tabIndex="12"
											readOnly type="text" size="30" name="txtName" runat="server" Height="20px"></TD>
								</tr>
								<TR>
									<td>Period From</td>
									<td><INPUT class="InputText" id="txtFromDate" onkeydown="date_onkeydown();" style="WIDTH: 81px; HEIGHT: 20px"
											tabIndex="13" type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtFromDate"
											runat="server">&nbsp; To &nbsp;<INPUT class="InputText" id="txtToDate" onkeydown="date_onkeydown();" style="WIDTH: 81px; HEIGHT: 20px"
											tabIndex="14" type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToDate" runat="server">
									</td>
									<TD>Status</TD>
									<TD><asp:dropdownlist id="lstNBCStatus" tabIndex="15" runat="server" Width="168px" Height="24px">
											<asp:ListItem Value="0" Selected="True">All</asp:ListItem>
											<asp:ListItem Value="1001">Captured At BO</asp:ListItem>
											<asp:ListItem Value="1002">Released At BO</asp:ListItem>
											<asp:ListItem Value="1003">Cancelled At BO</asp:ListItem>
										</asp:dropdownlist></TD>
								</TR>
								<TR>
									<TD>Page Size</TD>
									<TD><INPUT class="inputtext" id="txtPageSize" style="WIDTH: 61px; HEIGHT: 20px" tabIndex="16"
											type="text" maxLength="8" onchange="ClearDescription('txtName'); GET_DECRIPTION_FOR_CODE('','HOLDER',document.all('txtClientID').value,'txtName,txtSecondHolderName,txtThirdHolderName');"
											size="10" name="txtPageSize" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<tr>
									<td align="right" colSpan="4"><INPUT id="hdnRClients" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnRClients"
											runat="server"><INPUT id="hdnSrNo" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSrNo"
											runat="server"><INPUT id="hdnCClients" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnCClients"
											runat="server"><INPUT id="hdnClientId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnClientId"
											runat="server"><INPUT class="Inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="return cmdSearch_OnClick();" tabIndex="16" type="submit" value="Search" name="cmdSearch" runat="server">
										<INPUT class="Inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
											onclick="cmdClear_OnClick();" tabIndex="17" type="submit" value="Clear" name="cmdClear"
											runat="server"></td>
								</tr>
								<TR id="trPaging" runat="server">
									<TD align="left" colSpan="4">
										<asp:button id="cmdFirst" runat="server" CssClass="InputButton" Height="20px" Width="20px" Visible="False"
											Text="<<" tabIndex="17"></asp:button>
										<asp:button id="cmdPrev" runat="server" CssClass="InputButton" Height="20px" Width="20px" Visible="False"
											Text="<" tabIndex="18"></asp:button>
										<asp:label id="lblPageDetails" runat="server" Width="144px"></asp:label>
										<asp:button id="cmdNext" runat="server" CssClass="InputButton" Height="20px" Width="20px" Visible="False"
											Text=">" tabIndex="19"></asp:button>
										<asp:button id="cmdLast" runat="server" CssClass="InputButton" Height="20px" Width="20px" Visible="False"
											Text=">>" tabIndex="20"></asp:button>
										<asp:label id="lblTotRecs" runat="server" Width="136px"></asp:label><INPUT id="currentpg" style="WIDTH: 32px; HEIGHT: 16px" type="hidden" size="1" name="currentpg"
											runat="server"><INPUT id="hdnLastPage" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="Hidden1"
											runat="server"></TD>
								</TR>
							</table>
						</td>
					</tr>
					<tr>
						<td>
							<TABLE style="OVERFLOW: auto" width="100%">
								<tr>
									<td><asp:xml id="XmlViewNonBillableClient" runat="server" TransformSource="css/UpdateNonBillableClients.xslt"></asp:xml></td>
								</tr>
							</TABLE>
						</td>
					</tr>
					<tr>
						<td align="right"><input class="Inputbutton" id="cmdRelease" style="WIDTH: 81px; HEIGHT: 20px" onclick="return IsSelected();"
								tabIndex="21" type="submit" value="Release" name="cmdRelease" runat="server" accessKey="l">
							<INPUT class="Inputbutton" id="cmdCancel" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="22"
								type="submit" value="Cancel" name="cmdCancel" runat="server" onclick="return IsCancleSelected();"
								accessKey="n">
						</td>
					</tr>
				</TABLE>
			</form>
		</DIV>
</body>
</html>
