<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function setReturnValue(CourierCode,CourierName,Address1,Address2,Address3, Phone,Fax,Remarks,PinCodes)
{		
		document.all("txtPinCodeList").style.display="inline";
		document.all("txtCourierId").value=CourierCode;
		document.all("txtCourierName").value=CourierName;
		document.all("txtRemarks").value=Remarks;
		document.all("txtAddress1").value=Address1;
		document.all("txtAddress2").value=Address2;
		document.all("txtAddress3").value=Address3; 
		document.all("txtPhone").value=Phone;
		document.all("txtFax").value=Fax;
		document.all("txtPinCodeList").value=PinCodes;		
		document.all("cmdSave").style.display="none";
		document.all("cmdUpdate").style.display="inline";
		document.all("txtCourierId").readOnly=true;
		//document.all("txtPinCode").style.display="none";
		//document.all("cmdPinCode").style.display="none";
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> COURIER CODE </TH>
<TH> NAME </TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/COURIER_MASTER">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="COURIER_CODE" />','<xsl:value-of select="NAME" />','<xsl:value-of select="ADDRESS_1" />','<xsl:value-of select="ADDRESS_2" />','<xsl:value-of select="ADDRESS_3" />','<xsl:value-of select="PHONE" />','<xsl:value-of select="FAX" />','<xsl:value-of select="REMARKS" />','<xsl:value-of select="PIN_CODE" />');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>

<TD><xsl:value-of select="COURIER_CODE"/> </TD>
<TD><xsl:value-of select="NAME"/> </TD>
</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  