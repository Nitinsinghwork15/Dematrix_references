<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<!--
<HTML> -->

<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
function setReturnValueIssueSlipBooks(InventoryId,SlipSeries,FromSlipNo,ToSlipNo,NoOfBooks,Status,BooksIssued,InstType,InstCode)
{
	document.all("hdnInventoryId").value= InventoryId;
	document.all("hdnInstType").value= InstType;
	document.all("hdnInstCode").value= InstCode;
}

function window_onclick() {

    if(lastRowSelected != null)
		window.returnValue = retVal;
	else window.returnValue = null;	
    return true;    
}
function Row_ondblclick()
{
	window_onclick();
}


</script>


<!--<BODY onclick="return window_onclick();">
-->
<font size="1">
<TABLE BORDER="1" width="100%" ALIGN="CENTER">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" >
<TH> ID </TH>
<TH> INV<br/>ID </TH>
<TH>INSTRUCTION </TH>
<TH> SERIES </TH>
<TH> FROM SLIP NO </TH>
<TH> TO SLIP NO </TH>
<TH> NO OF BOOKS </TH>
<TH> BOOKS ISSUED </TH>

 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/SLIP_BOOK_INVENTORY">
<script> RecordCount = RecordCount + 1; </script>
<xsl:choose>
 <xsl:when test="STATUS[. &gt; 1]">
 
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValueIssueSlipBooks('<xsl:value-of select="INVENTORY_ID" />','<xsl:value-of select="SLIP_SERIES" />','<xsl:value-of select="FROM_SLIP_NO" />','<xsl:value-of select="TO_SLIP_NO" />','<xsl:value-of select="NO_OF_BOOKS" />','<xsl:value-of select="STATUS" />','<xsl:value-of select="BOOKS_ISSUED" />','<xsl:value-of select="INST_DESC" />','<xsl:value-of select="INST_CODE" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
document.all("cmdSlipBookInvDetails").disabled=false;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValueIssueSlipBooks('<xsl:value-of select="INVENTORY_ID" />','<xsl:value-of select="SLIP_SERIES" />','<xsl:value-of select="FROM_SLIP_NO" />','<xsl:value-of select="TO_SLIP_NO" />','<xsl:value-of select="NO_OF_BOOKS" />','<xsl:value-of select="STATUS" />','<xsl:value-of select="BOOKS_ISSUED" />','<xsl:value-of select="INST_DESC" />','<xsl:value-of select="INST_CODE" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
document.all("cmdSlipBookInvDetails").disabled=false;
document.all("hdnGetDetails").value = "TRUE";
document.forms[0].submit(); 
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="INVENTORY_ID"/>  </TD>
<TD>
<xsl:attribute name="title">Slip No Format Id :<xsl:value-of select="SLIP_NO_FORMAT_ID" /> 
</xsl:attribute>
<xsl:value-of select="INST_DESC" /> </TD>
<!--<TD><xsl:value-of select="SLIP_NO_FORMAT_ID" /> </TD>-->
<TD> <xsl:value-of select="SLIP_SERIES" /> </TD>
<TD> <xsl:value-of select="FROM_SLIP_NO" /> </TD>
<TD> <xsl:value-of select="TO_SLIP_NO" /> </TD>
<TD> <xsl:value-of select="NO_OF_BOOKS" /> </TD>
<TD> <xsl:value-of select="BOOKS_ISSUED" /> </TD>
</font>
</TR>
</xsl:when>
<xsl:otherwise>
	
</xsl:otherwise>
</xsl:choose>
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
<!--</BODY>
</HTML>
-->
</xsl:template>
</xsl:stylesheet>
  