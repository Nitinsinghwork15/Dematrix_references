using System;

namespace eDPBOS.NSDL
{
	/// <summary>
	/// Summary description for KRAFilterSession.
	/// </summary>
	
	public class KRAFilterSession
	{
		public KRAFilterSession()
		{ 
			//
			// TODO: Add constructor logic here
			//
		}
			public int PageNumber ;			
			public string KRAName ;
			public string PAN ;
			public string AcctId;
			public string IntRefNo;
			public decimal ClientId; 
			public string StatusCode ;
			//public string LocID;
			//public string LocName;
			public string OpMode;
			public bool ind ;
			public bool NonIndv ;
			public string  FromDate;
			public string ToDate;
			public int PageSize ;	 			
        	public string FormAction;
            public string ModifiedBy;
	}
}
