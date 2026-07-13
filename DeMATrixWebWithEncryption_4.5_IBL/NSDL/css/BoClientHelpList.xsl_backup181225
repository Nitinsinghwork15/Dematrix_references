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


  function setReturnValue(AcctId,ClientId,ShortName,FirstHolderName,
  BeneficiaryCategoryCode,BpId,CcId,CcName,FaxIndemnity,SecondHolderName,
  ThirdHolderName,FourthHolderName,FifthHolderName,SixthHolderName,SeventhHolderName,EighthHolderName,NinthHolderName,TenthHolderName,BranchCode,FIRST_HOLDER_ADDRESS_1,
  FIRST_HOLDER_ADDRESS_2,FIRST_HOLDER_ADDRESS_3,
  FIRST_HOLDER_ADDRESS_4,FIRST_HOLDER_PIN,FIRST_HOLDER_PHONE,FIRST_HOLDER_FAX)
  {
  retVal.AcctId = AcctId;
  retVal.ClientId = ClientId;
  retVal.ShortName = ShortName;
  retVal.FirstHolderName = FirstHolderName;
  retVal.BeneficiaryCategoryCode=BeneficiaryCategoryCode;
  retVal.Bpid = BpId;
  retVal.CcId = CcId ;
  retVal.CcName = CcName;
  retVal.FaxIndemnity=FaxIndemnity;
  retVal.SecondHolderName = SecondHolderName;
  retVal.ThirdHolderName = ThirdHolderName;
  retVal.FourthHolderName = FourthHolderName;
  retVal.FifthHolderName = FifthHolderName;
  retVal.SixthHolderName = SixthHolderName; 
  retVal.SeventhHolderName = SeventhHolderName;
  retVal.EighthHolderName = EighthHolderName;
  retVal.NinthHolderName = NinthHolderName;
  retVal.TenthHolderName = TenthHolderName;
  retVal.BranchCode = BranchCode;
  retVal.FIRST_HOLDER_ADDRESS_1 =FIRST_HOLDER_ADDRESS_1;
  retVal.FIRST_HOLDER_ADDRESS_2 =FIRST_HOLDER_ADDRESS_2;
  retVal.FIRST_HOLDER_ADDRESS_3 =FIRST_HOLDER_ADDRESS_3;
  retVal.FIRST_HOLDER_ADDRESS_4 =FIRST_HOLDER_ADDRESS_4;
  retVal.FIRST_HOLDER_PIN =FIRST_HOLDER_PIN;
  retVal.FIRST_HOLDER_PHONE =FIRST_HOLDER_PHONE;
  retVal.FIRST_HOLDER_FAX =FIRST_HOLDER_FAX;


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


<TH> ID</TH>
<TH> ACCT ID</TH>
<TH> CLIENT ID </TH>
<TH> SHORT NAME </TH>
<TH> FIRST HOLDER NAME </TH>
<TH> STATUS </TH>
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
setReturnValue("<xsl:value-of select="ACCT_ID" />",
"<xsl:value-of select="CLIENT_ID" />",
"<xsl:value-of select="SHORT_NAME" />",
"<xsl:value-of select="FIRST_HOLDER_NAME" />",
"<xsl:value-of select="BENEFICIARY_CATEGORY_CODE" />",
"<xsl:value-of select="BPID" />",
"<xsl:value-of select="CC_ID" />",
"<xsl:value-of select="CC_NAME" />",
"<xsl:value-of select="FAX_INDEMNITY" />",
"<xsl:value-of select="SECOND_HOLDER_NAME" />",
"<xsl:value-of select="THIRD_HOLDER_NAME" />",
"<xsl:value-of select="FOURTH_HOLDER_NAME" />",
"<xsl:value-of select="FIFTH_HOLDER_NAME" />",
"<xsl:value-of select="SIXTH_HOLDER_NAME" />",
"<xsl:value-of select="SEVENTH_HOLDER_NAME" />",
"<xsl:value-of select="EIGHTH_HOLDER_NAME" />",
"<xsl:value-of select="NINTH_HOLDER_NAME" />",
"<xsl:value-of select="TENTH_HOLDER_NAME" />",
"<xsl:value-of select="BRANCH_CODE" />",
"<xsl:value-of select="FIRST_HOLDER_ADDRESS_1" />",
"<xsl:value-of select="FIRST_HOLDER_ADDRESS_2" />",
"<xsl:value-of select="FIRST_HOLDER_ADDRESS_3" />",
"<xsl:value-of select="FIRST_HOLDER_ADDRESS_4" />",
"<xsl:value-of select="FIRST_HOLDER_PIN" />",
"<xsl:value-of select="FIRST_HOLDER_PHONE" />",
"<xsl:value-of select="FIRST_HOLDER_FAX" />"
);
setHiddenAcctId("<xsl:value-of select="ACCT_ID" />");
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue("<xsl:value-of select="ACCT_ID" />","<xsl:value-of select="CLIENT_ID" />","<xsl:value-of select="SHORT_NAME" />","<xsl:value-of select="FIRST_HOLDER_NAME" />","<xsl:value-of select="BENEFICIARY_CATEGORY_CODE" />","<xsl:value-of select="BPID" />","<xsl:value-of select="CC_ID" />","<xsl:value-of select="CC_NAME" />",
"<xsl:value-of select="FAX_INDEMNITY" />",
"<xsl:value-of select="SECOND_HOLDER_NAME" />",
"<xsl:value-of select="THIRD_HOLDER_NAME" />",
"<xsl:value-of select="FOURTH_HOLDER_NAME" />",
"<xsl:value-of select="FIFTH_HOLDER_NAME" />",
"<xsl:value-of select="SIXTH_HOLDER_NAME" />",
"<xsl:value-of select="SEVENTH_HOLDER_NAME" />",
"<xsl:value-of select="EIGHTH_HOLDER_NAME" />",
"<xsl:value-of select="NINTH_HOLDER_NAME" />",
"<xsl:value-of select="TENTH_HOLDER_NAME" />",
"<xsl:value-of select="BRANCH_CODE" />",
"<xsl:value-of select="FIRST_HOLDER_ADDRESS_1" />",
"<xsl:value-of select="FIRST_HOLDER_ADDRESS_2" />",
"<xsl:value-of select="FIRST_HOLDER_ADDRESS_3" />",
"<xsl:value-of select="FIRST_HOLDER_ADDRESS_4" />",
"<xsl:value-of select="FIRST_HOLDER_PIN" />",
"<xsl:value-of select="FIRST_HOLDER_PHONE" />",
"<xsl:value-of select="FIRST_HOLDER_FAX" />"


);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
var oArgrequest = window.dialogArguments;	
	if(oArgrequest != null &amp;&amp;
		(typeof(oArgrequest) != "null")&amp;&amp;
		(typeof(oArgrequest) != "unknown"))
	{
		if(oArgrequest.operation == "COPY_DETAILS" )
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
<TD> <xsl:value-of select="SHORT_NAME" /> </TD>
<TD> <xsl:value-of select="FIRST_HOLDER_NAME" /> </TD>
<TD> <xsl:value-of select="BENEFICIARY_STATUS_DESCRIPTION" /> </TD>
<TD> <xsl:value-of select="CHARGE_BANK_ACCT_NO" /> </TD>
<TD> <xsl:value-of select="TRADING_ID" /> </TD>

</font>
</TR>
</xsl:for-each>
<TR>
<TD colspan="5" align="center">
<input type="button" value="   OK    " class="inputButton" id="cmdOk" onclick="window_onunload();window.close()"/>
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

  