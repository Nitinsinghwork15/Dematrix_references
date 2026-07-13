<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
	var retVal = new Object();
	var lastRowSelected = null; 
	function setReturnValue(LADS_ACCT_ID,ACCT_NAME,FIRST_HOLDER_NAME,SECOND_HOLDER_NAME,THIRD_HOLDER_NAME)
	{
		retVal.LADS_ACCT_ID =LADS_ACCT_ID;
		retVal.ACCT_NAME=ACCT_NAME;
		retVal.FIRST_HOLDER_NAME= FIRST_HOLDER_NAME;
		retVal.SECOND_HOLDER_NAME =SECOND_HOLDER_NAME;
		retVal.THIRD_HOLDER_NAME =THIRD_HOLDER_NAME;
		
	}

function window_cancel() 
{
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
} 

function window_onunload() 
{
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
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> ACCOUNT ID </TH>
<TH> ACCOUNT NAME</TH>
<TH> BRANCH CODE</TH>
<TH> ACCOUNT CATEGORY</TH>
<TH> IN HOUSE</TH>
<TH> DP ID</TH>
<TH> CLIENT ID</TH>
<TH> OD ACCOUNT NO</TH>
<TH> CURRENT LIMIT</TH>
<TH> OUTSTANDING AMOUNT</TH>
<TH> STATUS</TH>
</TR>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ACCOUNT_MASTER">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="id">row<xsl:value-of select="LADS_ACCT_ID" /></xsl:attribute>
<xsl:attribute name="name">row<xsl:value-of select="LADS_ACCT_ID" /></xsl:attribute>
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="LADS_ACCT_ID" />','<xsl:value-of select="ACCT_NAME" />','<xsl:value-of select="FIRST_HOLDER_NAME" />','<xsl:value-of select="SECOND_HOLDER_NAME" />','<xsl:value-of select="THIRD_HOLDER_NAME" />');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="LADS_ACCT_ID" />','<xsl:value-of select="ACCT_NAME" />','<xsl:value-of select="FIRST_HOLDER_NAME" />','<xsl:value-of select="SECOND_HOLDER_NAME" />','<xsl:value-of select="THIRD_HOLDER_NAME" />');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
window.close();

</xsl:attribute>
<TD><xsl:value-of select="LADS_ACCT_ID"/> </TD>
<TD><xsl:value-of select="ACCT_NAME"/> </TD>
<TD><xsl:value-of select="BRANCH_CODE"/> </TD>
<TD><xsl:value-of select="ACCT_CATEGORY"/> </TD>
<TD><xsl:value-of select="IN_HOUSE"/> </TD>
<TD><xsl:value-of select="DP_ID"/> </TD>
<TD><xsl:value-of select="CLIENT_ID"/> </TD>
<TD><xsl:value-of select="OD_BANK_AC_NO"/> </TD>
<TD><xsl:value-of select="CURRENT_LIMIT"/> </TD>
<TD><xsl:value-of select="OUTSTANDING_AMT"/> </TD>
<TD><xsl:value-of select="BO_STATUS_DESC"/> </TD>
</TR>
</xsl:for-each>
<TR>
<TD colspan="11" align="center">
<input type="button" value="   OK    " class="inputButton" onclick="window_onunload();window.close()"/>
<input type="button" value=" Cancel  " class="inputButton" onclick="window_cancel();window.close()" />
 </TD>
</TR>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</BODY>
</xsl:template>
</xsl:stylesheet>

  