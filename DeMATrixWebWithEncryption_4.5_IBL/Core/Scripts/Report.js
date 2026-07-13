function SetReportConfig(oArg)
{
	ErrorHandlerPageName = "Core/Scripts/Report.js";
	ErrorHandlerFunctionName = "SetReportConfig";

	var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
	if(oRetValue == null)
	{							
		return ;
	}
	else 
	{				
		// set values 	
		document.all("hdnTopMargin").value = oRetValue.topMargin ;
		document.all("hdnLeftMargin").value = oRetValue.leftMargin;
		document.all("hdnCharsPerRow").value = oRetValue.colPerLine;
		document.all("hdnLinesPerPage").value = oRetValue.linesPerPage;
		document.all("hdnPrintedStny").value = oRetValue.printedStationary;										
	    // new values set 				                
		document.all("hdnBottomMargin").value = oRetValue.bottomMargin ;					
		document.all("hdnRightMargin").value=  oRetValue.RightMargin ;
		document.all("hdnFormFeed").value=  oRetValue.formFeed ;				
		return ;
	}
}