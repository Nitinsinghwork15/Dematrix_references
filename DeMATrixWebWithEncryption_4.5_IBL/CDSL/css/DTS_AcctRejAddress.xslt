<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RecordCount =0;
var ConsignCount = 0;
var lastRowSelected = null; 
function disableConsignNo(v1)
{
	v1 = "txt"+v1;
	if(document.all("lstDispatchMode").value != "2")
	{
	document.all(v1).disabled="disabled";
	}
}

function setClientIdConsign(v1,consign)
{ 
var mInwardNo = "Acct_"+v1;
var eleTdInward = document.getElementById(mInwardNo);
var drnvals = eleTdInward.innerText;

 var ele= document.getElementById(v1);
  ele.value=v1+"$"+consign+"#"+drnvals;
}
</script>
<font size="1">
<div style="OVERFLOW: auto; HEIGHT: 225px">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH width="10%"> CONSIGNEMENT No.</TH>
<TH width="50%">CLIENT</TH>
<TH width="10%"> ACCT ID</TH>
 </THEAD>
 <TBODY>   
<xsl:for-each select="NewDataSet/Clients">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<font size="2">

<TD>
	<INPUT TYPE="text" name="chkConsignment" checked="true" style="display:none">
	   <xsl:attribute name="id"><xsl:value-of select="ACCT_ID" />
	  </xsl:attribute>
	</INPUT>
	
	<input type="text" class="inputtext" style="height:20px;width=135px"  maxLength="20" onkeypress="eventHandler('STRING');">
	 <xsl:attribute name="name"><xsl:value-of select="ACCT_ID" />
	 </xsl:attribute>
	 <xsl:attribute name="id">txt<xsl:value-of select="ACCT_ID" />
	 </xsl:attribute>
	 <xsl:attribute name="title">CONSIGNMENT NO</xsl:attribute>
	 <xsl:attribute name="onchange">setClientIdConsign(this.name,this.value);
	 </xsl:attribute>
	  </input>
</TD>	
<TD><xsl:value-of select="Client_Name"/><br/>
 <xsl:value-of select="First_Holder_Address_1"/><br/>
  <xsl:value-of select="First_Holder_Address_2"/><br/>
  <xsl:value-of select="First_Holder_Address_3"/><br/>
  <xsl:value-of select="First_Holder_Address_4"/><br/>
  <xsl:value-of select="First_Holder_Pin"/> 
</TD>
<TD name="DRN">
<xsl:attribute name="id">Acct_<xsl:value-of select="ACCT_ID" />
</xsl:attribute>
	<xsl:value-of select="ACCT_ID"/>
<script>setClientIdConsign('<xsl:value-of select="ACCT_ID" />','NA');</script>
</TD>
</font>
</TR>
<script>
	disableConsignNo('<xsl:value-of select="ACCT_ID" />');
</script>

</xsl:for-each>
</TBODY>
</TABLE>
</div>
</font>
</xsl:template>
</xsl:stylesheet>
  