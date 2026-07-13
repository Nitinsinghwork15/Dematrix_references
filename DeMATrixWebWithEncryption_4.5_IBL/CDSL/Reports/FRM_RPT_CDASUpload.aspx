<%@ Page language="c#" Codebehind="FRM_RPT_CDASUpload.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_CDASUpload" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InstructionInward</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		function body_onload()
		{
		
		var businessdate = window.parent.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
		
		if(document.all("txtFromStatement").value=='dd/mm/yyyy')
		   document.all("txtFromStatement").value = businessdate ;
		
		if(document.all("txtToStatement").value=='dd/mm/yyyy')   
		   document.all("txtToStatement").value =businessdate ;
		
		if(document.all("txtFromDataUpload").value=='dd/mm/yyyy')
		   document.all("txtFromDataUpload").value = businessdate ;
		  
		if(document.all("txtToDataUpload").value=='dd/mm/yyyy')
		   document.all("txtToDataUpload").value =businessdate ;
		}
		
		
		function cmdClearOnclick()
		{		
			document.all("lstInstructionCode").selectedIndex = 0;
			document.all("txtFromStatement").value =  "dd/mm/yyyy";
			document.all("txtToStatement").value =  "dd/mm/yyyy";
			document.all("txtFromDataUpload").value = "dd/mm/yyyy" ;  
			document.all("txtToDataUpload").value =  "dd/mm/yyyy" ;
		}
		
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}

		function submitMe()
		{
			var retVal = false;
			var retValCompare = false;
			var sFromDate = document.all("txtFromDataUpload").value;
			var sToDate = document.all("txtToDataUpload").value;
			
			var sBFromDate  = document.all("txtFromStatement").value;
			var sBToDate = document.all("txtToStatement").value;
			
			
			if(sFromDate == "dd/mm/yyyy" && sToDate == "dd/mm/yyyy" && sBFromDate == "dd/mm/yyyy" && sBToDate == "dd/mm/yyyy")
			 {
			   alert("Enter Either Statement Date or Data Upload Date.");
			   return false;			 
			 }	
			 
			 if(sFromDate != "dd/mm/yyyy" || sToDate != "dd/mm/yyyy")
			 {
			  if (sFromDate == "dd/mm/yyyy")
				{
					alert("Enter valid Data Upload From Date")
					return false;
				}
				if (sToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Data Upload To Date")
					return false;
				}
			 }
			if(sFromDate != "dd/mm/yyyy" && sToDate != "dd/mm/yyyy")
			 {				
			  	retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{
				alert("From Data Upload Date is greater than To Date.");
				return(retValCompare);
				} 
			}		 		
			if(sBFromDate != "dd/mm/yyyy" || sBToDate != "dd/mm/yyyy")
			{
				if (sBFromDate == "dd/mm/yyyy")
				{
					alert("Enter valid From Statement Date")
					return false;
				}
				if (sBToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Statement To Date")
					return false;
				}
			
			}
			if(sBFromDate != "dd/mm/yyyy" && sBToDate != "dd/mm/yyyy")
			 {
				if (sBFromDate == "dd/mm/yyyy")
				{
					alert("Enter valid From Statement Date")
					return false;
				}
				if (sBToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Statement To Date")
					return false;
				}
					
			  	retValCompare = compareDates(sBFromDate,sBToDate);
				if(!retValCompare)
				{
				alert("From Statement Date is greater than To Date.");
				return(retValCompare);
				} 
			}		 		
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];    
				if (
					e.name == "txtFromDataUpload" || 
					e.name == "txtToDataUpload"|| 
					e.name == "txtToStatement"|| 
					e.name == "txtFromStatement"
				   ) 
				{   
					e.onkeydown = new Function("date_onkeydown();");	
				}   

			}
			return true;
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
												
				oArg.colPerLineMax = 140; 
				oArg.linesPerPageMax = 50 ;				
				oArg.topMarginMax  = 5;					 
				oArg.leftMarginMax = 5;	
				// new 		 			
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
				
				oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 75 ;				
				oArg.topMarginMin = 0;					 
				oArg.leftMarginMin = 0;							
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;	
				
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;		
				}
				else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);
			}
		}
		</script>
	</HEAD>
	<body leftMargin="30" topMargin="2" onload="addhandlers(document.all); body_onload();">
		<form id="FRM_RPT_INS_InstructionInward" method="post" target="framex" runat="server">
			<table>
				<TR>
					<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px"> CDAS Upload Report</asp:label></TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellSpacing="0" cellPadding="1" border="0">
				<TR>
					<TD style="WIDTH: 147px">Table Name&nbsp;</TD>
					<TD style="WIDTH: 157px" colSpan="4"><SELECT id="lstInstructionCode" style="WIDTH: 167px" name="lstInstructionCode" runat="server">
						</SELECT></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 147px; HEIGHT: 23px">Statement Date From</TD>
					<TD style="WIDTH: 107px"><INPUT class="inputtext" id="txtFromStatement" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromStatement" runat="server"><FONT color="#ff6666">*
						</FONT>To
					</TD>
					<td style="HEIGHT: 23px" colSpan="3"><INPUT class="inputtext" id="txtToStatement" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" value="dd/mm/yyyy" name="txtToStatement" runat="server"><FONT color="#ff6666">*</FONT></td>
					<TD style="HEIGHT: 23px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 147px">Data Upload date From</TD>
					<TD style="WIDTH: 107px">
						<P><INPUT class="inputtext" id="txtFromDataUpload" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDataUpload" runat="server"><FONT color="#ff6666">*
							</FONT>To</P>
					</TD>
					<TD style="WIDTH: 132px" colSpan="3"><INPUT class="inputtext" id="txtToDataUpload" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" value="dd/mm/yyyy" name="txtToDataUpload" runat="server"><FONT color="#ff6666">*</FONT></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 147px"></TD>
					<TD style="WIDTH: 107px"></TD>
					<TD style="WIDTH: 132px"></TD>
					<TD style="WIDTH: 86px">&nbsp;&nbsp;</TD>
					<TD style="WIDTH: 16px">&nbsp;</TD>
					<TD>&nbsp;</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 256px" align="right" colSpan="2">
						<P><INPUT id="txthdnInstCode" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="txthdnInstCode" runat="server"><INPUT id="txthdnDpmStatus" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="txthdnDpmStatus" runat="server">&nbsp;&nbsp; <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server">&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server">&nbsp; <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server">&nbsp; <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"></P>
					</TD>
					<TD align="left" colSpan="6"><INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="97" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="6">&nbsp;
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:checkbox>
						<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
							Text="View Report"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
			&nbsp;
		</form>
		<iframe style="DISPLAY: none" name="framex"></iframe>
	</body>
</HTML>
