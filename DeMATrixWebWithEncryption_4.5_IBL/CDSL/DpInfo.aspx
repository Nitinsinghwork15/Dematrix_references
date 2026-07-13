<%@ Page language="c#" Codebehind="DPInfo.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.DPInfo1" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>DPInfo</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<script language="Javascript">
		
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
			document.all("txtAddress5").disabled = true;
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
		function pageOnload() {
		    f = document.all;
		    for (var i = 0; i < f.length; i++) {
		        var e = f[i];

		       if (e.name == "txtGSTINNo") {
		            e.onkeypress = new Function("eventHandler('GSTIN','')");
		            continue;
		        }

		    }
		    return true;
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
		<DIV style="Z-INDEX: 101; LEFT: 42px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 18px"><asp:label id="lblMessage" ForeColor="#C00000" runat="server" Width="563px" CssClass="clsMsg"
				EnableViewState="False"></asp:label>
			<TABLE width="80%" align="center">
				<TR>
					<td>
						<form id="DPInfo" method="post" runat="server">
							<TABLE cellSpacing="4" align="center" border="0">
								<TR>
									<TD>DP ID
									</TD>
									<TD>&nbsp;&nbsp;</TD>
									<TD style="COLOR: red"><INPUT class="inputText" id="txtDpId" style="WIDTH: 400px; HEIGHT: 20px" name="txtDpId"
											runat="server">&nbsp;*</TD>
								</TR>
								<TR>
									<TD>DP Name
									</TD>
									<TD>&nbsp;&nbsp;</TD>
									<TD><INPUT class="inputText" id="txtName" style="WIDTH: 400px; HEIGHT: 20px" maxLength="80"
											name="txtName" runat="server"></TD>
								</TR>
								<TR>
									<TD>Depository Name
									</TD>
									<TD>&nbsp;&nbsp;</TD>
									<TD><INPUT class="inputText" id="txtAddress1" style="WIDTH: 400px; HEIGHT: 20px" maxLength="80"
											name="txtAddress1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Short Name
									</TD>
									<TD>&nbsp;&nbsp;</TD>
									<TD><INPUT class="inputText" id="txtAddress2" style="WIDTH: 400px; HEIGHT: 20px" maxLength="80"
											name="txtAddress2" runat="server"></TD>
								</TR>
								<TR>
									<TD>Address
									</TD>
									<TD>&nbsp;&nbsp;</TD>
									<TD><INPUT class="inputText" id="txtAddress3" style="WIDTH: 400px; HEIGHT: 20px" maxLength="80"
											name="txtAddress3" runat="server"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD>&nbsp;&nbsp;</TD>
									<TD><INPUT class="inputText" id="txtAddress4" style="WIDTH: 400px; HEIGHT: 20px" maxLength="80"
											name="txtAddress4" runat="server"></TD>
								</TR>
								<TR>
									<TD>E -&nbsp;mail
									</TD>
									<TD>&nbsp;&nbsp;</TD>
									<TD><INPUT class="inputText" id="txtAddress5" style="WIDTH: 400px; HEIGHT: 20px" maxLength="80"
											name="txtAddress5" runat="server"></TD>
								</TR>
                                <TR>
									<TD>GSTIN No
									</TD>
									<TD>&nbsp;&nbsp;</TD>
									<TD><INPUT class="inputText" id="txtGSTINNo" style="WIDTH: 400px; HEIGHT: 20px" maxLength="80"
											name="txtGSTINNo" runat="server"></TD>
								</TR>
                           
								<TR>
									<TD vAlign="middle" align="right" colSpan="3"><INPUT id="hdnDisabledValue" type="hidden" value="true" runat="server"><INPUT class="inputButton" id="cmdChange" style="WIDTH: 90px; HEIGHT: 20px" accessKey="C"
											onclick="cmdChange_onclick();" type="button" value="Change" name="cmdChange" runat="server">
										<INPUT class="inputButton" id="cmdSave" style="WIDTH: 90px; HEIGHT: 20px" accessKey="S"
											type="button" value="Save" name="cmdSave" runat="server"> <INPUT class="inputButton" id="cmdCancel" style="WIDTH: 90px; HEIGHT: 20px" accessKey="X"
											onclick="cmdCancel_onClick();" type="button" value="Cancel" name="cmdCancel" runat="server">&nbsp;&nbsp;&nbsp;</TD>
								</TR>
								<tr>
									<td colspan="3"><br>
										<br>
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
									<TD colSpan="2">Valid Image&nbsp;Extensions: *.jpg, *.jpeg,&nbsp;*.png, *.tif, 
										*.tiff</TD>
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
		<DIV id="lblTitle" style="Z-INDEX: 102; LEFT: 41px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 0px"><B>DP 
				Information </B></FONT></DIV>
	</body>
</HTML>
