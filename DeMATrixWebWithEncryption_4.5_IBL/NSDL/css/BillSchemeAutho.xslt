<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<script>

var RlsCount = 0 ;
var DltCount=0;	
var RecordCount =0;

var retVal = new Object();
var lastRowSelected = null; 
var CurrUserId="";
function setReturnValue()
{
}
function setValue()
{
	if (document.all("chkSelectAll").checked==true)
	{
		document.all("hdnReleaseAll").value=1;
		
	}
	else
	{
		document.all("hdnReleaseAll").value=0;
		
	}
}
function chkrls(flag,ENTRY_BY,ChkBox)
{
  
   	CurrUserId = document.all("hdnCurrentUserId").value.trim();
	try
	{
	
		if(ENTRY_BY.trim() == CurrUserId)
		{
					
			if(flag==true)
			{
			DltCount= DltCount + 1;
			//ChkBox.checked = false;
			document.all("cmdRelease").disabled="disabled";
			alert("Maker and Checker cannot be same");
			}
			else
			{
				DltCount = DltCount - 1;
				
			}
			if(DltCount == 0)
			{		
				document.all("cmdDelete").disabled="disabled";
			}
			else
			{			
				document.all("cmdDelete").disabled=false;
			}				
				document.all("cmdRelease").disabled=true; 	
			
			
			
		}
		else
		{	
			if(flag==true)
			{
			RlsCount = RlsCount + 1;
			}
			else
			{			
			RlsCount = RlsCount - 1;
				if (RlsCount ==-1)
				RlsCount=0;
			}
			if(RlsCount == 0)
			{
			document.all("cmdRelease").disabled="disabled";
			document.all("cmdDelete").disabled="disabled";
			}
			else
			{
			document.all("cmdRelease").disabled=false;
			document.all("cmdDelete").disabled=false;
			}
			
		}
		if(flag==false)
		{
			document.all("chkSelectAll").checked=false;
			//RlsCount=0
		}
	}
	catch(e)
	{
	
	}
}

function setUpdatedValues(ClientId,TimeStamp)
{ 

 var mSchemeCtrl = "SCM"+ClientId;
 var mFromDateCtrl = "FDT"+ClientId;
 var BillSchemeCode = document.all(mSchemeCtrl).value;
 var FromDate = document.all(mFromDateCtrl).value;
 if(!isDate(FromDate,'dd/mm/yyyy'))
 {
 alert("Invalid Date Format");
 document.all(mFromDateCtrl).focus();
 return;
 }
 
 if(BillSchemeCode == '')
 {
 alert('Invalid Bill Scheme Code');
 document.all(mSchemeCtrl).focus();
 return;
 }
var ele= document.getElementById('chk'+ClientId);
ele.checked=true;
ele.value=ClientId+"#"+BillSchemeCode+"~"+FromDate+"`"+TimeStamp;
//document.all("cmdUpdate").disabled=false;
}


</script>
<font size="1">
<TABLE BORDER="1" width="100%" id="tblRlsClientScheme">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH width="9%"> ID</TH>
<TH width="10%"> CLIENT ID</TH>
<TH width="10%"> SCHEME CODE</TH>
<TH width="10%"> FROM DATE</TH>
<TH width="10%"> TO DATE</TH>
<!--<TH width="10%">STATEMENT FREQUENCY</TH>-->
<TH width="10%">ENTRY BY</TH>
<!--<TH> ENTRY_ON</TH>-->
<!--<TH width="30%"> </TH>-->
<TH width="10%"> <INPUT id="chkSelectAll" onclick="SelectAll();setValue();" type="checkbox" /></TH>

 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Client_Schemes">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue();
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<font size="2">

<TD width="9%"> <xsl:value-of select="ID"/>  </TD>
<TD width="10%"> <xsl:value-of select="CLIENT_ID"/>  </TD>
<TD width="9%">
<xsl:choose>
<xsl:when test="STATUS[. = 1001]">
<xsl:value-of select="BILL_SCHEME_CODE"/>
<INPUT TYPE="checkbox" name="chkModify"  style="display:none" >
	   <xsl:attribute name="id">chk<xsl:value-of select="CLIENT_ID"/>~<xsl:value-of select="FROM_DATE" />~<xsl:value-of select="TO_DATE" />
	  </xsl:attribute>
</INPUT>
</xsl:when>
<xsl:otherwise>
<xsl:value-of select="BILL_SCHEME_CODE"/>  
</xsl:otherwise>
</xsl:choose>
</TD>
<TD width="11%">
<xsl:choose>
<xsl:when test="STATUS[. = 1001]">
<xsl:value-of select="FROM_DATE"/>  
</xsl:when>
<xsl:otherwise>
<xsl:value-of select="FROM_DATE"/>  
</xsl:otherwise>
</xsl:choose>

</TD>
<TD width="10%"> <xsl:value-of select="TO_DATE"/>  </TD>
<TD width="10%"><xsl:value-of select="ENTRY_BY"/>  </TD>
<!--<TD width="33%">
	 <xsl:attribute name="id">ERR<xsl:value-of select="CLIENT_ID"/>  
	 </xsl:attribute>
 </TD>-->
<TD width="10%"><xsl:attribute name="style">cursor:hand </xsl:attribute>
<xsl:choose>
 <xsl:when test="CURRENT_USER_SAME_AS_MAKER[. = 'Y']">
	 <xsl:choose>
	 <xsl:when test="STATUS[. = 1002]">
		Released
	</xsl:when>
	 <xsl:when test="STATUS[. = 1001]">
		Captured
	</xsl:when>

	 <xsl:when test="BO_STATUS[. = 9999]">
		Released
	</xsl:when>
	<xsl:otherwise>
		<xsl:value-of select="STATUS"/>
	</xsl:otherwise>
	</xsl:choose>
 </xsl:when>
 <xsl:when test="STATUS[. = 1001]">
<INPUT TYPE="checkbox" ID="chkRelease" Name="chkRelease">
<xsl:attribute name="VALUE"><xsl:value-of select="CLIENT_ID" />~<xsl:value-of select="FROM_DATE" />~<xsl:value-of select="TO_DATE" />
</xsl:attribute>
<xsl:attribute name="onclick">chkrls(this.checked,'<xsl:value-of select="ENTRY_BY" />',this);
</xsl:attribute>
</INPUT>
<div id="divchkRelease1"  runat="server" name="divchkRelease1" style="display:none">
<INPUT TYPE="checkbox" ID="chkRelease1" Name="chkRelease1">
<xsl:attribute name="VALUE"><xsl:value-of select="ENTRY_BY" />
</xsl:attribute>
</INPUT>
</div>
</xsl:when>
 <xsl:when test="STATUS[. = 1002]">
	Released
</xsl:when>
 <xsl:when test="BO_STATUS[. = 9999]">
	Released
</xsl:when>
<xsl:otherwise>
	<xsl:value-of select="STATUS"/>
</xsl:otherwise>
</xsl:choose>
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
</xsl:template>
</xsl:stylesheet>

  