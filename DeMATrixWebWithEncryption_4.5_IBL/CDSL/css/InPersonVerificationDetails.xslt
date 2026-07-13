<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script type="text/javascript">

var	objSaveButton	= document.getElementById('cmdSave');
var	objUpdateButton = document.getElementById('cmdUpdate');
var	objClearButton	= document.getElementById('cmdClear');
var	objNewButton	= document.getElementById('cmdNew');
var lastRowSelected = null; 

function setReturnValue(AcctId,ClientId,PAN,HolderIndicator,IPVType,HolderName,Remark)
{
	document.all("txtAcctId").value			= AcctId.trim();
	document.all("txtClientId").value		= ClientId.substring(8,16);
	document.all("txtPAN").value			= PAN.trim();
	document.all("lstHolderType").value		= HolderIndicator;
	document.all("txtName").value			= HolderName.trim();
	document.all("txtRemark").value			= Remark.trim();
	
	//document.all("txtAcctId").readOnly	= true;
	//document.all("txtClientId").readOnly	= true;
	//document.all("txtPAN").readOnly		= true;
	document.all("lstHolderType").disabled	= true;
	//document.all("txtName").readOnly		= true;
	//document.all("txtRemark").readOnly		= true;	
	//document.all("optActualIPV").disabled = true;
	//document.all("optWebCamIPV").disabled = true;
		
	if(IPVType == 'A')
	{
		document.all("optActualIPV").checked= true;
		document.all("optWebCamIPV").checked= false;
	}
	else if(IPVType == 'W')
	{
		document.all("optWebCamIPV").checked= true;
		document.all("optActualIPV").checked= false;
	}	
		
	ShowIPVImage(AcctId,HolderIndicator,PAN)
	
	objSaveButton.disabled = true ;
	objClearButton.disabled = true;
	//objNewButton.disabled = true;
	objUpdateButton.disabled = false;
}
	
function Row_ondblclick()
{
	window_onunload();
}	
function window_onunload()
{
     window.returnValue = null;	
    return true;    
}
</script>
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE id="tblIPVDetails" BORDER="1" WIDTH="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<tr>
	<td >Acct Id</td>
	<td >Client Id</td>
	<td >Holder Type</td>
	<td >Holder Name</td>
	<td >PAN</td>
	<td >IPV Type</td>
	<td >IPV Performed</td>
	<td >Entry By/On</td>
</tr>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table">
	<TR class="XMLgridRow" name="trIPVDetails">
			<xsl:attribute name="style">cursor:hand</xsl:attribute>
			<xsl:attribute name="onclick">
				setReturnValue('<xsl:value-of select="ACCT_ID" />','<xsl:value-of select="CLIENT_ID" />','<xsl:value-of select="PAN" />','<xsl:value-of select="HOLDER_INDICATOR" />','<xsl:value-of select="IPV_TYPE" />','<xsl:value-of select="HOLDER_NAME" />','<xsl:value-of select="REMARK" />');
				if(lastRowSelected != null)
					lastRowSelected.className="XMLgridRow" ;
				this.className="XMLgridRow_selected";
				lastRowSelected = this;
			</xsl:attribute>
			<xsl:attribute name="ondblclick">
				setReturnValue('<xsl:value-of select="ACCT_ID" />','<xsl:value-of select="CLIENT_ID" />','<xsl:value-of select="PAN" />','<xsl:value-of select="HOLDER_INDICATOR" />','<xsl:value-of select="IPV_TYPE" />','<xsl:value-of select="HOLDER_NAME" />','<xsl:value-of select="REMARK" />');
				if(lastRowSelected != null)
					lastRowSelected.className="XMLgridRow" ;
				this.className="XMLgridRow_selected";
				lastRowSelected = this;
				window.close();
			</xsl:attribute>
			<font size="2">
			<TD><xsl:value-of select="ACCT_ID"/>  </TD>
			<TD><xsl:value-of select="CLIENT_ID"/>  </TD>
			<TD>				
				<xsl:choose>
					<xsl:when test="HOLDER_INDICATOR[. = '1']">
						1st Holder
					</xsl:when>
					<xsl:when test="HOLDER_INDICATOR[. = '2']">
						2nd Holder
					</xsl:when>		
					<xsl:when test="HOLDER_INDICATOR[. = '3']">
						3rd Holder
					</xsl:when>		
				</xsl:choose>
			</TD>			
			<TD><xsl:value-of select="HOLDER_NAME"/> </TD>
			<TD><xsl:value-of select="PAN"/> </TD>
			<TD>	
				<xsl:choose>
					<xsl:when test="IPV_TYPE[. = 'A']">
						Actual
					</xsl:when>
					<xsl:when test="IPV_TYPE[. = 'W']">
						Web-cam
					</xsl:when>		
				</xsl:choose>	
			</TD>
			<TD align="center">
				<xsl:choose>
					<xsl:when test="IPV_PERFORMED[. = 'Y']">
						Yes
					</xsl:when>
					<xsl:when test="IPV_PERFORMED[. = 'N']">
						No
					</xsl:when>		
				</xsl:choose>
			</TD>
			<TD>
				<xsl:choose>
					<xsl:when test="ENTRY_BY[. != '']">
						By:<xsl:value-of select="ENTRY_BY"/>
					</xsl:when>													
				</xsl:choose>
				<xsl:choose>
					<xsl:when test="ENTRY_ON[. != '']">
						On:<xsl:value-of select="ENTRY_ON"/>
					</xsl:when>
				</xsl:choose>
			</TD>
			</font>
	</TR>
</xsl:for-each>
<TR>
<TD colspan="5" align="center">
 </TD>
</TR>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>
  