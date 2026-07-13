<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script type="text/javascript">

var retVal = new Object();
var	objReleaseButton = document.getElementById('cmdRelease');
var	objCancelButton = document.getElementById('cmdCancel');
var	objSaveButton = document.getElementById('cmdSave');
var	objUpdateButton = document.getElementById('cmdUpdate');

	var lastRowSelected = null;  

	function setReturnValue(InstType,SlipId, SlipSeries,SlipNo,ScannedBy,ScannedOn,AuthorizedBy,AuthorizedOn,FileName,Status)
	{			
		document.all("ddlInstCode").value   = InstType;			
		document.all("hdnSlipId").value		= SlipId;		
		document.all("txtSeries").value		= SlipSeries ;
		document.all("txtSlipNo").value		= SlipNo ;
		document.all("optEntry").checked=true;
		var ScannedOnDtls = "";	
		var AuthoOnDtls = "";
		
		if(ScannedOn != "")
			ScannedOnDtls = "["+ScannedOn + "]";
		else
			ScannedOnDtls = "";					
		if( AuthorizedOn != "")
			AuthoOnDtls = "["+ AuthorizedOn + "]";
		else
			AuthoOnDtls = "";
		
		var ScannedDtls    = "<tr><td>Scanned By</td><td>" + ScannedBy + "</td><td>  On  </td><td>" + ScannedOnDtls + "</td></tr>";
		var AuthorizedDtls = "<tr><td>Authorized By</td><td>" + AuthorizedBy + " </td><td>  On  </td><td>" + AuthoOnDtls + "</td></tr>";
		
		document.all("divAuditTrial").innerHTML ="<table>" + ScannedDtls + AuthorizedDtls+ "</table>";
		
		if(Status == "1001")
		{
			objReleaseButton.disabled = false ;
			objSaveButton.disabled = true ;
			objCancelButton.disabled = false ;
			objUpdateButton.disabled = false ;
			document.getElementById('txtSeries').readOnly= true;
			document.getElementById('txtSlipNo').readOnly= true;
			document.getElementById('ddlInstCode').disabled= true;
			
		}
		else if(Status == "1002")
		{

			objReleaseButton.disabled = true ;
			objSaveButton.disabled = true ;
			objCancelButton.disabled = true ;
			objUpdateButton.disabled = true ;
			document.getElementById('txtSeries').readOnly= true;
			document.getElementById('txtSlipNo').readOnly= true;
			document.getElementById('ddlInstCode').disabled= true;

		}
		else if(Status == "1003")
		{
			objReleaseButton.disabled = true ;
			objSaveButton.disabled = true ;
			objUpdateButton.disabled = true  ;
			objCancelButton.disabled = true ;
			document.getElementById('txtSeries').readOnly= true;
			document.getElementById('txtSlipNo').readOnly= true;
			document.getElementById('ddlInstCode').disabled= true;
		}
		var sImgUrl = document.all("hdnSlipUrlPath").value;
		sImgUrl = sImgUrl +  "CDSL/" + FileName; 
		//alert(sImgUrl);		
		
		document.all("imgSlip").src = sImgUrl;
		OriginalWidth=document.all("imgSlip").width;
		OriginalHight=document.all("imgSlip").height;
		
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
<TABLE id="tblScannedSlips" BORDER="1" WIDTH="90%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<tr>
<td rowspan="2">Instruction Type</td>
<td rowspan="2">Series</td>
<td rowspan="2">Slip No</td>
<td colspan="3">Instruction</td>
<td rowspan="2">Status</td>
</tr>
<tr>
<td >Count</td>
<td >Punched</td>
<td >Autho.</td>
</tr>
</THEAD>
<TBODY>

<xsl:for-each select="NewDataSet/Table">
<TR class="XMLgridRow" name="trScannedSlips">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="id">
<xsl:value-of select="INST_CODE" /><xsl:value-of select="SLIP_SERIES" /><xsl:value-of select="SLIP_NO" />
</xsl:attribute>

<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="INST_CODE" />','<xsl:value-of select="SCAN_SLIP_ID" />','<xsl:value-of select="SLIP_SERIES" />','<xsl:value-of select="SLIP_NO" />','<xsl:value-of select="SCANNED_BY" />','<xsl:value-of select="SCANNED_ON" />','<xsl:value-of select="AUTHORIZED_BY" />','<xsl:value-of select="AUTHORIZED_ON" />','<xsl:value-of select="FILE_NAME" />','<xsl:value-of select="STATUS" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">

setReturnValue('<xsl:value-of select="INST_CODE" />','<xsl:value-of select="SCAN_SLIP_ID" />','<xsl:value-of select="SLIP_SERIES" />','<xsl:value-of select="SLIP_NO" />','<xsl:value-of select="SCANNED_BY" />','<xsl:value-of select="SCANNED_ON" />','<xsl:value-of select="AUTHORIZED_BY" />','<xsl:value-of select="AUTHORIZED_ON" />','<xsl:value-of select="FILE_NAME" />','<xsl:value-of select="STATUS" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="DESCRIPTION"/>  </TD>
<TD><xsl:value-of select="SLIP_SERIES"/>  </TD>
<TD><xsl:value-of select="SLIP_NO"/> </TD>
<TD><xsl:value-of select="INST_COUNT"/> </TD>
<TD><xsl:value-of select="ACTUAL_INST_PUNCHED"/> </TD>
<TD><xsl:value-of select="ACTUAL_INST_AUTHO"/> </TD>
<TD>
	<xsl:choose>
		<xsl:when test="STATUS[. = 1001]">
			Captured
		</xsl:when>
		<xsl:when test="STATUS[. = 1002]">
			Released
		</xsl:when>
		<xsl:when test="STATUS[. = 1003]">
			Canceled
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
  