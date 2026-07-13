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
		try	{document.all("cmdSend").disabled="disabled";}
		catch(e){}
	}
	else
	{		
		try{document.all("cmdSend").disabled=false;}
		catch(e){}
	}
}
</script>
<font size="1">
<div style="OVERFLOW: auto; HEIGHT: 210px">
<TABLE BORDER="1" width="100%">
	<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
		<TH> SrNo</TH>
		<TH> Client ID</TH>
		<TH> First Holder Name </TH>
		<TH> Branch</TH>		
		<TH> Last Modified Date</TH>
		<TH> SEND<br/>
			<INPUT TYPE="checkbox" ID="chkSelectAll" Name="chkSelectAll" >
				<xsl:attribute name="onclick">SelectAll();</xsl:attribute>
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
				lastRowSelected.className="XMLgridRow" ;
				this.className="XMLgridRow_selected";
				lastRowSelected = this;
			</xsl:attribute>

			<font size="2">
			<TD align="center"> <xsl:value-of select="ID"/>  </TD>
			<TD align="center"> <xsl:value-of select="CLIENT_ID"/>  </TD>
			<TD> <xsl:value-of select="FIRST_HOLDER_NAME"/>  </TD>
			<TD align="center"> <xsl:value-of select="BRANCH_CODE"/>  </TD>
			<TD align="center"> <xsl:value-of select="LAST_MODIFIED_ON"/>  </TD>
			<TD align="center"> 
				<INPUT TYPE="checkbox"  Name="chkSend" >
				<xsl:attribute name="ID">chkSend<xsl:value-of select="CLIENT_ID" /></xsl:attribute>
				<xsl:attribute name="VALUE"><xsl:value-of select="CLIENT_ID" /></xsl:attribute>
				<xsl:attribute name="onclick">chkSnd(this.checked);AddRemoveSelection(this.value,this.checked);</xsl:attribute>
				</INPUT>
			</TD>			
			</font>
			<script>
				var SelectionList = document.all("txtSelectionList").value;
				var pos = SelectionList.search('<xsl:value-of select="CLIENT_ID"/>');
				if(pos != -1)
				{
				var mchkid = 'chkSend'+'<xsl:value-of select="CLIENT_ID"/>';
				document.getElementById(mchkid).checked ="checked";
				try{document.all("cmdSend").disabled=false;}
				catch(e){}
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

  