<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<script>

var RlsCount = 0 ;
var RecordCount =0;

var retVal = new Object();
var lastRowSelected = null; 

function setReturnValue()
{
}

function chkrls(flag)
{
	if(flag==true)
	{
	RlsCount = RlsCount + 1;
	}
	else
	{
	RlsCount = RlsCount - 1;
	}
	if(RlsCount == 0)
	{
	document.all("cmdRelease").disabled="disabled";
	document.all("cmdDelete").disabled="disabled";
	}
	else
	{
	document.all("cmdRelease").disabled=false;
	document.all("cmdDelete").disabled=false;
	}

}

function setUpdatedValues(ClientId,TimeStamp)
{ 

 var mSchemeCtrl = "SCM"+ClientId;
 var mFromDateCtrl = "FDT"+ClientId;
 var BillSchemeCode = document.all(mSchemeCtrl).value;
 var FromDate = document.all(mFromDateCtrl).value;
 if(!isDate(FromDate,'dd/mm/yyyy'))
 {
 alert("Invalid Date Format");
 document.all(mFromDateCtrl).focus();
 return;
 }
 
 if(BillSchemeCode == '')
 {
 alert('Invalid Bill Scheme Code');
 document.all(mSchemeCtrl).focus();
 return;
 }
var ele= document.getElementById('chk'+ClientId);
ele.checked=true;
ele.value=ClientId+"#"+BillSchemeCode+"~"+FromDate+"`"+TimeStamp;
document.all("cmdUpdate").disabled=false;
}


</script>
<font size="1">
<TABLE BORDER="1" width="100%" id="tblRlsClientScheme">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH width="9%"> ID</TH>
<TH width="10%"> CLIENT ID</TH>
<TH width="10%"> SCHEME CODE</TH>
<TH width="10%"> FROM DATE</TH>
<TH width="10%"> TO DATE</TH>
<!--<TH width="10%">STATEMENT FREQUENCY</TH>-->
<TH width="10%">ENTRY BY</TH>
<!--<TH> ENTRY_ON</TH>-->
<!--<TH width="30%"> </TH>-->
<TH width="10%"> 
STATUS
</TH>

 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Client_Schemes">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue();
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<font size="2">

<TD width="9%"> <xsl:value-of select="ID"/>  </TD>
<TD width="10%"> <xsl:value-of select="CLIENT_ID"/>  </TD>
<TD width="9%">
<xsl:choose>
<xsl:when test="STATUS[. = 1001]">
<input type="text" class="inputtext" style="height:20px;width=70px;BACKGROUND-COLOR:#aabbcc"  maxLength="2">
	 <xsl:attribute name="id">SCM<xsl:value-of select="CLIENT_ID"/>  
	 </xsl:attribute>
	 <xsl:attribute name="name">SCM<xsl:value-of select="CLIENT_ID"/>  
	 </xsl:attribute>
	 <xsl:attribute name="value"><xsl:value-of select="BILL_SCHEME_CODE"/>  
	 </xsl:attribute>
	 <xsl:attribute name="onchange">setUpdatedValues('<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="MODIFIED_ON"/>');</xsl:attribute>
</input>
<INPUT TYPE="checkbox" name="chkModify"  style="display:none" >
	   <xsl:attribute name="id">chk<xsl:value-of select="CLIENT_ID"/>
	  </xsl:attribute>
</INPUT>
</xsl:when>
<xsl:otherwise>
<xsl:value-of select="BILL_SCHEME_CODE"/>  
</xsl:otherwise>
</xsl:choose>
</TD>
<TD width="11%">
<xsl:choose>
<xsl:when test="STATUS[. = 1001]">
<input type="text" class="inputtext" style="height:20px;width:70px;BACKGROUND-COLOR:#aabbcc"  maxLength="10">
	 <xsl:attribute name="id">FDT<xsl:value-of select="CLIENT_ID"/>  
	 </xsl:attribute>
	 <xsl:attribute name="name">FDT<xsl:value-of select="CLIENT_ID"/>
	 </xsl:attribute>
	 <xsl:attribute name="value"><xsl:value-of select="FROM_DATE"/>  
	 </xsl:attribute>
	 <xsl:attribute name="onchange">setUpdatedValues('<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="MODIFIED_ON"/>');</xsl:attribute>
</input>
</xsl:when>
<xsl:otherwise>
<xsl:value-of select="FROM_DATE"/>  
</xsl:otherwise>
</xsl:choose>

</TD>
<TD width="10%"> <xsl:value-of select="TO_DATE"/>  </TD>
<TD width="10%"><xsl:value-of select="ENTRY_BY"/>  </TD>
<!--<TD width="33%">
	 <xsl:attribute name="id">ERR<xsl:value-of select="CLIENT_ID"/>  
	 </xsl:attribute>
 </TD>-->
<TD width="10%"><xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:choose>
 <xsl:when test="STATUS[. = 1001]">
	Captured
</xsl:when>
 <xsl:when test="STATUS[. = 1002]">
	Released
</xsl:when>
<xsl:otherwise>
	<xsl:value-of select="STATUS"/>
</xsl:otherwise>
</xsl:choose>
</TD>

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

  