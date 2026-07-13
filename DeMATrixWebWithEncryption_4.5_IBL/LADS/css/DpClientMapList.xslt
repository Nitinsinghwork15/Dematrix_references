<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function chkRelease_Onclick(iStatus,Entry_By,bchkFlag,ChekBox)
{
	if(Entry_By==User_ID)
	{	
		ChekBox.checked=false;
		alert('Maker Checker Can Not Be Same'); 
		document.all("cmdAutho").disabled=false;
	}
	else
	{document.all("cmdAutho").disabled=false;
	
	document.all("hdnClient").value =drn;
  }
}


function setReturnValue(LADS_ACCT_ID,DP_ID,CLIENT_ID,FIRST_HOLDER_NAME,SECOND_HOLDER_NAME,THIRD_HOLDER_NAME,ADDRESS1,ADDRESS2,ADDRESS3,ADDRESS4,PHONE,CITY,PIN,EMAIL_ID,VALUATION_FLAG,BO_STATUS,REMARK,ENTRY_BY,ENTRY_ON,LAST_MODIFIED_BY,LAST_MODIFIED_ON,AUTHORIZED_BY,AUTHORIZED_ON,BO_STATUS_DESC,ACCT_NAME)
{ 
		 document.all("txtAcctID").value  = LADS_ACCT_ID.substring(7,14);
	 	 document.all("txtSeq803").value=LADS_ACCT_ID.substring(0,7);
		 
		 document.all("txtDPID").value  = DP_ID;
		 document.all("txtAcctName").value = ACCT_NAME ;
		 document.all("txtClientID").value = CLIENT_ID ;
		 document.all("txtFirstHolderName").value = FIRST_HOLDER_NAME ;
		 document.all("txtSecondHolderName").value = SECOND_HOLDER_NAME ;
		 document.all("txtThirdHolderName").value = THIRD_HOLDER_NAME ;
		 document.all("txtAddress1").value = ADDRESS1 ;
		 document.all("txtAddress2").value = ADDRESS2 ;
		 document.all("txtAddress3").value = ADDRESS3 ;
		 document.all("txtAddress4").value = ADDRESS4 ;
		 document.all("txtCity").value = CITY ;
		 document.all("txtPin").value =  PIN ;
		 document.all("txtPhone").value =  PHONE ;
		 document.all("txtEmailID").value =  EMAIL_ID;
		 if(VALUATION_FLAG=="Y")
		 {
			document.all("chkValuation").checked = true;
		 }
		 else
		 {
			document.all("chkValuation").checked = false;
		 }
		 
		 if(BO_STATUS == 1001)
		 {
			document.all("cmdSave").style.display	= "none";
			document.all("cmdUpdate").style.display	= "inline";
			document.all("cmdDelete").style.display	= "inline";
			document.all("cmdAuthorize").style.display	= "inline";
			//document.all("cmdNew").style.display	= "none";
			document.all("cmdRemove").style.display	= "none";
			document.all("cmdRenew").style.display	= "none";
		 }
		 if(BO_STATUS == 1002)
		 {
			document.all("cmdSave").style.display	= "none";
			document.all("cmdUpdate").style.display	= "none";
			document.all("cmdDelete").style.display	= "none";
			document.all("cmdAuthorize").style.display	= "none";
			//document.all("cmdNew").style.display	= "none";
			document.all("cmdRemove").style.display	= "inline";
			document.all("cmdRenew").style.display	= "none";
		 }
		 if(BO_STATUS == 1003)
		 {
			document.all("cmdSave").style.display	= "none";
			document.all("cmdUpdate").style.display	= "none";
			document.all("cmdDelete").style.display	= "none";
			document.all("cmdAuthorize").style.display	= "none";
			//document.all("cmdNew").style.display	= "none";
			document.all("cmdRemove").style.display	= "none";
			document.all("cmdRenew").style.display	= "inline";
		 }
		 if(ENTRY_BY==document.all("hdnUser").value)
		 {
			document.all("cmdAuthorize").style.display	= "none";
		 }
		 
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> ACCOUNT ID </TH>
<TH> FIRST HOLDER NAME</TH>
<TH> DP ID</TH>
<TH> CLIENT ID</TH>
<TH> STATUS</TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DP_CLIENT_MAP">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="LADS_ACCT_ID"/>','<xsl:value-of select="DP_ID"/>','<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="FIRST_HOLDER_NAME"/>','<xsl:value-of select="SECOND_HOLDER_NAME"/>','<xsl:value-of select="THIRD_HOLDER_NAME"/>','<xsl:value-of select="ADDRESS1"/>','<xsl:value-of select="ADDRESS2"/>','<xsl:value-of select="ADDRESS3"/>','<xsl:value-of select="ADDRESS4"/>','<xsl:value-of select="PHONE"/>','<xsl:value-of select="CITY"/>','<xsl:value-of select="PIN"/>','<xsl:value-of select="EMAIL_ID"/>','<xsl:value-of select="VALUATION_FLAG"/>','<xsl:value-of select="BO_STATUS"/>','<xsl:value-of select="REMARK"/>','<xsl:value-of select="ENTRY_BY"/>','<xsl:value-of select="ENTRY_ON"/>','<xsl:value-of select="LAST_MODIFIED_BY"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>','<xsl:value-of select="AUTHORIZED_BY"/>','<xsl:value-of select="AUTHORIZED_ON"/>','<xsl:value-of select="BO_STATUS_DESC"/>','<xsl:value-of select="ACCT_NAME"/>');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>

<TD><xsl:value-of select="LADS_ACCT_ID"/> </TD>
<TD><xsl:value-of select="FIRST_HOLDER_NAME"/> </TD>
<TD><xsl:value-of select="DP_ID"/> </TD>
<TD><xsl:value-of select="CLIENT_ID"/> </TD>
<TD><xsl:value-of select="BO_STATUS_DESC"/> </TD>
</TR>
</xsl:for-each>


<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  