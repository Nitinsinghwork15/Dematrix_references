<%@ Page language="c#" Codebehind="frmKYCRejectionReceipt.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmKYCRejectionReceipt" %>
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
	document.all("txtFromBORefNumber").value="";
	document.all("txtToBORefNumber").value="";
	document.all("txtFromKRAAckId").value="";
	document.all("txtToKRAAckId").value="";
	document.all("txtFromDate").value="dd/mm/yyyy";
	document.all("txtToDate").value="dd/mm/yyyy";
	document.all("lstStatus").selectedIndex = 0;
	document.all("txtRcvdFrom").value="dd/mm/yyyy";
	document.all("txtRcvdTo").value="dd/mm/yyyy";
	}
		
	function addhandlers(f)
	{
	     for(var i = 0; i < f.length; i++){
         var e = f[i];      
	       if (
					 e.name == "txtFromKRAAckId" ||
					 e.name == "txtToKRAAckId" 
					 )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')");
			}
			else if (e.name == "txtFromDate" ||
					e.name == "txtToDate"||
					e.name == "txtRcvdFrom"||
					e.name == "txtRcvdTo")
			{        
				e.onkeydown = new Function("date_onkeydown();");			
			}    
			else if (e.name == "txtFromBORefNumber" ||
					e.name == "txtToBORefNumber")
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}   
			     
		}  
		 return true ;
	}
	
		
	function ValReject()
	{
	
	 if(document.all("hdnBoRefId").value=="")
	 {
		alert("Please select record for rejection");
		return false;
	 }
	 var strCsv=document.all("chkReject");
	 var i=0;
	 var cnt=0;
	 if(strCsv)
	 {
		if(strCsv.length=='undefined')
		{
				if(strCsv.checked==true)
				{
					var BoREfNo=strCsv.value.toString().substring(0,strCsv.value.toString().indexOf('$'));
					txtRecptDate_onchange(BoREfNo,document.all("txtRecptDate"+''+BoREfNo).value);
					var RejDate=strCsv.value.toString().substring(strCsv.value.toString().indexOf('$')+1,strCsv.value.toString().indexOf('#'));
					if(RejDate=="N" || RejDate=="dd/mm/yyyy")
						{
							cnt++;		
						}
				}
				else
				{
					alert("Please select record for rejection");
					return false;
				}
		}
		else
		{
			for(i=0;i<strCsv.length;i++)
			{
				if(strCsv[i].checked==true)
				{
					var BoREfNo=strCsv[i].value.toString().substring(0,strCsv[i].value.toString().indexOf('$'));
					txtRecptDate_onchange(BoREfNo,document.all("txtRecptDate"+''+BoREfNo).value);
					var RejDate=strCsv[i].value.toString().substring(strCsv[i].value.toString().indexOf('$')+1,strCsv[i].value.toString().indexOf('#'));
					var RejRemarks=strCsv[i].value.toString().substring(strCsv[i].value.toString().indexOf('#')+1,strCsv[i].value.toString().indexOf('|'));
					if(RejDate=="N" || RejDate=="dd/mm/yyyy" || RejRemarks == "")
						{
							cnt++;		
						}
				}
			}
		}
	}
	 if(cnt>0)
	 {
		alert("Please enter proper rejection receipt date or remarks both fields are mandatory.")
		return false;
	 }
	 return true;
		
	}
	
	function CopyTo(mVal,ctrl)
	{
		document.all(ctrl).value=mVal;
	}
	
	function ValidateSearch()
	{
	
	
		var sRetValue = true 
		var txtFromEntry = document.all("txtFromDate").value ;
		var txtToEntry  = document.all("txtToDate").value ;
		
		var txtFromKRAId = document.all("txtFromKRAAckId").value ;
		var txtToKRAId  = document.all("txtToKRAAckId").value ;
		
		var txtFromBOREfId = document.all("txtFromBORefNumber").value ;
		var txtToBOREfId  = document.all("txtToBORefNumber").value ;
		
		var txtRcvdFrom = document.all("txtRcvdFrom").value ;
		var txtRcvdTo = document.all("txtRcvdTo").value ;
		
		var sError="" ;
		
		// validate KRA Id range
		if((txtFromKRAId=="" && txtToKRAId!= "") || (txtToKRAId=="" && txtFromKRAId!= ""))
		{
			sError = sError +"Enter valid KRA Id range" +"\n";
		}
		if(txtFromKRAId !="" && txtToKRAId != "")
		{
			if(parseInt(txtFromKRAId) > parseInt(txtToKRAId))
			sError = sError +"To KRA Id must be greater than From KRA Id" +"\n";
		}
		
		// validate BO Ref Number range
		if((txtFromBOREfId=="" && txtToBOREfId!= "") || (txtToBOREfId=="" && txtFromBOREfId!= ""))
		{
			sError = sError +"Enter valid BO Reference range" +"\n";
		}
		if(txtFromBOREfId !="" && txtToBOREfId != "")
		{
			if(txtFromBOREfId > txtToBOREfId)
			sError = sError +"To BO Reference Number must be greater than From BO Reference Number" +"\n";
		}
		
		// validate Entry date range
		if((txtFromEntry=="dd/mm/yyyy" && txtToEntry!= "dd/mm/yyyy") || (txtToEntry=="dd/mm/yyyy" && txtFromEntry!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Entry date range" +"\n";
		}
		
		if(txtFromEntry != "dd/mm/yyyy" && txtToEntry != "dd/mm/yyyy")
		{
			if((isDate(txtFromEntry,'dd/mm/yyyy')) && isDate(txtToEntry,'dd/mm/yyyy'))		
			{
				if(!compareDates(txtFromEntry,txtToEntry))
				{
				sError = sError +"Entry From date can not be greater than Entry To date" +"\n";
				
				}
			}
			else
			{
				return false;
			}
		}
		// validate Rejection receipt date range
		
		if((txtRcvdFrom=="dd/mm/yyyy" && txtRcvdTo!= "dd/mm/yyyy") || (txtRcvdTo=="dd/mm/yyyy" && txtRcvdFrom!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Rejection date range" +"\n";
		}
		
		if(txtRcvdFrom != "dd/mm/yyyy" && txtRcvdTo != "dd/mm/yyyy")
		{
			if((isDate(txtRcvdFrom,'dd/mm/yyyy')) && isDate(txtRcvdTo,'dd/mm/yyyy'))		
			{
				if(!compareDates(txtRcvdFrom,txtRcvdTo))
				{
				sError = sError +"Rejection Received From date can not be greater than Rejection Received To date" +"\n";
				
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

	function body_onload()
	{
		InitializeMenuArea();
		addhandlers(document.all);
		
		if(document.all("hdnKRAType").value == "NDML")
		{
			loadjscssfile("../NSDL/css/eDPBOSS.css", "css") ;
			loadjscssfile("../NSDL/css/tabsheet.css", "css") ;
			loadjscssfile("../NSDL/css/menu.css", "css") ;
		}
		else
		{
			loadjscssfile("../CDSL/css/eDPBOSS.css", "css");
			loadjscssfile("../CDSL/css/tabsheet.css", "css") ;
			loadjscssfile("../CDSL/css/menu.css", "css") ;
		}
	}
	
	function loadjscssfile(filename, filetype)
	{
	if (filetype=="js")
	{ //if filename is a external JavaScript file
		var fileref=document.createElement('script');
		fileref.setAttribute("type","text/javascript");
		fileref.setAttribute("src", filename);
	}
	else if (filetype=="css")
	{ //if filename is an external CSS file
		var fileref=document.createElement("link");
		fileref.setAttribute("rel", "stylesheet");
		fileref.setAttribute("type", "text/css");
		fileref.setAttribute("href", filename);
	}
	if (typeof fileref!="undefined")
		document.getElementsByTagName("head")[0].appendChild(fileref);
	}
	
	
</script>
	</HEAD>
	<body language="javascript" onload="body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 100%; POSITION: absolute; TOP: 10px">
			<form id="LostSlips" method="post" runat="server">
				<table width="95%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Font-Bold="True" CssClass="pagetitle" Font-Size="X-Small"
								Width="216px">KYC Rejection Receipt</asp:label><STRONG><INPUT id="hdnKRAType" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnKRAType"
									runat="server"><INPUT id="hdnUserId" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId"
									runat="server"><INPUT class="InputText" id="hdnFilterFlag" style="DISPLAY: none; WIDTH: 18px; HEIGHT: 19px"
									type="text" maxLength="2" size="1" name="txtSchemeCode" runat="server"></STRONG></TD>
					</TR>
					<TR>
						<TD colSpan="4"><asp:label id="lblMessage" runat="server" Width="100%" ForeColor="Red"></asp:label></TD>
					</TR>
				</table>
				<table style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
					cellSpacing="0" cellPadding="0" width="95%" border="0">
					<tr>
						<td>&nbsp;BO Ref Number From</td>
						<td style="WIDTH: 255px"><INPUT class="inputtext" id="txtFromBORefNumber" style="WIDTH: 86px; HEIGHT: 20px" type="text"
								maxLength="35" onchange="CopyTo(this.value,'txtToBORefNumber')" size="8" name="txtFromBORefNumber" runat="server">&nbsp;&nbsp;To
							<INPUT class="InputText" id="txtToBORefNumber" style="WIDTH: 86px; HEIGHT: 20px" type="text"
								maxLength="35" size="4" name="txtToBORefNumber" runat="server">&nbsp;</td>
						<td style="WIDTH: 119px">KRA Ack Id&nbsp;From</td>
						<td><INPUT class="inputtext" id="txtFromKRAAckId" style="WIDTH: 118px; HEIGHT: 20px" type="text"
								maxLength="16" onchange="CopyTo(this.value,'txtToKRAAckId')" size="8" name="txtFromKRAAckId"
								runat="server">&nbsp;To <INPUT class="inputtext" id="txtToKRAAckId" style="WIDTH: 118px; HEIGHT: 20px" type="text"
								maxLength="16" size="8" name="txtToKRAAckId" runat="server">
						</td>
					</tr>
					<tr>
						<td>&nbsp;Entry Date From</td>
						<td><INPUT class="inputText" id="txtFromDate" style="WIDTH: 86px; HEIGHT: 20px" type="text"
								maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp; 
							To <INPUT class="inputText" id="txtToDate" style="WIDTH: 86px; HEIGHT: 20px" type="text" maxLength="10"
								value="dd/mm/yyyy" name="txtToDate" runat="server"></td>
						<td>Rejection Received From</td>
						<td><INPUT class="inputText" id="txtRcvdFrom" style="WIDTH: 86px; HEIGHT: 20px" type="text"
								maxLength="10" value="dd/mm/yyyy" name="txtRcvdFrom" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;To
							<INPUT class="inputText" id="txtRcvdTo" style="WIDTH: 86px; HEIGHT: 20px" type="text" maxLength="10"
								size="9" value="dd/mm/yyyy" name="txtRcvdTo" runat="server"></td>
					</tr>
					<tr>
						<td>&nbsp;Status</td>
						<td style="WIDTH: 255px"><SELECT id="lstStatus" style="WIDTH: 110px" name="lstStatus" runat="server">
								<OPTION value="ALL" selected>All</OPTION>
								<OPTION value="1">Received</OPTION>
								<OPTION value="2">Not Received</OPTION>
							</SELECT><INPUT id="hdnBoRefId" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoRefId"
								runat="server"></td>
						<td style="WIDTH: 119px"></td>
						<td></td>
					</tr>
				</table>
				<table style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
					cellSpacing="0" cellPadding="0" width="95%" border="0">
					<TR>
						<TD colSpan="2"><asp:button id="cmdFirst" accessKey="[" runat="server" CssClass="InputButton" Width="20px" Text="<<"
								Height="20px" Enabled="False"></asp:button>&nbsp;<asp:button id="cmdPrev" accessKey="," runat="server" CssClass="InputButton" Width="20px" Text="<"
								Height="20px"></asp:button>&nbsp; Page &nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
							<asp:button id="cmdNext" accessKey="." runat="server" CssClass="InputButton" Width="20px" Text=">"
								Height="20px"></asp:button>&nbsp;<asp:button id="cmdLast" accessKey="]" runat="server" CssClass="InputButton" Width="20px" Text=">>"
								Height="20px" Enabled="False"></asp:button>&nbsp;
							<asp:label id="lblTotRecs" runat="server" Width="360px"></asp:label></TD>
						<TD align="right" colSpan="2"><INPUT class="inputbutton" id="CmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
								onclick="return ValidateSearch();" type="submit" value="Search" name="CmdSearch" runat="server">
							<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								onclick="ClearFilter();" type="button" value="Clear" name="cmdClear">&nbsp;<INPUT class="inputbutton" id="CmdReject" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="r"
								onclick="return ValReject();" type="submit" value="Received" name="CmdReject" runat="server">
						</TD>
					</TR>
				</table>
				<table style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
					cellSpacing="0" cellPadding="0" width="95%" border="0">
					<TR>
						<TD>
							<!--<div id="divResult" style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 210px">--><asp:xml id="xmlKYCRejectionReceipt" runat="server" TransformSource="css/KYCRejectionReceipt.xslt"></asp:xml>
							<!--</div>--></TD>
					</TR>
				</table>
			</form>
		</DIV>
	</body>
</HTML>
