<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<HEAD>
<script>
var PreviousChargeType="";
function StorePreviousValue(mCtrl)
{
	PreviousChargeType = mCtrl.value;
	
}
function UpdateEventDetails(EVENT_CODE,mCtrl)
{

	var strEventDtls="";
     var EvtName = ""; 
     var ChargeType = "";
	 var ChargeMin = "";
	 var ChargeMax = "";
	 var Charge = "";
	 var FreqType = "";
	 var FreqMin = "";
	 var FreqMax = "";
	 var ExtraCharge = "";
	 var ExcludeSerTax = "";
	 var Preference = "";
	//document.all("cmdSlabDetails"+EVENT_CODE).style.display="inline";
	//alert(mCtrl.value);
	
	if(document.all("lstChargeType"+EVENT_CODE).value == 'A' &amp;&amp;  ( mCtrl.name == "txtChargeMin"  ||mCtrl.name == "txtChargeMax") )
     {
		if(!mCtrl.readOnly)
		{
		alert("Min or Max charge is not allowed for Advanced charge type.");
		}
		mCtrl.value ="";
		mCtrl.readOnly =true;
		return;
     }
     
	if(mCtrl.name == "lstChargeType" &amp;&amp; mCtrl.value == "A")
	{
		var MaxCharge = document.all("txtChargeMax"+EVENT_CODE).value;
		var MinCharge = document.all("txtChargeMin"+EVENT_CODE).value;
			
		var Charge =0;
		try{
		Charge = document.all("txtCharge"+EVENT_CODE).value;
		if(Charge == "") 
			Charge = 0;
		}
		catch(e)
		{}
		
		if((MaxCharge > 0) || (MinCharge > 0) || (Charge > 0)) 
		{
			if(!confirm("Selection of Advanced will remove the current charge details on the screen for event code ["+EVENT_CODE +"] press ok to continue"))
			{
				mCtrl.value = PreviousChargeType;
				return ;
			}
				
			document.all("txtCharge"+EVENT_CODE).value = "";
			document.all("txtChargeMax"+EVENT_CODE).value = "";
			document.all("txtChargeMin"+EVENT_CODE).value = "";
		}	
		document.all("txtCharge"+EVENT_CODE).readOnly = true;		
		document.all("txtChargeMin"+EVENT_CODE).readOnly = true;
		document.all("txtChargeMax"+EVENT_CODE).readOnly = true;
		
		document.all("cmdSlabDetails"+EVENT_CODE).style.display="inline";
		//document.all("cmdTargetClients"+EVENT_CODE).style.display="inline";
		
	}
	else if(mCtrl.name == "lstChargeType")
	{
		document.all("cmdSlabDetails"+EVENT_CODE).style.display="none";
		document.all("hdnSlabDetails"+EVENT_CODE).value="";
		document.all("txtCharge"+EVENT_CODE).readOnly = false;		
		document.all("txtChargeMin"+EVENT_CODE).readOnly = false;
		document.all("txtChargeMax"+EVENT_CODE).readOnly = false;
		document.all("txtChargeMax"+EVENT_CODE).readOnly = false;
		//document.all("hdnTargetClients"+EVENT_CODE).value="";
	}


     EvtName = document.all("txtEvtName"+EVENT_CODE).value; 
     
     ChargeType = document.all("lstChargeType"+EVENT_CODE).value; 
     ChargeMin = document.all("txtChargeMin"+EVENT_CODE).value ;
     ChargeMax = document.all("txtChargeMax"+EVENT_CODE).value ;
	 Charge= document.all("txtCharge"+EVENT_CODE).value ;
	 FreqType = document.all("lstFreqType"+EVENT_CODE).value ;
     FreqMin = document.all("txtFreqMin"+EVENT_CODE).value ;
	 FreqMax = document.all("txtFreqMax"+EVENT_CODE).value ;
     ExtraCharge = document.all("txtExtraCharge"+EVENT_CODE).value ;
     
    if(mCtrl.name == "chkExclSerTax")
		{
			if(mCtrl.checked == true)
			{
				ExcludeSerTax='Y'
				document.all("hdnExServiceTax").value='Y';
			}
			else
			{
				ExcludeSerTax='N'
				document.all("hdnExServiceTax").value='N';
			}
		
		}
		var sExclSerTax=document.all("hdnExServiceTax").value;
		Preference= document.all("txtPreference"+EVENT_CODE).value ;
   //  alert(document.all("chkExclSerTax"+EVENT_CODE).value)
	
	// alert(Preference)
	 
	 //Assign the value to event selection
	 	 
	 strEventDtls = EVENT_CODE +"~" +EvtName + "!" + ChargeType + "@" +ChargeMin + "#" +ChargeMax + "$" +Charge + "%" +FreqType + "^" +FreqMin + "*" 
	 +FreqMax + "?" +ExtraCharge + ">" +sExclSerTax+ "}" +Preference; 
	 document.all("chkEventDetail"+EVENT_CODE).value = strEventDtls;
	
//	 alert("strEventDtls "+ strEventDtls );

}

</script>
</HEAD>

<font size="1">
<SPAN style="overflow=auto; WIDTH: 100%; HEIGHT: 300px; BORDER-LEFT-COLOR: black; BORDER-BOTTOM-COLOR: black; WIDTH: 100%; BORDER-TOP-COLOR: black;  BORDER-RIGHT-COLOR: black;">
<TABLE BORDER="1" WIDTH="100%"> 
		<TR ALIGN="CENTER" BGCOLOR="SILVER">
			<Td rowspan="2" > </Td>
			<TD rowspan="2">DESCRIPTION</TD>
			<TD colspan="3">CHARGE</TD>
			<TD rowspan="2">CHARGE</TD>	
			<TD colspan="3">FREQUENCY</TD>		
			<TD >ADDN </TD>	
			<TD rowspan="2"></TD>
			<TD >EXCLUDE </TD>	
			<TD rowspan="2">PREFERENCE</TD>
			
		</TR>

		<TR ALIGN="CENTER" BGCOLOR="SILVER">
			<TD>TYPE</TD>
			<TD>MIN </TD>		
			<TD>MAX </TD>		
			<TD>TYPE</TD>
			<TD>MIN </TD>		
			<TD>MAX </TD>
			<TD>CHARGES</TD>		
			<TD>SER TAX</TD>
				
			
		</TR>
<xsl:for-each select="NewDataSet/SCHEME_EVENT_DETAILS">
	<TR class="XMLgridRow" name ="trEventRow">
	<xsl:attribute name="id">trEventRow<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
	<xsl:attribute name="onmouseover">//this.bgColor="red";
	</xsl:attribute>
	<xsl:attribute name="onmouseout">//this.bgColor="#999900";
	</xsl:attribute>
	<xsl:attribute name="style">cursor:hand
	</xsl:attribute>
	
			<TD>
				
				<input type="checkBox">
					<xsl:attribute name="id">chkEventDetail<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
					<xsl:attribute name="name">chkEventDetail</xsl:attribute>
					<xsl:attribute name="value"><xsl:value-of select="EVENT_CODE" />~<xsl:value-of select="DESCRIPTION" />!<xsl:value-of select="CHARGE_TYPE" />@<xsl:value-of select="CHARGE_MIN" />#<xsl:value-of select="CHARGE_MAX" />$<xsl:value-of select="CHARGE" />%<xsl:value-of select="FREQUENCY_CODE" />^<xsl:value-of select="FREQ_MIN_CHARGES" />*<xsl:value-of select="FREQ_MAX_CHARGES" />?<xsl:value-of select="ADDITIONAL_CHARGES" />><xsl:value-of select="EXCLUDE_SER_TAX" />}<xsl:value-of select="PREFERENCE" /></xsl:attribute>
					<xsl:attribute name="title"><xsl:value-of select="EVENT_CODE" /></xsl:attribute>
					<xsl:choose>
						<xsl:when test="EVT_SEL[. = 'Y']">
							<xsl:attribute name="checked"> true</xsl:attribute>
						</xsl:when>
					</xsl:choose>	
					
				</input>
								
			</TD>
			<TD>
					<INPUT class="inputtext" style="WIDTH: 260px; HEIGHT: 17px" type="text"
					maxLength="100" size="3" name="txtEvtName" >
					<xsl:attribute name="id">txtEvtName<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
					<xsl:attribute name="value"><xsl:value-of select="DESCRIPTION" /></xsl:attribute>
					<xsl:attribute name="title"><xsl:value-of select="DESCRIPTION" /></xsl:attribute>
					<xsl:attribute name="onkeypress">eventHandler('STRING')</xsl:attribute>
					<xsl:attribute name="onblur">
					UpdateEventDetails('<xsl:value-of select="EVENT_CODE" />',this);
					</xsl:attribute>
					</INPUT>
										
			</TD>
			
			<TD>
					<SELECT style="WIDTH: 74px" name="lstChargeType" >
					<xsl:attribute name="id">lstChargeType<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
					<xsl:attribute name="onchange">
					UpdateEventDetails('<xsl:value-of select="EVENT_CODE" />',this);
					</xsl:attribute>	
					<xsl:attribute name="onfocus">
					StorePreviousValue(this);
					</xsl:attribute>	
					
					<!--<xsl:attribute name="onblur">UpdateEventDetails('<xsl:value-of select="EVENT_CODE" />',this);</xsl:attribute>-->
					<xsl:choose>
						<xsl:when test="CHARGE_TYPE_RANGE[. = '14']">	
							<option value="F">
							<xsl:choose>
							<xsl:when test="CHARGE_TYPE[. = 'F']">
							<xsl:attribute name="selected">selected</xsl:attribute>
							</xsl:when>
							</xsl:choose>	
							FLAT</option>
							<option value="P">
							<xsl:choose>
							<xsl:when test="CHARGE_TYPE[. = 'P']">
							<xsl:attribute name="selected">selected</xsl:attribute>
							</xsl:when>
							</xsl:choose>	
							PERCENT</option>
							<option value="C">
							<xsl:choose>
							<xsl:when test="CHARGE_TYPE[. = 'C']">
							<xsl:attribute name="selected">selected</xsl:attribute>
							</xsl:when>
							</xsl:choose>	
							PER CERT</option>
						</xsl:when>
						<xsl:when test="CHARGE_TYPE_RANGE[. = '2']">	
							<option value="F">
							<xsl:choose>
							<xsl:when test="CHARGE_TYPE[. = 'F']">
							<xsl:attribute name="selected">selected</xsl:attribute>
							</xsl:when>
							</xsl:choose>FLAT</option>
						</xsl:when>
						<xsl:when test="CHARGE_TYPE_RANGE[. = '6']">	
							<option value="F">
							<xsl:choose>
							<xsl:when test="CHARGE_TYPE[. = 'F']">
							<xsl:attribute name="selected">selected</xsl:attribute>
							</xsl:when>
							</xsl:choose>
							FLAT</option>
							<option value="P">
							<xsl:choose>
							<xsl:when test="CHARGE_TYPE[. = 'P']">
							<xsl:attribute name="selected">selected</xsl:attribute>
							</xsl:when>
							</xsl:choose>
							PERCENT</option>
						</xsl:when>
						<xsl:when test="CHARGE_TYPE_RANGE[. = '4']">	
							<option value="P">
							<xsl:choose>
							<xsl:when test="CHARGE_TYPE[. = 'P']">
							<xsl:attribute name="selected">selected</xsl:attribute>
							</xsl:when>
							</xsl:choose>PERCENT</option>
						</xsl:when>
						<xsl:when test="CHARGE_TYPE_RANGE[. = '30']">	
							<option value="F">
							<xsl:choose>
							<xsl:when test="CHARGE_TYPE[. = 'F']">
							<xsl:attribute name="selected">selected</xsl:attribute>
							</xsl:when>
							</xsl:choose>	
							FLAT</option>
							<option value="P">
							<xsl:choose>
							<xsl:when test="CHARGE_TYPE[. = 'P']">
							<xsl:attribute name="selected">selected</xsl:attribute>
							</xsl:when>
							</xsl:choose>	
							PERCENT</option>
							<option value="C">
							<xsl:choose>
							<xsl:when test="CHARGE_TYPE[. = 'C']">
							<xsl:attribute name="selected">selected</xsl:attribute>
							</xsl:when>
							</xsl:choose>	
							PER CERT</option>
							<option value="Q">
							<xsl:choose>
							<xsl:when test="CHARGE_TYPE[. = 'Q']">
							<xsl:attribute name="selected">selected</xsl:attribute>
							</xsl:when>
							</xsl:choose>	
							PER 100 Qty</option>
						</xsl:when>
					</xsl:choose>
					<option value="A">
							<xsl:choose>
								<xsl:when test="CHARGE_TYPE[. = 'A']">
									<xsl:attribute name="selected">selected</xsl:attribute>
								</xsl:when>
							</xsl:choose>	
						ADVANCED
					</option>	
					
					
					</SELECT>
			</TD>
			<TD>	<INPUT class="inputtext" style="WIDTH: 52px; HEIGHT: 17px" type="text"
					maxLength="6" size="3" name="txtChargeMin" >
					<xsl:attribute name="id">txtChargeMin<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
					<xsl:attribute name="value"><xsl:value-of select="CHARGE_MIN" /></xsl:attribute>
					<xsl:attribute name="onkeypress">eventHandler('QUANTITY')</xsl:attribute>
					<xsl:attribute name="onblur">
					UpdateEventDetails('<xsl:value-of select="EVENT_CODE" />',this);
					</xsl:attribute>
					
					</INPUT>
			</TD>
			<TD>	<INPUT class="inputtext" style="WIDTH: 52px; HEIGHT: 17px" type="text"
					maxLength="6" size="3" name="txtChargeMax">
					<xsl:attribute name="id">txtChargeMax<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
					<xsl:attribute name="value"><xsl:value-of select="CHARGE_MAX" /></xsl:attribute>
					<xsl:attribute name="onkeypress">eventHandler('QUANTITY')</xsl:attribute>
					<xsl:attribute name="onblur">
					UpdateEventDetails('<xsl:value-of select="EVENT_CODE" />',this);
					</xsl:attribute>
					</INPUT>
			</TD>
			<TD style="HEIGHT: 15px" >
					<INPUT class="inputtext" style="WIDTH: 52px; HEIGHT: 17px" type="text" maxLength="6" size="3" name="txtCharge" >
					<xsl:attribute name="id">txtCharge<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
					<xsl:attribute name="value"><xsl:value-of select="CHARGE" /></xsl:attribute>
					<xsl:attribute name="onkeypress">eventHandler('QUANTITY')</xsl:attribute>
					<xsl:attribute name="onblur">
					UpdateEventDetails('<xsl:value-of select="EVENT_CODE" />',this);
					</xsl:attribute>
					</INPUT>
					<xsl:choose>
						<xsl:when test="EVENT_TYPE[. = 'P']">
							<INPUT class="inputbutton" id="cmdPeriodincDetails" style="WIDTH: 20px; HEIGHT: 20px" accessKey="n"
							type="button" value="P" name="cmdPeriodincDetails" runat="server" >
							<xsl:attribute name="onclick">
							ShowPeriodicInfo('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="DESCRIPTION" />');
							</xsl:attribute>
							
							</INPUT>
						</xsl:when>
					</xsl:choose>	
					<!-- 
					<xsl:choose>
					<xsl:when test="CHARGE_TYPE_RANGE[. = '14' or . = '6' or . = '30']"> -->
						<INPUT class="inputbutton" style="WIDTH: 20px; HEIGHT: 20px" accessKey="n" type="button" value="S" name="cmdSlabDetails" runat="server" >
						<xsl:attribute name="id">cmdSlabDetails<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
						<xsl:attribute name="style">display: none </xsl:attribute>
							<xsl:attribute name="onclick">
								ShowSlabDetails('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="DESCRIPTION" />');
							</xsl:attribute>
						 </INPUT>
						 <!--
					</xsl:when>
					</xsl:choose>-->
					<INPUT style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1" name="hdnSlabDetails" runat="server">
						<xsl:attribute name="id">hdnSlabDetails<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
					</INPUT>
					
			</TD>
			<TD><SELECT name="lstFreqType">
				<xsl:attribute name="id">lstFreqType<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
						
				<xsl:attribute name="onchange">UpdateEventDetails('<xsl:value-of select="EVENT_CODE" />',this);</xsl:attribute>	
						<OPTION value="N">NA</OPTION>
						<OPTION value="B">
							<xsl:choose>
						
							<xsl:when test="FREQUENCY_CODE[. = 'B']">
								<xsl:attribute name="selected">selected</xsl:attribute>
							</xsl:when>
							</xsl:choose>Bi-Yearly
						</OPTION>
						<OPTION value="F">
							<xsl:choose>
							<xsl:when test="FREQUENCY_CODE[. = 'F']">
								<xsl:attribute name="selected">selected</xsl:attribute>
							</xsl:when>
							</xsl:choose>Fortnightly
						</OPTION>
						<OPTION value="M">
							<xsl:choose>
							<xsl:when test="FREQUENCY_CODE[. = 'M']">
								<xsl:attribute name="selected">selected</xsl:attribute>
							</xsl:when>
							</xsl:choose>	
								Monthly
						</OPTION>
						<OPTION value="Q">
						<xsl:choose>
						<xsl:when test="FREQUENCY_CODE[. = 'Q']">
							<xsl:attribute name="selected">selected</xsl:attribute>
						</xsl:when>
						</xsl:choose>Quarterly</OPTION>
						<OPTION value="W"><xsl:choose>
						<xsl:when test="FREQUENCY_CODE[. = 'W']">
							<xsl:attribute name="selected">selected</xsl:attribute>
						</xsl:when>
						</xsl:choose>Weekly</OPTION>
						<OPTION value="Y"><xsl:choose>
						<xsl:when test="FREQUENCY_CODE[. = 'Y']">
							<xsl:attribute name="selected">selected</xsl:attribute>
						</xsl:when>
						</xsl:choose>Yearly</OPTION>
				
				</SELECT>
				
			</TD>
			<TD><INPUT class="inputtext" style="WIDTH: 52px; HEIGHT: 17px" type="text"
					maxLength="6" size="3" name="txtFreqMin" >
				<xsl:attribute name="id">txtFreqMin<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
				<xsl:attribute name="value"><xsl:value-of select="FREQ_MIN_CHARGES" /></xsl:attribute>
				<xsl:attribute name="onkeypress">eventHandler('QUANTITY')</xsl:attribute>
				<xsl:attribute name="onblur">
					UpdateEventDetails('<xsl:value-of select="EVENT_CODE" />',this);
				</xsl:attribute>
				</INPUT>	
			</TD>
			<TD><INPUT class="inputtext" id="txtFreqMax" style="WIDTH: 52px; HEIGHT: 17px" type="text"
					maxLength="6" size="3" name="txtFreqMax">
					<xsl:attribute name="value"><xsl:value-of select="FREQ_MAX_CHARGES" /></xsl:attribute>
					<xsl:attribute name="id">txtFreqMax<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
					<xsl:attribute name="onkeypress">eventHandler('QUANTITY')</xsl:attribute>
					<xsl:attribute name="onblur">
					UpdateEventDetails('<xsl:value-of select="EVENT_CODE" />',this);
					</xsl:attribute>
				</INPUT>	
				
							
					
			</TD>
			<TD><INPUT class="inputtext" id="txtExtraCharge" style="WIDTH: 52px; HEIGHT: 17px" type="text"
					maxLength="6" size="3" name="txtExtraCharge" >
				<xsl:attribute name="value"><xsl:value-of select="ADDITIONAL_CHARGES" /></xsl:attribute>	
				<xsl:attribute name="id">txtExtraCharge<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
				<xsl:attribute name="onkeypress">eventHandler('QUANTITY')</xsl:attribute>
				<xsl:attribute name="onblur">
					UpdateEventDetails('<xsl:value-of select="EVENT_CODE" />',this);
				</xsl:attribute>
				</INPUT>
			</TD>
			<TD>
				<xsl:choose>
					<xsl:when test="EVENT_CODE[. &gt; 1002]">
						<xsl:choose>
						<xsl:when test="EVENT_CODE[. &lt; 2001]">
						<INPUT class="inputbutton" id="cmdDiscountedIsins" style="WIDTH: 20px; HEIGHT: 20px" accessKey="n"
						type="button" value="I" name="cmdDiscountedIsins" runat="server" >
						<xsl:attribute name="onclick">cmdSearchISIN_Onclick('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="DESCRIPTION" />');
						</xsl:attribute>
						</INPUT>
						</xsl:when>                                                   
						</xsl:choose>
					</xsl:when>
				</xsl:choose>	
				
				<xsl:choose>
					<xsl:when test="EVENT_CODE[. &gt; 2002]">
						<xsl:choose>
						<xsl:when test="EVENT_CODE[. &lt; 3001]">
						<INPUT class="inputbutton" id="cmdTargetClients" style="WIDTH: 20px; HEIGHT: 20px" accessKey="c"
						type="button" value="C" name="cmdTargetClients" runat="server" >
						<xsl:attribute name="onclick">ShowTargetClients('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="DESCRIPTION" />');
						</xsl:attribute>
						</INPUT>
						<INPUT style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1" name="hdnTargetClients" runat="server">
						<xsl:attribute name="id">hdnTargetClients<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
						</INPUT>
						</xsl:when>                                                   
						</xsl:choose>
					</xsl:when>
				</xsl:choose>	
				
			</TD>
			<td>
			<input type="checkBox">
					<xsl:attribute name="id">chkExclSerTax<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
					<xsl:attribute name="value"><xsl:value-of select="EXCLUDE_SER_TAX" /></xsl:attribute>
					<xsl:attribute name="name">chkExclSerTax</xsl:attribute>
					<xsl:choose>
						<xsl:when test="EXCLUDE_SER_TAX[. = 'Y']">
							<xsl:attribute name="checked"> true</xsl:attribute>
						</xsl:when>
					</xsl:choose>	
					<xsl:attribute name="onblur">
						UpdateEventDetails('<xsl:value-of select="EVENT_CODE" />',this);
					</xsl:attribute>
							
			</input>
			</td>
			
			<TD style="HEIGHT: 15px" >
					<INPUT class="inputtext" style="WIDTH: 52px; HEIGHT: 17px" type="text" maxLength="2" size="3" name="txtPreference" >
					<xsl:attribute name="id">txtPreference<xsl:value-of select="EVENT_CODE" /></xsl:attribute>
					<xsl:attribute name="value"><xsl:value-of select="PREFERENCE" /></xsl:attribute>
					<xsl:attribute name="onkeypress">eventHandler('NUMBER','')</xsl:attribute>
					<xsl:attribute name="onblur">
					UpdateEventDetails('<xsl:value-of select="EVENT_CODE" />',this);
					</xsl:attribute>
					</INPUT>
					<!--<INPUT class="inputbutton" id="cmdTargetClients" style="WIDTH: 20px; HEIGHT: 20px" accessKey="C"
							type="button" value="C" name="cmdTargetClients" runat="server" >
							<xsl:attribute name="onclick">
							ShowTargetClients('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="DESCRIPTION" />');
							</xsl:attribute>
							
							</INPUT>
					<xsl:choose>
						<xsl:when test="EVENT_TYPE[. = 'P']">
							<INPUT class="inputbutton" id="cmdPeriodincDetails" style="WIDTH: 20px; HEIGHT: 20px" accessKey="n"
							type="button" value="P" name="cmdPeriodincDetails" runat="server" >
							<xsl:attribute name="onclick">
							ShowPeriodicInfo('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="DESCRIPTION" />');
							</xsl:attribute>
							
							</INPUT>
						</xsl:when>
					</xsl:choose>	-->
					
					<!--<INPUT class="inputbutton" id="cmdSlabDetails" style="WIDTH: 20px; HEIGHT: 20px" accessKey="n" type="button" value="S" name="cmdSlabDetails" runat="server" >
						<xsl:attribute name="onclick">
							ShowSlabDetails('<xsl:value-of select="EVENT_CODE" />','<xsl:value-of select="DESCRIPTION" />');
						</xsl:attribute>
					</INPUT>		
					-->
			</TD>
</TR>
</xsl:for-each>
</TABLE>
</SPAN>
</font>

</HTML>
</xsl:template>
</xsl:stylesheet>