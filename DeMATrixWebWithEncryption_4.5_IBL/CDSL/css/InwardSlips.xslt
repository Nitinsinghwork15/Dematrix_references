<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
  var RlsCount = 0 ;
  var RcvdHo=0;
  var retVal = new Object();
  var lastRowSelected = null;

  function setReturnValue(SlipSeries,SlipNo,InstCode,InstDesc,InstCount,IsLateRcvd,RecdOn,RecvMode,ActualInst,dtTimeStamp,HardCopyRcvd,ExecutionDate,RcvdAtHo,ClientId, IssueType,ACTUAL_INST_AUTHO,REJ_REASON_CODE,NO_OF_ANNEXURE)
  {
  document.all("txtNoOfAnnexture").value=NO_OF_ANNEXURE;
  InstCode=InstCode.trim();
  document.all("hdnInstCode").value=InstCode;
  document.all("ddlInstCode").value=InstCode;
  if(InstCode=='A' ||InstCode== 'B' || InstCode=='N' || InstCode=='P' || InstCode=='W')
    document.all("txtExecutionDate").disabled=true;
  else
    document.all("txtExecutionDate").disabled=false;
      
  if(REJ_REASON_CODE!=0)
  {
  document.all("isCounterRejection").checked=true;
  document.all("isCounterRejection").style.display = "inline";
  document.all("lblRejReason").disabled=false;
  document.all("TxtRejCode").readOnly=false;
  document.all("TxtRejCode").value=REJ_REASON_CODE;
  document.all("cmdSetRejectionReason").disabled=false;
  }
  else
  {
  document.all("isCounterRejection").checked=false;
  document.all("isCounterRejection").style.display = "none";

  document.all("lblRejReason").disabled=true;
  document.all("TxtRejCode").readOnly=true;
  document.all("cmdSetRejectionReason").disabled=true;
  document.all("TxtRejCode").value="";
  }
  if (ActualInst>0)
  {
  document.all("isCounterRejection").style.display = "none";
  document.all("lblRejReason").disabled=true;
  document.all("TxtRejCode").readOnly=true;
  document.all("cmdSetRejectionReason").disabled=false;
  //document.all("TxtRejCode").value="";
  }
  else
  {
  document.all("isCounterRejection").style.display = "inline";
  //document.all("lblRejReason").disabled=true;
  //document.all("TxtRejCode").readOnly=true;
  //document.all("cmdSetRejectionReason").disabled=true;
  }

  if(IssueType == "P")
  {
  document.all("optPOA").checked = "checked"
  optPOA_Click();
  document.all("txtClientId").value=ClientId;
  }
  else
  {
  document.all("optClient").checked = "checked"
  optClient_Click();
  document.all("txtDpId").value=ClientId.substring(0,8);
  document.all("txtClientId").value=ClientId.substring(8,16);
  }

  //alert("DP Id: "+document.all("txtDpId").value);
  //alert("ClientId: "+document.all("txtClientId").value);

  document.all("txtSeries").value=SlipSeries;
  document.all("txtSlipNo").value=SlipNo;
  document.all("hdnSlipNo").value=SlipNo;
  document.all("hdnSeries").value=SlipSeries;

  if(ExecutionDate == "")
  document.all("txtExecutionDate").value='dd/mm/yyyy';
  else
  document.all("txtExecutionDate").value=ExecutionDate;

  document.all("txtInstCount").value=InstCount;
  document.all("ddlInstCode").style.display="none";
  document.all("ddlInstCode").style.visibility="hidden";

  document.all("txtInstType").style.visibility="visible";
  document.all("txtInstType").style.display="block";
  document.all("txtInstType").value=InstDesc;

  if(RecvMode=='E')
  RecvMode=5;
  document.all("lstInstRcptMode").selectedIndex=RecvMode;
  if(InstCode != 'A')
  document.all("lstInstRcptMode").disabled = false;
  else
  document.all("lstInstRcptMode").disabled = true;

  if(RecvMode == '2')
  {
  document.getElementById("chkRcvdAtHo").checked  = false;
  document.getElementById("chkHardCopy").checked  = false;
  document.getElementById("chkRcvdAtHo").disabled = true;
  document.getElementById("chkHardCopy").disabled  = true;
  }
  else
  {
  document.getElementById("chkRcvdAtHo").disabled = false;
  document.getElementById("chkRcvdAtHo").checked  = true;
  document.getElementById("chkHardCopy").disabled  = false;
  if(!isLocationHeadOffice())
  {
  document.getElementById("chkRcvdAtHo").disabled = true;
  document.getElementById("chkRcvdAtHo").checked  = false;
  }
  }

  if(HardCopyRcvd == 'N')
  document.all("chkHardCopy").checked = false;
  else
  document.all("chkHardCopy").checked = true;

  if(HardCopyRcvd == 'N')
  document.all("chkHardCopy").checked = false;
  else
  document.all("chkHardCopy").checked = true;
  if(RcvdAtHo != 'Y')
  {
  document.getElementById("chkRcvdAtHo").checked = false;
  }

  else
  {
  if(!isLocationHeadOffice())
  {
  try
  {
  document.all("cmdRcvdAtHo").disabled="disabled";
  }
  catch(e){}
  }
  }

  if(IsLateRcvd == 'N')
  document.all("chkLate").checked = false;
  else
  document.all("chkLate").checked = true;

  document.all("hdnActualInst").value=ActualInst;
  document.all("hdnTimeStamp").value=dtTimeStamp;
  document.all("ddlInstCode").value = InstCode;

  if(ActualInst > 0)
  {
  document.all("txtSeries").readOnly=true;
  document.all("txtSlipNo").readOnly=true;
  document.all("txtExecutionDate").readOnly=true;
  }
  else
  {
  document.all("txtSeries").readOnly=false;
  document.all("txtSlipNo").readOnly=false;
  document.all("txtExecutionDate").readOnly=false;
  }

  //alert(InstCode);
  if((InstCode == 'B')||(InstCode == 'A')||(InstCode == 'P')||(InstCode == 'W')||(InstCode == 'N'))
  {	//alert("IN");
  //document.all("txtInstCount").readOnly=true;
  document.all("txtExecutionDate").readOnly=true;
  document.all("txtExecutionDate").disabled=true;
  }
  else
  {
  document.all("txtInstCount").readOnly=false;
  document.all("txtExecutionDate").readOnly=false;
  }

  if(InstCode =="D" || InstCode =="M")
  {
  if(ACTUAL_INST_AUTHO > 0)
  {
  document.all("txtExecutionDate").readOnly=true;
  }
  else
  {
  document.all("txtExecutionDate").readOnly=false;
  }
  }


  document.all("txtReceivedOn").value=RecdOn;
  document.all("cmdSave").disabled="disabled";
  try{
  document.all("cmdUpdate").disabled=false;
  if(ActualInst == 0)
  document.all("cmdDelete").disabled=false;
  else
  document.all("cmdDelete").disabled="disabled";
  }
  catch(e){}

  if(InstCode == "GN")
  {
  document.all("txtSlipNo").value = "";

  document.all("ddlInstCode").style.visibility = "visible";
  document.all("ddlInstCode").style.display = "block";

  document.all("txtInstType").style.display = "none";
  document.all("txtInstType").style.visibility = "hidden";
  }
  else
  {
  document.all("ddlInstCode").style.display = "none";
  document.all("ddlInstCode").style.visibility = "hidden";

  document.all("txtInstType").style.display = "block";
  document.all("txtInstType").style.visibility = "visible";
  }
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
  document.all("cmdSetHardCopyRcvd").disabled="disabled";
  }
  else
  {
  document.all("cmdSetHardCopyRcvd").disabled=false;
  }

  }
  function chkRcvdHo(flag)
  {
  if(flag==true)
  {

  RcvdHo = RcvdHo + 1;
  }
  else
  {
  RcvdHo = RcvdHo - 1;

  }

  if(RcvdHo == 0)
  {

  document.all("cmdRcvdAtHo").disabled="disabled";
  }
  else
  {
  document.all("cmdRcvdAtHo").disabled=false;
  }

  }

</script>
<BODY >
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>ID</TH>
<TH>INWARD ID</TH>
<TH>SERIES</TH>   
<TH>SLIP NO</TH>     
<TH>INSTRUCTION</TH>
<TH>INST<br></br>COUNT</TH>
<TH>NO OF<br></br>INST<br/>PUNCHED</TH>
<TH>NO OF<br></br>INST<br/>COUNTER<br/>REJECTED</TH>
<TH>RCVD<br></br>LATE </TH>
<TH>RECEIVE<br></br>MODE</TH>
<TH>EXECUTION<br></br>DATE</TH>
<TH>RECEIVED<br></br>ON</TH>
<!--<TH>ENTRY ON</TH>-->
<TH>HARD<br></br>COPY<br></br>RCVD</TH>
<TH>RCVD<br></br>AT<br></br>HO</TH>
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
'<xsl:value-of select="RCVD_AT_HO"/>',
'<xsl:value-of select="CLIENT_ID"/>',
'<xsl:value-of select="ISSUE_TYPE"/>',
'<xsl:value-of select="ACTUAL_INST_AUTHO"/>',
'<xsl:value-of select="REJ_REASON_CODE"/>',
'<xsl:value-of select="NO_OF_ANNEXURE"/>'
  );
  if(lastRowSelected != null)
  lastRowSelected.className="XMLgridRow" ;
  this.className="XMLgridRow_selected";
  lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="INWARD_ID"/>  </TD>
<TD><xsl:value-of select="SLIP_SERIES"/>  </TD>
<TD><xsl:value-of select="SLIP_NO"/>  </TD>
<TD><xsl:value-of select="DESCRIPTION"/>  </TD>
<TD><xsl:value-of select="INST_COUNT"/>  </TD>
<TD><xsl:value-of select="ACTUAL_INST_PUNCHED"/>  </TD>
<TD><xsl:value-of select="COUNTER_REJECTED_COUNT"/>  </TD>
<TD>
	<xsl:choose>
	<xsl:when test="IS_LATE_RCVD[. = 'N']">
		No	
	</xsl:when>
	<xsl:otherwise>
		Yes
	</xsl:otherwise>
	</xsl:choose>
</TD>
<TD>
	<xsl:choose>
	<xsl:when test="RECEIVE_MODE[. = 0]">
		By Hand	
	</xsl:when>
	<xsl:when test="RECEIVE_MODE[. = 1]">
		By Fax	
	</xsl:when>
	<xsl:when test="RECEIVE_MODE[. = 2]">
		By Branch Fax	
	</xsl:when>
	<xsl:when test="RECEIVE_MODE[. = 3]">
		By Courier	
	</xsl:when>
	<xsl:when test="RECEIVE_MODE[. = 4]">
		By Scan	
	</xsl:when>
		<xsl:when test="RECEIVE_MODE[. = 'E']">
			By Electronic
		</xsl:when>
	</xsl:choose>
 </TD>
 <TD><xsl:value-of select="EXECUTION_DATE"/>  </TD>
<TD><xsl:value-of select="RECEIVED_ON"/>  </TD>
<!--<TD><xsl:value-of select="LAST_MODIFIED_ON"/>  </TD>-->
<TD>
	<xsl:choose>
	<xsl:when test="RECEIVE_MODE[. = 0]">
	</xsl:when>
	<xsl:otherwise>
		<xsl:attribute name="title">Hard copy Rcvd on : '<xsl:value-of select="HARD_COPY_RCVD_ON"/>'
		</xsl:attribute>
	</xsl:otherwise>
	</xsl:choose>

	<xsl:choose>	
	<xsl:when test="HARD_COPY_RCVD[. = 'Y']">
		YES	
	</xsl:when>
	<xsl:otherwise>
		<INPUT TYPE="checkbox" ID="chkHardCopyRcvd" Name="chkHardCopyRcvd" >
		<xsl:attribute name="VALUE"><xsl:value-of select="SLIP_NO" />
		</xsl:attribute>
		<xsl:attribute name="onclick">chkrls(this.checked);
		</xsl:attribute>
		</INPUT>
	</xsl:otherwise>
	</xsl:choose>
 </TD>
 <TD>
 <xsl:choose>	
	<xsl:when test="RCVD_AT_HO[. = 'Y']">
				By 
	<xsl:value-of select="RCVD_AT_HO_BY" /> on 
		<xsl:value-of select="RCVD_AT_HO_DATE" />	
	</xsl:when>
	<xsl:otherwise>
		<INPUT TYPE="checkbox" ID="chkRcvdAtHo1" Name="chkRcvdAtHo1" >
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

  
  
