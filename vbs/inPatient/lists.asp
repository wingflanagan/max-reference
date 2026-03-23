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
		if (emptyvalidation(txtStartTreatDate,"The New Start Date is empty")==false) {txtStartTreatDate.focus(); return false;};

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


function PopulateDueDate(thisdate){
    var dropdown = document.getElementById("idNewDueWeeks");
    var field = document.getElementById("idNewDueDate");
    var d = new Date(thisdate);
    var y = d.getFullYear();
    if (dropdown.options[dropdown.selectedIndex].value == "4 weeks")
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 2;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "6 weeks")
    {
    var dd = d.getDate() + 14;
    var mm = d.getMonth() + 2;
    if (dd > 30){dd = dd-30;  mm++;}
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "12 weeks")
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 4;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "24 weeks")
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 7;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
 }

function ChangeDueDate(thisdate, id){
    var dropdown = document.getElementById('idDueWeeks'+id);
    var field = document.getElementById('idDueDate'+id);
    var d = new Date(thisdate);
    var y = d.getFullYear();
    if (dropdown.options[dropdown.selectedIndex].value == "4 weeks")
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 2;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "6 weeks")
    {
    var dd = d.getDate() + 14;
    var mm = d.getMonth() + 2;
    if (dd > 30){dd = dd-30;  mm++;}
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "12 weeks")
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 4;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "24 weeks")
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 7;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
 }

</SCRIPT>

	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>
				<td valign="top" width="597">

				<%'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objCmd
					Dim objCmd1
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim adCmdText
					Dim maxcollectdate
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim iReason
					Dim donorFlag
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim myMail
					Dim MRN
					Dim sql
					Dim conn_tatyana
					Dim mindRS


				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")

				Set conn_tatyana = Server.CreateObject("ADODB.Connection")
					conn_tatyana.Open Session("conn_mind")


				'Verify user access rights
					Dim UserRS
					Dim EmployRS
					Dim FullAccess
					FullAccess=0

					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					Set EmployRS=Server.CreateObject("ADODB.recordset")
					Set EmployRS = oConn.Execute("SELECT Job FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					If not EmployRS.EOF then
					    If EmployRS("Job")="MD" or EmployRS("Job")="Nurse" or EmployRS("Job")="Pharm" then
					    FullAccess= UserRS("FullAccess")
					    End If
					End If
					EmployRS.Close
					Set EmployRS = Nothing



				Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	            objRS4.Open "Select * from Employees Where EmployeeLogin='"&Session("user_id")&"' ", Oconn, 1, 3

				If Request.Form("Action") = "AddExisting" Then
						adCmdText = 1
						'Start building the SQL string

						strInsert = "Insert into InPatients (PatientID, Program, AdmitDate"
						strValues = "Values (" &CStr(Request.Form("cboPatientID")) & ", '" &CStr(Request.Form("txtProgram")) & "', '"& CStr(Request.Form("txtAdmitDate")) & "' "

						'Add the value if present
						If Len(Request.Form("txtReason"))>0 Then
						strInsert = strInsert & ", Reason"
						strValues = strValues &", '"&Cstr(Request.Form("txtReason"))&"' "
						End If

						If Len(Request.Form("txtIndication"))>0 Then
						strInsert = strInsert & ", Indication"
						strValues = strValues &", '"&Cstr(Request.Form("txtIndication"))&"' "
						End If

						If Len(Request.Form("cboUPIN"))>0 Then
						strInsert = strInsert & ", AdmitSurgeonUPIN"
						strValues = strValues &", '"&Cstr(Request.Form("cboUPIN"))&"' "
						End If


						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute

						Dim maxnumIP
						'Get autonumber field value of record just inserted
						strSQL="SELECT Max(InPatientID) AS maxnum FROM InPatients"
						Set objRS1 = oConn.Execute(strSQL)
						maxnumIP = objRS1("maxnum").Value

						'Close and dereference database objects
						Set objCmd = Nothing

		'Depending on reason of admission add patient in appropriate Discharge table
						adCmdText = 1
						'Start building the SQL string

						If Request.Form("txtReason") = "Transplant" and Request.Form("txtProgram")="Kidney/Pancreas" Then

							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = "Insert into DischargeKPTx (InPatientID) Values (" & maxnumIP & ")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing

						ElseIf Request.Form("txtReason") = "Transplant" and Request.Form("txtProgram")="Liver" Then

							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = "Insert into DischargeLTx (InPatientID) Values (" & maxnumIP & ")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing

						ElseIf Request.Form("txtReason") = "Donor" and Request.Form("txtProgram")="Kidney/Pancreas" Then
							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = "Insert into DischargeKPDonor (InPatientID) Values (" & maxnumIP & ")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing

						ElseIf Request.Form("txtReason") = "Donor" and Request.Form("txtProgram")="Liver" Then
							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = "Insert into DischargeLDonor (InPatientID) Values (" & maxnumIP & ")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing

						ElseIf Request.Form("txtReason") = "Urology"  or Request.Form("txtReason") = "Consult" or Request.Form("txtReason") = "General Surgery" or Request.Form("txtReason") = "Vascular Access" Then
							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = "Insert into DischargeOther (InPatientID) Values (" & maxnumIP & ")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing
						End If

					objRS1.Close
					Set objRS1 = Nothing
				End If

				If Request.Form("Action") = "AddNew" Then
						adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into PatientDemographic (LastName, FirstName, HospitalNum"
					strValues = "Values ('" &CStr(Request.Form("txtLName")) & _
								"','" &CStr(Request.Form("txtFName") )&_
								"','" &CStr(Request.Form("txtHospitalNum1") )&"-"&CStr(Request.Form("txtHospitalNum2") )&"-"&CStr(Request.Form("txtHospitalNum3") )&"-"&CStr(Request.Form("txtHospitalNum4") )& "'"

					'Add the value if present
					If Len(Request.Form("txtMName"))>0 Then
					strInsert = strInsert & ", MiddleName"
					strValues = strValues &", '"& Cstr(Request.Form("txtMName")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtMaidenName"))>0 Then
					strInsert = strInsert & ", MaidenName"
					strValues = strValues &", '"& Cstr(Request.Form("txtMaidenName")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtType"))>0 Then
					strInsert = strInsert & ", PatientType"
					strValues = strValues &", '"& Cstr(Request.Form("txtType")) & "'"
					End If

					strInsert = strInsert & ", KPLPatient"
					strValues = strValues &", '1'"


					'Add the value if present
					If Len(Request.Form("txtAKA"))>0 Then
					strInsert = strInsert & ", AKA"
					strValues = strValues &", '"& Cstr(Request.Form("txtAKA")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAddress"))>0 Then
					strInsert = strInsert & ", Address"
					strValues = strValues &", '"& Cstr(Request.Form("txtAddress")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtSSN#"))>0 Then
					strInsert = strInsert & ", SSN"
					strValues = strValues &", '"& Cstr(Request.Form("txtSSN#")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtDOBNum"))>0 Then
					strInsert = strInsert & ", DOB"
					strValues = strValues &", '"& Cstr(Request.Form("txtDOBNum")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtGender"))>0 Then
					strInsert = strInsert & ", Gender"
					strValues = strValues &", '"& Cstr(Request.Form("txtGender")) & "'"
					End If


					'Add the value if present
					If Len(Request.Form("txtHPhone"))>0 Then
					strInsert = strInsert & ", HomePhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtHPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtemail"))>0 Then
					strInsert = strInsert & ", email"
					strValues = strValues &", '"& Cstr(Request.Form("txtemail")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCity"))>0 Then
					strInsert = strInsert & ", City"
					strValues = strValues &", '"& Cstr(Request.Form("txtCity")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtWPhone"))>0 Then
					strInsert = strInsert & ", WorkPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtWPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtTravelTime"))>0 Then
					strInsert = strInsert & ", TravelTime"
					strValues = strValues &", '"& Cstr(Request.Form("txtTravelTime")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPager"))>0 Then
					strInsert = strInsert & ", Pager"
					strValues = strValues &", '"& Cstr(Request.Form("txtPager")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtFax"))>0 Then
					strInsert = strInsert & ", Fax"
					strValues = strValues &", '"& Cstr(Request.Form("txtFax")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtState"))>0 Then
					strInsert = strInsert & ", State"
					strValues = strValues &", '"& Cstr(Request.Form("txtState")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtZip"))>0 Then
					strInsert = strInsert & ", Zip"
					strValues = strValues &", '"& Cstr(Request.Form("txtZip")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtZipExt"))>0 Then
					strInsert = strInsert & ", Zipext"
					strValues = strValues &", '"& Cstr(Request.Form("txtZipExt")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCellPhone"))>0 Then
					strInsert = strInsert & ", CellPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtCellPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtRace"))>0 Then
					strInsert = strInsert & ", Race"
					strValues = strValues &", '"& Cstr(Request.Form("txtRace")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtEthni"))>0 Then
					strInsert = strInsert & ", Ethnicity"
					strValues = strValues &", '"& Cstr(Request.Form("txtEthni")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCountry"))>0 Then
					strInsert = strInsert & ", Country"
					strValues = strValues &", '"& Cstr(Request.Form("txtCountry")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAPhone"))>0 Then
					strInsert = strInsert & ", AltPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtAPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCitizenship"))>0 Then
					strInsert = strInsert & ", Citizenship"
					strValues = strValues &", '"& Cstr(Request.Form("txtCitizenship")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtEducation"))>0 Then
					strInsert = strInsert & ", Education"
					strValues = strValues &", '"& Cstr(Request.Form("txtEducation")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtHomeCountry"))>0 Then
					strInsert = strInsert & ", HomeCountry"
					strValues = strValues &", '"& Cstr(Request.Form("txtHomeCountry")) & "'"
					End If


					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					Dim maxnum
					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(PatientID) AS maxnum FROM PatientDemographic"
					Set objRS1 = oConn.Execute(strSQL)
					maxnum = objRS1("maxnum").Value

					'Close and dereference database objects
					Set objCmd = Nothing


					strInsert = "Insert into InPatients (PatientID, Program, AdmitDate"
						strValues = "Values (" & maxnum & ", '" &CStr(Request.Form("txtProgram")) & "', '"& CStr(Request.Form("txtAdmitDate")) & "' "

						'Add the value if present
						If Len(Request.Form("txtReason"))>0 Then
						strInsert = strInsert & ", Reason"
						strValues = strValues &", '"&Cstr(Request.Form("txtReason"))&"' "
						End If

						If Len(Request.Form("txtIndication"))>0 Then
						strInsert = strInsert & ", Indication"
						strValues = strValues &", '"&Cstr(Request.Form("txtIndication"))&"' "
						End If

						If Len(Request.Form("cboUPIN"))>0 Then
						strInsert = strInsert & ", AdmitSurgeonUPIN"
						strValues = strValues &", '"&Cstr(Request.Form("cboUPIN"))&"' "
						End If

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute

						'Get autonumber field value of record just inserted
						strSQL="SELECT Max(InPatientID) AS maxnum FROM InPatients"
						Set objRS2 = oConn.Execute(strSQL)
						maxnumIP = objRS2("maxnum").Value

						'Close and dereference database objects
						Set objCmd = Nothing

						objRS1.Close
						Set objRS1 = Nothing

					'Depending on reason of admission add patient in appropriate Discharge table
						adCmdText = 1
						'Start building the SQL string

						If Request.Form("txtReason") = "Transplant" and Request.Form("txtProgram")="Kidney/Pancreas" Then

							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = "Insert into DischargeKPTx (InPatientID) Values (" & maxnumIP & ")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing

						ElseIf Request.Form("txtReason") = "Transplant" and Request.Form("txtProgram")="Liver" Then

							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = "Insert into DischargeLTx (InPatientID) Values (" & maxnumIP & ")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing

						ElseIf Request.Form("txtReason") = "Donor" and Request.Form("txtProgram")="Kidney/Pancreas" Then
							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = "Insert into DischargeKPDonor (InPatientID) Values (" & maxnumIP & ")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing

						ElseIf Request.Form("txtReason") = "Donor" and Request.Form("txtProgram")="Liver" Then
							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = "Insert into DischargeLDonor (InPatientID) Values (" & maxnumIP & ")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing

						ElseIf Request.Form("txtReason") = "Urology"  or Request.Form("txtReason") = "Consult" or  Request.Form("txtReason") = "General Surgery" or Request.Form("txtReason") = "Vascular Access"  Then
							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = "Insert into DischargeOther (InPatientID) Values (" & maxnumIP & ")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							'Close and dereference database objects
							Set objCmd = Nothing
						End If

					objRS2.Close
					Set objRS2 = Nothing

				End If%>

				<%If Request.Form("Action") = "UpdateLNote" Then



				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from qLiverInPatient ORDER BY AdmitDate DESC", oConn, 1, 3

				Do While not objRS1.EOF

				'Start building the SQL string to update insurance table
					strSQL = "UPDATE InPatients SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", CheckOutNote = '"& Cstr(Request.Form("txtCheckOutNote"&objRS1("InPatientID")))&"'"
					If Len(Request.Form("txtDischargeDate"&objRS1("InPatientID")))>0 then
					strSQL = strSQL & ", DischargeDate = '"& Cstr(Request.Form("txtDischargeDate"&objRS1("InPatientID")))&"'"
					End If

				   'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & objRS1("InPatientID")&") "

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


				Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		        objRS3.Open "Select* from Immunosup where (PatientID =" &objRS1("PatientID")&") and (StartDate <= '"&Now()&"') and (StopDate is NULL or StopDate > '"&Now()&"')", oConn, 1, 3
			             Do While not objRS3.EOF
			                If Request.Form("btnStopImmuno"&objRS3("ImmunoID")) = "Stop" Then
			                            strSQL = "UPDATE Immunosup SET "

				                        strSQL = strSQL & "StopDate = '"&Date&"'"
				                        strSQL = strSQL & ", StoppedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"

				                        'Set the Where clause
				                        strSQL = strSQL & " Where (ImmunoID =" & objRS3("ImmunoID")&") "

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
			                End If

			             objRS3.MoveNext
					     Loop

				objRS3.Close
			    Set objRS3 = Nothing

			    If Request.Form("btnStart"&objRS1("PatientID")) = "Start" Then
			        If Request.Form("txtNewImmuno"&objRS1("PatientID"))="Pred" or Request.Form("txtNewImmuno"&objRS1("PatientID"))="Methylpred" then
			        oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,Immuno,Dose,Maint,Frequency)" & _
			    	" VALUES ("&objRS1("PatientID")&",'Steroid','"&Date&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&Cstr(Request.Form("txtNewImmuno"&objRS1("PatientID")))&"','"&Cstr(Request.Form("txtNewDose"&objRS1("PatientID")))&"',1,'"&Cstr(Request.Form("txtNewFrequency"&objRS1("PatientID")))&"')")
			        End If

			        If Request.Form("txtNewImmuno"&objRS1("PatientID"))="AZA" or Request.Form("txtNewImmuno"&objRS1("PatientID"))="Leflunomide"  or Request.Form("txtNewImmuno"&objRS1("PatientID"))="MMF"  or Request.Form("txtNewImmuno"&objRS1("PatientID"))="Myfortic" then
			        oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,Immuno,Dose,Maint,Frequency)" & _
			    	" VALUES ("&objRS1("PatientID")&",'Antimetabolite','"&Date&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&Cstr(Request.Form("txtNewImmuno"&objRS1("PatientID")))&"','"&Cstr(Request.Form("txtNewDose"&objRS1("PatientID")))&"',1,'"&Cstr(Request.Form("txtNewFrequency"&objRS1("PatientID")))&"')")
			        End If

			        If Request.Form("txtNewImmuno"&objRS1("PatientID"))="Tac" or Request.Form("txtNewImmuno"&objRS1("PatientID"))="CSA"  or Request.Form("txtNewImmuno"&objRS1("PatientID"))="Sirolimus"  or Request.Form("txtNewImmuno"&objRS1("PatientID"))="Everolimus" or Request.Form("txtNewImmuno"&objRS1("PatientID"))="Belatacept" then
			        oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,Immuno,Dose,Maint,Frequency)" & _
			    	" VALUES ("&objRS1("PatientID")&",'TCell Inhibitor','"&Date&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&Cstr(Request.Form("txtNewImmuno"&objRS1("PatientID")))&"','"&Cstr(Request.Form("txtNewDose"&objRS1("PatientID")))&"',1,'"&Cstr(Request.Form("txtNewFrequency"&objRS1("PatientID")))&"')")
			        End If
			    End If

				If Request.Form("btnSubmit"&objRS1("InPatientID")) = "Save and Email" Then

				    If Len(Request.Form("txtNewImmuno"&objRS1("PatientID"))) >0 Then
			                If Request.Form("txtNewImmuno"&objRS1("PatientID"))="Pred" or Request.Form("txtNewImmuno"&objRS1("PatientID"))="Methylpred" then
			                oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,Immuno,Dose,Maint,Frequency)" & _
			    	        " VALUES ("&objRS1("PatientID")&",'Steroid','"&Date&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&Cstr(Request.Form("txtNewImmuno"&objRS1("PatientID")))&"','"&Cstr(Request.Form("txtNewDose"&objRS1("PatientID")))&"',1,'"&Cstr(Request.Form("txtNewFrequency"&objRS1("PatientID")))&"')")
			                End If

			                If Request.Form("txtNewImmuno"&objRS1("PatientID"))="AZA" or Request.Form("txtNewImmuno"&objRS1("PatientID"))="Leflunomide"  or Request.Form("txtNewImmuno"&objRS1("PatientID"))="MMF"  or Request.Form("txtNewImmuno"&objRS1("PatientID"))="Myfortic" then
			                oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,Immuno,Dose,Maint,Frequency)" & _
			    	        " VALUES ("&objRS1("PatientID")&",'Antimetabolite','"&Date&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&Cstr(Request.Form("txtNewImmuno"&objRS1("PatientID")))&"','"&Cstr(Request.Form("txtNewDose"&objRS1("PatientID")))&"',1,'"&Cstr(Request.Form("txtNewFrequency"&objRS1("PatientID")))&"')")
			                End If

			                If Request.Form("txtNewImmuno"&objRS1("PatientID"))="Tac" or Request.Form("txtNewImmuno"&objRS1("PatientID"))="CSA"  or Request.Form("txtNewImmuno"&objRS1("PatientID"))="Sirolimus"  or Request.Form("txtNewImmuno"&objRS1("PatientID"))="Everolimus" or Request.Form("txtNewImmuno"&objRS1("PatientID"))="Belatacept" then
			                oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,Immuno,Dose,Maint,Frequency)" & _
			    	        " VALUES ("&objRS1("PatientID")&",'TCell Inhibitor','"&Date&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&Cstr(Request.Form("txtNewImmuno"&objRS1("PatientID")))&"','"&Cstr(Request.Form("txtNewDose"&objRS1("PatientID")))&"',1,'"&Cstr(Request.Form("txtNewFrequency"&objRS1("PatientID")))&"')")
			                End If
			      End If


					'If Email RN and Add Communication is checked off
					If Len(Request.Form("txtDischargeDate"&objRS1("InPatientID")))>0 then

					       'Start building the SQL string
					        strInsert = "Insert into Communication (PatientID "
					        strValues = "Values ('"& Cstr(objRS1("PatientID")) & "' "

					        'Add the value if present
					        strInsert = strInsert & ", ComDate"
					        strValues = strValues &", '"&Date() & "' "

					        strInsert = strInsert & ", EmployeeID"
					        strValues = strValues &", '"& Cstr(objRS4("EmployeeID")) & "' "

					        strInsert = strInsert & ", Type"
					        strValues = strValues &", 'Medical info' "

					        strInsert = strInsert & ", Message"
					        strValues = strValues &", '"& Cstr(newstr(Request.Form("txtCheckOutNote"&objRS1("InPatientID"))))&"' "

					        'Create the command object
						    Set objCmd1 = Server.CreateObject("ADODB.Command")

						    'Set the command object properties
						    Set objCmd1.ActiveConnection = oConn
						    objCmd1.CommandText = strInsert &") "& strValues &")"
						    objCmd1.CommandType = adCmdText

						    'Execute the command
						    objCmd1.Execute

						    'Close and dereference database objects
						    Set objCmd1 = Nothing



							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX "

							myMail.From=objRS4("Email")
							myMail.Cc=objRS4("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody=" Inpatient discharge information on patient "&objRS1("LastName")&", "&objRS1("FirstName")&" U"&objRS1("HospitalNum")&": "&Request.Form("txtCheckOutNote"&objRS1("InPatientID"))

							Set objRS2 = Server.CreateObject("ADODB.Recordset")
						    objRS2.Open "Select Employees.Email From Workup LEFT OUTER JOIN Employees ON dbo.Workup.NurseCoordID = dbo.Employees.EmployeeID Where PatientID="&objRS1("PatientID")&" and Status <> 'Inactive' and (organ = 'Liver' or organ = 'Intestine') order by ReferralDate Desc" , oConn, 1, 3

							myMail.To= objRS2("email")


							myMail.Send

							objRS2.Close
					        Set objRS2 = Nothing
							set myMail=nothing

					End If


					End If

					objRS1.MoveNext
					Loop

				objRS1.Close
				Set objRS1 = Nothing
				End If%>
				<%If Request.Form("Action") = "UpdateKPNote" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from qKPInPatient ORDER BY InPatients.AdmitDate DESC", oConn, 1, 3

				Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE InPatients SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", CheckOutNote = '"& Cstr(Request.Form("txtCheckOutNote"&objRS1("InPatientID")))&"'"
					strSQL = strSQL & ", RoomNum = '"& Cstr(Request.Form("txtRoomNum"&objRS1("InPatientID")))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & objRS1("InPatientID")&") "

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
				End If


				objRS4.Close
			    Set objRS4 = Nothing%>

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>List of Current Inpatients</b></font></td>
					</tr>
					</table>

					<h2>Liver and Intestine Program list</h2>

						<form target=report action="liverInpatientsList.asp" method=post name=frmDisplay>
					<input type=submit name=btnSubmit value="Print Preview"></form>

						<%

						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from qLiverInPatient ORDER BY AdmitDate DESC"
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>



						<Table border=1 >
						<th  bgcolor="#dbdbdb" align="center">Patient <font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center">Admit on <font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center">Patient Type</th>
						<th bgcolor="#dbdbdb" align="center">RN</th>
						<th bgcolor="#dbdbdb" align="center">Program</th>
						<th bgcolor="#dbdbdb" align="center">Admit Reason</th>
						<th bgcolor="#dbdbdb" align="center">Last Immuno Level</th>
						<th bgcolor="#dbdbdb" align="center">Current Immuno Maintenance Plan</th>
						<th bgcolor="#dbdbdb" align="center">Immuno Meds/Discharge Comments</th>
						<th bgcolor="#dbdbdb" align="center">Discharge Date <br /><font size="-2">*(Will remove patient from the list)</font></th>
						<%Do While not objRS.EOF
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Workup LEFT OUTER JOIN Employees ON dbo.Workup.NurseCoordID = dbo.Employees.EmployeeID Where PatientID="&objRS("PatientID")&" and Status <> 'Inactive' and (organ = 'Liver' or organ = 'Intestine') order by ReferralDate Desc" , oConn, 1, 3

                        Set objRS2 = Server.CreateObject("ADODB.Recordset")
					    objRS2.Open "Select * from ImmunoMaintPlan Where (PatientID =" &objRS("PatientID")&")  order by LastMaintDate desc", oConn, 1, 3

                         Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                 objRS3.Open "Select* from Immunosup where (PatientID =" &objRS("PatientID")&") and (StartDate <= '"&Now()&"') and (StopDate is NULL or StopDate > '"&Now()&"')", oConn, 1, 3

			               MRN = "U" & Replace(objRS("HospitalNum"),"-","")

		                maxcollectdate="1/1/1900"

		                sql = "SELECT maxDt=isnull(max(b.collect_dttm),'1/1/1900')" & _
		                " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		    " LEFT JOIN lab_result_txt t" & _
            		    " ON r.pat_no = t.pat_no" & _
            		    " AND r.lab_result_seq = t.lab_result_seq" & _
            		    " AND t.lab_result_txt_order = 0" & _
            		    " AND t.note_no = 0" & _
            		    " AND t.lab_result_txt not like '%Cancelled%'" & _
            		    " AND t.lab_result_txt not like '%Canceled%'" & _
            		    " AND t.lab_result_txt not like '%Data entry correction%'," & _
            		    " mcode m" & _
            		    " WHERE i1.id = '" & MRN & "'" & _
            		    " AND i1.ent_id = i2.ent_id" & _
            		    " AND i2.id = b.pat_no " & _
            		    " AND b.pat_no = r.pat_no" & _
            		    " AND b.lab_batt_seq = r.lab_batt_seq" & _
            		    " AND m.mcode in ('FK506','TACRO','CSPR','CSA','SIROL','MPA') "& _
            		    " AND r.test_mcode_seq = m.mcode_seq"& _
            		    " AND b.collect_dttm <= '" &now() & "'" & _
            		    " AND b.collect_dttm >= '" &objRS("AdmitDate") & "'"
            		    Set mindRS = conn_tatyana.Execute(sql)
		                maxcollectdate = mindRS("maxDt")
		                MindRS.Close
					    Set MindRS = Nothing

		If maxcollectdate<>"1/1/1900" then
			            sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=r.result ,result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Cancelled%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('FK506','TACRO','CSPR','CSA','SIROL','MPA') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" AND b.collect_dttm = '" &maxcollectdate& "'"

            		 Set objRS4 = conn_tatyana.Execute(sql)

           End If
             %>

					 <form action="lists.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
					 <input type="hidden" name="InPatientID" value=<%=objRS("InPatientID")%> >
					 <input type="hidden" name="Action" value="UpdateLNote">

						<TR><%
							If objRS("PatientType")="Donor" Then
							  donorFlag = "&donor=1"
							Else
							  donorFlag = ""
							End If%>
						<TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=road&page=vbs/immunoRoadmap/roadmap.asp<%=donorFlag%>&ID=<%=objRS("PatientID")%>&IPID=<%=objRS("InPatientID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("LastName")%>, <%=objRS("FirstName")%></a></TD>
						<TD align="center"><%=objRS("AdmitDate")%> &nbsp; </TD>
						<TD align="center"><%=objRS("PatientType")%> &nbsp; </TD>
						<TD align="center"><%If not objRS1.EOF then
						response.write Left(objRS1("EmployFName"),1)&objRS1("EmployMInitial")&Left(objRS1("EmployLName"),1)
						End If%> &nbsp; </TD>
						<TD align="center"><%=objRS("Program")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Reason")%> &nbsp; </TD>
						<td align="center">
						<% If maxcollectdate<>"1/1/1900" then %>
						<i><%=objRS4("collect_dttm") %>

						<%Do While not objRS4.EOF %>
						<br /><%=objRS4("code") %>: <%if len(objRS4("result"))>0 then response.write Round(objRS4("result"),2)%> <%=objRS4("result_txt")%></i>
						<%objRS4.MoveNext
				            Loop %>
						<%end if %>
						&nbsp;</td>
						<TD align="center">
						<%if not objRS2.EOF then %>
						<%=objRS2("MaintPlanName")%> <br /><%=objRS2("Med1")&" Goal: "&objRS2("Med1Goal")%><%If Len(objRS2("Med2"))>0 then response.write "<br>"&objRS2("Med2")&" Goal: "&objRS2("Med2Goal")%><br /><%If Len(objRS2("Med3"))>0 then response.write "<br>"&objRS2("Med3")&" Goal: "&objRS2("Med3Goal")%>
						<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=road&page=vbs/immunoRoadmap/maintenancePlan.asp?ID=<%=objRS("PatientID")%>>Modify Plan</a>
						<%else %>
						<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=road&page=vbs/immunoRoadmap/maintenancePlan.asp?ID=<%=objRS("PatientID")%>>Add Maintenance Plan</a>
						<%end If %>
						&nbsp; </TD>
						<TD >
						    <table>

						    <tr><td>Immuno.</td>
						        <td>Dose</td>
						        <td>Frequency</td>
						        <td></td>
						    </tr>


						    <%Do While not objRS3.EOF %>
						    <tr><td>	<%=objRS3("Immuno")%></td>

						        <td ><%=objRS3("Dose")%></td>
							   <td> <%=objRS3("Frequency")%></td>
											<td>
											<%If FullAccess then%>
							                <input type=submit name="btnStopImmuno<%=objRS3("ImmunoID")%>" value="Stop">

							                <%end If %>
											</td>
						    </tr>
						    <%objRS3.MoveNext
				            Loop %>
				            <tr><td ><Select name="txtNewImmuno<%=objRS("PatientID")%>">
											<Option value="">
											<Option value="Tac">Tac
											<Option value="CSA">CSA
											<Option value="Sirolimus">Sirolimus
											<Option value="Everolimus">Everolimus
											<Option value="Belatacept">Belatacept
											<Option value="">
											<Option value="AZA">AZA
											<Option value="Leflunomide">Leflunomide
											<Option value="MMF">MMF
											<Option value="Myfortic">Myfortic
											<Option value="">
											<Option value="Pred">Pred
											<Option value="Methylpred">Methylpred
											</Select>
											</td>
						       <td ><input type=text name="txtNewDose<%=objRS("PatientID")%>" size=10 maxlength=50></td>
							    <td><Select name="txtNewFrequency<%=objRS("PatientID")%>">
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="Daily AM">Daily AM
											<Option value="Daily PM">Daily PM
											<Option >Twice a day
											<Option >Twice a week
											<Option >Three times a day
											<Option value="Every 12 hours">Every 12 hours
											<Option >Four times a day
											<Option >Every other day
											<Option >every other week
											<Option value="Weekly">Weekly
											<Option value="2x/Week">2x/Week
											<Option value="On Hold">On Hold
											<Option value="Other">Other
											</Select></td>
											<td>
											<%If FullAccess then%>
							                <input type=submit name="btnStart<%=objRS("PatientID")%>" value="Start">
							                <%end If %>
											</td>
						    </tr>
				            </table>
						<br />Comment:<br />
						<textarea rows=6 cols=40 name=txtCheckOutNote<%=objRS("InPatientID")%>><%=objRS("CheckOutNote")%></textarea>

						</TD>
						<td align="center"><input type=text name=txtDischargeDate<%=objRS("InPatientID")%> size=9 onBlur="validate_date(this,'Discharge Date')" maxlength=10>
                        <%If FullAccess then%>
							<input type=submit name="btnSubmit<%=objRS("InPatientID")%>" value="Save and Email">

							<%End IF%>
							</form>	</td>
							 </TR>
							<%objRS.MoveNext
						objRS1.Close
					    Set objRS1 = Nothing
					    objRS2.Close
					    Set objRS2 = Nothing
					    objRS3.Close
					    Set objRS3 = Nothing
					    If maxcollectdate<>"1/1/1900" then
					    objRS4.Close
					    Set objRS4 = Nothing
					    End If
						Loop%>
						</table>

					<form target=_top action="<%=Session("max2Url")%>/default.aspx?tab=inpat&page=inpatients.aspx" method=post name=frmDisplay>
					<input type=submit name=btnSubmit value="Current Pre and Post Liver Patients In House"></form>

					<%objRS.Close
					Set objRS = Nothing
					%>
					<h2>Kidney/Pancreas Program list
						    	<form action="lists.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="UpdateKPNote">
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
							<%End IF%>
					</h2>
					<%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from qKPInPatient ORDER BY AdmitDate DESC"
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3

						%>

						<Table border=1 >
						<th  bgcolor="#dbdbdb" align="center">Patient <font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center">Admit on <font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center">Patient Type</th>
						<th bgcolor="#dbdbdb" align="center">RN</th>
						<th bgcolor="#dbdbdb" align="center">Admit Reason</th>
						<th bgcolor="#dbdbdb" align="center">Admit Attending</th>
						<th bgcolor="#dbdbdb" align="center">Room #</th>
						<th bgcolor="#dbdbdb" align="center">Check Out Note</th>
						<%Do While not objRS.EOF
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Workup LEFT OUTER JOIN Employees ON dbo.Workup.NurseCoordID = dbo.Employees.EmployeeID Where PatientID="&objRS("PatientID")&" and Status <> 'Inactive' order by ReferralDate Desc" , oConn, 1, 3%>

						<TR><%If objRS("Reason")="Pre-transplant complication" Then
							 iReason=1
							ElseIf objRS("Reason")="Transplant" Then
							iReason=2
							ElseIf objRS("Reason")="Post-transplant complication" Then
							iReason=3
							ElseIf objRS("Reason")="Donor" Then
							iReason=4
							Else
							iReason=5
							End If
							If objRS("PatientType")="Donor" Then
							  donorFlag = "&donor=1"
							Else
							  donorFlag = ""
							End If%>
						<%If iReason=4 then%>
						  <TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=tx&page=vbs/transplant/transplant.asp<%=donorFlag%>&ID=<%=objRS("PatientID")%>&IPID=<%=objRS("InPatientID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("LastName")%>, <%=objRS("FirstName")%></a></TD>
						<%Else%>
						  <TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hosp&page=vbs/inpatient/hospitalization.asp<%=donorFlag%>&ID=<%=objRS("PatientID")%>&IPID=<%=objRS("InPatientID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("LastName")%>, <%=objRS("FirstName")%></a></TD>
						<%end If%>
						<TD align="center"><%=objRS("AdmitDate")%> &nbsp; </TD>
						<TD align="center"><%=objRS("PatientType")%> &nbsp; </TD>
						<TD align="center"><%If not objRS1.EOF then
						response.write Left(objRS1("EmployFName"),1)&objRS1("EmployMInitial")&Left(objRS1("EmployLName"),1)
						End If%> &nbsp; </TD>
						<TD align="center"><%=objRS("Reason")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Name")%> &nbsp; </TD>
						<TD align="center"><input type=text name=txtRoomNum<%=objRS("InPatientID")%> size=5 value="<%=objRS("RoomNum")%>"> &nbsp; </TD>
						<TD align="center"><textarea rows=3 cols=40 name=txtCheckOutNote<%=objRS("InPatientID")%>><%=objRS("CheckOutNote")%></textarea></TD>
						</TR>
							<%objRS.MoveNext
						objRS1.Close
					Set objRS1 = Nothing
						Loop%>
						</table>
						</form>
					<%objRS.Close
					Set objRS = Nothing



					UserRS.Close
					Set UserRS=Nothing

					conn_tatyana.Close
					Set conn_tatyana = Nothing

					oConn.Close
					Set oConn = Nothing%>
					<br>
					<%
					'<table border="0" cellpadding="0" cellspacing="0" width="100%">

					'<tr>

					'<td width="25%" ><form target="report" action="previewList.asp" method=post name=frmDisplay>
					'			<input type=submit name=btnSubmit value="Preview Inpatient List"></form></p></td>
					'<td width="25%" ><form target="report" action="previewKPList.asp" method=post name=frmDisplay>
					'			<input type=submit name=btnSubmit value="KP List only"></form></p></td>
					'<td width="25%" ><form target="report" action="previewLiverList.asp" method=post name=frmDisplay>
					'			<input type=submit name=btnSubmit value="Liver List only"></form></p></td>
					'</tr>
					'</table>
					%>

					</td>
			</tr>
		</table>
	</body>

</html>

