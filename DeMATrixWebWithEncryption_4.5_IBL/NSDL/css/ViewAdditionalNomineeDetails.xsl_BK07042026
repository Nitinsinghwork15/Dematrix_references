<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:template match="/">
    <HTML>
      <script>
        <![CDATA[
        var RlsCount = 0;
        var RecordCount = 0;
        var retVal = new Object();
        var lastRowSelected = null;
        var selectedNomineeNo = "";

        function chkrls(flag, ENTRY_BY, ChkBox) {
          var StrUserId = document.all("HdnUserId") ? document.all("HdnUserId").value : "";
          if (ENTRY_BY.trim() == StrUserId) {
            if (document.all("cmdRelease")) document.all("cmdRelease").disabled = true;
            alert("Maker and Checker cannot be same");
            ChkBox.checked = false;
            return;
          }

          if (flag == true) {
            RlsCount = RlsCount + 1;
          } else {
            RlsCount = RlsCount - 1;
            if (RlsCount == -1)
              RlsCount = 0;
          }

          if (RlsCount == 0) {
            if (document.all("cmdRelease")) document.all("cmdRelease").disabled = true;
          } else {
            if (document.all("cmdRelease")) document.all("cmdRelease").disabled = false;
            if (document.all("cmdSave")) document.all("cmdSave").disabled = false;
            if (document.all("cmdUpdate")) document.all("cmdUpdate").disabled = false;
          }
        }

        function setReturnValue(
          TOKEN_ID, ACCT_ID, NOMINEE_SR_NO, CLIENT_ID, NOMINEE_NAME,
          NOMINEE_ADDRESS1, NOMINEE_ADDRESS2, NOMINEE_ADDRESS3, NOMINEE_ADDRESS4, NOMINEE_PIN,
          NOMINEE_RELATIONSHIP_CODE, NOMINEE_IS_MINOR, NOMINEE_DOB, NOMINEE_SHARE_PERCENTAGE,
          NOMINEE_MOBILE_NO, NOMINEE_PHONE_NO, NOMINEE_FAX, NOMINEE_EMAIL_ID,
          NOMINEE_AADHAR, NOMINEE_PAN, NOMINEE_BANK_ACCT_NO, NOMINEE_BANK_ACCT_TYPE,
          NOMINEE_BANK_CODE, NOMINEE_CLIENT_ID, FIRST_GUARDIAN_SAME_FLAG,
          MINOR_NOMINEE_GUARDIAN_NAME, MINOR_NOMINEE_GUARDIAN_ADDR1, MINOR_NOMINEE_GUARDIAN_ADDR2,
          MINOR_NOMINEE_GUARDIAN_ADDR3, MINOR_NOMINEE_GUARDIAN_ADDR4, MINOR_NOMINEE_GUARDIAN_PIN,
          MINOR_NOMINEE_GUARDIAN_MOBILE, MINOR_NOMINEE_GUARDIAN_PHONE, MINOR_NOMINEE_GUARDIAN_FAX,
          MINOR_NOMINEE_GUARDIAN_EMAIL, MINOR_NOMINEE_GUARDIAN_AADHAR, MINOR_NOMINEE_GUARDIAN_PAN,
          NOMINEE_BANK_NAME, NOMINEE_AADHAR_VAULT_NO, MINOR_NOMINEE_GUARDIAN_AADHAR_VAULT_NO,
          NOMINEE_VID, MINOR_NOMINEE_GUARDIAN_VID, NOMINEE_DRIVING_LICENSE, NOMINEE_PASSPORT,
          NOMINEE_STATE, NOMINEE_COUNTRY, NOMINEE_ISDCODE, MINOR_NOMINEE_GUARDIAN_ISDCODE,
          MINOR_NOMINEE_GUARDIAN_COUNTRY, MINOR_NOMINEE_GUARDIAN_STATE,
          NOMINEE_CKYC_NO, NOMINEE_UCIC, NOMINEE_INCAPACITATION_FLAG,
          ENTRY_BY, ENTRY_ON, LAST_MODIFIED_BY, LAST_MODIFIED_ON
        ) {
		document.all("tblnominee3").style.display = "inline";
        var saveBtn   = document.all("cmdSave");
        var updateBtn = document.all("cmdUpdate");
        var cancelBtn = document.all("cmdCancel");

        if (saveBtn)   saveBtn.style.display   = "none";
        if (updateBtn) updateBtn.style.display = "inline";
        if (cancelBtn) cancelBtn.style.display = "inline";

    
		
		    
          // Store selected nominee serial number
          selectedNomineeNo = NOMINEE_SR_NO;
		  
		  if (document.all("ChkFirstNomineeIncapacitationFlag")) {
    document.all("ChkFirstNomineeIncapacitationFlag").checked = (NOMINEE_INCAPACITATION_FLAG == "Y");
  }
           if (document.all("txtThirdNomineeUCIC"))
    document.all("txtThirdNomineeUCIC").value = NOMINEE_UCIC || "";
		  
		  if (document.all("txtThirdfNomineeISDCode")) {
    document.all("txtThirdfNomineeISDCode").value = NOMINEE_ISDCODE || "";
}

if (document.all("txtThirdMinorNomineeGuardianIsdCode")) {
    document.all("txtThirdMinorNomineeGuardianIsdCode").value = MINOR_NOMINEE_GUARDIAN_ISDCODE || "";
}


          // Set Serial Number dropdown
          if (document.all("lstSerialNumber")) {
            document.all("lstSerialNumber").value = NOMINEE_SR_NO;
			document.all("lstSerialNumber").disabled = true;
  
              // Store the value in a hidden field that WILL post back
              if (document.all("hdnSerialNumber")) {
                document.all("hdnSerialNumber").value = NOMINEE_SR_NO;
              }
			//lockDropdown("lstSerialNumber");

			//document.all("lstSerialNumber").style.pointerEvents = "none";
//document.all("lstSerialNumber").style.backgroundColor = "#e9e9e9"; 

          }
		  
		  function lockDropdown(id) {
    var ddl = document.getElementById(id);
    if (ddl) {
        var selected = ddl.value;

        // Block all user interaction
        ddl.onmousedown = function(e) { e.preventDefault(); };
        ddl.onkeydown = function(e) { e.preventDefault(); };
        ddl.onchange = function() { ddl.value = selected; };

        // Optional: readonly visual effect
        ddl.style.backgroundColor = "#e9e9e9";
        ddl.style.opacity = "0.7";
    }
}

          // Set Nominee Name (Text1)
          if (document.all("Text1")) {
            document.all("Text1").value = NOMINEE_NAME || "";
          }

          // Nominee Details - Third Nominee (as per your form structure)
          if (document.all("txtThirdNomineeName")) document.all("txtThirdNomineeName").value = NOMINEE_NAME || "";
          if (document.all("txtThirdNomineeAddress1")) document.all("txtThirdNomineeAddress1").value = NOMINEE_ADDRESS1 || "";
          if (document.all("txtThirdNomineeAddress2")) document.all("txtThirdNomineeAddress2").value = NOMINEE_ADDRESS2 || "";
          if (document.all("txtThirdNomineeAddress3")) document.all("txtThirdNomineeAddress3").value = NOMINEE_ADDRESS3 || "";
          if (document.all("txtThirdNomineeAddress4")) document.all("txtThirdNomineeAddress4").value = NOMINEE_ADDRESS4 || "";
          if (document.all("txtThirdNomineePin")) document.all("txtThirdNomineePin").value = NOMINEE_PIN || "";
          
          // Contact Details
          if (document.all("txtThirdNomineeMobileNo")) document.all("txtThirdNomineeMobileNo").value = NOMINEE_MOBILE_NO || "";
          if (document.all("txtThirdNomineePhoneNo")) document.all("txtThirdNomineePhoneNo").value = NOMINEE_PHONE_NO || "";
          if (document.all("txtThirdNomineeFax")) document.all("txtThirdNomineeFax").value = NOMINEE_FAX || "";
          if (document.all("txtThirdNomineeEmailId")) document.all("txtThirdNomineeEmailId").value = NOMINEE_EMAIL_ID || "";
          
          // Identity Details
          if (document.all("txtThirdNomineeAadhar")) document.all("txtThirdNomineeAadhar").value = NOMINEE_AADHAR || "";
          if (document.all("txtThirdNomineeVaultRefNumber")) document.all("txtThirdNomineeVaultRefNumber").value = NOMINEE_AADHAR_VAULT_NO || "";
          if (document.all("txtVIDThirednominee")) document.all("txtVIDThirednominee").value = NOMINEE_VID || "";
          if (document.all("txtThirdNomineePan")) document.all("txtThirdNomineePan").value = NOMINEE_PAN || "";
		   if (NOMINEE_PAN!="") document.all("txtThirdNomineePan").disabled = false;
		  if (NOMINEE_PAN!="") document.all("chkThirdNomineePanNo").checked = true;
		  if (MINOR_NOMINEE_GUARDIAN_PAN!="") document.all("txtThirdMinorNomineeGuardianPan").disabled = false;
		  if (MINOR_NOMINEE_GUARDIAN_PAN!="") document.all("ChkThrdNomineeGrdPan").checked = true;
          if (document.all("txtThirdNomineeDrivingLicense")) document.all("txtThirdNomineeDrivingLicense").value = NOMINEE_DRIVING_LICENSE || "";
          if (document.all("txtThirdNomineePassport")) document.all("txtThirdNomineePassport").value = NOMINEE_PASSPORT || "";
          
          // Bank Details
          if (document.all("txtThirdNomineeBankAcctNo")) document.all("txtThirdNomineeBankAcctNo").value = NOMINEE_BANK_ACCT_NO || "";
          if (document.all("txtThirdNomineeBankAcctName")) document.all("txtThirdNomineeBankAcctName").value = NOMINEE_BANK_NAME || "";
          if (document.all("txtThirdNomineeBankCode")) document.all("txtThirdNomineeBankCode").value = NOMINEE_BANK_CODE || "";
          if (document.all("txtThirdNomineeClientId")) document.all("txtThirdNomineeClientId").value = NOMINEE_CLIENT_ID || "";
          
          // Bank Account Type
          if (document.all("ddlThirdNomineeBankAcctType") && NOMINEE_BANK_ACCT_TYPE) {
            document.all("ddlThirdNomineeBankAcctType").value = NOMINEE_BANK_ACCT_TYPE;
          }
          
          // Share Percentage
          if (document.all("txtThirdNomineeSharePercentage")) document.all("txtThirdNomineeSharePercentage").value = NOMINEE_SHARE_PERCENTAGE || "";
          
          // Country and State
		  if (document.all("ddlThirdfNomineeState") && NOMINEE_STATE) {
            document.all("ddlThirdfNomineeState").value = NOMINEE_STATE;
          }
          if (document.all("ddlThirdfNomineeCountry") && NOMINEE_COUNTRY) {
            document.all("ddlThirdfNomineeCountry").value = NOMINEE_COUNTRY;
			
			if (document.all("ddlThirdfNomineeState")) {
        // if country is NOT India (356)
        if (document.all("ddlThirdfNomineeCountry").value != "356") {
            document.all("ddlThirdfNomineeState").value = "";
            document.all("ddlThirdfNomineeState").disabled = true;
        } else {
            document.all("ddlThirdfNomineeState").disabled = false;
        }
    }
          }
          
		  if (document.all("ddlThrdNomineeGrdState") && MINOR_NOMINEE_GUARDIAN_STATE) {
            document.all("ddlThrdNomineeGrdState").value = MINOR_NOMINEE_GUARDIAN_STATE;
          }
		  if (document.all("ddlThrdNomineeGrdCountry") && MINOR_NOMINEE_GUARDIAN_COUNTRY) {
            document.all("ddlThrdNomineeGrdCountry").value = MINOR_NOMINEE_GUARDIAN_COUNTRY;
			
						if (document.all("ddlThrdNomineeGrdState")) {
        if (document.all("ddlThrdNomineeGrdCountry").value != "356") {
            document.all("ddlThrdNomineeGrdState").value = "";
            document.all("ddlThrdNomineeGrdState").disabled = true;
        } else {
            document.all("ddlThrdNomineeGrdState").disabled = false;
        }
    }
          }
          
          
          // Relationship
          if (document.all("ddlThirdNomineeRelationshipCode") && NOMINEE_RELATIONSHIP_CODE) {
            document.all("ddlThirdNomineeRelationshipCode").value = NOMINEE_RELATIONSHIP_CODE;
          }
          
          // Minor Status
          if (document.all("chkThirdNomineeIsMinor")) {
            document.all("chkThirdNomineeIsMinor").checked = (NOMINEE_IS_MINOR == 'Y' || NOMINEE_IS_MINOR == 'T');
            if (NOMINEE_IS_MINOR == 'Y' || NOMINEE_IS_MINOR == '1') {
              if (document.all("pnlMinorNomineeGuardianDetails3")) {
                document.all("pnlMinorNomineeGuardianDetails3").style.display = "inline";
              }
			  if (document.all("ChkFirstNomineeIncapacitationFlag")) {
                    document.all("ChkFirstNomineeIncapacitationFlag").disabled = true;
                    document.all("ChkFirstNomineeIncapacitationFlag").checked = false; // optional
              }
            }
			else{
			    if (document.all("ChkFirstNomineeIncapacitationFlag")) {
            document.all("ChkFirstNomineeIncapacitationFlag").disabled = false;
        }
		        if (document.all("pnlMinorNomineeGuardianDetails3")) {
                document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
              }
			}
          }
          
          // DOB
          if (document.all("txtThirdNomineeDob")) document.all("txtThirdNomineeDob").value = NOMINEE_DOB || "";
          
          // First Guardian Same Flag
          if (document.all("chkFirstThirdGuardianSameFlag")) {
            document.all("chkFirstThirdGuardianSameFlag").checked = (FIRST_GUARDIAN_SAME_FLAG == 'Y' || FIRST_GUARDIAN_SAME_FLAG == '1');
          }
          
          // Guardian Details
          if (document.all("txtThirdMinorNomineeGuardianName")) document.all("txtThirdMinorNomineeGuardianName").value = MINOR_NOMINEE_GUARDIAN_NAME || "";
          if (document.all("txtThirdMinorNomineeGuardianAddr1")) document.all("txtThirdMinorNomineeGuardianAddr1").value = MINOR_NOMINEE_GUARDIAN_ADDR1 || "";
          if (document.all("txtThirdMinorNomineeGuardianAddr2")) document.all("txtThirdMinorNomineeGuardianAddr2").value = MINOR_NOMINEE_GUARDIAN_ADDR2 || "";
          if (document.all("txtThirdMinorNomineeGuardianAddr3")) document.all("txtThirdMinorNomineeGuardianAddr3").value = MINOR_NOMINEE_GUARDIAN_ADDR3 || "";
          if (document.all("txtThirdMinorNomineeGuardianAddr4")) document.all("txtThirdMinorNomineeGuardianAddr4").value = MINOR_NOMINEE_GUARDIAN_ADDR4 || "";
          if (document.all("txtThirdMinorNomineeGuardianPin")) document.all("txtThirdMinorNomineeGuardianPin").value = MINOR_NOMINEE_GUARDIAN_PIN || "";
          if (document.all("txtThirdMinorNomineeGuardianMobile")) document.all("txtThirdMinorNomineeGuardianMobile").value = MINOR_NOMINEE_GUARDIAN_MOBILE || "";
          if (document.all("txtThirdMinorNomineeGuardianPhone")) document.all("txtThirdMinorNomineeGuardianPhone").value = MINOR_NOMINEE_GUARDIAN_PHONE || "";
          if (document.all("txtThirdMinorNomineeGuardianFax")) document.all("txtThirdMinorNomineeGuardianFax").value = MINOR_NOMINEE_GUARDIAN_FAX || "";
          if (document.all("txtThirdMinorNomineeGuardianEmail")) document.all("txtThirdMinorNomineeGuardianEmail").value = MINOR_NOMINEE_GUARDIAN_EMAIL || "";
          if (document.all("txtThirdMinorNomineeGuardianAadhar")) document.all("txtThirdMinorNomineeGuardianAadhar").value = MINOR_NOMINEE_GUARDIAN_AADHAR || "";
          if (document.all("txtThirdMinorNomineeGuardianVaultRefNo")) document.all("txtThirdMinorNomineeGuardianVaultRefNo").value = MINOR_NOMINEE_GUARDIAN_AADHAR_VAULT_NO || "";
          if (document.all("txtThirdMinorNomineeGuardianVID")) document.all("txtThirdMinorNomineeGuardianVID").value = MINOR_NOMINEE_GUARDIAN_VID || "";
          if (document.all("txtThirdMinorNomineeGuardianPan")) document.all("txtThirdMinorNomineeGuardianPan").value = MINOR_NOMINEE_GUARDIAN_PAN || "";
          
          // Enable/Disable buttons based on mode
          if (document.all("cmdNew")) document.all("cmdNew").style.display = "none";
          if (document.all("cmdSave")) document.all("cmdSave").style.display = "none";
          if (document.all("cmdUpdate")) document.all("cmdUpdate").style.display = "inline";
          if (document.all("cmdCancel")) document.all("cmdCancel").style.display = "inline";
          
          // Set mode to update
          if (document.all("hdnSaveMode")) document.all("hdnSaveMode").value = "U";
        }
        ]]>
      </script>

      <font size="1">
        <TABLE BORDER="1" width="100%">
          <THEAD BGCOLOR="SILVER">
            <TH>Sr. No</TH>
            <TH>Nominee Name</TH>
            <!--<TH>Relationship</TH>-->
			<TH>Relationship</TH>
			<TH>Mobile No</TH>
            <TH>Email ID</TH>
            <TH>Share %</TH>
            <TH>Minor</TH>
			  <TH>PAN</TH>
			  <TH>UCIC</TH>
			  <TH>Entry By</TH>
            <TH>Entry On</TH>
          </THEAD>
          <TBODY>
            <xsl:for-each select="NewDataSet/NomineeDetails">
              <script> RecordCount = RecordCount + 1; </script>
              <TR class="XMLgridRow">
                <xsl:attribute name="style">
                  cursor:hand
                </xsl:attribute>
                <xsl:attribute name="onclick">
                  setReturnValue(
                  '<xsl:value-of select="TOKEN_ID"/>',
                  '<xsl:value-of select="ACCT_ID"/>',
                  '<xsl:value-of select="NOMINEE_SR_NO"/>',
                  '<xsl:value-of select="CLIENT_ID"/>',
                  '<xsl:value-of select="NOMINEE_NAME"/>',
                  '<xsl:value-of select="NOMINEE_ADDRESS1"/>',
                  '<xsl:value-of select="NOMINEE_ADDRESS2"/>',
                  '<xsl:value-of select="NOMINEE_ADDRESS3"/>',
                  '<xsl:value-of select="NOMINEE_ADDRESS4"/>',
                  '<xsl:value-of select="NOMINEE_PIN"/>',
                  '<xsl:value-of select="NOMINEE_RELATIONSHIP_CODE"/>',
                  '<xsl:value-of select="NOMINEE_IS_MINOR"/>',
                  '<xsl:value-of select="NOMINEE_DOB"/>',
                  '<xsl:value-of select="NOMINEE_SHARE_PERCENTAGE"/>',
                  '<xsl:value-of select="NOMINEE_MOBILE_NO"/>',
                  '<xsl:value-of select="NOMINEE_PHONE_NO"/>',
                  '<xsl:value-of select="NOMINEE_FAX"/>',
                  '<xsl:value-of select="NOMINEE_EMAIL_ID"/>',
                  '<xsl:value-of select="NOMINEE_AADHAR"/>',
                  '<xsl:value-of select="NOMINEE_PAN"/>',
                  '<xsl:value-of select="NOMINEE_BANK_ACCT_NO"/>',
                  '<xsl:value-of select="NOMINEE_BANK_ACCT_TYPE"/>',
                  '<xsl:value-of select="NOMINEE_BANK_CODE"/>',
                  '<xsl:value-of select="NOMINEE_CLIENT_ID"/>',
                  '<xsl:value-of select="FIRST_GUARDIAN_SAME_FLAG"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_NAME"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_ADDR1"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_ADDR2"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_ADDR3"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_ADDR4"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_PIN"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_MOBILE"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_PHONE"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_FAX"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_EMAIL"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_AADHAR"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_PAN"/>',
                  '<xsl:value-of select="NOMINEE_BANK_NAME"/>',
                  '<xsl:value-of select="NOMINEE_AADHAR_VAULT_NO"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"/>',
                  '<xsl:value-of select="NOMINEE_VID"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_VID"/>',
                  '<xsl:value-of select="NOMINEE_DRIVING_LICENSE"/>',
                  '<xsl:value-of select="NOMINEE_PASSPORT"/>',
                  '<xsl:value-of select="NOMINEE_STATE"/>',
                  '<xsl:value-of select="NOMINEE_COUNTRY"/>',
                  '<xsl:value-of select="NOMINEE_ISDCODE"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_ISDCODE"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_COUNTRY"/>',
                  '<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_STATE"/>',
                  '<xsl:value-of select="NOMINEE_CKYC_NO"/>',
                  '<xsl:value-of select="NOMINEE_UCIC"/>',
                  '<xsl:value-of select="NOMINEE_INCAPACITATION_FLAG"/>',
                  '<xsl:value-of select="ENTRY_BY"/>',
                  '<xsl:value-of select="ENTRY_ON"/>',
                  '<xsl:value-of select="LAST_MODIFIED_BY"/>',
                  '<xsl:value-of select="LAST_MODIFIED_ON"/>'
                  );
                  if(lastRowSelected != null)
                  lastRowSelected.className="XMLgridRow";
                  this.className="XMLgridRow_selected";
                  lastRowSelected = this;
                </xsl:attribute>
                <font size="2">
                  <TD>
                    <xsl:value-of select="NOMINEE_SR_NO"/>
                  </TD>
                  <TD>
                    <xsl:value-of select="NOMINEE_NAME"/>
                  </TD>
                  <!--<TD>
                    <xsl:value-of select="NOMINEE_RELATIONSHIP_CODE"/>
                  </TD>-->
					<TD>
						<xsl:value-of select="RELATIONSHIP"/>
					</TD>
                  <TD>
                    <xsl:value-of select="NOMINEE_MOBILE_NO"/>
                  </TD>
                  <TD>
                    <xsl:value-of select="NOMINEE_EMAIL_ID"/>
                  </TD>
                  <TD>
                    <xsl:value-of select="NOMINEE_SHARE_PERCENTAGE"/>
                  </TD>
                  <TD>
                    <xsl:choose>
                      <xsl:when test="NOMINEE_IS_MINOR='Y' or NOMINEE_IS_MINOR='1'">Yes</xsl:when>
                      <xsl:otherwise>No</xsl:otherwise>
                    </xsl:choose>
                  </TD>
					
					<TD>
						<xsl:value-of select="NOMINEE_PAN"/>
					</TD>

					<TD>
						<xsl:value-of select="NOMINEE_UCIC"/>
					</TD>
                  <TD>
                    <xsl:value-of select="ENTRY_BY"/>
                  </TD>
                  <TD>
                    <xsl:value-of select="ENTRY_ON"/>
                  </TD>
                  <TD>
                      <xsl:attribute name="id">chkNominee</xsl:attribute>
                      <xsl:attribute name="name">chkNominee</xsl:attribute>
                      <xsl:attribute name="value">
                        <xsl:value-of select="NOMINEE_SR_NO" />
                      </xsl:attribute>
                      <xsl:attribute name="onclick">
                        chkrls(this.checked,'<xsl:value-of select="ENTRY_BY"/>',this);
                      </xsl:attribute>
                  </TD>
                </font>
              </TR>
            </xsl:for-each>
          </TBODY>
        </TABLE>
      </font>
    </HTML>
  </xsl:template>
</xsl:stylesheet>