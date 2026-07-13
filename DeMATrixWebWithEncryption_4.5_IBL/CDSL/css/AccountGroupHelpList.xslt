<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script type="text/javascript">
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
					
function setReturnValue(GroupCode, GroupDesc, GroupType)
{
	retVal.GroupCode = GroupCode;
	retVal.GroupDesc = GroupDesc;
	retVal.GroupType = GroupType;
}

function window_cancel() 
{
	lastRowSelected = null;
  window.returnValue = null;	
  return false;    
}

function window_onunload() 
{
  if(lastRowSelected != null)
		window.returnValue = retVal;
	else window.returnValue = null;	
    return true;    
}

function Row_ondblclick()
{
	window_onunload();
}
</script>

<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH rowspan="2">ID</TH>
<TH rowspan="2">GROUP CODE</TH>     
<TH rowspan="2">DESCRIPTION</TH>     
<TH rowspan="2">PARENT CODE</TH>
<TH rowspan="2">DESCRIPTION</TH>
<TH rowspan="2">GROUP TYPE</TH>
<TH rowspan="2">DEFAULT TYPE</TH>
</TR>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ACCOUNT_GROUP_MASTER">
 <script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="GROUP_CODE"/>','<xsl:value-of select="GROUP_DESCRIPTION"/>','<xsl:value-of select="GROUP_TYPE"/>');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="GROUP_CODE"/>','<xsl:value-of select="GROUP_DESCRIPTION"/>','<xsl:value-of select="GROUP_TYPE"/>');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
window_onunload();
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/> </TD>
<TD><xsl:value-of select="GROUP_CODE"/> </TD>
<TD><xsl:value-of select="GROUP_DESCRIPTION"/> </TD>
<TD><xsl:value-of select="GROUP_PARENT"/> </TD>
<TD><xsl:value-of select="PARENT_DESCRIPTION"/> </TD>
<TD><xsl:value-of select="GROUP_TYPE"/> </TD>
<TD><xsl:value-of select="DEFAULT_TYPE_DESC"/> </TD>
</font>
</TR> 
</xsl:for-each>
<TR>
<TD colspan="7" align="center">
<input type="button" value="   OK    " class="inputButton" onclick="window_onunload();window.close()"/>
<input type="button" value=" Cancel  " class="inputButton" onclick="window_cancel();window.close()" />
 </TD>
</TR>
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
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>
  