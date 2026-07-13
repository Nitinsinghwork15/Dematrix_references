<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RecordCount =0;
var RlsCount = 0 ;
var maker=" ";
var SessionUser=" ";
var makerCheckerFlag = false;
var retVal = new Object();
var lastRowSelected = null; 

function setReturnValue
(	CLIENT_ID,SLIP_SERIES,FROM_SLIP_NO,TO_SLIP_NO,REMARKS,INST_CODE,STATUS	)
{
		 
	document.all("txtClientId").value=CLIENT_ID;
	document.all("txtSeries").value=SLIP_SERIES;
	document.all("txtFromSlipNo").value=FROM_SLIP_NO;
	document.all("txtToSlipNo").value=TO_SLIP_NO;
	document.all("txtRemarks").value=REMARKS;
	document.all("ddlInstType").value=INST_CODE;
	document.all("hdnOldINst").value=INST_CODE;
	document.all("hdnSlipSeries").value=SLIP_SERIES;
	document.all("hdnFromSlipNo").value=FROM_SLIP_NO;
	document.all("ddlInstType").disabled=true;	
	if(STATUS==2)
	{
		document.all("cmdUpdate").disabled=true;
		document.all("cmdDelete").disabled=true;
	}
	else
	{
		document.all("cmdUpdate").disabled=false;
		document.all("cmdDelete").disabled=false;
	}
	
	document.all("cmdSave").disabled=true;	
}		
			
function ValidateMakerChecker(maker)
{
	SessionUser=document.all("hdnUserId").value;
	//alert("Maker:"+maker);
	//alert("SessionUser:"+SessionUser);
	if(maker == SessionUser)
	{
		//alert("Same");
		makerCheckerFlag = false;
	}
	else
	{
		//alert("Not Same");
		makerCheckerFlag = true;
	}
}
function chkrls(flag)
{
	if(makerCheckerFlag == true)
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
		document.all("cmdLostSlipAutho").disabled="disabled";
		}
		else
		{
		document.all("cmdLostSlipAutho").disabled=false;
		}
	}
	else
	{
		document.all("chkRelease").checked = false;
		alert("Maker and Checker are same.");
		return;
	}	

}



</script>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>ID</TH>
<TH>INSTRUCTION</TH>
<TH>SLIP SERIES</TH>
<TH>FROM SLIP NO</TH>
<TH>TO SLIP NO</TH>
<TH>CLIENT ID </TH>
<TH>REMARKS</TH>
<TH>MARKED BY</TH>
<TH>MARKED ON</TH>
<TH><INPUT id="chkSelectAll" onclick="SelectAll();" type="checkbox" /></TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/LOST_SLIPS">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="CLIENT_ID"/>',
'<xsl:value-of select="SLIP_SERIES"/>',
'<xsl:value-of select="FROM_SLIP_NO"/>',
'<xsl:value-of select="TO_SLIP_NO"/>',
'<xsl:value-of select="REMARKS"/>',
'<xsl:value-of select="INST_CODE"/>',
'<xsl:value-of select="STATUS"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="INST_DESC"/>  </TD>
<TD><xsl:value-of select="SLIP_SERIES"/>  </TD>
<TD><xsl:value-of select="FROM_SLIP_NO"/>  </TD>
<TD><xsl:value-of select="TO_SLIP_NO"/>  </TD>
<TD><xsl:value-of select="CLIENT_ID"/>  </TD>
<TD><xsl:value-of select="REMARKS"/>  </TD>
<TD><xsl:value-of select="MARKED_BY"/>  </TD>
<TD><xsl:value-of select="MARKED_ON"/>  </TD>
<TD><xsl:choose>
<xsl:when test="STATUS[. != 2]">
  <INPUT TYPE="checkbox" ID="chkRelease" Name="chkRelease" >
  <xsl:attribute name="VALUE"><xsl:value-of select="INST_CODE"/>;<xsl:value-of select="SLIP_SERIES"/>;<xsl:value-of select="FROM_SLIP_NO"/>;<xsl:value-of select="TO_SLIP_NO"/>;
  <xsl:value-of select="CLIENT_ID"/>;</xsl:attribute>
  <xsl:attribute name="onclick">
  ValidateMakerChecker('<xsl:value-of select="MARKED_BY"/>');chkrls(this.checked);
  </xsl:attribute> 	
  </INPUT>
</xsl:when>
<xsl:when test="STATUS = 2  and DPM_EXPORT_STATUS = 1004">
	Exported
</xsl:when>
<xsl:when test="STATUS = 2  and DPM_EXPORT_STATUS =1007">
	Registered
</xsl:when>
<xsl:when test="STATUS = 2  and DPM_EXPORT_STATUS =1006">
	Rejected
</xsl:when>
<xsl:otherwise>
	Released
</xsl:otherwise>
</xsl:choose>
  </TD>
</font>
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
</font>
</xsl:template>
</xsl:stylesheet>

  
  