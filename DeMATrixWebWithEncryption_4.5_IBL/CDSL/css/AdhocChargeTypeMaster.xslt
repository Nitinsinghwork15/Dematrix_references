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

function setReturnInstReasonValue(id,ExcludeSerTax,ShortDesc,Description)
{	
	//document.getElementById("hdnCode").value=id;
	document.getElementById("txtAdhocCode").value=id;
	document.getElementById("txtAdhocDesc").value=Description;
	document.getElementById("txtAdhocShortDesc").value=ShortDesc;
	document.all("chkExcludeServiceTax").style.display="none"
	
	if(ExcludeSerTax=="Y")
	{
		document.all("chkExcludeServiceTax").checked=true;
		document.getElementById("spnExcludeTax").innerText = "Yes";
	}
	else
	{	
		document.all("chkExcludeServiceTax").checked=false;
		document.getElementById("spnExcludeTax").innerText = "No";
	}
	
	
	document.getElementById("cmdUpdate").disabled=false;
	document.getElementById("cmdSave").disabled=true;
	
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
			<THEAD ALIGN="CENTER" BGCOLOR="SILVER">	
					<th>Charge Type Code</th>	
					<th>Description</th>	
					<th>Short Description</th>
					<th>Exclude Service Tax</th>	
									
			</THEAD>
			<tbody>
				<xsl:for-each select="NewDataSet/ADHOC_MASTER">
				<TR align="left" class="XMLgridRow">
				<xsl:attribute name="style">cursor:hand
				</xsl:attribute>
				<xsl:attribute name="onclick">
				 setReturnInstReasonValue("<xsl:value-of select="CHARGETYPE_CODE"/>","<xsl:value-of select="EXCLUDE_SER_TAX"/>","<xsl:value-of select="SHORT_DESCRIPTION"/>","<xsl:value-of select="CHARGETYPE_DESCRIPTION"/>");
				 if(lastRowSelected != null)
				 lastRowSelected.className="XMLgridRow";
				 this.className="XMLgridRow_selected";
				 lastRowSelected = this;
				</xsl:attribute>
				<xsl:attribute name="ondblclick">
				  setReturnInstReasonValue("<xsl:value-of select="CHARGETYPE_CODE"/>","<xsl:value-of select="EXCLUDE_SER_TAX"/>","<xsl:value-of select="SHORT_DESCRIPTION"/>","<xsl:value-of select="CHARGETYPE_DESCRIPTION"/>");
				 if(lastRowSelected != null)
				 lastRowSelected.className="XMLgridRow";
				 this.className="XMLgridRow_selected";
				 lastRowSelected = this;
				 Row_ondblclick();
				</xsl:attribute>
					<TD ><xsl:value-of select="CHARGETYPE_CODE" /></TD>
					<TD ><xsl:value-of select="CHARGETYPE_DESCRIPTION" /></TD>
					<TD ><xsl:value-of select="SHORT_DESCRIPTION" /></TD>
					<TD >
						<xsl:choose>
						<xsl:when test="EXCLUDE_SER_TAX[. = 'Y']">
						Yes
						</xsl:when>
						<xsl:otherwise>
						No
						</xsl:otherwise>
						</xsl:choose>
					</TD>
				</TR>
				</xsl:for-each>	
			</tbody>			
			</TABLE>
		</FONT>
	
</xsl:template>
</xsl:stylesheet>

  