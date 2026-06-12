/* Access Data: build TSA Claims dataset from inline data */
data TSA_Claims;
	infile datalines dsd truncover;
	input Claim_Number :$12. Date_Received :mmddyy10. Incident_Date :mmddyy10.
	      Airport_Code :$5. Airport_Name :$50. Airline_Name :$40.
	      Claim_Site :$20. Claim_Type :$40. Item_Category :$30.
	      Close_Amount :8. Disposition :$30. StateName :$25. State :$2.;
	format Date_Received date9. Incident_Date date9.;
	label Airport_Code="Airport Code" Airport_Name="Airport Name"
	      Claim_Number="Claim Number" Claim_Site="Claim Site"
	      Claim_Type="Claim Type" Close_Amount="Close Amount"
	      Date_Received="Date Received" Incident_Date="Incident Date"
	      Item_Category="Item Category" StateName="State Name";
datalines;
2002-0001,01/15/2002,01/10/2002,ATL,Hartsfield-Jackson Atlanta,Delta Air Lines,Checked Baggage,Passenger Property Loss,Personal Possessions,150.00,Closed:Settled,Georgia,GA
2002-0002,02/20/2002,02/18/2002,LAX,Los Angeles International,United Airlines,Checkpoint,Passenger Property Loss,Electronics,300.00,Closed:Denied,California,CA
2002-0003,03/05/2002,03/03/2002,ORD,O'Hare International,American Airlines,Checked Baggage,Property Damage,Clothing,75.00,Closed:Settled,Illinois,IL
2002-0004,04/12/2002,04/10/2002,JFK,John F Kennedy International,JetBlue,Checkpoint,Passenger Property Loss,Jewelry/Watches,500.00,Closed:Denied,New York,NY
2002-0005,05/20/2002,05/19/2002,DFW,Dallas/Fort Worth International,Southwest Airlines,Checked Baggage,Passenger Property Loss,Luggage,200.00,Closed:Settled,Texas,TX
2003-0001,01/08/2003,01/05/2003,BOS,Boston Logan International,American Airlines,Checkpoint,Passenger Property Loss,Electronics,450.00,Closed:Settled,Massachusetts,MA
2003-0002,02/14/2003,02/12/2003,MIA,Miami International,American Airlines,Checked Baggage,Property Damage,Clothing,100.00,Closed:Denied,Florida,FL
2003-0003,03/22/2003,03/20/2003,SEA,Seattle-Tacoma International,Alaska Airlines,Checkpoint,Passenger Property Loss,Personal Possessions,250.00,Closed:Settled,Washington,WA
2003-0004,04/01/2003,03/30/2003,DEN,Denver International,Frontier Airlines,Checked Baggage,Passenger Property Loss,Electronics,175.00,Closed:Settled,Colorado,CO
2003-0005,05/15/2003,05/14/2003,PHX,Phoenix Sky Harbor International,US Airways,Checkpoint,Passenger Property Loss,Jewelry/Watches,600.00,Closed:Denied,Arizona,AZ
2004-0001,06/10/2004,06/08/2004,ATL,Hartsfield-Jackson Atlanta,Delta Air Lines,Checked Baggage,Passenger Property Loss,Luggage,125.00,Closed:Settled,Georgia,GA
2004-0002,07/20/2004,07/18/2004,LAX,Los Angeles International,Southwest Airlines,Checkpoint,Passenger Property Loss,Electronics,350.00,Closed:Settled,California,CA
2004-0003,08/15/2004,08/12/2004,JFK,John F Kennedy International,Delta Air Lines,Checked Baggage,Property Damage,Personal Possessions,80.00,Closed:Denied,New York,NY
2005-0001,03/10/2005,03/08/2005,ORD,O'Hare International,American Airlines,Checkpoint,Passenger Property Loss,Electronics,425.00,Closed:Settled,Illinois,IL
2005-0002,04/22/2005,04/20/2005,DFW,Dallas/Fort Worth International,American Airlines,Checked Baggage,Passenger Property Loss,Luggage,195.00,Closed:Settled,Texas,TX
2006-0001,01/25/2006,01/22/2006,SFO,San Francisco International,United Airlines,Checkpoint,Passenger Property Loss,Electronics,550.00,Closed:Settled,California,CA
2006-0002,03/18/2006,03/15/2006,LAS,Harry Reid International,Southwest Airlines,Checked Baggage,Property Damage,Luggage,90.00,Closed:Denied,Nevada,NV
2007-0001,06/30/2007,06/28/2007,BOS,Boston Logan International,JetBlue,Checkpoint,Passenger Property Loss,Jewelry/Watches,800.00,Closed:Settled,Massachusetts,MA
2008-0001,11/15/2008,11/12/2008,ATL,Hartsfield-Jackson Atlanta,Delta Air Lines,Checked Baggage,Passenger Property Loss,Electronics,275.00,Closed:Settled,Georgia,GA
2010-0001,04/20/2010,04/18/2010,JFK,John F Kennedy International,American Airlines,Checkpoint,Passenger Property Loss,Luggage,420.00,Closed:Settled,New York,NY
;
run;

/* Explore Data: To understand what we are working with */
title1 "Data exploration";

/* use PROC CONTENTS to confirm column attributes */
title2 "Column Attributes";

proc contents data=TSA_Claims;
run;

/* use PROC MEANS to get summary statistics for Close_Amount */
title2 "Summary Statistics of Close Amount";

proc means data=TSA_Claims;
	var Close_Amount;
run;

/* use PROC FREQ to get a frequency table for categorical variables */
title2 "Frequency table of Categorical Variables";

proc freq data=TSA_Claims;
	tables Claim_Site Claim_Type Disposition State;
run;

title;
