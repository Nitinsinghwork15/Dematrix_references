<%@ Page language="c#" Codebehind="DLLCalling.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.DLLCalling" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_CLI_ClosedAccountList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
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
					e.onkeypress = new Function ("eventHandler('SLIP')");	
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
				else
				{				 
				return true;
				}
				/*return true;
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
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
			
			function btnPostRequest_onClick()
			{			
				alert('POST REQUEST');
				
				var objXMLHTTP = new ActiveXObject("Msxml2.XMLHTTP");
				
				//xmlDoc.loadXML(TestString);
								
				// sachin workspace
				var URL = "http://localhost/DeMATrix_S/nsdl/FRM_RPT_CLI_ClosedAccountList.aspx?MODE=EMAIL&REPORTID=1";	
				
				// Basva workspace
				// var URL = "http://winsoftw2ks/eDPBOS_BSB/nsdl/FRM_RPT_CLI_ClosedAccountList.aspx?MODE=EMAIL&REPORTID=1";	
				
				// Ravi Workspace
				// var URL = "http://winsoftw2ks/eDPBOS_Ravi/nsdl/FRM_RPT_CLI_ClosedAccountList.aspx?MODE=EMAIL&REPORTID=1";	
				
				var Method = "POST";
									
				objXMLHTTP.open (Method,URL,false,"","");
				objXMLHTTP.setRequestHeader ("Content-Type","application/x-www-form-urlencoded");
				objXMLHTTP.send();
				alert(objXMLHTTP.status);
				
				
				alert('response XML');
							
				var xmlDoc=new ActiveXObject ("Microsoft.XMLDOM");
				xmlDoc.async=false;
				var root;
			
				xmlDoc = objXMLHTTP.responseXML;		
				root = xmlDoc.documentElement;
				alert('InnerXML : ' + xmlDoc.innerXML);
				alert('InnerText : ' + xmlDoc.innerText);				
				
				alert('doc element : ' + root);
				
				if (root == null)
				{
					alert("Internal Server Error");				
					return;
				}
				
				
			}
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)" MS_POSITIONING="GridLayout">
		<DIV style="BORDER-TOP-WIDTH: 1px; BORDER-LEFT-WIDTH: 1px; Z-INDEX: 100; BORDER-LEFT-COLOR: white; LEFT: 50px; VISIBILITY: visible; BORDER-BOTTOM-WIDTH: 1px; BORDER-BOTTOM-COLOR: white; WIDTH: 56.16%; BORDER-TOP-COLOR: white; POSITION: absolute; TOP: 5px; HEIGHT: 141px; BORDER-RIGHT-WIDTH: 1px; BORDER-RIGHT-COLOR: white">
			<form id="FRM_RPT_CLI_ClosedAccountList" method="post" runat="server">
				<table>
					<TR>
						<TD colSpan="3"><asp:label id="lblTitle" runat="server" Width="226px" CssClass="pagetitle">Closed Account List</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="3"><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
					<TR>
					</TR>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 350px; BORDER-BOTTOM: 1px solid; HEIGHT: 72px"
					cellPadding="0" width="350" border="0">
					<TR>
						<TD style="HEIGHT: 28px"></TD>
						<TD style="HEIGHT: 28px">&nbsp;</TD>
						<TD style="HEIGHT: 28px"></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD>&nbsp;</TD>
						<TD></TD>
					</TR>
					<TR>
						<TD align="right"></TD>
						<TD align="right" colSpan="3">&nbsp;</TD>
					</TR>
					<TR>
						<TD align="right"></TD>
						<TD align="right" colSpan="3">&nbsp; <INPUT id="hdnSessionUserId" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server">&nbsp;&nbsp; <INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnRightMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"></TD>
					</TR>
				</TABLE>
			</form>
			<IFRAME style="DISPLAY: none; Z-INDEX: 102; LEFT: 148px; WIDTH: 300px; POSITION: absolute; TOP: 196px; HEIGHT: 63px"
				name="framex"></IFRAME>
		</DIV>
		<INPUT id="btnPostRequest" style="Z-INDEX: 101; LEFT: 616px; POSITION: absolute; TOP: 208px"
			onclick="btnPostRequest_onClick()" type="hidden" value="POST">
	</body>
</HTML>
