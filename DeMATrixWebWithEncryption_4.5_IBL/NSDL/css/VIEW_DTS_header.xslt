<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var count=0;
function setDispatchSrNo(DispSrNo,DocType)
{
	return;
		//if(DocType != "1")
	//{
	document.all("hdnDispSrNo").value = DispSrNo;
	document.all("pnlDispatchHeader").style.display = "none";
	document.all("pnlSearch").style.display = "none";
	document.all("pnlDispatchDetails").style.display = "inline";
	document.all("hdnFrmSubOnload").value="false";
	document.forms[0].submit(); 
	//}
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>ID</TH>
<TH>DISP<br/>SR NO</TH>
<TH>DISPATCH<br/>DATE</TH>
<TH>DOCUMENT<br/>TYPE</TH>
<TH>DISPATCH<br/>MODE</TH>
<TH>DISPATCH<br/>TO</TH>
<TH>COURIER <br/>/ BRANCH</TH>
<TH>CONFIRMATION<br/>NO</TH>
<TD></TD>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/POD">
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
<xsl:attribute name="ondblclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
setDispatchSrNo('<xsl:value-of select="DISPATCH_SERIAL_NO"/>','<xsl:value-of select="DOCUMENT_TYPE_CODE"/>');
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/></TD>
<TD><xsl:value-of select="DISPATCH_SERIAL_NO"/></TD>
<TD><xsl:value-of select="DISPATCH_DATE"/></TD>
<TD><xsl:value-of select="DOCUMENT_TYPE_DESC"/></TD>
<TD><xsl:value-of select="DISPATCH_MODE_DESC"/></TD>
<TD><xsl:value-of select="DISPATCH_TO"/>:<xsl:value-of select="DISPATCH_TO_NAME"/></TD>
<TD>
<xsl:attribute name="title"><xsl:value-of select="COURIER_NAME"/> 
</xsl:attribute>
<xsl:value-of select="COURIER_CODE"/>  
 </TD>
<TD>
<!--<xsl:if test='string-length(DISPATCH_MODE_DESC)=7'>	
<script>document.all("cmdSetConsignNo").style.display="none";</script>
</xsl:if>-->
<!--<xsl:if test='string-length(COURIER_NAME)=0'>	
<xsl:value-of select="CONSIGNMENT_NO"/>
</xsl:if>
<xsl:if test='string-length(COURIER_NAME)!=0'>
	<xsl:if test='string-length(CONFIRMATION_NO)=0'>
	<INPUT TYPE="checkbox" name="chkConsignNo" style="display:none">
	   <xsl:attribute name="id"><xsl:value-of select="DISPATCH_SERIAL_NO"/></xsl:attribute>
	</INPUT>
	<input type="text" name="txtConsignNo" class="InputText" style="height:20px;width:70px;BACKGROUND-COLOR: #aabbcc" maxLength="10" onkeypress="eventHandler('STRING1')">
		<xsl:attribute name="id">cnsgn<xsl:value-of select="DISPATCH_SERIAL_NO"/></xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="CONSIGNMENT_NO"/></xsl:attribute>
		<xsl:attribute name="onchange">setConsignNo('<xsl:value-of select="DISPATCH_SERIAL_NO"/>');autoFillConsignNos(this)</xsl:attribute>	
		<xsl:attribute name="DispSrNo"><xsl:value-of select="DISPATCH_SERIAL_NO"/></xsl:attribute>	
	</input>
	</xsl:if>
	<xsl:if test='string-length(CONFIRMATION_NO)!=0'>
	<xsl:value-of select="CONSIGNMENT_NO"/>
	</xsl:if>
</xsl:if>-->
<xsl:value-of select="CONFIRMATION_NO"/>
</TD>
<TD>
<input type="button" height="20Px" width="20Px" value="..." class="inputbutton">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:attribute name="onclick">GetDispatchDetails(<xsl:value-of select="DISPATCH_SERIAL_NO"/>);</xsl:attribute>
</input>
</TD>

</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  