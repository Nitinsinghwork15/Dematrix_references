<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var RlsCount = 0 ;
var RecordCount =0;

var csvRecords="";
var retVal = new Object();
var lastRowSelected = null; 
var CurrUserId=""; 
function setReturnValue()
{
}

function chkrls(flag,ChkBox,ENTRY_BY)
{
	/*CurrUserId = document.all("hdnCurrentUserId").value;
	if(ENTRY_BY==CurrUserId)
	{	
		ChkBox.checked=false;
		alert('Maker Checker Can Not Be Same'); 
	}
	else
	{*/
   		
   			if(flag==true)
			{
			RlsCount = RlsCount + 1;
			}
			else
			{
			RlsCount = RlsCount - 1;
			}
			if(RlsCount >1)
			{
		//	document.all("cmdRelease").disabled="disabled";
		//	document.all("cmdDelete").disabled="disabled";
			}
			else
			{
		//	document.all("cmdRelease").disabled=false;
		//	document.all("cmdDelete").disabled=false;
			}
	//}

}

function setReturnValue(RECORD_ID,CLIENT_ID,SERVICE_TYPE,FIRST_HOLDER_NAME,START_DATE,
						STATUS,END_DATE,ENTRY_BY,REGISTRATION_NO,REMARKS)
{ 

//document.all("hdnStatus").value=STATUS
 document.all("txtClientId").value=CLIENT_ID;
 document.all("txtClientName").value=FIRST_HOLDER_NAME;
 document.all("txtFDate").value=START_DATE;
 document.all("hdnRecordID").value=RECORD_ID;
 document.all("lstService").value=SERVICE_TYPE;
// csvRecords=csvRecords + RECORD_ID +',';
//alert(csvRecords);

 document.all("cmdSave").disabled=true;
 if(END_DATE=="")
   document.all("txtTodate").value="dd/mm/yyyy";
 else
   document.all("txtTodate").value=END_DATE;
   
 document.all("txtRegNo").value=REGISTRATION_NO;
 document.all("txtRemarks").value=REMARKS;
 //document.all("txtUserId").value=ENTRY_BY;
 if(STATUS =='1002')
 {
 	 document.all("CmdUpdate").disabled=true;
	 document.all("cmdDelete").disabled=true;
	 document.all("cmdAutorized").disabled=true;
	 document.all("CmdClose").disabled=true;
	 document.all("cmdCancelService").disabled=false;
 }

 if(STATUS =='1003')
 {
 	 document.all("CmdUpdate").disabled=true;
	 document.all("cmdDelete").disabled=true;
	 document.all("cmdAutorized").disabled=true;
	 document.all("CmdClose").disabled=true;
	 document.all("cmdCancelService").disabled=true;
 }
  
 if(STATUS =='1001')
 {
 	 document.all("CmdUpdate").disabled=false;
	 document.all("cmdDelete").disabled=false;
	 document.all("cmdAutorized").disabled=false;
	 document.all("CmdClose").disabled=false;
	 document.all("cmdCancelService").disabled=true;
 } 
 
}

</script>
</HEAD>

<BODY >
<font size="1">
<TABLE BORDER="1" WIDTH="100%"> 
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> CLIENT ID </TH>
<TH> CLIENT NAME </TH>
<TH> SERVICE </TH>
<TH> START DATE </TH>
<TH> END DATE </TH>
<TH> STATUS </TH>
<TH> USER ID </TH>
<TH> REGISTRATION NO </TH>
<TH> REMARKS </TH>
</THEAD>
<TBODY>
                    
<xsl:for-each select="NewDataSet/Table">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue
(
'<xsl:value-of select="RECORD_ID" />',
'<xsl:value-of select="substring(CLIENT_ID,9,16)" />',
'<xsl:value-of select="SERVICE_TYPE" />',
'<xsl:value-of select="FIRST_HOLDER_NAME" />',
'<xsl:value-of select="substring(START_DATE,1,10)" />',
'<xsl:value-of select="STATUS" />',
'<xsl:value-of select="substring(END_DATE,1,10)" />',
'<xsl:value-of select="ENTRY_BY" />',
'<xsl:value-of select="REGISTRATION_NO" />',
'<xsl:value-of select="REMARKS" />'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;

this.className="XMLgridRow_selected";
lastRowSelected = this; 
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="CLIENT_ID" /> </TD>
<TD> <xsl:value-of select="FIRST_HOLDER_NAME" /> </TD>
<TD> <xsl:value-of select="SERVICE_NAME" /> </TD>
<TD> <xsl:value-of select="substring(START_DATE,1,10)" /> </TD>
<TD> <xsl:value-of select="substring(END_DATE,1,10)" /> </TD>
<TD width="10%"><xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:choose>
 <xsl:when test="STATUS[. = 1001]">
<INPUT TYPE="checkbox" ID="chkRelease" Name="chkRelease" >
<xsl:attribute name="VALUE"><xsl:value-of select="RECORD_ID" />
</xsl:attribute>
<xsl:attribute name="onclick">chkrls(this.checked,this,'<xsl:value-of select="ENTRY_BY" />');
</xsl:attribute>
</INPUT>
</xsl:when>
 <xsl:when test="STATUS[. = 1002]">
	Released
</xsl:when>
<xsl:when test="STATUS[. = 1003]">
	Canceled Service
</xsl:when>
<xsl:otherwise>
	<xsl:value-of select="STATUS"/>
</xsl:otherwise>
</xsl:choose>
</TD>
<TD> <xsl:value-of select="ENTRY_BY" /> </TD>
<TD> <xsl:value-of select="REGISTRATION_NO" /> </TD>
<TD> <xsl:value-of select="REMARKS" /> </TD>
</font>
</TR>
</xsl:for-each>

</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>  