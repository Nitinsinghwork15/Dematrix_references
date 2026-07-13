<%@ Page language="c#" Codebehind="POP_RPT_Config.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.POP_RPT_Config" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Report Configuration</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script>
	var oArgrequest ;
	var oRetValue; 
	function cmdResetOnclick()
	{
		document.all("txtTopMargin").value = oArgrequest.topMargin;		
		document.all("txtLeftMargin").value = oArgrequest.leftMargin;
		document.all("txtColsPerRow").value = oArgrequest.colPerLine ;
		document.all("txtLinesPerPage").value = oArgrequest.linesPerPage;
		if(oArgrequest.printedStationary == 'Y')
			document.all("chkPrintedStny").checked  = true;		
		else 
			document.all("chkPrintedStny").checked  = false ;			
	}
	function setClose()
	{
		oRetValue = new Object();
		oRetValue.topMargin = document.all("txtTopMargin").value; 
		oRetValue.leftMargin = document.all("txtLeftMargin").value; 
		oRetValue.colPerLine = document.all("txtColsPerRow").value;
		oRetValue.linesPerPage = document.all("txtLinesPerPage").value;		
			if (document.all("chkPrintedStny").checked)			
				oRetValue.printedStationary = 'Y';				
			else
				oRetValue.printedStationary = 'N';							
		window.returnValue = oRetValue ;
		window.close(); 		
	}
	
	function onInputChange(){					
		strValue = event.srcElement.value.trim()
		switch (event.srcElement.name)
		{
			case  "txtTopMargin" : 				
			if (strValue == "" || ((strValue*1)< (oArgrequest.topMargin)) || ((strValue*1)>(oArgrequest.topMarginMax)) )
				{
					alert('Unacceptable value')
					event.srcElement.value = oArgrequest.topMargin ;			
				}
			break ;
			case  "txtLeftMargin" :
			if (strValue == "" || ((strValue*1)< (oArgrequest.leftMargin)) || ((strValue*1)>(oArgrequest.leftMarginMax)) )
				{
					alert('Unacceptable value')
					event.srcElement.value = oArgrequest.leftMargin ;			
				}
			break ;
			case  "txtLinesPerPage" :
			if (strValue == "" || ((strValue*1)< (oArgrequest.linesPerPage)) || ((strValue*1)>(oArgrequest.linesPerPageMax)) )
				{
					alert('Unacceptable value')			
					event.srcElement.value = oArgrequest.linesPerPage ;
				}
			break ;
			case  "txtColsPerRow" :
			if (strValue == "" || ((strValue*1)< (oArgrequest.colPerLine)) || ((strValue*1)> (oArgrequest.colPerLineMax)))
				{
					alert('Unacceptable value')
					event.srcElement.value = oArgrequest.colPerLine ;
				}
			break ;			
		}	
	 	return;
	 }
	function body_onload()
	{
		oArgrequest = window.dialogArguments;				
		document.all("txtTopMargin").value = oArgrequest.topMargin;		
		document.all("txtLeftMargin").value = oArgrequest.leftMargin;
		document.all("txtColsPerRow").value = oArgrequest.colPerLine ;
		document.all("txtLinesPerPage").value = oArgrequest.linesPerPage;
		if(oArgrequest.printedStationary == 'Y')
			document.all("chkPrintedStny").checked  = true;		
		else 
			document.all("chkPrintedStny").checked  = false ;		
	}		
	
	
		</script>
	</HEAD>
	<body onload="body_onload()" MS_POSITIONING="GridLayout">
		<form id="POP_RPT_Config" method="post" runat="server">
			<TABLE id="Table1" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; Z-INDEX: 101; LEFT: 30px; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid; POSITION: absolute; TOP: 23px" cellSpacing="1" cellPadding="0" width="300" border="0">
				<TR>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD>Top Margin</TD>
					<TD><INPUT class="inputtext" id="txtTopMargin" style="HEIGHT: 20px" type="text" maxLength="3" onchange="onInputChange()" name="txtTopMargin"></TD>
				</TR>
				<TR>
					<TD>Left Margin</TD>
					<TD><INPUT class="inputtext" id="txtLeftMargin" style="HEIGHT: 20px" type="text" maxLength="3" onchange="onInputChange()" name="txtLeftMargin"></TD>
				</TR>
				<TR>
					<TD>No of columns/Row</TD>
					<TD><INPUT class="inputtext" id="txtColsPerRow" style="HEIGHT: 20px" type="text" maxLength="3" onchange="onInputChange()" name="txtColsPerRow"></TD>
				</TR>
				<TR>
					<TD>No of Lines/Page</TD>
					<TD><INPUT class="inputtext" id="txtLinesPerPage" style="HEIGHT: 20px" type="text" maxLength="3" onchange="onInputChange()" name="txtLinesPerPage"></TD>
				</TR>
				<TR>
					<TD>Printed Stationary</TD>
					<TD><INPUT id="chkPrintedStny" type="checkbox" name="chkPrintedStny"></TD>
				</TR>
				<TR>
					<TD vAlign="center" align="middle" colSpan="2" rowSpan="1"><INPUT class="inputButton" id="cmdOk" style="WIDTH: 90px; HEIGHT: 20px" onclick="setClose()" type="button" value="Ok">&nbsp;
						<INPUT class="inputButton" id="cmdReset" onclick="cmdResetOnclick()" style="WIDTH: 90px; HEIGHT: 20px" type="button" value="Reset" name="cmdReset"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
