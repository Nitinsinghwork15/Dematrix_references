<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
var retVal = new Object();

var lastRowSelected = null;  
   
function setReturn(GroupId ,Description)
{	 
	document.all("hdnSelectedItem").value  = GroupId;	
	document.all("hdnGroupName").value  = Description;	
	document.all("cmdDelete").disabled = true;
	document.all("cmdModify").disabled = false;
	document.all("pnlModify").style["display"] = "none";
	document.all("pnlAddnew").style["display"] = "none";
	document.all("pnlModifyConfirm").style["display"] = "none";
	document.all("hdnOperation").value = "ADD";
	document.all("pnlAddnew").style.display = "inline";
	document.all("pnlModify").style.display = "none";	
    //document.all("lblConfirmDelete").innerHTML = "Delete group " + Description + " Group ID ["+GroupId+"]";
    //document.all("lblModify").innerHTML =  Description + " Group ID ["+GroupId+"]";	
}

function window_onunload() {
    if(lastRowSelected != null) 
		window.returnValue = retVal;
	else window.returnValue = null;	 
    return true;    
}
function Row_ondblclick()
{
//	window_onunload();
}


</script>
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" WIDTH="90%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">


<TH> GROUP ID </TH>
<TH> GROUP NAME</TH>
<TH>GROUP HEAD</TH>
 </THEAD>
<TBODY>

<xsl:for-each select="NewDataSet/GROUP_MASTER">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturn('<xsl:value-of select="GROUP_ID" />','<xsl:value-of select="DESCRIPTION" />','<xsl:value-of select="SHORT_NAME" />','<xsl:value-of select="FIRST_HOLDER_NAME" />','<xsl:value-of select="BENEFICIARY_CATEGORY_CODE" />','<xsl:value-of select="BPID" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<xsl:attribute name="ondblclick">
setReturn('<xsl:value-of select="GROUP_ID" />','<xsl:value-of select="DESCRIPTION" />','<xsl:value-of select="SHORT_NAME" />','<xsl:value-of select="FIRST_HOLDER_NAME" />','<xsl:value-of select="BENEFICIARY_CATEGORY_CODE" />','<xsl:value-of select="BPID" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
var fltrTable = document.all("pnlGroupFilter");	
var oprtn ="";
oprtn = document.all("hdnOperation").value ;
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="GROUP_ID"/>  </TD>
<TD><xsl:value-of select="DESCRIPTION" /> </TD>
<TD> <xsl:value-of select="GROUP_HEAD" /> </TD>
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

  