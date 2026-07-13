<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<HEAD>
<script>
var retVal = new Object();  
var lastRowSelected = null; 

function window_cancel() {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
}


function setReturnValue
(ACCT_ID,CLIENT_ID,CM_ID,CM_NAME,CLEARING_HOUSE_CODE,CLEARING_HOUSE_NAME,
EXCHANGE_ID,EM_NAME,FIRST_HOLDER_NAME,SECOND_HOLDER_NAME,THIRD_HOLDER_NAME,ACCT_TYPE_CODE,DP_NAME,FAX_INDEMNITY,ACCT_TYPE_CODE)
{    
	retVal.AcctId=ACCT_ID;
	retVal.ClientId = CLIENT_ID;
	retVal.CmId=CM_ID;
	retVal.CmName=CM_NAME;
	retVal.ChCode=CLEARING_HOUSE_CODE;
	retVal.ChName=CLEARING_HOUSE_NAME;
	retVal.ExId=EXCHANGE_ID;
	retVal.ExName=EM_NAME;
	retVal.FirstHolderName = FIRST_HOLDER_NAME;
	retVal.SecondHolderName = SECOND_HOLDER_NAME;
	retVal.ThirdHolderName = THIRD_HOLDER_NAME;
	retVal.AcctTypeCode=ACCT_TYPE_CODE;
	retVal.DpName = DP_NAME;
	retVal.FaxIndemnity = FAX_INDEMNITY;
	retVal.AcctTypeCode = ACCT_TYPE_CODE ;
}
function window_onunload() {
    if(lastRowSelected != null)
		window.returnValue = retVal;
	else window.returnValue = null;	
    return true;    
}
function Row_ondblclick()
{

	if(oArgrequest.operation == "COPY_DETAILS" )
	{		
		document.all("cmdViewDetails").fireEvent("onclick");
	}
	else
		window_onunload();
}
function setHiddenAcctId(AcctId)
{
document.all("hdnAcctId").value = AcctId;
}

</script>
</HEAD>
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" WIDTH="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">


<TH> ID </TH>
<TH> ACCT ID</TH>
<TH> CLIENT ID </TH>
<TH> FIRST HOLDER NAME </TH>
<TH> BANK ACCT NO </TH>
<TH> TRADING ID </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/BO_CLIENT_MASTER">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
	
setReturnValue(
'<xsl:value-of select="ACCT_ID" />',
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="CM_ID" />',
'<xsl:value-of select="CM_NAME" />',
'<xsl:value-of select="CLEARING_HOUSE_CODE" />',
'<xsl:value-of select="CLEARING_HOUSE_NAME" />',
'<xsl:value-of select="EXCHANGE_ID" />',
'<xsl:value-of select="EM_NAME" />',
'<xsl:value-of select="FIRST_HOLDER_NAME" />',
'<xsl:value-of select="SECOND_HOLDER_NAME" />',
'<xsl:value-of select="THIRD_HOLDER_NAME" />',
'<xsl:value-of select="ACCT_TYPE_CODE" />',
'<xsl:value-of select="DP_NAME" />',
'<xsl:value-of select="FAX_INDEMNITY" />',
'<xsl:value-of select="ACCT_TYPE_CODE" />'
);
setHiddenAcctId('<xsl:value-of select="ACCT_ID" />');
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue(
'<xsl:value-of select="ACCT_ID" />',
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="CM_ID" />',
'<xsl:value-of select="CM_NAME" />',
'<xsl:value-of select="CLEARING_HOUSE_CODE" />',
'<xsl:value-of select="CLEARING_HOUSE_NAME" />',
'<xsl:value-of select="EXCHANGE_ID" />',
'<xsl:value-of select="EM_NAME" />',
'<xsl:value-of select="FIRST_HOLDER_NAME" />',
'<xsl:value-of select="SECOND_HOLDER_NAME" />',
'<xsl:value-of select="THIRD_HOLDER_NAME" />',
'<xsl:value-of select="ACCT_TYPE_CODE" />',
'<xsl:value-of select="DP_NAME" />',
'<xsl:value-of select="FAX_INDEMNITY" />',
'<xsl:value-of select="ACCT_TYPE_CODE" />'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
var oArgrequest = window.dialogArguments;	
	if(oArgrequest != null &amp;&amp;
		(typeof(oArgrequest) != "null")&amp;&amp;
		(typeof(oArgrequest) != "unknown"))
	{
		if(oArgrequest.operation == "COPY_DETAILS_IND" ||
		   oArgrequest.operation == "COPY_DETAILS_CORP" ||
		   oArgrequest.operation == "COPY_DETAILS_CM")
			document.all("cmdViewDetails").fireEvent("onclick");
		else
			window.close();	
	}
	else
		window.close();


</xsl:attribute>

<font size="2">

<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="ACCT_ID"/>  </TD>
<TD><xsl:value-of select="CLIENT_ID" /> </TD>
<TD> <xsl:value-of select="FIRST_HOLDER_NAME" /> </TD>
<TD> <xsl:value-of select="CHARGE_BANK_ACCT_NO" /> </TD>
<TD> <xsl:value-of select="TRADING_ID" /> </TD>
</font>
</TR>
</xsl:for-each>
<TR>
<TD colspan="5" align="center">
<input type="button" value="   OK    " class="inputButton" onclick="window_onunload();window.close()"/>
<input type="button" value=" Cancel  " class="inputButton" onclick="window_cancel();window.close()" />
 </TD>
</TR>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  