<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
	var lastRowSelected = null; 	
	var RecordCount =0;	
	
	function setValues(ClientId,StmtYear,StmtNo,Address1,Address2,Address3,Address4,Pin,
	Email1,Email2,Email3,Remark,StmtMonth,StmtType,DispatchType,RefRejId,LastModifiedOn)
	{			
		document.all("txtClientID").value = ClientId;		
		document.all("txtStmtYear").value =StmtYear ;
		if(StmtNo !=null)
			document.all("txtStatementNo").value = StmtNo;
		document.all("txtAddress").value =Address1 ;
		document.all("txtStreet").value = Address2;
		document.all("txtLocality").value =Address3 ;
		document.all("txtCity").value = Address4;
		document.all("txtPIN").value =Pin ;
		document.all("txtEmailID1").value = Email1;
		document.all("txtEmailID2").value =Email2 ;
		document.all("txtEmailID3").value = Email3;
		document.all("txtRemark").value =Remark ;
		document.all("hdnRejectionId").value =RefRejId ;
		document.all("hdnLastModifiedOn").value =LastModifiedOn ;			
		document.all("lstStmtMonth").selectedIndex = StmtMonth.trim();
		
		if(StmtType.trim()=="TRANSACTION")
			document.all("lstStmtType").selectedIndex =1 ;
		else if(StmtType.trim() =="HOLDING")
			document.all("lstStmtType").selectedIndex =2;	
					
		if(DispatchType =="PHYSICAL")
		{			
			document.all("lstDiapatchMode").selectedIndex =0 ;
			document.all("trAddressDtls").style.display = "inline";
			document.all("trEmailDtls").style.display = "none";
		}
		else if (DispatchType =="EMAIL")
		{
			document.all("lstDiapatchMode").selectedIndex =1 ;
			document.all("trEmailDtls").style.display="inline";	
			document.all("trAddressDtls").style.display="none";	
		}
		else if (DispatchType =="BOTH")
		{
			document.all("lstDiapatchMode").selectedIndex =2 ;	
			document.all("trAddressDtls").style.display = "inline";
			document.all("trEmailDtls").style.display = "inline";		
		}		
		document.all("cmdUpdate").style.display="inline";
		document.all("cmdDelete").style.display="inline";
		document.all("cmdSave").style.display="none";
		document.all("cmdNew").style.display="none";
	}		
</script>
<HEAD>	
</HEAD>

<BODY>
<font size="1">
<TABLE BORDER="1" WIDTH="100%"> 
	<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
		<TH> Client ID </TH>
		<TH> Type </TH>		
		<TH width="13%"> Month</TH>			
		<TH> Dispatch Type</TH>		
		<TH> Entry On/ By</TH>		
	</THEAD>
	<TBODY>
		                
		<xsl:for-each select="NewDataSet/GetClients">	
		<script> RecordCount = RecordCount + 1; </script>	
		<TR class="XMLgridRow">	
		<xsl:attribute name="onclick">	
		setValues
			(
				"<xsl:value-of select="CLIENT_ID" />",
				"<xsl:value-of select="STATEMENT_YEAR" />",
				"<xsl:value-of select="INVOICE_NO" />",
				"<xsl:value-of select="ADDRESS1" />",
				"<xsl:value-of select="ADDRESS2" />",
				"<xsl:value-of select="ADDRESS3" />",
				"<xsl:value-of select="ADDRESS4" />",
				"<xsl:value-of select="PIN" />",
				"<xsl:value-of select="EMAIL_ID1" />",
				"<xsl:value-of select="EMAIL_ID2" />",										
				"<xsl:value-of select="EMAIL_ID3" />",
				"<xsl:value-of select="DISPATCH_FAILURE_REASON" />",	
				"<xsl:value-of select="STATEMENT_MONTH " />",	
				"<xsl:value-of select="STATEMENT_TYPE" />",	
				"<xsl:value-of select="DISPATCH_TYPE" />",	
				"<xsl:value-of select="REJECTION_ID" />",			
				"<xsl:value-of select="LAST_MODIFIED_ON" />"	
			);			
		if(lastRowSelected != null)
			lastRowSelected.className="XMLgridRow";		
		this.className="XMLgridRow_selected";
		lastRowSelected = this; 
		
		</xsl:attribute>		
			<TD> <xsl:value-of select="CLIENT_ID" /> </TD>
			<TD> <xsl:value-of select="STATEMENT_TYPE" /> </TD>					
			<TD> <xsl:value-of select="STATEMENT_MONTH_YEAR" /></TD>
			<TD> <xsl:value-of select="DISPATCH_TYPE" /> </TD>					
			<TD> On:<xsl:value-of select="ENTRY_ON" />   By: <xsl:value-of select="ENTRY_BY" /></TD>						
		</TR>
		</xsl:for-each>
	</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
	document.all("ResultSpan").style.display="inline";
}
</script>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
  