<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>

function funSetReturnVal(DP_ID,CLIENT_ID,REMARKS,BO_STATUS)
{

	        document.getElementById("txtremark").value =REMARKS;
	        document.getElementById("txtdpid").value=DP_ID;
	        
	     
			
		
			document.getElementById("txtClientId").readOnly=true;		
	        document.getElementById("lblMessage").innerHTML="";
	        document.getElementById("bclientidhelp").disabled=true;
	        document.getElementById("cmdSave").style["display"]="none";
	        
	        if(BO_STATUS == 1001)
	        {      
				document.getElementById("cmdUpdate").style["display"]="inline";
				document.getElementById("cmdAuthorise").style["display"]="inline";
				document.getElementById("cmdCancel").style["display"]="inline";
	        }
	        if(BO_STATUS == 1002)
	        {
	      		document.getElementById("cmdAuthorise").style["display"]="none";
	        	document.getElementById("cmdCancel").style["display"]="none";
	        }
	        if(BO_STATUS == 1003)
	        {        
				 document.getElementById("cmdCancel").style["display"]="none";
				 document.getElementById("cmdAuthorise").style["display"]="none";
	        }
	           if(CLIENT_ID.length == 16)
	        {
				document.getElementById("txtClientId").value=CLIENT_ID.trim().substring(8);
				document.getElementById("optDpCDSL").checked=true;
				var value=document.getElementById("txtDpId").value+document.getElementById("txtClientId").value;
				var URL="../CDSL/FRM_DescriptionByCode.aspx";				
				GetHolder_DetailsCode('',value,URL);
	      
			}
			else
			{
				document.getElementById("optDpNSDL").checked=true;
				document.getElementById("txtClientId").value=CLIENT_ID.trim();
				
				var URL="../NSDL/FRM_DescriptionByCode.aspx";
					GetHolder_DetailsCode('',CLIENT_ID.trim(),URL);	
			}
}
</script>

<font size="1">
<TABLE border="1" width="100%" style="table-layout:fixed">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" cellpadding="0" cellspacing="0">

<TH style="width:8%">Sr No.</TH>
<TH  style="width:14%">DP Id</TH>
<TH style="width:24%">Client Id</TH>
<TH style="width:20%">BO Status</TH>
<TH>Entry By </TH>
<TH>Entry Date </TH>
</THEAD>

<TBODY>
<xsl:for-each select="NewDataSet/ExceptionalClient">
  
	<tr bgcolor="#aabbcc">	
	<xsl:attribute name="onmouseover">this.bgColor="#ffffff";
	</xsl:attribute>
	<xsl:attribute name="onmouseout">this.bgColor="#aabbcc";
	</xsl:attribute>
	<xsl:attribute name="style">cursor:hand
	</xsl:attribute>	
	
	<xsl:attribute name="onclick">
	
	funSetReturnVal("<xsl:value-of select="DP_ID" />","<xsl:value-of select="CLIENT_ID" />",
"<xsl:value-of select="REMARKS" />","<xsl:value-of select="BO_STATUS" />")
	</xsl:attribute>

	<xsl:attribute name="ondblclick">
		funSetReturnVal("<xsl:value-of select="DP_ID" />","<xsl:value-of select="CLIENT_ID" />",
"<xsl:value-of select="REMARKS" />","<xsl:value-of select="BO_STATUS" />")
	</xsl:attribute>


	<font size="2">
		<TD align="center" ><xsl:value-of select="Id_key" /> </TD>
		<TD><xsl:value-of select="DP_ID" /> </TD>
		<TD><xsl:value-of select="CLIENT_ID" /> </TD>
		<TD><xsl:value-of select="STATUS_DESCRIPTION" /> </TD>
		<TD align="center"><xsl:value-of select="ENTRY_BY" /> </TD>		
		<TD><xsl:value-of select="ENTRY_ON" /> </TD>
	
			
		
	</font>
	</tr>

</xsl:for-each>
</TBODY>


</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  