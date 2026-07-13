<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet" />
<LINK href="css/menu.css" type="text/css" rel="stylesheet" />
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function window_cancel() {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
}

function setReturnValue(BankCode,BankName,IFSC)
{
	retVal.BankCode = BankCode;
	retVal.BankName = BankName;
	retVal.IFSC = IFSC;
	/// May require in future 
	///retVal.BranchCode = BranchCode;
	///retVal.BranchName = BranchName;
	///retVal.MICR = MICR;
	///retVal.Add1 = Add1;
	///retVal.Add2 = Add2;
	///retVal.Add3 = Add3;	
	///retVal.Pin = Pin;
}
function window_onunload() {
//alert(retVal.BankCode+"\n" +retVal.BankName+"\n" +retVal.BranchCode+"\n" +retVal.BranchName+"\n" +retVal.MICR); 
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
<TABLE border="1" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" cellpadding="0" cellspacing="0">
<TH>BANK CODE</TH>
<TH>BANK NAME</TH>
<TH>ADDRESS</TH>
<TH>IFSC</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/bank_branch_master">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
 <xsl:attribute name="onclick">
setReturnValue("<xsl:value-of select="BANK_CODE" />",
"<xsl:value-of select="NAME" />","<xsl:value-of select="BANK_BRANCH"/>");
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute> 
<xsl:attribute name="ondblclick">
setReturnValue("<xsl:value-of select="BANK_CODE" />",
"<xsl:value-of select="NAME" />","<xsl:value-of select="BANK_BRANCH"/>");
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="BANK_CODE"/></TD>
<TD><xsl:value-of select="NAME"/></TD>
<TD>
<xsl:if test="ADD != ''">
<xsl:value-of select="ADD"/><br/>
</xsl:if>

<xsl:if test="ADD1 != '' and  ADD1 != ADD" >
<xsl:value-of select="ADD1"/><br/> 
</xsl:if>

<xsl:if test="ADD2 != '' and ADD2 != ADD1 ">
<xsl:value-of select="ADD2"/><br/>
</xsl:if>

<xsl:if test="CITY != '' and CITY != ADD2 ">
<xsl:value-of select="CITY"/><br/>
</xsl:if>

<xsl:if test="STATE != '' and  STATE != CITY ">
<xsl:value-of select="STATE"/><br/>
</xsl:if>

<xsl:if test="COUNTRY != '' and COUNTRY != STATE">
<xsl:value-of select="COUNTRY"/><br/>
</xsl:if>

<xsl:if test="ZIP != ''" >
<xsl:value-of select="ZIP"/>
</xsl:if>
</TD>

<TD><xsl:value-of select="BANK_BRANCH"/></TD>
<!--<TD><xsl:value-of select="PHONE1"/></TD>
<TD><xsl:value-of select="FAX"/></TD>
<TD><xsl:value-of select="EMAIL"/></TD-->
</font>
</TR>
</xsl:for-each>
<TR>
<TD colspan="5" align="center">
<input type="button" value="   OK    " class="inputButton" onclick="window_onunload();window.close()"/>
<input type="button" value=" Cancel  " class="inputButton" onclick="window_cancel();window.close()" />
 </TD>
</TR>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  