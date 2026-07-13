<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>

var lastRowSelected = null; 

function setReturnValueDClient(clientid,FIRST_HOLDER_NAME,BranchCode,DEACTIVATIONDATE,ACTIVATIONDATE,AccBillAmt,status)
{
/*document.all("txtFromClientId").value=clientid;
document.all("txtToClientId").value=clientid;
document.all("txtAccBillAmt").value=AccBillAmt;
document.all("txtBranch").value=BranchCode;*/
document.all("cmdSave").disabled=false;

if(status=='A')
{
document.all("cmdSave").disabled=true;
//document.all("cmdSave").value="Deactivate";
}
else
{
document.all("cmdSave").value="Activate";
}
}
</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" bordercolor="white">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<td>CLIENT ID  </td>	
<td>CLIENT NAME </td>
<td>BRANCH CODE </td>
<td>DEACTIVATION DATE  </td>
<td>ACTIVATION DATE  </td>
<td>ACCUMULATED BILL AMOUNT </td>
<td>STATUS</td>
<td>MARK</td>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<!--
<xsl:attribute name="onclick">
setReturnValueDClient('<xsl:value-of select="client_id" />',
'<xsl:value-of select="FIRST_HOLDER_NAME" />',
'<xsl:value-of select="Branch_Code" />',
'<xsl:value-of select="DEACTIVATION_DATE" />',
'<xsl:value-of select="ACTIVATION_DATE" />',
'<xsl:value-of select="AccBillAmt" />',
'<xsl:value-of select="status" />');
</xsl:attribute>
-->
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<font size="2">
<td><xsl:value-of select="client_id"/>  </td>
<td><xsl:value-of select="FIRST_HOLDER_NAME"/>  </td>
<td><xsl:value-of select="Branch_Code"/>  </td>
<td><xsl:value-of select="DEACTIVATION_DATE"/>  </td>
<td><xsl:value-of select="ACTIVATION_DATE"/>  </td>
<td><xsl:value-of select="AccBillAmt"/>  </td>
<td>
<xsl:choose>
<xsl:when test="status[. = 'A']">
Active
</xsl:when>
<xsl:otherwise>
Deactive
</xsl:otherwise>
</xsl:choose>
</td>
<td>
<xsl:choose>
<xsl:when test="status[. = 'A']">
<!--INPUT TYPE="checkbox" ID="chkStatus" Name="chkStatus" >
<xsl:attribute name="VALUE"><xsl:value-of select="client_id"/></xsl:attribute>
<xsl:attribute name="onclick">changeDormancyStatus("Deactivate",this.value);</xsl:attribute>
</INPUT-->
</xsl:when>

<xsl:otherwise>
<INPUT TYPE="checkbox"  Name="chkStatus" >
<xsl:attribute name="VALUE"><xsl:value-of select="client_id" /></xsl:attribute>
<xsl:attribute name="onclick">changeDormancyStatus("Activate",this.value,this);</xsl:attribute>
</INPUT>

</xsl:otherwise>
</xsl:choose>
</td>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>
  