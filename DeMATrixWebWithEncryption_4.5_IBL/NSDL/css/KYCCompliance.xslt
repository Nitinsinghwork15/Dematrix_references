<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet" />
	

<script>
var RecordCount = 0;
</script>


<font size="1">
<span id = "spnKYCdetails">
<TABLE id="tblKYCDetails" BORDER="1" WIDTH="100%">
<tr bgcolor="silver">
<td rowspan="2" width="5%" align="center">Sr. No </td>
<td rowspan="2" width="5%" align="center">Branch </td>
<td rowspan="2" width="15%" align="center"> Address</td>
<td rowspan="2" width="5%" align="center">DP ID</td>
<td rowspan="2" width="5%" align="center">Client ID</td>
<td colspan="3" width="35%" align="center"> Names Of Client</td>
<td rowspan="2" width="10%" align="center"> Status </td>
<td rowspan="2" width="10%" align="center"> Acti. Date </td>


<td rowspan="2" width="10%" align="center"> Whether norms have been followed</td>
<td rowspan="2" width="10%" align="center"> If 'No' whether the accounts are frozen</td>
<td rowspan="2" width="15%" align="center"> If 'No' Give reasons</td>

</tr>
<tr bgcolor="silver">
<td width="12%" align="center"> 1</td>
<td width="11.5%" align="center"> 2</td>
<td width="11.5%" align="center"> 3</td>
</tr>


<xsl:for-each select="NewDataSet/KYC_Compliance">
<script> RecordCount = RecordCount + 1; </script>

<TR class="XMLgridRow">
<td> <xsl:value-of select="ID"/> </td>
<td> &#160;<xsl:value-of select="BRANCH_CODE"/>&#160; </td>

<td><xsl:value-of select="FIRST_HOLDER_ADDRESS_1"/> &#160;
	<xsl:value-of select="FIRST_HOLDER_ADDRESS_2"/> &#160;
	<xsl:value-of select="FIRST_HOLDER_ADDRESS_3"/> &#160;
	<xsl:value-of select="FIRST_HOLDER_ADDRESS_4"/> 
</td>
<td> <xsl:value-of select="DP_ID"/> </td>
<td><xsl:value-of select="CLIENT_ID"/></td>
<td><xsl:value-of select="FIRST_HOLDER_NAME"/></td>
<td><xsl:value-of select="SECOND_HOLDER_NAME"/></td>
<td><xsl:value-of select="THIRD_HOLDER_NAME"/></td>
<td><xsl:value-of select="DESCRIPTION"/></td>
<td><xsl:value-of select="ACTIVATION_DATE"/></td>
<td><xsl:value-of select="IS_COMPLIANT"/></td>
<td><xsl:value-of select="IS_FROZEN"/></td>
<td><xsl:value-of select="NON_COMPLIANCE_REASON"/></td>

</TR>






</xsl:for-each>


</TABLE>
</span>

</font>


</xsl:template>
</xsl:stylesheet>

  