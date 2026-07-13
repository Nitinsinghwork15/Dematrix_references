<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:template match="/">
    <HTML>

      <HEAD>
        <script>
          var retVal = new Object();
          var lastRowSelected = null;

          function window_cancel() {
          lastRowSelected = null;
          window.returnValue = null;
          return false;
          }
          function setReturnValue(acctID,countryofbirth,countryoftin,placeofbirth,TinNo,TinType,FatcaDetails,SecHoldFatcaDetails,SecHoldCountryofBirth,SecHoldPlaceofBirth,SecondHoldTinNo,
          SecHoldTinCountry,SecHoldTinType,ThrdHoldFatcaDetails,ThrdHoldCountryofBirth,ThrdHoldPlaceofBirth,ThrdHoldTinNo,ThrdHoldTinCountry,ThrdHoldTinType,FirstHoldKYCRefNo,SecHoldKYCRefNo,
          ThrdHoldKYCRefNo,lastModified,CLIENT_ID,ACCT_TYPE)
          {


          document.all("hiddenAcctType").value = ACCT_TYPE;
        
          if(document.all("hiddenAcctType").value=="Cor")
          {
          document.all("txtFatcaCountryofBirth").style.display = "none";
          document.all("txtFatcaPlaceofBirth").style.display = "none";
          document.all("lblFatcaCountryofBirth").style.display = "none";
          document.all("lblFatcaPlaceofBirth").style.display = "none";
          }
          else
          {
          document.all("txtFatcaCountryofBirth").style.display = "inline";
          document.all("txtFatcaPlaceofBirth").style.display = "inline";
          document.all("lblFatcaCountryofBirth").style.display = "inline";
          document.all("lblFatcaPlaceofBirth").style.display = "inline";
          }
          
          
          document.all("txtClientId").value=CLIENT_ID;
          GetHolderInfo();



          document.all("txtAcctNumber").value=acctID;
          document.all("htxtLastModifiedOn").value=lastModified;

          if(FatcaDetails=="True")
          {
          document.all("chkFATCAIncome").checked =true;
          }
          else
          {
          document.all("chkFATCAIncome").checked =false;
          }
          document.all("txtFatcaCountryofBirth").value=countryofbirth;
          document.all("txtFatcaPlaceofBirth").value=placeofbirth;
          document.all("txtTINCountry").value=countryoftin;
          document.all("txtTINNo").value=TinNo;
          document.all("txtTINType").value=TinType;

          if(SecHoldFatcaDetails=="True")
          {
          document.all("chkSecHldrFATCAIncome").checked = true;
          }
          else
          {
          document.all("chkSecHldrFATCAIncome").checked = false;
          }
          document.all("txtSecHldeFatcaCountryofBirth").value=SecHoldCountryofBirth;
          document.all("txtSecHlderFatcaPlaceofBirth").value=SecHoldPlaceofBirth;
          document.all("txtSechlderTINCountry").value=SecHoldTinCountry;
          document.all("txtSecHldrTINNo").value=SecondHoldTinNo;
          document.all("txtSecHlderTINType").value=SecHoldTinType;

          if(ThrdHoldFatcaDetails=="True")
          {
          document.all("chkTrdHldrFATCAIncome").checked=true;
          }
          else
          {
          document.all("chkTrdHldrFATCAIncome").checked=false;
          }
          document.all("txtTrdHldrFatcaCountryofBirth").value=ThrdHoldCountryofBirth;
          document.all("txtTrdHlderFatcaPlaceofBirth").value=ThrdHoldPlaceofBirth;
          document.all("txtTrdHldrTINCountry").value=ThrdHoldTinCountry;
          document.all("txtTrdHldrTINNo").value=ThrdHoldTinNo;
          document.all("txtTrdHldrTINType").value=ThrdHoldTinCountry;
          
          document.all("txtKYCRefNo1").value=FirstHoldKYCRefNo;
          document.all("txtKYCRefNo2").value=SecHoldKYCRefNo;
          document.all("txtKYCRefNo3").value=ThrdHoldKYCRefNo;
          }

          function window_onunload() {
          //alert(retVal.BankCode+"\n" +retVal.BankName+"\n" +retVal.BranchCode+"\n" +retVal.BranchName+"\n" +retVal.MICR);
          if(lastRowSelected != null)
          window.returnValue = retVal;
          else window.returnValue = null;
          return true;
          }
          function Row_ondblclick()
          {
          window_onunload()
          }
        </script>
      </HEAD>
      <BODY onunload="return window_onunload();">
        <font size="1">
          <TABLE BORDER="1" >
            <THEAD ALIGN="CENTER" BGCOLOR="SILVER">

              <TR>
                <TD rowspan="2">SR No </TD>
                <TD  rowspan="2">ACCT ID </TD>
                <TD  rowspan="2" >CLIENT NAME </TD>
                <TD  rowspan="2">CLIENT ID </TD>               
                <!--TD  rowspan="2">BANK NAME</TD-->
                <TD colspan="4">ACCOUNTS  </TD>
              </TR>

              <TR>               
                <TD>STATUS</TD>
                <TD>OPENING DATE </TD>
                <TD>CLOSURE DATE</TD>

              </TR>

            </THEAD>
            <TBODY>

              <xsl:for-each select="NewDataSet/CLIENT_ACCTS">
                <TR class="XMLgridRow">
                  <xsl:attribute name="onmouseover">
                    //this.bgColor="red";
                  </xsl:attribute>
                  <xsl:attribute name="onmouseout">
                    //this.bgColor="#999900";
                  </xsl:attribute>
                  <xsl:attribute name="style">
                    cursor:hand
                  </xsl:attribute>
                  <xsl:attribute name="ondblclick">
                    setReturnValue("<xsl:value-of select="ACCT_ID" />",
                    "<xsl:value-of select="FIRST_HOLDER_FATCA_COUNTRY" />",
                    "<xsl:value-of select="FIRST_HOLDER_FATCA_TIN_COUNTRY" />",
                    "<xsl:value-of select="FIRST_HOLDER_FATCA_PLACE" />",
                    "<xsl:value-of select="FIRST_HOLDER_FATCA_TIN" />",
                    "<xsl:value-of select="FIRST_HOLDER_FATCA_TIN_TYPE" />",
                    "<xsl:choose><xsl:when test="FIRST_HOLDER_FATCA_DETAILS[. = 'True']"> True</xsl:when><xsl:otherwise>false</xsl:otherwise></xsl:choose>",
                    "<xsl:choose><xsl:when test="SEC_HOLDER_FATCA_DETAILS[. = 'True']"> True</xsl:when><xsl:otherwise>false</xsl:otherwise></xsl:choose>",
                    <!--"<xsl:value-of select="FIRST_HOLDER_FATCA_DETAILS" />",
                    "<xsl:value-of select="SEC_HOLDER_FATCA_DETAILS" />",-->
                    "<xsl:value-of select="SEC_HOLDER_FATCA_COUNTRY" />",
                    "<xsl:value-of select="SEC_HOLDER_FATCA_PLACE" />",
                    "<xsl:value-of select="SEC_HOLDER_FATCA_TIN" />",
                    "<xsl:value-of select="SEC_HOLDER_FATCA_TIN_COUNTRY" />",
                    "<xsl:value-of select="SEC_HOLDER_FATCA_TIN_TYPE" />",
                    "<xsl:choose><xsl:when test="THIRD_HOLDER_FATCA_DETAILS[. = 'True']"> True</xsl:when><xsl:otherwise>false</xsl:otherwise></xsl:choose>",
                    <!--"<xsl:value-of select="THIRD_HOLDER_FATCA_DETAILS" />",-->
                    "<xsl:value-of select="THIRD_HOLDER_FATCA_COUNTRY"/>",
                    "<xsl:value-of select="THIRD_HOLDER_FATCA_PLACE"/>",
                    "<xsl:value-of select="THIRD_HOLDER_FATCA_TIN"/>",
                    "<xsl:value-of select="THIRD_HOLDER_FATCA_TIN_COUNTRY"/>",
                    "<xsl:value-of select="THIRD_HOLDER_FATCA_TIN_TYPE" />",
                    "<xsl:value-of select="FIRST_HOLDER_KYC_REF_NO" />",
                    "<xsl:value-of select="SECOND_HOLDER_KYC_REF_NO" />",
                    "<xsl:value-of select="THIRD_HOLDER_KYC_REF_NO" />",
                    "<xsl:value-of select="LAST_MODIFIED_ON" />",
                    "<xsl:value-of select="CLIENT_ID" />",
                    "<xsl:value-of select="ACCT_TYPE" />");
                    if(lastRowSelected != null)
                    lastRowSelected.className="XMLgridRow";

                    objModifyButton = getElementById('cmdModify')
                    if (objModifyButton!=null)
                    objModifyButton.disabled = false ;

                    this.className="XMLgridRow_selected";
                    lastRowSelected = this;
                  </xsl:attribute>
                  <xsl:attribute name="onclick">
                    setReturnValue("<xsl:value-of select="ACCT_ID" />",
                    "<xsl:value-of select="FIRST_HOLDER_FATCA_COUNTRY" />",
                    "<xsl:value-of select="FIRST_HOLDER_FATCA_TIN_COUNTRY" />",
                    "<xsl:value-of select="FIRST_HOLDER_FATCA_PLACE" />",
                    "<xsl:value-of select="FIRST_HOLDER_FATCA_TIN" />",
                    "<xsl:value-of select="FIRST_HOLDER_FATCA_TIN_TYPE" />",
                    <!--"<xsl:choose><xsl:when test="FIRST_HOLDER_FATCA_DETAILS[. = 'True']"> True</xsl:when><xsl:otherwise>false</xsl:otherwise></xsl:choose>",
                    "<xsl:choose><xsl:when test="SEC_HOLDER_FATCA_DETAILS[. = 'True']"> True</xsl:when><xsl:otherwise>false</xsl:otherwise></xsl:choose>",-->
                   "<xsl:value-of select="FIRST_HOLDER_FATCA_DETAILS" />",
                    "<xsl:value-of select="SEC_HOLDER_FATCA_DETAILS" />",
                   "<xsl:value-of select="SEC_HOLDER_FATCA_COUNTRY" />",
                    "<xsl:value-of select="SEC_HOLDER_FATCA_PLACE" />",
                    "<xsl:value-of select="SEC_HOLDER_FATCA_TIN" />",
                    "<xsl:value-of select="SEC_HOLDER_FATCA_TIN_COUNTRY" />",
                    "<xsl:value-of select="SEC_HOLDER_FATCA_TIN_TYPE" />",
                    <!--"<xsl:choose><xsl:when test="THIRD_HOLDER_FATCA_DETAILS[. = 'True']"> True</xsl:when><xsl:otherwise>false</xsl:otherwise></xsl:choose>",-->
                    "<xsl:value-of select="THIRD_HOLDER_FATCA_DETAILS" />",
                    "<xsl:value-of select="THIRD_HOLDER_FATCA_COUNTRY"/>",
                    "<xsl:value-of select="THIRD_HOLDER_FATCA_PLACE"/>",
                    "<xsl:value-of select="THIRD_HOLDER_FATCA_TIN"/>",
                    "<xsl:value-of select="THIRD_HOLDER_FATCA_TIN_COUNTRY"/>",
                    "<xsl:value-of select="THIRD_HOLDER_FATCA_TIN_TYPE" />",
                    "<xsl:value-of select="FIRST_HOLDER_KYC_REF_NO" />",
                    "<xsl:value-of select="SECOND_HOLDER_KYC_REF_NO" />",
                    "<xsl:value-of select="THIRD_HOLDER_KYC_REF_NO" />",
                    "<xsl:value-of select="LAST_MODIFIED_ON" />",
                    "<xsl:value-of select="CLIENT_ID" />",
                    "<xsl:value-of select="ACCT_TYPE" />");
                    gridDoubleClick();
                    if(lastRowSelected != null)
                    lastRowSelected.className="XMLgridRow";

                    objModifyButton = getElementById('cmdModify')
                    if (objModifyButton!=null)
                    objModifyButton.disabled = false ;

                    this.className="XMLgridRow_selected";
                    lastRowSelected = this;
                    window.close();
                  </xsl:attribute>
                  <font size="2">
                    <TD>
                      <xsl:value-of select="ID" />
                    </TD>
                    <TD>
                      <xsl:value-of select="ACCT_ID"/>
                    </TD>
                    <TD>
                      <xsl:value-of select="FIRST_HOLDER_NAME"/>
                    </TD>
                    <TD>
                      <xsl:value-of select="CLIENT_ID"/>
                    </TD>
                   
                    
                   
                  </font>                 
                  <TD>
                    <xsl:value-of select="STATUS_DESCRTIPTION"/>
                  </TD>
                  <TD>
                    <xsl:value-of select="CLIENT_ACTIVATION_DATE_TIME"/>
                  </TD>
                  <TD>
                    <xsl:value-of select="BENEFICIARY_AC_CLOSURE_DATE"/>
                  </TD>
                  <!--TD><xsl:value-of select="BRANCH_CODE"/></TD>
<TD><xsl:value-of select="MICR"/></TD-->
                  <!--TD><xsl:value-of select="LAST_MODIFIED_ON"/></TD-->
                </TR>


              </xsl:for-each>

            </TBODY>
          </TABLE>
        </font>
      </BODY>
    </HTML>
  </xsl:template>
</xsl:stylesheet>

