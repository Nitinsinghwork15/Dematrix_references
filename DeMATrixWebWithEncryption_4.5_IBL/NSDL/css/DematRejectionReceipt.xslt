<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RecordCount =0;
var RlsCount = 0 ;
var maker=" ";
var SessionUser=" ";
var makerCheckerFlag = false;
var drn="";
var lastRowSelected = null; 

function txtRecptDate_onchange(Drn,RecptDate)
{
	var chkcsvValue=document.getElementById("chkReject"+Drn).value;
	chkcsvValue=chkcsvValue.replace(chkcsvValue.substring(chkcsvValue.indexOf('$'),chkcsvValue.indexOf("#")),"$"+RecptDate);
	document.getElementById("chkReject"+Drn).value=chkcsvValue;
}
function txtRejRemarks_onchange(Drn,RejRemarks)
{
	var chkcsvValue=document.getElementById("chkReject"+Drn).value;
	chkcsvValue=chkcsvValue.replace(chkcsvValue.substring(chkcsvValue.indexOf('#')),"#"+RejRemarks);
	document.getElementById("chkReject"+Drn).value=chkcsvValue;
}
function chkReject_Onclick(iStatus,bchkFlag)
{

	if(bchkFlag == true)
	{
		if(drn=='')
			drn=iStatus;
		else 
			drn =drn + ',' + iStatus;
		document.all("txtRecptDate"+iStatus).style.display="inline";
		document.all("txtRejRemarks"+iStatus).style.display="inline";	
		document.all("txtRecptDate"+iStatus).focus();
	}
	else
	{	
		var cnt=drn.toString().search(",");
		if( cnt == -1 )
		{
		   drn=drn.toString().replace(iStatus,"")
		}
		else
		{
		   drn=drn.toString().replace("," + iStatus ,"");
		}
		document.all("txtRecptDate"+iStatus).style.display="none";
		document.all("txtRejRemarks"+iStatus).style.display="none";	
	}

	document.all("hdnDRN").value =drn;

}


</script>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>CLIENT ID <BR/>ISIN</TH>
<TH>CLIENT NAME <BR/>ISIN Short Name</TH>
<TH>QUANTITY<BR/>CERT.QTY</TH>
<TH>SLIP NO<BR/>INST.REF NO<BR/>DRN NO</TH>
<TH>INWARD ON<BR/>ENTRY DATE<BR/>DRN DATE</TH>
<TH>REJ RECPT DATE<BR/>REJ RECPT BY<BR/>REJ REMARKS</TH>
<TD>REASONS</TD>
<!--<TH>REMARKS</TH>
<TH>MARKED BY</TH>
<TH>MARKED ON</TH>
<TH>STATUS</TH>-->
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DEMATREC">
<!--<script> RecordCount = RecordCount + 1; </script>-->
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
	this.className="XMLgridRow_selected";
lastRowSelected = this; 
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="CLIENT_ID"/><BR/><xsl:value-of select="ISIN"/> </TD>
<TD><xsl:value-of select="FIRST_HOLDER_NAME"/><BR/><xsl:value-of select="COMPANY_NAME"/></TD>
<TD><xsl:value-of select="REQUEST_QTY"/><BR/><xsl:value-of select="NO_OF_CERTIFICATES"/>  </TD>
<TD><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO"/><BR/><xsl:value-of select="INST_ID"/><BR/><xsl:value-of select="DRN"/>   </TD>
<TD><xsl:value-of select="substring(RECEIVED_ON,1,10)"/><BR/><xsl:value-of select="substring(RCVD_AT_HO_ON,1,10)"/> <BR/><xsl:value-of select="substring(DRH_ENTRY_ON,1,10)"/>   </TD>
<!--<TD><xsl:value-of select="substring(REJ_RECEIVED_DATE,1,10)"/> <BR/><xsl:value-of select="qa"/>  </TD>-->

<TD width="55">

<xsl:if test="(REJ_RECEIVED_DATE ='N')">
<input type="checkBox" >
<xsl:attribute name="id">chkReject<xsl:value-of select="DRN" /></xsl:attribute>
<xsl:attribute name="name">chkReject</xsl:attribute>
<!--<xsl:attribute name="value"><xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>-->
<xsl:attribute name="onclick">chkReject_Onclick('<xsl:value-of select="DRN" />',this.checked);</xsl:attribute>
<xsl:attribute name="value"><xsl:value-of select="DRN" />$<xsl:value-of select="substring(REJ_RECEIVED_DATE,1,10)"/>#<xsl:value-of select="REJECTION_REMARKS" /></xsl:attribute>
</input>

<input type="text" style="display=none" value="dd/mm/yyyy" class="InputText" maxLength="10" onkeydown="date_onkeydown();">
<xsl:attribute name="id">txtRecptDate<xsl:value-of select="DRN" /></xsl:attribute>
<xsl:attribute name="name">txtRecptDate</xsl:attribute>
<xsl:attribute name="onchange">txtRecptDate_onchange('<xsl:value-of select="DRN" />',this.value);</xsl:attribute>
</input>

<input type="input" style="display=none" maxLength="40">
<xsl:attribute name="id">txtRejRemarks<xsl:value-of select="DRN" /></xsl:attribute>
<xsl:attribute name="name">txtRejRemarks</xsl:attribute>
<xsl:attribute name="onchange">txtRejRemarks_onchange('<xsl:value-of select="DRN" />',this.value);</xsl:attribute>
</input>


</xsl:if>
<xsl:if test="(REJ_RECEIVED_DATE !='N')">
<xsl:value-of select="substring(REJ_RECEIVED_DATE,1,10)"/> <BR/><xsl:value-of select="REJ_RECEIVED_BY"/><BR/><xsl:value-of select="REJ_REMARKS"/>
</xsl:if>
</TD>
<TD width="20px">
<!--<div style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 40px" >-->
<input type="button" value="View" class="inputbutton">
<xsl:attribute name="onclick">
	alert('DRN : <xsl:value-of select="DRN"/> \nRejection Reasons:\n<xsl:value-of select="REJ_DESC1"/> \n<xsl:value-of select="REJ_DESC2"/> \n<xsl:value-of select="REJ_DESC3"/> \n<xsl:value-of select="REJ_DESC4"/> ');
</xsl:attribute>
</input>
<!--</div>-->
</TD>
<!--
<TD><xsl:choose>
<xsl:when test="STATUS[. != 1013]">
  <INPUT TYPE="checkbox" ID="chkRelease" Name="chkRelease" >
  <xsl:attribute name="VALUE"><xsl:value-of select="INST_CODE"/>;<xsl:value-of select="SLIP_SERIES"/>;<xsl:value-of select="FROM_SLIP_NO"/>;<xsl:value-of select="TO_SLIP_NO"/>;
  <xsl:value-of select="CLIENT_ID"/>;</xsl:attribute>
 <xsl:attribute name="onclick">
  ValidateMakerChecker('<xsl:value-of select="MARKED_BY"/>');chkrls(this.checked);
  </xsl:attribute> 
  </INPUT>
</xsl:when>
<xsl:otherwise>
	Released
</xsl:otherwise>
</xsl:choose>	
  </TD>-->
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
<!--
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>-->
</font>
</xsl:template>
</xsl:stylesheet>

  
  