<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<HEAD>

<SCRIPT>

var RecordCount =0;
var lastRowSelected = null; 
var ClientCSV = null;

			
function SetThis(mCtrl)
{
	var sClient_ID;
	var sNoticeType;
	var ClientSelection
	
	if(mCtrl.checked  == true)
	{
		ClientSelection = "Y";
	}
	else
	{
		ClientSelection = "N";
	}
	
		var mParentRow = mCtrl.parentNode.parentNode;
		sClient_ID = mParentRow.cells[2].innerText;
		var mEleName = "ddl"+sClient_ID;
		sNoticeType = document.getElementById(mEleName).value;
		mCtrl.value = ClientSelection + "|" + sClient_ID + "|" + sNoticeType;
		document.all("chkSelectclient"+sClient_ID).value = ClientSelection + "|" + sClient_ID + "|" + sNoticeType;
		document.all("chkSelectclient"+sClient_ID).title = ClientSelection + "|" + sClient_ID + "|" + sNoticeType;
}


</SCRIPT>

</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">

<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH></TH>
<TH rowspan="2" align="center"><INPUT id="chkSelectAll" type="checkbox" onclick="SelectAll();"/>  </TH> 
<TH>CLIENT ID</TH>
<TH>CLIENT NAME</TH>
<TH ALIGN="CENTER">LAST NOTICE DATE</TH>
<TH>LAST NOTICE TYPE</TH>
<TH>HOLDING AVAILABLE</TH>
<TH></TH>
</THEAD>

<TBODY>
	<xsl:for-each select="NewDataSet/GetClients">
		<script> RecordCount = RecordCount + 1;</script>
		<TR class="XMLgridRow">
			<TD align="center">
			<INPUT TYPE="checkbox" Name="chkSelectclient">
			<xsl:attribute name="id">chkSelectclient<xsl:value-of select="CLIENT_ID"/></xsl:attribute>
			<xsl:attribute name="checked">checked</xsl:attribute>
			<xsl:attribute name="style">display:none</xsl:attribute>
			</INPUT></TD>	
			<TD align="center">
			<INPUT TYPE="checkbox" Name="chkSelection" onclick="SetThis(this);">
			<xsl:attribute name="id">chkClient<xsl:value-of select="CLIENT_ID"/></xsl:attribute>
				<xsl:choose>
				<xsl:when test="SELECTION_FLAG[. = 'Y']" >	
					<xsl:attribute name="checked">checked</xsl:attribute> 
				</xsl:when>
				</xsl:choose>
			</INPUT></TD>	
			<TD><xsl:value-of select="CLIENT_ID"/> </TD>
			<TD><xsl:value-of select="CLIENT_NAME"/> </TD>
			<TD><xsl:value-of select="LAST_NOTICE_DATE"/></TD>
			<TD><xsl:value-of select="LAST_NOTICE_TYPE"/></TD>
			<TD>
				<xsl:if test="HOLDING_AVAILABLE[. = 'Y']" >
				Yes
				</xsl:if>
				<xsl:if test="HOLDING_AVAILABLE[. = 'N']" >
				No
				</xsl:if>

			</TD>
			<TD align="center">
				<xsl:if test="HOLDING_AVAILABLE[. = 'Y']" >	
					<select class="formListbox" name="ddlSelectNoticeType" type="select-one" >
					<xsl:attribute name="id">ddl<xsl:value-of select="CLIENT_ID"/></xsl:attribute>
					<xsl:attribute name="onchange">SetThis(document.all('chkClient<xsl:value-of select="CLIENT_ID"/>'))</xsl:attribute>
					<option value="1" selected="true">Reminder</option>
					<option value="2">Freeze</option>
					</select>
				</xsl:if>
				<xsl:if test="HOLDING_AVAILABLE[. = 'N']" >	
					<select class="formListbox" name="ddlSelectNoticeType" type="select-one" >
					<xsl:attribute name="id">ddl<xsl:value-of select="CLIENT_ID"/></xsl:attribute>
					<xsl:attribute name="onchange">SetThis(document.all('chkClient<xsl:value-of select="CLIENT_ID"/>'))</xsl:attribute>
					<option value="1" selected="true">Reminder</option>
					<option value="2">Freeze</option>
					<option value="3">Closure</option>				
					</select>
				</xsl:if>
				
			</TD>
		</TR>
	</xsl:for-each>
</TBODY>

</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
	document.all("ResultSpan").style.display="inline";
}
</script>
</font>
</xsl:template>
</xsl:stylesheet>
  