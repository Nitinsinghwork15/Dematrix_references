<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var RlsCount = 0 ;
var RecordCount =0;


function setReturnValue(Block_Id,Location_Id,LocationName,InstCode,
FDate,FHour,FMin,FSec,TDate,THour,TMin,TSec,BlockStatus,Apply_Daily,
AutFDate,AutFHour,AutFMin,AutFSec,AutTDate,AutTHour,AutTMin,AutTSec )
{

var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
document.all("hdnOPID").value='S';

if(AutFDate=="")
{
    document.all("ChkApplyAuthoPeriod").checked=false;
    document.all("TxtAutFrmDt").disabled=true;
	document.all("TxtAutToDt").disabled=true;
    document.all("TxtAutFHrs").disabled=true;
	document.all("TxtAutFMin").disabled=true;
	document.all("TxtAutFSec").disabled=true;
	document.all("TxtAutTHrs").disabled=true;
	document.all("TxtAutTMin").disabled=true;
	document.all("TxtAutTSec").disabled=true;
	
	document.all("TxtAutFrmDt").value=businessdate;
	document.all("TxtAutToDt").value=businessdate;
    document.all("TxtAutFHrs").value="00";
	document.all("TxtAutFMin").value="00";
	document.all("TxtAutFSec").value="00";
	document.all("TxtAutTHrs").value="00";
	document.all("TxtAutTMin").value="00";
	document.all("TxtAutTSec").value="00";
}
else
{
	document.all("ChkApplyAuthoPeriod").checked=true;
	document.all("TxtAutFrmDt").disabled=false;
	document.all("TxtAutToDt").disabled=false;
	document.all("TxtAutFHrs").disabled=false;
	document.all("TxtAutFMin").disabled=false;
	document.all("TxtAutFSec").disabled=false;
	document.all("TxtAutTHrs").disabled=false;
	document.all("TxtAutTMin").disabled=false;
	document.all("TxtAutTSec").disabled=false;
}

		document.all("cmdModify").disabled  = false ;

		if(BlockStatus=='N')
		{
			document.all("cmdRemove").disabled  = true ;
			document.all("cmdBlock").disabled  = false;
		}
		else
		{
			if(BlockStatus=='Y')
			{
				document.all("cmdBlock").disabled  = true ;
				document.all("cmdRemove").disabled  = false ;
			}
		}


		if(Apply_Daily=='Y')
		{
		document.all("chkApplyAllDays").checked=true;
		}
		else
		{
		document.all("chkApplyAllDays").checked=false;
		}



		document.all("hdnBlockId").value=Block_Id ;

		document.all("txtLocationName").value = LocationName ;
		document.all("txtLocationId").value = Location_Id ;

		if(InstCode=='All')
		{
		document.all("lstInstructionCode").selectedIndex = 0;
		}
		else
		document.all("lstInstructionCode").value = InstCode;

		document.all("txtFDate").value = FDate;
		document.all("txtFHour").value = FHour;
		document.all("txtFMin").value  = FMin;
		document.all("txtFSec").value = FSec;
		document.all("txtTDate").value  = TDate;
		document.all("txtTHour").value = THour;
		document.all("txtTMin").value  = TMin;
		document.all("txtTSec").value = TSec;

		if(AutFDate!="")
		{

			document.all("TxtAutFrmDt").value = AutFDate;
			document.all("TxtAutFHrs").value = AutFHour;
			document.all("TxtAutFMin").value  = AutFMin;
			document.all("TxtAutFSec").value = AutFSec;

			document.all("TxtAutToDt").value  = AutTDate;
			document.all("TxtAutTHrs").value = AutTHour;
			document.all("TxtAutTMin").value  = AutTMin;
			document.all("TxtAutTSec").value = AutTSec;
		}

if(!compareDates(businessdate,TDate))
{	
  if(Apply_Daily == 'N')
  {
	document.all("cmdBlock").disabled=true;
	document.all("cmdModify").disabled=true;
	document.all("cmdRemove").disabled=true;
  }
}
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> LOCATION NAME </TH>
<TH> INST NAME </TH>
<TH> TIME FROM </TH>
<TH> TIME TO </TH>
<TH> BLOCKED </TH>
<TH> Apply Daily </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/INST_BLOCK_CFG">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="Block_Id"/>',
'<xsl:value-of select="Location_Id"/>',
'<xsl:value-of select="LocationName"/>',
'<xsl:value-of select="InstCode"/>',
'<xsl:value-of select="FDate"/>',
'<xsl:value-of select="FHour "/>',
'<xsl:value-of select="FMin"/>',
'<xsl:value-of select="FSec"/>',
'<xsl:value-of select="TDate "/>',
'<xsl:value-of select="THour"/>',
'<xsl:value-of select="TMin"/>',
'<xsl:value-of select="TSec "/>',
'<xsl:value-of select="Block_Status "/>',
'<xsl:value-of select="Apply_Daily "/>',
'<xsl:value-of select="AutFDate"/>',
'<xsl:value-of select="AutFHour "/>',
'<xsl:value-of select="AutFMin"/>',
'<xsl:value-of select="AutFSec"/>',
'<xsl:value-of select="AutTDate"/>',
'<xsl:value-of select="AutTHour"/>',
'<xsl:value-of select="AutTMin"/>',
'<xsl:value-of select="AutTSec "/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;

</xsl:attribute>

<font size="2">

<TD><xsl:value-of select="LocationName"/>  </TD>
<TD><xsl:value-of select="InstName"/>  </TD>
<TD><xsl:value-of select="FDate"/><br></br> <xsl:value-of select="FHour"/>:<xsl:value-of select="FSec"/>:<xsl:value-of select="FSec"/>  </TD>
<TD><xsl:value-of select="TDate"/><br></br> <xsl:value-of select="THour"/>:<xsl:value-of select="TMin"/>:<xsl:value-of select="TSec"/>     </TD>
<TD><xsl:value-of select="Block_Status"/>  </TD>
<TD><xsl:value-of select="Apply_Daily"/>  </TD>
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