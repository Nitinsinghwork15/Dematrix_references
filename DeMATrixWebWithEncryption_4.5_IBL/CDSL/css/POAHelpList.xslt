<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function window_cancel() {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
} 

function setReturnValue(
POAID,POANAME,POASETUPDATE,POAMIDDLENAME,POALASTNAME,
POASUFFIX,POAEFFECTIVEFROMDATE,POAEFFECTIVETODATE,POAUSERFIELD1,POAUSERFIELD2,
POAREMARK,ADDRESS1,ADDRESS2,ADDRESS3,CITY,STATE,PINCODE,EMAIL1,PHONE_NO,FAX)
{
//	alert('setReturnValue');
	retVal.SchemeCode = POAID;
	retVal.SchemeDesc = POANAME;
	
	retVal.POASETUPDATE=POASETUPDATE;
	retVal.POAMIDDLENAME=POAMIDDLENAME;
	retVal.POALASTNAME=POALASTNAME;
	retVal.POASUFFIX=POASUFFIX;
	
	retVal.POAEFFECTIVEFROMDATE=POAEFFECTIVEFROMDATE;
	retVal.POAEFFECTIVETODATE=POAEFFECTIVETODATE;
	
	retVal.POAUSERFIELD1=POAUSERFIELD1;
	retVal.POAUSERFIELD2=POAUSERFIELD2;
	retVal.POAREMARK=POAREMARK;	
	retVal.ADDRESS1 =ADDRESS1 ;
	retVal.ADDRESS2 =ADDRESS2 ;
	retVal.ADDRESS3 =ADDRESS3 ;
	retVal.CITY =CITY     ;
	retVal.STATE =STATE    ;
	retVal.PINCODE =PINCODE  ;
	retVal.EMAIL1 =EMAIL1   ;
	retVal.PHONE_NO =PHONE_NO ;
	retVal.FAX =FAX      ;
	
	//alert(retVal.SchemeCode+"\n" +retVal.SchemeDesc+"\n" +retVal.SchemeCode+"\n" +retVal.SchemeDesc+"\n" +retVal.MICR);
}
function window_onunload() {
//alert(retVal.SchemeCode+"\n" +retVal.SchemeDesc+"\n" +retVal.SchemeCode+"\n" +retVal.SchemeDesc+"\n" +retVal.MICR); 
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
<BODY onunload="return window_onunload();" >
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> POA CODE </TH>
<TH> POA Title </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/BILL_SCHEMES">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="POA_ID" />',
'<xsl:value-of select="POA_NAME" />',
'<xsl:value-of select="POA_SETUP_DATE" />',
'<xsl:value-of select="POA_MIDDLE_NAME" />',
'<xsl:value-of select="POA_LAST_NAME" />',
'<xsl:value-of select="POA_SUFFIX" />',
'<xsl:value-of select="POA_EFFECTIVE_FROM_DATE" />',
'<xsl:value-of select="POA_EFFECTIVE_TO_DATE" />',
'<xsl:value-of select="POA_USER_FIELD_1" />',
'<xsl:value-of select="POA_USER_FIELD_2" />',
'<xsl:value-of select="POA_REMARK" />',
'<xsl:value-of select="ADDRESS1" />',
'<xsl:value-of select="ADDRESS2" />',
'<xsl:value-of select="ADDRESS3" />',
'<xsl:value-of select="CITY" />',
'<xsl:value-of select="STATE" />',
'<xsl:value-of select="PINCODE" />',
'<xsl:value-of select="EMAIL1" />',
'<xsl:value-of select="PHONE_NO" />',
'<xsl:value-of select="FAX" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue(
'<xsl:value-of select="POA_ID" />',
'<xsl:value-of select="POA_NAME" />',
'<xsl:value-of select="POA_SETUP_DATE" />',
'<xsl:value-of select="POA_MIDDLE_NAME" />',
'<xsl:value-of select="POA_LAST_NAME" />',
'<xsl:value-of select="POA_SUFFIX" />',
'<xsl:value-of select="POA_EFFECTIVE_FROM_DATE" />',
'<xsl:value-of select="POA_EFFECTIVE_TO_DATE" />',
'<xsl:value-of select="POA_USER_FIELD_1" />',
'<xsl:value-of select="POA_USER_FIELD_2" />',
'<xsl:value-of select="POA_REMARK" />',
'<xsl:value-of select="ADDRESS1" />',
'<xsl:value-of select="ADDRESS2" />',
'<xsl:value-of select="ADDRESS3" />',
'<xsl:value-of select="CITY" />',
'<xsl:value-of select="STATE" />',
'<xsl:value-of select="PINCODE" />',
'<xsl:value-of select="EMAIL1" />',
'<xsl:value-of select="PHONE_NO" />',
'<xsl:value-of select="FAX" />');
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="POA_ID" /> </TD>
<TD> <xsl:value-of select="POA_NAME" /> </TD>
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

  