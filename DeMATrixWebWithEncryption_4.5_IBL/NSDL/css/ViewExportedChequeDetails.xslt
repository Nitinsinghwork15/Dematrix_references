<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">	
	<xsl:key name="BATCH_NO_KEY" match="VoucherDetails" use="BATCH_NO"/>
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
			<xsl:apply-templates select="NewDataSet" mode="BATCH_NO"/>			
		</BODY>
		</HTML>
	</xsl:template>	
	<xsl:template match="NewDataSet" mode="BATCH_NO">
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
				</THEAD>
				
				<xsl:for-each select="VoucherDetails[count(. | key('BATCH_NO_KEY',BATCH_NO)[1])=1]">					
				<TBODY>				
					<script> RecordCount = RecordCount + 1; </script>
					<TR bgcolor="#aabbdd">						
						<TD align="left" colspan="11">
						<font color="blue">		
							<input name="optBatchNo" type="radio">
								<xsl:attribute name="value"><xsl:value-of select="BATCH_NO"/></xsl:attribute>
							</input>Batch Number: <b><xsl:value-of select="BATCH_NO"/> </b>
						</font>	
						</TD>	
					</TR>
					<!--<xsl:for-each select="VoucherDetails[count(. | key('VOUCHER_ID_KEY',VOUCHER_NO)[1])=1]"> 
					 <xsl:for-each select="key('BATCH_NO_KEY', BATCH_NO)">-->
					
						<xsl:for-each select="key('BATCH_NO_KEY', BATCH_NO)[count(. | key('VOUCHER_ID_KEY',VOUCHER_NO)[1])=1]">
							<TR class="XMLgridRow">													
								<xsl:attribute name="style">cursor:hand</xsl:attribute>
								<xsl:attribute name="onclick">
										setValues("<xsl:value-of select="VOUCHER_NO" />","<xsl:value-of select="REFERENCE_REJECTION_ID" />","<xsl:value-of select="STATUS" />");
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
								<TD width="30%">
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
							</font>
							</TR>	
							
					</xsl:for-each>	
					</TBODY>				
				</xsl:for-each>				
			</TABLE>
			<TABLE BORDER="1" width="100%" BGCOLOR="SILVER">				
			<TR align="right">
				<TD><B>Grant Total : <xsl:value-of select="format-number(sum(VoucherDetails/AMOUNT),'0.00')"/></B></TD>
				</TR>
				</TABLE>
		</font>	
	</xsl:template>	
</xsl:stylesheet>


<!--
<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

<xsl:template match="NewDataSet" mode="grp_BatchNo">
<xsl:for-each select="VoucherDetails[count(. | key('BatchNo_Key', concat(BATCH_NO,BATCH_NO))[1])=1]">
<TR bgcolor="#aabbdd">
	
	<TD colspan="3">
	<font color="blue">
		
		<input name="optBatchNo" type="radio">
		<xsl:attribute name="value"><xsl:value-of select="BATCH_NO"/></xsl:attribute>
		</input>
		Batch Number : <b><xsl:value-of select="BATCH_NO"/> </b>
	</font>
	</TD>
	<TD colspan="5">
	<font color="blue">
		Exported By :<xsl:value-of select="EXPORTED_BY"/> On : <xsl:value-of select="EXPORTED_ON"/>
	</font>
	</TD>
	
</TR>
<xsl:for-each select="key('BatchNo_Key', concat(BATCH_NO, BATCH_NO))">
            <xsl:sort select="VOUCHER_NO"/>
		<TR class="XMLgridRow">
		<xsl:attribute name="style">cursor:hand
		</xsl:attribute>
		<font size="2">
			<TD><xsl:value-of select="VOUCHER_NO"/> </TD>
			<TD><xsl:value-of select="CHEQUE_NO"/></TD>
			<TD align="center"><xsl:value-of select="CHEQUE_DATE"/></TD>
			<TD><xsl:value-of select="VOUCHER_NARRATION"/></TD>
			<TD><xsl:value-of select="BANK_NAME"/></TD>
			<TD><xsl:value-of select="FAVOURING"/></TD>
			<TD align="center"><xsl:value-of select="AC_CODE"/></TD>
			<TD align="right"><xsl:value-of select="AMOUNT"/></TD>
		</font>
		</TR>
</xsl:for-each>		
</xsl:for-each>

</xsl:template>
<xsl:key name="BatchNo_Key" match="VoucherDetails" use="concat(BATCH_NO,BATCH_NO)"/>

<xsl:template match="/">

<HTML> 
<script>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var drn="";
var User_ID="";
var RlsCount = 0 ;
var Mode = "" ;
					
		

</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>VOUCHER NO</TH> 
	<TH>CHEQUE NO</TH> 
	<TH>CHEQUE DATE</TH>   
	<TH>VOUCHER NARRATION</TH>
	<TH>BANK NAME</TH>
	<TH>FAVOURING</TH>
	<TH>RECEIVED FROM</TH>
	<TH>AMOUNT</TH>
</THEAD>
<TBODY>
<xsl:apply-templates select="NewDataSet" mode="grp_BatchNo"/>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>
-->