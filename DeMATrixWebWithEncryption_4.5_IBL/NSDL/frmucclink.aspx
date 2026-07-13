<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="frmucclink.aspx.cs" Inherits="eDPBOS.NSDL.frmucclink" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >


<html>
<head>
    <title>Default</title>
	<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<link rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<link rel="stylesheet" type="text/css" href="css/menu.css">
		<link rel="stylesheet" type="text/css" href="css/tabsheet.css">
		<script language="Javascript" src="../core/scripts/menu.js"></script>
		<script language="Javascript" src="../core/scripts/DefaultValues.js"></script>
		<script language="Javascript" src="scripts/util.js"></script>
		<script language="Javascript" src="../Core/scripts/util.js"></script>
		<script language="Javascript" src="scripts/tabsheet.js"></script>
		<script language="Javascript" src="scripts/IndividualAccnt.js"></script>


    <script>

        //function isNewValidation(strValidationMsg)
        //{
          

        //    oTable = document.all("Tblerror");
        //    var nrows = oTable.rows.length;
        //    var i = 0;
        //    var strTmpMsg;
        //    for (i = 0; i < nrows; i++) {
        //        strTmpMsg = oTable.rows(i).cells(0).innerHTML.trim();
        //        ///alert(strTmpMsg.toUpperCase() +":::::"+strValidationMsg.toUpperCase());
        //        if (strTmpMsg.toUpperCase().trim() == strValidationMsg.toUpperCase().trim()) {

        //            return false;
        //        }
        //    }
        //    return true;
        //}


        //function populateErrorTable(sErrMsg) {
        //    if (sErrMsg.trim() == "") return;
        //    var newErrorRow;
        //    var newErrorCell;
        //    var oTable;
        //    oTable = document.all("Tblerror");
        //    var innrHtml = "";
        //    innrHtml = "<font color=red size=1>" + sErrMsg + "</font>";

        //    if (isNewValidation(innrHtml)) {
        //        newErrorRow = oTable.insertRow();
        //        newErrorCell = newErrorRow.insertCell();
        //        newErrorCell.innerHTML = "<font color = red size = 1 >" + sErrMsg + "</font>";
                
        //   }


        //    document.getElementById('errorDialog').style.visibility = "visible";
        //    parent.frames("main").Tblerror.style.display = "inline";

        //}

        function GetPAN(refno)
        {
            debugger;

            GET_DECRIPTION_FOR_CODE('', 'HOLDERPAN', '' + document.all('txtclientid' + refno + '').value + ',' + document.all('lstholderindicator' + refno + '').value + ',', 'txtPAN' + refno + '');

        }


        function Setpanvalue(refno)
        {
            
            if (document.getElementById("lstcheckpanavail" + refno).value == "PAN_EXEMPT")
                document.all("txtPAN" + refno).value ="PAN_EXEMPT"
            if (document.getElementById("lstcheckpanavail" + refno).value == "SIKKIMCATG")
                document.all("txtPAN" + refno).value = "SIKKIMCATG"
            if (document.getElementById("lstcheckpanavail" + refno).value == "PA")
                GET_DECRIPTION_FOR_CODE('', 'HOLDERPAN', '' + document.all('txtclientid' + refno + '').value + ',' + document.all('lstholderindicator' + refno + '').value + ',', 'txtPAN' + refno + '');
        }

        function cmdSearchSourceClient_Onclick(sRefNo) {
            debugger;
            
            var retVal = window.showModalDialog("FrameBOClientHelpList.htm");
            if (retVal != null) {
                document.all("txtclientid").value = retVal.ClientId.trim();

                document.all("txtclientid" + sRefNo).value = retVal.ClientId.trim();

                //var element = document.all("txtclientid" + sRefNo);
                //var event = new Event('change');
                //element.dispatchEvent(event);

                document.getElementById("txtclientid" + sRefNo).onchange();

               // x.addEventListener("focus", true);

                //document.all("tdHolder1").innerText = retVal.FirstHolderName.trim();
                //document.all("tdHolder2").innerText = retVal.SecondHolderName.trim();
                //document.all("tdHolder3").innerText = retVal.ThirdHolderName.trim();
                //document.all("tdCategory").innerText = "";
                //document.all("tdTypeSubtype").innerText = "";
                //document.all("tdACOpenDate").innerText = "";
                //document.all("tdStatus").innerText = "";
                //txtClientId_onBlur();
            }
        }

        function HideErrors() {
            if (document.all("divErrors").style.display == "block") {
                document.all("divErrors").style.display = "none";
                document.all("divErrors").style.visibility = "hidden";
                document.all("s1").innerText = "Show Messages";

            }
            else {
                document.all("divErrors").style.display = "block";
                document.all("divErrors").style.visibility = "visible";
                document.all("s1").innerText = "Hide Messages";
            }
        }

        function validateucc()
        {

            var sErrors = "";

            if (document.getElementsByName("txtclientid").length != 0) {
                var PAN;

                PAN = document.getElementsByName("txtclientid");
                var count = document.getElementsByName("txtclientid").length
                for (var i = 0; i < count; i++) {
                    if (PAN.item(i).value == "") {
                        sErrors = sErrors + "<LI>" + "Client id  missing ";
                        //populateErrorTable(sErrMsg);
                        break;
                    }
                }
            }



          

        //if (document.getElementsByName("txtPAN").length != 0) {
        //    var PAN;

        //    PAN = document.getElementsByName("txtPAN");
        //    var count = document.getElementsByName("txtPAN").length
        //    for (var i = 0; i < count; i++) {
        //        if (PAN.item(i).value == "") {
        //            sErrors = sErrors + "<LI>" +"PAN is missing ";
        //            //populateErrorTable(sErrMsg);
        //            break;
        //        }
        //    }
        //}


        if (document.getElementsByName("txtUCC").length != 0) {
            var UCC;
            UCC = document.getElementsByName("txtUCC");
            var count = document.getElementsByName("txtUCC").length
            for (var i = 0; i < count; i++) {
                if (UCC.item(i).value == "") {
                    sErrors = sErrors + "<LI>" + "Unique client code missing ";
                    //populateErrorTable(sErrMsg);
                    break;
                }
            }
        }

        if (document.getElementsByName("txtexchangecode").length != 0) {
            var Segmentcode;
            Segmentcode = document.getElementsByName("txtexchangecode");
            var count = document.getElementsByName("txtexchangecode").length
            for (var i = 0; i < count; i++) {
                if (Segmentcode.item(i).value == "") {
                    sErrors = sErrors + "<LI>" +"Exchange code missing";
                   // populateErrorTable(sErrMsg);
                    break;
                }
            }
        }


        //if (document.getElementsByName("txtCM_ID").length != 0) {
        //    var CMID;
        //    CMID = document.getElementsByName("txtCM_ID");
        //    var count = document.getElementsByName("txtCM_ID").length
        //    for (var i = 0; i < count; i++) {
        //        if (CMID.item(i).value == "") {
        //            sErrors = sErrors + "<LI>" + "CMID missing ";
        //            //populateErrorTable(sErrMsg);
        //            break;
        //        }
        //    }
        //}

        if (document.getElementsByName("txtsegmentcode").length != 0) {
            var CMID;
            CMID = document.getElementsByName("txtsegmentcode");
            var count = document.getElementsByName("txtsegmentcode").length
            for (var i = 0; i < count; i++) {
                if (CMID.item(i).value == "") {
                    sErrors = sErrors + "<LI>" + "segment code  missing ";
                    //populateErrorTable(sErrMsg);
                    break;
                }
            }
        }



        if (document.getElementsByName("txtTMCode").length != 0) {
            var TMCode;
            TMCode = document.getElementsByName("txtTMCode");
            var count = document.getElementsByName("txtTMCode").length
            for (var i = 0; i < count; i++) {
                if (TMCode.item(i).value == "") {
                    sErrors = sErrors + "<LI>" +"TMCode missing ";
                    //populateErrorTable(sErrMsg);
                    break;
                }
            }
        }

        if (sErrors == "") {
            document.all("divErrors").innerHTML = sErrors;
            document.all("divErrors").style.display = "none";
            document.all("divErrors").style.visibility = "hidden";
            document.all("DivToggleErros").style.display = "none";
            document.all("DivToggleErros").style.visibility = "hidden";

            var RetVal = confirm("Are you sure, Do want to save Ucc details");
            //return RetVal;

            //if (document.all("txtBusinessDate").value != "dd/mm/yyyy") {
            //    if (document.all("txtBusinessDate").value != businessdate) {
            //        var RetVal = confirm("Are you sure, you want to punch this instruction (Entered Business date is Different than System Business Date)?");
            //        if (RetVal == true)
            //            return true;
            //        else
            //            return false;
            //    }
            //}

            return RetVal;
        }
        else {

            document.all("divErrors").innerHTML = sErrors;
            document.all("divErrors").style.display = "block";
            document.all("divErrors").style.visibility = "visible";
            document.all("DivToggleErros").style.display = "block";
            document.all("DivToggleErros").style.visibility = "visible";
            return false;
        }
}





        function cmdAddClientUCC_onClick(exchangeid) {

            var oTable;
            var newRow;
            var newCell;
            refNo = document.all("hdnUccRefNo").value;
            refNo = (refNo * 1) + 1;
            document.all("hdnUccRefNo").value = refNo;

            /*SigrefNo = document.all("hdnSigRefNo").value  ;
            SigrefNo = (SigrefNo*1) + 1 ;
            document.all("hdnSigRefNo").value = SigrefNo ;
            */
            oTable = document.all("tblUCC");
            newRow = oTable.insertRow();
            var id = newRow.uniqueID;
            newRow.id = id
            

            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' ' class = 'inputText' id='txtclientid" + refNo + "' onchange='GetPAN(" + refNo+")' name = 'txtclientid' style='WIDTH: 150px; HEIGHT: 20px'  type='text' MaxLength='8' >&nbsp;<BUTTON class='InputButton' id='cmdSearchClients" + refNo + "' style='WIDTH: 20px; HEIGHT: 20px' onclick='cmdSearchSourceClient_Onclick(" + refNo + ");'>...</BUTTON >"

            //newCell = newRow.insertCell();
          /*  newCell.innerHTML = */

            newCell = newRow.insertCell();
            newCell.innerHTML = "<select name='lstholderindicator' style='width: 200px; height: 20px' onchange='GetPAN(" + refNo + ")'  readonly id='lstholderindicator" + refNo + "'><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3' >3rd Holder</option></select>"


            newCell = newRow.insertCell();
            newCell.innerHTML = "<select name='lstcheckpanavail' style='width: 200px; height: 20px' onchange='Setpanvalue(" + refNo + ")'  readonly id='lstcheckpanavail" + refNo + "'><option value='PA' >PAN Available</option><option value='PAN_EXEMPT' >PAN EXEMPT</option><option value='SIKKIMCATG' >SIKKIMCATG</option></select>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtPAN" + refNo + "' onkeypress='eventHandler(\"PAN\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px'  type='text' MaxLength='10' name='txtPAN'>"



            //newCell = newRow.insertCell();
            //newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtexchangecode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'   style='WIDTH: 115px; HEIGHT: 20px'  type='text' MaxLength='2' name='txtexchangecode'>"


            newCell = newRow.insertCell();
            newCell.innerHTML = "<select name='lstexchangecode' style='width: 200px; height: 20px' readonly id='lstexchangecode'><option value='01' >NSE</option><option value='02' >BSE</option><option value='03' >MSE</option></select>"


            //newCell = newRow.insertCell();
            //newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtsegmentcode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'   style='WIDTH: 115px; HEIGHT: 20px'  type='text' MaxLength='2' name='txtsegmentcode'>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<select name='txtsegmentcode' style='width: 200px; height: 20px'   readonly id='txtsegmentcode" + refNo + "'><option value='01' >Capital Market Segment</option><option value='02' >Futures & options Segment</option><option value='03' >Currency Derivatives Segment</option><option value='04' >SLB</option><option value='05' >Commodity Derivatives Segment</option><option value='06' >Debt Segment</option></select>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtTMCode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px' type='text'MaxLength='8'   name='txtTMCode'>"


            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtUCC'  onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px'  MaxLength='11' type='text' name='txtUCC'>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtCM_ID'  onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px'  MaxLength='16' type='text' name='txtCM_ID'>"

            

            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class='inputButton' id='cmdRemoveUCC' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveUCC_onClick(" + id + ")' type='button' value='-' name='cmdRemoveUCC'>";

        }


        function cmdRemoveUCC_onClick(targetRow) {
            oTable = document.all("tblUCC");
            var rowIndex = targetRow.rowIndex;
            oTable.deleteRow(rowIndex);
        }


        function body_onload()
        {
            InitializeMenuArea();
            if (document.getElementById("hdnMode").value == "ADD")
                {
                document.all("btnaddUCC").style.display = "inline";
                //document.all("cmdRemoveUCC").style.display = "inline";
            }
            else
                {
                document.all("btnaddUCC").style.display = "none";
                //document.all("cmdRemoveUCC").style.display = "none";
            }
        }

    </script>

</head>
<body onload="body_onload();">
    <div id="errorDialog" style="Z-INDEX: 102; BORDER-BOTTOM: #ffffcc 1px solid; POSITION: absolute; FILTER: CheckerBoard; BORDER-LEFT: #ffffcc 1px solid; BACKGROUND-COLOR: #ffffcc; VISIBILITY: hidden; BORDER-TOP: #ffffcc 1px solid; TOP: 5px; BORDER-RIGHT: #ffffcc 1px solid; LEFT: 28px"
			runat="server">
			<table id="TblerrorHeader">
				<tr>
					<th>
						<font color="#0000f">Validation summary </font>
					</th>
					<th>
						<a id="DisplayErrDialog" onclick="return cmd_DisplayErrDialog_onclick()" name="DisplayErrDialog">
							<span style="CURSOR: hand"><u>V</u></span> </a>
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
    <div style="z-index: 1; left: 50px; visibility: visible; width: 50.29%; position: absolute; top: 10px; height: 258px">
        <form id="frmKYCClientMapping" method="post" runat="server">
            <table id="pnlClientAcounts" cellspacing="0" cellpadding="0" width="904" align="left" border="0">
                <tr>
                    <td valign="top" align="left">&nbsp;
							<asp:Label ID="lblTitle" runat="server" CssClass="PageTitle" Width="193px" Font-Size="X-Small"
                                Font-Bold="True">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;UCC linking</asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;</td>
                </tr>
                <tr>
                    <td style="height: 11px" valign="top" align="left"></td>
                </tr>
                <tr>
                    <td valign="top">
                        <table cellspacing="1" cellpadding="1" width="880" border="0">
                            <tbody>
                                <tr>
                                    <td valign="top">
                                        <table id="TABLE_1" style="border-right: lightsteelblue 1px solid; border-top: lightsteelblue 1px solid; border-left: lightsteelblue 1px solid; width: 668px; border-bottom: lightsteelblue 1px solid;"
                                            cellspacing="0" cellpadding="0" border="1">
                                            <tr>
                                                <td>
                                                    <table id="pnlClientAccountSearch" cellspacing="0" cellpadding="0" border="0" runat="server"
                                                        designtimedragdrop="270" style="width: 874px; height: 86px">
                                                        <tbody>
                                                            <tr>
                                                                <td colspan="2"><strong>&nbsp;UCC Details</strong></td>
                                                                <td></td>
                                                                <td></td>
                                                            </tr>

                                                            <tr>
                                                                <td colspan="4">
                                                                    <%--<table width="100%">--%>
                                                                        <tr>
                                                                            <td valign="top" colspan="3">
                                                                                <table id="tblUCC" cellspacing="1" cellpadding="1" width="80%" bgcolor="whitesmoke"
                                                                                    border="0" runat="server">
                                                                                    <tr>
                                                                                        <th>Client ID</th>
                                                                                        <th>Holder Indicator</th>
                                                                                        <th>Pan Availability</th>
                                                                                        <th>PAN</th>
                                                                                        <th>Exchange Id</th>
                                                                                        <th>Segment code</th>
                                                                                        <th>TM Code</th>
                                                                                        <th>Unique Client Code</th>
                                                                                        <th>CM ID</th>

                                                                                    </tr>
                                                                                </table>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td valign="top">&nbsp;
                                                                                <input class="inputButton" id="btnaddUCC" onclick="cmdAddClientUCC_onClick('')"
                                                                                    type="button" value="+" name="btnaddUCC" runat="server">&nbsp;<input id="hdnUccRefNo"  style="WIDTH: 80px; HEIGHT: 20px"  type="hidden" name="hdnUccRefNo" runat="server">
                                                                                <input id="hdnUccRefUccId" type="hidden" name="hdnUccRefUccId" runat="server">
                                                                            </td>
                                                                            <td>&nbsp;</td>
                                                                            <td></td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td align="right">
                                                                               <INPUT class="inputButton" id="btnLink" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											                            tabIndex="36" type="submit" onclick="return validateucc();" value="Save" name="btnLink" runat="server" DESIGNTIMEDRAGDROP="1249">

                                                                                <INPUT class="inputButton" id="btnNEW" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											                            tabIndex="36" type="submit"  value="New" name="btnNEW" runat="server" DESIGNTIMEDRAGDROP="1249">

                                                                                 <INPUT class="inputButton" id="btnBack" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											                            tabIndex="36" type="submit"  value="Back" name="btnBack" runat="server" DESIGNTIMEDRAGDROP="1249">

                                                                                <%--<asp:Button ID="btnLink" AccessKey="N" TabIndex="200" runat="server" Width="90px" Height="20px" CssClass="inputButton" Text="New "></asp:Button>--%>
                                                                                <input id="hdnMode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnMode" runat="server">
                                                                                <input id="hdnclientID" style="WIDTH: 10px;height: 19px"   type="hidden" name="hdnclientID" runat="server">
                                                                                <input id="hdnuccid" style="WIDTH: 10px;height: 19px"   type="hidden" name="hdnuccid" runat="server">
                                                                                <input id="hdnCommand" style="WIDTH: 11px;height: 19px"  type="hidden" name="hdnCommand" runat="server">

                                                                                
                                                                            </td>
                                                                            </tr>
                                                        </tbody>
                                                    </table>

                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </td>
                </tr>
            </table>
        </form>
    </div>
    <div  id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 1150px"
			runat="server"><span id="s1" style="BACKGROUND-COLOR: gainsboro; CURSOR: hand" onclick="HideErrors();"
				runat="server">Hide</span>
		</div>
    <div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; WIDTH: 35%; HEIGHT: 0%; COLOR: #ff0000; TOP: 18px; LEFT: 1150px"
			runat="server"></SPAN></div>
</body>
</html>