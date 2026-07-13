using System;

namespace eDPBOS.CDSL
{
	/// <summary>
	/// Summary description for ClientModificationFilterSession.
	/// </summary>
	
	public class ClientModificationFilterSession
	{
		public ClientModificationFilterSession()
		{ 
			//
			// TODO: Add constructor logic here
			//
		}
			public int PageNumber ;			
			public string ClientName ;
			public string ShortName;
			public string BranchName; 
			public string BranchCode;
			public string FClientId; 
			public string TClientId; 	
			public string StatusCode ;
			//public string LocID;
			//public string LocName;
			public string OpMode;
			public bool ind ;
			public bool corp ;
			public bool cm ;
			public string  FromDate;
			public string ToDate;
			public int PageSize ;	 			
        	public int AcctType ;
			public int AcctSubType ;
			public int ModifiedFor ;
			public string ModifiedForFlag ;
			public int ModifiedCSV ;
			public string FormAction;
            public string ModifiedBy;
    }
}
