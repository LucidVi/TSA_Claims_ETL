/* Build TSA claims dataset with dirty data for cleaning exercise */
data tsa_claims;
	infile datalines dsd truncover;
	input Claim_Number :$12. Date_Received :mmddyy10. Incident_Date :mmddyy10.
	      Airport_Code :$5. Airport_Name :$50. Airline_Name :$40.
	      Claim_Site :$20. Claim_Type :$40. Item_Category :$30.
	      Close_Amount :8. Disposition :$30. StateName :$25. State :$2.
	      County :$20. City :$25.;
	format Date_Received date9. Incident_Date date9.;
datalines;
2002-0001,01/15/2002,01/10/2002,ATL,Hartsfield-Jackson Atlanta,Delta Air Lines,Checked Baggage,Passenger Property Loss,Personal Possessions,150.00,Closed:Settled,Georgia,GA,Fulton,Atlanta
2002-0002,02/20/2002,02/18/2002,LAX,Los Angeles International,United Airlines,Checkpoint,Passenger Property Loss,Electronics,300.00,Closed:Denied,California,ca,Los Angeles,Los Angeles
2002-0003,03/05/2002,03/03/2002,ORD,O'Hare International,American Airlines,Checked Baggage,Property Damage/Loss,Clothing,75.00,Closed:Settled,illinois,IL,Cook,Chicago
2002-0004,04/12/2002,04/10/2002,JFK,John F Kennedy International,JetBlue,Checkpoint,Passenger Property Loss/Theft,Jewelry/Watches,500.00,Canceled: Claim,new york,NY,Queens,New York
2002-0005,05/20/2002,05/19/2002,DFW,Dallas/Fort Worth International,Southwest Airlines,Checked Baggage,Passenger Property Loss,Luggage,200.00,Closed:Settled,Texas,TX,Tarrant,Dallas
2002-0006,06/10/2002,07/01/2002,,,,,-,,0.00,,,,
2002-0007,07/01/2002,07/05/2002,,Not-specified,,,,-,,Contractor Claim Settled,,,
2003-0001,01/08/2003,01/05/2003,BOS,Boston Logan International,American Airlines,Checkpoint,Passenger Property Loss,Electronics,450.00,Closed:Settled,Massachusetts,MA,Suffolk,Boston
2003-0002,02/14/2003,02/12/2003,MIA,Miami International,American Airlines,Checked Baggage,Property Damage/Loss,Clothing,100.00,Closed:Denied,Florida,FL,Miami-Dade,Miami
2003-0003,03/22/2003,03/20/2003,SEA,Seattle-Tacoma International,Alaska Airlines,Checkpoint,Passenger Property Loss,Personal Possessions,250.00,Closed:Settled,washington,WA,King,Seattle
2004-0001,06/10/2004,06/08/2004,ATL,Hartsfield-Jackson Atlanta,Delta Air Lines,Checked Baggage,Passenger Property Loss,Luggage,125.00,Closed:Settled,Georgia,GA,Fulton,Atlanta
2004-0002,07/20/2004,07/18/2004,LAX,Los Angeles International,Southwest Airlines,Checkpoint,Passenger Property Loss,Electronics,350.00,Closed:Settled,California,CA,Los Angeles,Los Angeles
2005-0001,03/10/2005,03/08/2005,ORD,O'Hare International,American Airlines,Checkpoint,Passenger Property Loss,Electronics,425.00,Closed:Settled,Illinois,IL,Cook,Chicago
2005-0002,04/22/2005,04/20/2005,DFW,Dallas/Fort Worth International,American Airlines,Checked Baggage,Passenger Property Loss,Luggage,195.00,Closed:Settled,Texas,TX,Tarrant,Dallas
2005-0003,09/05/2005,.,MSY,Louis Armstrong New Orleans,,Checked Baggage,Passenger Property Loss,Clothing,.,.,Louisiana,LA,Orleans,New Orleans
;
run;

/* Remove completely duplicate records */
proc sort data=tsa_claims nodupkey out=tsa_claims_nodup;
	by _all_;
run;

/* Prepare Data: data manipulations to clean data */
/* and create a data set ready for analysis. */
data tsa_claims_clean;
	set tsa_claims_nodup;

	/* County and City are dropped from the table, dates are formatted. */
	/* A new column Date_issues is created to categorize date issues. */
	drop County City;
	format Incident_date date9. Date_received date9. close_amount dollar10.2;
	length Date_issues $40;

	/* All the columns are given a Permanent Label for reporting purposes. */
	label Airport_Code="Airport Code" Airport_Name="Airport Name"
		Claim_Number="Claim Number" Claim_Site="Claim Site"
		Claim_Type="Claim Type" Close_Amount="Close Amount"
		Date_Received="Date Received" Incident_Date="Incident Date"
		Item_Category="Item Category" StateName="State Name"
		Date_issues="Date Issues";

	/* State is changed to UPPERCASE and StateName to ProperCase */
	State=upcase(State);
	StateName=propcase(StateName);

	/* Fix inconsistencies in the Disposition column */
	if index(Disposition, "Canceled") then
		Disposition="Closed:Canceled";

	if index(Disposition, "Contractor Claim") then
		Disposition="Closed:Contractor Claim";

	/* Replace missing values with sentinel strings */
	if airport_code=" " then
		airport_code="nil";

	if airport_name=" " then
		airport_name="Not-Specified";

	if StateName=" " then
		do; StateName="Nil";
			State="na";
		end;

	/* Remove slash from claim_type where two types are given */
	if index(claim_type, "/")~=0 then
		claim_type=substr(claim_type, 1, index(claim_type, "/")-1);

	/* Replace missing/dash values with 'Unknown' */
	if claim_type=" " or claim_type="-" then
		claim_type="Unknown";

	if claim_site=" " or claim_site="-" then
		claim_site="Unknown";

	if disposition=" " or disposition="-" then
		disposition="Unknown";

	/* Categorize date issues */
	if incident_date=. or date_received=. then
		Date_issues="Needs Review: Missing Value";
	else if Incident_date > Date_received then
		Date_Issues="Needs Review: Incident after received";
	else if date_received < "01JAN2002"d or date_received >="01JAN2018"d or
		incident_date < "01JAN2002"d or incident_date >="01JAN2018"d then
			Date_issues="Needs Review: Out of Range";
	else
		Date_issues="No Review";
run;

/* Sort final dataset by Incident date */
proc sort data=tsa_claims_clean out=Group4_MBAN5120MidTerm;
	by Incident_Date;
run;

/* Verify the cleaned dataset */
title "Cleaned TSA Claims Data";
proc print data=Group4_MBAN5120MidTerm (obs=10);
run;

title "Date Issue Summary";
proc freq data=Group4_MBAN5120MidTerm;
	tables Date_Issues;
run;

title;
