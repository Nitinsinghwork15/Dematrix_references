<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var retVal = new Object();
var lastRowSelected = null; 
var CurrUserId="";

function window_cancel() {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
}	

function setReturnInstReasonValue(instReason,IsMandetory)
{
	retVal.sInstReason = instReason;
	document.all("hdnInstReason").value=instReason;
	retVal.IsConsidearionMandetory = IsMandetory;
	//document.all("HdnIsMandetory").value=IsMandetory;
	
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
	window.close();
}
</script>
	
		<FONT size="1">
			<TABLE BORDER="1" bordercolor="white" width="100%" size="0" cellspacing="0">
			<tbody>
			<THEAD ALIGN="CENTER" BGCOLOR="SILVER">	
					<th>Id</th>	
					<th>Reason/Purpose</th>	
					<th>Consideraion Mandetory</th>					
			</THEAD>
				<xsl:for-each select="NewDataSet/INST_PURPOSE_MASTER">
				<TR align="left" class="XMLgridRow">
				<xsl:attribute name="style">cursor:hand
				</xsl:attribute>
				<xsl:attribute name="onclick">
				 setReturnInstReasonValue("<xsl:value-of select="INST_REASON"/>","<xsl:value-of select="MANDETORY_CONSIDERATION"/>");
				 if(lastRowSelected != null)
				 lastRowSelected.className="XMLgridRow";
				 this.className="XMLgridRow_selected";
				 lastRowSelected = this;
				</xsl:attribute>
				<xsl:attribute name="ondblclick">
				 setReturnInstReasonValue("<xsl:value-of select="INST_REASON"/>","<xsl:value-of select="MANDETORY_CONSIDERATION"/>");
				 if(lastRowSelected != null)
				 lastRowSelected.className="XMLgridRow";
				 this.className="XMLgridRow_selected";
				 lastRowSelected = this;
				 Row_ondblclick();
				</xsl:attribute>
					<TD ><xsl:value-of select="ID" /></TD>
					<TD ><xsl:value-of select="INST_REASON" /></TD>
					<TD ><xsl:value-of select="MANDETORY_CONSIDERATION" /></TD>
				</TR>
				</xsl:for-each>	
				<tr><td style="height:20px"></td>
				</tr>
				<TR>
				<TD align="center">
				<input type="button" value="   OK    " class="inputButton" onclick="window_onunload();window.close()"/>
				<input type="button" value=" Cancel  " class="inputButton" onclick="window_cancel();window.close()" />
				</TD>
				</TR>
			</tbody>			
			</TABLE>
		</FONT>
	
</xsl:template>
</xsl:stylesheet>

  