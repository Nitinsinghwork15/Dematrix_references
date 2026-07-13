<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<!--<HTML> 
-->
<script>
var RecordCount = 0;
var retVal = new Object();
var lastRowSelected = null; 

function setReturnValueInvClients(SlipSeries,FromSlipNo,ToSlipNo,NoOfBooks,ClientId,Status,BookSize,LastModifiedOn)
{
	retVal.FromSlipNo= FromSlipNo ;
	retVal.ToSlipNo= ToSlipNo ;
	retVal.NoOfBooks= NoOfBooks ;
	
	document.all("hdnFromSlipNo").value= FromSlipNo;
	document.all("hdnToSlipNo").value= ToSlipNo;
	document.all("hdnNoOfBooks").value= NoOfBooks;
	

	document.all("txtBookSize").value= BookSize;
	document.all("txtSeries1").value= SlipSeries;
	document.all("txtSeries2").value= SlipSeries;
	document.all("txtFromSlipNo").value= FromSlipNo;
	document.all("txtToSlipNo").value= ToSlipNo;
	document.all("txtNoOfBooks").value= NoOfBooks;
}

</script>
<!--<BODY onclick="return window_onclick();">
-->
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> SERIES </TH>
<TH> FROM SLIP NO </TH>
<TH> TO SLIP NO  </TH>
<TH> NO OF BOOKS </TH>
 </THEAD>
<TBODY>

<xsl:for-each select="NewDataSet/INVENTORY_CLIENTS">
<xsl:if test='(string-length(CLIENT_ID)=0)'>
<script>RecordCount = RecordCount + 1</script>
<TR class="XMLgridRow">
<xsl:attribute name="ID">row<xsl:value-of select="FROM_SLIP_NO"/></xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValueInvClients('<xsl:value-of select="SLIP_SERIES"/>','<xsl:value-of select="FROM_SLIP_NO"/>','<xsl:value-of select="TO_SLIP_NO" />','<xsl:value-of select="NO_OF_BOOKS" />','<xsl:value-of select="CLIENT_ID" />','<xsl:value-of select="STATUS"/>','<xsl:value-of select="BOOK_SIZE"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="SLIP_SERIES"/>  </TD>
<TD><xsl:value-of select="FROM_SLIP_NO"/>  </TD>
<TD><xsl:value-of select="TO_SLIP_NO" /> </TD>
<TD> <xsl:value-of select="NO_OF_BOOKS" /> </TD>
 </font>
 </TR>
<xsl:if test="ID[. = /NewDataSet/INVENTORY_CLIENTS1/SlipRecId ]">
<script>
function SelectRecord()
{
return;
highlightRow('<xsl:value-of select="FROM_SLIP_NO"/>');
setReturnValueInvClients('<xsl:value-of select="SLIP_SERIES"/>','<xsl:value-of select="FROM_SLIP_NO"/>','<xsl:value-of select="TO_SLIP_NO" />','<xsl:value-of select="NO_OF_BOOKS" />','<xsl:value-of select="CLIENT_ID" />','<xsl:value-of select="FIRST_HOLDER_NAME" />','<xsl:value-of select="STATUS"/>','<xsl:value-of select="BOOK_SIZE"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>','<xsl:value-of select="ISSUED_BY"/>','<xsl:value-of select="ISSUED_ON"/>','<xsl:value-of select="LAST_MODIFIED_BY"/>','<xsl:value-of select="LAST_MODIFIED_ON1"/>','<xsl:value-of select="AUTHORISED_BY"/>','<xsl:value-of select="AUTHORISED_ON"/>');
document.all("currentpg2").innerText = <xsl:value-of select="/NewDataSet/INVENTORY_CLIENTS1/CurrentPage"/>;
	var clientid = '<xsl:value-of select="CLIENT_ID" />'
	if(clientid.length ==0)
	{
	document.all("txtFromSlipNo").innerText = <xsl:value-of select="/NewDataSet/INVENTORY_CLIENTS1/BookFromNo"/>;
	document.all("txtToSlipNo").innerText = <xsl:value-of select="/NewDataSet/INVENTORY_CLIENTS1/BookToNo"/>;
	document.all("txtNoOfBooks").innerText = "1";
	}
}
function highlightRow(frmSlip)
{
	var rowSlp = document.getElementById("row"+frmSlip);
	
	if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow";
	rowSlp.className="XMLgridRow_selected";
	lastRowSelected = rowSlp;
}
</script>
</xsl:if>
</xsl:if>
</xsl:for-each>
</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror"><h5><font color="red">No SlipBooks Available For Transfer</font></h5></span>
<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>
</font>

</xsl:template>
</xsl:stylesheet>

  