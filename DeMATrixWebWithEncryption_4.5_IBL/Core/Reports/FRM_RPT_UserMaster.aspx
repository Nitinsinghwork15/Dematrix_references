<%@ Page language="c#" Codebehind="FRM_RPT_UserMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.Reports.FRM_RPT_UserMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<TITLE>FRM_RPT_USM_UserMaster</TITLE>
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript">
		function cmdClear_onClick()
		{
			document.all("txtLocationId").value = "";
			document.all("lstLocation").innerHTML="";
			document.all("lstUserId").innerHTML="";
			document.all("lstRole").innerHTML="";
			document.all("txtCopy").value = ""; 
			document.all("txtClosedOnFrom").value = "dd/mm/yyyy"; 
			document.all("txtClosedOnTo").value = "dd/mm/yyyy"; 
			
			document.all("txtCreatedOnFrom").value = "dd/mm/yyyy"; 
			document.all("txtCreatedOnTo").value = "dd/mm/yyyy";
			
			/*document.all("optReport").checked=true;*/
			document.all("chkNCFM").checked=false;
			document.all("chkCDSL").checked=false;
			document.all("chkCSV").checked=false;
			document.all("cmdConfigure").disabled=false;
			document.all("cmdConfigure").value="Report Type";
			document.all("hdnLocationCSV").value="";
			document.all("hdnRoleCSV").value="";
			document.all("hdnUserIdCSV").value="";
		}
		
		
		function configOnclick()
		{
			/*var oArg = new Object();		 				
							
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
												
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 70 ;				
			
				oArg.topMarginMax  = 2;
				oArg.leftMarginMax = 2;			
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
							  								
							  								
							  								
				var oRetValue = window.showModalDialog("../POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				if(oRetValue == null)
				{							
					return ;
				}
				else 
				{					
				 	document.all("hdnTopMargin").value = oRetValue.topMargin ;
					document.all("hdnLeftMargin").value = oRetValue.leftMargin;
					document.all("hdnCharsPerRow").value = oRetValue.colPerLine;
					document.all("hdnLinesPerPage").value = oRetValue.linesPerPage;
					document.all("hdnPrintedStny").value = oRetValue.printedStationary;
					return ;
				}
				
				
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;*/
				
				var oArg = new Object();
				var oArgType= new Object();	
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../NSDL/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
		}
		
		function EnableCSVFile()
		{
			if(document.all("chkCSV").checked)
			{
				document.all("cmdConfigure").value="Congifure";
				document.all("cmdConfigure").disabled=true;
			}
			else
			{
				document.all("cmdConfigure").value="Report Type";
				document.all("cmdConfigure").disabled=false;
			}
		}
		function cmdRemove_onclick()	
		{
			if(document.all("optUser").checked == true)
			{
				var lstUser = document.all("lstUserId");			
				for(var i = lstUser.length-1; i >= 0 ;--i)
				{			
					if(lstUser[i].selected == true )
					{
						lstUser.remove(i);				
					}							
				}		
			}
			else if(document.all("optLocation").checked == true)
			{
				var lstlocation = document.all("lstLocation");			
				for(var i = lstlocation.length-1; i >= 0 ;--i)
				{			
					if(lstlocation[i].selected == true )
					{
						lstlocation.remove(i);				
					}							
				}		
			}
			else
			{
				var lstRole = document.all("lstRole");			
				for(var i = lstRole.length-1; i >= 0 ;--i)
				{			
					if(lstRole[i].selected == true )
					{
						lstRole.remove(i);				
					}							
				}	
			}
		}
		
		function cmdRemoveAlBranches_onclick()	
		{
			document.all("lstUserId").innerHTML="";
			document.all("lstLocation").innerHTML="";
			document.all("lstRole").innerHTML="";
			document.all("hdnLocationCSV").value="";
			document.all("hdnRoleCSV").value="";
			document.all("hdnUserIdCSV").value="";
		}
		function cmdAdd_onclick()
		{
			var txtLocationId ;
			txtLocationId = document.getElementById("txtLocationId");
			var lstUser = document.all("lstUserId");
			var lstRole = document.all("lstRole");
			var lstLocation = document.all("lstLocation");
			var newoption; 
			
			if(document.all("optUser").checked == true)
			{
				if (txtLocationId.value.length == 0)  
				{
					alert("Enter User Id.");
					return;
				}
				
				if(txtLocationId.value != "" )
				{
					var bBranchExists;
					for(var i = lstUser.length-1; i >= 0 ;--i)
					{
						if(lstUser[i].text == txtLocationId.value)
						{
							bBranchExists = true;						
						}				
					}
					if(!bBranchExists)
					{
						newoption = document.createElement("OPTION");			
						newoption.text = txtLocationId.value;			
						lstUser.add(newoption);		
					}
					else
					{
						alert("This user is already exist in list")
					}
				}
			}
			
			else if(document.all("optLocation").checked== true)
			{
				if (txtLocationId.value.length != 6)  
				{
					alert("Enter 6 digit Location Id.");
					return;
				}
				if(txtLocationId.value != "" )
				{
					var bBranchExists;
					for(var i = lstLocation.length-1; i >= 0 ;--i)
					{
						if(lstLocation[i].text == txtLocationId.value)
						{
							bBranchExists = true;						
						}				
					}
					if(!bBranchExists)
					{
						newoption = document.createElement("OPTION");			
						newoption.text = txtLocationId.value;			
						lstLocation.add(newoption);		
					}
					else
					{
						alert("This location is already exists in list")
					}
				}
			}
			else 
			{
				if (txtLocationId.value.length == 0)  
				{
					alert("Enter Role Id.");
					return;
				}
				if(txtLocationId.value != "" )
				{
					var bBranchExists;
					for(var i = lstRole.length-1; i >= 0 ;--i)
					{
						if(lstRole[i].text == txtLocationId.value)
						{
							bBranchExists = true;						
						}				
					}
					if(!bBranchExists)
					{
						newoption = document.createElement("OPTION");			
						newoption.text = txtLocationId.value;			
						lstRole.add(newoption);		
					}
					else
					{
						alert("This Role Id is already exists in list")
					}
				}
			}
		}
		function cmdAddInBulk_onclick()
		{
		
			var sBulkClients = document.all("txtCopy").value;
			if(sBulkClients.length == 0)
			{
				alert("No data found.");
				return;
			}
			var sBUlkBranchArray = sBulkClients.split("\n");
			var newoption;
			var sError = ""; 
			var sPresent;
			var sSpace;
			count=0;
			
			if(document.all("optUser").checked == true)
			{
				for(var i=0; i<sBUlkBranchArray.length; i++)
				{
					if(document.all("lstUserId").length<100)
					{
						if(count<100)
						{
							newoption = document.createElement("OPTION");
							newoption.text = sBUlkBranchArray[i].substring(0,8).trim();
							//alert(1);
							sPresent ="";
							sSpace="";
							for(var j=0; j<document.all("lstUserId").length; j++)
							{
								if(document.all("lstUserId")(j).text == sBUlkBranchArray[i].substring(0,8).trim())
								{
									sPresent = sBUlkBranchArray[i].substring(0,8);
								}
							}
							
							for(var j=1; j<9; j++)
							{
								if(sBUlkBranchArray[i].substring(0,j)== " ")
								{
									sSpace = "Y";
									sError = "Non numeric data excluded.";
								}
							}
							
							//if(isNaN(sBUlkBranchArray[i].substring(0,8)))
								if(sSpace == "")
								{
									if(sPresent == "")
									{
										document.all("lstUserId").add(newoption);
										count = count+1;
									}
								}	
							
						}
					}
				}
			}
			else if(document.all("optLocation").checked == true)
			{
				for(var i=0; i<sBUlkBranchArray.length; i++)
				{
					if(document.all("lstLocation").length<100)
					{
						if(count<100)
						{
							newoption = document.createElement("OPTION");
							newoption.text = sBUlkBranchArray[i].substring(0,6).trim();
							sPresent ="";
							sSpace="";
							for(var j=0; j<document.all("lstLocation").length; j++)
							{
								if(document.all("lstLocation")(j).text == sBUlkBranchArray[i].substring(0,6).trim())
								{
									sPresent = sBUlkBranchArray[i].substring(0,6).trim();
								}
							}
							
							for(var j=1; j<7; j++)
							{
								if(sBUlkBranchArray[i].substring(0,j)== " ")
								{
									sSpace = "Y";
									sError = "Non numeric data excluded.";
								}
							}
							
							//if(!isNaN(sBUlkBranchArray[i].substring(0,6)))
								if(sSpace == "")
								{
									if(sPresent == "")
									{
										document.all("lstLocation").add(newoption);
										count = count+1;
									}
								}	
							/*if(isNaN(sBUlkBranchArray[i].substring(0,6)))
							{
								sError = "Non numeric data excluded.";
							}*/
						}
					}
			}
			}
			else 
			{
				for(var i=0; i<sBUlkBranchArray.length; i++)
				{
					if(document.all("lstRole").length<100)
					{
						if(count<100)
						{
							newoption = document.createElement("OPTION");
							newoption.text = sBUlkBranchArray[i].trim();
							//alert(1);
							sPresent ="";
							sSpace="";
							for(var j=0; j<document.all("lstRole").length; j++)
							{
								if(document.all("lstRole")(j).text == sBUlkBranchArray[i].trim())
								{
									sPresent = sBUlkBranchArray[i].trim();
								}
							}
							
							for(var j=1; j<9; j++)
							{
								if(sBUlkBranchArray[i].substring(0,j)== " ")
								{
									sSpace = "Y";
									sError = "Non numeric data excluded.";
								}
							}
							
							if(!isNaN(sBUlkBranchArray[i]))
								if(sSpace == "")
								{
									if(sPresent == "")
									{
										document.all("lstRole").add(newoption);
										count = count+1;
									}
								}
						  }
					}
				}
			}
			
		
			if(sError != "")
			{
				alert(sError);
			}
			
	
			}
			
	function cmdView_onClick()
	{
		var sError = "";
		
		if((document.all("txtCreatedOnFrom").value !="dd/mm/yyyy") && (document.all("txtClosedOnTo").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtCreatedOnFrom").value,document.all("txtCreatedOnTo").value);
			if(!retValCompare)
			{
				sError = sError + "Created On From Date is greater than To Date.\n";
			}
		}
		
		if ((document.all("txtCreatedOnFrom").value =="dd/mm/yyyy") && (document.all("txtCreatedOnTo").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Created On Date range.\n";
		}
		if ((document.all("txtCreatedOnFrom").value !="dd/mm/yyyy") && (document.all("txtCreatedOnTo").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Created On Date range.\n";
		}
		
		if((document.all("txtClosedOnFrom").value !="dd/mm/yyyy") && (document.all("txtClosedOnTo").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtClosedOnFrom").value,document.all("txtClosedOnTo").value);
			if(!retValCompare)
			{
				sError = sError + "Closed On From Date is greater than To Date.\n";
			}
		}
		if ((document.all("txtClosedOnFrom").value =="dd/mm/yyyy") && (document.all("txtClosedOnTo").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Closed On Date range.\n";
		}
		if ((document.all("txtClosedOnFrom").value !="dd/mm/yyyy") && (document.all("txtClosedOnTo").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Closed On Date range.\n";
		}
		
		if(sError != "")
		{
			alert(sError);
			return false;
		}
			//Get_DP_Details();
			var ExpType="";
			ExpType=document.all("ExportType").value;
			var xml1="";
			
			var sCSVUserIds="";
			var sCSVLocations="";
			var sCSVRoles="";
			
			var dtCreatedOnFrom="";
			var dtCreatedOnTo="";
			var dtClosedOnFrom="";
			var dtClosedOnTo="";
			var sStatus="";
			var sNCFMCertified="";
			var sCDSLCertified="";
			document.all("hdnLocationCSV").value="";
			document.all("hdnRoleCSV").value="";
			document.all("hdnUserIdCSV").value="";
			
			
				if(document.getElementById("lstUserId").innerHTML != "")
				{
					for(var j=0; j<document.all("lstUserId").length; j++)
					{
						sCSVUserIds +=document.all("lstUserId")(j).text+",";
										
					}
					document.all("hdnUserIdCSV").value =sCSVUserIds;
				}
				else
				{
				sCSVUserIds="NULL";
				}
				if(document.getElementById("lstLocation").innerHTML != "")
				{
					for(var j=0; j<document.all("lstLocation").length; j++)
					{
						sCSVLocations +=document.all("lstLocation")(j).text+",";
										
					}
					document.all("hdnLocationCSV").value =sCSVLocations;
				}
				else
				{
					sCSVLocations="NULL";
				}
				if(document.getElementById("lstRole").innerHTML != "")
				{
					for(var j=0; j<document.all("lstRole").length; j++)
					{
						sCSVRoles +=document.all("lstRole")(j).text+",";
										
					}
					document.all("hdnRoleCSV").value =sCSVRoles;
				}
				else
				{
					sCSVRoles="NULL";
				}
			
			Display=document.all("DisplayType").value;
			
			sStatus=document.all("cmbStatus").value;
			if(sStatus == "ALL")
			{
				sStatus="NULL";
				StatusDesc="ALL";
			}
			
			
			if(document.all("txtCreatedOnFrom").value =="dd/mm/yyyy")
			{
				dtCreatedOnFrom="NULL";
				//InwardFDateDesc="ALL";
			}
			else
			{
				dtCreatedOnFrom=document.all("txtCreatedOnFrom").value;
				//InwardFDateDesc=document.all("txtInwardFromDate").value;
			}
			if(document.all("txtCreatedOnTo").value =="dd/mm/yyyy")
			{
				dtCreatedOnTo="NULL";
				//InwardTDateDesc="ALL";
			}
			else
			{
				dtCreatedOnTo=document.all("txtCreatedOnTo").value;
				//InwardTDateDesc =document.all("txtInwardToDate").value;
			}
			
			if(document.all("txtClosedOnFrom").value =="dd/mm/yyyy")
			{
				dtClosedOnFrom="NULL";
				//ScanningFDateDesc="ALL";
			}
			else
			{
				dtClosedOnFrom=document.all("txtClosedOnFrom").value;
				//ScanningFDateDesc=document.all("txtScanningFromDate").value;
			}
			if(document.all("txtClosedOnTo").value =="dd/mm/yyyy")
			{
				dtClosedOnTo="NULL";
				//ScanningTDateDesc="ALL";
			}
			else
			{
				dtClosedOnTo=document.all("txtClosedOnTo").value;
				//ScanningTDateDesc =document.all("txtScanningToDate").value;
			}
			
			if(document.all("chkNCFM").checked==true)
			{
				sNCFMCertified="Y";
			}
			else
			{
				sNCFMCertified="N";
			}
				
			if(document.all("chkCDSL").checked==true)
			{
				sCDSLCertified="Y";
			}
			else
			{
				sCDSLCertified="N";
			}	
		  
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_UserMasterDetails.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@USERIDCSV\" VALUE=\"" + sCSVUserIds + "\" TYPE=\"STRING\" SIZE=\"5000\" />";
			xml1 += "<PARAM NAME=\"@LOCATIONIDCSV\" VALUE=\"" + sCSVLocations + "\" TYPE=\"STRING\" SIZE=\"5000\" />";
			xml1 += "<PARAM NAME=\"@ROLEIDCSV\" VALUE=\"" + sCSVRoles + "\" TYPE=\"STRING\" SIZE=\"5000\" />";
			 xml1 += "<PARAM NAME=\"@FROMCREATIONDATE\" VALUE=\"" + dtCreatedOnFrom + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@TOCREATIONDATE\" VALUE=\"" + dtCreatedOnTo + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@FROMCLOSINGDATE\" VALUE=\"" + dtClosedOnFrom + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@TOCLOSINGDATE\" VALUE=\"" + dtClosedOnTo + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@STATUS\" VALUE=\"" + sStatus + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@NCFMCERTIFIED\" VALUE=\"" + sNCFMCertified + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@CDSLCERTIFIED\" VALUE=\"" + sCDSLCertified + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			
			xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("RptXml").value = escape(xml1);
			return true;
	}
	
			function submitMe()
			{
				var retVal = false;
				if(document.all("cmbReportType").value=="E")
				{
					if(document.all("txtPeriodFrom").value == "dd/mm/yyyy" && document.all("txtPeriodTo").value == "dd/mm/yyyy")
					{
						alert("Enter Date range.");
						return false;
					}
					if(document.all("txtPeriodFrom").value == "dd/mm/yyyy" && document.all("txtPeriodTo").value != "dd/mm/yyyy")
					{
						alert("Enter valid Date range.");
						return false;
					}
					if(document.all("txtPeriodFrom").value != "dd/mm/yyyy" && document.all("txtPeriodTo").value == "dd/mm/yyyy")
					{
						alert("Enter valid Date range.");
						return false;
					}
					if((document.all("txtPeriodFrom").value !="dd/mm/yyyy") && (document.all("txtPeriodTo").value !="dd/mm/yyyy"))
					{
						var retValCompare = compareDates(document.all("txtPeriodFrom").value,document.all("txtPeriodTo").value);
						if(!retValCompare)
						{
							alert("From Date is greater than Period To Date.");
							return false;
						}
					}
				}
				var sCSVList="";
				for(var j=0; j<document.all("lstBranch").length; j++)
				{
					sCSVList +=document.all("lstBranch")(j).text+",";
									
				}
				document.all("hdnCSVList").value =sCSVList;
				return true;
			}
		function EnableDisable()
		{
			/*if(document.all("optReport").checked)
			{
				document.all("cmdConfig").disabled =false;
			}
			else
			{
				document.all("cmdConfig").disabled=true;
			}*/
		}
		/*function configOnclick()
		{
			var oArg = new Object();		 				
							
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
												
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 2;
				oArg.leftMarginMax = 2;			
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
							  								
							  								
							  								
				var oRetValue = window.showModalDialog("../POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				if(oRetValue == null)
				{							
					return ;
				}
				else 
				{					
				 	document.all("hdnTopMargin").value = oRetValue.topMargin ;
					document.all("hdnLeftMargin").value = oRetValue.leftMargin;
					document.all("hdnCharsPerRow").value = oRetValue.colPerLine;
					document.all("hdnLinesPerPage").value = oRetValue.linesPerPage;
					document.all("hdnPrintedStny").value = oRetValue.printedStationary;
					return ;
				}
		}*/
		
		function cmdSearchLocations_onclick()
		{
			if(document.all("optUser").checked == true)
			{
				var sUserId;
				sUserId = document.all("hdnUserId").value;
				var retVal;
				retVal = window.showModalDialog("../frameUserList.htm"); 
				
				if(retVal == null)
					return;
			
				document.all("txtLocationId").value=retVal.UserId;
			}
			else if(document.all("optLocation").checked == true)
			{
				var sUserId;
				sUserId = document.all("hdnUserId").value;
				var retVal;
				retVal = window.showModalDialog("../frameLocationHelpList.htm"); 
				if(retVal == null)
					return;
				document.all("txtLocationId").value=retVal.LocationId;
			}
			else
			{
			var sUserId;
			sUserId = document.all("hdnUserId").value;
			var retVal;
			retVal = window.showModalDialog("../frameRoleList.htm"); 
			
			if(retVal == null)
				return;
			
			document.all("txtLocationId").value=retVal.RoleId;
			}
		}

		

		
		function body_onLoad()
		{ 
		document.all("cmdConfigure").value="Report Type";
		}

		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtClosedOnFrom" || e.name == "txtClosedOnTo" ||
				e.name == "txtCreatedOnFrom" || e.name == "txtCreatedOnTo" ) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				}
				else if (e.name == "txtLocationId" )
				{        
					e.onkeypress = new Function ("eventHandler('STRING')") ;
				}
			}
			return true;
			
		}
		
		</SCRIPT>
	</HEAD>
	<body onLoad="addhandlers(document.all);body_onLoad()">
		<form id="FRM_RPT_UserMaster" method="post" target="RptFrame" runat="server">
			<table id="tblMain" cellpadding="0" cellspacing="0">
				<tr>
					<td colSpan="2">
						<asp:label id="lblTitle" runat="server" Height="5px" CssClass="pagetitle" Width="168px" Font-Bold="True"
							Font-Size="X-Small">User Master Report</asp:label>
						<asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></td>
				</tr>
				<tr>
					<td>
						<table cellpadding="0" cellspacing="0" style="BORDER-RIGHT:#000 1px solid; BORDER-TOP:#000 1px solid; BORDER-LEFT:#000 1px solid; BORDER-BOTTOM:#000 1px solid">
							<tr>
								<td colspan="2" style="BORDER-RIGHT:#000 1px solid; BORDER-TOP:#000 1px solid; BORDER-LEFT:#000 1px solid; BORDER-BOTTOM:#000 1px solid"
									valign="top">
									<table cellpadding="0" cellspacing="0">
										<tr>
											<td valign="top">
												<table id="tblLeft" cellpadding="3" cellspacing="0">
													<tr>
														<td style="HEIGHT: 147px">Selected User Ids<br>
															<SELECT id="lstUserId" style="WIDTH: 112px; HEIGHT: 128px" multiple size="8" name="lstUserId"
																runat="server">
															</SELECT></td>
														<td style="HEIGHT: 147px">Selected Location Ids<br>
															&nbsp;<SELECT id="lstLocation" style="WIDTH: 112px; HEIGHT: 128px" multiple size="8" name="lstLocation"
																runat="server"></SELECT></td>
														<td style="HEIGHT: 147px">Selected Role Ids<br>
															<SELECT id="lstRole" style="WIDTH: 112px; HEIGHT: 128px" multiple size="8" name="lstRole"
																runat="server">
															</SELECT></td>
													</tr>
													<tr>
														<td colspan="3" align="right">
															<INPUT class="InputButton" id="Button2" style="WIDTH: 80px; HEIGHT: 20px" onClick="cmdRemove_onclick();"
																tabIndex="9" type="button" value="Remove" name="cmdRemove" runat="server"> <INPUT class="InputButton" id="Button3" style="WIDTH: 80px; HEIGHT: 20px" onClick="cmdRemoveAlBranches_onclick();"
																tabIndex="10" type="button" value="Remove All" name="cmdRemoveAll" runat="server">
														</td>
													</tr>
												</table>
												<!--end of tblLeft//-->
											</td>
											<td>
												<table id="tblRgt" cellpadding="3" cellspacing="0">
													<tr>
														<td>Select below option to add filter</td>
													</tr>
													<tr>
														<td>
															<INPUT id="optUser" type="radio" value="optUser" name="optSelect" runat="server" CHECKED
																tabIndex="1">User Id&nbsp;<INPUT id="optLocation" type="radio" value="optLocation" name="optSelect" runat="server"
																tabIndex="2">Location Id&nbsp;&nbsp;<INPUT id="optRole" type="radio" value="optRole" name="optSelect" runat="server" tabIndex="3">Role 
															Id
														</td>
													</tr>
													<tr>
														<td>Single Entry &nbsp; &nbsp; <INPUT class="InputText" id="txtLocationId" style="WIDTH: 90px; HEIGHT: 20px" maxLength="20"
																size="8" name="txtLocationId" runat="server" tabIndex="4">&nbsp; <BUTTON class="InputButton" id="cmdSearch" style="WIDTH: 20px; HEIGHT: 20px" onClick="cmdSearchLocations_onclick();"
																name="cmdSearch" type="button" runat="server" tabIndex="5">...</BUTTON> <INPUT class="InputButton" id="cmdAddLocation" style="WIDTH: 80px; HEIGHT: 20px" onClick="cmdAdd_onclick();"
																tabIndex="6" type="button" value="Add" name="cmdAddLocation" runat="server">
														</td>
													</tr>
													<tr>
														<td>
															<table cellpadding="0" cellspacing="0">
																<tr>
																	<td valign="top">Multi-line Entry
																	</td>
																	<td style="PADDING-LEFT:5px"><TEXTAREA id="txtCopy" style="OVERFLOW: auto; WIDTH: 112px; HEIGHT: 128px" tabIndex="7" name="txtCopy"
																			rows="8" cols="11"></TEXTAREA>
																	</td>
																	<td valign="bottom" style="PADDING-LEFT:5px; PADDING-BOTTOM:3px"><INPUT class="InputButton" id="cmdAddInBulk" style="WIDTH: 124px; HEIGHT: 20px" onClick="cmdAddInBulk_onclick();"
																			tabIndex="8" type="button" value="<< Add in Bulk" name="cmdAddInBulk" runat="server">
																	</td>
																</tr>
															</table>
														</td>
													</tr>
												</table>
												<!--end of tblRgt//-->
											</td>
										</tr>
									</table>
								</td>
							<tr>
								<td colspan="2">
									<table id="tblBtm" cellpadding="0" cellspacing="0">
										<tr>
											<td valign="top">
												<table id="tblBtmLft">
													<tr>
														<td valign="top">Created On <INPUT class="inputtext" id="txtCreatedOnFrom" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="11"
																type="text" maxLength="10" value="dd/mm/yyyy" name="txtCreatedOnFrom" runat="server">&nbsp;To
															<INPUT class="inputtext" id="txtCreatedOnTo" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="12"
																type="text" maxLength="10" value="dd/mm/yyyy" name="txtCreatedOnTo" runat="server">
														</td>
													</tr>
													<tr>
														<td>Status&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
															<SELECT id="cmbStatus" style="WIDTH: 92px" name="cmbStatus" runat="server" tabIndex="15">
																<OPTION value="A" selected>Active</OPTION>
																<OPTION value="S">Suspended</OPTION>
																<OPTION value="C">Closed</OPTION>
															</SELECT>
														</td>
													</tr>
												</table>
												<!--end of tnlBtmLft//-->
											</td>
											<td>
												<table id="tblBtmRgt" cellpadding="0" cellspacing="0">
													<tr>
														<td>
															&nbsp;&nbsp;Closed on <INPUT class="inputtext" id="txtClosedOnFrom" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="13"
																type="text" maxLength="10" value="dd/mm/yyyy" name="txtClosedOnFrom" runat="server">&nbsp;To
															<INPUT class="inputtext" id="txtClosedOnTo" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="14"
																type="text" maxLength="10" value="dd/mm/yyyy" name="txtClosedOnTo" runat="server">
														</td>
													</tr>
													<tr>
														<td>&nbsp;<INPUT id="chkNCFM" type="checkbox" name="chkNCFM" runat="server" tabIndex="15">NCFM&nbsp;Certified
															<INPUT id="chkCDSL" type="checkbox" name="chkCDSL" runat="server" tabIndex="16">CDSL&nbsp;Certified
														</td>
													</tr>
													<tr>
														<td style="HEIGHT: 13px">&nbsp;</td>
													</tr>
													<tr>
														<td >
															<INPUT id="hdnCSVList" style="WIDTH: 16px; HEIGHT: 22px" type="hidden" size="1" name="hdnCSVList"
																runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
																size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
																size="1" value="95" name="hdnCharsPerRow" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
																size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
																size="1" value="70" name="hdnLinesPerPage" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
																size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="hdnUserId" style="WIDTH: 16px; HEIGHT: 22px" type="hidden" size="1" name="hdnUserId"
																runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
																value="PDF" name="ExportType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
																runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
																value="VIEW" name="DisplayType" runat="server"><INPUT id="hdnUserIdCSV" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
																size="1" name="hdnUserIdCSV" runat="server"><INPUT id="hdnLocationCSV" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
																size="1" name="hdnLocationCSV" runat="server"><INPUT id="hdnRoleCSV" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
																name="hdnRoleCSV" runat="server"> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="chkCSV" type="checkbox" name="chkCSV" onclick="EnableCSVFile();" runat="server"
																tabIndex="18"> CSV&nbsp;File &nbsp;&nbsp;&nbsp;&nbsp;<INPUT class="inputButton" id="cmdViewReport" style="WIDTH: 80px; HEIGHT: 20px" onClick="return cmdView_onClick();"
																type="submit" value="View Report" name="cmdViewReport" runat="server" accessKey="C" tabIndex="19">
															<INPUT class="inputButton" id="cmdConfigure" style="WIDTH: 80px; HEIGHT: 20px" type="button"
																value="Configure" onclick="configOnclick();" name="cmdConfigure" accessKey="V" tabIndex="20">
															<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
																onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear" tabIndex="21">
														</td>
													</tr>
												</table>
												<!--end of tblBtmRgt//-->
											</td>
										</tr>
									</table>
									<!--end of tblBtm//-->
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</table>
		</form>
	</body>
</HTML>
