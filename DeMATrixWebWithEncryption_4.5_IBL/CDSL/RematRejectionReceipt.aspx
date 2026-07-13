<%@ Page language="c#" Codebehind="RematRejectionReceipt.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.RematRejectionReceipt" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>LostSlips</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>

	
	function ClearFilter()
	{
	document.all("txtFromClientId").value="";
	document.all("txtToClientId").value="";
	document.all("txtSearchSlipSeries").value="";
	document.all("txtSearchFromSlip").value="";
	document.all("txtSearchToSlip").value="";
	document.all("txtFromDate").value="dd/mm/yyyy";
	document.all("txtToDate").value="dd/mm/yyyy";
	document.all("lstStatus").selectedIndex = 0;
	document.all("txtRcvdFrom").value="dd/mm/yyyy";
	document.all("txtRcvdTo").value="dd/mm/yyyy";
	document.all("txtDRNFrom").value="";
	document.all("txtDRNTo").value="";
	}
		
	function addhandlers(f)
	{
	/*
      try{document.all("ddlInstType").focus();} 
	  catch(e){}*/
	  //cmdToggleFilter_Onclick(document.all("hdnFilterFlag").value);
       
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
	       if (
					 e.name == "txtSearchFromSlip" ||
					 e.name == "txtSearchToSlip" ||
					 e.name == "txtFromClientId"||
					 e.name == "txtToClientId" ||
					 e.name == "txtDRNFrom"||
					 e.name == "txtDRNTo"
					 )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')");
			}
			else if (e.name == "txtSearchSlipSeries" )
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}    
			else if (e.name == "txtFromDate" ||
					e.name == "txtToDate"||
					e.name == "txtRcvdFrom"||
					e.name == "txtRcvdTo")
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}         
		}  
		 return true ;
	}
	
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
			return;
		}
		
	function ValReject()
	{
	var strCsv=document.all("chkReject");
	 var i=0;
	 var cnt=0;
	 if(strCsv==null)
	 {
		alert("Please Select Record For Rejection");
		return false;
	 }
	 if(strCsv.length == undefined)
	 {
			if(strCsv.checked==true)
			{
				var DRN=strCsv.value.toString().substring(0,strCsv.value.toString().indexOf('$'));
				txtRecptDate_onchange(DRN,document.all("txtRecptDate"+''+DRN).value);
				var RejDate=strCsv.value.toString().substring(strCsv.value.toString().indexOf('$')+1,strCsv.value.toString().indexOf('#'));
				if(RejDate=="N" || RejDate=="dd/mm/yyyy")
					{
						cnt++;		
					}
			}
			else
			{
				alert("Please Select Record For Rejection");
				return false;
			}
	 }
	 else
	 {
		for(i=0;i<strCsv.length;i++)
		{
			if(strCsv[i].checked==true)
			{
				var DRN=strCsv[i].value.toString().substring(0,strCsv[i].value.toString().indexOf('$'));
				txtRecptDate_onchange(DRN,document.all("txtRecptDate"+''+DRN).value);
				var RejDate=strCsv[i].value.toString().substring(strCsv[i].value.toString().indexOf('$')+1,strCsv[i].value.toString().indexOf('#'));
				if(RejDate=="N" || RejDate=="dd/mm/yyyy")
					{
						cnt++;		
					}
			}
		}
	 }
	 if(cnt>0)
	 {
		alert("Please Enter Proper Date.")
		return false;
	 }
	 
	 if(document.all("hdnDRN").value=="")
	 {
		alert("Please Select Record For Rejection");
		return false;
	 }
	 else
	 {
		return true;
	 }
	}
	
	function CopyTo(mVal,ctrl)
	{
	document.all(ctrl).value=mVal;
	}
	function Validate_Form()
	{
			document.all("hdnDRN").value='';
			var sErrors="";
	 		var FDate=trim((document.all("txtFromDate").value));
			var TDate=trim((document.all("txtToDate").value));
			var RcvdFDate=trim((document.all("txtRcvdFrom").value));  
			var RcvdTDate=trim((document.all("txtRcvdTo").value));
			
				if(!ValidateDate(FDate))
				{
					//sErrors = sErrors + " Invalid From Date";
					return false;
				}
			
				if(!ValidateDate(TDate))
				{
					//sErrors = sErrors + " Invalid To Date";	
					return false;
				}		
			/*		
				if(FDate <>'dd/mm/yyyy' && TDate=='dd/mm/yyyy')
				{
				 sErrors = sErrors + " Invalid To Entry On Date";
				}
			
				if(FDate =='dd/mm/yyyy' && TDate<>'dd/mm/yyyy')
				{
				 sErrors = sErrors + " Invalid From Entry On Date";
				}
				*/	
				if((isDate(FDate,'dd/mm/yyyy')) && isDate(TDate,'dd/mm/yyyy'))		
				{
					if(!compareDates(FDate,TDate))
						sErrors = sErrors + " To Date Must be Greater than From Date";			
				}
				
				if(!ValidateDate(RcvdFDate))
				{
					//sErrors = sErrors + " Invalid Recieved From Date";
					return false;
				}
				
				if(!ValidateDate(RcvdTDate))
				{
					return false;
					//sErrors = sErrors + " Invalid Recieved To Date";
				}	
				/*	
				if(RcvdFDate != 'dd/mm/yyyy' && RcvdTDate=='dd/mm/yyyy')
				{
				 sErrors = sErrors + " Invalid To Entry On Date";
				}
			
				if(RcvdFDate =='dd/mm/yyyy' && RcvdTDate !='dd/mm/yyyy')
				{
				 sErrors = sErrors + " Invalid From Entry On Date";
			
				}
				*/
				
				if((isDate(RcvdFDate,'dd/mm/yyyy')) && isDate(RcvdTDate,'dd/mm/yyyy'))		
				{
					if(!compareDates(RcvdFDate,RcvdTDate))
						sErrors = sErrors + " Received To Date Must be Greater than Received From Date";			
				}
			
			if(document.all("txtDRNFrom").value=="" && document.all("txtDRNTo").value != "" )
			{
			 sErrors = sErrors +" Invalid From DRN";
			}
			
			if(document.all("txtDRNFrom").value != "" && document.all("txtDRNTo").value == "" )
			{
			 sErrors = sErrors +" Invalid To DRN";
			}
		
			if(document.all("txtDRNFrom").value != "" && document.all("txtDRNTo").value != "")
			{
			 if(document.all("txtDRNFrom").value > document.all("txtDRNTo").value)
				sErrors = sErrors +" To DRN Should Be Greater Than From DRN";
			}
			
			
			if(document.all("txtSearchFromSlip").value=="" && document.all("txtSearchToSlip").value != "" )
			{
			 sErrors = sErrors +" Invalid From Slip";
			}
			
			if(document.all("txtSearchFromSlip").value != "" && document.all("txtSearchToSlip").value == "" )
			{
			 sErrors = sErrors +" Invalid To Slip";
			}
				
			if(document.all("txtSearchFromSlip").value != "" && document.all("txtSearchToSlip").value != "")
			{
			 if(document.all("txtSearchFromSlip").value > document.all("txtSearchToSlip").value)
				sErrors = sErrors +" To Slip Should Be Greater Than From Slip";
			}
	
			if(document.all("txtFromClientId").value=="" && document.all("txtToClientId").value != "" )
			{
			 sErrors = sErrors +" Invalid From Client ID";
			}
				
			if(document.all("txtFromClientId").value != "" && document.all("txtToClientId").value == "" )
			{
			 sErrors = sErrors +" Invalid To Client ID";
			}
			
			if(document.all("txtFromClientId").value != "" && document.all("txtToClientId").value != "")
			{
			 if(document.all("txtFromClientId").value > document.all("txtToClientId").value)
				sErrors = sErrors +" To Client ID Should Be Greater Than From Client ID";
			}
			if(sErrors == "")
			{
				return true;
			}
			else
			{
				alert(sErrors);
				return false;
			}
			
	}
	
	function ValidateEntry()
	{
		 sErrors =  sErrors + "\nMissing From Slip No";
		if(sErrors == "")
		{
			return true;
		}
		else
		{
			alert(sErrors);
			return false;
		}
	}
	
	function On_Load()
	{
		var mDpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
		document.all("txtFromClientDPID").value = mDpId;
		document.all("txtToClientDPID").value = mDpId;
		document.all("hdnFDPID").value = mDpId;
		document.all("hdnTDPID").value = mDpId;
	}
	
	//addhandlers(document.all);
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();On_Load();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 100%; VISIBILITY: visible; TOP: 10px; LEFT: 50px">
			<form id="LostSlips" method="post" runat="server">
				<table style="BORDER-BOTTOM: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-RIGHT: white 1px solid"
					cellSpacing="0" cellPadding="0" border="0">
					<TR>
						<TD colSpan="4"><asp:label id="lblTitle" runat="server" Font-Bold="True" CssClass="pagetitle" Font-Size="X-Small"
								Width="216px">Remat Rejection Receipt</asp:label><STRONG><INPUT id="hdnOprMode" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnOprMode"
									runat="server"><INPUT id="hdnUserId" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId"
									runat="server"><INPUT class="InputText" id="hdnFilterFlag" style="WIDTH: 18px; DISPLAY: none; HEIGHT: 19px"
									maxLength="2" size="1" name="txtSchemeCode" runat="server"></STRONG></TD>
					</TR>
					<TR>
						<TD colSpan="4"><asp:label id="lblMessage" runat="server" Width="100%" ForeColor="Red"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table2" style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 95%; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
					cellSpacing="0" cellPadding="0" border="0" width="95%">
					<tr>
						<td style="HEIGHT: 22px">Slip Series</td>
						<td style="WIDTH: 224px; HEIGHT: 22px"><INPUT class="inputtext" id="txtSearchSlipSeries" style="WIDTH: 60px; HEIGHT: 20px" maxLength="8"
								size="7" name="txtFromSlipNo" runat="server">&nbsp;No From <INPUT class="inputtext" id="txtSearchFromSlip" style="WIDTH: 80px; HEIGHT: 20px" onchange="CopyTo(this.value,'txtSearchToSlip')"
								maxLength="16" size="8" name="Text1" runat="server">&nbsp;To</td>
						<td style="WIDTH: 95px; HEIGHT: 22px"><INPUT class="inputtext" id="txtSearchToSlip" style="WIDTH: 80px; HEIGHT: 20px" maxLength="16"
								size="8" name="Text1" runat="server"></td>
						<td style="HEIGHT: 22px"></td>
					</tr>
					<tr>
						<td style="HEIGHT: 17px">Client Id</td>
						<td style="WIDTH: 224px; HEIGHT: 17px"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 70px; HEIGHT: 20px" readOnly
								maxLength="16" size="6" name="txtFromClientDPID" runat="server" disabled>&nbsp;<INPUT class="inputtext" id="txtFromClientId" style="WIDTH: 96px; HEIGHT: 20px" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId')"
								maxLength="8" size="10" name="txtFromClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="cmdFromSearchClient">&nbsp;To</td>
						<td style="WIDTH: 95px; HEIGHT: 17px"><INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 94px; HEIGHT: 20px" readOnly
								maxLength="16" size="10" name="txtToClientDPID" runat="server" disabled>&nbsp;</td>
						<td style="HEIGHT: 17px">
							<INPUT class="InputText" id="txtToClientId" style="WIDTH: 96px; HEIGHT: 20px" onchange="addZerosToLeft(this);"
								maxLength="8" name="txtToClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
								type="button" value="..." name="cmdToSearchClient"></td>
					<TR>
						<TD>RRN</TD>
						<TD style="WIDTH: 224px"><INPUT class="inputtext" id="txtDRNFrom" style="WIDTH: 86px; HEIGHT: 20px" onchange="CopyTo(this.value,'txtDRNTo')"
								maxLength="16" size="8" name="txtDRNFrom" runat="server">&nbsp;To <INPUT class="inputtext" id="txtDRNTo" style="WIDTH: 86px; HEIGHT: 20px" maxLength="16"
								size="8" name="txtDRNTo" runat="server"></TD>
						<TD style="WIDTH: 95px"></TD>
						<TD></TD>
					</TR>
					<tr>
						<td>Entry Date From</td>
						<td style="WIDTH: 224px"><INPUT class="inputText" id="txtFromDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
								value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To <INPUT class="inputText" id="txtToDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
								value="dd/mm/yyyy" name="txtToDate" runat="server"></td>
						<td style="WIDTH: 95px">RRF Inward</td>
						<td><INPUT class="inputText" id="txtRcvdFrom" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
								value="dd/mm/yyyy" name="txtRcvdFrom" runat="server">&nbsp;To <INPUT class="inputText" id="txtRcvdTo" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
								size="9" value="dd/mm/yyyy" name="txtRcvdTo" runat="server"></td>
					</tr>
					<tr>
						<td>Status</td>
						<td style="WIDTH: 224px"><SELECT id="lstStatus" style="WIDTH: 110px" name="lstStatus" runat="server">
								<OPTION value="ALL" selected>All</OPTION>
								<OPTION value="1">Received</OPTION>
								<OPTION value="2">Not Received</OPTION>
							</SELECT><INPUT id="hdnDRN" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnDRN"
								runat="server"><INPUT id="hdnFDPID" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnFDPID"
								runat="server"><INPUT id="hdnTDPID" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnTDPID"
								runat="server"></td>
						<td style="WIDTH: 95px"></td>
						<td></td>
					</tr>
				</TABLE>
				<TABLE id="Table2" style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 95%; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
					cellSpacing="0" cellPadding="0" border="0" width="95%">
					<TR>
						<TD colSpan="2"><asp:button id="cmdFirst" accessKey="[" runat="server" CssClass="InputButton" Width="20px" Text="<<"
								Height="20px" Enabled="False"></asp:button><asp:button id="cmdPrev" accessKey="," runat="server" CssClass="InputButton" Width="20px" Text="<"
								Height="20px"></asp:button>&nbsp; Page &nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
							<asp:button id="cmdNext" accessKey="." runat="server" CssClass="InputButton" Width="20px" Text=">"
								Height="20px"></asp:button><asp:button id="cmdLast" accessKey="[" runat="server" CssClass="InputButton" Width="20px" Text=">>"
								Height="20px" Enabled="False"></asp:button>&nbsp;</TD>
						<TD colspan="2" align="right"><INPUT class="inputbutton" id="CmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
								onclick="return Validate_Form();" type="submit" value="Search" name="CmdSearch" runat="server">
							<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								onclick="ClearFilter();" type="button" value="Clear" name="cmdClear"> <INPUT class="inputbutton" id="CmdReject" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="r"
								onclick="return ValReject();" type="submit" value="Received" name="CmdReject" runat="server">
						</TD>
					</TR>
				</TABLE>
				<TABLE id="Table2" style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 95%; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
					cellSpacing="0" cellPadding="0" border="0" width="95%">
					<TR>
						<TD>
							<asp:xml id="xmlLostSlips" runat="server" TransformSource="css/RematRejectionReceipt.xslt"></asp:xml>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
