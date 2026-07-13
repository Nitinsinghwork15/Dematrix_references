<%@ Page language="c#" Codebehind="frmClientBeneficiaryMapping.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmClientBeneficiaryMapping" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Default</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/CDSLBeneficiary.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/validations.js"></SCRIPT>
		<SCRIPT language="Javascript"> 	
		var accntType = "";   
		
		var accntSubType = "";
		var sDateErrors = "";
		var XMLAccountTypes = "";
		var selectedCategoryTextBox; 
		var selectedCategoryHidden ;  
		var bServerError=false;
		var bLoadDefaults ;
        var refNo = 0 ; 

        function setClientIdLength() {
            var DepFlagyes = document.getElementById("OptOtherDepFlagYes");
            var DepFlagno  = document.getElementById("OptOtherDepFlagNo");
            var TargetClientIdtxt = document.getElementById("txtTargetClientId");

            if (!TargetClientIdtxt) return;

            if (DepFlagyes && DepFlagyes.checked) {
                TargetClientIdtxt.maxLength = 8;
                if (TargetClientIdtxt.value.length > TargetClientIdtxt.maxLength) {
                    TargetClientIdtxt.value = TargetClientIdtxt.value.substring(0, TargetClientIdtxt.maxLength);
                }
            } 
            else if (DepFlagno && DepFlagno.checked) {
                TargetClientIdtxt.maxLength = 16;
            }
        }

        function HideShowControls() {
            if (document.all("hdnCommand").value == "MODIFY" || document.all("hdnCommand").value == "VIEW" || document.all("hdnsave").value == "s")
            {
            }
            else
            {
                document.all("hdnsave").value = "";
            }

            var panExemption = document.all("lstPanExemption").value;
            var txtPAN = document.all("txtPAN");
            var lblPANExempted = document.all("lblPANExempted");
            var otherDepYes = document.getElementById("OptOtherDepFlagYes");
            var txtotherDPClntCd = document.getElementById("txtOtherDepClientCode");
            var txtTargetDPId = document.getElementById("txtTargetDPId");
            var txtTargetClientId = document.getElementById("txtTargetClientId");
           // var txtotherDPClntCd = document.getElementById("txtOtherDepClientCode");
            var btnTargetClientHelpList = document.getElementById("cmdSearchTargetClient");
            var btnTargetDPIdHelpList = document.getElementById("cmdSearchTargetDPId");
            if (panExemption === "Y") {
                txtPAN.disabled = true;
                lblPANExempted.style.display = "inline";  // show label
            } else {
                txtPAN.disabled = false;
                lblPANExempted.style.display = "none";    // hide label
            }
            if (otherDepYes.checked) {
                txtTargetDPId.disabled = false;
                if (txtTargetDPId.value == "") {
                    txtTargetDPId.value = "IN";
                }
                txtTargetClientId.disabled = true;
                btnTargetDPIdHelpList.disabled = false;
                btnTargetClientHelpList.disabled = true;
                txtotherDPClntCd.disabled = false;
            } else {
                txtTargetDPId.disabled = true;
                txtTargetDPId.value = "IN";
                txtTargetClientId.disabled = false;
                btnTargetDPIdHelpList.disabled = true;
                btnTargetClientHelpList.disabled = false;
                txtotherDPClntCd.disabled = true;

            }

		}

			function cmdSearchSourceClient_Onclick()
			{
                var retVal;

                retVal = window.showModalDialog("FrameBOClientHelpList.htm");
                if (retVal == null) {
                    return;
                }
                document.all("txtSourceClientId").value = retVal.ClientId;
                
            }


            function cmdSearchTargetClient_Onclick() {

                var HouseDPID = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;

                //if (document.all("txtTargetDPId").value != HouseDPID) {
                //    alert("Client Search is Allowed  only for House Dp ID");
                //    return;
                //}

                var retVal;
                var oArg = new Object();
                oArg.AcctType = "NonCM";

                retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
                if (retVal != null) {
                    document.all("txtTargetClientId").value = retVal.ClientId;
                   
                }

            }
		
            function txtSourceClientId_onBlur(ClientId) {
                var isNumber = ClientId.value;
                if (isNumber.length < 8 && isNumber.length != 0) {
                    alert("Invalid Client Id");
                    return false;
                }
                else
                    return (true);
			}

            function CheckDpId() {
            }
            function cmdSearchTargetDPId_Onclick() {
                var retVal;
                retVal = window.showModalDialog("../NSDL/FrameDPIdHelpList.htm");
                if (retVal != null) {
                    document.all("txtTargetDPId").value = retVal.DPId;
                }
            }

         
	
	function body_onload()
	{
		HideShowControls();
        setClientIdLength(); 
		
		try{InitializeMenuArea();}catch(e){}
		
		addhandlers(document.forms[0].all);
		if(bServerError)
		{		
			var errDlg = document.getElementById('errorDialog');
			errDlg.style.visibility = "visible"; 			
		}  		
	}	

 function loadDefaultValues2()
  {
	var objXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
	if(!objXMLDOM.loadXML(XMLDefaultValues.xml))
	{		
		var Err = "Default value XML incorrect" ;
		alert(Err);		
	}
	else
	{
		var nodes = objXMLDOM.getElementsByTagName("CONTROL");						
		for(var i=0 ; i < nodes.length ; i++)
		{				
			var oElement;								
			var cntrlName = nodes.item(i).childNodes.item(0).text					
			oElement = document.all(nodes.item(i).childNodes.item(0).text);
			if (oElement != null)
			{					
				switch (nodes.item(i).childNodes.item(2).text)
				{
				case  "TEXT"	 :
				oElement.value = nodes.item(i).childNodes.item(1).text
				break; 
				case  "SELECT"   :
				oElement.selectedIndex = nodes.item(i).childNodes.item(1).text
				break; 
				case  "CHECKBOX" :
				if (nodes.item(i).childNodes.item(1).text == "TRUE")
					{						
						oElement.checked = true ;						
					}
				else 
					{					
						oElement.checked = false ;
					}
				break; 				
				}
			}
		}				
    } 
 }
	
function CheckFor_Changes(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];    
				
				if (e.type == "text" || 
					e.type == "checkbox")
				{
					var retval=isChanged(e);
					if(retval==true)
					{
					 return true;
					}
				}
					
					
					
				if(
					e.name == "lstAddressPref" ||
					e.name == "lstBnkAccntType" ||
					e.name == "lstCBankAccntType" ||
					e.name == "lstStatementFrequency" ||
					e.name == "optNominee" ||
					e.name == "lstRelation" ||
					e.name == "optGuardian" ||
					e.name == "optNone" )
				{
					var retval1=isChanged(e);
					if(retval1==true)
					{
					 return true;
					}
				}
			}   
			   
			return false;
		}
		
		function cmdSave_onClick() 
		{
			
			var retval=true;
			document.all("cmdSave").style.display="None";
			var isValid ;
            var isDateValid;
            isValid = validateEntryForm();
            if (isValid)
			{		
				
				return true ;
			}
			else 
			{
				document.getElementById("errorDialog").style.visibility = "visible" ;	   
				cmd_DisplayErrDialog_onclick();	
				var errDlg = parent.frames("main").Tblerror ;	
				if (errDlg.style.display == "none")
					errDlg.style.display = "inline";			
					
				document.all("cmdSave").style.display="inline";
				return false ;		
			}
           
	    }

    function ValidateEntry() {
                clearErrorTable();
                var sInstType = document.getElementById("lstInstType").value;
                var sOptOtherDepFlagYes = document.getElementById("OptOtherDepFlagYes");
                var sOptOtherDepFlagNo = document.getElementById("OptOtherDepFlagNo");
                var sOtherDepClientCode = document.getElementById("txtOtherDepClientCode").value;
                var sSourceClientId = document.getElementById("txtSourceClientId").value;
                var sTargetDPId = document.getElementById("txtTargetDPId").value;
                var sTargetClientId = document.getElementById("txtTargetClientId").value;
                var sPanExemption = document.getElementById("lstPanExemption").value;
                var sPAN = document.getElementById("txtPAN").value;
				alert(sTargetClientId);
                alert(sPanExemption);
                var sErrors = false;
                if (sInstType == -1) {
                    populateErrorTable("Select Instruction Type");
                    sErrors = true;

                }
                
                if (sOptOtherDepFlagYes.checked == false && sOptOtherDepFlagNo.checked == false) {

                    populateErrorTable("Please select Other depository falg.");
                    sErrors = true;
                }

				if (sOptOtherDepFlagNo.checked) {

                    if (sSourceClientId.trim() == "") {

                        populateErrorTable("Please select source client Id");
                        sErrors = true;
                    }
                    if (sTargetDPId == "") {

                        populateErrorTable("Please select Target DP Id.");
                        sErrors = true;
                    }
                }
                
				if (sOptOtherDepFlagYes.checked) {
					if (sTargetClientId == "") {

						populateErrorTable("Please select Target Client Id.");
						sErrors = true;
					}
				}

                if (sPanExemption == -1) {
                    populateErrorTable("Select PAN Exemption Flag.");
                    sErrors = true;
                }

				if (sPanExemption.value == "Y") {
                    if (sPAN == "") {
                        populateErrorTable("Fill Intermediary Category.");
                        sErrors = true;
                    }
				}

                if (sErrors) {
                    document.getElementById("errorDialog").style.visibility = "visible";
                    cmd_DisplayErrDialog_onclick();
                    window.scrollTo(0, 0);
                    return false;
                }
            }
	
	function cmdAddNew_onClick()
	{
		var bConfirm;
		var sMessage;
		sMessage = "Do you want to clear the form for new entry.\n Changes will be lost?";
		bConfirm = confirm(sMessage);
		return bConfirm;		
	}
	function validateDates()
	{
	
		sDateErrors="";
		if (document.all("txtExpiryDate").value != "dd/mm/yyyy")
		{
		
			if(isDate(document.all("txtExpiryDate").value,"dd/MM/yyyy"))
			{
				var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				var ExpiryDate = document.all("txtExpiryDate").value;

				if(isDate(ExpiryDate,"dd/MM/yyyy"))
				{
					var retValCompare = compareDates(ExpiryDate,BusinessDate);
					if(retValCompare)
					{ 
						sDateErrors = "Expiry Date must be greater than Business Date.";
						populateErrorTable(sDateErrors);
					}
				}	
			}
			else{
						sDateErrors = "Invalid Expiry Date.";
						populateErrorTable(sDateErrors);
			}
			
		}
		
		
		if (sDateErrors.trim().length > 0)
		{
				return false;
		}
		else
		{
				return true;
		}
	}
	//-------------------------------------------------
	function isNewValidation(strValidationMsg)
		{		
			oTable = document.all("Tblerror");
			var nrows = oTable.rows.length ;
			var i = 0 ;			
			var strTmpMsg ;
			for (i=0 ;i<nrows ;i++)
			{
			  strTmpMsg =  oTable.rows(i).cells(0).innerHTML.trim();
			  ///alert(strTmpMsg.toUpperCase() +":::::"+strValidationMsg.toUpperCase());
			  if(strTmpMsg.toUpperCase().trim() == strValidationMsg.toUpperCase().trim())
				{
			
					return false; 			 
				}
			}
			return true;				
		}
            
	//-----------------------------------	
	function populateErrorTable(sErrMsg) 	
	{	
		var newErrorRow ;
		var newErrorCell ;	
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
		return ;	
	}
	//---------------------
	function clearErrorTable()
	{
		var oTable;
		oTable = document.all("Tblerror");	
		for (curr_row = oTable.rows.length-1 ; curr_row >= 0  ; curr_row--)
		{	 
		oTable.deleteRow(curr_row);  	 
		}	
	}		
	function  cmdRemoveSignatory_onClick(targetRow)
	{		
		oTable = document.all("tblSignatories")	;		

		var rowIndex = 	targetRow.rowIndex ;
		oTable.deleteRow(rowIndex);		
			
		if((oTable.rows.length) == rowIndex )
		document.all("hdnRefNo").value = (document.all("hdnRefNo").value *1 )- 1 ;
		ShowTotalSignatoryCount();
	}
	

	
	//----------- Toggle, display for error message table	
	var oPopup = window.createPopup();

	function cmd_DisplayErrDialog_onclick()
	{
	
		var errDlg = parent.frames("main").Tblerror ;	
		if (errDlg.style.display == "none")
			errDlg.style.display = "inline";
		else		
			errDlg.style.display = "none";
	//	showPopupErrorDialog();		
	}
	function showPopupErrorDialog()
	{
		var errDlg = parent.frames("main").Tblerror ;	
	//	alert(errDlg.parentElement.innerHTML);
		var oPopupBody = oPopup.document.body;
		//oPopupBody.style.backgroundColor = "lightyellow";
		oPopupBody.style.border = "solid black 1px";  
		oPopupBody.style.font = "normal 14pt tahoma";  
		oPopupBody.style.overflow = "scroll";
		oPopupBody.style.filter = "progid:DXImageTransform.Microsoft.Gradient(GradientType=0, StartColorStr=gold, EndColorStr=#FFFFFF)"
		oPopupBody.innerHTML = "<TABLE style=\"font:normal 14pt tahoma\">"+errDlg.innerHTML +	"</TABLE>";
		oPopup.show(100, 100, 400, 200, document.body);
    }
	
	var tempName	 ;
	var tempAddress1;
	var tempAddress2;
	var tempAddress3;
	var tempAddress4;
	var tempZip ;
	var tempRelation;
	var tempIsMinor ;
	var tempDob  ;
	
	
	
	
	
	function lstPDPM_onChange()
	{
	if (document.all("lstPDPM").value== 'C')	
	// Cash 	
	{		
		
		document.all("txtPDChequeAmount").value = "" ;		
		document.all("txtPDChequeNumber").value = "" ;
		document.all("txtPDBankName").value = "" ;
		document.all("txtPDChequeAmount").readOnly = true ;		
		document.all("txtPDChequeNumber").readOnly = true ;
		document.all("txtPDBankName").readOnly = true ;	  		
		document.all("txtPDCash").readOnly = false ;
		document.all("txtPDCash").disabled = false;
	}
	
	if (document.all("lstPDPM").value == 'Q')	
	{
		
		// Cheque 	

		document.all("txtPDCash").value = ""; 		
		document.all("txtPDChequeAmount").readOnly = false ;	

		document.all("txtPDChequeNumber").readOnly = false ;

		document.all("txtPDBankName").readOnly = false ;	  		
		document.all("txtPDCash").readOnly = true;
	}
	
	if (document.all("lstPDPM").value == 'B')		
	{
	// Both
		
		document.all("txtPDChequeAmount").readOnly = false ;		
		document.all("txtPDChequeNumber").readOnly = false  ;
		document.all("txtPDBankName").readOnly = false ;	  						
		document.all("txtPDCash").readOnly = false ; 
	}
	}
	
	function setFocusOnControl(name)
	{		
		if(name != "undefined")
		{
			if((name.style.visibility!="hidden") && (name.style.display !="none") && (!name.disabled))						
			name.focus();	         
		}		
	}	   
	

	
	function cmdValidateSrchClient()
	{
		if(document.all("txtSrchClientID").value=="")
		{
			alert("please Enter Valid Client ID");
			return false;
		}
		
		if(document.all("txtSrchClientID").value.length<8)
		{
			alert("please Enter Valid 8 Digit Client ID");
			return false;
		}
	
		return true;
	}
	
            function onlyNumbers(e) {
                var key = e.keyCode || e.which;

                // Allow: Backspace, Tab, Delete, Arrow keys
                if (key == 8 || key == 9 || key == 46 || key == 37 || key == 39) {
                    return true;
                }

                // Allow numbers (top row + numpad)
                if ((key >= 48 && key <= 57) || (key >= 96 && key <= 105)) {
                    return true;
                }

                return false;
            }

            function setCaretPosition(ctrl, pos) {

    // IE Support
    if (ctrl.createTextRange) {

        var range = ctrl.createTextRange();
        range.collapse(true);
        range.moveStart('character', pos);
        range.moveEnd('character', 0);
        range.select();
    }

    // Modern Browser
    else if (ctrl.setSelectionRange) {

        ctrl.focus();
        ctrl.setSelectionRange(pos, pos);
    }
}

function allowOnlyDPID(e) {

    var txt = document.getElementById("txtTargetDPId");

    var key = e.keyCode || e.which;

    // Allow Backspace
    if (key == 8) {

        // Prevent deleting IN
        if (txt.value.length <= 2) {
            return false;
        }

        return true;
    }

    // Allow Tab
    if (key == 9) {
        return true;
    }

    // Allow digits only
    if (key >= 48 && key <= 57) {

        // Total length = IN + 6 digits
        if (txt.value.length >= 8) {
            return false;
        }

        return true;
    }

    return false;
}

function setCursorPosition() {

    var txt = document.getElementById("txtTargetDPId");

    // Reset invalid prefix
    if (txt.value == "" || txt.value.substring(0,2) != "IN") {
        txt.value = "IN";
    }

    setTimeout(function () {

        setCaretPosition(txt, txt.value.length);

    }, 1);
}

//function validateDPID() {
//    alert(1);
//    var yes = document.getElementById("OptOtherDepFlagYes");
//    var txt = document.getElementById("txtTargetDPId");

//    // Mandatory only when YES selected
//    if (yes.checked) {

//        if (txt.value == "IN" || txt.value == "") {

//            populateErrorTable("Other Depository DP ID is mandatory.");
//            return false;
//        }

//        var regex = /^IN[0-9]{6}$/;

//        if (!regex.test(txt.value)) {

//            populateErrorTable("Invalid Target DP ID. Example : IN300159");
//            return false;
//        }
//    }

//    return true;
//}

        </SCRIPT>
	</HEAD>
	<body class="body" leftMargin="0" topMargin="0" onload="body_onload()">
		&nbsp; <INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
			value="../NSDL/Help/1033/help_AccountEntry.htm" name="hdnHelpFileName">
		<DIV style="Z-INDEX: 1; LEFT: 30px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<TABLE width="100%" align="center" border="0">
				<TR>
					<TD align="center"><asp:label id="lblTitle" runat="server" CssClass="PageTitle" Width="413px" Font-Size="X-Small"
							Font-Bold="True">CDSL Add Beneficiary Details</asp:label></TD>
				</TR>
				<TR>
					<td>
						<form id="frmPOASigAcctOpening" method="post" runat="server">
							<INPUT id="hdnStatusCode" style="WIDTH: 1px; HEIGHT: 1px" type="hidden" size="16" value="-1"
								name="hdnStatusCode" runat="server">
							<TABLE id="tabContent" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="95%" border="0">
								<TR>
									<TD style="WIDTH: 152px" width="152"></TD>
									<TD width="40%"></TD>
									<TD width="20%"></TD>
									<TD width="20%"></TD>
								</TR>
							
								<TR id="trBenfInstType">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Instruction Type</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><SELECT id="lstInstType" style="WIDTH: 95px" tabIndex="10" onchange="HideShowControls();" name="lstType"
											runat="server">
											<OPTION value="1" selected>Activation</OPTION>
											<OPTION value="2">Deactivation</OPTION>
										</SELECT>&nbsp;<FONT color="red">*</FONT></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Other Depository Flag</TD>
									<TD style="HEIGHT: 22px" align="left"><INPUT id="OptOtherDepFlagYes" onclick="HideShowControls()" tabIndex="1" type="radio" CHECKED value="OptOtherDepFlagYes"
											name="RadioGroup" onchange="setClientIdLength()" runat="server">&nbsp;Yes&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="OptOtherDepFlagNo" onclick="HideShowControls()" tabIndex="2" type="radio" value="OptOtherDepFlagNo"
											name="RadioGroup" onchange="setClientIdLength()" runat="server">&nbsp;No
                                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<FONT color="red">*</FONT>
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">Source Client Id</TD>
									<TD style="HEIGHT: 22px" align="left"><INPUT class="InputText" id="txtSourceClientId"
										onchange="cmdSearchSourceClient_Onclick();"
										style="WIDTH: 137px; HEIGHT: 20px" tabIndex="0" maxLength="16" name="txtSourceClientId" runat="server"
										Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchSourceClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSourceClient_Onclick();"
										tabIndex="0" runat="server" value="Save">...</BUTTON>&nbsp;<FONT color="red">*</FONT></TD>
								</TR>
								
								<TR>
									<TD>Target Client Id</TD>
									<TD><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientId" class="InputText" 
										maxLength="16" width="137" height="20" name="txtTargetClientId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchTargetClient" class="InputButton"
										onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON>
                                        &nbsp;
									</TD>
								</TR>
                                <TR>
									<TD>Other Depository DP Id</TD>
									<TD>
                                        <%--<INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetDPId" class="InputText" 
										value="IN" maxLength="8" width="137" height="20" name="txtTargetDPId" runat="server">--%>
                                         <INPUT 
    style="WIDTH: 137px; HEIGHT: 20px"
    id="txtTargetDPId"
    class="InputText"
    value="IN"
    maxLength="8"
    width="137"
    height="20"
    name="txtTargetDPId"
    runat="server"
    onkeypress="return allowOnlyDPID(event);"
    onfocus="setCursorPosition();"
/>
                                        
                                        &nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchTargetDPId" class="InputButton"
										onclick="cmdSearchTargetDPId_Onclick();" runat="server" value="Save">...</BUTTON></TD>
								</TR>
                                <TR id="trName">
									<TD style="WIDTH: 152px; HEIGHT: 21px" align="left" width="152">Other Depository Client ID</TD>
									<TD style="HEIGHT: 21px" align="left"><INPUT class="inputText" id="txtOtherDepClientCode" style="WIDTH: 325px; HEIGHT: 17px" tabIndex="4"
											type="text" maxLength="8" size="66" name="txtOtherDepClientCode" runat="server" height="20px" onkeydown="return onlyNumbers(event)">&nbsp;</TD>
									<TD style="WIDTH: 166px; HEIGHT: 21px" width="166"></TD>
								</TR>
								<TR>
                                    <TD></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">PAN Exemption</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3">
                                        <SELECT id="lstPanExemption" style="WIDTH: 95px" tabIndex="6" name="lstPanExemption" runat="server" onchange="HideShowControls();">
											<OPTION value="Y" selected>
                                                Yes
											</OPTION>
											<OPTION value="N">
                                                No
											</OPTION>
										</SELECT>&nbsp;<FONT color="red">*</FONT></TD>
								</TR>
								
								<TR id="trPAN">
									<TD style="WIDTH: 152px; HEIGHT: 22px" align="left" width="152">First Holder PAN of Target Client</TD>
									<TD style="HEIGHT: 22px" align="left" colSpan="3"><INPUT class="inputText" id="txtPAN" style="HEIGHT: 17px" tabIndex="25" type="text" maxLength="13"
											size="25" name="txtPAN" runat="server" height="20px" >&nbsp;
                                         <span id="lblPANExempted" style="color:red; display:none; font-weight:lighter;"> PAN not allowed when exempted </span>
                                   </TD>
								</TR>
								<TR>
									<TD style="WIDTH: 152px; HEIGHT: 21px" align="right" width="152"></TD>
									<TD style="HEIGHT: 21px"><INPUT id="hdnSessionUser" type="hidden" size="1" name="Hidden1" runat="server"><INPUT id="hdnSelectedItem" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" size="1" name="hdnSelectedItem"
											runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
											runat="server"><INPUT id="hdnCommand" type="hidden" size="5" name="hdnCommand" runat="server"><INPUT id="hdnSigCSV" type="hidden" size="1" name="hdnSigCSV" runat="server">
                                        <INPUT id="hdnnature" type="hidden" size="1" name="hdnnature" runat="server">
                                        <INPUT id="hdnsave" type="hidden" size="1" name="hdnsave" runat="server">
									</TD>
									<TD style="WIDTH: 166px; HEIGHT: 21px" align="left" width="166"></TD>
									<TD style="HEIGHT: 21px" align="left"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 152px; HEIGHT: 12px" align="right" width="152"></TD>
									<TD style="HEIGHT: 12px"></TD>
									<TD style="WIDTH: 166px; HEIGHT: 12px" align="left" width="166">&nbsp;</TD>
									<TD style="HEIGHT: 12px" align="left"></TD>
								</TR>
							</TABLE>
							
							<TABLE class="clsTabSelected" id="Table1" style="DISPLAY: block" cellSpacing="0" cellPadding="0"
								width="97%" bgColor="#66ffcc" border="0">
								<TR>
									<TD align="left" colSpan="4"><asp:label id="lblStatus" runat="server" Width="112px" Font-Size="XX-Small" Font-Bold="True"
											ForeColor="Black" EnableViewState="False"></asp:label><asp:label id="lblMsgForm" runat="server" Width="160px" Font-Size="XX-Small" Font-Bold="True"
											ForeColor="Black" EnableViewState="False"></asp:label><asp:label id="lblClient" runat="server" Width="104px" Font-Size="XX-Small" Font-Bold="True"
											ForeColor="Black" EnableViewState="False"></asp:label><INPUT id="chkRegisterOnly" tabIndex="32" type="checkbox" name="chkRegisterOnly" runat="server">
										<asp:label id="lblRegisterOnly" runat="server" Width="88px" Font-Size="XX-Small" Font-Bold="True"
											ForeColor="Black" EnableViewState="False"> Register Only</asp:label><asp:button id="cmdUserAccount" accessKey="B" tabIndex="33" runat="server" CssClass="inputButton"
											Width="40px" Text=" Back" Height="20px"></asp:button><asp:button id="cmdRelase" accessKey="B" tabIndex="34" runat="server" CssClass="inputButton"
											Width="56px" Text="Release" Height="20px"></asp:button>&nbsp;<INPUT class="inputText" id="txtSrchClientID" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="6"
											type="text" maxLength="8" size="5" name="txtSrchClientID" runat="server">&nbsp;<INPUT class="InputButton" id="cmdGo" style="WIDTH: 20px; HEIGHT: 20px" onclick="return cmdValidateSrchClient();"
											tabIndex="35" type="submit" value="Go" name="cmdGo" runat="server"><INPUT class="inputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return cmdSave_onClick()" tabIndex="36" type="submit" value="Save" name="cmdSave" runat="server" DESIGNTIMEDRAGDROP="1249">&nbsp;<asp:button id="cmdAddNew" accessKey="N" tabIndex="37" runat="server" CssClass="inputButton"
											Width="80px" Text="New " Height="20px"></asp:button><INPUT class="inputbutton" id="cmdClr" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
											onclick="clearDefaultValues(document.all);" tabIndex="38" type="button" value="Clear" name="cmdClr" runat="server">&nbsp;
										<INPUT class="inputbutton" id="cmdSaveDefaultValues" style="WIDTH: 80px; HEIGHT: 20px"
											accessKey="s" onclick="getDefaultValues(document.all);" tabIndex="39" type="button"
											value="Set" name="cmdSaveDefaultValues" runat="server">&nbsp; <INPUT id="hdnPreviousTimeStamp" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
											name="hdnPreviousTimeStamp" runat="server"> <INPUT id="hdnDefaultValuesXml" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
											name="hdnDefaultValues" runat="server"><INPUT id="hdnBenfStatusCode" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1" name="hdnBenfStatusCode"
											runat="server">&nbsp; <INPUT id="hdnBankAcctNoChkMsg" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
											name="hdnBankAcctNoChkMsg" runat="server"> <INPUT id="hdnClientMode" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1" name="hdnClientMode"
											runat="server">
									</TD>
								</TR>
								<TR>
									<TD><INPUT id="chkWarnings" tabIndex="40" type="checkbox" name="chkWarnings" runat="server">
										<asp:label id="lblWarnigs" runat="server" Width="160px" Font-Size="XX-Small" Font-Bold="True"
											ForeColor="Black" EnableViewState="False">Suppress/Ignore Warnings</asp:label><INPUT id="hdnReleaseString" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1" name="hdnReleaseString"
											runat="server"> <INPUT id="hdnDPMVersion" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1" name="hdnDPMVersion"
											runat="server">
									</TD>
								</TR>
							</TABLE>
							<SCRIPT language="javascript"></SCRIPT>
					</td>
				</TR>
			</TABLE>
		</DIV>
		</TD></TR></TABLE></FORM>
		<DIV id="errorDialog" style="BORDER-RIGHT: #ffffcc 1px solid; BORDER-TOP: #ffffcc 1px solid; Z-INDEX: 100; FILTER: CheckerBoard; LEFT: 28px; VISIBILITY: hidden; BORDER-LEFT: #ffffcc 1px solid; WIDTH: 300px; BORDER-BOTTOM: #ffffcc 1px solid; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server">
			<TABLE id="TblerrorHeader">
				<TR>
					<TH>
						<FONT color="#0000f">Validation summary&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp;&nbsp;&nbsp;</FONT></TH>
					<TH>
						<A id="DisplayErrDialog" accessKey="V" onclick="return cmd_DisplayErrDialog_onclick()"
							href="#" name="DisplayErrDialog">V </A>
					</TH>
				</TR>
				<TR>
					<TH>
						<TABLE id="Tblerror" style="DISPLAY: none" runat="server">
						</TABLE>
					</TH>
				</TR>
			</TABLE>
		</DIV>
		<DIV id="categoryDialog" onmouseleave="categoryDialog_onmouseleave();" style="Z-INDEX: 100; LEFT: 200px; VISIBILITY: hidden; POSITION: absolute; TOP: 10px; BACKGROUND-COLOR: gainsboro">
			<TABLE id="tblCategory">
				<TR>
					<TH>
						<FONT color="#00000">Select Category </FONT>
					</TH>
				</TR>
			</TABLE>
		</DIV>
	</body>
</HTML>
