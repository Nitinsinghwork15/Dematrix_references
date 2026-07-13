<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 

function FormatDate(mdate)
{
if(mdate.length!=0)
return mdate.substring(8,10)+"/"+mdate.substring(5,7)+"/"+mdate.substring(0,4) ;
else
return ""
}


function setReturnValue(Numeric_code,ISIN ,ISIN_Short_name ,ISSURE_ID ,RTA_ID ,SECURITY_TYPE ,MARKET_TYPE ,ISIN_STATUS_CODE ,
DEMAT_HOLD,REMAT_HOLD,EXPIRY_DATE,MARKET_LOT,CFI_CODE,PAR_VALUE,PAIDUP_VALUE,REDEMPTION_PRICE,
REDEMPTION_DATE,CLOSE_PRICE,CLOSE_DATE,ISSUE_DATE,ONGOING_CONV,CONV_DATE,DIST_RANGE,DECIMAL_CODE,
SUSPENDED,MONEY_DUEDATE,ISIN_COMPLETE,ISIN_STATUS,
RTA_FNAME, RTA_SNAME, RTA_TNAME,
RTA_ADD, RTA_ADD1, RTA_ADD2,
RTA_CITY ,RTA_STATE, RTA_COUNTRY, RTA_ZIP,
RTA_PHONE, RTA_PHONE1, RTA_FAX , RTA_EMAIL,RTA_STATUS,
CONTACT_NAME, CONTACT_DESG, CONTACT_ADD, CONTACT_ADD1, CONTACT_ADD2, 
CONTACT_CITY, CONTACT_STATE,  CONTACT_COUNTRY, CONTACT_ZIP, CONTACT_PHONE,
CONTACT_PHONE1, CONTACT_FAX, CONTACT_EMAIL,
SHARE_NAME, SECOND_NAME, LAST_NAME, ADDRESS,  ADDRESS1, ADDRESS2,
CITY, STATE, COUNTRY,  ZIP, PHONE,  PHONE1, FAX, EMAIL,ISIN_MARKET_TYPE_DESC,SECURITY_TYPE_DESC,IS_PENDING_ISIN, NEW_COMPANY_NAME)
{
		
		if(IS_PENDING_ISIN == 'Y')
		  document.all("chkMostPendingISIN").checked="checked";
		 else
		  document.all("chkMostPendingISIN").checked=false;
		   
		if(DECIMAL_CODE=="1")
			document.all("chkDecimals").checked="checked";
		else
			document.all("chkDecimals").checked=false;
			
		if(DEMAT_HOLD=="1")
			document.all("chkHoldDemat").checked="checked";
		else
			document.all("chkHoldDemat").checked=false;

		if(REMAT_HOLD=="1")
			document.all("chkHoldRemat").checked="checked";
		else
			document.all("chkHoldRemat").checked=false;

		if(ONGOING_CONV=="1")
			document.all("chkConversion").checked="checked";
		else
			document.all("chkConversion").checked=false;

		if(DIST_RANGE=="1")
			document.all("chkRange").checked="checked";
		else
			document.all("chkRange").checked=false;

		if(ISIN_COMPLETE=="1")
			document.all("chkIsinComplete").checked="checked";
		else
			document.all("chkIsinComplete").checked=false;
			
		document.all("txtIsin").value = ISIN ;
		document.all("txtShortName").value = ISIN_Short_name ;  
		document.all("txtIssuerCode").value = ISSURE_ID ;  
		document.all("txtRtaId").value = RTA_ID;
		document.all("txtSecType").value = SECURITY_TYPE_DESC;
		document.all("txtRedmAmt").value = REDEMPTION_PRICE;
		document.all("txtRedmDate").value = FormatDate(REDEMPTION_DATE);
		document.all("txtClosePrice").value = CLOSE_PRICE;
		document.all("txtCloseDate").value = FormatDate(CLOSE_DATE);
		document.all("txtConversionDate").value = FormatDate(CONV_DATE);
		document.all("txtIssueDate").value = FormatDate(ISSUE_DATE);
		document.all("txtParValue").value = PAR_VALUE;
		document.all("txtPaidValue").value = PAIDUP_VALUE;
		document.all("txtCfiCode").value = CFI_CODE;
		document.all("txtExpiryDate").value = FormatDate(EXPIRY_DATE);
		document.all("txtMarketLot").value = MARKET_LOT;
		document.all("txtSuspended").value = SUSPENDED;
		document.all("txtMoneyDate").value = FormatDate(MONEY_DUEDATE);
		document.all("txtSecStatus").value = ISIN_STATUS;	
		document.all("txtMarketType").value = ISIN_MARKET_TYPE_DESC;	
		document.all("txtContactDesignation").value = CONTACT_DESG;
		document.all("txtContactPin").value =  CONTACT_ZIP;
		document.all("txtContactPersonName").value =CONTACT_NAME;
		document.all("txtContactAddress").value = CONTACT_ADD ;
		document.all("txtContactPhone").value =  CONTACT_PHONE;
		document.all("txtContactAddress1").value =  CONTACT_ADD1;
		document.all("txtContactPhone1").value =  CONTACT_PHONE1;
		document.all("txtContactAddress2").value =  CONTACT_ADD2;
		document.all("txtContactFax").value =  CONTACT_FAX;
		document.all("txtContactCity").value = CONTACT_CITY; 
		document.all("txtContactState").value =  CONTACT_STATE;
		document.all("txtContactEmail").value = CONTACT_EMAIL ;
		
		document.all("txtIssuerName").value = SHARE_NAME; 
		document.all("txtIssuerFax").value = FAX;
		document.all("txtIssuerPin").value = ZIP;
		document.all("txtIssuerAddress").value =  ADDRESS;
		document.all("txtIssuerPhone").value = PHONE;
		document.all("txtIssuerAddress1").value = ADDRESS1;
		document.all("txtIssuerPhone1").value = PHONE1;
		document.all("txtIssuerAddress2").value = ADDRESS2;
		document.all("txtIssuerCity").value = CITY;
		document.all("txtIssuerState").value = STATE;
		document.all("txtIssuer_Email").value = EMAIL;

		
		document.all("txtRta_Fname").value = RTA_FNAME;
		document.all("txtRta_Sname").value = RTA_SNAME;
		document.all("txtRta_Phone").value = RTA_PHONE;
		document.all("txtRta_Tname").value = RTA_TNAME;
		document.all("txtRta_Phone1").value = RTA_PHONE1;
		document.all("txtRta_Address").value = RTA_ADD;
		document.all("txtRta_Fax").value = RTA_FAX;
		document.all("txtRta_Address1").value = RTA_ADD1;
		document.all("txtRta_Status").value = RTA_STATUS;
		document.all("txtRta_Address2").value = RTA_ADD2; 
		document.all("txtRta_City").value = RTA_CITY;
		document.all("txtRta_State").value = RTA_STATE;
		document.all("txtRta_Pin").value = RTA_ZIP;
		document.all("txtRta_Email").value = RTA_EMAIL;
		document.all("RowIsinDetails").style.display = "block";
		document.all("RowHelpList").style.display = "none";
		document.all("hdnCurrCompanyName").value = NEW_COMPANY_NAME;
		

}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" bordercolor="black">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID </TH>
<TH> ISIN</TH>
<TH> ISIN SHORT NAME </TH>
<!--<TH> COMAPANY CODE </TH>
<TH> COMPANY NAME </TH>-->
<TH> OLD COMPANY NAME </TH>
<TH> ISIN STATUS</TH>
<TH> SECURITY TYPE</TH>


 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ISIN_MASTER">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="Numeric_code" />',
'<xsl:value-of select="ISIN" />',
'<xsl:value-of select="ISIN_SHORT_NAME" />',
'<xsl:value-of select="ISSUER_ID" />',
'<xsl:value-of select="RTA_ID" />',
'<xsl:value-of select="SECURITY_TYPE" />',
'<xsl:value-of select="MARKET_TYPE" />',
'<xsl:value-of select="ISIN_STATUS_CODE" />',
'<xsl:value-of select="DEMAT_HOLD" />',
'<xsl:value-of select="REMAT_HOLD" />',
'<xsl:value-of select="EXPIRY_DATE" />',
'<xsl:value-of select="MARKET_LOT" />',
'<xsl:value-of select="CFI_CODE" />',
'<xsl:value-of select="PAR_VALUE" />',
'<xsl:value-of select="PAIDUP_VALUE" />',
'<xsl:value-of select="REDEMPTION_PRICE" />',
'<xsl:value-of select="REDEMPTION_DATE" />',
'<xsl:value-of select="CLOSE_PRICE" />',
'<xsl:value-of select="CLOSE_DATE" />',
'<xsl:value-of select="ISSUE_DATE" />',
'<xsl:value-of select="ONGOING_CONV" />',
'<xsl:value-of select="CONV_DATE" />',
'<xsl:value-of select="DIST_RANGE" />',
'<xsl:value-of select="DECIMAL_CODE" />',
'<xsl:value-of select="SUSPENDED" />',
'<xsl:value-of select="MONEY_DUEDATE" />',
'<xsl:value-of select="ISIN_COMPLETE" />',
'<xsl:value-of select="ISIN_STATUS" />',
'<xsl:value-of select="RTA_FNAME" />', 
'<xsl:value-of select="RTA_SNAME" />', 
'<xsl:value-of select="RTA_TNAME" />',
'<xsl:value-of select="RTA_ADD" />', 
'<xsl:value-of select="RTA_ADD1" />', 
'<xsl:value-of select="RTA_ADD2" />',
'<xsl:value-of select="RTA_CITY " />',
'<xsl:value-of select="RTA_STATE" />', 
'<xsl:value-of select="RTA_COUNTRY" />', 
'<xsl:value-of select="RTA_ZIP" />',
'<xsl:value-of select="RTA_PHONE" />', 
'<xsl:value-of select="RTA_PHONE1" />', 
'<xsl:value-of select="RTA_FAX " />',
'<xsl:value-of select="RTA_EMAIL" />',
'<xsl:value-of select="RTA_STATUS" />',
'<xsl:value-of select="CONTACT_NAME" />', 
'<xsl:value-of select="CONTACT_DESG" />', 
'<xsl:value-of select="CONTACT_ADD" />', 
'<xsl:value-of select="CONTACT_ADD1" />', 
'<xsl:value-of select="CONTACT_ADD2" />', 
'<xsl:value-of select="CONTACT_CITY" />', 
'<xsl:value-of select="CONTACT_STATE" />',  
'<xsl:value-of select="CONTACT_COUNTRY" />', 
'<xsl:value-of select="CONTACT_ZIP" />', 
'<xsl:value-of select="CONTACT_PHONE" />',
'<xsl:value-of select="CONTACT_PHONE1" />',
'<xsl:value-of select="CONTACT_FAX" />', 
'<xsl:value-of select="CONTACT_EMAIL" />',
'<xsl:value-of select="ISSUER_SHARE_NAME" />', 
'<xsl:value-of select="ISSUER_SECOND_NAME" />', 
'<xsl:value-of select="ISSUER_LAST_NAME" />', 
'<xsl:value-of select="ISSUER_ADDRESS" />',  
'<xsl:value-of select="ISSUER_ADDRESS1" />', 
'<xsl:value-of select="ISSUER_ADDRESS2" />',
'<xsl:value-of select="ISSUER_CITY" />', 
'<xsl:value-of select="ISSUER_STATE" />', 
'<xsl:value-of select="ISSUER_COUNTRY" />',  
'<xsl:value-of select="ISSUER_ZIP" />', 
'<xsl:value-of select="ISSUER_PHONE" />',  
'<xsl:value-of select="ISSUER_PHONE1" />', 
'<xsl:value-of select="ISSUER_FAX" />', 
'<xsl:value-of select="ISSUER_EMAIL" />',
'<xsl:value-of select="ISIN_MARKET_TYPE_DESC" />',
'<xsl:value-of select="SECURITY_TYPE_DESC" />',
'<xsl:value-of select="IS_PENDING_ISIN" />',
'<xsl:value-of select="NEW_COMPANY_NAME" />'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<font size="2">

<TD><xsl:value-of select="id"/>  </TD>
<TD><xsl:value-of select="ISIN"/></TD>
<TD><xsl:value-of select="ISIN_SHORT_NAME"/> </TD>
<!--<TD><xsl:value-of select="COMPANY_CODE"/></TD>
<TD><xsl:value-of select="ISSUER_SHARE_NAME"/></TD>		-->					
<TD><xsl:value-of select="OLD_COMPANY_NAME"/></TD>
<TD><xsl:value-of select="ISIN_STATUS" /> </TD>
<TD><xsl:value-of select="SECURITY_TYPE" /> </TD>
<!--
<xsl:value-of select="COMPANY_NAME" /> 
<xsl:value-of select="ISSUER_SHARE_NAME" /> 
<xsl:value-of select="ISSUER_SECOND_NAME" /> 
<xsl:value-of select="ISSUER_LAST_NAME" /-->



</font> 
</TR>
</xsl:for-each>

</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>
</font>
</xsl:template>
</xsl:stylesheet>

  