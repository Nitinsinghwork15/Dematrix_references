<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="FRM_RPT_FinancialDetails.aspx.cs" Inherits="eDPBOS.CDSL.FRM_RPT_FinancialDetails" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_FA_UnprintedBill</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
        <script src="Scripts/util.js"></script>
		<script language="javascript">
		
		    function cmdClear_Onclick()
		    {
			    document.all("txtFromClient").value="";
			    document.all("txtToClient").value=""; 
			    document.all("lstFinancialStatus").value = "0";
			    document.all("lstEmailSent").value = "0";
			    document.all("lstSelectionFor").value = "0";
			    document.all("lstClientWithoutEmail").value = "0";
            }

            function CheckViewReportRequest()
            {	
			    var sFromClient = document.all("txtFromClient").value;
                var sToClient = document.all("txtToClient").value;
                var sFinanacialStatus = document.all("lstFinancialStatus").value;
                var sEmailSent = document.all("lstEmailSent").value;
                var sWithoutEmail = document.all("lstClientWithoutEmail").value;

			    if(sFromClient !="" && sToClient !="")
			    {
				    return ValidateClientId(sFromClient,sToClient);
                }

			    if(sFromClient.length != 0)
			    {
				    if ((sFromClient.length < 8) )
				    {
					    alert("From Client Id must be 8 digit long.")
					    return false;
				    }
                }

			    if(sToClient.length != 0)
			    {
				    if(sToClient.length < 8)
				    {
					    alert("To Client Id must be 8 digit long.")
					    return false;
				    }
                }

			    if (((sFromClient.length != 0) && (sToClient.length == 0)) ||  ((sFromClient.length == 0) && (sToClient.length != 0)))
			    {
				    alert("From and To client Id are mandatory, Enter valid Client Id details")
				    return false;
                }

                /*if (sFinanacialStatus == "0")
			    {
				    alert("Financial Status Mandatory")
				    return false;
                }

                if (sEmailSent == "0")
			    {
				    alert("Email Sent Mandatory")
				    return false;
                }*/	
		    }	
		
		    function addhandlers(f)
		    {
		        for(var i = 0; i < f.length; i++){
                 var e = f[i];      
                    if (e.name == "txtFromClient" || e.name == "txtToClient" )
			        {        
				        e.onkeypress = new Function ("eventHandler('NUMBER')") ;
			        }    
		        }  
		         return true ;
	        }
		
		    function body_onload()
	        {
		        var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		    }		

            function cmdSearchClients_OnClick(Dest)
            { 
                var oArg = new Object();

	            oArg.AcctType = "NonCM" ;       
 
                var retVal;
	            retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);
            
                if (retVal != null && Dest == "FROM") {
                    document.all("txtFromDPid").value = retVal.ClientId.substring(0, 8);
                    document.all("txtFromClient").value = retVal.ClientId.substring(8, 16);
                }
                else if (retVal != null && Dest == "TO") {
                    document.all("txtToDPid").value=retVal.ClientId.substring(0,8);
	                document.all("txtToClient").value=retVal.ClientId.substring(8,16);
                }	
            } 

            function txtFromClient_onchange()
            {               
                var txtFromClient = document.all("txtFromClient"); 
			    CopyTo(txtFromClient.value, "txtToClient");		
            }

            function txtFromDpId_onchange()
		    {
                var txtFromDpId = document.all("txtFromDPid");

                CopyTo(txtFromDpId.value, "txtToDPid");
		    }

		</script>
	   
	    <style type="text/css">
            .auto-style1 {
                width: 480px;
                height: 117px;
            }
        </style>
	   
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all);">
		<DIV style="POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="FRMFinancialDetails" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="264px" CssClass="pagetitle">Financial Details</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="Table1" style="border-style: solid; border-color: inherit; border-width: 1px;"
					cellSpacing="0" cellPadding="1" border="0" class="auto-style1">
					<TR>
						<TD style="WIDTH: 81px; HEIGHT: 14px">Client ID</TD>
						<TD colspan="6">
                            <INPUT class="InputText" id="txtFromDPid" style="WIDTH: 64px; HEIGHT: 20px; TEXT-ALIGN: right" type="text" size="5" name="txtFromDPid" runat="server" Width="60px" Height="18px" onchange="txtFromDpId_onchange();CopyTo(this.value,'txtToDPid');">
                            <INPUT class="inputtext" id="txtFromClient" style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="8" name="txtFromClient" runat="server" onchange="txtFromClient_onchange();CopyTo(this.value,'txtToClient');">&nbsp;
						    <INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" type="button" onclick="cmdSearchClients_OnClick('FROM');" value="...">&nbsp;&nbsp;To&nbsp;&nbsp;
                            <INPUT class="InputText" id="txtToDPid" style="WIDTH: 64px; HEIGHT: 20px; TEXT-ALIGN: right" type="text" size="5" name="txtToDPid" runat="server" Width="60px" Height="18px">
                            <INPUT class="inputtext" id="txtToClient" style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="8" size="5" name="txtToClient" runat="server"> 
                            <INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" type="button" onclick="cmdSearchClients_OnClick('TO');" value="...">
                            <INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server" style="WIDTH: 17px; HEIGHT: 13px">
					    </TD>                        
					</TR>
					<TR>
						<TD style="WIDTH: 81px; HEIGHT: 16px">Financial Status</TD>
						<TD class="auto-style2">
                            <SELECT id="lstFinancialStatus" style="WIDTH: 124px" name="lstFinancialStatus" runat="server">
							<OPTION value="0" selected>Select</OPTION>	
                            <OPTION value="1">1 Year</OPTION>
							<OPTION value="2">2 Year</OPTION>
                            <OPTION value="3">3 Year</OPTION>
                            <OPTION value="4">4 Year</OPTION>
                            <OPTION value="5">5 Year</OPTION>
						</SELECT></TD>
					<TR>
						<TD style="WIDTH: 81px; HEIGHT: 13px">Email Sent</TD>
						<TD class="auto-style3"> 
                            <SELECT id="lstEmailSent" style="WIDTH: 124px" tabIndex="0" name="lstEmailSent" runat="server">
							<OPTION value="0" selected>Select</OPTION>
							<OPTION value="Y">Yes</OPTION>
							<OPTION value="N">No</OPTION>
						</SELECT></TD>
					</TR>
                    <TR style="display:none">
						<TD style="WIDTH: 81px; HEIGHT: 13px">Selection For</TD>
						<TD class="auto-style3"> 
                            <SELECT id="lstSelectionFor" style="WIDTH: 124px; HEIGHT: 20px" name="lstSelectionFor" runat="server">
							<OPTION value="0" selected>Select</OPTION>
							<OPTION value="E">Email</OPTION>
							<OPTION value="R">Report</OPTION>
						</SELECT></TD>
					</TR>
                    <TR>
						<TD style="WIDTH: 81px; HEIGHT: 13px">Client Without Email Id</TD>
						<TD class="auto-style3"> 
                            <SELECT id="lstClientWithoutEmail" style="WIDTH: 124px" tabIndex="0" name="lstClientWithoutEmail" runat="server">
							<OPTION value="0" selected>Select</OPTION>
							<OPTION value="Y">Yes</OPTION>
							<OPTION value="N">No</OPTION>
						</SELECT></TD>
					</TR>
					<TR>
						<TD colSpan="2" align="center">
							<INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnAllowedClientRange" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="100" name="hdnAllowedClientRange" runat="server"><INPUT id="hdnAllowedDateRange" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="100" name="hdnAllowedDateRange" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server">&nbsp;&nbsp;<INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V" type="submit" value="View Report" name="cmdView"  onclick="return CheckViewReportRequest();" runat="server">
                             <INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" name="ExportType" runat="server" value="PDF">  
                            <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C" onclick="cmdClear_Onclick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>


