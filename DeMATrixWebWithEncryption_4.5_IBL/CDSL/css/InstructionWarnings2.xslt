<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script type="text/javascript">
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
function ok_onClick()
{
	retVal.Proceed = "Yes";
	window_onunload();
	window.close()
}
function cancel_onClick()
{
	retVal.Proceed = "No";
	window_cancel();
	window.close()
}
function setReturnValue(Id,InstCode,InstId,Desc)
{

//retVal.InstId =Id;
//retVal.InstCode =InstCode;
//retVal.InstId = InstId;
//retVal.WarningToken =WarningToken;
//retVal.Desc =Desc;
}
function window_cancel() {
	///lastRowSelected = null;
	//retVal.Proceed == "No"
    window.returnValue = null;	
    return false;    
}
function window_onunload()
{
   // if(lastRowSelected != null)
	//	window.returnValue = retVal;
	//else window.returnValue = null;	
	if(retVal.Proceed == "Yes")
		window.returnValue = retVal;
	else	
		window.returnValue = null;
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
Jigar
	<TH>ID</TH>
	<TH>INST ID</TH>     
	<TH>DESCRIPTION</TH>
	</TR>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/INST_WARNINGS">
 <script> RecordCount = RecordCount + 1; </script>

<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/> </TD>
<TD><xsl:value-of select="INST_ID"/> </TD>
<TD><xsl:value-of select="DESCRIPTION"/> </TD>
</font>
</TR> 
</xsl:for-each>

<TR>
<TD colspan="10" align="center">
<!--
<input type="button" value="   OK    " class="inputButton" onclick="window_onunload();window.close()"/>
<input type="button" value=" Cancel  " class="inputButton" onclick="window_cancel();window.close()" />
-->
<input type="button" value="   OK    " class="inputButton" onclick="ok_onClick();"/>
<input type="button" value=" Cancel  " class="inputButton" onclick="cancel_onClick();" />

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
  