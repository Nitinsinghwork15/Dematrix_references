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
  var csvRecords="";
  var retVal = new Object();
  var lastRowSelected = null;
  var CurrUserId="";
  function setReturnValue()
  {
  }

  function chkrls(flag,ChkBox,ENTRY_BY)
  {
  /*CurrUserId = document.all("hdnCurrentUserId").value;
  if(ENTRY_BY==CurrUserId)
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
  //}
  }
  function setReturnValue(QUERY_ID,CLIENT_ID,REQUESTED_ON,MAIL_SENT,STMT_TYPE,ERROR_STATUS,RPT_GEN,ENTRY_BY)
  {
  <!--//document.all("hdnStatus").value=STATUS
  document.all("txtClientId").value=CLIENT_ID;
  document.all("txtClientName").value=FIRST_HOLDER_NAME;
  document.all("txtFDate").value=START_DATE;
  document.all("hdnRecordID").value=RECORD_ID;
  document.all("lstService").value=SERVICE_TYPE;
  // csvRecords=csvRecords + RECORD_ID +',';
  //alert(csvRecords);

  document.all("cmdSave").disabled=true;
  if(END_DATE=="")
  document.all("txtTodate").value="dd/mm/yyyy";
  else
  document.all("txtTodate").value=END_DATE;

  document.all("txtRegNo").value=REGISTRATION_NO;
  document.all("txtRemarks").value=REMARKS;
  //document.all("txtUserId").value=ENTRY_BY;-->

  }

  function window_onunload() {
  if(lastRowSelected != null)
  window.returnValue = retVal;
  else window.returnValue = null;
  return true;
  }

</script>
</HEAD>

<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" WIDTH="100%"> 
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> CLIENT ID </TH>
<TH> QUERY ID </TH>
<TH> REQUESTED ON </TH>
<TH> MAIL SENT </TH>
<TH> STATEMENT TYPE </TH>
<TH> ERROR STATUS </TH>
<TH> RPT GENRATION</TH>
  <TH> ENTRY BY</TH>
</THEAD>
<TBODY>
             
<xsl:for-each select="NewDataSet/Table">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue
(
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="QUERY_ID" />',
  '<xsl:value-of select="substring(REQUESTED_ON,1,10)" />',
  '<xsl:value-of select="MAIL_SENT" />',
'<xsl:value-of select="STMT_TYPE" />',
'<xsl:value-of select="ERROR_STATUS" />',
'<xsl:value-of select="RPT_GEN" />',
  '<xsl:value-of select="ENTRY_BY" />'
);

if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";

this.className="XMLgridRow_selected";
lastRowSelected = this; 
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="CLIENT_ID" /> </TD>
<TD> <xsl:value-of select="QUERY_ID" /> </TD>
<TD> <xsl:value-of select="substring(REQUESTED_ON,1,10)" /> </TD>
<TD width="10%">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:choose>
<xsl:when test="MAIL_SENT[. = 'Y']">
	Yes
</xsl:when>
<xsl:when test="MAIL_SENT[. = 'N']">
	No
</xsl:when>
<xsl:otherwise>
	<xsl:value-of select="MAIL_SENT"/>
</xsl:otherwise>
</xsl:choose>
</TD>
<TD><xsl:value-of select="STMT_TYPE" /></TD>
<TD width="10%">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:choose>
<xsl:when test="ERROR_STATUS[. = 'Y']">
	Yes
</xsl:when>
<xsl:when test="ERROR_STATUS[. = 'N']">
	No
</xsl:when>
<xsl:otherwise>
	<xsl:value-of select="ERROR_STATUS"/>
</xsl:otherwise>
</xsl:choose>
</TD>
<TD width="10%">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:choose>
<xsl:when test="RPT_GEN[. = 'Y']">
	Yes
</xsl:when>
<xsl:when test="RPT_GEN[. = 'N']">
	No
</xsl:when>
<xsl:otherwise>
	<xsl:value-of select="RPT_GEN"/>
</xsl:otherwise>
</xsl:choose>  
</TD>
<TD><xsl:value-of select="ENTRY_BY" /></TD>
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

  