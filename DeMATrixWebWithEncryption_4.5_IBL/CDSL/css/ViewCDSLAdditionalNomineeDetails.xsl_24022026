<?xml version="1.0"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
	<xsl:output method="html" omit-xml-declaration="yes"/>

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
            if (RlsCount == -1) RlsCount = 0;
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
          TOKEN_ID, ACCT_ID, NOMINEE_SR_NO, CLIENT_ID, 
          NOMINEE_TITLE, NOMINEE_FIRST_NAME, NOMINEE_MIDDLE_NAME, NOMINEE_LAST_NAME, NOMINEE_SUFFIX,
          NOMINEE_ADDRESS1, NOMINEE_ADDRESS2, NOMINEE_ADDRESS3, NOMINEE_ADDRESS4, 
          NOMINEE_CITY, NOMINEE_CITY_SEQ_NO, NOMINEE_PIN, NOMINEE_STATE, NOMINEE_STATE_ISO_CODE,
          NOMINEE_COUNTRY, NOMINEE_COUNTRY_ISO_CODE,
          NOMINEE_RELATIONSHIP_CODE, NOMINEE_IS_MINOR, NOMINEE_DOB, NOMINEE_DEMISE_DATE,
          NOMINEE_SHARE_PERCENTAGE, NOMINEE_MOBILE_NO, NOMINEE_ISDCODE, NOMINEE_PHONE_NO, 
          NOMINEE_FAX, NOMINEE_EMAIL_ID, NOMINEE_AADHAR, NOMINEE_PAN, 
          NOMINEE_AADHAR_VAULT_NO, NOMINEE_VID, NOMINEE_DRIVING_LICENSE, NOMINEE_PASSPORT,
          NOMINEE_CKYC_NO, NOMINEE_UCIC, NOMINEE_BANK_ACCT_NO, NOMINEE_BANK_ACCT_TYPE,
          NOMINEE_BANK_CODE, NOMINEE_BANK_NAME, NOMINEE_CLIENT_ID, 
          RESIDUAL_SECURITIES_FLAG, NOMINEE_INCAPACITATION_FLAG,
          FIRST_GUARDIAN_SAME_FLAG,
          MINOR_NOMINEE_GUARDIAN_TITLE, MINOR_NOMINEE_GUARDIAN_FIRST_NAME, 
          MINOR_NOMINEE_GUARDIAN_MIDDLE_NAME, MINOR_NOMINEE_GUARDIAN_LAST_NAME, 
          MINOR_NOMINEE_GUARDIAN_SUFFIX,
          MINOR_NOMINEE_GUARDIAN_ADDR1, MINOR_NOMINEE_GUARDIAN_ADDR2,
          MINOR_NOMINEE_GUARDIAN_ADDR3, MINOR_NOMINEE_GUARDIAN_ADDR4,MINOR_NOMINEE_GUARDIAN_CITY, 
          MINOR_NOMINEE_GUARDIAN_CITY_SEQ_NO, MINOR_NOMINEE_GUARDIAN_PIN,
          MINOR_NOMINEE_GUARDIAN_MOBILE, MINOR_NOMINEE_GUARDIAN_ISDCODE,
          MINOR_NOMINEE_GUARDIAN_PHONE, MINOR_NOMINEE_GUARDIAN_FAX,
          MINOR_NOMINEE_GUARDIAN_EMAIL, MINOR_NOMINEE_GUARDIAN_AADHAR, 
          MINOR_NOMINEE_GUARDIAN_PAN, MINOR_NOMINEE_GUARDIAN_AADHAR_VAULT_NO,
          MINOR_NOMINEE_GUARDIAN_COUNTRY, MINOR_NOMINEE_GUARDIAN_COUNTRY_ISO_CODE,
          MINOR_NOMINEE_GUARDIAN_STATE, MINOR_NOMINEE_GUARDIAN_STATE_ISO_CODE,
          MINOR_NOMINEE_GUARDIAN_RELATIONSHIP,
          ENTRY_BY, ENTRY_ON, LAST_MODIFIED_BY, LAST_MODIFIED_ON
        ) {
          if (document.all("tblnominee3")) document.all("tblnominee3").style.display = "inline";

          var saveBtn   = document.all("cmdSave");
          var updateBtn = document.all("cmdUpdate");
          var cancelBtn = document.all("cmdCancel");

          if (saveBtn)   saveBtn.style.display   = "none";
          if (updateBtn) updateBtn.style.display = "inline";
          if (cancelBtn) cancelBtn.style.display = "inline";

          selectedNomineeNo = NOMINEE_SR_NO;
		  
		    if (document.all("ChkFirstNomineeIncapacitationFlag")) {
  document.all("ChkFirstNomineeIncapacitationFlag").checked = (NOMINEE_INCAPACITATION_FLAG == "Y");
}

          // serial & hidden
          if (document.all("lstSerialNumber")) {
            document.all("lstSerialNumber").value = NOMINEE_SR_NO;
            document.all("lstSerialNumber").disabled = true;
            if (document.all("hdnSerialNumber")) document.all("hdnSerialNumber").value = NOMINEE_SR_NO;
            try {
              var ddl = document.getElementById("lstSerialNumber");
              if (ddl) { ddl.onmousedown = function(e) { if (e) e.preventDefault(); return false; }; ddl.style.backgroundColor = "#e9e9e9"; }
            } catch (e) {}
          }

          // populate fields (defensive)
          if (document.all("txtThirdNomineeTitle")) document.all("txtThirdNomineeTitle").value = NOMINEE_TITLE || "";
          if (document.all("txtThirdNomineeFirstName")) document.all("txtThirdNomineeFirstName").value = NOMINEE_FIRST_NAME || "";
          if (document.all("txtThirdNomineeMiddleName")) document.all("txtThirdNomineeMiddleName").value = NOMINEE_MIDDLE_NAME || "";
          if (document.all("txtThirdNomineeLastName")) document.all("txtThirdNomineeLastName").value = NOMINEE_LAST_NAME || "";
          if (document.all("txtThirdNomineeSuffix")) document.all("txtThirdNomineeSuffix").value = NOMINEE_SUFFIX || "";

          if (document.all("txtThirdNomineeAddress1")) document.all("txtThirdNomineeAddress1").value = NOMINEE_ADDRESS1 || "";
          if (document.all("txtThirdNomineeAddress2")) document.all("txtThirdNomineeAddress2").value = NOMINEE_ADDRESS2 || "";
          if (document.all("txtThirdNomineeAddress3")) document.all("txtThirdNomineeAddress3").value = NOMINEE_ADDRESS3 || "";
          if (document.all("txtThirdNomineePin")) document.all("txtThirdNomineePin").value = NOMINEE_PIN || "";
          if (document.all("txtThirdNomineeCity")) document.all("txtThirdNomineeCity").value = NOMINEE_CITY || "";
          if (document.all("hdnThrdNomCitySeqNo")) document.all("hdnThrdNomCitySeqNo").value = NOMINEE_CITY_SEQ_NO || "";
          if (document.all("txtThirdNomineeState")) document.all("txtThirdNomineeState").value = NOMINEE_STATE || "";
          if (document.all("hdnThrdNomStateIsoCode")) document.all("hdnThrdNomStateIsoCode").value = NOMINEE_STATE_ISO_CODE || "";
          if (document.all("txtThirdNomineeCountry")) document.all("txtThirdNomineeCountry").value = NOMINEE_COUNTRY || "";
          if (document.all("hdnThirdNomineeCountryISOCode")) document.all("hdnThirdNomineeCountryISOCode").value = NOMINEE_COUNTRY_ISO_CODE || "";

          if (document.all("txtThirdNomineeISDCode")) document.all("txtThirdNomineeISDCode").value = NOMINEE_ISDCODE || "91";
          if (document.all("txtThirdNomineePhone")) document.all("txtThirdNomineePhone").value = NOMINEE_MOBILE_NO || NOMINEE_PHONE_NO || "";
          if (document.all("txtThirdNomineeFax")) document.all("txtThirdNomineeFax").value = NOMINEE_FAX || "";
          if (document.all("txtThirdNomineeEmailId")) document.all("txtThirdNomineeEmailId").value = NOMINEE_EMAIL_ID || "";

          if (document.all("txtThirdNomineePan")) document.all("txtThirdNomineePan").value = NOMINEE_PAN || "";
          if (document.all("txtThirdNomineeDrivingLicense")) document.all("txtThirdNomineeDrivingLicense").value = NOMINEE_DRIVING_LICENSE || "";
          if (document.all("txtThirdNomineePassport")) document.all("txtThirdNomineePassport").value = NOMINEE_PASSPORT || "";
          if (document.all("txtThirdNomineeUid")) document.all("txtThirdNomineeUid").value = NOMINEE_AADHAR || "";
          if (document.all("txtThirdNomineeAadharRefNo")) document.all("txtThirdNomineeAadharRefNo").value = NOMINEE_AADHAR_VAULT_NO || "";
          if (document.all("txtThirdNomineeVID")) document.all("txtThirdNomineeVID").value = NOMINEE_VID || "";
          if (document.all("txtThirdNomineeCKYC")) document.all("txtThirdNomineeCKYC").value = NOMINEE_CKYC_NO || "";
          if (document.all("txtThirdNomineeUCIC")) document.all("txtThirdNomineeUCIC").value = NOMINEE_UCIC || "";

          if (document.all("txtThirdNomineeOtherBankAcctNo")) document.all("txtThirdNomineeOtherBankAcctNo").value = NOMINEE_BANK_ACCT_NO || "";
          if (document.all("txtThirdNomineeOtherBankName")) document.all("txtThirdNomineeOtherBankName").value = NOMINEE_BANK_NAME || "";
          if (document.all("txtThirdNomineeOtherBankCode")) document.all("txtThirdNomineeOtherBankCode").value = NOMINEE_BANK_CODE || "";
          if (document.all("txtThirdNomineeOtherClientId")) document.all("txtThirdNomineeOtherClientId").value = NOMINEE_CLIENT_ID || "";
          if (document.all("ddlThirdNomineeOtherBankAcctType") && typeof NOMINEE_BANK_ACCT_TYPE !== "undefined") document.all("ddlThirdNomineeOtherBankAcctType").value = NOMINEE_BANK_ACCT_TYPE;

          if (document.all("ddlThirdNomineeRelationshipCode")) document.all("ddlThirdNomineeRelationshipCode").value = NOMINEE_RELATIONSHIP_CODE || "";
          if (document.all("txtThirdNomineeSharePercentage")) document.all("txtThirdNomineeSharePercentage").value = NOMINEE_SHARE_PERCENTAGE || "";

          if (document.all("chkThirdNomineeResidualSecuritiesFlag")) document.all("chkThirdNomineeResidualSecuritiesFlag").checked = (RESIDUAL_SECURITIES_FLAG == 'Y' || RESIDUAL_SECURITIES_FLAG == '1');
          if (document.all("chkThirdNomineeIncapacitationFlag")) document.all("chkThirdNomineeIncapacitationFlag").checked = (NOMINEE_INCAPACITATION_FLAG == 'Y' || NOMINEE_INCAPACITATION_FLAG == '1');

          //if (document.all("chkThirdNomineeIsMinor")) {
            //document.all("chkThirdNomineeIsMinor").checked = (NOMINEE_IS_MINOR == 'Y' || NOMINEE_IS_MINOR == 'T' || NOMINEE_IS_MINOR == '1');
            //if (NOMINEE_IS_MINOR == 'Y' || NOMINEE_IS_MINOR == '1') {
              //if (document.all("pnlMinorNomineeGuardianDetails3")) document.all("pnlMinorNomineeGuardianDetails3").style.display = "inline";
            //}
          //}
		  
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
          if (document.all("txtThirdNomineeDob")) document.all("txtThirdNomineeDob").value = NOMINEE_DOB || "";
          if (document.all("txtThirdNomineeDemiseDate")) document.all("txtThirdNomineeDemiseDate").value = NOMINEE_DEMISE_DATE || "";

          if (document.all("chkFirstThirdGuardianSameFlag")) document.all("chkFirstThirdGuardianSameFlag").checked = (FIRST_GUARDIAN_SAME_FLAG == 'Y' || FIRST_GUARDIAN_SAME_FLAG == '1');

          if (document.all("txtThrdNomineeGuardianTitle")) document.all("txtThrdNomineeGuardianTitle").value = MINOR_NOMINEE_GUARDIAN_TITLE || "";
          if (document.all("txtThrdNomineeGuardianFirstName")) document.all("txtThrdNomineeGuardianFirstName").value = MINOR_NOMINEE_GUARDIAN_FIRST_NAME || "";
          if (document.all("txtThrdNomineeGuardianMiddleName")) document.all("txtThrdNomineeGuardianMiddleName").value = MINOR_NOMINEE_GUARDIAN_MIDDLE_NAME || "";
          if (document.all("txtThrdNomineeGuardianLastName")) document.all("txtThrdNomineeGuardianLastName").value = MINOR_NOMINEE_GUARDIAN_LAST_NAME || "";
          if (document.all("txtThrdNomineeGuardianSuffix")) document.all("txtThrdNomineeGuardianSuffix").value = MINOR_NOMINEE_GUARDIAN_SUFFIX || "";

          if (document.all("txtThrdNomineeGuardianAddress1")) document.all("txtThrdNomineeGuardianAddress1").value = MINOR_NOMINEE_GUARDIAN_ADDR1 || "";
          if (document.all("txtThrdNomineeGuardianAddress2")) document.all("txtThrdNomineeGuardianAddress2").value = MINOR_NOMINEE_GUARDIAN_ADDR2 || "";
          if (document.all("txtThrdNomineeGuardianAddress3")) document.all("txtThrdNomineeGuardianAddress3").value = MINOR_NOMINEE_GUARDIAN_ADDR3 || "";
          if (document.all("txtThrdNomineeGuardianPin")) document.all("txtThrdNomineeGuardianPin").value = MINOR_NOMINEE_GUARDIAN_PIN || "";
          if (document.all("txtThrdNomineeGuardianCity")) document.all("txtThrdNomineeGuardianCity").value = MINOR_NOMINEE_GUARDIAN_CITY || "";
          if (document.all("hdnThrdNomGuarCitySeqNo")) document.all("hdnThrdNomGuarCitySeqNo").value = MINOR_NOMINEE_GUARDIAN_CITY_SEQ_NO || "";
          if (document.all("txtThrdNomineeGuardianState")) document.all("txtThrdNomineeGuardianState").value = MINOR_NOMINEE_GUARDIAN_STATE || "";
          if (document.all("hdnThrdNomGuarStateIsoCode")) document.all("hdnThrdNomGuarStateIsoCode").value = MINOR_NOMINEE_GUARDIAN_STATE_ISO_CODE || "";
          if (document.all("txtThrdNomineeGuardianCountry")) document.all("txtThrdNomineeGuardianCountry").value = MINOR_NOMINEE_GUARDIAN_COUNTRY || "";
          if (document.all("hdnThirdMinorNomGuarCountryISOCode")) document.all("hdnThirdMinorNomGuarCountryISOCode").value = MINOR_NOMINEE_GUARDIAN_COUNTRY_ISO_CODE || "";

          if (document.all("txtThirdNomineeGuarISDCode")) document.all("txtThirdNomineeGuarISDCode").value = MINOR_NOMINEE_GUARDIAN_ISDCODE || "91";
          if (document.all("txtThirdNomineeGuarPhone")) document.all("txtThirdNomineeGuarPhone").value = MINOR_NOMINEE_GUARDIAN_MOBILE || MINOR_NOMINEE_GUARDIAN_PHONE || "";
          if (document.all("txtThrdNomineeGuardianFax")) document.all("txtThrdNomineeGuardianFax").value = MINOR_NOMINEE_GUARDIAN_FAX || "";
          if (document.all("txtThrdNomineeGuardianEmail")) document.all("txtThrdNomineeGuardianEmail").value = MINOR_NOMINEE_GUARDIAN_EMAIL || "";

          if (document.all("txtThrdNomineeGuardianAadhar")) document.all("txtThrdNomineeGuardianAadhar").value = MINOR_NOMINEE_GUARDIAN_AADHAR || "";
          if (document.all("txtThrdNomineeGuardianVaultRefNo")) document.all("txtThrdNomineeGuardianVaultRefNo").value = MINOR_NOMINEE_GUARDIAN_AADHAR_VAULT_NO || "";
          if (document.all("txtThrdNomineeGuardianPan")) document.all("txtThrdNomineeGuardianPan").value = MINOR_NOMINEE_GUARDIAN_PAN || "";

          if (document.all("ddlThirdNomineeGuardianRelationship")) document.all("ddlThirdNomineeGuardianRelationship").value = MINOR_NOMINEE_GUARDIAN_RELATIONSHIP || "";

          if (document.all("hdnSaveMode")) document.all("hdnSaveMode").value = "U";
          if (document.all("cmdNew")) document.all("cmdNew").style.display = "none";
        }
        ]]>
			</script>

			<font size="1">
				<TABLE BORDER="1" width="100%">
					<THEAD BGCOLOR="SILVER">
						<TH>Sr. No</TH>
						<TH>Name</TH>
						<TH>Relationship</TH>
						<TH>Mobile No</TH>
						<TH>Email ID</TH>
						<TH>Share %</TH>
						<TH>Minor</TH>
						<TH>PAN</TH>
						<!--<TH>UCIC</TH>-->
						<TH>Entry By</TH>
						<TH>Entry On</TH>
					</THEAD>
					<TBODY>
						<!-- iterate rows whether XML returns <Table> or <NomineeDetails> -->
						<xsl:for-each select="//Table | //NomineeDetails">
							<script> RecordCount = RecordCount + 1; </script>
							<TR class="XMLgridRow">
								<xsl:attribute name="style">cursor:hand</xsl:attribute>

								<!-- safe onclick: explicit xsl:value-of for each parameter -->
								<xsl:attribute name="onclick">
									<xsl:text>setReturnValue(</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="TOKEN_ID"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="ACCT_ID"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_SR_NO"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="CLIENT_ID"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_TITLE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_FIRST_NAME"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_MIDDLE_NAME"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_LAST_NAME"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_SUFFIX"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_ADDRESS1"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_ADDRESS2"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_ADDRESS3"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_ADDRESS4"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_CITY"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_CITY_SEQ_NO"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_PIN"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_STATE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_STATE_ISO_CODE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_COUNTRY"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_COUNTRY_ISO_CODE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_RELATIONSHIP_CODE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_IS_MINOR"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_DOB"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_DEMISE_DATE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_SHARE_PERCENTAGE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_MOBILE_NO"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_ISDCODE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_PHONE_NO"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_FAX"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_EMAIL_ID"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_AADHAR"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_PAN"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_AADHAR_VAULT_NO"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_VID"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_DRIVING_LICENSE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_PASSPORT"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_CKYC_NO"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_UCIC"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_BANK_ACCT_NO"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_BANK_ACCT_TYPE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_BANK_CODE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_BANK_NAME"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_CLIENT_ID"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="RESIDUAL_SECURITIES_FLAG"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="NOMINEE_INCAPACITATION_FLAG"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="FIRST_GUARDIAN_SAME_FLAG"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_TITLE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_FIRST_NAME"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_MIDDLE_NAME"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_LAST_NAME"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_SUFFIX"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_ADDR1"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_ADDR2"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_ADDR3"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_ADDR4"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

	<xsl:text>'</xsl:text><xsl:value-of select="MINOR_NOMINEE_GUARDIAN_CITY"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_CITY_SEQ_NO"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_PIN"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_MOBILE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_ISDCODE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_PHONE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_FAX"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_EMAIL"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_AADHAR"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_PAN"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_AADHAR_VAULT_NO"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_COUNTRY"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_COUNTRY_ISO_CODE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_STATE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_STATE_ISO_CODE"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="MINOR_NOMINEE_GUARDIAN_RELATIONSHIP"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>

									<xsl:text>'</xsl:text>
									<xsl:value-of select="ENTRY_BY"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="ENTRY_ON"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="LAST_MODIFIED_BY"/>
									<xsl:text>'</xsl:text>
									<xsl:text>,</xsl:text>
									<xsl:text>'</xsl:text>
									<xsl:value-of select="LAST_MODIFIED_ON"/>
									<xsl:text>'</xsl:text>

									<xsl:text>); if(lastRowSelected != null) lastRowSelected.className="XMLgridRow"; this.className="XMLgridRow_selected"; lastRowSelected = this;</xsl:text>
								</xsl:attribute>

								<font size="2">
									<TD>
										<xsl:value-of select="NOMINEE_SR_NO"/>
									</TD>
									<TD>
										<xsl:value-of select="normalize-space(concat(NOMINEE_TITLE,' ',NOMINEE_FIRST_NAME,' ',NOMINEE_MIDDLE_NAME,' ',NOMINEE_LAST_NAME,' ',NOMINEE_SUFFIX))"/>
									</TD>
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
									<!--<TD>
										<xsl:value-of select="NOMINEE_UCIC"/>
									</TD>-->
									<TD>
										<xsl:value-of select="ENTRY_BY"/>
									</TD>
									<TD>
										<xsl:value-of select="ENTRY_ON"/>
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
