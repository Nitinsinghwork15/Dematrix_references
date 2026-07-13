<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var ret ;

function window_cancel() {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
}			
function setReturnValue(IsinNumericCode,Isin,IsinShortName,IS_PENDING_ISIN,CompanyName,CFI_CODE)
{
   if(IS_PENDING_ISIN == 'Y')
     { 
       ret = confirm("This is the most ISIN for Demat.\n Do you want to continue?")
		retVal.IsinNumericCode = IsinNumericCode;
		retVal.Isin = Isin;
		retVal.IsinShortName = IsinShortName;
		retVal.CompanyName = CompanyName;
    retVal.CFI_CODE=CFI_CODE;
       if(ret == false)
        {
         return ;
        }
    }
    
	retVal.IsinNumericCode = IsinNumericCode;
	retVal.Isin = Isin;
	retVal.IsinShortName = IsinShortName;
	retVal.CompanyName = CompanyName;	
  retVal.CFI_CODE=CFI_CODE;
		    	
	 if(IS_PENDING_ISIN == 'Y')
	  {
	   window_onunload();
	   window.close();
	  }  
}
function window_onunload() { 
       if(lastRowSelected != null)
		window.returnValue = retVal;
	else window.returnValue = null;	
    return true;    
}
function Row_ondblclick()
{
	window_onunload();
}


</script>
</HEAD>
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID </TH>
<TH> ISIN CODE </TH>
<TH> ISIN</TH>
<TH> ISIN SHORT NAME </TH>
<TH> COMPANY NAME </TH>
<TH> MOST PENDING ISIN FOR DEMAT </TH>
<TH> ISIN STATUS</TH>
<TH> SECURITY TYPE</TH>
  <TH>CFI CODE</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ISIN_MASTER">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
"<xsl:value-of select="ISINNUMERICCODE" />",
"<xsl:value-of select="ISIN" />",
"<xsl:value-of select="ISIN_SHORT_NAME" />",
"<xsl:value-of select="IS_PENDING_ISIN" />",
"<xsl:value-of select="DESCRIPTION" />",
"<xsl:value-of select="CFI_CODE" />"
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">

setReturnValue(
"<xsl:value-of select="ISINNUMERICCODE" />",
"<xsl:value-of select="ISIN" />",
"<xsl:value-of select="ISIN_SHORT_NAME" />",
"<xsl:value-of select="IS_PENDING_ISIN" />",
"<xsl:value-of select="DESCRIPTION" />",
"<xsl:value-of select="CFI_CODE" />"
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">

<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="ISINNUMERICCODE"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD><xsl:value-of select="ISIN_SHORT_NAME" /> </TD>
<TD><xsl:value-of select="DESCRIPTION" /> </TD>
<TD><xsl:value-of select="IS_PENDING_ISIN" /> </TD>
<TD><xsl:value-of select="ISIN_STATUS" /> </TD>
<TD><xsl:value-of select="SECURITY_TYPE" /> </TD>
<TD><xsl:value-of select="CFI_CODE" /> </TD>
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

  