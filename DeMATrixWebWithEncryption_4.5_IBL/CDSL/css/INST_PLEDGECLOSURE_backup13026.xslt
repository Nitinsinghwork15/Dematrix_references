<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
  var retVal = new Object();
  var lastRowSelected = null;
  var RecordCount=0;

  function setReturnValue(INST_ID, SLIP_SERIES,SLIP_NO, SLIP_SR_NO,COUNTER_NO,BUSINESS_DATE,PLEDGE_NO,QUANTITY, REMARKS,IS_BILLABLE,BO_STATUS,ENTRY_BY,ENTRY_ON,LAST_MODIFIED_BY,LAST_MODIFIED_ON,CURRENT_USER,INST_CONSIDERATION,
  AUTO_PLEDGE_FLAG_UNPAID_SECURITIES,CM_BP_ID,CC_ID,MARKET_TYPE,SETTLEMENT_NO,OTHER_SETTLEMENT_DETAILS,BLOCK_INDICATOR,Client_UCC,TRADING_MEMBER_ID,SEGMENT_ID,
  OTHER_DEPOSITORY_FLAG_FOR_UNPAID_SECURITIES,OTHER_DEPOSITORY_ID,OTHER_DEPOSITORY_CLIENT_CODE )
  {
  //var UserId = window.parent.frames("Header").document.all('lblUser').innerText;
  // alert(BO_STATUS);


  var UserId= CURRENT_USER;
  document.all("cmdCancel").style.display = "inline";
  document.all("cmdReject").style.display = "inline";
  document.all("cmdSetRejectionReason").style.display = "inline";

  //alert("ENTRY_BY "+ENTRY_BY );
  //alert("UserId "+UserId );
  if(	ENTRY_BY == UserId)
  {

  document.all("cmdRelease").style.display = "none";
  //document.all("cmdRelease").disabled = true;
  }
  else
  {
  if(BO_STATUS == 1001 || BO_STATUS == 1011 )
  {

  document.all("cmdRelease").style.display = "inline";
  //document.all("cmdRelease").disabled = false;
  }
  else
  {

  document.all("cmdRelease").style.display = "none";

  }

  }

  if(BO_STATUS == 1001 )
  {
  document.all("cmdCancel").style.display = "inline";
  document.all("cmdReject").style.display = "inline";
  document.all("cmdSetRejectionReason").style.display = "inline";
  }
  else
  {
  if (BO_STATUS != 1011 )
  {
  document.all("cmdRelease").style.display = "none";
  }
  document.all("cmdCancel").style.display = "none";
  document.all("cmdReject").style.display = "none";
  document.all("cmdSetRejectionReason").style.display = "none";
  }

  document.all("txtBusinessDate").value = BUSINESS_DATE;
  document.all("txtInstId").value = INST_ID;
  document.all("txtSlipSeries").value = SLIP_SERIES;
  document.all("txtSlipNo").value = SLIP_NO;
  document.all("txtSlipSrNo").value = SLIP_SR_NO;
  document.all("txtPledgeInstNo").value = PLEDGE_NO;
  document.all("txtCounterNo").value = COUNTER_NO;
  document.all("txtQty").value = QUANTITY;
  document.all("txtRemarks").value = REMARKS;
  // Name -: Nauman shaikh| 10/10/2025|CIRCULAR-margin obligation
  document.all("drpAutoPledgeflgUnpaidSec").value = AUTO_PLEDGE_FLAG_UNPAID_SECURITIES;
  document.all("lstExchangeInfo").value = CC_ID;
  document.all("txtCMBPID").value = CM_BP_ID;
  document.all("lstMarketType").value = MARKET_TYPE;
  document.all("txtSettlementNumber").value = SETTLEMENT_NO;
  document.all("txtSegmentID").value = SEGMENT_ID;
  document.all("lstBlockIndicator").value = BLOCK_INDICATOR;
  document.all("txtClientUCC").value = Client_UCC;
  document.all("txtTradingMemberID").value = TRADING_MEMBER_ID;

  if(OTHER_DEPOSITORY_FLAG_FOR_UNPAID_SECURITIES=="Y"){
  document.all("ChekOtherDepPleFlagUnSecurities").checked = true;
  document.all("txtOtherDepositoryID").disabled = false;
  document.all("txtOtherDepoClientCode").disabled = false;
  }
  document.all("txtOtherSetteDet").disabled = false;
  if(OTHER_DEPOSITORY_FLAG_FOR_UNPAID_SECURITIES=="N"){
  document.all("ChekOtherDepPleFlagUnSecurities").checked = false;
  document.all("txtOtherDepositoryID").disabled = true;
  document.all("txtOtherDepoClientCode").disabled = true;
  document.all("txtOtherDepositoryID").value = "";
  document.all("txtOtherDepoClientCode").value = "";
  document.all("txtOtherSetteDet").disabled = true;
  document.all("txtOtherSetteDet").value = "";
  }
  document.all("txtOtherSetteDet").value = OTHER_SETTLEMENT_DETAILS;
  document.all("txtOtherDepositoryID").value = OTHER_DEPOSITORY_ID;
  document.all("txtOtherDepoClientCode").value = OTHER_DEPOSITORY_CLIENT_CODE;
    var selectedExchange; 
    var selectedMarket;   
    selectedExchange = CC_ID;
    selectedMarket = MARKET_TYPE;
        
    if (selectedExchange != null) {
         
          document.all("lstExchangeInfo").value = selectedExchange;
          lstExchangeInfo_onchange('lstExchangeInfo','lstMarketType')
      }

      if (selectedMarket != null)
          document.all("lstMarketType").value = selectedMarket;

  // Name -: Nauman shaikh| 10/10/2025|CIRCULAR-margin obligation end
  document.all("hdnLastModifiedOn").value = LAST_MODIFIED_ON;
  if(INST_CONSIDERATION != "")
  document.all("txtConsideration").value = INST_CONSIDERATION;


  //alert(document.all("cmdSaveCopy").style.display);
  document.all("cmdSaveCopy").style.display = "none"
  //alert(document.all("cmdSaveCopy").style.display);
  //document.all("cmdNew").style.display = "inline"

  if(BO_STATUS == 1001 || BO_STATUS == 1011 || BO_STATUS == 1008)
  {
  document.all("cmdUpdate").style.display = "inline"

  }
  else
  {
  document.all("cmdUpdate").style.display = "none"
  }

  }
</script>
</HEAD>
<BODY >
<font size="1">
<TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" class="XMLgridRow">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
	<TD>INST ID</TD>
	<TD>SLIP NO/SR NO.</TD>
	<TD>COUNTER NO</TD>
	<TD>BUSINESS DATE</TD>
	<TD>INST NO</TD>
	<TD>QUANTITY</TD>
	<TD>STATUS</TD>
  <TD>CONSIDERATION</TD>
	<!--<TD>PLEDGE CONFISCATION AMOUNT</TD>-->
</THEAD>
<TBODY>                    
<xsl:for-each select="NewDataSet/PLEDGE_DETAILS1">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">setReturnValue('<xsl:value-of select="INST_ID" />', '<xsl:value-of select="SLIP_SERIES" />',
    '<xsl:value-of select="SLIP_NO" />', '<xsl:value-of select="SLIP_SR_NO" />','<xsl:value-of select="COUNTER_NO" />', 
    '<xsl:value-of select="BUSINESS_DATE" />','<xsl:value-of select="PLEDGE_NO" />',
    '<xsl:value-of select="QUANTITY" />', '<xsl:value-of select="REMARKS" />',
    '<xsl:value-of select="IS_BILLABLE" />','<xsl:value-of select="BO_STATUS" />',
    '<xsl:value-of select="ENTRY_BY" />','<xsl:value-of select="ENTRY_ON" />',
    '<xsl:value-of select="LAST_MODIFIED_BY" />','<xsl:value-of select="LAST_MODIFIED_ON" />',
    '<xsl:value-of select="CURRENT_USER" />','<xsl:value-of select="INST_CONSIDERATION" />',
    '<xsl:value-of select="AUTO_PLEDGE_FLAG_UNPAID_SECURITIES" />', <!--Name -: Nauman shaikh| 10/10/2025|CIRCULAR-margin obligation-->
  '<xsl:value-of select="CM_BP_ID" />','<xsl:value-of select="CC_ID" />','<xsl:value-of select="MARKET_TYPE" />',
  '<xsl:value-of select="SETTLEMENT_NO" />', '<xsl:value-of select="OTHER_SETTLEMENT_DETAILS" />','<xsl:value-of select="BLOCK_INDICATOR" />',
  '<xsl:value-of select="Client_UCC" />','<xsl:value-of select="TRADING_MEMBER_ID" />','<xsl:value-of select="SEGMENT_ID" />',
  '<xsl:value-of select="OTHER_DEPOSITORY_FLAG_FOR_UNPAID_SECURITIES" />','<xsl:value-of select="OTHER_DEPOSITORY_ID" />','<xsl:value-of select="OTHER_DEPOSITORY_CLIENT_CODE" />'
  );<!--Name -: Nauman shaikh| 10/10/2025|CIRCULAR-margin obligation end-->
  if(lastRowSelected != null)
  lastRowSelected.className="XMLgridRow" ;
  this.className="XMLgridRow_selected";
  lastRowSelected = this;
</xsl:attribute>
		   <TD name="InstId" ><xsl:value-of select="INST_ID" /></TD>
		   <TD ><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO" />/<xsl:value-of select="SLIP_SR_NO" /></TD>
		   <TD ><xsl:value-of select="COUNTER_NO" /></TD>
		   <TD ><xsl:value-of select="BUSINESS_DATE" /></TD>
		   <TD align="right"><xsl:value-of select="INSTRUCTION_NO" /></TD>
		   <TD align="right"><xsl:value-of select="QUANTITY" /></TD>
		   <TD  ><xsl:value-of select="STATUS_DESCRIPTION" /></TD>
       <TD  ><xsl:value-of select="INST_CONSIDERATION" /></TD>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>
</BODY>
</xsl:template>
</xsl:stylesheet>

  