<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<!--<HTML> 
-->
<script>
  var RecordCount =0;
  var retVal = new Object();
  var lastRowSelected = null;

  function setReturnValueInvClients(
  SlipSeries,FromSlipNo,ToSlipNo,NoOfBooks,ClientId,ClientName,Status,
  BookSize,LastModifiedOn,CreatedBy,CreatedOn,ModBy,ModOn,AuthBy,AuthOn,RequestNo,
  ISSUE_TYPE,ISSUE_ID,DpmExportStatus)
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

  if(ISSUE_TYPE=="P")
  {
  document.all("optPOA").checked=true;
  document.all("POAID").style.display="inline";
  document.all("CLIENTID").style.display="NONE";

  }

  if(ISSUE_TYPE=="C")
  {
  document.all("optClient").checked=true;
  document.all("CLIENTID").style.display="inline";
  document.all("POAID").style.display="NONE";
  }

  retVal.FromSlipNo= FromSlipNo ;
  retVal.ToSlipNo= ToSlipNo ;
  retVal.NoOfBooks= NoOfBooks ;
  retVal.ClientId =ClientId;

  //document.all("hdnSeriesLength").value =SeriesLen;
  //document.all("hdnNoLength").value = NoLen;

  if(RequestNo == "0")
  {
  document.all("txtRequisitionId").value=  "";
  }
  else
  {
  document.all("txtRequisitionId").value= RequestNo;
  }
  document.all("hdnFromSlipNo").value= FromSlipNo;
  document.all("hdnToSlipNo").value= ToSlipNo;
  document.all("hdnNoOfBooks").value= NoOfBooks;
  document.all("txtBookSize").value= BookSize;
  document.all("txtSeries1").value= SlipSeries;
  document.all("txtSeries2").value= SlipSeries;
  document.all("txtFromSlipNo").value= FromSlipNo;
  document.all("txtToSlipNo").value= ToSlipNo;
  document.all("txtNoOfBooks").value= NoOfBooks;
  if(ModOn=="")
  document.all("txtIssueOn").value= "dd/mm/yyyy";
  else
  document.all("txtIssueOn").value= CreatedOn;

  if(ISSUE_TYPE=="C")
  document.all("txtClientId").value= ClientId;
  if(ISSUE_TYPE=="P")
  document.all("txtPOAId").value= ClientId;

  document.all("hdnClientId").value= ClientId;
  var CdslDpId = 	window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
  document.all("txtDPid").value= CdslDpId;


  document.all("txtBookSize").readOnly=true;
  document.all("txtSeries1").readOnly=false;
  document.all("txtSeries2").readOnly=false;
  document.all("txtFromSlipNo").readOnly=false;
  document.all("txtToSlipNo").readOnly=false;
  document.all("txtClientId").readOnly=false;
  document.all("cmdSearchClients").disabled=false;
  document.all("txtClientShortName").value = "";


  if(Status == 2 )
  {
  document.all("txtDPid").value= ClientId.substring(0,8);
  document.all("txtClientId").value= ClientId.substring(8,16);
  document.all("txtClientShortName").value = ClientName;
  document.all("txtBookSize").readOnly="readOnly";
  document.all("txtSeries1").readOnly="readOnly";
  document.all("txtSeries2").readOnly="readOnly";
  document.all("txtFromSlipNo").readOnly="readOnly";
  document.all("txtToSlipNo").readOnly="readOnly";
  document.all("txtClientId").readOnly="readOnly";
  document.all("txtPOAId").readOnly="readOnly";

  document.all("optPOA").disabled=true;
  document.all("optClient").disabled=true;

  document.all("cmdSearchClients").disabled="disabled";
  document.all("cmdSave").disabled="disabled";
  document.all("cmdDelete").disabled="disabled";

  }
  else
  { if(Status == 1 )
  {
  document.all("optPOA").disabled=false;
  document.all("optClient").disabled=false;
  document.all("txtClientId").readOnly=false;
  if(ISSUE_TYPE=="C")
  {
  document.all("txtDPid").value= ClientId.substring(0,8);
  document.all("txtClientId").value= ClientId.substring(8,16);
  }
  if(ISSUE_TYPE=="P")
  {
  document.all("txtPOAId").value=ClientId;
  }

  document.all("txtClientShortName").value = ClientName;
  document.all("cmdSave").value ="Update";
  document.all("cmdDelete").disabled=false;
  document.all("txtClientId").readOnly=false;
  document.all("hdnSaveMode").value="Update";
  document.all("cmdSave").disabled=false;
  document.all("cmdDelete").disabled=false;
  document.all("hdnLastModifiedOn").value = LastModifiedOn;
  }
  else
  {
  document.all("txtClientId").value='';
  document.all("cmdSave").value ="Save";
  document.all("txtClientId").readOnly=false;
  document.all("hdnSaveMode").value="Save";
  document.all("cmdSave").disabled=false;
  }
  if(Status == "")
  {
  document.all("cmdDelete").disabled="disabled";
  document.all("optPOA").disabled=false;
  document.all("optClient").disabled=false;
  document.all("txtClientId").readOnly=false;
  document.all("txtPOAId").readOnly=false;
  }
  }

  var OprInfo="";
  OprInfo=OprInfo+"<table>";
	if(CreatedBy!="")
	OprInfo=OprInfo+"<tr><td width="+'92px'+">Issued By</td><td width="+'70px'+">"+CreatedBy+"</td><td width="+'22px'+"> On</td><td>"+CreatedOn+"</td></tr>";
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
"<xsl:value-of select="CLIENT_ID" />",
"<xsl:value-of select="CLIENT_NAME"/>",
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
"<xsl:value-of select="ISSUE_TYPE"/>",
"<xsl:value-of select="ISSUE_ID"/>",
"<xsl:value-of select="DPM_EXPORT_STATUS"/>"
  );
  if(lastRowSelected != null)
  lastRowSelected.className="XMLgridRow" ;
  this.className="XMLgridRow_selected";
  lastRowSelected = this;
</xsl:attribute>

<!--</xsl:if> -->
<font size="2">
<TD><xsl:value-of select="SLIP_SERIES"/>  </TD>
<TD><xsl:value-of select="FROM_SLIP_NO"/>  </TD>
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
<xsl:when test="STATUS[. = 3]">
	Blocked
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
setReturnValueInvClients("<xsl:value-of select="SLIP_SERIES"/>","<xsl:value-of select="FROM_SLIP_NO"/>","<xsl:value-of select="TO_SLIP_NO" />","<xsl:value-of select="NO_OF_BOOKS" />","<xsl:value-of select="CLIENT_ID" />","<xsl:value-of select="CLIENT_NAME" />","<xsl:value-of select="STATUS"/>","<xsl:value-of select="BOOK_SIZE"/>","<xsl:value-of select="LAST_MODIFIED_ON"/>","<xsl:value-of select="ISSUED_BY"/>","<xsl:value-of select="ISSUED_ON"/>","<xsl:value-of select="LAST_MODIFIED_BY"/>","<xsl:value-of select="LAST_MODIFIED_ON1"/>","<xsl:value-of select="AUTHORISED_BY"/>","<xsl:value-of select="AUTHORISED_ON"/>","<xsl:value-of select="REQUEST_NO"/>","<xsl:value-of select="ISSUE_TYPE"/>","<xsl:value-of select="ISSUE_ID"/>");
document.all("currentpg2").innerText = <xsl:value-of select="/NewDataSet/INVENTORY_CLIENTS1/CurrentPage"/>;
	var clientid = '<xsl:value-of select="CLIENT_ID" />'
	if(clientid.length ==0)
	{
	document.all("txtFromSlipNo").innerText = <xsl:value-of select="/NewDataSet/INVENTORY_CLIENTS1/BookFromNo"/>;
	document.all("txtToSlipNo").innerText = <xsl:value-of select="/NewDataSet/INVENTORY_CLIENTS1/BookToNo"/>;
	document.all("txtNoOfBooks").innerText = "1";
	}
}

function highlightRow(frmSlip)
{
	var rowSlp = document.getElementById("row"+frmSlip);
	
	if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow" ;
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

  