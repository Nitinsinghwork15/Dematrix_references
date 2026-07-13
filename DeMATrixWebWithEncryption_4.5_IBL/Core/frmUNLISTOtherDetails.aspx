<%@ Page language="c#" Codebehind="frmUNLISTOtherDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.frmUNLISTOtherDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>UNLIST Other Details</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/maskcontrols.js"></SCRIPT>
		<script>
		
		function cmdClear_onclick()
		{	
			
		}

	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
       var e = f[i];             
		//txtSearchCompanyCode		
		//txtSearchCompanyName                     
		
        // Dates        
        if (e.name == "txtStartDate" ||
            e.name == "txtEndDate" || e.name == "txtCommensementDate" )
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
			else if (e.name == "txtRegCode" )
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}			
			else if (e.name == "txtSearchIsinNo")
			{        
				e.onkeypress = new Function ("eventHandler('ISIN_FILTER')") ;	
			}  
			else if (e.name == "txtAreaPrevNames" )
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}    			
		}  
		 return true ;
	}
	function bodyOnload()
	{
	InitializeMenuArea();
	addhandlers(document.all)
	
	
	}
		</script>
	</HEAD>
	<body onload="bodyOnload()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 85.74%; POSITION: absolute; TOP: 5px; HEIGHT: 123px">
			<form id="frmUNLISTOtherDetails" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="1" cellPadding="1" width="100%" border="0">
					<TR>
						<TD vAlign="top"><asp:label id="lblTitle" runat="server" Width="328px" CssClass="pageTitle">UN-LIST Other Details</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="464px" CssClass="clsMsg" ForeColor="Red"></asp:label><INPUT id="hdnDataId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnDataId"
								runat="server"></TD>
					</TR>
					<TR id="RowHelpList" runat="server">
						<TD vAlign="top" width="30%">
							<TABLE id="Table2" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD><asp:xml id="XmlUNLISTOtherDetails" runat="server" TransformSource="css/ViewUNLISTOtherDetails.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
