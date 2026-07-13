<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<!--<HTML> 
-->
<script>
  var RecordCount =0;
  var retVal = new Object();
  var lastRowSelected = null;

  function setReturnValueInvClients(SlipSeries,FromSlipNo,ToSlipNo,NoOfBooks,IssueType,ClientId,ClientName,Status,BookSize,LastModifiedOn,CreatedBy,CreatedOn,ModBy,ModOn,AuthBy,AuthOn,RequestNo,ISSUE_ID,FromLostSlip,ToLostSlip,DpmExportStatus)
  {
  <!-- Changes done to Unauthorised slip event it is registered/exported at DPM(reported by IBL)18/03/2016 SAGAR K
  if(document.all("cmdUnathorizedBookIssuance")!=null)
  {
    if(DpmExportStatus==null || DpmExportStatus=="" || DpmExportStatus=='1002')
    {
    document.all("cmdUnathorizedBookIssuance").disabled=false;
    }
    else
    {
    document.all("cmdUnathorizedBookIssuance").disabled=true;
    }
  }-->
  if(ISSUE_ID!=null || ISSUE_ID!="" )
  document.all("txtIssueID").value=ISSUE_ID;
  document.all("hdnFromSlipNo").value= FromSlipNo;
  document.all("hdnToSlipNo").value= ToSlipNo;
  document.all("hdnNoOfBooks").value= NoOfBooks;
  if(RequestNo == "0")
  {
  document.all("txtRequisitionId").value=  "";
  }
  else
  {
  document.all("txtRequisitionId").value= RequestNo;
  }
  document.all("txtBookSize").value= BookSize;

  document.all("txtSeries1").value= SlipSeries;
  document.all("txtSeries2").value= SlipSeries;
  document.all("txtFromSlipNo").value= FromSlipNo;
  document.all("txtToSlipNo").value= ToSlipNo;
  document.all("txtNoOfBooks").value= NoOfBooks;
  document.all("txtClientId").value= ClientId;
  document.all("txtClientShortName").value= ClientName;
  if(ModOn=="")
  document.all("txtIssueOn").value= "dd/mm/yyyy";
  else
  document.all("txtIssueOn").value= CreatedOn;

  document.all("hdnClientId").value= ClientId;
  try
  {
  if(FromLostSlip != '')
  {

  document.all("DivLostRange").style.display="block";
  document.all("DivLostRange").style.visibility="visible";
  document.all("spnLostRange").innerText= FromLostSlip + " To " + ToLostSlip +" slips are blocked.";
  }
  else
  {
  document.all("DivLostRange").style.display="none";
  document.all("DivLostRange").style.visibility="hidden";
  document.all("spnLostRange").innerText= "";
  }
  }
  catch(e)
  {
  }

  document.all("txtBookSize").readOnly=true;
  document.all("txtSeries1").readOnly=false;
  document.all("txtSeries2").readOnly=false;
  document.all("txtFromSlipNo").readOnly=false;
  document.all("txtToSlipNo").readOnly=false;
  document.all("txtClientId").readOnly="readOnly";
  document.all("cmdSearchClients").disabled=false;

  document.all("optPOA").disabled=false;
  document.all("optClient").disabled=false;

  if(Status == 2 )
  {
  document.all("txtBookSize").readOnly="readOnly";
  document.all("txtSeries1").readOnly="readOnly";
  document.all("txtSeries2").readOnly="readOnly";
  document.all("txtFromSlipNo").readOnly="readOnly";
  document.all("txtToSlipNo").readOnly="readOnly";
  document.all("txtClientId").readOnly="readOnly";

  document.all("cmdSearchClients").disabled="disabled";
  document.all("optClient").disabled="disabled";
  document.all("optPOA").disabled="disabled";
  document.all("cmdSave").disabled="disabled";
  document.all("cmdDelete").disabled="disabled";

  }
  else
  { if(Status == 1 )
  {
  document.all("cmdSave").value ="Update";
  document.all("cmdDelete").disabled=false;
  document.all("hdnSaveMode").value="Update";
  document.all("cmdSave").disabled=false;
  document.all("cmdDelete").disabled=false;
  document.all("txtClientId").readOnly=false;
  document.all("optClient").disabled=false;
  document.all("optPOA").disabled=false;
  document.all("hdnLastModifiedOn").value = LastModifiedOn;
  }
  else
  {

  NoOfBooks = 1;
  ToSlipNo = (FromSlipNo - 1) + (NoOfBooks * BookSize);
  document.all("txtNoOfBooks").value= NoOfBooks;
  document.all("txtFromSlipNo").value= FromSlipNo;
  document.all("txtToSlipNo").value= ToSlipNo;

  document.all("cmdSave").value ="Save";
  document.all("txtClientId").readOnly=false;
  document.all("hdnSaveMode").value="Save";
  document.all("cmdSave").disabled=false;
  }
  if(Status == "")
  {
  document.all("cmdDelete").disabled="disabled";
  }
  }

  if(IssueType == "P")
  {
  document.all("optPOA").checked = "checked"
  optPOA_Click();
  }
  else
  {
  document.all("optClient").checked = "checked"
  optClient_Click();
  }

  var OprInfo="";
  OprInfo=OprInfo+"<table width="+'100%'+">";
	if(CreatedBy!="")
	OprInfo=OprInfo+"<tr><td width="+'90px'+">Issued By</td><td width="+'70px'+">"+CreatedBy+"</td><td width="+'22px'+"> On</td><td>"+CreatedOn+"</td></tr>";
	if(ModBy!="")
		OprInfo=OprInfo+"<tr><td>Modified By</td><td>"+ModBy+"</td><td> On</td><td>"+ModOn+"</td></tr>";
	if(AuthBy!="")
	OprInfo=OprInfo+"<tr><td>Autho. By</td><td>"+AuthBy+"</td><td> On</td><td>"+AuthOn+"</td></tr>";
	OprInfo=OprInfo+"</table>"
	document.all("DivOprInfo").innerHTML=OprInfo;	
}

function window_onclick() {

    if(lastRowSelected != null)
		window.returnValue = retVal;
	else window.returnValue = null;	
    return true;    
}
function Row_ondblclick()
{
	window_onclick();
}

function highlightRow(frmSlip)
{
	var rowSlp = document.getElementById("row"+frmSlip);
	
	if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow";
	rowSlp.className="XMLgridRow_selected";
	lastRowSelected = rowSlp;
}

</script>


<!--<BODY onclick="return window_onclick();">
-->
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">

<TH> SERIES </TH>
<TH> FROM SLIP NO </TH>
<TH> TO SLIP NO  </TH>
<TH> NO OF BOOKS </TH>
<TH> CLIENT ID </TH>
<TH> STATUS </TH>
<TH> ISSUE ID </TH>
<TH> DPM EXPORT STATUS </TH>
 </THEAD>
<TBODY>

<xsl:for-each select="NewDataSet/INVENTORY_CLIENTS">
 <script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<!--<xsl:if test='(string-length(CLIENT_ID)=0)'>-->
<xsl:attribute name="ID">row<xsl:value-of select="FROM_SLIP_NO"/></xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValueInvClients(
"<xsl:value-of select="SLIP_SERIES"/>",
"<xsl:value-of select="FROM_SLIP_NO"/>",
"<xsl:value-of select="TO_SLIP_NO" />",
"<xsl:value-of select="NO_OF_BOOKS" />",
"<xsl:value-of select="ISSUE_TYPE" />",
"<xsl:value-of select="CLIENT_ID" />",
"<xsl:value-of select="FIRST_HOLDER_NAME" />",
"<xsl:value-of select="STATUS"/>",
"<xsl:value-of select="BOOK_SIZE"/>",
"<xsl:value-of select="LAST_MODIFIED_ON"/>",
"<xsl:value-of select="ISSUED_BY"/>",
"<xsl:value-of select="ISSUED_ON"/>",
"<xsl:value-of select="LAST_MODIFIED_BY"/>",
"<xsl:value-of select="LAST_MODIFIED_ON1"/>",
"<xsl:value-of select="AUTHORISED_BY"/>",
"<xsl:value-of select="AUTHORISED_ON"/>",
"<xsl:value-of select="REQUEST_NO"/>",
"<xsl:value-of select="ISSUE_ID" />",
"<xsl:value-of select="FROM_LOST_SLIP"/>",
"<xsl:value-of select="TO_LOST_SLIP"/>",
"<xsl:value-of select="DPM_EXPORT_STATUS"/>");

  if(lastRowSelected != null)
  lastRowSelected.className="XMLgridRow";
  this.className="XMLgridRow_selected";
  lastRowSelected = this;
</xsl:attribute>

<!--</xsl:if> -->
<font size="2">
<TD><xsl:value-of select="SLIP_SERIES"/>  </TD>
<TD>
<xsl:value-of select="FROM_SLIP_NO"/>  </TD>
<TD><xsl:value-of select="TO_SLIP_NO" /> </TD>
<TD> <xsl:value-of select="NO_OF_BOOKS" /> </TD>
<TD> <xsl:value-of select="CLIENT_ID" /> </TD>
<TD> 
<xsl:choose>
<xsl:when test="STATUS[. = 2]">
	Released
</xsl:when>
<xsl:when test="STATUS[. = 1]">
	Issued
</xsl:when> 
<xsl:when test="FROM_LOST_SLIP[. != '']">
	
</xsl:when> 

<xsl:otherwise>
	Pending
</xsl:otherwise>
</xsl:choose>
 </TD>
 <TD> <xsl:value-of select="ISSUE_ID" /> </TD>
  <TD>
    <xsl:choose>
      <xsl:when test="DPM_EXPORT_STATUS[. = 1004]">
        Exported
      </xsl:when>
      <xsl:when test="DPM_EXPORT_STATUS[. = 1006]">
        Rejected
      </xsl:when>
      <xsl:when test="DPM_EXPORT_STATUS[. = 1007]">
        Registered
      </xsl:when>
      <xsl:otherwise>
        Pending
      </xsl:otherwise>
    </xsl:choose>
  </TD>

</font>
  

<xsl:if test="ID[. = /NewDataSet/INVENTORY_CLIENTS1/SlipRecId ]">
<script>
function SelectRecord()
{
highlightRow('<xsl:value-of select="FROM_SLIP_NO"/>');
setReturnValueInvClients(
"<xsl:value-of select="SLIP_SERIES"/>",
"<xsl:value-of select="FROM_SLIP_NO"/>",
"<xsl:value-of select="TO_SLIP_NO" />",
"<xsl:value-of select="NO_OF_BOOKS" />",
"<xsl:value-of select="ISSUE_TYPE" />",
"<xsl:value-of select="CLIENT_ID" />",
"<xsl:value-of select="FIRST_HOLDER_NAME" />",
"<xsl:value-of select="STATUS"/>",
"<xsl:value-of select="BOOK_SIZE"/>",
"<xsl:value-of select="LAST_MODIFIED_ON"/>",
"<xsl:value-of select="ISSUED_BY"/>",
"<xsl:value-of select="ISSUED_ON"/>",
"<xsl:value-of select="LAST_MODIFIED_BY"/>",
"<xsl:value-of select="LAST_MODIFIED_ON1"/>",
"<xsl:value-of select="AUTHORISED_BY"/>",
"<xsl:value-of select="AUTHORISED_ON"/>",
"<xsl:value-of select="REQUEST_NO"/>",
"<xsl:value-of select="ISSUE_ID" />",
  "<xsl:value-of select="DPM_EXPORT_STATUS"/>");
  document.all("currentpg2").innerText = <xsl:value-of select="/NewDataSet/INVENTORY_CLIENTS1/CurrentPage"/>;
	var clientid = '<xsl:value-of select="CLIENT_ID" />'
	if(clientid.length ==0)
	{
	document.all("txtFromSlipNo").innerText = <xsl:value-of select="/NewDataSet/INVENTORY_CLIENTS1/BookFromNo"/>;
	document.all("txtToSlipNo").innerText = <xsl:value-of select="/NewDataSet/INVENTORY_CLIENTS1/BookToNo"/>;
	document.all("txtNoOfBooks").innerText = "1";
	document.all("txtClientId").focus();
	}
}
function highlightRow(frmSlip)
{
	var rowSlp = document.getElementById("row"+frmSlip);
	
	if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow";
	rowSlp.className="XMLgridRow_selected";
	lastRowSelected = rowSlp;
}
</script>
</xsl:if>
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
<!--
</BODY>
</HTML>
-->
</xsl:template>
</xsl:stylesheet>

  