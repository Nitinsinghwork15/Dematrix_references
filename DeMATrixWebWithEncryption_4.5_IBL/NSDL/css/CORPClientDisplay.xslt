<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="RESPONSE/ACCOUNT">


<Script>
var retVal = new Object();

function window_onunload() {    
	window.returnValue = retVal ;		
    return true;    
}


function general_onclick() 
{
var oTable = document.getElementById('GENERAL');
var i = 0 ;
while( i !=  oTable.all.length)		
	 {		
	 if (oTable.all.item(i).type == 'checkbox')							
	oTable.all.item(i).checked = !(oTable.all.item(i).checked)
	i++;					
	}	
}			
			

function tableCollapse()
{

var otable = document.all(window.event.srcElement.value);
if (otable.style.display != "none" )
otable.style.display = "none" ;
else 
otable.style.display = "block";

}

function cmdOk_Onclick()
{	
	var xmlDom = document.all("AcctDetails");						
		var i ;		
		i=0;
		retVal.selectedXml = "<RESPONSE>" ;
		while( i !=  document.all.length)		
		{
			oCheckBox = document.all.item(i);			
			if(oCheckBox.id == "chkLstAcctType_0"
				|| oCheckBox.id == "chkLstAcctType_1"
				|| oCheckBox.id == "chkLstAcctType_2"
				|| oCheckBox.id == "ALL_GENERAL")	
			{
				i++;
				continue;
			}	
			
			if (document.all.item(i).type == 'checkbox')			
			if (document.all.item(i).checked) 
			{
				var sId	= oCheckBox.id				
				var node = 	xmlDom.getElementsByTagName(sId);	
				retVal.selectedXml +=  node.item(0).xml  ;												
			}
			
			i++;
		}	
	retVal.selectedXml += "</RESPONSE>" ;	
	window.close();
	return;	
}

</Script>
<HTML> 
<BODY onunload="return window_onunload();">
<table id='main' border='0' STYLE='width:80%'>
<tr>
<td><input onclick="general_onclick()" type='checkbox' id='ALL_GENERAL'/>
<input class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='GENERAL' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id ='GENERAL' BORDER='1' style='display:none' width ='100%'>
<tr><td><input type='checkbox' id='NAME'/></td><td>NAME</td><td><xsl:value-of select="NAME" /></td></tr>
<tr><td><input type='checkbox' id='SHORT_NAME'/></td><td>SHORT NAME</td><td><xsl:value-of select="SHORT_NAME" /></td></tr>
<tr><td><input type='checkbox' id='ITPA'/></td><td>ITPAN</td><td><xsl:value-of select="ITPA" /></td></tr>
<tr><td><input type='checkbox' id='CONTACT_PERSON'/></td><td>CONTACT PERSON</td><td><xsl:value-of select="CONTACT_PERSON" /></td></tr>
</table>
</td>
</tr>	

<tr>
<td><input type='checkbox' id='SECOND_HOLDER'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='SECOND HOLDER' />
</td>

</tr>
<tr>
<td colspan='2'>
<table id = 'SECOND HOLDER' style='display:none'  BORDER='1' width ='80%'>
<xsl:for-each select="SECOND_HOLDER">
<tr><td>NAME </td><td><xsl:value-of select="NAME" /></td></tr>
<!--tr><td>FATHER/HUSBAND NAME</td><td><xsl:value-of select="FHNAME" /></td></tr> 
<tr><td>PAN</td><td><xsl:value-of select="PAN" /></td></tr-->
</xsl:for-each>
</table>
</td>
</tr>

<tr>
<td><input type='checkbox' id='THIRD_HOLDER'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='THIRD HOLDER' />
</td>

</tr>
<tr>
<td colspan='2'>
<table id = 'THIRD HOLDER' style='display:none' BORDER='1' width ='80%'>
<xsl:for-each select="THIRD_HOLDER">
<tr><td>NAME </td><td><xsl:value-of select="NAME" /></td></tr>
<!--tr><td>FATHER/HUSBAND NAME</td><td><xsl:value-of select="FHNAME" /></td></tr> 
<tr><td>PAN</td><td><xsl:value-of select="PAN" /></td></tr-->
</xsl:for-each>
</table>
</td>
</tr>


<tr>
<td><input type='checkbox' id='CBANK'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='CHARGES BANK' />
</td>
</tr>
<tr>
<td colspan='2'>

<table id='CHARGES BANK' BORDER='1' style='display:none' width ='80%'>
<xsl:for-each select="CBANK">
<tr><td>ACCOUNT NUMBER </td><td><xsl:value-of select="ACCT_NUMBER" /></td></tr>
<tr><td>ACCOUNT TYPE </td><td><xsl:value-of select="ACCT_TYPE" /></td></tr>
<tr><td>BANK CODE  </td><td><xsl:value-of select="BANK_CODE" /></td></tr> 
<tr><td>BRANCH  </td><td><xsl:value-of select="BRANCH" /></td></tr> 
<tr><td>MICR  </td><td><xsl:value-of select="MICR" /></td></tr> 
<tr><td>NAME  </td><td><xsl:value-of select="NAME" /></td></tr> 
<tr><td>ADDRESS1 </td><td><xsl:value-of select="ADDRESS1" /></td></tr>
<tr><td>ADDRESS2</td><td><xsl:value-of select="ADDRESS2" /></td></tr> 
<tr><td>ADDRESS3 </td><td><xsl:value-of select="ADDRESS3" /></td></tr>
<tr><td>ADDRESS4 </td><td><xsl:value-of select="ADDRESS4" /></td></tr>
<tr><td>PIN </td><td><xsl:value-of select="PIN" /></td></tr> 
</xsl:for-each>
</table>
</td>
</tr>


<tr>
<td><input type='checkbox' id='DBANK'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='DIVIDENT BANK' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id ='DIVIDENT BANK' BORDER='1' style='display:none' width ='80%'>
<xsl:for-each select="DBANK">
<tr><td>ACCOUNT NUMBER </td><td><xsl:value-of select="ACCT_NUMBER" /></td></tr>
<tr><td>ACCOUNT TYPE </td><td><xsl:value-of select="ACCT_TYPE" /></td></tr>
<tr><td>BANK CODE  </td><td><xsl:value-of select="BANK_CODE" /></td></tr> 
<tr><td>BRANCH  </td><td><xsl:value-of select="BRANCH" /></td></tr> 
<tr><td>MICR  </td><td><xsl:value-of select="MICR" /></td></tr> 
<tr><td>NAME  </td><td><xsl:value-of select="NAME" /></td></tr> 
<tr><td>ADDRESS1 </td><td><xsl:value-of select="ADDRESS1" /></td></tr>
<tr><td>ADDRESS2</td><td><xsl:value-of select="ADDRESS2" /></td></tr> 
<tr><td>ADDRESS3 </td><td><xsl:value-of select="ADDRESS3" /></td></tr>
<tr><td>ADDRESS4 </td><td><xsl:value-of select="ADDRESS4" /></td></tr>
<tr><td>PIN </td><td><xsl:value-of select="PIN" /></td></tr> 
</xsl:for-each>
</table>
</td>
</tr>

<tr>
<td><input type='checkbox' id='LADDRESS'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='LOCAL ADDRESS' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id='LOCAL ADDRESS' BORDER='1' style='display:none' width ='80%'>
<xsl:for-each select="LADDRESS">
<tr><td>ADDRESS1 </td><td><xsl:value-of select="ADDRESS1" /></td></tr>
<tr><td>ADDRESS2</td><td><xsl:value-of select="ADDRESS2" /></td></tr> 
<tr><td>ADDRESS3 </td><td><xsl:value-of select="ADDRESS3" /></td></tr>
<tr><td>ADDRESS4 </td><td><xsl:value-of select="ADDRESS4" /></td></tr>
<tr><td>E MAIL  </td><td><xsl:value-of select="EMAIL" /></td></tr> 
<tr><td>FAX  </td><td><xsl:value-of select="FAX" /></td></tr> 
<tr><td>PHONE  </td><td><xsl:value-of select="PHONE" /></td></tr> 
<tr><td>PIN </td><td><xsl:value-of select="PIN" /></td></tr> 
</xsl:for-each>
</table>
</td>
</tr>

<tr>
<td><input type='checkbox' id='CADDRESS'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='CORRESPONDANCE' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id = 'CORRESPONDANCE' BORDER='1' style='display:none' width ='80%'>
<xsl:for-each select="CADDRESS">
<tr><td>ADDRESS1 </td><td><xsl:value-of select="ADDRESS1" /></td></tr>
<tr><td>ADDRESS2</td><td><xsl:value-of select="ADDRESS2" /></td></tr> 
<tr><td>ADDRESS3 </td><td><xsl:value-of select="ADDRESS3" /></td></tr>
<tr><td>ADDRESS4 </td><td><xsl:value-of select="ADDRESS4" /></td></tr>
<tr><td>E MAIL  </td><td><xsl:value-of select="EMAIL" /></td></tr> 
<tr><td>FAX  </td><td><xsl:value-of select="FAX" /></td></tr> 
<tr><td>PHONE  </td><td><xsl:value-of select="PHONE" /></td></tr> 
<tr><td>PIN </td><td><xsl:value-of select="PIN" /></td></tr> 
</xsl:for-each>
</table>
</td>
</tr>

 <!--tr>
<td><input type='checkbox' id='FADDRESS'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='FOREIGN ADDRESS' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id = 'FOREIGN ADDRESS' BORDER='1' style='display:none' width ='80%'>
<xsl:for-each select="FADDRESS">
<tr><td>ADDRESS1 </td><td><xsl:value-of select="ADDRESS1" /></td></tr>
<tr><td>ADDRESS2</td><td><xsl:value-of select="ADDRESS2" /></td></tr> 
<tr><td>ADDRESS3 </td><td><xsl:value-of select="ADDRESS3" /></td></tr>
<tr><td>ADDRESS4 </td><td><xsl:value-of select="ADDRESS4" /></td></tr>
<tr><td>E MAIL  </td><td><xsl:value-of select="EMAIL" /></td></tr> 
<tr><td>FAX  </td><td><xsl:value-of select="FAX" /></td></tr> 
<tr><td>PHONE  </td><td><xsl:value-of select="PHONE" /></td></tr> 
<tr><td>PIN </td><td><xsl:value-of select="PIN" /></td></tr> 
</xsl:for-each>
</table>
</td>
</tr-->


<!--tr>
<td><input type='checkbox' id='SIGNATORIES'/>
<input  class= 'inputButton'  STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='SIGNATORY DETAILS' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id='SIGNATORY DETAILS' BORDER='1' width ='80%' >
<xsl:for-each select="SIGNATORIES/SIGNATORY">
<tr><td>ACCOUNT ID </td><td><xsl:value-of select="ACCT_ID" /></td></tr>
<tr><td>NAME </td><td><xsl:value-of select="NAME" /></td></tr> 
<tr><td>CLIENT ID </td><td><xsl:value-of select="CLIENT_ID" /></td></tr>
<tr><td>INDICATOR </td><td><xsl:value-of select="INDICATOR" /></td></tr>
<tr><td>NUMBER</td><td><xsl:value-of select="NUMBER" /></td></tr> 
<tr><td>REFERENCE </td><td><xsl:value-of select="REFERENCE" /></td></tr> 
</xsl:for-each>
</table>
</td>
</tr-->
<tr>
<td>
<input class='inputButton' id='cmdOk' type='button' onclick='cmdOk_Onclick()' value='Ok'/>
</td>
</tr>
</table>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
  