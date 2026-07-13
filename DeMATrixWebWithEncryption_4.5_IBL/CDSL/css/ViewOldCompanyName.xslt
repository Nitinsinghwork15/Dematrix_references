<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<HEAD>
<SCRIPT>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var sel = 0;


function cmdChangeName_Click()
{
	document.all("hdncheckIfNew").value = "true";
	document.all("hdnModify").value = "false";
	
	/*
	document.all("txtOldCompanyName").value = document.all ("txtNewCompanyName").value;
	document.all ("txtNewCompanyName").value = "";
	
	document.all("cmdSave").style.display = "inline";
	*/
}
function cmdModify_Click()
{
	document.all("hdnModify").value = "true";
	document.all("hdncheckIfNew").value = "false";
	document.all("hdnoldname").value = document.all("txtOldCompanyName").value;
	document.all("hdnNewComName").value = document.all("txtNewCompanyName").value;
	document.all("hdnactDate").value = document.all("txtActivationDate").value;
	document.all("txtOldCompanyName").readOnly = false;
}

function setReturnValue(Isin, NewCompanyName, OldCompanyName, ActivationDate, idcnt, IDENTITY_KEY)
{ 	
	
	try
	{
		
		if(document.all("hdncheckIfNew").value == "true" || document.all("hdnModify").value == "true")
		{
			
			if(idcnt != "1")
			{
				
				document.all("cmdSave").style.display = "none";
				document.all("cmdUpdate").style.display = "none";
				document.all("txtOldCompanyName").readOnly = true;
				document.all("txtNewCompanyName").readOnly = true;
				document.all("txtActivationDate").readOnly = true;
			}
		}
			document.all("hdnIdentityKey").value  = IDENTITY_KEY
			
			document.all("txtOldCompanyName").value  = OldCompanyName ;	
			document.all ("txtNewCompanyName").value = NewCompanyName;
			
			if(ActivationDate != null )
			{
				if(ActivationDate != "")
				{
					document.all ("txtActivationDate").value = ActivationDate;		
				}
			}
			
		
	}
	catch(e){}
}

</SCRIPT>
</HEAD>

<BODY >
<font size="1">
<TABLE  border="1" width="100%" cellspacing="0" cellpadding="0" style="border-style:solid; border-collapse:collapse; border-width:1px;">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">      
<TH>ISIN</TH>
<TH>NEW COMPANY NAME</TH>
<TH>OLD COMPANY NAME</TH>
<TH>LAST MODIFIED BY</TH>
<TH>LAST MODIFIED ON</TH>
<TH>CHANGE/MODIFY</TH>
 </THEAD>
<TBODY>  
<xsl:for-each select="NewDataSet/SEARCHISIN">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="ISIN" />',
'<xsl:value-of select="NEW_COMPANY_NAME" />',
'<xsl:value-of select="OLD_COMPANY_NAME" />',
'<xsl:value-of select="ACTIVATION_DATE" />',
'<xsl:value-of select="ID" />',
'<xsl:value-of select="IDENTITY_KEY" />'
);
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow" ;
this.bgColor="#ebf2ff";
lastRowSelected = this; 
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD><xsl:value-of select="NEW_COMPANY_NAME" /> </TD>
<TD> <xsl:value-of select="OLD_COMPANY_NAME" /> </TD>

<TD> <xsl:value-of select="LAST_MODIFIED_BY" /> </TD>
<TD> <xsl:value-of select="LAST_MODIFIED_ON" /> </TD>

<TD> 
	
	<xsl:if test="ID = '1' ">	
		<input type="submit" style="WIDTH: 90px; HEIGHT: 18px">
		<xsl:attribute name="id">cmdChangeName
		</xsl:attribute>
		<xsl:attribute name="name">cmdChangeName
		</xsl:attribute>
		<xsl:attribute name="value">Change Name  
		</xsl:attribute>
		<xsl:attribute name="class">InputButton</xsl:attribute>
		<xsl:attribute name="onclick">cmdChangeName_Click();</xsl:attribute>
		</input>
	

 <input type="submit" style="WIDTH: 67px; HEIGHT: 18px">
	 <xsl:attribute name="id">cmdModify
	 </xsl:attribute>
	 <xsl:attribute name="name">cmdModify
	 </xsl:attribute>
	 <xsl:attribute name="value">Modify  
	 </xsl:attribute>
	 <xsl:attribute name="class">InputButton</xsl:attribute>
	 <xsl:attribute name="onclick">cmdModify_Click();</xsl:attribute>
</input>
</xsl:if>
 </TD>

</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  