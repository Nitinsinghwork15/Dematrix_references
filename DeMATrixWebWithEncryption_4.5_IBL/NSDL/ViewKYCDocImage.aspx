<%@ Page language="c#" Codebehind="ViewKYCDocImage.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.ViewKYCDocImage" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>ViewDISImage</title>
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
	/*#DocImg.rotate90,#DocImg.rotate270 {width:400px;height:800px}
	*/ #DocImg { transform-origin: top left; /* IE 10+, Firefox, etc. */ -webkit-transform-origin: top left; /* Chrome */ -ms-transform-origin: top left; /* IE 9 */ }
	#DocImg.rotate90 { transform: rotate(90deg) translateY(-100%); -webkit-transform: rotate(90deg) translateY(-100%); -ms-transform: rotate(90deg) translateY(-100%); filter: progid:DXImageTransform.Microsoft.BasicImage(rotation=1); }
	#DocImg.rotate180{ transform: rotate(180deg) translate(-100%,-100%); -webkit-transform: rotate(180deg) translate(-100%,-100%); -ms-transform: rotate(180deg) translateX(-100%,-100%); filter: progid:DXImageTransform.Microsoft.BasicImage(rotation=2); }
	#DocImg.rotate270 { transform: rotate(270deg) translateX(-100%); -webkit-transform: rotate(270deg) translateX(-100%); -ms-transform: rotate(270deg) translateX(-100%); filter: progid:DXImageTransform.Microsoft.BasicImage(rotation=3); }
	#colCurrent,#divVersionNo span{ text-align: center; cursor:pointer; }
	.version { color: #424242; background-color: #D8D8D8; border: 1px outset #b37d00 ; border-radius:9px; text-decoration: none ; padding : 1px 3px; margin : 2px; }
		</style>
		<script>

		    var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
		    window.onload = function () {
		        if (ImageXml)
		        {
		            if (!objXmlDom.loadXML(ImageXml.xml))
		            {
		                var sErr = "Response XML String is messed up or Records not available.";
		                alert(sErr);
		                return;
		            }
		       
		            var searchText = document.getElementById("hdnVersionNo").value;
		            var dVersion = document.getElementById("divVersionNo");
		            var aTags = dVersion.getElementsByTagName("a");
		          
		            for (var i = 0; i < aTags.length; i++)
		            {
		                    if (aTags[i].innerText == searchText)
		                    {
		                        ChangeImageSource(aTags[i]);
		                        break;
		                    }
		            }
		            FillRevisionNo();
		        }
		    }
		    function ChangeImageSource(Caller)
		    {
		        
		        document.getElementById("DocImg").src = Caller.getAttribute("data-Image");
		        id = Caller.getAttribute("data-Image").toString();
		        var LastThreeChar = id.substr(id.length - 3);
		       
		       
		        document.getElementById("hdnVersionNo").value = Caller.innerText;
		       // alert(document.getElementById("hdnVersionNo").value);
		        //  document.getElementById("ddlImgType").selectedIndex  = document.getElementById("hdnVersionNo").value ;

		        if (document.getElementById("hdnVersionNo").value == 2)
		        {
		            document.all("lblImgType").innerText =  "Photograph";
		        }
		        if (document.getElementById("hdnVersionNo").value == 3) {
		            document.all("lblImgType").innerText = "PAN";
		        }
		        if (document.getElementById("hdnVersionNo").value == 4) {
		            document.all("lblImgType").innerText = "UID";
		        }
		        if (document.getElementById("hdnVersionNo").value == 5) {
		            document.all("lblImgType").innerText = "Passport";
		        }
		        if (document.getElementById("hdnVersionNo").value == 6) {
		            document.all("lblImgType").innerText = "Driving License";
		        }
		        if (document.getElementById("hdnVersionNo").value == 7) {
		            document.all("lblImgType").innerText = "Voters Identity Card";
		        }
		        if (document.getElementById("hdnVersionNo").value == 8) {
		            document.all("lblImgType").innerText = "NREGA Job Card";
		        }
		        if (document.getElementById("hdnVersionNo").value == 9) {
		            document.all("lblImgType").innerText = "Signature";
		        }
		        if (document.getElementById("hdnVersionNo").value == 10) {
		            document.all("lblImgType").innerText = "Simplified Measures Account  - Identity card with applicants photograph issued by Central/ State Government Departments";
		        }
		        if (document.getElementById("hdnVersionNo").value == 11) {
		            document.all("lblImgType").innerText = "Simplified Measures Account  - Letter issued by a gazetted officer, with a duly attested photograph of the person.";
		        }
		        if (document.getElementById("hdnVersionNo").value == 12) {
		            document.all("lblImgType").innerText = "Utility bill which is not more than two months old of any service provider (electricity, telephone, post-paid mobile phone, piped gas, water bill).";
		        }
		        if (document.getElementById("hdnVersionNo").value == 13) {
		            document.all("lblImgType").innerText = "Property or Municipal Tax receipt.";
		        }
		        if (document.getElementById("hdnVersionNo").value == 14) {
		            document.all("lblImgType").innerText = "Bank account or Post Office savings bank account statement.";
		        }
		        if (document.getElementById("hdnVersionNo").value == 15) {
		            document.all("lblImgType").innerText = "Pension or family pension payment orders (PPOs) issued to retired employees by Government Departments or Public Sector Undertakings, if they contain the address.";
		        }
		        if (document.getElementById("hdnVersionNo").value == 16) {
		            document.all("lblImgType").innerText = "Letter of allotment of accommodation from employer issued by State or Central Government departments";
		        }
		        if (document.getElementById("hdnVersionNo").value == 17) {
		            document.all("lblImgType").innerText = "Documents issued by Government departments of foreign jurisdictions and letter issued by Foreign Embassy or Mission in India.";
		        }
		        if (document.getElementById("hdnVersionNo").value == 98) {
		            document.all("lblImgType").innerText = "Other";
		        }
		      //  var ImageVersionNo = document.getElementById("hdnVersionNo").value;
		       // document.getElementById("ddlImgType").selectedIndex = ImageVersionNo -1;

		        document.getElementById("DocImg").style.visibility = "visible";
		        document.getElementById("Iframe2").style.visibility = "hidden";
		      
		        if (LastThreeChar == "pdf")
		        {
		            document.getElementById("Iframe2").style.visibility = "visible";
		            document.getElementById("DocImg").style.visibility = "hidden";
		            document.getElementById("Iframe2").src = Caller.getAttribute("data-Image");
		        }
		    }
		    function FillRevisionNo() {

		        if (!objXmlDom) {
		            alert("xml not Loaded.");
		        }
		        //document.getElementById("Iframe2").style.visibility = "hidden";
		        var divVersion = document.getElementById("divVersionNo");
		        divVersion.innerHTML = "";
		        var path = '';
		        var VersionNo = '';
		        var ImageValues = objXmlDom.getElementsByTagName("SERIAL_NO");
		        var fileType = objXmlDom.getElementsByTagName("FILE_TYPE");
		       
		        var ImageNoOptions = new Array();
		        for (var i = 0; i < ImageValues.length; i++) {
		            for (var j = 0; j < ImageValues[i].childNodes.length; j++) {
		          
		                    var ParentNode = ImageValues[i].parentNode;
		                    var VersionNode = ParentNode.getElementsByTagName("DOC_TYPE");
		                    var ImageNode = ParentNode.getElementsByTagName("ImagePath");
		                    var FileTypeNode = ParentNode.getElementsByTagName("FILE_TYPE");
		                    
		                    divVersion.innerHTML += "<a href='#' class='version'" +
                                                    " data-Image='" + ImageNode[0].childNodes[0].nodeValue + "'" +
                                                    //" data-Reason='" + FileTypeNode[0].childNodes[0].nodeValue + "'" +
                                                    " onclick='ChangeImageSource(this);'>" + VersionNode[0].childNodes[0].nodeValue + "</a>";
		             
		            }
		        }
		  
		        document.getElementById("hdnVersionNo").value = '';
		        if (document.getElementById("hdnMode").value !== "UPLOAD") {
		            if (divVersion.firstChild != null) {
		                ChangeImageSource(divVersion.firstChild);
		            }
		        }
		    }
		
		    function ClearSelectOptions(SelectBox) {
		        var i;
		        for (i = SelectBox.options.length - 1; i >= 0; i--) {
		            SelectBox.remove(i);
		        }
		    }
		</script>
	</HEAD>
	<body MS_POSITIONING="GridLayout">
		<form id="Form1" method="post" runat="server">
			<div style="WIDTH: 100%">
				<table style="FLOAT: left; WIDTH: 50%">
					<tr>
						
						<td style="align: left"><%--<select id="ddlImgType" runat="server" name="ddlImgType"></select>--%>
                            <strong><asp:Label Id="lblImgType" runat="server" name="lblImgType" style="text-align:left;"></asp:Label></strong>
						</td>
					</tr>
				</table>
				<table style="FLOAT: right; WIDTH: 49%">
					<tr>
						<td width="300" colSpan="2">
							<fieldset><legend>Image Type No</legend><span id="colCurrent" runat="server"></span><span id="divVersionNo" runat="server"></span></fieldset>
						</td>
					</tr>
				</table>
			</div>
			<div align="center"><input onclick="return Rotate(90)" alt="Rotate Left" src="..\Icons\icon-rotate-left.png"
					type="image"> <input onclick="return Rotate(-90)" alt="Rotate Right" src="..\Icons\icon-rotate-right.png"
					type="image"> <input onclick="return Resize(++count)" alt="Zoom In" src="..\Icons\icon-zoomIn.png" type="image">
				<input onclick="return Resize(--count)" alt="Zoom Out" src="..\Icons\icon-zoomOut.png"
					type="image"> <input id="hdnMode" type="hidden" name="hdnMode" runat="server">
				<input id="hdnUser" type="hidden" name="hdnUser" runat="server"> <input id="hdnVersionNo" type="hidden" name="hdnVersionNo" runat="server">
				<input type="hidden" id="hdnBoKYCRefNo" name="hdnBoKYCRefNo" runat="server">
                <input type="hidden" id="HdnProcessTokenNo"  name="HdnProcessTokenNo" runat="server">
			</div>
			<div id="container">
				<img id="DocImg" runat="server" onmousewheel="return Picture()">
                <iframe id="Iframe2" runat="server" width="100%" height="350" ></iframe>
			</div>
			<script>
			    Number.prototype.mod = function (n) {
			        return ((this % n) + n) % n;
			    };
			  
			    var angle = 0, img = document.getElementById('DocImg');
			    function Rotate(deg) {
			        angle = (parseInt(angle) + parseInt(deg));
			        angle = angle.mod(360);
			        img.className = "rotate" + angle;
			        return false;
			    }
			    var count = 10;
			    function Picture() {
			        if (event.wheelDelta >= 120)
			            Resize(++count);
			        else if (event.wheelDelta <= -120)
			            Resize(--count);
			        return false;
			    }
			    function Resize(c) {
			        img.style.zoom = c + '0%';
			        return false;
			    }

			</script>
		</form>
	</body>
</HTML>
