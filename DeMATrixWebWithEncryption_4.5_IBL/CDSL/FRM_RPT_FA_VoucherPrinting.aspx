<%@ Page language="c#" Codebehind="FRM_RPT_FA_VoucherPrinting.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_FA_VoucherPrinting" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_FA_VoucherPrinting</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		
		function lstVoucherType_OnChange()
		{
			if(document.all("lstVoucherType").value == 2)
			{
				document.all("optFormat2").checked=false;
				document.all("optFormat2").disabled=false;
				document.all("optFormat1").checked=true;
			}
			else
			{
				document.all("optFormat2").checked=false;
				document.all("optFormat1").checked=true;
				document.all("optFormat2").disabled=true
			}
		}
		
		function configOnclick() 
  		{
			var oArg = new Object();		
			// default values  		
			var oArgType= new Object();	
				
			if(document.all("chkTextFile").checked)
			{						
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						
					
			  //max value 
				oArg.charsPerRow = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
			 //min value 
				oArg.charsPerRow = 1; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 5;					 
			     //new 
				oArg.leftMarginMin = 5;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
			}
		}
		function cmdClear_Onclick()
		{
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("txtFromVoucher").value="";
			document.all("txtToVoucher").value="";
			document.all("optFormat1").checked=true;
		}
		
		function addhandlers(f)
		{
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
               if (e.name == "txtFromDate" ||  
				 e.name == "txtToDate") 
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 		 else if (e.name == "txtFromVoucher" ||
		 e.name == "txtToVoucher" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;
			}    
		}  
		 return true ;
	}
	
	function submitMe()
	{
	 var FVno ="";
	 var TVno ="";
	 var sError="";

		FVno=document.all("txtFromVoucher").value;
		TVno=document.all("txtToVoucher").value;
		 	 
	 	var FromDate = document.all("txtFromDate").value;
		var ToDate = document.all("txtToDate").value;

		if(!ValidateDate(FromDate))
		{
			sError = sError +"Invalid Serach Filter From Date"+"\n";
		}
		
		if(!ValidateDate(ToDate))
		{
			sError = sError +" Invalid Serach Filter To Date"+"\n";
		}
		
		
		if(FromDate=="dd/mm/yyyy" && ToDate=="dd/mm/yyyy" )
		{
			sError = sError +"Enter Valid Date Range"+"\n";
		}
		if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter Valid Date Range"+"\n";
		}

		if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
		{
			if(!compareDates(FromDate,ToDate))
			{
			sError = sError +"To Date Must be Greater than From Date"+"\n";
			
			}
		}
		
		if(FVno=="" && TVno=="")
			sError=sError+"Enter Voucher No Range";
		else
		{
		 
			if(FVno!="" && TVno=="")
			sError+="Enter Valid To Voucher No" + "\n";
			   
			if(FVno=="" && TVno!="")
			sError+="Enter Valid From Voucher No" + "\n";
			   
			if(parseInt(FVno) > parseInt(TVno))
				sError+="To Voucher No Should Be Greater Than From Voucher No" + "\n";
		}
	
			if(sError=="")
				return true;
			else
			{
			alert(sError);
			return false;
			}
	 
	}
	
	function bodyonload()
	{
		var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
		if(document.all("txtFromDate").value == "dd/mm/yyyy")
		{
			document.all("txtFromDate").value=businessdate;
			document.all("txtToDate").value=businessdate;
		}
		lstVoucherType_OnChange();
	}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();bodyonload();addhandlers(document.all);">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_FA_VoucherPrinting" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="264px" CssClass="pagetitle"> Voucher Printing</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 363px; BORDER-BOTTOM: 1px solid; HEIGHT: 100px"
					cellSpacing="0" cellPadding="1" border="0">
					<TR>
						<TD style="WIDTH: 82px; HEIGHT: 10px">Voucher&nbsp;Type</TD>
						<TD style="HEIGHT: 10px"><select id="lstVoucherType" style="WIDTH: 130px" onchange="lstVoucherType_OnChange();" name="lstVoucherType"
								runat="server"></select>
						</TD>
					<TR>
						<TD style="WIDTH: 82px; HEIGHT: 11px">From Date&nbsp;
						</TD>
						<TD style="HEIGHT: 11px">
							<P><INPUT class="InputText" id="txtFromDate" style="HEIGHT: 20px" type="text" maxLength="10"
									size="12" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;<FONT color="red">*</FONT>
								To <INPUT class="InputText" id="txtToDate" style="HEIGHT: 20px" type="text" maxLength="10"
									size="12" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;</P>
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 82px; HEIGHT: 11px">From Voucher</TD>
						</TD>
						<td style="HEIGHT: 11px"><INPUT class="inputText" id="txtFromVoucher" style="WIDTH: 85px; HEIGHT: 20px" type="text"
								maxLength="8" size="8" name="txtFromVoucher" onchange="CopyTo(this.value,'txtToVoucher')" runat="server">&nbsp;<FONT color="red">*</FONT>
							&nbsp;To <INPUT class="inputText" id="txtToVoucher" style="WIDTH: 87px; HEIGHT: 20px" type="text"
								maxLength="8" size="9" name="txtToVoucher" runat="server">&nbsp;<FONT color="red">*</FONT>
						</td>
					<TR>
						<TD style="WIDTH: 82px; HEIGHT: 11px"></TD>
						<TD style="HEIGHT: 11px"><INPUT id="optFormat1" style="WIDTH: 20px; HEIGHT: 20px" tabIndex="0" type="radio" CHECKED
								value="optFormat1" name="optFormat" runat="server">Format 1 <INPUT id="optFormat2" style="WIDTH: 20px; HEIGHT: 20px" tabIndex="0" type="radio" value="2"
								name="optFormat" runat="server">&nbsp;Format 2</TD>
					</TR>
					<TR>
						<TD align="right" colSpan="2"><INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server">
							<asp:checkbox id="chkTextFile" runat="server" Width="68px" Enabled="False" Text="Text File"></asp:checkbox><asp:button id="cmdView" accessKey="V" runat="server" Width="80px" CssClass="inputbutton" Text="View Report"
								Height="20px"></asp:button><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"> <INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_Onclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
	</body>
</HTML>
