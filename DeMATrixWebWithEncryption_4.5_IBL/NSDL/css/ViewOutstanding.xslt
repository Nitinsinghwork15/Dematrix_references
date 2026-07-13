<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
 xmlns:ms="urn:schemas-microsoft-com:xslt" version="1.0">
<xsl:template match="/">
<HEAD>
<SCRIPT>
var RecordCount =0;
var lastRowSelected = null; 
var tot=0;
var OldClient = '';
var NewClient = '';
var FirstClient = 0;

function Total(OSAmount)
{
	//alert(OSAmount);
	if(OSAmount != '')
	{
		//tot = tot + parseFloat(OSAmount); 
		tot = OSAmount; 
	}
}

</SCRIPT>
</HEAD>

<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" width="100%">

<TH width = "40%">NARRATION</TH>
<TH width = "30%">OUTSTANDING SINCE DAYS</TH>
<TH width = "30%">OUTSTANDING AMOUNT</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/VIEW_OUTSTANDING_DETAILS">
<script> RecordCount = RecordCount + 1;
//alert(RecordCount);
 </script>
 <script>
   NewClient = '<xsl:value-of select="CLIENT_ID" />';
</script>

 
 
 <script>
 
 if(OldClient == '')
 {}
else if(OldClient != NewClient)
{
	document.write('<TR bgcolor="#aabbef">');
	document.write('<TD></TD>');
	document.write('<TD><FONT size="1"><B>TOTAL</B></FONT></TD>');
	document.write('<TD align="right">');
	document.write('<B>');
	document.write(tot);
	document.write('</B>');
	document.write('</TD>');
	document.write('</TR>');
	tot = 0;
	}
	
	//tot = 0;
	FirstClient = FirstClient + 1;
 
 </script>
 
 <script>
	if(OldClient != NewClient)
	{
		document.write('<TR bgcolor="#aabbdd">');
		document.write('<TD colspan = "3" ><FONT size="2"><BR/>CLIENT ID : ');
		document.write(NewClient +  '   NAME : ' + '<xsl:value-of select="FIRST_HOLDER_NAME" />' + '<BR/>PHONE: ' + '<xsl:value-of select="FIRST_HOLDER_PHONE" />');
		document.write('</FONT></TD>');
		document.write('</TR>');
		OldClient = NewClient;
	}
 </script>
<TR class="XMLgridRow">

<TD><FONT size="1"><xsl:value-of select="NARRATION"/></FONT></TD>
<TD align="right"><FONT size="1"><xsl:value-of select="OUTSTANDING_SINCE_DAY"/></FONT> </TD>
<TD align="right"><FONT size="1"><xsl:value-of select="OUTSTANDING_AMOUNT" />
<script> 
  Total('<xsl:value-of select="TOTAL_OUTSTANDING_AMOUNT" />')	
</script></FONT>
</TD>

</TR>
</xsl:for-each>
<script>
	document.write('<TR  bgcolor="#aabbef">');
	document.write('<TD></TD>');
	document.write('<TD><FONT size="1"><B>TOTAL</B></FONT></TD>');
	document.write('<TD align="right">');
	document.write('<B>');
	document.write(tot);
	document.write('</B>');
	document.write('</TD>');
	document.write('</TR>');
 </script>
</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
	document.all("ResultSpan").style.display="inline";
}
</script>

</xsl:template>
</xsl:stylesheet>
  