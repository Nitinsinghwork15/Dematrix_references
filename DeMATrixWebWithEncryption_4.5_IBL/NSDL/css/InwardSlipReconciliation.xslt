<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<script>

var RcvdHo=0;
var lastRowSelected = null; 
				
function setReturnValue(SlipSeries,SlipNo,ClientId,IssueType,InstCode,InstDesc,InstCount,IsLateRcvd,RecdOn,RecvMode,ActualInst,dtTimeStamp,HardCopyRcvd,ExecutionDate,RcvdAtHo,ACTUAL_INST_AUTHO,FileName)
{
	var iframe = document.getElementById("fr_inst_search");
	var iImageFrame = document.getElementById("fr_inst_Images");
	var InstImage = document.all("imgSlip");
	iframe.src = "./INST_RecoView.aspx?OP_ID=SlipReconciliation&amp;INST_CODE=" + InstCode + "&amp;SLIP_SERIES=" + SlipSeries + "&amp;SLIP_NO=" + SlipNo + "&amp;EXECUTION_DATE=" + ExecutionDate;
	var instTypes=['C','D','E','H','I','V','G','X'];
	if (instTypes.indexOf(trimStr(InstCode))>-1)
	{
		iImageFrame.style.display = "";
		iImageFrame.src='../nsdl/ViewDISImage.aspx?SlipNo='+SlipNo+'&amp;SlipSeries='+SlipSeries+'&amp;InstCode='+InstCode+'&amp;Mode=VIEW';	
		InstImage.style.display = "none";
		document.getElementById("btnRotate").style.display="none";
		document.getElementById("btnZoom").style.display="none";
		document.getElementById("btnZoomin").style.display="none";
		document.getElementById("btnResize").style.display="none";
		
	}
	else
	{
		iImageFrame.style.display = "none";
		InstImage.style.display = "";
		document.getElementById("btnRotate").style.display="";
		document.getElementById("btnZoom").style.display="";
		document.getElementById("btnZoomin").style.display="";
		document.getElementById("btnResize").style.display="";
		var sImgUrl = document.all("hdnSlipUrlPath").value;
		sImgUrl = sImgUrl +  "NSDL/" + FileName; 
		InstImage.src = sImgUrl;
		OriginalWidth=document.all("imgSlip").width;
		OriginalHight=document.all("imgSlip").height;
	}
	try{
	getClientSignature('',ClientId);
	getPOASignature('',ClientId);
	}catch (e){}
	
	document.all("divSlipNo").innerText = SlipSeries + ' ' + SlipNo;
}

function chkRcvdHo(flag)
{
	if(flag == true)
		RcvdHo = RcvdHo + 1;
	else
		RcvdHo = RcvdHo - 1;
	
	if(RcvdHo == 0)
		document.all("cmdRcvdAtHo").disabled="disabled";
	else
		document.all("cmdRcvdAtHo").disabled=false;
}

</script>

<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>ID</TH>
<TH>SERIES</TH>   
<TH>SLIP NO</TH>     
<TH>INSTRUCTION</TH>
<TH>INST<br></br>COUNT</TH>
<TH>SCAN STATUS</TH>
<TH>RCVD AT HO</TH>
</THEAD>
<TBODY>

<xsl:for-each select="NewDataSet/INWARD_SLIPS">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="SLIP_SERIES"/>',
'<xsl:value-of select="SLIP_NO"/>',
'<xsl:value-of select="CLIENT_ID"/>',
'<xsl:value-of select="ISSUE_TYPE"/>',
'<xsl:value-of select="INST_CODE"/>',
'<xsl:value-of select="DESCRIPTION"/>',
'<xsl:value-of select="INST_COUNT"/>',
'<xsl:value-of select="IS_LATE_RCVD"/>',
'<xsl:value-of select="RECEIVED_ON"/>',
'<xsl:value-of select="RECEIVE_MODE"/>',
'<xsl:value-of select="ACTUAL_INST_PUNCHED"/>',
'<xsl:value-of select="LAST_MODIFIED_ON"/>',
'<xsl:value-of select="HARD_COPY_RCVD"/>',
'<xsl:value-of select="EXECUTION_DATE"/>',
'<xsl:value-of select="DIS_STATUS"/>',
'<xsl:value-of select="RCVD_AT_HO"/>',
'<xsl:value-of select="ACTUAL_INST_AUTHO"/>',
'<xsl:value-of select="FILE_NAME"/>'
);

if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="SLIP_SERIES"/>  </TD>
<TD><xsl:value-of select="SLIP_NO"/>  </TD>
<TD><xsl:value-of select="DESCRIPTION"/>  </TD>
<TD><xsl:value-of select="INST_COUNT"/>  </TD>
<td><xsl:value-of select="DIS_STATUS"/></td>
<TD>
	<xsl:choose>	
	<xsl:when test="RCVD_AT_HO[. = 'Y']">
		By 
	<xsl:value-of select="RCVD_AT_HO_BY" /> on 
		<xsl:value-of select="RCVD_AT_HO_DATE" />
	</xsl:when>
	<xsl:when test="RCVD_AT_HO[. = 'P']">
		PENDING	
	</xsl:when>
	<xsl:otherwise>
		<INPUT TYPE="checkbox" ID="chkRcvdAtHo" Name="chkRcvdAtHo" >
		<xsl:attribute name="VALUE"><xsl:value-of select="INST_CODE" />:<xsl:value-of select="SLIP_SERIES"/>:<xsl:value-of select="SLIP_NO" /></xsl:attribute>
		<xsl:attribute name="onclick">chkRcvdHo(this.checked);
		</xsl:attribute>
		</INPUT>
	</xsl:otherwise>
	</xsl:choose>
</TD>
</font>

</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>
