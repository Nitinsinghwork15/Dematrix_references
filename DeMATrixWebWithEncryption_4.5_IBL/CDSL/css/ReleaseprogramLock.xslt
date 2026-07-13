<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RecordCount =0;
var RlsCount = 0 ;
var maker=" ";
var SessionUser=" ";
var makerCheckerFlag = false;
var drn="";


function chkReject_Onclick(iStatus,bchkFlag)
{

	if(bchkFlag == true)
	{
		if(drn=='')
			drn=iStatus;
		else 
			drn =drn + ',' + iStatus;
	}
	else
	{	var cnt=drn.toString().search(",");
		if( cnt == -1 )
		{
		   drn=drn.toString().replace(iStatus,"")
		}
		else
		{
		   drn=drn.toString().replace("," + iStatus ,"");
		}
	}

	document.all("hdnProgram").value =drn;
}

</script>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>PROGRAM NAME <BR/>ISIN</TH>
<TH>USER ID </TH>
<TH>COMPUTER NAME</TH>
<TH>LOCK DATETIME</TH>
<TD>Status</TD>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Program">
<!--<script> RecordCount = RecordCount + 1; </script>-->
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="PROGRAM_NAME"/><BR/><xsl:value-of select="ISIN"/> </TD>
<TD><xsl:value-of select="USER_ID"/></TD>
<TD><xsl:value-of select="COMPUTER_NAME"/></TD>
<TD><xsl:value-of select="LOCK_DATETIME"/></TD>
<TD width="55">
<xsl:if test="(CURRENT_STATUS ='Active')">
<input type="checkBox" >
<xsl:attribute name="id">chkReject</xsl:attribute>
<xsl:attribute name="name">chkReject</xsl:attribute>
<xsl:attribute name="onclick">chkReject_Onclick('<xsl:value-of select="PROGRAM_NAME" />',this.checked);</xsl:attribute>
</input>
</xsl:if>
<xsl:if test="(CURRENT_STATUS !='Active')">
<xsl:value-of select="CURRENT_STATUS"/>
</xsl:if>
</TD>

</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
<!--
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>-->
</font>
</xsl:template>
</xsl:stylesheet>

  
  