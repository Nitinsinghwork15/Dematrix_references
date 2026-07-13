<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>

var lastRowSelected = null; 
var RlsCount = 0 ;
function ReleaseEnable(Entry_By,chkRel)
{
		
		
			if(chkRel.checked==true)
			{
				RlsCount = RlsCount + 1;
			}
			else 
			{
				RlsCount = RlsCount - 1;
		
			}
			if(RlsCount == 0)
			{
				document.all("cmdRelease").disabled=true;
				document.all("cmdCancel").disabled=true;
				document.all("cmdUpdate").disabled=true;
			}
			else
			{
				document.all("cmdRelease").disabled=false;
				document.all("cmdCancel").disabled=false;
				document.all("cmdUpdate").disabled=false;
				document.all("cmdSave").disabled=false;
			}
	
}

function setReturnValueISIN(IsinNo,ISIN_SHORT_NAME,Company_Name,Fromdate,ToDate,Entry_By,status)
{
	//alert(Company_Name);
	//alert(ISIN_SHORT_NAME);
	
	document.all("txtSearchIsinNo").value=IsinNo;
	document.all("hdnIsinNo").value=IsinNo;
	document.all("txtSearchIsinShortName").value=Company_Name.trim() +' ['+ ISIN_SHORT_NAME.trim()+ ' ]' ;
	//document.all("txtSearchCompanyName").value=Company_Name;
	document.all("txtFromDate1").value=Fromdate;
	
	if(ToDate ==null || ToDate =="")
	{
	}
	else
	{
		document.all("txtToDate1").value=ToDate;
	}
	
	if(status==1001)
	{
		document.all("cmdUpdate").disabled=false;
		document.all("cmdSave").disabled=true;
		//document.all("txtStatus").value="Captured At BO";
	}
	if(status==1002)
	{
		//document.all("txtStatus").value="Released At BO";
	}
	if(status==1003)
	{
		//document.all("txtStatus").value="Cancelled At BO";
	}
	if(status==1002 || status==1003)
	{
		document.all("cmdUpdate").disabled=true;
		document.all("cmdSave").disabled=true;
	}
	
}
</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" bordercolor="white">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>ISIN  </TH>	
<TH>SHORT NAME </TH>
<TH>COMPANY NAME</TH>
<TH>FROM DATE </TH>
<TH>TO DATE</TH>
<TH>ENTRY BY</TH>
<TH><INPUT id="chkSelectAll" onclick="SelectAll();" type="checkbox" /></TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:attribute name="onclick">
setReturnValueISIN('<xsl:value-of select="ISIN_NO" />',
'<xsl:value-of select="ISIN_SHORT_NAME" />',
'<xsl:value-of select="Company_Name" />',
'<xsl:value-of select="From_date" />',
'<xsl:value-of select="TO_Date" />',
'<xsl:value-of select="Entry_By" />',
'<xsl:value-of select="BO_STATUS" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<font size="2">
<td><xsl:value-of select="ISIN_NO"/>  </td>
<td><xsl:value-of select="ISIN_SHORT_NAME"/>  </td>
<td><xsl:value-of select="Company_Name"/>  </td>
<td><xsl:value-of select="From_date"/>  </td>
<td><xsl:value-of select="TO_Date"/></td>
<td><xsl:value-of select="Entry_By"/>  </td>



<td> 
<xsl:choose>
	<xsl:when test="BO_STATUS[. = 1001]">
		<INPUT TYPE="checkbox" Name="chkRelease">
		<xsl:attribute name="ID">chkRelease<xsl:value-of select="ISIN_NO" /></xsl:attribute>
		<xsl:attribute name="VALUE"><xsl:value-of select="ISIN_NO" /></xsl:attribute>
		<xsl:attribute name="onclick">return ReleaseEnable('<xsl:value-of select="Entry_By" />',this);ReleaseIsins(this.checked,this.value);</xsl:attribute>
		</INPUT>
	</xsl:when>
	<xsl:when test="BO_STATUS[. = 1003]">
	Cancelled At BO
	</xsl:when>
	<xsl:otherwise>
		Released At BO
	</xsl:otherwise>
</xsl:choose>
</td>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>

</xsl:template>
</xsl:stylesheet>

  