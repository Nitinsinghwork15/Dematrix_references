<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script type="text/javascript">
var RecordCount =0;
var RetVal = new Object();
var lastRowSelected = null; 


function DocTypeChange(DOCUMENT_TYPE_CODE)
		{	
				
			if (DOCUMENT_TYPE_CODE==5)
			{
				document.all("pnlDesc").style.display = "inline";
				document.all("pnltxtDesc").style.display = "inline";
			}
			else
			{
				document.all("pnlDesc").style.display = "none";
				document.all("pnltxtDesc").style.display = "none";
			}
		}
	
	function RcvFromChange(RECEIVED_FROM_CODE)
		{	
			switch(RECEIVED_FROM_CODE)
			{ 
				case "1":
					document.all("pnlClientID").style.display = "inline";
					document.all("pnlRcvOther").style.display = "none";	 
					document.all("pnlDPID").style.display = "none";	 
					document.all("pnlRegID").style.display = "none";
					document.all("pnltxtClientID").style.display = "inline";
					document.all("pnltxtRcvOther").style.display = "none";	 
					document.all("pnltxtDPID").style.display = "none";	 
					document.all("pnltxtRegID").style.display = "none";					
					break;
				case "2":
					document.all("pnlClientID").style.display = "none";
					document.all("pnlRcvOther").style.display = "none";	 
					document.all("pnlDPID").style.display = "inline";
					document.all("pnlRegID").style.display = "none";	
					document.all("pnltxtClientID").style.display = "none";
					document.all("pnltxtRcvOther").style.display = "none";	 
					document.all("pnltxtDPID").style.display = "inline";
					document.all("pnltxtRegID").style.display = "none";	
					break;
				case "4":
					document.all("pnlClientID").style.display = "none";
					document.all("pnlRcvOther").style.display = "none";	 
					document.all("pnlDPID").style.display = "none";
					document.all("pnlRegID").style.display = "none";
					document.all("pnltxtClientID").style.display = "none";
					document.all("pnltxtRcvOther").style.display = "none";	 
					document.all("pnltxtDPID").style.display = "none";
					document.all("pnltxtRegID").style.display = "none";		
					break;
				case "8":
					document.all("pnlClientID").style.display = "none";
					document.all("pnlRcvOther").style.display = "none";	 
					document.all("pnlDPID").style.display = "none";
					document.all("pnlRegID").style.display = "inline";
					document.all("pnltxtClientID").style.display = "none";
					document.all("pnltxtRcvOther").style.display = "none";	 
					document.all("pnltxtDPID").style.display = "none";
					document.all("pnltxtRegID").style.display = "inline";		
					break;												
				case "16":
					document.all("pnlClientID").style.display = "none";
					document.all("pnlRcvOther").style.display = "inline";	 
					document.all("pnlDPID").style.display = "none";
					document.all("pnlRegID").style.display = "none";	
					document.all("pnltxtClientID").style.display = "none";
					document.all("pnltxtRcvOther").style.display = "inline";	 
					document.all("pnltxtDPID").style.display = "none";
					document.all("pnltxtRegID").style.display = "none";	
					break;																
			}
		}

function clearAll()
{
 document.all("txtDPId").value="";
 document.all("txtClientId").value="";
 document.all("txtRemark").value="";
 document.all("cmbRcvFrom").value="";
 document.all("cmbStatus").value="";
 document.all("txtInwardID").value="";
 document.all("txtDescription").value="";
 document.all("txtRcvDate").value="";
 document.all("txtForwardTo").value="";
 document.all("cmbDocType").value=""; 
 document.all("chkForwarded").checked=false; 
 document.all("chkDispatchToHo").checked=false;
 document.all("txtClientName").value="";
 document.all("txtDPName").value="";
 document.all("txtRegistrarName").value="";
 document.all("txtClientName").value="";	
 document.all("txtDPName").value="";
 document.all("txtRegistrarName").value="";
}
		
		
					
function setReturnValue(INWARD_SR_NO,DOCUMENT_TYPE_DESC,RECEIVED_FROM,RECEIVED_DATE,REMARK,STATUS,DOCUMENT_STATUS_DESC,DISPATCH_TO_HO,FORWARDED_TO,ENTRY_BY, RECEIVED_FROM_CODE, DOCUMENT_TYPE_CODE,DOC_TYPE_DESC, Received_From_Desc,MODIFICATION_DOC_STATUS)
{
document.all("hdnInwardID").value = INWARD_SR_NO;

  var word=RECEIVED_FROM.split("-");
 clearAll();
 DocTypeChange(DOCUMENT_TYPE_CODE);
 RcvFromChange(RECEIVED_FROM_CODE);
 
 if(RECEIVED_FROM_CODE==1)
	document.all("txtClientName").value=Received_From_Desc;
 if(RECEIVED_FROM_CODE==2)
	document.all("txtDPName").value=Received_From_Desc;
 if(RECEIVED_FROM_CODE==8)
	document.all("txtRegistrarName").value=Received_From_Desc;
 
 document.all("pnlInwardID").style["display"]="inline"; 
 document.all("pnltxtInwardID").style["display"]="inline"; 
 document.all("cmdSave").value = "Update";
 document.all("cmdSave").accessKey = "U";
 
 
 document.all("txtDPId").value=word[1]
 document.all("txtClientId").value=word[1].substring(8,16);
  document.all("txtClientId").readOnly = true;
 document.all("txtSearchRegistrarCode").value=word[1];
 document.all("txtRcvFromDesc").value=word[1];
 document.all("txtRemark").value=REMARK;
 document.all("cmbRcvFrom").value=RECEIVED_FROM_CODE;
 document.all("cmbStatus").value=STATUS;
 document.all("txtInwardID").value=INWARD_SR_NO;
 document.all("txtDescription").value=DOC_TYPE_DESC;
 document.all("txtRcvDate").value=RECEIVED_DATE;
 document.all("txtForwardTo").value=FORWARDED_TO;
 document.all("cmbDocType").value=DOCUMENT_TYPE_CODE;
  try{document.all("lstStatus").value=MODIFICATION_DOC_STATUS;}catch(e){}
 document.all("cmbDocType").disabled = true;
 document.all("cmdSearchClient").disabled = true;
 document.all("cmbRcvFrom").disabled = true; 
  
 if(DISPATCH_TO_HO == "YES")
 document.all("chkDispatchToHo").checked=true; 
 else
 document.all("chkDispatchToHo").checked=false;

if(FORWARDED_TO.trim() != "")
 document.all("chkForwarded").checked=true; 
 else
 document.all("chkForwarded").checked=false;
 
if (STATUS == 1004 || STATUS == 1005)
	document.all("cmdSave").disabled  = true;
else
	document.all("cmdSave").disabled  = false;

}
function window_cancel()
 {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
 }
function window_onunload() 
{
    if(lastRowSelected != null)
		window.returnValue = RetVal;
	else window.returnValue = null;	
		return true;    
}
function Row_ondblclick()
{
	window_onunload();
}

</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH rowspan="2">ID</TH>
<TH rowspan="2">INWARD NO</TH>
<TH rowspan="2">DOCUMENT TYPE</TH>
<TH rowspan="2">RECEIVED FROM</TH>
<TH rowspan="2">RECEIVED DATE</TH>
<TH rowspan="2">REMARK</TH>
<TH rowspan="2">STATUS</TH>
<TH rowspan="2">DISPATCH TO HO</TH>
<TH rowspan="2">FORWARDED TO</TH>
<TH rowspan="2">MODIFICATION STATUS</TH>
<!--<TH rowspan="2">tp</TH>
<TH rowspan="2">Document code</TH>-->
</TR>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DTS_INWARD">
 <script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue("<xsl:value-of select="INWARD_SR_NO"/>",
"<xsl:value-of select="DOCUMENT_TYPE_DESC"/>",
"<xsl:value-of select="RECEIVED_FROM"/>",
"<xsl:value-of select="RECEIVED_DATE"/>",
"<xsl:value-of select="REMARK"/>",
"<xsl:value-of select="STATUS"/>",
"<xsl:value-of select="DOCUMENT_STATUS_DESC"/>",
"<xsl:value-of select="DISPATCH_TO_HO"/>",
"<xsl:value-of select="FORWARDED_TO"/>",
"<xsl:value-of select="ENTRY_BY"/>",
"<xsl:value-of select="RECEIVED_FROM_CODE"/>",
"<xsl:value-of select="DOCUMENT_TYPE_CODE"/>",
"<xsl:value-of select="DOC_TYPE_DESC"/>",
"<xsl:value-of select="RECEIVED_FROM_DESC"/>",
"<xsl:value-of select="MODIFICATION_DOC_STATUS"/>")
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<TD><xsl:value-of select="ID"/></TD>
<TD><xsl:value-of select="INWARD_SR_NO"/></TD>
<TD><xsl:value-of select="DOCUMENT_TYPE_DESC"/></TD>
<TD><xsl:value-of select="RECEIVED_FROM"/></TD>
<TD><xsl:value-of select="RECEIVED_DATE"/></TD>
<TD><xsl:value-of select="REMARK"/></TD>
<TD><xsl:value-of select="DOCUMENT_STATUS_DESC"/></TD>
<TD><xsl:value-of select="DISPATCH_TO_HO"/></TD>
<TD><xsl:value-of select="FORWARDED_TO"/></TD>
<TD><xsl:value-of select="MODIFICATION_DOC_STATUS"/></TD>
<!--<TD><xsl:value-of select="RECEIVED_FROM_CODE"/></TD>
<TD><xsl:value-of select="DOCUMENT_TYPE_CODE"/></TD>-->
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
  