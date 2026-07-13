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
			{//If document type is Other Check Inward Document Type Master
				try{document.all("pnlDesc").style.display = "inline";}catch(e){}
				try{document.all("pnltxtDesc").style.display = "inline";}catch(e){}
			}
			else
			{
				try{document.all("pnlDesc").style.display = "none";}catch(e){}
				try{document.all("pnltxtDesc").style.display = "none";}catch(e){}
			}
		}
	
	function RcvFromChange(RECEIVED_FROM_CODE)
		{	//alert(document.all("cmbRcvFrom").selectedIndex = RcvFrom;
			switch(RECEIVED_FROM_CODE)
			{ 
				case "1":
					try{document.all("pnlClientID").style.display = "inline";}catch(e){}
					try{document.all("pnlRcvOther").style.display = "none";}catch(e){}
					try{document.all("pnlDPID").style.display = "none";}catch(e){}
					try{document.all("pnlRegID").style.display = "none";}catch(e){}
					try{document.all("pnltxtClientID").style.display = "inline";}catch(e){}
					try{document.all("pnltxtRcvOther").style.display = "none";}catch(e){}
					try{document.all("pnltxtDPID").style.display = "none";}catch(e){}
					try{document.all("pnltxtRegID").style.display = "none";}catch(e){}		
					break;
				case "2":
					try{document.all("pnlClientID").style.display = "none";}catch(e){}
					try{document.all("pnlRcvOther").style.display = "none";}catch(e){}
					try{document.all("pnlDPID").style.display = "inline";}catch(e){}
					try{document.all("pnlRegID").style.display = "none";	}catch(e){}
					try{document.all("pnltxtClientID").style.display = "none";}catch(e){}
					try{document.all("pnltxtRcvOther").style.display = "none";	 }catch(e){}
					try{document.all("pnltxtDPID").style.display = "inline";}catch(e){}
					try{document.all("pnltxtRegID").style.display = "none";	}catch(e){}
					break;
				case "4":
					try{document.all("pnlClientID").style.display = "none";}catch(e){}
					try{document.all("pnlRcvOther").style.display = "none";	 }catch(e){}
					try{document.all("pnlDPID").style.display = "none";}catch(e){}
					try{document.all("pnlRegID").style.display = "none";}catch(e){}
					try{document.all("pnltxtClientID").style.display = "none";}catch(e){}
					try{document.all("pnltxtRcvOther").style.display = "none";	 }catch(e){}
					try{document.all("pnltxtDPID").style.display = "none";}catch(e){}
					try{document.all("pnltxtRegID").style.display = "none";		}catch(e){}
					break;
				case "8":
					try{document.all("pnlClientID").style.display = "none";}catch(e){}
					try{document.all("pnlRcvOther").style.display = "none";	 }catch(e){}
					try{document.all("pnlDPID").style.display = "none";}catch(e){}
					try{document.all("pnlRegID").style.display = "inline";}catch(e){}
					try{document.all("pnltxtClientID").style.display = "none";}catch(e){}
					try{document.all("pnltxtRcvOther").style.display = "none";	 }catch(e){}
					try{document.all("pnltxtDPID").style.display = "none";}catch(e){}
					try{document.all("pnltxtRegID").style.display = "inline";		}catch(e){}
					break;												
				case "16":
					try{document.all("pnlClientID").style.display = "none";}catch(e){}
					try{document.all("pnlRcvOther").style.display = "inline";	 }catch(e){}
					try{document.all("pnlDPID").style.display = "none";}catch(e){}
					try{document.all("pnlRegID").style.display = "none";	}catch(e){}
					try{document.all("pnltxtClientID").style.display = "none";}catch(e){}
					try{document.all("pnltxtRcvOther").style.display = "inline";	 }catch(e){}
					try{document.all("pnltxtDPID").style.display = "none";}catch(e){}
					try{document.all("pnltxtRegID").style.display = "none";	}catch(e){}
					break;																
			}
		}

function clearAll()
{
 try{document.all("txtDPId").value="";}catch(e){}
 try{document.all("txtClientId").value="";}catch(e){}
 try{document.all("txtRemark").value="";}catch(e){}
 try{document.all("cmbRcvFrom").value="";}catch(e){}
 try{document.all("cmbStatus").value="";}catch(e){}
 try{document.all("txtInwardID").value="";}catch(e){}
 try{document.all("txtDescription").value="";}catch(e){}
 try{document.all("txtRcvDate").value="";}catch(e){}
 try{document.all("txtForwardTo").value="";}catch(e){}
 try{document.all("cmbDocType").value="";}catch(e){} 
 try{document.all("chkForwarded").checked=false;}catch(e){}
 try{document.all("chkDispatchToHo").checked=false;}catch(e){}
 try{document.all("txtClientName").value="";}catch(e){}
 try{document.all("txtDPName").value="";}catch(e){}
 try{document.all("txtRegistrarName").value="";}catch(e){}
 try{document.all("txtClientName").value="";}catch(e){}
 try{document.all("txtDPName").value="";}catch(e){}
 try{document.all("txtRegistrarName").value="";}catch(e){}
}
		
		
					
function setReturnValue(INWARD_SR_NO,DOCUMENT_TYPE_DESC,RECEIVED_FROM,RECEIVED_DATE,REMARK,STATUS,DOCUMENT_STATUS_DESC,DISPATCH_TO_HO,FORWARDED_TO,ENTRY_BY, RECEIVED_FROM_CODE, DOCUMENT_TYPE_CODE,DOC_TYPE_DESC, Received_From_Desc,MODIFICATION_DOC_STATUS)
{
//alert("INWARD_SR_NO="+INWARD_SR_NO+"DOCUMENT_TYPE_DESC="+DOCUMENT_TYPE_DESC+"RECEIVED_FROM="+RECEIVED_FROM+"RECEIVED_DATE="+RECEIVED_DATE+"REMARK="+REMARK+"STATUS="+STATUS+"DOCUMENT_STATUS_DESC="+DOCUMENT_STATUS_DESC+"DISPATCH_TO_HO="+DISPATCH_TO_HO+"FORWARDED_TO="+FORWARDED_TO+"ENTRY_BY="+ENTRY_BY);
  var word=RECEIVED_FROM.split("-");
//alert(RECEIVED_FROM_CODE);
 clearAll();
 DocTypeChange(DOCUMENT_TYPE_CODE);
 RcvFromChange(RECEIVED_FROM_CODE);
 
 try{if(RECEIVED_FROM_CODE==1)
	document.all("txtClientName").value=Received_From_Desc;}catch(e){}
 try{if(RECEIVED_FROM_CODE==2)
	document.all("txtDPName").value=Received_From_Desc;}catch(e){}
 try{if(RECEIVED_FROM_CODE==8)
	document.all("txtRegistrarName").value=Received_From_Desc;}catch(e){}
 
 try{document.all("pnlInwardID").style["display"]="inline"; }catch(e){}
 try{document.all("pnltxtInwardID").style["display"]="inline"; }catch(e){}
 try{document.all("cmdSave").value = "Update";}catch(e){}
 try{document.all("cmdSave").accessKey = "U";}catch(e){}
 
 
 try{document.all("txtDPId").value=word[1]}catch(e){}
 try{document.all("txtClientId").value=word[1];}catch(e){}
 try{document.all("txtSearchRegistrarCode").value=word[1];}catch(e){}
 try{document.all("txtRcvFromDesc").value=word[1];}catch(e){}
 try{document.all("txtRemark").value=REMARK;}catch(e){}
 try{document.all("cmbRcvFrom").value=RECEIVED_FROM_CODE;}catch(e){}
 try{document.all("cmbStatus").value=STATUS;}catch(e){}
 //try{document.all("chkDispatchToHo").value=DISPATCH_TO_HO;}catch(e){}
 try{document.all("txtInwardID").value=INWARD_SR_NO;}catch(e){}
 try{document.all("txtDescription").value=DOC_TYPE_DESC;}catch(e){}
 try{document.all("txtRcvDate").value=RECEIVED_DATE;}catch(e){}
 try{document.all("txtForwardTo").value=FORWARDED_TO;}catch(e){}
 try{document.all("cmbDocType").value=DOCUMENT_TYPE_CODE;}catch(e){}
 try{document.all("lstStatus").value=MODIFICATION_DOC_STATUS;}catch(e){}
 
 
 /*if(STATUS =="1002")
 document.all("chkForwarded").checked=true;
 else
 document.all("chkForwarded").checked=false; */
 
 try{
 if(DISPATCH_TO_HO == "YES")
 document.all("chkDispatchToHo").checked=true; 
 else
 document.all("chkDispatchToHo").checked=false;}catch(e){}


try{document.all("hdnInwardID").value = INWARD_SR_NO;}catch(e){}
//RetVal.INWARD_SR_NO=INWARD_SR_NO;
//RetVal.DOCUMENT_TYPE_DESC=DOCUMENT_TYPE_DESC;
//RetVal.RECEIVED_DATE=RECEIVED_DATE;
//RetVal.RECEIVED_FROM=RECEIVED_FROM;
//RetVal.REMARK=REMARK;
//RetVal.DISPATCH_TO_HO=DISPATCH_TO_HO;
//RetVal.FORWARDED_TO=FORWARDED_TO;
//RetVal.STATUS=STATUS;
//RetVal.DOCUMENT_STATUS_DESC = DOCUMENT_STATUS_DESC;
//RetVal.RECEIVED_FROM_CODE = RECEIVED_FROM_CODE;
//RetVal.DOCUMENT_TYPE_CODE=DOCUMENT_TYPE_CODE;
try{
if (STATUS == 1004 || STATUS == 1005)
	document.all("cmdSave").disabled  = true;
else
	document.all("cmdSave").disabled  = false;}catch(e){}


/*if (DOCUMENT_TYPE_CODE == 5 || RECEIVED_FROM_CODE == 1 ) 
	{
		//alert("recieved from is client");		
		if (STATUS == 1004 || STATUS == 1005)
		{
			var bAns = confirm("This Updation Request For Status "+ DOCUMENT_STATUS_DESC +" Do You Want To Proceed.");
			if(bAns)
				document.all("cmdSave").disabled  = false;				
			else
				return false;
		}
	}*/


	
//document.all("cmdView").disabled  = false;	
//RetVal.ENTRY_BY=ENTRY_BY;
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
"<xsl:value-of select="Received_From_Desc"/>",
"<xsl:value-of select="MODIFICATION_DOC_STATUS"/>")
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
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
  