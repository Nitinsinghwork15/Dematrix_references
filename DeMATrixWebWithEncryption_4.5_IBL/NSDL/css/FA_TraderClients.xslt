<?xml version="1.0"  ?>

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script type="text/javascript">
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 

					
function setReturnValue(clientid,clientname,tradingid,tradername,location,LastTradedDate,balance,status,excludetradingid,thirdparty,ignoresboss)
{
	document.all("txtClientId").value=clientid;
	document.all("txtOldClientId").value=clientid;
	document.all("txtClientName").value=clientname;
	document.all("txtTradingId").value=tradingid;
	document.all("txtTradingName").value=tradername;
	document.all("txtLocation").value=location;
	document.all("txtBalance").value=balance;
	document.all("txtStatus").value=status;
	document.all("txtLastTradedDate").value=LastTradedDate;
	
	if(thirdparty == "Y")
	{
	
	document.getElementById("chkThirdParty").checked=true;
	}
	else
	{
	document.getElementById("chkThirdParty").checked=false;
	}
	
	if(ignoresboss == "Y")
	{
	
	document.getElementById("chkIgnoreSBOSSTradingId").checked=true;
	}
	else
	{
	document.getElementById("chkIgnoreSBOSSTradingId").checked=false;
	}
	
	if(excludetradingid == "Yes")
	{
	
	document.getElementById("chkExTradingId").checked=true;
	}
	else
	{
	document.getElementById("chkExTradingId").checked=false;
	}
	
	document.all("cmdSave").style.display="none";
	document.all("cmdUpdate").style.display="none";
	document.all("cmdModify").style.display="inline";
	document.all("cmdShowHistory").style.display="inline";
	document.all("cmdDelete").style.display="none";
	document.all("cmdNew").style.display="inline";
	document.all("txtClientId").disabled   = true ;
	document.all("txtClientName").disabled   = true ;
	document.all("txtTradingId").disabled   = true ;		
	document.all("txtTradingName").disabled = true ;			
	document.all("chkExTradingId").disabled   = true ;
	document.all("chkThirdParty").disabled   = true ;
	document.all("chkIgnoreSBOSSTradingId").disabled   = true ;	
	document.all("cmdSearchClients").disabled   = true ;
}

</script>

<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH rowspan="2">ID</TH>
<TH rowspan="2">Client Id</TH>  
<TH rowspan="2" colspan="3">Trader Name</TH>    
<TH rowspan="2">Trading Id</TH> 
<TH rowspan="2">Location</TH>
<TH rowspan="2">Last Traded Date</TH>
<TH rowspan="2">Closing Balance</TH>
<TH rowspan="2">Status</TH>

    
</TR>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/TRADER_CLIENTS_LIST">
 <script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="Client_id"/>','<xsl:value-of select="Client_Name"/>','<xsl:value-of select="trading_id"/>','<xsl:value-of select="trader_name"/>','<xsl:value-of select="LOCATION_CODE"/>','<xsl:value-of select="LAST_TRADED_DATE"/>','<xsl:value-of select="CLOSING_BALANCE"/>','<xsl:value-of select="STATUS"/>','<xsl:value-of select="exclude_tradingid"/>','<xsl:value-of select="third_party"/>','<xsl:value-of select="ignore_sboss_tradingid"/>');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;

</xsl:attribute>   


<font size="2">
<TD><xsl:value-of select="ID"/> </TD>
<TD><xsl:value-of select="Client_id"/> </TD>
<TD colspan="3"><xsl:value-of select="trader_name"/> </TD>
<TD><xsl:value-of select="trading_id"/> </TD>
<TD><xsl:value-of select="LOCATION_CODE"/> </TD>
<TD><xsl:value-of select="LAST_TRADED_DATE"/> </TD>
<TD><xsl:value-of select="CLOSING_BALANCE"/> </TD>
<TD><xsl:value-of select="STATUS"/> </TD>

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
  