<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();  
var lastRowSelected = null; 

function SetValue(AcctId,ClientID)
{
	document.all("hdnAcctId").value =AcctId ;
	document.all("hdnClient").value =ClientID ;
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" WIDTH="100%" bordercolor="black">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID </TH>
<TH> ACCT ID</TH>
<TH> CLIENT ID </TH>
<TH> FIRST HOLDER NAME </TH>
 </THEAD>
<TBODY>
<xsl:if test="count(NewDataSet/BO_CLIENT_MASTER) = 1">
 <script>
getClientSignature('<xsl:value-of select="NewDataSet/BO_CLIENT_MASTER/ACCT_ID[position() = 1]" />','<xsl:value-of select="NewDataSet/BO_CLIENT_MASTER/CLIENT_ID[position() = 1]" />',1); 
getPOASignature('<xsl:value-of select="NewDataSet/BO_CLIENT_MASTER/ACCT_ID[position() = 1]" />','<xsl:value-of select="NewDataSet/BO_CLIENT_MASTER/CLIENT_ID[position() = 1]" />',1); 
 </script>
 </xsl:if>
<xsl:for-each select="NewDataSet/BO_CLIENT_MASTER">
<TR class="XMLgridRow">
 <xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
SetValue('<xsl:value-of select="ACCT_ID" />','<xsl:value-of select="CLIENT_ID" />');
getClientSignature('<xsl:value-of select="ACCT_ID" />','<xsl:value-of select="CLIENT_ID" />',1);
getPOASignature('<xsl:value-of select="ACCT_ID" />','<xsl:value-of select="CLIENT_ID" />');
showSignature("CLIENT");
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="ACCT_ID"/>  </TD>
<TD><xsl:value-of select="CLIENT_ID" /> </TD>
<TD>
<xsl:attribute name="title"><xsl:value-of select="SHORT_NAME" /></xsl:attribute>
 <xsl:value-of select="FIRST_HOLDER_NAME" /> </TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  