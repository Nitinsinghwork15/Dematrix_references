<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
	<xsl:key name="VOUCHER_ID_KEY" match="VoucherDetails" use="VOUCHER_NO"/>
	<xsl:template match="/">
		<HTML> 
			<script>
				var RlsCount = 0 ;
				var RecordCount =0;
				var Amount =0;
				var retVal = new Object();
				var lastRowSelected = null; 
				var drn="";
				var User_ID="";
				var RlsCount = 0 ;
				var Mode = "" ;
									
				function setValues(VoucherNo, LastModifiedOn,Status)
				{
					document.all("hdnVoucherNo").value		= "";
					document.all("hdnVoucherNo").value		= VoucherNo;
					document.all("hdnLastModifiedOn").value = "";	
					document.all("hdnVoucherStatus").value  = Status;					
				}
			</script>
		<BODY>
			<xsl:apply-templates select="NewDataSet" mode="VOUCHER_NO"/>
		</BODY>
		</HTML>
	</xsl:template>
	<xsl:template match="NewDataSet" mode="VOUCHER_NO">
		<font size="1">
			<TABLE BORDER="1" width="100%">				
				<THEAD BGCOLOR="SILVER">
					<TH>Voucher No</TH> 
					<TH>Receipt Date</TH> 
					<TH>Receipt Type</TH>   					
					<TH>Cheque Date</TH>  
					<TH>Cheque No</TH> 					 
					<TH>MICR,Bank Details</TH>	
					<TH>Amount</TH>
					<TH>Favouring</TH>
					<TH>Entry By/On</TH>
					<TH>Auth By/On</TH>
					<TH>Client Details</TH>	
					<TH>Status</TH>					
				</THEAD>
						
				<xsl:for-each select="VoucherDetails[count(. | key('VOUCHER_ID_KEY',VOUCHER_NO)[1])=1]">					
					<TBODY>					
					<script> RecordCount = RecordCount + 1; </script>
					<TR class="XMLgridRow">
					<xsl:attribute name="style">cursor:hand</xsl:attribute>
					<xsl:attribute name="onclick">
							setValues
								("<xsl:value-of select="VOUCHER_NO" />","<xsl:value-of select="REFERENCE_REJECTION_ID" />","<xsl:value-of select="STATUS" />");
							if(lastRowSelected != null)
								lastRowSelected.className="XMLgridRow";		
							this.className="XMLgridRow_selected";
							lastRowSelected = this; 				
							</xsl:attribute>

						<font size="2">
						<TD><xsl:value-of select="VOUCHER_NO"/> </TD>
						<TD><xsl:value-of select="VOUCHER_DATE"/> </TD>
						<TD><xsl:value-of select="VOUCHER_TYPE_DESCRIPTION"/></TD>
						<TD><xsl:value-of select="CHEQUE_DATE"/></TD>
						<TD><xsl:value-of select="CHEQUE_NO"/></TD>
																		
						<TD width="13%">
							<xsl:choose>
								<xsl:when test="MICR[. != '']">
									<xsl:value-of select="MICR"/>
								</xsl:when>				
							</xsl:choose>
							<br/>
							<xsl:value-of select="BANK_NAME"/>
						</TD>	
						<TD align="right">						
							<xsl:value-of select="format-number(sum(key('VOUCHER_ID_KEY', VOUCHER_NO)/AMOUNT),'0.00')"/>						
						</TD>										
						<TD><xsl:value-of select="FAVOURING"/></TD>	
						<TD><xsl:value-of select="ENTRY_BY"/><BR/><xsl:value-of select="ENTRY_DATE"/></TD>	
						<TD><xsl:value-of select="AUTHORISED_BY"/><BR/><xsl:value-of select="AUTHORISED_DATE"/></TD>	
						
						<TD >
							<TABLE cellSpacing="0" cellPadding="0" border="1"  bordercolor="black" width="100%">
								<xsl:for-each select="key('VOUCHER_ID_KEY', VOUCHER_NO)">								
									<TR>
										<TD colspan="3"><xsl:value-of select="FIRST_HOLDER_NAME"/></TD>																							
									</TR>
									<TR >
										<TD width="40%"><xsl:value-of select="AC_CODE"/></TD>
											
										<TD align="right" width="12%">Rs. </TD>
										<TD align="right">
											<SPAN><font color="blue">
											<xsl:value-of select="AMOUNT"/></font></SPAN>
										</TD>
									</TR>																				
								</xsl:for-each>									
							</TABLE>
						</TD>
						<TD align="center">
						<xsl:choose>
							<xsl:when test="STATUS[. = 1001]">
								Captured
							</xsl:when>
							<xsl:when test="STATUS[. = 1002]">
								Authorised
								<input type="checkBox" >
									<xsl:attribute name="id">chkSelect</xsl:attribute>
									<xsl:attribute name="name">chkSelect</xsl:attribute>
									<xsl:attribute name="value"><xsl:value-of select="VOUCHER_NO" /></xsl:attribute>
								</input>
							</xsl:when>
							<xsl:when test="STATUS[. = 1003]">
								Cancelled
							</xsl:when>							
						</xsl:choose>	
						<xsl:value-of select="REMARKS" />	
						</TD>	
					</font>
					</TR>
					</TBODY>
				</xsl:for-each>	
				<TR BGCOLOR="SILVER">
				<TD colspan="10" align="right"><B>Grant Total : </B></TD>
				<td align="right"><b><xsl:value-of select="format-number(sum(VoucherDetails/AMOUNT),'0.00')"/></b></td>
				<td></td></TR>			
			</TABLE>
		</font>
	</xsl:template>	
</xsl:stylesheet>



<!--<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="NewDataSet" mode="VOUCHER_NO">
<xsl:for-each select="VoucherDetails[count(. | key('VOUCHER_ID_KEY', concat(VOUCHER_NO,VOUCHER_NO))[1])=1]">
<TR bgcolor="#aabbdd">	
	<xsl:attribute name="style">cursor:hand</xsl:attribute>
	<xsl:attribute name="onclick">
			setValues("<xsl:value-of select="VOUCHER_NO" />","<xsl:value-of select="REFERENCE_REJECTION_ID" />","<xsl:value-of select="STATUS" />");			 				
	</xsl:attribute>
	<TD colspan="3" height="25px">
		<font color="blue">				
			Voucher Number: <b><xsl:value-of select="VOUCHER_NO"/> </b>
		</font>
	</TD> 
	<TD colspan="5">
		<font color="blue">	
			<xsl:choose>
				<xsl:when test="STATUS[. = 1001]">
					Captured
				</xsl:when>
				<xsl:when test="STATUS[. = 1002]">
					Exported  By: <xsl:value-of select="EXPORTED_BY"/> On: <xsl:value-of select="EXPORTED_ON"/>
				</xsl:when>
				<xsl:when test="STATUS[. = 1003]">
					Cancelled
				</xsl:when>
			</xsl:choose>	
		</font>	
	</TD>						
</TR>
<xsl:for-each select="key('VOUCHER_ID_KEY', concat(VOUCHER_NO, VOUCHER_NO))">
            <xsl:sort select="VOUCHER_NO"/>
		<TR class="XMLgridRow">
		<xsl:attribute name="style">cursor:hand
		</xsl:attribute>
		<font size="2">			
			<TD align="center"><xsl:value-of select="VOUCHER_DATE"/></TD>
			<TD><xsl:value-of select="VOUCHER_NARRATION"/></TD>
			<TD><xsl:value-of select="FAVOURING"/></TD>
			<TD><xsl:value-of select="CHEQUE_NO"/></TD>
			<TD align="center"><xsl:value-of select="CHEQUE_DATE"/></TD>
			<TD align="left" width="25%"><xsl:value-of select="BANK_NAME"/><br/>
				<xsl:choose>
					<xsl:when test="MICR[. != '']">
						MICR - <xsl:value-of select="MICR"/>
					</xsl:when>				
				</xsl:choose>			
			</TD>	
			<TD align="center"><xsl:value-of select="AC_CODE"/></TD>						
			<TD align="right">Rs. <xsl:value-of select="AMOUNT"/></TD>
		</font>
		</TR>
</xsl:for-each>		
</xsl:for-each>
</xsl:template>
<xsl:key name="VOUCHER_ID_KEY" match="VoucherDetails" use="concat(VOUCHER_NO,VOUCHER_NO)"/>
<xsl:template match="/">

<HTML> 
<script>
	var RlsCount = 0 ;
	var RecordCount =0;
	var Amount =0;
	var retVal = new Object();
	var lastRowSelected = null; 
	var drn="";
	var User_ID="";
	var RlsCount = 0 ;
	var Mode = "" ;
						
	function setValues(VoucherNo, LastModifiedOn,Status)
	{		
		document.all("hdnVoucherNo").value		= "";
		document.all("hdnVoucherNo").value		= VoucherNo;
		document.all("hdnLastModifiedOn").value = "";	
		document.all("hdnVoucherStatus").value  = Status;					
	}
</script>
<BODY>
<font size="1">
	<TABLE BORDER="1" width="100%">				
		<THEAD BGCOLOR="SILVER">			
			<TH>Receipt Date</TH> 
			<TH>Voucher Type</TH>   
			<TH>Favouring</TH> 
			<TH>Cheque No</TH>   
			<TH>Cheque Date</TH>   
			<TH>Bank Details</TH>	
			<TH>Received From</TH>							
			<TH>Amount</TH>		
		</THEAD>
		<TBODY>
			<xsl:apply-templates select="NewDataSet" mode="VOUCHER_NO"/>
		</TBODY>
	</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>
-->