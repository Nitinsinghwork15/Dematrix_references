
	var SigFileName = "";
	var sAcctId="";	
	var sSigType="";
	var sIsDummy="";
	var mSize=0;
	
	
	function body_onload()
	{
		ErrorHandlerPageName = "CDSL/Script/Signature.js";
		ErrorHandlerFunctionName = "body_onload";

		var oArg = window.dialogArguments;		
		sSigType = oArg.SigType;
		sAcctId = oArg.AcctId;
		sCommand =oArg.Command; 
				
		// document.all("btnUpload").disabled=true;
		
		if(sCommand=="VIEW")
		{
		
		sClientId = oArg.ClientId;
		document.all("btnScan").style.display="none";
		document.all("btnUpload").style.display="none";
		if(sClientId != ''  && sClientId != null) 
			{
			  sAcctId = getAcctIdFromClientId(sClientId);
			 if(sAcctId =='')
			 {
				alert("Inactive or Invalid Client Id");
				return false;
			 }	
			else
				{
				document.all("txtAcctId").value = sAcctId ;
				document.all("txtClientId").value = "Client Id  : "+ sClientId;
				}
			}			
		}
		
		var sSigFile = getSignature(sAcctId,sSigType);
		ImgEdit1.Image = sSigFile;	
		ImgEdit1.Display();	
		
			
	}
	
	
		function SignatureFileUpload_onLoad()
		{		
			ErrorHandlerPageName = "CDSL/Script/Signature.js";
			ErrorHandlerFunctionName = "SignatureFileUpload_onLoad";
	
			var oArg = window.dialogArguments;		
			sSigType = oArg.SigType;
			sAcctId = oArg.AcctId;
			sCommand =oArg.Command; 
						
			document.all("txtSigType").value = sSigType;
			document.all("txtAcctId").value = sAcctId;
			
			// document.all("btnUpload").disabled=true;
							
			if(sCommand=="VIEW")
			{
			sClientId = oArg.ClientId;
			
			//document.all("btnScan").style.display="none";
			
			if(sClientId != ''  && sClientId != null) 
			{
					sAcctId = getAcctIdFromClientId(sClientId);
					if(sAcctId =='')
					{
						alert("Inactive or Invalid Client Id");
						return false;
					}	
					else
					{
						document.all("txtAcctId").value = sAcctId ;
						document.all("txtClientId").value = "Client Id  : "+ sClientId;
					}
			}	
			document.all("ifrmCliSignature").src =	"../CDSL/Signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID=" + sAcctId;			
			}
			
			//var sSigFile = getSignature(sAcctId,sSigType);
			//ImgEdit1.Image = sSigFile;	
			//ImgEdit1.Display();	
			
			
		}
	
	function btnRotate_onclick()
	{
		ErrorHandlerPageName = "CDSL/Script/Signature.js";
		ErrorHandlerFunctionName = "btnRotate_onclick";
	
		ImgEdit1.RotateLeft();
	}
	function btnZoom_onclick()
	{
		ErrorHandlerPageName = "CDSL/Script/Signature.js";
		ErrorHandlerFunctionName = "btnZoom_onclick";
	
		//ImgEdit1.ZoomToSelection();		
		ImgEdit1.Zoom(ImgEdit1.Zoom + 10);  
		ImgEdit1.Refresh();
		
	}
	function btnZoomIn_onclick()
	{
		ErrorHandlerPageName = "CDSL/Script/Signature.js";
		ErrorHandlerFunctionName = "btnZoomIn_onclick";
	
		//ImgEdit1.ZoomToSelection();		
		if(ImgEdit1.Zoom >=30)
		{
		ImgEdit1.Zoom(ImgEdit1.Zoom - 10);  
		ImgEdit1.Refresh();
		}
		
		
	}
	function btnResize_onclick()
	{
		ErrorHandlerPageName = "CDSL/Script/Signature.js";
		ErrorHandlerFunctionName = "btnResize_onclick";
	
		ImgEdit1.Zoom(100);  
		ImgEdit1.Refresh();
	}	
	function btnScan_onclick()
	{
		ErrorHandlerPageName = "CDSL/Script/Signature.js";
		ErrorHandlerFunctionName = "btnScan_onclick";
	
	try{
		if(ImgScan1.ScannerAvailable())
		{
		
			//ImgScan1.StartScan();	
			ImgScan1.ScanTo = 2;
			//alert(ImgScan1.Image);
			ImgScan1.Image = sAcctId +".tif";	 
			alert("Format should be CCITT G4 compliant TIFF 4 format. \nBlack and Whilt, 100 dpi not exceeding 65k Size.");
			ImgScan1.OpenScanner();
			ImgScan1.StartScan();
			ImgEdit1.Image = ImgScan1.Image;
			ImgEdit1.Display(); 
			SigFileName = ImgScan1.Image;
			document.all("btnUpload").disabled=false;
			ImgScan1.CloseScanner();			
//			alert(SigFileName);
		}
		else
		{
		alert("Sorry! Scanner not available.");
		}
	}
	catch(ex)
	{
		alert("Scanner not available or\n could not be initilised.");
	}
		
	}
	
	function btnUpload_onclick()
	{
		ErrorHandlerPageName = "CDSL/Script/Signature.js";
		ErrorHandlerFunctionName = "btnUpload_onclick";
	
		if(sIsDummy != "Yes")
		{
			if(!confirm("You are trying to update previous signature. \nPress OK To Continue."))
			{
			return;
			}
		}
		
		SigFileName = "c:\\temp\\tsign.tif";
		
		if(SigFileName.length != 0)
		{			
			// create ADO-stream Object
			var ado_stream = new ActiveXObject("ADODB.Stream");
			// create XML document with default header and primary node
			var xml_dom = new ActiveXObject("MSXML2.DOMDocument");
			xml_dom.loadXML('<?xml version="1.0"?> <SIG/>');
			// specify namespaces datatypes
			xml_dom.documentElement.setAttribute("xmlns:dt", "urn:schemas-microsoft-com:datatypes");
		   // create a new node and set binary content
			var l_node1 = xml_dom.createElement("DATA");
			l_node1.dataType = "bin.base64";
			// open stream object and read source file
			ado_stream.Type = 1;  // 1=adTypeBinary 
			ado_stream.Open(); 
			//alert(SigFileName);
			ado_stream.LoadFromFile(SigFileName);
			//ado_stream.SaveToFile("c:/temp/new.tif"); 
			// store file content into XML node
			l_node1.nodeTypedValue = ado_stream.Read(-1); // -1=adReadAll
			
			ado_stream.Close();			
			var l_node2 = xml_dom.createElement("ACCT_ID");
			l_node2.text = sAcctId;
			xml_dom.documentElement.appendChild(l_node2);
			
			l_node2 = xml_dom.createElement("REMARKS");
			l_node2.text = document.all("txtRemarks").value;
			
			l_node3 = xml_dom.createElement("SIGTYPE");
			l_node3.text = sSigType;
			
			xml_dom.documentElement.appendChild(l_node2);
			xml_dom.documentElement.appendChild(l_node3);
			xml_dom.documentElement.appendChild(l_node1);						
			//xml_dom.save("c:/temp/1.xml"); 
			uploadSig(xml_dom);			
			SigFileName = "";
		}
		else
		{
			alert("No signature found for upload.");
		}
	}
	
	
	function btnUploadFile_onclick()
	{
		ErrorHandlerPageName = "CDSL/Script/Signature.js";
		ErrorHandlerFunctionName = "btnUploadFile_onclick";
	
		/*
		if(sIsDummy != "Yes")
		{
			if(!confirm("You are trying to update previous signature. \nPress OK To Continue."))
			{
			return;
			}
		}
		*/
		
		SigFileName = document.all("ctrlBrowseFile").value;
		
		if(SigFileName.length != 0)
		{			
					
		 	// create ADO-stream Object
			var ado_stream = new ActiveXObject("ADODB.Stream");
			
			// create XML document with default header and primary node
			var xml_dom = new ActiveXObject("MSXML2.DOMDocument");
			xml_dom.loadXML('<?xml version="1.0"?> <SIG/>');
			// specify namespaces datatypes
			xml_dom.documentElement.setAttribute("xmlns:dt", "urn:schemas-microsoft-com:datatypes");
		   // create a new node and set binary content
			var l_node1 = xml_dom.createElement("DATA");
			l_node1.dataType = "bin.base64";
			// open stream object and read source file
			ado_stream.Type = 1;  // 1=adTypeBinary 
			ado_stream.Open(); 
			//alert(SigFileName);
			ado_stream.LoadFromFile(SigFileName);
			//ado_stream.SaveToFile("c:/temp/new.tif"); 
			// store file content into XML node
			l_node1.nodeTypedValue = ado_stream.Read(-1); // -1=adReadAll
			
			ado_stream.Close();			
			var l_node2 = xml_dom.createElement("ACCT_ID");
			l_node2.text = sAcctId;
			xml_dom.documentElement.appendChild(l_node2);
			
			l_node2 = xml_dom.createElement("REMARKS");
			l_node2.text = document.all("txtRemarks").value;
			
			l_node3 = xml_dom.createElement("SIGTYPE");
			l_node3.text = sSigType;
			
			xml_dom.documentElement.appendChild(l_node2);
			xml_dom.documentElement.appendChild(l_node3);
			xml_dom.documentElement.appendChild(l_node1);						
			//xml_dom.save("c:/temp/1.xml"); 
			uploadSig(xml_dom);			
			SigFileName = "";			
			
			var sAcctId = document.all("txtAcctId").value;
			document.all("ifrmCliSignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+sAcctId;		
		}
		else
		{
			alert("No signature found for upload.");
		}
	}
	
	
	function getAcctIdFromClientId(ClientId)
	{
		ErrorHandlerPageName = "CDSL/Script/Signature.js";
		ErrorHandlerFunctionName = "getAcctIdFromClientId";
	
		var xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
		var sUrl = "signature.aspx?ClientId=" + ClientId +" & SigType=Client&sCommand=VIEW";
	
		xmlhttp.open("POST",sUrl,false);
		xmlhttp.send("");
		var szReply = xmlhttp.ResponseText;
		
		var xml_dom = new ActiveXObject("MSXML2.DOMDocument")	
		xml_dom.loadXML(szReply);
		var Acctid= xml_dom.selectSingleNode("SIG/ACCT_ID")
		var AcctId = Acctid.nodeTypedValue ;
		
		return(AcctId);		
	
	}
	
	function getSignature(sAcctId, sSigType)
	{
		ErrorHandlerPageName = "CDSL/Script/Signature.js";
		ErrorHandlerFunctionName = "getSignature";
	
		var sFileName = "tmpSig.tif";	 
		var xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
		var sUrl = "signature.aspx?reqId=GET&MODE=ACC_MODIFY&ACCT_ID="+sAcctId+"&SIGTYPE="+sSigType+"&TYPE=XML";
		//var sUrl = "http://winsoftw2ks/scanner/getImg.asp";		
		xmlhttp.open("POST",sUrl,false);
		xmlhttp.send("");
		var szReply = xmlhttp.ResponseText;
		
		var xml_dom = new ActiveXObject("MSXML2.DOMDocument")	
		xml_dom.loadXML(szReply);
		var Acctid= xml_dom.selectSingleNode("SIG/ACCT_ID")
		var remarks = xml_dom.selectSingleNode("SIG/REMARKS")
		document.all("txtAcctId").value= Acctid.nodeTypedValue ;
		document.all("txtRemarks").value= remarks.nodeTypedValue ;
		//if(sCommand.nodeTypedValue == "Modify")
		//{
		//document.all("btnScan").style.display="none";
		//document.all("btnUpload").style.display="none";
		//}
		var attIsDummy = xml_dom.selectSingleNode("SIG/DATA/@IsDummy");
		sIsDummy=attIsDummy.nodeTypedValue;
		var attSize = xml_dom.selectSingleNode("SIG/DATA/@Size")
		mSize = attSize.nodeTypedValue;
		mSize = mSize * 1;
		var xml_file1 = xml_dom.selectSingleNode("SIG/DATA");
		var signdata = xml_file1.nodeTypedValue;
		//xml_dom.save("c:/temp/abc.tif");
		var ado_stream = new ActiveXObject("ADODB.Stream");
		ado_stream.Type = 1;  // 1=adTypeBinary 
		ado_stream.Open(); 		
	
		ado_stream.Write(xml_file1.nodeTypedValue);
		ado_stream.SaveToFile(sFileName,2);//  ' 2=adSaveCreateOverWrite 		
		return(sFileName);		
	}
	function btnGetSign_onclick()
	{
		ErrorHandlerPageName = "CDSL/Script/Signature.js";
		ErrorHandlerFunctionName = "btnGetSign_onclick";
	
		var sSigFile = getSignature(sAcctId,sSigType);
		ImgEdit1.Image = sSigFile;	
		ImgEdit1.Display();				
	}
	
	function btnGetSignFile_onclick()
	{
		ErrorHandlerPageName = "CDSL/Script/Signature.js";
		ErrorHandlerFunctionName = "btnGetSignFile_onclick";
	
		var sSigFile = getSignature(sAcctId,sSigType);
		var sAcctId = document.all("txtAcctId").value;
	
		//document.all("ifrmCliSignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;
		document.all("ifrmCliSignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+sAcctId;
	}
	function uploadSig(xmlDoc)
	{
		ErrorHandlerPageName = "CDSL/Script/Signature.js";
		ErrorHandlerFunctionName = "UploadSig";
	
//		alert("xmldoc" + xmlDoc.xml);
		// send XML documento to Web server
		var xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
		var sUrl = "signature.aspx?reqId=SAVE";
		//var sUrl = "http://winsoftw2ks/scanner/getImg.asp";
		
		xmlhttp.open("POST",sUrl,false);
		xmlhttp.send(xmlDoc.xml);
		
		var szReply =xmlhttp.ResponseText;
//		alert("reply "+ szReply);
		var xml_dom1 = new ActiveXObject("MSXML2.DOMDocument")	;
		xml_dom1.loadXML(szReply);
		var sStatus= xml_dom1.selectSingleNode("SIG/STATUS");
		//alert(sStatus);
		//alert("reply "+ szReply);
		var mStatus= sStatus.nodeTypedValue ;
	
		if( mStatus == "ERROR")
		{
		alert("Upload aborted. Signature exceeds maximum size. Please try again.");
		}
		if( mStatus == "SUCCESS");
		{
		alert("Signature Uploaded Successfully.");
		}
	}
	