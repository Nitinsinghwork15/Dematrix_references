<%@ Page language="c#" Codebehind="FRM_RPT_MissingSignatureClients.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_MissingSignatureClients" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_MissingSignatureClients</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
						|| e.name == "txtToDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtBranch")
				{
					e.onkeypress = new Function ("eventHandler('NUMBER')");	
				}       
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
			function configOnclick()
		{
			var oArg = new Object();		 				
				oArg.topMargin = document.all("hdnTopMargin").value; 
				oArg.leftMargin = document.all("hdnLeftMargin").value;  
				oArg.colPerLine = document.all("hdnCharsPerRow").value; 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value;  
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;	
				oArg.DisplayType= document.all("DisplayType").value;								
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 10;
				oArg.leftMarginMax = 10;	
				oArg.rightMarginMax = 10;
				oArg.bottomMarginMax=10;			
				oArg.colPerLineMin = 80; 
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;	
				oArg.rightMarginMin =0;
				oArg.bottomMarginMin=0;						
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 	
				document.all("DisplayType").value=oRetValue.DisplayType;
		}
		function cmdClear_onClick()
		{
			document.all("txtFromDate").value="dd/mm/yyyy"
			document.all("txtToDate").value="dd/mm/yyyy"
			document.all("txtBranch").value=""
			var chkBoxes = document.getElementById("chkStatusList").getElementsByTagName("INPUT");
			var length =  chkBoxes.length;
			for (var i=0 ;i<length; i++)    
			{		
				chkBoxes[i].checked=false;
			}	
			
		}

		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		function submitMe()
			{
				var retVal = false;
				var sYear = new String()
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				if((document.all("txtFromDate").value=='dd/mm/yyyy') && (document.all("txtBranch").value=="")) 
				{
				 alert("Enter either Date or Branch");
				 return false;
				}
				
				if(sFromDate != "dd/mm/yyyy" || sToDate != "dd/mm/yyyy")
				{
					if (sFromDate == "dd/mm/yyyy")
					{
						alert("Enter valid From Date")
						return false;
					}
					if (sToDate == "dd/mm/yyyy")
					{
						alert("Enter valid To Date")
						return false;
					}
				}
				if(!ValidateDate(sToDate))
				Errors = Errors + "\n Invalid Serach Filter To Date";			
				if((sFromDate != "dd/mm/yyyy") || (sToDate != "dd/mm/yyyy"))
				{
					var retValCompare = compareDates(sFromDate,sToDate);
					if(retValCompare==false)
					{
					alert("Error,From Date is greater than To Date.");
					return false;
					}
				}
			/*	retVal = isDate(sFromDate,"dd/MM/yyyy") 
						&& isDate(sToDate,"dd/MM/yyyy") ;
						
				
				if(!retVal) 
				{
					alert("Enter valid date range")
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
				
				return(retVal);*/
				
			}
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)" MS_POSITIONING="GridLayout">
		<DIV style="POSITION: absolute; BORDER-BOTTOM-COLOR: white; BORDER-RIGHT-WIDTH: 1px; BORDER-TOP-COLOR: white; WIDTH: 95%; BORDER-TOP-WIDTH: 1px; BORDER-BOTTOM-WIDTH: 1px; VISIBILITY: visible; BORDER-RIGHT-COLOR: white; BORDER-LEFT-COLOR: white; BORDER-LEFT-WIDTH: 1px; TOP: 5px; LEFT: 50px">
			<form id="FRM_RPT_MissingSignatureClients" method="post" runat="server">
				<table>
					<TR>
						<TD colSpan="3">
							<asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="226px">Missing Signature Client List</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
					<TR>
					</TR>
				</table>
				<TABLE id="Table1" cellPadding="0" width="70%" border="0" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid">
					<TR>
						<TD style="WIDTH: 79px; HEIGHT: 28px">Branch</TD>
						<TD style="HEIGHT: 28px">
							<asp:textbox id="txtBranch" tabIndex="1" runat="server" MaxLength="6" Height="20px" CssClass="inputtext"
								Width="79px"></asp:textbox>&nbsp; <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="cmdSearchBranch"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 79px">From Date</TD>
						<TD>
							<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" maxLength="10"
								value="dd/mm/yyyy" name="txtFromDate" runat="server" size="7">&nbsp; 
							To&nbsp;&nbsp; <INPUT class="inputtext" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" maxLength="10"
								value="dd/mm/yyyy" name="txtToDate" runat="server" size="7"> <INPUT id="hdnSessionUserId" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server">&nbsp;&nbsp; <INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnRightMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 79px" valign="top">
							Status</TD>
						<TD>
							<asp:CheckBoxList style="Z-INDEX: 0" id="chkStatusList" runat="server"></asp:CheckBoxList></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 79px"></TD>
						<TD align="right">
							<INPUT id="chkTextFile" type="checkbox" name="chkTextFile" runat="server" disabled CHECKED>Text 
							File&nbsp;
							<asp:button id="cmdView" runat="server" Height="20px" CssClass="inputbutton" Text="View Report"
								accessKey="v" Width="80px"></asp:button>
							<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 90px; HEIGHT: 20px" onclick="configOnclick()"
								type="button" value="Configure" name="cmdConfig" accessKey="f"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdClear_onClick()"
								accessKey="C" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
			<IFRAME style="Z-INDEX: 102; POSITION: absolute; WIDTH: 300px; DISPLAY: none; HEIGHT: 63px; TOP: 196px; LEFT: 148px"
				name="framex"></IFRAME>
		</DIV>
	</body>
</HTML>
