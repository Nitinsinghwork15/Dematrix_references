<?xml version="1.0"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="html" indent="yes" omit-xml-declaration="yes"/>

    <xsl:template match="/">

<HTML>
<script>
<![CDATA[
var RecordCount = 0;
var lastRowSelected = null;

function setThirdHolderValues(
    TOKEN_ID, ACCT_ID, HOLDER_SR_NO, CLIENT_ID,
    HOLDER_TITLE, HOLDER_FIRST_NAME, HOLDER_MIDDLE_NAME, HOLDER_LAST_NAME, HOLDER_SUFFIX,
    FATHER_HUSBAND_NAME,
    HOLDER_BUILDING, HOLDER_STREET, HOLDER_LOCALITY, HOLDER_CITY, HOLDER_PIN,
    HOLDER_ISD_PHONE, HOLDER_PHONE, HOLDER_ISD_MOBILE, HOLDER_MOBILE_NO,
    HOLDER_EMAIL_ID, NAME_ON_PAN,
    HOLDER_DOB, HOLDER_PAN, HOLDER_PAN_EXEMPTION_FLAG, HOLDER_PAN_FLAG,
    CIRCLE_WARD, HOLDER_AADHAR, IS_HOLDER_AADHAR_VERIFIED, HOLDER_AADHAR_VAULT_REF,
    TAX_RESIDENT_OUTSIDE_INDIA, HOLDER_COUNTRY_OF_BIRTH, HOLDER_PLACE_OF_BIRTH,
    HOLDER_FATCA_TIN, HOLDER_FATCA_TIN_COUNTRY, HOLDER_FATCA_TIN_TYPE,
    HOLDER_ANNUAL_INCOME, MODE_OF_OPERATION,
    ENTRY_BY, ENTRY_ON, LAST_MODIFIED_BY, LAST_MODIFIED_ON
) {
     var saveBtn   = document.all("cmdSave");
          var updateBtn = document.all("cmdUpdate");
          var cancelBtn = document.all("cmdCancel");

          if (saveBtn)   saveBtn.style.display   = "none";
          if (updateBtn) updateBtn.style.display = "inline";
          if (cancelBtn) cancelBtn.style.display = "inline";
		  if (document.all("tabContent")) document.all("tabContent").style.display = "inline";

    // SERIAL NO
    if (document.all("hdnSrNo")) document.all("hdnSrNo").value = HOLDER_SR_NO;
    if (document.all("lstSerialNumber")) document.all("lstSerialNumber").value = HOLDER_SR_NO;
    
    if (document.all("lstSerialNumber")) document.all("lstSerialNumber").disabled = true;
    
    if (document.all("txtAadharVaultRefThirdHolder")) document.all("txtAadharVaultRefThirdHolder").value = HOLDER_AADHAR_VAULT_REF || "";
    
    if (document.all("txtThirdHldrNamePan")) document.all("txtThirdHldrNamePan").value = NAME_ON_PAN || "";
    
    // CORRECTED: Checkbox logic for PAN Exemption
    if (document.all("ChkThirdHldrPanExemption")) {
        document.all("ChkThirdHldrPanExemption").checked = (HOLDER_PAN_EXEMPTION_FLAG == "Y");
    }

    // CORRECTED: Checkbox logic for Aadhar Verification
    if (document.all("chkThrdHoldAadharVerify")) {
        document.all("chkThrdHoldAadharVerify").checked = (IS_HOLDER_AADHAR_VERIFIED == "Y");
    }
    
    // Main details
    if (document.all("txtTrdHldrTitle")) document.all("txtTrdHldrTitle").value = HOLDER_TITLE || "";
    if (document.all("txtTrdHldrName")) document.all("txtTrdHldrName").value = HOLDER_FIRST_NAME || "";
    if (document.all("txtTrdHldrMidName")) document.all("txtTrdHldrMidName").value = HOLDER_MIDDLE_NAME || "";
    if (document.all("txtTrdHldrLstName")) document.all("txtTrdHldrLstName").value = HOLDER_LAST_NAME || "";
    if (document.all("txtTrdHldrSuffx")) document.all("txtTrdHldrSuffx").value = HOLDER_SUFFIX || "";
    if (document.all("txtTrdHldrFHName")) document.all("txtTrdHldrFHName").value = FATHER_HUSBAND_NAME || "";
    if (document.all("txtTrdHldrPAN")) document.all("txtTrdHldrPAN").value = HOLDER_PAN || "";
    if (document.all("lst3rdPanFlag")) document.all("lst3rdPanFlag").value = HOLDER_PAN_FLAG || "";
    if (document.all("txtTrdHldrCW")) document.all("txtTrdHldrCW").value = CIRCLE_WARD || "";
    if (document.all("lstThrdHldrAnnualIncome")) document.all("lstThrdHldrAnnualIncome").value = HOLDER_ANNUAL_INCOME || "";

    // Address
    if (document.all("txtThrdAddrBldg")) document.all("txtThrdAddrBldg").value = HOLDER_BUILDING || "";
    if (document.all("txtThrdAddrStreet")) document.all("txtThrdAddrStreet").value = HOLDER_STREET || "";
    if (document.all("txtThrdAddrLocality")) document.all("txtThrdAddrLocality").value = HOLDER_LOCALITY || "";
    if (document.all("txtThrdAddrCity")) document.all("txtThrdAddrCity").value = HOLDER_CITY || "";
    if (document.all("hdnThrdNomCitySeqNo")) document.all("hdnThrdNomCitySeqNo").value = "";
    if (document.all("txtThrdAddrPin")) document.all("txtThrdAddrPin").value = HOLDER_PIN || "";
    
    // Contact
    if (document.all("txtThirdHoldISDCodePhone")) document.all("txtThirdHoldISDCodePhone").value = HOLDER_ISD_PHONE || "";
    if (document.all("txtThrdAddrPhone")) document.all("txtThrdAddrPhone").value = HOLDER_PHONE || "";
    if (document.all("txtThirdHoldISDCodeMobile")) document.all("txtThirdHoldISDCodeMobile").value = HOLDER_ISD_MOBILE || "";
    if (document.all("txtThirdMobileNo")) document.all("txtThirdMobileNo").value = HOLDER_MOBILE_NO || "";
    if (document.all("txtThrdAddrEmail")) document.all("txtThrdAddrEmail").value = HOLDER_EMAIL_ID || "";

    // DOB format as dd/MM/yyyy
    try {
        if (HOLDER_DOB && HOLDER_DOB.length >= 10) {
            var d = new Date(HOLDER_DOB);
            var dd = ("0" + d.getDate()).slice(-2);
            var mm = ("0" + (d.getMonth()+1)).slice(-2);
            var yyyy = d.getFullYear();
            if (document.all("txtThirdHolderDOB")) document.all("txtThirdHolderDOB").value = dd + "/" + mm + "/" + yyyy;
        }
    } catch(e) {
        if (document.all("txtThirdHolderDOB")) document.all("txtThirdHolderDOB").value = "";
    }

    // Aadhar
    if (document.all("txtAadharIdThirdHolder")) document.all("txtAadharIdThirdHolder").value = HOLDER_AADHAR || "";
    
    // FATCA
    if (document.all("chkTrdHldrFATCAIncome")) document.all("chkTrdHldrFATCAIncome").checked = (TAX_RESIDENT_OUTSIDE_INDIA == 'Y');
    if (document.all("txtTrdHldrFatcaCountryofBirth")) document.all("txtTrdHldrFatcaCountryofBirth").value = HOLDER_COUNTRY_OF_BIRTH || "";
    if (document.all("txtTrdHlderFatcaPlaceofBirth")) document.all("txtTrdHlderFatcaPlaceofBirth").value = HOLDER_PLACE_OF_BIRTH || "";
    if (document.all("txtTrdHldrTINNo")) document.all("txtTrdHldrTINNo").value = HOLDER_FATCA_TIN || "";
    if (document.all("txtTrdHldrTINCountry")) document.all("txtTrdHldrTINCountry").value = HOLDER_FATCA_TIN_COUNTRY || "";
    if (document.all("txtTrdHldrTINType")) document.all("txtTrdHldrTINType").value = HOLDER_FATCA_TIN_TYPE || "";

}
]]>
</script>

<font size="1">
    <TABLE BORDER="1" width="100%">
        <THEAD BGCOLOR="SILVER">
            <TH>Sr. No</TH>
            <TH>Name</TH>
            <TH>PAN</TH>
            <TH>Mobile No</TH>
            <TH>Email ID</TH>
            <TH>City</TH>
            <TH>Entry By</TH>
            <TH>Entry On</TH>
        </THEAD>
        <TBODY>
            <!-- iterate rows from XML - adjust tag name if needed -->
            <xsl:for-each select="//Table | //ROW | //HolderDetails">
                <script> RecordCount = RecordCount + 1; </script>
                <TR class="XMLgridRow">
                    <xsl:attribute name="style">cursor:hand</xsl:attribute>

                    <xsl:attribute name="onclick">
                        <xsl:text>setThirdHolderValues(</xsl:text>

                        <xsl:text>'</xsl:text><xsl:value-of select="TOKEN_ID"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="ACCT_ID"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_SR_NO"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="CLIENT_ID"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>

                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_TITLE"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_FIRST_NAME"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_MIDDLE_NAME"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_LAST_NAME"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_SUFFIX"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>

                        <xsl:text>'</xsl:text><xsl:value-of select="FATHER_HUSBAND_NAME"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>

                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_BUILDING"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_STREET"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_LOCALITY"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_CITY"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_PIN"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>

                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_ISD_PHONE"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_PHONE"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_ISD_MOBILE"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_MOBILE_NO"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>

                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_EMAIL_ID"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="NAME_ON_PAN"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>

                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_DOB"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_PAN"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_PAN_EXEMPTION_FLAG"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_PAN_FLAG"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>

                        <xsl:text>'</xsl:text><xsl:value-of select="CIRCLE_WARD"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_AADHAR"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="IS_HOLDER_AADHAR_VERIFIED"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_AADHAR_VAULT_REF"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>

                        <xsl:text>'</xsl:text><xsl:value-of select="TAX_RESIDENT_OUTSIDE_INDIA"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_COUNTRY_OF_BIRTH"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_PLACE_OF_BIRTH"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>

                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_FATCA_TIN"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_FATCA_TIN_COUNTRY"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_FATCA_TIN_TYPE"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>

                        <xsl:text>'</xsl:text><xsl:value-of select="HOLDER_ANNUAL_INCOME"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="MODE_OF_OPERATION"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>

                        <xsl:text>'</xsl:text><xsl:value-of select="ENTRY_BY"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="ENTRY_ON"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="LAST_MODIFIED_BY"/><xsl:text>'</xsl:text><xsl:text>,</xsl:text>
                        <xsl:text>'</xsl:text><xsl:value-of select="LAST_MODIFIED_ON"/><xsl:text>'</xsl:text>

                        <xsl:text>); if(lastRowSelected != null) lastRowSelected.className="XMLgridRow"; this.className="XMLgridRow_selected"; lastRowSelected = this;</xsl:text>
                    </xsl:attribute>

                    <font size="2">
                        <TD><xsl:value-of select="HOLDER_SR_NO"/></TD>
                        <TD><xsl:value-of select="normalize-space(concat(HOLDER_TITLE,' ',HOLDER_FIRST_NAME,' ',HOLDER_MIDDLE_NAME,' ',HOLDER_LAST_NAME,' ',HOLDER_SUFFIX))"/></TD>
                        <TD><xsl:value-of select="HOLDER_PAN"/></TD>
                        <TD><xsl:value-of select="HOLDER_MOBILE_NO"/></TD>
                        <TD><xsl:value-of select="HOLDER_EMAIL_ID"/></TD>
                        <TD><xsl:value-of select="HOLDER_CITY"/></TD>
                        <TD><xsl:value-of select="ENTRY_BY"/></TD>
                        <TD><xsl:value-of select="ENTRY_ON"/></TD>
                    </font>
                </TR>
            </xsl:for-each>
        </TBODY>
    </TABLE>
</font>

</HTML>

</xsl:template>
</xsl:stylesheet>