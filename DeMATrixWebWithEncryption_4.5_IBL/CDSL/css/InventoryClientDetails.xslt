<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
  var retVal = new Object();
  var lastRowSelected = null;
  var RlsCount = 0 ;
  var RecordCount =0;

  function setValues(InstDesc,ClientId,ClientName,SlipSeries,FromSlip,ToSlip,NoOfBooks,Status,DPMExportStatusDescription,
  IssuedBy,IssuedOn,ReleasedBy,ReleasedOn,LostSeries,LostFrom,LostTo)
  {
  document.all("txtViewInstDesc").value = InstDesc ;
  document.all("txtViewClientId").value = ClientId ;
  document.all("txtViewClientName").value = ClientName;
  document.all("txtViewFromSlip").value = SlipSeries + "  " +FromSlip;
  document.all("txtViewToSlip").value = SlipSeries + "  " +ToSlip;
  document.all("txtViewNoOfBooks").value  = NoOfBooks;
  if(Status == "1")
  document.all("txtViewStatus").value  = "Unreleased";
  if(Status == "2")
  document.all("txtViewStatus").value  = "Released";
  document.all("txtDpmExportStatus").value  = DPMExportStatusDescription;

  document.all("txtViewIssuedByOn").value  = IssuedBy + "   " +IssuedOn;
  document.all("txtReleasedByOn").value  = ReleasedBy + "   " +ReleasedOn;
  document.all("txtLostSlipDetails").value  = LostSeries + " " + LostFrom + " - " +LostTo;

  }
</script>
</HEAD>

<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH rowspan="2"> INSTRUCTION</TH>
<TH colspan="3"> SLIP NO </TH>
<TH rowspan="2"> CLIENT</TH>
<TH rowspan="2"> STATUS</TH>
<TH rowspan="2"> DPM EXPORT STATUS</TH>
<TH rowspan="2"> ISSUED BY</TH>
<TH rowspan="2"> ISSUED ON</TH>
<TH rowspan="2"> ACCOUNT STATUS</TH>
</TR>
<TR>
<TH> SERIES </TH>
<TH> FROM</TH>
<TH> TO</TH>
</TR>
 </THEAD>
<TBODY>

<xsl:for-each select="NewDataSet/CLIENT_SLIP_BOOKS">

<script> RecordCount = RecordCount + 1; </script>

<xsl:if test='not(string-length(CLIENT_ID)=0)'> 
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">
</xsl:attribute>
<xsl:attribute name="onmouseout">
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setValues("<xsl:value-of select="INST_DESC"/>","<xsl:value-of select="CLIENT_ID"/>","<xsl:value-of select="CLIENT_NAME"/>","<xsl:value-of select="SLIP_SERIES"/>","<xsl:value-of select="FROM_SLIP_NO"/>","<xsl:value-of select="TO_SLIP_NO"/>",
"<xsl:value-of select="NO_OF_BOOKS"/>",
"<xsl:value-of select="STATUS"/>","<xsl:value-of select="DPM_EXPORT_STATUS_DESCRIPTION"/>","<xsl:value-of select="ISSUED_BY"/>","<xsl:value-of select="ISSUED_ON"/>",
"<xsl:value-of select="AUTHO_BY"/>","<xsl:value-of select="AUTHO_ON"/>","<xsl:value-of select="LOST_SLIP_SERIES"/>",
"<xsl:value-of select="LOST_FROM_SLIP_NO"/>","<xsl:value-of select="LOST_TO_SLIP_NO"/>");
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;

</xsl:attribute>

<font size="2">
<TD> <xsl:value-of select="INST_DESC"/>  </TD>
<TD><xsl:value-of select="SLIP_SERIES"/></TD>
<TD><xsl:value-of select="FROM_SLIP_NO"/> </TD>
<TD><xsl:value-of select="TO_SLIP_NO" /> </TD>
<TD> <xsl:value-of select="CLIENT_ID" /> </TD>
<TD> <xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:choose>
 <xsl:when test="STATUS[. = 1]">
Unreleased
</xsl:when>
 <xsl:when test="STATUS[. = 2]">
	Released
</xsl:when>
<xsl:when test="STATUS[. = 3]">
	Blocked
</xsl:when>
<xsl:otherwise>
	unknown
</xsl:otherwise>
</xsl:choose>
</TD>
  <TD>
    <xsl:value-of select="DPM_EXPORT_STATUS_DESCRIPTION"/>
  </TD>
<TD> <xsl:value-of select="ISSUED_BY" /> </TD>
<TD> <xsl:value-of select="ISSUED_ON" /> </TD>
<TD>
  <xsl:value-of select="ACCOUNT_STATUS" />
</TD>
</font>
</TR>
</xsl:if> 
</xsl:for-each>
</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>
</font>
</xsl:template>
</xsl:stylesheet>

  