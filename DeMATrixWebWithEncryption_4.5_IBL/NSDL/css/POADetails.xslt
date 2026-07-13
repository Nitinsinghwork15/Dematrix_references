<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">


<xsl:template match="/">
<html>
<script>
var lastRowSelected = null; 
function setReturnValue(client_ID,SIGNATURE_TYPE)
{
	if(SIGNATURE_TYPE=="P")
	{
		getPOASignature(client_ID);
	}
	else
	{	
		alert("No Signature Will Be Shown For Signature Of Type Digital Signature");
		parent.document.all("iFrmPOASignature").src="";
	}
}
</script>
<body>
<font size="1">
<TABLE BORDER="1" width="100%" bordercolor="black" cellspacing="0">
<THEAD ALIGN="CENTER" >
<tr ALIGN="CENTER" BGCOLOR="SILVER" >
	<td Colspan="6"><b>POA Signatory Details</b></td>
</tr>
<tr>
<td BGCOLOR="SILVER"> POA Id</td>
<td BGCOLOR="SILVER"> POA Name</td>
<td BGCOLOR="SILVER">Holder</td>
<td BGCOLOR="SILVER">Certificate<BR/>Number</td>
<td BGCOLOR="SILVER">CA Name</td>
<td BGCOLOR="SILVER">Expiry Date</td>
</tr>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/SignatoryDetails">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand</xsl:attribute>

<xsl:attribute name="onclick">
<!--setReturnValue(
'<xsl:value-of select="POA_ID"/>',
'<xsl:value-of select="SIGNATURE_TYPE"/>'
);-->
this.className="XMLgridRow_selected";
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
lastRowSelected = this;	
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="POA_ID" /> </TD>
<TD><xsl:value-of select="POA_NAME" /> </TD>
<TD><xsl:value-of select="HOLDER_INDICATOR" /> </TD>
<TD><xsl:value-of select="CERTIFICATE_NUMBER" />. </TD>
<TD><xsl:value-of select="CA_NAME" /> .</TD>
<TD><xsl:value-of select="EXPIRY_DATE" /> .</TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</body>
</html>
</xsl:template>
</xsl:stylesheet>



  