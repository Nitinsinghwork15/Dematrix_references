<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>

var RecordCount =0;
var lastRowSelected = null; 
var User_ID="";
					
function setReturnValue(LOAN_REQUEST_NO,BO_STATUS,ENTRY_BY)
{
	document.all("hdnMode").value="FORCED";
	if(document.all("hdnUserID").value==ENTRY_BY)
	{
		
		document.all("cmdModify").disabled=false;
		document.all("cmdReject").disabled=true;
		document.all("cmdRelease").disabled=true;
		document.all("cmdCancel").disabled=true;
		document.all("hdnLadsId").value=LOAN_REQUEST_NO;
		document.all("hdnStatus").value=BO_STATUS;
		//alert("Maker Checker Can Not Be Same");
		if(BO_STATUS=="1001")
			return;
	}
	
	if(document.all("lstLoanType").value=="LIQ")
	{
		if(BO_STATUS=="1001" || BO_STATUS=="1011")
		{
			document.all("cmdModify").disabled=false;
			document.all("cmdReject").disabled=false;
			document.all("cmdRelease").disabled=false;
			document.all("cmdCancel").disabled=false;
		}
	}
	
	if(document.all("lstLoanType").value !="LIQ")
	{
		if(BO_STATUS=="1001")
		{
			document.all("cmdModify").disabled=false;
			document.all("cmdReject").disabled=false;
			document.all("cmdRelease").disabled=false;
			document.all("cmdCancel").disabled=false;
		}
	}
	
		
	if(BO_STATUS=="1002" || BO_STATUS=="1013" || BO_STATUS=="1003" )
	{
		document.all("cmdModify").disabled=true;
		document.all("cmdReject").disabled=true;
		document.all("cmdRelease").disabled=true;
		document.all("cmdCancel").disabled=true;
	}
			
	document.all("hdnLadsId").value=LOAN_REQUEST_NO;
	document.all("hdnStatus").value=BO_STATUS;
	
}

			
</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>SR NO</TH>   
<TH>REQUEST NO</TH>   
<TH>LADS ACCT ID</TH>   
<TH>ACCT NAME</TH>   
<TH>ENTRY BY</TH>  
<TH>ENTRY ON</TH>
<TH>BO STATUS</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/VIEW_LOAN_DETAILS">
<!--<script> RecordCount = RecordCount + 1;
		User_ID=document.all("hdnUserID").value;
 </script>-->
<TR bgcolor="#aabbcc">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="LOAN_REQUEST_NO "/>',
'<xsl:value-of select="BO_STATUS "/>',
'<xsl:value-of select="ENTRY_BY "/>');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID"/></TD>
<TD><xsl:value-of select="LOAN_REQUEST_NO"/></TD>
<TD><xsl:value-of select="LADS_ACCT_ID"/></TD>
<TD><xsl:value-of select="ACCT_NAME"/>  </TD>
<TD><xsl:value-of select="ENTRY_BY"/></TD>
<TD><xsl:value-of select="ENTRY_ON"/></TD>
<TD><xsl:value-of select="BO_STATUS_DESC"/></TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<!--<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>-->
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
  