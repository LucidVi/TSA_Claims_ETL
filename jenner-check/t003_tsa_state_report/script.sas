/* Build cleaned TSA claims dataset (pre-ETL result) for state reporting */
data Group4_MBAN5120MidTerm;
	infile datalines dsd truncover;
	input Claim_Number :$12. Date_Received :mmddyy10. Incident_Date :mmddyy10.
	      Airport_Code :$5. Airport_Name :$50. Airline_Name :$40.
	      Claim_Site :$20. Claim_Type :$40. Item_Category :$30.
	      Close_Amount :8. Disposition :$30. StateName :$25. State :$2.
	      Date_issues :$40.;
	format Date_Received date9. Incident_Date date9. Close_Amount dollar10.2;
datalines;
2002-0004,04/12/2002,04/10/2002,JFK,John F Kennedy International,JetBlue,Checkpoint,Passenger Property Loss,Jewelry/Watches,500.00,Closed:Denied,New York,NY,No Review
2004-0003,08/15/2004,08/12/2004,JFK,John F Kennedy International,Delta Air Lines,Checked Baggage,Property Damage,Personal Possessions,80.00,Closed:Denied,New York,NY,No Review
2006-0005,09/22/2006,09/20/2006,LGA,LaGuardia Airport,American Airlines,Checkpoint,Passenger Property Loss,Electronics,220.00,Closed:Settled,New York,NY,No Review
2007-0003,03/15/2007,03/12/2007,EWR,Newark Liberty International,United Airlines,Checked Baggage,Passenger Property Loss,Luggage,185.00,Closed:Settled,New York,NY,No Review
2008-0002,06/10/2008,06/08/2008,JFK,John F Kennedy International,JetBlue,Checkpoint,Passenger Property Loss,Electronics,650.00,Closed:Settled,New York,NY,No Review
2009-0001,02/18/2009,02/15/2009,LGA,LaGuardia Airport,Delta Air Lines,Checked Baggage,Property Damage,Luggage,95.00,Closed:Denied,New York,NY,No Review
2010-0002,05/20/2010,05/18/2010,JFK,John F Kennedy International,American Airlines,Checkpoint,Passenger Property Loss,Jewelry/Watches,1200.00,Closed:Settled,New York,NY,No Review
2011-0003,08/30/2011,08/28/2011,EWR,Newark Liberty International,Continental Airlines,Checked Baggage,Passenger Property Loss,Electronics,340.00,Closed:Settled,New York,NY,No Review
2012-0004,11/14/2012,11/12/2012,JFK,John F Kennedy International,Delta Air Lines,Checkpoint,Passenger Property Loss,Personal Possessions,175.00,Closed:Settled,New York,NY,No Review
2013-0001,04/05/2013,04/02/2013,LGA,LaGuardia Airport,US Airways,Checked Baggage,Passenger Property Loss,Clothing,60.00,Closed:Denied,New York,NY,No Review
2014-0002,07/22/2014,07/20/2014,JFK,John F Kennedy International,JetBlue,Checkpoint,Passenger Property Loss,Electronics,490.00,Closed:Settled,New York,NY,No Review
2015-0003,10/10/2015,10/08/2015,EWR,Newark Liberty International,United Airlines,Checked Baggage,Property Damage,Luggage,130.00,Closed:Settled,New York,NY,No Review
2002-0001,01/15/2002,01/10/2002,ATL,Hartsfield-Jackson Atlanta,Delta Air Lines,Checked Baggage,Passenger Property Loss,Personal Possessions,150.00,Closed:Settled,Georgia,GA,No Review
2003-0002,02/14/2003,02/12/2003,MIA,Miami International,American Airlines,Checked Baggage,Property Damage,Clothing,100.00,Closed:Denied,Florida,FL,No Review
2004-0001,06/10/2004,06/08/2004,ORD,O'Hare International,Delta Air Lines,Checkpoint,Passenger Property Loss,Electronics,275.00,Closed:Settled,Illinois,IL,No Review
;
run;

/* Frequency values for Claim_Type, Claim_site and Disposition for selected state */
%let state=NY;

title1 "Frequency Report of Claims for &state";
footnote "Frequency Report of Claims Based on Claim Type, Claim Site and Disposition";

proc freq data=Group4_MBAN5120MidTerm order=freq;
	tables Claim_Type Claim_Site Disposition / nocum;
	where Date_Issues="No Review" and state="&state";
run;

footnote;

/* What is the mean, minimum, maximum and sum of Close_Amount for the selected state? */
title1 "Close Amount Report for &state";
footnote "The Report Only Includes Loss Report with A Number";

proc means data=Group4_MBAN5120MidTerm mean min max sum maxdec=0;
	var Close_Amount;
	where Date_Issues="No Review" and state="&state" and Close_Amount >0;
run;

title;
footnote;
