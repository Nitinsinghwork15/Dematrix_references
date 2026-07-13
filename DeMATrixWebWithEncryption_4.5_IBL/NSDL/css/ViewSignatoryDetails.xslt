<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var drn="";
var User_ID="";
var RlsCount = 0 ;
var Mode = "" ;


</script>
<BODY>

<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>Signatory ID/<br/>Status</TH>   
	<TH>Name/<br/>Short Name</TH>   
	<TH>Signature Type</TH>   
	<TH>Activation DATE/<br/>Closure Date</TH>
	<TH>Mapping Status</TH>   
	<TH>Mapping Activation DATE/<br/>Closure Date</TH>
	<TH>CA Name</TH>   
	<TH>Cert. No</TH>   
	<TH>Cert. Expiry Date</TH>   
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/SignatoryDetails">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
getSign('<xsl:value-of select="AUTHORIZED_SIGNATORY_ID"/>');
</xsl:attribute>
<font size="2">
	<TD><xsl:value-of select="AUTHORIZED_SIGNATORY_ID"/><br/><xsl:value-of select="AUTHORIZED_SIGNATORY_STATUS"/></TD>
	<TD><xsl:value-of select="AUTHORIZED_SIGNATORY_NAME"/><br/><xsl:value-of select="AUTHORIZED_SIGNATORY_SHORT_NAME"/></TD>
	<td><xsl:value-of select="AUTHORIZED_SIGNATURE_TYPE"/></td>
	<TD><xsl:value-of select="AUTHORIZED_SIGNATORY_ACTIVATION_DATE"/>  <br/> <xsl:value-of select="AUTHORIZED_SIGNATORY_CLOSURE_SUSPENSION_DATE"/></TD>
	<td><xsl:value-of select="CORP_POA_MAP_STATUS"/></td>
	<TD><xsl:value-of select="SIGNATORY_MAPPING_ACTIVATION_DATE"/>  <br/> <xsl:value-of select="SIGNATORY_MAPPING_CLOSURE_SUSPENSION_DATE"/></TD>
	<td><xsl:value-of select="CA_NAME"/></td>
	<td><xsl:value-of select="CERTIFICATE_NO"/></td>
	<td><xsl:value-of select="CERT_EXPIRY_DATE"/></td>
	
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
  