<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function window_cancel() {		
	lastRowSelected = null;
    window.returnValue =  null;	 
    return false;    
}
function setReturnValue(AcctID,AcctType,LastModified)
{ 	
	retVal.AcctId = AcctID;	
	retVal.Acct_Type = AcctType;
	retVal.LastModified = LastModified;

} 
function cmdOk_onclick()
{  
   var oTable = document.getElementById('main');
	var i = 0 ;
	//retVal.SelectedAccounts = 0 ;
	while( i !=  oTable.all.length)		
	 {		
		 if (oTable.all.item(i).type == 'checkbox' &amp;&amp; oTable.all.item(i).checked)							
		//document.all("hdnSelectedClient").value  = document.all("hdnSelectedClient").value + oTable.all.item(i).value +"," ;	 
		retVal.SelectedAccounts  =  oTable.all.item(i).value +"," + retVal.SelectedAccounts ;	 	  
		i++;
	  }		
	window_onunload();		
	window.close();
}
function window_onunload()
{	
	window.returnValue = retVal;		    	 
}

</script>
</HEAD>

<BODY onunload="return window_onunload();">
<font size="1">
<TABLE ID = "main" BORDER="1" WIDTH="100%"> 
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
	<!--[ACCT_ID] varchar(14),
	[CLIENT_ID] varchar (14),
	[SHORT_NAME] varchar (16),
	[FIRST_HOLDER_NAME] varchar (135),
	[BENEFICIARY_CATEGORY_CODE] int ,
	[BPID] varchar (14),
	[GROUP_CODE] int,	
	[CC_ID] varchar(14),
	[CC_NAME] varchar(140)
	-->
	
<TH>GROUP NAME</TH>
<TH>GROUP ID</TH>
<TH>GROUP HEAD</TH>
<TH>ACCOUNT ID</TH>
<TH>SHORT NAME</TH>
<!--TH>A/C TYPE</TH-->

</THEAD>
<TBODY>
                    
<xsl:for-each select="NewDataSet/GROUP_CLIENT_ACCTS">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="ACCT_ID" />','<xsl:value-of select="ACCT_TYPE" />','<xsl:value-of select="LAST_MODIFIED_ON" />');
if(lastRowSelected != null)
//lastRowSelected.className="XMLgridRow";
lastRowSelected = this; 
</xsl:attribute>

<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="ACCT_ID" />','<xsl:value-of select="ACCT_TYPE" />','<xsl:value-of select="LAST_MODIFIED_ON" />');
if(lastRowSelected != null)
//lastRowSelected.className="XMLgridRow";
lastRowSelected = this;
window.close();
</xsl:attribute>
<font size="2">
<TD> <xsl:value-of select="GROUP_DESCRIPTION" /></TD>
<TD> <xsl:value-of select="GROUP_ID" /></TD>
<TD> <xsl:value-of select="GROUP_HEAD" /></TD>
<TD> <xsl:value-of select="ACCT_ID" /></TD>
<TD> <xsl:value-of select="SHORT_NAME" /></TD>
</font>
</TR>
</xsl:for-each>

</TBODY>
</TABLE>
</font>
<INPUT TYPE="BUTTON" id="cmdOk"  VALUE="OK" onclick="cmdOk_onclick()"/>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  