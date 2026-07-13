<%@ Page language="c#" Codebehind="frmDocumentOnHoldReasonMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmDocumentOnHoldReasonMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Document Rejection Reason Master</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<script>
			
		function Clear()
		{				
			document.getElementById("txtRejReasonDesc").focus();
		}
		function CmdNew_OnClick()
		{	
			document.getElementById("txtRejReasonDesc").value	="";	
			document.getElementById("txtRejReasonCode").value="";
			document.getElementById("lstDocumentType").selectedIndex=0;	
			document.all("cmdSave").disabled=false;
			document.all("cmdUpdate").disabled=true;
			document.getElementById("txtRejReasonDesc").focus();
			
		}
	
	function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtRejReasonDesc")
				{   
					e.onkeypress = new Function ("eventHandler('STRING')");		
				}        
				
			}
			return true;
		}		
		
	function CmdSave_OnClick()
	{
		if(document.all("txtRejReasonDesc").value == "")
		{
			alert("Enter Reason for On Hold.")
			return false;
		}
		return true;
	}
	function RejReasonDesc_onKeypress(str)
		{
			if (str.length >= 50)
			{
			alert("Maximum 50 characters are allowed for reason description.");
				return false;
			}
		}
			
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);InitializeMenuArea();Clear();">
		<DIV style="Z-INDEX: 1; LEFT: 56px; VISIBILITY: visible; WIDTH: 83.71%; POSITION: absolute; TOP: 5px; HEIGHT: 272px">
			<form id="Fin_Year" method="post" runat="server">
				<TABLE id="MainPanel" style="WIDTH: 830px; HEIGHT: 280px" cellSpacing="0" cellPadding="0"
					width="830" border="0">
					<TBODY>
						<TR>
							<TD style="HEIGHT: 21px" colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" Width="328px" CssClass="pagetitle" Font-Size="X-Small"
									Font-Bold="True">Document OnHold Reason Master</asp:label></TD>
						</TR>
						<TR>
							<TD colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="608px"></asp:label><asp:label id="lblCurrEndDate" style="DISPLAY: none" runat="server" Width="80px"></asp:label></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 426px" vAlign="top" width="426">
								<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 416px; BORDER-BOTTOM: 1px solid; HEIGHT: 92px"
									cellSpacing="0" cellPadding="0" border="0">
									<TBODY>
										<TR>
											<TD style="WIDTH: 116px; HEIGHT: 17px">Document Type</TD>
											<TD style="HEIGHT: 17px"><SELECT id="lstDocumentType" style="WIDTH: 280px" tabIndex="1" name="lstDocumentType" runat="server"></SELECT></TD>
										</TR>
										<TR>
											<TD style="WIDTH: 116px; HEIGHT: 17px">Code</TD>
											<TD style="HEIGHT: 17px"><INPUT class="inputText" id="txtRejReasonCode" style="HEIGHT: 20px" readOnly type="text"
													maxLength="50" name="txtRejReasonCode" runat="server" tabIndex="2"></TD>
										</TR>
										<TR>
											<TD style="WIDTH: 116px; HEIGHT: 17px" vAlign="top">Description</TD>
											<TD style="HEIGHT: 17px"><TEXTAREA onchange="return RejReasonDesc_onKeypress(this.value);" id="txtRejReasonDesc" style="WIDTH: 296px; HEIGHT: 52px"
													name="txtRejReasonDesc" rows="3" cols="34" runat="server" tabIndex="3"></TEXTAREA><FONT color="red">*</FONT></TD>
										</TR>
										<TR>
											<TD style="WIDTH: 116px; HEIGHT: 21px"></TD>
											<TD></TD>
										</TR>
										<TR>
											<TD align="right" colSpan="4"><INPUT id="hdnReasonId" style="WIDTH: 20px; HEIGHT: 16px" type="hidden" size="1" name="hdnUserId"
													runat="server"><INPUT id="hdnUserId" style="WIDTH: 20px; HEIGHT: 16px" type="hidden" size="1" name="hdnUserId"
													runat="server"> <INPUT class="inputbutton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
													onclick="CmdNew_OnClick();" tabIndex="4" type="button" value="New" name="cmdNew" runat="server">
												<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="u"
													onclick="Clear(); return CmdSave_OnClick();" tabIndex="5" type="submit" value="Update"
													name="cmdUpdate" runat="server"> <INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
													onclick="Clear(); return CmdSave_OnClick()" tabIndex="6" type="submit" value="Save" name="cmdSave" runat="server">
											</TD>
										</TR>
									</TBODY>
								</TABLE>
								<INPUT id="hdnRejReasonLastPage" style="WIDTH: 46px; HEIGHT: 19px" type="hidden" size="2"
									name="hdnRejReasonLastPage" runat="server"><INPUT id="hdnRejReasonPage" style="WIDTH: 46px; HEIGHT: 19px" type="hidden" size="2" name="hdnRejReasonPage"
									runat="server">
							</TD>
							<TD style="WIDTH: 426px" vAlign="top" width="426">
								<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 52px"
									cellSpacing="1" cellPadding="1" width="100%" border="0">
									<TR>
										<TD colSpan="4">Document Type&nbsp;&nbsp;
											<SELECT id="lstSearchDocumentType" style="WIDTH: 272px" tabIndex="7" name="lstSearchDocumentType"
												runat="server">
											</SELECT></TD>
									</TR>
									<TR>
										<TD align="right" colSpan="4"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
												onclick="Clear();" tabIndex="8" type="submit" value="Search" name="cmdSearch" runat="server"></TD>
									</TR>
									<TR id="trPaging" runat="server">
										<TD colSpan="4"><INPUT class="inputButton" id="cmdInstRejReasonFirst" style="WIDTH: 20px; HEIGHT: 20px"
												accessKey="[" type="button" value="<<" name="cmdInstRejReasonFirst" runat="server" tabIndex="9">&nbsp;<INPUT class="inputButton" id="cmdInstRejReasonPrev" style="WIDTH: 20px; HEIGHT: 20px"
												accessKey="<" type="button" value="<" name="Button9" runat="server" tabIndex="10">
											<asp:label id="lblInstRejReasonPageDetails" runat="server"></asp:label><INPUT class="inputButton" id="cmdInstRejReasonNext" style="WIDTH: 20px; HEIGHT: 20px"
												accessKey=">" type="button" value=">" name="Button10" runat="server" tabIndex="11">&nbsp;<INPUT class="inputButton" id="cmdInstRejReasonLast" style="WIDTH: 20px; HEIGHT: 20px"
												accessKey="]" type="button" value=">>" name="cmdInstRejReasonLast" runat="server" tabIndex="12">
											<asp:label id="lblInstRejReasonLastPage" runat="server"></asp:label></TD>
									</TR>
									<TR>
										<TD colSpan="4">
											<asp:xml id="XmlDocRejReason" runat="server" TransformSource="css/XmlDocOnHoldReason.xslt"></asp:xml></TD>
									</TR>
								</TABLE>
							</TD>
						</TR>
					</TBODY>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
