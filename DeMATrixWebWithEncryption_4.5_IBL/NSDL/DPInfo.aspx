<%@ Page language="c#" Codebehind="DPInfo.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.DPInfo1" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>DPInfo</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<script>
		
		var tempName = "";
		var tempAddress1 = "";
		var tempAddress2 = "";
		var tempAddress3 = "";
		var tempAddress4 = "";
		var tempAddress5 = "";
		var tempGSTINNo = "";
		
	function cmdCancel_onClick()
	{
		 document.all("txtName").value = tempName;
		 document.all("txtAddress1").value = tempAddress1;
		 document.all("txtAddress2").value = tempAddress2;
		 document.all("txtAddress3").value = tempAddress3;
		 document.all("txtAddress4").value = tempAddress4;
		 document.all("txtAddress5").value = tempAddress5;
		 document.all("txtGSTINNo").value = tempGSTINNo;

		 document.all("cmdChange").disabled = false ;	
		document.all("cmdSave").disabled = true ;	
		document.all("cmdCancel").disabled = true ;			
		 
	document.all("txtName").disabled = true ;
	document.all("txtAddress1").disabled = true ;
	document.all("txtAddress2").disabled = true ;
	document.all("txtAddress3").disabled = true ;
	document.all("txtAddress4").disabled = true ;
	document.all("txtAddress5").disabled = true ;	
	document.all("txtGSTINNo").disabled = true;
	
	
	}
		
	function cmdChange_onclick()
	{	
	document.all("txtName").disabled = false ;
	document.all("txtAddress1").disabled = false ;
	document.all("txtAddress2").disabled = false ;
	document.all("txtAddress3").disabled = false ;
	document.all("txtAddress4").disabled = false ;
	document.all("txtAddress5").disabled = false ;	
	document.all("txtGSTINNo").disabled = false;

	document.all("cmdChange").disabled = true ;	
	document.all("cmdSave").disabled = false ;	
	document.all("cmdCancel").disabled = false ;			
		
	tempName	 = document.all("txtName").value ;
	tempAddress1 = document.all("txtAddress1").value ;
	tempAddress2 = document.all("txtAddress2").value ;
	tempAddress3 = document.all("txtAddress3").value ;
	tempAddress4 = document.all("txtAddress4").value ;
	tempAddress5 = document.all("txtAddress5").value;
	tempGSTINNo = document.all("txtGSTINNo").value;
	}	
	function pageOnload()
	{	
		f = document.all;		
		for(var i = 0; i < f.length; i++)
			{
				var e = f[i];    				 
					    						
					if (e.name == "txtAddress5" )
					 {				
    					var genericMask  = "!#$%^&*_\\'{}<>[]-?+=|/\"";            
						e.onkeypress = new Function ("eventHandler('"+genericMask +"');") ;									 												
					}				
					else if (e.name == "txtAddress1" ||	e.name == "txtAddress2" ||	e.name == "txtAddress3" || e.name == "txtAddress4" )
					{		
    					var genericMask  = "!@#$%^&*_\\'{}<>[]-?+=|/\"";            
						e.onkeypress = new Function ("eventHandler('"+genericMask +"');") ;						
					}
					else if (e.name == "txtGSTINNo") {
					    e.onkeypress = new Function("eventHandler('GSTIN','')");
					    continue;
					}
				 
			}
		 return true ;   
	}
	function eventHandler(type, maskChars) {
	 
	    ErrorHandlerFunctionName = "eventHandler";

	    if (maskChars == "undefined")
	        maskChars = "";

	    switch (type) {
	        case "GSTIN":
	            var ele = event.srcElement;
	            if (event.keyCode >= 97 && event.keyCode <= 123) {
	                event.keyCode = event.keyCode - 97 + 65;
	            }

	            if (event.keyCode < 48 || event.keyCode > 57) {
	                if (event.keyCode < 65 || event.keyCode > 90) {
	                    event.keyCode = 0;
	                }
	            }

	            if ((event.keyCode >= 48 && event.keyCode <= 57 && ele.value.length >= 0 && ele.value.length <= 1)
                     || (event.keyCode >= 65 && event.keyCode <= 92 && ele.value.length >= 2 && ele.value.length <= 6)
                    || (event.keyCode >= 48 && event.keyCode <= 57 && ele.value.length >= 7 && ele.value.length <= 10)
                    || (event.keyCode >= 65 && event.keyCode <= 92 && ele.value.length == 11)
                    || (event.keyCode >= 48 && event.keyCode <= 92 && ele.value.length == 12)
                     || (event.keyCode >= 48 && event.keyCode <= 92 && ele.value.length == 13)
                    || (event.keyCode >= 48 && event.keyCode <= 92 && ele.value.length == 14)
               ) {
	                if (event.keyCode >= 97 && event.keyCode <= 123) {
	                    event.keyCode = event.keyCode - 97 + 65;
	                }
	            }

	            else {
	                event.keyCode = 0;  //Invalid Character.
	            }
	            if (maskChars.length > 0)
	                mask(maskChars);
	            break;

	    }
	    return;
	}
	function checkFileExtension()
	{
		var filePath = document.all('fileLogo').value;
		if(filePath.indexOf('.') == -1) return false;
		var validExtensions = new Array();
		validExtensions[0] = 'jpg';
		validExtensions[1] = 'jpeg';
		validExtensions[2] = 'png';
		validExtensions[3] = 'tif';
		validExtensions[4] = 'tiff';  

		var ext = filePath.substring(filePath.lastIndexOf('.') + 1).toLowerCase();
		for(var i = 0; i < validExtensions.length; i++)
			if(ext == validExtensions[i])
			{
				document.all('imgLogo').src = filePath;
				document.all("hdnDisabledValue").value = document.all("cmdSave").disabled;
				return true;
			}
		document.all('imgLogo').src = "";
		alert('The file extension ' + ext.toUpperCase() + ' is not allowed!');
		return false;
	}	
	function body_onload()
	{
		var genericMask  = ",[];!@#$%^&*_\\'-`~{}<>?+=|-/\"";            
			document.getElementById("txtDpId").onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');");
			document.getElementById("txtName").onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');");
			
			document.getElementById("txtAddress1").onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');");
			document.getElementById("txtAddress2").onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');");
			document.getElementById("txtAddress3").onkeypress = new Function ("eventHandler('ADDRESS','"+genericMask +"');");
			document.getElementById("txtAddress4").onkeypress = new Function ("eventHandler('ADDRESS','"+genericMask +"');");
			document.getElementById("txtGSTINNo").onkeypress = new Function("eventHandler('GSTIN','')");
				
				var genericMask  = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";            
				document.getElementById("txtAddress5").onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
				document.getElementById("txtAddress5").onblur = new Function ("ValidateEmailId(document.getElementById('txtAddress5'),document.getElementById('txtAddress5').value)");

		if(document.all("hdnDisabledValue").value == "false")
		{
			document.all("txtName").disabled = false ;
			document.all("txtAddress1").disabled = false ;
			document.all("txtAddress2").disabled = false ;
			document.all("txtAddress3").disabled = false ;
			document.all("txtAddress4").disabled = false ;
			document.all("txtAddress5").disabled = false;
			document.all("txtGSTINNo").disabled = false;

			document.all("cmdChange").disabled = true ;	
			document.all("cmdSave").disabled = false ;	
			document.all("cmdCancel").disabled = false ;
		}
	}
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();pageOnload();body_onload();" MS_POSITIONING="GridLayout">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px"
			id="lblTitle" class="pageTitle"><font color="blue" size="2"><b>DP Information </b></font>
		</DIV>
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 28px; HEIGHT: 242px"><asp:label id="lblMessage" CssClass="clsMsg" Width="563px" runat="server" ForeColor="#C00000"></asp:label>
			<TABLE width="80%" align="center">
				<TR>
					<td>
						<form id="DPInfo" method="post" runat="server">
							<TABLE border="0" cellSpacing="2" align="center">
								<TR>
									<TD>DP ID
									</TD>
									<TD style="COLOR: red" colSpan="2"><INPUT style="WIDTH: 400px; HEIGHT: 20px" id="txtDpId" class="inputText" name="txtDpId"
											runat="server">&nbsp;*</TD>
								</TR>
								<TR>
									<TD>DP Name
									</TD>
									<TD colSpan="2"><INPUT style="WIDTH: 400px; HEIGHT: 20px" id="txtName" class="inputText" maxLength="80"
											name="txtName" runat="server"></TD>
								</TR>
								<TR>
									<TD>Depository Name
									</TD>
									<TD colSpan="2"><INPUT style="WIDTH: 400px; HEIGHT: 20px" id="txtAddress1" class="inputText" maxLength="80"
											name="txtAddress1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Short Name</TD>
									<TD colSpan="2"><INPUT style="WIDTH: 400px; HEIGHT: 20px" id="txtAddress2" class="inputText" maxLength="80"
											name="txtAddress2" runat="server"></TD>
								</TR>
								<TR>
									<TD>Address</TD>
									<TD colSpan="2"><INPUT style="WIDTH: 400px; HEIGHT: 20px" id="txtAddress3" class="inputText" maxLength="80"
											name="txtAddress3" runat="server"></TD>
								</TR>
								<TR>
									<TD>&nbsp;</TD>
									<TD colSpan="2"><INPUT style="WIDTH: 400px; HEIGHT: 20px" id="txtAddress4" class="inputText" maxLength="80"
											name="txtAddress4" runat="server"></TD>
								</TR>
								<TR>
									<TD>Email</TD>
									<TD colSpan="2"><INPUT style="WIDTH: 400px; HEIGHT: 20px" id="txtAddress5" class="inputText" maxLength="80"
											name="txtAddress5" runat="server"></TD>
								</TR>
                                <tr>
                                    <td>GSTIN No</td>
                                    <td colspan ="2"><INPUT style="WIDTH: 400px; HEIGHT: 20px" id="txtGSTINNo" class="inputText" maxLength="80"
											name="txtGSTINNo" runat="server"></td>
                                </tr>
								<TR>
									<TD></TD>
									<TD colSpan="2" align="right"><INPUT id="hdnDisabledValue" type="hidden" value="true" name="hdnDisabledValue" runat="server"><INPUT accessKey="C" style="WIDTH: 90px; HEIGHT: 20px" id="cmdChange" class="inputButton"
											onclick="cmdChange_onclick();" value="Change" type="button" name="cmdChange" runat="server">&nbsp;<INPUT accessKey="S" style="WIDTH: 90px; HEIGHT: 20px" id="cmdSave" class="inputButton"
											value="Save" type="button" name="cmdSave" runat="server"> <INPUT accessKey="X" style="WIDTH: 90px; HEIGHT: 20px" id="cmdCancel" class="inputButton"
											onclick="cmdCancel_onClick();" value="Cancel" type="button" name="cmdCancel" runat="server">&nbsp;&nbsp;&nbsp;</TD>
								</TR>
								<tr>
									<td colspan="3"><br>
										<br>
										&nbsp;
										<br>
									</td>
								</tr>
								<TR>
									<TD>Company Logo</TD>
									<TD colSpan="2"><INPUT id="fileLogo" style="WIDTH: 400px; HEIGHT: 19px" type="file" size="47" runat="server"
											onchange="return checkFileExtension()" NAME="fileLogo"></TD>
								</TR>
								<TR>
									<td></td>
									<TD colSpan="2">
										Valid Image&nbsp;Extensions: *.jpg, *.jpeg,&nbsp;*.png, *.tif, *.tiff</TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 35px"></TD>
									<TD colSpan="2" style="HEIGHT: 35px"><IMG id="imgLogo" alt="" src="" height="100" runat="server">&nbsp;
										<INPUT id="cmdUpload" class="inputButton" onclick="return checkFileExtension()" value="Upload Logo"
											type="submit" name="cmdUpload" runat="server"></TD>
								</TR>
							</TABLE>
						</form>
					</td>
				</TR>
			</TABLE>
		</DIV>
	</body>
</HTML>
