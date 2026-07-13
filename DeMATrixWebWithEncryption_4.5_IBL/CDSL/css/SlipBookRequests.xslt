<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
					
function setReturnValue(RequestNo,RequesterId,RequeterType,InstCode,InstDesc,NoOfBooks,BookSize,RecdOn,dtTimeStamp)
{
	
	
	document.all("hdnRequestId").value=RequestNo;
	
	
	if(RequeterType == "C")
	{
		document.all("txtRequesterId").maxLength = 8;
		document.all("txtRequesterId").size="9";
		document.all("txtRequesterId").style.width = "88px";
		document.all("txtDPId").style.display = "inline";
		document.all("txtRequesterId").value=RequesterId.substring(8,16);
		document.all("txtRequesterId").onblur= new Function ("addZerosToLeft(document.all('txtRequesterId'))") ;
	}
	else
	{
		document.all("txtRequesterId").maxLength = 16;
		document.all("txtRequesterId").size=18;
		document.all("txtRequesterId").style.width = "160px";
		document.all("txtDPId").style.display = "none";
		document.all("txtRequesterId").value=RequesterId;
		document.all("txtRequesterId").onblur= "";
	}
	if(RequeterType == "C")
		document.all("optClient").checked="checked";
	else
		document.all("optPOA").checked="checked";
		
	document.all("txtNoOfBooks").value=NoOfBooks;
	document.all("txtBookSize").value=BookSize;
	
	document.all("ddlInstCode").style.display="none";
	document.all("ddlInstCode").style.visibility="hidden";

	document.all("txtInstType").style.visibility="visible";
	document.all("txtInstType").style.display="block";
	document.all("txtInstType").value=InstDesc; 

	document.all("hdnTimeStamp").value=dtTimeStamp;
	document.all("ddlInstCode").value = InstCode;	

	document.all("txtReceivedOn").value=RecdOn;

	document.all("cmdSave").disabled="disabled";

	try
	{
	document.all("cmdUpdate").disabled=false;
	document.all("cmdDelete").disabled=false;
	}
	catch(e){}
}



</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>ID</TH>
<TH>REQUEST NO</TH>   
<TH>REQUESTER</TH>     
<TH>POA ID</TH>     
<TH>INSTRUCTION</TH>
<TH>NO OF BOOKS</TH>
<TH>BOOK SIZE</TH>
<TH>RECEIVED<br></br>ON</TH>
<TH>ENTRY BY</TH>
<TH>ENTRY ON</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/SLIP_BOOK_REQUESTS">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="REQUEST_NO"/>','<xsl:value-of select="REQUESTER_ID"/>','<xsl:value-of select="REQUESTER_TYPE"/>','<xsl:value-of select="INST_CODE"/>','<xsl:value-of select="DESCRIPTION"/>','<xsl:value-of select="NO_OF_BOOKS"/>','<xsl:value-of select="BOOK_SIZE"/>','<xsl:value-of select="RECEIVED_ON"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="Id"/>  </TD>
<TD><xsl:value-of select="REQUEST_NO"/>  </TD>
<TD><xsl:value-of select="REQUESTER_ID"/>  </TD>
<TD><xsl:value-of select="POA_ID"/>  </TD>
<TD><xsl:value-of select="DESCRIPTION"/>  </TD>
<TD><xsl:value-of select="NO_OF_BOOKS"/>  </TD>
<TD><xsl:value-of select="BOOK_SIZE"/>  </TD>
<TD><xsl:value-of select="RECEIVED_ON"/>  </TD>
<TD><xsl:value-of select="ENTRY_BY"/>  </TD>
<TD><xsl:value-of select="ENTRY_ON"/>  </TD>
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
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
  