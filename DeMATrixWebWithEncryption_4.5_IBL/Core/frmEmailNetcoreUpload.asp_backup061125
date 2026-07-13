<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmEmailNetcoreUpload.aspx.cs" Inherits="eDPBOS.Core.frmEmailNetcoreUpload" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title>Email Netcore Upload</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
        <LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
        <SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
        <%--JS for Loader --%>
        <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>

        <script>
            function bodyOnLoad() {
                InitializeMenuArea();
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

            function oncmdUploadVlidation()
            {
                clearErrorTable();        
                var serror = false;
                var i;

  		 	    //Alert 1
                if (document.getElementById("UPLDFileName").value == "") {
                    populateErrorTable("Select File For Uploading...");
                    serror = true;
                }

                if (serror) {
                    document.getElementById("errorDialog").style.visibility = "visible";
                    cmd_DisplayErrDialog_onclick();
                    window.scrollTo(0, 0);

                    return false;
                }
                else {
                        var errDlg = parent.frames("main").Tblerror ;		
                    errDlg.style.display = "none";
                    document.getElementById("cmdEmailNetcoreUpload").style.display = "none";
                    document.getElementById("btnClear").style.display = "none";
                }
            }

            function BtnClear() {
                //document.all("UPLDFileName").value = "";	
                document.all("lblMessage").value = "";	
                document.all("lblStatus").value = "";	
            }

            //Loader Part
            function ShowProgress() {
                    setTimeout(function () {
                    var modal = $('#divloader');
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
            /*.modal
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
            }*/
            .loading
            {
                font-family: Arial;
                font-size: 10pt;
                border: 1px solid #67CFF5;
                width: 200px;
                height: 100px;
                display: none;
                position: fixed;
                background-color: White;
                z-index: 999;
            }
        </style>
        <%--Loader Style--%>

</head>
<body onload="bodyOnLoad()">    
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px; HEIGHT: 408px"><asp:label id="lblTitle" runat="server" CssClass="PageTitle" Width="360px" Font-Size="Small"
				Font-Bold="True">Netcore Logs</asp:label>
			<form id="formEmailNetcore" runat="server">
				<div>
                    <%--Loader Section--%>
                    <div class="modal" align="center" id="divloader">
                        <div class="loading" align="center">
                            Processing...Please Wait.<br />
                            <br />
                            <img src="../Image/loader.gif" alt=""/>
                        </div>
                    </div>   
                    <%--Loader Section--%>
					<table>
                        <tr>
                            <td>
                                
                            </td>
                        </tr>
						<tr>
							<td class="auto-style1">
								<input id="UPLDFileName" size="35" type="file" runat="server" name="UPLDFileName">&nbsp;<input class="inputButton" accesskey="u" id="cmdEmailNetcoreUpload" type="submit" value="Upload" name="cmdEmailNetcoreUpload" onclick="return(oncmdUploadVlidation());" runat="server">&nbsp;
                                <input class="inputButton" id="btnClear" type="submit" value="Clear" name="btnClear" runat="server" onclick="BtnClear()">
							</td>
							<td class="auto-style1">                                
							</td>
							<asp:label id="lblMessage" Width="99%" Font-Bold="True" ForeColor="#0000ff" Runat="server"></asp:label>
							<td><asp:label id="lblStatus" runat="server" Width="500px"></asp:label>&nbsp;<input id="hdnUPLDFileName" type="hidden" runat="server" NAME="hdnUPLDFileName">&nbsp;<input id="hdnStatus" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnStatus"
							runat="server"></td>
						</tr>
					</table>
				</div>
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
		</DIV>    
	</body>
</html>
