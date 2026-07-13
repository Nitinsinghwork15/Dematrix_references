<%@ Page language="c#" Codebehind="DTS_POD.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.DTS_POD" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>DTS_POD</title>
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
		<script>
		var count=0;
	function lstStatus_Onchange()
	{
		var status = document.all("lstStatus").value;
		if(status == 'Confirmed')
		{	
			document.all("cmdConfirm").style.display="none"
		}
		else
		{
			document.all("cmdConfirm").style.display="inline"
		}
	}
	function autoFillConfirmNos(SeedCtrl)
	{
	var SeedCtrlName = SeedCtrl.name;
	var SeedCtrlValue = SeedCtrl.value;
	var CtrlList = document.all(SeedCtrlName);
		if(CtrlList(0) == SeedCtrl)
		{
			if(!confirm("Do you want to fill the remaining values automatically"))
				return;
			for(var i=1;i<CtrlList.length;i++)
			{
				CtrlList(i).value = (SeedCtrlValue * 1)+ (i*1);
				setConfirmation(CtrlList(i).DispSrNo);
			}
		}
	}
		
function setConfirmation(DispSrNo)
{
	var ele = document.getElementById(DispSrNo);
	var confirmDt = document.getElementById('dt'+DispSrNo).value;
	var confirmNo = document.getElementById('no'+DispSrNo).value;
	ele.value=DispSrNo+"$"+confirmNo+"~"+confirmDt;
	ele.checked=true;
}
	function cmdConfirm_onclick()
	{
	var eleConfirmList = document.getElementsByName("chkConfirmNo");
	var chkCount = 0;
	var dtErr="";
	var dtErr1="";
	var dtErr2="";
	var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
	  for(var i = 0; i < eleConfirmList.length; i++)
      {
		if(eleConfirmList[i].checked)
		{
		chkCount=chkCount+ 1;
		var DispSrNo = eleConfirmList[i].id;
		setConfirmation(DispSrNo);
		var confirmDt = document.all('dt'+DispSrNo).value;
		var DispDt = document.all('tdDispDt'+DispSrNo).innerText;
		//alert(dtErr);
			if((!ValidateDate(confirmDt)) || (confirmDt == "dd/mm/yyyy"))
				dtErr = dtErr + DispSrNo + " ";	
			else
			{
			if(!compareDates(confirmDt,BusinessDate))
				dtErr1 = dtErr1 + DispSrNo + " ";	
		
			if(!compareDates(DispDt,confirmDt))
				dtErr2 = dtErr2 + DispSrNo + " ";	
				
			}
		}       
      }  
      if(chkCount == 0)
      {
      alert("Please enter confirmation no. and date");
      return false;
      }
      var sErrors="";
      if(dtErr != "")
      {
		sErrors = sErrors + "Error, Invalid confirmation date(s) for the following Dispatch serial no(s) "+"\n"+ dtErr;
      }
      
      if(dtErr1 != "")
      {
		sErrors = sErrors +  "\nError, Confirmation date must be less than or equal to business date for the following Dispatch serial no(s) "+"\n"+ dtErr1;
      }
      if(dtErr2 != "")
      {
		sErrors = sErrors +  "\nError, Confirmation date must be greater than or equal to Dispatch date for the following Dispatch serial no(s) "+"\n"+ dtErr2;
      }
      if(sErrors != "")
      {
      alert(sErrors);
      return false;
      }
      else
      {
      return true;
      }
	}
		function addhandlers(f)
		{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
               if (e.name == "txtDispDateFrom" ||  
				 e.name == "txtDispDateTo") 

			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 
			else if (e.name == "txtSearchLocationId" ||
				 e.name == "txtConsignNoFrom" ||
				 e.name == "txtConsignNoTo" ||
				 e.name == "txtCourierCode")
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}  
			
			else if (e.name == "txtDispatchTo" )
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}    
			
			else if (e.name == "txtDispSrNoFrom" ||
			e.name == "txtDispSrNoTo" || e.name == "txtDrnFrom" ||  e.name == "txtDrnTo")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}    
		}  
		 return true ;
	}
	function cmdSearchCourier_onclick()
	{
		var retVal;
		retVal = window.showModalDialog("../core/frameCourierMasterHelpList.htm"); 
		if(retVal == null)
			return;
		/*var retVal;
		retVal = window.showModalDialog("../core/CourierMasterHelpList.aspx"); 
		if(retVal == null)
			return;*/
		document.all("txtCourierCode").value=retVal.CourierCode;
		document.all("txtCourierName").value=retVal.CourierName;
	}
	function ValidateSearch()
	{
		var sRetValue = true 
		var txtFromDisp = document.all("txtDispDateFrom").value ;
		var txtToDisp  = document.all("txtDispDateTo").value ;
		
		var txtFromConsignNo = document.all("txtConsignNoFrom").value ;
		var txtToConsignNo = document.all("txtConsignNoTo").value ;
		
		var txtFromDispSrNo = document.all("txtDispSrNoFrom").value ;
		var txtToDispSrNo  = document.all("txtDispSrNoTo").value ;
		
		var txtFromDRN = document.all("txtDrnFrom").value ;
		var txtToDRN = document.all("txtDrnTo").value ;
		
		var sError="" ;
		
		// validate Consignment number range
		if((txtFromConsignNo=="" && txtToConsignNo!= "") || (txtToConsignNo=="" && txtFromConsignNo!= ""))
		{
			sError = sError +"Enter valid confirm number range" +"\n";
		}
		if(txtFromConsignNo !="" && txtToConsignNo != "")
		{
			if(parseInt(txtFromConsignNo) > parseInt(txtToConsignNo))
			sError = sError +"To confirm number must be greater than From confirm number" +"\n";
		}
		
		// validate Disp sr Number range
		if((txtFromDispSrNo=="" && txtToDispSrNo!= "") || (txtToDispSrNo=="" && txtFromDispSrNo!= ""))
		{
			sError = sError +"Enter valid dispatch serial number range" +"\n";
		}
		if(txtFromDispSrNo !="" && txtToDispSrNo != "")
		{
			if(parseInt(txtFromDispSrNo) > parseInt(txtToDispSrNo))
			sError = sError +"To dispatch serial number must be greater than From dispatch serial number" +"\n";
		}
		
		// validate DRN range
		if((txtFromDRN=="" && txtToDRN != "") || (txtToDRN=="" && txtFromDRN != ""))
		{
			sError = sError +"Enter valid DRN range" +"\n";
		}
		if(txtFromDRN !="" && txtToDRN != "")
		{ 
			if( parseInt(txtFromDRN)> parseInt(txtToDRN))
			{
				sError = sError +"To DRN must be greater than From DRN" +"\n";
			}
			
		}
		
		// validate Entry date range
		if((txtFromDisp=="dd/mm/yyyy" && txtToDisp!= "dd/mm/yyyy") || (txtToDisp=="dd/mm/yyyy" && txtFromDisp!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Entry date range" +"\n";
		}
		
		if(txtFromDisp != "dd/mm/yyyy" && txtToDisp != "dd/mm/yyyy")
		{
			if((isDate(txtFromDisp,'dd/mm/yyyy')) && isDate(txtToDisp,'dd/mm/yyyy'))		
			{
				if(!compareDates(txtFromDisp,txtToDisp))
				{
				sError = sError +"Dispatch From date can not be greater than Dispatch To date" +"\n";
				
				}
			}
			else
			{
				return false;
			}
		}
		
		if(sError == "")
		{
			return true;
		}
		else
		{
			alert(sError);
			return false;
		}
			
	}
	
	
	function Clear()
	{
		document.all("txtCourierCode").value="";
		document.all("txtConsignNoFrom").value="";
		document.all("txtCourierName").value="";
		document.all("txtDispatchTo").value="";
		document.all("txtDispSrNoFrom").value="";
		document.all("txtDispSrNoTo").value="";
		document.all("txtConsignNoFrom").value="";
		document.all("txtConsignNoTo").value="";
		document.all("txtDrnFrom").value="";
		document.all("txtDrnTo").value="";
		document.all("lstDispatchMode").selectedIndex= 0 ;
		document.all("lstDocumentType").selectedIndex= 0 ;
		document.all("lstStatus").selectedIndex= 0 ;
		document.all("txtDispDateFrom").value="dd/mm/yyyy";
		document.all("txtDispDateTo").value="dd/mm/yyyy";
	}

		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);lstStatus_Onchange();">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 96%; POSITION: absolute; TOP: 5px">
			<form id="DTS_POD" method="post" runat="server">
				<TABLE id="pnlMain" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Width="328px">Proof Of Dispatch</asp:label></B></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR vAlign="top">
						<TD>
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TBODY>
									<TR>
										<TD>Document Type</TD>
										<TD style="WIDTH: 295px"><SELECT id="lstDocumentType" style="WIDTH: 224px" name="lstDocumentType" runat="server"></SELECT></TD>
										<TD>Disp Sr. No From</TD>
										<TD><INPUT class="InputText" id="txtDispSrNoFrom" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="10" name="txtDispSrNoFrom" onchange="CopyTo(this.value,'txtDispSrNoTo')"
												runat="server"></TD>
										<TD>To</TD>
										<TD><INPUT class="InputText" id="txtDispSrNoTo" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="10" name="txtDispSrNoTo" runat="server"></TD>
									</TR>
									<TR>
										<TD>Dispatch Mode</TD>
										<TD style="WIDTH: 295px"><SELECT id="lstDispatchMode" style="WIDTH: 167px" name="Select1" runat="server"></SELECT></TD>
										<TD>Disp&nbsp;Date From</TD>
										<TD><INPUT class="InputText" id="txtDispDateFrom" onkeydown="date_onkeydown();" style="WIDTH: 95px; HEIGHT: 20px"
												type="text" maxLength="10" value="dd/mm/yyyy" name="txtDispDateFrom" runat="server"></TD>
										<TD>To</TD>
										<TD><INPUT class="InputText" id="txtDispDateTo" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="10" value="dd/mm/yyyy" name="txtDispDateTo" runat="server"></TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 21px">Status</TD>
										<TD style="WIDTH: 295px; HEIGHT: 21px"><asp:dropdownlist id="lstStatus" runat="server" Width="111px">
												<asp:ListItem Value="All">All</asp:ListItem>
												<asp:ListItem Value="Confirmed">Confirmed</asp:ListItem>
												<asp:ListItem Value="Pending">Pending</asp:ListItem>
												<asp:ListItem Value="UnDelivered">UnDelivered</asp:ListItem>
											</asp:dropdownlist></TD>
										<TD style="HEIGHT: 21px">Confirm No From</TD>
										<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtConsignNoFrom" onchange="CopyTo(this.value,'txtConsignNoTo')"
												style="WIDTH: 95px; HEIGHT: 20px" type="text" maxLength="20" size="10" name="txtConsignNoFrom" runat="server"></TD>
										<TD style="HEIGHT: 21px">To&nbsp;</TD>
										<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtConsignNoTo" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="20" name="txtConsignNoTo" runat="server"></TD>
									</TR>
									<TR>
										<TD>Courier Code</TD>
										<TD style="WIDTH: 295px"><INPUT class="InputText" id="txtCourierCode" style="WIDTH: 44px; HEIGHT: 20px" type="text"
												maxLength="6" size="2" name="txtCourierCode" runat="server"> <INPUT class="InputText" id="txtCourierName" style="WIDTH: 151px; HEIGHT: 20px" type="text"
												maxLength="10" size="19" name="Text1" runat="server"> <INPUT class="InputButton" id="cmdSearchCourier" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchCourier_onclick();"
												type="button" value="..." name="cmdSearchFormatIds"></TD>
										<TD>DRN No From</TD>
										<TD><INPUT class="InputText" id="txtDrnFrom" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="14" name="txtDrnFrom" onchange="CopyTo(this.value,'txtDrnTo')" runat="server"></TD>
										<TD>To</TD>
										<TD align="left"><INPUT class="InputText" id="txtDrnTo" style="WIDTH: 95px; HEIGHT: 20px" type="text" maxLength="14"
												name="txtDrnTo" runat="server"></TD>
									</TR>
									<TR>
										<TD>Dispatch To
										</TD>
										<TD style="WIDTH: 229px" colSpan="3"><INPUT class="InputText" id="txtDispatchTo" style="WIDTH: 392px; HEIGHT: 20px" type="text"
												maxLength="500" size="60" name="txtDispatchTo" runat="server"></TD>
										<TD></TD>
										<TD align="left"></TD>
									</TR>
									<TR>
										<TD></TD>
						</TD>
						<TD style="WIDTH: 295px">&nbsp;</TD>
						<TD></TD>
						&nbsp;</TD>
						<TD></TD>
						<TD></TD>
						<TD align="right"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
								onclick="return ValidateSearch();" type="submit" value="Search" name="cmdSearch" runat="server">
							<INPUT class="InputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="C"
								onclick="Clear();" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
				</TD></TR>
				<TR>
					<TD>
						<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
							cellSpacing="0" cellPadding="0" width="100%" border="0">
							<TR style="DISPLAY: inline">
								<TD style="HEIGHT: 12px">
									<asp:button id="cmdFirst" accessKey="{" designtimesp="18466" runat="server" Width="20px" CssClass="InputButton"
										Text="<<" Height="20px"></asp:button><asp:button id="cmdPrev" accessKey="<" runat="server" CssClass="InputButton" Width="20px" Height="20px"
										Text="<"></asp:button>&nbsp;page&nbsp;
									<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
									of&nbsp;
									<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;&nbsp;
									<asp:button id="cmdNext" accessKey=">" runat="server" CssClass="InputButton" Width="20px" Height="20px"
										Text=">"></asp:button>
									<asp:button id="cmdLast" accessKey="}" designtimesp="18471" runat="server" Width="20px" CssClass="InputButton"
										Text=">>" Height="20px"></asp:button><asp:label id="lblTotRecs" runat="server" Width="360px"></asp:label></TD>
							</TR>
							<TR>
								<TD>
									<div style="OVERFLOW: auto; HEIGHT: 185px"><asp:xml id="XmlPOD" runat="server" TransformSource="css/DTS_POD.xslt"></asp:xml></div>
								</TD>
							</TR>
							<TR>
								<TD style="BACKGROUND-COLOR: silver" align="right" colSpan="1" rowSpan="1"><INPUT class="InputButton" id="cmdConfirm" style="WIDTH: 90px; HEIGHT: 20px" accessKey="O"
										onclick="return cmdConfirm_onclick();" type="submit" value="Confirm" name="cmdConfirm" runat="server"></TD>
							</TR>
						</TABLE>
					</TD>
				</TR>
				</TBODY></TABLE></form>
		</DIV>
	</body>
</HTML>
