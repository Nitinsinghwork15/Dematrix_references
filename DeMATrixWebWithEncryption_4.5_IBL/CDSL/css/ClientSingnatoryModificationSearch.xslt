<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var client_Ids;

function chkRelease(flag)
{

	if (flag==true)
	{
		document.all("hdnModification").value =1;
	
	}
	else
	{
		document.all("hdnModification").value  ="";
		document.all("chkSelectAll").checked=false;
		
	}
}

function ShowReason(sReason)
{
	alert("Reason for Cancellation" + "\n"+ "---------------------------------------" +"\n"+ sReason);
}
function setReturnValue(ClientId,ModId,Status)
{
	document.all("hdnSelectedClient").value  =ClientId;
	document.all("hdnSelectedModId").value  =ModId;
	
	if(Status == "1008")
	{
		document.getElementById('cmdRelease').disabled=false;
		document.getElementById('cmdCancle').disabled=false;
		document.getElementById('cmdReject').disabled=false;
		document.getElementById('cmdModify1').disabled=false;
    document.getElementById('cmdSetRejectionReason').disabled=false;	
	}
	else if (Status == "1006" || Status == "1013")
	{
		document.getElementById('cmdRelease').disabled=true;
		document.getElementById('cmdCancle').disabled=true;
		document.getElementById('cmdReject').disabled=true;
		document.getElementById('cmdModify1').disabled=false;
    document.getElementById('cmdSetRejectionReason').disabled=true;	
	}	
	else 
	{
	
		document.getElementById('cmdRelease').disabled=true;
		document.getElementById('cmdCancle').disabled=true;
		document.getElementById('cmdReject').disabled=true;
		document.getElementById('cmdModify1').disabled=true;
    document.getElementById('cmdSetRejectionReason').disabled=true;	
	}
	
	if(Status == "1009"){
		document.getElementById('cmdCancle').disabled=false;	       
    document.getElementById('cmdSetRejectionReason').disabled=false;	
    }
}


</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> SR NO</TH>
<TH> MODIFICATION ID</TH>
<TH> CLIENT ID</TH>
<TH> CLIENT NAME </TH>
<TH> BRANCH </TH>
<TH> STATUS </TH>
<TH> ENTRY BY / ON</TH>
<th> AUTH BY / ON</th>
<TH><INPUT id="chkSelectAll" onclick="SelectAll();" type="checkbox" />select</TH>
 
</TR>

</THEAD>
<TBODY onload="hide_Client_autho()">
<xsl:for-each select="NewDataSet/CLIENT_MOD">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="CLIENT_ID" />','<xsl:value-of select="MODIFICATION_REQUEST_ID" />','<xsl:value-of select="BO_STATUS" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";

this.className="XMLgridRow_selected";
lastRowSelected = this; 
</xsl:attribute>

<TD><xsl:value-of select="ID"/> </TD>
<TD><xsl:value-of select="MODIFICATION_REQUEST_ID"/> </TD>
<TD><xsl:value-of select="CLIENT_ID"/> </TD>
<TD><xsl:value-of select="FIRST_HOLDER_NAME"/> </TD>
<TD><xsl:value-of select="BRANCH_CODE"/> </TD>

<TD><xsl:choose>
<xsl:when test="BO_STATUS[. = 1000]">
REGISTERED AT BO
</xsl:when>

<xsl:when test="BO_STATUS[. = 1001]">
CAPTURED AT BO
</xsl:when>

<xsl:when test="BO_STATUS[. = 1002]">
RELEASED AT BO
</xsl:when>

<xsl:when test="BO_STATUS[. = 1003]">
CANCELLED AT BO
<input type="button" value="Reason(s)" class="inputbutton" >
<xsl:attribute name="onclick">ShowReason('<xsl:value-of select="REJECTION_REASONS"/>');</xsl:attribute>
</input>
</xsl:when>

<xsl:when test="BO_STATUS[. = 1004]">
EXPORTED TO CDAS
</xsl:when>

<xsl:when test="BO_STATUS[. = 1005]">
EXPORTED TO HO
</xsl:when>

<xsl:when test="BO_STATUS[. = 1006]">
REJECTED BY CDAS IMPORT
</xsl:when>

<xsl:when test="BO_STATUS[. = 1007]">
CAPTURED AT CDAS
</xsl:when>

<xsl:when test="BO_STATUS[. = 1008]">
MODIFIED
</xsl:when>

<xsl:when test="BO_STATUS[. = 1009]">
MODIFICATION RELEASED
</xsl:when>

<xsl:when test="BO_STATUS[. = 1010]">
MODIFICATION EXPORTED 
</xsl:when>

<xsl:when test="BO_STATUS[. = 1013]">
REJECTED AT BO
<input type="button" value="Reason(s)" class="inputbutton" >
<xsl:attribute name="onclick">ShowReason('<xsl:value-of select="REJECTION_REASONS"/>');</xsl:attribute>
</input>
</xsl:when>


</xsl:choose>  </TD>

<TD><xsl:value-of select="ENTRY_BY"/> <br/> <xsl:value-of select="ENTRY_ON"/></TD>
  <td><xsl:choose>	
	<xsl:when test='string-length(AUTHO_BY)!=0'>
	<xsl:value-of select="AUTHO_BY"/> <br/>  <xsl:value-of select="AUTHO_ON"/>
	</xsl:when>
  <xsl:when test='string-length(REJECTED_BY)!=0'>
	<xsl:value-of select="REJECTED_BY"/> <br/>  <xsl:value-of select="REJECTED_ON"/>
	</xsl:when>
	<xsl:when test='string-length(CANCELLED_BY)!=0'>
	<xsl:value-of select="CANCELLED_BY"/> <br/>  <xsl:value-of select="CANCELLED_ON"/>
	</xsl:when>		
	</xsl:choose></td>
  <td>
    <xsl:if test="(BO_STATUS = 1008 or BO_STATUS = 1006 or BO_STATUS = 1009)" >
      <div id="divauthorised" name="divauthorised" runat="server">
        <INPUT TYPE="checkbox" ID="chkAuthorised" Name="chkAuthorised" >
          <xsl:attribute name="VALUE">
            <xsl:value-of select="MODIFICATION_REQUEST_ID" />
          </xsl:attribute>
          <xsl:attribute name="onclick">
            chkRelease(this.checked);
          </xsl:attribute>
        </INPUT>
      </div>
    </xsl:if>
</td>
</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  