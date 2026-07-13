<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RecordCount =0;
var RlsCount = 0 ;
var maker=" ";
var SessionUser=" ";
var makerCheckerFlag = false;
var borefNumber="";

function txtRecptDate_onchange(BOREFNO,RecptDate)
{
	var chkcsvValue=document.getElementById("chkReject"+BOREFNO).value;
	chkcsvValue=chkcsvValue.replace(chkcsvValue.substring(chkcsvValue.indexOf('$'),chkcsvValue.indexOf("#")),"$"+RecptDate);
	document.getElementById("chkReject"+BOREFNO).value=chkcsvValue;
}
function txtRejRemarks_onchange(BOREFNO,RejRemarks)
{
	var chkcsvValue=document.getElementById("chkReject"+BOREFNO).value;
	chkcsvValue=chkcsvValue.replace(chkcsvValue.substring(chkcsvValue.indexOf('#')),"#"+RejRemarks);
	document.getElementById("chkReject"+BOREFNO).value=chkcsvValue;
}
function chkReject_Onclick(iStatus,bchkFlag)
{

	if(bchkFlag == true)
	{
		if(borefNumber=='')
			borefNumber=iStatus;
		else 
			borefNumber =borefNumber + ',' + iStatus;
		document.all("txtRecptDate"+iStatus).style.display="inline";
		document.all("txtRejRemarks"+iStatus).style.display="inline";	
		document.all("txtRecptDate"+iStatus).focus();
	}
	else
	{	
		var cnt=borefNumber.toString().search(",");
		if( cnt == -1 )
		{
		   borefNumber=borefNumber.toString().replace(iStatus,"")
		}
		else
		{
		   borefNumber=borefNumber.toString().replace("," + iStatus ,"");
		}
		document.all("txtRecptDate"+iStatus).style.display="none";
		document.all("txtRejRemarks"+iStatus).style.display="none";	
	}

	document.all("hdnBoRefId").value =borefNumber;

}


</script>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>SR</TH>
<TH>BO REF NUMBER</TH>
<TH>KRA ACK ID</TH>
<TH>KRA HOLDER NAME</TH>
<TH>ENTRY BY/ON</TH>
<TH>REJECTION REASON</TH>
<TH>REJ RECPT BY/ON <BR/> REMARKS </TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/KYC_REJECTION">
<!--<script> RecordCount = RecordCount + 1; </script>-->
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID"/></TD>
<TD><xsl:value-of select="BO_REF_NUMBER"/></TD>
<TD><xsl:value-of select="KRA_ACK_ID"/></TD>
<TD><xsl:value-of select="KRA_HOLDER_NAME"/></TD>
<TD><xsl:value-of select="ENTRY_BY"/> &#160; <xsl:value-of select="ENTRY_ON"/> </TD>
<TD><xsl:value-of select="REJECTION_REASON"/></TD>
<TD width="150">
<xsl:if test='string-length(REJECTION_RECEIPT_ON)=0'>
<input type="checkBox" >
<xsl:attribute name="id">chkReject<xsl:value-of select="BO_REF_NUMBER" /></xsl:attribute>
<xsl:attribute name="name">chkReject</xsl:attribute>
<xsl:attribute name="onclick">chkReject_Onclick('<xsl:value-of select="BO_REF_NUMBER" />',this.checked);</xsl:attribute>
<xsl:attribute name="value"><xsl:value-of select="BO_REF_NUMBER" />$<xsl:value-of select="substring(REJECTION_RECEIPT_ON,1,10)"/>#<xsl:value-of select="REJECTION_REMARKS" />|<xsl:value-of select="ENTRY_ON" /></xsl:attribute>
</input>

<input type="text" style="display=none" value="dd/mm/yyyy" size="12" class="InputText" maxLength="10" onkeydown="date_onkeydown();">
<xsl:attribute name="id">txtRecptDate<xsl:value-of select="BO_REF_NUMBER" /></xsl:attribute>
<xsl:attribute name="name">txtRecptDate</xsl:attribute>
<xsl:attribute name="onchange">txtRecptDate_onchange('<xsl:value-of select="BO_REF_NUMBER" />',this.value);</xsl:attribute>
</input>

<input type="input" style="display=none" size="35" maxLength="225">
<xsl:attribute name="id">txtRejRemarks<xsl:value-of select="BO_REF_NUMBER" /></xsl:attribute>
<xsl:attribute name="name">txtRejRemarks</xsl:attribute>
<xsl:attribute name="onchange">txtRejRemarks_onchange('<xsl:value-of select="BO_REF_NUMBER" />',this.value);</xsl:attribute>
</input>

</xsl:if>
<xsl:if test='string-length(REJECTION_RECEIPT_ON)!=0'>
<xsl:value-of select="REJECTION_RECEIPT_BY"/>&#160;<xsl:value-of select="REJECTION_RECEIPT_ON"/>
<BR/><xsl:value-of select="REJECTION_REMARKS"/>
</xsl:if>
</TD>

</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
  