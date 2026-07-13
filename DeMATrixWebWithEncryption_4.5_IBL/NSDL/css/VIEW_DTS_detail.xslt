<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var count=0;
</script>
</HEAD>
<font size="1">
 
<TABLE BORDER="0" width="100%" >
<tr height="15px" bgcolor="silver">
	<td colspan="8"><b>Dispatch Details</b></td>
	</tr>
<tr><td class="XMLgridRow"><b>Document Type</b></td>
<td colspan="5" class="XMLgridRow"><xsl:value-of select="NewDataSet/POD1/DOCUMENT_TYPE_DESC"/></td>
<td class="XMLgridRow"><b>Dispatch Date</b></td>
	<td class="XMLgridRow"><xsl:value-of select="NewDataSet/POD1/DISPATCH_DATE"/></td>
</tr>
<tr>
<td class="XMLgridRow"><b>Disp Sr No</b></td>
	<td class="XMLgridRow" colspan="5"><xsl:value-of select="NewDataSet/POD1/DISPATCH_SERIAL_NO"/></td>

<td class="XMLgridRow"><b>Dispatch Mode</b></td>
	<td class="XMLgridRow"><xsl:value-of select="NewDataSet/POD1/DISPATCH_MODE_DESC"/></td>
</tr>

<tr><td class="XMLgridRow"><b>Dispatch To</b></td>
	<td colspan="5" class="XMLgridRow"><xsl:value-of select="NewDataSet/POD1/DISPATCH_TO"/> : <xsl:value-of select="NewDataSet/POD1/DISPATCH_TO_NAME"/>
	</td>
	
	<td class="XMLgridRow"><b>Courier/Branch</b></td>
	<td class="XMLgridRow"><xsl:value-of select="NewDataSet/POD1/COURIER_NAME"/></td>
</tr>

<tr><td class="XMLgridRow"><b>Address</b></td>
	<td colspan="5" class="XMLgridRow"><xsl:value-of select="NewDataSet/POD1/ADDRESS1"/>, 	<xsl:value-of select="NewDataSet/POD1/ADDRESS2"/>
	</td>
	<td class="XMLgridRow"><!--<b>Consign. No</b>--></td>
	<td class="XMLgridRow"><!--<xsl:value-of select="NewDataSet/POD1/CONSIGNMENT_NO"/>--></td>
	</tr>
<tr><td class="XMLgridRow"></td>
	<td colspan="5" class="XMLgridRow"><xsl:value-of select="NewDataSet/POD1/ADDRESS3"/>, <xsl:value-of select="NewDataSet/POD1/ADDRESS4"/>
	</td>
	<td class="XMLgridRow"><b>Confirm. No</b></td>
	<td class="XMLgridRow"><xsl:value-of select="NewDataSet/POD1/CONFIRMATION_NO"/></td>
	</tr>
<tr><td class="XMLgridRow"><b>Remarks</b></td>
	<td colspan="5" class="XMLgridRow"><xsl:value-of select="NewDataSet/POD1/REMARK"/>
	</td>
	<td class="XMLgridRow"><b>Confirm. Date</b></td>
	<td class="XMLgridRow"><xsl:value-of select="NewDataSet/POD1/CONFIRMATION_DATE"/></td>
	</tr>
	<tr height="15px" class="XMLgridRow">
	<td colspan="8"></td>
	</tr>
</TABLE>
<xsl:choose>
<xsl:when test="NewDataSet/POD1/DOCUMENT_TYPE_CODE[. = '1']">
</xsl:when>
<xsl:when test="NewDataSet/POD1/DOCUMENT_TYPE_CODE[. = '11']">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="silver">
<TH>ID</TH>
<TH>Sr No</TH>
<th>Description</th>
<TH>Inst Id</TH>
<TH>Slip</TH>
<TH>Slip Sr</TH>
<TH>Client Id</TH>
<TH>Isin</TH>
<TH>Quantity</TH>
<TH>Rej Code</TH>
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
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="DETAIL_SR_NO"/>  </TD>
<TD><xsl:value-of select="DESCRIPTION"/>  </TD>
<TD><xsl:value-of select="DATA_REF_ID"/>  </TD>
<TD><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO" /></TD>
<TD><xsl:value-of select="SLIP_SR_NO"/>  </TD>
 <TD><xsl:value-of select="CLIENT_ID"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD><xsl:value-of select="QUANTITY"/>  </TD>
<TD><xsl:value-of select="REJ_REASON_CODE"/>  </TD>
<!--<TD><xsl:attribute name="style">cursor:hand </xsl:attribute>
<INPUT TYPE="checkbox" ID="chkDeleteDtls" Name="chkDeleteDtls" >
<xsl:attribute name="VALUE"><xsl:value-of select="/NewDataSet/POD1/DISPATCH_SERIAL_NO" />#<xsl:value-of select="DETAIL_SR_NO" /></xsl:attribute>
</INPUT>
</TD>-->

</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</xsl:when>
<xsl:when test="NewDataSet/POD1/DOCUMENT_TYPE_CODE[. = '10']">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="silver">
<TH>ID</TH>
<TH>Sr No</TH>
<TH>Account Id</TH>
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
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="DETAIL_SR_NO"/>  </TD>
<TD><xsl:value-of select="DATA_REF_ID"/>  </TD>
<!--<TD><xsl:attribute name="style">cursor:hand </xsl:attribute>
<INPUT TYPE="checkbox"  Name="chkDeleteDtls" >
<xsl:attribute name="VALUE"><xsl:value-of select="/NewDataSet/POD1/DISPATCH_SERIAL_NO" />#<xsl:value-of select="DETAIL_SR_NO" /></xsl:attribute>
</INPUT>
</TD>-->
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>

</xsl:when>

<xsl:when test="NewDataSet/POD1/DOCUMENT_TYPE_CODE[. = '16']">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="silver">
<TH>ID</TH>
<TH>Sr No</TH>
<TH>INST ID</TH>
<!--<TH>DRN</TH>-->
<TH>Client Id</TH>
<TH>Client Name</TH>
<TH>Isin</TH>
<TH>Company Name</TH>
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
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="DETAIL_SR_NO"/>  </TD>
<TD><xsl:value-of select="DATA_REF_ID"/>  </TD>
<!--<TD></TD>-->
<TD><xsl:value-of select="CLIENT_ID"/>  </TD>
<TD><xsl:value-of select="FIRST_HOLDER_NAME"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD><xsl:value-of select="COMPANY_NAME"/>  </TD>
<!--<TD><xsl:attribute name="style">cursor:hand </xsl:attribute>
<INPUT TYPE="checkbox" Name="chkDeleteDtls" >
<xsl:attribute name="VALUE"><xsl:value-of select="/NewDataSet/POD1/DISPATCH_SERIAL_NO" />#<xsl:value-of select="DETAIL_SR_NO" /></xsl:attribute>
</INPUT>
</TD>-->
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</xsl:when>
<xsl:otherwise>
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="silver">
<TH>ID</TH>
<TH>Sr No</TH>
<TH>DRN</TH>
<TH>Client Id</TH>
<TH>Client Name</TH>
<TH>Isin</TH>
<TH>Company Name</TH>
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
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="DETAIL_SR_NO"/>  </TD>
<TD><xsl:value-of select="DATA_REF_ID"/>  </TD>
<TD><xsl:value-of select="CLIENT_ID"/>  </TD>
<TD><xsl:value-of select="FIRST_HOLDER_NAME"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD><xsl:value-of select="COMPANY_NAME"/>  </TD>
<!--<TD><xsl:attribute name="style">cursor:hand </xsl:attribute>
<INPUT TYPE="checkbox" Name="chkDeleteDtls" >
<xsl:attribute name="VALUE"><xsl:value-of select="/NewDataSet/POD1/DISPATCH_SERIAL_NO" />#<xsl:value-of select="DETAIL_SR_NO" /></xsl:attribute>
</INPUT>
</TD>-->
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</xsl:otherwise>
</xsl:choose>

</font>
</xsl:template>
</xsl:stylesheet>

  