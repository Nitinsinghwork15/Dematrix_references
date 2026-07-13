<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function AddRemoveRegistrar(Registrar,chkFlag)
{
	var RegistrarList = document.all("txtRegistrarList").value;
	if(chkFlag == true)
	{
	RegistrarList = RegistrarList + Registrar + ',';
	}
	else
	{
	RegistrarList = RegistrarList.replace(Registrar + ',','');
	}
	document.all("txtRegistrarList").value = RegistrarList; 
	
}



function window_cancel() {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
}			

function window_onunload() 
{
	retVal.IsinRegistrarList = document.all("txtRegistrarList").value;
	window.returnValue = retVal;
}

</script>
</HEAD>
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>  </TH>
<TH> ID </TH>
<TH> ISIN</TH>
<TH> COMPANY NAME </TH>
<TH> REGISTRAR CODE</TH>
<TH> REGISTRAR NAME</TH>
<TH> PIN CODE</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/REGISTRAR_MASTER">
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
<xsl:attribute name="id">chkRegistrar<xsl:value-of select="CODE"/></xsl:attribute>
<xsl:attribute name="value"><xsl:value-of select="CODE"/></xsl:attribute>
<xsl:attribute name="onclick">AddRemoveRegistrar(this.value,this.checked)</xsl:attribute>
</input>
</TD>
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD> <xsl:value-of select="COMPANY_NAME" /> </TD>
<TD><xsl:value-of select="CODE" /> </TD>
<TD> <xsl:value-of select="REGISTRAR" /> </TD>
<TD> <xsl:value-of select="REGISTRAR_ADDRESS3" /> </TD>
</font>
<script>
	var RegistrarList = document.all("txtRegistrarList").value;
	var pos = RegistrarList.search('<xsl:value-of select="CODE"/>');
	if(pos >= 0)
	{
	var mchkid = 'chkRegistrar'+'<xsl:value-of select="CODE"/>';
	document.all(mchkid).checked ="checked";
	/*document.all("cmdSend").disabled=false;*/
	}
</script>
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

  