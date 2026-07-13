<%@ Page language="c#" Codebehind="POP_RPT_Config.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.POP_RPT_Config" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Report Configuration</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script> 
	var oArgrequest ;
	var oRetValue; 
	function optionOnclick()
	{	  
	  switch(event.srcElement.id)
	  {
		  case "opt912":
			document.all("txtColsPerRow").value = 90;		
			document.all("txtLinesPerPage").value = 69;
			document.all("txtColsPerRow").readOnly = true ;		
			document.all("txtLinesPerPage").readOnly = true ;					
			break ;
		case "opt1512":
			document.all("txtColsPerRow").value =  150;		
			document.all("txtLinesPerPage").value = 69;
			document.all("txtColsPerRow").readOnly = true ;		
			document.all("txtLinesPerPage").readOnly = true ;		
			break ;
		case "optCustm":
			document.all("txtColsPerRow").readOnly = false ;		
			document.all("txtLinesPerPage").readOnly = false ;		
			document.all("txtBottomMargin").value = oArgrequest.bottomMargin;
			document.all("txtRightMargin").value = oArgrequest.RightMargin;
			break ;
		default :
			document.all("txtBottomMargin").value = oArgrequest.bottomMargin;
			document.all("txtRightMargin").value = oArgrequest.RightMargin;
			break ; 	  
	  }
	 
	}
	function cmdResetOnclick()
	{
		//alert();
		oArgrequest = window.dialogArguments;	
		document.all("txtTopMargin").value = oArgrequest.topMargin;		
		document.all("txtLeftMargin").value = oArgrequest.leftMargin;
		document.all("txtColsPerRow").value = oArgrequest.colPerLine ;		
		document.all("txtLinesPerPage").value = oArgrequest.linesPerPage;
		document.all("txtBottomMargin").value = oArgrequest.bottomMargin;
		document.all("txtRightMargin").value = oArgrequest.RightMargin;
		if (oArgrequest.formFeed == 'Y') 
			document.all("chkFromFeed").checked = true ;
		else 	
			document.all("chkFromFeed").checked = false ;		
					
		if(oArgrequest.printedStationary == 'Y')
			document.all("chkPrintedStny").checked  = true;		
		else 
			document.all("chkPrintedStny").checked  = false ;				
				
	    if(oArgrequest.DisplayType=="VIEW")	
	       document.all("OptView").checked  = true ;
	    else if(oArgrequest.DisplayType=="DOWNLOAD")	
	       document.all("OptDownLoad").checked  = true ;   	
	}
	function setClose()
	{
		oRetValue = new Object();
		oRetValue.topMargin = document.all("txtTopMargin").value; 
		oRetValue.leftMargin = document.all("txtLeftMargin").value; 
		oRetValue.colPerLine = document.all("txtColsPerRow").value;
		oRetValue.linesPerPage = document.all("txtLinesPerPage").value;		
		oRetValue.bottomMargin = document.all("txtBottomMargin").value;		
		oRetValue.RightMargin = document.all("txtRightMargin").value;				 		
		if (document.all("chkFromFeed").checked)			
			oRetValue.formFeed = 'Y';				
		else
			oRetValue.formFeed = 'N';																				
	
		if (document.all("chkPrintedStny").checked)			
			oRetValue.printedStationary = 'Y';				
		else
			oRetValue.printedStationary = 'N';		
			
	   if(document.all("OptDownLoad").checked)	
			oRetValue.DisplayType="DOWNLOAD";
	   else if(document.all("OptView").checked)
			oRetValue.DisplayType= "VIEW"; 
	   else if(document.all("optEmail").checked)
			oRetValue.DisplayType= "EMAIL"; 
									
		window.returnValue = oRetValue ;
		window.close(); 		
	}
	
	function onInputChange(){					
	
	   	var linesPerPageTxt=0;
		var linesPerPageMin= 0;
		var BottomMargin = 0;
		var TopMargin = 0;
		TopMargin = document.all("txtTopMargin").value;
		BottomMargin = 	document.all("txtBottomMargin").value;
		linesPerPageMin = oArgrequest.linesPerPageMin ; 
		linesPerPageTxt	= document.all("txtLinesPerPage").value;									
		
		var colsPerPageTxt=0;		
		var colsPerPageMin=0;
		var RightMargin=0;
		var LeftMargin=0;
		RightMargin	= document.all("txtRightMargin").value;
		LeftMargin = document.all("txtLeftMargin").value;
		colsPerLineMin = oArgrequest.colPerLineMin;
		colsPerLineTxt = document.all("txtColsPerRow").value; 					
		/*
		if(oArgrequest.linesPerPageMin > 70)
		  oArgrequest.linesPerPageMin = 70 ;
		*/
		
		if(document.all("txtLinesPerPage").value > 70)
		 {
		   alert("Lines per page are not allowed greater than 70.");
		   document.all("txtLinesPerPage").value = 70 ;
		 }  
		strValue = event.srcElement.value;			
		switch (event.srcElement.name)
		{		   
			case  "txtTopMargin" : 				
			if (strValue == "" || ((strValue*1)< (oArgrequest.topMarginMin )) || ((strValue*1)>(oArgrequest.topMarginMax*1)) )
				{				
					alert("Value should be between " + oArgrequest.topMarginMin + " and " +oArgrequest.topMarginMax);					
					event.srcElement.value = oArgrequest.topMargin ;			
				}				
			if ((TopMargin*1 + BottomMargin*1 + linesPerPageMin*1) > (linesPerPageTxt*1) )
				{
					alert("Value unacceptable");
					event.srcElement.value = oArgrequest.topMargin ;															
				}			
			break ;
			case  "txtLeftMargin" :
			if (strValue == "" || ((strValue*1)< (oArgrequest.leftMarginMin)) || ((strValue*1)>(oArgrequest.leftMarginMax*1)) )
				{
					alert("Value should be between " + oArgrequest.leftMarginMin + " and " + oArgrequest.leftMarginMax);					
					event.srcElement.value = oArgrequest.leftMargin ;			
				}
			if ((RightMargin*1 + LeftMargin*1 + colsPerLineMin*1) > (colsPerLineTxt*1) )
				{
					alert("Value unacceptable");
					event.srcElement.value = oArgrequest.leftMargin ;			
				}									
			break ;
			/*
			case  "txtLinesPerPage" :
			if (strValue == "" || ((strValue*1)< (oArgrequest.linesPerPageMin)) || ((strValue*1)>(oArgrequest.linesPerPageMax*1)) )
				{
					alert("Value should be between " + oArgrequest.linesPerPageMax + " and " + oArgrequest.linesPerPageMin );					
					event.srcElement.value = oArgrequest.linesPerPage ;
				}
			if ((TopMargin*1 + BottomMargin*1 + linesPerPageMin*1) > (linesPerPageTxt*1) )
				{
					alert("Value unacceptable");
					event.srcElement.value = oArgrequest.linesPerPage ;															
				}				
			break ;*/
			case  "txtColsPerRow" :
			if (strValue == "" || ((strValue*1)< (oArgrequest.colPerLineMin)) || ((strValue*1)> (oArgrequest.colPerLineMax*1)))
				{
					alert("Value should be between " + oArgrequest.colPerLineMin + " and " +oArgrequest.colPerLineMax);					
					event.srcElement.value = oArgrequest.colPerLine ;
				}
			if ((RightMargin*1 + LeftMargin*1 + colsPerLineMin*1) > (colsPerLineTxt*1) )
				{
					alert("Value unacceptable");
					event.srcElement.value = oArgrequest.colPerLine ;															
				}					
			break ;			
			//--------
			case  "txtRightMargin" :
			if (strValue == "" || ((strValue*1)< (oArgrequest.RightMarginMin)) || ((strValue*1)> (oArgrequest.RightMarginMax*1)))
				{
					alert("Value should be between " + oArgrequest.RightMarginMin + " and " +oArgrequest.RightMarginMax);					
					event.srcElement.value = oArgrequest.RightMargin;
				}
			if ((RightMargin*1 + LeftMargin*1 + colsPerLineMin*1) > (colsPerLineTxt*1) )
				{
					alert("Value unacceptable");
					event.srcElement.value = oArgrequest.RightMargin;															
				}					
			break ;			
			case  "txtBottomMargin" :
			if (strValue == "" || ((strValue*1)< (oArgrequest.bottomMarginMin)) || ((strValue*1)> (oArgrequest.bottomMarginMax*1)))
				{
					alert("Value should be between " + oArgrequest.bottomMarginMin + " and " +oArgrequest.bottomMarginMax);					
					event.srcElement.value = oArgrequest.bottomMargin ;
				}
			if ((TopMargin*1 + BottomMargin*1 + linesPerPageMin*1) > (linesPerPageTxt*1) )
				{
					alert("Value unacceptable");
					event.srcElement.value = oArgrequest.bottomMargin ;															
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
		
		try
		{
		
			if(oArgrequest.ShowEmailOption != null)
			{
				if(oArgrequest.ShowEmailOption == "Y")
				{
					document.all("optEmail").style.display = "inline" ;
					document.all("spnEmail").style.display = "inline" ;
					
				}
				else
				{
					document.all("optEmail").style.display = "none" ;
					document.all("spnEmail").style.display = "none" ;
				}
			
			}
			else
			{
				document.all("optEmail").style.display = "none" ;
				document.all("spnEmail").style.display = "none" ;
			}
		}
		catch(ex)
		{
			
			document.all("optEmail").style.display = "none" ;
			document.all("spnEmail").style.display = "none" ;
			
		}
		
		
		if((oArgrequest.colPerLine * 1) > 150)
		{
		document.all("txtColsPerRow").value = 150 ;
		oArgrequest.colPerLine = 150 ;
		}
		else
		document.all("txtColsPerRow").value = oArgrequest.colPerLine ;
		
		if((oArgrequest.linesPerPage*1) > 70)
		 {
			document.all("txtLinesPerPage").value = 70;
			oArgrequest.linesPerPage = 70 ;			
		 }
		else
			document.all("txtLinesPerPage").value = oArgrequest.linesPerPage;
		document.all("txtBottomMargin").value = oArgrequest.bottomMargin ;
		document.all("txtRightMargin").value =  oArgrequest.RightMargin ;		
		if(oArgrequest.formFeed == 'Y')
			document.all("chkFromFeed").checked  = true;		
		else 
			document.all("chkFromFeed").checked  = false ;		
				 
		if(oArgrequest.printedStationary == 'Y')
			document.all("chkPrintedStny").checked  = true;		
		else 
			document.all("chkPrintedStny").checked  = false ;	
			
	    if(oArgrequest.DisplayType=="VIEW")	
	       document.all("OptView").checked  = true ;
	    else if(oArgrequest.DisplayType=="DOWNLOAD")	
	       document.all("OptDownLoad").checked  = true ; 
	    else if(oArgrequest.DisplayType=="EMAIL")	
	       document.all("optEmail").checked  = true ; 
	           	
	}		
	
	function Window_Close()
	{
		setClose();
	}
		</script>
	</HEAD>
	<body onload="body_onload()" onunload="Window_Close()" MS_POSITIONING="GridLayout">
		<form id="POP_RPT_Config" method="post" runat="server">
			<TABLE id="Table1" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; Z-INDEX: 101; LEFT: 30px; BORDER-LEFT: #000000 1px solid; WIDTH: 334px; BORDER-BOTTOM: #000000 1px solid; POSITION: absolute; TOP: 23px; HEIGHT: 184px"
				cellSpacing="0" cellPadding="0" width="334" border="0">
				<TR>
					<TD width="25%"></TD>
					<TD style="WIDTH: 89px" width="89"></TD>
					<TD width="73" style="WIDTH: 73px"></TD>
					<TD width="25%"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 24px" colspan="3"><input type="radio" tabindex="5" runat="server" id="OptView" name="OptDisplay" CHECKED
							value="view">&nbsp; View &nbsp;<input type="radio" tabindex="5" id="OptDownLoad" name="OptDisplay" runat="server" value="download">&nbsp;DownLoad
						<INPUT id="optEmail" tabIndex="5" type="radio" value="download" name="OptDisplay" runat="server">&nbsp;<span id="spnEmail">Email</span></TD>
				</TR>
				<TR>
					<TD>Page size</TD>
					<TD style="WIDTH: 89px">
						<INPUT id="opt912" onclick="optionOnclick()" type="radio" name="optFrmType">&nbsp;9x12</TD>
					<TD style="WIDTH: 73px">
						<INPUT id="opt1512" onclick="optionOnclick()" type="radio" name="optFrmType">&nbsp;15x12</TD>
					<TD>
						<INPUT id="optCustm" onclick="optionOnclick()" type="radio" name="optFrmType" CHECKED>&nbsp;Custom</TD>
				</TR>
				<TR>
					<TD>Top</TD>
					<TD style="WIDTH: 89px"><INPUT class="inputtext" id="txtTopMargin" style="WIDTH: 56px; HEIGHT: 20px" type="text"
							maxLength="3" onchange="onInputChange()" size="4" name="txtTopMargin"></TD>
					<TD style="WIDTH: 73px">Bottom
					</TD>
					<TD><INPUT class="inputtext" id="txtBottomMargin" style="WIDTH: 56px; HEIGHT: 20px" type="text"
							maxLength="3" onchange="onInputChange()" size="4" name="txtBottomMargin"></TD>
				</TR>
				<TR>
					<TD>Left</TD>
					<TD style="WIDTH: 89px"><INPUT class="inputtext" id="txtLeftMargin" style="WIDTH: 56px; HEIGHT: 20px" type="text"
							maxLength="3" onchange="onInputChange()" size="4" name="txtLeftMargin"></TD>
					<TD style="WIDTH: 73px">Right</TD>
					<TD><INPUT class="inputtext" id="txtRightMargin" style="WIDTH: 56px; HEIGHT: 20px" type="text"
							maxLength="3" onchange="onInputChange()" size="4" name="txtRightMargin">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
					</TD>
				</TR>
				<TR>
					<TD colSpan="3">Number of columns per row</TD>
					<TD>
						<INPUT class="inputtext" id="txtColsPerRow" style="WIDTH: 56px; HEIGHT: 20px" type="text"
							maxLength="3" onchange="onInputChange()" size="4" name="txtColsPerRow"></TD>
				</TR>
				<TR>
					<TD colSpan="3">Number of lines per page</TD>
					<TD>
						<INPUT class="inputtext" id="txtLinesPerPage" style="WIDTH: 56px; HEIGHT: 20px" type="text"
							maxLength="3" onchange="onInputChange()" size="4" name="txtLinesPerPage"></TD>
				</TR>
				<TR>
					<TD colSpan="2">
						<INPUT id="chkFromFeed" type="checkbox" name="chkFromFeed">&nbsp;Form feed
					</TD>
					<TD style="WIDTH: 73px"></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD colSpan="2">
						<INPUT id="chkPrintedStny" type="checkbox" name="chkPrintedStny">&nbsp;Printed 
						stationary</TD>
					<TD style="WIDTH: 73px"></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD vAlign="middle" align="center" colSpan="4" rowSpan="1">
						<INPUT class="inputButton" id="cmdOk" style="WIDTH: 90px; HEIGHT: 20px" onclick="setClose()"
							type="button" value="Ok"> <INPUT class="inputButton" id="cmdReset" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdResetOnclick();"
							type="button" value="Reset" name="cmdReset"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
