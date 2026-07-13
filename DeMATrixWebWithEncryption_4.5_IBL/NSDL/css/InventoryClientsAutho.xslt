<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<script>

var RlsCount = 0 ;
var RecordCount =0;

var retVal = new Object();
var lastRowSelected = null; 

function setReturnValueInvClients(FromSlipNo,ToSlipNo,NoOfBooks,LocationId,SeriesLen,NumberLen,BookSize,INST_CODE)
{
	document.all("txtFromSlipNo").value= FromSlipNo;
	document.all("txtToSlipNo").value= ToSlipNo;
	document.all("txtNoOfBooks").value= NoOfBooks;
	//document.all("txtLocationId").value= LocationId;
	/*document.all("hdnFromSlipNo").value= FromSlipNo;
	document.all("hdnToSlipNo").value= ToSlipNo;
	document.all("hdnNoOfBooks").value= NoOfBooks;*/
}
function setClientId(ClientId)
{
	document.all("hdnClientId").value= ClientId;
}
function chkrls(ctrl,flag,sMaker)
{
	if(document.all("hdnUserId").value == sMaker)
	{
		if(document.all("hdnSelectAllChecked").value == "Y")
		{
			document.all("hdnMakerCheckerSame").value = "Y";
			ctrl.checked = false;
			return;
		}
		else
		{
			ShowMessage("Maker and Checker are same. \nUser can't authorize the entry made by himself.");
			ctrl.checked = false;
			return;
		}
	}
	if(flag==true)
	{
	RlsCount = RlsCount + 1;
	}
	else
	{
	RlsCount = RlsCount - 1;
	}
	if(RlsCount == 0)
	{
	document.all("cmdAuthorizeClientSlipBooks").disabled="disabled";
	}
	else
	{
	document.all("cmdAuthorizeClientSlipBooks").disabled=false;
	}

}

</script>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> INSTRUCTION</TH>
<TH> SERIES </TH>
<TH> FROM<br/>SLIP NO </TH>
<TH> TO<br/>SLIP NO  </TH>
<TH> NO OF<br/>BOOKS </TH>
<TH> CLIENT ID </TH>
<TH> NAME </TH>
<TH> LOCATION</TH>
<TH> POA ID</TH>
<TH> ISSUED<br/>BY</TH>
<!--<TH> STATUS </TH>-->
<TH> RELEASE <br/><INPUT id="chkSelectAll" onclick="SelectAll();" type="checkbox" /></TH>

 </THEAD>
<TBODY>

<xsl:for-each select="NewDataSet/CLIENT_SLIP_BOOKS">
<script> RecordCount = RecordCount + 1; </script>

<xsl:if test='not(string-length(CLIENT_ID)=0)'> 
<TR class="XMLgridRow">
<xsl:attribute name="onclick">setClientId('<xsl:value-of select="CLIENT_ID" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD> <xsl:value-of select="INST_DESC"/>  </TD>
<TD><xsl:value-of select="SLIP_SERIES"/>  </TD>
<TD><xsl:value-of select="FROM_SLIP_NO"/>  </TD>
<TD><xsl:value-of select="TO_SLIP_NO" /> </TD>
<TD> <xsl:value-of select="NO_OF_BOOKS" /> </TD>
<TD> <xsl:value-of select="CLIENT_ID" /> </TD>
<TD> <xsl:value-of select="CLIENT_NAME" /> </TD>
<TD> <xsl:value-of select="LOCATION_ID" /> : <xsl:value-of select="LOCATION_NAME" /></TD>
<TD> <xsl:value-of select="POA_ID" /> </TD>
<TD> <xsl:value-of select="ISSUED_BY" /> </TD>
<!--<TD> <xsl:value-of select="STATUS" /> </TD>-->
<TD> <xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:choose>
 <xsl:when test="STATUS[. = 1]">
<INPUT TYPE="checkbox" ID="chkRelease" Name="chkRelease" >
<xsl:attribute name="VALUE"><xsl:value-of select="INVENTORY_ID" />#<xsl:value-of select="INST_CODE" />#<xsl:value-of select="SLIP_SERIES" />#<xsl:value-of select="FROM_SLIP_NO" />#<xsl:value-of select="TO_SLIP_NO" />#<xsl:value-of select="CLIENT_ID" /></xsl:attribute>
<xsl:attribute name="tag"> <xsl:value-of select="ISSUED_BY"/>
  </xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
chkrls(this,this.checked,'<xsl:value-of select="ISSUED_BY" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
</INPUT>
</xsl:when>
 <xsl:when test="STATUS[. = 2]">
	Released
</xsl:when>
<xsl:otherwise>
	unknown
</xsl:otherwise>
</xsl:choose>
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

  