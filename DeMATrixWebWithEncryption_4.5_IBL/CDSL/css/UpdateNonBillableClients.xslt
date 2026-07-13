<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>

var lastRowSelected = null; 
var RlsCount = 0 ;
var CurrUserId = "";
function setReturnValueNBClient(SrNO,clientid,FIRST_HOLDER_NAME,Fromdate,ToDate,status,ENTRY_BY)
{
		document.all("hdnSrNo").value=SrNO;
		document.all("txtClientID1").value=clientid.substring(8,16);
		document.all("hdnClientId").value=clientid.substring(8,16);
		document.all("txtName1").value=FIRST_HOLDER_NAME;
		document.all("txtFromDate1").value=Fromdate;
	//	document.all("txtFromDate1").readOnly=true;

		if(ToDate!="")
		document.all("txtToDate1").value=ToDate;
		else
		document.all("txtToDate1").value="dd/mm/yyyy";
		if(status==1002)
		{

		document.all("txtStatus").value="Released At BO";
		document.all("cmdRelease").disabled="disabled";
		document.all("cmdCancel").disabled="disabled";
	//	document.all("txtToDate1").disabled="disabled";
		document.all("cmdUpdate").disabled=false;
		document.all("txtClientID1").readOnly=true;
		document.all("cmdClientID1").disabled="disabled";
		document.all("txtFromDate1").readOnly=true;
		}
		else if(status==1003)
		{

		document.all("txtStatus").value="Cancelled At BO";
		document.all("cmdRelease").disabled="disabled";
		document.all("cmdCancel").disabled="disabled";
	//	document.all("txtToDate1").disabled="disabled";
		document.all("cmdUpdate").disabled=true;
		}
		else
		{
		document.all("txtStatus").value="Captured At BO";
		document.all("cmdRelease").style.display="inline";
		document.all("cmdUpdate").disabled=false;
		document.all("optBranch").checked=false;
		document.all("optClient").checked=true;
		document.all("optGroup").checked=false;
		document.all("optBranch").disabled=true;
		document.all("optClient").disabled=true;
		document.all("optGroup").disabled=true;
		document.all("cmdClientID1").disabled=false;
		}
		//document.all("cmdUpdate").disabled=false;
		document.all("cmdSave").disabled="disabled";
		//document.all("cmdClientID1").disabled="disabled";
		document.all("cmdCancel").style.display="inline";
	
}

function chkrls(flag,ENTRY_BY,ChkBox)
{
	/*CurrUserId = document.all("hdnCurrentUserId").value;
	if(ENTRY_BY==CurrUserId)
	{	
		ChkBox.checked=false;
		alert('Maker Checker Can Not Be Same'); 
	}*/
}
</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" bordercolor="white">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>SR NO  </TH>
<TH>CLIENT ID  </TH>	
<TH>CLIENT NAME </TH>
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
setReturnValueNBClient('<xsl:value-of select="SR_NO" />',
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="FIRST_HLDR_FIRSTNAME" />',
'<xsl:value-of select="From_date" />',
'<xsl:value-of select="TO_Date" />',
'<xsl:value-of select="bo_status" />',
'<xsl:value-of select="ENTRY_BY" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<font size="2">
<td><xsl:value-of select="SR_NO"/>  </td>
<td><xsl:value-of select="CLIENT_ID"/>  </td>
<td><xsl:value-of select="FIRST_HLDR_FIRSTNAME"/>  </td>
<td><xsl:value-of select="From_date"/>  </td>
<td><xsl:value-of select="TO_Date"/></td>
<TD> <xsl:value-of select="ENTRY_BY" /> </TD>
<td>

<xsl:choose> 
	
	<xsl:when test="bo_status[. = 1001]">
		<INPUT TYPE="checkbox" ID="chkRelease" Name="chkRelease">
		<xsl:attribute name="VALUE"><xsl:value-of select="SR_NO" /></xsl:attribute>
		<xsl:attribute name="onclick">ReleaseClients(this.checked,this.value);chkrls(this.checked,'<xsl:value-of select="ENTRY_BY" />',this);</xsl:attribute>
		</INPUT>
	</xsl:when>
	
	<xsl:when test="bo_status[. = 1003]">
		Cancelled At BO
	</xsl:when>
	<!--xsl:when test="bo_status[. = 1002]">
		Released At BO
	</xsl:when-->
	<xsl:when test="bo_status[. = 1001]">
		Captured At BO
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

  