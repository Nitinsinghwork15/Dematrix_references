<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var retval;

function setReturnValue( ISIN,   NATIONAL_SECURITY_CODE, BOOKING_BASIS,  
 ISIN_SHORT_NAME,ISIN_STATUS_DESC,   COMPANY_CODE,   COMPANY_NAME,   SECURITY_TYPE_CODE,  SECURITY_TYPE_DESC,
 SECURITY_SUBTYPE_CODE,   ISSUE_DATE,   MATURITY_DATE,   CONVERT_DATE,  
 FACE_VALUE,   CONEVRT_AMOUNT,   SHARE_REGISTRAR_CODE,   SHARE_REGISTRAR_NAME,  
 ISIN_STATUS_CODE,   SECURITY_REMARK,   DECIMAL_ALLOWED, COMPULSORY_DEMAT,
 ONE_TIME_CUSTODY, BOOK_CLOSURE_START_DATE, BOOK_CLOSURE_END_DATE,  
 REGISTRAR_CODE, ADDRESS1,ADDRESS2,ADDRESS3,PIN,PHONE,FAX,PREV_NAME,LAST_MODIFIED_ON,PENDING_ISIN_FOR_DEMAT,IPO_COMMENCEMENT_DATE,ACTIVATION_DATE,IS_ACTIVE) 
{  
         
		document.all("txtIsin").value = ISIN ;
		document.all("txtShortName").value = ISIN_SHORT_NAME ;  
		document.all("txtSecType").value = SECURITY_TYPE_DESC;
		// SECURITY_TYPE_CODE ;  
		document.all("txtFaceValue").value =  FACE_VALUE ;  
		//document.all("txtRedmAmt").value = 
		document.all("txtIssueDate").value =  ISSUE_DATE ;  
		document.all("txtSecStatus").value = ISIN_STATUS_DESC ;
		//document.all("txtStatusChangeReson").value = 
		document.all("txtNationalCode").value =  NATIONAL_SECURITY_CODE ;
		//document.all("txtSecSubType").value =  SECURITY_SUBTYPE_CODE ;  
		document.all("txtBookingBasis").value =  BOOKING_BASIS ;  
		document.all("txtRedmDate").value =  MATURITY_DATE ;  
		document.all("txtConversionDate").value =  CONVERT_DATE ;  
		document.all("txtAreaPrevNames").value =  PREV_NAME ;
		document.all("txtStartDate").value =  BOOK_CLOSURE_START_DATE ;
		document.all("txtEndDate").value =  BOOK_CLOSURE_END_DATE ;  
		//document.all("txtRegCode").value = REGISTRAR_CODE ; 
		document.all("txtIssuerCode").value =  COMPANY_CODE ;  
		document.all("txtIssuerName").value =  COMPANY_NAME ;  
		document.all("txtRegistrarCode").value = SHARE_REGISTRAR_CODE ;   
		document.all("txtRegistrarName").value = SHARE_REGISTRAR_NAME ;
		
		if(IPO_COMMENCEMENT_DATE != "")
		document.all("txtCommensementDate").value = IPO_COMMENCEMENT_DATE  ;	
		else		
		document.all("txtCommensementDate").value = "dd/mm/yyyy"  ;	
	//added by Jigar on: 13-dec-2005
	// reason: to display Registrar's address and phone number on screen.
	//start
		document.all("txtAddress1").value  = ADDRESS1;
		document.all("txtAddress2").value  = ADDRESS2;
		document.all("txtAddress3").value  = ADDRESS3;
		document.all("txtPin").value  = PIN;
		document.all("txtPhone").value  = PHONE;
		document.all("txtFax").value  = FAX;
	//end	
		//document.all("hdnLastModifiedOn").value =  LAST_MODIFIED_ON ;
		//alert(LAST_MODIFIED_ON);
		 
		if (BOOK_CLOSURE_END_DATE == '' )
		{
		document.all("txtEndDate").value = "dd/mm/yyyy";
		if (BOOK_CLOSURE_START_DATE=='' )				
			{	
				document.all("txtStartDate").value  = "dd/mm/yyyy";
				document.all("chkBookCloser").checked = false ;		
			}
		else 		
			{
				document.all("chkBookCloser").checked = true ;		
				document.all("txtStartDate").readOnly = false ;
				document.all("txtEndDate").readOnly = false ; 
			}
		}		
		else
			{ 
				document.all("chkBookCloser").checked = true ;						
				document.all("txtStartDate").readOnly = false;
				document.all("txtEndDate").readOnly = false;		
			}
		
		if (COMPULSORY_DEMAT=="Y")
			document.all("chkDemat").checked  = true ;		
		else 
			document.all("chkDemat").checked  = false ;
			
		if (PENDING_ISIN_FOR_DEMAT=="Y")
			document.all("chkMostPendingISIN").checked  = true ;		
		else 
			document.all("chkMostPendingISIN").checked  = false ;
				
			
		if (ONE_TIME_CUSTODY=="Y")
			document.all("chkCustody").checked =  true ; 
		else
			document.all("chkCustody").checked = false ; 		
			
		
		if(ISIN_STATUS_CODE	== "6") // closed 
			{
				document.all("chkClosed").checked =  true  ;
				document.all("chkClosed").disabled = true  ;
			}
		else 
			{
				document.all("chkClosed").checked =  false ;  		
				document.all("chkClosed").disabled = false  ;
			}
		
				
		document.all("RowIsinDetails").style.display = "block";
		document.all("RowHelpList").style.display = "none";

}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID </TH>
<TH> ISIN</TH>
<TH> ISIN SHORT NAME </TH>
<!--TH> COMAPANY CODE </TH-->
<TH> COMPANY NAME </TH>
<TH>OLD COMPANY NAME </TH>
<TH> STATUS </TH>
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
setReturnValue('<xsl:value-of select="ISIN" />',
'<xsl:value-of select="NATIONAL_SECURITY_CODE" />',
'<xsl:value-of select="BOOKING_BASIS" />',
"<xsl:value-of select='ISIN_SHORT_NAME' />",
'<xsl:value-of select="ISIN_STATUS_DESC" />',
"<xsl:value-of select='COMPANY_CODE' />",
"<xsl:value-of select='COMPANY_NAME' />",
'<xsl:value-of select="SECURITY_TYPE_CODE" />',
'<xsl:value-of select="SECURITY_TYPE_DESC" />',
'<xsl:value-of select="SECURITY_SUBTYPE_CODE" />',
'<xsl:value-of select="ISSUE_DATE" />',
'<xsl:value-of select="MATURITY_DATE" />',
'<xsl:value-of select="CONVERT_DATE" />',
'<xsl:value-of select="FACE_VALUE" />',
'<xsl:value-of select="CONEVRT_AMOUNT" />',
'<xsl:value-of select="SHARE_REGISTRAR_CODE" />',
"<xsl:value-of select='SHARE_REGISTRAR_NAME' />",
'<xsl:value-of select="ISIN_STATUS_CODE" />',
'<xsl:value-of select="SECURITY_REMARK" />',
'<xsl:value-of select="DECIMAL_ALLOWED" />',
'<xsl:value-of select="COMPULSORY_DEMAT" />',
'<xsl:value-of select="ONE_TIME_CUSTODY" />',
'<xsl:value-of select="BOOK_CLOSURE_START_DATE" />',
'<xsl:value-of select="BOOK_CLOSURE_END_DATE" />',
'<xsl:value-of select="REGISTRAR_CODE" />',
"<xsl:value-of select='ADDRESS1' />",
"<xsl:value-of select='ADDRESS2' />",
"<xsl:value-of select='ADDRESS3' />",
'<xsl:value-of select="PIN" />',
'<xsl:value-of select="PHONE" />',
'<xsl:value-of select="FAX" />',
"<xsl:value-of select='PREV_NAME' />",
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="PENDING_ISIN_FOR_DEMAT" />',
'<xsl:value-of select="IPO_COMMENCEMENT_DATE" />'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<font size="2">

<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD><xsl:value-of select="ISIN_SHORT_NAME" /> </TD>
<!--TD> <xsl:value-of select="COMAPANY_CODE" /> </TD-->
<TD> <xsl:value-of select="COMPANY_NAME" /> </TD>
<TD> <xsl:value-of select="OLD_COMPANY_NAME" /> </TD>
<TD> <xsl:value-of select="ISIN_STATUS_DESC" /> </TD>
<!--TD><xsl:value-of select="LAST_MODIFIED_ON" /></TD-->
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

  