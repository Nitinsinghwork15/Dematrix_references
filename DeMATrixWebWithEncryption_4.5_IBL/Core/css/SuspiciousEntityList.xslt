<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var lastRow;

function funSetReturnVal(SUSPICIOUS_ID,NAME,CATEGORY_ID,PAN,ddlreportedby,
							OTHER_SOURCE_DESCRIPTION,ID_PROOF1,ID_PROOF1_DETAILS,ID_PROOF2,
							ID_PROOF2_DETAILS,AKA_NAME,LOCAL_ADDRESS,CORRESPONDENCE_ADDRESS,REMARKS,BO_STATUS,
							FIRST_NAME,MIDDLE_NAME,LAST_NAME)
		{
				document.getElementById("txtcompletename").value="";
				document.getElementById("txtfirstname").value="";
				document.getElementById("txtlastname").value="";
				document.getElementById("txtmiddlename").value="";
				document.getElementById("txtentityid").value=SUSPICIOUS_ID;
				
				document.getElementById("txtcompletename").disabled=true;
				document.getElementById("chkcompltename").checked=false;
				document.getElementById("txtfirstname").disabled=true;
				document.getElementById("txtlastname").disabled=true;
				document.getElementById("txtmiddlename").disabled=true;
				
				if(NAME != "")
				{
					document.getElementById("txtcompletename").value=NAME; 
					document.getElementById("chkcompltename").checked=true;
					document.getElementById("txtcompletename").disabled=false;
	            }
	            if(FIRST_NAME != "")
	            {
	                    document.getElementById("chkcompltename").checked=false;
						document.getElementById("txtfirstname").value=FIRST_NAME;
						document.getElementById("txtmiddlename").value=MIDDLE_NAME;
						document.getElementById("txtlastname").value=LAST_NAME;
						document.getElementById("txtfirstname").disabled=false;
						document.getElementById("txtlastname").disabled=false;
						document.getElementById("txtmiddlename").disabled=false;
	            }
	             
	            document.getElementById("txtremark").value=REMARKS;
	            document.getElementById("txtpan").value=PAN;
	            document.getElementById("txtaddress1").value=LOCAL_ADDRESS;
	            document.getElementById("txtaddress2").value=CORRESPONDENCE_ADDRESS;
	            document.getElementById("txtakaname").value=AKA_NAME;
	            document.getElementById("txtid1").value=ID_PROOF1_DETAILS;
		        document.getElementById("txtid2").value=ID_PROOF2_DETAILS; 
		        document.getElementById("ddlID1").value =ID_PROOF1;
		        document.getElementById("ddlID2").value =ID_PROOF2;	         
		        document.getElementById("ddlsuspicioustype").value =CATEGORY_ID;
		        document.getElementById("ddlreportedby").value =ddlreportedby;
		        
		       <!-- To insert If Other Information into txtother TextBox-->
		        var x=document.getElementById("ddlreportedby").selectedIndex;
				var y=document.getElementById("ddlreportedby").options;
				
		        if(y[x].value==99)
				{
					document.getElementById("lblifother").style["display"]="inline";
					 document.getElementById("txtother").style["display"]="inline";
					 document.getElementById("txtother").value=OTHER_SOURCE_DESCRIPTION;
				}
				else
				{
					 document.getElementById("txtother").style["display"]="none";
					 document.getElementById("lblifother").style["display"]="none";
				}		        
				document.getElementById("lblMessage").innerHTML ="";		   
				document.getElementById("cmdsave").style["display"]="none";
				if(BO_STATUS==1002)
				{
					
					document.getElementById("cmdauthority").style["display"]="none";
				}
				else
				{
					document.getElementById("cmdauthority").style["display"]="inline";
				}
				document.getElementById("cmdmodify").style["display"]="inline";
	        
		}
</script>

<font size="1">
<TABLE border="1" width="100%" style="table-layout:fixed">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" cellpadding="0" cellspacing="0">

<TH style="width:7%">Sr.No</TH>
<TH >Name</TH>
<TH style="width:20%">Suspicious Type</TH>
<TH style="width:12%">Reported By</TH>
<TH style="width:11%">Entry By </TH>
<TH style="width:14%">Entry Date</TH>
<TH style="width:12%">Status</TH>

</THEAD>

<TBODY>
<xsl:for-each select="NewDataSet/Suspicious_Master">
  
	<tr bgcolor="#aabbcc">	
	<xsl:attribute name="onmouseover">this.bgColor="#ffffff";
	</xsl:attribute>
	<xsl:attribute name="onmouseout">this.bgColor="#aabbcc";
	</xsl:attribute>
	<xsl:attribute name="style">cursor:hand
	</xsl:attribute>	
		<xsl:attribute name="onclick">

	funSetReturnVal("<xsl:value-of select="SUSPICIOUS_ID" />","<xsl:value-of select="NAME" />","<xsl:value-of select="CATEGORY_ID"/>"
	,"<xsl:value-of select="PAN"/>","<xsl:value-of select="SOURCE_REPORTER_ID"/>","<xsl:value-of select="OTHER_SOURCE_DESCRIPTION"/>"
	,"<xsl:value-of select="ID_PROOF1"/>","<xsl:value-of select="ID_PROOF1_DETAILS"/>","<xsl:value-of select="ID_PROOF2"/>"
	,"<xsl:value-of select="ID_PROOF2_DETAILS"/>","<xsl:value-of select="AKA_NAME"/>","<xsl:value-of select="LOCAL_ADDRESS"/>"
	,"<xsl:value-of select="CORRESPONDENCE_ADDRESS"/>","<xsl:value-of select="REMARKS"/>","<xsl:value-of select="BO_STATUS"/>"
	,"<xsl:value-of select="FIRST_NAME"/>","<xsl:value-of select="MIDDLE_NAME"/>","<xsl:value-of select="LAST_NAME"/>")
	
	
	</xsl:attribute>

<xsl:attribute name="ondblclick">

	funSetReturnVal("<xsl:value-of select="SUSPICIOUS_ID" />","<xsl:value-of select="NAME" />","<xsl:value-of select="CATEGORY_ID"/>"
	,"<xsl:value-of select="PAN"/>","<xsl:value-of select="SOURCE_REPORTER_ID"/>","<xsl:value-of select="OTHER_SOURCE_DESCRIPTION"/>"
	,"<xsl:value-of select="ID_PROOF1"/>","<xsl:value-of select="ID_PROOF1_DETAILS"/>","<xsl:value-of select="ID_PROOF2"/>"
	,"<xsl:value-of select="ID_PROOF2_DETAILS"/>","<xsl:value-of select="AKA_NAME"/>","<xsl:value-of select="LOCAL_ADDRESS"/>"
	,"<xsl:value-of select="CORRESPONDENCE_ADDRESS"/>","<xsl:value-of select="REMARKS"/>","<xsl:value-of select="BO_STATUS"/>"
	,"<xsl:value-of select="FIRST_NAME"/>","<xsl:value-of select="MIDDLE_NAME"/>","<xsl:value-of select="LAST_NAME"/>")
	
	
	
	
	</xsl:attribute>


	<font size="2">
		<TD><xsl:value-of select="SUSPICIOUS_ID" /> </TD>
		<TD><xsl:value-of select="CompleteName2" /> </TD>
		<TD><xsl:value-of select="CATEGORY_DESCRIPTION" /> </TD>
		<TD><xsl:value-of select="SOURCE_REPORTER_DESCRIPTION" /> </TD>
		<TD><xsl:value-of select="ENTRY_BY" /> </TD>
		<TD><xsl:value-of select="ENTRY_DATE" /> </TD>
		<TD align="center" ><xsl:value-of select="STATUS" /> </TD>
			
		
	</font>
	</tr>

</xsl:for-each>
</TBODY>


</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  