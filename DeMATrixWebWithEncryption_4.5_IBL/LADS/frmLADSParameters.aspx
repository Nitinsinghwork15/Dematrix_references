<%@ Page language="c#" Codebehind="frmLADSParameters.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.LADS.frmLADSParameters" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Map DP Clients with LADS Account</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript">
		
		var tACCT="";
		var tGLOB="";
		var tINTAPP="";
		var tIRRG="";
		var tMAXP="";
		var tODLMT="";
		var tACCTDesc="";

		function cmd_Clear()
		{
			document.all("txtParamType").value="";
			document.all("txtParamSubType").value="";
			document.all("txtParamdesc").value="";
			document.all("txtParamValue").value="";
			
			document.all("txtACCT").value  = "";
			document.all("txtGLOB").value = "";
			document.all("txtINTAPP").value = "";
			document.all("txtIRRG").value = "";
			document.all("txtMAXP").value = "";
			document.all("txtODLMT").value = "";
			document.all("txtACCTDesc").value  = "";
			
		}
		
		function fnTabClick(TabNo)
		{
			

			
			document.all("cmdSave").style.display ="none";
			document.all("cmdUpdate").style.display ="inline";
			document.all("cmdClear").style.display ="inline";
			if(TabNo == 1)
			{
				document.all("Td1").className="clsTabSelected1";
				document.all("Td2").className="clsTab";
				document.all("hdnTabNo").value = TabNo;
			
				document.all("tableAcctType").style.display="inline";
				document.all("tableType").style.display="none";
				document.all("hdnMode").value  = "AcctType";
				document.all("tblPARAMS").style.display="inline";
				document.all("tblPARAMS1").style.display="none";
				
				document.all("tdACCT").innerHTML  = "<b>Account Category : "  + tACCTDesc + "</b>";
				document.all("txtACCT").value  = tACCT;
				document.all("txtGLOB").value = tGLOB;
				document.all("txtINTAPP").value = tINTAPP;
				document.all("txtIRRG").value = tIRRG;
				document.all("txtMAXP").value = tMAXP;
				document.all("txtODLMT").value = tODLMT;
								
				document.all("txtACCTDesc").readOnly =true;
				document.all("txtACCTDesc").style.display="none";
				document.all("lblACCTDesc").style.display="none";
				document.all("txtACCTDesc").value  = "";
				document.all("txtACCT").readOnly =true;
			}
			if(TabNo == 2)
			{
				document.all("Td1").className="clsTab";
				document.all("Td2").className="clsTabSelected1";
				document.all("hdnTabNo").value = TabNo;
				
				document.all("tableAcctType").style.display="none";
				document.all("tableType").style.display="inline";
				document.all("hdnMode").value  = "Type";
				document.all("tblPARAMS1").style.display="inline";
				document.all("tblPARAMS").style.display="none";
				
				document.all("txtParamType").value  = "";
				document.all("txtParamSubType").value  = "";
				document.all("txtParamdesc").value = "";
				document.all("txtParamValue").value = "";
				
				document.all("txtParamType").readOnly =true;
				document.all("txtParamSubType").readOnly =true;
				document.all("txtParamdesc").readOnly =true;
			}
		}
		function cmdNew_Click()
		{
			if(document.all("hdnMode").value  == "AcctType")
			{
				document.all("tableAcctType").style.display="inline";
				document.all("tableType").style.display="none";
				
				document.all("txtACCTDesc").readOnly =false;
				document.all("txtACCTDesc").style.display="inline";
				document.all("lblACCTDesc").style.display="inline";
				document.all("txtACCTDesc").value  = "";
				document.all("txtACCT").readOnly =false;
				document.all("txtACCT").value  = "";
				document.all("txtGLOB").value = "";
				document.all("txtINTAPP").value = "";
				document.all("txtIRRG").value = "";
				document.all("txtMAXP").value = "";
				document.all("txtODLMT").value = "";
				document.all("tdACCT").innerHTML  = "<b>Account Category : </b>";
				document.all("cmdSave").style.display ="inline";
				document.all("cmdUpdate").style.display ="none";
				document.all("cmdClear").style.display ="none";
			}
			else
			{
				document.all("tableAcctType").style.display="none";
				document.all("tableType").style.display="inline";
				document.all("txtParamType").readOnly =false;
				document.all("txtParamSubType").readOnly =false;
				document.all("txtParamdesc").readOnly =false;
				document.all("txtParamType").value ="";
				document.all("txtParamSubType").value ="";
				document.all("txtParamdesc").value ="";
				document.all("txtParamValue").value ="";
				document.all("cmdSave").style.display ="inline";
				document.all("cmdUpdate").style.display ="none";
				document.all("cmdClear").style.display ="none";
			}
		}
		
		function checkTypePresent()
		{
			var parType;
			
			var strCsv=document.all("tdType");
			var strCsv1=document.all("tdType1");
			
			var i=0;
			var j=0;
			var k=0;
			var cnt=0;
			
			if(document.all("hdnMode").value  == "AcctType")
			{
				if(document.all("txtACCT").value=="")
				{
					alert("Please Enter Type.")
					return false;
				}
				parType=document.all("txtACCT").value;
				if(document.all("txtACCTDesc").value =="")
				{
					alert("Please Enter ACCT Description.")
					return false;
				}
				if(document.all("txtGLOB").value =="" || document.all("txtGLOB").value < 0 || document.all("txtGLOB").value >=100)
				{
					alert("Please Enter Proper GLOB Value less then 100.")
					return false;
				}
				if(document.all("txtINTAPP").value =="" || document.all("txtINTAPP").value < 0 || document.all("txtINTAPP").value >=100)
				{
					alert("Please Enter Proper INTAPP Value less then 100.")
					return false;
				}
				if(document.all("txtIRRG").value =="" || document.all("txtIRRG").value < 0 || document.all("txtIRRG").value >=100)
				{
					alert("Please Enter Proper IRRG Value less then 100.")
					return false;
				}
				if(document.all("txtMAXP").value =="" || document.all("txtMAXP").value < 0 || document.all("txtMAXP").value >=100)
				{
					alert("Please Enter Proper MAXP Value less then 100.")
					return false;
				}
				if(document.all("txtODLMT").value =="" || document.all("txtGLOB").value < 0 || document.all("txtGLOB").value >=2000000)
				{
					alert("Please Enter Proper ODLMT Value less then 2000000.")
					return false;
				}
				
			}
			else
			{
				parType=document.all("txtParamSubType").value;
				if(parType == "")
				{
					alert("Please Enter Type.")
					return false;
				}
				if(document.all("txtParamType").value  == "")
				{
					alert("Please Enter Parameter Type.")
					return false;
				}
				if(document.all("txtParamdesc").value  == "")
				{
					alert("Please Enter Parameter Description.")
					return false;
				}
				if(document.all("txtParamValue").value  == "")
				{
					alert("Please Enter Parameter Value.")
					return false;
				}
			}
			
			if(strCsv.length == undefined)
			{
				j=1;
			}
			else
			{
				for(i=0;i<strCsv.length;i++)
				{	
					if(strCsv[i].innerText==parType)
					{
						cnt++;		
					}

				}
			}
			
			if(strCsv1.length == undefined)
			{
				k=1;
			}
			else
			{
				for(i=0;i<strCsv1.length;i++)
				{	
					if(strCsv1[i].innerText==parType)
					{
						cnt++;		
					}

				}
			}
			
			if(j!=1 && k!=1)
			{
				if(cnt>0)
				{
					alert("This Type is allready present.")
					return false;
				}
			}
			return true;
		}
		function HideErrors()
		{
			if(document.all("divErrors").style.display=="block")
			{
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				document.all("s1").innerText="Show Errors";
			}
			else
			{
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				document.all("s1").innerText="Hide Errors ";
			}
		}	
		function checkData()
		{
			var sErrors="";
			if(document.all("hdnMode").value  == "AcctType")
			{
				if(document.all("txtACCT").value=="")
				{
					sErrors= sErrors +"Please Enter Type.\n";
				}
				parType=document.all("txtACCT").value;
				
				if(document.all("txtGLOB").value =="" || document.all("txtGLOB").value < 0 || document.all("txtGLOB").value >=100)
				{
					sErrors= sErrors +"Please Enter Proper GLOB Value less then 100.\n";
				}
				if(document.all("txtINTAPP").value =="" || document.all("txtINTAPP").value < 0 || document.all("txtINTAPP").value >=100)
				{
					sErrors= sErrors +"Please Enter Proper INTAPP Value less then 100.\n";
				}
				if(document.all("txtIRRG").value =="" || document.all("txtIRRG").value < 0 || document.all("txtIRRG").value >=100)
				{
					sErrors= sErrors +"Please Enter Proper IRRG Value less then 100.\n";
				}
				if(document.all("txtMAXP").value =="" || document.all("txtMAXP").value < 0 || document.all("txtMAXP").value >=100)
				{
					sErrors= sErrors +"Please Enter Proper MAXP Value less then 100.\n";
				}
				if(document.all("txtODLMT").value =="" || document.all("txtGLOB").value < 0 || document.all("txtGLOB").value >=2000000)
				{
					sErrors= sErrors +"Please Enter Proper ODLMT Value less then 2000000.\n";
				}
				
			}
			else
			{
				parType=document.all("txtParamSubType").value;
				if(parType == "")
				{
					sErrors= sErrors +"Please Enter Type.\n";
				}
				if(document.all("txtParamType").value  == "")
				{
					sErrors= sErrors +"Please Enter Parameter Type.\n";
				}
				if(document.all("txtParamdesc").value  == "")
				{
					sErrors= sErrors +"Please Enter Parameter Description.\n";
				}
				if(document.all("txtParamValue").value  == "")
				{
					sErrors= sErrors +"Please Enter Parameter Value.";
				}
			}
			if(sErrors!="")
			{
				alert(sErrors);
				return false;
			}
			else
			{
				return true;
			}
		}
		function Validate_Inputs()
		{
			var ParaType=document.all("txtParamType").value;
			var subType=document.all("txtParamSubType").value;
			var ParaValue=document.all("txtParamValue").value;
			
			if(ParaType=="CLMT" && subType=="VAL")
			{
				if(ParaValue>100 || ParaValue <= 0)
					{
						alert("Enter Valid Value For This Parameter(Between [1-100])");			
						return false;
					}
			}

			if(ParaType=="GLOB")
			{
				if(ParaValue>100 || ParaValue <= 0)
					{
						alert("Enter Valid Value For This Parameter(Between [1-100])");			
						return false;
					}
			}
					
			if(ParaType=="INTAPP")
			{
				if(ParaValue>100 || ParaValue <= 0)
					{
						alert("Enter Valid Value For This Parameter(Between [1-100])");			
						return false;
					}
			}
			
			if(ParaType=="IRRG")
			{
				if(ParaValue>100 || ParaValue <= 0)
					{
						alert("Enter Valid Value For This Parameter(Between [1-100])");			
						return false;
					}
			}			
			
			if(ParaType=="MAXP")
			{
				if(ParaValue>100 || ParaValue <= 0)
					{
						alert("Enter Valid Value For This Parameter(Between [1-100])");			
						return false;
					}
			}				

		}
		function onload()
		{
			document.all("tableAcctType").style.display="inline";
			document.all("tableType").style.display="none";
			document.all("hdnMode").value  = "AcctType";
			fnTabClick(1);
			//document.all("txtACCT").onkeypress = new Function ("eventHandler('STRING','')") ;	
			//document.all("txtGLOB").onkeypress = new Function ("eventHandler('NUMBER','')") ;		
			//document.all("txtINTAPP").onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			//document.all("txtIRRG").onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			//document.all("txtMAXP").onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			//document.all("txtODLMT").onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			addhandlers(document.all);
		}
		function addhandlers(f)
		{ 
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];    
		        
		      	// numbers         
				if (e.name == "txtGLOB" ||
					e.name == "txtINTAPP" ||
					e.name == "txtIRRG" ||
					e.name == "txtMAXP" 
					)
				{        
					
					e.onkeypress = new Function ("eventHandler('QUANTITY','')") ;	
					continue;
				}
				else if( e.name == "txtODLMT")
				{
					e.onkeypress = new Function ("eventHandler('NUMBER','');") ;        	
					continue;
				} 
				else if( e.name == "txtACCT")
				{
					e.onkeypress = new Function ("eventHandler('STRING','');") ;     	
					continue;
				}  
			}
		}		
		</SCRIPT>
	</HEAD>
	<BODY onload="InitializeMenuArea();onload();">
		<form id="frmLADSParameters" method="post" runat="server">
			<DIV id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 2px; BACKGROUND-COLOR: #ffffcc"
				runat="server"><SPAN id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
					runat="server">Hide Errors</SPAN>
			</DIV>
			<DIV id="divErrors" style="Z-INDEX: 103; LEFT: 500px; WIDTH: 35%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0%; BACKGROUND-COLOR: gainsboro"
				runat="server"></SPAN></DIV>
			<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
				<TABLE id="OuterFrame" align="center" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Font-Size="X-Small" Width="413px"
								Font-Bold="True"> LADS Parameter Setup</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="cslmsg" EnableViewState="False" WIDTH="526px"
								ForeColor="#C00000"></asp:label></TD>
					</TR>
					<TR>
						<TD>
							<TABLE id="Table2" width="100%">
								<TR>
									<TD class="clsTabSelected1" id="Td1" style="CURSOR: hand" onclick="fnTabClick(1)" width="50%"><B>
											Account&nbsp;Parameter&nbsp;Setup</B>&nbsp;<INPUT class="inputbutton" style="WIDTH: 0px; HEIGHT: 0px" accessKey="1" type="button"
											size="0">
									</TD>
									<TD class="clsTabSelected1" id="Td2" style="CURSOR: hand" onclick="fnTabClick(2)" width="50%"><B><B>
												Other&nbsp;Parameter&nbsp;Setup</B></B> <INPUT class="inputbutton" style="WIDTH: 0px; HEIGHT: 0px" accessKey="2" type="button"
											size="0">
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<TD vAlign="top">
							<TABLE style="WIDTH: 696px; HEIGHT: 134px">
								<TR>
									<TD style="WIDTH: 324px" vAlign="top">
										<TABLE id="tableAcctType" style="WIDTH: 684px; HEIGHT: 122px">
											<TR>
												<TD width="50%"></TD>
												<TD width="10%"><STRONG>Value</STRONG></TD>
												<TD width="40%">
													<DIV id="lblACCTDesc" style="DISPLAY: inline; WIDTH: 164px; HEIGHT: 15px" ms_positioning="FlowLayout"><STRONG>Description</STRONG></DIV>
												</TD>
											</TR>
											<TR>
												<TD id="tdACCT" width="50%"><B>Account Category : </B>
												</TD>
												<TD width="10%"><INPUT class="inputtext" id="txtACCT" style="WIDTH: 64px; HEIGHT: 20px" readOnly type="text"
														maxLength="8" size="5" name="txtParamdesc" runat="server"></TD>
												<TD width="40%"><INPUT class="inputtext" id="txtACCTDesc" style="DISPLAY: none; WIDTH: 252px; HEIGHT: 20px"
														readOnly type="text" maxLength="100" size="36" name="txtACCTDesc" runat="server"></TD>
											</TR>
											<TR>
												<TD id="tdGLOB" style="WIDTH: 850px">GLOBAL MARGIN (%)</TD>
												<TD style="WIDTH: 72px"><INPUT class="inputtext" id="txtGLOB" style="WIDTH: 64px; HEIGHT: 20px" type="text" maxLength="8"
														size="5" name="txtParamdesc" runat="server"></TD>
												<TD style="WIDTH: 220px"></TD>
											</TR>
											<TR>
												<TD id="tdINTAPP" style="WIDTH: 850px">
													Interest Rate (%)</TD>
												<TD style="WIDTH: 72px"><INPUT class="inputtext" id="txtINTAPP" style="WIDTH: 64px; HEIGHT: 20px" type="text" maxLength="8"
														size="5" name="txtParamdesc" runat="server"></TD>
												<TD style="WIDTH: 220px"></TD>
											</TR>
											<TR>
												<TD id="tdIRRG" style="WIDTH: 850px">DANGER MARGIN (%)</TD>
												<TD style="WIDTH: 72px"><INPUT class="inputtext" id="txtIRRG" style="WIDTH: 64px; HEIGHT: 20px" type="text" maxLength="8"
														size="5" name="txtParamdesc" runat="server"></TD>
												<TD style="WIDTH: 220px"></TD>
											</TR>
											<TR>
												<TD id="tdMAXP" style="WIDTH: 850px">MAXIMUM PERCENTAGE (%)</TD>
												<TD style="WIDTH: 72px"><INPUT class="inputtext" id="txtMAXP" style="WIDTH: 64px; HEIGHT: 20px" type="text" maxLength="8"
														size="5" name="txtParamdesc" runat="server"></TD>
												<TD style="WIDTH: 220px"></TD>
											</TR>
											<TR>
												<TD id="tdODLMT" style="WIDTH: 850px">OD Limit (Rs.)</TD>
												<TD style="WIDTH: 72px"><INPUT class="inputtext" id="txtODLMT" style="WIDTH: 64px; HEIGHT: 20px" type="text" maxLength="8"
														size="5" name="txtParamdesc" runat="server"></TD>
												<TD style="WIDTH: 220px"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 850px" align="right"></TD>
												<TD style="WIDTH: 72px" align="right"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 324px" vAlign="top">
										<TABLE id="tableType" style="WIDTH: 684px; HEIGHT: 44px">
											<TR>
												<TD style="WIDTH: 84px; HEIGHT: 23px">Type</TD>
												<TD style="WIDTH: 220px; HEIGHT: 23px"><INPUT class="inputtext" id="txtParamSubType" style="WIDTH: 224px; HEIGHT: 20px" readOnly
														type="text" maxLength="20" size="32" name="txtParamSubType" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 84px">Description</TD>
												<TD style="WIDTH: 220px"><INPUT class="inputtext" id="txtParamdesc" style="WIDTH: 521px; HEIGHT: 20px" readOnly
														type="text" maxLength="500" size="81" name="txtParamdesc" runat="server">&nbsp;&nbsp;</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 84px">value
												</TD>
												<TD style="WIDTH: 220px"><INPUT class="inputtext" id="txtParamValue" style="WIDTH: 144px; HEIGHT: 20px" type="text"
														maxLength="45" size="18" name="txtParamValue" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 84px">Param Type
												</TD>
												<TD style="WIDTH: 220px"><INPUT class="inputtext" id="txtParamType" style="WIDTH: 224px; HEIGHT: 20px" readOnly
														type="text" maxLength="10" size="32" name="txtParamType" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 351px" align="right" colSpan="2">&nbsp;&nbsp;&nbsp;</TD>
											</TR>
										</TABLE>
										<TABLE id="Table1" style="WIDTH: 684px; HEIGHT: 20px">
											<TR>
												<TD align="right"><INPUT id="hdnTabNo" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
														size="1" value="1" name="hdnTabNo" runat="server"><INPUT class="InputText" id="hdnMode" style="DISPLAY: none; WIDTH: 18px; HEIGHT: 19px"
														type="text" maxLength="2" size="1" name="txtSchemeCode" runat="server"><INPUT class="inputbutton" id="cmdNew" style="WIDTH: 72px; HEIGHT: 20px; TEXT-ALIGN: center"
														onclick="cmdNew_Click();" type="button" value="New" name="cmdNew"><INPUT class="inputbutton" id="cmdSave" style="DISPLAY: none; WIDTH: 72px; HEIGHT: 20px; TEXT-ALIGN: center"
														onclick="return checkTypePresent();" type="submit" value="Save" name="cmdSave" runat="server"><INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 72px; HEIGHT: 20px" accessKey="S"
														onclick="return checkData();" type="submit" value="Update" name="cmdUpdate" runat="server"><INPUT class="inputbutton" id="cmdClear" style="WIDTH: 72px; HEIGHT: 20px; TEXT-ALIGN: center"
														accessKey="S" onclick="cmd_Clear();" type="button" value="Clear" name="cmdClear"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
							<table style="WIDTH: 100%">
								<TR>
									<TD><SPAN style="OVERFLOW: auto; WIDTH: 688px; HEIGHT: 250px"><asp:xml id="XmlLADSParameter" runat="server" TransformSource="css/ParameterList.xslt"></asp:xml></SPAN></TD>
								</TR>
							</table>
						</TD>
					</TR>
				</TABLE>
			</DIV>
		</form>
	</BODY>
</HTML>
