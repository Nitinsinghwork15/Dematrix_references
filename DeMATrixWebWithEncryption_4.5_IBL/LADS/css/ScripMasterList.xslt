<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function chkRelease_Onclick(iStatus,Entry_By,bchkFlag,ChekBox)
{
	if(Entry_By==User_ID)
	{	
		ChekBox.checked=false;
		alert('Maker Checker Can Not Be Same'); 
		document.all("cmdAutho").disabled=false;
	}
	else
	{document.all("cmdAutho").disabled=false;
	
	document.all("hdnClient").value =drn;
  }
}

function setReturnValue(ISIN,COMPANY_NAME,COMPANY_CODE,SYMBOL,SERIES,BSECODE,OTHEXCH,SCRIP_CATEGORY,MARGIN,ISSUED_CAPITAL,PAID_UP_CAPITAL,EXPOSURE_LIMIT,CURRENT_EXPOSURE,FACE_VALUE,REMARK,BO_STATUS,ENTRY_BY,ENTRY_ON,LAST_MODIFIED_BY,LAST_MODIFIED_ON,AUTHORIZED_BY,AUTHORIZED_ON,BO_STATUS_DESC)
{ 		

		document.all("txtIsin").value = ISIN;
		document.all("txtCompanyCode").value = COMPANY_CODE;
		document.all("txtCompanyName").value = COMPANY_NAME;
		document.all("txtSymbol").value = SYMBOL;
		document.all("txtSeries").value = SERIES;
		document.all("txtBSECode").value = BSECODE;
		document.all("txtOtherExchange").value = OTHEXCH;
		
		//document.all("txtScripCategory").value = SCRIP_CATEGORY;
		document.all("lstScripCategory").value = SCRIP_CATEGORY;
		document.all("txtMargin").value = MARGIN;
		document.all("txtPaidUPCapital").value = PAID_UP_CAPITAL;
		document.all("txtExposureLimit").value = EXPOSURE_LIMIT;
		document.all("txtFaceValue").value = FACE_VALUE;
		document.all("txtRemarks").value = REMARK;
		
		 if(BO_STATUS == 1001)
		 {
			
			document.all("cmdSave").style.display	= "none";
			document.all("cmdUpdate").style.display	= "inline";
			document.all("cmdDelete").style.display	= "inline";
			document.all("cmdAuthorize").style.display	= "inline";
			document.all("cmdNew").style.display	= "none";
			//document.all("cmdRemove").style.display	= "none";
			//document.all("cmdRenew").style.display	= "none";
		 }
		 if(BO_STATUS == 1002)
		 {
			
			document.all("cmdSave").style.display	= "none";
			document.all("cmdUpdate").style.display	= "inline"; // modified By Kishor 2007/07/25
			document.all("cmdDelete").style.display	= "none";
			document.all("cmdAuthorize").style.display	= "none";
			document.all("cmdNew").style.display	= "inline";
			//document.all("cmdRemove").style.display	= "inline";
			//document.all("cmdRenew").style.display	= "none";
			document.all("cmdSuspend").style.display	= "inline";
		 }
		 if(BO_STATUS == 1003)
		 {
			
			document.all("cmdSave").style.display	= "none";
			document.all("cmdUpdate").style.display	= "none";
			document.all("cmdDelete").style.display	= "none";
			document.all("cmdAuthorize").style.display	= "none";
			document.all("cmdNew").style.display	= "inline";
			//document.all("cmdRemove").style.display	= "none";
			//document.all("cmdRenew").style.display	= "inline";
		 }
		 if(BO_STATUS == 1010)
		 {
			document.all("cmdActivate").style.display	= "inline";
		 }
		 if(ENTRY_BY==document.all("hdnUser").value)
		 {
			document.all("cmdAuthorize").style.display	= "none";
		 }
		 
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> ISIN </TH>
<TH> COMPANY NAME NAME</TH>
<TH> SCRIP CATEGORY</TH>
<TH> BSE CODE</TH>
<TH> CURRENT EXPOSURE</TH>
<TH> STATUS</TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/VIEW_SCRIP_DETAILS">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="ISIN"/>','<xsl:value-of select="COMPANY_NAME"/>','<xsl:value-of select="COMPANY_CODE"/>','<xsl:value-of select="SYMBOL"/>','<xsl:value-of select="SERIES"/>','<xsl:value-of select="BSECODE"/>','<xsl:value-of select="OTHEXCH"/>','<xsl:value-of select="SCRIP_CATEGORY"/>','<xsl:value-of select="MARGIN"/>','<xsl:value-of select="ISSUED_CAPITAL"/>','<xsl:value-of select="PAID_UP_CAPITAL"/>','<xsl:value-of select="EXPOSURE_LIMIT"/>','<xsl:value-of select="CURRENT_EXPOSURE"/>','<xsl:value-of select="FACE_VALUE"/>','<xsl:value-of select="REMARK"/>','<xsl:value-of select="BO_STATUS"/>','<xsl:value-of select="ENTRY_BY"/>','<xsl:value-of select="ENTRY_ON"/>','<xsl:value-of select="LAST_MODIFIED_BY"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>','<xsl:value-of select="AUTHORIZED_BY"/>','<xsl:value-of select="AUTHORIZED_ON"/>','<xsl:value-of select="BO_STATUS_DESC"/>');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>

<TD><xsl:value-of select="ISIN"/> </TD>
<TD><xsl:value-of select="COMPANY_NAME"/> </TD>
<TD><xsl:value-of select="SCRIP_CATEGORY"/> </TD>
<TD><xsl:value-of select="BSECODE"/> </TD>
<TD><xsl:value-of select="CURRENT_EXPOSURE"/> </TD>
<TD><xsl:value-of select="BO_STATUS_DESC"/> </TD>
</TR>
</xsl:for-each>


<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  