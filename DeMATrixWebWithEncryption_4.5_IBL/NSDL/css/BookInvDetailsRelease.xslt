<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
  var RlsCount = 0 ;
  var RecordCount =0;
  var retVal = new Object();
  var lastRowSelected = null;
  var sel = 0;
  function setReturnValue(InventoryId,InstCode,SlipSeries,FromSlipNo,ToSlipNo,NoOfBooks,Status,SeriesLen,NoLen,BookSize,InstType,LastModifiedOn,InstAllowed,CreatedBy,CreatedOn,ModBy,ModOn,AuthBy,AuthOn,LocId,INVENTORY_MODE,INVENTORY_FORMAT_INDICATOR,BOOKLET_TYPE)
  {
  try{
  document.all("pnlSlipBookInvDetails").style.display="inline";
  document.all("pnlSearchFilter").style.display="none";

  document.all("cmdCreateSlipBooks").style.display = "inline";
  document.all("cmdDelete").style.display = "inline";
  document.all("cmdSearchBookInvDetails").style.display = "none";
  document.all("cmdClear").style.display = "none";
  document.all("cmdNew").style.display = "none";
  document.all("cmdCancel").style.display = "inline";
  }
  catch(e){}
  if(InstCode=='GN')
  {
  document.all("rowAllowedInst").style.display="inline";
  SetInstTypes(InstAllowed);
  }
  else if(InstType == 'GD')
  {
  document.all("rowAllowedInst").style.display="inline";
  SetInstTypesForAccountInterDPTransfer(0);
  }
  else
  {
  document.all("rowAllowedInst").style.display="none";
  }

  document.all("hdnLastModifiedOn").value = LastModifiedOn;
  document.all("lstInventoryMode").value = INVENTORY_MODE;
  document.all("hdnSlipSeries").value = SlipSeries;
  document.all("hdnFromSlipNo").value = FromSlipNo;
  document.all("ddlInstType").style.visibility="hidden";
  document.all("ddlInstType").style.display="none";
  document.all("txtInstruction").style.display="block";
  document.all("txtInstruction").style.visibility="visible";
  document.all("txtInstruction").value =InstType;
  document.all("txtSeries").value=SlipSeries;
  document.all("txtFromSlipNo").value=FromSlipNo;
  document.all("txtToSlipNo").value=ToSlipNo;
  document.all("txtNoOfBooks").value=NoOfBooks;
  document.all("txtNoOfPages").value=BookSize;
  document.all("txtLocationId").value = LocId;
  document.all("hdnInventoryId").value= InventoryId;
  document.all("cmdCreateSlipBooks").value="Update";
  
  if(INVENTORY_FORMAT_INDICATOR==1)
  {
  document.getElementById("optOldFormat").checked =true;
  document.all("optNewFormat").checked =false;
  }
  else if(INVENTORY_FORMAT_INDICATOR==2)
  {
  document.getElementById("optOldFormat").checked=false;
  document.all("optNewFormat").checked =true;
  }
  if(BOOKLET_TYPE==1)
  {
  document.getElementById("optNormalInventoryBook").checked=true;
  document.all("optLooseSlip").checked =false;
  }
  else if(BOOKLET_TYPE==2)
  {
  document.getElementById("optNormalInventoryBook").checked=false;
  document.all("optLooseSlip").checked =true;
  }
  
  //document.all("hdnReleaseStatus").value=Status;
  document.all("txtSeries").disabled=false;
  document.all("txtFromSlipNo").disabled=false;
  document.all("txtToSlipNo").disabled=false;
  document.all("txtNoOfBooks").disabled=false;
  document.all("txtNoOfPages").disabled=false;
  document.all("txtLocationId").disabled=false;
  document.all("cmdCreateSlipBooks").disabled=false;
  document.all("cmdDelete").disabled=false;

  if(Status == 2 )
  {
  document.all("cmdDelete").disabled="disabled";
  document.all("hdnInventoryId").value= 0;
  document.all("ddlInstType").style.display="none";

  document.all("txtSeries").disabled="disabled";
  document.all("txtFromSlipNo").disabled="disabled";
  document.all("txtToSlipNo").disabled="disabled";
  document.all("txtNoOfBooks").disabled="disabled";
  document.all("txtNoOfPages").disabled="disabled";
  document.all("txtLocationId").disabled="disabled";
  document.all("cmdCreateSlipBooks").disabled="disabled";
  document.all("cmdDelete").disabled="disabled";
  }
  else if(Status == 1)
  {
  document.all("txtSeries").disabled=false;
  document.all("txtFromSlipNo").disabled=false;
  document.all("txtToSlipNo").disabled=false;
  document.all("txtNoOfBooks").disabled=false;
  document.all("txtNoOfPages").disabled=false;
  document.all("hdnInventoryId").disabled=false;
  document.all("txtLocationId").disabled=false;
  document.all("cmdCreateSlipBooks").disabled=false;
  document.all("cmdDelete").disabled=false;
  document.all("hdnSaveMode").value="Update";
  }
  var OprInfo="";
  OprInfo=OprInfo+"<table>";
	if(CreatedBy!="")
	OprInfo=OprInfo+"<tr><td width="+'80px'+">Created By</td><td width="+'70px'+">"+CreatedBy+"</td><td width="+'22px'+"> On</td><td>"+CreatedOn+"</td></tr>";
	if(AuthBy!="")
	OprInfo=OprInfo+"<tr><td>Autho. By</td><td>"+AuthBy+"</td><td> On</td><td>"+AuthOn+"</td></tr>";
	OprInfo=OprInfo+"</table>"
	document.all("DivOprInfo").innerHTML=OprInfo;	
}


function chkrls(ctrl,flag,sMaker)
{
	
	
	if(document.all("hdnUserId").value == sMaker)
	{
		ShowMessage("Maker and Checker are same. \nUser can't authorize the entry made by himself.");
		ctrl.checked = false;
		//objRetVal.retVal="Error";
		return;
	}
	//if( flg == 1)
	//{
	//	alert("jig");
	//	
	//	return;
	//}
	//else
	//{
		//alert("jig123");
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
		document.all("cmdReleaseBooks").disabled="disabled";
		}
		else
		{
		document.all("cmdReleaseBooks").disabled=false;
		}
	//}	

}

</script>

<font size="1">
<TABLE  border="1" width="100%" cellspacing="0" cellpadding="0" style="border-style:solid; border-collapse:collapse; border-width:1px;">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">

<TH> ID </TH>
<TH> INSTRUCTION </TH>
<TH> SERIES </TH>
<TH> FROM SLIP NO </TH>
<TH> TO SLIP NO </TH>
<TH> NO OF<br/>BOOKS </TH>
<TH>CREATED<br/>ON</TH>
<TH>RELEASE <INPUT id="chkSelectAll" onclick="SelectAll();" type="checkbox" /></TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/SLIP_BOOK_INVENTORY">
<script> RecordCount = RecordCount + 1; </script>

<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="INVENTORY_ID" />','<xsl:value-of select="INST_CODE" />','<xsl:value-of select="SLIP_SERIES" />','<xsl:value-of select="FROM_SLIP_NO" />','<xsl:value-of select="TO_SLIP_NO" />','<xsl:value-of select="NO_OF_BOOKS" />','<xsl:value-of select="STATUS" />','<xsl:value-of select="SERIES_PART_LEN" />','<xsl:value-of select="NUMBER_LEN" />','<xsl:value-of select="BOOK_SIZE" />','<xsl:value-of select="INST_DESC" />','<xsl:value-of select="LAST_MODIFIED_ON" />','<xsl:value-of select="INST_ALLOWED"/>','<xsl:value-of select="CREATED_BY"/>','<xsl:value-of select="CREATED_ON"/>','<xsl:value-of select="LAST_MODIFIED_BY"/>','<xsl:value-of select="LAST_MODIFIED_ON1"/>','<xsl:value-of select="AUTHORISED_BY"/>','<xsl:value-of select="AUTHORISED_ON"/>','<xsl:value-of select="LOCATION_ID" />','<xsl:value-of select="INVENTORY_MODE" />','<xsl:value-of select="INVENTORY_FORMAT_INDICATOR" />', '<xsl:value-of select="BOOKLET_TYPE" />');
  if(lastRowSelected != null)
  lastRowSelected.className="XMLgridRow";
  this.className="XMLgridRow_selected";
  lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD>
<xsl:value-of select="INST_DESC" /> </TD>
<!--<TD><xsl:value-of select="SLIP_NO_FORMAT_ID" /> </TD>-->
<TD> <xsl:value-of select="SLIP_SERIES" /> </TD>
<TD> <xsl:value-of select="FROM_SLIP_NO" /> </TD>
<TD> <xsl:value-of select="TO_SLIP_NO" /> </TD>
<TD> <xsl:value-of select="NO_OF_BOOKS" /> </TD>
<TD><xsl:value-of select="CREATED_ON"/>  </TD>
<TD>
<xsl:choose>
<xsl:when test="STATUS[. != 2]">
  <INPUT TYPE="checkbox" ID="chkRelease" Name="chkRelease" >
  <xsl:attribute name="VALUE"> <xsl:value-of select="INVENTORY_ID"/>
  </xsl:attribute>
  <xsl:attribute name="tag"> <xsl:value-of select="CREATED_BY"/>
  </xsl:attribute>
  <xsl:attribute name="onclick">chkrls(this,this.checked,'<xsl:value-of select="CREATED_BY"/>',2);
  </xsl:attribute>
  </INPUT>
</xsl:when>
<xsl:otherwise>
	Released
</xsl:otherwise>
</xsl:choose>
</TD>

</font>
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
</xsl:template>
</xsl:stylesheet>

  