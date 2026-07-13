<%@ Page language="c#" Codebehind="ClientAccountModification.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.ClientAccountModification" EnableSessionState="true"  %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>ClientAccountModification</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var SigrefNo = "" ;
		 var refNo = 0 ; 
		var gModificationTypeCode = 0;
		var OnloadFlag = true;
		function getAccountId()
		{
			//alert('Account No : '+document.all("hdnSelectedItem").value);
			var AcctId = document.all("hdnAcctId").value;
			if(AcctId=='' || AcctId=='0')
				return '';
			else
				return AcctId+'~NDML';	
            }
            function ValidateCoparecenerName(mNameCtrl) {
                ErrorHandlerPageName = "NSDL/Scripts/IndividualAccnt.js";
                ErrorHandlerFunctionName = "ValidateName";

                var sName = mNameCtrl.value;
                var str = 1;
                sName = sName.replace(" ", "0");
                try {
                    str = 1 * sName;
                    //alert(str);
                    if ((str != 0) && isPositiveInteger(str) == true) {

                        alert("Invalid only Digits not allowed");
                        mNameCtrl.focus();
                        return false;
                    }
                    else {
                        return true;
                    }
                }
                catch (e) {
                    alert("Exception in ValidateName()");
                    return false;
                }

            }
		
		function getSignatureClientId()
		{
			if(window.parent.frames("Header").document.all("lblBranch").innerText != '000000')
				return "";

			var SigClientId = document.all("txtClientId").value;
			
			
			if(SigClientId.length == 8)
				return SigClientId;
			else if(SigClientId.length >= 16)
				return SigClientId.substring(8,16);
			else
				return "";
			
			
		}
		
		function bodyOnLoad()
		{
			InitializeMenuArea();
			if(typeof addhandlers == 'function')
				addhandlers();
			var eleClientId = document.getElementById("txtClientId");
			document.getElementById("cmdSearchClients").disabled = eleClientId.readOnly;
			if(eleClientId.value != "")
				txtClientId_onBlur();           
			
            var NOMINEEPHASE3 = getKeyValueSetting('UDIFFDPM_SUPPORT_NOMINEEPHASE3', 'NSDL');
			eleClientId.focus();
			eleClientId.onkeypress = new Function ("eventHandler('NUMBER','');");
            var eleAadharKarta = document.getElementById("txtAadharKarta");
            eleAadharKarta.onkeypress = new Function("eventHandler('NUMBER','');");
            var elePANKarta = document.getElementById("txtPANKarta");
            elePANKarta.onkeypress = new Function("eventHandler('PAN','');");
			// Manage check box state
			var eleTabContent = document.getElementsByTagName("input");
			for(var i=0;i< eleTabContent.length;i++)
			{
				var ele = eleTabContent[i];
				if(ele.outerHTML.indexOf("type=checkbox")!=-1)
					if(ele.id.indexOf("DUMMY_")!=-1)
						fnCheckBoxSelection(ele.id.replace("DUMMY_",""),ele.checked,OnloadFlag)
			}
			
			if(document.getElementById('divErrors').innerText == "")
				document.getElementById('DivToggleErros').style["display"] = "none";
			else
				document.getElementById('DivToggleErros').style["display"] = "block";
				
			if(document.all("hdnModificationForCSV").value=="") 
			{
				document.all("btnNext").style["display"] = "none";	
				document.all("btnPrev").style["display"] = "none";	
			}
			else
			{
				document.all("btnNext").style["display"] = "inline";	
				document.all("btnPrev").style["display"] = "inline";	
			}
			
			ManageButtons();
			
			if(document.all("hdnModificationForCSV").value.split(',').length > 1)
			{
				document.getElementById("btnNext").disabled = false;
			}
			
			fnSetModificationTypeSelection();
			
			// Minor nominee event
			if(document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR") != null)
			    document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").onclick = new Function("ManageMinorNomineeDetails();");

		    //27-07-2017
			if (document.all("DUMMY_N.SECOND_NOMINEE_IS_MINOR") != null)
			    document.all("DUMMY_N.SECOND_NOMINEE_IS_MINOR").onclick = new Function("ManageSecMinorNomineeDetails();");

			if (document.all("DUMMY_N.THIRD_NOMINEE_IS_MINOR") != null)
                document.all("DUMMY_N.THIRD_NOMINEE_IS_MINOR").onclick = new Function("ManageThirdMinorNomineeDetails();");
            if (NOMINEEPHASE3 == 'Y') {
//  Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility
            if (document.all("DUMMY_C.FOURTH_NOMINEE_IS_MINOR") != null)
                document.all("DUMMY_C.FOURTH_NOMINEE_IS_MINOR").onclick = new Function("ManageFourthMinorNomineeDetails();");

            if (document.all("DUMMY_C.FIFTH_NOMINEE_IS_MINOR") != null)
                document.all("DUMMY_C.FIFTH_NOMINEE_IS_MINOR").onclick = new Function("ManageFifthMinorNomineeDetails();");

            if (document.all("DUMMY_C.SIXTH_NOMINEE_IS_MINOR") != null)
                document.all("DUMMY_C.SIXTH_NOMINEE_IS_MINOR").onclick = new Function("ManageSixthMinorNomineeDetails();");

            if (document.all("DUMMY_C.SEVENTH_NOMINEE_IS_MINOR") != null)
                document.all("DUMMY_C.SEVENTH_NOMINEE_IS_MINOR").onclick = new Function("ManageSeventhMinorNomineeDetails();");

            if (document.all("DUMMY_C.EIGHTH_NOMINEE_IS_MINOR") != null)
                document.all("DUMMY_C.EIGHTH_NOMINEE_IS_MINOR").onclick = new Function("ManageEighthMinorNomineeDetails();");

            if (document.all("DUMMY_C.NINTH_NOMINEE_IS_MINOR") != null)
                document.all("DUMMY_C.NINTH_NOMINEE_IS_MINOR").onclick = new Function("ManageNinthMinorNomineeDetails();");

            if (document.all("DUMMY_C.TENTH_NOMINEE_IS_MINOR") != null)
                document.all("DUMMY_C.TENTH_NOMINEE_IS_MINOR").onclick = new Function("ManageTenthMinorNomineeDetails();");
            //End
			//  Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility end
            }
			//dob blur Event Hadler Added for Gaudian and Nominee Details Handling
			if(document.all("B.DOB") != null)
			{
				document.all("B.DOB").onblur = new Function ("HolderDOB_Blur();");
			}
			
			//Nagative Nominee
			var el = document.getElementById("DUMMY_O.NEGATIVE_NOMINATION_FLAG");
			if(el != null)
			{
				if (el.addEventListener) {
					el.addEventListener("click", fnNagativeNominationChange, false);
				} 
				else {
					el.attachEvent('onclick', fnNagativeNominationChange);
				}
			}
				
			//Minor Holder Nominee Indicator
			var el = document.getElementById("DUMMY_O.MINOR_HOLDER_NOMINEE_INDICATOR");
			if(el != null)
			{				
				if (el.addEventListener) {
					el.addEventListener("click", function(){
						chkMinorHldrNominee_onclick('');
					}, false);
				} 
				else {
					el.attachEvent('onclick', function(){
						chkMinorHldrNominee_onclick('');
					});
				}
			}
				
			if(document.all("chkModificationFor16384").checked)
				document.all("frmClientSignature").src="ViewSignature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+document.all("hdnAcctId").value;// +"&ClientId=" + ClientId;			

			document.all("chkSelectAll").checked = false;
			OnloadFlag = false;
           // populatelstAccntType("B.BENEFICIARY_TYPE_CODE");
           // lstAccntType_onchange();
            
            if (document.all("hdntype1").value != "" && document.all("hdntype1").value != document.all("hdntype_new").value) {
                if (document.getElementById("B.BENEFICIARY_TYPE_CODE"))
                document.getElementById("B.BENEFICIARY_TYPE_CODE").value = document.all("hdntype1").value;
                lstAccntType_onchange();
            }
            else
            {
                if (document.all("hdntype_new").value != ""){
                document.getElementById("B.BENEFICIARY_TYPE_CODE")
                document.getElementById("B.BENEFICIARY_TYPE_CODE").value  = document.all("hdntype_new").value;
                lstAccntType_onchange();
            }
            }

            if (document.all("hdnsubtype2").value != "" && document.all("hdnsubtype2").value != document.all("hdnsubtype_new").value)
            {
                if (document.all("B.BENEFICIARY_SUBTYPE_CODE"))
                document.all("B.BENEFICIARY_SUBTYPE_CODE").value = document.all("hdnsubtype2").value;
            }
            else {
                if (document.all("hdnsubtype_new").value != "") {
                   if(document.all("B.BENEFICIARY_SUBTYPE_CODE"))
                document.all("B.BENEFICIARY_SUBTYPE_CODE").value  = document.all("hdnsubtype_new").value;
		}
		}
            ShowINTIMATIONDATE();
		}
       
		function HolderDOB_Blur()
		{
			
			if(document.all("O.NOMINEE_GUARDIAN_INDICATOR_2")!=null && document.getElementById("B.DOB").value!="dd/mm/yyyy")
			{
				var today = new Date().getDate()+"/"+new Date().getMonth()+"/"+new Date().getFullYear();
				if(getDateDiff(document.getElementById("B.DOB").value,today)<=6570)
				{
					document.all("O.NOMINEE_GUARDIAN_INDICATOR_2").disabled=false;
				}
			}
		}
		/*function getDateDiff(fromdt,todt){
			var from = convertToDate(fromdt);  
			var to = convertToDate(todt);  
			  
			fromMonth = from.getMonth();
			fromYear = from.getFullYear();
			fromDay = from.getDate();
			  
			toMonth = to.getMonth();
			toYear = to.getFullYear();
			toDay = to.getDate();
			  
			var DayDiff = 0;
			  
			DayDiff = ((toYear - fromYear) * 365 ) + ((toMonth - fromMonth) * 30 ) + toDay - fromDay;
			  
			return DayDiff;
		   
		}*/
		function chkMinorHldrNominee_onclick(Mode)
		{
			var isNomineeFlag=document.getElementById("DUMMY_O.MINOR_HOLDER_NOMINEE_INDICATOR").checked
			if(Mode!='Onload' && !isNomineeFlag)
			{
				var bConfirm=false;
				bConfirm=confirm("This Will remove Minor Holder Nominee Details,Are you sure?");
				if(!bconfirm)
				{
					document.getElementById("DUMMY_O.MINOR_HOLDER_NOMINEE_INDICATOR").checked=true;
					document.getElementById("O.MINOR_HOLDER_NOMINEE_INDICATOR").value='Y';
					return;
				}
			}
			if(!isNomineeFlag && (Mode=='Onload' || bConfirm) )	
			{
				document.getElementById("O.MINOR_HOLDER_NOMINEE_INDICATOR").value = "N";
				document.getElementById("O.MINOR_HOLDER_NOMINEE_NAME").value = "";
				document.getElementById("O.MINOR_HOLDER_NOMINEE_ADDR1").value = "";
				document.getElementById("O.MINOR_HOLDER_NOMINEE_ADDR2").value = "";
				document.getElementById("O.MINOR_HOLDER_NOMINEE_ADDR3").value = "";
				document.getElementById("O.MINOR_HOLDER_NOMINEE_ADDR4").value = "";
				document.getElementById("O.MINOR_HOLDER_NOMINEE_PIN").value = "";	
			}
			document.getElementById("O.MINOR_HOLDER_NOMINEE_NAME").readOnly = !isNomineeFlag;
			document.getElementById("O.MINOR_HOLDER_NOMINEE_ADDR1").readOnly= !isNomineeFlag;
			document.getElementById("O.MINOR_HOLDER_NOMINEE_ADDR2").readOnly = !isNomineeFlag;
			document.getElementById("O.MINOR_HOLDER_NOMINEE_ADDR3").readOnly = !isNomineeFlag;
			document.getElementById("O.MINOR_HOLDER_NOMINEE_ADDR4").readOnly =!isNomineeFlag;
			document.getElementById("O.MINOR_HOLDER_NOMINEE_PIN").readOnly = !isNomineeFlag;
		}
		function ManageMinorNomineeDetails()
		{
		
			var IsMinorIndicatorChecked ;
			try{
				IsMinorIndicatorChecked = document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").checked;
				
				if(IsMinorIndicatorChecked)
					document.all("O.NOMINEE_MINOR_INDICATOR").value = "Y";
				else 
					document.all("O.NOMINEE_MINOR_INDICATOR").value = "N";
					
				//alert(IsMinorIndicatorChecked);
				try{
				document.all("chkModificationFor512").checked = IsMinorIndicatorChecked;
				document.all("chkModificationFor512").disabled = !IsMinorIndicatorChecked;
				}catch(e1){}
				
				if(!IsMinorIndicatorChecked)
					document.all("O.MINOR_NOMINEE_DOB").value = "dd/mm/yyyy";
				
			
				document.all("O.MINOR_NOMINEE_DOB").readOnly = !IsMinorIndicatorChecked;
				
				/*
		
				document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").value = "";
				document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR1").value = "";
				document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR2").value = "";
				document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR3").value = "";
				document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR4").value = "";
				document.all("O.MINOR_NOMINEE_GUARDIAN_PIN").value = "";
				*/
				document.all("O.MINOR_NOMINEE_DOB").readOnly=!IsMinorIndicatorChecked;
				//document.all("O.NOMINEE_MINOR_INDICATOR").disabled=!IsMinorIndicatorChecked;
				document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").disabled=!IsMinorIndicatorChecked;
				document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR1").disabled=!IsMinorIndicatorChecked;
				document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR2").disabled=!IsMinorIndicatorChecked;
				document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR3").disabled=!IsMinorIndicatorChecked;
				document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR4").disabled=!IsMinorIndicatorChecked;
				document.all("N.MINOR_NOMINEE_GUARDIAN_PIN").disabled=!IsMinorIndicatorChecked;
			    //Added By Chandni

				document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE").disabled = !IsMinorIndicatorChecked;
				document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PHONE").disabled = !IsMinorIndicatorChecked;
				document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_FAX").disabled = !IsMinorIndicatorChecked;
				document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL").disabled = !IsMinorIndicatorChecked;
				document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR").disabled = !IsMinorIndicatorChecked;
                document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PAN").disabled = !IsMinorIndicatorChecked;
                debugger;
                if (document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID") != null) 
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID").disabled = !IsMinorIndicatorChecked;

                //End

				document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").readOnly = !IsMinorIndicatorChecked;
				document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR1").readOnly = !IsMinorIndicatorChecked;
				document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR2").readOnly = !IsMinorIndicatorChecked;
				document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR3").readOnly = !IsMinorIndicatorChecked;
				document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR4").readOnly = !IsMinorIndicatorChecked;
				document.all("N.MINOR_NOMINEE_GUARDIAN_PIN").readOnly = !IsMinorIndicatorChecked;

				document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE").readOnly = !IsMinorIndicatorChecked;
				document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PHONE").readOnly = !IsMinorIndicatorChecked;
				document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_FAX").readOnly = !IsMinorIndicatorChecked;
				document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL").readOnly = !IsMinorIndicatorChecked;
				document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR").readOnly = !IsMinorIndicatorChecked;
                document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PAN").readOnly = !IsMinorIndicatorChecked;
                if (document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID") != null) 
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID").readOnly = !IsMinorIndicatorChecked;
//Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility

                document.all("DUMMY_N.FIRST_NOMINEE_INCAP_FLAG").disabled = IsMinorIndicatorChecked;
                document.all("DUMMY_N.FIRST_NOMINEE_INCAP_FLAG").readOnly = IsMinorIndicatorChecked;
			//Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility end
				if(IsMinorIndicatorChecked==false)
				{
					document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").value = "";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR1").value = "";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR2").value = "";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR3").value = "";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR4").value = "";
					document.all("N.MINOR_NOMINEE_GUARDIAN_PIN").value = "";

					document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE").value = "";
					document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PHONE").value = "";
					document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_FAX").value = "";
					document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL").value = "";
					document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID").value = "";
				}
				 
			}
			catch(e){}
		}
		function ManageSecMinorNomineeDetails()
		{
		    var IsSecMinorIndicatorChecked;
		    try{
		        IsSecMinorIndicatorChecked = document.all("DUMMY_N.SECOND_NOMINEE_IS_MINOR").checked;
		      //  IsThirdMinorIndicatorChecked = document.all("N.THIRD_NOMINEE_IS_MINOR").checked;

		        //27-07-2017
		        if (IsSecMinorIndicatorChecked)
		            document.all("N.SECOND_NOMINEE_IS_MINOR").value = "Y";
		        else
		            document.all("N.THIRD_NOMINEE_IS_MINOR").value = "N";

		    //    if (!IsSecMinorIndicatorChecked) 
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_NAME").disabled = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1").disabled = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2").disabled = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3").disabled = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4").disabled = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PIN").disabled = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE").disabled = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PHONE").disabled = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_FAX").disabled = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL").disabled = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR").disabled = !IsSecMinorIndicatorChecked;
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PAN").disabled = !IsSecMinorIndicatorChecked;
                    if (document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID").disabled = !IsSecMinorIndicatorChecked;

		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_NAME").readOnly = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1").readOnly = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2").readOnly = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3").readOnly = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4").readOnly = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PIN").readOnly = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE").readOnly = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PHONE").readOnly = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_FAX").readOnly = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL").readOnly = !IsSecMinorIndicatorChecked;
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR").readOnly = !IsSecMinorIndicatorChecked;
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PAN").readOnly = !IsSecMinorIndicatorChecked;
                    if (document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID").readOnly = !IsSecMinorIndicatorChecked;
//Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility
                    document.all("DUMMY_N.SECOND_NOMINEE_INCAP_FLAG").disabled = IsSecMinorIndicatorChecked;
                    document.all("DUMMY_N.SECOND_NOMINEE_INCAP_FLAG").readOnly = IsSecMinorIndicatorChecked;
					//Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility end
		        if (IsSecMinorIndicatorChecked == false) {
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_NAME").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PIN").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PHONE").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_FAX").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID").value = "";
		        }
		    }
		    catch (e) { }
		    //End
		}
		function ManageThirdMinorNomineeDetails()
		{
		    var IsThirdMinorIndicatorChecked;
		    try {
		        IsThirdMinorIndicatorChecked = document.all("DUMMY_N.THIRD_NOMINEE_IS_MINOR").checked;
		        //27-07-2017
		        if (IsThirdMinorIndicatorChecked)
		            document.all("N.THIRD_NOMINEE_IS_MINOR").value = "Y";
		        else
		            document.all("N.THIRD_NOMINEE_IS_MINOR").value = "N";

		       // if (!IsThirdMinorIndicatorChecked) 
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_NAME").disabled = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1").disabled = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2").disabled = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3").disabled = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4").disabled = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PIN").disabled = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE").disabled = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PHONE").disabled = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_FAX").disabled = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL").disabled = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR").disabled = !IsThirdMinorIndicatorChecked;
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PAN").disabled = !IsThirdMinorIndicatorChecked;
                    if (document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID").disabled = !IsThirdMinorIndicatorChecked;

		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_NAME").readOnly = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1").readOnly = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2").readOnly = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3").readOnly = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4").readOnly = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PIN").readOnly = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE").readOnly = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PHONE").readOnly = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_FAX").readOnly = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL").readOnly = !IsThirdMinorIndicatorChecked;
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR").readOnly = !IsThirdMinorIndicatorChecked;
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PAN").readOnly = !IsThirdMinorIndicatorChecked;
                    if (document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID").readOnly = !IsThirdMinorIndicatorChecked;

                    document.all("DUMMY_N.THIRD_NOMINEE_INCAP_FLAG").disabled = IsThirdMinorIndicatorChecked;
                    document.all("DUMMY_N.THIRD_NOMINEE_INCAP_FLAG").readOnly = IsThirdMinorIndicatorChecked;
		        if (IsThirdMinorIndicatorChecked == false) {
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_NAME").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PIN").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PHONE").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_FAX").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID").value = "";
		        }
		    }
		    catch (e) { }
		    //End
            }

        function ManageFourthMinorNomineeDetails() {
            var IsFourthMinorIndicatorChecked;
            try {
                IsFourthMinorIndicatorChecked = document.all("DUMMY_C.FOURTH_NOMINEE_IS_MINOR").checked;
                //27-07-2017
                if (IsFourthMinorIndicatorChecked)
                    document.all("C.FOURTH_NOMINEE_IS_MINOR").value = "Y";
                else
                    document.all("C.FOURTH_NOMINEE_IS_MINOR").value = "N";

                // if (!IsFourthMinorIndicatorChecked) 
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_NAME").disabled = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR1").disabled = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR2").disabled = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR3").disabled = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR4").disabled = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PIN").disabled = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_MOBILE").disabled = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PHONE").disabled = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_FAX").disabled = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_EMAIL").disabled = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_AADHAR").disabled = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PAN").disabled = !IsFourthMinorIndicatorChecked;
                if (document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID").disabled = !IsFourthMinorIndicatorChecked;

                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_NAME").readOnly = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR1").readOnly = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR2").readOnly = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR3").readOnly = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR4").readOnly = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PIN").readOnly = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_MOBILE").readOnly = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PHONE").readOnly = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_FAX").readOnly = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_EMAIL").readOnly = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_AADHAR").readOnly = !IsFourthMinorIndicatorChecked;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PAN").readOnly = !IsFourthMinorIndicatorChecked;
                if (document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID").readOnly = !IsFourthMinorIndicatorChecked;

                document.all("DUMMY_C.FOURTH_NOMINEE_INCAPACITATION_FLAG").disabled = IsFourthMinorIndicatorChecked;
                document.all("DUMMY_C.FOURTH_NOMINEE_INCAPACITATION_FLAG").readOnly = IsFourthMinorIndicatorChecked;

                if (IsFourthMinorIndicatorChecked == false) {
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PIN").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PHONE").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_FAX").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID").value = "";
                }
            }
            catch (e) { }
            //End
        }

        function ManageFifthMinorNomineeDetails() {
            var IsFifthMinorIndicatorChecked;
            try {
                IsFifthMinorIndicatorChecked = document.all("DUMMY_C.FIFTH_NOMINEE_IS_MINOR").checked;
                //27-07-2017
                if (IsFifthMinorIndicatorChecked)
                    document.all("C.FIFTH_NOMINEE_IS_MINOR").value = "Y";
                else
                    document.all("C.FIFTH_NOMINEE_IS_MINOR").value = "N";

                // if (!IsFifthMinorIndicatorChecked) 
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_NAME").disabled = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR1").disabled = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR2").disabled = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR3").disabled = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR4").disabled = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PIN").disabled = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_MOBILE").disabled = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PHONE").disabled = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_FAX").disabled = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_EMAIL").disabled = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_AADHAR").disabled = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PAN").disabled = !IsFifthMinorIndicatorChecked;
                if (document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID").disabled = !IsFifthMinorIndicatorChecked;

                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_NAME").readOnly = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR1").readOnly = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR2").readOnly = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR3").readOnly = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR4").readOnly = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PIN").readOnly = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_MOBILE").readOnly = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PHONE").readOnly = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_FAX").readOnly = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_EMAIL").readOnly = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_AADHAR").readOnly = !IsFifthMinorIndicatorChecked;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PAN").readOnly = !IsFifthMinorIndicatorChecked;
                if (document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID").readOnly = !IsFifthMinorIndicatorChecked;

                document.all("DUMMY_C.FIFTH_NOMINEE_INCAPACITATION_FLAG").disabled = IsFifthMinorIndicatorChecked;
                document.all("DUMMY_C.FIFTH_NOMINEE_INCAPACITATION_FLAG").readOnly = IsFifthMinorIndicatorChecked;

                if (IsFifthMinorIndicatorChecked == false) {
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PIN").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PHONE").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_FAX").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID").value = "";
                }
            }
            catch (e) { }
            //End
        }

        function ManageSixthMinorNomineeDetails() {
            var IsSixthMinorIndicatorChecked;
            try {
                IsSixthMinorIndicatorChecked = document.all("DUMMY_C.SIXTH_NOMINEE_IS_MINOR").checked;
                //27-07-2017
                if (IsSixthMinorIndicatorChecked)
                    document.all("C.SIXTH_NOMINEE_IS_MINOR").value = "Y";
                else
                    document.all("C.SIXTH_NOMINEE_IS_MINOR").value = "N";

                // if (!IsSixthMinorIndicatorChecked) 
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_NAME").disabled = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR1").disabled = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR2").disabled = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR3").disabled = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR4").disabled = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PIN").disabled = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_MOBILE").disabled = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PHONE").disabled = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_FAX").disabled = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_EMAIL").disabled = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_AADHAR").disabled = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PAN").disabled = !IsSixthMinorIndicatorChecked;
                if (document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID").disabled = !IsSixthMinorIndicatorChecked;

                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_NAME").readOnly = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR1").readOnly = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR2").readOnly = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR3").readOnly = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR4").readOnly = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PIN").readOnly = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_MOBILE").readOnly = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PHONE").readOnly = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_FAX").readOnly = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_EMAIL").readOnly = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_AADHAR").readOnly = !IsSixthMinorIndicatorChecked;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PAN").readOnly = !IsSixthMinorIndicatorChecked;
                if (document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID").readOnly = !IsSixthMinorIndicatorChecked;

                document.all("DUMMY_C.SIXTH_NOMINEE_INCAPACITATION_FLAG").disabled = IsSixthMinorIndicatorChecked;
                document.all("DUMMY_C.SIXTH_NOMINEE_INCAPACITATION_FLAG").readOnly = IsSixthMinorIndicatorChecked;
                if (IsSixthMinorIndicatorChecked == false) {
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PIN").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PHONE").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_FAX").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID").value = "";
                }
            }
            catch (e) { }
            //End
            }

        function ManageSeventhMinorNomineeDetails() {
            var IsSeventhMinorIndicatorChecked;
            try {
                IsSeventhMinorIndicatorChecked = document.all("DUMMY_C.SEVENTH_NOMINEE_IS_MINOR").checked;
                //27-07-2017
                if (IsSeventhMinorIndicatorChecked)
                    document.all("C.SEVENTH_NOMINEE_IS_MINOR").value = "Y";
                else
                    document.all("C.SEVENTH_NOMINEE_IS_MINOR").value = "N";

                // if (!IsSeventhMinorIndicatorChecked) 
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_NAME").disabled = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR1").disabled = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR2").disabled = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR3").disabled = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR4").disabled = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PIN").disabled = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_MOBILE").disabled = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PHONE").disabled = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_FAX").disabled = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_EMAIL").disabled = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_AADHAR").disabled = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PAN").disabled = !IsSeventhMinorIndicatorChecked;
                if (document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID").disabled = !IsSeventhMinorIndicatorChecked;

                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_NAME").readOnly = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR1").readOnly = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR2").readOnly = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR3").readOnly = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR4").readOnly = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PIN").readOnly = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_MOBILE").readOnly = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PHONE").readOnly = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_FAX").readOnly = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_EMAIL").readOnly = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_AADHAR").readOnly = !IsSeventhMinorIndicatorChecked;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PAN").readOnly = !IsSeventhMinorIndicatorChecked;
                if (document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID").readOnly = !IsSeventhMinorIndicatorChecked;

                document.all("DUMMY_C.SEVENTH_NOMINEE_INCAPACITATION_FLAG").disabled = IsSeventhMinorIndicatorChecked;
                document.all("DUMMY_C.SEVENTH_NOMINEE_INCAPACITATION_FLAG").readOnly = IsSeventhMinorIndicatorChecked;
                if (IsSeventhMinorIndicatorChecked == false) {
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PIN").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PHONE").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_FAX").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID").value = "";
                }
            }
            catch (e) { }
            //End
            }

        function ManageEighthMinorNomineeDetails() {
            var IsEighthMinorIndicatorChecked;
            try {
                IsEighthMinorIndicatorChecked = document.all("DUMMY_C.EIGHTH_NOMINEE_IS_MINOR").checked;
                //27-07-2017
                if (IsEighthMinorIndicatorChecked)
                    document.all("C.EIGHTH_NOMINEE_IS_MINOR").value = "Y";
                else
                    document.all("C.EIGHTH_NOMINEE_IS_MINOR").value = "N";

                // if (!IsEighthMinorIndicatorChecked) 
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_NAME").disabled = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR1").disabled = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR2").disabled = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR3").disabled = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR4").disabled = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PIN").disabled = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_MOBILE").disabled = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PHONE").disabled = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_FAX").disabled = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_EMAIL").disabled = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_AADHAR").disabled = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PAN").disabled = !IsEighthMinorIndicatorChecked;
                if (document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID").disabled = !IsEighthMinorIndicatorChecked;

                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_NAME").readOnly = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR1").readOnly = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR2").readOnly = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR3").readOnly = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR4").readOnly = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PIN").readOnly = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_MOBILE").readOnly = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PHONE").readOnly = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_FAX").readOnly = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_EMAIL").readOnly = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_AADHAR").readOnly = !IsEighthMinorIndicatorChecked;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PAN").readOnly = !IsEighthMinorIndicatorChecked;
                if (document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID").readOnly = !IsEighthMinorIndicatorChecked;

                document.all("DUMMY_C.EIGHTH_NOMINEE_INCAPACITATION_FLAG").disabled = IsEighthMinorIndicatorChecked;
                document.all("DUMMY_C.EIGHTH_NOMINEE_INCAPACITATION_FLAG").readOnly = IsEighthMinorIndicatorChecked;
                if (IsEighthMinorIndicatorChecked == false) {
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PIN").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PHONE").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_FAX").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID").value = "";
                }
            }
            catch (e) { }
            //End
            }

        function ManageNinthMinorNomineeDetails() {
            var IsNinthMinorIndicatorChecked;
            try {
                IsNinthMinorIndicatorChecked = document.all("DUMMY_C.NINTH_NOMINEE_IS_MINOR").checked;
                //27-07-2017
                if (IsNinthMinorIndicatorChecked)
                    document.all("C.NINTH_NOMINEE_IS_MINOR").value = "Y";
                else
                    document.all("C.NINTH_NOMINEE_IS_MINOR").value = "N";

                // if (!IsNinthMinorIndicatorChecked) 
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_NAME").disabled = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR1").disabled = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR2").disabled = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR3").disabled = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR4").disabled = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PIN").disabled = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_MOBILE").disabled = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PHONE").disabled = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_FAX").disabled = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_EMAIL").disabled = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_AADHAR").disabled = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PAN").disabled = !IsNinthMinorIndicatorChecked;
                if (document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID").disabled = !IsNinthMinorIndicatorChecked;

                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_NAME").readOnly = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR1").readOnly = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR2").readOnly = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR3").readOnly = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR4").readOnly = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PIN").readOnly = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_MOBILE").readOnly = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PHONE").readOnly = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_FAX").readOnly = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_EMAIL").readOnly = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_AADHAR").readOnly = !IsNinthMinorIndicatorChecked;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PAN").readOnly = !IsNinthMinorIndicatorChecked;
                if (document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID").readOnly = !IsNinthMinorIndicatorChecked;

                document.all("DUMMY_C.NINTH_NOMINEE_INCAPACITATION_FLAG").disabled = IsNinthMinorIndicatorChecked;
                document.all("DUMMY_C.NINTH_NOMINEE_INCAPACITATION_FLAG").readOnly = IsNinthMinorIndicatorChecked;
                if (IsNinthMinorIndicatorChecked == false) {
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PIN").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PHONE").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_FAX").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID").value = "";
                }
            }
            catch (e) { }
            //End
            }

        function ManageTenthMinorNomineeDetails() {
            var IsTenthMinorIndicatorChecked;
            try {
                IsTenthMinorIndicatorChecked = document.all("DUMMY_C.TENTH_NOMINEE_IS_MINOR").checked;
                //27-07-2017
                if (IsTenthMinorIndicatorChecked)
                    document.all("C.TENTH_NOMINEE_IS_MINOR").value = "Y";
                else
                    document.all("C.TENTH_NOMINEE_IS_MINOR").value = "N";

                // if (!IsTenthMinorIndicatorChecked) 
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_NAME").disabled = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR1").disabled = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR2").disabled = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR3").disabled = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR4").disabled = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PIN").disabled = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_MOBILE").disabled = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PHONE").disabled = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_FAX").disabled = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_EMAIL").disabled = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_AADHAR").disabled = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PAN").disabled = !IsTenthMinorIndicatorChecked;
                if (document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID").disabled = !IsTenthMinorIndicatorChecked;

                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_NAME").readOnly = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR1").readOnly = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR2").readOnly = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR3").readOnly = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR4").readOnly = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PIN").readOnly = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_MOBILE").readOnly = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PHONE").readOnly = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_FAX").readOnly = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_EMAIL").readOnly = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_AADHAR").readOnly = !IsTenthMinorIndicatorChecked;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PAN").readOnly = !IsTenthMinorIndicatorChecked;
                if (document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID").readOnly = !IsTenthMinorIndicatorChecked;

                document.all("DUMMY_C.TENTH_NOMINEE_INCAPACITATION_FLAG").disabled = IsTenthMinorIndicatorChecked;
                document.all("DUMMY_C.TENTH_NOMINEE_INCAPACITATION_FLAG").readOnly = IsTenthMinorIndicatorChecked;
                if (IsTenthMinorIndicatorChecked == false) {
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PIN").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PHONE").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_FAX").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID").value = "";
                }
            }
            catch (e) { }
            //End
        }

		function ManageButtons()
		{
			document.getElementById("btnNew").style["display"] = "none";
			document.getElementById("btnSave").style["display"] = "none";
			document.getElementById("btnAuthorize").style["display"] = "none";
			document.getElementById("btnReject").style["display"] = "none";
			document.getElementById("cmdSetRejectionReason").style["display"] = "none";
			document.getElementById("btnCancel").style["display"] = "none";
			document.getElementById("btnEnableCriteria").disabled = true;
			document.getElementById("btnShowDetails").disabled = true;
			document.getElementById("btnPrev").disabled = true;
			document.getElementById("btnNext").disabled = true;
            document.getElementById("btnGetToken").style["display"] = "none";
            document.getElementById("btnGetAadhar").style["display"] = "none";

			switch(document.getElementById("hdnMode").value)
			{
				case "NEW":
					document.getElementById("btnShowDetails").disabled = false;
					break;
				
				case "MODIFY":
					document.getElementById("btnNew").style["display"] = "inline";
					document.getElementById("btnSave").style["display"] = "inline";
                    document.getElementById("btnEnableCriteria").disabled = false;
                    var sAADHAR_FIELD_VALIDATE = getKeyValueSetting('AADHAR_FIELD_VALIDATE', 'NSDL');

                    if (sAADHAR_FIELD_VALIDATE.toString().toUpperCase().trim() == 'Y') {
                        document.getElementById("btnGetToken").style["display"] = "inline";
                        document.getElementById("btnGetAadhar").style["display"] = "inline";
                    } else {
                        document.getElementById("btnGetToken").style["display"] = "none";
                        document.getElementById("btnGetAadhar").style["display"] = "none";
                    }
					break;
				
				case "RELEASE":
					document.getElementById("btnAuthorize").style["display"] = "inline";
					break;
				
				case "REJECT":
					document.getElementById("btnReject").style["display"] = "inline";
					document.getElementById("cmdSetRejectionReason").style["display"] = "inline";
					break;
				
				case "CANCEL":
					document.getElementById("btnCancel").style["display"] = "inline";
					document.getElementById("cmdSetRejectionReason").style["display"] = "inline";
                    document.getElementById("btnSave").style["display"] = "inline";

                    var sAADHAR_FIELD_VALIDATE = getKeyValueSetting('AADHAR_FIELD_VALIDATE', 'NSDL');
                    if (sAADHAR_FIELD_VALIDATE.toString().toUpperCase().trim() == 'Y') {
                        document.getelementbyid("btngettoken").style["display"] = "inline";
                        document.getElementById("btnGetAadhar").style["display"] = "inline";
                    } else {
                        document.getElementById("btnGetToken").style["display"] = "none";
                        document.getElementById("btnGetAadhar").style["display"] = "none";
                    }
					break;
				
				case "VIEW":
					if(document.getElementById("hdnStatus").value=="1008" || document.getElementById("hdnStatus").value=="1003")
					{
						if(document.getElementById("hdnFormAction").value=="RELEASE" )
						{
							document.getElementById("btnAuthorize").style["display"]="inline";
							document.getElementById("btnReject").style["display"] = "inline";
							document.getElementById("cmdSetRejectionReason").style["display"] = "inline";
						}
						else if( document.getElementById("hdnFormAction").value=="REJECT")
						{
							document.getElementById("btnReject").style["display"] = "inline";
							document.getElementById("cmdSetRejectionReason").style["display"] = "inline";
						}
					}
					break;
			}
		}
		function fnSetModificationTypeSelection()
		{
			var sModificationForCSV = document.all("hdnModificationForCSV").value;  
			if (sModificationForCSV != "")
			{
				var FirstModificationTab = "";
				var arrModificationFor = sModificationForCSV.split(',');
				for(var i = 0 ; i < arrModificationFor.length;i++)
				{
					var sModificationFor = arrModificationFor[i];
					document.getElementById("chkModificationFor" + sModificationFor).checked = "true";
					
					// Check first tab
					if(i == 0)
					{
						FirstModificationTab = sModificationFor;
					}
				}
				if(FirstModificationTab != "")
					fnShowTab(FirstModificationTab);
			}
			if(document.getElementById("hdnMode").value=="VIEW")
			{
				var chkBoxList = document.getElementsByName("chkModificationFor");
				for (var i=0;i<chkBoxList.length; i++) 
				{
					chkBoxList[i].disabled= true;
				}
			}
			if (document.all("hdnCurrenttab").value!="")
			{
				fnShowTab(document.all("hdnCurrenttab").value);
			}
		}
		function cmdSearchSourceClient_Onclick()
		{
			var retVal = window.showModalDialog("FrameBOClientHelpList.htm");
			if(retVal != null)
			{
				document.all("txtClientId").value = retVal.ClientId.trim();
				document.all("tdHolder1").innerText = retVal.FirstHolderName.trim();
				document.all("tdHolder2").innerText = retVal.SecondHolderName.trim();
				document.all("tdHolder3").innerText = retVal.ThirdHolderName.trim();
				document.all("tdCategory").innerText = "";
				document.all("tdTypeSubtype").innerText = "";
				document.all("tdACOpenDate").innerText = "";
				document.all("tdStatus").innerText = "";
				txtClientId_onBlur();
			}
		}
		function cmdSetRejectionReason_onclick()
		{	
			var rejectionReasonCode ; 		
			var retVal ; 				
			rejReasonCode  = document.all("hdnRejectionCode").value ;
			var oArg = new Object();		  
			oArg.rejReasonCode  = rejReasonCode ;		
			var retVal = window.showModalDialog("../nsdl/Frame_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
			
			if(retVal == null)
			{		
				
				return;
			}
			else 
			{
				document.all("hdnRejectionCode").value = retVal;						
				return 
			}
		}
		
		function btnCancel_click()	
		{
				if(document.all("hdnRejectionCode").value == "0")
				{
					alert ("Please select rejection reason ");		 
					return false ;
				}	
		}
		function btnReject_click()
		{
				if(document.all("hdnRejectionCode").value == "0")
				{
					alert ("Please select rejection reason ");		 
					return false ;
				}	
		}
		
	function cmdAddPOADetails_onClick(PoaId,category)
	{	
		var SecHldrFlag = false;
		var TrdHldrFlag = false;	

		var sSecName = tdHolder2.innerText.trim();
        var sTrdName = tdHolder3.innerText.trim();

        //NSDL POA
        var NSDLbusinessDate = window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		
		if(sSecName != "")
		{
			 SecHldrFlag = true;
		}
		if(sTrdName != "")
		{
			 TrdHldrFlag = true;
		}
		
		//alert("inside cmdAddSignatory_onClick");
		var oTable;
		var newRow;
		var newCell;
		var refNo = 0;//document.all("hdnRefNo").value  ;
							
		refNo = document.all("hdnRefNoPOA").value  ;
		refNo = (refNo*1) + 1 ;
		document.all("hdnRefNoPOA").value = refNo ;
		
		//alert(document.all("hdnRefNoPOA").value)	

		oTable = document.all("tblPOADetails");				
		newRow = oTable.insertRow();
		var id = newRow.uniqueID ;
		newRow.id = id		
		newCell =  newRow.insertCell();		
	
		if(SecHldrFlag == true && TrdHldrFlag== true )
		{
			newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>"		
		}
		if(SecHldrFlag == true && TrdHldrFlag== false )
		{
			newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option></select>"		
		}
		
		if(SecHldrFlag == false && TrdHldrFlag== false )
		{
			newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option></select>"		
		}
		newCell =  newRow.insertCell();	
								
            newCell.innerHTML = "<select name='lstPoaType' id='lstPoaType' > <option value='0' selected>--Select--</option><option value='H' >Individual POA</option><option value='C' >Corporate POA</option><option value='D' >DDPI</option></select>"		
		newCell =  newRow.insertCell();			
		newCell.innerHTML = "<INPUT MaxLength='8' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText' id='txtPoaId"+ refNo+"' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '"+ PoaId +"'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick("+ refNo+");' class = 'InputButton' id='cmdPOAHelpList"+ refNo+"' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>"		
		newCell =  newRow.insertCell();	

		newCell.innerHTML = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' onblur='CheckDate(this)'  class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>"		
		newCell =  newRow.insertCell();	
		newCell.innerHTML = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' onblur='CheckDate(this)'  class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >"		
		newCell =  newRow.insertCell();	
		newCell.innerHTML = "<INPUT  MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtRemarks' name = 'txtRemarks' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' >"		
        newCell = newRow.insertCell();
        //POA Circular NSDL
        newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtPOARegisterDt' name = 'txtPOARegisterDt' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>"
        newCell = newRow.insertCell();
        newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtPOADeRegisterDt' name = 'txtPOADeRegisterDt' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >"
        newCell = newRow.insertCell();
		
		newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemovePOADetails' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemovePOADetails_onClick("+id+")' type='button' value='-' name='cmdRemovePOADetails'>" 	;	

        /*//NSDL POA
        if(document.all("txtPOARegisterDt").value == "dd/mm/yyyy")
		{
		    document.all("txtPOARegisterDt").value =  NSDLbusinessDate;
        }

        if(document.all("txtEffectiveFrom").value == "dd/mm/yyyy")
		{
		    document.all("txtEffectiveFrom").value =  NSDLbusinessDate;
		}*/
	}
	function  cmdRemovePOADetails_onClick(targetRow)
	{		
		oTable = document.all("tblPOADetails")	;	
				
		var rowIndex = 	targetRow.rowIndex ;
		oTable.deleteRow(rowIndex);		
		
		/*	
		if((oTable.rows.length) == rowIndex )
			document.all("hdnRefNo").value = rowIndex - 1 ;
			*/
		//		
		//document.all("hdnRefPOAId").value = parseInt(document.all("hdnRefPOAId").value) - 1;		
	}	
	
            function cmdRemoveCoparcener_onClick(targetRow) {
                oTable = document.all("tblCoparcener");

                var rowIndex = targetRow.rowIndex;
                oTable.deleteRow(rowIndex);

                /*	
                if((oTable.rows.length) == rowIndex )
                    document.all("hdnRefNo").value = rowIndex - 1 ;
                    */
                //		
                //document.all("hdnRefPOAId").value = parseInt(document.all("hdnRefPOAId").value) - 1;		
            }
            function cmdAddCoparcener_onClick(CoparcenerName, RelwithKarta) {
                //alert("inside cmdAddCoparcener_onClick");
                var oTable;
                var newRow;
                var newCell;
                refNo = document.all("hdnCorpRefNo").value;
                refNo = (refNo * 1) + 1;
                document.all("hdnCorpRefNo").value = refNo;

                /*SigrefNo = document.all("hdnSigRefNo").value  ;
                SigrefNo = (SigrefNo*1) + 1 ;
                document.all("hdnSigRefNo").value = SigrefNo ;
                */
                oTable = document.all("tblCoparcener");
                newRow = oTable.insertRow();
                var id = newRow.uniqueID;
                newRow.id = id
                newCell = newRow.insertCell();

                newCell.innerHTML = "<input  MaxLength='45'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' onblur='ValidateCoparecenerName(this)' class = 'inputText' id='txtCoparcenerName" + refNo + "' name = 'txtCoparcenerName' style='WIDTH: 250px; HEIGHT: 20px' type='text' size='19' value = '" + CoparcenerName + "'>"
                newCell = newRow.insertCell();
                //newCell.innerHTML = "<input class = 'inputText'  id='txtGender' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' onclick='txtGender_onclick()' type='text' size='19' name='txtGender' value = '" + Gender + "' >"
                //    + "<input  type = hidden id='txtGenderValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtGenderValue' value ='" + GenderVal(GenderVal) + "' >";

                newCell.innerHTML = "<select name='lstGender' id='lstGender" + refNo + "'><option value='1' >Male</option><option value='2' >Female</option><option value='3' >TransGender</option></select>"
                newCell = newRow.insertCell();

                newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()'  onblur='CheckInputDate(this)'  class = 'inputText' id='txtDOB" + refNo + "' name = 'txtDOB' style='WIDTH: 100px; HEIGHT: 20px' type='text' size='15' value = 'dd/mm/yyyy'>"
                newCell = newRow.insertCell();

                newCell.innerHTML = "<input  MaxLength='45'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' onblur='ValidateCoparecenerName(this)'  class = 'inputText' id='txtRelationWithKarta" + refNo + "' name = 'txtRelationWithKarta' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='25' value = '" + RelwithKarta + "'>"
                newCell = newRow.insertCell();

                newCell.innerHTML = "<select name='lsCoparorMember' id='lsCoparorMember" + refNo + "' style='WIDTH: 100px; HEIGHT: 20px'><option value='1' >Coparcener</option><option value='2' >Member</option></select>"
                newCell = newRow.insertCell();

                newCell.innerHTML = "<select name='lsAppointAsKarta' id='lsAppointAsKarta" + refNo + "' onchange='AppointAsKarta(this," + refNo + ")' style='WIDTH: 100px; HEIGHT: 20px'><option value='0' >No</option><option value='1' >Yes</option></select>"
                newCell = newRow.insertCell();

                //newCell.innerHTML = "<input id='rdlAppointAsKarta" + refNo + "' defaultValue=0 tabindex= '18'  type= 'radio' name='rdlAppointAsKarta" + refNo + "' value=1 >"
                //newCell = newRow.insertCell();

                newCell.innerHTML = "<input class='inputButton' id='cmdRemoveCoparcener' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveCoparcener_onClick(" + id + ")' type='button' value='-' name='cmdRemoveCoparcener'>";


            }
	function cmdAddSignatory_onClick(signame,category)
	{
		//alert("inside cmdAddSignatory_onClick");
		var oTable;
		var newRow;
		var newCell;
		refNo = document.all("hdnRefNo").value  ;
		refNo = (refNo*1) + 1 ;
		document.all("hdnRefNo").value = refNo ;
		
		/*SigrefNo = document.all("hdnSigRefNo").value  ;
		SigrefNo = (SigrefNo*1) + 1 ;
		document.all("hdnSigRefNo").value = SigrefNo ;
		*/
		oTable = document.all("tblSignatories");				
		newRow = oTable.insertRow();
		var id = newRow.uniqueID ;
		
		newRow.id = id		
		
		newCell =  newRow.insertCell();							
		newCell.innerHTML = "<INPUT  MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' ReadOnly='True' class = 'inputText'  id='txtReference"+ refNo+"' name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = ''>";
		newCell.innerHTML = newCell.innerHTML + "&nbsp; <INPUT class='inputButton' id='cmdSignatoryHelpList"+ refNo+"' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick("+ refNo+")' type='button' value='S' name='cmdSignatoryHelpList'>";						
		
							
		newCell =  newRow.insertCell();	
		newCell.innerHTML = "<INPUT  MaxLength='255'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSignatoryName"+ refNo+"' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '"+ signame +"'>"		
		newCell =  newRow.insertCell();	
		newCell.innerHTML = "<INPUT class = 'inputText'  id='txtCategoryText' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '"+ category +"' >"
		+ "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtCategoryValue' value ='"+ CategoryVal(category) +"' >"	;				
		newCell =  newRow.insertCell();	
		newCell.innerHTML = "<INPUT  MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtSigReference' name= 'txtSigReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + SigrefNo + "'>"
		newCell =  newRow.insertCell();		
		newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick("+id+")' type='button' value='-' name='cmdRemoveSignatory'>" 	;	
		
		
	}
	function cmdSignatoryHelpList_onClick(sRefNo)
    {
		
		var oArg = null;
		var retVal = window.showModalDialog("../NSDL/FrameSignatoryHelpList.htm",oArg);	
		if (retVal != null)
		{	
		
		try
			{
				document.all("txtReference").value =retVal.SignatoryId;
				document.all("txtSignatoryName").value =retVal.SignatoryName;
				
				document.all("txtReference"+sRefNo).value =retVal.SignatoryId;
				document.all("txtSignatoryName"+sRefNo).value =retVal.SignatoryName;
			}
			catch(e){}
		
			
		}
    }
    function  cmdRemoveSignatory_onClick(targetRow)
	{		
		oTable = document.all("tblSignatories")	;		

		if((targetRow.all("txtCategoryvalue").value*1) <= (3) )
			return;

		var rowIndex = 	targetRow.rowIndex ;
		oTable.deleteRow(rowIndex);		
			
		if((oTable.rows.length) == rowIndex )
		document.all("hdnRefNo").value = (document.all("hdnRefNo").value *1 )- 1 ;
		
		if((oTable.rows.length) == rowIndex )
		document.all("hdnSigRefNo").value = (document.all("hdnSigRefNo").value *1 )- 1 ;
     }

            function AppointAsKarta(ID, ValrefNo) {              

                var tblobj = document.getElementById('<%=tblCoparcener.ClientID%>');
                var tblTxtCol = tblobj.getElementsByTagName('select');

               /* for (var i = 0; i < tblTxtCol.length; i++) {

                    if (tblTxtCol[i].id == "lsAppointAsKarta") {
                        if (tblTxtCol[i].value == "0") {
                            tblTxtCol[i].disabled = true;
                        }
                        if (tblTxtCol[i].value == "1") {
                            tblTxtCol[i].disabled = false;
                        }
                    }
                }*/

                //var reNo = document.getElementById("hdnCorpRefNo").value;
                //alert(reNo);

                //var reNo= Request.Form["txtCoparcenerName"].Split(',');
                //alert(reNo);

                //for (var i = 0; i <= ID.length; i++) {
                //    if (ID.value == "1")
                //        ID.disabled = false;
                //    else
                //        ID.disabled = true;
                //}

            }
	
	function CategoryVal(CategoryVal)
	 {
	   //alert("inside CategoryVal");
	   if(CategoryVal == "1st Holder")
	     return 1;
	   if(CategoryVal == "2nd Holder")
	     return 2;
	   if(CategoryVal == "3rd Holder")
	     return 3;
	   if(CategoryVal == "1st Holder Authorised signaroty")
	     return 11;
	   else if(CategoryVal == "2nd Holder Authorised signaroty") 
	    return 12;
	   else if(CategoryVal == "3rd Holder Authorised signaroty")
	     return 13;	       
	   else
	     return 11;  
	 }
	//-------------------------------			
	function txtCategoryText_onclick()
	{
		var oDialog ; 
		var oTable ;
		var oSourceButton;
		var newRow ;
		var newCell ;	
		//document.getElementById("categoryDialog").style.visibility = "visible"  ;	
		oTable = document.all("tblCategory");
		oDialog = document.all("categoryDialog");	
		//oDialog.style.visibility = "visible";				
		oDialog.style.left = event.clientX;
		oDialog.style.top =  event.clientY ;	
		
		selectedCategoryTextBox = window.event.srcElement ;
		selectedCategoryHidden = window.event.srcElement.parentElement.children.item(1) ;
				
		// clear table 
		for (curr_row = oTable.rows.length -1 ; curr_row >= 1  ; curr_row--)
		{	 
		oTable.deleteRow(curr_row);  	 
		}	
		
		if(document.all("tdHolder1").innerText != "")
			{
			
			//1st Holder Authorised signaroty 		
			newRow = oTable.insertRow();				
			newRow.attachEvent("onclick", selectCategory);			
			newRow.style.cursor = "HAND";
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "1st Holder Authorised signaroty";		
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "11";	
			}
			
			if(document.all("tdHolder2").innerText != "")
			{		
			//2nd  Holder Authorised signaroty 
			newRow = oTable.insertRow();		
			newRow.attachEvent("onclick", selectCategory );
			newRow.style.cursor = "HAND";
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "2nd  Holder Authorised signaroty ";			
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "12";	
			}
			
			if(document.all("tdHolder3").innerText != "")
			{		
			//3rd Holder Authorised signaroty 
			newRow = oTable.insertRow();			 			
			newRow.attachEvent("onclick", selectCategory);
			newRow.style.cursor = "HAND";
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "3rd Holder Authorised signaroty";	
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "13";	
			}
			
			document.all("categoryDialog").style.visibility = "visible";
	}
	
	function selectCategory()
	{					
		selectedCategoryTextBox.value  = window.event.srcElement.parentElement.children.item(0).innerHTML ;	
		selectedCategoryHidden.value =  window.event.srcElement.parentElement.children.item(1).innerHTML ;		
	}	
	
	function categoryDialog_onmouseleave()
	{	
	 document.all("categoryDialog").style.visibility = "hidden";	 
	}
	function Signature_onclick(sSigType)
	{  
		var sAcctId = document.all("hdnAcctId").value;
		var sAcctIdLen = sAcctId.length;
		if(sAcctIdLen == 0 || sAcctId=="0")
		{
		alert("Signature scanning is allowed only after registration of Account.\nPlease Register your account. ");
		return;
		}
	var oArg = new Object();
		oArg.AcctId=document.all("hdnAcctId").value;
		oArg.Command="MODIFY";
		oArg.SigType=sSigType;
		
		oArg.Command=""
		var retVal ;
		//var bReturn = confirm("Do you want to attach a scanned signature file or scan a new one, \nPress OK to attach file or cancel to scan signature.");
		//if(bReturn == true)
		//	retVal = window.showModalDialog("SignatureFileUpload.aspx",oArg);
		//else
		//	retVal = window.showModalDialog("Signature.aspx",oArg);
		
		retVal = window.showModalDialog("Signature.aspx",oArg);
		
		//var sImgLink = document.all("imgClientSign").src
		//alert(retVal.SigFilePath);
		if (retVal != null)
		{
		if(sSigType == "CLIENT")
		{
			var sImgLink = document.all("imgClientSign").src
			document.all("imgClientSign").src=sImgLink;
			document.getElementById("lblSigFilePath").innerText=retVal.SigFilePath;
			if(retVal.SigFilePath != "")
			alert("Please use attach option to upload file.");
			
		}
		else if (sSigType == "POA")
		{
			var sImgLink = document.all("imgPoaSign").src
			document.all("imgPoaSign").src=sImgLink;
		}
		}
	}
	
	function SignatureFile_onclick(sSigType)
	{ 
		var sAcctId = document.all("hdnAcctId").value;
		var sAcctIdLen = sAcctId.length;
		if(sAcctIdLen == 0 || sAcctId=="0")
		{
		alert("Signature scanning is allowed only after registration of Account.\nPlease Register your account. ");
		return;
		}
		var oArg = new Object();
		oArg.AcctId=document.all("hdnAcctId").value;
		oArg.Command= "MODIFY";//document.all("hdnCommand").value;
		oArg.SigType=sSigType;
		oArg.Command=""
		var retVal ;
		//var bReturn = confirm("Do you want to attach a scanned signature file or scan a new one, \nPress OK to attach file or cancel to scan signature.");
		//if(bReturn == true)
		//retVal = window.showModalDialog("SignatureFileUpload.aspx",oArg);
		//else
		//	retVal = window.showModalDialog("Signature.aspx",oArg);
		//retVal = window.showModalDialog("SignatureFileUpload.aspx",oArg);
		//retVal = window.showModalDialog("SignatureUploadtoIIS.aspx",oArg); // Test
		var retVal = window.showModalDialog("frameSignFileUpload.htm",oArg);
		//window.open("SignatureUploadtoIIS.aspx?AcctId="+oArg.AcctId+"&Command="+oArg.Command+"&SigType="+oArg.SigType); // Test
		
		if (1==1) //(retVal != null)
		{
		var sImgLink;
		if(sSigType == 'CLIENT')
		{
			//alert(sSigType);
			sImgLink = document.all("imgClientSign").src;			
			//if(sImgLink == "")
			{
				sImgLink="signature.aspx?reqId=GET&ACCT_ID="+document.all("hdnAcctId").value+"&SIGTYPE=CLIENT";
			}
			document.all("imgClientSign").src=sImgLink;	
			document.all("frmClientSignature").src="ViewSignature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+document.all("hdnAcctId").value;// +"&ClientId=" + ClientId;			
			//alert(sImgLink);
		}
		else if(sSigType == 'POA')
		{
			//alert(sSigType);
			sImgLink = document.all("imgPoaSign").src;
			if(sImgLink == "")
			{
				sImgLink="signature.aspx?reqId=GET&ACCT_ID="+document.all("hdnAcctId").value+"&SIGTYPE=POA";
			}
			document.all("imgPoaSign").src=sImgLink;	
		}
		}
	}	
		function txtClientId_onChange()
		{
				document.all("tdHolder1").innerText = "";
				document.all("tdHolder2").innerText = "";
				document.all("tdHolder3").innerText = "";
				document.all("tdCategory").innerText = "";
				document.all("tdTypeSubtype").innerText = "";
				document.all("tdACOpenDate").innerText = "";
				document.all("tdStatus").innerText = "";
		}
		function txtClientId_onBlur()
		{
			if(document.all("txtClientId").value == "")
			{
				document.all("tdHolder1").innerText = "";
				return;			
			}
			
			var isNumber = parseInt(document.all("txtClientId").value);
			if(isNumber.toString() == "NaN")
			{
				alert("Invalid Client Id");
				document.all("txtClientId").value = "";
				document.all("txtClientId").focus();
				return;
			}
			
			fnManageModificationOptions();
			ManageMinorNomineeDetails();
			ManageSecMinorNomineeDetails();
            ManageThirdMinorNomineeDetails();
            ManageFourthMinorNomineeDetails();
            ManageFifthMinorNomineeDetails();
            ManageSixthMinorNomineeDetails();
            ManageSeventhMinorNomineeDetails();
            ManageEighthMinorNomineeDetails();
            ManageNinthMinorNomineeDetails();
            ManageTenthMinorNomineeDetails();
		}
		function fnManageModificationOptions()
		{
			
			//GET_DECRIPTION_FOR_CODE('PledgeInit','HOLDER',document.all("txtClientId").value,'tdHolder1,null,null,hdnClientAcType');
			GET_DECRIPTION_FOR_CODE('CLIENTMODIFICATION','CLIENTINFO',document.all("txtClientId").value,'tdHolder1,null,null,hdnClientAcType,hdnBENEFICIARY_TYPE_CODE,hdnBENEFICIARY_SUBTYPE_CODE,hdnBENEFICIARY_CATEGORY_CODE,hdnBENEFICIARY_STATUS_CODE,hdnNOMINEE_GUARDIAN_INDICATOR,hdnIS_ACHOLDER_MINOR,hdnNOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG');
            if (document.all("hdnBENEFICIARY_TYPE_CODE").value == '16')
            {
                document.getElementById("trHufKartaDetails").style["display"] = "inline";
                document.getElementById("trHufKartaDetails1").style["display"] = "inline";
                document.getElementById("trHufKartaDetails2").style["display"] = "inline";
                document.getElementById("trHufKartaDetails3").style["display"] = "inline";
                document.getElementById("trHufKartaDetails4").style["display"] = "inline";
                
            }
            else
            {
                document.getElementById("trHufKartaDetails").style["display"] = "none";
                document.getElementById("trHufKartaDetails1").style["display"] = "none";
                document.getElementById("trHufKartaDetails2").style["display"] = "none";
                document.getElementById("trHufKartaDetails3").style["display"] = "none";
                document.getElementById("trHufKartaDetails4").style["display"] = "none";
            }
            if (document.all("hdnBENEFICIARY_STATUS_CODE").value == '4' || document.all("hdnBENEFICIARY_STATUS_CODE").value == '5')
			{
				document.all("btnShowDetails").disabled="disabled";
				alert("Invalid or Inactive Client Id. Modification is not allowed for Invalid or Inactive Accounts.");
				return;
			}
			else
			{
				if(document.all("btnEnableCriteria").disabled && document.getElementById("hdnMode").value!="VIEW" )
					document.all("btnShowDetails").disabled=false;
			}
			
			//disable PAN option for active clients, pan modification is not allowed for active clients
			if(document.all("hdnBENEFICIARY_STATUS_CODE").value != '1')
			{
				document.all("chkModificationFor8").disabled=false;
			}
			else
			{
				document.all("chkModificationFor8").checked=false;
				document.all("chkModificationFor8").disabled="disabled";
			}
			//alert(' document.all("hdnClientAcType").value : ' + document.all("hdnClientAcType").value + ' ; document.all("hdnNOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG").value : ' + document.all("hdnNOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG").value);
			
			if(document.all("hdnClientAcType").value != '00' || document.all("hdnNOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG").value == 'NONOMINEEGUARDIAN')
			{
				document.all("chkModificationFor256").checked=false;
				try{
				document.all("chkModificationFor512").checked=false;
				}catch(e1){}
				document.all("chkModificationFor256").disabled="disabled";
				try{
				document.all("chkModificationFor512").disabled="disabled";
				}catch(e1){}
			}
			else
			{
				document.all("chkModificationFor256").disabled=false;
				try{
				document.all("chkModificationFor512").disabled=false;
				}catch(e1){}
				
				//disable Minor Nominee Guardian for minor clients
				if(document.all("hdnIS_ACHOLDER_MINOR").value== 'Y')
				{
					try{
					document.all("chkModificationFor512").checked=false;
					document.all("chkModificationFor512").disabled="disabled";
					}catch(e1){}
					
					try
					{
						document.all("O.NOMINEE_GUARDIAN_INDICATOR_0").disabled="disabled";
						document.all("O.NOMINEE_GUARDIAN_INDICATOR_1").disabled="disabled";
						document.all("O.NOMINEE_GUARDIAN_INDICATOR_2").disabled=false;
						fnOptNomineeGuardianIndicator_click("Onload");
					}
					catch(e)
					{
					}  
				}
				else
				{
					try{
					document.all("chkModificationFor512").disabled=false;
					}catch(e1){}
					
					//disable guarid
					try
					{
						document.all("O.NOMINEE_GUARDIAN_INDICATOR_0").disabled=false;
						document.all("O.NOMINEE_GUARDIAN_INDICATOR_1").disabled=false;
						document.all("O.NOMINEE_GUARDIAN_INDICATOR_2").disabled="disabled";
						fnOptNomineeGuardianIndicator_click("Onload");
					}
					catch(e)
					{
					}
				}
			}
			
		}
		function fnNagativeNominationChange()
		{
			
			if(document.all("DUMMY_O.NEGATIVE_NOMINATION_FLAG").checked)
			{
				var bConfirm=false;
				bConfirm=confirm("Selection of 'Nagative Nomination' type for Nominee Guardian flag will remove Nominee/Guardian Details, Are you sure?");
				if (bConfirm==true)
				{
					document.all("O.NOMINEE_GUARDIAN_INDICATOR_0").checked = true;
					fnOptNomineeGuardianIndicator_click("Onload");
				}
				else
				{
					document.all("DUMMY_O.NEGATIVE_NOMINATION_FLAG").checked=false;
				}
			}
			
			
				document.all("O.NEGATIVE_NOMINATION_FLAG").checked=document.all("DUMMY_O.NEGATIVE_NOMINATION_FLAG").checked;
			
		}

		function fnOptNomineeGuardianIndicator_click(mMode)
		{
			var mNomineeGuardianIndicator = " ";
			if(document.all("O.NOMINEE_GUARDIAN_INDICATOR_0").checked)
				mNomineeGuardianIndicator = " ";
			if(document.all("O.NOMINEE_GUARDIAN_INDICATOR_1").checked)
				mNomineeGuardianIndicator = "N";
			if(document.all("O.NOMINEE_GUARDIAN_INDICATOR_2").checked)
				mNomineeGuardianIndicator = "G";
           
			if(mNomineeGuardianIndicator == " ")
			{
				var bConfirm=false;
				if (mMode != "Onload")
					bConfirm=confirm("Selection of 'None' type for Nominee Guardian flag will remove Nominee/Guardian/Minor Holder Nominee Details, Are you sure?");
				if (mMode == "Onload" || bConfirm==true)
				{
					//document.all("O.NEGATIVE_NOMINATION_FLAG").disabled=false;
					document.all("O.NOMINEE_GUARDIAN_NAME").readOnly="readOnly";
					document.all("O.NOMINEE_GUARDIAN_ADDRESS_1").readOnly="readOnly";
					document.all("O.NOMINEE_GUARDIAN_ADDRESS_2").readOnly="readOnly";
					document.all("O.NOMINEE_GUARDIAN_ADDRESS_3").readOnly="readOnly";
					document.all("O.NOMINEE_GUARDIAN_ADDRESS_4").readOnly = "readOnly";
					document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").disabled = "disabled";
					document.all("O.MINOR_NOMINEE_DOB").readOnly = "readOnly";
					document.all("O.NOMINEE_MINOR_INDICATOR").disabled = "disabled";
					document.all("O.NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
				    //Added By Chandani
					document.all("N.FIRST_NOMINEE_MOBILE_NO").readOnly = "readOnly";
					document.all("N.FIRST_NOMINEE_PHONE_NO").readOnly = "readOnly";
					document.all("N.FIRST_NOMINEE_FAX").readOnly = "readOnly";
					document.all("N.FIRST_NOMINEE_EMAIL_ID").readOnly = "readOnly";
					document.all("N.FIRST_NOMINEE_AADHAR").readOnly = "readOnly";
					document.all("N.FIRST_NOMINEE_PAN").readOnly = "readOnly";
					document.all("N.FIRST_NOMINEE_CLIENT_ID").readOnly = "readOnly";
					document.all("N.FIRST_NOMINEE_BANK_ACCT_NO").readOnly = "readOnly";
					document.all("N.FIRST_NOMINEE_BANK_ACCT_TYPE").readOnly = "readOnly";
					document.all("N.FIRST_NOMINEE_BANK_CODE").readOnly = "readOnly";
					document.all("N.FIRST_NOMINEE_BANK_NAME").readOnly = "readOnly";
					document.all("N.RELATIONSHIP_CODE").readOnly = "readOnly";
					document.all("N.FIRST_NOMINEE_SHARE_PERCENTAGE").readOnly = "readOnly";
					document.all("N.SHARE_PERCENTAGE_EQUALITY_FLAG").checked = false;
					document.all("N.SHARE_PERCENTAGE_EQUALITY_FLAG").disabled = "disabled";
					document.all("N.SHARE_PERCENTAGE_EQUALITY_FLAG").disabled = true;
                    document.all("N.SHARE_PERCENTAGE_EQUALITY_FLAG").readOnly = "readOnly";
                    if (document.all("N.FIRST_NOMINEE_VID") != null) 
                        document.all("N.FIRST_NOMINEE_VID").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 26/05/2025|CIRCULAR-7.91
                    document.all("N.FIRST_NOMINEE_COUNTRY").readOnly="readOnly";
                    document.all("N.FIRST_NOMINEE_STATE").readOnly="readOnly";
                    document.all("N.FIRST_NOMINEE_DRIVING_LICENSE").readOnly="readOnly";
                    document.all("N.FIRST_NOMINEE_PASSPORT").readOnly="readOnly";
                    document.all("N.SECOND_NOMINEE_PASSPORT").readOnly="readOnly";
                    document.all("N.THIRD_NOMINEE_PASSPORT").readOnly="readOnly";
                    document.all("N.THIRD_NOMINEE_DRIVING_LICENSE").readOnly="readOnly";
                    document.all("N.SECOND_NOMINEE_DRIVING_LICENSE").readOnly="readOnly";

                    document.all("N.SECOND_NOMINEE_COUNTRY").readOnly="readOnly";
                    document.all("N.SECOND_NOMINEE_STATE").readOnly="readOnly";
                    document.all("N.THIRD_NOMINEE_COUNTRY").readOnly="readOnly";
                    document.all("N.THIRD_NOMINEE_STATE").readOnly = "readOnly";

                    document.all("N.FIRST_NOMINEE_COUNTRY").value="";
                    document.all("N.FIRST_NOMINEE_STATE").value="";
                    document.all("N.FIRST_NOMINEE_DRIVING_LICENSE").value="";
                    document.all("N.FIRST_NOMINEE_PASSPORT").value="";
                    document.all("N.SECOND_NOMINEE_PASSPORT").value="";
                    document.all("N.THIRD_NOMINEE_PASSPORT").value="";
                    document.all("N.THIRD_NOMINEE_DRIVING_LICENSE").value="";
                    document.all("N.SECOND_NOMINEE_DRIVING_LICENSE").value="";

                    document.all("N.SECOND_NOMINEE_COUNTRY").value="";
                    document.all("N.SECOND_NOMINEE_STATE").value="";
                    document.all("N.THIRD_NOMINEE_COUNTRY").value="";
                    document.all("N.THIRD_NOMINEE_STATE").value="";

                    document.all("O.GUARDIAN_AADHAR_NUMBER").readOnly = "readOnly";
                    document.all("O.GUARDIAN_AADHAR_NUMBER").value = "";
                    // Name -: Nauman shaikh| 26/05/2025|CIRCULAR-7.91 END
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("N.FIRST_NOMINEE_ISDCODE").readOnly = "readOnly";
                    document.all("N.FIRST_NOMINEE_ISDCODE").value = "";
                    document.all("N.FIRST_NOMINEE_ISDCODE").disabled = "disabled";

                    document.all("N.SECOND_NOMINEE_ISDCODE").readOnly = "readOnly";
                    document.all("N.SECOND_NOMINEE_ISDCODE").value = "";
                    document.all("N.SECOND_NOMINEE_ISDCODE").disabled = "disabled";

                    document.all("N.THIRD_NOMINEE_ISDCODE").readOnly = "readOnly";
                    document.all("N.THIRD_NOMINEE_ISDCODE").value = "";
                    document.all("N.THIRD_NOMINEE_ISDCODE").disabled = "disabled";

                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_COUNTRY").value = "";
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_COUNTRY").disabled = "disabled";

                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_STATE").value = "";
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_STATE").disabled = "disabled";

                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_COUNTRY").value = "";
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_COUNTRY").disabled = "disabled";

                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_STATE").value = "";
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_STATE").disabled = "disabled";

                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_COUNTRY").value = "";
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_COUNTRY").disabled = "disabled";

                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_STATE").value = "";
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_STATE").disabled = "disabled";

                    document.all("N.FIRST_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = "readOnly";
                    document.all("N.FIRST_MINOR_NOMINEE_GUARDIAN_ISDCODE").value = "";
                    document.all("N.FIRST_MINOR_NOMINEE_GUARDIAN_ISDCODE").disabled = "disabled";

                    document.all("N.SECOND_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = "readOnly";
                    document.all("N.SECOND_MINOR_NOMINEE_GUARDIAN_ISDCODE").value = "";
                    document.all("N.SECOND_MINOR_NOMINEE_GUARDIAN_ISDCODE").disabled = "disabled";

                    document.all("N.THIRD_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = "readOnly";
                    document.all("N.THIRD_MINOR_NOMINEE_GUARDIAN_ISDCODE").value = "";
                    document.all("N.THIRD_MINOR_NOMINEE_GUARDIAN_ISDCODE").disabled = "disabled";

                    document.all("O.GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("O.GUARDIAN_COUNTRY").value = "";
                    document.all("O.GUARDIAN_COUNTRY").disabled = "disabled";

                    document.all("O.GUARDIAN_STATE").readOnly = "readOnly";
                    document.all("O.GUARDIAN_STATE").value = "";
                    document.all("O.GUARDIAN_STATE").disabled = "disabled";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end
                    //End
					document.all("O.NOMINEE_GUARDIAN_NAME").value="";
					document.all("O.NOMINEE_GUARDIAN_ADDRESS_1").value="";
					document.all("O.NOMINEE_GUARDIAN_ADDRESS_2").value="";
					document.all("O.NOMINEE_GUARDIAN_ADDRESS_3").value="";
					document.all("O.NOMINEE_GUARDIAN_ADDRESS_4").value = "";
				    //Added By Chandani
					document.all("N.FIRST_NOMINEE_MOBILE_NO").value = "";
					document.all("N.FIRST_NOMINEE_PHONE_NO").value = "";
					document.all("N.FIRST_NOMINEE_FAX").value = "";
					document.all("N.FIRST_NOMINEE_EMAIL_ID").value = "";
                    document.all("N.FIRST_NOMINEE_AADHAR").value = "";
                    if (document.all("N.FIRST_NOMINEE_VID") != null) 
                        document.all("N.FIRST_NOMINEE_VID").value = "";
					document.all("N.FIRST_NOMINEE_PAN").value = "";
					document.all("N.FIRST_NOMINEE_CLIENT_ID").value = "";
					document.all("N.FIRST_NOMINEE_BANK_ACCT_NO").value = "";
					document.all("N.FIRST_NOMINEE_BANK_ACCT_TYPE").value = "";
					document.all("N.FIRST_NOMINEE_BANK_CODE").value = "";
					document.all("N.FIRST_NOMINEE_BANK_NAME").value = "";
					document.all("N.RELATIONSHIP_CODE").value = "";
					document.all("N.FIRST_NOMINEE_SHARE_PERCENTAGE").value = "";
					
                    //End
					document.all("O.MINOR_NOMINEE_DOB").value="dd/mm/yyyy";
					//Commented because unchecked Checkbox values does not Submitted With Form 
					//this is used as Hidden values
					//document.all("O.NOMINEE_MINOR_INDICATOR").checked=false;
					document.all("O.NOMINEE_MINOR_INDICATOR").checked = false;
					document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").checked=false;
					document.all("O.NOMINEE_GUARDIAN_PIN").value="";
					
					document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").value="";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR1").value="";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR2").value = "";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR3").value = "";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR4").value = "";
					document.all("N.MINOR_NOMINEE_GUARDIAN_PIN").value = "";
					
					document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").readOnly="readOnly";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR1").readOnly="readOnly";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR2").readOnly="readOnly";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR3").readOnly="readOnly";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR4").readOnly="readOnly";
					document.all("N.MINOR_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
				    //Added By Chandani

					document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
					document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
					document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
					document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
					document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";

					document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE").value = "";
					document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PHONE").value = "";
					document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_FAX").value = "";
					document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID").value = "";
				    //End
				    // For Second Nominee 
					document.all("N.SECOND_NOMINEE_NAME").value = "";
					document.all("N.SECOND_NOMINEE_IS_MINOR").checked = false;
					document.all("N.SECOND_NOMINEE_IS_MINOR").value = 'N';
					document.all("N.SECOND_NOMINEE_DOB").value = "dd/mm/yyyy";
					document.all("N.SECOND_NOMINEE_ADDRESS1").value = "";
					document.all("N.SECOND_NOMINEE_ADDRESS2").value = "";
					document.all("N.SECOND_NOMINEE_ADDRESS3").value = "";
					document.all("N.SECOND_NOMINEE_ADDRESS4").value = "";
					document.all("N.SECOND_NOMINEE_PIN").value = "";
					document.all("N.SECOND_NOMINEE_MOBILE_NO").value = "";
					document.all("N.SECOND_NOMINEE_PHONE_NO").value = "";
					document.all("N.SECOND_NOMINEE_FAX").value = "";
					document.all("N.SECOND_NOMINEE_EMAIL_ID").value = "";
					document.all("N.SECOND_NOMINEE_AADHAR").value = "";
                    document.all("N.SECOND_NOMINEE_PAN").value = "";
                    if (document.all("N.SECOND_NOMINEE_VID") != null) 
                        document.all("N.SECOND_NOMINEE_VID").value = "";
					document.all("N.SECOND_NOMINEE_CLIENT_ID").value = "";
					document.all("N.SECOND_NOMINEE_BANK_ACCT_NO").value = "";
					document.all("N.SECOND_NOMINEE_BANK_ACCT_TYPE").value = "";
					document.all("N.SECOND_NOMINEE_BANK_CODE").value = "";
					document.all("N.SECOND_NOMINEE_BANK_NAME").value = "";
					document.all("N.SECOND_NOMINEE_RELATIONSHIP_CODE").value = "";
					document.all("N.FIRST_SECOND_GUARDIAN_SAME_FLAG").value = 'N';
					document.all("N.SECOND_NOMINEE_SHARE_PERCENTAGE").value = "";

					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_NAME").value = "";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1").value = "";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2").value = "";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3").value = "";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4").value = "";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PIN").value = "";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE").value = "";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PHONE").value = "";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_FAX").value = "";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL").value = "";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID").value = "";

					document.all("N.SECOND_NOMINEE_NAME").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_IS_MINOR").disabled = true;
					document.all("N.SECOND_NOMINEE_IS_MINOR").disabled = "disabled";
					document.all("N.SECOND_NOMINEE_DOB").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_ADDRESS1").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_ADDRESS2").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_ADDRESS3").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_ADDRESS4").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_PIN").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_MOBILE_NO").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_PHONE_NO").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_FAX").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_EMAIL_ID").readOnly = "readOnly";
                    document.all("N.SECOND_NOMINEE_AADHAR").readOnly = "readOnly";
                    if (document.all("N.SECOND_NOMINEE_VID") != null) 
                        document.all("N.SECOND_NOMINEE_VID").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_PAN").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_CLIENT_ID").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_BANK_ACCT_NO").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_BANK_ACCT_TYPE").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_BANK_CODE").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_BANK_NAME").readOnly = "readOnly";
					document.all("N.SECOND_NOMINEE_RELATIONSHIP_CODE").readOnly = "readOnly";
					document.all("N.FIRST_SECOND_GUARDIAN_SAME_FLAG").disabled = "disabled";
					document.all("N.SECOND_NOMINEE_SHARE_PERCENTAGE").readOnly = "readOnly";

					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
					document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";
				    //End
				    //For Third Nominee
					document.all("N.THIRD_NOMINEE_NAME").value = "";
					document.all("N.THIRD_NOMINEE_IS_MINOR").check = false;
					document.all("N.THIRD_NOMINEE_IS_MINOR").value = 'N';
					document.all("N.THIRD_NOMINEE_DOB").value = "dd/mm/yyyy";
					document.all("N.THIRD_NOMINEE_ADDRESS1").value = "";
					document.all("N.THIRD_NOMINEE_ADDRESS2").value = "";
					document.all("N.THIRD_NOMINEE_ADDRESS3").value = "";
					document.all("N.THIRD_NOMINEE_ADDRESS4").value = "";
					document.all("N.THIRD_NOMINEE_PIN").value = "";
					document.all("N.THIRD_NOMINEE_MOBILE_NO").value = "";
					document.all("N.THIRD_NOMINEE_PHONE_NO").value = "";
					document.all("N.THIRD_NOMINEE_FAX").value = "";
					document.all("N.THIRD_NOMINEE_EMAIL_ID").value = "";
					document.all("N.THIRD_NOMINEE_AADHAR").value = "";
					document.all("N.THIRD_NOMINEE_PAN").value = "";
					document.all("N.THIRD_NOMINEE_CLIENT_ID").value = "";
					document.all("N.THIRD_NOMINEE_BANK_ACCT_NO").value = "";
					document.all("N.THIRD_NOMINEE_BANK_ACCT_TYPE").value = "";
					document.all("N.THIRD_NOMINEE_BANK_CODE").value = "";
					document.all("N.THIRD_NOMINEE_BANK_NAME").value = "";
					document.all("N.THIRD_NOMINEE_RELATIONSHIP_CODE").value = "";
					document.all("N.FIRST_THIRD_GUARDIAN_SAME_FLAG").value = 'N';
                    document.all("N.THIRD_NOMINEE_SHARE_PERCENTAGE").value = "";
                    if (document.all("N.THIRD_NOMINEE_VID") != null) 
                        document.all("N.THIRD_NOMINEE_VID").value = "";

					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_NAME").value = "";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1").value = "";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2").value = "";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3").value = "";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4").value = "";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PIN").value = "";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE").value = "";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PHONE").value = "";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_FAX").value = "";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL").value = "";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID").value = "";


					document.all("N.THIRD_NOMINEE_NAME").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_IS_MINOR").disabled = true;
					document.all("N.THIRD_NOMINEE_IS_MINOR").disabled = "disabled";
					document.all("N.THIRD_NOMINEE_DOB").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_ADDRESS1").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_ADDRESS2").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_ADDRESS3").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_ADDRESS4").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_PIN").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_MOBILE_NO").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_PHONE_NO").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_FAX").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_EMAIL_ID").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_AADHAR").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_PAN").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_CLIENT_ID").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_BANK_ACCT_NO").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_BANK_ACCT_TYPE").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_BANK_CODE").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_BANK_NAME").readOnly = "readOnly";
					document.all("N.THIRD_NOMINEE_RELATIONSHIP_CODE").readOnly = "readOnly";
					document.all("N.FIRST_THIRD_GUARDIAN_SAME_FLAG").disabled = "disabled";
                    document.all("N.THIRD_NOMINEE_SHARE_PERCENTAGE").readOnly = "readOnly";
                    if (document.all("N.THIRD_NOMINEE_VID") != null) 
                        document.all("N.THIRD_NOMINEE_VID").readOnly = "readOnly";

					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
					document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";
                    //End
                    //Name -: Nauman shaikh| 24 / 11 / 2025 | CIRCULAR Phase III of Revised and Revamped Nomination Facility 
                        //4TH NOMINEE
                    document.all("C.FOURTH_NOMINEE_NAME").value = "";
                    document.all("C.FOURTH_NOMINEE_IS_MINOR").check = false;
                    document.all("C.FOURTH_NOMINEE_IS_MINOR").value = 'N';
                    document.all("C.FOURTH_NOMINEE_DOB").value = "dd/mm/yyyy";
                    document.all("C.FOURTH_NOMINEE_ADDRESS1").value = "";
                    document.all("C.FOURTH_NOMINEE_ADDRESS2").value = "";
                    document.all("C.FOURTH_NOMINEE_ADDRESS3").value = "";
                    document.all("C.FOURTH_NOMINEE_ADDRESS4").value = "";
                    document.all("C.FOURTH_NOMINEE_PIN").value = "";
                    document.all("C.FOURTH_NOMINEE_MOBILE_NO").value = "";
                    document.all("C.FOURTH_NOMINEE_PHONE_NO").value = "";
                    document.all("C.FOURTH_NOMINEE_FAX").value = "";
                    document.all("C.FOURTH_NOMINEE_EMAIL_ID").value = "";
                    document.all("C.FOURTH_NOMINEE_AADHAR").value = "";
                    document.all("C.FOURTH_NOMINEE_PAN").value = "";
                    document.all("C.FOURTH_NOMINEE_CLIENT_ID").value = "";
                    document.all("C.FOURTH_NOMINEE_BANK_ACCT_NO").value = "";
                    document.all("C.FOURTH_NOMINEE_BANK_ACCT_TYPE").value = "";
                    document.all("C.FOURTH_NOMINEE_BANK_CODE").value = "";
                    document.all("C.FOURTH_NOMINEE_BANK_NAME").value = "";
                    document.all("C.FOURTH_NOMINEE_RELATIONSHIP_CODE").value = "";
                    document.all("N.FIRST_THIRD_GUARDIAN_SAME_FLAG").value = 'N';
                    document.all("C.FOURTH_NOMINEE_SHARE_PERCENTAGE").value = "";
                    if (document.all("C.FOURTH_NOMINEE_VID") != null)
                        document.all("C.FOURTH_NOMINEE_VID").value = "";

                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PIN").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PHONE").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_FAX").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID").value = "";


                    document.all("C.FOURTH_NOMINEE_NAME").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_IS_MINOR").disabled = true;
                    document.all("C.FOURTH_NOMINEE_IS_MINOR").disabled = "disabled";
                    document.all("C.FOURTH_NOMINEE_DOB").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_ADDRESS1").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_ADDRESS2").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_ADDRESS3").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_ADDRESS4").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_PIN").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_MOBILE_NO").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_PHONE_NO").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_FAX").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_EMAIL_ID").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_AADHAR").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_PAN").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_CLIENT_ID").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_BANK_ACCT_NO").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_BANK_ACCT_TYPE").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_BANK_CODE").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_BANK_NAME").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_RELATIONSHIP_CODE").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_SHARE_PERCENTAGE").readOnly = "readOnly";
                    if (document.all("C.FOURTH_NOMINEE_VID") != null)
                        document.all("C.FOURTH_NOMINEE_VID").readOnly = "readOnly";

                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";

                    document.all("C.FOURTH_NOMINEE_PASSPORT").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_DRIVING_LICENSE").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_COUNTRY").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_STATE").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_PASSPORT").value = "";
                    document.all("C.FOURTH_NOMINEE_DRIVING_LICENSE").value = "";
                    document.all("C.FOURTH_NOMINEE_COUNTRY").value = "";
                    document.all("C.FOURTH_NOMINEE_STATE").value = "";
                    document.all("C.FOURTH_NOMINEE_ISDCODE").readOnly = "readOnly";
                    document.all("C.FOURTH_NOMINEE_ISDCODE").value = "";
                    document.all("C.FOURTH_NOMINEE_ISDCODE").disabled = "disabled";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_COUNTRY").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_COUNTRY").disabled = "disabled";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_STATE").value = "";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_STATE").disabled = "disabled";
                     //5TH NOMINEE
                    document.all("C.FIFTH_NOMINEE_NAME").value = "";
                    document.all("C.FIFTH_NOMINEE_IS_MINOR").check = false;
                    document.all("C.FIFTH_NOMINEE_IS_MINOR").value = 'N';
                    document.all("C.FIFTH_NOMINEE_DOB").value = "dd/mm/yyyy";
                    document.all("C.FIFTH_NOMINEE_ADDRESS1").value = "";
                    document.all("C.FIFTH_NOMINEE_ADDRESS2").value = "";
                    document.all("C.FIFTH_NOMINEE_ADDRESS3").value = "";
                    document.all("C.FIFTH_NOMINEE_ADDRESS4").value = "";
                    document.all("C.FIFTH_NOMINEE_PIN").value = "";
                    document.all("C.FIFTH_NOMINEE_MOBILE_NO").value = "";
                    document.all("C.FIFTH_NOMINEE_PHONE_NO").value = "";
                    document.all("C.FIFTH_NOMINEE_FAX").value = "";
                    document.all("C.FIFTH_NOMINEE_EMAIL_ID").value = "";
                    document.all("C.FIFTH_NOMINEE_AADHAR").value = "";
                    document.all("C.FIFTH_NOMINEE_PAN").value = "";
                    document.all("C.FIFTH_NOMINEE_CLIENT_ID").value = "";
                    document.all("C.FIFTH_NOMINEE_BANK_ACCT_NO").value = "";
                    document.all("C.FIFTH_NOMINEE_BANK_ACCT_TYPE").value = "";
                    document.all("C.FIFTH_NOMINEE_BANK_CODE").value = "";
                    document.all("C.FIFTH_NOMINEE_BANK_NAME").value = "";
                    document.all("C.FIFTH_NOMINEE_RELATIONSHIP_CODE").value = "";
                    document.all("N.FIRST_THIRD_GUARDIAN_SAME_FLAG").value = 'N';
                    document.all("C.FIFTH_NOMINEE_SHARE_PERCENTAGE").value = "";
                    if (document.all("C.FIFTH_NOMINEE_VID") != null)
                        document.all("C.FIFTH_NOMINEE_VID").value = "";

                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PIN").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PHONE").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_FAX").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID").value = "";


                    document.all("C.FIFTH_NOMINEE_NAME").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_IS_MINOR").disabled = true;
                    document.all("C.FIFTH_NOMINEE_IS_MINOR").disabled = "disabled";
                    document.all("C.FIFTH_NOMINEE_DOB").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_ADDRESS1").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_ADDRESS2").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_ADDRESS3").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_ADDRESS4").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_PIN").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_MOBILE_NO").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_PHONE_NO").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_FAX").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_EMAIL_ID").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_AADHAR").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_PAN").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_CLIENT_ID").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_BANK_ACCT_NO").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_BANK_ACCT_TYPE").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_BANK_CODE").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_BANK_NAME").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_RELATIONSHIP_CODE").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_SHARE_PERCENTAGE").readOnly = "readOnly";
                    if (document.all("C.FIFTH_NOMINEE_VID") != null)
                        document.all("C.FIFTH_NOMINEE_VID").readOnly = "readOnly";

                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";

                    document.all("C.FIFTH_NOMINEE_PASSPORT").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_DRIVING_LICENSE").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_COUNTRY").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_STATE").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_PASSPORT").value = "";
                    document.all("C.FIFTH_NOMINEE_DRIVING_LICENSE").value = "";
                    document.all("C.FIFTH_NOMINEE_COUNTRY").value = "";
                    document.all("C.FIFTH_NOMINEE_STATE").value = "";
                    document.all("C.FIFTH_NOMINEE_ISDCODE").readOnly = "readOnly";
                    document.all("C.FIFTH_NOMINEE_ISDCODE").value = "";
                    document.all("C.FIFTH_NOMINEE_ISDCODE").disabled = "disabled";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_COUNTRY").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_COUNTRY").disabled = "disabled";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_STATE").value = "";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_STATE").disabled = "disabled";
                    //6TH NOMINEE
                    document.all("C.SIXTH_NOMINEE_NAME").value = "";
                    document.all("C.SIXTH_NOMINEE_IS_MINOR").check = false;
                    document.all("C.SIXTH_NOMINEE_IS_MINOR").value = 'N';
                    document.all("C.SIXTH_NOMINEE_DOB").value = "dd/mm/yyyy";
                    document.all("C.SIXTH_NOMINEE_ADDRESS1").value = "";
                    document.all("C.SIXTH_NOMINEE_ADDRESS2").value = "";
                    document.all("C.SIXTH_NOMINEE_ADDRESS3").value = "";
                    document.all("C.SIXTH_NOMINEE_ADDRESS4").value = "";
                    document.all("C.SIXTH_NOMINEE_PIN").value = "";
                    document.all("C.SIXTH_NOMINEE_MOBILE_NO").value = "";
                    document.all("C.SIXTH_NOMINEE_PHONE_NO").value = "";
                    document.all("C.SIXTH_NOMINEE_FAX").value = "";
                    document.all("C.SIXTH_NOMINEE_EMAIL_ID").value = "";
                    document.all("C.SIXTH_NOMINEE_AADHAR").value = "";
                    document.all("C.SIXTH_NOMINEE_PAN").value = "";
                    document.all("C.SIXTH_NOMINEE_CLIENT_ID").value = "";
                    document.all("C.SIXTH_NOMINEE_BANK_ACCT_NO").value = "";
                    document.all("C.SIXTH_NOMINEE_BANK_ACCT_TYPE").value = "";
                    document.all("C.SIXTH_NOMINEE_BANK_CODE").value = "";
                    document.all("C.SIXTH_NOMINEE_BANK_NAME").value = "";
                    document.all("C.SIXTH_NOMINEE_RELATIONSHIP_CODE").value = "";
                    document.all("N.FIRST_THIRD_GUARDIAN_SAME_FLAG").value = 'N';
                    document.all("C.SIXTH_NOMINEE_SHARE_PERCENTAGE").value = "";
                    if (document.all("C.SIXTH_NOMINEE_VID") != null)
                        document.all("C.SIXTH_NOMINEE_VID").value = "";

                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PIN").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PHONE").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_FAX").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID").value = "";


                    document.all("C.SIXTH_NOMINEE_NAME").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_IS_MINOR").disabled = true;
                    document.all("C.SIXTH_NOMINEE_IS_MINOR").disabled = "disabled";
                    document.all("C.SIXTH_NOMINEE_DOB").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_ADDRESS1").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_ADDRESS2").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_ADDRESS3").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_ADDRESS4").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_PIN").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_MOBILE_NO").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_PHONE_NO").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_FAX").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_EMAIL_ID").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_AADHAR").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_PAN").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_CLIENT_ID").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_BANK_ACCT_NO").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_BANK_ACCT_TYPE").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_BANK_CODE").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_BANK_NAME").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_RELATIONSHIP_CODE").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_SHARE_PERCENTAGE").readOnly = "readOnly";
                    if (document.all("C.SIXTH_NOMINEE_VID") != null)
                        document.all("C.SIXTH_NOMINEE_VID").readOnly = "readOnly";

                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";

                    document.all("C.SIXTH_NOMINEE_PASSPORT").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_DRIVING_LICENSE").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_COUNTRY").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_STATE").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_PASSPORT").value = "";
                    document.all("C.SIXTH_NOMINEE_DRIVING_LICENSE").value = "";
                    document.all("C.SIXTH_NOMINEE_COUNTRY").value = "";
                    document.all("C.SIXTH_NOMINEE_STATE").value = "";
                    document.all("C.SIXTH_NOMINEE_ISDCODE").readOnly = "readOnly";
                    document.all("C.SIXTH_NOMINEE_ISDCODE").value = "";
                    document.all("C.SIXTH_NOMINEE_ISDCODE").disabled = "disabled";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_COUNTRY").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_COUNTRY").disabled = "disabled";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_STATE").value = "";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_STATE").disabled = "disabled";
                    //7TH NOMINEE
                    document.all("C.SEVENTH_NOMINEE_NAME").value = "";
                    document.all("C.SEVENTH_NOMINEE_IS_MINOR").check = false;
                    document.all("C.SEVENTH_NOMINEE_IS_MINOR").value = 'N';
                    document.all("C.SEVENTH_NOMINEE_DOB").value = "dd/mm/yyyy";
                    document.all("C.SEVENTH_NOMINEE_ADDRESS1").value = "";
                    document.all("C.SEVENTH_NOMINEE_ADDRESS2").value = "";
                    document.all("C.SEVENTH_NOMINEE_ADDRESS3").value = "";
                    document.all("C.SEVENTH_NOMINEE_ADDRESS4").value = "";
                    document.all("C.SEVENTH_NOMINEE_PIN").value = "";
                    document.all("C.SEVENTH_NOMINEE_MOBILE_NO").value = "";
                    document.all("C.SEVENTH_NOMINEE_PHONE_NO").value = "";
                    document.all("C.SEVENTH_NOMINEE_FAX").value = "";
                    document.all("C.SEVENTH_NOMINEE_EMAIL_ID").value = "";
                    document.all("C.SEVENTH_NOMINEE_AADHAR").value = "";
                    document.all("C.SEVENTH_NOMINEE_PAN").value = "";
                    document.all("C.SEVENTH_NOMINEE_CLIENT_ID").value = "";
                    document.all("C.SEVENTH_NOMINEE_BANK_ACCT_NO").value = "";
                    document.all("C.SEVENTH_NOMINEE_BANK_ACCT_TYPE").value = "";
                    document.all("C.SEVENTH_NOMINEE_BANK_CODE").value = "";
                    document.all("C.SEVENTH_NOMINEE_BANK_NAME").value = "";
                    document.all("C.SEVENTH_NOMINEE_RELATIONSHIP_CODE").value = "";
                    document.all("N.FIRST_THIRD_GUARDIAN_SAME_FLAG").value = 'N';
                    document.all("C.SEVENTH_NOMINEE_SHARE_PERCENTAGE").value = "";
                    if (document.all("C.SEVENTH_NOMINEE_VID") != null)
                        document.all("C.SEVENTH_NOMINEE_VID").value = "";

                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PIN").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PHONE").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_FAX").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID").value = "";


                    document.all("C.SEVENTH_NOMINEE_NAME").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_IS_MINOR").disabled = true;
                    document.all("C.SEVENTH_NOMINEE_IS_MINOR").disabled = "disabled";
                    document.all("C.SEVENTH_NOMINEE_DOB").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_ADDRESS1").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_ADDRESS2").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_ADDRESS3").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_ADDRESS4").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_PIN").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_MOBILE_NO").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_PHONE_NO").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_FAX").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_EMAIL_ID").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_AADHAR").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_PAN").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_CLIENT_ID").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_BANK_ACCT_NO").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_BANK_ACCT_TYPE").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_BANK_CODE").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_BANK_NAME").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_RELATIONSHIP_CODE").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_SHARE_PERCENTAGE").readOnly = "readOnly";
                    if (document.all("C.SEVENTH_NOMINEE_VID") != null)
                        document.all("C.SEVENTH_NOMINEE_VID").readOnly = "readOnly";

                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";

                    document.all("C.SEVENTH_NOMINEE_PASSPORT").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_DRIVING_LICENSE").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_COUNTRY").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_STATE").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_PASSPORT").value = "";
                    document.all("C.SEVENTH_NOMINEE_DRIVING_LICENSE").value = "";
                    document.all("C.SEVENTH_NOMINEE_COUNTRY").value = "";
                    document.all("C.SEVENTH_NOMINEE_STATE").value = "";
                    document.all("C.SEVENTH_NOMINEE_ISDCODE").readOnly = "readOnly";
                    document.all("C.SEVENTH_NOMINEE_ISDCODE").value = "";
                    document.all("C.SEVENTH_NOMINEE_ISDCODE").disabled = "disabled";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_COUNTRY").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_COUNTRY").disabled = "disabled";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_STATE").value = "";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_STATE").disabled = "disabled";
                    //8TH NOMINEE
                    document.all("C.EIGHTH_NOMINEE_NAME").value = "";
                    document.all("C.EIGHTH_NOMINEE_IS_MINOR").check = false;
                    document.all("C.EIGHTH_NOMINEE_IS_MINOR").value = 'N';
                    document.all("C.EIGHTH_NOMINEE_DOB").value = "dd/mm/yyyy";
                    document.all("C.EIGHTH_NOMINEE_ADDRESS1").value = "";
                    document.all("C.EIGHTH_NOMINEE_ADDRESS2").value = "";
                    document.all("C.EIGHTH_NOMINEE_ADDRESS3").value = "";
                    document.all("C.EIGHTH_NOMINEE_ADDRESS4").value = "";
                    document.all("C.EIGHTH_NOMINEE_PIN").value = "";
                    document.all("C.EIGHTH_NOMINEE_MOBILE_NO").value = "";
                    document.all("C.EIGHTH_NOMINEE_PHONE_NO").value = "";
                    document.all("C.EIGHTH_NOMINEE_FAX").value = "";
                    document.all("C.EIGHTH_NOMINEE_EMAIL_ID").value = "";
                    document.all("C.EIGHTH_NOMINEE_AADHAR").value = "";
                    document.all("C.EIGHTH_NOMINEE_PAN").value = "";
                    document.all("C.EIGHTH_NOMINEE_CLIENT_ID").value = "";
                    document.all("C.EIGHTH_NOMINEE_BANK_ACCT_NO").value = "";
                    document.all("C.EIGHTH_NOMINEE_BANK_ACCT_TYPE").value = "";
                    document.all("C.EIGHTH_NOMINEE_BANK_CODE").value = "";
                    document.all("C.EIGHTH_NOMINEE_BANK_NAME").value = "";
                    document.all("C.EIGHTH_NOMINEE_RELATIONSHIP_CODE").value = "";
                    document.all("N.FIRST_THIRD_GUARDIAN_SAME_FLAG").value = 'N';
                    document.all("C.EIGHTH_NOMINEE_SHARE_PERCENTAGE").value = "";
                    if (document.all("C.EIGHTH_NOMINEE_VID") != null)
                        document.all("C.EIGHTH_NOMINEE_VID").value = "";

                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PIN").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PHONE").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_FAX").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID").value = "";


                    document.all("C.EIGHTH_NOMINEE_NAME").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_IS_MINOR").disabled = true;
                    document.all("C.EIGHTH_NOMINEE_IS_MINOR").disabled = "disabled";
                    document.all("C.EIGHTH_NOMINEE_DOB").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_ADDRESS1").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_ADDRESS2").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_ADDRESS3").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_ADDRESS4").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_PIN").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_MOBILE_NO").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_PHONE_NO").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_FAX").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_EMAIL_ID").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_AADHAR").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_PAN").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_CLIENT_ID").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_BANK_ACCT_NO").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_BANK_ACCT_TYPE").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_BANK_CODE").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_BANK_NAME").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_RELATIONSHIP_CODE").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_SHARE_PERCENTAGE").readOnly = "readOnly";
                    if (document.all("C.EIGHTH_NOMINEE_VID") != null)
                        document.all("C.EIGHTH_NOMINEE_VID").readOnly = "readOnly";

                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";

                    document.all("C.EIGHTH_NOMINEE_PASSPORT").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_DRIVING_LICENSE").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_COUNTRY").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_STATE").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_PASSPORT").value = "";
                    document.all("C.EIGHTH_NOMINEE_DRIVING_LICENSE").value = "";
                    document.all("C.EIGHTH_NOMINEE_COUNTRY").value = "";
                    document.all("C.EIGHTH_NOMINEE_STATE").value = "";
                    document.all("C.EIGHTH_NOMINEE_ISDCODE").readOnly = "readOnly";
                    document.all("C.EIGHTH_NOMINEE_ISDCODE").value = "";
                    document.all("C.EIGHTH_NOMINEE_ISDCODE").disabled = "disabled";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_COUNTRY").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_COUNTRY").disabled = "disabled";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_STATE").value = "";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_STATE").disabled = "disabled";
                    //9TH NOMINEE
                    document.all("C.NINTH_NOMINEE_NAME").value = "";
                    document.all("C.NINTH_NOMINEE_IS_MINOR").check = false;
                    document.all("C.NINTH_NOMINEE_IS_MINOR").value = 'N';
                    document.all("C.NINTH_NOMINEE_DOB").value = "dd/mm/yyyy";
                    document.all("C.NINTH_NOMINEE_ADDRESS1").value = "";
                    document.all("C.NINTH_NOMINEE_ADDRESS2").value = "";
                    document.all("C.NINTH_NOMINEE_ADDRESS3").value = "";
                    document.all("C.NINTH_NOMINEE_ADDRESS4").value = "";
                    document.all("C.NINTH_NOMINEE_PIN").value = "";
                    document.all("C.NINTH_NOMINEE_MOBILE_NO").value = "";
                    document.all("C.NINTH_NOMINEE_PHONE_NO").value = "";
                    document.all("C.NINTH_NOMINEE_FAX").value = "";
                    document.all("C.NINTH_NOMINEE_EMAIL_ID").value = "";
                    document.all("C.NINTH_NOMINEE_AADHAR").value = "";
                    document.all("C.NINTH_NOMINEE_PAN").value = "";
                    document.all("C.NINTH_NOMINEE_CLIENT_ID").value = "";
                    document.all("C.NINTH_NOMINEE_BANK_ACCT_NO").value = "";
                    document.all("C.NINTH_NOMINEE_BANK_ACCT_TYPE").value = "";
                    document.all("C.NINTH_NOMINEE_BANK_CODE").value = "";
                    document.all("C.NINTH_NOMINEE_BANK_NAME").value = "";
                    document.all("C.NINTH_NOMINEE_RELATIONSHIP_CODE").value = "";
                    document.all("N.FIRST_THIRD_GUARDIAN_SAME_FLAG").value = 'N';
                    document.all("C.NINTH_NOMINEE_SHARE_PERCENTAGE").value = "";
                    if (document.all("C.NINTH_NOMINEE_VID") != null)
                        document.all("C.NINTH_NOMINEE_VID").value = "";

                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PIN").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PHONE").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_FAX").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID").value = "";


                    document.all("C.NINTH_NOMINEE_NAME").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_IS_MINOR").disabled = true;
                    document.all("C.NINTH_NOMINEE_IS_MINOR").disabled = "disabled";
                    document.all("C.NINTH_NOMINEE_DOB").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_ADDRESS1").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_ADDRESS2").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_ADDRESS3").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_ADDRESS4").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_PIN").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_MOBILE_NO").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_PHONE_NO").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_FAX").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_EMAIL_ID").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_AADHAR").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_PAN").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_CLIENT_ID").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_BANK_ACCT_NO").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_BANK_ACCT_TYPE").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_BANK_CODE").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_BANK_NAME").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_RELATIONSHIP_CODE").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_SHARE_PERCENTAGE").readOnly = "readOnly";
                    if (document.all("C.NINTH_NOMINEE_VID") != null)
                        document.all("C.NINTH_NOMINEE_VID").readOnly = "readOnly";

                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";

                    document.all("C.NINTH_NOMINEE_PASSPORT").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_DRIVING_LICENSE").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_COUNTRY").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_STATE").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_PASSPORT").value = "";
                    document.all("C.NINTH_NOMINEE_DRIVING_LICENSE").value = "";
                    document.all("C.NINTH_NOMINEE_COUNTRY").value = "";
                    document.all("C.NINTH_NOMINEE_STATE").value = "";
                    document.all("C.NINTH_NOMINEE_ISDCODE").readOnly = "readOnly";
                    document.all("C.NINTH_NOMINEE_ISDCODE").value = "";
                    document.all("C.NINTH_NOMINEE_ISDCODE").disabled = "disabled";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_COUNTRY").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_COUNTRY").disabled = "disabled";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_STATE").value = "";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_STATE").disabled = "disabled";
                    //10TH NOMINEE
                    document.all("C.TENTH_NOMINEE_NAME").value = "";
                    document.all("C.TENTH_NOMINEE_IS_MINOR").check = false;
                    document.all("C.TENTH_NOMINEE_IS_MINOR").value = 'N';
                    document.all("C.TENTH_NOMINEE_DOB").value = "dd/mm/yyyy";
                    document.all("C.TENTH_NOMINEE_ADDRESS1").value = "";
                    document.all("C.TENTH_NOMINEE_ADDRESS2").value = "";
                    document.all("C.TENTH_NOMINEE_ADDRESS3").value = "";
                    document.all("C.TENTH_NOMINEE_ADDRESS4").value = "";
                    document.all("C.TENTH_NOMINEE_PIN").value = "";
                    document.all("C.TENTH_NOMINEE_MOBILE_NO").value = "";
                    document.all("C.TENTH_NOMINEE_PHONE_NO").value = "";
                    document.all("C.TENTH_NOMINEE_FAX").value = "";
                    document.all("C.TENTH_NOMINEE_EMAIL_ID").value = "";
                    document.all("C.TENTH_NOMINEE_AADHAR").value = "";
                    document.all("C.TENTH_NOMINEE_PAN").value = "";
                    document.all("C.TENTH_NOMINEE_CLIENT_ID").value = "";
                    document.all("C.TENTH_NOMINEE_BANK_ACCT_NO").value = "";
                    document.all("C.TENTH_NOMINEE_BANK_ACCT_TYPE").value = "";
                    document.all("C.TENTH_NOMINEE_BANK_CODE").value = "";
                    document.all("C.TENTH_NOMINEE_BANK_NAME").value = "";
                    document.all("C.TENTH_NOMINEE_RELATIONSHIP_CODE").value = "";
                    document.all("N.FIRST_THIRD_GUARDIAN_SAME_FLAG").value = 'N';
                    document.all("C.TENTH_NOMINEE_SHARE_PERCENTAGE").value = "";
                    if (document.all("C.TENTH_NOMINEE_VID") != null)
                        document.all("C.TENTH_NOMINEE_VID").value = "";

                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PIN").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PHONE").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_FAX").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID").value = "";


                    document.all("C.TENTH_NOMINEE_NAME").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_IS_MINOR").disabled = true;
                    document.all("C.TENTH_NOMINEE_IS_MINOR").disabled = "disabled";
                    document.all("C.TENTH_NOMINEE_DOB").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_ADDRESS1").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_ADDRESS2").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_ADDRESS3").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_ADDRESS4").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_PIN").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_MOBILE_NO").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_PHONE_NO").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_FAX").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_EMAIL_ID").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_AADHAR").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_PAN").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_CLIENT_ID").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_BANK_ACCT_NO").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_BANK_ACCT_TYPE").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_BANK_CODE").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_BANK_NAME").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_RELATIONSHIP_CODE").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_SHARE_PERCENTAGE").readOnly = "readOnly";
                    if (document.all("C.TENTH_NOMINEE_VID") != null)
                        document.all("C.TENTH_NOMINEE_VID").readOnly = "readOnly";

                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";

                    document.all("C.TENTH_NOMINEE_PASSPORT").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_DRIVING_LICENSE").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_COUNTRY").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_STATE").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_PASSPORT").value = "";
                    document.all("C.TENTH_NOMINEE_DRIVING_LICENSE").value = "";
                    document.all("C.TENTH_NOMINEE_COUNTRY").value = "";
                    document.all("C.TENTH_NOMINEE_STATE").value = "";
                    document.all("C.TENTH_NOMINEE_ISDCODE").readOnly = "readOnly";
                    document.all("C.TENTH_NOMINEE_ISDCODE").value = "";
                    document.all("C.TENTH_NOMINEE_ISDCODE").disabled = "disabled";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_COUNTRY").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_COUNTRY").disabled = "disabled";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_STATE").value = "";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_STATE").disabled = "disabled";

                    //Name -: Nauman shaikh| 24 / 11 / 2025 | CIRCULAR Phase III of Revised and Revamped Nomination Facility END

				}
			}
		    //Added By Chandani
			if (mNomineeGuardianIndicator == "N")
			{
			    document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").disabled = false;

			    document.all("O.NOMINEE_MINOR_INDICATOR").readonly = false;
			    document.all("O.NOMINEE_MINOR_INDICATOR").checked = true;
			    document.all("DUMMY_O.NEGATIVE_NOMINATION_FLAG").checked = false;
			    document.all("O.NEGATIVE_NOMINATION_FLAG").checked = false;
			    document.all("O.NOMINEE_GUARDIAN_INDICATOR").readOnly = false;
			    document.all("O.NEGATIVE_NOMINATION_FLAG").checked = false;
			    document.all("O.NOMINEE_GUARDIAN_NAME").readOnly = false;
			    document.all("O.NOMINEE_GUARDIAN_ADDRESS_1").readOnly = false;
			    document.all("O.NOMINEE_GUARDIAN_ADDRESS_2").readOnly = false;
			    document.all("O.NOMINEE_GUARDIAN_ADDRESS_3").readOnly = false;
			    document.all("O.NOMINEE_GUARDIAN_ADDRESS_4").readOnly = false;
			  //  document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").disabled = "disabled";
			    document.all("O.MINOR_NOMINEE_DOB").readOnly = false;
			    document.all("O.NOMINEE_GUARDIAN_PIN").readOnly = false;
			
			    document.all("N.FIRST_NOMINEE_MOBILE_NO").readOnly = false;
			    document.all("N.FIRST_NOMINEE_PHONE_NO").readOnly = false;
			    document.all("N.FIRST_NOMINEE_FAX").readOnly = false;
			    document.all("N.FIRST_NOMINEE_EMAIL_ID").readOnly = false;
                document.all("N.FIRST_NOMINEE_AADHAR").readOnly = false;
                if (document.all("N.FIRST_NOMINEE_VID") != null) 
                    document.all("N.FIRST_NOMINEE_VID").readOnly = false;
			    document.all("N.FIRST_NOMINEE_PAN").readOnly = false;
			    document.all("N.FIRST_NOMINEE_CLIENT_ID").readOnly = false;
			    document.all("N.FIRST_NOMINEE_BANK_ACCT_NO").readOnly = false;
			    document.all("N.FIRST_NOMINEE_BANK_ACCT_TYPE").readOnly = false;
			    document.all("N.FIRST_NOMINEE_BANK_CODE").readOnly = false;
			    document.all("N.FIRST_NOMINEE_BANK_NAME").readOnly = false;
			    document.all("N.RELATIONSHIP_CODE").readOnly = false;
			    document.all("N.FIRST_NOMINEE_SHARE_PERCENTAGE").readOnly = false;
			    document.all("N.SHARE_PERCENTAGE_EQUALITY_FLAG").disabled = false;
                // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                document.all("O.GUARDIAN_AADHAR_NUMBER").readOnly = "readOnly";
                document.all("O.GUARDIAN_COUNTRY").readOnly = "readOnly";
                document.all("O.GUARDIAN_STATE").readOnly = "readOnly";
			    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end
			    if (!document.all("O.NOMINEE_MINOR_INDICATOR").checked)
			    {
			        
			        document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
			        document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
			        document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
			        document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
			        document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
			        document.all("N.MINOR_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
			        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
			        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
			        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
			        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
			        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    document.all("N.FIRST_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
			    }
			    else
			    {
			       
			        document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").readOnly = false;
			        document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR1").readOnly = false;
			        document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR2").readOnly = false;
			        document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR3").readOnly = false;
			        document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR4").readOnly = false;
			        document.all("N.MINOR_NOMINEE_GUARDIAN_PIN").readOnly = false;
			        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE").readOnly = false;
			        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PHONE").readOnly = false;
			        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_FAX").readOnly = false;
			        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL").readOnly = false;
			        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR").readOnly = false;
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PAN").readOnly = false;
                    if (document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_COUNTRY").readOnly = false;
                    document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_STATE").readOnly = false;
                    document.all("N.FIRST_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
			    }

			    document.all("N.SECOND_NOMINEE_NAME").readOnly = false;
			    document.all("N.SECOND_NOMINEE_DOB").readOnly = false;
			    document.all("N.SECOND_NOMINEE_ADDRESS1").readOnly = false;
			    document.all("N.SECOND_NOMINEE_ADDRESS2").readOnly = false;
			    document.all("N.SECOND_NOMINEE_ADDRESS3").readOnly = false;
			    document.all("N.SECOND_NOMINEE_ADDRESS4").readOnly = false;
			    document.all("N.SECOND_NOMINEE_PIN").readOnly = false;
			    document.all("N.SECOND_NOMINEE_MOBILE_NO").readOnly = false;
			    document.all("N.SECOND_NOMINEE_PHONE_NO").readOnly = false;
			    document.all("N.SECOND_NOMINEE_FAX").readOnly = false;
			    document.all("N.SECOND_NOMINEE_EMAIL_ID").readOnly = false;
			    document.all("N.SECOND_NOMINEE_AADHAR").readOnly = false;
			    document.all("N.SECOND_NOMINEE_PAN").readOnly = false;
			    document.all("N.SECOND_NOMINEE_CLIENT_ID").readOnly = false;
			    document.all("N.SECOND_NOMINEE_BANK_ACCT_NO").readOnly = false;
			    document.all("N.SECOND_NOMINEE_BANK_ACCT_TYPE").readOnly = false;
			    document.all("N.SECOND_NOMINEE_BANK_CODE").readOnly = false;
			    document.all("N.SECOND_NOMINEE_BANK_NAME").readOnly = false;
			    document.all("N.SECOND_NOMINEE_RELATIONSHIP_CODE").readOnly = false;
			    document.all("N.FIRST_SECOND_GUARDIAN_SAME_FLAG").disabled = false;
			    document.all("N.SECOND_NOMINEE_SHARE_PERCENTAGE").readOnly = false;
                if (document.all("N.SECOND_NOMINEE_VID") != null) 
                    document.all("N.SECOND_NOMINEE_VID").readOnly = false;

			    if(!document.all("N.SECOND_NOMINEE_IS_MINOR").checked)
			    {
			       
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94  
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    document.all("N.SECOND_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = "readOnly"; 
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
			    }
			    else {
			   
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_NAME").readOnly = false;
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1").readOnly = false;
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2").readOnly = false;
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3").readOnly = false;
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4").readOnly = false;
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PIN").readOnly = false;
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE").readOnly = false;
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PHONE").readOnly = false;
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_FAX").readOnly = false;
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL").readOnly = false;
			        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR").readOnly = false;
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PAN").readOnly = false;
                    if (document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_COUNTRY").readOnly = false;
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_STATE").readOnly = false;
                    document.all("N.SECOND_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = false;
                   // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
			    }
			    document.all("N.THIRD_NOMINEE_NAME").readOnly = false;
			    document.all("N.THIRD_NOMINEE_DOB").readOnly = false;
			    document.all("N.THIRD_NOMINEE_ADDRESS1").readOnly = false;
			    document.all("N.THIRD_NOMINEE_ADDRESS2").readOnly = false;
			    document.all("N.THIRD_NOMINEE_ADDRESS3").readOnly = false;
			    document.all("N.THIRD_NOMINEE_ADDRESS4").readOnly = false;
			    document.all("N.THIRD_NOMINEE_PIN").readOnly = false;
			    document.all("N.THIRD_NOMINEE_MOBILE_NO").readOnly = false;
			    document.all("N.THIRD_NOMINEE_PHONE_NO").readOnly = false;
			    document.all("N.THIRD_NOMINEE_FAX").readOnly = false;
			    document.all("N.THIRD_NOMINEE_EMAIL_ID").readOnly = false;
			    document.all("N.THIRD_NOMINEE_AADHAR").readOnly = false;
			    document.all("N.THIRD_NOMINEE_PAN").readOnly = false;
			    document.all("N.THIRD_NOMINEE_CLIENT_ID").readOnly = false;
			    document.all("N.THIRD_NOMINEE_BANK_ACCT_NO").readOnly = false;
			    document.all("N.THIRD_NOMINEE_BANK_ACCT_TYPE").readOnly = false;
			    document.all("N.THIRD_NOMINEE_BANK_CODE").readOnly = false;
			    document.all("N.THIRD_NOMINEE_BANK_NAME").readOnly = false;
			    document.all("N.THIRD_NOMINEE_RELATIONSHIP_CODE").readOnly = false;
			    document.all("N.FIRST_THIRD_GUARDIAN_SAME_FLAG").disabled = false;
                document.all("N.THIRD_NOMINEE_SHARE_PERCENTAGE").readOnly = false;
                if (document.all("N.THIRD_NOMINEE_VID") != null) 
                    document.all("N.THIRD_NOMINEE_VID").readOnly = false;

			    if(!document.all("N.THIRD_NOMINEE_IS_MINOR").checked)
			    {
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    document.all("N.THIRD_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
			    }
			    else
			    {
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_NAME").readOnly = false;
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1").readOnly = false;
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2").readOnly = false;
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3").readOnly = false;
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4").readOnly = false;
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PIN").readOnly = false;
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE").readOnly = false;
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PHONE").readOnly = false;
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_FAX").readOnly = false;
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL").readOnly = false;
			        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR").readOnly = false;
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PAN").readOnly = false;
                    if (document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_COUNTRY").readOnly = false;
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_STATE").readOnly = false;
                    document.all("N.THIRD_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                //4TH NOMINEE
                document.all("C.FOURTH_NOMINEE_NAME").readOnly = false;
                document.all("C.FOURTH_NOMINEE_DOB").readOnly = false;
                document.all("C.FOURTH_NOMINEE_ADDRESS1").readOnly = false;
                document.all("C.FOURTH_NOMINEE_ADDRESS2").readOnly = false;
                document.all("C.FOURTH_NOMINEE_ADDRESS3").readOnly = false;
                document.all("C.FOURTH_NOMINEE_ADDRESS4").readOnly = false;
                document.all("C.FOURTH_NOMINEE_PIN").readOnly = false;
                document.all("C.FOURTH_NOMINEE_MOBILE_NO").readOnly = false;
                document.all("C.FOURTH_NOMINEE_PHONE_NO").readOnly = false;
                document.all("C.FOURTH_NOMINEE_FAX").readOnly = false;
                document.all("C.FOURTH_NOMINEE_EMAIL_ID").readOnly = false;
                document.all("C.FOURTH_NOMINEE_AADHAR").readOnly = false;
                document.all("C.FOURTH_NOMINEE_PAN").readOnly = false;
                document.all("C.FOURTH_NOMINEE_CLIENT_ID").readOnly = false;
                document.all("C.FOURTH_NOMINEE_BANK_ACCT_NO").readOnly = false;
                document.all("C.FOURTH_NOMINEE_BANK_ACCT_TYPE").readOnly = false;
                document.all("C.FOURTH_NOMINEE_BANK_CODE").readOnly = false;
                document.all("C.FOURTH_NOMINEE_BANK_NAME").readOnly = false;
                document.all("C.FOURTH_NOMINEE_RELATIONSHIP_CODE").readOnly = false; 
                document.all("C.FOURTH_NOMINEE_SHARE_PERCENTAGE").readOnly = false;
                if (document.all("C.FOURTH_NOMINEE_VID") != null)
                    document.all("C.FOURTH_NOMINEE_VID").readOnly = false;

                if (!document.all("C.FOURTH_NOMINEE_IS_MINOR").checked) {
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    //document.all("C.FOURTH_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                else {
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_NAME").readOnly = false;
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR1").readOnly = false;
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR2").readOnly = false;
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR3").readOnly = false;
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR4").readOnly = false;
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PIN").readOnly = false;
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_MOBILE").readOnly = false;
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PHONE").readOnly = false;
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_FAX").readOnly = false;
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_EMAIL").readOnly = false;
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_AADHAR").readOnly = false;
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PAN").readOnly = false;
                    if (document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = false;
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_STATE").readOnly = false;
                    //document.all("C.FOURTH_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
               //5TH NOMINEE
                document.all("C.FIFTH_NOMINEE_NAME").readOnly = false;
                document.all("C.FIFTH_NOMINEE_DOB").readOnly = false;
                document.all("C.FIFTH_NOMINEE_ADDRESS1").readOnly = false;
                document.all("C.FIFTH_NOMINEE_ADDRESS2").readOnly = false;
                document.all("C.FIFTH_NOMINEE_ADDRESS3").readOnly = false;
                document.all("C.FIFTH_NOMINEE_ADDRESS4").readOnly = false;
                document.all("C.FIFTH_NOMINEE_PIN").readOnly = false;
                document.all("C.FIFTH_NOMINEE_MOBILE_NO").readOnly = false;
                document.all("C.FIFTH_NOMINEE_PHONE_NO").readOnly = false;
                document.all("C.FIFTH_NOMINEE_FAX").readOnly = false;
                document.all("C.FIFTH_NOMINEE_EMAIL_ID").readOnly = false;
                document.all("C.FIFTH_NOMINEE_AADHAR").readOnly = false;
                document.all("C.FIFTH_NOMINEE_PAN").readOnly = false;
                document.all("C.FIFTH_NOMINEE_CLIENT_ID").readOnly = false;
                document.all("C.FIFTH_NOMINEE_BANK_ACCT_NO").readOnly = false;
                document.all("C.FIFTH_NOMINEE_BANK_ACCT_TYPE").readOnly = false;
                document.all("C.FIFTH_NOMINEE_BANK_CODE").readOnly = false;
                document.all("C.FIFTH_NOMINEE_BANK_NAME").readOnly = false;
                document.all("C.FIFTH_NOMINEE_RELATIONSHIP_CODE").readOnly = false;
                document.all("C.FIFTH_NOMINEE_SHARE_PERCENTAGE").readOnly = false;
                if (document.all("C.FIFTH_NOMINEE_VID") != null)
                    document.all("C.FIFTH_NOMINEE_VID").readOnly = false;

                if (!document.all("C.FIFTH_NOMINEE_IS_MINOR").checked) {
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    //document.all("C.FIFTH_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                else {
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_NAME").readOnly = false;
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR1").readOnly = false;
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR2").readOnly = false;
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR3").readOnly = false;
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR4").readOnly = false;
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PIN").readOnly = false;
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_MOBILE").readOnly = false;
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PHONE").readOnly = false;
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_FAX").readOnly = false;
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_EMAIL").readOnly = false;
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_AADHAR").readOnly = false;
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PAN").readOnly = false;
                    if (document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = false;
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_STATE").readOnly = false;
                    //document.all("C.FIFTH_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                //6TH NOMINEE
                document.all("C.SIXTH_NOMINEE_NAME").readOnly = false;
                document.all("C.SIXTH_NOMINEE_DOB").readOnly = false;
                document.all("C.SIXTH_NOMINEE_ADDRESS1").readOnly = false;
                document.all("C.SIXTH_NOMINEE_ADDRESS2").readOnly = false;
                document.all("C.SIXTH_NOMINEE_ADDRESS3").readOnly = false;
                document.all("C.SIXTH_NOMINEE_ADDRESS4").readOnly = false;
                document.all("C.SIXTH_NOMINEE_PIN").readOnly = false;
                document.all("C.SIXTH_NOMINEE_MOBILE_NO").readOnly = false;
                document.all("C.SIXTH_NOMINEE_PHONE_NO").readOnly = false;
                document.all("C.SIXTH_NOMINEE_FAX").readOnly = false;
                document.all("C.SIXTH_NOMINEE_EMAIL_ID").readOnly = false;
                document.all("C.SIXTH_NOMINEE_AADHAR").readOnly = false;
                document.all("C.SIXTH_NOMINEE_PAN").readOnly = false;
                document.all("C.SIXTH_NOMINEE_CLIENT_ID").readOnly = false;
                document.all("C.SIXTH_NOMINEE_BANK_ACCT_NO").readOnly = false;
                document.all("C.SIXTH_NOMINEE_BANK_ACCT_TYPE").readOnly = false;
                document.all("C.SIXTH_NOMINEE_BANK_CODE").readOnly = false;
                document.all("C.SIXTH_NOMINEE_BANK_NAME").readOnly = false;
                document.all("C.SIXTH_NOMINEE_RELATIONSHIP_CODE").readOnly = false;
                document.all("C.SIXTH_NOMINEE_SHARE_PERCENTAGE").readOnly = false;
                if (document.all("C.SIXTH_NOMINEE_VID") != null)
                    document.all("C.SIXTH_NOMINEE_VID").readOnly = false;

                if (!document.all("C.SIXTH_NOMINEE_IS_MINOR").checked) {
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    //document.all("C.SIXTH_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                else {
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_NAME").readOnly = false;
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR1").readOnly = false;
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR2").readOnly = false;
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR3").readOnly = false;
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR4").readOnly = false;
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PIN").readOnly = false;
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_MOBILE").readOnly = false;
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PHONE").readOnly = false;
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_FAX").readOnly = false;
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_EMAIL").readOnly = false;
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_AADHAR").readOnly = false;
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PAN").readOnly = false;
                    if (document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = false;
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_STATE").readOnly = false;
                    //document.all("C.SIXTH_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                //7TH  NOMINEE
                document.all("C.SEVENTH_NOMINEE_NAME").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_DOB").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_ADDRESS1").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_ADDRESS2").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_ADDRESS3").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_ADDRESS4").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_PIN").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_MOBILE_NO").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_PHONE_NO").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_FAX").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_EMAIL_ID").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_AADHAR").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_PAN").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_CLIENT_ID").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_BANK_ACCT_NO").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_BANK_ACCT_TYPE").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_BANK_CODE").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_BANK_NAME").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_RELATIONSHIP_CODE").readOnly = false;
                document.all("C.SEVENTH_NOMINEE_SHARE_PERCENTAGE").readOnly = false;
                if (document.all("C.SEVENTH_NOMINEE_VID") != null)
                    document.all("C.SEVENTH_NOMINEE_VID").readOnly = false;

                if (!document.all("C.SEVENTH_NOMINEE_IS_MINOR").checked) {
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    //document.all("C.SEVENTH_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                else {
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_NAME").readOnly = false;
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR1").readOnly = false;
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR2").readOnly = false;
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR3").readOnly = false;
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR4").readOnly = false;
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PIN").readOnly = false;
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_MOBILE").readOnly = false;
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PHONE").readOnly = false;
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_FAX").readOnly = false;
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_EMAIL").readOnly = false;
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_AADHAR").readOnly = false;
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PAN").readOnly = false;
                    if (document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = false;
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_STATE").readOnly = false;
                    //document.all("C.SEVENTH_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                //8TH NOMINEE
                document.all("C.EIGHTH_NOMINEE_NAME").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_DOB").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_ADDRESS1").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_ADDRESS2").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_ADDRESS3").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_ADDRESS4").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_PIN").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_MOBILE_NO").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_PHONE_NO").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_FAX").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_EMAIL_ID").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_AADHAR").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_PAN").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_CLIENT_ID").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_BANK_ACCT_NO").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_BANK_ACCT_TYPE").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_BANK_CODE").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_BANK_NAME").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_RELATIONSHIP_CODE").readOnly = false;
                document.all("C.EIGHTH_NOMINEE_SHARE_PERCENTAGE").readOnly = false;
                if (document.all("C.EIGHTH_NOMINEE_VID") != null)
                    document.all("C.EIGHTH_NOMINEE_VID").readOnly = false;

                if (!document.all("C.EIGHTH_NOMINEE_IS_MINOR").checked) {
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    //document.all("C.EIGHTH_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                else {
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_NAME").readOnly = false;
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR1").readOnly = false;
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR2").readOnly = false;
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR3").readOnly = false;
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR4").readOnly = false;
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PIN").readOnly = false;
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_MOBILE").readOnly = false;
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PHONE").readOnly = false;
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_FAX").readOnly = false;
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_EMAIL").readOnly = false;
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_AADHAR").readOnly = false;
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PAN").readOnly = false;
                    if (document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = false;
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_STATE").readOnly = false;
                    //document.all("C.EIGHTH_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                //9TH NOMINEE
                document.all("C.NINTH_NOMINEE_NAME").readOnly = false;
                document.all("C.NINTH_NOMINEE_DOB").readOnly = false;
                document.all("C.NINTH_NOMINEE_ADDRESS1").readOnly = false;
                document.all("C.NINTH_NOMINEE_ADDRESS2").readOnly = false;
                document.all("C.NINTH_NOMINEE_ADDRESS3").readOnly = false;
                document.all("C.NINTH_NOMINEE_ADDRESS4").readOnly = false;
                document.all("C.NINTH_NOMINEE_PIN").readOnly = false;
                document.all("C.NINTH_NOMINEE_MOBILE_NO").readOnly = false;
                document.all("C.NINTH_NOMINEE_PHONE_NO").readOnly = false;
                document.all("C.NINTH_NOMINEE_FAX").readOnly = false;
                document.all("C.NINTH_NOMINEE_EMAIL_ID").readOnly = false;
                document.all("C.NINTH_NOMINEE_AADHAR").readOnly = false;
                document.all("C.NINTH_NOMINEE_PAN").readOnly = false;
                document.all("C.NINTH_NOMINEE_CLIENT_ID").readOnly = false;
                document.all("C.NINTH_NOMINEE_BANK_ACCT_NO").readOnly = false;
                document.all("C.NINTH_NOMINEE_BANK_ACCT_TYPE").readOnly = false;
                document.all("C.NINTH_NOMINEE_BANK_CODE").readOnly = false;
                document.all("C.NINTH_NOMINEE_BANK_NAME").readOnly = false;
                document.all("C.NINTH_NOMINEE_RELATIONSHIP_CODE").readOnly = false;
                document.all("C.NINTH_NOMINEE_SHARE_PERCENTAGE").readOnly = false;
                if (document.all("C.NINTH_NOMINEE_VID") != null)
                    document.all("C.NINTH_NOMINEE_VID").readOnly = false;

                if (!document.all("C.NINTH_NOMINEE_IS_MINOR").checked) {
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    //document.all("C.NINTH_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                else {
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_NAME").readOnly = false;
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR1").readOnly = false;
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR2").readOnly = false;
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR3").readOnly = false;
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR4").readOnly = false;
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PIN").readOnly = false;
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_MOBILE").readOnly = false;
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PHONE").readOnly = false;
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_FAX").readOnly = false;
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_EMAIL").readOnly = false;
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_AADHAR").readOnly = false;
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PAN").readOnly = false;
                    if (document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = false;
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_STATE").readOnly = false;
                    //document.all("C.NINTH_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                //10TH NOMINEE
                document.all("C.TENTH_NOMINEE_NAME").readOnly = false;
                document.all("C.TENTH_NOMINEE_DOB").readOnly = false;
                document.all("C.TENTH_NOMINEE_ADDRESS1").readOnly = false;
                document.all("C.TENTH_NOMINEE_ADDRESS2").readOnly = false;
                document.all("C.TENTH_NOMINEE_ADDRESS3").readOnly = false;
                document.all("C.TENTH_NOMINEE_ADDRESS4").readOnly = false;
                document.all("C.TENTH_NOMINEE_PIN").readOnly = false;
                document.all("C.TENTH_NOMINEE_MOBILE_NO").readOnly = false;
                document.all("C.TENTH_NOMINEE_PHONE_NO").readOnly = false;
                document.all("C.TENTH_NOMINEE_FAX").readOnly = false;
                document.all("C.TENTH_NOMINEE_EMAIL_ID").readOnly = false;
                document.all("C.TENTH_NOMINEE_AADHAR").readOnly = false;
                document.all("C.TENTH_NOMINEE_PAN").readOnly = false;
                document.all("C.TENTH_NOMINEE_CLIENT_ID").readOnly = false;
                document.all("C.TENTH_NOMINEE_BANK_ACCT_NO").readOnly = false;
                document.all("C.TENTH_NOMINEE_BANK_ACCT_TYPE").readOnly = false;
                document.all("C.TENTH_NOMINEE_BANK_CODE").readOnly = false;
                document.all("C.TENTH_NOMINEE_BANK_NAME").readOnly = false;
                document.all("C.TENTH_NOMINEE_RELATIONSHIP_CODE").readOnly = false;
                document.all("C.TENTH_NOMINEE_SHARE_PERCENTAGE").readOnly = false;
                if (document.all("C.TENTH_NOMINEE_VID") != null)
                    document.all("C.TENTH_NOMINEE_VID").readOnly = false;

                if (!document.all("C.TENTH_NOMINEE_IS_MINOR").checked) {
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_MOBILE").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PHONE").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_FAX").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_EMAIL").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_AADHAR").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PAN").readOnly = "readOnly";
                    if (document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = "readOnly";
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_STATE").readOnly = "readOnly";
                    //document.all("C.TENTH_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = "readOnly";
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                else {
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_NAME").readOnly = false;
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR1").readOnly = false;
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR2").readOnly = false;
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR3").readOnly = false;
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR4").readOnly = false;
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PIN").readOnly = false;
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_MOBILE").readOnly = false;
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PHONE").readOnly = false;
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_FAX").readOnly = false;
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_EMAIL").readOnly = false;
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_AADHAR").readOnly = false;
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PAN").readOnly = false;
                    if (document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID") != null)
                        document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_COUNTRY").readOnly = false;
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_STATE").readOnly = false;
                    //document.all("C.TENTH_MINOR_NOMINEE_GUARDIAN_ISDCODE").readOnly = false;
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
			}
            //End
		    //if(mNomineeGuardianIndicator == "N")
			if(mNomineeGuardianIndicator == "G")
			{
				//document.all("O.NEGATIVE_NOMINATION_FLAG").disabled="disabled"; 
				document.all("O.NOMINEE_GUARDIAN_INDICATOR").readOnly=false;
				document.all("O.NOMINEE_GUARDIAN_NAME").readOnly=false;
				document.all("O.NOMINEE_GUARDIAN_ADDRESS_1").readOnly=false;
				document.all("O.NOMINEE_GUARDIAN_ADDRESS_2").readOnly=false;
				document.all("O.NOMINEE_GUARDIAN_ADDRESS_3").readOnly=false;
				document.all("O.NOMINEE_GUARDIAN_ADDRESS_4").readOnly=false;
				document.all("O.NOMINEE_GUARDIAN_PIN").readOnly = false;
			  
				document.all("DUMMY_O.NEGATIVE_NOMINATION_FLAG").checked=false;
				document.all("O.NEGATIVE_NOMINATION_FLAG").checked = false;
                // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
                document.all("O.GUARDIAN_AADHAR_NUMBER").readOnly = false;
                document.all("O.GUARDIAN_COUNTRY").readOnly = false;
                document.all("O.GUARDIAN_STATE").readOnly = false;
                // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end
			    // Below code Commented By Chandani 
                /*
				if(mNomineeGuardianIndicator == "N")
				{
					document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").disabled=false;
					document.all("O.MINOR_NOMINEE_DOB").readOnly=false;
					//document.all("O.NOMINEE_MINOR_INDICATOR").disabled=false;
					document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").readOnly=false;
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR1").readOnly=false;
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR2").readOnly=false;
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR3").readOnly=false;
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR4").readOnly=false;
					document.all("N.MINOR_NOMINEE_GUARDIAN_PIN").readOnly = false;
				 
					//SBI CAP
					document.getElementById("DUMMY_O.MINOR_HOLDER_NOMINEE_INDICATOR").checked =false;
					document.getElementById("DUMMY_O.MINOR_HOLDER_NOMINEE_INDICATOR").disabled="disabled";
					chkMinorHldrNominee_onclick('Onload');
					
					if(document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").checked == false)
					{
						document.all("O.MINOR_NOMINEE_DOB").readOnly="readOnly";
						//document.all("O.NOMINEE_MINOR_INDICATOR").disabled="disabled";
						document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").disabled="disabled";
						document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR1").disabled="disabled";
						document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR2").disabled="disabled";
						document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR3").disabled="disabled";
						document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR4").disabled="disabled";
						document.all("N.MINOR_NOMINEE_GUARDIAN_PIN").disabled = "disabled";
						
					}
				}*/
			//	else
			//	{
					document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").disabled="disabled";
					document.all("O.MINOR_NOMINEE_DOB").readOnly="readOnly";
					//document.all("O.NOMINEE_MINOR_INDICATOR").disabled="disabled";
					document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").disabled="disabled";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR1").disabled="disabled";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR2").disabled="disabled";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR3").disabled="disabled";
					document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR4").disabled="disabled";
					document.all("N.MINOR_NOMINEE_GUARDIAN_PIN").disabled = "disabled";
				
					chkMinorHldrNominee_onclick('Onload');
				//}
			}
		}
		
		function getGenericMask(sMaskingType)
		{
			var sGenericMask = "";
			switch(sMaskingType)
			{
                /*Name-: Nauman shaikh|16/04/2025|IDFC  add AMOUNT to used decimal value in textbox*/
				case "PHONE": sGenericMask = "\\\\!#$%^&*\\';:{}<>[]?+=|\""; break;
				case "EMAIL": sGenericMask = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\""; break;
				case "SHORT_NAME": sGenericMask = "STRING"; sGenericMask = "!#$%*{}\\\<>[]=;:\""; break;
				case "ADDRESS": sGenericMask = "STRING"; sGenericMask = "!#$%*{}\\\<>[]=;:\""; break;
				case "ACCOUNT_NUMBER": sGenericMask = "STRING"; sGenericMask = "`!#$%&;:~*^()+_-[]/\{}\\<>,.=?@"; break;
				case "BUSINESS": sGenericMask = "STRING"; sGenericMask = "`\\'!#$%&:~*^()+_-[]/\{}\\<>|.=?@"; break;
				case "REFERENCE": sGenericMask = "NUMBER"; sGenericMask = "!*@{}.[]:-#$%^"; break;
                case "AMOUNT": sGenericMask = "AMOUNT"; sGenericMask = "/^-?\d*(\.\d+)?$/"; break;
				default: sGenericMask = "STRING"; sGenericMask = "!#$%*{}\\\<>[]=;:\""; break;
			}
			return sGenericMask;
		}
		function populatelstAccntType(Field)
		{			
            
            if (document.all(Field) == null) return;
			
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
			if(!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml))
			{
				var Err = "XML string incorrect";
				alert(Err);
			}
			else
			{
				var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master");
				for(var i=0; i < nodes.length; i++)
				{
					newoption = document.createElement("OPTION");
					newoption.text = nodes.item(i).childNodes.item(1).text;
					newoption.value = nodes.item(i).childNodes.item(0).text;
                    document.getElementById(Field).add(newoption);
				}
				lstAccntType_onchange();
                if (document.all("hdntype").value != "")
                    document.all("OLD_B.BENEFICIARY_TYPE_CODE").innerText = document.all("hdntype").value;
                if (document.all("hdnsubtype").value != "")
                    document.all("OLD_B.BENEFICIARY_SUBTYPE_CODE").innerText = document.all("hdnsubtype").value;
                if (document.all("hdntype_new").value != "")
                    document.getElementById(Field).value   = document.all("hdntype_new").value;
               
			}
		}
		function lstAccntType_onchange()
		{		
            if (document.getElementById("B.BENEFICIARY_TYPE_CODE")) {
            var lstElement = document.getElementById("B.BENEFICIARY_TYPE_CODE");
			var selectedItem = lstElement.value;			
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
            var OptionSize = document.getElementById("B.BENEFICIARY_SUBTYPE_CODE").options.length-1;
			
			// remove all items 
			for (var i= OptionSize; i>=0; i--)		  
                document.getElementById("B.BENEFICIARY_SUBTYPE_CODE").remove(i);			

                if (!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml)) {
				var Err = "XML string incorrect ";
				alert(Err);		
			}
                else {
				var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master/beneficiary_subType_master");						
                var listsize = document.getElementById("B.BENEFICIARY_SUBTYPE_CODE").options.length-1
						
                    for (var i = 0; i < nodes.length; i++) {
                        if (nodes.item(i).childNodes.item(0).text == selectedItem) {
						newoption = document.createElement("OPTION");			
						newoption.text = nodes.item(i).childNodes.item(2).text ;			
						newoption.value = nodes.item(i).childNodes.item(1).text;										
                        document.getElementById("B.BENEFICIARY_SUBTYPE_CODE").add(newoption);				
					}			
					}			
				}
            if (document.all("hdnsubtype_new").value != "")
                document.all("B.BENEFICIARY_SUBTYPE_CODE").value  = document.all("hdnsubtype_new").value;
			}	
		}

        //Circular 163
        function ShowINTIMATIONDATE() 
        {
            var ReasonCode = document.all("ddlReasonCode").value;
            if (ReasonCode == "04") {
                document.all("txtDateofIntimationtoBO").disabled = false;
            }
            else {
                document.all("txtDateofIntimationtoBO").disabled = true;
            }
         }

		function ValidateShowDetails()
		{
			// Check if client id is present
			ele = document.getElementById("txtClientId");
			if(ele.value == "" || ele.value.length != 8)
			{
				alert("Please Enter Client Id");
				ele.focus();
				return false;
			}
			
			// Check if user has selected at least one modification type
			var iCnt = 0;
            var isAccountClosureSelected = false;
            var isNomineeSelected = false;
			var chkBoxList = document.getElementsByName("chkModificationFor");
			for (var i=0;i<chkBoxList.length; i++) 
			{
				if(chkBoxList[i].checked == true)
				{
					iCnt++;
					if(chkBoxList[i].value == "32768")
                        isAccountClosureSelected = true;
                    if (chkBoxList[i].value == "256")
                        isNomineeSelected = true;
				}
			}

			if(iCnt==0)
			{
				alert("Select atleast one modification type");
				return false;
			}

			if(isAccountClosureSelected && iCnt > 1)
			{
				alert("Account Closure can only be selected independently. Please select Account Closure alone.");
				return false;
            }
            if (document.all("hdnBENEFICIARY_TYPE_CODE").value == '16' && isNomineeSelected == true) {
                alert("Nominee is not allowed for type HUF.");
                return false;
            }
						
			document.getElementById("pnlMain").disabled = false;
			document.getElementById("tblTabs").disabled = false;
			
			return true;
		}
		
		function fnCheckBoxSelection(ctrlName,CheckedFlag,CheckOnLoad)
		{
            var NOMINEEPHASE3 = getKeyValueSetting('UDIFFDPM_SUPPORT_NOMINEEPHASE3', 'NSDL');
			//alert(ctrlName);
			var flag = (CheckedFlag == true) ? "Y" : "N";
			document.all(ctrlName).value = flag;
			document.all(ctrlName).title = flag;
			document.all(ctrlName).style["display"] = "none";

			if (ctrlName === "N.SHARE_PERCENTAGE_EQUALITY_FLAG")
			{
			    if (CheckedFlag == true) {
			        document.all("N.FIRST_NOMINEE_SHARE_PERCENTAGE").value = "";
			        document.all("N.SECOND_NOMINEE_SHARE_PERCENTAGE").value = "";
			        document.all("N.THIRD_NOMINEE_SHARE_PERCENTAGE").value = "";
			        document.all("N.FIRST_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
			        document.all("N.SECOND_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    document.all("N.THIRD_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    if(NOMINEEPHASE3 == 'Y')
                    {
                    document.all("C.FOURTH_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    document.all("C.FIFTH_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    document.all("C.SIXTH_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    document.all("C.SEVENTH_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    document.all("C.EIGHTH_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    document.all("C.NINTH_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    document.all("C.TENTH_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
			    }
			    }
			    else {
			        document.all("N.FIRST_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
			        document.all("N.SECOND_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    document.all("N.THIRD_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    if(NOMINEEPHASE3 == 'Y')
                    {
                    document.all("C.FOURTH_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    document.all("C.FIFTH_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    document.all("C.SIXTH_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    document.all("C.SEVENTH_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    document.all("C.EIGHTH_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    document.all("C.NINTH_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    document.all("C.TENTH_NOMINEE_SHARE_PERCENTAGE").disabled = CheckedFlag;
                    }
			    }
			}
			if (ctrlName === "N.FIRST_THIRD_GUARDIAN_SAME_FLAG") {
			    FirsttoThirdGurdianCopyClear(CheckedFlag, CheckOnLoad);
			}
			if (ctrlName === "N.FIRST_SECOND_GUARDIAN_SAME_FLAG") {
			    FirsttoSecondGurdianCopyClear(CheckedFlag, CheckOnLoad);			    
			}
			if (ctrlName === "N.THIRD_NOMINEE_IS_MINOR") {
			    IsMinorTHIRDEnableDisable(CheckedFlag);
			}
			if (ctrlName === "N.SECOND_NOMINEE_IS_MINOR") {
			    IsMinorSECONDEnableDisable(CheckedFlag);
            }
            if (ctrlName === "O.FIRST_HOLDER_SMS_FLAG") {
                IsFirstHolderSMSFlagEnableDisable(CheckedFlag);
            }
            if(NOMINEEPHASE3 == 'Y')
            {
            if (ctrlName === "C.FOURTH_NOMINEE_IS_MINOR") {
                IsMinorFOURTHEnableDisable(CheckedFlag);
            }
            if (ctrlName === "C.FIFTH_NOMINEE_IS_MINOR") {
                IsMinorFIFTHEnableDisable(CheckedFlag);
            }
            if (ctrlName === "C.SIXTH_NOMINEE_IS_MINOR") {
                IsMinorSIXTHEnableDisable(CheckedFlag);
            }
            if (ctrlName === "C.SEVENTH_NOMINEE_IS_MINOR") {
                IsMinorSEVENTHEnableDisable(CheckedFlag);
            }
            if (ctrlName === "C.EIGHTH_NOMINEE_IS_MINOR") {
                IsMinorEIGHTHEnableDisable(CheckedFlag);
            }
            if (ctrlName === "C.NINTH_NOMINEE_IS_MINOR") {
                IsMinorNINTHEnableDisable(CheckedFlag);
            }
            if (ctrlName === "C.TENTH_NOMINEE_IS_MINOR") {
                IsMinorTENTHEnableDisable(CheckedFlag);
                }
            }
        }
            function IsFirstHolderSMSFlagEnableDisable(CheckedFlag) {
                if (document.all("O.UPI_ID") != null || document.all("O.UPI_ID") != undefined) {
                    if (CheckedFlag == true) {
                        CheckedFlag = !CheckedFlag;
                        document.all("O.UPI_ID").disabled = CheckedFlag;
                    }
                    else {
                        document.all("O.UPI_ID").value = "";
                        CheckedFlag = !CheckedFlag;
                        document.all("O.UPI_ID").disabled = CheckedFlag;
                    }
                }
            }
		function IsMinorTHIRDEnableDisable(CheckedFlag) {
		    if (CheckedFlag == true) {
		        CheckedFlag = !CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;
                if (document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID") != null) 
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;
		    }
		    else {
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_NAME").value = "";
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1").value = "";
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2").value = "";
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3").value = "";
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4").value = "";
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PIN").value = "";
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE").value = "";
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PHONE").value = "";
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_FAX").value = "";
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL").value = "";
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR").value = "";
                document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PAN").value = "";
                if (document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID") != null) 
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID").value = "";
		        CheckedFlag = !CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;

                if (document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID") != null) 
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;

		    }
		}
		function IsMinorSECONDEnableDisable(CheckedFlag) {
		    if (CheckedFlag == true) {
		        CheckedFlag = !CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;
		    }
		    else
		    {
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_NAME").value = "";
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1").value = "";
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2").value = "";
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3").value = "";
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4").value = "";
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PIN").value = "";
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE").value = "";
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PHONE").value = "";
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_FAX").value = "";
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL").value = "";
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR").value = "";
                document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PAN").value = "";
                if (document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID") != null) 
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID").value = "";
		        CheckedFlag = !CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;
                if (document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID") != null) 
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;
		    }
            }

        function IsMinorFOURTHEnableDisable(CheckedFlag) {
            if (CheckedFlag == true) {
                CheckedFlag = !CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;
                if (document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;
            }
            else {
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_NAME").value = "";
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PIN").value = "";
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PHONE").value = "";
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_FAX").value = "";
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PAN").value = "";
                if (document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID").value = "";
                CheckedFlag = !CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;

                if (document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_FOURTH_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;

            }
            }
        function IsMinorFIFTHEnableDisable(CheckedFlag) {
            if (CheckedFlag == true) {
                CheckedFlag = !CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;
                if (document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;
            }
            else {
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_NAME").value = "";
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PIN").value = "";
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PHONE").value = "";
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_FAX").value = "";
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PAN").value = "";
                if (document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID").value = "";
                CheckedFlag = !CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;

                if (document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_FIFTH_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;

            }
            }
        function IsMinorSIXTHEnableDisable(CheckedFlag) {
            if (CheckedFlag == true) {
                CheckedFlag = !CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;
                if (document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;
            }
            else {
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_NAME").value = "";
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PIN").value = "";
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PHONE").value = "";
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_FAX").value = "";
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PAN").value = "";
                if (document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID").value = "";
                CheckedFlag = !CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;

                if (document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_SIXTH_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;

            }
        }
        function IsMinorSEVENTHEnableDisable(CheckedFlag) {
            if (CheckedFlag == true) {
                CheckedFlag = !CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;
                if (document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;
            }
            else {
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_NAME").value = "";
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PIN").value = "";
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PHONE").value = "";
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_FAX").value = "";
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PAN").value = "";
                if (document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID").value = "";
                CheckedFlag = !CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;

                if (document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_SEVENTH_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;

            }
            }
        function IsMinorEIGHTHEnableDisable(CheckedFlag) {
            if (CheckedFlag == true) {
                CheckedFlag = !CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;
                if (document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;
            }
            else {
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_NAME").value = "";
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PIN").value = "";
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PHONE").value = "";
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_FAX").value = "";
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PAN").value = "";
                if (document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID").value = "";
                CheckedFlag = !CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;

                if (document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_EIGHTH_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;

            }
        }
        function IsMinorNINTHEnableDisable(CheckedFlag) {
            if (CheckedFlag == true) {
                CheckedFlag = !CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;
                if (document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;
            }
            else {
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_NAME").value = "";
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PIN").value = "";
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PHONE").value = "";
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_FAX").value = "";
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PAN").value = "";
                if (document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID").value = "";
                CheckedFlag = !CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;

                if (document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_NINTH_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;

            }
            }
        function IsMinorTENTHEnableDisable(CheckedFlag) {
            if (CheckedFlag == true) {
                CheckedFlag = !CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;
                if (document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;
            }
            else {
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_NAME").value = "";
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR1").value = "";
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR2").value = "";
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR3").value = "";
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR4").value = "";
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PIN").value = "";
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_MOBILE").value = "";
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PHONE").value = "";
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_FAX").value = "";
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_EMAIL").value = "";
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_AADHAR").value = "";
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PAN").value = "";
                if (document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID").value = "";
                CheckedFlag = !CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_NAME").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR1").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR2").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR3").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_ADDR4").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PIN").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_MOBILE").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PHONE").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_FAX").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_EMAIL").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_AADHAR").disabled = CheckedFlag;
                document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_PAN").disabled = CheckedFlag;

                if (document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID") != null)
                    document.all("C.MINOR_TENTH_NOMINEE_GUARDIAN_VID").disabled = CheckedFlag;

            }
        }

		function FirsttoThirdGurdianCopyClear(CheckedFlag, CheckOnLoad)
		{
		    if (CheckedFlag == true) {
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_NAME").value = document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").value;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1").value = document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR1").value;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2").value = document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR2").value;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3").value = document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR3").value;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4").value = document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR4").value;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PIN").value = document.all("N.MINOR_NOMINEE_GUARDIAN_PIN").value;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE").value = document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE").value;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PHONE").value = document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PHONE").value;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_FAX").value = document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_FAX").value;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL").value = document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL").value;
		        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR").value = document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR").value;
                document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PAN").value = document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PAN").value;
                if (document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID") != null && document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID") != null) 
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID").value = document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID").value;
		    } else {
		        if (CheckOnLoad == true) {
		        } else {
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_NAME").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR1").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR2").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR3").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_ADDR4").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PIN").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_MOBILE").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PHONE").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_FAX").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_EMAIL").value = "";
		            document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_THIRD_NOMINEE_GUARDIAN_VID").value = "";
		        }
		    }
		}
		function FirsttoSecondGurdianCopyClear(CheckedFlag, CheckOnLoad)
		{
		    if (CheckedFlag == true) {		        
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_NAME").value = document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").value;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1").value = document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR1").value;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2").value = document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR2").value;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3").value = document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR3").value;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4").value = document.all("N.MINOR_NOMINEE_GUARDIAN_ADDR4").value;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PIN").value = document.all("N.MINOR_NOMINEE_GUARDIAN_PIN").value;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE").value = document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_MOBILE").value;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PHONE").value = document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PHONE").value;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_FAX").value = document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_FAX").value;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL").value = document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_EMAIL").value;
		        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR").value = document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_AADHAR").value;
                document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PAN").value = document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_PAN").value;
                if (document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID") != null && document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID") != null) 
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID").value = document.all("N.MINOR_FIRST_NOMINEE_GUARDIAN_VID").value;
		    }
		    else {
		        if (CheckOnLoad == true) {
		        } else {                    
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_NAME").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR1").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR2").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR3").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_ADDR4").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PIN").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_MOBILE").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PHONE").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_FAX").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_EMAIL").value = "";
		            document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_AADHAR").value = "";
                    document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_PAN").value = "";
                    if (document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID") != null) 
                        document.all("N.MINOR_SECOND_NOMINEE_GUARDIAN_VID").value = "";
		        }
		        
		    }
		}
		function fnShowTab(ModificationTypeCode,sender)
		{
			
			
		    if(sender == "checkbox" && !document.getElementById("btnEnableCriteria").disabled)
		    {
		        window.event.returnValue = 0;
		        alert("Please select Enable criteria Option to change current selections");
		        return;
		    }
			
		    if(sender == "checkbox" || sender == "tblTabs")
		        return;
			
		    var eleModContent = document.getElementsByTagName("TABLE");
			
		    // hide all tables
		    for(var i=0;i< eleModContent.length;i++)
		    {
		        var ele = eleModContent(i);
		        if(ele.id.substring(0,10) == "tblModType")
		        {
		            ele.style["display"] = "none";
		        }
		    }
			
		    //set tab selection 
		    var eleTrTabs = document.getElementById("tblTabs");
		    var eleTabContent = eleTrTabs.getElementsByTagName("TD");
		    for(var i=1; i < eleTabContent.length; i++)
		    {
		        if(eleTabContent[i].innerHTML.indexOf("CHECKED")!=-1)
		            eleTabContent[i].className = "clsTab";
		        else 
		            eleTabContent[i].className = "clsTabDisabled";
					
		    }
		    document.getElementById("tabs" + ModificationTypeCode).className = "clsTabSelected";
		    // show table that is clicked
		    try
		    {
		        document.getElementById("tblModType" + ModificationTypeCode).style["display"] = "inline";
				
		    }
		    catch(e){}
			
		    gModificationTypeCode = parseInt(ModificationTypeCode);
			
		}
		    function cmdBranchSearch_onclick()
		    {
		        var oArg = null;
		        var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		        if (retVal != null)
		        {				
		            document.getElementById("B.BRANCH_NAME").value = retVal.BranchName;
		            document.getElementById("B.BRANCH_NAME").title = retVal.BranchName;
		            document.getElementById("B.BRANCH_CODE").value = retVal.BranchCode;					
		        }		
		    }
		    function cmdBranchSearch_onclick() {
		        var oArg = null;
		        var retVal = window.showModalDialog("FrameBranchHelpList.htm", oArg);
		        if (retVal != null) {
		            document.getElementById("B.BRANCH_NAME").value = retVal.BranchName;
		            document.getElementById("B.BRANCH_NAME").title = retVal.BranchName;
		            document.getElementById("B.BRANCH_CODE").value = retVal.BranchCode;
		        }
		    }
		    function cmdBusinessNatureHelp_Onclick()
		    {
		        var retVal; 
		        var oArg = new Object();	
		        oArg.AcctType = 'ACTIVE';
		        retVal = window.showModalDialog("Frame_CLI_BusinessNature.htm",oArg); 
		        if(retVal != null)
		        {			
		            document.getElementById("O.NATURE_OF_BUSINESS").value = retVal.sInstReason;
		        }			
		        return;
            }
            //added by shweta for isd code first,secoond and third holder
            function cmdIsdcodehelpholder1_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("O.FIRST_HOLDER_ISD_CODE_MOBILE_NO").value = retVal.ISDCode;
                }
                return;
            }
            function cmdIsdcodehelpholder2_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("O.SECOND_HOLDER_ISD_CODE_MOBILE_NO").value = retVal.ISDCode;
                }
                return;
            }
            function cmdIsdcodehelpholder3_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("O.THIRD_HOLDER_ISD_CODE_MOBILE_NO").value = retVal.ISDCode;
                }
                return;
            }

            function cmdIsdcodehelpholder4_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("AH.FOURTH_HOLDER_ISD_CODE_MOBILE_NO").value = retVal.ISDCode;
                }
                return;
            }
            function cmdIsdcodehelpholder5_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("AH.FIFTH_HOLDER_ISD_CODE_MOBILE_NO").value = retVal.ISDCode;
                }
                return;
            }
            function cmdIsdcodehelpholder6_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("AH.SIXTH_HOLDER_ISD_CODE_MOBILE_NO").value = retVal.ISDCode;
                }
                return;
            }
            function cmdIsdcodehelpholder7_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("AH.SEVENTH_HOLDER_ISD_CODE_MOBILE_NO").value = retVal.ISDCode;
                }
                return;
            }
            function cmdIsdcodehelpholder8_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("AH.EIGHTH_HOLDER_ISD_CODE_MOBILE_NO").value = retVal.ISDCode;
                }
                return;
            }
            function cmdIsdcodehelpholder9_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("AH.NINTH_HOLDER_ISD_CODE_MOBILE_NO").value = retVal.ISDCode;
                }
                return;
            }
            function cmdIsdcodehelpholder10_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("AH.TENTH_HOLDER_ISD_CODE_MOBILE_NO").value = retVal.ISDCode;
                }
                return;
            }
            // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 
            function cmdIsdcodehelpNominee1_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("N.FIRST_NOMINEE_ISDCODE").value = retVal.ISDCode;
                }
                return;
            }

            function cmdIsdcodehelpNominee2_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("N.SECOND_NOMINEE_ISDCODE").value = retVal.ISDCode;
                }
                return;
            }

            function cmdIsdcodehelpNominee3_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("N.THIRD_NOMINEE_ISDCODE").value = retVal.ISDCode;
                }
                return;
            }

            function cmdIsdcodehelpNominee4_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("C.FOURTH_NOMINEE_ISDCODE").value = retVal.ISDCode;
                }
                return;
            }

            function cmdIsdcodehelpNominee5_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("C.FIFTH_NOMINEE_ISDCODE").value = retVal.ISDCode;
                }
                return;
            }

            function cmdIsdcodehelpNominee6_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("C.SIXTH_NOMINEE_ISDCODE").value = retVal.ISDCode;
                }
                return;
            }

            function cmdIsdcodehelpNominee7_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("C.SEVENTH_NOMINEE_ISDCODE").value = retVal.ISDCode;
                }
                return;
            }

            function cmdIsdcodehelpNominee8_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("C.EIGHTH_NOMINEE_ISDCODE").value = retVal.ISDCode;
                }
                return;
            }

            function cmdIsdcodehelpNominee9_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("C.NINTH_NOMINEE_ISDCODE").value = retVal.ISDCode;
                }
                return;
            }

            function cmdIsdcodehelpNominee10_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("C.TENTH_NOMINEE_ISDCODE").value = retVal.ISDCode;
                }
                return;
            }

            function cmdIsdcodehelpMinorNominee1_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("N.FIRST_MINOR_NOMINEE_GUARDIAN_ISDCODE").value = retVal.ISDCode;
                }
                return;
            }
            function cmdIsdcodehelpMinorNominee2_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("N.SECOND_MINOR_NOMINEE_GUARDIAN_ISDCODE").value = retVal.ISDCode;
                }
                return;
            }
            function cmdIsdcodehelpMinorNominee3_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
                if (retVal != null) {
                    document.getElementById("N.THIRD_MINOR_NOMINEE_GUARDIAN_ISDCODE").value = retVal.ISDCode;
                }
                return;
            }
            // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
		    function cmdClientSearch_onclick()
		    {
		        var oArg = null;
		        var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);			
		        if (retVal != null)
		        {						
		            document.getElementById("txtIntroducerRefID").value = retVal.ClientId;		
		        }	
		    }
		    function cmdGroupSearch_onclick()
		    {
		        var oArg = null;
		        var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
		        if (retVal != null)
		        {						
		            document.getElementById("txtGroup").value   = retVal.GroupName;		
		            document.getElementById("hdnGroupId").value =  retVal.GroupId ;		
		            document.getElementById("txtGroupId").value =  retVal.GroupId ;		
		        }		
		    }
		    function cmdDivIFSCSearch_onClick(Cntrol)
		    {
		        var oArg = null;
		        var retVal = window.showModalDialog("frameIFSCSearch.htm",oArg);			
		        if (retVal != null)
		        {
		            if (Cntrol === "IFSC") {
		                document.all("O.BANK_ACCT_TYPE").focus();
		                document.getElementById("O.IFSC").value = retVal.IFSC;
		                document.getElementById("O.BANK_NAME").value = retVal.BankName;
		                document.getElementById("O.BANK_ADDRESS_1").value = retVal.BranchName;
		                document.getElementById("O.BANK_ADDRESS_2").value = retVal.Add1;
		                document.getElementById("O.BANK_ADDRESS_3").value = (retVal.Add2 + retVal.Add3).substring(0, 36);
		                document.getElementById("O.BANK_ADDRESS_4").value = retVal.Add4;
		                document.getElementById("O.BANK_MICR").value = retVal.MICR;
		                document.getElementById("O.BANK_ADDRESS_PIN").value = retVal.Pin;
		            }
		            if (Cntrol === "First") {
		                document.getElementById("N.FIRST_NOMINEE_BANK_CODE").value = retVal.IFSC;
		                document.getElementById("N.FIRST_NOMINEE_BANK_NAME").value = retVal.BankName;
		            }
		            if (Cntrol === "Second") {
		                document.getElementById("N.SECOND_NOMINEE_BANK_CODE").value = retVal.IFSC;
		                document.getElementById("N.SECOND_NOMINEE_BANK_NAME").value = retVal.BankName;
		            }
		            if (Cntrol === "Third") {
		                document.getElementById("N.THIRD_NOMINEE_BANK_CODE").value = retVal.IFSC;
		                document.getElementById("N.THIRD_NOMINEE_BANK_NAME").value = retVal.BankName;
                    }
                    if (Cntrol === "Fourth") {
                        document.getElementById("C.FOURTH_NOMINEE_BANK_CODE").value = retVal.IFSC;
                        document.getElementById("C.FOURTH_NOMINEE_BANK_NAME").value = retVal.BankName;
                    }
                    if (Cntrol === "Fifth") {
                        document.getElementById("C.FIFTH_NOMINEE_BANK_CODE").value = retVal.IFSC;
                        document.getElementById("C.FIFTH_NOMINEE_BANK_NAME").value = retVal.BankName;
                    }
                    if (Cntrol === "Sixth") {
                        document.getElementById("C.SIXTH_NOMINEE_BANK_CODE").value = retVal.IFSC;
                        document.getElementById("C.SIXTH_NOMINEE_BANK_NAME").value = retVal.BankName;
                    }
                    if (Cntrol === "Seventh") {
                        document.getElementById("C.SEVENTH_NOMINEE_BANK_CODE").value = retVal.IFSC;
                        document.getElementById("C.SEVENTH_NOMINEE_BANK_NAME").value = retVal.BankName;
                    }
                    if (Cntrol === "Eighth") {
                        document.getElementById("C.EIGHTH_NOMINEE_BANK_CODE").value = retVal.IFSC;
                        document.getElementById("C.EIGHTH_NOMINEE_BANK_NAME").value = retVal.BankName;
                    }
                    if (Cntrol === "Ninth") {
                        document.getElementById("C.NINTH_NOMINEE_BANK_CODE").value = retVal.IFSC;
                        document.getElementById("C.NINTH_NOMINEE_BANK_NAME").value = retVal.BankName;
                    }
                    if (Cntrol === "Tenth") {
                        document.getElementById("C.TENTH_NOMINEE_BANK_CODE").value = retVal.IFSC;
                        document.getElementById("C.TENTH_NOMINEE_BANK_NAME").value = retVal.BankName;
                    }
		        }
		    }
		    function cmdDivBankSearch_onClick()
		    {
		        var oArg = null;
		        var retVal = window.showModalDialog("../core/frameBankSearch.htm",oArg);			
		        if (retVal != null)
		        {				
		            document.all("o.BANK_ACCT_TYPE").focus();
		            if(trim(retVal.BankName) != "")
		                document.getElementById("o.BANK_NAME").value = retVal.BankName; 

		            if(trim(retVal.BankName) != "")		
		                document.getElementById("o.BANK_NAME").title = retVal.BankName 
                            + "(" +retVal.BranchName  + ")";						
				
		            document.getElementById("O.BANK_MICR").value = retVal.MICR;	
		            document.getElementById("O.BANK_ADDRESS_1").value = retVal.BranchName;	
		            document.getElementById("O.BANK_ADDRESS_2").value = retVal.Add1;	
		            document.getElementById("O.BANK_ADDRESS_3").value = retVal.Add2;	
		            document.getElementById("O.BANK_ADDRESS_4").value = retVal.Add3;	
		            document.getElementById("O.BANK_ADDRESS_PIN").value = retVal.Pin;					
		            document.getElementById("O.IFSC").value = retVal.IFSC;	
		        }
		    }		
		    function cmdBillScheme_onclick()
		    {
		        var oArg = null;
		        var retVal = window.showModalDialog("../nsdl/frameBillSchemeHelpList.htm",oArg,"dialogHeight:400px");	
		        if (retVal != null) 
		        {
		            document.getElementById("txtBillScheme").value = retVal.SchemeCode;				
		            document.getElementById("txtBillSchemeDesc").value = retVal.SchemeDesc;
		        }			
		    }
		    function cmdSearchFranchise_onclick() 
		    {
		        var oArg = new Object();
		        var retVal; 
		        retVal = window.showModalDialog("../CORE/FrameFranchiseHelpList.htm",oArg); 
		        if(retVal != null)
		        {
		            document.all("txtFranchiseCode").value=retVal.FranchiseCode;
		        }
		    }
		    function cmdPaymentBankBtn_onClick()
		    {
		        var oArg = null;
		        var retVal = window.showModalDialog("../core/frameBankSearch.htm",oArg);			
		        if (retVal != null)
		        {   
		            document.getElementById("txtCBankCode").value = retVal.BranchCode;
		            document.getElementById("txtCBankName").value = retVal.BankName ;
		            document.getElementById("txtCBranchName").value = retVal.BranchName;
		            document.getElementById("txtCMICR").value = retVal.MICR;
		        }
		        else
		        {
		            /*document.getElementById("txtCBankCode").value = "";
                    document.getElementById("txtCBankName").value = "";
                    document.getElementById("txtCBranchName").value = "";
                    document.getElementById("txtCMICR").value = "";*/
		        }			
		    }
		    function cmdPOAHelpList_OnClick(sRefNo)
		    {			
		        var retVal; 
		        var oArg = new Object();
		        retVal = window.showModalDialog("FramePOAHelpList.htm",oArg); 
			
		        if (retVal != null)
		        {
		            try
		            {
		                document.all("txtPoaId").value=retVal.SchemeCode;	
		                document.all("txtPoaId"+sRefNo).value=retVal.SchemeCode;
		            }
		            catch(e){}
						
		        }	
		        return;
		    }
		    function HideErrors()
		    {
		        if(document.all("divErrors").style.display=="block")
		        {
		            document.all("divErrors").style.display="none";
		            document.all("divErrors").style.visibility="hidden";
		            document.all("s1").innerText="Show Messages";
		        }
		        else
		        {
		            document.all("divErrors").style.display="block";
		            document.all("divErrors").style.visibility="visible";
		            document.all("s1").innerText="Hide Messages";
		        }
		    }
		    function Reload()
		    {
                document.all("hdntype_new").value = "";
                document.all("hdnsubtype_new").value = "";
		        var reply = confirm('All modifications will lost. Are you sure to reload?');
		        if(reply == false)
		            return false;
		    }
		    function ValidateInputForm()
		    {
		        var eleSpan = document.getElementsByTagName("span");
		        var ctrlname = "";
		        var sErrors = "";

               // Added By chandni 
                //if (document.getElementById("txtReceiptDate").value == "dd/mm/yyyy") {
                //    alert("Please Enter Receipt Date");
                //    return false;
                //}
                //else {
                //    if (isDate(document.getElementById("txtReceiptDate").value.trim()) != 1) {
                //        alert("Receipt date is incorrect");
                //        return false;
                //    }
                //    else {
                //        var CurrentDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
                //        if (!compareDates(document.all("txtReceiptDate").value.trim(), CurrentDate)) {
                //            alert("Receipt date must be less than future date.");
                //            return false;
                //        }
                //    }
                //}
                if (document.getElementById("B.BENEFICIARY_TYPE_CODE"))
                    document.all("hdntype1").value = document.getElementById("B.BENEFICIARY_TYPE_CODE").value;
                if (document.getElementById("B.BENEFICIARY_SUBTYPE_CODE"))
                    document.all("hdnsubtype2").value = document.getElementById("B.BENEFICIARY_SUBTYPE_CODE").value;
                var iCnt = 0;
                var isAccountClosureSelected = false;
                var chkBoxList = document.getElementsByName("chkModificationFor");
                for (var i = 0; i < chkBoxList.length; i++) {
                    if (chkBoxList[i].checked == true) {
                        iCnt++;
                        if (chkBoxList[i].value == "32768")
                            isAccountClosureSelected = true;
                    }
                }

                if (isAccountClosureSelected) {

                   if (document.getElementById("txtReceiptDate").value == "dd/mm/yyyy") {
                  alert("Please Enter Receipt Date");
                  return false;
                }

                // var DropDownList = document.getElementsByName("ddlReasonCode")[i].value;
                    if (document.getElementById("txtDateofIntimationtoBO").value == "dd/mm/yyyy" && document.getElementById("ddlReasonCode").value =="04" ) {
                        alert("Please Enter Date of Intimation to BO");
                        return false;
                    }
                   
                }

                if (document.getElementById("txtAadharKarta").value != "")
                {
                    if (document.getElementById("txtAadharKarta").value.length != 12) {
                        sErrors = sErrors + "<LI>Invalid Aadhar of Karta, must be of 12 digits ";
                    }
                }
               
               
                //End
		        for(var i=0; i < eleSpan.length; i++)
		        {
		            ctrlname = eleSpan[i].id.substring(5,eleSpan[i].id.length);
				
		            // this validation is added to check mandatory field
		            if(eleSpan[i].innerText == "*")
		            {
		                if(document.getElementById(ctrlname).value.trim() == "")
		                {
		                    sErrors = sErrors + "<LI>Invalid Field, " + document.getElementById("LBL_" + ctrlname).innerText + " field is mandatory, it can not be null";
		                }
		                try
		                {
		                    if(document.getElementById(ctrlname).MaskType.trim() == "DATE")
		                    {
		                        if(document.getElementById(ctrlname).value.trim() == "dd/mm/yyyy")
		                        {
		                            sErrors = sErrors + "<LI>Invalid Field, " + document.getElementById("LBL_" + ctrlname).innerText + " field is mandatory, it can not be null";
		                        }
		                    }
		                }
		                catch(e){}
		            }
				
		            // this validation is added for validation dates and stopping the form from submit on shortcut key
		            if(eleSpan[i].id.substring(0,3) == "OLD")
		            {
		                try
		                {
		                    ctrlname = eleSpan[i].id.substring(4,eleSpan[i].id.length);
		                    if(document.getElementById(ctrlname).value != "dd/mm/yyyy" && document.getElementById(ctrlname).MaskType.trim() == "DATE")
		                    {
		                        if(!isDate(document.getElementById(ctrlname).value.trim(),"dd/MM/yyyy"))
		                            sErrors = sErrors + "<LI>Invalid Date, " + document.getElementById("LBL_" + ctrlname).innerText + " field is not in proper format";
		                    }
						
		                    if(document.getElementById(ctrlname).MaskType.trim() == "EMAIL")
		                    {
		                        if(!ValidateEmailId(document.getElementById(ctrlname),document.getElementById(ctrlname).value.trim()))
		                            sErrors = sErrors + "<LI>Invalid Email Id, " + document.getElementById("LBL_" + ctrlname).innerText + " field is not in proper format";
		                    }
		                }
		                catch(e){}
		            }
			
                }
    

		        //POA Details
		        if (document.getElementsByName("lstPoaType").length != 0 && document.all("chkModificationFor4096").checked)
		        {
		            var count = document.getElementsByName("lstPoaType").length;
		            for(var i=0 ; i < count;i++ )
		            {
		                var HolderIndicator = document.getElementsByName("lstHolderNo")[i].value;
		                var POAId = document.getElementsByName("txtPoaId")[i].value;
		                var POAType = document.getElementsByName("lstPoaType")[i].value;
		                var CreationDate = document.getElementsByName("txtEffectiveFrom")[i].value;
                        var DeactivationDate = document.getElementsByName("txtEffectiveTo")[i].value;
                        //NSDL POA
                        var RegistrationDate = document.getElementsByName("txtPOARegisterDt")[i].value;
                        var DeRegistrationDate = document.getElementsByName("txtPOADeRegisterDt")[i].value;
                        var POABusinessDate1 = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
					
		                if(HolderIndicator == "0")
		                {
		                    sErrors = sErrors + "<LI>POA Details : Select Holder for Row No : " + (i + 1);
		                }
		                if(POAType == "0")
		                {
		                    sErrors = sErrors + "<LI>POA Details : Select POA Type for Row No : " + (i + 1);
		                }
		                if(POAId == "")
		                {
		                    sErrors = sErrors + "<LI>POA Details : POA Id not mentioned for Row No : " + (i + 1);
		                }
		                if(CreationDate != "dd/mm/yyyy")
		                {
		                    if (isDate(CreationDate)==0)
		                    {
		                        sErrors = sErrors + "<LI>POA Details : Invalid Effective From Date for Row No : " + (i + 1);
		                    }
		                    var POABusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		                    var retValComparePOA = compareDates(POABusinessDate,CreationDate);
		                }
					
		                if(DeactivationDate != "dd/mm/yyyy")
		                {
		                    if (isDate(DeactivationDate)==0)
		                    {
		                        sErrors = sErrors + "<LI>POA Details : Invalid Effective To Date for Row No : " + (i + 1);
		                    }	
		                }
					
		                if(CreationDate == "dd/mm/yyyy")
		                {
		                    sErrors = sErrors + "<LI>POA Details : Effective From Date not mentioned for Row No : " + (i + 1);
		                }
					
		                if(CreationDate == "dd/mm/yyyy" && DeactivationDate != "dd/mm/yyyy")
		                {
		                    sErrors = sErrors + "<LI>POA Details : Effective From date not mentioned for Row No : " + (i + 1);
		                }
		                if(CreationDate != "dd/mm/yyyy" && DeactivationDate != "dd/mm/yyyy")
		                {
		                    var retValCompare = getDateDiff(CreationDate,DeactivationDate);
		                    if(retValCompare < 0)
		                    {
		                        sErrors = sErrors + "<LI>POA Details : Effective From date cannot be greater than Effective To date for Row No : " + (i + 1);
		                    }
                        }

                        if(DeactivationDate != "dd/mm/yyyy")
		                {
						
		                    var POABusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		                    var retValComparePOA = compareDates(POABusinessDate,DeactivationDate);
		                    if(!retValComparePOA)
		                    {
		                        sErrors = sErrors + "<LI>POA Details : Effective To date should be equal to or greater than business date for Row No : " + (i + 1);
		                    }
		                }

                        //NSDL POA
                        if(RegistrationDate == "dd/mm/yyyy")
		                {						
		                    sErrors = sErrors + "<LI>POA Details : Registration request received date not mentioned for Row No : " + (i + 1);
                        }

		                if(RegistrationDate != "dd/mm/yyyy")
		                {						
		                    if (isDate(RegistrationDate)==0)
		                    {
		                        sErrors = sErrors + "<LI>POA Details : Registration request received date not mentioned for Row No : " + (i + 1);
		                    }

                            if (areDatesNotEqual(CreationDate,RegistrationDate))
		                    {
		                        sErrors = sErrors + "<LI>POA Details : Effective From date should be greater than or equal to the Registration request received date for Row No : " + (i + 1);
		                    }
                        }

                        if(DeRegistrationDate != "dd/mm/yyyy")
		                {						
		                    sErrors = sErrors + "<LI>POA Details : Deregistration request received date not required while adding POA client mapping for Row No : " + (i + 1);
                        }

                        if(DeRegistrationDate != "dd/mm/yyyy")
		                {						
		                    sErrors = sErrors + "<LI>POA Details : Deregistration request received date not mentioned for Row No : " + (i + 1);
                        }                        

                        if(DeRegistrationDate != "dd/mm/yyyy")
		                {						
		                    if (isDate(DeRegistrationDate)==0)
		                    {
		                        sErrors = sErrors + "<LI>POA Details : Deregistration request received date not mentioned for Row No : " + (i + 1);
		                    }
                        }                    

                        var dateDiff = calculateDateDifference(POABusinessDate, RegistrationDate)

                        if (dateDiff > 7)
                        {
		                    sErrors = sErrors + "<LI>POA Details : Difference between the Registration request received date and the Business date should not be greater than 7 days for Row No : " + (i + 1);
		                }
                        //NSDL POA
                    }

		            var arrPOADetails=new Array(); 
		            for(var i=0 ; i < count;i++ )
		            {
		                var HolderIndicator = document.getElementsByName("lstHolderNo")[i].value;
		                var POAId = document.getElementsByName("txtPoaId")[i].value;
		                var CreationDate = document.getElementsByName("txtEffectiveFrom")[i].value;
					
		                var POADetails = HolderIndicator.trim()+POAId.trim() + CreationDate.trim();
		                arrPOADetails[i] = POADetails;	
		            }
				
		            for(var i = 0; i < arrPOADetails.length; i++)
		            {
		                for(var j = i+1; j < arrPOADetails.length; j++)
		                {
		                    if(arrPOADetails[i] == arrPOADetails[j])
		                    {
		                        sErrors = sErrors + "<LI>POA Details : POA is mapped already mapped to the same Holder for Row No " + (j+1);
		                    }
		                }
		            }	
		        }
			
		        //signatory table 		 				 			
		        if (document.getElementsByName("txtReference").length != 0 && document.all("chkModificationFor8192").checked)	 			
		        {	
		            var mFirstHolderAuthFlag;
		            var mSecondHolderAuthFlag;
                    var mThirdHolderAuthFlag;
                    var mFourthHolderAuthFlag;
                    var mFifthHolderAuthFlag;
                    var mSixthHolderAuthFlag;
                    var mSeventhHolderAuthFlag;
                    var mEighthHolderAuthFlag;
                    var mNinthHolderAuthFlag;
                    var mTenthHolderAuthFlag;
                    
                    
		            try{
		                mFirstHolderAuthFlag = document.all("DUMMY_O.FIRST_HOLDER_AUTH_FLAG").checked;
		            }catch(e)
		            {mFirstHolderAuthFlag = false;}
				
		            try{
		                mSecondHolderAuthFlag = document.all("DUMMY_O.SECOND_HOLDER_AUTH_FLAG").checked;
		            }catch(e)
		            {mSecondHolderAuthFlag = false;}
				
		            try{
		                mThirdHolderAuthFlag = document.all("DUMMY_O.THIRD_HOLDER_AUTH_FLAG").checked;
		            }catch(e)
                    { mThirdHolderAuthFlag = false; }

                    try {
                        mFourthHolderAuthFlag = document.all("DUMMY_H.FOURTH_HOLDER_AUTH_FLAG").checked;
                    } catch (e) { mFourthHolderAuthFlag = false; }
                    try {
                        mFifthHolderAuthFlag = document.all("DUMMY_H.FIFTH_HOLDER_AUTH_FLAG").checked;
                    } catch (e) { mFifthHolderAuthFlag = false; }
                    try {
                        mSixthHolderAuthFlag = document.all("DUMMY_H.SIXTH_HOLDER_AUTH_FLAG").checked;
                    } catch (e) { mSixthHolderAuthFlag = false; }
                    try {
                        mSeventhHolderAuthFlag = document.all("DUMMY_H.SEVENTH_HOLDER_AUTH_FLAG").checked;
                    } catch (e) { mSeventhHolderAuthFlag = false; }

                    try {
                        mEighthHolderAuthFlag = document.all("DUMMY_H.EIGHTH_HOLDER_AUTH_FLAG").checked;
                    } catch (e) { mEighthHolderAuthFlag = false; }
                    try {
                        mNinthHolderAuthFlag = document.all("DUMMY_H.NINTH_HOLDER_AUTH_FLAG").checked;
                    } catch (e) { mNinthHolderAuthFlag = false; }
                    try {
                        mTenthHolderAuthFlag = document.all("DUMMY_H.TENTH_HOLDER_AUTH_FLAG").checked;
                    } catch (e) { mTenthHolderAuthFlag = false; }


		            var Reference;	 				
		            Reference = document.getElementsByName("txtReference");
		            var SigReference;	 				
		            SigReference = document.getElementsByName("txtSigReference");
		            var count = document.getElementsByName("txtReference").length	 	
				
		            for(var i=0 ; i < count ;i++ )
		            { 	
		                if (Reference.item(i).value== "" && SigReference.item(i).value== "")
		                {
		                    sErrors = sErrors + "<LI>Signatory : Signatory Id or Reference missing ";
		                    break;					
		                }
		            }	 		

		            var RefNo; 
		            RefNo = document.getElementsByName("txtReference");
		            var count = document.getElementsByName("txtReference").length
		            for(var i=0 ; i < count ;i++ )
		            { 			
		                if(RefNo.item(i).value != "")
		                { 				 				 			
		                    if ((RefNo.item(i).value)*1 == "0")
		                    {
		                        sErrors = sErrors + "<LI>Signatory :  Reference can not be zero. " ;
		                        break;			
		                    }
		                }	 					
		            }	 



		            var SignatoryName; 
		            SignatoryName = document.getElementsByName("txtSignatoryName");
		            var count = document.getElementsByName("txtReference").length
		            for(var i=0 ; i < count ;i++ )
		            { 			 				 				 			
		                if (SignatoryName.item(i).value== "" )
		                {
		                    sErrors = sErrors + "<LI>Signatory :  Name missing " ;
		                    break;			
		                }	 					
		            }	 


		            var CategoryText;
		            CategoryText = document.getElementsByName("txtCategoryText");
		            var count = document.getElementsByName("txtReference").length
		            var iFirstHldrAuthSignCnt = 0;
		            var iSecondHldrAuthSignCnt = 0;
		            var iThirdHldrAuthSignCnt = 0;

		            for(var i=0 ; i < count;i++ )
		            { 			 				 				 			
		                if (CategoryText.item(i).value== "" )
		                {	 					
		                    sErrors = sErrors + "<LI>Signatory : Category not mentioned ";
		                    break; 					
		                }
		                else
		                {
		                    if(CategoryText.item(i).value == "1st Holder Authorised signaroty")
		                        iFirstHldrAuthSignCnt++;
		                    else if(CategoryText.item(i).value == "2nd Holder Authorised signaroty") 
		                        iSecondHldrAuthSignCnt++;
		                    else if(CategoryText.item(i).value == "3rd Holder Authorised signaroty")
		                        iThirdHldrAuthSignCnt++;
		                }
		            }


		            if(count == 0 && (
                    mFirstHolderAuthFlag ||
                    mSecondHolderAuthFlag ||
                    mThirdHolderAuthFlag ) )
		            {
		                sErrors = sErrors + "<LI>Requires authorized signatory mapping details, if auth flag is selected.";
		            }


		            var CategoryText;
		            CategoryText = document.getElementsByName("txtCategoryText");
		            var count = document.getElementsByName("txtReference").length
		            var iFirstHldrAuthSignCnt = 0;
		            var iSecondAuthSignCnt = 0;
		            var iThirdHldrAuthSignCnt = 0;

		            for(var i=0 ; i < count;i++ )
		            { 		
		                if (CategoryText.item(i).value!= "" )
		                {	
		                    if(CategoryText.item(i).value == "1st Holder Authorised signaroty")
		                        iFirstHldrAuthSignCnt++;
		                    else if(CategoryText.item(i).value.trim() == "2nd Holder Authorised signaroty" || CategoryText.item(i).value.trim() =="2nd  Holder Authorised signaroty") 
		                        iSecondAuthSignCnt++;
		                    else if(CategoryText.item(i).value == "3rd Holder Authorised signaroty")
		                        iThirdHldrAuthSignCnt++;
		                }
						
		            }
	
		            if(iFirstHldrAuthSignCnt  > 0 && mFirstHolderAuthFlag==false)
		                sErrors = sErrors + "<LI>Signatory : If first holder auth siganotory details are provided then auth flag for first holder must be selected ";
		            if(iSecondAuthSignCnt  > 0 && mSecondHolderAuthFlag==false)
		                sErrors = sErrors + "<LI>Signatory : If second holder auth siganotory details are provided then auth flag for second holder must be selected ";
		            if(iThirdHldrAuthSignCnt  > 0 && mThirdHolderAuthFlag==false)
		                sErrors = sErrors + "<LI>Signatory : If third holder auth siganotory details are provided then auth flag for third holder must be selected ";


		            if(	mFirstHolderAuthFlag ||
                    mSecondHolderAuthFlag ||
                    mThirdHolderAuthFlag)
		            {
		                var sCategoryText;
		                sCategoryText = document.getElementsByName("txtCategoryText");
		                var icount = document.getElementsByName("txtReference").length
		                var iFirstCnt = 0;
		                var iSecondCnt = 0;
		                var iThirdCnt = 0;

		                for(var i=0 ; i < icount;i++ )
		                { 			 				 				 			
		                    if (sCategoryText.item(i).value!= "" )
		                    {	
		                        if(sCategoryText.item(i).value == "1st Holder Authorised signaroty")
		                            iFirstCnt++;
		                        else if(sCategoryText.item(i).value.trim() == "2nd Holder Authorised signaroty" || sCategoryText.item(i).value.trim() =="2nd  Holder Authorised signaroty") 
		                            iSecondCnt++;
		                        else if(sCategoryText.item(i).value == "3rd Holder Authorised signaroty")
		                            iThirdCnt++;
		                    }
		                }

		                if(iFirstCnt < 1 && mFirstHolderAuthFlag==true)
		                    sErrors = sErrors + "<LI>Signatory : If auth flag for first holder is selected then Provide atleast one first holder first auth signatory ";
		                if(iSecondCnt < 1 && mSecondHolderAuthFlag==true)
		                    sErrors = sErrors + "<LI>Signatory : If auth flag for second holder is selected then Provide atleast one second holder first auth signatory";
		                if(iThirdCnt < 1 && mThirdHolderAuthFlag==true)
		                    sErrors = sErrors + "<LI>Signatory : If auth flag for third holder is selected then Provide atleast one third holder first auth signatory";
		            }
		        }
			
		        if(sErrors == "")
		        {
		            document.all("divErrors").style.display="none";
		            document.all("divErrors").style.visibility="hidden";
		            document.all("s1").innerText="Show Messages";
		            document.all("divErrors").innerHTML = "";
		            document.getElementById('DivToggleErros').style["display"] = "none";
		            document.getElementById('btnSave').style.display = "none";
		        }
		        else
		        {
		            document.all("divErrors").style.display="block";
		            document.all("divErrors").style.visibility="visible";
		            document.all("s1").innerText="Hide Messages";
		            document.all("divErrors").innerHTML = sErrors;
		            document.getElementById('DivToggleErros').style["display"] = "block";
		            return false;
		        }
		        return true;
		    }
		    function fnGetValueList()
		    {
		        var sColumnList = document.all("hdnColumnList").value;
			
		        var arrColumns =   sColumnList.split(',');
		        alert(arrColumns.length);
		        for(var i = 0;i < arrColumns.length;i++)
		        {
		            alert('['+ arrColumns[i] + ']')
		            alert(document.all(arrColumns[i]).value.trim());
		        } 
		    }
		    function EnableCriteria()
		    {
		        document.getElementById("btnEnableCriteria").disabled = true;
		        document.getElementById("btnShowDetails").disabled = false;
		        document.getElementById("txtClientId").readonly = false;
		        document.getElementById("btnPrev").disabled = true;
		        document.getElementById("btnNext").disabled = true;
		    }
		    function SetPrevTab()
		    {
		        var ModificationTypeCode;
		        var sModificationForCSV = document.all("hdnModificationForCSV").value;
		        if (sModificationForCSV != "")
		        {
		            var arrModificationFor = sModificationForCSV.split(',');
		            for(var i = arrModificationFor.length ; i >= 0;i--)
		            {
		                ModificationTypeCode = arrModificationFor[i];
		                if(ModificationTypeCode < gModificationTypeCode)
		                {
		                    if(i ==	 0)
		                        document.getElementById("btnPrev").disabled = true;
		                    break;
		                }
		            }
		            fnShowTab(ModificationTypeCode);
		        }
		        document.getElementById("btnNext").disabled = false;
		    }
		    function SetNextTab()
		    {
		        var ModificationTypeCode;
		        var sModificationForCSV = document.all("hdnModificationForCSV").value;
		        if (sModificationForCSV != "")
		        {
		            var arrModificationFor = sModificationForCSV.split(',');
		            for(var i = 0 ; i < arrModificationFor.length;i++)
		            {
		                ModificationTypeCode = arrModificationFor[i];
		                if(ModificationTypeCode > gModificationTypeCode)
		                {
		                    if(i+1 ==	 arrModificationFor.length)
		                        document.getElementById("btnNext").disabled = true;
		                    break;
		                }
		            }
		            fnShowTab(ModificationTypeCode);
		        }
		        document.getElementById("btnPrev").disabled = false;
		    }
		    function fnSelectAll(chkSelectAll)
		    {
		        if(!document.getElementById("btnEnableCriteria").disabled)
		        {
		            window.event.returnValue = 0;
		            alert("Please select Enable criteria Option to change current selections");
		            return;
		        }
			
		        var chkBoxList = document.getElementsByName("chkModificationFor");
		        for (var i=0;i<chkBoxList.length; i++)
		        {
		            if(chkBoxList[i].value == "32768")
		                chkBoxList[i].checked = false;
		            else
		                chkBoxList[i].checked = chkSelectAll.checked;
		        }
            }
            //Function added to disable right click function on signature IFrames
            function disableContextMenu() {
                window.frames["frmClientSignature"].document.oncontextmenu = function () { return false; };
            }

            //NSDL POA
            function calculateDateDifference(startDate, endDate) {   
                // Parse the dates in DD/MM/YYYY format
                var startParts = startDate.split('/');
                var endParts = endDate.split('/');

                var startDay = parseInt(startParts[0], 10);
                var startMonth = parseInt(startParts[1], 10) - 1; // Month is 0-indexed
                var startYear = parseInt(startParts[2], 10);

                var endDay = parseInt(endParts[0], 10);
                var endMonth = parseInt(endParts[1], 10) - 1; // Month is 0-indexed
                var endYear = parseInt(endParts[2], 10);

                // Create Date objects
                var start = new Date(startYear, startMonth, startDay);
                var end = new Date(endYear, endMonth, endDay);

                // Calculate the difference in milliseconds
                var differenceInTime = "";

                if (start > end) {
                     differenceInTime = start.getTime() - end.getTime();
                } else {
                    differenceInTime = end.getTime() - start.getTime();
                }

                // Convert milliseconds to days
                var differenceInDays = Math.ceil(differenceInTime / (1000 * 60 * 60 * 24));

                //return `${differenceInDays}`;
                return differenceInDays;
            }

            function parseDate(dateString) {
                // Split the date string by slash (assuming format MM/DD/YYYY)
                var parts = dateString.split('/');
                if (parts.length === 3) {
                    // Return a Date object using ISO format
                    return new Date(parts[0],parts[2],parts[1] - 1); // Month is zero-based (0 = January)
                }
                return new Date(dateString); // Fallback to normal parsing if the format is not MM/DD/YYYY
            }
 
            function areDatesNotEqual(date1, date2, mode) {
                // Parse the dates
                var d1 = parseDate(date1);
                var d2 = parseDate(date2);
 
                // Validate dates
                if (isNaN(d1.getTime()) || isNaN(d2.getTime())) {
                    return false; // Consider invalid dates as not equal
                }
 
                // Compare year, month, and day for inequality
                if (mode === "Equal") {
                    // Return true if the dates are not equal
                    return (
                        d1.getFullYear() !== d2.getFullYear() ||
                        d1.getMonth() !== d2.getMonth() ||
                        d1.getDate() !== d2.getDate()
                    );
                } else {
                    // Check if d1 is greater than d2
                    if (
                        d1.getFullYear() >= d2.getFullYear() ||
                        (d1.getFullYear() === d2.getFullYear() && d1.getMonth() >= d2.getMonth()) ||
                        (d1.getFullYear() === d2.getFullYear() && d1.getMonth() === d2.getMonth() && d1.getDate() >= d2.getDate())
                    ) {
                        return false; // d1 is greater than d2, return false
                    }
                    // Otherwise, return true (d1 is not greater than d2 and is not equal)
                    return true;
                }
            }
            //NSDL POA
        </script>
	</HEAD>
	<body onload="bodyOnLoad()">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; HEIGHT: 408px; VISIBILITY: visible; TOP: 10px; LEFT: 50px"><asp:label id="lblTitle" runat="server" CssClass="PageTitle" Width="360px" Font-Size="Small"
				Font-Bold="True">Client Account Modification</asp:label>
			<p></p>
			<asp:label id="lblMessage" runat="server" ForeColor="Red" EnableViewState="False"></asp:label>
			<form id="Form1" method="post" runat="server">
				<TABLE id="tblClientId" cellSpacing="1" cellPadding="1" width="100%">
					<tr align="left">
						<td width="15%" style="HEIGHT: 23px">Client Id</td>
						<td width="18%" style="HEIGHT: 23px"><asp:textbox id="txtClientId" onblur="txtClientId_onBlur();" runat="server" Width="104" MaxLength="8"
								Height="20" onchange="txtClientId_onChange();"></asp:textbox>&nbsp;<BUTTON class="InputButton" id="cmdSearchClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSourceClient_Onclick();"
								tabIndex="0">...</BUTTON>
						</td>
						<td width="10%" style="HEIGHT: 23px">First Holder</td>
						<td id="tdHolder1" style="HEIGHT: 23px; FONT-WEIGHT: bold" width="28%" runat="server"></td>
						<td width="10%" style="HEIGHT: 23px">Type/Subtype</td>
						<td id="tdTypeSubtype" style="HEIGHT: 23px; FONT-WEIGHT: bold" runat="server"></td>
					</tr>
					<tr>
						<td width="25">Short Name</td>
						<td id="tdShortName" style="FONT-WEIGHT: bold" runat="server"></td>
						<td width="50">Second Holder</td>
						<td id="tdHolder2" style="FONT-WEIGHT: bold" runat="server"></td>
						<td>Category</td>
						<td id="tdCategory" style="FONT-WEIGHT: bold" runat="server"></td>
					</tr>
					<tr>
						<td width="20">Status</td>
						<td id="tdStatus" style="FONT-WEIGHT: bold" runat="server"></td>
						<td>Third Holder</td>
						<td id="tdHolder3" style="FONT-WEIGHT: bold" runat="server"></td>
						<td>Ac Open Date</td>
						<td id="tdACOpenDate" style="FONT-WEIGHT: bold" runat="server"></td>
					</tr>
					<tr>
						<td>Modification Reason Code</td>
						<td colspan="2">
							<asp:DropDownList ID="ddlReasonCode" runat="server" CssClass="InputSelect" DataTextField="REASON_DESCRIPTION" DataValueField="REASON_CODE" onchange="ShowINTIMATIONDATE()"></asp:DropDownList>
						</td>
						<!-- Added By chandni -->
						<td>
							Receipt Date <input class="InputText" id="txtReceiptDate" style="WIDTH: 88px; HEIGHT: 19px" onkeydown="date_onkeydown()"
								maxlength="10" size="8" name="txtReceiptDate" runat="server" value="dd/mm/yyyy">
							&nbsp;</td>
                        <td colspan="2">
							Date of Intimation to BO <input class="InputText" id="txtDateofIntimationtoBO" style="WIDTH: 88px; HEIGHT: 19px" onkeydown="date_onkeydown()"
								maxlength="10" size="20" name="txtReceiptDate" runat="server" value="dd/mm/yyyy">
							&nbsp;</td>
						<!-- End -->
					</tr>
					<tr>
						<td colSpan="6"><input type="hidden" id="hdntype" runat="server"><input type="hidden" id="hdnsubtype" runat="server">
                            <input type="hidden" id="hdntype1" runat="server"><input type="hidden" id="hdnsubtype2" runat="server">
                            <input type="hidden" id="hdntype_new" runat="server"><input type="hidden" id="hdnsubtype_new" runat="server"><INPUT id="hdnModificationForCSV" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
								name="hdnModificationForCSV" runat="server"><INPUT id="hdnColumnList" style="WIDTH: 32px; HEIGHT: 16px" type="hidden" size="1" name="hdnColumnList"
								runat="server"><INPUT id="hdnValueList" style="WIDTH: 32px; HEIGHT: 16px" type="hidden" size="1" name="hdnValueList"
								runat="server"><INPUT id="hdnModificationId" style="WIDTH: 32px; HEIGHT: 16px" type="hidden" size="1"
								name="hdnModificationId" runat="server"><INPUT id="hdnClientId" style="WIDTH: 32px; HEIGHT: 16px" type="hidden" size="1" name="hdnClientId"
								runat="server"><INPUT id="hdnClientAcType" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1" name="hdnModificationForCSV"
								runat="server"> <INPUT id="hdnBENEFICIARY_TYPE_CODE" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
								name="hdnBENEFICIARY_TYPE_CODE" runat="server"> <INPUT id="hdnBENEFICIARY_SUBTYPE_CODE" style="WIDTH: 16px; HEIGHT: 16px" type="hidden"
								size="1" name="hdnBENEFICIARY_SUBTYPE_CODE" runat="server"> <INPUT id="hdnBENEFICIARY_CATEGORY_CODE" style="WIDTH: 16px; HEIGHT: 16px" type="hidden"
								size="1" name="hdnBENEFICIARY_CATEGORY_CODE" runat="server"> <INPUT id="hdnBENEFICIARY_STATUS_CODE" style="WIDTH: 16px; HEIGHT: 16px" type="hidden"
								size="1" name="hdnBENEFICIARY_STATUS_CODE" runat="server"> <INPUT id="hdnIS_ACHOLDER_MINOR" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
								name="hdnIS_ACHOLDER_MINOR" runat="server"> <INPUT id="hdnNOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG" style="WIDTH: 16px; HEIGHT: 16px"
								type="hidden" size="1" name="hdnNOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG" runat="server">
							<INPUT id="hdnMode" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1" name="hdnMode"
								runat="server"><INPUT id="hdnFormAction" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1" name="hdnFormAction"
								runat="server"> <INPUT id="hdnRejectionCode" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnRejectionCode" runat="server"> <INPUT id="hdnRefNoPOA" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" name="hdnRefNoPOA"
								runat="server"> <INPUT id="hdnAcctId" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" name="hdnAcctId"
								runat="server"> <INPUT id="hdnStatus" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" name="hdnStatus"
								runat="server"><input id="hdnCurrenttab" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
										name="hdnCurrenttab" runat="server">
						</td>
					</tr>
				</TABLE>
				<TABLE>
					<tr vAlign="top">
						<td width="15%">
							<table>
								<TR>
									<td>
										<TABLE id="tblTabs" cellSpacing="0" cellPadding="0" width="100%" runat="server">
											<tr>
												<td class="clsTabSelected" style="FONT-WEIGHT: bold"><input id="chkSelectAll" onclick="fnSelectAll(this)" type="checkbox" name="chkSelectAll"
														CHECKED> Modification For</td>
											</tr>
										</TABLE>
									</td>
								</TR>
								<TR>
									<td><INPUT class="inputButton" id="btnEnableCriteria" style="WIDTH: 90px; HEIGHT: 20px" onclick="EnableCriteria()"
											type="button" value="Enable Criteria" name="btnEnableCriteria" runat="server">&nbsp;
										<INPUT class="inputButton" id="btnShowDetails" style="WIDTH: 90px; HEIGHT: 20px" onclick="return ValidateShowDetails()"
											type="submit" value="Show Details" name="btnShowDetails" runat="server">
									</td>
								</TR>
							</table>
						</td>
						<TD style="HEIGHT: 350px; WEIGHT: 100%" align="left"><asp:panel id="pnlMain" runat="server" EnableViewState="False"></asp:panel>
							<table id="tblModType4096" border="1" width="99%" style="BORDER-BOTTOM:black 1px solid; BORDER-LEFT:black 1px solid; MARGIN:1px; DISPLAY:none; BORDER-TOP:black 1px solid; BORDER-RIGHT:black 1px solid">
								<TR>
									<TD vAlign="top" colSpan="4">
										<TABLE id="tblPOADetails" cellSpacing="1" cellPadding="1" width="80%" bgColor="whitesmoke"
											border="0" runat="server">
											<TR>
												<TH>Holder</TH>
												<TH>POA Type</TH>
												<TH>POA/DDPI ID</TH>
												<TH>From</TH>
												<TH>To</TH>
												<TH>Remarks</TH>
                                                <th>Reg.<br />Request Date</th>
                                                <th>DeReg.<br />Request Date</th>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD vAlign="top">&nbsp; <INPUT class="inputButton" id="cmdAddPOADetails" onclick="cmdAddPOADetails_onClick('','')"
											type="button" value="+" name="cmdAddPOADetails" runat="server">&nbsp;<INPUT id="hdnPOARefNo" type="hidden" name="hdnRefNo" runat="server">
									</TD>
									<TD>&nbsp;</TD>
									<TD></TD>
								</TR>
								<!-- Added By chandni  for coparcener -->
								<tr id="trHufKartaDetails">
									<td colspan="4">
										<%--Appoint as Karta <input id="chkAppointKarta" tabIndex="20" value="" type="checkbox" name="chkAppointKarta"
											runat="server">--%>
									</td>
								</tr>
								<tr id="trHufKartaDetails1">
									<td>
										Father/Husband Name of Karta
										<asp:textbox id="txtFat_Hus_Karta" name="txtFat_Hus_Karta" MaxLength="45" runat="server" Width="104"
											Height="20"></asp:textbox>
									</td>
									<td>
										PAN of Karta
										<asp:textbox id="txtPANKarta" name="txtPANKarta" runat="server" Width="104" Height="20"></asp:textbox>
									</td>
									<td>
										AADHAAR of Karta
										<asp:textbox id="txtAadharKarta" name="txtAadharKarta" MaxLength="12" runat="server" Width="104"
											Height="20"></asp:textbox>
									</td>
									<td>
										Change of Karta Reason
										<asp:dropdownlist id="ddlChangeKarta" runat="server" Width="128px" CssClass="InputSelect">
                                            <asp:ListItem Value="0">--Select--</asp:ListItem>
											<asp:ListItem Value="1">Death of Karta</asp:ListItem>
											<asp:ListItem Value="2">Partial Partition of HUF</asp:ListItem>
										</asp:dropdownlist>
									</td>
								</tr>
                                <tr id="trHufKartaDetails4">
                                    <td>
                                         <BR>
										&nbsp;Gender of Karta <BR>
										<input id="optMaleKarta" tabindex="18" value="optMaleKarta" type="radio" name="optGenderKarta" runat="server">&nbsp;<asp:Label ID="lblkartaMale" runat="server"> Male</asp:Label>
											<input id="optFemaleKarta" tabindex="18" value="optFemaleKarta" type="radio" name="optGenderKarta" runat="server">&nbsp;<asp:Label ID="lblKartaFeMale" runat="server"> Female</asp:Label>
                                        <input id="optTransgenderKarta" tabindex="18" value="optTransgenderKarta" type="radio" name="optGenderKarta" runat="server">&nbsp;<asp:Label ID="lblKartaTransgender" runat="server"> TransGender</asp:Label>
									</td>
                                    <td>
                                         <BR>
                                        Karta&#39;s Date of Birth
                                        
										<input class="InputText" id="txtdateOfBirthOfKarta" style="WIDTH: 88px; HEIGHT: 19px" onkeydown="date_onkeydown()"
								maxlength="10" size="8" name="txtdateOfBirthOfKarta" runat="server" value="dd/mm/yyyy">
									</td>
                                    <td>
										Aadhar Vault Reference Number Of Karta
                                        <BR>
										<asp:textbox id="txtAdharVaultRefNo_Of_Karta" name="txtAdharVaultRefNo_Of_Karta"  runat="server" Width="104"
										maxlength="75"	Height="20"></asp:textbox>
									</td>
                                    <td>
                                       <BR>
										Virtual ID(VID) Of Karta
										<asp:textbox id="txtKartaVID" name="txtKartaVID" MaxLength="16" runat="server" Width="104"
											Height="20"></asp:textbox>
									</td>
                                </tr>
								<tr id="trHufKartaDetails2">
									<td valign="top" colspan="4">
										<table id="tblCoparcener" cellSpacing="1" cellPadding="1" width="80%" bgColor="whitesmoke"
											border="0" runat="server">
											<tr>
												<th>
													Name Of Coparcener/<br>
													Member</th>
												<th>
													Gender</th>
												<th>
													DOB</th>
												<th>
													Relation with Karta</th>
												<th>
													Whether Coparcener/<br>
													member</th>
                                                <th>
													Appoint as karta</th>
											</tr>
										</table>
									</td>
								</tr>
								<tr id="trHufKartaDetails3">
									<td valign="top">&nbsp; <input id="cmdAddCoparcener" class="inputButton" onclick="cmdAddCoparcener_onClick('', '')"
											value="+" type="button" name="cmdAddCoparcener" runat="server">&nbsp; <input style="WIDTH: 24px; HEIGHT: 19px" id="hdnCorpRefNo" size="1" type="hidden" name="hdnCorpRefNo"
											runat="server">
									</td>
								</tr>
								<!-- End -->
							</table>
							<table id="tblModType8192" border="1" width="99%" style="BORDER-BOTTOM:black 1px solid; BORDER-LEFT:black 1px solid; MARGIN:1px; DISPLAY:none; BORDER-TOP:black 1px solid; BORDER-RIGHT:black 1px solid">
								<tr>
									<td colspan="4">
										<asp:panel id="pnlHolderAuthFlag" runat="server" EnableViewState="False"></asp:panel>
									</td>
								</tr>
								<TR>
									<TD vAlign="top" colSpan="4">
										<TABLE id="tblSignatories" cellSpacing="1" cellPadding="1" width="80%" bgColor="whitesmoke"
											border="0" runat="server">
											<TR>
												<TH id="thReference">
													Signatory Id</TH>
												<TH>
													Signatory Name</TH>
												<TH>
													Category</TH>
												<TH>
													Reference</TH></TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD vAlign="top">&nbsp; <INPUT class="inputButton" id="cmdAddSignatory" onclick="cmdAddSignatory_onClick('','')"
											type="button" value="+" name="cmdAddSignatory" runat="server">&nbsp;<INPUT id="hdnRefNo" type="hidden" name="hdnRefNo" runat="server">
										<INPUT id="hdnSigRefNo" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnSigRefNo"
											runat="server">
									</TD>
									<TD>&nbsp; <IMG id="imgClientSign" style="WIDTH: 258px; DISPLAY: none; HEIGHT: 17px" height="17"
											alt="Scan Signature" width="258" border="1" runat="server"></TD>
									<TD></TD>
								</TR>
							</table>
							<table id="tblModType16384" border="1" width="99%" style="BORDER-BOTTOM:black 1px solid; BORDER-LEFT:black 1px solid; MARGIN:1px; DISPLAY:none; BORDER-TOP:black 1px solid; BORDER-RIGHT:black 1px solid">
								<TR>
									<TD style="WIDTH: 252px" width="252"><STRONG>Client Signature</STRONG></TD>
								</TR>
								<TR>
									<TD style="DISPALY: NONE" vAlign="top">&nbsp;<IFRAME id="frmClientSignature" onload="disableContextMenu();" style="WIDTH: 88.21%; HEIGHT: 252px" width="100%"></IFRAME>
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 252px; HEIGHT: 32px" width="252"><INPUT class="inputbutton" id="btnScanClientImage" onclick="Signature_onclick('CLIENT');"
											type="button" value="Scan" name="btnScanClientImage"> <INPUT class="inputbutton" id="btnAttachClientImage" onclick="SignatureFile_onclick('CLIENT');"
											type="button" value="Attach" name="btnAttachClientImage">
										<asp:label id="lblSigFilePath" runat="server" Width="416px" Font-Size="XX-Small" Font-Bold="True"
											ForeColor="Black"></asp:label></TD>
								</TR>
							</table>
						</TD>
					</tr>
				</TABLE>
				<TABLE id="tblButtons" cellSpacing="0" cellPadding="0" width="100%" runat="server">
					<tr class="clsTabSelected" vAlign="top">
						<td id="tdStatusBar" runat="server"></td>
						<td id="tdButtons" align="right"><INPUT class="InputButton" id="btnPrev" style="WIDTH: 80px; HEIGHT: 20px" accessKey="<"
								onclick="SetPrevTab()" type="button" value="< Prev">&nbsp;<INPUT class="InputButton" id="btnNext" style="WIDTH: 80px; HEIGHT: 20px" accessKey=">"
								onclick="SetNextTab()" type="button" value="Next >">&nbsp;<INPUT class="InputButton" id="btnGetToken" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
								accessKey="T" type="submit" value="Get Token" name="btnGetToken" runat="server">&nbsp;<INPUT class="InputButton" id="btnGetAadhar" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
								accessKey="T" type="submit" value="Get Aadhar" name="btnGetAadhar" runat="server">&nbsp;<INPUT class="InputButton" id="btnNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
								onclick="return Reload()" type="submit" value="New" name="btnSave" runat="server">&nbsp;<INPUT class="InputButton" id="btnSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
								onclick="return ValidateInputForm()" type="submit" value="Save" name="btnSave" runat="server">
							<INPUT class="InputButton" id="btnAuthorize" style="WIDTH: 80px; HEIGHT: 20px" accessKey="L"
								onclick="return ValidateInputForm()" type="submit" value="Release" name="btnAuthorize"
								runat="server">&nbsp;<INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
								accessKey="o" onclick="cmdSetRejectionReason_onclick()" type="button" value="Set Reason" name="cmdSetRejectionReason"
								runat="server"> <INPUT class="InputButton" id="btnReject" style="WIDTH: 80px; HEIGHT: 20px" accessKey="R"
								onclick="return btnReject_click()" type="submit" value="Reject" name="btnReject" runat="server">
							<INPUT class="InputButton" id="btnCancel" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="return btnCancel_click()" type="submit" value="Cancel" name="btnCancel" runat="server">
							<INPUT class="InputButton" id="btnBack" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
								accessKey="B" onclick="return true" type="submit" value="Back" name="btnBack" runat="server">
						</td>
					</tr>
				</TABLE>
				<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
					runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
							Messages</u></span>
				</div>
				<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
					runat="server"></SPAN></div>
			</form>
		</DIV>
		<DIV id="categoryDialog" onmouseleave="categoryDialog_onmouseleave();" style="Z-INDEX: 100; POSITION: absolute; BACKGROUND-COLOR: gainsboro; VISIBILITY: hidden; TOP: 10px; LEFT: 200px">
			<TABLE id="tblCategory">
				<TR>
					<TH>
						<FONT color="#00000">Select Category </FONT>
					</TH>
				</TR>
			</TABLE>
		</DIV><script>
                  populatelstAccntType("B.BENEFICIARY_TYPE_CODE");

		      </script>
	</body>
</HTML>
