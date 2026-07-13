<?xml version="1.0" encoding="UTF-8" ?>

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"  version="1.0">
<xsl:template match="/">

<HEAD>
<script>
var lastRowSelected = null; 

function SetRetVal(ISIN,AllowPer,FrDate,ToDate,BoStatus,Remarks,EntryBy,EntryOn,Authorisedby,Authorisedon,LastModifiedBy,LastModifiedOn,COMPANY_NAME)
{
				document.getElementById("lblMessage").innerText="";	
				document.getElementById("cmdSave").style["display"]="none";					
				document.getElementById("cmdAuthorise").style["display"]="inline";
				document.getElementById("cmdReject").style["display"]="inline";			
				document.getElementById("cmdUpdate").style["display"]="inline";
				
			if(BoStatus == 1002)
			{
				document.getElementById("cmdReject").style["display"]="none";	
				document.getElementById("cmdAuthorise").style["display"]="none";		
			}
			if(BoStatus == 1013)
			{				
				document.getElementById("cmdAuthorise").style["display"]="none";
				document.getElementById("cmdReject").style["display"]="none";				
			}
			
						
			document.getElementById("txtISIN").value=ISIN;
			document.getElementById("txtISINShortName").value=COMPANY_NAME;
			document.getElementById("txtFromDate").value=FrDate;
			document.getElementById("txtAllowed").value=AllowPer;
			document.getElementById("txtremark").value=Remarks;		
			document.getElementById("txtentryby").value=EntryBy;
			document.getElementById("txtentryon").value=EntryOn;				
			document.getElementById("txtAuthorisedby").value=Authorisedby;
			document.getElementById("txtAuthorisedon").value=Authorisedon;
			document.getElementById("txtLastModifiedBy").value=LastModifiedBy;
			document.getElementById("txtLastModifiedOn").value=LastModifiedOn;
			
			if(ToDate == "")
			{
			document.getElementById("txtToDate").value="dd/mm/yyyy";
			}
			else
			{
			document.getElementById("txtToDate").value=ToDate;
			}
			
			document.getElementById("txtISIN").readOnly=true;
			document.getElementById("txtFromDate").readOnly=true;
}
</script>
</HEAD>
<font size="1">
<div Style="width:500px; ">
<TABLE  border="1"  style="table-layout:fixed;" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH width="5%">Id</TH>
<TH width="17%">ISIN</TH>
<TH width="20%">Company Name</TH>
<TH width="12%">Allowed Percent</TH>
<TH width="14%">From Date </TH>
<TH width="14%">To Date</TH>
<TH width="13%">Status</TH>
</THEAD>
<TBODY>

<xsl:for-each select="NewDataSet/LOAN_ALLOWED_ISIN_NEW">
<TR bgcolor="aabbcc">
<xsl:attribute name="onmouseover">this.bgColor="#ffffff";
</xsl:attribute>
<xsl:attribute name="onmouseout">this.bgColor="#aabbcc";
</xsl:attribute>
	
<xsl:attribute name="style">cursor:hand
</xsl:attribute>


<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
SetRetVal("<xsl:value-of select="ISIN" />","<xsl:value-of select="ALLOWED_PERCENT" />",
"<xsl:value-of select="FROM_DATE" />",
"<xsl:value-of select="TO_DATE" />","<xsl:value-of select="BO_STATUS" />"
,"<xsl:value-of select="Remarks" />","<xsl:value-of select="ENTRY_BY" />"
,"<xsl:value-of select="ENTRY_ON" />","<xsl:value-of select="AUTHORISED_BY" />","<xsl:value-of select="AUTHORISED_ON" />"
,"<xsl:value-of select="LAST_MODIFIED_BY" />"
,"<xsl:value-of select="LAST_MODIFIED_ON" />"
,"<xsl:value-of select="COMPANY_NAME" />"
 
)

</xsl:attribute>
<xsl:attribute name="ondblclick">
SetRetVal("<xsl:value-of select="ISIN" />","<xsl:value-of select="ALLOWED_PERCENT" />",
"<xsl:value-of select="FROM_DATE" />",
"<xsl:value-of select="TO_DATE" />","<xsl:value-of select="BO_STATUS" />","<xsl:value-of select="ENTRY_BY" />"
,"<xsl:value-of select="ENTRY_ON" />","<xsl:value-of select="AUTHORISED_BY" />","<xsl:value-of select="AUTHORISED_ON" />"
,"<xsl:value-of select="LAST_MODIFIED_BY" />"
,"<xsl:value-of select="LAST_MODIFIED_ON" />"
,"<xsl:value-of select="COMPANY_NAME" />"
 
)
 
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD><xsl:value-of select="COMPANY_NAME"/>  </TD>
<TD><xsl:value-of select="ALLOWED_PERCENT"/>  </TD>
<TD><xsl:value-of select="FROM_DATE"/>  </TD>
<TD><xsl:value-of select="TO_DATE"/>  </TD>
<TD><xsl:value-of select="STATUS_DESCRIPTION"/>  </TD>

</font>

</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</div>
</font>
</xsl:template>
</xsl:stylesheet>

  