<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"  version="1.0">
 <!-- xsl:output  and  CDATA is added for for loop in script-->
   <xsl:output method="html" encoding="utf-8" indent="yes"/>
<xsl:template match="/">
   <!-- <![CDATA[ used for to <,>, etc. Operator  -->

<script   type="text/javascript"> <![CDATA[


		function setRetValue(C_CODE,C_NAME,C_RISK_ATTRIBUTE)
		{
		
		             document.all("cmdsave").style["display"]="none";
		             document.all("cmdModify").style["display"]="inline";
		             document.all("cmddelete").style["display"]="inline";
		             document.all("lblMessage").innerText="";
	
					
						var d = document.getElementById("divcheck");
						var c = document.getElementsByTagName("input");
						for ( var i = 0; i < c.length; i++) {
							if (c[i].type == "checkbox") {
								c[i].checked = false;
							}
						}
				
					if(C_RISK_ATTRIBUTE!="")
					{
						var arr1=C_RISK_ATTRIBUTE.split(",");
						for( var i=0;i < arr1.length;i++)
						{
							var x=document.getElementById("riskattribute"+arr1[i]);
							
							if(x!=null)
							x.checked=true;
						}
					}			
					
				document.getElementById("txtcountrycode").value=C_CODE;
				document.getElementById("txtcountryname").value=C_NAME;
				return false;
		}
		   ]]>
</script>

<font size="1">
<TABLE border="1" WIDTH="100%" style="table-layout:fixed" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" cellpadding="0" cellspacing="0">
<TH style="width:20%" > Country Code </TH>
<TH> Country Name </TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Country_Master">
  
<tr bgcolor="#aabbcc">	
<xsl:attribute name="onmouseover">this.bgColor="#ffffff";
</xsl:attribute>
<xsl:attribute name="onmouseout">this.bgColor="#aabbcc";
</xsl:attribute>
	
	<xsl:attribute name="style">cursor:hand
	</xsl:attribute>
	<xsl:attribute name="onclick">
	setRetValue("<xsl:value-of select="C_CODE" />","<xsl:value-of select="C_NAME" />","<xsl:value-of select="C_RISK_ATTRIBUTE"/>")
	if(lastRow != null)
	lastRow.className="XMLgridRow" ;
	this.className="XMLgridRow_selected";
	lastRowSelected = this;
	</xsl:attribute>
	<xsl:attribute name="ondblclick">
	setRetValue("<xsl:value-of select="C_CODE" />","<xsl:value-of select="C_NAME" />","<xsl:value-of select="C_RISK_ATTRIBUTE"/>")
	if(lastRow != null)
	lastRow.className="XMLgridRow" ;
	this.className="XMLgridRow_selected";
	lastRowSelected = this;
	</xsl:attribute>

	<font size="2"> 
		<TD align="center"><xsl:value-of select="C_CODE" /> </TD>
		<TD><xsl:value-of select="C_NAME" /> </TD>
		
	</font>
	</tr>



</xsl:for-each>
</TBODY>

</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>