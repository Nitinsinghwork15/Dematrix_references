<%@ Page language="c#" Codebehind="ViewDISImage.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.ViewDISImage" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>View DIS Image</title>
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
		<style> #container {width:900px;height:400px;overflow:auto;}
	/*#SlipImg.rotate90,#SlipImg.rotate270 {width:400px;height:800px}
	*/ #SlipImg { transform-origin: top left; /* IE 10+, Firefox, etc. */ -webkit-transform-origin: top left; /* Chrome */ -ms-transform-origin: top left; /* IE 9 */ }
	#SlipImg.rotate90 { transform: rotate(90deg) translateY(-100%); -webkit-transform: rotate(90deg) translateY(-100%); -ms-transform: rotate(90deg) translateY(-100%); filter: progid:DXImageTransform.Microsoft.BasicImage(rotation=1); }
	#SlipImg.rotate180{ transform: rotate(180deg) translate(-100%,-100%); -webkit-transform: rotate(180deg) translate(-100%,-100%); -ms-transform: rotate(180deg) translateX(-100%,-100%); filter: progid:DXImageTransform.Microsoft.BasicImage(rotation=2); }
	#SlipImg.rotate270 { transform: rotate(270deg) translateX(-100%); -webkit-transform: rotate(270deg) translateX(-100%); -ms-transform: rotate(270deg) translateX(-100%); filter: progid:DXImageTransform.Microsoft.BasicImage(rotation=3); }
	#colCurrent,#divVersionNo span{ text-align: center; cursor:pointer; }
	.version { color: #424242; background-color: #D8D8D8; border: 1px outset #b37d00 ; border-radius:9px; text-decoration: none ; padding : 1px 3px; margin : 2px; }
		</style>
		<script>
			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			window.onload=function(){
				if (ImageXml)
				{
					if (!objXmlDom.loadXML(ImageXml.xml))
					{
						var sErr = "Response XML String is messed up or Records not available." ;
						alert(sErr);
						return;
					}
					var preAnnexNo = document.getElementById("hdnAnnxNo").value
					var ddlImage = document.getElementById("ddlImgType");
					if (document.getElementById("hdnAnnxNo").value=='' || document.getElementById("hdnAnnxNo").value==1)
						ddlImage.value="S";
					else
						ddlImage.value="A";
						
					ddlImgType_Changed(ddlImage.value);
					var AnnxNo = document.getElementById("ddlAnnxNo");
					if (preAnnexNo !='' && preAnnexNo != 1)
					{
						AnnxNo.value=preAnnexNo;
						FillRevisionNo(AnnxNo.value);
						var searchText = document.getElementById("hdnVersionNo").value;
						var dVersion = document.getElementById("divVersionNo");
						var aTags =dVersion.getElementsByTagName("a");
						for (var i = 0; i < aTags.length; i++) {
							if (aTags[i].innerText == searchText) {
								ChangeImageSource(aTags[i]);
								break;
							}
						}
					}
					
					/*var AnnxValues =	objXmlDom.getElementsByTagName("ANNX_PAGE_NO")
					var AnnxNo = document.getElementById("ddlAnnxNo");
					
					var AnnxNoOptions = new Array();
					for(var i=0;i<AnnxValues.length;i++)
					{
						for(var j=0;j<AnnxValues[i].childNodes.length;j++)
						{
							AnnxNoOptions.push(AnnxValues[0].childNodes[j].nodeValue);
						}				
					}
					AnnxNoOptions=removeDuplicates(AnnxNoOptions);
					for(var val in AnnxNoOptions)
					{
						var options = document.createElement("option");
						options.text = AnnxNoOptions[val];
						options.value = AnnxNoOptions[val];
						AnnxNo.add(options);
					}*/
				}
			}		
			function ValidateVersionAuth()
			{
				if (document.getElementById("hdnVersionNo").value=='')
				{
					alert("Please Select Version to Reject or Release.");
					return false;
				}
				return true;
			}
			function ChangeImageSource(Caller)
			{
				document.getElementById("SlipImg").src=Caller.getAttribute("data-Image");
				document.getElementById("ddlReason").value=Caller.getAttribute("data-Reason");
							
				document.getElementById("Status").innerHTML =Caller.getAttribute("data-Status");
				document.getElementById("ExportedBy").innerHTML = Caller.getAttribute("data-ExportBy");
				document.getElementById("ExportedOn").innerHTML = Caller.getAttribute("data-ExportOn");
				document.getElementById("ddlSlipType").value = Caller.getAttribute("data-AnnxType");
				document.getElementById("hdnVersionNo").value = Caller.getAttribute("data-VersionNo");
				document.getElementById("hdnAnnxType").value = Caller.getAttribute("data-AnnxType");
				
				if (document.getElementById("hdnUser").value.toUpperCase()==Caller.getAttribute("data-ExportBy").toUpperCase() || Caller.getAttribute("data-BoStatus") ==0 || Caller.getAttribute("data-BoStatus") > 1001 )
				{
					document.getElementById("btnRelease").disabled = true;
					document.getElementById("btnReject").disabled = true;
				}
				else
				{
					document.getElementById("btnRelease").disabled = false;
					document.getElementById("btnReject").disabled = false;
				}
			}
			function ddlAnnxNo_Change(value)
			{
				FillRevisionNo(value);
			}
			function ddlImgType_Changed(value)
			{
				var AnnxNo = document.getElementById("ddlAnnxNo");
				ClearSelectOptions(AnnxNo);
				if (value == "S")
				{
					var options = document.createElement("option");
						options.text = 1;
						options.value = 1;
						AnnxNo.add(options);
						FillRevisionNo(1);
				}
				else
				{
					FillddlAnnxNo();
					FillRevisionNo(AnnxNo.value);
				}
			}
			function FillddlAnnxNo()
			{
				if (!objXmlDom)
				{
					alert("xml not Loaded.");
				}
					
					var AnnxValues = objXmlDom.getElementsByTagName("ANNX_PAGE_NO")
					var AnnxNo = document.getElementById("ddlAnnxNo");
					var AnnxNoOptions = new Array();
					for(var i=0;i<AnnxValues.length;i++)
					{
						for(var j=0;j<AnnxValues[i].childNodes.length;j++)
						{
							if(AnnxValues[i].childNodes[j].nodeValue != 1)
							AnnxNoOptions.push(AnnxValues[i].childNodes[j].nodeValue);
						}				
					}
					
					AnnxNoOptions=removeDuplicates(AnnxNoOptions);
					for(var val in AnnxNoOptions)
					{
							var options = document.createElement("option");
							options.text = AnnxNoOptions[val];
							options.value = AnnxNoOptions[val];
							AnnxNo.add(options);
					}
			}
			function FillRevisionNo(AnnxNoVal)
			{
				
				if (!objXmlDom)
				{
					alert("xml not Loaded.");
				}
					var divVersion = document.getElementById("divVersionNo");
					divVersion.innerHTML = "";
					var path='';
					var Reason=0;
					var Status = '';
					var entryBy='';
					var entryOn='';
					var AnnxValues = objXmlDom.getElementsByTagName("ANNX_PAGE_NO")
					var AnnxNo = document.getElementById("ddlAnnxNo");
					var AnnxNoOptions = new Array();
					
					for(var i=0;i<AnnxValues.length;i++)
					{
						for(var j=0;j<AnnxValues[i].childNodes.length;j++)
						{
							if(AnnxValues[i].childNodes[j].nodeValue == AnnxNoVal)
							{
								var ParentNode = AnnxValues[i].parentNode;
								var VersionNode = ParentNode.getElementsByTagName("VERSION_NO");
								var ImageNode = ParentNode.getElementsByTagName("ImagePath");
								var ReasonNode = ParentNode.getElementsByTagName("REVISION_REASON");
								var AnnxTypeNode = ParentNode.getElementsByTagName("ANNX_TYPE");
								var ExportByNode = ParentNode.getElementsByTagName("ENTRY_BY");
								var ExportOnNode = ParentNode.getElementsByTagName("ENTRY_ON");
								var StatusNode = ParentNode.getElementsByTagName("STATUS_DESC");
								var BOStatusNode = ParentNode.getElementsByTagName("BO_STATUS");
								divVersion.innerHTML += "<a href='#' class='version'" +
														" data-Image='"+ImageNode[0].childNodes[0].nodeValue+"'"+
														" data-Reason='"+ReasonNode[0].childNodes[0].nodeValue +"'"+
														" data-AnnxType = '"+ AnnxTypeNode[0].childNodes[0].nodeValue+"'"+
														" data-ExportBy = '"+ ExportByNode[0].childNodes[0].nodeValue+"'"+ 
														" data-ExportOn = '"+ ExportOnNode[0].childNodes[0].nodeValue +"'"+
														" data-Status = '"+ StatusNode[0].childNodes[0].nodeValue+"'"+
														" data-BoStatus = '"+ BOStatusNode[0].childNodes[0].nodeValue+"'"+
														" data-VersionNo = '"+ VersionNode[0].childNodes[0].nodeValue+"'"+
														" onclick='ChangeImageSource(this);'>"+VersionNode[0].childNodes[0].nodeValue+" ("+AnnxTypeNode[0].childNodes[0].nodeValue+") </a>";
							}
						}				
					}
					document.getElementById('hdnAnnxNo').value=AnnxNoVal;	
					document.getElementById("hdnVersionNo").value='';

					if(document.getElementById("hdnMode").value !=="UPLOAD")
					{
						if (divVersion.firstChild!=null)
						ChangeImageSource(divVersion.firstChild);
					}
				}
			function ClearSelectOptions(SelectBox)
			{
				var i;
				for(i=SelectBox.options.length-1;i>=0;i--)
				{
					SelectBox.remove(i);
				}
			}
		</script>
	</HEAD>
	<body MS_POSITIONING="GridLayout">
		<form id="Form1" method="post" runat="server">
			<div style="WIDTH: 100%">
				<table style="WIDTH: 50%; FLOAT: left">
					<tr>
						<!--<td>Instruction
									</td>
									<td><input style="WIDTH: 193px; HEIGHT: 19px" id="txtInstructionType" disabled maxLength="10"
											size="26" name="txtInstructionType" runat="server" tabIndex="1">
									</td>
									<td>Slip
									</td>
									<td><input style="WIDTH: 41px; HEIGHT: 19px" id="txtSlipSeries" disabled maxLength="3" size="1"
											name="txtSlipSeries" runat="server" tabIndex="2"> <input style="Z-INDEX: 0; WIDTH: 113px; HEIGHT: 19px" id="txtSlipNo" disabled maxLength="10"
											name="txtSlipNo" runat="server" size="13" tabIndex="3">
									</td> -->
						<td width="75">
							Image Type
						</td>
						<td width="75">
							<select id="ddlImgType" tabIndex="1" onchange="ddlImgType_Changed(this.value);" name="ddlImgType"
								runat="server">
								<option selected value="">Select</option>
								<option value="S">Slip</option>
								<option value="A">Annexure</option>
							</select>
						</td>
						<td>Annexure No
						</td>
						<td><select id="ddlAnnxNo" tabIndex="2" onchange="ddlAnnxNo_Change(this.value)" name="Select2"
								runat="server"></select>
						</td>
						<td>Slip Type</td>
						<td>
							<select id="ddlSlipType" tabIndex="4" name="ddlSlipType" runat="server" disabled>
								<option selected value="">Select</option>
								<option value="O">Original Slip</option>
								<option value="R">Revision of Slip</option>
								<option value="F">FAX</option>
								<option value="FR">Revision of FAX</option>
								<option value="FO">Original for FAX</option>
							</select>
						</td>
					</tr>
					<tr>
						<td>Revision Reason
						</td>
						<td colSpan="5">
							<select id="ddlReason" disabled tabIndex="3" name="ddlReason" runat="server">
							</select>
						</td>
					</tr>
				</table>
				<table style="WIDTH: 49%; FLOAT: right">
					<tr>
						<td colSpan="2">
							<fieldset>
								<legend>
									Version No</legend>
								<span id="colCurrent" runat="server"></span><span id="divVersionNo" runat="server"></span>
							</fieldset>
						</td>
						<td><input id="btnRelease" value="Release" type="submit" name="btnRelease" runat="server" onclick="return ValidateVersionAuth();">
							<input id="btnReject" value="Reject" type="submit" name="btnReject" runat="server" onclick="return ValidateVersionAuth();">
						</td>
					</tr>
					<tr>
						<td>
							Status : <span id="Status"></span>
						</td>
						<td>
							Entry by :<span id="ExportedBy"></span>
						</td>
						<td>
							On :<span id="ExportedOn"></span>
						</td>
					</tr>
				</table>
			</div>
			<div align="center">
				<input accessKey="L" tabIndex="8" onclick="return Rotate(90)" alt="Rotate Left" src="..\Icons\icon-rotate-left.png"
					type="image"> <input accessKey="R" tabIndex="9" onclick="return Rotate(-90)" alt="Rotate Right" src="..\Icons\icon-rotate-right.png"
					type="image"> <input accessKey="I" tabIndex="10" onclick="return Resize(++count)" alt="Zoom In" src="..\Icons\icon-zoomIn.png"
					type="image"> <input accessKey="O" tabIndex="11" onclick="return Resize(--count)" alt="Zoom Out" src="..\Icons\icon-zoomOut.png"
					type="image"> <input id="hdnMode" type="hidden" name="hdnMode" runat="server">
				<input id="hdnUser" type="hidden" name="hdnUser" runat="server"> 
				<input id="hdnVersionNo" type="hidden" name="hdnVersionNo" runat="server">
				<input id="hdnSlipNo" type="hidden" name="hdnSlipNo" runat="server"> 
				<input type="hidden" id="hdnSlipSeries" name="hdnSlipSeries" runat="server">
				<input type="hidden" id="hdnAnnxNo" name="hdnAnnxNo" runat="server"> 
				<input type="hidden" id="hdnAnnxType" name="hdnAnnxType" runat="server"> 
				<input type="hidden" id="hdnInstCode" name="hdnInstCode" runat="server">
			</div>
			<div id="container">
				<img id="SlipImg" onmousewheel="return Picture()" runat="server">
			</div>
			<script>
				Number.prototype.mod = function(n) {
					return ((this%n)+n)%n;
				};
				 function removeDuplicates (thisArr){
					var temp=new Array();
					thisArr.sort();
					for(i=0;i<thisArr.length;i++)
					{
						if(thisArr[i]==thisArr[i+1]) 
						{continue}
						temp[temp.length]=thisArr[i];
					}
					return temp;
				};
				var angle = 0, img = document.getElementById('SlipImg');
				function Rotate(deg)
				{
						angle = (parseInt(angle)+parseInt(deg));
						angle = angle.mod(360);
						img.className = "rotate"+angle;
						return false;
				}
				var count = 10;
				function Picture()
				{
					if (event.wheelDelta >= 120)
						Resize(++count);
					else if (event.wheelDelta <= -120)
						Resize(--count);   
					return false;
				}
				function Resize(c){    
					img.style.zoom = c + '0%';
					return false;
				}
				
			</script>
		</form>
	</body>
</HTML>
