	var retVal = new Object();
	var SigFileName = "";
	var sSlipSeries="";	
	var sSlipNo="";	
	var sInstCode="";
	var sInstDescription="";
	
	function body_onload()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Scanner.js";
		ErrorHandlerFunctionName = "body_onload";

		retVal.SigFileName = "";
		window.returnValue = retVal;
	}
	
	function btnRotate_onclick()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Scanner.js";
		ErrorHandlerFunctionName = "btnRotate_onclick";
		try
		{
			ImgEdit1.RotateLeft();
		}
		catch(e1){}
	}
	function btnZoom_onclick()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Scanner.js";
		ErrorHandlerFunctionName = "btnZoom_onclick";
		try
		{
			//ImgEdit1.ZoomToSelection();		
			ImgEdit1.Zoom(ImgEdit1.Zoom + 10);  
			ImgEdit1.Refresh();
		}
		catch(e1){}
	}
	function btnZoomIn_onclick()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Scanner.js";
		ErrorHandlerFunctionName = "btnZoomIn_onclick";
		try
		{
			//ImgEdit1.ZoomToSelection();		
			if(ImgEdit1.Zoom >=30)
			{
			ImgEdit1.Zoom(ImgEdit1.Zoom - 10);  
			ImgEdit1.Refresh();
			}
		}
		catch(e1){}
	}
	
	function btnResize_onclick()
	{
		try
		{
			ErrorHandlerPageName = "NSDL/Scripts/Scanner.js";
			ErrorHandlerFunctionName = "btnResize_onclick";

			ImgEdit1.Zoom(100);  
			ImgEdit1.Refresh();
		}
		catch(e1){}
	}	
	function btnScan_onclick()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Scanner.js";
		ErrorHandlerFunctionName = "btnScan_onclick";
		//var SignFileName="";
		//SigFileName="C:\\SIGNS\\NSDL_SIGNS\\IN300280\\CLIENT\\1000\\10000012.tif"
		
		//return(SigFileName);
		
		try
		{
			if(ImgScan1.ScannerAvailable())
			{
				alert("Image should be in Bitmap (.Bmp) Format. \nBlack and White, 100 dpi not exceeding 100k Size.");

				//ImgScan1.StartScan();	
				ImgScan1.ScanTo = 2;
				SigFileName = "InstSlip.bmp";
				ImgScan1.Image = SigFileName;
				ImgScan1.OpenScanner();
				ImgScan1.StartScan();
				try
				{
					SigFileName = ImgScan1.Image;
					ImgEdit1.Image = ImgScan1.Image;
					ImgEdit1.Display(); 
					document.all("btnUpload").disabled=false;
				}
				catch(e)
				{
					SigFileName = "";
				}
				ImgScan1.CloseScanner();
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
		
		try
		{
		var retVal = new Object();  
		
		retVal.SigFilePath=SigFileName;
		window.returnValue = retVal;
		this.close();
		}
		catch(e){}
		
	}
	
	function btnUpload_onclick()
	{
		ErrorHandlerPageName = "NSDL/Scripts/Scanner.js";
		ErrorHandlerFunctionName = "btnUpload_onclick";

		try
		{
			retVal.SigFileName = SigFileName;
			window.returnValue = retVal;
			window.close();
		}
		catch(ex)
		{		
			
		}
	}