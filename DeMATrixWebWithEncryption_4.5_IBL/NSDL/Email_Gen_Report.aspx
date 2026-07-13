<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Email_Gen_Report.aspx.cs" Inherits="eDPBOS.NSDL.Email_Gen_Report" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML xmlns="http://www.w3.org/1999/xhtml">
	<HEAD>
		<title>INST_BlockCfg</title>
		<META content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<META content="C#" name="CODE_LANGUAGE">
		<META content="JavaScript" name="vs_defaultClientScript">
		<META content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT type="text/javascript" language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT type="text/javascript" language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT type="text/javascript" language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
       
        
		<SCRIPT type="text/javascript">

		
		function body_onload()
		{
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			
			//if(document.all("txtFDate").value == "dd/mm/yyyy")
			//	document.all("txtFDate").value = businessdate;
		}
	
		
		function clearSearch()
		{
            document.all("lstStmtType").selectedIndex=0;
            document.all("lstRptStatus").selectedIndex=0
            document.all("txtFDate").value="dd/mm/yyyy"
            document.all("txtTodate").value="dd/mm/yyyy"
		}
		
		
		function addHandler(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				// numbers  
				
		       if (e.name == "txtFDate" || e.name == "txtTodate")
				{   
						e.onkeydown = new Function("date_onkeydown();");			
				}     
			}
			return true ;
		}
		function HideErrors()
		{
			if(document.all("divErrors").style.display=="block")
			{
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				document.all("s1").innerText="Show Errors";
		
			}
			else
			{
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				document.all("s1").innerText="Hide Errors";
			}
		}
		
		//function lstRptStatus_onChange()
		//{
  //          document.all("hdnStatus").value = document.all("lstRptStatus").value;
		//}
		
		//function lstStmtType_OnChange()
		//{
  //          document.all("hdnStmtType").value = document.all("lstStmtType").value;
		//}
	
		function validateSearchFilter()
		{
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var sErrors="";
			
            var FromDate = document.all("txtFDate").value;
            var ToDate = document.all("txtTodate").value;
			
			if(!ValidateDate(FromDate))
			{
				sErrors = sErrors +"Invalid Serach Filter From Date";
			}
			
			if(!ValidateDate(ToDate))
			{
				sErrors = sErrors +" Invalid Serach Filter To Date";
			}
		
			if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
			{
				sErrors = sErrors +"Enter Valid Date Range";
			}
			
			if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(FromDate,ToDate))
				{
				sErrors = sErrors +"To Date Must be Greater than From Date";
				}
			}
			
			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				
				//document.all("DivToggleErros").style.display="none";
				//document.all("DivToggleErros").style.visibility="hidden";
				
				return true;
			}
			else
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				//document.all("DivToggleErros").style.display="block";
				//document.all("DivToggleErros").style.visibility="visible";
				return false;			
			}
			
		}

            //function validateFormOnExportClick() {

            //    var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
            //    var sErrors = "";
            //    var FDate = trim((document.all("txtFDate").value));
            //    var ToDate = trim((document.all("txtTodate").value));
            //    var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

            //    if (!ValidateDate(FDate))
            //        sErrors = sErrors + "<LI> Invalid From Date";

            //    if (!ValidateDate(ToDate)) {
            //        sErrors = sErrors + "<LI> Invalid Search Filter To Date";
            //    }

            //    if ((isDate(FDate, 'dd/mm/yyyy')) && isDate(ToDate, 'dd/mm/yyyy')) {
            //        if (!compareDates(FDate, ToDate)) {
            //            sErrors = sErrors + "<LI>To Date Must be Greater than From Date";
            //        }
            //    }

            //    if (FDate == "dd/mm/yyyy")
            //        sErrors = sErrors + "<LI> Please Enter Start Date";

            //    if (ToDate == "dd/mm/yyyy")
            //        sErrors = sErrors + "<LI> Please Enter End Date";

            //    if (sErrors == "") {
            //        document.all("divErrors").innerHTML = sErrors;
            //        document.all("divErrors").style.display = "none";
            //        document.all("divErrors").style.visibility = "hidden";

            //        //document.all("DivToggleErros").style.display="none";
            //        //document.all("DivToggleErros").style.visibility="hidden";
            //        return true;
            //    }
            //    else {
            //        document.all("divErrors").innerHTML = sErrors;
            //        document.all("divErrors").style.display = "block";
            //        document.all("divErrors").style.visibility = "visible";

            //        //document.all("DivToggleErros").style.display="block";
            //        //document.all("DivToggleErros").style.visibility="visible";
            //        return false;
            //    }
            //}

            //function ExportToCSV() {
            //    document.getElementById('btnExport').click();
            //    //$('#btnExport').click();
            //    //PageMethods.ExportToCSV();
            //}

		</SCRIPT>
	</HEAD>
	<BODY language="javascript" onload="InitializeMenuArea();addHandler(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 45px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<FORM id="INST_BlockCfg" method="post" runat="server">
				<asp:label id="lblTitle" runat="server" CssClass="pageTitle" Height="20px" Width="413px">Email Genaration Report</asp:label><asp:label id="lblMessage" runat="server" Width="464px" ForeColor="Red"></asp:label>
               <%-- <INPUT id="hdnTabNo" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
					size="1" value="1" name="hdnTabNo" runat="server">--%>
				<TABLE style="WIDTH: 723px; HEIGHT: 161px" width="723">
					<TR>
						<TD style="WIDTH: 355px" vAlign="top" width="355"><STRONG></STRONG></TD>						
					</TR>
					<TR>
						<TD id="fillDtls" style="WIDTH: 356px" vAlign="top" width="356">
							<TABLE id="tblFillDtls" style="BORDER: 0px; WIDTH: 568px; HEIGHT: 188px"
								width="568">
								<TR>
									<TD style="WIDTH: 95px; HEIGHT: 25px">Statement Type&nbsp;
									</TD>
									<TD>&nbsp;<SELECT id="lstStmtType" style="WIDTH: 256px; HEIGHT: 25px" name="lstStmtType" runat="server">
										<OPTION value="0" selected>All</OPTION>
								        <OPTION value="CLLAuto">Account Closure Letter </OPTION>
								        <OPTION value="WCLAuto">Account Welcome Letter</OPTION>
                                        <OPTION value="MDLAuto">Account Modification Letter</OPTION>
                                       
										</SELECT></TD>
								</TR>								
								<TR>
									<TD style="WIDTH: 70px; HEIGHT: 25px">From Date</TD>
									<TD>&nbsp;<INPUT class="inputText" id="txtFDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtFDate" runat="server">&nbsp;To 
										Date <INPUT class="inputText" id="txtTodate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtTodate" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 70px; HEIGHT: 25px">Status</TD>
									<TD style="HEIGHT: 25px">&nbsp;<SELECT id="lstRptStatus" style="WIDTH: 156px" name="lstBlockStatus" runat="server">
											<OPTION value="0" selected>All</OPTION>
											<OPTION value="Y">Yes</OPTION>
											<OPTION value="N">No</OPTION>
										</SELECT></TD>
								</TR>
								<TR><%--onclick="return validateFormOnExportClick();" --%>
									<TD align="Left" colspan="2"  style="HEIGHT: 10px"><INPUT class="inputButton" id="cmdRptView" style="WIDTH: 80px; HEIGHT: 20px" type="submit" value="View Reports" name="cmdView" onclick="return validateSearchFilter();" runat="server">&nbsp;<INPUT class="inputButton" id="cmdExport" style="WIDTH: 82px; HEIGHT: 20px" type="submit" value="Export Reports" name="cmdExport" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="clearSearch();" type="button" value="Clear" name="cmdClear">
								</TR>
								<TR>
									<TD style="HEIGHT: 23px" colSpan="2"><INPUT id="hdnSessionUserId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT id="hdnStmtType" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
											size="1" name="hdnStmtType" runat="server"><INPUT id="hdnRecordID" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
											size="1" name="hdnRecordID" runat="server"><INPUT id="hdnStatus" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
											size="1" name="hdnStatus" runat="server"><INPUT id="hdnCurrentUserId" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnCurrentUserId"
											runat="server">                                        
									</TD>
								</TR>
                                
							</TABLE>
						</TD>
					</TR>
				</TABLE>
                 <%--<asp:Panel runat="server" Visible="true">--%>
				    <table ID="tblRptDetails" style="WIDTH: 726px; HEIGHT: 25px">                    
                        <tr>
						    <td>
							    <asp:button id="cmdFirst" accessKey="[" runat="server" Width="20px" Height="20px" CssClass="InputButton"
								    Text="<<"></asp:button>
							    <asp:button id="cmdPrev" accessKey="," runat="server" Width="20px" Height="20px" CssClass="InputButton"
								    Text="<"></asp:button>&nbsp;Page&nbsp;
							    <asp:label id="currentpg" runat="server" Width="16px">0</asp:label>&nbsp;&nbsp; 
							    of&nbsp;
							    <asp:label id="TotalPg" runat="server" Width="19px">0</asp:label>&nbsp;&nbsp;
							    <asp:button id="cmdNext" accessKey="." runat="server" Width="20px" Height="20px" CssClass="InputButton"
								    Text=">"></asp:button>
							    <asp:button id="cmdLast" accessKey="]" runat="server" Width="20px" Height="20px" CssClass="InputButton"
								    Text=">>"></asp:button>
							    <asp:xml id="XmlEmailGenRptDtls" runat="server" TransformSource="css/Email_Gen_Rpts.xslt"></asp:xml>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						    </td>
					    </tr>                    
				    </table>
                 <%--</asp:Panel>--%>
			</FORM>
		</DIV>
		<DIV id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></DIV>
	</BODY>
</HTML>

