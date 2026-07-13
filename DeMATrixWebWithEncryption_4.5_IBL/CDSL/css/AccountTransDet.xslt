<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<HEAD>
<SCRIPT>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var sel = 0;

 function setReturnValue(TRAN_SR_NO,CLIENT_ID,TARGET_DP_ID,TARGET_CLIENT_ID,BO_STATUS,FIRST_HOLDER,SECOND_HOLDER,THIRD_HOLDER,
ENTRY_BY,ENTRY_ON,LAST_MODIFIED_BY,LAST_MODIFIED_ON,AUTHORIZED_BY,AUTHORIZED_ON,REMARKS,TRANSMISSION_DATE,PROOF_DOCUMENTS)
 { 
		document.all("txtSrcDPId").value=CLIENT_ID.substring(0,8);
      	document.all("txtSrcClientId").value=CLIENT_ID.substring(8,16);
		document.all("txtTarClientID").value=TARGET_CLIENT_ID;
		document.all("txtTarDPId").value=TARGET_DP_ID;
		document.all("txtFirstHoldName").value=FIRST_HOLDER;
		document.all("txtSecHoldName").value=SECOND_HOLDER;
		document.all("txtThirdHoldName").value=THIRD_HOLDER;
		document.all("txtEntryBy").value=ENTRY_BY;
		document.all("txtAuthorizedBy").value=AUTHORIZED_BY;
		document.all("txtLastModifiedBy").value=LAST_MODIFIED_BY;			
		document.all("hdnTranSrNo").value = TRAN_SR_NO;	TRANSMISSION_DATE
		document.all("txtDate").value = TRANSMISSION_DATE;
		document.all("txtRemarks").value = REMARKS ;
				
		if (BO_STATUS == 1003)
		{
			document.all("cmdNew").style.display="inline";
			document.all("cmdDelete").style.display="none";
			document.all("cmdModify").style.display="none";
			document.all("cmdAuth").style.display="none";
			document.all("cmdSave").style.display ="none";
			document.all("cmdCancel").style.display ="none";
			document.all("txtSrcClientId").readOnly = true;
			document.all("txtTarClientID").readOnly = true;
			document.all("txtTarDPId").readOnly = true;
			document.all("txtFirstHoldName").readOnly = true;
			document.all("txtSecHoldName").readOnly = true;
			document.all("txtThirdHoldName").readOnly = true;
			document.all("txtDate").readOnly = true;
			document.all("txtRemarks").readOnly = true;
			document.all("cmdSearchClients").readOnly = true;	
		}
		if (BO_STATUS == 1002)
		{
			document.all("cmdNew").style.display="inline";
			document.all("cmdDelete").style.display="none";
			document.all("cmdModify").style.display="none";
			document.all("cmdAuth").style.display="none";
			document.all("cmdSave").style.display ="none";
			document.all("cmdCancel").style.display ="inline";	
			document.all("txtSrcClientId").readOnly = true;
			document.all("txtTarClientID").readOnly = true;
			document.all("txtTarDPId").readOnly = true;
			document.all("txtFirstHoldName").readOnly = true;
			document.all("txtSecHoldName").readOnly = true;
			document.all("txtThirdHoldName").readOnly = true;
			document.all("txtDate").readOnly = true;
			document.all("txtRemarks").readOnly = true;
			document.all("cmdSearchClients").readOnly = true;		
			
		}
		if (BO_STATUS == 1001)
		{
			document.all("cmdNew").style.display="inline";
			document.all("cmdDelete").style.display="inline";
			document.all("cmdModify").style.display="inline";
			document.all("cmdAuth").style.display="inline";
			document.all("cmdSave").style.display ="none";
			document.all("cmdCancel").style.display ="none";	
			document.all("txtSrcClientId").readOnly = false;
			document.all("txtTarClientID").readOnly = false;
			document.all("txtTarDPId").readOnly = false;
			document.all("txtFirstHoldName").readOnly = false;
			document.all("txtSecHoldName").readOnly = false;
			document.all("txtThirdHoldName").readOnly = false;
			document.all("txtDate").readOnly = false;
			document.all("txtRemarks").readOnly = false;
			document.all("cmdSearchClients").readOnly = false;		
		}	
		
		SetInstTypes(PROOF_DOCUMENTS);				
 }
</SCRIPT>
</HEAD>

<BODY >
<font size="1">
<TABLE  border="1" width="100%" cellspacing="0" cellpadding="0" style="border-style:solid; border-collapse:collapse; border-width:1px;">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">      
<TH>SOURCE_CLIENT_ID</TH>
<TH>TARGET_CLIENT_ID</TH>
<TH>FIRST_HOLD_NAME</TH>
<TH>STATUS</TH>
 </THEAD>
<TBODY>  
<xsl:for-each select="NewDataSet/AccTranDet">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<font size="2">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="TRAN_SR_NO"/>','<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="TARGET_DP_ID"/>','<xsl:value-of select="TARGET_CLIENT_ID"/>','<xsl:value-of select="BO_STATUS"/>','<xsl:value-of select="FIRST_HOLDER"/>','<xsl:value-of select="SECOND_HOLDER"/>','<xsl:value-of select="THIRD_HOLDER"/>','<xsl:value-of select="ENTRY_BY"/>','<xsl:value-of select="ENTRY_ON"/>','<xsl:value-of select="LAST_MODIFIED_BY"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>','<xsl:value-of select="AUTHORIZED_BY"/>','<xsl:value-of select="AUTHORIZED_ON"/>','<xsl:value-of select="REMARKS"/>','<xsl:value-of select="TRANSMISSION_DATE"/>','<xsl:value-of select="PROOF_DOCUMENTS"/>');

if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<TD><xsl:value-of select="CLIENT_ID"/>  </TD>
<TD><xsl:value-of select="TARGET_CLIENT_ID" /> </TD>
<TD> <xsl:value-of select="FIRST_HOLDER" /> </TD>
<TD> <xsl:value-of select="BO_STATUS" /> </TD>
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
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  