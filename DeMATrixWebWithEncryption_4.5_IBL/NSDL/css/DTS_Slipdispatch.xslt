<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<script>

var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 

function chkSnd(flag)
{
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
	try{document.all("cmdSend").disabled="disabled";}
	catch(e){};
	}
	else
	{
	try{document.all("cmdSend").disabled=false;}
	catch(e){};
	}
}

</script>
<font size="1">
<div style="OVERFLOW: auto; HEIGHT: 210px">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID</TH>
<TH> INSTRUCTION</TH>
<TH> CLIENT ID</TH>
<TH> CLIENT NAME</TH>
<TH> SLIP BOOK</TH>
<TH> NO OF<br/>BOOKS</TH>
<TH> SEND<br/>
<INPUT TYPE="checkbox" ID="chkSelectAll" Name="chkSelectAll" >
<xsl:attribute name="onclick">SelectAll();
</xsl:attribute>
</INPUT>
</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DISPATCH">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD> <xsl:value-of select="ID"/>  </TD>
<TD> <xsl:value-of select="DESCRIPTION"/>  </TD>
<TD > <xsl:value-of select="CLIENT_ID"/></TD>
<TD width="30%"><xsl:value-of select="CLIENT_NAME"/></TD>
<TD > <xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="FROM_SLIP_NO"/> - <xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="TO_SLIP_NO"/></TD>
<TD> <xsl:value-of select="NO_OF_BOOKS"/>  </TD>
<TD align="center"> 
<INPUT TYPE="checkbox" Name="chkSend" >
<xsl:attribute name="ID">chkSend<xsl:value-of select="ISSUE_ID" /></xsl:attribute>
<xsl:attribute name="VALUE"><xsl:value-of select="ISSUE_ID" /></xsl:attribute>
<xsl:attribute name="onclick">chkSnd(this.checked);AddRemoveSelection(this.value,this.checked);</xsl:attribute>
</INPUT>
</TD>
</font>
<script>
	var SelectionList = document.all("txtSelectionList").value;
	var pos = SelectionList.search('<xsl:value-of select="ISSUE_ID"/>');
	if(pos != -1)
	{
	var mchkid = 'chkSend'+'<xsl:value-of select="ISSUE_ID"/>';
	document.getElementById(mchkid).checked ="checked";
	}
</script>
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
</div>
</font>
</xsl:template>
</xsl:stylesheet>

  