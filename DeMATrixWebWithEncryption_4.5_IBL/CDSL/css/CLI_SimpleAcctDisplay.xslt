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
var blStatus = document.getElementById('ALL_GENERAL').checked;
var i = 0 ;
while( i !=  oTable.all.length)		
	{		
	 if (oTable.all.item(i).type == 'checkbox')							
	 oTable.all.item(i).checked = blStatus;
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
<!--tr><td><input type='checkbox' id='ACCT_ID'/></td><td>ACCOUNT ID</td><td><xsl:value-of select="ACCT_ID" /></td></tr-->
<tr><td><input type='checkbox' id='ACCT_TYPE'/></td><td>ACCOUNT TYPE CODE</td><td><xsl:value-of select="ACCT_TYPE" /></td></tr>
<tr><td><input type='checkbox' id='ACCT_SUBTYPE'/></td><td>ACCT SUB TYPE CODE</td><td><xsl:value-of select="ACCT_SUBTYPE" /></td></tr>
<!--tr><td><input type='checkbox' id='ACCOUNT_GROUP'/></td><td>ACCOUNT GROUP CODE </td><td><xsl:value-of select="ACCOUNT_GROUP" /></td></tr-->
<tr><td><input type='checkbox' id='BILL_SCHEME'/></td><td>BILLS SCHEME CODE </td><td><xsl:value-of select="BILL_SCHEME" /></td></tr>
<tr><td><input type='checkbox' id='PRODUCT_CODE'/></td><td>PRODUCT CODE</td><td><xsl:value-of select="PRODUCT_CODE"/></td></tr>
<tr><td><input type='checkbox' id='FAX_INDEMNITY'/></td><td>FAX INDEMNITY</td><td><xsl:value-of select="FAX_INDEMNITY"/></td></tr>
</table>
</td>

<tr>
<td><input type='checkbox' id='FIRST_HOLDER'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='HOLDER DETAILS' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id = 'HOLDER DETAILS' style='display:none'  BORDER='1' width ='80%'>
<xsl:for-each select="FIRST_HOLDER">
<tr><td>NAME </td><td><xsl:value-of select="TITLE" />_<xsl:value-of select="FIRST_NAME"/>_<xsl:value-of select="MIDDLE_NAME" />_<xsl:value-of select="LAST_NAME" />_<xsl:value-of select="SUFFIX" /></td></tr>
<tr><td>FATHER/HUSBAND NAME</td><td><xsl:value-of select="FH_NAME" /></td></tr> 
<tr><td>ANNUAL INCOME CODE</td><td><xsl:value-of select="ANNUAL_INCOME" /></td></tr> 
<tr><td>DATE OF BIRTH</td><td><xsl:value-of select="DOB" /></td></tr> 
<tr><td>EDUCATION CODE</td><td><xsl:value-of select="EDUC_CODE" /></td></tr> 
<tr><td>SEX </td><td><xsl:value-of select="GENDER" /></td></tr> 
<tr><td>GEO CODE</td><td><xsl:value-of select="GEO_CODE" /></td></tr> 
<tr><td>MINOR</td><td><xsl:value-of select="MINOR" /></td></tr> 
<tr><td>IT CIRCLE WARD</td><td><xsl:value-of select="ITCIRWRD" /></td></tr> 
<tr><td>NATIONALITY CODE</td><td><xsl:value-of select="NATIONALITY" /></td></tr> 
<tr><td>OCCUPATION CODE</td><td><xsl:value-of select="OCCUPATION" /></td></tr> 
<tr><td>PAN </td><td><xsl:value-of select="PAN" /></td></tr> 
<tr><td>RBI APPROVAL DATE</td><td><xsl:value-of select="RBI_APP_DATE" /></td></tr> 
<tr><td>RBI REF NUMBER</td><td><xsl:value-of select="RBI_REF_NO" /></td></tr> 
<tr><td>REMARK</td><td><xsl:value-of select="REMARK" /></td></tr> 
<tr><td>SEBI REG NUMBER</td><td><xsl:value-of select="SEBI_REG_NO" /></td></tr> 
<tr><td>TDS </td><td><xsl:value-of select="TDS" /></td></tr> 
<tr><td>PAN</td><td><xsl:value-of select="PAN" /></td></tr>
<tr><td>SEBI REG </td><td><xsl:value-of select="SEBI_REG" /></td></tr> 
<tr><td>TRADING</td><td><xsl:value-of select="TRADING" /></td></tr> 
</xsl:for-each>
</table>
</td>
</tr>



</tr>	
<xsl:if test="NOMINEE_GUARDIAN_INDICATOR[. = 'true']" >
<tr>
<td><input type='checkbox' id='NOMINEE'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='NOMINEE DETAILS' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id='NOMINEE DETAILS' style='display:none' BORDER='1' width ='80%'>
<xsl:for-each select="NOMINEE">
<tr><td>NAME </td><td><xsl:value-of select="NAME" /></td></tr> 
<tr><td>ADDRESS1 </td><td><xsl:value-of select="ADDRESS/ADDRESS1" /></td></tr>
<tr><td>ADDRESS2</td><td><xsl:value-of select="ADDRESS/ADDRESS2" /></td></tr> 
<tr><td>ADDRESS3 </td><td><xsl:value-of select="ADDRESS/ADDRESS3" /></td></tr>
<tr><td>CITY </td><td><xsl:value-of select="ADDRESS/CITY" /></td></tr>
<tr><td>STATE </td><td><xsl:value-of select="ADDRESS/STATE" /></td></tr>
<tr><td>COUNTRY </td><td><xsl:value-of select="ADDRESS/COUNTRY" /></td></tr>
<tr><td>PIN </td><td><xsl:value-of select="ADDRESS/PIN" /></td></tr>
<tr><td>PHONE </td><td>(<xsl:value-of select="ADDRESS/PHONE_IND" />)<xsl:value-of select="ADDRESS/PHONE" /></td></tr>
<tr><td>FAX </td><td><xsl:value-of select="ADDRESS/FAX" /></td></tr>
<tr><td>DATE OF BIRTH</td><td><xsl:value-of select="DOB" /></td></tr> 
<tr><td>MINOR  </td><td><xsl:value-of select="MINOR" /></td></tr> 
<tr><td>RELATION  </td><td><xsl:value-of select="RELATIONSHIP" /></td></tr> 
</xsl:for-each>
</table>
</td>
</tr>
</xsl:if>

<xsl:if test="NOMINEE_GUARDIAN_INDICATOR[. = 'false']" >
<tr>
<td><input type='checkbox' id='GUARDIAN'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='GUARDIAN DETAILS' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id ='GUARDIAN DETAILS' style='display:none' BORDER='1' width ='80%'>
<xsl:for-each select="GUARDIAN">

<tr><td>NAME </td><td><xsl:value-of select="NAME" /></td></tr> 
<tr><td>ADDRESS1 </td><td><xsl:value-of select="ADDRESS/ADDRESS1" /></td></tr>
<tr><td>ADDRESS2</td><td><xsl:value-of select="ADDRESS/ADDRESS2" /></td></tr> 
<tr><td>ADDRESS3 </td><td><xsl:value-of select="ADDRESS/ADDRESS3" /></td></tr>
<tr><td>CITY </td><td><xsl:value-of select="ADDRESS/CITY" /></td></tr>
<tr><td>STATE </td><td><xsl:value-of select="ADDRESS/STATE" /></td></tr>
<tr><td>COUNTRY </td><td><xsl:value-of select="ADDRESS/COUNTRY" /></td></tr>
<tr><td>PIN </td><td><xsl:value-of select="ADDRESS/PIN" /></td></tr>
<tr><td>PHONE</td><td>(<xsl:value-of select="ADDRESS/PHONE_IND" />)<xsl:value-of select="ADDRESS/PHONE" /></td></tr>
<tr><td>ALTERNATE PHONE </td><td>(<xsl:value-of select="ADDRESS/ALT_PHONE_IND" />)<xsl:value-of select="ADDRESS/ALT_PHONE" /></td></tr> 
<tr><td>FAX </td><td><xsl:value-of select="ADDRESS/FAX" /></td></tr>
<tr><td>IT CIRCLE WARD </td><td><xsl:value-of select="ITCIRWRD" /></td></tr>
<tr><td>PAN/GIR </td><td><xsl:value-of select="PAN" /></td></tr>
<tr><td>USER TEXT 1 </td><td><xsl:value-of select="ADDRESS/UT1" /></td></tr>
<tr><td>USER TEXT 2 </td><td><xsl:value-of select="ADDRESS/UT2" /></td></tr>
<tr><td>USER TEXT 3</td><td><xsl:value-of select="ADDRESS/UT3" /></td></tr>
</xsl:for-each>
</table>
</td>
</tr>
</xsl:if>



<tr>
<td><input type='checkbox' id='SEC_HOLDER'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='SECOND HOLDER' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id = 'SECOND HOLDER' style='display:none'  BORDER='1' width ='80%'>
<xsl:for-each select="SEC_HOLDER">
<tr><td>NAME </td><td><xsl:value-of select="TITLE" />_<xsl:value-of select="FIRST_NAME"/>_<xsl:value-of select="MIDDLE_NAME" />_<xsl:value-of select="LAST_NAME" />_<xsl:value-of select="SUFFIX" /></td></tr>
<tr><td>FATHER/HUSBAND NAME</td><td><xsl:value-of select="FH_NAME" /></td></tr> 
<tr><td>PAN</td><td><xsl:value-of select="PAN" /></td></tr>
</xsl:for-each>
</table>
</td>
</tr>

<tr>
<td><input type='checkbox' id='TRD_HOLDER'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='THIRD HOLDER' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id = 'THIRD HOLDER' style='display:none' BORDER='1' width ='80%'>
<xsl:for-each select="TRD_HOLDER">
<tr><td>NAME </td><td><xsl:value-of select="TITLE" />_<xsl:value-of select="FIRST_NAME"/>_<xsl:value-of select="MIDDLE_NAME" />_<xsl:value-of select="LAST_NAME" />_<xsl:value-of select="SUFFIX" /></td></tr>
<tr><td>FATHER/HUSBAND NAME</td><td><xsl:value-of select="FH_NAME" /></td></tr> 
<tr><td>PAN</td><td><xsl:value-of select="PAN" /></td></tr>
</xsl:for-each>
</table>
</td>
</tr>


<tr>
<td><input type='checkbox' id='FIRST_HOLDER/CHARGES_BANK'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='CHARGES BANK' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id='CHARGES BANK' BORDER='1' style='display:none' width ='80%'>
<xsl:for-each select="FIRST_HOLDER/CHARGES_BANK">
<tr><td>ACCOUNT NUMBER </td><td><xsl:value-of select="ACCT_NUMBER" /></td></tr>
<tr><td>ACCOUNT TYPE </td><td><xsl:value-of select="ACCT_TYPE" /></td></tr>
<tr><td>BRANCH NAME </td><td><xsl:value-of select="NAME" /></td></tr>
<tr><td>BRANCH CODE  </td><td><xsl:value-of select="BRANCH_CODE" /></td></tr> 
</xsl:for-each>
</table>
</td>
</tr>


<tr>
<td><input type='checkbox' id='FIRST_HOLDER/DIV_BANK'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='DIVIDENT BANK' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id ='DIVIDENT BANK' BORDER='1' style='display:none' width ='80%'>
<xsl:for-each select="FIRST_HOLDER/DIV_BANK">
<tr><td>ACCOUNT NUMBER </td><td><xsl:value-of select="ACCT_NUMBER" /></td></tr>
<tr><td>ACCOUNT TYPE </td><td><xsl:value-of select="ACCT_TYPE" /></td></tr>
<tr><td>BANK CODE  </td><td> <xsl:value-of select="BANK_CODE" /></td></tr> 
<tr><td>ECS  </td><td><xsl:value-of select="ECS" /></td></tr> 
<tr><td>CURRENCY  </td><td><xsl:value-of select="CURRENCY" /></td></tr> 

</xsl:for-each>
</table>
</td>
</tr>

<tr>
<td><input type='checkbox' id='FIRST_HOLDER/CORR_ADDRESS'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='CORRESPONDANCE' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id='CORRESPONDANCE' BORDER='1' style='display:none' width ='80%'>
<xsl:for-each select="FIRST_HOLDER/CORR_ADDRESS">
<tr><td>CONTACT PERSON</td><td><xsl:value-of select="CONTACT_PERSON" /></td></tr>
<tr><td>ADDRESS1 </td><td><xsl:value-of select="ADDRESS1" /></td></tr>
<tr><td>ADDRESS2</td><td><xsl:value-of select="ADDRESS2" /></td></tr> 
<tr><td>ADDRESS3 </td><td><xsl:value-of select="ADDRESS3" /></td></tr>
<tr><td>ADDRESS4 </td><td><xsl:value-of select="ADDRESS4" /></td></tr>
<tr><td>PIN </td><td><xsl:value-of select="PIN" /></td></tr> 
<tr><td>PHONE  </td><td><xsl:value-of select="PHONE" /></td></tr> 
<tr><td>FAX  </td><td><xsl:value-of select="FAX" /></td></tr> 
<tr><td>E MAIL  </td><td><xsl:value-of select="EMAIL" /></td></tr>  
</xsl:for-each>
</table>
</td>
</tr>

<tr>
<td><input type='checkbox' id='FIRST_HOLDER/LOCAL_ADDRESS'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='LOCAL ADDRESS' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id = 'LOCAL ADDRESS' BORDER='1' style='display:none' width ='80%'>
<xsl:for-each select="FIRST_HOLDER/LOCAL_ADDRESS">
<tr><td>ADDRESS1 </td><td><xsl:value-of select="ADDRESS1" /></td></tr>
<tr><td>ADDRESS2</td><td><xsl:value-of select="ADDRESS2" /></td></tr> 
<tr><td>ADDRESS3 </td><td><xsl:value-of select="ADDRESS3" /></td></tr>
<tr><td>FAX  </td><td><xsl:value-of select="FAX" /></td></tr> 
<tr><td>PHONE  </td><td>[<xsl:value-of select="PHONE_IND" />]<xsl:value-of select="PHONE" /></td></tr> 
<tr><td>ALTERNATE PHONE </td><td>[<xsl:value-of select="ALT_PHONE_IND" />]<xsl:value-of select="ALT_PHONE" /></td></tr> 
<tr><td>PIN </td><td><xsl:value-of select="PIN" /></td></tr> 
<tr><td>USER TEXT 1 </td><td><xsl:value-of select="UT1" /></td></tr> 
<tr><td>USER TEXT 2</td><td><xsl:value-of select="UT2" /></td></tr> 
<tr><td>USER TEXT 3</td><td><xsl:value-of select="UT3" /></td></tr> 
</xsl:for-each>
</table>
</td>
</tr>


<tr>
<td><input type='checkbox' id='FIRST_HOLDER/FOREIGN_ADDRESS'/>
<input  class= 'inputButton' STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='FOREIGN ADDRESS' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id = 'FOREIGN ADDRESS' BORDER='1' style='display:none' width ='80%'>
<xsl:for-each select="FIRST_HOLDER/FOREIGN_ADDRESS">
<tr><td>ADDRESS1 </td><td><xsl:value-of select="ADDRESS1" /></td></tr>
<tr><td>ADDRESS2</td><td><xsl:value-of select="ADDRESS2" /></td></tr> 
<tr><td>ADDRESS3 </td><td><xsl:value-of select="ADDRESS3" /></td></tr>
<tr><td>FAX  </td><td><xsl:value-of select="FAX" /></td></tr> 
<tr><td>PHONE  </td><td>[<xsl:value-of select="PHONE_IND" />]<xsl:value-of select="PHONE" /></td></tr> 
<tr><td>ALTERNATE PHONE  </td><td>[<xsl:value-of select="ALT_PHONE_IND" />]<xsl:value-of select="ALT_PHONE" /></td></tr> 
<tr><td>PIN </td><td><xsl:value-of select="PIN" /></td></tr> 
<tr><td>USER TEXT 1 </td><td><xsl:value-of select="UT1" /></td></tr> 
<tr><td>USER TEXT 2</td><td><xsl:value-of select="UT2" /></td></tr> 
<tr><td>USER TEXT 3</td><td><xsl:value-of select="UT3" /></td></tr> 
</xsl:for-each>
</table>
</td>
</tr>



<tr>
<td><input type='checkbox' id='POA'/>
<input  class= 'inputButton'  STYLE='display:inline;width=170px' type='button' onclick='tableCollapse()' value='POA DETAILS' />
</td>
</tr>
<tr>
<td colspan='2'>
<table id='POA DETAILS'  style='display:none' BORDER='1' width ='80%' >
<xsl:for-each select="POA">
<tr><td>NAME </td><td><xsl:value-of select="TITLE" />_<xsl:value-of select="FIRST_NAME"/>_<xsl:value-of select="MIDDLE_NAME" />_<xsl:value-of select="LAST_NAME" />_<xsl:value-of select="SUFFIX" /></td></tr>
<tr><td>FATHER/HUSBAND NAME</td><td><xsl:value-of select="FH_NAME" /></td></tr> 
<tr><td>ADDRESS1 </td><td><xsl:value-of select="ADDRESS/ADDRESS1" /></td></tr>
<tr><td>ADDRESS2</td><td><xsl:value-of select="ADDRESS/ADDRESS2" /></td></tr> 
<tr><td>ADDRESS3 </td><td><xsl:value-of select="ADDRESS/ADDRESS3" /></td></tr>
<tr><td>CITY </td><td><xsl:value-of select="ADDRESS/CITY" /></td></tr>
<tr><td>STATE </td><td><xsl:value-of select="ADDRESS/STATE" /></td></tr>
<tr><td>COUNTRY </td><td><xsl:value-of select="ADDRESS/COUNTRY" /></td></tr>
<tr><td>PIN </td><td><xsl:value-of select="ADDRESS/PIN" /></td></tr>
<tr><td>PHONE </td><td>(<xsl:value-of select="ADDRESS/PHONE_IND" />)<xsl:value-of select="ADDRESS/PHONE" /></td></tr>
<tr><td>ALTERNATE PHONE </td><td>(<xsl:value-of select="ADDRESS/ALT_PHONE_IND" />)<xsl:value-of select="ADDRESS/ALT_PHONE" /></td></tr>
<tr><td>FAX </td><td><xsl:value-of select="ADDRESS/FAX" /></td></tr>
<tr><td>USER TEXT 1 </td><td><xsl:value-of select="ADDRESS/UT1" /></td></tr> 
<tr><td>USER TEXT 2</td><td><xsl:value-of select="ADDRESS/UT2" /></td></tr> 
<tr><td>USER TEXT 3</td><td><xsl:value-of select="ADDRESS/UT3" /></td></tr> 
<tr><td>REMARK</td><td><xsl:value-of select="REMARK" /></td></tr> 
</xsl:for-each>
</table>
</td>
</tr>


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

  
  