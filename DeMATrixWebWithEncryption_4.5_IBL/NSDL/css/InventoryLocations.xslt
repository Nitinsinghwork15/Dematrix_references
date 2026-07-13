<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<!--<HTML> 
-->
<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 

function setReturnValue(FromSlipNo,SlipSeries,ToSlipNo,NoOfBooks,LocationId,BookSize,Status,LocationId,LastModifiedOn,LocationName,CreatedBy,CreatedOn,ModBy,ModOn,AuthBy,AuthOn)
{
 
	retVal.FromSlipNo= FromSlipNo ;
	retVal.ToSlipNo= ToSlipNo ;
	retVal.NoOfBooks= NoOfBooks ;
	retVal.LocationId =LocationId;
	

	document.all("hdnLastModifiedOn").value = LastModifiedOn;
	document.all("hdnSaveMode").value="Create";
	document.all("txtNoOfBooks").value= NoOfBooks;
	document.all("txtLocationId").value= LocationId;
	document.all("txtLocationName").value= LocationName;
	
	document.all("hdnFromSlipNo").value= FromSlipNo;
	document.all("hdnToSlipNo").value= ToSlipNo;
		
	document.all("txtBookSize").value= BookSize;
	document.all("hdnNoOfBooks").value= NoOfBooks;
	
	document.all("txtSeries1").value= SlipSeries;
	document.all("txtSeries2").value= SlipSeries;
	
	document.all("txtFromSlipNo").value= FromSlipNo;
	document.all("txtToSlipNo").value= ToSlipNo;
	
	document.all("cmdDelete").disabled="disabled";
	
	
		document.all("txtBookSize").disabled=false;
		document.all("txtSeries1").disabled=false;
		document.all("txtSeries2").disabled=false;
		document.all("txtFromSlipNo").disabled=false;
		document.all("txtToSlipNo").disabled=false;
		document.all("cmdSearchLocations").disabled=false;
		document.all("txtNoOfBooks").disabled=false;
		
	if(Status == 2 )
	{
	document.all("txtNoOfBooks").disabled=true;
	document.all("txtBookSize").disabled=true;
	document.all("txtSeries1").disabled=true;
	document.all("txtSeries2").disabled=true;
	document.all("txtFromSlipNo").disabled=true;
	document.all("txtToSlipNo").disabled=true;
	document.all("txtLocationId").disabled=true;
	document.all("cmdSearchLocations").disabled="disabled";
	document.all("cmdIssueBooks").disabled ="disabled";
	}
	else
	{ if(Status == 1 )	
		{
		document.all("cmdIssueBooks").value ="Update";
		document.all("hdnSaveMode").value="Update";
		document.all("hdnLocationId").value= LocationId;
		document.all("txtLocationId").disabled=false;
		document.all("cmdDelete").disabled=false;
		document.all("cmdSearchLocations").disabled=false;
		document.all("cmdIssueBooks").disabled =false;
		
				
		}
		else
		{
		document.all("cmdIssueBooks").value ="Save";
		document.all("txtBookSize").disabled=false;
		document.all("txtSeries1").disabled=false;
		document.all("txtSeries2").disabled=false;
		document.all("txtFromSlipNo").disabled=false;
		document.all("txtToSlipNo").disabled=false;
		document.all("cmdSearchLocations").disabled=false;
		document.all("txtNoOfBooks").disabled=false;
		document.all("cmdIssueBooks").disabled=false;
		document.all("txtLocationId").disabled=false;
		}
	}		
	var OprInfo="";
	OprInfo=OprInfo+"<table>";
	if(CreatedBy!="")
	OprInfo=OprInfo+"<tr><td width="+'93px'+">Created By</td><td width="+'70px'+">"+CreatedBy+"</td><td width="+'22px'+"> On</td><td>"+CreatedOn+"</td></tr>";
	if(AuthBy!="")
	OprInfo=OprInfo+"<tr><td>Autho. By</td><td>"+AuthBy+"</td><td> On</td><td>"+AuthOn+"</td></tr>";
	OprInfo=OprInfo+"</table>"
	document.all("DivOprInfo").innerHTML=OprInfo;	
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


<!--<BODY onclick="return window_onclick();">-->
<font size="1">
<TABLE BORDER="1" ALIGN="CENTER" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">

<TH> SERIES </TH>
<TH> FROM SLIP NO </TH>
<TH> TO SLIP NO  </TH>
<TH> NO OF BOOKS </TH>
<TH> LOCATION </TH>
<TH> STATUS </TH>



 </THEAD>
<TBODY>

<xsl:for-each select="NewDataSet/INVENTORY_LOCATIONS">
 <script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">


<!--<xsl:if test='(string-length(LOCATION_ID)=0)'> -->
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">

setReturnValue('<xsl:value-of select="FROM_SLIP_NO"/>','<xsl:value-of select="SLIP_SERIES"/> ','<xsl:value-of select="TO_SLIP_NO" />','<xsl:value-of select="NO_OF_BOOKS" />','<xsl:value-of select="LOCATION_ID" />','<xsl:value-of select="BOOK_SIZE" />','<xsl:value-of select="STATUS" />','<xsl:value-of select="LOCATION_ID" />','<xsl:value-of select="LAST_MODIFIED_ON" />','<xsl:value-of select="LOCATION_NAME" />','<xsl:value-of select="ISSUED_BY"/>','<xsl:value-of select="ISSUED_ON"/>','<xsl:value-of select="LAST_MODIFIED_BY"/>','<xsl:value-of select="LAST_MODIFIED_ON1"/>','<xsl:value-of select="AUTHORISED_BY"/>','<xsl:value-of select="AUTHORISED_ON"/>');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<!--</xsl:if>-->


<font size="2">
<TD><xsl:value-of select="SLIP_SERIES"/>  </TD>
<TD><xsl:value-of select="FROM_SLIP_NO"/>  </TD>
<TD><xsl:value-of select="TO_SLIP_NO" /> </TD>
<TD> <xsl:value-of select="NO_OF_BOOKS" /> </TD>
<TD> <xsl:value-of select="LOCATION_NAME" /> </TD>
<TD> 
<xsl:choose>
<xsl:when test="STATUS[. = 2]">
	Released
</xsl:when>
<xsl:when test="STATUS[. = 1]">
	Issued
</xsl:when>
<xsl:otherwise>
	Pending
</xsl:otherwise>
</xsl:choose>
 </TD>
<xsl:if test="ID[. = /NewDataSet/INVENTORY_LOCATIONS1/SlipRecId ]">
<script>
function SelectRecord()
{
setReturnValue('<xsl:value-of select="FROM_SLIP_NO"/>','<xsl:value-of select="SLIP_SERIES"/> ','<xsl:value-of select="TO_SLIP_NO" />','<xsl:value-of select="NO_OF_BOOKS" />','<xsl:value-of select="LOCATION_ID" />','<xsl:value-of select="BOOK_SIZE" />','<xsl:value-of select="STATUS" />','<xsl:value-of select="LOCATION_ID" />','<xsl:value-of select="LAST_MODIFIED_ON" />','<xsl:value-of select="LOCATION_NAME" />');
document.all("currentpg2").innerText = <xsl:value-of select="/NewDataSet/INVENTORY_LOCATIONS1/CurrentPage"/>;
}
</script>
</xsl:if>
</font>
</TR>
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
<!--
</BODY>
</HTML>
-->
</xsl:template>
</xsl:stylesheet>

  