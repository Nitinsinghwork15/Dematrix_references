<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function setReturnValue(BP_ID,BP_ROLE_CODE,BP_NAME,ADDRESS1,ADDRESS2,ADDRESS3,
ADDRESS4,PIN,PHONE,FAX,CC_ID,DP_ID,CC_CM_ID,BP_CATEGORY_CODE,BP_STATUS_CODE,
CC_NAME,DP_NAME)
{
document.all("txtBpId").value = BP_ID ;
document.all("txtBpName").value = BP_NAME;
document.all("txtRole").value = BP_ROLE_CODE;
document.all("txtStatus").value = BP_STATUS_CODE;
document.all("txtCcId").value  = CC_ID;
document.all("txtCCName").value  = CC_NAME;
document.all("txtDpId").value  = DP_ID;
document.all("txtDpName").value  = DP_NAME;
document.all("txtCcCmId").value  = CC_CM_ID;
document.all("txtAddress1").value  = ADDRESS1;
document.all("txtAddress2").value  = ADDRESS2;
document.all("txtAddress3").value  = ADDRESS3;
document.all("txtPhone").value  = PHONE;
document.all("txtPin").value  = PIN;
document.all("txtFax").value  = FAX;
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID </TH>
<TH> BP ID </TH>
<TH> BP NAME </TH>
<TH> ROLE </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/BP_MASTER">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="BP_ID"/>','<xsl:value-of select="BP_ROLE_CODE"/>',"<xsl:value-of select="BP_NAME"/>",
"<xsl:value-of select="ADDRESS1"/>","<xsl:value-of select="ADDRESS2"/>","<xsl:value-of select="ADDRESS3"/>",
"<xsl:value-of select="ADDRESS4"/>","<xsl:value-of select="PIN"/>","<xsl:value-of select="PHONE"/>",
'<xsl:value-of select="FAX"/>','<xsl:value-of select="CC_ID"/>','<xsl:value-of select="DP_ID"/>',
'<xsl:value-of select="CC_CM_ID"/>','<xsl:value-of select="BP_CATEGORY_CODE"/>','<xsl:value-of select="BP_STATUS_CODE"/>',
'<xsl:value-of select="CC_NAME"/>','<xsl:value-of select="DP_NAME"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;

</xsl:attribute>

<font size="2">

<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="BP_ID"/>  </TD>
<TD><xsl:value-of select="BP_NAME"/>  </TD>
<TD><xsl:value-of select="BP_ROLE_CODE"/>  </TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  