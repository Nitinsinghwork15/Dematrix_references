<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>

var lastRowSelected = null; 
var RlsCount = 0 ;
var CurrUserId = "";
function setReturnValueNBClient(SrNO,clientid,FIRST_HOLDER_NAME,Fromdate,ToDate,status,EntryBy,Remarks)
{
document.all("hdnSrNo").value=SrNO;
//alert(document.all("cmdCancel").value);
document.all("txtClientID1").value=clientid;
document.all("hdnClientId").value=clientid;
document.all("txtName1").value=FIRST_HOLDER_NAME;
document.all("txtFromDate1").value=Fromdate;
document.all("txtRemarks").value=Remarks;

if(ToDate!="")
document.all("txtToDate1").value=ToDate;
else
document.all("txtToDate1").value="dd/mm/yyyy";
if(status==1002)
{
document.all("txtStatus").value="Released At BO";
document.all("cmdRelease").disabled="disabled";
document.all("cmdCancel").disabled="disabled";
//document.all("txtToDate1").disabled="disabled";
document.all("cmdUpdate").disabled=false;
document.all("txtClientID1").readOnly=true;
document.all("cmdClientID1").disabled="disabled";
document.all("txtFromDate1").readOnly=true;
//document.all("txtToDate1").disabled="disabled";
document.all("optBranch").checked=false;
document.all("optClient").checked=true;
document.all("optGroup").checked=false;
document.all("optBranch").disabled=true;
document.all("optClient").disabled=true;
document.all("optGroup").disabled=true;

}
else if(status==1003)
{
document.all("txtStatus").value="Cancelled At BO";
document.all("cmdRelease").disabled="disabled";
document.all("cmdCancel").disabled=true;
//document.all("txtToDate1").disabled="disabled";
document.all("cmdUpdate").disabled=true;
}
else
{
document.all("txtStatus").value="Captured At BO";
document.all("cmdRelease").style.display="inline";
document.all("cmdRelease").disabled=false;
document.all("cmdCancel").disabled=false;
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
//document.all("cmdCancel").style.display="inline";
}

function chkrls(flag,ENTRY_BY,ChkBox)
{
	CurrUserId = document.all("hdnCurrentUserId").value;
	/*if(ENTRY_BY==CurrUserId)
	{	
		ChkBox.checked=false;
		alert('Maker Checker Can Not Be Same'); 
	}
	else
	{*/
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
		/*	
			return true;
	}*/
}
</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" bordercolor="white">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>SR NO  </TH>
<TH>CLIENT ID  </TH>	
<TH>CLIENT NAME  </TH>
<TH>FROM DATE </TH>
<TH>TO DATE </TH>
<TH>ENTRY BY</TH>
<td><INPUT id="chkSelectAll" onclick="SelectAll();" type="checkbox" /></td>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:attribute name="onclick">
setReturnValueNBClient('<xsl:value-of select="SR_NO" />',
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="FIRST_HOLDER_NAME" />',
'<xsl:value-of select="From_date" />',
'<xsl:value-of select="TO_Date" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="ENTRY_BY" />',
'<xsl:value-of select="REMARKS" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<font size="2">
<td><xsl:value-of select="SR_NO"/>  </td>
<td><xsl:value-of select="CLIENT_ID"/>  </td>
<td><xsl:value-of select="FIRST_HOLDER_NAME"/>  </td>
<td><xsl:value-of select="From_date"/>  </td>
<td><xsl:value-of select="TO_Date"/></td>
<TD> <xsl:value-of select="ENTRY_BY" /> </TD>
<td> 
<xsl:choose>
	<xsl:when test="BO_STATUS[. = 1001]">
		<INPUT TYPE="checkbox" ID="chkRelease" Name="chkRelease">
		<xsl:attribute name="VALUE"><xsl:value-of select="SR_NO" /></xsl:attribute>
		<xsl:attribute name="onclick">ReleaseClients(this.checked,this.value);chkrls(this.checked,'<xsl:value-of select="ENTRY_BY" />',this);</xsl:attribute>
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

  