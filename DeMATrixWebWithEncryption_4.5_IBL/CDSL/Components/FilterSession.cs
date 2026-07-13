using System;

namespace eDPBOS.CDSL
{
	/// <summary>
	/// Summary description for FilterSession.
	/// </summary>
	
	public class FilterSession
	{
		public FilterSession()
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
			public string ClientId; 			
			public string LocId;
			public string LocName;
			public string AcctId; 			
			public string  StatusCode ;
			public string BeneficiaryStatus;
			public bool ind ;
			public bool corp ;
			public bool cm ;
			public string  FromDate;
			public string ToDate;
			public int PageSize ;	 			
			public string SearchPageCommand ;
		    public string BankAcctNo ;
			 public string TradingID ;
             public string PhoneNo;
             public string EmailId;
        public string ModifiedBy;
    }
}
