<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/"> 
      <html>
      <b>Client Information</b>
      <STYLE>
		#ClientDTLS td{
		padding:4px;
		}
		#ClientDTLS td.BGCOLOR{
		background-color:"SILVER";
		}
      </STYLE>
      <TABLE id="ClientDTLS"  BORDER="1" width="100%"  bordercolor="black" cellspacing="0" >                
				 <xsl:apply-templates select="NewDataSet/CLIENTDTLS"/>               
        </TABLE>
      </html>
      </xsl:template>
      
      <xsl:template match="CLIENTDTLS">
      <tr>      
		
		<td align="left" class="BGCOLOR"><b>Type</b></td><td align="left"><xsl:value-of select="BENEFICIARY_TYPE_DESCRIPTION" /></td>
		<td align="left" class="BGCOLOR"><b>Category Description</b></td><td align="left"><xsl:value-of select="CATEGORY_DESC" /></td>
		<td align="left" class="BGCOLOR"><b>Status</b></td><td align="left"><xsl:value-of select="BENEFICIARY_STATUS" /></td>
      </tr>
      
      <tr>      
		
		<td align="left" class="BGCOLOR"><b>First Holder</b></td><td align="left"><xsl:value-of select="FIRST_HOLDER_NAME" /></td>
		<td align="left" class="BGCOLOR"><b>First Holder PAN</b></td><td align="left"><xsl:value-of select="FIRST_HOLDER_PAN" /></td>
		 <td align="left" class="BGCOLOR"><b>Email Id</b></td><td align="left"><xsl:value-of select="EMAIL_ID" /></td>
      </tr>
      
      <TR>
      <td align="left" class="BGCOLOR"><b>Second Holder</b></td><td align="left"><xsl:value-of select="SECOND_HOLDER_NAME" /></td>	
	<td align="left" class="BGCOLOR"><b>Second Holder PAN</b></td><td align="left"><xsl:value-of select="SECOND_HOLDER_PAN" /></td>
 <td align="left" class="BGCOLOR"><b>BSDA Flag</b></td><td align="left"><xsl:value-of select="BSDA_FLAG" /></td>

      </TR>
      
      <TR>
      <td align="left" class="BGCOLOR"><b>Third Holder</b></td><td align="left"><xsl:value-of select="THIRD_HOLDER_NAME" /></td>
      <td align="left" class="BGCOLOR"><b>Third Holder PAN</b></td><td align="left"><xsl:value-of select="THIRD_HOLDER_PAN" /></td>
      <td align="left" class="BGCOLOR"><b>Branch</b></td><td align="left"><xsl:value-of select="BRANCH_CODE" /></td>
      
      </TR>   
      
      <TR>
      <td align="left" class="BGCOLOR"><b>First Holder Phoone</b></td><td align="left"><xsl:value-of select="FIRST_HLDR_PHONE_NO" /></td>
      <td align="left" class="BGCOLOR"><b>Risk Category</b></td><td align="left"><xsl:value-of select="RISK_CATEGORY" /></td>
      <td align="left" class="BGCOLOR"><b>Financial Status</b></td><td align="left"><xsl:value-of select="FINANCIAL_STATUS" /></td>
     
      </TR>   
   
      
      </xsl:template>
</xsl:stylesheet>

  