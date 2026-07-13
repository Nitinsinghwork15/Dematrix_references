<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:key name="CC_Key" match="NewDataSet/Table" use="concat(CC_ID, CC_NAME)"/>
	<xsl:template match="/"> 
      <html>
      <script>					
      </script> 
      <!-- 
       <table BORDER="2" width="100%" bordercolor="black"><tr><td>
		<TABLE  BORDER="1" width="100%"  bordercolor="white" cellspacing="0" >     
			
			<xsl:for-each select="NewDataSet/Table[count(. | key('CC_Key', concat(CC_ID, CC_NAME))[1])=1]">
	            
				<TR>
		
					<TD><b>CC Id</b></TD>
					<TD ><xsl:value-of select="CC_ID" /> </TD>
					<TD><b>CC Name</b></TD>
					<TD colspan="3"><xsl:value-of select="CC_NAME" /> </TD>
					
					
				</TR>
	            
	            <tr>
					<td><b>Market Type</b></td>
					<td><b>Settl. No</b></td>
					<td  width="30%"><b>Period</b></td>
					<td><b>Dead Line</b></td>
					<td><b>Pay In Date</b></td>
					<td ><b>Pay Out Date</b></td>			
				</tr>
				<xsl:for-each select="key('CC_Key', concat(CC_ID, CC_NAME))">
					<xsl:sort select="CC_ID"/>
					<tr>				
						
						<TD><xsl:value-of select="MARKET_DESCRIPTION" /> </TD>
						<td><xsl:value-of select="CC_SETTLEMENT_NO" /></td>
						<td  width="30%"><b>From: </b><xsl:value-of select="CC_SETTLEMENT_PERIOD_FROM" />
						<b> To: </b><xsl:value-of select="CC_SETTLEMENT_PERIOD_TO" /></td>
						<td><xsl:value-of select="CC_NSDL_DEADLINE_TIME" /></td>
						<td><xsl:value-of select="CC_PAY_IN_DATE" /></td>
						<td ><xsl:value-of select="CC_PAY_OUT_DATE" /></td>								 
						
					</tr>
				</xsl:for-each>          
			</xsl:for-each>   
		</TABLE>  -->
		 
		<TABLE  BORDER="1" width="100%"  bordercolor="white" cellspacing="0" >     
			<tr>
				<td colspan="13" class="XMLgridRow"><b>Instruction Details:</b></td>
			</tr>
			<tr bgcolor="buttonface">
				<th rowspan="2">Branch Location</th>
				<th rowspan="2">Inward Date</th>
				<th rowspan="2">Captured Date</th>
				<th rowspan="2">Inward Count</th>
				<th rowspan="2">Instruction Punched</th>
				<th Colspan="8">Instruction counts in various modes of processing</th>
			</tr>
			<tr bgcolor="buttonface">

				<th>Captured</th>
				<th>Pending Double Authorization</th>
				<th>Authorized</th>
				<th>Cancelled</th>
				<th>Rejected</th>
				<th>DPM Exported</th>
				<th>DPM Rejected</th>
				<th>DPM Captured</th>
			</tr>
			<xsl:for-each select="NewDataSet/Table">
			<tr>
				<xsl:attribute name="style">cursor:hand</xsl:attribute>           
					<td><xsl:value-of select="Location" /> - <xsl:value-of select="NAME" /></td>
					<td><xsl:value-of select="INST_DATE" /></td>
					<td><xsl:value-of select="BizDate" /></td>
					<td><xsl:value-of select="InwardCount" /></td>
					<td><xsl:value-of select="Total_Punched" /></td>
					<td><xsl:value-of select="Capcount" /></td>	
					<td><xsl:value-of select="DblAuth" /></td>	
					<td><xsl:value-of select="RelCount" /></td>	
					<td><xsl:value-of select="CanCount" /></td>	
					<td><xsl:value-of select="RejCnt" /></td>	
					<td><xsl:value-of select="ExpDPM" /></td>	
					<td><xsl:value-of select="DPMRejCnt" /></td>	
					<td><xsl:value-of select="DPMCapCnt" /></td>	
				</tr>
		</xsl:for-each>          
		</TABLE>
			<TABLE  BORDER="1" width="100%"  bordercolor="white" cellspacing="0" >     
			<tr >
				<td colspan="13" class="XMLgridRow"><b>Demat Details:</b></td>
			</tr>
			<tr bgcolor="buttonface">
				<th rowspan="2">Branch Location</th>
				<th rowspan="2">Inward Date</th>
				<th rowspan="2">Captured Date</th>
				<th rowspan="2">Inward Count</th>
				<th rowspan="2">Instruction Punched</th>
				<th Colspan="8">Demat counts in various modes of processing</th>
			</tr>
			<tr bgcolor="buttonface">

				<th>Captured</th>
				<th>Pending Double Authorization</th>
				<th>Authorized</th>
				<th>Cancelled</th>
				<th>Rejected</th>
				<th>DPM Exported</th>
				<th>DPM Rejected</th>
				<th>DPM Captured</th>
			</tr>
			<xsl:for-each select="NewDataSet/Table1">
			<tr>
				<xsl:attribute name="style">cursor:hand</xsl:attribute>           
					<td><xsl:value-of select="Location" /> - <xsl:value-of select="NAME" /></td>
					<td><xsl:value-of select="INST_DATE" /></td>
					<td><xsl:value-of select="BizDate" /></td>
					<td><xsl:value-of select="InwardCount" /></td>
					<td><xsl:value-of select="Total_Punched" /></td>
					<td><xsl:value-of select="Capcount" /></td>	
					<td><xsl:value-of select="DblAuth" /></td>	
					<td><xsl:value-of select="RelCount" /></td>	
					<td><xsl:value-of select="CanCount" /></td>	
					<td><xsl:value-of select="RejCnt" /></td>	
					<td><xsl:value-of select="ExpDPM" /></td>	
					<td><xsl:value-of select="DPMRejCnt" /></td>	
					<td><xsl:value-of select="DPMCapCnt" /></td>	
				</tr>
		</xsl:for-each>          
		</TABLE>
		<TABLE  BORDER="1" width="100%"  bordercolor="white" cellspacing="0" >     
			<tr>
				<td colspan="2" class="XMLgridRow"><b>Correspondance with RTA:</b></td>
			</tr>
			<tr bgcolor="buttonface">
				<td width="75%"><b>Description</b></td>
				<td width="25%"><b>Count</b></td>
			</tr>
			<xsl:for-each select="NewDataSet/Table2">
			<tr>
				<xsl:attribute name="style">cursor:hand</xsl:attribute>           
				<td width="25%"><xsl:value-of select="DESCRIPTION" /></td>
				<td width="75%"><xsl:value-of select="COUNT" /></td>															 
			</tr>
		</xsl:for-each>
		</TABLE>
		<TABLE  BORDER="1" width="100%"  bordercolor="white" cellspacing="0" >     
			<tr>
				<td colspan="5" class="XMLgridRow"><b>Inward during the day:</b></td>
			</tr>
			<tr bgcolor="buttonface">
				<td><b>Branch Location</b></td>
				<td><b>Document Type</b></td>
				<td><b>Inwarded</b></td>
				<td><b>Processed</b></td>
				<td><b>Pending</b></td>
			</tr>
			
			<xsl:for-each select="NewDataSet/Table3">
			<tr>
				<xsl:attribute name="style">cursor:hand</xsl:attribute>           
				<td><xsl:value-of select="LOCATION_ID" />-<xsl:value-of select="LOCATION_NAME" /></td>						
				<td><xsl:value-of select="DOCUMENT_TYPE_DESC" /></td>						
				<td><xsl:value-of select="TOTAL_COUNT" /></td>								 
				<td><xsl:value-of select="PROCESSED_COUNT" /></td>								 
				<td><xsl:value-of select="PENDING_COUNT" /></td>								 
			</tr>
		</xsl:for-each>         
		</TABLE>
		<TABLE  BORDER="1" width="100%"  bordercolor="white" cellspacing="0" >     
			<tr>
				<td colspan="5" class="XMLgridRow"><b>Total Inward Pendancy Till date:</b></td>
			</tr>
			<tr bgcolor="buttonface">
				<td><b>Branch Location</b></td>
				<td><b>Document Type</b></td>
				<td><b>Pending for processing</b></td>
				<td><b>Pending for dispatch</b></td>
				<td><b>Unconfirmed dispatch At HO</b></td>
			</tr>
			<xsl:for-each select="NewDataSet/Table4">
			<tr>
				<xsl:attribute name="style">cursor:hand</xsl:attribute>           
				<td><xsl:value-of select="LOCATION_ID" />-<xsl:value-of select="LOCATION_NAME" /></td>						
				<td><xsl:value-of select="DOCUMENT_TYPE_DESC" /></td>						
				<td><xsl:value-of select="PENDING_FOR_PROCESSING" /></td>								 
				<td><xsl:value-of select="PENDING_FOR_DISPATCH" /></td>								 
				<td><xsl:value-of select="UNCONFIRMED_DISPATCH" /></td>								 
			</tr>
		</xsl:for-each>         
		</TABLE>
	<TABLE  BORDER="1" width="100%"  bordercolor="white" cellspacing="0" >     
			<tr>
				<td class="XMLgridRow"><b>Other Processes:</b></td>
			</tr>
			<xsl:for-each select="NewDataSet/Table5">
			<tr>
				<td><xsl:value-of select="DESCRIPTION" /></td>
			</tr>
			</xsl:for-each>
		</TABLE> 
		
		
		
		   
      </html>
    </xsl:template>
</xsl:stylesheet>
