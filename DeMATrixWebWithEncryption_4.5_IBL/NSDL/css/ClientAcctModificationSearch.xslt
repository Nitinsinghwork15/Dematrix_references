<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
  var retVal = new Object();
  var lastRowSelected = null;
  var Reccount = 0;
  function chkRelease(flag)
  {

  if (flag==true)
  {
  document.all("hdnSelectedModId").value =1;

  }
  else
  {
  document.all("hdnSelectedModId").value  ="";
  document.all("chkselectall").checked=false;

  }
  }

  function ShowReason(sReason)
  {
  alert("Reason :" + "\n"+ "---------------------------------------" +"\n"+ sReason);
  }
  function setReturnValue(ClientId,ModId,Status)
  {
  document.all("hdnSelectedClient").value = ClientId;
  document.all("hdnSelectedModId").value  = ModId;
  Reccount=Reccount+1;  <!--addded by navnath-->
  if(Status == "1008")
  {
  document.getElementById('cmdRelease').disabled=false;
  document.getElementById('cmdCancle').disabled=false;
  document.getElementById('cmdReject').disabled=false;
  document.getElementById('cmdModify1').disabled=false;
  }
  else
  {

  document.getElementById('cmdRelease').disabled=true;
  document.getElementById('cmdCancle').disabled=true;
  document.getElementById('cmdReject').disabled=true;
  document.getElementById('cmdModify1').disabled=true;
  }
  if(Status == "1006")
  document.getElementById('cmdModify1').disabled=false;
  if(Status == "1009")
  document.getElementById('cmdCancle').disabled=false;
  }


</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH>
  <INPUT id="chkselectall" name="chkselectall" onclick="SelectAll();" type="checkbox" />
</TH>
<TH> SR NO</TH>
<TH> MODIFICATION ID</TH>
<TH> CLIENT ID</TH>
<TH> CLIENT NAME </TH>
<TH> BRANCH </TH>
<TH> STATUS </TH>
<TH> ENTRY BY / ON</TH>
<TH> AUTH BY / ON </TH>
<TH> DPM REFERENCE NO </TH>
</TR>

</THEAD>
<TBODY>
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

<TD>
  <xsl:choose>
<xsl:when test="MODIFICATION_ACTION = 'R'" >
	<xsl:if test="(not(ENTRY_BY = CURRENT_USER) and not(AUTHORISED_BY = CURRENT_USER))  and (BO_STATUS = 1001 or BO_STATUS = 1006 or BO_STATUS = 1008 or BO_STATUS = 1011)" >
	<input type="checkBox" >
		<xsl:attribute name="id">chkStatus<xsl:value-of select="MODIFICATION_REQUEST_ID" /></xsl:attribute>
		<xsl:attribute name="name">chkStatus</xsl:attribute>
		<xsl:attribute name="value">
      <xsl:value-of select="CLIENT_ID" />$<xsl:value-of select="MODIFICATION_REQUEST_ID" />$<xsl:value-of select="MODIFIED_DATA_GROUPS" />
    </xsl:attribute>
    <xsl:attribute name="onclick">chkRelease(this.checked);</xsl:attribute>
	</input>
	</xsl:if>
</xsl:when>
    <xsl:otherwise>
    <xsl:if test="MODIFICATION_ACTION = 'N'">
      <xsl:if test='string-length(AUTHO_BY)=0' >
      <input type="checkBox" >
		<xsl:attribute name="id">chkStatus<xsl:value-of select="MODIFICATION_REQUEST_ID" /></xsl:attribute>
		<xsl:attribute name="name">chkStatus</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="CLIENT_ID" />$<xsl:value-of select="MODIFICATION_REQUEST_ID" />$<xsl:value-of select="MODIFIED_DATA_GROUPS" /></xsl:attribute>
	</input>
        </xsl:if>
  </xsl:if>  
      </xsl:otherwise>
    </xsl:choose>
</TD>
	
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
EXPORTED TO DPM
</xsl:when>

<xsl:when test="BO_STATUS[. = 1005]">
EXPORTED TO HO
</xsl:when>

<xsl:when test="BO_STATUS[. = 1006]">
REJECTED BY DPM IMPORT
</xsl:when>

<xsl:when test="BO_STATUS[. = 1007]">
CAPTURED AT DPM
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

<TD><xsl:value-of select="ENTRY_BY"/>  &#160; <xsl:value-of select="ENTRY_ON"/></TD>
<TD>
<xsl:if test='string-length(AUTHO_BY)!=0'>
<xsl:value-of select="AUTHO_BY"/> &#160; <xsl:value-of select="AUTHO_ON"/>
</xsl:if></TD>
  <TD><xsl:value-of select="DPM_REF_NO"/> </TD>

</TR>
</xsl:for-each>


<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  