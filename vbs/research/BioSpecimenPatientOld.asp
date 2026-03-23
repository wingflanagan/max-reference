<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">

<SCRIPT LANGUAGE="JavaScript">
function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="")
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		} 
		
		function formvalidation(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtConsentDate1,"The Consent Date is empty")==false) {txtConsentDate1.focus(); return false;};
		if (emptyvalidation(txtPtIDNumber,"The Patient ID Number is empty")==false) {txtPtIDNumber.focus(); return false;};
		}
		} 
		

// The following functions were written by Tom Wittbrodt
// Copyright (c) 1998, 1999 Tom Wittbrodt
// License is granted if and only if this entire 
// copyright notice is included. 
function validate_date(date_field, desc) {
        if (!date_field.value)  
                return true;
        var in_date = stripCharString(date_field.value," ");
        in_date = in_date.toUpperCase();
        var date_is_bad = 0;  
        if (!allowInString(in_date,"/0123456789T+-"))
                date_is_bad = 1; // invalid characters in date
        if (!date_is_bad) { 
                var has_rdi = 0;
                if (in_date.indexOf("T") >= 0){ 
                        has_rdi = 1;
                }
                if (!date_is_bad && has_rdi && (in_date.indexOf("T") != 0)) { 
                        date_is_bad = 2; // relative date index character is not in first position
                }
                if (!date_is_bad && has_rdi && (in_date.length == 1)) { 
                        var d = new Date();
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month; 
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date; 
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);		
                        has_rdi = 0; // date doesn't have rdi char anymore (will also cause failure of add'l rdi checks, which is a good thing)
                }
                if (!date_is_bad && has_rdi && (in_date.length > 1) && !(in_date.charAt(1) == "+" || in_date.charAt(1) == "-")) {
                        date_is_bad = 3; // length of rdi string is greater than 1 but second char is not "+" or "-"
                }
                if (!date_is_bad && has_rdi && isNaN(parseInt(in_date.substring(2,in_date.length),10))) {
                        date_is_bad = 4; // rdi value is not a number
                }
                if (!date_is_bad && has_rdi && (parseInt(in_date.substring(2,in_date.length),10) < 0)) {
                        date_is_bad = 5; // rdi value is not a positive integer
                }
                if (!date_is_bad && has_rdi) {
                        var d = new Date();
                        ms = d.getTime();
                        offset = parseInt(in_date.substring(2,in_date.length),10);
                        if(in_date.charAt(1) == "+") {
                                ms += (86400000 * offset);
                        } else {
                                ms -= (86400000 * offset);
                        }
                        d.setTime(ms);
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month; 
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date; 
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);	
                        has_rdi = 0;
                }
        } 
        if (!date_is_bad) {
                var date_pieces = new Array();
                date_pieces = in_date.split("/");
                if (date_pieces.length == 2) {
                        var d = new Date();
                        in_date = in_date + "/" + get_full_year(d);
                        date_pieces = in_date.split("/");
                }
                if (date_pieces.length != 3 || parseInt(date_pieces[0],10) < 1 || parseInt(date_pieces[0],10) > 12 
                                || parseInt(date_pieces[1],10) < 1 || parseInt(date_pieces[1],10) > 31 
                                || (date_pieces[2].length != 2 && date_pieces[2].length != 4)) {
                        date_is_bad = 6;  // date is not in format of m[m]/d[d]/yy[yy]
                }
        }
        if (date_is_bad) {
                alert(desc + " must be in the format of mm/dd/yy, mm/dd/yyyy, t, t+n or t-n.");
                date_field.focus();
                return (false);
        }
        
        var ms = Date.parse(in_date);
        var d = new Date();
        d.setTime(ms);
		var return_date = d.toLocaleString();
		var return_month = parseInt(d.getMonth() + 1).toString();
		return_month = (return_month.length==1 ? "0" : "") + return_month; 
		var return_date =  parseInt(d.getDate()).toString();
		return_date = (return_date.length==1 ? "0" : "") + return_date; 
        return_date = return_month + "/" + return_date + "/" + get_full_year(d);
        date_field.value = return_date;
        return true;
}       // normalize the year to yyyy
function get_full_year(d) {
		var y = ""
		if (d.getFullYear() != null)
		{
			y = d.getFullYear();
			if (y < 1970) y+= 100;		
		} else
		{	
	        y = d.getYear();
	        if (y > 69  && y < 100) y += 1900;
	        if (y < 1000) y += 2000;
		}
        return y;
}
// The following functions were written by Gordon McComb
// More information can be found here: http://www.javaworld.com/javaworld/jw-02-1997/jw-02-javascript.html
function stripCharString (InString, CharString)  {
        var OutString="";
   for (var Count=0; Count < InString.length; Count++)  {
        var TempChar=InString.substring (Count, Count+1);
      var Strip = false;
      for (var Countx = 0; Countx < CharString.length; Countx++) {
        var StripThis = CharString.substring(Countx, Countx+1)
         if (TempChar == StripThis) {
                Strip = true;
            break;
         }
      }
      if (!Strip)
        OutString=OutString+TempChar;
   }
        return (OutString);
}
function allowInString (InString, RefString)  {
        if(InString.length==0) return (false);
        for (var Count=0; Count < InString.length; Count++)  {
        var TempChar= InString.substring (Count, Count+1);
      if (RefString.indexOf (TempChar, 0)==-1)  
        return (false);
   }
   return (true);
}

<!-- Original:  Nannette Thacker -->
<!-- http://www.shiningstar.net -->
<!-- Begin
function checkNumeric(objName,minval, maxval,comma,period,hyphen)
{
	var numberfield = objName;
	if (chkNumeric(objName,minval,maxval,comma,period,hyphen) == false)
	{
		numberfield.select();
		numberfield.focus();
		return false;
	}
	else
	{
		return true;
	}
}

function chkNumeric(objName,minval,maxval,comma,period,hyphen)
{
// only allow 0-9 be entered, plus any values passed
// (can be in any order, and don't have to be comma, period, or hyphen)
// if all numbers allow commas, periods, hyphens or whatever,
// just hard code it here and take out the passed parameters
var checkOK = "0123456789" + comma + period + hyphen;
var checkStr = objName;
var allValid = true;
var decPoints = 0;
var allNum = "";

for (i = 0;  i < checkStr.value.length;  i++)
{
ch = checkStr.value.charAt(i);
for (j = 0;  j < checkOK.length;  j++)
if (ch == checkOK.charAt(j))
break;
if (j == checkOK.length)
{
allValid = false;
break;
}
if (ch != ",")
allNum += ch;
}
if (!allValid)
{	
alertsay = "Please enter only these values \""
alertsay = alertsay + checkOK + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}

// set the minimum and maximum
var chkVal = allNum;
var prsVal = parseInt(allNum);
if (chkVal != "" && !(prsVal >= minval && prsVal <= maxval))
{
alertsay = "Please enter a value greater than or "
alertsay = alertsay + "equal to \"" + minval + "\" and less than or "
alertsay = alertsay + "equal to \"" + maxval + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}
}
//  End -->


</SCRIPT>

	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			
					<%		
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim onlyNumber
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim objCmd5
					Dim objParm
					Dim objParm1
					Dim oRS1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim MAXPatientNIDANumber
					Dim MAXSpecimenNumber
					
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
									
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")				
					

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
			
			
					
            
                    Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")
					
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					
					Set objRS2 = objCmd2.Execute
            

					
				%>	
			<tr>
				
				<td valign="top" width="597">
					
					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>	
					<hr color="#191995">
				<%'Verify user access rights	
					Dim BioRS
					Dim BioAccess
					Set BioRS=Server.CreateObject("ADODB.recordset")
					Set BioRS = oConn.Execute("SELECT * FROM max_adm.BioRepositoryAccess WHERE UserLogin = '" &Session("user_id")& "'")	
					
					If BioRS.EOF then
					BioAccess=False
					Else
					BioAccess= BioRS("BioFullAccess")	
					End IF

					BioRS.Close
					Set BioRS=Nothing	


		If BioAccess then


' *******************************************************************************************************
' * Step1: Display the Specimen data for authorized users
' *******************************************************************************************************
			
				If Request.Form("Action") = "Add" Then

					adCmdText = 1
					'Start building the SQL string
					strInsert = "Insert into max_adm.BioSpecimenConsent (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "
					
					strInsert = strInsert & ", HospitalNum"
					strValues = strValues &", '" & Cstr(objRS2("HospitalNum"))&"' "
					
					strInsert = strInsert & ", PtIDNumber"
					strValues = strValues &", '" & Cstr(Request.Form("txtPtIDNumber"))&"' "
					
					strInsert = strInsert & ", ProspectBlood"
					strValues = strValues &", '" & Cstr(Request.Form("txtProspectBlood"))&"' "

                    strInsert = strInsert & ", ProspectStool"
					strValues = strValues &", '" & Cstr(Request.Form("txtProspectStool"))&"' "

					strInsert = strInsert & ", ProspectUrine"
					strValues = strValues &", '" & Cstr(Request.Form("txtProspectUrine"))&"' "

					strInsert = strInsert & ", ExcessSpecimen"
					strValues = strValues &", '" & Cstr(Request.Form("txtExcessSpecimen"))&"' "
					
					strInsert = strInsert & ", RespiratorySample"
					strValues = strValues &", '" & Cstr(Request.Form("txtRespiratorySample"))&"' "
					
					strInsert = strInsert & ", GeneticTesting"
					strValues = strValues &", '" & Cstr(Request.Form("txtGeneticTesting"))&"' "
					
					If len(Request.Form("txtConsentDate1"))>0 then
					strInsert = strInsert & ", ConsentDate1"
					strValues = strValues &", '" & Cstr(Request.Form("txtConsentDate1"))&"' "
					End If

                    If len(Request.Form("txtConsentDate2"))>0 then
					strInsert = strInsert & ", ConsentDate2"
					strValues = strValues &", '" & Cstr(Request.Form("txtConsentDate2"))&"' "
					End If
					
					If len(Request.Form("txtConsentDate3"))>0 then
					strInsert = strInsert & ", ConsentDate3"
					strValues = strValues &", '" & Cstr(Request.Form("txtConsentDate3"))&"' "
					End If
					
					If len(Request.Form("txtConsentDate4"))>0 then
					strInsert = strInsert & ", ConsentDate4"
					strValues = strValues &", '" & Cstr(Request.Form("txtConsentDate4"))&"' "
					End If 
					
					If len(Request.Form("txtWithdrewDate"))>0 then
					strInsert = strInsert & ", WithdrewDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtWithdrewDate"))&"' "
					End If
					
					strInsert = strInsert & ", ConsentDoneBy"
					strValues = strValues &", '" & Cstr(Request.Form("txtConsentDoneBy"))&"' "   
				
					If Len(Request.Form("txtKPLRefID"))>0 then
					strInsert = strInsert & ", KidneyReferralID"
					strValues = strValues &", '" & Cstr(Request.Form("txtKPLRefID"))&"' "
					End If
					
					If Len(Request.Form("txtLungRefID"))>0 then
					strInsert = strInsert & ", LungReferralID"
					strValues = strValues &", '" & Cstr(Request.Form("txtLungRefID"))&"' "
					End If
					
					If Len(Request.Form("txtHeartRefID"))>0 then
					strInsert = strInsert & ", HeartReferralID"
					strValues = strValues &", '" & Cstr(Request.Form("txtHeartRefID"))&"' "
					End If

					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtComment")))&"' "

					strInsert = strInsert & ", Created"
					strValues = strValues &", '" &  Cstr(Date) &"' "
		
					strInsert = strInsert & ", Creator"
					strValues = strValues &", '" &Session("user_id")& "' "

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					Dim maxnumID
					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(ConsentID) AS maxnum FROM ResearchConsent"
					Set objRS1 = oConn.Execute(strSQL)
					maxnumID = objRS1("maxnum").Value

					'Close and dereference database objects
					Set objCmd = Nothing
					objRS1.Close
					Set objRS1=Nothing
					
			End If		
				
				
				
			If Request.Form("Action") = "Update" Then

					

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE max_adm.BioSpecimenConsent SET "

					'Add the value to the SQL string
					strSQL = strSQL & "ConsentDate1 = '" &Cstr(Request.Form("txtConsentDate1")) & "'"
					If Len(Request.Form("txtConsentDate2"))>0 then
					strSQL = strSQL & ", ConsentDate2 = '" &Cstr(Request.Form("txtConsentDate2")) & "'"
					else
					strSQL = strSQL & ", ConsentDate2 = Null"
					End If
					If Len(Request.Form("txtConsentDate3"))>0 then
					strSQL = strSQL & ", ConsentDate3 = '" &Cstr(Request.Form("txtConsentDate3")) & "'"
					else
					strSQL = strSQL & ", ConsentDate3 = Null"
					End If
					If Len(Request.Form("txtConsentDate4"))>0 then
					strSQL = strSQL & ", ConsentDate4 = '" &Cstr(Request.Form("txtConsentDate4")) & "'"
					else
					strSQL = strSQL & ", ConsentDate4 = Null"
					End If
					
					If Len(Request.Form("txtWithdrewDate"))>0 then
					strSQL = strSQL & ", WithdrewDate = '" &Cstr(Request.Form("txtWithdrewDate")) & "'"
					else
					strSQL = strSQL & ", WithdrewDate = Null"
					End If
					
					strSQL = strSQL & ", KidneyReferralID = '"& Cstr(Request.Form("txtKPLRefID")) & "'"
					strSQL = strSQL & ", LungReferralID = '"& Cstr(Request.Form("txtLungRefID")) & "'"
					strSQL = strSQL & ", HeartReferralID = '"& Cstr(Request.Form("txtHeartRefID")) & "'"
					
					strSQL = strSQL & ", ConsentDoneBy = '" &Cstr(Request.Form("txtConsentDoneBy")) & "'"
					
					strSQL = strSQL & ", ProspectBlood = '" &Cstr(Request.Form("txtProspectBlood")) & "'"
					strSQL = strSQL & ", ProspectStool = '"& Cstr(Request.Form("txtProspectStool")) & "'"
					strSQL = strSQL & ", ProspectUrine = '"& Cstr(Request.Form("txtProspectUrine")) & "'"
					strSQL = strSQL & ", ExcessSpecimen = '"& Cstr(Request.Form("txtExcessSpecimen")) & "'"
					strSQL = strSQL & ", RespiratorySample = '"& Cstr(Request.Form("txtRespiratorySample")) & "'"
					strSQL = strSQL & ", GeneticTesting = '"& Cstr(Request.Form("txtGeneticTesting")) & "'"
										
					strSQL = strSQL & ", Comment = '"& Cstr(newstr(Request.Form("txtComment"))) & "'"
					
					'Set the Where clause
					strSQL = strSQL & " Where (ConsentID =" &Request.Form("txtConsentID")&" ) "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from max_adm.BioSpecimenSample Where ConsentID =" &Request.Form("txtConsentID")&" ", oConn,1,3

					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE max_adm.BioSpecimenSample SET "

						'Add the value to the SQL string
						strSQL = strSQL & " PtIDNumber = '"& Cstr(objRS1("PtIDNumber"))&"'"
                        strSQL = strSQL & ", BarcodeNumber = '"& Cstr(Request.Form("txtBarcodeNumber"&objRS1("BioSID")))&"'"
                        strSQL = strSQL & ", SampleType = '"& Cstr(Request.Form("txtSampleType"&objRS1("BioSID")))&"'"
						strSQL = strSQL & ", SampleLabel = '"& Cstr(Request.Form("txtSampleLabel"&objRS1("BioSID")))&"'"
						strSQL = strSQL & ", VisitType = '"& Cstr(Request.Form("txtVisitType"&objRS1("BioSID")))&"'"
						
						If Len(Request.Form("txtDatePickedUp"&objRS1("BioSID")))=0 Then
							strSQL = strSQL & ", DatePickedUp = Null"
						Else
							strSQL = strSQL & ", DatePickedUp = '"& Cstr(Request.Form("txtDatePickedUp"&objRS1("BioSID")))&"'"
						End If
						
						If Len(Request.Form("txtTimePickedUp"&objRS1("BioSID")))=0 Then
							strSQL = strSQL & ", TimePickedUp = Null"
						Else
							strSQL = strSQL & ", TimePickedUp = '"& Cstr(Request.Form("txtTimePickedUp"&objRS1("BioSID")))&"'"
						End If
						
						If Len(Request.Form("txtDateCollected"&objRS1("BioSID")))=0 Then
							strSQL = strSQL & ", DateCollected = Null"
						Else
							strSQL = strSQL & ", DateCollected = '"& Cstr(Request.Form("txtDateCollected"&objRS1("BioSID")))&"'"
						End If
						
						If Len(Request.Form("txtTimeCollected"&objRS1("BioSID")))=0 Then
							strSQL = strSQL & ", TimeCollected = Null"
						Else
							strSQL = strSQL & ", TimeCollected = '"& Cstr(Request.Form("txtTimeCollected"&objRS1("BioSID")))&"'"
						End If
						
						
						If Len(Request.Form("txtDateFrozen"&objRS1("BioSID")))=0 Then
							strSQL = strSQL & ", DateFrozen = Null"
						Else
							strSQL = strSQL & ", DateFrozen = '"& Cstr(Request.Form("txtDateFrozen"&objRS1("BioSID")))&"'"
						End If
						
						If Len(Request.Form("txtTimeFrozen"&objRS1("BioSID")))=0 Then
							strSQL = strSQL & ", TimeFrozen = Null"
						Else
							strSQL = strSQL & ", TimeFrozen = '"& Cstr(Request.Form("txtTimeFrozen"&objRS1("BioSID")))&"'"
						End If
						
						strSQL = strSQL & ", StorageSolution = '"& Cstr(Request.Form("txtStorageSolution"&objRS1("BioSID")))&"'"
                        strSQL = strSQL & ", FreezerLocation = '"& Cstr(Request.Form("txtFreezerLocation"&objRS1("BioSID")))&"'"
                        strSQL = strSQL & ", SNote = '"& Cstr(newstr(Request.Form("txtSNote"&objRS1("BioSID"))))&"'"
                        If Len(Request.Form("txtShelfNumber"&objRS1("BioSID")))=0 Then
							strSQL = strSQL & ", ShelfNumber = Null"
						Else	
                           strSQL = strSQL & ", ShelfNumber = '"& Cint(Request.Form("txtShelfNumber"&objRS1("BioSID")))&"'"
                        End If
                        
                        If Len(Request.Form("txtShelfColumn"&objRS1("BioSID")))=0 Then
							strSQL = strSQL & ", ShelfColumn = Null"
						Else   
                             strSQL = strSQL & ", ShelfColumn = '"& Cint(Request.Form("txtShelfColumn"&objRS1("BioSID")))&"'"
                        End If
                             
                        If Len(Request.Form("txtShelfRow"&objRS1("BioSID")))=0 Then
							strSQL = strSQL & ", ShelfRow = Null"
						Else
                             strSQL = strSQL & ", ShelfRow = '"& Cint(Request.Form("txtShelfRow"&objRS1("BioSID")))&"'"
                        End If   
                        
                        If Len(Request.Form("txtBoxNumber"&objRS1("BioSID")))=0 Then
							strSQL = strSQL & ", BoxNumber = Null"
						Else  
                             strSQL = strSQL & ", BoxNumber = '"& Cint(Request.Form("txtBoxNumber"&objRS1("BioSID")))&"'"
                        End If     
                        
                        If Len(Request.Form("txtBoxColumn"&objRS1("BioSID")))=0 Then
							strSQL = strSQL & ", BoxColumn = Null"
						Else 
                              strSQL = strSQL & ", BoxColumn = '"& Cint(Request.Form("txtBoxColumn"&objRS1("BioSID")))&"'"
                        End If
                              
                        strSQL = strSQL & ", BoxRow = '"& Cstr(Request.Form("txtBoxRow"&objRS1("BioSID")))&"'"
                        
                        If Len(Request.Form("txtSentDate"&objRS1("BioSID")))=0 Then
							strSQL = strSQL & ", SentDate = Null"
							strSQL = strSQL & ", Available = '1'"
						Else
							strSQL = strSQL & ", SentDate = '"& Cstr(Request.Form("txtSentDate"&objRS1("BioSID")))&"'"
							strSQL = strSQL & ", Available = '0'"
						End If
						
						strSQL = strSQL & ", SentTo = '"& Cstr(newstr(Request.Form("txtSentTo"&objRS1("BioSID"))))&"'"
					
						'Set the Where clause
						strSQL = strSQL & " Where (BioSID =" & objRS1("BioSID")&") "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strSQL
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing


					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing

					If Len(Request.Form("txtNewBarcodeNumber"))>0 Then
						

						adCmdText = 1
						
						'Start building the SQL string
						strInsert = "Insert into max_adm.BioSpecimenSample (ConsentID, PtIDNumber"
						strValues = "Values (" &CStr(Request.Form("txtConsentID")) & ", '" &CStr(Request.Form("txtPtIDNumber")) & "' "

						strInsert = strInsert & ", BarcodeNumber"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewBarcodeNumber"))&"' "

						strInsert = strInsert & ", SampleType"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSampleType"))&"' "
						
						strInsert = strInsert & ", SampleLabel"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSampleLabel"))&"' "
						
						strInsert = strInsert & ", VisitType"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewVisitType"))&"' "

						
						If Len(Request.Form("txtNewDateCollected"))>0 Then
						strInsert = strInsert & ", DateCollected"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateCollected"))&"' "
						End If
						
						If Len(Request.Form("txtNewTimeCollected"))>0 Then
						strInsert = strInsert & ", TimeCollected"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeCollected"))&"' "
						End If
						
						If Len(Request.Form("txtNewDatePickedUp"))>0 Then
						strInsert = strInsert & ", DatePickedUp"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDatePickedUp"))&"' "
						End If
						
						If Len(Request.Form("txtNewTimePickedUp"))>0 Then
						strInsert = strInsert & ", TimePickedUp"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTimePickedUp"))&"' "
						End If
						
						If Len(Request.Form("txtNewDateFrozen"))>0 Then
						strInsert = strInsert & ", DateFrozen"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDateFrozen"))&"' "
						End If
						
						If Len(Request.Form("txtNewTimeFrozen"))>0 Then
						strInsert = strInsert & ", TimeFrozen"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTimeFrozen"))&"' "
						End If
						
						If Len(Request.Form("txtNewShelfNumber"))>0 Then
						strInsert = strInsert & ", ShelfNumber"
						strValues = strValues &", '" & Cint(Request.Form("txtNewShelfNumber"))&"' "
						End If
						
						If Len(Request.Form("txtNewShelfColumn"))>0 Then
						strInsert = strInsert & ", ShelfColumn"
						strValues = strValues &", '" & Cint(Request.Form("txtNewShelfColumn"))&"' "
						End If
						
						If Len(Request.Form("txtNewShelfRow"))>0 Then
						strInsert = strInsert & ", ShelfRow"
						strValues = strValues &", '" & Cint(Request.Form("txtNewShelfRow"))&"' "
						End If
						
						If Len(Request.Form("txtNewBoxNumber"))>0 Then
						strInsert = strInsert & ", BoxNumber"
						strValues = strValues &", '" & Cint(Request.Form("txtNewBoxNumber"))&"' "
						End If
						
						If Len(Request.Form("txtNewBoxColumn"))>0 Then
						strInsert = strInsert & ", BoxColumn"
						strValues = strValues &", '" & Cint(Request.Form("txtNewBoxColumn"))&"' "
						End If
						
						strInsert = strInsert & ", StorageSolution"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewStorageSolution"))&"' "
						
						strInsert = strInsert & ", FreezerLocation"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFreezerLocation"))&"' "
						
						strInsert = strInsert & ", BoxRow"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewBoxRow"))&"' "
					
						
						If Len(Request.Form("txtNewSentDate"))>0 Then
						strInsert = strInsert & ", SentDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSentDate"))&"' "
						strInsert = strInsert & ", Available"
						strValues = strValues &", '0' "
						
						Else
						strInsert = strInsert & ", Available"
						strValues = strValues &", '1' "
						
						End If
						
						strInsert = strInsert & ", SentTo"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewSentTo")))&"' "
						
						strInsert = strInsert & ", SNote"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewSNote")))&"' "

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
	
						'Close and dereference database objects
						Set objCmd = Nothing

					End If
				
		End If
		
		
%>
                <font face="Arial Black">Consent for Transplant Biospecimen Repository</font>

                <%Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from max_adm.BioSpecimenConsent where PatientID=" &objRS2("PatientID")&" ", Oconn, 1, 3
				%>
				
				<%if  objRS.EOF then %>
				        <form onsubmit="return formvalidation(this)" action="BioSpecimenPatient.asp?ID=<%=objRS2("PatientID")%>" method=post name=frmDisplay>
						<input type="hidden" name="Action" value="Add">	
						
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td ></td>
                            <td>              </td>
                        </tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb"><font face="Arial Black">Patient ID Number<font color="Red">*</font>:</td>
								<td><input type=text name="txtPtIDNumber"  size=10></td>  </tr>
						<tr></tr>
						<tr>
								<td width="12%"></td>
								<td width="38%" bgcolor="#dbdbdb">1. Agreed to prospective blood collection</td>
								<td width="50%"><input type=radio name=txtProspectBlood value=1 >Yes
										<input type=radio checked name=txtProspectBlood value=0 >No</td>
						</tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">2. Agreed to prospective stool collection</td>
								<td><input type=radio name=txtProspectStool value=1 >Yes
									<input type=radio checked name=txtProspectStool value=0 >No</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">3. Agreed to prospective urine collection</td>
								<td><input type=radio name=txtProspectUrine value=1 >Yes
									<input type=radio checked name=txtProspectUrine value=0 >No</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">4. Agreed to excess biospecimen collection</td>
								<td><input type=radio name=txtExcessSpecimen value=1 >Yes
									<input type=radio checked name=txtExcessSpecimen value=0 >No</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">5. Agreed to respiratory self-collection</td>
								<td><input type=radio name=txtRespiratorySample value=1 >Yes
									<input type=radio checked name=txtRespiratorySample value=0 >No</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">6. Agreed to genetic testing of specimen</td>
								<td><input type=radio name=txtGeneticTesting value=1 >Yes
									<input type=radio checked name=txtGeneticTesting value=0 >No</td> </tr>			
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">Consent Date<font color="Red">*</font>:</td>
								<td>1.<input type=text name=txtConsentDate1 onBlur="validate_date(this,'Consent Date')" maxlength=10 size=10>
								2.<input type=text name=txtConsentDate2 onBlur="validate_date(this,'Consent Date')" maxlength=10 size=10>
								3.<input type=text name=txtConsentDate3 onBlur="validate_date(this,'Consent Date')" maxlength=10 size=10>
								4.<input type=text name=txtConsentDate4 onBlur="validate_date(this,'Consent Date')" maxlength=10 size=10></td> 

						</tr>
                        <tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb" >Consent obtained by:</td>
								<td><input type=text name="txtConsentDoneBy"  size=63></td> 

						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Provide medical info from:</td>
							<td><%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &objRS2("PatientID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtKPLRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from WorkupLung where PatientID=" &objRS2("PatientID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtLungRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing
							%>
							</select>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from WorkupHeart where PatientID=" &objRS2("PatientID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtHeartRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing
							%>
							</select>
							</td>
						</tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">End of Enrollment Date:</td>
								<td><input type=text name=txtWithdrewDate onBlur="validate_date(this,'Withdrew Date')" maxlength=10 size=10>
								</td> 

						</tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb" colspan="2">Comment:
								<input type=text name="txtComment"  size=120></td> 

						</tr>

						</table>
						
						
						<hr>
				        <table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
							</form></td>
						
						</tr>
					</table>
						
						</form>
				<%else %>
					<form onsubmit="return formvalidation(this)" action="BioSpecimenPatient.asp?ID=<%=objRS2("PatientID")%>" method=post name=frmDisplay>
						<input type="hidden" name="Action" value="Update">	
					    <input type="hidden" name="txtConsentID" value="<%=objRS("ConsentID")%>">	

					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td ></td>
                            <td></td>
                        </tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb"><font face="Arial Black">Patient ID Number<font color="Red">*</font>: <%=objRS("PtIDNumber") %></td>
								<td><input type="hidden" name="txtPtIDNumber" value="<%=objRS("PtIDNumber")%>" ></td>  </tr>
						<tr></tr>
						
                        <tr>
								<td width="12%"></td>
								<td width="38%" bgcolor="#dbdbdb">1. Agreed to prospective blood collection</td>
								<td width="50%"><input type=radio name=txtProspectBlood value=1 <% If objRS("ProspectBlood")="True" Then Response.Write "CHECKED"%>>Yes
										<input type=radio checked name=txtProspectBlood value=0 <% If objRS("ProspectBlood")="False" Then Response.Write "CHECKED"%>>No</td>
						</tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">2. Agreed to prospective stool collection</td>
								<td><input type=radio name=txtProspectStool value=1 <% If objRS("ProspectStool")="True" Then Response.Write "CHECKED"%>>Yes
									<input type=radio checked name=txtProspectStool value=0 <% If objRS("ProspectStool")="False" Then Response.Write "CHECKED"%>>No</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">3. Agreed to prospective urine collection</td>
								<td><input type=radio name=txtProspectUrine value=1 <% If objRS("ProspectUrine")="True" Then Response.Write "CHECKED"%>>Yes
									<input type=radio checked name=txtProspectUrine value=0 <% If objRS("ProspectUrine")="False" Then Response.Write "CHECKED"%>>No</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">4. Agreed to excess biospecimen collection</td>
								<td><input type=radio name=txtExcessSpecimen value=1 <% If objRS("ExcessSpecimen")="True" Then Response.Write "CHECKED"%>>Yes
									<input type=radio checked name=txtExcessSpecimen value=0 <% If objRS("ExcessSpecimen")="False" Then Response.Write "CHECKED"%>>No</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">5. Agreed to respiratory self-collection</td>
								<td><input type=radio name=txtRespiratorySample value=1 <% If objRS("RespiratorySample")="True" Then Response.Write "CHECKED"%>>Yes
									<input type=radio checked name=txtRespiratorySample value=0 <% If objRS("RespiratorySample")="False" Then Response.Write "CHECKED"%>>No</td> </tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">6. Agreed to genetic testing of specimen</td>
								<td><input type=radio name=txtGeneticTesting value=1 <% If objRS("GeneticTesting")="True" Then Response.Write "CHECKED"%>>Yes
									<input type=radio checked name=txtGeneticTesting value=0 <% If objRS("GeneticTesting")="False" Then Response.Write "CHECKED"%> >No</td> </tr>			
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">Consent Date<font color="Red">*</font>:</td>
								<td>1.<input type=text name=txtConsentDate1 onBlur="validate_date(this,'Consent Date')" value="<%=objRS("ConsentDate1")%>" maxlength=10 size=10>
								2.<input type=text name=txtConsentDate2 onBlur="validate_date(this,'Consent Date')" value="<%=objRS("ConsentDate2")%>" maxlength=10 size=10>
								3.<input type=text name=txtConsentDate3 onBlur="validate_date(this,'Consent Date')" value="<%=objRS("ConsentDate3")%>" maxlength=10 size=10>
								4.<input type=text name=txtConsentDate4 onBlur="validate_date(this,'Consent Date')" value="<%=objRS("ConsentDate4")%>" maxlength=10 size=10></td> 

						</tr>
                        <tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb" >Consent obtained by:</td>
								<td><input type=text name="txtConsentDoneBy" value="<%=objRS("ConsentDoneBy")%>"  size=20></td> 

						</tr>
						<tr></tr>
						
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Provide medical info from:</td>
							<td><%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &objRS2("PatientID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtKPLRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" <% If objRS("KidneyReferralID")=objRS4("ReferralID") Then Response.Write "Selected"%>>
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from WorkupLung where PatientID=" &objRS2("PatientID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtLungRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" <% If objRS("LungReferralID")=objRS4("ReferralID") Then Response.Write "Selected"%>>
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from WorkupHeart where PatientID=" &objRS2("PatientID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtHeartRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" <% If objRS("HeartReferralID")=objRS4("ReferralID") Then Response.Write "Selected"%>>
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							</td>
						</tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">End of Enrollment Date:</td>
								<td><input type=text name=txtWithdrewDate onBlur="validate_date(this,'Withdrew Date')" value="<%=objRS("WithdrewDate")%>" maxlength=10 size=10>
								</td> 

						</tr>
						<tr></tr>
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb" colspan="2" >Comment:
								<input type=text name=txtComment size=120 value="<%=objRS("Comment")%>"></td> 

						</tr>

						</table>
					
					<hr>	
					
					<%
					strSQL4 = "Select * from max_adm.BioSpecimenSample Where ConsentID =" & objRS("ConsentID") &" order by BarcodeNumber desc "
					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					objRS4.Open strSQL4, Oconn, 1, 3

					%>

					
					<font face="Arial Black">Specimen collected</font>
					<br><input type=submit name=btnSubmit value="Save">
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
				
					
							<tr><td bgcolor="#dbdbdb" width="15%" align="center">Barcode# <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="15%" align="center">Type <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="15%" align="center">Sample Label</td>
								<td bgcolor="#dbdbdb" width="15%" align="center">Study Visit</td>
								<td bgcolor="#dbdbdb" width="25%" align="center">Date/Time collected</td>
								<td bgcolor="#dbdbdb" width="25%" align="center">Date/Time picked-up</td>
								<td bgcolor="#dbdbdb" width="25%" align="center">Date/Time frozen</td>
							</tr>
							<tr><td><input type=text name="txtNewBarcodeNumber" maxlength=50 size=10></td>
							    <td align="center"><Select name="txtNewSampleType">
											<Option>
											<Option>PAX DNA
											<Option>PAX RNA
											<Option>PBMC
											<Option>Plasma
											<Option>Serum
											<Option>Urine
										</Select></td>
								<td align="center"><input type=text name="txtNewSampleLabel" maxlength=50 size=10></td>		
								<td align="center"><Select name="txtNewVisitType">
											<Option>
											<Option>Baseline
											<Option>3 months
											<Option>6 months
											<Option>12 months
											<Option>18 months
											<Option>24 months
											<Option>30 months
											<Option>36 months
											<Option>42 months
											<Option>48 months
											<Option>54 months
											<Option>60 months
											<Option>Annually (+6yrs)
											</Select></td>
								<td align="center"><input type=text name="txtNewDateCollected" onBlur="validate_date(this,'Collect Date')" maxlength=10 size=10 >
								                   <input type=text name="txtNewTimeCollected" maxlength=10 size=5 >AM/PM</td>
								
								<td align="center"><input type=text name="txtNewDatePickedUp" onBlur="validate_date(this,'Date Picked Up')" maxlength=10 size=10 >
								                   <input type=text name="txtNewTimePickedUp" maxlength=10 size=5 >AM/PM</td>	
								                   
								<td align="center"><input type=text name="txtNewDateFrozen" onBlur="validate_date(this,'Frozen Date')" maxlength=10 size=10 >
								                   <input type=text name="txtNewTimeFrozen" maxlength=10 size=5 >AM/PM</td>                   
							</tr>
							<tr><td align="center"></td>
								<td bgcolor="#dbdbdb"  align="center">Stored in</td>
								<td bgcolor="#dbdbdb"  align="center">Room/Freezer</td>
								<td bgcolor="#dbdbdb" colspan="2" align="center">Location</td>
								<td bgcolor="#dbdbdb"  align="center">Date Removed/Sent</td>
								<td bgcolor="#dbdbdb" align="center">Sent To</td>
								
							</tr>
							<tr><td></td>
								<td align="center"><select name="txtNewStorageSolution">
											<Option>
											<Option>Freezing Sol.
											<Option>Neat
											<Option>RNAlater
											<Option>Supernatan
										</Select></td>
								<td align="center"><input type=text name="txtNewFreezerLocation" maxlength=50 size=12></td>		
								<td align="center" colspan="2">
							    	Shelf#<input type=text name="txtNewShelfNumber" maxlength=4 size=1>
									Column<input type=text name="txtNewShelfColumn" maxlength=4 size=1>
									Row<input type=text name="txtNewShelfRow" maxlength=4 size=1>
								    <br />
								    Box#<input type=text name="txtNewBoxNumber" maxlength=4 size=1>
								    Column<select name="txtNewBoxColumn" >
											<Option>
											<Option>1
											<Option>2
											<Option>3
											<Option>4
											<Option>5
											<Option>6
											<Option>7
											<Option>8
											<Option>9
									</Select>
									Row<select name="txtNewBoxRow" >
											<Option>
											<Option>A
											<Option>B
											<Option>C
											<Option>D
											<Option>E
											<Option>F
											<Option>G
											<Option>H
											<Option>I
									</Select>
									</td>
							
								<td align="center"><input type=text name="txtNewSentDate" onBlur="validate_date(this,'Sent Date')" maxlength=10 size=10 ></td>
								<td align="center"><input type=text name="txtNewSentTo" maxlength=500 size=28></td>
						
							</tr>
							<tr><td align="center"></td>
							    <td bgcolor="#dbdbdb" colspan="6" >Specimen Notes</td>
							</tr>
							<tr><td align="center"></td>
							    <td colspan="6" align="center"><input type=text name="txtNewSNote" maxlength=500 size=150 ></td>
							</tr>
							
							
							<%Do While not objRS4.EOF%>
							<tr><td bgcolor="#dbdbdb" width="15%" align="center">Barcode# <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="15%" align="center">Type <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="15%" align="center">Sample Label</td>
								<td bgcolor="#dbdbdb" width="15%" align="center">Study Visit</td>
								<td bgcolor="#dbdbdb" width="25%" align="center">Date/Time collected</td>
								<td bgcolor="#dbdbdb" width="25%" align="center">Date/Time picked-up</td>
								<td bgcolor="#dbdbdb" width="25%" align="center">Date/Time frozen</td>
							</tr>
							<tr><td><input type=text name="txtBarcodeNumber<%=objRS4("BioSID")%>" value="<%=objRS4("BarcodeNumber")%>" maxlength=50 size=10></td>
							    <td align="center"><Select name="txtSampleType<%=objRS4("BioSID")%>">
											<Option <% If objRS4("SampleType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("SampleType")="PAX DNA" Then Response.Write "Selected"%>>PAX DNA
											<Option <% If objRS4("SampleType")="PAX RNA" Then Response.Write "Selected"%>>PAX RNA
											<Option <% If objRS4("SampleType")="PBMC" Then Response.Write "Selected"%>>PBMC
											<Option <% If objRS4("SampleType")="Plasma" Then Response.Write "Selected"%>>Plasma
											<Option <% If objRS4("SampleType")="Serum" Then Response.Write "Selected"%>>Serum
											<Option <% If objRS4("SampleType")="Urine" Then Response.Write "Selected"%>>Urine
										</Select></td>
								<td align="center"><input type=text name="txtSampleLabel<%=objRS4("BioSID")%>" value="<%=objRS4("SampleLabel")%>" maxlength=50 size=10></td>		
								<td align="center"><Select name="txtVisitType<%=objRS4("BioSID")%>">
											<Option <% If objRS4("VisitType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("VisitType")="Baseline" Then Response.Write "Selected"%>>Baseline
											<Option <% If objRS4("VisitType")="3 months" Then Response.Write "Selected"%>>3 months
											<Option <% If objRS4("VisitType")="6 months" Then Response.Write "Selected"%>>6 months
											<Option <% If objRS4("VisitType")="12 months" Then Response.Write "Selected"%>>12 months
											<Option <% If objRS4("VisitType")="18 months" Then Response.Write "Selected"%>>18 months
											<Option <% If objRS4("VisitType")="24 months" Then Response.Write "Selected"%>>24 months
											<Option <% If objRS4("VisitType")="30 months" Then Response.Write "Selected"%>>30 months
											<Option <% If objRS4("VisitType")="36 months" Then Response.Write "Selected"%>>36 months
											<Option <% If objRS4("VisitType")="42 months" Then Response.Write "Selected"%>>42 months
											<Option <% If objRS4("VisitType")="48 months" Then Response.Write "Selected"%>>48 months
											<Option <% If objRS4("VisitType")="54 months" Then Response.Write "Selected"%>>54 months
											<Option <% If objRS4("VisitType")="60 months" Then Response.Write "Selected"%>>60 months
											<Option <% If objRS4("VisitType")="Annually (+6yrs)" Then Response.Write "Selected"%>>Annually (+6yrs)
											</Select></td>
								<td align="center"><input type=text name="txtDateCollected<%=objRS4("BioSID")%>"  value="<%=objRS4("DateCollected")%>" onBlur="validate_date(this,'Collect Date')" maxlength=10 size=10 >
								                   <input type=text name="txtTimeCollected<%=objRS4("BioSID")%>" value="<%=objRS4("TimeCollected")%>" maxlength=10 size=5 >AM/PM</td>
								
								<td align="center"><input type=text name="txtDatePickedUp<%=objRS4("BioSID")%>" value="<%=objRS4("DatePickedUp")%>" onBlur="validate_date(this,'Date Picked Up')" maxlength=10 size=10 >
								                   <input type=text name="txtTimePickedUp<%=objRS4("BioSID")%>" value="<%=objRS4("TimePickedUp")%>" maxlength=10 size=5 >AM/PM</td>	
								                   
								<td align="center"><input type=text name="txtDateFrozen<%=objRS4("BioSID")%>" value="<%=objRS4("DateFrozen")%>" onBlur="validate_date(this,'Frozen Date')" maxlength=10 size=10 >
								                   <input type=text name="txtTimeFrozen<%=objRS4("BioSID")%>" value="<%=objRS4("TimeFrozen")%>" maxlength=10 size=5 >AM/PM</td>                   
							</tr>
							<tr><td align="center"></td>
								<td bgcolor="#dbdbdb"  align="center">Stored in</td>
								<td bgcolor="#dbdbdb"  align="center">Room/Freezer</td>
								<td bgcolor="#dbdbdb" colspan="2" align="center">Location</td>
								<td bgcolor="#dbdbdb"  align="center">Date Removed/Sent</td>
								<td bgcolor="#dbdbdb" align="center">Sent To</td>
								
							</tr>
							<tr><td></td>
								<td align="center"><select name="txtStorageSolution<%=objRS4("BioSID")%>">
											<Option <% If objRS4("StorageSolution")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("StorageSolution")="Freezing Sol." Then Response.Write "Selected"%>>Freezing Sol.
											<Option <% If objRS4("StorageSolution")="Neat" Then Response.Write "Selected"%>>Neat
											<Option <% If objRS4("StorageSolution")="RNAlater" Then Response.Write "Selected"%>>RNAlater
											<Option <% If objRS4("StorageSolution")="Supernatan" Then Response.Write "Selected"%>>Supernatan
										</Select></td>
								<td align="center"><input type=text name="txtFreezerLocation<%=objRS4("BioSID")%>" value="<%=objRS4("FreezerLocation")%>" value= maxlength=50 size=12></td>		
								<td align="center" colspan="2">
							    	Shelf#<input type=text name="txtShelfNumber<%=objRS4("BioSID")%>" value="<%=objRS4("ShelfNumber")%>" maxlength=4 size=1>
									Column<input type=text name="txtShelfColumn<%=objRS4("BioSID")%>" value="<%=objRS4("ShelfColumn")%>" maxlength=4 size=1>
									Row<input type=text name="txtShelfRow<%=objRS4("BioSID")%>" value="<%=objRS4("ShelfRow")%>" maxlength=4 size=1>
								    <br />
								    Box#<input type=text name="txtBoxNumber<%=objRS4("BioSID")%>" value="<%=objRS4("BoxNumber")%>" maxlength=4 size=1>
								    Column<select name="txtBoxColumn<%=objRS4("BioSID")%>" >
											<Option <% If objRS4("BoxColumn")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("BoxColumn")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS4("BoxColumn")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS4("BoxColumn")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS4("BoxColumn")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS4("BoxColumn")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS4("BoxColumn")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS4("BoxColumn")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS4("BoxColumn")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS4("BoxColumn")="9" Then Response.Write "Selected"%>>9
									</Select>
									Row<select name="txtBoxRow<%=objRS4("BioSID")%>" >
											<Option <% If objRS4("BoxRow")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("BoxRow")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS4("BoxRow")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS4("BoxRow")="C" Then Response.Write "Selected"%>>C
											<Option <% If objRS4("BoxRow")="D" Then Response.Write "Selected"%>>D
											<Option <% If objRS4("BoxRow")="E" Then Response.Write "Selected"%>>E
											<Option <% If objRS4("BoxRow")="F" Then Response.Write "Selected"%>>F
											<Option <% If objRS4("BoxRow")="G" Then Response.Write "Selected"%>>G
											<Option <% If objRS4("BoxRow")="H" Then Response.Write "Selected"%>>H
											<Option <% If objRS4("BoxRow")="I" Then Response.Write "Selected"%>>I
									</Select>
									</td>
							
								<td align="center"><input type=text name="txtSentDate<%=objRS4("BioSID")%>" value="<%=objRS4("SentDate")%>" onBlur="validate_date(this,'Sent Date')" maxlength=10 size=10 ></td>
								<td align="center"><input type=text name="txtSentTo<%=objRS4("BioSID")%>" value="<%=objRS4("SentTo")%>" maxlength=500 size=28></td>
						
							</tr>
							<tr><td align="center"></td>
							    <td bgcolor="#dbdbdb" colspan="6" >Specimen Notes</td>
							</tr>
							<tr><td align="center"></td>
							    <td colspan="6" align="center"><input type=text name="txtSNote<%=objRS4("BioSID")%>" value="<%=objRS4("SNote")%>" maxlength=500 size=150 ></td>
							</tr>							

							<%objRS4.MoveNext
							Loop%>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						
						%>

					<hr>
				<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
							</form></td>
						
						</tr>
					</table>
					
			<%End If %>

					
					
						
				<%

					'Close and dereference database objects
										
					objRS.Close
					Set objRS = Nothing
				
				
			Else

' *******************************************************************************************************
' * Step2: Display the  message for unauthorized users 
' *******************************************************************************************************
					%>

					<Font color="red">You don't have IRB approval for the Transplant Biospecimen Repository. 
					<br>Contact the project director for authorization.</font>

			<%End IF%>

		
			
		
		<%objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing	
		Set objCmd2 = Nothing		
			
			
		
			
		oConn.Close
		Set oConn = Nothing
			%>	
					</p>
					
					</td>
			</tr>
		</table>
	</body>

</html>

