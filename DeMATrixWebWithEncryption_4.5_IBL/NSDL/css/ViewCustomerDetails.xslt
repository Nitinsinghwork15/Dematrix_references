<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>

var lastRowSelected = null; 
var RlsCount = 0 ;
var CurrUserId = "";
function setReturnValue(MappingNo,CustomerId,clientid,FIRST_HOLDER_NAME,status,EntryBy,Remarks,Mappingstatus)
{
//alert(document.all("cmdCancel").value);
document.all("txtMappingNo").value=MappingNo;
document.all("hdnMappingNo").value=MappingNo;


document.all("txtCustomerId").value=CustomerId;
document.all("hdnCustId").value=CustomerId;

document.all("txtClientID1").value=clientid;
document.all("hdnClientId").value=clientid;
document.all("txtName1").value=FIRST_HOLDER_NAME;
document.all("txtRemarks").value=Remarks;
document.all("txtCustomerId").disabled="disabled";

if(status==1002)
{

document.all("txtStatus").value="Released At BO";
document.all("cmdRelease").disabled=true;
document.all("cmdUnmapRelease").disabled=true;
document.all("cmdCancel").disabled=false;
document.all("cmdUpdate").disabled=true;
document.all("cmdClientID1").disabled=true;
}
else if(status==1003 )
{
	if(Mappingstatus == 'A')
	{
		document.all("txtStatus").value="Cancelled At BO";
		document.all("cmdRelease").disabled="disabled";
		document.all("cmdCancel").disabled=true;
		document.all("cmdUpdate").disabled=true;
		document.all("cmdUnmapRelease").disabled=false;
	}
	else
	{
		document.all("txtStatus").value="Cancelled At BO";
		document.all("cmdRelease").disabled="disabled";
		document.all("cmdCancel").disabled=true;
		document.all("cmdUpdate").disabled=true;
		document.all("cmdUnmapRelease").disabled=true;
	}
	document.all("cmdClientID1").disabled=true;
}
else
{
document.all("txtStatus").value="Captured At BO";
document.all("cmdRelease").style.display="inline";
document.all("cmdRelease").disabled=false;
document.all("cmdCancel").disabled=true;
document.all("cmdUnmapRelease").disabled=true;
document.all("cmdUpdate").disabled=false;
document.all("cmdClientID1").disabled=false;
}
document.all("cmdSave").disabled="disabled";
//document.all("cmdCancel").style.display="inline";
}

function chkrls(flag,ENTRY_BY,ChkBox)
{
	CurrUserId = document.all("hdnCurrentUserId").value;
	
	if(ENTRY_BY==CurrUserId)
	{	
		ChkBox.checked=false;
		document.all("cmdRelease").disabled=true;
		alert('Maker checker can not be same.'); 
		document.all("hdnRClients").value="";
	}
	else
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
			
			return true;
	}
}
function chkrlsUnmap(flag,ENTRY_BY,ChkBox)
{
	CurrUserId = document.all("hdnCurrentUserId").value;
	/*if(ENTRY_BY==CurrUserId)
	{	
		ChkBox.checked=false;
		alert('Maker checker can not be same.'); 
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
			
			return true;
	//}
  
}
</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" bordercolor="white">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>CUST ID</TH>
<TH>CLIENT ID  </TH>	
<TH>CLIENT NAME </TH>
<TH>ENTRY BY/ON</TH>
<TH>AUTH BY/ON</TH>
<TH>UNMAPPED BY/ON</TH>
<TH>MAP</TH>
<TH>UNMAP</TH>
<TH>MAPPING STATUS</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:attribute name="onclick">
  
setReturnValue("<xsl:value-of select="MAPPING_SR_NO" />",
"<xsl:value-of select="CUSTOMER_ID" />",
"<xsl:value-of select="CLIENT_ID" />",
"<xsl:value-of select="FIRST_HOLDER_NAME" />",
"<xsl:value-of select="BO_STATUS" />",
"<xsl:value-of select="ENTRY_BY" />",
"<xsl:value-of select="REMARKS" />",
"<xsl:value-of select="MAPPING_STATUS" />"
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;

</xsl:attribute>
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<font size="2">
<td><xsl:value-of select="CUSTOMER_ID"/> </td>
<td><xsl:value-of select="CLIENT_ID"/>  </td>
<td><xsl:value-of select="FIRST_HOLDER_NAME"/>  </td>
<td>
<xsl:if test='string-length(ENTRY_BY)!=0'>
<xsl:value-of select="ENTRY_BY"/> / <xsl:value-of select="ENTRY_ON"/> </xsl:if>
</td>
<td>
<xsl:if test='string-length(AUTH_BY)!=0'>
<xsl:value-of select="AUTH_BY"/> / <xsl:value-of select="AUTH_ON"/>	</xsl:if></td>
<td>
<xsl:if test='string-length(UNMAPPED_BY)!=0'>
<xsl:value-of select="UNMAPPED_BY"/> / <xsl:value-of select="UNMAPPED_ON"/>	</xsl:if></td>
<td> 
<xsl:choose>
	<xsl:when test="BO_STATUS[. = 1001]">
		<INPUT TYPE="checkbox" ID="chkRelease" Name="chkRelease">
		<xsl:attribute name="VALUE"><xsl:value-of select="MAPPING_SR_NO" /></xsl:attribute>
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
<td> 
<xsl:choose>
	<xsl:when test="BO_STATUS[. = 1002]">
		<INPUT TYPE="checkbox" ID="chkUnmap" Name="chkUnmap">
		<xsl:attribute name="VALUE"><xsl:value-of select="MAPPING_SR_NO" /></xsl:attribute>
		<xsl:attribute name="onclick">ReleaseClients(this.checked,this.value);chkrlsUnmap(this.checked,'<xsl:value-of select="ENTRY_BY" />',this);</xsl:attribute>
		</INPUT>
	</xsl:when>
	<xsl:when test="BO_STATUS[. = 1001]">
		Captured At BO
	</xsl:when>
	<xsl:otherwise>
		
		<xsl:if test="MAPPING_STATUS[. = 'A']">
		<INPUT TYPE="checkbox" ID="chkUnmapRel" Name="chkUnmapRel">
		<xsl:attribute name="VALUE"><xsl:value-of select="MAPPING_SR_NO" /></xsl:attribute>
		<xsl:attribute name="onclick">ReleaseClients(this.checked,this.value);chkrls(this.checked,'<xsl:value-of select="UNMAPPED_BY" />',this);</xsl:attribute>
		</INPUT></xsl:if>
	</xsl:otherwise>
</xsl:choose>
</td>
<td><xsl:choose>
	<xsl:when test="MAPPING_STATUS[. = 'A']">
		Active
	</xsl:when>
	<xsl:when test="MAPPING_STATUS[. = 'D']">
		Deactive
	</xsl:when>
	<xsl:otherwise>
		
	</xsl:otherwise>
</xsl:choose></td>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  