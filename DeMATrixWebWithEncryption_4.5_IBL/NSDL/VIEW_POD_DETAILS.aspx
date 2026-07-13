<%@ Page language="c#" Codebehind="VIEW_POD_DETAILS.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.VIEW_POD_DETAILS" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>VIEW_POD</title>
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
	
		function cmdDeleteDtls_onclick()
		{
			var chkcnt=0;
			var chkDisp = document.getElementsByName("chkDeleteDtls");
			for(var i=0;i<chkDisp.length;i++)
			{
				if(chkDisp[i].checked)
					chkcnt = chkcnt + 1;
			}
			if(chkcnt ==0)
			{
				alert("No record(s) selected");
				return false;
			}
			else
				return true;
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
				 e.name == "txtConsignNoTo")
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}    
		 else if (e.name == "txtCourierCode" ||
		 e.name == "txtDispSrNoTo" ||
		 e.name == "txtDispSrNoFrom" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		}  
		 return true ;
	}
	
		function body_onload()
		{
			try{InitializeMenuArea()} catch(e){}
		}
		</script>
	</HEAD>
	<body language="javascript" onload="addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="VIEW_POD" method="post" runat="server">
				<TABLE id="pnlMain" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="328px"> DTS View</asp:label></B></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR id="pnlSearch" vAlign="top">
						<TD></TD>
					</TR>
					<TR>
						<TD>
							<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR id="pnlDispatchDetails" style="DISPLAY: inline" runat="server">
									<TD>
										<TABLE id="Table3" cellSpacing="1" cellPadding="1" width="100%" border="1">
											<TR>
												<TD style="BACKGROUND-COLOR: silver"><asp:button id="cmdFirst2" runat="server" CssClass="InputButton" Width="20px" Height="20px"
														Text="<<"></asp:button><asp:button id="cmdPrev2" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text="<"></asp:button>&nbsp;Page&nbsp;
													<asp:label id="currentpg2" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
													of&nbsp;
													<asp:label id="TotalPg2" runat="server" Width="19px">1</asp:label>&nbsp;
													<asp:button id="cmdNext2" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">"></asp:button><asp:button id="cmdLast2" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">>"></asp:button><INPUT id="hdnDispSrNo" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnDispSrNo"
														runat="server"></TD>
											</TR>
											<TR>
												<TD><asp:xml id="xmlDispatchDetails" runat="server" TransformSource="css/VIEW_DTS_detail.xslt"></asp:xml></TD>
											</TR>
											<TR>
												<TD style="BACKGROUND-COLOR: silver" align="right">&nbsp;
												</TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
