<%@ Page language="c#" Codebehind="DISImageUpload.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.DISImageUpload" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<meta name="GENERATOR" content="Microsoft Visual Studio .NET 7.1">
	<meta name="CODE_LANGUAGE" content="C#">
	<meta name="vs_defaultClientScript" content="JavaScript">
	<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
	<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
	<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
	<LINK rel="stylesheet" type="text/css" href="css/menu.css">
	<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
	<LINK rel="stylesheet" type="text/css" href="css/menu.css">
	<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
	<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
	<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
	<script language="javascript">
	var bServerError=false;					
		function body_onload()
		{		
			
			InitializeMenuArea();
			ddlSlipType_Changed();	
			ddlImgType_Changed();
			if(bServerError)
			{		
				var errDlg = document.getElementById('errorDialog');
				errDlg.style.visibility = "visible";
				cmd_DisplayErrDialog_onclick();
			}
		
			if(document.getElementById("hdnPngPath").value != "")
			{
				var frame = document.getElementById("iImage");
				var SlipNo = document.getElementById("txtSlipNo").value;
				var SlipSeries = document.getElementById("txtSlipSeries").value;
				var InstCode = document.getElementById("ddlInstructionType").value;
				var FileName = document.getElementById("hdnPngPath").value;
				if(document.getElementById("hdnMode").value!="Save")
				document.getElementById("btnSave").disabled=false;
				frame.src='../nsdl/ViewDISImage.aspx?SlipNo='+SlipNo+'&SlipSeries='+SlipSeries+'&InstCode='+InstCode+'&Mode=UPLOAD&FileName='+FileName;
			}
		}
		function eventHandler(type, maskChars)
		{
			ErrorHandlerPageName = "CDSL/Scripts/CLI_SimpleAcct.js";
			ErrorHandlerFunctionName = "eventHandler";

			if(maskChars == "undefined")
					maskChars = "";
			

			switch(type)     
			{  
				case "DATE": 
					if ((event.keyCode >= 48 &&  event.keyCode <= 57)
						|| event.keyCode==47 || event.keyCode == 45)	
					{
						
					}
					else
					{		
						event.keyCode = 0;  			
					}
				break;
				case "EMAIL":
					// to upper 
					//alert("["+event.srcElement.id+"]");					
					if (maskChars.length > 0) 
					mask(maskChars)	;
				break;			
				case "NUMBER":
					if ((event.keyCode >= 48 && event.keyCode <= 57))
					{
						// valid input char						
					} 
					else
					{
						event.keyCode = 0; 
					}	
					if(maskChars != null)
					{
						if (maskChars.length > 0) 
							mask(maskChars)	;
					}
				break;
				case "SLIP" :
						if ((event.keyCode >= 48 && event.keyCode <= 57)
							||(event.keyCode >= 97 && event.keyCode <= 123)
							||(event.keyCode >= 65 && event.keyCode <= 122)
							)
						{
							if (event.keyCode >= 97 && event.keyCode <= 123)
							{
								event.keyCode = event.keyCode - 97  + 65;
							}	
						}
						else
						{
							event.keyCode = 0;  //Invalid Character.
						}
				break;		
				case "STRING":			
					if(event.keyCode >= 97 && event.keyCode <= 123)
					{	
						event.keyCode = event.keyCode - 97  + 65;
					}
					if(maskChars != null)
					{
					if (maskChars.length > 0) 
					mask(maskChars)	;
					}
				break;			
				case "PHONE":		
					if(event.keyCode >= 97 && event.keyCode <= 123)
					{	
						event.keyCode = event.keyCode - 97  + 65;
					}
					if (maskChars.length > 0) 
					mask(maskChars)	;			
				break;			
				case "PAN":
					var ele = event.srcElement;
					if (event.keyCode >= 97 && event.keyCode <= 123)
					{
						event.keyCode = event.keyCode - 97  + 65;				
					}	
					
					if(event.keyCode < 48 || event.keyCode > 57)	
					{
						if(event.keyCode < 65 || event.keyCode >90)	
						{
							event.keyCode = 0;
						}
					}
					
					if ((event.keyCode >= 48 && event.keyCode <= 57 && ele.value.length > 4 && ele.value.length <= 8)
						||(event.keyCode >= 65 && event.keyCode <= 92 && ele.value.length ==9 )
						||(event.keyCode >= 65 && event.keyCode <= 92 && ele.value.length >= 0 && ele.value.length <= 4)
						)
					{
						if (event.keyCode >= 97 && event.keyCode <= 123)
						{
							event.keyCode = event.keyCode - 97  + 65;				
						}	
					}
					else
					{
						event.keyCode = 0;  //Invalid Character.
					}
					if (maskChars.length > 0) 
					mask(maskChars)	;
				break;
			}
			
			return;
		}
		function SessionExpire()
		{		
			ErrorHandlerPageName = "Core/Scripts/util.js";
			ErrorHandlerFunctionName = "SessionExpire";

			alert('Session is expired. Please login again. ');	
			window.onerror = function HandleJSErrorOnSessionExpire() {return true;}
			
			if(window.parent.parent.name!= "")
			return;
			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
			var szURL = "Login.aspx?ERR=SESSION TIMEOUT";
			var szHttpMethod = "POST";
			var szRequest = "";
			objHTTP.Open(szHttpMethod, szURL, false);
			objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
			objHTTP.Send(szRequest);
			
			var SSOUserId = parent.window.document.all("hdnSSOUserId").value;
			var SSOURL    = parent.window.document.all("hdnSSOUrl").value;	
			
			if(SSOUserId != "" && SSOUserId != "-1")
			{
				window.parent.location  = SSOURL;
			}
			else
			{
				window.parent.parent.location.reload();
			}
		}
		function btnReset_click()
		{
			document.getElementById("DISSignatureUpload").reset();
			var frame = document.getElementById("iImage");
			frame.src='';
			document.getElementById("txtSlipNo").value='';
			document.getElementById("txtSlipSeries").value='';
			document.getElementById("ddlInstructionType").value='';
			document.getElementById("hdnPngPath").value='';
			document.getElementById("ddlSlipType").value='';
			document.getElementById("ddlImgType").value='';
			document.getElementById("ddlReason").value=0;
			document.getElementById("hdnRevisionReason").value=0;
			document.getElementById("imgFile").value='';
			document.getElementById("txtAnnxNo").value='';
			
			document.getElementById("ddlReason").disabled=true;
			document.getElementById("txtAnnxNo").readOnly=true;
			document.getElementById("btnSave").disabled=true;
			document.getElementById("Upload").disabled=false;
			document.getElementById("errorDialog").style.display = "none";
			bServerError = false;
			document.getElementById("hdnMode").value='';
			document.getElementById("hdnFileName").value='';
			document.getElementById("hdnPngPath").value ='';
			document.getElementById("divError").innerHTML='';
			return false;
		}
		function validateFileExtension(component)
		{
			var flag=0;
			with(component)
			{
				var ext=value.substring(value.lastIndexOf('.')+1);
				if(ext.toLowerCase()=='tif' || ext.toLowerCase()=='tiff' )
				{
					return true;
				}
				else
				{
					return false;
				}
			}
		}
		
		function ddlSlipType_Changed()
		{
			var SelectedVal = document.getElementById("ddlSlipType").value;
			var AnnxNo = document.getElementById("ddlReason");
			if (SelectedVal == "R")
			{
				AnnxNo.disabled = false;
			}
			else
			{
				AnnxNo.value = 0;
				document.getElementById("hdnRevisionReason").value=0;
				AnnxNo.disabled = true;
			}
		}
		function ddlImgType_Changed()
		{
		
			var SelectedVal = document.getElementById("ddlImgType").value;
			var AnnxNo = document.getElementById("txtAnnxNo");
			if (SelectedVal == "A")
			{
				AnnxNo.readOnly = false;
			}
			else
			{
				AnnxNo.value="";
				AnnxNo.readOnly = true;
			}
		}
		function  Upload_Click(type)
		{
		
			var Errors = "";
			/*if (document.getElementById("txtSlipSeries").value=="")
			{
				Errors += "<li>Enter Slip Series.</li>";
			}*/
			if (type=='Save')
			{	
				if (document.getElementById("ddlInstructionType").value=="")
				{
					Errors += "<li>Select Proper Instruction Type.</li>";
				}
				
				
				if (document.getElementById("txtSlipNo").value=="")
				{
					Errors += "<li>Enter Slip No.</li>";
				}
				
				if(document.getElementById("ddlImgType").value=="")
				{
					Errors += "<li>Select Proper Image Type.</li>";
				}
				/*if (document.getElementById("hdnFileName").value=="")
				{
					Errors += "<li>Please Upload Image to Server First.</li>";
				}*/
				else if (document.getElementById("ddlImgType").value =="A" && document.getElementById("txtAnnxNo").value=="")
				{
					Errors += "<li>Enter Annexure No.</li>";
				}
				if(document.getElementById("ddlSlipType").value=="")
				{
					Errors += "<li>Select Proper Slip Type.</li>";
				}
				else if(document.getElementById("ddlSlipType").value=="R" && document.getElementById("hdnRevisionReason").value=="0")
				{
					Errors += "<li>Select Revision Reason.</li>";
				}
			}
			if(type=="Upload")
			{
				var FileSelector = document.getElementById("imgFile")
				if(FileSelector.value=="")
				{
					Errors += "<li>Select File to Upload.</li>";	
				}
				else if (!validateFileExtension(FileSelector))
				{
					Errors += "<li>Select Proper file to upload. Allowed files are tif or tiff.</li>";
				}
			}			
			if (Errors!="")
			{
				document.getElementById("divError").innerHTML=Errors;
				return false;
			}	
			return true;
		}
		function ddlReason_Changed(val)
		{
			document.getElementById("hdnRevisionReason").value=val;
		}
		function cmd_DisplayErrDialog_onclick()
		{	
			var errDlg = parent.frames("main").Tblerror ;	
			if (errDlg.style.display == "none")
				errDlg.style.display = "inline";
			else		
				errDlg.style.display = "none";
		}
	</script>
	<body onload="body_onload();">
		<DIV style="Z-INDEX: 102; BORDER-BOTTOM: #ffffcc 1px solid; POSITION: absolute; FILTER: CheckerBoard; BORDER-LEFT: #ffffcc 1px solid; BACKGROUND-COLOR: #ffffcc; VISIBILITY: hidden; BORDER-TOP: #ffffcc 1px solid; TOP: 5px; BORDER-RIGHT: #ffffcc 1px solid; LEFT: 50px"
			id="errorDialog" runat="server">
			<TABLE id="TblerrorHeader">
				<TR>
					<TH>
						<FONT color="#0000f">Validation summary </FONT>
					</TH>
					<TH>
						<A id="DisplayErrDialog" onclick="return cmd_DisplayErrDialog_onclick()" name="DisplayErrDialog">
							<span style="CURSOR: hand"><U>V</U></span> </A>
					</TH>
				</TR>
				<TR>
					<TH>
						<TABLE style="DISPLAY: none" id="Tblerror" runat="server">
						</TABLE>
					</TH>
				</TR>
			</TABLE>
		</DIV>
		<form id="DISSignatureUpload" encType="multipart/form-data" method="post" action=""
			runat="server">
			<div style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; HEIGHT: 408px; VISIBILITY: visible; TOP: 10px; LEFT: 50px">
				<div style="WIDTH:100%">
					<div style="WIDTH:29%;FLOAT:left">
						<asp:label id="lblTitle" runat="server" CssClass="PageTitle" Font-Size="Small" Font-Bold="True">DIS Slip Image upload</asp:label>
					</div>
					<div style="WIDTH:67%;FLOAT:right;FONT-SIZE:0.9em">
						<span>NOTE: Please ensure that Slip is complete in all respects, such as stamps, 
							striking off of unwanted fileds etc. 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Image should be in 
							tiff format, black &amp; white, with 100 DPI resoltion size must be less than 
							50 KB.</span>
					</div>
				</div>
				<div style="COLOR: red" id="divError" runat="server"></div>
				<span id="lblMessage" runat="server"></span><input id="hdnUserId" type="hidden" runat="server">
				<input id="hdnFileName" type="hidden" runat="server"> <input id="hdnPngPath" type="hidden" runat="server">
				<input id="hdnMode" type="hidden" runat="server">
				<table>
					<tr>
						<td>Slip Number
						</td>
						<td><input style="WIDTH: 48px; HEIGHT: 19px" id="txtSlipSeries" maxLength="2" size="2" name="txtSlipSeries"
								onkeypress="return eventHandler('STRING')" runat="server" tabIndex="1"> <input id="txtSlipNo" maxLength="10" name="txtSlipNo" runat="server" tabIndex="2" onkeypress="return eventHandler('NUMBER')">
						</td>
						<td>Instruction Code
						</td>
						<td><select id="ddlInstructionType" runat="server" tabIndex="3"></select>
						</td>
						<td> Image&nbsp;Type
						</td>
						<td><select id="ddlSlipType" onchange="ddlSlipType_Changed();" name="ddlSlipType" runat="server"
								tabIndex="4">
								<option selected value="">Select</option>
								<option value="O">Original</option>
								<option value="R">Revision</option>
							</select>
						</td>
					</tr>
					<tr>
						<td> Doc&nbsp;Type
						</td>
						<td><select id="ddlImgType" onchange="ddlImgType_Changed();" runat="server" tabIndex="5">
								<option selected value="">Select</option>
								<option value="S">Slip</option>
								<option value="A">Annexure</option>
							</select>
						</td>
						<td>Revision Reason
						</td>
						<td>
							<select id="ddlReason" disabled runat="server" tabIndex="6" onchange="ddlReason_Changed(this.value)">
							</select>
							<input type="hidden" id="hdnRevisionReason" runat="server" name="hdnRevisionReason">
						</td>
						<td>Annexure No
						</td>
						<td><input style="WIDTH: 38px; HEIGHT: 20px" id="txtAnnxNo" readonly maxLength="3" size="1"
								name="txtAnnxNo" runat="server" tabIndex="7" onkeypress="return eventHandler('NUMBER')">
						</td>
					</tr>
					<tr>
						<td>Select File
						</td>
						<td colSpan="2"><input id="imgFile" size="35" type="file" runat="server" accesskey="B" tabIndex="8">
						</td>
						<td><input style="MARGIN-LEFT: 2px" id="Upload" onclick="return Upload_Click('Upload');" value="Upload"
								type="submit" name="Upload" runat="server" accessKey="U" tabIndex="9"> <input style="MARGIN-LEFT: 2px" id="btnSave" disabled value="Save" type="submit" name="btnSave"
								runat="server" onclick="return Upload_Click('Save');" accessKey="S" tabIndex="10">
							<input style="MARGIN-LEFT: 2px" id="btnReset" onclick="return btnReset_click()" value="Clear"
								type="submit" accessKey="C" tabIndex="11">
						</td>
					</tr>
				</table>
				<iframe id="iImage" runat="server" width="100%" height="375"></iframe>
			</div>
		</form>
	</body>
</HTML>
