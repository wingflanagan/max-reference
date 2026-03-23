<%Option Explicit%>
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">

<SCRIPT LANGUAGE="JavaScript">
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
					Dim objParm
					Dim objParm1
					Dim  NurseEmail
					Dim oRS1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim maxnum2
					Dim MRN
					Dim allFeet,denialReasons,denialReason,denialReasonFound,selected
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Function newstrpound(str)
					newstrpound = Replace(Replace(str, "#", "''"), CHR(34), "&pound;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					'Verify user access rights
					Dim UserRS
					Dim UserRS1
					Dim FullAccess
					Dim FullUserName
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					FullUserName = UserRS("UserName")

					UserRS.Close
					Set UserRS=Nothing

					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")



					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

If Request.Form("Action") = "Add"  Then

			'Set required variables
					adCmdText = 1
					MRN = CStr(Request.Form("txtHospitalNum1"))&"-"&CStr(Request.Form("txtHospitalNum2"))&"-"&CStr(Request.Form("txtHospitalNum3"))&"-"&CStr(Request.Form("txtHospitalNum4"))

					'Start building the SQL string
					strInsert = "Insert into PatientDemographic (LastName, FirstName, PatientType, HospitalNum"
					strValues = "Values ('" &CStr(newstr(Request.Form("txtLName"))) & _
								"','" &CStr(newstr(Request.Form("txtFName")) )&_
								"','" &CStr(Request.Form("txtType") )&_
								"','" & MRN & "'"

					'Add the value if present
					If Len(Request.Form("txtMName"))>0 Then
					strInsert = strInsert & ", MiddleName"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtMName"))) & "'"
					End If

					strInsert = strInsert & ", KPLPatient"
					strValues = strValues &", '1'"

					If Len(Request.Form("txtPatientStatus"))>0 Then
					strInsert = strInsert & ", PatientStatus"
					strValues = strValues &", '"& Cstr(Request.Form("txtPatientStatus")) & "'"
					End If


					'Add the value if present
					If Len(Request.Form("txtDOBNum"))>0 Then
					strInsert = strInsert & ", DOB"
					strValues = strValues &", '"& Cstr(Request.Form("txtDOBNum")) & "'"
					End If


					'Add the value if present
					If Len(Request.Form("txtHPhone"))>0 Then
					strInsert = strInsert & ", HomePhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtHPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtemail"))>0 Then
					strInsert = strInsert & ", email"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtemail"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtWPhone"))>0 Then
					strInsert = strInsert & ", WorkPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtWPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCellPhone"))>0 Then
					strInsert = strInsert & ", CellPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtCellPhone")) & "'"
					End If

					If Len(Request.Form("txtAddress"))>0 Then
					strInsert = strInsert & ", Address"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAddress"))) & "'"
					End If

					If Len(Request.Form("txtCity"))>0 Then
					strInsert = strInsert & ", City"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtCity"))) & "'"
					End If

					If Len(Request.Form("txtState"))>0 Then
					strInsert = strInsert & ", State"
					strValues = strValues &", '"& Cstr(Request.Form("txtState")) & "'"
					End If

					If Len(Request.Form("txtZip"))>0 Then
					strInsert = strInsert & ", Zip"
					strValues = strValues &", '"& Cstr(Request.Form("txtZip")) & "'"
					End If

					If Len(Request.Form("txtGender"))>0 Then
					strInsert = strInsert & ", Gender"
					strValues = strValues &", '"& Cstr(Request.Form("txtGender")) & "'"
					End If

					If Len(Request.Form("txtPrimLanguage"))>0 Then
					strInsert = strInsert & ", PrimLanguage"
					strValues = strValues &", '"& Cstr(Request.Form("txtPrimLanguage")) & "'"
					End If

					If Len(Request.Form("txtSSN#"))>0 Then
					strInsert = strInsert & ", SSN"
					strValues = strValues &", '"& Cstr(Request.Form("txtSSN#")) & "'"
					End If

					'Add the value if present
					If Request.Form("chkInterpreter")=1 Then
					strInsert = strInsert & ", Interpreter"
					strValues = strValues &", 1"
					Else
					strInsert = strInsert & ", Interpreter"
					strValues = strValues &", 0"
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
					objRS1.Close
					Set objRS1 = Nothing


					'Close and dereference database objects
					Set objCmd = Nothing

					'Set required variables
					adCmdText = 1

					If Len(Request.Form("SelectedCallID"))>0 then

					     strSQL = "UPDATE max_adm.LKDCalls SET "
				        'Add the value to the SQL string
				         strSQL = strSQL & "PatientID = "&maxnum& " "

				        'Set the Where clause
				          strSQL = strSQL & " Where (CallID =" & Request.Form("SelectedCallID")&") "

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


					'Start building the SQL string


					strInsert = "Insert into Workup (PatientID, Status"
					strValues = "Values ("&maxnum&", 'In Workup'"


					'Add the value if present
					If Len(Request.Form("txtRefDate"))>0 Then
					strInsert = strInsert & ", ReferralDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtRefDate")) & "' "
					End If

					strInsert = strInsert & ", DonorAgree"
					strValues = strValues &",'"
					If Request.Form("txtDonorAgreeDirected")=1 Then
					strValues = strValues &"Directed "
					End If
					If Request.Form("txtDonorAgreeSCH")=1 Then
					strValues = strValues &"SCH "
					End If
					If Request.Form("txtDonorAgreeNKR")=1 Then
					strValues = strValues &"NKR "
					End If
					If Request.Form("txtDonorAgreeDE")=1 Then
					strValues = strValues &"DE "
					End If
					If Request.Form("txtDonorAgreeNonDirected")=1 Then
					strValues = strValues &"Non-directed "
					End If
					If Request.Form("txtDonorAgreeLocalLab")=1 Then
					strValues = strValues &"Local lab "
					End If
					If Request.Form("txtDonorAgreeOutsideLab")=1 Then
					strValues = strValues &"Outside lab "
					End If
					If Request.Form("txtDonorAgreeOutsideEval")=1 Then
					strValues = strValues &"Outside eval "
					End If
					If Request.Form("txtDonorAgreeIntSwap")=1 Then
					strValues = strValues &"Internal swap "
					End If
                    strValues = strValues &"'"



					If Request.Form("txtWhoScreening")="Sabrina Cherry" Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", 386"
					End If
					If Request.Form("txtWhoScreening")="Kami Sneddon" Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", 77"
					End If
					If Request.Form("txtWhoScreening")="Paige Kayihan" Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", 229"
					End If

					If Request.Form("txtWhoScreening")="Elissa Knight" Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", 330"
					End If

					If Request.Form("txtWhoScreening")="Kayla Zeiss" Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", 683"
					End If
					
					If Request.Form("txtWhoScreening")="Erika Johansen" Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", 963"
					End If
					
					If Request.Form("txtWhoScreening")="Kay Zeiss" Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", 683"
					End If
					
					If Request.Form("txtWhoScreening")="Karisa Johnson" Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", 517"
					End If
					
					If Request.Form("txtWhoScreening")="Elizabeth Adhikari" Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", 907"
					End If
					
					If Request.Form("txtWhoScreening")="Alice Bettencourt" Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", 792"
					End If
					
					If Request.Form("txtWhoScreening")="Hilary Brockhaus-Hall" Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", 817"
					End If
					
					If Request.Form("txtWhoScreening")="Bethany Zornes" Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", 668"
					End If

					strInsert = strInsert & ", NurseCoordID"
					strValues = strValues &", 77 "


					'Add the value if present
					strInsert = strInsert & ", Organ"
					strValues = strValues &", 'Kidney'"



					'Add the value if present
					If Len(Request.Form("txtRecipientNote"))>0 Then
					strInsert = strInsert & ", ReferralReason"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtRecipientNote"))) & "'"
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
					strSQL="SELECT Max(ReferralID) AS maxnum FROM Workup"
					Set objRS3 = oConn.Execute(strSQL)
					maxnum2 = objRS3("maxnum").Value
					objRS3.Close
					Set objRS3 = Nothing

					'Close and dereference database objects
					Set objCmd = Nothing

				If Len(Request.Form("cboRecipientID"))>0 then

					'Start building the SQL string

					strInsert = "Insert into LivingDonors (PatientID, DonorPatientID, Organ, ReUnrelated, Specify, Creator, Updator) "&_
					"Values (" &CStr(Request.Form("cboRecipientID")) & "," &maxnum&",'Kidney','" &CStr(Request.Form("txtRelated"))&"',"&_
					"'" &CStr(newstr(Request.Form("txtRelation")))&"','" &Session("user_id")& "' ,'" &Session("user_id")& "' )"



					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing
			End If

					'Start building the SQL string
						strInsert = "Insert into DonorClinical (DonorPatientID, ReferralID) Values (" &maxnum & ", " &maxnum2 & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing


					'Start building the SQL string to update table
					strSQL = "UPDATE DonorClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					If Len(Request.Form("txtDateScreening"))=0 then
						strSQL = strSQL & ", DateScreening = Null"
					Else
						strSQL = strSQL & ", DateScreening = '"& Cstr(Request.Form("txtDateScreening")) & "'"
					End If
					strSQL = strSQL & ", WhoScreening = '"& Cstr(Request.Form("txtWhoScreening")) & "'"
					If Len(Request.Form("txtABO"))>0  then
						strSQL = strSQL & ", ABO = '" & Cstr(Request.Form("txtABO")) & "'"

					End If
					strSQL = strSQL & ", BloodTypeMatch = '" &Cstr(Request.Form("txtBloodTypeMatch")) & "'"
					strSQL = strSQL & ", Obese = '" &Cstr(Request.Form("txtObese")) & "'"

					If Len(Request.Form("txtInHeightInterview"))=0 Then
						strSQL = strSQL & ", inHeightInterview = Null"
					Else
						strSQL = strSQL & ", inHeightInterview = "& CInt(Request.Form("txtInHeightInterview"))
					End If
					If Len(Request.Form("txtFtHeightInterview"))=0 Then
						strSQL = strSQL & ", ftHeightInterview = Null"
						strSQL = strSQL & ", cmHeightInterview = Null"
					Else
						strSQL = strSQL & ", ftHeightInterview = "& CInt(Request.Form("txtFtHeightInterview"))
						If Len(Request.Form("txtInHeightInterview"))=0 Then
						strSQL = strSQL & ", cmHeightInterview = " &CLng((Request.Form("txtFtHeightInterview") * 12) * 2.54)
						Else
						strSQL = strSQL & ", cmHeightInterview = " &CLng((Request.Form("txtFtHeightInterview") * 12 + Request.Form("txtInHeightInterview")) * 2.54)
						End If
					End If
					If Len(Request.Form("txtLbsWeightInterview"))=0 Then
						strSQL = strSQL & ", lbsWeightInterview = Null"
						strSQL = strSQL & ", kgWeightInterview = Null"
						strSQL = strSQL & ", BMIInterview = Null"
					Else
						strSQL = strSQL & ", lbsWeightInterview = "& CDbl(Request.Form("txtLbsWeightInterview"))
						strSQL = strSQL & ", kgWeightInterview = " &CDbl(Request.Form("txtLbsWeightInterview")/2.20462262185)
						If Len(Request.Form("txtFtHeightInterview"))=0 Then
						strSQL = strSQL & ", BMIInterview = Null"
						Else
							If Len(Request.Form("txtInHeightInterview"))=0 Then
							strSQL = strSQL & ", BMIInterview = " &CDbl(CDbl(Request.Form("txtLbsWeightInterview")*4.88)/(CDbl(Request.Form("txtFtHeightInterview")) * CDbl(Request.Form("txtFtHeightInterview") )))
							Else
							allFeet=CDbl(Request.Form("txtFtHeightInterview")) + CDbl(Request.Form("txtInHeightInterview")/12)
							strSQL = strSQL & ", BMIInterview = " &CDbl(CDbl(Request.Form("txtLbsWeightInterview")*4.88)/( allFeet * allFeet ))
							End If
						End If
					End If
					strSQL = strSQL & ", PastHypertension = '" &Cstr(Request.Form("txtPastHypertension")) & "'"

					strSQL = strSQL & ", MedsForHTN = '"& Cstr(Request.Form("txtMedsForHTN")) & "'"
					strSQL = strSQL & ", FamilyDiabetes = '"& Cstr(Request.Form("txtFamilyDiabetes")) & "'"
					strSQL = strSQL & ", PregnantDiabetes = '"& Cstr(Request.Form("txtPregnantDiabetes")) & "'"
					strSQL = strSQL & ", Diabetes = '"& Cstr(Request.Form("txtDiabetes")) & "'"
					strSQL = strSQL & ", DiabetesTreatmt = '"& Cstr(newstr(Request.Form("txtDiabetesTreatmt"))) & "'"
					strSQL = strSQL & ", KidneyStones = '"& Cstr(Request.Form("txtKidneyStones")) & "'"
					strSQL = strSQL & ", FamilyCAD = '"& Cstr(Request.Form("txtFamilyCAD")) & "'"
					strSQL = strSQL & ", NumKStones = '"& Cstr(Request.Form("txtNumKStones")) & "'"
					strSQL = strSQL & ", WhenKStones = '"& Cstr(newstr(Request.Form("txtWhenKStones"))) & "'"
					strSQL = strSQL & ", Malignancy = '"& Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '"& Cstr(Request.Form("txtTypeMalignancy")) & "'"
					strSQL = strSQL & ", WhenMalignancy = '"& Cstr(newstr(Request.Form("txtWhenMalignancy"))) & "'"
					strSQL = strSQL & ", BladderKInfect = '"& Cstr(Request.Form("txtBladderKInfect")) & "'"
					strSQL = strSQL & ", HeartDisease = '"& Cstr(Request.Form("txtHeartDisease")) & "'"
					strSQL = strSQL & ", BloodPrUrine = '"& Cstr(Request.Form("txtBloodPrUrine")) & "'"
					strSQL = strSQL & ", BloodClot = '"& Cstr(Request.Form("txtBloodClot")) & "'"
					strSQL = strSQL & ", ChronicInfect = '"& Cstr(Request.Form("txtChronicInfect")) & "'"
					strSQL = strSQL & ", JointDisease = '"& Cstr(Request.Form("txtJointDisease")) & "'"
					strSQL = strSQL & ", BreathingPb = '"& Cstr(Request.Form("txtBreathingPb")) & "'"
					strSQL = strSQL & ", TakePainMeds = '"& Cstr(Request.Form("txtTakePainMeds")) & "'"
					strSQL = strSQL & ", MentalHealthPb = '"& Cstr(Request.Form("txtMentalHealthPb")) & "'"
					strSQL = strSQL & ", MentalHealthPbHospital = '"& Cstr(Request.Form("txtMentalHealthPbHospital")) & "'"
					strSQL = strSQL & ", MentalHealthPbSuicide = '"& Cstr(Request.Form("txtMentalHealthPbSuicide")) & "'"
					strSQL = strSQL & ", AlcoholDrugPb = '"& Cstr(Request.Form("txtAlcoholDrugPb")) & "'"
					strSQL = strSQL & ", AlcoholDrinks = '"& Cstr(newstr(Request.Form("txtAlcoholDrinks"))) & "'"
					strSQL = strSQL & ", AlcoholDrinksBeenDrunk = '"& Cstr(newstr(Request.Form("txtAlcoholDrinksBeenDrunk"))) & "'"
					strSQL = strSQL & ", RequestHP = '"& Cstr(Request.Form("txtRequestHP")) & "'"
					strSQL = strSQL & ", Smoking = '"& Cstr(Request.Form("txtSmoking")) & "'"
					strSQL = strSQL & ", Marijuana = '"& Cstr(Request.Form("txtMarijuana")) & "'"
					strSQL = strSQL & ", DrugUsed = '"& Cstr(Request.Form("txtDrugUsed")) & "'"
					strSQL = strSQL & ", SpecConsider = '"& Cstr(newstr(Request.Form("txtSpecConsider"))) & "'"
					strSQL = strSQL & ", Surgeries = '"& Cstr(newstr(Request.Form("txtSurgeries"))) & "'"
					strSQL = strSQL & ", Medications = '"& Cstr(newstr(Request.Form("txtMedications"))) & "'"
					strSQL = strSQL & ", ChildRecName = '"& Cstr(Request.Form("txtChildRecName")) & "'"
					strSQL = strSQL & ", ChildRecAge = '"& Cstr(Request.Form("txtChildRecAge")) & "'"
					strSQL = strSQL & ", ChildRecDiagnosis = '"& Cstr(Request.Form("txtChildRecDiagnosis")) & "'"
					strSQL = strSQL & ", ChildRecABO = '"& Cstr(Request.Form("txtChildRecABO")) & "'"
					strSQL = strSQL & ", ChildRecPRA1 = '"& Cstr(Request.Form("txtChildRecPRA1")) & "'"
					strSQL = strSQL & ", ChildRecPRA2 = '"& Cstr(Request.Form("txtChildRecPRA2")) & "'"
					strSQL = strSQL & ", ChildRecCMV = '"& Cstr(Request.Form("txtChildRecCMV")) & "'"
					strSQL = strSQL & ", ScreeningComments = '"& Cstr(newstr(Request.Form("txtScreeningComments"))) & "'"
					strSQL = strSQL & ", WhenFirstAppoint = '"& Cstr(Request.Form("txtWhenFirstAppoint")) & "'"
					strSQL = strSQL & ", DoLocalTest = '"& Cstr(Request.Form("txtDoLocalTest")) & "'"
					strSQL = strSQL & ", NationalKRegistry = '"& Cstr(Request.Form("txtNationalKRegistry")) & "'"
					strSQL = strSQL & ", PolycysticKDisease = '"& Cstr(Request.Form("txtPolycysticKDisease")) & "'"
					strSQL = strSQL & ", HeartAttack = '"& Cstr(Request.Form("txtHeartAttack")) & "'"
                    strSQL = strSQL & ", Cholesterol = '"& Cstr(Request.Form("txtCholesterol")) & "'"
                    strSQL = strSQL & ", MedsForCholest = '"& Cstr(Request.Form("txtMedsForCholest")) & "'"
                    If Request.Form("txtInformDonorAdvocate") = 1 Then
					strSQL = strSQL & ", InformDonorAdvocate = 1 "
					End If
					If Request.Form("txtInformDonorProcess") = 1 Then
					strSQL = strSQL & ", InformDonorProcess = 1 "
					End If
					strSQL = strSQL & ", BloodProducts = '"& Cstr(Request.Form("txtBloodProducts")) & "'"
					strSQL = strSQL & ", UWRecipient = '"& Cstr(Request.Form("txtUWRecipient")) & "'"
					strSQL = strSQL & ", DiabetesMeds = '"& Cstr(Request.Form("txtDiabetesMeds")) & "'"
					strSQL = strSQL & ", More2KStones = '"& Cstr(Request.Form("txtMore2KStones")) & "'"
					strSQL = strSQL & ", Stroke = '"& Cstr(Request.Form("txtStroke")) & "'"
					strSQL = strSQL & ", HasHIV = '"& Cstr(Request.Form("txtHasHIV")) & "'"
					strSQL = strSQL & ", GastricBypass = '"& Cstr(Request.Form("txtGastricBypass")) & "'"
					strSQL = strSQL & ", ReadPtAcknowlgmt = '"& Cstr(Request.Form("txtReadPtAcknowlgmt")) & "'"
                    strSQL = strSQL & ", HealthIns = '"& Cstr(Request.Form("txtHealthIns")) & "'"
                    strSQL = strSQL & ", HealthInsName = '"& Cstr(newstr(Request.Form("txtHealthInsName"))) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & maxnum2&") "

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


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qDonorPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = maxnum2

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If Request.Form("txtInformDonorAdvocate") = 1 Then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(maxnum ) &",'Informed of Donor Advocate role','"&Date&"', '"& Cstr(FullUserName)&"'  "

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strInsert &") "& strValues &")"
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If

					%>

				<tr>
				<td valign="top" width="597">
					<p>
					<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:11pt Arial;color:purple'>
					<tr><td><b><%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;<%=objRS("MiddleName")%>&nbsp;&nbsp;U<%=Replace(objRS("HospitalNum"),"-","")%></td>
					<td><b><%=objRS("PatientType")%></td>
					<td><b>DOB <%=objRS("DOB")%></td>
					<td align=right><input type=button value=Print onclick="window.open('PreviewDonorIntakeScreen.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>')"></input></td></tr>
					<tr><td colspan=4><hr color=purple></td></tr>
					</table>
<%Else
				Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select DonorPatientID from DonorClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into DonorClinical (DonorPatientID, ReferralID) Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.QueryString("Referral")) & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If

					oRS1.Close
					Set oRS1 = Nothing

	If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1



					If Request.Form("txtInformDonorAdvocate") = 1 Then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Informed of Donor Advocate role','"&Date&"', '"& Cstr(FullUserName)&"'  "

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strInsert &") "& strValues &")"
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Workup SET "

					'Add the value to the SQL string
					strSQL = strSQL & " WLastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", DonorAgree = '"
					If Request.Form("txtDonorAgreeDirected")=1 Then
					strSQL = strSQL & "Directed "
					End If
					If Request.Form("txtDonorAgreeSCH")=1 Then
					strSQL = strSQL & "SCH "
					End If
					If Request.Form("txtDonorAgreeNKR")=1 Then
					strSQL = strSQL & "NKR "
					End If
					If Request.Form("txtDonorAgreeDE")=1 Then
					strSQL = strSQL & "DE "
					End If
					If Request.Form("txtDonorAgreeNonDirected")=1 Then
					strSQL = strSQL & "Non-directed "
					End If
					If Request.Form("txtDonorAgreeLocalLab")=1 Then
					strSQL = strSQL & "Local lab "
					End If
					If Request.Form("txtDonorAgreeOutsideLab")=1 Then
					strSQL = strSQL & "Outside lab "
					End If
					If Request.Form("txtDonorAgreeOutsideEval")=1 Then
					strSQL = strSQL & "Outside eval "
					End If
					If Request.Form("txtDonorAgreeIntSwap")=1 Then
					strSQL = strSQL & "Internal swap "
					End If
					strSQL = strSQL & "'"


					strSQL = strSQL & ", ReferralReason = '" &Cstr(newstr(Request.Form("txtRecipientNote"))) & "'"
					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE DonorClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					If Len(Request.Form("txtDateScreening"))=0 then
						strSQL = strSQL & ", DateScreening = Null"
					Else
						strSQL = strSQL & ", DateScreening = '"& Cstr(Request.Form("txtDateScreening")) & "'"
					End If
					strSQL = strSQL & ", WhoScreening = '"& Cstr(Request.Form("txtWhoScreening")) & "'"
					If Len(Request.Form("txtABO"))>0  then
						strSQL = strSQL & ", ABO = '" & Cstr(Request.Form("txtABO")) & "'"

					End If
					strSQL = strSQL & ", BloodTypeMatch = '" &Cstr(Request.Form("txtBloodTypeMatch")) & "'"
					strSQL = strSQL & ", Obese = '" &Cstr(Request.Form("txtObese")) & "'"

					If Len(Request.Form("txtInHeightInterview"))=0 Then
						strSQL = strSQL & ", inHeightInterview = Null"
					Else
						strSQL = strSQL & ", inHeightInterview = "& CInt(Request.Form("txtInHeightInterview"))
					End If
					If Len(Request.Form("txtFtHeightInterview"))=0 Then
						strSQL = strSQL & ", ftHeightInterview = Null"
						strSQL = strSQL & ", cmHeightInterview = Null"
					Else
						strSQL = strSQL & ", ftHeightInterview = "& CInt(Request.Form("txtFtHeightInterview"))
						If Len(Request.Form("txtInHeightInterview"))=0 Then
						strSQL = strSQL & ", cmHeightInterview = " &CLng((Request.Form("txtFtHeightInterview") * 12) * 2.54)
						Else
						strSQL = strSQL & ", cmHeightInterview = " &CLng((Request.Form("txtFtHeightInterview") * 12 + Request.Form("txtInHeightInterview")) * 2.54)
						End If
					End If
					If Len(Request.Form("txtLbsWeightInterview"))=0 Then
						strSQL = strSQL & ", lbsWeightInterview = Null"
						strSQL = strSQL & ", kgWeightInterview = Null"
						strSQL = strSQL & ", BMIInterview = Null"
					Else
						strSQL = strSQL & ", lbsWeightInterview = "& CDbl(Request.Form("txtLbsWeightInterview"))
						strSQL = strSQL & ", kgWeightInterview = " &CDbl(Request.Form("txtLbsWeightInterview")/2.20462262185)
						If Len(Request.Form("txtFtHeightInterview"))=0 Then
						strSQL = strSQL & ", BMIInterview = Null"
						Else
							If Len(Request.Form("txtInHeightInterview"))=0 Then
							strSQL = strSQL & ", BMIInterview = " &CDbl(CDbl(Request.Form("txtLbsWeightInterview")*4.88)/(CDbl(Request.Form("txtFtHeightInterview")) * CDbl(Request.Form("txtFtHeightInterview") )))
							Else
							allFeet=CDbl(Request.Form("txtFtHeightInterview")) + CDbl(Request.Form("txtInHeightInterview")/12)
							strSQL = strSQL & ", BMIInterview = " &CDbl(CDbl(Request.Form("txtLbsWeightInterview")*4.88)/( allFeet * allFeet ))
							End If
						End If
					End If
					strSQL = strSQL & ", PastHypertension = '" &Cstr(Request.Form("txtPastHypertension")) & "'"

					strSQL = strSQL & ", MedsForHTN = '"& Cstr(Request.Form("txtMedsForHTN")) & "'"
					strSQL = strSQL & ", FamilyDiabetes = '"& Cstr(Request.Form("txtFamilyDiabetes")) & "'"
					strSQL = strSQL & ", PregnantDiabetes = '"& Cstr(Request.Form("txtPregnantDiabetes")) & "'"
					strSQL = strSQL & ", Diabetes = '"& Cstr(Request.Form("txtDiabetes")) & "'"
					strSQL = strSQL & ", DiabetesTreatmt = '"& Cstr(newstr(Request.Form("txtDiabetesTreatmt"))) & "'"
					strSQL = strSQL & ", KidneyStones = '"& Cstr(Request.Form("txtKidneyStones")) & "'"
					strSQL = strSQL & ", FamilyCAD = '"& Cstr(Request.Form("txtFamilyCAD")) & "'"
					strSQL = strSQL & ", NumKStones = '"& Cstr(Request.Form("txtNumKStones")) & "'"
					strSQL = strSQL & ", WhenKStones = '"& Cstr(newstr(Request.Form("txtWhenKStones"))) & "'"
					strSQL = strSQL & ", Malignancy = '"& Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '"& Cstr(Request.Form("txtTypeMalignancy")) & "'"
					strSQL = strSQL & ", WhenMalignancy = '"& Cstr(newstr(Request.Form("txtWhenMalignancy"))) & "'"
					strSQL = strSQL & ", BladderKInfect = '"& Cstr(Request.Form("txtBladderKInfect")) & "'"
					strSQL = strSQL & ", HeartDisease = '"& Cstr(Request.Form("txtHeartDisease")) & "'"
					strSQL = strSQL & ", BloodPrUrine = '"& Cstr(Request.Form("txtBloodPrUrine")) & "'"
					strSQL = strSQL & ", BloodClot = '"& Cstr(Request.Form("txtBloodClot")) & "'"
					strSQL = strSQL & ", ChronicInfect = '"& Cstr(Request.Form("txtChronicInfect")) & "'"
					strSQL = strSQL & ", JointDisease = '"& Cstr(Request.Form("txtJointDisease")) & "'"
					strSQL = strSQL & ", BreathingPb = '"& Cstr(Request.Form("txtBreathingPb")) & "'"
					strSQL = strSQL & ", TakePainMeds = '"& Cstr(Request.Form("txtTakePainMeds")) & "'"
					strSQL = strSQL & ", MentalHealthPb = '"& Cstr(Request.Form("txtMentalHealthPb")) & "'"
					strSQL = strSQL & ", MentalHealthPbHospital = '"& Cstr(Request.Form("txtMentalHealthPbHospital")) & "'"
					strSQL = strSQL & ", MentalHealthPbSuicide = '"& Cstr(Request.Form("txtMentalHealthPbSuicide")) & "'"
					strSQL = strSQL & ", AlcoholDrugPb = '"& Cstr(Request.Form("txtAlcoholDrugPb")) & "'"
					strSQL = strSQL & ", AlcoholDrinks = '"& Cstr(newstr(Request.Form("txtAlcoholDrinks"))) & "'"
					strSQL = strSQL & ", AlcoholDrinksBeenDrunk = '"& Cstr(newstr(Request.Form("txtAlcoholDrinksBeenDrunk"))) & "'"
					strSQL = strSQL & ", RequestHP = '"& Cstr(Request.Form("txtRequestHP")) & "'"
					strSQL = strSQL & ", Smoking = '"& Cstr(Request.Form("txtSmoking")) & "'"
					strSQL = strSQL & ", Marijuana = '"& Cstr(Request.Form("txtMarijuana")) & "'"
					strSQL = strSQL & ", DrugUsed = '"& Cstr(Request.Form("txtDrugUsed")) & "'"
					strSQL = strSQL & ", SpecConsider = '"& Cstr(newstr(Request.Form("txtSpecConsider"))) & "'"
					strSQL = strSQL & ", Surgeries = '"& Cstr(newstr(Request.Form("txtSurgeries"))) & "'"
					strSQL = strSQL & ", Medications = '"& Cstr(newstr(Request.Form("txtMedications"))) & "'"
					strSQL = strSQL & ", ScreeningComments = '"& Cstr(newstr(Request.Form("txtScreeningComments"))) & "'"
					strSQL = strSQL & ", ChildRecName = '"& Cstr(Request.Form("txtChildRecName")) & "'"
					strSQL = strSQL & ", ChildRecAge = '"& Cstr(Request.Form("txtChildRecAge")) & "'"
					strSQL = strSQL & ", ChildRecDiagnosis = '"& Cstr(Request.Form("txtChildRecDiagnosis")) & "'"
					strSQL = strSQL & ", ChildRecABO = '"& Cstr(Request.Form("txtChildRecABO")) & "'"
					strSQL = strSQL & ", ChildRecPRA1 = '"& Cstr(Request.Form("txtChildRecPRA1")) & "'"
					strSQL = strSQL & ", ChildRecPRA2 = '"& Cstr(Request.Form("txtChildRecPRA2")) & "'"
					strSQL = strSQL & ", ChildRecCMV = '"& Cstr(Request.Form("txtChildRecCMV")) & "'"
					strSQL = strSQL & ", WhenFirstAppoint = '"& Cstr(Request.Form("txtWhenFirstAppoint")) & "'"
					strSQL = strSQL & ", DoLocalTest = '"& Cstr(Request.Form("txtDoLocalTest")) & "'"
					strSQL = strSQL & ", NationalKRegistry = '"& Cstr(Request.Form("txtNationalKRegistry")) & "'"
					strSQL = strSQL & ", PolycysticKDisease = '"& Cstr(Request.Form("txtPolycysticKDisease")) & "'"
					strSQL = strSQL & ", HeartAttack = '"& Cstr(Request.Form("txtHeartAttack")) & "'"
                    strSQL = strSQL & ", Cholesterol = '"& Cstr(Request.Form("txtCholesterol")) & "'"
                    strSQL = strSQL & ", MedsForCholest = '"& Cstr(Request.Form("txtMedsForCholest")) & "'"
                    If Request.Form("txtInformDonorAdvocate") = 1 Then
					strSQL = strSQL & ", InformDonorAdvocate = 1 "
					End If
					If Request.Form("txtInformDonorProcess") = 1 Then
					strSQL = strSQL & ", InformDonorProcess = 1 "
					End If
					strSQL = strSQL & ", BloodProducts = '"& Cstr(Request.Form("txtBloodProducts")) & "'"
					strSQL = strSQL & ", LiverDisease = '"& Cstr(Request.Form("txtLiverDisease")) & "'"
					strSQL = strSQL & ", Jaundice = '"& Cstr(Request.Form("txtJaundice")) & "'"
					strSQL = strSQL & ", UWRecipient = '"& Cstr(Request.Form("txtUWRecipient")) & "'"
					strSQL = strSQL & ", DiabetesMeds = '"& Cstr(Request.Form("txtDiabetesMeds")) & "'"
					strSQL = strSQL & ", More2KStones = '"& Cstr(Request.Form("txtMore2KStones")) & "'"
					strSQL = strSQL & ", Stroke = '"& Cstr(Request.Form("txtStroke")) & "'"
					strSQL = strSQL & ", HasHIV = '"& Cstr(Request.Form("txtHasHIV")) & "'"
					strSQL = strSQL & ", GastricBypass = '"& Cstr(Request.Form("txtGastricBypass")) & "'"
					strSQL = strSQL & ", ReadPtAcknowlgmt = '"& Cstr(Request.Form("txtReadPtAcknowlgmt")) & "'"
					strSQL = strSQL & ", HealthIns = '"& Cstr(Request.Form("txtHealthIns")) & "'"
                    strSQL = strSQL & ", HealthInsName = '"& Cstr(newstr(Request.Form("txtHealthInsName"))) & "'"
                     strSQL = strSQL & ", TimeOffToDonate = '"& Cstr(Request.Form("txtTimeOffToDonate")) & "'"
                    strSQL = strSQL & ", LiftingAtWork = '"& Cstr(Request.Form("txtLiftingAtWork")) & "'"
                    strSQL = strSQL & ", RadChemo = '"& Cstr(Request.Form("txtRadChemo")) & "'"
                    strSQL = strSQL & ", LungDisease = '"& Cstr(Request.Form("txtLungDisease")) & "'"
                     strSQL = strSQL & ", MentalHealthPbPsych = '"& Cstr(newstr(Request.Form("txtMentalHealthPbPsych"))) & "'"    
                     strSQL = strSQL & ", DrugInject = '"& Cstr(Request.Form("txtDrugInject")) & "'"
                     strSQL = strSQL & ", SmokingDetail = '"& Cstr(newstr(Request.Form("txtSmokingDetail"))) & "'"
                    strSQL = strSQL & ", MarijuanaDetail = '"& Cstr(newstr(Request.Form("txtMarijuanaDetail"))) & "'"
                    strSQL = strSQL & ", DrugInjectDetail = '"& Cstr(newstr(Request.Form("txtDrugInjectDetail"))) & "'"
                    strSQL = strSQL & ", UsePills = '"& Cstr(Request.Form("txtUsePills")) & "'"
                     strSQL = strSQL & ", UsePillsDetail = '"& Cstr(newstr(Request.Form("txtUsePillsDetail"))) & "'"
                     strSQL = strSQL & ", FoundUWProgVia = '"& Cstr(newstr(Request.Form("txtFoundUWProgVia"))) & "'"
                     strSQL = strSQL & ", JointDiseaseDetail = '"& Cstr(newstr(Request.Form("txtJointDiseaseDetail"))) & "'"
                     strSQL = strSQL & ", HasHIVDetail = '"& Cstr(newstr(Request.Form("txtHasHIVDetail"))) & "'"
                     strSQL = strSQL & ", HasHepatitis = '"& Cstr(newstr(Request.Form("txtHasHepatitis"))) & "'"
                     strSQL = strSQL & ", HasHepatitisDetail = '"& Cstr(newstr(Request.Form("txtHasHepatitisDetail"))) & "'"
					strSQL = strSQL & ", ChronicInfectDetail = '"& Cstr(newstr(Request.Form("txtChronicInfectDetail"))) & "'"
					strSQL = strSQL & ", JaundiceDetail = '"& Cstr(newstr(Request.Form("txtJaundiceDetail"))) & "'"
					strSQL = strSQL & ", LiverDiseaseDetail = '"& Cstr(newstr(Request.Form("txtLiverDiseaseDetail"))) & "'"  
					strSQL = strSQL & ", DrugPbDetail = '"& Cstr(newstr(Request.Form("txtDrugPbDetail"))) & "'"  
					strSQL = strSQL & ", SmokingPerDay = '"& Cstr(newstr(Request.Form("txtSmokingPerDay"))) & "'"    
					strSQL = strSQL & ", DiabetesTreatmtDetail = '"& Cstr(newstr(Request.Form("txtDiabetesTreatmtDetail"))) & "'"  
					strSQL = strSQL & ", PastHypertensionDetail = '"& Cstr(newstr(Request.Form("txtPastHypertensionDetail"))) & "'"  
					strSQL = strSQL & ", DiabetesDetail = '"& Cstr(newstr(Request.Form("txtDiabetesDetail"))) & "'" 
					strSQL = strSQL & ", TakePainMedsDetail = '"& Cstr(newstr(Request.Form("txtTakePainMedsDetail"))) & "'"   
					strSQL = strSQL & ", StrokeDetail = '"& Cstr(newstr(Request.Form("txtStrokeDetail"))) & "'"   
					strSQL = strSQL & ", BloodClotDetail = '"& Cstr(newstr(Request.Form("txtBloodClotDetail"))) & "'"   
					strSQL = strSQL & ", BleedingDisorderDetail = '"& Cstr(newstr(Request.Form("txtBleedingDisorderDetail"))) & "'"   
                    strSQL = strSQL & ", BleedingDisorder = '"& Cstr(Request.Form("txtBleedingDisorder")) & "'"
                    If len(Request.Form("txtIDAPhoneVisit"))>0 then
                    strSQL = strSQL & ", IDAPhoneVisit = '"& Cstr(newstr(Request.Form("txtIDAPhoneVisit"))) & "'"
                    strSQL = strSQL & ", IDAPhoneVisitBy = '"& Cstr(UserRS1("EmployFName"))&" "&Cstr(UserRS1("EmployLName")) &" "&Cstr(Date) & "'"
                    end if
                    
					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing
					
					
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientStatus = '" &Cstr(Request.Form("txtPatientStatus")) & "'"
					strSQL = strSQL & ", Alert ='"& Cstr(newstr(Request.Form("txtAlert"))) & "'"
					If Request.Form("Organ")="Liver" Then 
					strSQL = strSQL & ", HomePhone ='"& Cstr(Request.Form("txtHPhone")) & "'"
					strSQL = strSQL & ", WorkPhone ='"& Cstr(Request.Form("txtWPhone")) & "'"
					strSQL = strSQL & ", CellPhone ='"& Cstr(Request.Form("txtCellPhone")) & "'"
					strSQL = strSQL & ", Email ='"& Cstr(newstr(Request.Form("txtEmail"))) & "'"
					strSQL = strSQL & ", PrimLanguage ='"& Cstr(newstr(Request.Form("txtPrimLanguage"))) & "'"
					strSQL = strSQL & ", PreferredPronoun ='"& Cstr(newstr(Request.Form("txtPreferredPronoun"))) & "'"
					strSQL = strSQL & ", Gender ='"& Cstr(Request.Form("txtGender")) & "'"
				    strSQL = strSQL & ", Race ='"& Cstr(newstr(Request.Form("txtRace"))) & "'"
				    strSQL = strSQL & ", Ethnicity ='"& Cstr(newstr(Request.Form("txtEthnicity"))) & "'"
				    strSQL = strSQL & ", HomeCountry ='"& Cstr(newstr(Request.Form("txtHomeCountry"))) & "'"
				    strSQL = strSQL & ", MaritalStatus ='"& Cstr(newstr(Request.Form("txtMaritalStatus"))) & "'"
				    strSQL = strSQL & ", EmploymentStatus ='"& Cstr(newstr(Request.Form("txtEmploymentStatus"))) & "'"
				    strSQL = strSQL & ", EmployHx ='"& Cstr(newstr(Request.Form("txtEmployHx"))) & "'"
				    
					End if
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" &CStr(Request.QueryString("ID"))&") "


					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE DonorClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", PlanComments = '"& Cstr(Request.Form("txtPlanComments")) & "'"
					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Workup SET "

					strSQL = strSQL & "WLastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtTransferred"))=0 Then
						strSQL = strSQL & ", Transferred = Null"
					Else
						strSQL = strSQL & ", Transferred = '"
						strSQL = strSQL & Cstr(Request.Form("txtTransferred")) & "'"
					End If
					strSQL = strSQL & ", TransferList = '" &Cstr(Request.Form("txtTransferList")) & "'"
					strSQL = strSQL & ", TransferReason = '" &Cstr(newstr(Request.Form("txtTransferReason"))) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" &Request.QueryString("Referral")&") "

					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing
					
					'if SCH is checked, check to add the Childrens recipient to LivingDonors table for this donor
					If Request.Form("txtDonorAgreeSCH")=1 Then
					
					            strSQL="SELECT * FROM LivingDonors where DonorPatientID = '"&Request.QueryString("ID")&"' and PatientID = '8082' "
					            Set objRS1 = oConn.Execute(strSQL)
					            
					            If objRS1.EOF then

					            strInsert = "Insert into LivingDonors (PatientID, DonorPatientID, Organ,Creator, Updator) "&_
					            "Values ('8082',"&CStr(Request.QueryString("ID"))&",'Liver','" &Session("user_id")& "' ,'" &Session("user_id")& "' )"

					            'Create the command object
					            Set objCmd2 = Server.CreateObject("ADODB.Command")

					            'Set the command object properties
					            Set objCmd2.ActiveConnection = oConn
					            objCmd2.CommandText = strInsert
					            objCmd2.CommandType = adCmdText

					            'Execute the command
					            objCmd2.Execute

					            'Close and dereference database objects
					            Set objCmd2 = Nothing
					            
					            End if
					            
					            objRS1.Close
					            Set objRS1 = Nothing
					
					End if
					
					If Len(Request.Form("recID"))>0 Then 
					        
					        'Start building the SQL string to update insurance table
					        strSQL = "UPDATE LivingDonors SET "

					        'Add the value to the SQL string
					        strSQL = strSQL & " Organ = 'Liver' "
        					
					        strSQL = strSQL & ", ReUnrelated = '"& Cstr(Request.Form("txtRelated")) & "'"
					        strSQL = strSQL & ", Specify = '"& Cstr(Request.Form("txtSpecify")) & "'"
					      
        					
					        'Set the Where clause
					        strSQL = strSQL & " Where (PatientID ='" &Request.Form("recID")&"') and (DonorPatientID =" &Request.QueryString("ID")&") "

					        'Create the command object
					        Set objCmd4 = Server.CreateObject("ADODB.Command")

					        'Set the command object properties
					        Set objCmd4.ActiveConnection = oConn
					        objCmd4.CommandText = strSQL
					        objCmd4.CommandType = adCmdText

					        'Execute the command
					        objCmd4.Execute

					        'Close and dereference database objects
					        Set objCmd4 = Nothing
					
					
					End if
					

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE WorkupDonor SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					
					If Len(Request.Form("txtIDAScreenOnHold"))=0 Then
						strSQL = strSQL & ", IDAScreenOnHold = Null"
					Else
					    strSQL = strSQL & ", IDAScreenOnHold = '"& Cstr(Request.Form("txtIDAScreenOnHold")) & "'"
					End If
					
					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" &Request.QueryString("Referral")&") "

					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing
					



				
					
				End If


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qDonorPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					maxnum=Request.QueryString("ID")
					maxnum2=Request.QueryString("Referral")
					%>
					<tr>
				<td valign="top" width="597">
					<p>
					<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:11pt Arial;color:purple'>
					<tr><td><b><%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;<%=objRS("MiddleName")%>&nbsp;&nbsp;U<%=Replace(objRS("HospitalNum"),"-","")%></td>
					<td><b><%=objRS("PatientType")%></td>
					<td><b>DOB <%=objRS("DOB")%></td>
					<td align=right><input type=button value=Print onclick="window.open('PreviewDonorIntakeScreen.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>')"></input></td></tr>
					<tr><td colspan=4><hr color=purple></td></tr>
					</table><br>
<%End If

	 If objRS("Organ")="Kidney" Then 				%>
					<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select* from qPotentialRecipient where (DonorPatientID=" & maxnum &") order by ReferralID desc", oConn, 1, 3%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr><form action="donorIntakeScreen.asp?Referral=<%=maxnum2%>&ID=<%=maxnum%>" method=post name=frmDisplay >
									<input type="hidden" name="Action" value="Update">
						<td width="20%">Date of referral: <%=objRS("ReferralDate")%></td>
						<td width="20%">Date of initial screening: <input type=text name=txtDateScreening size=9 maxlength=10 onBlur="validate_date(this,'Screening Date')" value="<%=objRS("DateScreening")%>" ></td>
						<td width="20%">Screening done by: <Select name="txtWhoScreening">
					                    	<Option <% If objRS("WhoScreening")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("WhoScreening")="Alice Bettencourt" Then Response.Write "Selected"%>>Alice Bettencourt
											<Option <% If objRS("WhoScreening")="Bethany Zornes" Then Response.Write "Selected"%>>Bethany Zornes
											<Option <% If objRS("WhoScreening")="Elissa Knight" Then Response.Write "Selected"%>>Elissa Knight
											<Option <% If objRS("WhoScreening")="Elizabeth Adhikari" Then Response.Write "Selected"%>>Elizabeth Adhikari
											<Option <% If objRS("WhoScreening")="Erika Johansen" Then Response.Write "Selected"%>>Erika Johansen
											<Option <% If objRS("WhoScreening")="Hilary Brockhaus-Hall" Then Response.Write "Selected"%>>Hilary Brockhaus-Hall
											<Option <% If objRS("WhoScreening")="Kami Sneddon" Then Response.Write "Selected"%>>Kami Sneddon
											<Option <% If objRS("WhoScreening")="Kayla Zeiss" or objRS("WhoScreening")="Kay Zeiss"  Then Response.Write "Selected"%>>Kay Zeiss
											<Option <% If objRS("WhoScreening")="Paige Kayihan" Then Response.Write "Selected"%>>Paige Kayihan
											<Option <% If objRS("WhoScreening")="Sabrina Cherry" Then Response.Write "Selected"%>>Sabrina Cherry
											</Select></td>
						<td width="40%">Donor Type: <input type=checkbox name="txtDonorAgreeDirected" value=1 <% If InStr(objRS("DonorAgree"),"Directed") Then Response.Write "CHECKED"%>>Directed
							<input type=checkbox name="txtDonorAgreeSCH" value=1 <% If InStr(objRS("DonorAgree"),"SCH") Then Response.Write "CHECKED"%>>SCH
							<br /><input type=checkbox name="txtDonorAgreeDE" value=1 <% If InStr(objRS("DonorAgree"),"DE") Then Response.Write "CHECKED"%>>DE<input type=checkbox name="txtDonorAgreeNKR" value=1 <% If InStr(objRS("DonorAgree"),"NKR") Then Response.Write "CHECKED"%>>NKR
							<input type=checkbox name="txtDonorAgreeNondirected" value=1 <% If InStr(objRS("DonorAgree"),"Non-directed") Then Response.Write "CHECKED"%>>Non-directed
							<br /><input type=checkbox name="txtDonorAgreeLocalLab" value=1 <% If InStr(objRS("DonorAgree"),"Local lab") Then Response.Write "CHECKED"%>>Local lab (King County)
							<input type=checkbox name="txtDonorAgreeOutsideLab" value=1 <% If InStr(objRS("DonorAgree"),"Outside lab") Then Response.Write "CHECKED"%>>Outside lab
							<input type=checkbox name="txtDonorAgreeOutsideEval" value=1 <% If InStr(objRS("DonorAgree"),"Outside eval") Then Response.Write "CHECKED"%>>Outside eval
							<input type=checkbox name="txtDonorAgreeIntSwap" value=1 <% If InStr(objRS("DonorAgree"),"Internal swap") Then Response.Write "CHECKED"%>>Internal swap
							</td>
						</tr>
					</Table>
					<hr>
					<%if objRS3.EOF then%>
						<Table border=0 cellpadding="0" cellspacing="1" width="100%" ID="Table1">
						<tr>
							<td width="20%"><font face="Arial Black">Recipient</font></td>
							<td width="15%" bgcolor="#dbdbdb">Name:</td>
							<td width="20%"></td>
							<td width="20%" bgcolor="#dbdbdb">Kidney Disease:</td>
							<td width="25%" ></td>
						</tr>
						<tr></tr>
						<tr>
							<td ><font face="Arial Black"></font></td>
							<td bgcolor="#dbdbdb">Blood Type:</td>
							<td></td>
							<td colspan="2"></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb">Other donors for this recipient:</td>
							<td colspan="2">No</td>
						</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td width="30%"><p><font face="Arial Black">Donor</font></p></td>
							<td width="40%" bgcolor="#dbdbdb">Relationship:</td>
							<td width="30%"></td>
						</tr>
						<tr></tr>
					<%else%>
					<Table border=0 cellpadding="0" cellspacing="1" width="100%" >
						<tr>
							<td width="20%"><font face="Arial Black">Recipient</font></td>
							<td width="15%" bgcolor="#dbdbdb">Name:</td>
							<td width="40%"><%=objRS3("LastName")&", "&objRS3("FirstName")&" "&objRS3("MiddleName")&"("&objRS3("PatientStatus")&")"%></td>

						</tr>
						<tr></tr>
					<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Children's Recipient Name:</td>
							<td ><input type=text name="txtChildRecName" size=30 maxlength=50 value="<%=objRS3("ChildRecName")%>" >
							Age:<input type=text name="txtChildRecAge" size=5 maxlength=5 value="<%=objRS3("ChildRecAge")%>" ></td>

						</tr>
						<tr></tr>
					<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Diagnosis:</td>
							<%If objRS3("PatientID")=8082 then%>
							<td ><input type=text name="txtChildRecDiagnosis" size=50 maxlength=500 value="<%=objRS3("ChildRecDiagnosis")%>" ></td>
							<%ELse%>
							<td ><%=objRS3("KPrimDx")&" "&objRS3("KPrimDxSpecify")&" "&objRS3("OtherDx")%></td>
							<%End If%>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Blood Type:</td>
							<%If objRS3("PatientID")=8082 then%>
							<td><Select name="txtChildRecABO" >
											<Option <% If objRS3("ChildRecABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS3("ChildRecABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS3("ChildRecABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS3("ChildRecABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS3("ChildRecABO")="AB" Then Response.Write "Selected"%>>AB
								</Select>
								PRA: class1 <input type=text name="txtChildRecPRA1" size=3 maxlength=5 value="<%=objRS3("ChildRecPRA1")%>" >, class2 <input type=text name="txtChildRecPRA2" size=3 maxlength=5 value="<%=objRS3("ChildRecPRA2")%>" >,
								<br>CMVIgG: <Select name="txtChildRecCMV" >
											<Option <% If objRS3("ChildRecCMV")="" Then Response.Write "Selected"%>>
											<Option <% If objRS3("ChildRecCMV")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS3("ChildRecCMV")="Negative" Then Response.Write "Selected"%>>Negative
								</Select></td>
							<%ELse%>
							<td><%=objRS3("ABO")%>
							CPRA: <%=objRS3("CPRA")%>, CMVIgG: <%=objRS3("CMVIgG")%>, CMVAb: <%=objRS3("CMVAb")%></td>
							<%End If%>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>

							<%If objRS3("PatientID")<>8082 then%>
							<%

							Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qCandidatesLvgDonor"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS3("PatientID")
							objCmd1.Parameters.Append objParm1


							Set objRS1 = objCmd1.Execute%>
							<td bgcolor="#dbdbdb" >All donors for this recipient:</td>
							<td>
							<%Do while not objRS1.EOF %>
							<%=objRS1("FirstName")&" "&objRS1("LastName")&"-"&objRS1("Specify")&" ("&objRS1("PatientStatus")&"), "%>

							<%objRS1.MoveNext
							Loop%>
							</td>
							<%objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing

							End If%>

							<%If objRS3("PatientID")=8082 and Len(objRS3("ChildRecName"))>0 then%>
							<%
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select * from max_adm.qChildRecName where ChildRecName='"&objRS3("ChildRecName")&"' ", oConn, 1, 3
							%>
							<td bgcolor="#dbdbdb" >All donors for this recipient:</td>
							<td>
							<%Do while not objRS1.EOF %>
							<%=objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("PatientStatus")&"), "%>

							<%objRS1.MoveNext
							Loop%>
							</td>
							<%objRS1.Close
							Set objRS1 = Nothing

							End If%>


						</tr>

					</table>
					<%objRS3.MoveFirst%>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="1" width="100%">
						<tr>
							<td width="30%"><p><font face="Arial Black">Donor</font></p></td>
							<td width="40%" bgcolor="#dbdbdb">Relationship:</td>
							<td width="30%"><%=objRS3("ReUnrelated")&" - "&objRS3("Specify")%>
							
							</td>
						</tr>
						<tr></tr>
					<%end IF%>
						<tr>
							<td ><font face="Arial Black"></font></td>
							<td bgcolor="#dbdbdb">Note:</td>
							<td ><input type=text name="txtRecipientNote" size=45 value="<%=objRS("ReferralReason")%>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">1. Is your intended recipient a patient at UW or Children's? </td>
							<td><input type=radio name=txtUWRecipient value="Yes" <% If objRS("UWRecipient")="Yes" Then Response.Write "CHECKED"%> ID="Radio55"> Yes
								<input type=radio name=txtUWRecipient value="No" <% If objRS("UWRecipient")="No" Then Response.Write "CHECKED"%> ID="Radio56"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">2. Blood type:</td>
							<td bgcolor="#dbdbdb"><Select name=txtABO >
											<Option <% If objRS("ABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("ABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("ABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("ABO")="AB" Then Response.Write "Selected"%>>AB

											</Select>

							Blood type match:</td>
							<td><input type=radio name=txtBloodTypeMatch value="Yes" <% If objRS("BloodTypeMatch")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtBloodTypeMatch value="No" <% If objRS("BloodTypeMatch")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>

							<td colspan="2" bgcolor="#dbdbdb">Height:<input type=text name=txtFtHeightInterview maxlength=4 onBlur="checkNumeric(this,0,100,'','.','');"  size=5 value=<%=objRS("ftHeightInterview")%>>ft.
							<input type=text name=txtInHeightInterview maxlength=4 onBlur="checkNumeric(this,0,100,'','.','');"  size=5 value=<%=objRS("inHeightInterview")%>>in.
							<%If objRS("cmHeightInterview")>0 Then
										Response.Write objRS("cmHeightInterview")
										Response.Write " cm."
										Else
										Response.Write "&nbsp;"
									End If %>
							Weight:</td>
							<td><input type=text name=txtLbsWeightInterview maxlength=4 onBlur="checkNumeric(this,0,1000,'','.','');" size=5 value=<%=objRS("lbsWeightInterview")%>>lbs.
							<%If objRS("kgWeightInterview")>0 Then
										Response.Write Round(objRS("kgWeightInterview"),1)
										Response.Write " kg."
										Else
										Response.Write "&nbsp;"
									End If %>

						<%If objRS("BMIInterview")>0 Then%>
						BMI: <%=Round(objRS("BMIInterview"),1)%></td>
						</tr>
						<%End If%>
						</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">3. Is the candidate morbidly obese, BMI>35? </td>
							<td><input type=radio name=txtObese value="Yes" <% If objRS("Obese")="Yes" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
								<input type=radio name=txtObese value="No" <% If objRS("Obese")="No" Then Response.Write "CHECKED"%> ID="Radio2"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">4. Have you ever been told that you have high blood pressure?: </td>
							<td><input type=radio name=txtPastHypertension value="Yes, Unknown Duration" <% If objRS("PastHypertension")="Yes, Unknown Duration" or objRS("PastHypertension")="Yes" or objRS("PastHypertension")="Yes, 0-5 Years" or objRS("PastHypertension")="Yes, 6-10 Years" or objRS("PastHypertension")="Yes, >10 Years" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtPastHypertension value="No" <% If objRS("PastHypertension")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">5. Do you take medications for high blood pressure? </td>
							<td><input type=radio name=txtMedsForHTN value="Yes" <% If objRS("MedsForHTN")="Yes" Then Response.Write "CHECKED"%> ID="Radio5"> Yes
								<input type=radio name=txtMedsForHTN value="No" <% If objRS("MedsForHTN")="No" Then Response.Write "CHECKED"%> ID="Radio6"> No
							</td>
						</tr>
						<tr></tr>
						<% If objRS("DiabetesTreatmt")="Insulin" or objRS("DiabetesTreatmt")="Oral medication" then%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"><font color="red">6. Have you been told that you have high blood sugar or diabetes? </td>
							<td><font color="red"><input type=radio name=txtDiabetes value="Yes" <% If objRS("Diabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio7"> Yes
								<input type=radio name=txtDiabetes value="No" <% If objRS("Diabetes")="No" Then Response.Write "CHECKED"%> ID="Radio8"> No
								Treatment:<Select name=txtDiabetesTreatmt >
											<Option <% If objRS("DiabetesTreatmt")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("DiabetesTreatmt")="Insulin" Then Response.Write "Selected"%>>Insulin
											<Option  <% If objRS("DiabetesTreatmt")="Oral medication" Then Response.Write "Selected"%>>Oral medication
											<Option  <% If objRS("DiabetesTreatmt")="None" Then Response.Write "Selected"%>>None
											<Option  <% If objRS("DiabetesTreatmt")="Other" Then Response.Write "Selected"%>>Other
											</Select>
							</td>
						</tr>
						<%else%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">6. Have you been told that you have high blood sugar or diabetes? </td>
							<td><input type=radio name=txtDiabetes value="Yes" <% If objRS("Diabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio31"> Yes
								<input type=radio name=txtDiabetes value="No" <% If objRS("Diabetes")="No" Then Response.Write "CHECKED"%> ID="Radio32"> No
								Treatment:<Select name=txtDiabetesTreatmt ID="Select2">
											<Option <% If objRS("DiabetesTreatmt")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("DiabetesTreatmt")="Insulin" Then Response.Write "Selected"%>>Insulin
											<Option  <% If objRS("DiabetesTreatmt")="Oral medication" Then Response.Write "Selected"%>>Oral medication
											<Option  <% If objRS("DiabetesTreatmt")="None" Then Response.Write "Selected"%>>None
											<Option  <% If objRS("DiabetesTreatmt")="Other" Then Response.Write "Selected"%>>Other
											</Select>
							</td>
						</tr>
						<%end If%>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">7. Do you take medications for diabetes? </td>
							<td><input type=radio name=txtDiabetesMeds value="Yes" <% If objRS("DiabetesMeds")="Yes" then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtDiabetesMeds value="No" <% If objRS("DiabetesMeds")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">8. Do your parents, or children or siblings have diabetes? </td>
							<td><input type=radio name=txtFamilyDiabetes value="Yes" <% If objRS("FamilyDiabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio9"> Yes
								<input type=radio name=txtFamilyDiabetes value="No" <% If objRS("FamilyDiabetes")="No" Then Response.Write "CHECKED"%> ID="Radio10"> No
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"> If female did you  have diabetes during pregnancy? </td>
							<td><input type=radio name=txtPregnantDiabetes value="Yes" <% If objRS("PregnantDiabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio19"> Yes
								<input type=radio name=txtPregnantDiabetes value="No" <% If objRS("PregnantDiabetes")="No" Then Response.Write "CHECKED"%> ID="Radio20"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">9. Do you have a family history of coronary artery disease? </td>
							<td><input type=radio name=txtFamilyCAD value="Yes" <% If objRS("FamilyCAD")="Yes" Then Response.Write "CHECKED"%> ID="Radio73"> Yes
								<input type=radio name=txtFamilyCAD value="No" <% If objRS("FamilyCAD")="No" Then Response.Write "CHECKED"%> ID="Radio74"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">10. Have you ever had kidney stones? </td>
							<td><input type=radio name=txtKidneyStones value="Yes" <% If objRS("KidneyStones")="Yes" Then Response.Write "CHECKED"%> ID="Radio11"> Yes
								<input type=radio name=txtKidneyStones value="No" <% If objRS("KidneyStones")="No" Then Response.Write "CHECKED"%> ID="Radio12"> No
							If Yes: Number <input type=text name=txtNumKStones  size=4 value="<%=objRS("NumKStones")%>" > <br>when <input type=text name=txtWhenKStones  size=30 value="<%=objRS("WhenKStones")%>" ></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">11. Have you had more than 2 kidney stones in your lifetime? </td>
							<td><input type=radio name=txtMore2KStones value="Yes" <% If objRS("More2KStones")="Yes" Then Response.Write "CHECKED"%>  > Yes
								<input type=radio name=txtMore2KStones value="No" <% If objRS("More2KStones")="No" Then Response.Write "CHECKED"%>  > No
							</td>
						</tr>
						<tr></tr>
						<% If objRS("PolycysticKDisease")="Yes" then%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb" ><font color="red">12. Have you ever had Polycystic Kidney Disease or a genetic renal disease? </font></td>
							<td><font color="red"><input type=radio name=txtPolycysticKDisease value="Yes" <% If objRS("PolycysticKDisease")="Yes" Then Response.Write "CHECKED"%> ID="Radio3"> Yes
								<input type=radio name=txtPolycysticKDisease value="No" <% If objRS("PolycysticKDisease")="No" Then Response.Write "CHECKED"%> ID="Radio4"> No
							</font></td>
						</tr>
						<%Else%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">12. Have you ever had Polycystic Kidney Disease or a genetic renal disease? </td>
							<td><input type=radio name=txtPolycysticKDisease value="Yes" <% If objRS("PolycysticKDisease")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPolycysticKDisease value="No" <% If objRS("PolycysticKDisease")="No" Then Response.Write "CHECKED"%>> No
							</td>
						</tr>
						<%End If%>
						<tr></tr>
						<% If objRS("TypeMalignancy")="Breast" or objRS("TypeMalignancy")="Melanoma" or objRS("TypeMalignancy")="Leukemia/Lymphoma" or objRS("TypeMalignancy")="Lung" or objRS("TypeMalignancy")="Pancreas" or objRS("TypeMalignancy")="Ovarian" or objRS("TypeMalignancy")="Kidney" Then%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"><font color="red">13. Have you ever had cancer? </td>
							<td><font color="red"><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> ID="Radio21"> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%> ID="Radio22"> No
							If Yes what type<Select name=txtTypeMalignancy >
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("TypeMalignancy")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Ovarian" Then Response.Write "Selected"%>>Ovarian
											<Option <% If objRS("TypeMalignancy")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS("TypeMalignancy")="Melanoma" Then Response.Write "Selected"%>>Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>
											<br>when <input type=text name=txtWhenMalignancy  size=30 value="<%=objRS("WhenMalignancy")%>" ></td>
						</tr>
						<%else%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">13. Have you ever had cancer? </td>
							<td><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> ID="Radio29"> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%> ID="Radio30"> No
							If Yes what type<Select name=txtTypeMalignancy ID="Select1">
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("TypeMalignancy")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Ovarian" Then Response.Write "Selected"%>>Ovarian
											<Option <% If objRS("TypeMalignancy")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS("TypeMalignancy")="Melanoma" Then Response.Write "Selected"%>>Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>
											<br>when <input type=text name=txtWhenMalignancy  size=30 value="<%=objRS("WhenMalignancy")%>" ID="Text2"></td>
						</tr>
						<%End If%>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">14. Have you ever had recurrent bladder or kidney infections? </td>
							<td><input type=radio name=txtBladderKInfect value="Yes" <% If objRS("BladderKInfect")="Yes" Then Response.Write "CHECKED"%> ID="Radio13"> Yes
								<input type=radio name=txtBladderKInfect value="No" <% If objRS("BladderKInfect")="No" Then Response.Write "CHECKED"%> ID="Radio14"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">15. Have you ever been told you had protein or blood in your urine or had other kidney problems? </td>
							<td><input type=radio name=txtBloodPrUrine value="Yes" <% If objRS("BloodPrUrine")="Yes" Then Response.Write "CHECKED"%> ID="Radio15"> Yes
								<input type=radio name=txtBloodPrUrine value="No" <% If objRS("BloodPrUrine")="No" Then Response.Write "CHECKED"%> ID="Radio16"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">16. Have you ever had any heart disease/coronary artery disease? </td>
							<td><input type=radio name=txtHeartDisease value="Yes" <% If objRS("HeartDisease")="Yes" Then Response.Write "CHECKED"%> ID="Radio37"> Yes
								<input type=radio name=txtHeartDisease value="No" <% If objRS("HeartDisease")="No" Then Response.Write "CHECKED"%> ID="Radio38"> No
							</td>
						</tr>
						<tr></tr>
						<% If objRS("HeartAttack")="Yes" Then%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"><font color="red">17. Have you ever had a heart attack? </td>
							<td><font color="red"><input type=radio name=txtHeartAttack value="Yes" <% If objRS("HeartAttack")="Yes" Then Response.Write "CHECKED"%> ID="Radio33"> Yes
								<input type=radio name=txtHeartAttack value="No" <% If objRS("HeartAttack")="No" Then Response.Write "CHECKED"%> ID="Radio34"> No
							</td>
						</tr>
						<%Else%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">17. Have you ever had a heart attack? </td>
							<td><input type=radio name=txtHeartAttack value="Yes" <% If objRS("HeartAttack")="Yes" Then Response.Write "CHECKED"%> ID="Radio35"> Yes
								<input type=radio name=txtHeartAttack value="No" <% If objRS("HeartAttack")="No" Then Response.Write "CHECKED"%> ID="Radio36"> No
							</td>
						</tr>
						<%End If%>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">18. Have you ever had a stroke? </td>
							<td><input type=radio name=txtStroke value="Yes" <% If objRS("Stroke")="Yes" Then Response.Write "CHECKED"%> ID="Radio59"> Yes
								<input type=radio name=txtStroke value="No" <% If objRS("Stroke")="No" Then Response.Write "CHECKED"%> ID="Radio60"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">19. Have you ever had a bleeding or a clotting disorder? </td>
							<td><input type=radio name=txtBloodClot value="Yes" <% If objRS("BloodClot")="Yes" Then Response.Write "CHECKED"%> ID="Radio17"> Yes
								<input type=radio name=txtBloodClot value="No" <% If objRS("BloodClot")="No" Then Response.Write "CHECKED"%> ID="Radio18"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">20. Have you ever had hepatitis? </td>
							<td><input type=radio name=txtChronicInfect value="Yes" <% If objRS("ChronicInfect")="Yes" Then Response.Write "CHECKED"%> ID="Radio61"> Yes
								<input type=radio name=txtChronicInfect value="No" <% If objRS("ChronicInfect")="No" Then Response.Write "CHECKED"%> ID="Radio62"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">21. Have you ever had HIV ? </td>
							<td><input type=radio name=txtHasHIV value="Yes" <% If objRS("HasHIV")="Yes" Then Response.Write "CHECKED"%> ID="Radio23"> Yes
								<input type=radio name=txtHasHIV value="No" <% If objRS("HasHIV")="No" Then Response.Write "CHECKED"%> ID="Radio24"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">22. Have you ever had an autoimmune disease, such as gout, rheumatoid arthritis, or Lupus? </td>
							<td><input type=radio name=txtJointDisease value="Yes" <% If objRS("JointDisease")="Yes" Then Response.Write "CHECKED"%> ID="Radio25"> Yes
								<input type=radio name=txtJointDisease value="No" <% If objRS("JointDisease")="No" Then Response.Write "CHECKED"%> ID="Radio26"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">23. Have you ever had you have breathing problems? </td>
							<td><input type=radio name=txtBreathingPb value="Yes" <% If objRS("BreathingPb")="Yes" Then Response.Write "CHECKED"%> ID="Radio27"> Yes
								<input type=radio name=txtBreathingPb value="No" <% If objRS("BreathingPb")="No" Then Response.Write "CHECKED"%> ID="Radio28"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">24. Do you have pain for which you take pain medication more than two times per week? </td>
							<td><input type=radio name=txtTakePainMeds value="Yes" <% If objRS("TakePainMeds")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtTakePainMeds value="No" <% If objRS("TakePainMeds")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">25. Mental health diagnosis: </td>
							
							<td>
							<textarea rows=2 cols=40 name="txtMentalHealthPb" style="font:10pt Arial"><%=objRS("MentalHealthPb")%> </textarea>
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"> &emsp;&emsp;&emsp;Hospitalized because of a mental health <br />&emsp;&emsp;&emsp;condition? </td>
							<td><input type=radio name=txtMentalHealthPbHospital value="Yes" <% If objRS("MentalHealthPbHospital")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtMentalHealthPbHospital value="No" <% If objRS("MentalHealthPbHospital")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"> &emsp;&emsp;&emsp;Thoughts of harming yourself or attempted <br />&emsp;&emsp;&emsp;suicide? </td>
							<td><input type=radio name=txtMentalHealthPbSuicide value="Yes" <% If objRS("MentalHealthPbSuicide")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtMentalHealthPbSuicide value="No" <% If objRS("MentalHealthPbSuicide")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">26. How much alcohol do you drink per week (one drink equals 5oz. wine, 12 oz. beer, or 1.5oz. hard liquor)? </td>
							<td>
							<textarea rows=2 cols=40 name="txtAlcoholDrinks" style="font:10pt Arial"><%=objRS("AlcoholDrinks")%></textarea>
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"> &emsp;&emsp;&emsp;How many times in the past year have<br /> &emsp;&emsp;&emsp;you had over 5(M)/4(F) drinks in a day? </td>
							<td>
							<textarea rows=2 cols=40 name="txtAlcoholDrinksBeenDrunk" style="font:10pt Arial"><%=objRS("AlcoholDrinksBeenDrunk")%></textarea>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">27. Have you ever had a problem with alcohol or drugs? </td>
							<td><input type=radio name=txtAlcoholDrugPb value="Yes" <% If objRS("AlcoholDrugPb")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtAlcoholDrugPb value="No" <% If objRS("AlcoholDrugPb")="No" Then Response.Write "CHECKED"%> > No
							</td>
							
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">28. Drugs used in the past year? </td>
							<td>
							<textarea rows=2 cols=40 name="txtDrugUsed" style="font:10pt Arial"><%=objRS("DrugUsed")%></textarea>
							</td>
						</tr>
						
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">29. Do you use marijuana? </td>
							<td><input type=radio name=txtMarijuana value="Yes" <% If objRS("Marijuana")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtMarijuana value="No" <% If objRS("Marijuana")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">30. Do you use tobacco? </td>
							<td><input type=radio name=txtSmoking value="Yes" <% If objRS("Smoking")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtSmoking value="No" <% If objRS("Smoking")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">31. List any other medical problems: </td>
							<td>
							<textarea rows=4 cols=40 name="txtSpecConsider" style="font:10pt Arial"><%=objRS("SpecConsider")%></textarea>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">32. List any medications (other than vitamins/herbs): </td>
							<td>
							<textarea rows=4 cols=40 name="txtMedications" style="font:10pt Arial"><%=objRS("Medications")%></textarea>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">33. Have you had gastric bypass surgery? </td>
							<td><input type=radio name=txtGastricBypass value="Yes" <% If objRS("GastricBypass")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtGastricBypass value="No" <% If objRS("GastricBypass")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">34. Have you had other surgeries? </td>
							<td>
							<textarea rows=4 cols=40 name="txtSurgeries" style="font:10pt Arial"><%=objRS("Surgeries")%></textarea>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">35. Requested HP? </td>
							<td><input type=radio name=txtRequestHP value="Yes" <% If objRS("RequestHP")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtRequestHP value="No" <% If objRS("RequestHP")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"><%If objRS("BloodProducts")="No" then response.write "<font color=red>"%> 36. In an emergency situation, would you be willing to accept blood products during surgery? </td>
							<td><input type=radio name=txtBloodProducts value="Yes" <% If objRS("BloodProducts")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtBloodProducts value="No" <% If objRS("BloodProducts")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">37. Patient read the Patient Acknowledgement: </td>
							<td><input type=radio name=txtReadPtAcknowlgmt value="Yes" <% If objRS("ReadPtAcknowlgmt")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtReadPtAcknowlgmt value="No" <% If objRS("ReadPtAcknowlgmt")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">38. Do you have health insurance? </td>
							<td><input type=radio name=txtHealthIns value="Yes" <% If objRS("HealthIns")="Yes" Then Response.Write "CHECKED"%> ID="Radio65"> Yes
								<input type=radio name=txtHealthIns value="No" <% If objRS("HealthIns")="No" Then Response.Write "CHECKED"%> ID="Radio66"> No
							Name: <input type=text name=txtHealthInsName  size=18 value="<%=objRS("HealthInsName")%>" ></td>
						</tr>

						</tr>

					</Table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="1" width="100%" >
						<tr>
							<td ><p><font face="Arial Black">Scheduling Info</font></p></td>
							<td bgcolor="#dbdbdb">When are you interested in having the first appointment scheduled:</td>
							<td><Select name=txtWhenFirstAppoint >
											<Option <% If objRS("WhenFirstAppoint")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("WhenFirstAppoint")="ASAP" Then Response.Write "Selected"%>>ASAP
											<Option <% If objRS("WhenFirstAppoint")="Not sure" Then Response.Write "Selected"%>>Not sure
											<Option  <% If objRS("WhenFirstAppoint")="<30 days" Then Response.Write "Selected"%>><30 days
											<Option  <% If objRS("WhenFirstAppoint")="1-3 months" Then Response.Write "Selected"%>>1-3 months
											</Select>
											</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Do you want to have some tests done locally?</td>
							<td>	<input type=radio name=txtDoLocalTest value="Yes" <% If objRS("DoLocalTest")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtDoLocalTest value="No" <% If objRS("DoLocalTest")="No" Then Response.Write "CHECKED"%>> No
								</td>
						</tr>
						<tr></tr>
						<tr><td colspan="2" bgcolor="#dbdbdb">Do you want to participate in National Kidney Registry?</td>
							<td>	<input type=radio name=txtNationalKRegistry value="Yes" <% If objRS("NationalKRegistry")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtNationalKRegistry value="No" <% If objRS("NationalKRegistry")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtNationalKRegistry value="Maybe" <% If objRS("NationalKRegistry")="Maybe" Then Response.Write "CHECKED"%>>Maybe
								</td>
						</tr>

						<tr></tr>
						<tr><td colspan="3" bgcolor="#dbdbdb">
						<%if objRS("InformDonorAdvocate") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtInformDonorAdvocate" value=1 ID="Checkbox12">
						<%end If%>
						Informed patient of Donor Advocate role</td>

						</tr>
						<tr></tr>
						<tr><td colspan="3" bgcolor="#dbdbdb">
						<%if objRS("InformDonorProcess") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtInformDonorProcess" value=1 ID="Checkbox1">
						<%end If%>
						Informed patient of the living donor process, timeline, recovery and risks</td>

						</tr>
						<tr></tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Additional Info</font></p></td>
							<td colspan="2" ><textarea rows=6 cols=60 name=txtScreeningComments style="font:10pt Arial"><%=objRS("ScreeningComments")%></textarea></td>
						</tr>
						<tr></tr>
					</table>
					

		<%ElseIf objRS("Organ")="Liver" Then %>
					<hr>
					<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select* from max_adm.qLiverPotentialRecipient where (DonorPatientID=" & maxnum &") order by ReferralID desc", oConn, 1, 3%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr><form action="donorIntakeScreen.asp?Referral=<%=maxnum2%>&ID=<%=maxnum%>" method=post name=frmDisplay >
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="Organ" value="Liver">
						<td width="20%">Date of referral: <%=objRS("ReferralDate")%></td>
						<td width="40%">Date of initial screening: <input type=text name=txtDateScreening size=9 maxlength=10 onBlur="validate_date(this,'Screening Date')" value="<%=objRS("DateScreening")%>" ></td>
						<td width="40%">Screening done by: <Select name="txtWhoScreening">
											<Option <% If objRS("WhoScreening")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("WhoScreening")="Bethany Zornes" Then Response.Write "Selected"%>>Bethany Zornes
											<Option <% If objRS("WhoScreening")="Kami Sneddon" Then Response.Write "Selected"%>>Kami Sneddon
											<Option <% If objRS("WhoScreening")="Karisa Johnson" Then Response.Write "Selected"%>>Karisa Johnson
											<Option <% If objRS("WhoScreening")="Kayla Zeiss" or objRS("WhoScreening")="Kay Zeiss" Then Response.Write "Selected"%>>Kay Zeiss
											<Option <% If objRS("WhoScreening")="Paige Kayihan" Then Response.Write "Selected"%>>Paige Kayihan
											
											</Select></td>
						
						</tr>
					</Table>
					<br>How did you learn about the UWMC Living Liver Donor Program?
					<br><input type=text name="txtFoundUWProgVia" size=80 value="<%=objRS("FoundUWProgVia")%>">
					<hr>
					<%if objRS3.EOF then%>
					
                       				
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr>
							<td ><font face="Arial Black">Liver donation is to</font></td>
							<td colspan="2">
							<input type=checkbox name="txtDonorAgreeSCH" value=1 <% If InStr(objRS("DonorAgree"),"SCH") Then Response.Write "CHECKED"%>>SCH Recipient
							<input type=checkbox name="txtDonorAgreeDirected" value=1 <% If InStr(objRS("DonorAgree"),"Directed") Then Response.Write "CHECKED"%>>Specific individual
							<input type=checkbox name="txtDonorAgreenonDirected" value=1 <% If InStr(objRS("DonorAgree"),"Non-directed") Then Response.Write "CHECKED"%>>Anyone in need
							</td>
						</tr>
						
						<tr>
							<td width="20%"></td>
							<td width="15%" bgcolor="#dbdbdb">Name:</td>
							<td width="20%"></td>
							<td width="20%" bgcolor="#dbdbdb">Liver Disease:</td>
							<td width="25%" ></td>
						</tr>
						<tr></tr>
						<tr>
							<td ><font face="Arial Black"></font></td>
							<td bgcolor="#dbdbdb">Blood Type:</td>
							<td></td>
							<td colspan="2"></td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb">Other donors for this recipient:</td>

							<td colspan="2">No</td>

						</tr>
						<tr>
						    <td></td>
						    <td colspan="2"><hr color="#191995"></td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Relationship of donor to recipient:</td>
							<td ></td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Note:</td>
							<td ><input type=text name="txtRecipientNote" size=45 value="<%=objRS("ReferralReason")%>"></td>
						</tr>
					</table>
					    
					<%else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr>
							<td ><font face="Arial Black">Liver donation is to</font></td>
							<td colspan="2">
							<input type=checkbox name="txtDonorAgreeSCH" value=1 <% If InStr(objRS("DonorAgree"),"SCH") Then Response.Write "CHECKED"%>>SCH Recipient
							<input type=checkbox name="txtDonorAgreeDirected" value=1 <% If InStr(objRS("DonorAgree"),"Directed") Then Response.Write "CHECKED"%>>Specific individual
							<input type=checkbox name="txtDonorAgreenonDirected" value=1 <% If InStr(objRS("DonorAgree"),"Non-directed") Then Response.Write "CHECKED"%>>Anyone in need
							</td>
						</tr>
						
						<%If objRS3("PatientID")=8082 then%>
						<tr>
							<td width="20%" ></td>
							<td width="20%" bgcolor="#dbdbdb">Children's Recipient Name:</td>
							<td width="40%"><input type=text name="txtChildRecName" size=30 maxlength=50 value="<%=objRS3("ChildRecName")%>" >
							Age:<input type=text name="txtChildRecAge" size=5 maxlength=5 value="<%=objRS3("ChildRecAge")%>" ></td>

						</tr>
						<tr></tr>
						<%else %>
						    <tr>
							<td width="20%"></td>
							<td width="20%" bgcolor="#dbdbdb">Name:</td>
							<td width="40%"><%=objRS3("LastName")&", "&objRS3("FirstName")&" "&objRS3("MiddleName")&"("&objRS3("PatientStatus")&")"%></td>

						</tr>
						<tr></tr>
						<%end if %>
						
					<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Diagnosis:</td>
							<%If objRS3("PatientID")=8082 then%>
							<td ><input type=text name="txtChildRecDiagnosis" size=50 maxlength=500 value="<%=objRS3("ChildRecDiagnosis")%>" ></td>
							<%ELse%>
							<td ><%=objRS3("PrimDx")&" "&objRS3("PrimDxSpecify")&" "&objRS3("SecDx")%></td>
							<%End If%>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Blood Type:</td>
							<%If objRS3("PatientID")=8082 then%>
							<td><Select name="txtChildRecABO" >
											<Option <% If objRS3("ChildRecABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS3("ChildRecABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS3("ChildRecABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS3("ChildRecABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS3("ChildRecABO")="AB" Then Response.Write "Selected"%>>AB
								</Select>
								</td>
							<%ELse%>
							<td><%=objRS3("ABO")%>
							</td>
							<%End If%>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>

							<%If objRS3("PatientID")<>8082 then%>
							<%

							Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qCandidatesLvgDonor"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS3("PatientID")
							objCmd1.Parameters.Append objParm1


							Set objRS1 = objCmd1.Execute%>
							<td bgcolor="#dbdbdb" >All donors for this recipient:</td>
							<td>
							<%Do while not objRS1.EOF %>
							<%=objRS1("FirstName")&" "&objRS1("LastName")&"-"&objRS1("Specify")&" ("&objRS1("PatientStatus")&"), "%>

							<%objRS1.MoveNext
							Loop%>
							</td>
							<%objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing

							End If%>

							<%If objRS3("PatientID")=8082 and Len(objRS3("ChildRecName"))>0 then%>
							<%
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select * from max_adm.qChildRecName where ChildRecName='"&objRS3("ChildRecName")&"' ", oConn, 1, 3
							%>
							<td bgcolor="#dbdbdb" >All donors for this recipient:</td>
							<td>
							<%Do while not objRS1.EOF %>
							<%=objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("PatientStatus")&"), "%>

							<%objRS1.MoveNext
							Loop%>
							</td>
							<%objRS1.Close
							Set objRS1 = Nothing

							End If%>


						</tr>
						<%objRS3.MoveFirst%>
						
						<tr>
						    <td></td>
						    <td colspan="2"><hr color="#191995"></td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Relationship of donor to recipient:</td>
							<td ><Select name=txtRelated >
							<Option >
							<Option <% If objRS3("ReUnrelated")="Parent" Then Response.Write "Selected"%>>Parent
							<Option <% If objRS3("ReUnrelated")="Child" Then Response.Write "Selected"%>>Child
							<Option <% If  objRS3("ReUnrelated")="Sibling" Then Response.Write "Selected"%>>Sibling
							<Option <% If  objRS3("ReUnrelated")="Half Sibling" Then Response.Write "Selected"%>>Half Sibling
							<Option <% If  objRS3("ReUnrelated")="Other blood relative" Then Response.Write "Selected"%>>Other blood relative
							<Option <% If  objRS3("ReUnrelated")="Spouse/S.O." Then Response.Write "Selected"%>>Spouse/S.O.
							<Option <% If objRS3("ReUnrelated")="Non-blood relative" Then Response.Write "Selected"%>>Non-blood relative
							<Option <% If objRS3("ReUnrelated")="Unrelated (friend/colleague)" Then Response.Write "Selected"%>>Unrelated (friend/colleague)
							<Option <% If objRS3("ReUnrelated")="Non-directed" Then Response.Write "Selected"%>>Non-directed
							<Option <% If objRS3("ReUnrelated")="Altruistic, directed" Then Response.Write "Selected"%>>Altruistic, directed
							<Option <% If objRS3("ReUnrelated")="Altruistic, non-directed" Then Response.Write "Selected"%>>Altruistic, non-directed	</Select>
							Specify:<input type=text name=txtSpecify size=21 value="<%=objRS3("Specify") %>"  maxlength=50 >
							<input type="hidden" name="recID" value=<%=objRS3("PatientID")%>></td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Note:</td>
							<td ><input type=text name="txtRecipientNote" size=45 value="<%=objRS("ReferralReason")%>"></td>
						</tr>

					</table>
					<%end IF%>	
					<hr>
					
				
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr>
							<td width="25%"><p><font face="Arial Black">Donor Information</font></p></td>
							<td width="25%" ></td>
							<td width="20%"></td>
							<td width="30%"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Home Phone: </td>
							<td bgcolor="#dbdbdb" >Cell Phone: </td>
							<td bgcolor="#dbdbdb" >Work Phone: </td>
							<td bgcolor="#dbdbdb" >Email: </td>

						</tr>
						<tr>
							<td ><input type=text name=txtHPhone size=10  maxlength=17 value="<%=objRS("HomePhone") %>"></td>
							<td ><input type=text name=txtCellPhone size=10 maxlength=17 value="<%=objRS("CellPhone") %>"></td>
							<td ><input type=text name=txtWPhone size=10 maxlength=23 value="<%=objRS("WorkPhone") %>"></td>
							<td ><input type=text name=txtEmail size=23 maxlength=500 value="<%=objRS("Email") %>"></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Age: </td>
							<td bgcolor="#dbdbdb" >Preferred Language: </td>
							<td bgcolor="#dbdbdb">Gender: </td>
							<td bgcolor="#dbdbdb" >Other Gender/Preferred Pronoun: </td>

						</tr>
						<tr>
							<td ><%=objRS("PatientAge") %></td>
							<td ><input type=text name=txtPrimLanguage size=20 maxlength=50 value="<%=objRS("PrimLanguage") %>"></td>
							<td><input type=radio name=txtGender value=F <% If objRS("Gender")="F" Then Response.Write "CHECKED"%>> F
								<input type=radio name=txtGender value=M <% If objRS("Gender")="M" Then Response.Write "CHECKED"%>> M</td>
							<td ><input type=text name=txtPreferredPronoun size=20 maxlength=50 value="<%=objRS("PreferredPronoun") %>"></td>	
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Race: </td>
							<td bgcolor="#dbdbdb" colspan="2" >Ethnicity: </td>
							<td bgcolor="#dbdbdb">Other Origin: </td>

						</tr>
						<tr>
							<td><Select name=txtRace >
											<Option <% If objRS("Race")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Race")="White" Then Response.Write "Selected"%>>White
											<Option <% If objRS("Race")="Black or African American" Then Response.Write "Selected"%>>Black or African American
											<Option <% If objRS("Race")="American Indian/Alaska Native" Then Response.Write "Selected"%>>American Indian/Alaska Native
											<Option <% If objRS("Race")="Asian" Then Response.Write "Selected"%>>Asian
											<Option <% If objRS("Race")="Native Hawaiian or Other Pacific Islander" Then Response.Write "Selected"%>>Native Hawaiian or Other Pacific Islander
											<Option <% If objRS("Race")="Hispanic/Latino" Then Response.Write "Selected"%>>Hispanic/Latino
											</Select> </td>
							<td colspan="2" ><Select name=txtEthnicity ID="Select5">
											<Option <% If objRS("Ethnicity")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Ethnicity")="Afghani" Then Response.Write "Selected"%>>Afghani
											<Option <% If objRS("Ethnicity")="African American" Then Response.Write "Selected"%>>African American
											<Option <% If objRS("Ethnicity")="African (Continental)" Then Response.Write "Selected"%>>African (Continental)
											<Option <% If objRS("Ethnicity")="Alaska Indian" Then Response.Write "Selected"%>>Alaska Indian
											<Option <% If objRS("Ethnicity")="Albanian" Then Response.Write "Selected"%>>Albanian
											<Option <% If objRS("Ethnicity")="Aleutian" Then Response.Write "Selected"%>>Aleutian
											<Option <% If objRS("Ethnicity")="American Indian" Then Response.Write "Selected"%>>American Indian
											<Option <% If objRS("Ethnicity")="Arab or Middle Eastern" Then Response.Write "Selected"%>>Arab or Middle Eastern
											<Option <% If objRS("Ethnicity")="Armenian" Then Response.Write "Selected"%>>Armenian
											<Option <% If objRS("Ethnicity")="Asian" Then Response.Write "Selected"%>>Asian
											<Option <% If objRS("Ethnicity")="Asian Indian/Indian Sub-Continent" Then Response.Write "Selected"%>>Asian Indian/Indian Sub-Continent
											<Option <% If objRS("Ethnicity")="Bangladeshi" Then Response.Write "Selected"%>>Bangladeshi
											<Option <% If objRS("Ethnicity")="Bengali" Then Response.Write "Selected"%>>Bengali
											<Option <% If objRS("Ethnicity")="Bosnian" Then Response.Write "Selected"%>>Bosnian
											<Option <% If objRS("Ethnicity")="Bulgarian" Then Response.Write "Selected"%>>Bulgarian
											<Option <% If objRS("Ethnicity")="Cambodian" Then Response.Write "Selected"%>>Cambodian
											<Option <% If objRS("Ethnicity")="Chinese" Then Response.Write "Selected"%>>Chinese
											<Option <% If objRS("Ethnicity")="Costa Rican" Then Response.Write "Selected"%>>Costa Rican
											<Option <% If objRS("Ethnicity")="Croatian" Then Response.Write "Selected"%>>Croatian
											<Option <% If objRS("Ethnicity")="Cuban" Then Response.Write "Selected"%>>Cuban
											<Option <% If objRS("Ethnicity")="Eskimo" Then Response.Write "Selected"%>>Eskimo
											<Option <% If objRS("Ethnicity")="Ethiopian" Then Response.Write "Selected"%>>Ethiopian
											<Option <% If objRS("Ethnicity")="European Descent" Then Response.Write "Selected"%>>European Descent
											<Option <% If objRS("Ethnicity")="Filipino" Then Response.Write "Selected"%>>Filipino
											<Option <% If objRS("Ethnicity")="Guamanian or Chamorro" Then Response.Write "Selected"%>>Guamanian or Chamorro
											<Option <% If objRS("Ethnicity")="Hispanic" Then Response.Write "Selected"%>>Hispanic
											<Option <% If objRS("Ethnicity")="Hispanic or Latino" Then Response.Write "Selected"%>>Hispanic or Latino
											<Option <% If objRS("Ethnicity")="Haitian" Then Response.Write "Selected"%>>Haitian
											<Option <% If objRS("Ethnicity")="Indian" Then Response.Write "Selected"%>>Indian
											<Option <% If objRS("Ethnicity")="Indonesian" Then Response.Write "Selected"%>>Indonesian
											<Option <% If objRS("Ethnicity")="Iraqi" Then Response.Write "Selected"%>>Iraqi
											<Option <% If objRS("Ethnicity")="Israeli" Then Response.Write "Selected"%>>Israeli
											<Option <% If objRS("Ethnicity")="Japanese" Then Response.Write "Selected"%>>Japanese
											<Option <% If objRS("Ethnicity")="Korean" Then Response.Write "Selected"%>>Korean
											<Option <% If objRS("Ethnicity")="Mexican" Then Response.Write "Selected"%>>Mexican
											<Option <% If objRS("Ethnicity")="Native Hawaiian" Then Response.Write "Selected"%>>Native Hawaiian
											<Option <% If objRS("Ethnicity")="Nicaraguan" Then Response.Write "Selected"%>>Nicaraguan
											<Option <% If objRS("Ethnicity")="North African (non-Black)" Then Response.Write "Selected"%>>North African (non-Black)
											<Option <% If objRS("Ethnicity")="Pakistani" Then Response.Write "Selected"%>>Pakistani
											<Option <% If objRS("Ethnicity")="Persian" Then Response.Write "Selected"%>>Persian
											<Option <% If objRS("Ethnicity")="Puerto Rican (Island)" Then Response.Write "Selected"%>>Puerto Rican (Island)
											<Option <% If objRS("Ethnicity")="Puerto Rican (Mainland)" Then Response.Write "Selected"%>>Puerto Rican (Mainland)
											<Option <% If objRS("Ethnicity")="Samoan" Then Response.Write "Selected"%>>Samoan
											<Option <% If objRS("Ethnicity")="Slovak" Then Response.Write "Selected"%>>Slovak
											<Option <% If objRS("Ethnicity")="South American" Then Response.Write "Selected"%>>South American
											<Option <% If objRS("Ethnicity")="Taiwanese" Then Response.Write "Selected"%>>Taiwanese
											<Option <% If objRS("Ethnicity")="Thai" Then Response.Write "Selected"%>>Thai
											<Option <% If objRS("Ethnicity")="Ukrainian" Then Response.Write "Selected"%>>Ukrainian
											<Option <% If objRS("Ethnicity")="Vietnamese" Then Response.Write "Selected"%>>Vietnamese
											<Option <% If objRS("Ethnicity")="West Indian" Then Response.Write "Selected"%>>West Indian
											<Option <% If objRS("Ethnicity")="White" Then Response.Write "Selected"%>>White
											<Option <% If objRS("Ethnicity")="Other" Then Response.Write "Selected"%>>Other
										</Select></td>
							<td ><input type=text name=txtHomeCountry size=20 maxlength=50 value="<%=objRS("HomeCountry")%>" ID="Text25"></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Marital Status: </td>
							<td bgcolor="#dbdbdb" colspan="2" >Employment Status: </td>
							<td bgcolor="#dbdbdb" >Other Employment: </td>

						</tr>
						<tr>
							<td ><Select name="txtMaritalStatus" >
											<Option >
											<Option <% If objRS("MaritalStatus")="Single" Then Response.Write "Selected"%>>Single
											<Option <% If objRS("MaritalStatus")="Married" Then Response.Write "Selected"%>>Married
											<Option <% If objRS("MaritalStatus")="Divorced" Then Response.Write "Selected"%>>Divorced
											<Option <% If objRS("MaritalStatus")="Separated" Then Response.Write "Selected"%>>Separated
											<Option <% If objRS("MaritalStatus")="Life Partner" Then Response.Write "Selected"%>>Life Partner
											<Option <% If objRS("MaritalStatus")="Widowed" Then Response.Write "Selected"%>>Widowed
											<Option <% If objRS("MaritalStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
										</Select></td>
							<td colspan="2" ><Select name=txtEmploymentStatus ID="Select8">
											<Option <% If objRS("EmploymentStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("EmploymentStatus")="Working Full Time" Then Response.Write "Selected"%>>Working Full Time
											<Option <% If objRS("EmploymentStatus")="Working Part Time by Choice" or objRS("EmploymentStatus")="Working Part Time due to Patient Choice" Then Response.Write "Selected"%>>Working Part Time due to Patient Choice
											<Option <% If objRS("EmploymentStatus")="Working Part Time due to Disease" or objRS("EmploymentStatus")="Working Part Time due to Demands of Treatment" Then Response.Write "Selected"%>>Working Part Time due to Demands of Treatment
											<Option <% If objRS("EmploymentStatus")="Working Part Time due to Disability" Then Response.Write "Selected"%>>Working Part Time due to Disability
											<Option <% If objRS("EmploymentStatus")="Working Part Time due to Insurance Conflict" Then Response.Write "Selected"%>>Working Part Time due to Insurance Conflict
											<Option <% If objRS("EmploymentStatus")="Working Part Time due to Inability to Find Full Time Work" Then Response.Write "Selected"%>>Working Part Time due to Inability to Find Full Time Work
											<Option <% If objRS("EmploymentStatus")="Working Part Time Reason Unknown" Then Response.Write "Selected"%>>Working Part Time Reason Unknown
											<Option <% If objRS("EmploymentStatus")="Working, Part Time vs. Full Time Unknown" Then Response.Write "Selected"%>>Working, Part Time vs. Full Time Unknown
											<Option value="Insurance Conflict" <% If objRS("EmploymentStatus")="Insurance Conflict" Then Response.Write "Selected"%>>Not Working due to Insurance Conflict
											<Option value="Patient Choice - Homemaker" <% If objRS("EmploymentStatus")="Patient Choice - Homemaker" Then Response.Write "Selected"%>>Not Working Patient Choice - Homemaker
											<Option value="Patient Choice - Student Full Time/Part Time" <% If objRS("EmploymentStatus")="Patient Choice - Student Full Time/Part Time" Then Response.Write "Selected"%>>Not Working Patient Choice - Student Full Time/Part Time
											<Option value="Demands of Treatment" <% If objRS("EmploymentStatus")="Not Working due to Disease" or objRS("EmploymentStatus")="Demands of Treatment" Then Response.Write "Selected"%>>Not Working Demands of Treatment
											<Option <% If objRS("EmploymentStatus")="Not Working Unable to find Employment" or objRS("EmploymentStatus")="Inability to Find Work" Then Response.Write "Selected"%>>Inability to Find Work
											<Option value="Patient Choice - Other" <% If objRS("EmploymentStatus")="Not Working by Choice" or objRS("EmploymentStatus")="Patient Choice - Other" Then Response.Write "Selected"%>>Not Working Patient Choice - Other
											<Option <% If objRS("EmploymentStatus")="Disability" Then Response.Write "Selected"%>>Disability
											<Option <% If objRS("EmploymentStatus")="Retired" or objRS("EmploymentStatus")="Patient Choice - Retired" Then Response.Write "Selected"%>>Patient Choice - Retired
											<Option <% If objRS("EmploymentStatus")="Not Applicable - Hospitalized" Then Response.Write "Selected"%>>Not Applicable - Hospitalized
											<Option <% If objRS("EmploymentStatus")="Unknown" or objRS("EmploymentStatus")="Not Working Reason Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
							<td ><input type=text name=txtEmployHx  size=23 value="<%=objRS("EmployHx") %>"  > </td>

						</tr>
						</table>
						<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit3">
								<Input Type="reset" Value="Reset" ID="Reset2" NAME="Reset1">
								<%End If%>
						<Table border=0 cellpadding="0" cellspacing="0" width="80%" ID="Table4">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2" >1. Does your work require lifting >10 lbs at a time: </td>
							<td ><input type=radio name=txtLiftingAtWork value="Yes" <% If objRS("LiftingAtWork")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtLiftingAtWork value="No" <% If objRS("LiftingAtWork")="No" Then Response.Write "CHECKED"%>> No </td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>	
							<td bgcolor="#dbdbdb" colspan="2"  >2. Will you have time off (6-8 weeks) to recuperate: </td>
							<td  ><input type=radio name=txtTimeOffToDonate value="Yes" <% If objRS("TimeOffToDonate")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtTimeOffToDonate value="No" <% If objRS("TimeOffToDonate")="No" Then Response.Write "CHECKED"%>> No </td>
                        </tr>
                        <tr><td><p style="line-height:50%"><br></td></tr>
                        <tr>
							<td bgcolor="#dbdbdb" colspan="2">3. Do you have health insurance: </td>
                            <td colspan="2"><input type=radio name=txtHealthIns value="Yes" <% If objRS("HealthIns")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtHealthIns value="No" <% If objRS("HealthIns")="No" Then Response.Write "CHECKED"%>> No
							Insurance co.: <input type=text name=txtHealthInsName  size=15 value="<%=objRS("HealthInsName")%>"> </td>
						</tr>
																								
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td width="30%" bgcolor="#dbdbdb">4. Blood type:</td>
							<td width="40%" bgcolor="#dbdbdb"><Select name=txtABO >
											<Option <% If objRS("ABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("ABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("ABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("ABO")="AB" Then Response.Write "Selected"%>>AB

											</Select>

							Blood type match:</td>
							<td width="30%"><input type=radio name=txtBloodTypeMatch value="Yes" <% If objRS("BloodTypeMatch")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtBloodTypeMatch value="No" <% If objRS("BloodTypeMatch")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>

							<td colspan="2" bgcolor="#dbdbdb">5. Height:<input type=text name=txtFtHeightInterview maxlength=4 onBlur="checkNumeric(this,0,100,'','.','');"  size=5 value=<%=objRS("ftHeightInterview")%>>ft.
							<input type=text name=txtInHeightInterview maxlength=4 onBlur="checkNumeric(this,0,100,'','.','');"  size=5 value=<%=objRS("inHeightInterview")%>>in.
							<%If objRS("cmHeightInterview")>0 Then
										Response.Write objRS("cmHeightInterview")
										Response.Write " cm."
										Else
										Response.Write "&nbsp;"
									End If %>
							Weight:</td>
							<td><input type=text name=txtLbsWeightInterview maxlength=4 onBlur="checkNumeric(this,0,1000,'','.','');" size=5 value=<%=objRS("lbsWeightInterview")%>>lbs.
							<%If objRS("kgWeightInterview")>0 Then
										Response.Write Round(objRS("kgWeightInterview"),1)
										Response.Write " kg."
										Else
										Response.Write "&nbsp;"
									End If %>

						<%If objRS("BMIInterview")>0 Then%>
						BMI: <%=Round(objRS("BMIInterview"),1)%></td>
						</tr>
						<%End If%>
						</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">6. Have you ever been told that you have high cholesterol? </td>
							<td><input type=radio name=txtcholesterol value="Yes" <% If objRS("cholesterol")="Yes" Then Response.Write "CHECKED"%> ID="Radio43"> Yes
								<input type=radio name=txtcholesterol value="No" <% If objRS("cholesterol")="No" Then Response.Write "CHECKED"%> ID="Radio44"> No

							</td>
						</tr>
						
						
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">7. If female did you  have diabetes during pregnancy? </td>
							<td><input type=radio name=txtPregnantDiabetes value="Yes" <% If objRS("PregnantDiabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio49"> Yes
								<input type=radio name=txtPregnantDiabetes value="No" <% If objRS("PregnantDiabetes")="No" Then Response.Write "CHECKED"%> ID="Radio50"> No
							</td>
						</tr>

						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">8. Have you ever been told you have pre-diabetes? </td>
							<td><input type=radio name=txtDiabetes value="Yes" <% If objRS("Diabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio77"> Yes
								<input type=radio name=txtDiabetes value="No" <% If objRS("Diabetes")="No" Then Response.Write "CHECKED"%> ID="Radio78"> No
								<input type=text name=txtDiabetesDetail  size=24 value="<%=objRS("DiabetesDetail") %>">
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">9. Have you ever been told you have diabetes, or are you on treatment for diabetes? </td>
							<td><input type=radio name=txtDiabetesTreatmt value="Yes" <% If objRS("DiabetesTreatmt")="Yes" Then Response.Write "CHECKED"%> ID="Radio79"> Yes
								<input type=radio name=txtDiabetesTreatmt value="No" <% If objRS("DiabetesTreatmt")="No" Then Response.Write "CHECKED"%> ID="Radio80"> No
								<input type=text name=txtDiabetesTreatmtDetail  size=24 value="<%=objRS("DiabetesTreatmtDetail") %>">
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">10. Have you ever been told you have high blood pressure, or are you on treatment for high blood pressure?: </td>
							<td><input type=radio name=txtPastHypertension value="Yes" <% If objRS("PastHypertension")="Yes, Unknown Duration" or objRS("PastHypertension")="Yes" or objRS("PastHypertension")="Yes, 0-5 Years" or objRS("PastHypertension")="Yes, 6-10 Years" or objRS("PastHypertension")="Yes, >10 Years" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtPastHypertension value="No" <% If objRS("PastHypertension")="No" Then Response.Write "CHECKED"%> > No
							    <input type=text name=txtPastHypertensionDetail  size=24 value="<%=objRS("PastHypertensionDetail") %>">
							</td>
						</tr>
                        <tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">11. Have you ever had cancer? </td>
							<td><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> ID="Radio57"> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%> ID="Radio58"> No
							If Yes what type<Select name=txtTypeMalignancy ID="Select4">
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("TypeMalignancy")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Ovarian" Then Response.Write "Selected"%>>Ovarian
											<Option <% If objRS("TypeMalignancy")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>
											<br>detail: <input type=text name=txtWhenMalignancy  size=30 value="<%=objRS("WhenMalignancy")%>" ID="Text3"></td>
						</tr>
                       <tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">12. Have you ever undergone radiation or chemotherapy at any time in your life? </td>
							<td><input type=radio name=txtRadChemo value="Yes" <% If objRS("RadChemo")="Yes" Then Response.Write "CHECKED"%> ID="Radio39"> Yes
								<input type=radio name=txtRadChemo value="No" <% If objRS("RadChemo")="No" Then Response.Write "CHECKED"%> ID="Radio40"> No
							</td>
						</tr>                       
						
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">13. Have you ever had lung disease (ie. emphysema, bronchitis)? </td>
							<td><input type=radio name=txtLungDisease value="Yes" <% If objRS("LungDisease")="Yes" Then Response.Write "CHECKED"%> ID="Radio41"> Yes
								<input type=radio name=txtLungDisease value="No" <% If objRS("LungDisease")="No" Then Response.Write "CHECKED"%> ID="Radio42"> No
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">14. Have you ever had kidney disease, kidney stones, blood in your urine? </td>
							<td><input type=radio name=txtKidneyStones value="Yes" <% If objRS("KidneyStones")="Yes" Then Response.Write "CHECKED"%> ID="Radio45"> Yes
								<input type=radio name=txtKidneyStones value="No" <% If objRS("KidneyStones")="No" Then Response.Write "CHECKED"%> ID="Radio46"> No
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">15. Have you ever had autoimmune disease? </td>
							<td><input type=radio name=txtJointDisease value="Yes" <% If objRS("JointDisease")="Yes" Then Response.Write "CHECKED"%> ID="Radio67"> Yes
								<input type=radio name=txtJointDisease value="No" <% If objRS("JointDisease")="No" Then Response.Write "CHECKED"%> ID="Radio68"> No
							    <input type=text name=txtJointDiseaseDetail  size=24 value="<%=objRS("JointDiseaseDetail") %>">
							</td>
						</tr>
                        <tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">16. Have you ever had any heart disease/coronary artery disease? </td>
							<td><input type=radio name=txtHeartDisease value="Yes" <% If objRS("HeartDisease")="Yes" Then Response.Write "CHECKED"%> ID="Radio63"> Yes
								<input type=radio name=txtHeartDisease value="No" <% If objRS("HeartDisease")="No" Then Response.Write "CHECKED"%> ID="Radio64"> No
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">17. Have you ever had a stroke? </td>
							<td><input type=radio name=txtStroke value="Yes" <% If objRS("Stroke")="Yes" Then Response.Write "CHECKED"%> ID="Radio69"> Yes
								<input type=radio name=txtStroke value="No" <% If objRS("Stroke")="No" Then Response.Write "CHECKED"%> ID="Radio70"> No
							    <input type=text name=txtStrokeDetail  size=24 value="<%=objRS("StrokeDetail") %>">
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
				
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">18. Have you ever had a blood clot (PE or DVT or other)? </td>
							<td><input type=radio name=txtBloodClot value="Yes" <% If objRS("BloodClot")="Yes" Then Response.Write "CHECKED"%> ID="Radio81"> Yes
								<input type=radio name=txtBloodClot value="No" <% If objRS("BloodClot")="No" Then Response.Write "CHECKED"%> ID="Radio82"> No
							    <input type=text name=txtBloodClotDetail  size=24 value="<%=objRS("BloodClotDetail") %>">
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
				
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">19. Do you have a bleeding disorder? </td>
							<td><input type=radio name=txtBleedingDisorder value="Yes" <% If objRS("BleedingDisorder")="Yes" Then Response.Write "CHECKED"%> ID="Radio83"> Yes
								<input type=radio name=txtBleedingDisorder value="No" <% If objRS("BleedingDisorder")="No" Then Response.Write "CHECKED"%> ID="Radio84"> No
							    <input type=text name=txtBleedingDisorderDetail  size=24 value="<%=objRS("BleedingDisorderDetail") %>">
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">20. Have you ever had hepatitis? </td>
							<td><input type=radio name=txtHasHepatitis value="Yes" <% If objRS("HasHepatitis")="Yes" Then Response.Write "CHECKED"%> ID="Radio71"> Yes
								<input type=radio name=txtHasHepatitis value="No" <% If objRS("HasHepatitis")="No" Then Response.Write "CHECKED"%> ID="Radio72"> No
							    <input type=text name=txtHasHepatitisDetail  size=24 value="<%=objRS("HasHepatitisDetail") %>">
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">21. Have you ever had HIV? </td>
							<td><input type=radio name=txtHasHIV value="Yes" <% If objRS("HasHIV")="Yes" Then Response.Write "CHECKED"%> ID="Radio47"> Yes
								<input type=radio name=txtHasHIV value="No" <% If objRS("HasHIV")="No" Then Response.Write "CHECKED"%> ID="Radio48"> No
							    <input type=text name=txtHasHIVDetail  size=24 maxlength=500 value="<%=objRS("HasHIVDetail") %>">
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">22. Have you ever had any chronic infection? </td>
							<td><input type=radio name=txtChronicInfect value="Yes" <% If objRS("ChronicInfect")="Yes" Then Response.Write "CHECKED"%> ID="Radio75"> Yes
								<input type=radio name=txtChronicInfect value="No" <% If objRS("ChronicInfect")="No" Then Response.Write "CHECKED"%> ID="Radio76"> No
							    <input type=text name=txtChronicInfectDetail  size=24 value="<%=objRS("ChronicInfectDetail") %>">
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">23. Have you ever had any liver disease? </td>
							<td><input type=radio name=txtLiverDisease value="Yes" <% If objRS("LiverDisease")="Yes" Then Response.Write "CHECKED"%> ID="Radio51"> Yes
								<input type=radio name=txtLiverDisease value="No" <% If objRS("LiverDisease")="No" Then Response.Write "CHECKED"%> ID="Radio52"> No
							    <input type=text name=txtLiverDiseaseDetail  size=24 maxlength=500 value="<%=objRS("LiverDiseaseDetail") %>">
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">24. Have you ever been jaundiced? </td>
							<td><input type=radio name=txtJaundice value="Yes" <% If objRS("Jaundice")="Yes" Then Response.Write "CHECKED"%> ID="Radio53"> Yes
								<input type=radio name=txtJaundice value="No" <% If objRS("Jaundice")="No" Then Response.Write "CHECKED"%> ID="Radio54"> No
							    <input type=text name=txtJaundiceDetail  size=24 maxlength=500 value="<%=objRS("JaundiceDetail") %>">
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">25. Do you have chronic pain, or have you ever needed to use pain medications for a prolonged period of time? </td>
							<td><input type=radio name=txtTakePainMeds value="Yes" <% If objRS("TakePainMeds")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtTakePainMeds value="No" <% If objRS("TakePainMeds")="No" Then Response.Write "CHECKED"%> > No
							    <input type=text name=txtTakePainMedsDetail  size=24 maxlength=500 value="<%=objRS("TakePainMedsDetail") %>">
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">26. Do you have a history of or a current mental health diagnosis? </td>
							<td><input type=radio name=txtMentalHealthPb value="Yes" <% If objRS("MentalHealthPb")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtMentalHealthPb value="No" <% If objRS("MentalHealthPb")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">27. Have you ever been seen or evaluated by a psychiatrist? </td>
							<td>
							<textarea rows=2 cols=40 name="txtMentalHealthPbPsych" style="font:10pt Arial"><%=objRS("MentalHealthPbPsych")%> </textarea>
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">28. How many drinks of alcohol do you consume, on average, per week? </td>
							<td>
							<input type=text name=txtAlcoholDrinks  size=37 value="<%=objRS("AlcoholDrinks")%>" >
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">29. Do you currently smoke cigarettes or cigars ? </td>
							<td><input type=radio name=txtSmoking value="Yes" <% If objRS("Smoking")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtSmoking value="No" <% If objRS("Smoking")="No" Then Response.Write "CHECKED"%> > No
								</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb" align=right>#cigarettes/cigars per day, on average:</td>
							<td><input type=text name=txtSmokingPerDay  size=37 value="<%=objRS("SmokingPerDay") %>">
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb" align=right>#years smoking:</td>
							<td><input type=text name=txtSmokingDetail  size=37 value="<%=objRS("SmokingDetail") %>">
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">30. Do you smoke, vape or otherwise use marijuana/THC products? </td>
							<td><input type=radio name=txtMarijuana value="Yes" <% If objRS("Marijuana")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtMarijuana value="No" <% If objRS("Marijuana")="No" Then Response.Write "CHECKED"%> > No
								<br>Currently using:<input type=text name=txtMarijuanaDetail  size=25 value="<%=objRS("MarijuanaDetail") %>">
							</td>
						</tr>
						
						<tr><td><p style="line-height:50%"><br></td></tr>
						
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">31. Do you actively use, or have a history of using, non-prescription or recreational drugs? </td>
							<td><input type=radio name=txtAlcoholDrugPb value="Yes" <% If objRS("AlcoholDrugPb")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtAlcoholDrugPb value="No" <% If objRS("AlcoholDrugPb")="No" Then Response.Write "CHECKED"%> > No
							    <input type=text name=txtDrugPbDetail  size=24 value="<%=objRS("DrugPbDetail") %>">
							</td>
							
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">32. Have you ever snorted or injected recreational drugs? </td>
							<td><input type=radio name=txtDrugInject value="Yes" <% If objRS("DrugInject")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtDrugInject value="No" <% If objRS("DrugInject")="No" Then Response.Write "CHECKED"%> > No
								<input type=text name=txtDrugInjectDetail  size=24 value="<%=objRS("DrugInjectDetail") %>">
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">33. Any other recreational drugs use information: </td>
							<td>
							<textarea rows=4 cols=40 name="txtDrugUsed" style="font:10pt Arial"><%=objRS("DrugUsed")%></textarea>
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">34. List any medications including vitamins and supplements (herbal and non-herbal): </td>
							<td>
							<textarea rows=4 cols=40 name="txtMedications" style="font:10pt Arial" ><%=objRS("Medications")%></textarea>
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">35. Do you use, or have a history of using, oral contraceptive pills? </td>
							<td><input type=radio name=txtUsePills value="Yes" <% If objRS("UsePills")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtUsePills value="No" <% If objRS("UsePills")="No" Then Response.Write "CHECKED"%> > No
								<br>Currently using:<input type=text name=txtUsePillsDetail  size=25 value="<%=objRS("UsePillsDetail") %>">
							</td>
						</tr>
					<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">36. Have you ever had an operation or surgical procedure? </td>
							<td>
							<textarea rows=4 cols=40 name="txtSurgeries" style="font:10pt Arial"><%=objRS("Surgeries")%></textarea>
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">37. List any other medical problems: </td>
							<td>
							<textarea rows=4 cols=40 name="txtSpecConsider" style="font:10pt Arial"><%=objRS("SpecConsider")%></textarea>
							</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>

						
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">38. In an emergency situation, would you be willing to accept blood products during surgery? </td>
							<td><input type=radio name=txtBloodProducts value="Yes" <% If objRS("BloodProducts")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtBloodProducts value="No" <% If objRS("BloodProducts")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						

					</Table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr>
							<td ><p><font face="Arial Black">Scheduling Info</font></p></td>
							<td bgcolor="#dbdbdb">When are you interested in having the first appointment scheduled:</td>
							<td><Select name=txtWhenFirstAppoint >
											<Option <% If objRS("WhenFirstAppoint")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("WhenFirstAppoint")="ASAP" Then Response.Write "Selected"%>>ASAP
											<Option <% If objRS("WhenFirstAppoint")="Not sure" Then Response.Write "Selected"%>>Not sure
											<Option  <% If objRS("WhenFirstAppoint")="<30 days" Then Response.Write "Selected"%>><30 days
											<Option  <% If objRS("WhenFirstAppoint")="1-3 months" Then Response.Write "Selected"%>>1-3 months
											</Select>
											</td>
						</tr>
						<tr><td><p style="line-height:50%"><br></td></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Do you want to have some tests done locally?</td>
							<td>	<input type=radio name=txtDoLocalTest value="Yes" <% If objRS("DoLocalTest")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtDoLocalTest value="No" <% If objRS("DoLocalTest")="No" Then Response.Write "CHECKED"%>> No
								</td>
						</tr>

					<tr><td><p style="line-height:50%"><br></td></tr>
						<tr><td colspan="3" bgcolor="#dbdbdb">
						<%if objRS("InformDonorAdvocate") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtInformDonorAdvocate" value=1 ID="Checkbox2">
						<%end If%>
						Informed patient of Donor Advocate role</td>

						</tr>
					
						<tr><td colspan="3" bgcolor="#dbdbdb">
						<%if objRS("InformDonorProcess") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtInformDonorProcess" value=1 ID="Checkbox3">
						<%end If%>
						Informed patient of the living donor process, timeline, recovery and risks</td>

						</tr>
						<tr></tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Additional Info</font></p></td>
							<td colspan="2" ><textarea rows=6 cols=60 name=txtScreeningComments ><%=objRS("ScreeningComments")%></textarea></td>
						</tr>
						<tr></tr>
					</table>
					

		<%end If %>
		
		<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit4">
								<Input Type="reset" Value="Reset" ID="Reset3" NAME="Reset1">
								<%End If%>
								</td>
						</tr>
					</table>
					<hr />
					
					<font face="Arial Black">Assessment/Plan</font>
					
				<Table border=0 cellpadding="0" cellspacing="1" width="100%" >
					<tr valign=top><td bgcolor="#dbdbdb"><font color=red>Medical Alert:</font></td>
						<td><input type=text name="txtAlert" size=65 maxlength=1000 value="<%=objRS("Alert")%>"> </td>
						</tr>
					<tr>
						<td bgcolor="#dbdbdb">Patient Status:</td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select distinct * from PatientDonorStatus order by statusOrder", Oconn, 1, 3
								%>
							<td ><Select name=txtPatientStatus >
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("Status")%>" <% If objRS("PatientStatus")=objRS4("Status") Then Response.Write "Selected"%> >
							<%=objRS4("Status")%></option>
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
						<tr valign=top><td bgcolor="#dbdbdb">Comments:</td>
						<td><textarea rows=2 cols=50 name=txtPlanComments style="font:10pt Arial"><%=objRS("PlanComments")%></textarea> </td>
						</tr>
						<% If objRS("Organ")="Kidney" Then  %>
						<tr>
							<td bgcolor="#dbdbdb" width=140>On-hold Date <br>(IDA Screening):</td>
							<td><input type=text name=txtIDAScreenOnHold size=10 onBlur="validate_date(this,'IDAScreen On Hold Date')" maxlength=10 value=<%=objRS("IDAScreenOnHold")%> ></td>
						</tr>
						<%end if %>
						<tr>
							<td bgcolor="#dbdbdb" width=140>Denial Date:</td>
							<td><input type=text name=txtTransferred size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("Transferred")%> ></td>
						</tr>
						<tr valign=top>
							<td bgcolor="#dbdbdb">Denial Reasons:</td>
							<td><select name=txtTransferList style="font:8pt Arial" size=27 multiple>
						    <%
						    denialReasons = Split(objRS("TransferList"),", ")
						    Set objRS1 = oConn.Execute("SELECT * FROM DonorDenialReason")
							Do While Not objRS1.EOF
								selected = ""
								For Each denialReason in denialReasons
									If LCase(denialReason) = LCase(objRS1(0)) Then
										selected = " selected"
										denialReasonFound = True
										Exit For
									End If
								Next
								Response.Write "<option value='" & objRS1(0) & "'" & selected & ">" & objRS1(0) & "</option>"
								objRS1.MoveNext
							Loop
							objRS1.Close
							Set objRS1 = Nothing
							If Len(objRS("TransferList")) > 0 And Not denialReasonFound Then
								Response.Write "<option value='" & objRS("TransferList") & "' selected>" & objRS("TransferList") & "</option>"
							Else
								Response.Write "<option value=''>(none)</option>"
							End If
							%>
							</select><br>
							(To select multiple, hold down 'Ctrl' and click each.)
							</td>
						</tr>
						<tr valign=top>
							<td bgcolor="#dbdbdb">Other Denial Reasons:</td>
							<td><textarea rows=2 cols=50 name=txtTransferReason style="font:10pt Arial"><%=objRS("TransferReason")%></textarea></td>
						</tr>
					</table>	
					
			<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit5">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">
								<%End If%>
								</td>
						</tr>
					</table>		
					<hr color=purple>		
			<%If objRS("Organ")="Liver" Then %>
					<font face="Arial Black">IDA Phone Visit</font>
					<%if len(objRS("IDAPhoneVisit"))>0 then %>
					    <br><%=Replace(objRS("IDAPhoneVisit"),vbCrLf,"<BR>")%>
					    <br /><i>Entered by: <%= objRS("IDAPhoneVisitBy")%></i>
					    
					<%else %>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr>
						    <td><textarea rows=8 cols=80 name=txtIDAPhoneVisit style="font:10pt Arial"></textarea></td>
						</tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit6">
								<Input Type="reset" Value="Reset" ID="Reset4" NAME="Reset1">
								<%End If%>
								</td>
						</tr>
					</table>	
					<%end if %>
					
					<hr color=purple>	
			<%end if %>			
				</form>	
					<font face="Arial Black">Follow-up</font>

					<%
' *******************************************************************************************************
' * Step1: Display the list of Communication Log of a selected Patient from scroll bar
' *******************************************************************************************************



			If Request.Form("Action") = "Email" then



 							Dim myMail
							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX "

							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody=request.form("Type")&" on "&request.form("ComDate")&" for patient "&objRS("LastName")&", "&objRS("FirstName")&" U"&Replace(Replace(objRS("HospitalNum"), "#", "''"), CHR(34), "&pound;")&": "&NewSTR(request.form("Message"))


							If Len(Request.form("EmailAddress"))>0 then
							myMail.To=Request.form("EmailAddress")
							Else
							myMail.To=""
							End If

							myMail.Send
							set myMail=nothing


			End if


			If Request.Form("Action") = "AddMessage" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &maxnum &" "

					'Add the value if present
					If Len(Request.Form("txtComDate"))>0 Then
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtComDate")) & "' "
					End If

					If Len(Request.Form("cboEmployeeID"))>0 Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(Request.Form("cboEmployeeID")) & "' "
					End If

					If Len(Request.Form("txtType"))>0 Then
					strInsert = strInsert & ", Type"
					strValues = strValues &", '"& Cstr(Request.Form("txtType")) & "' "
					End If

					If Len(Request.Form("txtMessage"))>0 Then
					strInsert = strInsert & ", Message"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtMessage"))) & "' "
					End If

					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

				End If	%>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" >
						<tr>
						<td  bgcolor="#dbdbdb" align="center">Date <font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">Employee</td>
						<td  bgcolor="#dbdbdb" align="center">Type</td>
						<td  bgcolor="#dbdbdb" align="center">Message</td>
						<td colspan="2" bgcolor="#dbdbdb" align="center">Time/Date Stamp</td>
						</tr>

		<%If FullAccess and not UserRS1.EOF then%>

					<form action="donorIntakeScreen.asp?Referral=<%=maxnum2%>&ID=<%=maxnum%>"  method=post name=frmDisplay ID="Form1">
					<input type=hidden name=Action value=AddMessage >
					<tr>
						<td width="13%" ><input type=text name=txtComDate size=8 value="<%=Date%>" onBlur="validate_date(this,'Date')" maxlength=10 ID="Text1"></td>
						<%Set objRS2 =  Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * from Employees where Inactive=0 and EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3
								%>
							<td width="15%" >
							<input type=hidden name=cboEmployeeID value="<%=objRS2("EmployeeID")%>" ID="Hidden2">
							<%=objRS2("EmployLName")&", "& objRS2("EmployFName")%>
							<%

							'Close and dereference database objects
							objRS2.Close
							Set objRS2 = Nothing

							%>
							</select></td>
						<td width="15%" ><Select name="txtType" >
										<Option>Donor Screening
										<Option >Action
										<option>Chart in review
										<option>Check out
										<Option>Communication with SCH
										<Option >Email message
										<Option >Epic Message
										<Option >Financial
										<Option >Financial Escalation
										<Option >Labs Frequency
										<Option >Letter sent
										<Option >Medical info
										<Option >Meds/Ins/Fin Assistance
										<Option>Organ Offer
										<Option>Phone message
										<Option>Prescription refill
										<Option >Referral
										<Option >Scheduling request
										<Option >Surgical review
										</Select></td>
						<td width="40%" ><textarea rows=3 cols=25 name=txtMessage ></textarea></td>
						<td width="8%"></td>
						<td width="9%" ><input type=submit name=btnSubmit value="Save" ID="Submit1">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%> ID="Hidden3">
							</form></td>
					</tr>
				<%End If
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from Communication INNER JOIN dbo.Employees ON dbo.Communication.EmployeeID = dbo.Employees.EmployeeID where (PatientID=" & maxnum &")  order by ComDate desc ", oConn, 1, 3

						Do While not objRS1.EOF%>
						<TR>

							<td align="center"><%=objRS1("ComDate")%></td>

							<td align="center"><%=objRS1("EmployLName")&", "& objRS1("EmployFName")%></td>
							<td align="center"><%=objRS1("Type")%></td>
							<td height="50" ><%=objRS1("Message")%></td>
							<td align="center"><%=objRS1("CreationDate")%></td>
							<%Set objRS2 =  Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select Email from qNurseEmail where PatientID ="& Request.QueryString("ID")&" Order by ReferralDate DESC", Oconn, 1, 3

							%><form action="donorIntakeScreen.asp?Referral=<%=maxnum2%>&ID=<%=maxnum%>" method=post name=frmDisplay ID="Form2">

							<td align="center"><a href="mailto:<% If not objRS2.EOF then response.write objRS2("Email")%>?subject=You have a message in MAX &body=<%=objRS1("Type")%> on <%=objRS1("ComDate")%> for patient <%=objRS("LastName")%>, <%=newstr(objRS("FirstName"))%> U<%=Replace(Replace(objRS("HospitalNum"), "#", "''"), CHR(34), "&pound;")%>: <%=objRS1("Message")%>">open email</a>
							<input type="hidden" name="Action" value="Email" ID="Hidden4">
							<input type="hidden" name="EmailAddress" value="<%if not objRS2.EOF then response.write objRS2("Email")%>" ID="Hidden5">
							<input type="hidden" name="Type" value="<%=objRS1("Type")%>" ID="Hidden6">
							<input type="hidden" name="ComDate" value="<%=objRS1("ComDate")%>" ID="Hidden7">
							<input type="hidden" name="Message" value="<%=objRS1("Message")%>" ID="Hidden8">
							<input type="hidden" name="ComID" value=<%=objRS1("ComID")%> ID="Hidden9">
							<%If Request.Form("Action") = "Email" and objRS1("ComID")=CLng(Request.Form("ComID")) then%>
							<font color="red">Nurse informed and you CCed!</font>
							<%Else%>
							<input type=submit name=btnSubmit value="Email Now" ID="Submit2">
							<%End if%>
							</form>

							</td>

							<%'Close and dereference database objects
							objRS2.Close
							Set objRS2 = Nothing%>
						</TR>
							<%objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing%>


					</table>


					<hr>
					

					
				<%	'Close and dereference database objects
					objRS3.Close
					Set objRS3 = Nothing
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

						UserRS1.Close
						Set UserRS1=Nothing
		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

