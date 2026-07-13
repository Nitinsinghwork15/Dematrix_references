<%@ Page language="c#" Codebehind="frmSuspiciousTransactions.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmSuspiciousTransactions" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Suspicious Transactions</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
         <%--JS for Loader --%>
        <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
        
        <style type="text/css">
            .modal
            {
                position: fixed;
                top: 0;
                left: 0;
                background-color: white;
                /*z-index: 99;*/
                 z-index: 1000;
                opacity: 0.8;
                filter: alpha(opacity=80);
                -moz-opacity: 0.8;
                min-height: 100%;
                width: 100%;
            }
            .loading
            {
                font-family: Arial;
                font-size: 10pt;
                border: 2px solid #67CFF5;
                width: 200px;
                height: 100px;
                display: none;
                position: fixed;
                background-color: White;
                z-index: 999;
            }
            .auto-style1 {
                width: 221px;
            }
        </style>
        <%--Loader Style--%>
        <style type="text/css">
            .modal
            {
                position: fixed;
                top: 0;
                left: 0;
                background-color: white;
                z-index: 99;
                opacity: 0.8;
                filter: alpha(opacity=80);
                -moz-opacity: 0.8;
                min-height: 100%;
                width: 100%;
            }
            .loading
            {
                font-family: Arial;
                font-size: 10pt;
                border: 2px solid #67CFF5;
                width: 200px;
                height: 100px;
                display: none;
                position: fixed;
                background-color: White;
                z-index: 999;
            }
            .auto-style1 {
                width: 221px;
            }
        </style>
        <%--Loader Style--%>loader.gif
        <%--Loader Style--%>

	</HEAD>
	<BODY onload="InitializeMenuArea();addhandlers(document.all);BodyOnLoad();">
         <%--Loader Section--%>
               <div class="modal" align="center">
                    <%--<div class="loading" align="right">--%>
                   <%--<div class="loading" style="display:none; position:absolute; z-index: 1001; background: #fff; padding: 15px; border: 1px solid #ccc; box-shadow: 0 0 10px rgba(0,0,0,0.3);right: 20px;">--%>
                       <div class="loading" style="display:none; position: absolute; top: 10px; right: -220px; background: white; padding: 15px; box-shadow: 0 0 10px rgba(0,0,0,0.3); border: 2px solid #67CFF5; width: 200px; height: 100px; font-family: Arial; font-size: 10pt; z-index: 9999;">
                               Processing...Please Wait.<br />
                        <br />
                        <img src="../Core/Images/loader.gif" alt=""/>
                    </div>
                </div>   
                <%--Loader Section--%>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/validations.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
						
		function addhandlers(f)
		{		
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      		 
				if (e.name == "txtActionTaken")
				{
							e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}
				if ( e.name =="txtEntryDateFrom" || e.name =="txtEntryDateTo" || e.name =="txtConfirmationDateFrom" 
						|| e.name =="txtConfirmationDateTo")
				{
						e.onkeydown = new Function("date_onkeydown();");	
				}
			}      
			return true ;
		}
		function cmdAlertDetails_OnClick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../Core/Frame_PMLA_AlertDetails.htm",oArg);			
			if (retVal != null)
			{
				document.getElementById("hdnAlertNo").value=retVal.AlertNo;
				document.getElementById("txtAlterDetails").value=retVal.AlertDescription;
			}	
		}
			
		function ClearDetails()
		{					
			document.all("txtActionTaken").value			= "";
			document.all("txtEntryDateFrom").value			= "dd/mm/yyyy";	
			document.all("txtEntryDateTo").value			= "dd/mm/yyyy";											
			document.all("txtConfirmationDateFrom").value	= "dd/mm/yyyy";			
			document.all("txtConfirmationDateTo").value		= "dd/mm/yyyy";
			document.all("rdbYes").checked					= true;
			document.all("lstMarkedType").value				= "ALL";
			document.all("lstStatus").value					= "ALL";
			document.all("optSortClient").checked					= true;
			document.getElementById("txtAlterDetails").value="";
			document.getElementById("hdnAlertNo").value="";
			document.all("tblSearchDtls").style.diplay		= "none";
		}
	
		function ValidateEntry(strMode)
		{
			var sErrors="";
			
			if(strMode == "PROCESS")
			{
				var chkFlag = 0;
				for(var i = 0; i < document.getElementsByName("chksend").length; i++)
				{
					if(document.getElementsByName("chksend").item(i).checked)
					{
						chkFlag = 1;
						break;
					}				
				}										
				if(chkFlag == 0)
				{
					sErrors += "Select transaction details to be mark as Suspicious Transaction.";					
				}			
			}
			if(strMode == "SEARCH")
			{
				var retValCompare = false; 
				var retValCompare2 = false;
				if(document.all("txtEntryDateFrom").value.trim()!="dd/mm/yyyy" && document.all("txtEntryDateTo").value.trim()!="dd/mm/yyyy")
				{
					retValCompare = compareDates( document.all("txtEntryDateFrom").value.trim(),document.all("txtEntryDateTo").value.trim());
					
					if(!retValCompare)
					{				
						sErrors = sErrors + "Entry Date To cannot be less than Entry Date From.\n";
						
					}
				}	
				
				if(document.all("txtConfirmationDateFrom").value.trim()!="dd/mm/yyyy" && document.all("txtConfirmationDateTo").value.trim()!="dd/mm/yyyy")
				{
					retValCompare = compareDates( document.all("txtConfirmationDateFrom").value.trim(),document.all("txtConfirmationDateTo").value.trim());
					
					if(!retValCompare)
					{				
						sErrors = sErrors + "Confirmation Date To cannot be less than Confirmation Date From.\n";
						
					}
				}	
			}	
			if(sErrors.length!=0)
			{
				alert(sErrors);
				return false;
			}
				
		}
		function lstStatus_OnChange()
		{
			if(document.all("lstStatus").value != "1002")
			{
				document.all("txtConfirmationDateFrom").value = "dd/mm/yyyy";
				document.all("txtConfirmationDateFrom").disabled = true;
				document.all("txtConfirmationDateTo").value = "dd/mm/yyyy";
				document.all("txtConfirmationDateTo").disabled = true;
			
				document.all("rdbYes").disabled  = false;
				document.all("rdbYes").checked   = false;
				document.all("rdbNo").checked    = true;
				document.all("rdbNo").disabled   = false;
				document.all("rdbBoth").disabled = false;
			}
			else
			{				
				document.all("txtConfirmationDateFrom").disabled = false;
				document.all("txtConfirmationDateTo").disabled = false;
				document.all("rdbYes").disabled  = false;
				document.all("rdbNo").disabled   = false;
				document.all("rdbBoth").disabled = false;
				document.all("rdbYes").checked   = true;
			}
		}
		function BodyOnLoad()
		{			
			//lstStatus_OnChange();
        }		

         //Mayur D./PMLA/22092025
            //Loader Part
            function ShowProgress() {
                setTimeout(function () {
                    var modal = $('<div />');
                    modal.addClass("modal");
                    $('body').append(modal);
                    var loading = $(".loading");
                    loading.show();
                    //var top = Math.max($(window).height() / 2 - loading[0].offsetHeight / 2, 0);
                    //var left = Math.max($(window).width() / 2 - loading[0].offsetWidth / 2, 0);
                    //loading.css({ top: top, left: left });
                    loading.css({ top: '20px', right: '20px', left: 'auto', transform: 'none' });

                }, 200);
            }
            //$('form').live("submit", function () {
            $('#cmdExport').live("click", function () {
                ShowProgress();
            });
            //Loader Part
       
       function OnExportClick()
       {
                //document.all("TBLpmla").style.display = "none";
                document.getElementById("cmdSearch").style.display = "none";
                document.getElementById("cmdClear").style.display = "none";
                document.all("cmdExport").style.display = "none";
       }
        
		</script>
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 40px">
			<form id="View_Courier_master" method="post" runat="server">
				<TABLE id="MainPanel" border="0" cellSpacing="0" cellPadding="0" width="100%">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle"
								Width="328px" Height="20px">Suspicious Transactions</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; HEIGHT: 52px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					id="tblSearch" border="1" cellSpacing="1" cellPadding="1" width="65%">
					<tr>
						<td>Marked Type</td>
						<td><SELECT style="WIDTH: 135px; HEIGHT: 20px" id="lstMarkedType" name="lstStatus" runat="server">
								<option selected value="ALL">ALL</option>
								<option value="I">Import</option>
								<option value="C">Calc</option>
								<option value="M">Marking</option>
                                <option value="DUP">Duplicate Suspicious</option>
							</SELECT>
						</td>
						<TD>Entry Date&nbsp; From
						</TD>
						<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtEntryDateFrom" class="InputText" value="dd/mm/yyyy"
								maxLength="10" name="txtEntryDateFrom" runat="server">&nbsp;To&nbsp;<INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtEntryDateTo" class="inputtext" value="dd/mm/yyyy"
								maxLength="10" name="txtEntryDateTo" runat="server"></TD>
					</tr>
					<TR>
						<TD>Status</TD>
						<TD><SELECT style="WIDTH: 135px; HEIGHT: 20px" id="lstStatus" onchange="lstStatus_OnChange();"
								name="lstStatus" runat="server">
								<OPTION selected value="ALL">ALL</OPTION>
								<OPTION value="1002">Confirmed</OPTION>
								<OPTION value="1003">Canceled</OPTION>
								<OPTION value="1004">Exported</OPTION>
								<OPTION value="1001">Pending</OPTION>
							</SELECT></TD>
						<TD>Confirmation Date From</TD>
						<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtConfirmationDateFrom" class="InputText"
								value="dd/mm/yyyy" maxLength="10" name="txtConfirmationDateFrom" runat="server">&nbsp;To
							<INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtConfirmationDateTo" class="InputText" value="dd/mm/yyyy"
								maxLength="10" name="txtConfirmationDateTo" runat="server"></TD>
					</TR>
					<TR>
						<td>Suspicious</td>
						<td vAlign="middle" align="left"><input id="rdbYes" value="rdbYes" CHECKED type="radio" name="Suspicious" runat="server">
							Yes <input id="rdbNo" value="Radio1" type="radio" name="Suspicious" runat="server">
							No <input id="rdbBoth" value="Radio2" type="radio" name="Suspicious" runat="server">
							Both
						</td>
						<TD vAlign="middle" align="left">Action Taken</TD>
						<TD vAlign="middle" align="left"><INPUT style="WIDTH: 183px; HEIGHT: 20px" id="txtActionTaken" class="InputText" maxLength="50"
								width="138" size="18" height="20" name="txtActionTaken" runat="server"></TD>
					</TR>
					<TR>
						<TD>Sort By</TD>
						<TD vAlign="middle" colSpan="2" align="left"><INPUT id="optSortClient" value="optSortClient" CHECKED type="radio" name="SortBy" runat="server">&nbsp;Client 
							Id&nbsp;&nbsp;&nbsp; <INPUT id="optSortValuation" value="optSortValuation" type="radio" name="SortBy" runat="server">&nbsp;Valuation
						</TD>
						<TD vAlign="middle" align="left"><INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnLastSelection" size="1" type="hidden" name="hdnLastSelection"
								runat="server">
						</TD>
					</TR>
					<tr>
						<td>Alert Details
						</td>
						<td colSpan="3">
							<input id="hdnAlertNo" style="WIDTH:50px; HEIGHT:20px" class="InputText" name="hdnAlertNo" runat="server">
							<input id="cmdAlertDetails" style="height:20px;" onclick="cmdAlertDetails_OnClick();" class="InputButton" value="..."
								type="button"> <input style="WIDTH: 250px; HEIGHT: 20px" id="txtAlterDetails" class="InputText" name="txtAlterDetails"
								runat="server">
						</td>
					</tr>
					<TR>
						<TD colSpan="4" align="right">&nbsp; 
                            <input id="cmdExport" runat="server" accesskey="s" class="inputbutton" name="cmdExport" style="WIDTH: 80px; HEIGHT: 20px; display: none;" type="submit" value="Export" onclick="OnExportClick();">
                            <INPUT accessKey="s" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSearch" class="inputbutton"
								onclick="return ValidateEntry('SEARCH');" value="Search" type="submit" name="cmdSearch" runat="server">
							<INPUT accessKey="n" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="inputbutton"
								onclick="ClearDetails()" value="Clear" type="button" name="cmdClear">
						</TD>
                       
					</TR>
				</TABLE>
               
				<div align="left">
					<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; HEIGHT: 52px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
						id="tblSearchDtls" border="1" cellSpacing="1" cellPadding="1" width="100%" runat="server">
						<TR>
							<TD style="HEIGHT: 22px"><asp:button id="cmdFirst" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text="<<"></asp:button>&nbsp;<asp:button accessKey="," id="CmdPrev" runat="server" CssClass="Inputbutton" Width="20px" Height="20px"
									Text="<" CausesValidation="False"></asp:button>&nbsp;Page
								<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of&nbsp;
								<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;
								<asp:button accessKey="." id="cmdNext" runat="server" CssClass="Inputbutton" Width="20px" Height="20px"
									Text=">" CausesValidation="False"></asp:button>&nbsp;<asp:button accessKey="]" id="cmdLast" runat="server" CssClass="InputButton" Width="20px" Height="20px"
									Text=">>"></asp:button>&nbsp;&nbsp;&nbsp;
								<asp:label id="lblReocrds" runat="server" Width="264px"></asp:label>&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						</TR>
						<TR>
							<TD colSpan="4"><asp:xml id="XmlSuspTransDetails" runat="server" TransformSource="css/PMLA_SuspiciousTransactionDtls.xslt"></asp:xml></TD>
						</TR>
                        <%-- <%--Mayur D.|PMLA|25092025--%>
                        <%--<TR>
                            <TD colSpan="4"><asp:xml id="XmlSuspTransDetails_Surveillance" runat="server" TransformSource="css/PMLA_SuspiciousTransactionSurveillanceDtls.xslt"></asp:xml></TD>
						</TR>--%>
                         <%--Mayur D.|PMLA|25092025|END--%>
						<TR>
							<TD align="right" colSpan="4"><INPUT class="inputbutton" id="cmdProcess" style="WIDTH: 80px; HEIGHT: 20px" accessKey="P"
									onclick="return ValidateEntry('PROCESS');" type="submit" value="Process" name="cmdProcess" runat="server">
							</TD>
						</TR>
					</TABLE>
				</div>
			</form>
		</DIV>
	</BODY>
</HTML>
