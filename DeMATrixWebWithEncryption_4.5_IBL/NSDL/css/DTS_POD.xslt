<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var count=0;

function chkSnd(value,flag)
{
	var txtid = 'no'+value;
	if(flag==true)
	{
		document.getElementById(txtid).value='UnDelivered';
		document.getElementById(txtid).readOnly=true;
		
		var ele = document.getElementById(value);
		var confirmDt = document.getElementById('dt'+value).value;
		var confirmNo = document.getElementById('no'+value).value;
		ele.value=value+"$"+confirmNo+"~"+confirmDt;
		ele.checked=true;
	}
	else
	{
		document.getElementById(txtid).value='';
		document.getElementById(txtid).readOnly=false;
	}
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<!--<TH>ID</TH>-->
<TH>DISP<br/>SR NO</TH>
<TH>DISP<br/>DATE</TH>
<TH>DOCUMENT</TH>
<TH>DISPATCH<br/>MODE</TH>
<TH>DISPATCH<br/>TO</TH>
<TH>COURIER<br/> / BRANCH</TH>
<TH>CONFIRM<br/>DATE</TH>
<TH>CONFIRM<br/>NO</TH>
<TH>MARK AS UN<br/>DELIVERED</TH>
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
<font size="2">
<!--<TD><xsl:value-of select="ID"/>  </TD>-->
<TD><xsl:value-of select="DISPATCH_SERIAL_NO"/>  </TD>
<TD>
<xsl:attribute name="id">tdDispDt<xsl:value-of select="DISPATCH_SERIAL_NO"/></xsl:attribute>
<xsl:value-of select="DISPATCH_DATE"/>  </TD>
<TD><xsl:value-of select="DOCUMENT_TYPE_DESC"/>  </TD>
<TD><xsl:value-of select="DISPATCH_MODE_DESC"/>  </TD>
<TD><xsl:value-of select="DISPATCH_TO"/>:<xsl:value-of select="DISPATCH_TO_NAME"/></TD>
<TD>
<xsl:attribute name="title"><xsl:value-of select="COURIER_NAME"/> 
</xsl:attribute>
<xsl:value-of select="COURIER_CODE"/>  
 </TD>
<TD><xsl:if test='string-length(CONFIRMATION_NO)=0'>	
	<input type="text" id="CONFIRMATION_DATE" class="InputText" style="height:20px;width:70px;BACKGROUND-COLOR: #aabbcc" maxLength="10" onkeydown="date_onkeydown();">
	<xsl:attribute name="name">dt<xsl:value-of select="DISPATCH_SERIAL_NO"/></xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="CONFIRMATION_DATE"/></xsl:attribute>
</input>
</xsl:if>
  <xsl:if test='string-length(CONFIRMATION_NO)!=0'>
  <input type="text" class="InputText" style="height:20px;width:70px;BACKGROUND-COLOR: #aabbcc" readOnly="true">
	<xsl:attribute name="value">
	<xsl:value-of select="CONFIRMATION_DATE"/> 
	</xsl:attribute>
  </input>
  </xsl:if>
</TD>
<TD>
	<INPUT TYPE="checkbox" name="chkConfirmNo" style="display:none">
	   <xsl:attribute name="id"><xsl:value-of select="DISPATCH_SERIAL_NO"/></xsl:attribute>
	</INPUT>
<xsl:if test='string-length(CONFIRMATION_NO)=0'>	
	<input type="text"  name="txtConfirmNo" class="InputText" style="height:20px;width:70px;BACKGROUND-COLOR: #aabbcc" maxLength="20" onkeypress="eventHandler('STRING1')">
	<xsl:attribute name="id">no<xsl:value-of select="DISPATCH_SERIAL_NO"/></xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="CONFIRMATION_NO"/></xsl:attribute>
	<xsl:attribute name="onchange">setConfirmation('<xsl:value-of select="DISPATCH_SERIAL_NO"/>')</xsl:attribute>	
	<xsl:attribute name="DispSrNo"><xsl:value-of select="DISPATCH_SERIAL_NO"/></xsl:attribute>	
</input>
</xsl:if>
  <xsl:if test='string-length(CONFIRMATION_NO)!=0'>
  <input type="text" class="InputText" style="height:20px;width:70px;BACKGROUND-COLOR: #aabbcc" readOnly="true">
	<xsl:attribute name="ID">no<xsl:value-of select="DISPATCH_SERIAL_NO" /></xsl:attribute>
	<xsl:attribute name="value">
	<xsl:value-of select="CONFIRMATION_NO"/> 
	</xsl:attribute>
  </input>
  </xsl:if>
 </TD>
<TD> 
	<xsl:if test='string-length(CONFIRMATION_NO)=0'>
		<INPUT TYPE="checkbox" Name="chkSend" >
		<xsl:attribute name="ID">chkSend<xsl:value-of select="DISPATCH_SERIAL_NO" /></xsl:attribute>
		<xsl:attribute name="VALUE"><xsl:value-of select="DISPATCH_SERIAL_NO" /></xsl:attribute>
		<xsl:attribute name="onclick">chkSnd(this.value,this.checked);</xsl:attribute>
		</INPUT>
	</xsl:if>
	<xsl:if test='string-length(CONFIRMATION_NO)!=0'>
		<INPUT TYPE="checkbox" Name="chkSend" style="display:none">
		<xsl:attribute name="ID">chkSend<xsl:value-of select="DISPATCH_SERIAL_NO" /></xsl:attribute>
		<xsl:attribute name="VALUE"><xsl:value-of select="DISPATCH_SERIAL_NO" /></xsl:attribute>
		<xsl:attribute name="onclick">chkSnd(this.value,this.checked);</xsl:attribute>
		</INPUT>
	</xsl:if>
</TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  