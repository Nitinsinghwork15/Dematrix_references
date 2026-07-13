<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
	<xsl:output method="html" indent="yes"/>

	<xsl:template match="/">
		<html>
			<script type="text/javascript">
				<![CDATA[
  function set(id, val) {
    try {
      var el = document.getElementById(id);
      if (!el) return;
      var tag = el.tagName.toLowerCase();
      if (tag === "input") {
        var t = (el.type || "").toLowerCase();
        if (t === "checkbox") {
          el.checked = (val == 'Y' || val == '1' || val == 'true');
        } else if (t === "radio") {
          // if radio group name exists, try to set matching radio
          try {
            var radios = document.getElementsByName(el.name);
            for (var i=0;i<radios.length;i++){
              if(radios[i].value == val){ radios[i].checked = true; break; }
            }
          } catch(e){}
          el.value = val;
        } else {
          el.value = (val == null ? "" : val);
        }
      } else if (tag === "select") {
        try { el.value = (val == null ? "" : val); } catch(e){}
      } else {
        el.value = (val == null ? "" : val);
      }
    } catch(e){}
  }

  var lastRowSelected = null;
  function chkrls(flag, ENTRY_BY, chkBox) {
    var loggedUser = document.getElementById("HdnUserId") ? document.getElementById("HdnUserId").value : "";
    if (ENTRY_BY == loggedUser) {
      alert("Maker and Checker cannot be same");
      try { chkBox.checked = false; } catch(e){}
      return;
    }
    // simple enable/disable logic if needed
    try {
      var cmdRelease = document.getElementById("cmdRelease");
      if(cmdRelease) cmdRelease.disabled = !flag;
    } catch(e){}
  }

  function setReturnValue(
    TOKEN_ID, ACCT_ID, HOLDER_SR_NO, CLIENT_ID,
    HOLDER_NAME, HOLDER_FATHER_NAME, HOLDER_PAN, HOLDER_EMAIL,
    HOLDER_MAPIN, HOLDER_MOBILENO, HOLDER_SMS_FLAG, HOLDER_PAN_FLAG,
    HOLDER_BUILDING, HOLDER_STREET, HOLDER_LOCALITY, HOLDER_CITY, HOLDER_PIN,
    HOLDER_PHONE, HOLDER_AUTH_FLAG, HOLDER_AADHAAR, NO_DOWNLOAD_EMAIL_TO_RTA,
    HOLDER_NAME_CHANGE_REASON_CODE, HOLDER_COUNTRY, HOLDER_DOB,
    Holder_Rel_Flag_For_Mobile_No, Holder_Rel_PAN_For_Mobile_No,
    Holder_Rel_Name_For_Mobile_No, Holder_Rel_Flag_For_EMAIL,
    Holder_Rel_PAN_For_EMAIL, Holder_Rel_Name_For_EMAIL,
    Holder_Rel_Code_For_Mobile_No, Holder_Rel_Code_For_EMAIL,
    ALTERNATE_HOLDER_EMAIL, HOLDER_FINANCIAL_STATUS, HOLDER_FATCA_DETAILS,
    HOLDER_FATCA_COUNTRY, HOLDER_FATCA_PLACE, HOLDER_FATCA_TIN,
    HOLDER_FATCA_TIN_COUNTRY, HOLDER_FATCA_TIN_TYPE, HOLDER_GSTIN_NO,
    HOLDER_KYC_REF_NO, HOLDER_NAME_AS_PER_AADHAR, SHARE_HOLDER_AADHAR,
    HOLDER_AADHAR_VAULT_NO, HOLDER_GENDER, IS_HOLDER_AADHAAR_VERIFIED,
    HOLDER_AADHAAR_REASON, HOLDER_VID, HOLDER_ISD_CODE_MOBILE_NO,
    HOLDER_MOBILENO_VERIFICATION_STATUS, HOLDER_EMAILID_VERIFICATION_STATUS,
    HOLDER_CKYC_NO, HOLDER_UCIC, ENTRY_BY, ENTRY_ON, LAST_MODIFIED_BY,
    LAST_MODIFIED_ON
  ) {

   		document.all("pnlForm").style.display = "inline";
        document.all("cmdSave").style.display = "none";
    // Hidden fields
    set("hdnToken", TOKEN_ID);
    set("hdnAcctID", ACCT_ID);
   // set("hdnMode", "U"); // example — you can adjust
    set("hdnDPMVersion", "");

    // Third holder UI controls (IDs exactly as in your ASPX)
	set("lstSerialNumber",HOLDER_SR_NO);
	// ⭐ MAKE SELECT NUMBER READONLY ⭐
        var sn = document.getElementById("lstSerialNumber");
		document.getElementById("hdnSerialNumber").value=document.getElementById("lstSerialNumber").value;
        if (sn) {
           sn.disabled = true;
            sn.style.pointerEvents = "none";
            sn.style.background = "#E9ECEF";
        }

    set("txtTrdHolderName", HOLDER_NAME);
    set("txtTrdPAN", HOLDER_PAN);
    // chkThirdHolderPanNo is checkbox: set by flag (if you want)
    set("ddlPANFlag3rdholder", HOLDER_PAN_FLAG);
    // MAPIN Id
    set("txtTrdMapinId", HOLDER_MAPIN);
    // PAN verify button is not value-set — ignore (cmdVerifyPANTrd)

    // Aadhaar / tokens
    set("txtAadharIdThirdHolder", HOLDER_AADHAAR);
    // Get token / get aadhar buttons left as buttons (no value)
    set("txtNameAsAadharThrdHolder", HOLDER_NAME_AS_PER_AADHAR);
    set("chkShareAadharDetailsThrdHolder", SHARE_HOLDER_AADHAR);
    set("txtAadharVaultRefThrdHolder", HOLDER_AADHAR_VAULT_NO);
    set("txtVIDthiredholder", HOLDER_VID);
    set("chkThrdHldrAadharAuthUIDAI", IS_HOLDER_AADHAAR_VERIFIED);
    set("ddlthrdHldrReasonofAdhrNonupdate", HOLDER_AADHAAR_REASON);
     set("chkThirdHolderPanNo",HOLDER_AUTH_FLAG);
    // Gender radios: attempt to set matching radio by value
    try { 
      if (HOLDER_GENDER) {
        var m = document.getElementById("optThrdHldrMale");
        var f = document.getElementById("optThrdHldrFemale");
        var n = document.getElementById("optThrdHldrNotApplicable");
        if (HOLDER_GENDER == 'M' || HOLDER_GENDER == 'm' || HOLDER_GENDER == '1') { if(m) m.checked = true; }
        else if (HOLDER_GENDER == 'F' || HOLDER_GENDER == 'f') { if(f) f.checked = true; }
        else { if(n) n.checked = true; }
      }
    } catch(e){}

    // Father / DOB
    set("txtTrdFHName", HOLDER_FATHER_NAME);
    set("txtTrdHldrDOB", HOLDER_DOB);

    // Address fields
    set("txtThrdAddrBuild", HOLDER_BUILDING);
    set("txtThrdStreet", HOLDER_STREET);
    set("txtThrdlocality", HOLDER_LOCALITY);
    set("txtThrdCity", HOLDER_CITY);
    set("txtThrdPin", HOLDER_PIN);
    // If you use ddlThrdCity, set its value too
    set("ddlThrdCity", HOLDER_CITY);
    set("ddlThrdCountry", HOLDER_COUNTRY);

    // Phone / Mobile
    set("txtThrdPhone", HOLDER_PHONE);
    set("txtisdcode3holder", HOLDER_ISD_CODE_MOBILE_NO);
    set("txtTrdMobileNo", HOLDER_MOBILENO);
    set("chkTrdSMSFlag", HOLDER_SMS_FLAG);
    set("chkTrdFamilyFlagMobile", Holder_Rel_Flag_For_Mobile_No);
	set("ddlThirdHolderMobileRelation", Holder_Rel_Code_For_Mobile_No);


    set("txtThirdHolderMobileName", Holder_Rel_Name_For_Mobile_No);
    set("txtThirdHolderMobilePAN", Holder_Rel_PAN_For_Mobile_No);

    // Email / Alternate
    set("chkTrdFamilyFlagEmail", Holder_Rel_Flag_For_EMAIL);
    set("txtTrdEmailId", HOLDER_EMAIL);
    set("txtAlternateThirdHolderEmail", ALTERNATE_HOLDER_EMAIL);
    //set("ddlThirdHolderEmailRelation", Holder_Rel_Flag_For_EMAIL);
	set("ddlThirdHolderEmailRelation", Holder_Rel_Code_For_EMAIL);
    set("txtThirdHolderEmailName", Holder_Rel_Name_For_EMAIL);
    set("txtThirdHolderEmailPAN", Holder_Rel_PAN_For_EMAIL);

    // Financial / other selects
    set("lstFinancialStatusThirdHolder", HOLDER_FINANCIAL_STATUS);
    set("chkThirdEmailRTA", NO_DOWNLOAD_EMAIL_TO_RTA);

    // FATCA / GST / KYC
    set("chkTrdHldrFATCAIncome", HOLDER_FATCA_DETAILS);
    set("txtTrdHldrFatcaCountryofBirth", HOLDER_FATCA_COUNTRY);
    set("txtTrdHlderFatcaPlaceofBirth", HOLDER_FATCA_PLACE);
    set("txtTrdHldrTINNo", HOLDER_FATCA_TIN);
    set("txtTrdHldrTINCountry", HOLDER_FATCA_TIN_COUNTRY);
    set("txtTrdHlderTINType", HOLDER_FATCA_TIN_TYPE);
    set("txtGSTIN", HOLDER_GSTIN_NO);
    set("txtThirdHolderkyc", HOLDER_KYC_REF_NO);
   //set("txtAadharVaultRefThrdHolder", HOLDER_AADHAAR_VAULT_NO);


    // Name as per aadhaar & related
    set("txtNameAsAadharThrdHolder", HOLDER_NAME_AS_PER_AADHAR);
    set("chkShareAadharDetailsThrdHolder", SHARE_HOLDER_AADHAR);
   set("txtAadharVaultRefThrdHolder", HOLDER_AADHAR_VAULT_NO);

    // Verification statuses
    set("txtTrdMobileNo", HOLDER_MOBILENO);
    set("txtTrdEmailId", HOLDER_EMAIL);

    // CKYC / UCIC
   // set("txtCKYC", HOLDER_CKYC_NO);
    set("txtThirdHolderUCIC", HOLDER_UCIC);

    // Audit
    set("txtEntryBy", ENTRY_BY);
    //set("txtTrdHldrDOB", ENTRY_ON); // if you want separate field for entryOn change this as needed
    set("txtLastModifiedBy", LAST_MODIFIED_BY);
    set("txtLastModifiedOn", LAST_MODIFIED_ON);

try {
    // Show the form panel
    var pnl = document.getElementById("pnlForm");
    if (pnl) {
        pnl.style.display = "block";
        pnl.style.visibility = "visible";
    }
	
	if (document.all("chkTrdHldrFATCAIncome")) {
    var tblDetail = document.all("tblThirdHldrfatcaDetail");

    if (document.all("chkTrdHldrFATCAIncome").checked) {
        if (tblDetail) {
            tblDetail.style.display = "inline";
        }
    } else {
        if (tblDetail) {
            tblDetail.style.display = "none";
        }
    }
}
    
	   if (HOLDER_AUTH_FLAG == "Y")
        {
		
            document.all("chkThirdHolderPanNo").checked = true;
        }
        else
        {
            document.all("chkThirdHolderPanNo").checked = false;
        }



    // ⭐ GET MODE FROM HIDDEN FIELD ⭐
    var hdnMode = document.getElementById("hdnMode");
    var mode = hdnMode ? hdnMode.value : "";

    var saveBtn = document.getElementById("cmdSave");
    var updateBtn = document.getElementById("cmdUpdate");
    var delBtn = document.getElementById("cmdCancel");

    if (mode === "VIEW") {
        // VIEW MODE - Hide and disable everything
        if (saveBtn) { 
            saveBtn.style.display = "none"; 
            saveBtn.disabled = true; 
        }
        if (updateBtn) { 
            updateBtn.style.display = "none"; 
            updateBtn.disabled = true; 
        }
        if (delBtn) { 
            delBtn.style.display = "none"; 
            delBtn.disabled = true; 
        }

        // Disable all form controls
        if (pnl) {
            var allInputs = pnl.querySelectorAll("input:not([type='hidden']), select, textarea");
            for (var i = 0; i < allInputs.length; i++) {
                allInputs[i].disabled = true;
                if (allInputs[i].tagName.toLowerCase() === "input") {
                    allInputs[i].readOnly = true;
                }
            }
        }
    } else {
        // EDIT MODE - Show Update and Delete
        if (saveBtn) { 
            saveBtn.style.display = "none"; 
            saveBtn.disabled = true; 
        }
        if (updateBtn) { 
            updateBtn.style.display = "inline"; 
            updateBtn.disabled = false; 
        }
        if (delBtn) { 
            delBtn.style.display = "inline"; 
            delBtn.disabled = false; 
        }
    }

} catch (e) {
    // Avoid console error in IE
    if (window.console && console.log) {
        console.log("Error in setReturnValue: " + e.message);
    }
	}

    // Highlight row (if needed)
    try {
      if (lastRowSelected) lastRowSelected.className = "XMLgridRow";
      // 'this' in onclick belongs to TR when invoked; using event.srcElement
      var tr = event ? (event.srcElement ? event.srcElement : null) : null;
      if (tr) {
        while (tr && tr.tagName.toLowerCase() != 'tr') tr = tr.parentElement;
        if (tr) { tr.className = "XMLgridRow_selected"; lastRowSelected = tr; }
      }
    } catch(e){}

    //return false;
	// === SHOW FORM & ENABLE BUTTONS ON ROW CLICK ===

  }
]]>
			</script>

			<!-- TABLE HEADER -->
			<table border="1" width="100%">
				<thead bgcolor="silver">
					<tr>
						<th>Sr. No</th>
						<th>Holder Name</th>
						<th>Mobile No</th>
						<th>Email</th>
						<th>PAN</th>
						<th>UCIC No</th>
						<th>Entry By</th>
						<th>Entry On</th>
					
					</tr>
				</thead>
				<tbody>
					<xsl:for-each select="NewDataSet/HolderDetails">
						<tr class="XMLgridRow" style="cursor:hand"
                            onclick="setReturnValue(
                        '{TOKEN_ID}',
                        '{ACCT_ID}',
                        '{HOLDER_SR_NO}',
                        '{CLIENT_ID}',
                        '{HOLDER_NAME}',
                        '{HOLDER_FATHER_NAME}',
                        '{HOLDER_PAN}',
                        '{HOLDER_EMAIL}',
                        '{HOLDER_MAPIN}',
                        '{HOLDER_MOBILENO}',
                        '{HOLDER_SMS_FLAG}',
                        '{HOLDER_PAN_FLAG}',
                        '{HOLDER_BUILDING}',
                        '{HOLDER_STREET}',
                        '{HOLDER_LOCALITY}',
                        '{HOLDER_CITY}',
                        '{HOLDER_PIN}',
                        '{HOLDER_PHONE}',
                        '{HOLDER_AUTH_FLAG}',
                        '{HOLDER_AADHAAR}',
                        '{NO_DOWNLOAD_EMAIL_TO_RTA}',
                        '{HOLDER_NAME_CHANGE_REASON_CODE}',
                        '{HOLDER_COUNTRY}',
                        '{HOLDER_DOB}',
                        '{Holder_Rel_Flag_For_Mobile_No}',
                        '{Holder_Rel_PAN_For_Mobile_No}',
                        '{Holder_Rel_Name_For_Mobile_No}',
                        '{Holder_Rel_Flag_For_EMAIL}',
                        '{Holder_Rel_PAN_For_EMAIL}',
                        '{Holder_Rel_Name_For_EMAIL}',
                        '{Holder_Rel_Code_For_Mobile_No}',
                        '{Holder_Rel_Code_For_EMAIL}',
                        '{ALTERNATE_HOLDER_EMAIL}',
                        '{HOLDER_FINANCIAL_STATUS}',
                        '{HOLDER_FATCA_DETAILS}',
                        '{HOLDER_FATCA_COUNTRY}',
                        '{HOLDER_FATCA_PLACE}',
                        '{HOLDER_FATCA_TIN}',
                        '{HOLDER_FATCA_TIN_COUNTRY}',
                        '{HOLDER_FATCA_TIN_TYPE}',
                        '{HOLDER_GSTIN_NO}',
                        '{HOLDER_KYC_REF_NO}',
                        '{HOLDER_NAME_AS_PER_AADHAR}',
                        '{SHARE_HOLDER_AADHAR}',
                        '{HOLDER_AADHAR_VAULT_NO}',
                        '{HOLDER_GENDER}',
                        '{IS_HOLDER_AADHAAR_VERIFIED}',
                        '{HOLDER_AADHAAR_REASON}',
                        '{HOLDER_VID}',
                        '{HOLDER_ISD_CODE_MOBILE_NO}',
                        '{HOLDER_MOBILENO_VERIFICATION_STATUS}',
                        '{HOLDER_EMAILID_VERIFICATION_STATUS}',
                        '{HOLDER_CKYC_NO}',
                        '{HOLDER_UCIC}',
                        '{ENTRY_BY}',
                        '{ENTRY_ON}',
                        '{LAST_MODIFIED_BY}',
                        '{LAST_MODIFIED_ON}'
						
                      
                            

                        );">
							<td>
								<xsl:value-of select="HOLDER_SR_NO"/>
							</td>
							<td>
								<xsl:value-of select="HOLDER_NAME"/>
							</td>
							<td>
								<xsl:value-of select="HOLDER_MOBILENO"/>
							</td>
							<td>
								<xsl:value-of select="HOLDER_EMAIL"/>
							</td>
							<td>
								<xsl:value-of select="HOLDER_PAN"/>
							</td>
							<td><xsl:value-of select="HOLDER_UCIC"/></td>
							<td>
								<xsl:value-of select="ENTRY_BY"/>
							</td>
							<td>
								<xsl:value-of select="ENTRY_ON"/>
							</td>
						
						</tr>
					</xsl:for-each>
				</tbody>
			</table>

		</html>
	</xsl:template>
</xsl:stylesheet>
