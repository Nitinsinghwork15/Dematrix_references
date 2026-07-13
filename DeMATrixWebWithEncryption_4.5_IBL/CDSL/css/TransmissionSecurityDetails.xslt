<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
	<xsl:template match="/"> 
      <html>            
      <TABLE  BORDER="1" width="100%"  bordercolor="black" cellspacing="0" >  
		<tr class="XMLgridRow">
			<td colspan="7" align="left"><B>Holding Details :</B></td>
		</tr>     
        <tr BGCOLOR="SILVER">    
          <TD align="center">Select<br/>
			<input type="checkBox" >
			<xsl:attribute name="id">chkStatusALL</xsl:attribute>
			<xsl:attribute name="name">chkStatusALL</xsl:attribute>
			<xsl:attribute name="value">ALL</xsl:attribute>
			<xsl:attribute name="onclick">SelectAllReleaseCheckBoxes(this.checked)</xsl:attribute>
			</input>
		</TD>
          <td align="center"><b>Client Id</b></td>          
          <td align="center"><b>ISIN</b></td>    
          <td align="center"><b>Company Name</b></td>
          <td align="center"><b>Account Position</b></td> 
          <td align="center"><b>Inst ID</b></td>           
          <td align="center"><b>Status</b></td> 
        </tr>        
        <xsl:for-each select="NewDataSet/INSTDTLS">
          <tr class="XMLgridRow">	
			<td align="center">				
				<input type="checkBox" > 
					<xsl:attribute name="id">chkStatus</xsl:attribute>
					<xsl:attribute name="name">chkStatus</xsl:attribute>					
					<xsl:attribute name="value"><xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>					
					<xsl:attribute name="onclick">SelectAllReleaseCheckBoxes(this.checked)</xsl:attribute>
				</input>				
			</td>		               			
            <td align="center"><xsl:value-of select="CLIENT_ID" /></td>  
			<td align="center"><xsl:value-of select="ISIN" /></td>        
			<td align="left"><xsl:value-of select="COMPANY_NAME" /></td>         
			<td align="right"><xsl:value-of select="ACCOUNT_POSITION" /></td>
			<td align="center"><xsl:value-of select="INST_ID" /></td>  			
			<td>
				<xsl:choose>
					<xsl:when test="BO_STATUS[. = 1001]">
						Captured At BO
					</xsl:when>
					<xsl:when test="BO_STATUS[. = 1002]">
						Released At BO
					</xsl:when>
					<xsl:when test="BO_STATUS[. = 1003]">
						Canceled AT BO
					</xsl:when>
					<xsl:when test="BO_STATUS[. = 1004]">
						Exported To DPM
					</xsl:when>					
					<xsl:when test="BO_STATUS[. = 1006]">
						Rejected By DPM Import
					</xsl:when>			
					<xsl:when test="BO_STATUS[. = 1007]">
						Captured At DPM
					</xsl:when>						
					<xsl:when test="BO_STATUS[. = 1008]">
						Modified And Released
					</xsl:when>			
					<xsl:when test="BO_STATUS[. = 1013]">
						Rejected At BO 
					</xsl:when>
					<xsl:when test="BO_STATUS[. = 1011]">
						Pending For Double Authorisation 
					</xsl:when>
				</xsl:choose>
			</td>			     
           </tr>
        </xsl:for-each>           
      </TABLE>
      </html>
    </xsl:template>
</xsl:stylesheet>

