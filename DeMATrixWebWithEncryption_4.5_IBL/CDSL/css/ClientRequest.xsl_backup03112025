<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
 <HEAD>
 <script>
 var retVal = new Object();
var lastRowSelected = null; 
var RlsCount = 0 ;
var RecordCount =0;

	function setReturnValue(ClientId,CLOSURE_INITIATED_BY,CLOSURE_REASON_CODE,REAMAINING_BALANCE,USER_REMARK,INST_ID,
BO_STATUS,ENTRY_BY,ENTRY_ON,AUTHORISED_BY,AUTHORISED_ON,LAST_MODIFIED_BY,
<!--LAST_MODIFIED_ON,BUSINESS_DATE,FIRST_HLDR_FIRSTNAME,SECOND_HLDR_FIRSTNAME,THIRD_HLDR_FIRSTNAME,ENTRY_ON1,BENEFICIARY_STATUS,NewClientId,REJECTION_REASON,DATE_OF_RECEIPT)-->
   LAST_MODIFIED_ON,BUSINESS_DATE,FIRST_HLDR_FIRSTNAME,SECOND_HLDR_FIRSTNAME,THIRD_HLDR_FIRSTNAME,ENTRY_ON1,BENEFICIARY_STATUS,NewClientId,REJECTION_REASON,DATE_OF_RECEIPT,BO_ACCOUNT_OPENING_SOURCE,REASON_FOR_DELAY)
   {

   document.all("txtClientDpId").value = ClientId.substring(0,8);
   document.all("txtClientId").value = ClientId.substring(8,16);
   document.all("lstInitiatedBy").value = CLOSURE_INITIATED_BY;
   document.all("lstClosureReasonCode").value = CLOSURE_REASON_CODE;
   document.all("lstRemainingBalance").value = REAMAINING_BALANCE;
   document.all("txtRemarks").value = USER_REMARK;
   document.all("txtInstId").value = INST_ID;
   document.all("hdnsave_status").value = 'U';
   document.all("hdnInstId").value = INST_ID;
   document.all("txtFirstHolder").value = FIRST_HLDR_FIRSTNAME;
   document.all("txtSecondHolder").value = SECOND_HLDR_FIRSTNAME;
   document.all("txtThirdHolder").value = THIRD_HLDR_FIRSTNAME;
   document.all("txtBenificiaryStatus").value = BENEFICIARY_STATUS;
   document.all("txtNewClientDpId").value = NewClientId.substring(0,8);
   document.all("txtNewClientId").value = NewClientId.substring(8,16);
   document.all("txtRejectionReason").value = REJECTION_REASON;
   <!--Mayur D.|08July 2025|CDSL Nominee changes-->
   document.getElementById("lstAcctClosureReasonCode").value = BO_ACCOUNT_OPENING_SOURCE;
   <!--SiddheshG| 11Sept2025|CDSL Circular 552-543-->
   document.getElementById("txtDelayReason").value = REASON_FOR_DELAY;
   if(DATE_OF_RECEIPT != "")
   {
   document.all("txtReceiptDate").value = DATE_OF_RECEIPT;
   }
   else{
   document.all("txtReceiptDate").value ="dd/mm/yyyy";
   }

   document.all("tdInstId").style.display ="inline";
   document.all("trRejectionReason").style.display ="none";

   document.all("cmdUpdate").style.display ="none";
   document.all("cmdNew").style.display ="none";
   document.all("cmdSave").style.display ="none";
   document.all("cmdRelease").style.display ="none";
   document.all("cmdCancel").style.display ="none";
   document.all("cmdReject").style.display ="none";
   document.all("cmdSetReason").style.display ="none";

   if(BO_STATUS == 1001)
   {
   document.all("txtInstStatus").value ="Captured At Bo";
   document.all("cmdRelease").style.display ="inline";
   document.all("cmdCancel").style.display ="inline";
   document.all("cmdReject").style.display ="inline";
   document.all("cmdNew").style.display ="inline";
   document.all("cmdUpdate").style.display ="inline";
   document.all("cmdSetReason").style.display ="inline";
   return ;
   }
   if(BO_STATUS == 1002)
   {
   document.all("txtInstStatus").value ="Release At Bo";
   document.all("cmdRelease").style.display ="none";
   document.all("cmdCancel").style.display ="inline";
   document.all("cmdReject").style.display ="inline";
   document.all("cmdSetReason").style.display ="inline";
   return;
   }
   if(BO_STATUS == 1003 )
   {
   document.all("txtInstStatus").value ="Canceled At Bo";
   document.all("trRejectionReason").style.display ="inline";
   document.all("cmdRelease").style.display ="none";
   document.all("cmdCancel").style.display ="none";
   document.all("cmdReject").style.display ="none";
   document.all("cmdSetReason").style.display ="none";
   return;
   }
   if(BO_STATUS == 1004 )
   {
   document.all("txtInstStatus").value ="Exported At Cdas";
   return;
   }
   if(BO_STATUS == 1006 )
   {
   document.all("txtInstStatus").value ="Rejected By Cdas Import";
   return;
   }
   if(BO_STATUS == 1007 )
   {
   document.all("txtInstStatus").value ="Captured At Cdas";
   return;
   }
   if(BO_STATUS == 1013)
   {
   document.all("txtInstStatus").value ="Rejected At Bo";
   document.all("trRejectionReason").style.display ="inline";
   document.all("cmdRelease").style.display ="none";
   document.all("cmdCancel").style.display ="none";
   document.all("cmdReject").style.display ="none";
   document.all("cmdSetReason").style.display ="none";
   return;
   }

   }

 </script>
 </HEAD>
<BODY>
<font size="1">
<TABLE BORDER="1" WIDTH="100%"> 
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> CLIENT ID</TH>
<TH> CLIENT NAME</TH>
<TH>CLOSURE DATE</TH>
<TH>STATUS</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Clientreq">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">
</xsl:attribute>
<xsl:attribute name="onmouseout">
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue("<xsl:value-of select="CLIENT_ID"/>",
"<xsl:value-of select="CLOSURE_INITIATED_BY"/>",
"<xsl:value-of select="CLOSURE_REASON_CODE"/>",
"<xsl:value-of select="REAMAINING_BALANCE"/>",
"<xsl:value-of select="USER_REMARK"/>",
"<xsl:value-of select="INST_ID"/>",
"<xsl:value-of select="BO_STATUS"/>",
"<xsl:value-of select="ENTRY_BY"/>",
"<xsl:value-of select="ENTRY_ON"/>",                                               
"<xsl:value-of select="AUTHORISED_BY"/>", 
"<xsl:value-of select="AUTHORISED_ON"/>",                                          
"<xsl:value-of select="LAST_MODIFIED_BY"/>", 
"<xsl:value-of select="LAST_MODIFIED_ON"/>",                                       
"<xsl:value-of select="BUSINESS_DATE"/>",                                          
"<xsl:value-of select="FIRST_HLDR_FIRSTNAME"/>",
"<xsl:value-of select="SECOND_HLDR_FIRSTNAME"/>",
"<xsl:value-of select="THIRD_HLDR_FIRSTNAME"/>",
"<xsl:value-of select="ENTRY_ON1"/>",
"<xsl:value-of select="BENEFICIARY_STATUS"/>",
"<xsl:value-of select="NEW_CLIENT_ID"/>",
"<xsl:value-of select="REJECTION_REASON"/>",
"<xsl:value-of select="DATE_OF_RECEIPT"/>",
<!--Mayur D.|08July 2025|CDSL Nominee changes-->
"<xsl:value-of select="BO_ACCOUNT_OPENING_SOURCE"/>",
<!--SiddheshG| 11Sept2025|CDSL Circular 552-543-->
"<xsl:value-of select="REASON_FOR_DELAY"/>" );
<!--SiddheshG| 11Sept2025|CDSL Circular 552-543-->

  
  if(lastRowSelected != null)
  lastRowSelected.className="XMLgridRow" ;
  this.className="XMLgridRow_selected";
  lastRowSelected = this;

</xsl:attribute>
<font size="2">
<TD> <xsl:value-of select="CLIENT_ID" /> </TD>
<TD> <xsl:value-of select="FIRST_HLDR_FIRSTNAME" /> </TD>
<TD> <xsl:value-of select="ENTRY_ON1" /> </TD>
<TD> 
<xsl:choose>
<xsl:when test="BO_STATUS[. = 1001]">
CAPTURED AT BO
</xsl:when>

<xsl:when test="BO_STATUS[. = 1002]">
RELEASED AT BO
</xsl:when>

<xsl:when test="BO_STATUS[. = 1003]">
CANCELLED AT BO
</xsl:when>

<xsl:when test="BO_STATUS[. = 1004]">
EXPORTED TO CDAS
</xsl:when>

<xsl:when test="BO_STATUS[. = 1006]">
REJECTED BY CDAS IMPORT
</xsl:when>

<xsl:when test="BO_STATUS[. = 1007]">
CAPTURED AT CDAS
</xsl:when>

<xsl:when test="BO_STATUS[. = 1013]">
REJECTED AT BO
</xsl:when>

</xsl:choose>
</TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  