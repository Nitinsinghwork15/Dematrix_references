<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<!--<script>
var retVal = new Object();
var lastRowSelected = null; 

function setReturnValueInvClients(FromSlipNo,ToSlipNo,NoOfBooks,LocationId,SeriesLen,NumberLen,BookSize)
{
 
	retVal.FromSlipNo= FromSlipNo ;
	retVal.ToSlipNo= ToSlipNo ;
	retVal.NoOfBooks= NoOfBooks ;
	retVal.LocationId =LocationId;
	document.all("txtFromSlipNo").value= FromSlipNo;
	document.all("txtToSlipNo").value= ToSlipNo;
	document.all("txtNoOfBooks").value= NoOfBooks;
	//document.all("txtLocationId").value= LocationId;
	/*document.all("hdnFromSlipNo").value= FromSlipNo;
	document.all("hdnToSlipNo").value= ToSlipNo;
	document.all("hdnNoOfBooks").value= NoOfBooks;*/
	
	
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


</script>-->


<BODY>
<font size="1">
<xsl:for-each select="NewDataSet/Role_Users">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<INPUT TYPE="checkbox" ID="chkRoles" Name="chkRoles" >
<xsl:attribute name="VALUE"><xsl:value-of select="USER_ID" /></xsl:attribute>
<xsl:if test='not(string-length(ROLE_ID)=0)'> 
<xsl:attribute name="checked">true</xsl:attribute>
</xsl:if> 
</INPUT>
<xsl:value-of select="USER_ID"/> 
<xsl:value-of select="NAME" /> 
<br/>
</xsl:for-each>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  