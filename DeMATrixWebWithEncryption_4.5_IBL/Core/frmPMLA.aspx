<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmPMLA.aspx.cs" Inherits="eDPBOS.Core.frmPMLA" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>PMLA</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
         <%--JS for Loader --%>
        <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>

	    <script type="text/javascript">

            
		
	//	String.prototype.trim = function () {
 //return this.replace(/^\s*/, "").replace(/\s*$/, "");
 //}
	function body_onload()
	{
        InitializeMenuArea();
        addhandlers(document.forms[0].all);	
        ShowHidetrDates();
		 //   var genericMask  = "!@#$%^&*_\\'{}<>?+=|-/\"";            
			//var c = document.getElementsByTagName('input');
			//for (var i = 0; i < c.length; i++) {
			//	if (c[i].type == 'text') {
			//		c[i].onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');");
			//	}
			//}
       
		  
	}

    function ShowHidetrDates() {

        var ExportValue = document.all("lstPMLAExport").value;
        if (ExportValue == "02") {
            document.all("tdDates").style.display = 'inline';
        }
        else {
            document.all("tdDates").style.display = 'none';
        }
    }
		
	function cmd_DisplayErrDialog_onclick()
			{
			
				var errDlg = parent.frames("main").Tblerror ;	
				if (errDlg.style.display == "none")
					errDlg.style.display = "inline";
				
				else		
					errDlg.style.display = "none";
			//	showPopupErrorDialog();		
			}
			
    function isNewValidation(strValidationMsg)
			{
					//To check Duplicate error message
			
				oTable = document.all("Tblerror");
				var nrows = oTable.rows.length ;
				var i = 0 ;			
				var strTmpMsg ;
				for (i=0 ;i<nrows ;i++)
				{
					strTmpMsg =  oTable.rows(i).cells(0).innerHTML.trim();
					if(strTmpMsg.toUpperCase().trim() == strValidationMsg.toUpperCase().trim())
						{
						 return false; 			 
						}
				}
				return true;				
			}
	
	//-----------------------------------Validation Summary Error Table	
	function populateErrorTable(sErrMsg) 	
	{	
		var newErrorRow;
		var newErrorCell;	
		var oTable;		
		oTable = document.all("Tblerror");
		var innrHtml = "";
		innrHtml = "<font color=red size=1>"+ sErrMsg + "</font>" ;		 
		if (isNewValidation(innrHtml))
				{
					newErrorRow = oTable.insertRow();	
					newErrorCell =  newErrorRow.insertCell();
					newErrorCell.innerHTML = innrHtml;						
				}		
		return false;
            }

	function clearErrorTable()
	{
	//To Clear The Error Table
		var oTable;
		oTable = document.all("Tblerror");	
		for (curr_row = oTable.rows.length-1 ; curr_row >= 0  ; curr_row--)
		{	 
		oTable.deleteRow(curr_row);  	 
		}	
	}	
		
	function oncmdUpdateVlidation()
  	{
        clearErrorTable();
        
  		 var serror=false;
  		 	//Alert 2
        if (document.getElementById("lstPMLAExport").value == "") {
            populateErrorTable("Select Type for Export Data.");
            serror = true;
        }

        if(document.getElementById("lstPMLAExport").value =="02")
        {
            if (document.getElementById("txtFromDate").value == "dd/mm/yyyy" || document.getElementById("txtToDate").value == "dd/mm/yyyy") {
                populateErrorTable("Enter From Date and To Date."); 
  				serror= true;
            }
        }

        if (serror) {
            document.getElementById("errorDialog").style.visibility = "visible";
            cmd_DisplayErrDialog_onclick();
            window.scrollTo(0, 0);

            return false;
        }
        else {
                document.getElementById("cmdClientData").style.display = "none";
                document.getElementById("lstPMLAExport").style.display = "none";
                //document.getElementById("txtFromDate").style.display = "none";
                //document.getElementById("txtToDate").style.display = "none";
                document.getElementById("cmdClear").style.display = "none";
        }
    }

    function addhandlers(f)
    {
	    for(var i = 0; i < f.length; i++)
	    {	
            var e = f[i];             
            // check for input control 
            if(e.tagName.toUpperCase() != "INPUT")
            {
	        continue;
            }      
	        // Dates        
	        if (e.name == "txtFromDate" || e.name == "txtToDate")
	        {       		
		        e.onkeydown = new Function("date_onkeydown();");
		        continue;				
	        }             
            else
	        {
		        var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
		        e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
		        continue;
	        } 
        }
    }

            function BtnClear() {
                document.all("txtFromDate").value = "dd/mm/yyyy";
                document.all("txtToDate").value = "dd/mm/yyyy";
                document.all("lstPMLAExport").value = "";
                document.all("lblMessage").value = "";
            }

            //Loader Part
            function ShowProgress() {
                    setTimeout(function () {
                    var modal = $('<div />');
                    modal.addClass("modal");
                    $('body').append(modal);
                    var loading = $(".loading");
                    loading.show();
                        var top = Math.max($(window).height() / 2 - loading[0].offsetHeight / 2, 0);
                        var left = Math.max($(window).width() / 2 - loading[0].offsetWidth / 2, 0);
                    loading.css({ top: top, left: left });
                }, 200);
            }
            $('form').live("submit", function () {
                ShowProgress();
            });
            //Loader Part
        </script>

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
        <%--Loader Style--%>
	</HEAD>
	<body onload="body_onload()">
		<div style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 94%; POSITION: absolute; TOP: 16px">
			<form id="frmPMLAConfigure" method="post" runat="server">
				<h4>PMLA</h4>
                <%--Loader Section--%>
                <div class="modal" align="center">
                    <div class="loading" align="center">
                        Processing...Please Wait.<br />
                        <br />
                        <img src="../Core/Images/loader.gif" alt=""/>
                    </div>
                </div>   
                <%--Loader Section--%>
				<asp:label id="lblMessage" Width="70%" Font-Bold="True" ForeColor="#0000ff" Runat="server"></asp:label>
				<table cellSpacing="10" > <!--style=" border: 1px solid ; "-->
					<!-- Fixed Alert Start-->
                    <tr>
						<%--<td><b>Client Master Data Exported Date</b></td>--%>
                        <td class="auto-style1"><b>Transaction Data Exported Date </b></td>
                         <td class="auto-style1"><b>DP Surveillance Data Exported Date </b></td>
                    </tr>
					<tr>
						<%--<td>
                            NSDL Last Exported Date
                            <INPUT class="InputText" id="txtNSDLClientExportDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="8" maxLength="10" size="8" value="dd/mm/yyyy" name="txtNSDLClientExportDate"  runat="server" disabled>
						</td>--%>
                        <td class="auto-style1">
                            NSDL Last Exported Date
                            <INPUT class="InputText" id="txtNSDLTransactionExportDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="8" maxLength="10" size="8" value="dd/mm/yyyy" name="txtNSDLTransactionExportDate" runat="server" disabled>
						</td>
                        <!-- Mayur D.|PMLA-->
                        <td class="auto-style1">
                            NSDL Last Exported Date
                            <INPUT class="InputText" id="txtNSDLDPSurveillanceExportDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="8" maxLength="10" size="8" value="dd/mm/yyyy" name="txtNSDLDPSurveillanceExportDate" runat="server" disabled>
						</td>
                        <!-- Mayur D.|PMLA|END-->
                    </tr>
                    <tr>
						<%--<td>
                            CDSL Last Exported Date
                            <INPUT class="InputText" id="txtCDSLClientExportDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="8" maxLength="10" size="8" value="dd/mm/yyyy" name="txtCDSLClientExportDate" runat="server" disabled>
                            </td>--%>
                            <td class="auto-style1">
                            CDSL Last Exported Date
                            <INPUT class="InputText" id="txtCDSLTransactionExportDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="8" maxLength="10" size="8" value="dd/mm/yyyy" name="txtCDSLTransactionExportDate" runat="server" disabled>
						</td>
                         <!-- Mayur D.|PMLA-->
                        <td class="auto-style1">
                            CDSL Last Exported Date
                            <INPUT class="InputText" id="txtCDSLDPSurveillanceExportDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="8" maxLength="10" size="8" value="dd/mm/yyyy" name="txtCDSLDPSurveillanceExportDate" runat="server" disabled>
						</td>
                        <!-- Mayur D.|PMLA|END-->
                    </tr>
                    <tr>
                        <td></td>
                        <td class="auto-style1"></td>
                    </tr>
                    <tr id="tdDates">
                        <td> 
                            From Date
                            <INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server" maxLength="10">
                            &nbsp;
                            To Date
                            <INPUT class="InputText" id="txtToDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1" size="8" value="dd/mm/yyyy" name="txtToDate" runat="server" maxLength="10">
                        </td>
                    </tr>
                    <tr>
                        <td colSpan="2">                            
                            <select id="lstPMLAExport" style="width: 160px" tabindex="7" name="lstPMLAExport" runat="server" onchange="ShowHidetrDates();">
                                <option value="" selected>--Select--</option>
                              <%-- <option value="00">Client Master</option>--%>
                                <option value="01">Transaction Data</option>
                                <option value="02">Netcore Log Data</option>
                                <%--PMLA Mayur D.--%>
                                <option value="03">DP Surveillance</option>
                                 <%--Mayur D.--%>
                            </select>&nbsp;
                            <input class="inputButton" accesskey="u" id="cmdClientData" type="submit" value="Export Data" name="cmdClientData" onclick="return(oncmdUpdateVlidation());" runat="server"> 
                            <input class="inputButton" id="cmdClear" type="submit" value="Clear" name="cmdClear" runat="server" onclick = "BtnClear()">
						</td>
					</tr>
				</table>
			</form>
			<div id="errorDialog" style="BORDER-RIGHT: #ffffcc 1px solid; BORDER-TOP: #ffffcc 1px solid; Z-INDEX: 100; FILTER: CheckerBoard; LEFT: 18px; VISIBILITY: hidden; BORDER-LEFT: #ffffcc 1px solid; WIDTH: 350px; BORDER-BOTTOM: #ffffcc 1px solid; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
				runat="server">
				<table id="TblerrorHeader">
					<tr>
						<th>
							<font color="#0000f">Validation summary&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
								&nbsp;&nbsp;&nbsp;</font></th>
						<th>
							<A id="DisplayErrDialog" accessKey="V" onclick="return cmd_DisplayErrDialog_onclick()"
								href="#" name="DisplayErrDialog">V </A>
						</th>
					</tr>
					<tr>
						<th>
							<table id="Tblerror" style="DISPLAY: none" runat="server">
							</table>
						</th>
					</tr>
				</table>
			</div>
		</div>        
	</body>
</HTML>
