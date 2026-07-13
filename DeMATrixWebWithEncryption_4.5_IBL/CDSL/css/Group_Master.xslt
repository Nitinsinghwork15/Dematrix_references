<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function setReturnValue(GroupCode, GroupDesc, ParentCode, ParentDesc, GroupType, DefaultSide)
{

		document.all("txtGroupCode").value=GroupCode;
		document.all("txtGroupDesc").value=GroupDesc;
		document.all("txtParentCode").value=ParentCode;
		document.all("txtParentDesc").value=ParentDesc;
		document.all("lstGroupType").value=GroupType; 
		document.all("lstDefaultSide").value=DefaultSide; 
		document.all("cmdSave").style.display="none";
		document.all("cmdUpdate").style.display="inline";
		document.all("cmdSearchParent").style.display="none";
		document.all("lstGroupType").disabled=true;
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> GROUP CODE </TH>
<TH> DESCRIPTION </TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ACCOUNT_GROUP_MASTER">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="GROUP_CODE" />','<xsl:value-of select="GROUP_DESCRIPTION" />','<xsl:value-of select="GROUP_PARENT" />','<xsl:value-of select="PARENT_DESCRIPTION" />','<xsl:value-of select="GROUP_TYPE" />','<xsl:value-of select="DEFAULT_TYPE" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<TD><xsl:value-of select="GROUP_CODE"/> </TD>
<TD><xsl:value-of select="GROUP_DESCRIPTION"/> </TD>
</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  