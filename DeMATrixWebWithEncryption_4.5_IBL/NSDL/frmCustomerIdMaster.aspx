<%@ Page language="c#" Codebehind="frmCustomerIdMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmCustomerIdMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmCustomerIdMaster</title>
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
		
		function ReleaseClients(flag,sMappingIds)
		{
			var SelectedClients="";
			SelectedClients = document.all("hdnRClients").value;
			if(flag==true)
			{
			SelectedClients=SelectedClients+ sMappingIds+',';
			}
			else
			{
			SelectedClients = SelectedClients.replace(sMappingIds + ',','')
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
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("txtSearchCustomerId").value="";
			document.all("txtClientID").value="";
			document.all("lstMappingStatus").selectedIndex=0;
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
			try
			{	
				if(document.all("txtCustomerId").value == "" ||document.all("txtCustomerId").value.length < 14)
				{
					sErrors="Enter valid customer id.\n";
				}
				if(document.all("txtClientID1").value == "" ||document.all("txtClientID1").value.length < 8)
				{
					sErrors=sErrors + "Enter valid client id.";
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
				alert("Error");
			}
		 }
		function cmdSearch_OnClick()
		{
			var StartDate = trim(document.all("txtFromDate").value) ;
			var EndDate = trim(document.all("txtToDate").value);
			 
			var Errors ="";
	
			if(!ValidateDate(StartDate))
			{
				Errors = Errors + " Invalid  from date.";
			}
			
			if(EndDate != 'dd/mm/yyyy') 
			{			
				if(!ValidateDate(EndDate))
				{
					Errors = Errors + " Invalid  to date.";
				//	document.all("txtToDate").value="dd/mm/yyyy";			
				}
				else
				{
					if(EndDate != 'dd/mm/yyyy' && StartDate != 'dd/mm/yyyy') 
					{
						if(!compareDates(StartDate,EndDate))
							Errors = Errors + "From date is greater than to date.";	
					}		
				}
			}
			if(StartDate == "dd/mm/yyyy" && EndDate != "dd/mm/yyyy")
			{
				Errors = Errors + "Enter valid date range.";	
			}
			if(StartDate != "dd/mm/yyyy" && EndDate == "dd/mm/yyyy")
			{
				Errors = Errors + "Enter valid date range.";	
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
		}
		
	function cmdSave_OnClick()
	{
		var sErrors=""; 
		
		if(document.all("txtCustomerId").value == "" ||document.all("txtCustomerId").value.length <14)
		{
			sErrors="Enter valid customer id.\n";
		}
		if(document.all("txtClientID1").value == "" ||document.all("txtClientID1").value.length <8)
		{
			sErrors=sErrors + "Enter valid client id.";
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
	function cmdNew_OnClick()
	{
		document.all("txtClientID1").value="";
		document.all("txtName1").value="";
		document.all("txtRemarks").value="";
		document.all("txtstatus").value="";
		document.all("txtMappingNo").value="";
		document.all("txtCustomerId").disabled=false;
		document.all("cmdClientID1").disabled=false;
		document.all("cmdSave").disabled=false;
		document.all("cmdUpdate").disabled=true;
		document.all("txtCustomerId").value="";
	
	}
	function addhandlers(f)
	  {
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       // numbers  
        if (e.name == "txtClientID" || e.name == "txtClientID1")
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }

        else if (e.name == "txtFromDate" ||
				 e.name == "txtToDate" )
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}         
		else if (e.name == "txtCustomerId" ||
				 e.name == "txtSearchCustomerId" || e.name == "txtRemarks")
		{        
			e.onkeypress = new Function ("eventHandler('STRING')");			
		} 	
		}      
		 return true ;
	}
		</script>
	</HEAD>
	<body onload="body_Onload()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="Form1" method="post" runat="server">
				<table width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Height="20px" Width="328px" Font-Size="X-Small"
								Font-Bold="True"> Customer Id Master</asp:label><INPUT id="hdnCurrentUserId" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnCurrentUserId"
								runat="server"><INPUT id="hdnBillDate" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnBillDate"
								runat="server"><INPUT id="hdnCustId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnCustId"
								runat="server"><INPUT id="hdnMappingNo" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnMappingNo"
								runat="server">
						</TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="clsMsg" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
				</table>
				<TABLE style="WIDTH: 100%">
					<TR>
						<TD vAlign="top" align="left">
							<table style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								width="100%">
								<TR>
									<TD style="WIDTH: 99px">Customer ID</TD>
									<TD style="WIDTH: 380px"><INPUT class="InputText" id="txtCustomerId" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="1"
											maxLength="14" onchange="ClearDescription('txtName1'); GET_DECRIPTION_FOR_CODE('','HOLDER',document.all('txtClientID1').value,'txtName1,txtSecondHolderName,txtThirdHolderName');"
											size="13" name="txtCustomerId" runat="server">
										<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
									</TD>
									<TD style="WIDTH: 85px">Mapping No</TD>
									<TD><INPUT class="InputText" id="txtMappingNo" style="HEIGHT: 20px" disabled tabIndex="2" readOnly
											maxLength="15" size="15" name="txtMappingNo" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 99px">Client ID</TD>
									<TD style="WIDTH: 380px"><INPUT class="InputText" id="txtClientID1" style="WIDTH: 61px; HEIGHT: 20px" tabIndex="3"
											maxLength="8" onchange="ClearDescription('txtName1'); GET_DECRIPTION_FOR_CODE('','HOLDER',document.all('txtClientID1').value,'txtName1,txtSecondHolderName,txtThirdHolderName');"
											size="4" name="txtClientID1" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientID1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientID1_Onclick();"
											tabIndex="4" name="cmdClientID1" type="button" value="...">...</BUTTON>
										<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
									</TD>
									<TD style="WIDTH: 85px">Name</TD>
									<TD><INPUT class="InputText" id="txtName1" style="WIDTH: 216px; HEIGHT: 20px" disabled tabIndex="5"
											readOnly type="text" size="30" name="txtName1"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 99px">Remarks</TD>
									<TD style="WIDTH: 380px"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 376px; HEIGHT: 20px" tabIndex="6"
											type="text" maxLength="255" size="57" name="txtName1" runat="server"></TD>
									<TD style="WIDTH: 85px">Status</TD>
									<TD><INPUT class="InputText" id="txtStatus" style="HEIGHT: 20px" disabled tabIndex="7" readOnly
											maxLength="25" size="15" name="txtStatus" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 99px"></TD>
									<TD colSpan="3"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"><INPUT class="Inputbutton" id="cmdNew" style="WIDTH: 81px; HEIGHT: 20px" onclick="cmdNew_OnClick();"
											tabIndex="8" type="button" value="New" name="cmdNew" runat="server" accessKey="N">&nbsp;<INPUT class="Inputbutton" id="cmdUpdate" style="WIDTH: 81px; HEIGHT: 20px" disabled onclick="return cmdUpdate_Click();"
											tabIndex="9" type="submit" value="Update" name="cmdUpdate" runat="server" accessKey="U">
										<INPUT class="Inputbutton" id="cmdSave" style="WIDTH: 81px; HEIGHT: 20px" onclick="return cmdSave_OnClick();"
											tabIndex="10" type="submit" value="Save" name="cmdSave" runat="server" accessKey="S"></TD>
								</TR>
							</table>
						</TD>
					</TR>
					<TR>
						<TD vAlign="top"><asp:label id="Label2" runat="server" CssClass="pageTitle" Height="20px" Width="328px" Font-Size="X-Small"
								Font-Bold="True">View Customer Id Client Mapping</asp:label></TD>
					</TR>
					<tr>
						<td vAlign="top">
							<table style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								width="100%">
								<TR>
									<TD style="WIDTH: 97px">Customer ID</TD>
									<TD style="WIDTH: 386px"><INPUT class="InputText" id="txtSearchCustomerId" style="WIDTH: 145px; HEIGHT: 20px" tabIndex="11"
											maxLength="14" onchange="ClearDescription('txtName1'); GET_DECRIPTION_FOR_CODE('','HOLDER',document.all('txtClientID1').value,'txtName1,txtSecondHolderName,txtThirdHolderName');"
											size="18" name="txtSearchCustomerId" runat="server"></TD>
									<TD style="WIDTH: 85px">Client ID</TD>
									<TD><INPUT class="inputtext" id="txtClientID" style="WIDTH: 61px; HEIGHT: 20px" tabIndex="12"
											type="text" maxLength="8" onchange="addZerosToLeft(this);" size="10" name="txtClientID"
											runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientID" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientID_Onclick();"
											tabIndex="13" name="cmdClientID" type="button" value="...">...</BUTTON></TD>
								</TR>
								<TR>
									<td style="WIDTH: 97px; HEIGHT: 22px">Entry On From</td>
									<td style="WIDTH: 386px; HEIGHT: 22px"><INPUT class="InputText" id="txtFromDate" onkeydown="date_onkeydown();" style="WIDTH: 81px; HEIGHT: 20px"
											tabIndex="14" type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp; 
										To &nbsp;<INPUT class="InputText" id="txtToDate" onkeydown="date_onkeydown();" style="WIDTH: 81px; HEIGHT: 20px"
											tabIndex="15" type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToDate" runat="server">
									</td>
									<TD style="WIDTH: 85px; HEIGHT: 22px">Status</TD>
									<TD style="HEIGHT: 22px"><asp:dropdownlist id="lstMappingStatus" tabIndex="16" runat="server" Height="24px" Width="168px">
											<asp:ListItem Value="ALL" Selected="True">ALL</asp:ListItem>
											<asp:ListItem Value="A">Active</asp:ListItem>
											<asp:ListItem Value="D">Deactive</asp:ListItem>
										</asp:dropdownlist></TD>
								</TR>
								<tr>
									<td align="right" colSpan="4"><INPUT id="hdnRClients" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnRClients"
											runat="server"><INPUT id="hdnCClients" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnCClients"
											runat="server"><INPUT id="hdnClientId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnClientId"
											runat="server"><INPUT class="Inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
											onclick="return cmdSearch_OnClick();" tabIndex="17" type="submit" value="Search" name="cmdSearch" runat="server">
										<INPUT class="Inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="cmdClear_OnClick();" tabIndex="18" type="button" value="Clear" name="cmdClear"
											runat="server"></td>
								</tr>
							</table>
						</td>
					</tr>
					<tr>
						<td>
							<TABLE style="OVERFLOW: auto" width="100%">
								<tr>
									<td><asp:xml id="XmlViewCustDetails" runat="server" TransformSource="css/ViewCustomerDetails.xslt"></asp:xml></td>
								</tr>
							</TABLE>
						</td>
					</tr>
					<tr>
						<td align="right"><input class="Inputbutton" id="cmdRelease" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="19"
								type="submit" value="Map" name="cmdRelease" runat="server" accessKey="L"> <INPUT class="Inputbutton" id="cmdCancel" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="20"
								type="submit" value="Unmap" name="cmdCancel" runat="server" accessKey="A">&nbsp;<INPUT class="Inputbutton" id="cmdUnmapRelease" style="WIDTH: 97px; HEIGHT: 20px" tabIndex="21"
								type="submit" value="Unmap Release" name="cmdUnmapRelease" runat="server">
						</td>
					</tr>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
