<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function AddRemoveIsin(Isin,chkFlag)
{
	var IsinList = document.all("txtIsinList").value;
	if(chkFlag == true)
	{
	IsinList = IsinList+Isin + ',';
	}
	else
	{
	IsinList = IsinList.replace(Isin + ',','');
	}
	 document.all("txtIsinList").value = IsinList; 
}



function window_cancel() {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
}			
function Save_ISIN_Details() 
	{
		Save_ISIN_Details1();
	}
function window_onunload() {
retVal.IsinList = document.all("txtIsinList").value;
		window.returnValue = retVal;
    
}

</script>
</HEAD>
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>  </TH>
<TH> ID </TH>
<TH> ISIN</TH>
<TH> ISIN SHORT NAME </TH>
<TH> COMAPANY CODE </TH>
<TH> COMPANY NAME </TH>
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
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD><input type="checkbox" name="chkIsin" >
<xsl:attribute name="id">chkIsin<xsl:value-of select="ISIN"/></xsl:attribute>
<xsl:attribute name="value"><xsl:value-of select="ISIN"/></xsl:attribute>
<xsl:attribute name="onclick">AddRemoveIsin(this.value,this.checked)</xsl:attribute>
</input>
</TD>
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD><xsl:value-of select="ISIN_SHORT_NAME" /> </TD>
<TD> <xsl:value-of select="COMAPANY_CODE" /> </TD>
<TD> <xsl:value-of select="COMPANY_NAME" /> </TD>
</font>
<script>
	var IsinList = document.all("txtIsinList").value;
	var pos = IsinList.search('<xsl:value-of select="ISIN"/>');
	if(pos >= 0)
	{
	var mchkid = 'chkIsin'+'<xsl:value-of select="ISIN"/>';
	document.all(mchkid).checked ="checked";
	}
</script>
</TR>
</xsl:for-each>
<TR>
<TD colspan="5" align="center">
<input type="button" value="   OK    " class="inputButton" onclick="return Save_ISIN_Details() ; window_onunload();window.close()"/>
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

  