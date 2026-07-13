<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
 xmlns:ms="urn:schemas-microsoft-com:xslt" version="1.0">
<xsl:template match="/">
<HEAD>
<SCRIPT>
var RecordCount =0;
var lastRowSelected = null; 

function setReturnValue(CC_Id,Cc_Mk_Type,Desc,status)
{ 
	document.all("txtMkType").value  = Cc_Mk_Type ;
	document.all ("txtDesc").value = Desc ;
	document.all("lstCCID").readOnly = true;
	document.all ("lstStatus").value =status ;
	document.all("hdnCCID").value=CC_Id;
	document.all ("lstCCID").value =CC_Id; 
	if(document.all("hdnMktType").value == "M")
	{
		document.all ("lstStatus").disabled =false
		document.all ("lstCCID").disabled =true
		document.all ("lstCCID").value =CC_Id; 
		document.all("cmdUpdate").disabled=true;
		document.all("cmdSave").disabled=false;
		document.all("txtMkType").disabled=false;
		document.all("txtMkType").readOnly = true;
	}
}

</SCRIPT>
</HEAD>
<font size="1">
<TABLE BORDER="1" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>CC ID </TH>
<TH>MARKET TYPE</TH>
<TH>DESCRIPTION</TH>
<TH>STATUS</TH>

</THEAD>
<TBODY>
<xsl:for-each select="Market_Types/Table1">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="CC_ID" />','<xsl:value-of select="CC_MARKET_TYPE" />','<xsl:value-of select="Description" />','<xsl:value-of select="STATUS" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";

objModifyButton = getElementById('cmdUpdate')
if (objModifyButton!=null)
{
	if(document.all("hdnMktType").value != "M")
	{
	objModifyButton.disabled = false ;
	}
}

document.all("txtDesc").disabled = false;
document.all("lstCCID").disabled = true;
document.all("lstViewCCID").disabled = false;
document.all("txtMkType").readOnly = true;

if(document.all("hdnMktType").value != "M")
{
	document.all("cmdSave").disabled = true;
	document.all("lstStatus").disabled = true;
}


this.className="XMLgridRow_selected";
lastRowSelected = this; 
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="CC_ID" />','<xsl:value-of select="CC_MARKET_TYPE" />','<xsl:value-of select="Description" />','<xsl:value-of select="STATUS" />');
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow";

objModifyButton = getElementById('cmdUpdate')
if (objModifyButton!=null)
{
	if(document.all("hdnMktType").value != "M")
	{
	objModifyButton.disabled = false ;
	}
	else
	{
	objModifyButton.disabled = true ;
	}
}


this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="CC_ID"/>  </TD>
<TD><xsl:value-of select="CC_MARKET_TYPE"/>  </TD>
<TD><xsl:value-of select="Description"/>  </TD>
<TD><xsl:value-of select="STATUS"/> </TD>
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
</xsl:template>
</xsl:stylesheet>

  